{
  Blaise - An Object Pascal Compiler (Windows x86-64 SDK)
  Sync.ThreadPool: Lightweight multi-core worker pool + ParallelFor using
  Win32 SRWLock + ConditionVariable and Blaise ARC-safe TThread lifecycle.

  Shared queue state lives in an unmanaged TPoolState record so worker threads
  never hold ARC references back to TThreadPool: both Pool.Free() and scope-exit
  ARC teardown automatically stop and join all workers with 0 leaks.
}
unit Sync.ThreadPool;

interface

uses
  SysUtils, Classes;

type
  TWorkProc = procedure(AArg: Pointer);
  TParallelForProc = procedure(AIndex: Int; AContext: Pointer);

  TWorkItem = record
    IsFor: Boolean;
    Proc: TWorkProc;
    ForProc: TParallelForProc;
    Arg: Pointer;
    ForIndex: Int;
  end;
  PWorkItem = ^TWorkItem;

  TPoolState = record
    Lock: Int64;
    CondWork: Int64;
    CondIdle: Int64;
    Queue: PWorkItem;
    Head: Int;
    Tail: Int;
    Count: Int;
    Cap: Int;
    ActiveWorkers: Int;
    Stop: Boolean;
  end;
  PPoolState = ^TPoolState;

  TPoolWorker = class(TThread)
  private
    FState: PPoolState;
  protected
    procedure Execute; override;
  public
    constructor Create(AState: PPoolState);
  end;

  TThreadPool = class
  private
    FState: PPoolState;
    FWorkers: array of TPoolWorker;
    FWorkerCount: Int;
    procedure PushItem(const AItem: TWorkItem);
  public
    constructor Create(AWorkerCount: Int = 0);
    destructor Destroy; override;
    procedure Submit(AProc: TWorkProc; AArg: Pointer = nil);
    procedure WaitIdle;
    procedure ParallelFor(AFrom, ATo: Int; ABody: TParallelForProc; AContext: Pointer = nil);
    property WorkerCount: Int read FWorkerCount;
  end;

implementation

const
  WIN32_INFINITE = $FFFFFFFF;
  ALL_PROCESSOR_GROUPS = $FFFF;

procedure tp_InitializeSRWLock(ALock: Pointer);
  external 'kernel32' name 'InitializeSRWLock';
procedure tp_AcquireSRWLockExclusive(ALock: Pointer);
  external 'kernel32' name 'AcquireSRWLockExclusive';
procedure tp_ReleaseSRWLockExclusive(ALock: Pointer);
  external 'kernel32' name 'ReleaseSRWLockExclusive';
procedure tp_InitializeConditionVariable(ACV: Pointer);
  external 'kernel32' name 'InitializeConditionVariable';
function tp_SleepConditionVariableSRW(ACV, ALock: Pointer;
  ATimeoutMs, AFlags: UInt32): Int32; cdecl;
  external 'kernel32' name 'SleepConditionVariableSRW';
procedure tp_WakeConditionVariable(ACV: Pointer);
  external 'kernel32' name 'WakeConditionVariable';
procedure tp_WakeAllConditionVariable(ACV: Pointer);
  external 'kernel32' name 'WakeAllConditionVariable';
function tp_GetActiveProcessorCount(AGroup: UInt16): UInt32; cdecl;
  external 'kernel32' name 'GetActiveProcessorCount';

procedure EnsureQueueCap(ASt: PPoolState);
var
  NewCap, I: Int;
  NewQ, SrcP, DstP: PWorkItem;
begin
  if ASt^.Count < ASt^.Cap then Exit;
  NewCap := ASt^.Cap * 2;
  if NewCap < 64 then NewCap := 64;
  NewQ := GetMem(NewCap * SizeOf(TWorkItem));
  FillByte(NewQ^, NewCap * SizeOf(TWorkItem), 0);
  if ASt^.Queue <> nil then
  begin
    for I := 0 to ASt^.Count - 1 do
    begin
      SrcP := Pointer(ASt^.Queue) + ((ASt^.Head + I) mod ASt^.Cap) * SizeOf(TWorkItem);
      DstP := Pointer(NewQ) + I * SizeOf(TWorkItem);
      DstP^ := SrcP^;
      SrcP^.Proc := nil;
      SrcP^.ForProc := nil;
      SrcP^.Arg := nil;
    end;
    FreeMem(ASt^.Queue);
  end;
  ASt^.Queue := NewQ;
  ASt^.Cap := NewCap;
  ASt^.Head := 0;
  ASt^.Tail := ASt^.Count;
end;

function PopOrWait(ASt: PPoolState; out AItem: TWorkItem): Boolean;
var
  Slot: PWorkItem;
begin
  tp_AcquireSRWLockExclusive(@ASt^.Lock);
  try
    while (ASt^.Count = 0) and (not ASt^.Stop) do
      tp_SleepConditionVariableSRW(@ASt^.CondWork, @ASt^.Lock, WIN32_INFINITE, 0);
    if (ASt^.Count = 0) and ASt^.Stop then
      Exit(False);
    Slot := Pointer(ASt^.Queue) + ASt^.Head * SizeOf(TWorkItem);
    AItem := Slot^;
    Slot^.Proc := nil;
    Slot^.ForProc := nil;
    Slot^.Arg := nil;
    ASt^.Head := (ASt^.Head + 1) mod ASt^.Cap;
    Dec(ASt^.Count);
    Inc(ASt^.ActiveWorkers);
    Result := True;
  finally
    tp_ReleaseSRWLockExclusive(@ASt^.Lock);
  end;
end;

