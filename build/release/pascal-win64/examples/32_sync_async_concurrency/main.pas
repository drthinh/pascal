{
  Example 32: Sync & Async Concurrency Demo
  Showcases:
  - runtime.atomic (_AtomicAddInt32, _AtomicAddInt64)
  - Sync.ThreadPool (TThreadPool.Create, Submit, ParallelFor, WaitIdle)
  - Classes (TThread subclass + TCriticalSection producer/consumer queue)
  - Time.Stopwatch high-resolution timing
}
program SyncAsyncConcurrencyDemo;

uses
  SysUtils,
  Classes,
  runtime.atomic,
  Sync.ThreadPool,
  Time.Stopwatch;

type
  PSharedBench = ^TSharedBench;
  TSharedBench = record
    AtomicTasks: Int32;
    AtomicSum64: Int64;
    ParallelBuckets: array[0..63] of Int64;
  end;

  TSafeQueue = class
  private
    FLock: TCriticalSection;
    FItems: TStringList;
    FTotalPushed: Int64;
    FTotalPopped: Int64;
  public
    constructor Create;
    destructor Destroy; override;
    procedure Push(const AItem: string);
    function TryPop(out AItem: string): Boolean;
    function PendingCount(): Int;
    property TotalPushed: Int64 read FTotalPushed;
    property TotalPopped: Int64 read FTotalPopped;
  end;

  TProducerThread = class (TThread)
  private
    FQueue: TSafeQueue;
    FWorkerId: Int32;
    FCount: Int32;
  protected
    procedure Execute; override;
  public
    constructor Create(AQueue: TSafeQueue; AWorkerId, ACount: Int32);
  end;

  TConsumerThread = class (TThread)
  private
    FQueue: TSafeQueue;
    FDoneFlag: ^Int32;
    FConsumed: Int32;
  protected
    procedure Execute; override;
  public
    constructor Create(AQueue: TSafeQueue; ADonePtr: Pointer);
    property Consumed: Int32 read FConsumed;
  end;

procedure AssertTrue(ACond: Boolean; const AMsg: string);
begin
  if not ACond then
    raise Exception.Create('ASSERT FAILED: ' + AMsg);
end;

constructor TSafeQueue.Create;
begin
  inherited Create();
  FLock := TCriticalSection.Create();
  FItems := TStringList.Create();
  FTotalPushed := 0;
  FTotalPopped := 0;
end;

destructor TSafeQueue.Destroy;
begin
  FItems.Free();
  FLock.Free();
  inherited Destroy();
end;

procedure TSafeQueue.Push(const AItem: string);
begin
  FLock.Enter();
  try
    FItems.Add(AItem);
    Inc(FTotalPushed);
  finally
    FLock.Leave();
  end;
end;

function TSafeQueue.TryPop(out AItem: string): Boolean;
begin
  Result := False;
  AItem := '';
  FLock.Enter();
  try
    if FItems.Count > 0 then
    begin
      AItem := FItems.Strings[0];
      FItems.Delete(0);
      Inc(FTotalPopped);
      Result := True;
    end;
  finally
    FLock.Leave();
  end;
end;

function TSafeQueue.PendingCount(): Int;
begin
  FLock.Enter();
  try
    Result := FItems.Count;
  finally
    FLock.Leave();
  end;
end;

constructor TProducerThread.Create(AQueue: TSafeQueue; AWorkerId, ACount: Int32);
begin
  inherited Create(True);
  FreeOnTerminate := False;
  FQueue := AQueue;
  FWorkerId := AWorkerId;
  FCount := ACount;
  Start();
end;

procedure TProducerThread.Execute;
var
  I: Int32;
begin
  for I := 1 to FCount do
  begin
    if Terminated then Break;
    FQueue.Push('job-' + IntToStr(FWorkerId) + '-' + IntToStr(I));
    if (I and 7) = 0 then Sleep(1);
  end;
end;

constructor TConsumerThread.Create(AQueue: TSafeQueue; ADonePtr: Pointer);
begin
  inherited Create(True);
  FreeOnTerminate := False;
  FQueue := AQueue;
  FDoneFlag := ADonePtr;
  FConsumed := 0;
  Start();
end;

procedure TConsumerThread.Execute;
var
  Item: string;
