{
  Example 38: Crypto Hashing — SHA-1, SHA-256, Base64, RFC 4122 UUID
  Demonstrates:
  - Security.Crypto (Sha1Hex, Sha256Hex — known vectors)
  - Encoding.Base64 (encode/decode round-trip)
  - Uuid (TUuid.RandomUuid, ToString, TryParse — RFC 4122 layout)
  - Time.Stopwatch (elapsed ms reporting)
  - --test self-test mode
}
program CryptoHashingDemo;

uses
  SysUtils,
  Classes,
  Security.Crypto,
  Encoding.Base64,
  Uuid,
  Time.Stopwatch;

procedure AssertTrue(ACond: Boolean; const AMsg: string);
begin
  if not ACond then
    raise Exception.Create('ASSERT FAILED: ' + AMsg);
end;

procedure RunSelfTest;
var
  Sha1, Sha256: string;
  B64, RoundTrip: string;
  Uid: TUuid;
  UidStr: string;
  Parsed: TUuid;
  SW: TStopwatch;
begin
  SW := TStopwatch.StartNew();

  // SHA-1 known vector: sha1("abc") = a9993e364706816aba3e25717850c26c9cd0d89d
  Sha1 := Sha1Hex('abc');
  AssertTrue(Sha1 = 'a9993e364706816aba3e25717850c26c9cd0d89d',
    'SHA-1 known-vector mismatch: ' + Sha1);

  // SHA-256 known vector: sha256("abc") = ba7816bf8f01cfea414140de5dae2223b00361a396177a9cb410ff61f20015ad
  Sha256 := Sha256Hex('abc');
  AssertTrue(Sha256 = 'ba7816bf8f01cfea414140de5dae2223b00361a396177a9cb410ff61f20015ad',
    'SHA-256 known-vector mismatch: ' + Sha256);

  // Base64 encode/decode round-trip
  B64 := Base64Encode('Blaise Object Pascal Win64');
  RoundTrip := Base64Decode(B64);
  AssertTrue(RoundTrip = 'Blaise Object Pascal Win64', 'Base64 round-trip mismatch');

  // RFC 4122 UUID: random v4, canonical 8-4-4-4-12 lowercase text
  Uid := TUuid.RandomUuid();
  UidStr := Uid.ToString();
  AssertTrue(Length(UidStr) = 36, 'UUID string length mismatch');
  AssertTrue((Byte(UidStr[8]) = Ord('-')) and (Byte(UidStr[13]) = Ord('-'))
    and (Byte(UidStr[18]) = Ord('-')) and (Byte(UidStr[23]) = Ord('-')),
    'UUID format mismatch (hyphens)');
  AssertTrue(Uid.Version() = 4, 'UUID version nibble must be 4 (random v4)');

  // TryParse round-trip: canonical string -> TUuid -> back to string
  AssertTrue(TUuid.TryParse(UidStr, Parsed), 'UUID TryParse must succeed');
  AssertTrue(Parsed.Equals(Uid), 'UUID TryParse round-trip mismatch');
  AssertTrue(Parsed.ToString() = UidStr, 'UUID ToString round-trip mismatch');

  SW.Stop();
  WriteLn('[PASS] 38_crypto_hashing OK (', Round(SW.ElapsedMs()), ' ms)');
end;

begin
  if (ParamCount() >= 1) and SameText(ParamStr(1), '--test') then
    RunSelfTest()
  else
    WriteLn('Usage: crypto_hashing.exe --test');
end.
