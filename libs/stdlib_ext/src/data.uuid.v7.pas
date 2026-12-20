{
  Blaise Windows x64 SDK - Data.Uuid.V7
  Clean-room RFC 9562 time-ordered UUID v7 extension complementing upstream Uuid (v4).
}
unit Data.Uuid.V7;

interface

uses
  Uuid;

{ Generate a fresh RFC 9562 time-ordered UUID v7 (48-bit Unix epoch ms + CSPRNG bits). }
function UuidV7(): TUuid;

{ Generate a UUID v7 directly in canonical lowercase '8-4-4-4-12' string form. }
function UuidV7String(): string;

{ Extract the embedded 48-bit Unix epoch millisecond timestamp from a UUID v7. }
function UuidV7TimestampMs(const AU: TUuid): Int64;

implementation

uses
  Security.Random;

type
  TFileTimeRec = record
    DwLowDateTime: UInt32;
    DwHighDateTime: UInt32;
  end;

procedure uv7_GetSystemTimeAsFileTime(ALpFt: Pointer); cdecl;
external 'kernel32' name 'GetSystemTimeAsFileTime';

function CurrentUnixTimeMs(): Int64;
var
  FT: TFileTimeRec;
  T100ns: UInt64;
const
  EPOCH_DIFF_100NS: UInt64 = 116444736000000000;
begin
  FT.DwLowDateTime := 0;
  FT.DwHighDateTime := 0;
  uv7_GetSystemTimeAsFileTime(@FT);
  T100ns := (UInt64(FT.DwHighDateTime) shl 32) or UInt64(FT.DwLowDateTime);
  if T100ns < EPOCH_DIFF_100NS then Exit(0);
  Result := Int64((T100ns - EPOCH_DIFF_100NS) div 10000);
end;

function UuidV7(): TUuid;
var
  Ms: Int64;
  Rand: string;
  Raw: string;
  B6, B8: UInt8;
  I: Int;
begin
  Ms := CurrentUnixTimeMs();
  Rand := RandomBytes(10);
  SetLength(Raw, 16);
  Raw[0] := Chr(UInt8((Ms shr 40) and $FF));
  Raw[1] := Chr(UInt8((Ms shr 32) and $FF));
  Raw[2] := Chr(UInt8((Ms shr 24) and $FF));
  Raw[3] := Chr(UInt8((Ms shr 16) and $FF));
  Raw[4] := Chr(UInt8((Ms shr 8) and $FF));
  Raw[5] := Chr(UInt8(Ms and $FF));
  B6 := ($70 or (UInt8(Rand[0]) and $0F));
  Raw[6] := Chr(B6);
  Raw[7] := Rand[1];
  B8 := ($80 or (UInt8(Rand[2]) and $3F));
  Raw[8] := Chr(B8);
  for I := 3 to 9 do
    Raw[6 + I] := Rand[I];
  Result := TUuid.FromBytes(Raw);
end;

function UuidV7String(): string;
begin
  Result := UuidV7().ToString();
end;

function UuidV7TimestampMs(const AU: TUuid): Int64;
var
  Raw: string;
begin
  Raw := AU.ToBytes();
  if Length(Raw) < 6 then Exit(0);
  Result :=
    (Int64(UInt8(Raw[0])) shl 40) or
    (Int64(UInt8(Raw[1])) shl 32) or
    (Int64(UInt8(Raw[2])) shl 24) or
    (Int64(UInt8(Raw[3])) shl 16) or
    (Int64(UInt8(Raw[4])) shl 8) or
    Int64(UInt8(Raw[5]));
end;

end.