procedure WorkerDoneOne(ASt: PPoolState);
begin
  tp_AcquireSRWLockExclusive(@ASt^.Lock);
  try
    Dec(ASt^.ActiveWorkers);
    if (ASt^.Count = 0) and (ASt^.ActiveWorkers = 0) then
      tp_WakeAllConditionVariable(@ASt^.CondIdle);
  finally
    tp_ReleaseSRWLockExclusive(@ASt^.Lock);
  end;
end;

{ TPoolWorker }

constructor TPoolWorker.Create(AState: PPoolState);
begin
  inherited Create(True);
  FreeOnTerminate := False;
  FState := AState;
  Start();
end;

procedure TPoolWorker.Execute;
var
  St: PPoolState;
  Item: TWorkItem;
  PProc: TWorkProc;
  PFor: TParallelForProc;
begin
  St := FState;
  while PopOrWait(St, Item) do
  begin
    try
      if Item.IsFor then
      begin
        PFor := Item.ForProc;
        if Assigned(PFor) then
          PFor(Item.ForIndex, Item.Arg);
      end
      else
      begin
        PProc := Item.Proc;
        if Assigned(PProc) then
          PProc(Item.Arg);
      end;
    finally
      WorkerDoneOne(St);
    end;
  end;
end;

{ TThreadPool }

constructor TThreadPool.Create(AWorkerCount: Int);
var
  I, Cpus: Int;
begin
  inherited Create();
  FState := GetMem(SizeOf(TPoolState));
  FillByte(FState^, SizeOf(TPoolState), 0);
  tp_InitializeSRWLock(@FState^.Lock);
  tp_InitializeConditionVariable(@FState^.CondWork);
  tp_InitializeConditionVariable(@FState^.CondIdle);
  FState^.Cap := 64;
  FState^.Queue := GetMem(64 * SizeOf(TWorkItem));
  FillByte(FState^.Queue^, 64 * SizeOf(TWorkItem), 0);

  if AWorkerCount <= 0 then
  begin
    Cpus := Int(tp_GetActiveProcessorCount(ALL_PROCESSOR_GROUPS));
    if Cpus <= 0 then Cpus := 4;
    if Cpus > 32 then Cpus := 32;
    AWorkerCount := Cpus;
  end;
  FWorkerCount := AWorkerCount;
  SetLength(FWorkers, FWorkerCount);
  for I := 0 to FWorkerCount - 1 do
    FWorkers[I] := TPoolWorker.Create(FState);
end;

destructor TThreadPool.Destroy;
var
  I: Int;
begin
  if FState <> nil then
  begin
    WaitIdle();
    tp_AcquireSRWLockExclusive(@FState^.Lock);
    FState^.Stop := True;
    tp_WakeAllConditionVariable(@FState^.CondWork);
    tp_ReleaseSRWLockExclusive(@FState^.Lock);

    for I := 0 to Length(FWorkers) - 1 do
    begin
      if FWorkers[I] <> nil then
      begin
        FWorkers[I].WaitFor();
        FWorkers[I].Free();
        FWorkers[I] := nil;
      end;
    end;
    SetLength(FWorkers, 0);
    if FState^.Queue <> nil then
    begin
      FreeMem(FState^.Queue);
      FState^.Queue := nil;
    end;
    FreeMem(FState);
    FState := nil;
  end;
  inherited Destroy();
end;

procedure TThreadPool.PushItem(const AItem: TWorkItem);
var
  Slot: PWorkItem;
begin
  tp_AcquireSRWLockExclusive(@FState^.Lock);
  try
    EnsureQueueCap(FState);
    Slot := Pointer(FState^.Queue) + FState^.Tail * SizeOf(TWorkItem);
    Slot^ := AItem;
    FState^.Tail := (FState^.Tail + 1) mod FState^.Cap;
    Inc(FState^.Count);
    tp_WakeConditionVariable(@FState^.CondWork);
  finally
    tp_ReleaseSRWLockExclusive(@FState^.Lock);
  end;
end;

procedure TThreadPool.Submit(AProc: TWorkProc; AArg: Pointer);
var
  It: TWorkItem;
begin
  if not Assigned(AProc) then Exit;
  It.IsFor := False;
  It.Proc := AProc;
  It.ForProc := nil;
  It.Arg := AArg;
  It.ForIndex := 0;
  PushItem(It);
end;

procedure TThreadPool.WaitIdle;
begin
  if FState = nil then Exit;
  tp_AcquireSRWLockExclusive(@FState^.Lock);
  try
    while (FState^.Count > 0) or (FState^.ActiveWorkers > 0) do
      tp_SleepConditionVariableSRW(@FState^.CondIdle, @FState^.Lock, WIN32_INFINITE, 0);
  finally
    tp_ReleaseSRWLockExclusive(@FState^.Lock);
  end;
end;

procedure TThreadPool.ParallelFor(AFrom, ATo: Int; ABody: TParallelForProc; AContext: Pointer);
var
  I: Int;
  It: TWorkItem;
  Slot: PWorkItem;
begin
  if (FState = nil) or (not Assigned(ABody)) or (ATo < AFrom) then Exit;
  tp_AcquireSRWLockExclusive(@FState^.Lock);
  try
    for I := AFrom to ATo do
    begin
      EnsureQueueCap(FState);
      It.IsFor := True;
      It.Proc := nil;
      It.ForProc := ABody;
      It.Arg := AContext;
      It.ForIndex := I;
      Slot := Pointer(FState^.Queue) + FState^.Tail * SizeOf(TWorkItem);
      Slot^ := It;
      FState^.Tail := (FState^.Tail + 1) mod FState^.Cap;
      Inc(FState^.Count);
    end;
    tp_WakeAllConditionVariable(@FState^.CondWork);
  finally
    tp_ReleaseSRWLockExclusive(@FState^.Lock);
  end;
  WaitIdle();
end;

end.
