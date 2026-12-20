{
  Clean-Room Delphi 2010+ / Modern Compatibility - System.Threading
  Original implementation of TTask and TParallel built over Sync.ThreadPool and SyncObjs.
}
unit System.Threading;

interface

uses
  SysUtils, SyncObjs, Sync.ThreadPool;

type
  TTaskStatus = (tsCreated, tsRunning, tsCompleted, tsFaulted);
  TProc = procedure;
  TParallelIndexProc = procedure(AIndex: Int32);

  TTask = class
  private
    FProc: TProc;
    FDone: TEvent;
    FStatus: TTaskStatus;
    FErrorMessage: string;
    function GetIsCompleted(): Boolean;
  public
    constructor Create(AProc: TProc);
    destructor Destroy; override;
    procedure Start;
    function Wait(ATimeoutMs: UInt32 = INFINITE): Boolean;
    static function Run(AProc: TProc): TTask;
    static function WaitAll(const ATasks: array of TTask;
      ATimeoutMs: UInt32 = INFINITE): Boolean;
    property Status: TTaskStatus read FStatus;
    property IsCompleted: Boolean read GetIsCompleted;
    property ErrorMessage: string read FErrorMessage;
  end;

  TParallel = class
  public
    static procedure ForRange(AStart, AEnd: Int32; ABody: TParallelIndexProc);
    static procedure Invoke(const AProcs: array of TProc);
  end;

implementation

var
  GPool: TThreadPool;
  GPoolLock: TCriticalSection;

function SharedPool(): TThreadPool;
begin
  GPoolLock.Enter();
  try
    if GPool = nil then
      GPool := TThreadPool.Create(0);
    Result := GPool;
  finally
    GPoolLock.Leave();
  end;
end;

procedure RunTaskTrampoline(AArg: Pointer);
var
  T: TTask;
  P: TProc;
begin
  T := TTask(AArg);
  if T = nil then Exit;
  T.FStatus := tsRunning;
  try
    P := T.FProc;
    if Assigned(P) then
      P();
    T.FStatus := tsCompleted;
  except
    on E: Exception do
    begin
      T.FErrorMessage := E.Message;
      T.FStatus := tsFaulted;
    end;
  end;
  T.FDone.SetEvent();
end;

type
  PForCtx = ^TForCtx;
  TForCtx = record
    Body: TParallelIndexProc;
  end;

procedure ParallelForTrampoline(AIndex: Int; AContext: Pointer);
var
  Ctx: PForCtx;
  B: TParallelIndexProc;
begin
  Ctx := PForCtx(AContext);
  if Ctx = nil then Exit;
  B := Ctx^.Body;
  if Assigned(B) then
    B(Int32(AIndex));
end;

{ TTask }

constructor TTask.Create(AProc: TProc);
begin
  inherited Create();
  FProc := AProc;
  FStatus := tsCreated;
  FErrorMessage := '';
  FDone := TEvent.Create(True, False);
end;

destructor TTask.Destroy;
begin
  FDone.Free();
  inherited Destroy();
end;

function TTask.GetIsCompleted(): Boolean;
begin
  Result := (FStatus = tsCompleted) or (FStatus = tsFaulted);
end;

procedure TTask.Start;
begin
  if FStatus <> tsCreated then Exit;
  FStatus := tsRunning;
  SharedPool().Submit(@RunTaskTrampoline, Pointer(Self));
end;

function TTask.Wait(ATimeoutMs: UInt32 = INFINITE): Boolean;
begin
  Result := (FDone.WaitFor(ATimeoutMs) = wrSignaled);
end;

static function TTask.Run(AProc: TProc): TTask;
begin
  Result := TTask.Create(AProc);
  Result.Start();
end;

static function TTask.WaitAll(const ATasks: array of TTask;
  ATimeoutMs: UInt32 = INFINITE): Boolean;
var
  I: Int;
begin
  Result := True;
  for I := 0 to Length(ATasks) - 1 do
  begin
    if ATasks[I] <> nil then
      if not ATasks[I].Wait(ATimeoutMs) then
        Result := False;
  end;
end;

{ TParallel }

static procedure TParallel.ForRange(AStart, AEnd: Int32; ABody: TParallelIndexProc);
var
  Ctx: TForCtx;
begin
  if (AEnd < AStart) or (not Assigned(ABody)) then Exit;
  Ctx.Body := ABody;
  SharedPool().ParallelFor(Int(AStart), Int(AEnd), @ParallelForTrampoline, @Ctx);
end;

static procedure TParallel.Invoke(const AProcs: array of TProc);
var
  Tasks: array of TTask;
  I, N: Int;
begin
  N := Length(AProcs);
  if N = 0 then Exit;
  SetLength(Tasks, N);
  for I := 0 to N - 1 do
    Tasks[I] := TTask.Run(AProcs[I]);
  try
    TTask.WaitAll(Tasks, INFINITE);
  finally
    for I := 0 to N - 1 do
    begin
      Tasks[I].Free();
      Tasks[I] := nil;
    end;
    SetLength(Tasks, 0);
  end;
end;

initialization
GPoolLock := TCriticalSection.Create();

finalization
if GPool <> nil then
begin
  GPool.Free();
  GPool := nil;
end;
GPoolLock.Free();
GPoolLock := nil;

end.