begin
  while True do
  begin
    if FQueue.TryPop(Item) then
      Inc(FConsumed)
    else
    begin
      if (FDoneFlag^ <> 0) and (FQueue.PendingCount() = 0) then Break;
      if Terminated then Break;
      Sleep(1);
    end;
  end;
end;

procedure PoolTaskProc(AArg: Pointer);
var
  St: PSharedBench;
begin
  St := PSharedBench(AArg);
  _AtomicAddInt32(@St^.AtomicTasks, 1);
  _AtomicAddInt64(@St^.AtomicSum64, 100);
end;

procedure ParallelBucketProc(AIndex: Int; AContext: Pointer);
var
  St: PSharedBench;
begin
  St := PSharedBench(AContext);
  St^.ParallelBuckets[AIndex] := Int64(AIndex + 1) * Int64(AIndex + 1);
end;

procedure RunPoolAndAtomicsTest(ATestMode: Boolean);
var
  Pool: TThreadPool;
  St: TSharedBench;
  I: Int;
  ExpectedFor, GotFor: Int64;
begin
  FillByte(St, SizeOf(St), 0);
  Pool := TThreadPool.Create(4);
  try
    for I := 0 to 199 do
      Pool.Submit(@PoolTaskProc, @St);
    Pool.WaitIdle();
    AssertTrue(St.AtomicTasks = 200, 'AtomicTasks expected 200');
    AssertTrue(St.AtomicSum64 = 20000, 'AtomicSum64 expected 20000');

    Pool.ParallelFor(0, 63, @ParallelBucketProc, @St);
    ExpectedFor := 0;
    GotFor := 0;
    for I := 0 to 63 do
    begin
      ExpectedFor := ExpectedFor + Int64(I + 1) * Int64(I + 1);
      GotFor := GotFor + St.ParallelBuckets[I];
    end;
    AssertTrue(GotFor = ExpectedFor, 'ParallelFor square sum match');
    if not ATestMode then
      WriteLn('Pool workers=', Pool.WorkerCount, ', Tasks=', St.AtomicTasks, ', ParallelForSum=', GotFor);
  finally
    Pool.Free();
  end;
end;

procedure RunProducerConsumerTest(ATestMode: Boolean);
var
  Q: TSafeQueue;
  P1, P2: TProducerThread;
  C1, C2: TConsumerThread;
  ProducersDone: Int32;
  TotalConsumed: Int32;
begin
  ProducersDone := 0;
  Q := TSafeQueue.Create();
  P1 := TProducerThread.Create(Q, 1, 60);
  P2 := TProducerThread.Create(Q, 2, 60);
  C1 := TConsumerThread.Create(Q, @ProducersDone);
  C2 := TConsumerThread.Create(Q, @ProducersDone);
  try
    P1.WaitFor();
    P2.WaitFor();
    _AtomicAddInt32(@ProducersDone, 1);
    C1.WaitFor();
    C2.WaitFor();
    TotalConsumed := C1.Consumed + C2.Consumed;
    AssertTrue(Q.TotalPushed = 120, 'TotalPushed expected 120');
    AssertTrue(Q.TotalPopped = 120, 'TotalPopped expected 120');
    AssertTrue(TotalConsumed = 120, 'Consumers total expected 120');
    AssertTrue(Q.PendingCount() = 0, 'Queue empty after join');
    if not ATestMode then
      WriteLn('Producer/Consumer: pushed=', Q.TotalPushed, ', c1=', C1.Consumed, ', c2=', C2.Consumed);
  finally
    C2.Free();
    C1.Free();
    P2.Free();
    P1.Free();
    Q.Free();
  end;
end;

procedure RunMain;
var
  SW: TStopwatch;
  TestMode: Boolean;
  I: Int;
begin
  TestMode := False;
  for I := 1 to ParamCount() do
    if SameText(ParamStr(I), '--test') then TestMode := True;

  SW := TStopwatch.StartNew();
  try
    RunPoolAndAtomicsTest(TestMode);
    RunProducerConsumerTest(TestMode);
    SW.Stop();
    WriteLn('[PASS] 32_sync_async_concurrency OK (', Round(SW.ElapsedMs()), ' ms)');
  finally
    SW.Free();
  end;
end;

begin
  RunMain();
end.
