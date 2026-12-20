{
  Delphi 2010+ Compatibility Facade - System.Hash (THashSHA1, THashSHA2, THashMD5)
  Clean-room wrapper over Security.Crypto.
}
unit System.Hash;

interface

type
  THashMD5 = class
  public
    static function GetHashString(const AData: string): string;
    static function GetHMAC(const AData, AKey: string): string;
  end;

  THashSHA1 = class
  public
    static function GetHashString(const AData: string): string;
    static function GetHashStringFromFile(const AFileName: string): string;
  end;

  THashSHA2 = class
  public
    static function GetHashString(const AData: string): string;
    static function GetHashString384(const AData: string): string;
    static function GetHashString512(const AData: string): string;
    static function GetHashStringFromFile(const AFileName: string): string;
    static function GetHMAC(const AData, AKey: string): string;
    static function GetHMAC384(const AData, AKey: string): string;
    static function GetHMAC512(const AData, AKey: string): string;
  end;

implementation

uses
  Security.Crypto;

static function THashMD5.GetHashString(const AData: string): string;
begin
  Result := Security.Crypto.Md5Hex(AData);
end;

static function THashMD5.GetHMAC(const AData, AKey: string): string;
var
  KeyBlock, IPad, OPad, InnerRaw: string;
  I: Int;
  B: UInt8;
  Hex: string;
const
  HEX_CHARS = '0123456789abcdef';
begin
  if Length(AKey) > 64 then
    KeyBlock := Security.Crypto.Md5(AKey)
  else
    KeyBlock := AKey;
  IPad := '';
  OPad := '';
  for I := 0 to 63 do
  begin
    if I < Length(KeyBlock) then B := UInt8(KeyBlock[I])
    else B := 0;
    IPad := IPad + Chr(B xor $36);
    OPad := OPad + Chr(B xor $5C);
  end;
  InnerRaw := Security.Crypto.Md5(OPad + Security.Crypto.Md5(IPad + AData));
  Hex := '';
  for I := 0 to Length(InnerRaw) - 1 do
  begin
    B := UInt8(InnerRaw[I]);
    Hex := Hex + Chr(HEX_CHARS[B shr 4]) + Chr(HEX_CHARS[B and $F]);
  end;
  Result := Hex;
end;

static function THashSHA1.GetHashString(const AData: string): string;
begin
  Result := Security.Crypto.Sha1Hex(AData);
end;

static function THashSHA1.GetHashStringFromFile(const AFileName: string): string;
begin
  Result := Security.Crypto.Sha1FileHex(AFileName);
end;

static function THashSHA2.GetHashString(const AData: string): string;
begin
  Result := Security.Crypto.Sha256Hex(AData);
end;

static function THashSHA2.GetHashString384(const AData: string): string;
begin
  Result := Security.Crypto.Sha384Hex(AData);
end;

static function THashSHA2.GetHashString512(const AData: string): string;
begin
  Result := Security.Crypto.Sha512Hex(AData);
end;

static function THashSHA2.GetHashStringFromFile(const AFileName: string): string;
begin
  Result := Security.Crypto.Sha256FileHex(AFileName);
end;

static function THashSHA2.GetHMAC(const AData, AKey: string): string;
begin
  Result := Security.Crypto.HmacSha256Hex(AKey, AData);
end;

static function THashSHA2.GetHMAC384(const AData, AKey: string): string;
begin
  Result := Security.Crypto.HmacSha384Hex(AKey, AData);
end;

static function THashSHA2.GetHMAC512(const AData, AKey: string): string;
begin
  Result := Security.Crypto.HmacSha512Hex(AKey, AData);
end;

end.
