{
  Verification test for features adopted from upstream graemeg/blaise:
  Round #1 (faaf9818 -> 3624e9d8):
  - IO.Channels (positioned & durable file I/O + advisory lock)
  - Sync.Atomics (C11 atomic operations)
  - Security.Crypto (Sha384Hex, HmacSha384Hex, HmacSha512Hex, THmac incremental)
  - [Weak] reference zeroing upon owner release (0 leaks under --debug)
  Round #2 (3624e9d8 -> v0.17.0 a95836ec):
  - Store-before-release (destructor observes new value before old is released)
  - [Weak] loop variable in for..in
  - ClassName / ClassType on class references (class of)
  - UInt64 bit patterns above High(Int64) in array constants
}
program TestUpstreamSync;

uses
  SysUtils,
  Generics.Collections,
  IO.Files,
  IO.Channels,
  Sync.Atomics,
  Security.Crypto,
  Security.Random,
  Security.Kdf,
  Security.Gcm;

type
  TWeakTarget = class
  private
    FTag: string;
  public
    constructor Create(const ATag: string);
    property Tag: string read FTag;
  end;

  TWeakHolder = class
  private
    [Weak] FRef: TWeakTarget;
  public
    procedure SetRef(AObj: TWeakTarget);
    function IsAlive: Boolean;
  end;

  TWeakTargetClass = class of TWeakTarget;

  TStoreOrderObj = class
  private
    FName: string;
  public
    constructor Create(const AName: string);
    destructor Destroy; override;
    property Name: string read FName;
  end;

var
  GStoreOrderSlot: TStoreOrderObj;
  GSawSlotInDestroy: string;

constructor TStoreOrderObj.Create(const AName: string);
begin
  inherited Create();
  FName := AName;
end;

destructor TStoreOrderObj.Destroy;
begin
  if GStoreOrderSlot = nil then
    GSawSlotInDestroy := '<nil>'
  else
    GSawSlotInDestroy := GStoreOrderSlot.Name;
  inherited Destroy();
end;

constructor TWeakTarget.Create(const ATag: string);
begin
  inherited Create();
  FTag := ATag;
end;

procedure TWeakHolder.SetRef(AObj: TWeakTarget);
begin
  FRef := AObj;
end;

function TWeakHolder.IsAlive: Boolean;
begin
  Result := FRef <> nil;
end;

procedure AssertTrue(ACond: Boolean; const AMsg: string);
begin
  if not ACond then
  begin
    WriteLn(StdErr, '[FAIL] ', AMsg);
    Halt(1);
  end;
end;

procedure TestIOChannels;
var
  Path, Payload, Back: string;
  Ch: TFileChannel;
  Got: Int;
begin
  Path := GetTempFileName(GetTempDir(), 'blaise_ch_');
  if FileExists(Path) then
    DeleteFile(Path);
  Payload := 'hello-channel';
  SetLength(Back, Length(Payload));
  Ch := TFileChannel.Create(Path, caReadWrite, cdOpenOrCreate);
  try
    AssertTrue(Ch.TryLock(True), 'IO.Channels TryLock exclusive');
    Ch.WriteAt(16, Pointer(Payload), Length(Payload));
    Ch.Sync(False);
    AssertTrue(Ch.Size() = 16 + Length(Payload), 'IO.Channels Size after WriteAt');
    Got := Ch.ReadAt(16, Pointer(Back), Length(Payload));
    AssertTrue(Got = Length(Payload), 'IO.Channels ReadAt count');
    AssertTrue(Back = Payload, 'IO.Channels ReadAt content');
    Ch.Truncate(10);
    AssertTrue(Ch.Size() = 10, 'IO.Channels Truncate');
    Ch.Unlock();
    Ch.Close();
  finally
    Ch.Free();
    if FileExists(Path) then
      DeleteFile(Path);
  end;
  WriteLn('[PASS] IO.Channels');
end;

procedure TestSyncAtomics;
var
  A32: TAtomicInt32;
  Expected: Int32;
  Prev: Int32;
begin
  A32.Store(10, moRelease);
  AssertTrue(A32.Load(moAcquire) = 10, 'Sync.Atomics Store/Load');
  Prev := A32.Exchange(25, moAcqRel);
  AssertTrue(Prev = 10, 'Sync.Atomics Exchange prev');
  AssertTrue(A32.Load(moSeqCst) = 25, 'Sync.Atomics Exchange new');
  Expected := 25;
  AssertTrue(A32.CompareExchange(Expected, 42, moSeqCst), 'Sync.Atomics CAS success');
  AssertTrue(A32.Load(moSeqCst) = 42, 'Sync.Atomics CAS value');
  Expected := 99;
  AssertTrue(not A32.CompareExchange(Expected, 100, moSeqCst), 'Sync.Atomics CAS fail');
  AssertTrue(Expected = 42, 'Sync.Atomics CAS observed');
  AtomicFence(moSeqCst);
  WriteLn('[PASS] Sync.Atomics');
end;

procedure TestSecurityCrypto;
var
  S384, H384, H512, HInc: string;
  Mac: THmac;
