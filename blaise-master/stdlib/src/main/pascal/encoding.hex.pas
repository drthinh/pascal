{
  Encoding.Hex - Fast hexadecimal encoding and decoding for bytes and UTF-8 strings.
}
unit Encoding.Hex;

interface

type
  THexBytes = array of UInt8;

{ Encode byte buffer or raw bytes of a string into lowercase (or uppercase) hex. }
function BytesToHex(const ABytes: array of UInt8; AUpperCase: Boolean = False): string;
function HexToBytes(const AHex: string; out ABytes: THexBytes): Boolean;
function HexEncode(const AData: string; AUpperCase: Boolean = False): string;
function HexDecode(const AHex: string): string;
function IsValidHex(const AHex: string): Boolean;

implementation

uses
  StrUtils;

const
  HEX_LOWER = '0123456789abcdef';
  HEX_UPPER = '0123456789ABCDEF';

function HexNibbleVal(B: UInt8): Int32;
begin
  if (B >= 48) and (B <= 57) then Exit(B - 48);
  if (B >= 65) and (B <= 70) then Exit(B - 65 + 10);
  if (B >= 97) and (B <= 102) then Exit(B - 97 + 10);
  Result := -1;
end;

function BytesToHex(const ABytes: array of UInt8; AUpperCase: Boolean = False): string;
var
  SB: TStringBuilder;
  I, N: Int;
  Tab: string;
  V: UInt8;
begin
  N := Length(ABytes);
  if N = 0 then Exit('');
  if AUpperCase then Tab := HEX_UPPER else Tab := HEX_LOWER;
  SB := TStringBuilder.Create();
  try
    for I := 0 to N - 1 do
    begin
      V := ABytes[I];
      SB.AppendByte(UInt8(Tab[(V shr 4) and $0F]));
      SB.AppendByte(UInt8(Tab[V and $0F]));
    end;
    Result := SB.ToString();
  finally
    SB.Free();
  end;
end;

function HexEncode(const AData: string; AUpperCase: Boolean = False): string;
var
  SB: TStringBuilder;
  I, N: Int;
  Tab: string;
  V: UInt8;
begin
  N := Length(AData);
  if N = 0 then Exit('');
  if AUpperCase then Tab := HEX_UPPER else Tab := HEX_LOWER;
  SB := TStringBuilder.Create();
  try
    for I := 0 to N - 1 do
    begin
      V := UInt8(AData[I]);
      SB.AppendByte(UInt8(Tab[(V shr 4) and $0F]));
      SB.AppendByte(UInt8(Tab[V and $0F]));
    end;
    Result := SB.ToString();
  finally
    SB.Free();
  end;
end;

function IsValidHex(const AHex: string): Boolean;
var
  I, N: Int;
begin
  N := Length(AHex);
  if (N = 0) or ((N and 1) <> 0) then Exit(N = 0);
  for I := 0 to N - 1 do
    if HexNibbleVal(UInt8(AHex[I])) < 0 then Exit(False);
  Result := True;
end;

function HexToBytes(const AHex: string; out ABytes: THexBytes): Boolean;
var
  I, N, OutIdx: Int;
  HiN, LoN: Int32;
begin
  SetLength(ABytes, 0);
  N := Length(AHex);
  if (N and 1) <> 0 then Exit(False);
  if N = 0 then Exit(True);
  SetLength(ABytes, N div 2);
  OutIdx := 0;
  I := 0;
  while I < N do
  begin
    HiN := HexNibbleVal(UInt8(AHex[I]));
    LoN := HexNibbleVal(UInt8(AHex[I + 1]));
    if (HiN < 0) or (LoN < 0) then
    begin
      SetLength(ABytes, 0);
      Exit(False);
    end;
    ABytes[OutIdx] := UInt8((HiN shl 4) or LoN);
    Inc(OutIdx);
    I := I + 2;
  end;
  Result := True;
end;

function HexDecode(const AHex: string): string;
var
  SB: TStringBuilder;
  I, N: Int;
  HiN, LoN: Int32;
begin
  N := Length(AHex);
  if N < 2 then Exit('');
  SB := TStringBuilder.Create();
  try
    I := 0;
    while I + 1 < N do
    begin
      HiN := HexNibbleVal(UInt8(AHex[I]));
      LoN := HexNibbleVal(UInt8(AHex[I + 1]));
      if (HiN < 0) or (LoN < 0) then Break;
      SB.AppendByte(UInt8((HiN shl 4) or LoN));
      I := I + 2;
    end;
    Result := SB.ToString();
  finally
    SB.Free();
  end;
end;

end.
