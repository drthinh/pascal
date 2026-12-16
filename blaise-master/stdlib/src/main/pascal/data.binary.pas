{
  Data.Binary - Endian-aware binary buffer writer and reader (little/big endian, varint, strings).
}
unit Data.Binary;

interface

uses
  SysUtils;

type
  TEndianness = (enLittle, enBig);
  TBinaryBytes = array of UInt8;
  EBinaryReadError = class(Exception);

  TBinaryWriter = class
  private
    FEndian: TEndianness;
    FData: TBinaryBytes;
    FLen: Int;
    FCap: Int;
    procedure EnsureCap(AExtra: Int);
    procedure SetEndian(AValue: TEndianness);
  public
    constructor Create(AEndian: TEndianness = enLittle; AInitialCap: Int = 256);
    destructor Destroy; override;
    procedure Clear;
    procedure WriteUInt8(AValue: UInt8);
    procedure WriteUInt16(AValue: UInt16);
    procedure WriteInt16(AValue: Int16);
    procedure WriteUInt32(AValue: UInt32);
    procedure WriteInt32(AValue: Int32);
    procedure WriteUInt64(AValue: UInt64);
    procedure WriteInt64(AValue: Int64);
    procedure WriteFloat32(AValue: Float32);
    procedure WriteFloat64(AValue: Float64);
    procedure WriteVarUInt(AValue: UInt64);
    procedure WriteBytes(const ABytes: array of UInt8);
    procedure WriteRawString(const S: string);
    procedure WriteLengthString(const S: string);
    function ToBytes(): TBinaryBytes;
    function ToString(): string;

    property Size: Int read FLen;
    property Endian: TEndianness read FEndian write SetEndian;
  end;

  TBinaryReader = class
  private
    FEndian: TEndianness;
    FData: TBinaryBytes;
    FPos: Int;
    function Remain(): Int;
    procedure Require(ANeed: Int);
  public
    constructor Create(const ABytes: array of UInt8; AEndian: TEndianness = enLittle);
    constructor CreateFromString(const AData: string; AEndian: TEndianness = enLittle);
    destructor Destroy; override;
    procedure Reset;
    procedure Seek(APos: Int);
    function Eof(): Boolean;
    function ReadUInt8(): UInt8;
    function ReadUInt16(): UInt16;
    function ReadInt16(): Int16;
    function ReadUInt32(): UInt32;
    function ReadInt32(): Int32;
    function ReadUInt64(): UInt64;
    function ReadInt64(): Int64;
    function ReadFloat32(): Float32;
    function ReadFloat64(): Float64;
    function ReadVarUInt(): UInt64;
    function ReadBytes(ACount: Int): TBinaryBytes;
    function ReadLengthString(): string;

    property Position: Int read FPos;
    property Remaining: Int read Remain;
    property Endian: TEndianness read FEndian write FEndian;
  end;

implementation

type
  PUInt32Ptr = ^UInt32;
  PUInt64Ptr = ^UInt64;
  PFloat32Ptr = ^Float32;
  PFloat64Ptr = ^Float64;

constructor TBinaryWriter.Create(AEndian: TEndianness = enLittle; AInitialCap: Int = 256);
begin
  inherited Create();
  FEndian := AEndian;
  FLen := 0;
  if AInitialCap < 16 then FCap := 16 else FCap := AInitialCap;
  SetLength(FData, FCap);
end;

destructor TBinaryWriter.Destroy;
begin
  SetLength(FData, 0);
  inherited Destroy();
end;

procedure TBinaryWriter.SetEndian(AValue: TEndianness);
begin
  FEndian := AValue;
end;

procedure TBinaryWriter.EnsureCap(AExtra: Int);
var
  Need, NewCap: Int;
begin
  Need := FLen + AExtra;
  if Need <= FCap then Exit;
  NewCap := FCap;
  if NewCap < 16 then NewCap := 16;
  while NewCap < Need do
    NewCap := NewCap * 2;
  SetLength(FData, NewCap);
  FCap := NewCap;
end;

procedure TBinaryWriter.Clear;
begin
  FLen := 0;
end;

procedure TBinaryWriter.WriteUInt8(AValue: UInt8);
begin
  EnsureCap(1);
  FData[FLen] := AValue;
  Inc(FLen);
end;

procedure TBinaryWriter.WriteUInt16(AValue: UInt16);
begin
  EnsureCap(2);
  if FEndian = enLittle then
  begin
    FData[FLen] := UInt8(AValue and $FF);
    FData[FLen + 1] := UInt8((AValue shr 8) and $FF);
  end
  else
  begin
    FData[FLen] := UInt8((AValue shr 8) and $FF);
    FData[FLen + 1] := UInt8(AValue and $FF);
  end;
  FLen := FLen + 2;
