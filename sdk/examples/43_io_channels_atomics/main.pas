{
  Example 43: Positioned durable file I/O (IO.Channels) & C11 atomics (Sync.Atomics)
  Demonstrates upstream Round #1 additions:
  - IO.Channels: TFileChannel WriteAt / ReadAt / Size / Truncate / Sync / TryLock / Unlock
  - Sync.Atomics: TAtomicInt32 Load / Store / Exchange / CompareExchange / AtomicFence
  - --test self-test mode
}
program IoChannelsAtomicsDemo;

uses
  SysUtils,
  IO.Files,
  IO.Channels,
  Sync.Atomics;

procedure AssertTrue(ACond: Boolean; const AMsg: string);
begin
  if not ACond then
    raise Exception.Create('ASSERT FAILED: ' + AMsg);
end;

procedure RunSelfTest;
var
  Path, Payload, ReadBack: string;
  Ch: TFileChannel;
  Got: Int;
  Counter: TAtomicInt32;
  Prev, Expected: Int32;
begin
  { 1. IO.Channels: positioned writes/reads with advisory lock }
  Path := GetTempFileName(GetTempDir(), 'ex43_ch_');
  if FileExists(Path) then
    DeleteFile(Path);
  Payload := 'PAGE-001:BLAISE';
  SetLength(ReadBack, Length(Payload));
  Ch := TFileChannel.Create(Path, caReadWrite, cdOpenOrCreate);
  try
    AssertTrue(Ch.TryLock(True), 'TryLock exclusive');
    Ch.WriteAt(64, Pointer(Payload), Length(Payload));
    Ch.Sync(False);
    AssertTrue(Ch.Size() = 64 + Length(Payload), 'File size after positioned write');
    Got := Ch.ReadAt(64, Pointer(ReadBack), Length(Payload));
    AssertTrue(Got = Length(Payload), 'ReadAt byte count');
    AssertTrue(ReadBack = Payload, 'ReadAt content match');
    Ch.Truncate(32);
    AssertTrue(Ch.Size() = 32, 'Truncate size');
    Ch.Unlock();
    Ch.Close();
  finally
    Ch.Free();
    if FileExists(Path) then
      DeleteFile(Path);
  end;

  { 2. Sync.Atomics: C11 memory-ordered atomic operations }
  Counter.Store(100, moRelease);
  AssertTrue(Counter.Load(moAcquire) = 100, 'Atomic Store/Load');
  Prev := Counter.Exchange(150, moAcqRel);
  AssertTrue(Prev = 100, 'Atomic Exchange previous');
  Expected := 150;
  AssertTrue(Counter.CompareExchange(Expected, 200, moSeqCst), 'Atomic CAS success');
  AssertTrue(Counter.Load(moSeqCst) = 200, 'Atomic CAS stored');
  Expected := 999;
  AssertTrue(not Counter.CompareExchange(Expected, 300, moSeqCst), 'Atomic CAS mismatch');
  AssertTrue(Expected = 200, 'Atomic CAS observed');
  AtomicFence(moSeqCst);

  WriteLn('[PASS] 43_io_channels_atomics OK');
end;

begin
  if (ParamCount() >= 1) and SameText(ParamStr(1), '--test') then
    RunSelfTest()
  else
    WriteLn('Usage: io_channels_atomics.exe --test');
end.