begin
  S384 := Sha384Hex('abc');
  AssertTrue(
    S384 = 'cb00753f45a35e8bb5a03d699ac65007272c32ab0eded1631a8b605a43ff5bed8086072ba1e7cc2358baeca134c825a7',
    'Security.Crypto Sha384Hex("abc")');
  H384 := HmacSha384Hex('key', 'The quick brown fox jumps over the lazy dog');
  AssertTrue(Length(H384) = 96, 'Security.Crypto HmacSha384Hex len');
  H512 := HmacSha512Hex('key', 'The quick brown fox jumps over the lazy dog');
  AssertTrue(Length(H512) = 128, 'Security.Crypto HmacSha512Hex len');
  Mac := THmac.Create(TSha512Digest, 'key');
  try
    Mac.Update('The quick brown fox ');
    Mac.Update('jumps over the lazy dog');
    HInc := Mac.FinishHex();
  finally
    Mac.Free();
  end;
  AssertTrue(HInc = H512, 'Security.Crypto THmac incremental matches HmacSha512Hex');
  WriteLn('[PASS] Security.Crypto');
end;

procedure TestUpstreamSecurityStack;
var
  Key, Nonce, Salt, Derived, Plain, Sealed, Opened: string;
  G: TAesGcm;
begin
  Key := Security.Random.RandomBytes(32);
  Nonce := Security.Random.RandomBytes(12);
  Salt := Security.Random.RandomBytes(16);
  AssertTrue(Length(Key) = 32, 'Security.Random 32-byte key');
  Derived := Security.Kdf.Hkdf(TSha256Digest, Salt, Key, 'blaise2-test', 32);
  AssertTrue(Length(Derived) = 32, 'Security.Kdf Hkdf 32-byte output');
  Plain := 'Authenticated Win64 payload';
  G := TAesGcm.Create(Derived);
  try
    Sealed := G.Seal(Nonce, 'hdr', Plain);
    AssertTrue(G.Open(Nonce, 'hdr', Sealed, Opened), 'Security.Gcm Open valid');
    AssertTrue(Opened = Plain, 'Security.Gcm plaintext roundtrip');
    AssertTrue(not G.Open(Nonce, 'bad', Sealed, Opened), 'Security.Gcm reject bad AAD');
  finally
    G.Free();
  end;
  WriteLn('[PASS] Security.{Random, Kdf, Gcm}');
end;

procedure TestWeakRefs;
var
  Holder: TWeakHolder;
  Obj: TWeakTarget;
begin
  Holder := TWeakHolder.Create();
  try
    Obj := TWeakTarget.Create('demo');
    Holder.SetRef(Obj);
    AssertTrue(Holder.IsAlive(), 'Weak ref alive while owner holds ref');
    Obj := nil;
    AssertTrue(not Holder.IsAlive(), 'Weak ref cleared after owner released');
  finally
    Holder.Free();
  end;
  WriteLn('[PASS] [Weak] atomic zeroing');
end;

procedure TestV017StoreBeforeRelease;
begin
  GSawSlotInDestroy := '';
  GStoreOrderSlot := TStoreOrderObj.Create('first');
  GStoreOrderSlot := TStoreOrderObj.Create('second');
  AssertTrue(GSawSlotInDestroy = 'second',
    'v0.17 store-before-release sees new value on replace (got ' + GSawSlotInDestroy + ')');
  GSawSlotInDestroy := '';
  GStoreOrderSlot := nil;
  AssertTrue(GSawSlotInDestroy = '<nil>',
    'v0.17 store-before-release sees nil on clear (got ' + GSawSlotInDestroy + ')');
  WriteLn('[PASS] v0.17 store-before-release');
end;

procedure TestV017WeakForIn;
var
  Items: TList<TWeakTarget>;
  [Weak] W: TWeakTarget;
  Seen: Int;
begin
  Items := TList<TWeakTarget>.Create();
  try
    Items.Add(TWeakTarget.Create('a'));
    Items.Add(TWeakTarget.Create('b'));
    Seen := 0;
    for W in Items do
      if W <> nil then
        Inc(Seen);
    AssertTrue(Seen = 2, 'v0.17 [Weak] for..in sees both items');
    AssertTrue(W <> nil, 'v0.17 [Weak] for..in keeps last alive while list owns it');
    Items.Clear();
    AssertTrue(W = nil, 'v0.17 [Weak] for..in zeroed after list clears');
  finally
    Items.Free();
  end;
  WriteLn('[PASS] v0.17 [Weak] for..in');
end;

procedure TestV017ClassRefAndUInt64Consts;
const
  BIG_U64: array[0..1] of UInt64 = ($8000000000000000, $FFFFFFFFFFFFFFFF);
var
  Cls: TWeakTargetClass;
  Obj: TWeakTarget;
begin
  Cls := TWeakTarget;
  AssertTrue(Cls.ClassName = 'TWeakTarget', 'v0.17 metaclass ClassName');
  AssertTrue(TWeakTarget.ClassName = 'TWeakTarget', 'v0.17 type ClassName');
  Obj := TWeakTarget.Create('c');
  AssertTrue(Cls.ClassType = Obj.ClassType, 'v0.17 metaclass ClassType');
  AssertTrue(BIG_U64[0] = UInt64($8000000000000000), 'v0.17 UInt64 array const high bit');
  AssertTrue(BIG_U64[1] = UInt64($FFFFFFFFFFFFFFFF), 'v0.17 UInt64 array const max');
  WriteLn('[PASS] v0.17 ClassName/ClassType on class ref & UInt64 array consts');
end;

begin
  TestIOChannels();
  TestSyncAtomics();
  TestSecurityCrypto();
  TestUpstreamSecurityStack();
  TestWeakRefs();
  TestV017StoreBeforeRelease();
  TestV017WeakForIn();
  TestV017ClassRefAndUInt64Consts();
  WriteLn('[test_upstream_sync] ALL CHECKS PASSED (0 errors).');
end.