end;

procedure TBinaryWriter.WriteInt16(AValue: Int16);
begin
  WriteUInt16(UInt16(AValue));
end;

procedure TBinaryWriter.WriteUInt32(AValue: UInt32);
begin
  EnsureCap(4);
  if FEndian = enLittle then
  begin
    FData[FLen]     := UInt8(AValue and $FF);
    FData[FLen + 1] := UInt8((AValue shr 8) and $FF);
    FData[FLen + 2] := UInt8((AValue shr 16) and $FF);
    FData[FLen + 3] := UInt8((AValue shr 24) and $FF);
  end
  else
  begin
    FData[FLen]     := UInt8((AValue shr 24) and $FF);
    FData[FLen + 1] := UInt8((AValue shr 16) and $FF);
    FData[FLen + 2] := UInt8((AValue shr 8) and $FF);
    FData[FLen + 3] := UInt8(AValue and $FF);
  end;
  FLen := FLen + 4;
end;

procedure TBinaryWriter.WriteInt32(AValue: Int32);
begin
  WriteUInt32(UInt32(AValue));
end;

procedure TBinaryWriter.WriteUInt64(AValue: UInt64);
var
  I: Int;
begin
  EnsureCap(8);
  for I := 0 to 7 do
  begin
    if FEndian = enLittle then
      FData[FLen + I] := UInt8((AValue shr (I * 8)) and $FF)
    else
      FData[FLen + I] := UInt8((AValue shr ((7 - I) * 8)) and $FF);
  end;
  FLen := FLen + 8;
end;

procedure TBinaryWriter.WriteInt64(AValue: Int64);
begin
  WriteUInt64(UInt64(AValue));
end;

procedure TBinaryWriter.WriteFloat32(AValue: Float32);
var
  Bits: UInt32;
  P: PUInt32Ptr;
begin
  P := PUInt32Ptr(@AValue);
  Bits := P^;
  WriteUInt32(Bits);
end;

procedure TBinaryWriter.WriteFloat64(AValue: Float64);
var
  Bits: UInt64;
  P: PUInt64Ptr;
begin
  P := PUInt64Ptr(@AValue);
  Bits := P^;
  WriteUInt64(Bits);
end;

procedure TBinaryWriter.WriteVarUInt(AValue: UInt64);
var
  V: UInt64;
  B: UInt8;
begin
  V := AValue;
  repeat
    B := UInt8(V and $7F);
    V := V shr 7;
    if V <> 0 then B := B or $80;
    WriteUInt8(B);
  until V = 0;
end;

procedure TBinaryWriter.WriteBytes(const ABytes: array of UInt8);
var
  I, N: Int;
begin
  N := Length(ABytes);
  if N <= 0 then Exit;
  EnsureCap(N);
  for I := 0 to N - 1 do
    FData[FLen + I] := ABytes[I];
  FLen := FLen + N;
end;

procedure TBinaryWriter.WriteRawString(const S: string);
var
  I, N: Int;
begin
  N := Length(S);
  if N <= 0 then Exit;
  EnsureCap(N);
  for I := 0 to N - 1 do
    FData[FLen + I] := UInt8(S[I]);
  FLen := FLen + N;
end;

procedure TBinaryWriter.WriteLengthString(const S: string);
begin
  WriteVarUInt(UInt64(Length(S)));
  WriteRawString(S);
end;

function TBinaryWriter.ToBytes(): TBinaryBytes;
var
  I: Int;
begin
  SetLength(Result, FLen);
  for I := 0 to FLen - 1 do
    Result[I] := FData[I];
end;

function TBinaryWriter.ToString(): string;
var
  I: Int;
  P: ^UInt8;
begin
  if FLen <= 0 then Exit('');
  SetLength(Result, FLen);
  P := Pointer(Result);
  for I := 0 to FLen - 1 do
    (P + I)^ := FData[I];
end;

constructor TBinaryReader.Create(const ABytes: array of UInt8; AEndian: TEndianness = enLittle);
var
  I, N: Int;
begin
  inherited Create();
  FEndian := AEndian;
  FPos := 0;
  N := Length(ABytes);
  SetLength(FData, N);
  for I := 0 to N - 1 do
    FData[I] := ABytes[I];
end;

constructor TBinaryReader.CreateFromString(const AData: string; AEndian: TEndianness = enLittle);
var
  I, N: Int;
begin
  inherited Create();
  FEndian := AEndian;
  FPos := 0;
  N := Length(AData);
  SetLength(FData, N);
  for I := 0 to N - 1 do
    FData[I] := UInt8(AData[I]);
