{
  Example 44: Modern Cryptography — Security (Random, Kdf, Gcm, Crypto)
  Demonstrates upstream Round #1 additions:
  - Security.Random (OS CSPRNG RandomBytes)
  - Security.Kdf (Pbkdf2HmacSha256 and Hkdf)
  - Security.Gcm (TAesGcm AEAD Seal / Open, hardware AES/GHASH info, AAD tamper rejection)
  - Security.Crypto (Sha384Hex, HmacSha512Hex, incremental THmac)
  - --test self-test mode
}
program SecurityGcmKdfDemo;

uses
  SysUtils,
  Security.Crypto,
  Security.Random,
  Security.Kdf,
  Security.Gcm;

procedure AssertTrue(ACond: Boolean; const AMsg: string);
begin
  if not ACond then
    raise Exception.Create('ASSERT FAILED: ' + AMsg);
end;

procedure RunSelfTest;
var
  MasterKey, Salt, DerivedKey, Nonce, Plain, Sealed, Opened: string;
  Gcm: TAesGcm;
  Mac: THmac;
  H512, HInc: string;
begin
  { 1. OS CSPRNG + KDF (PBKDF2 & HKDF) }
  Salt := Security.Random.RandomBytes(16);
  MasterKey := Security.Kdf.Pbkdf2HmacSha256('correct-horse-battery-staple', Salt, 1000, 32);
  AssertTrue(Length(MasterKey) = 32, 'PBKDF2-HMAC-SHA256 32 bytes');
  DerivedKey := Security.Kdf.Hkdf(TSha256Digest, Salt, MasterKey, 'blaise2-gcm-demo-v1', 32);
  AssertTrue(Length(DerivedKey) = 32, 'HKDF-SHA256 32 bytes');

  { 2. AES-256-GCM AEAD Seal / Open + tamper detection }
  Nonce := Security.Random.RandomBytes(12);
  Plain := 'Top-secret Win64 SDK message';
  Gcm := TAesGcm.Create(DerivedKey);
  try
    Sealed := Gcm.Seal(Nonce, 'hdr-v1', Plain);
    AssertTrue(Gcm.Open(Nonce, 'hdr-v1', Sealed, Opened), 'AES-GCM Open valid');
    AssertTrue(Opened = Plain, 'AES-GCM roundtrip plaintext');
    AssertTrue(not Gcm.Open(Nonce, 'hdr-v2', Sealed, Opened), 'AES-GCM rejects tampered AAD');
    WriteLn('Hardware AES=', Gcm.UsesHardwareAes(), ' GHASH=', Gcm.UsesHardwareGhash());
  finally
    Gcm.Free();
  end;

  { 3. SHA-384 & incremental THmac-SHA512 }
  AssertTrue(Length(Sha384Hex('blaise2')) = 96, 'SHA-384 hex length');
  H512 := HmacSha512Hex(DerivedKey, Plain);
  Mac := THmac.Create(TSha512Digest, DerivedKey);
  try
    Mac.Update('Top-secret ');
    Mac.Update('Win64 SDK message');
    HInc := Mac.FinishHex();
  finally
    Mac.Free();
  end;
  AssertTrue(HInc = H512, 'THmac incremental equals HmacSha512Hex');

  WriteLn('[PASS] 44_security_gcm_kdf OK');
end;

begin
  if (ParamCount() >= 1) and SameText(ParamStr(1), '--test') then
    RunSelfTest()
  else
    WriteLn('Usage: security_gcm_kdf.exe --test');
end.