end;

destructor TBinaryReader.Destroy;
begin
  SetLength(FData, 0);
  inherited Destroy();
end;

function TBinaryReader.Remain(): Int;
begin
  Result := Length(FData) - FPos;
end;

procedure TBinaryReader.Require(ANeed: Int);
begin
  if FPos + ANeed > Length(FData) then
    raise EBinaryReadError.Create('Binary reader reached end of buffer');
end;

procedure TBinaryReader.Reset;
begin
  FPos := 0;
end;

procedure TBinaryReader.Seek(APos: Int);
begin
  if (APos < 0) or (APos > Length(FData)) then
    raise EBinaryReadError.Create('Binary reader seek out of bounds');
  FPos := APos;
end;

function TBinaryReader.Eof(): Boolean;
begin
  Result := FPos >= Length(FData);
end;

function TBinaryReader.ReadUInt8(): UInt8;
begin
  Require(1);
  Result := FData[FPos];
  Inc(FPos);
end;

function TBinaryReader.ReadUInt16(): UInt16;
begin
  Require(2);
  if FEndian = enLittle then
    Result := UInt16(FData[FPos]) or (UInt16(FData[FPos + 1]) shl 8)
  else
    Result := (UInt16(FData[FPos]) shl 8) or UInt16(FData[FPos + 1]);
  FPos := FPos + 2;
end;

function TBinaryReader.ReadInt16(): Int16;
begin
  Result := Int16(ReadUInt16());
end;

function TBinaryReader.ReadUInt32(): UInt32;
begin
  Require(4);
  if FEndian = enLittle then
    Result := UInt32(FData[FPos]) or (UInt32(FData[FPos + 1]) shl 8) or
              (UInt32(FData[FPos + 2]) shl 16) or (UInt32(FData[FPos + 3]) shl 24)
  else
    Result := (UInt32(FData[FPos]) shl 24) or (UInt32(FData[FPos + 1]) shl 16) or
              (UInt32(FData[FPos + 2]) shl 8) or UInt32(FData[FPos + 3]);
  FPos := FPos + 4;
end;

function TBinaryReader.ReadInt32(): Int32;
begin
  Result := Int32(ReadUInt32());
end;

function TBinaryReader.ReadUInt64(): UInt64;
var
  I: Int;
begin
  Require(8);
  Result := 0;
  for I := 0 to 7 do
  begin
    if FEndian = enLittle then
      Result := Result or (UInt64(FData[FPos + I]) shl (I * 8))
    else
      Result := Result or (UInt64(FData[FPos + I]) shl ((7 - I) * 8));
  end;
  FPos := FPos + 8;
end;

function TBinaryReader.ReadInt64(): Int64;
begin
  Result := Int64(ReadUInt64());
end;

function TBinaryReader.ReadFloat32(): Float32;
var
  Bits: UInt32;
  P: PFloat32Ptr;
begin
  Bits := ReadUInt32();
  P := PFloat32Ptr(@Bits);
  Result := P^;
end;

function TBinaryReader.ReadFloat64(): Float64;
var
  Bits: UInt64;
  P: PFloat64Ptr;
begin
  Bits := ReadUInt64();
  P := PFloat64Ptr(@Bits);
  Result := P^;
end;

function TBinaryReader.ReadVarUInt(): UInt64;
var
  Shift: Int;
  B: UInt8;
begin
  Result := 0;
  Shift := 0;
  while True do
  begin
    B := ReadUInt8();
    Result := Result or (UInt64(B and $7F) shl Shift);
    if (B and $80) = 0 then Break;
    Shift := Shift + 7;
    if Shift >= 64 then
      raise EBinaryReadError.Create('Malformed VarUInt encoding');
  end;
end;

function TBinaryReader.ReadBytes(ACount: Int): TBinaryBytes;
var
  I: Int;
begin
  if ACount <= 0 then
  begin
    SetLength(Result, 0);
    Exit;
  end;
  Require(ACount);
  SetLength(Result, ACount);
  for I := 0 to ACount - 1 do
    Result[I] := FData[FPos + I];
  FPos := FPos + ACount;
end;

function TBinaryReader.ReadLengthString(): string;
var
  Len, I: Int;
  P: ^UInt8;
begin
  Len := Int(ReadVarUInt());
  if Len <= 0 then Exit('');
  Require(Len);
  SetLength(Result, Len);
  P := Pointer(Result);
  for I := 0 to Len - 1 do
    (P + I)^ := FData[FPos + I];
  FPos := FPos + Len;
end;

end.
