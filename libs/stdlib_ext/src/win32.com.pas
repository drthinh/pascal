{
  Blaise Windows x64 SDK - win32.com
  Clean-room Win64 COM / OLE Automation helpers over ole32.dll and oleaut32.dll.
}
unit win32.com;

interface

uses
  SysUtils;

const
  COINIT_MULTITHREADED = $0;
  COINIT_APARTMENTTHREADED = $2;
  CLSCTX_INPROC_SERVER = $1;
  CLSCTX_LOCAL_SERVER = $4;
  CLSCTX_ALL = $17;
  S_OK = 0;
  S_FALSE = 1;
  RPC_E_CHANGED_MODE = -2147417850;

type
  TComGuid = packed record
    D1: UInt32;
    D2: UInt16;
    D3: UInt16;
    D4: array[0..7] of UInt8;
  end;

  EComError = class (Exception)
  private
    FErrorCode: Int32;
  public
    constructor Create(const AMessage: string; AErrorCode: Int32 = 0);
    property ErrorCode: Int32 read FErrorCode;
  end;

  TComSession = class
  private
    FInitialized: Boolean;
    FLastHResult: Int32;
  public
    constructor Create(ACoInitFlags: UInt32 = COINIT_APARTMENTTHREADED);
    destructor Destroy; override;

    function CreateInstance(const AClsid, AIid: TComGuid;
      AClsCtx: UInt32 = CLSCTX_ALL; out AOutPtr: Pointer): Int32;

    property Initialized: Boolean read FInitialized;
    property LastHResult: Int32 read FLastHResult;
  end;

function ComSucceeded(AHr: Int32): Boolean;
procedure ComCheck(AHr: Int32);
function CreateComGuid(): TComGuid;
function GuidToText(const AGuid: TComGuid): string;
function TryProgIdToGuid(const AProgId: string; out AGuid: TComGuid): Boolean;
function ProgIdExists(const AProgId: string): Boolean;
function AllocBstr(const AText: string): Pointer;
procedure FreeBstr(ABstr: Pointer);

implementation

const
  HEX_CHARS = '0123456789ABCDEF';

function CoInitializeEx(AReserved: Pointer; ACoInit: UInt32): Int32; cdecl;
external 'ole32' name 'CoInitializeEx';
procedure CoUninitialize; cdecl;
external 'ole32' name 'CoUninitialize';
function CoCreateGuid(AGuidPtr: Pointer): Int32; cdecl;
external 'ole32' name 'CoCreateGuid';
function CLSIDFromProgID(AProgIdW: Pointer; AClsidPtr: Pointer): Int32; cdecl;
external 'ole32' name 'CLSIDFromProgID';
function CoCreateInstance(ARclsid: Pointer; APUnkOuter: Pointer;
  AClsContext: UInt32; ARiid: Pointer; APpv: Pointer): Int32; cdecl;
external 'ole32' name 'CoCreateInstance';
function SysAllocString(AStrW: Pointer): Pointer; cdecl;
external 'oleaut32' name 'SysAllocString';
procedure SysFreeString(ABstr: Pointer); cdecl;
external 'oleaut32' name 'SysFreeString';

function HexByte(AV: UInt8): string;
begin
  Result := Copy(HEX_CHARS, Int((AV shr 4) and $F), 1) +
    Copy(HEX_CHARS, Int(AV and $F), 1);
end;

function HexU16(AV: UInt16): string;
begin
  Result := HexByte(UInt8((AV shr 8) and $FF)) + HexByte(UInt8(AV and $FF));
end;

function HexU32(AV: UInt32): string;
begin
  Result := HexU16(UInt16((AV shr 16) and $FFFF)) +
    HexU16(UInt16(AV and $FFFF));
end;

procedure ToWideNull(const AStr: string; out ABuf: array of UInt16;
  AMaxLen: Int);
var
  I: Int;
  N: Int;
begin
  N := Length(AStr);
  if N >= AMaxLen then
    N := AMaxLen - 1;
  for I := 0 to N - 1 do
    ABuf[I] := UInt16(UInt8(AStr[I]));
  ABuf[N] := 0;
end;

{ ---- EComError ---- }

constructor EComError.Create(const AMessage: string; AErrorCode: Int32);
begin
  inherited Create(AMessage);
  FErrorCode := AErrorCode;
end;

{ ---- TComSession ---- }

constructor TComSession.Create(ACoInitFlags: UInt32);
begin
  inherited Create();
  FLastHResult := CoInitializeEx(nil, ACoInitFlags);
  FInitialized := (FLastHResult = S_OK) or (FLastHResult = S_FALSE);
end;

destructor TComSession.Destroy;
begin
  if FInitialized then
  begin
    CoUninitialize();
    FInitialized := False;
  end;
  inherited Destroy();
end;

function TComSession.CreateInstance(const AClsid, AIid: TComGuid;
  AClsCtx: UInt32; out AOutPtr: Pointer): Int32;
begin
  AOutPtr := nil;
  Result := CoCreateInstance(@AClsid, nil, AClsCtx, @AIid, @AOutPtr);
  FLastHResult := Result;
end;

{ ---- Free helpers ---- }

function ComSucceeded(AHr: Int32): Boolean;
begin
  Result := AHr >= 0;
end;

procedure ComCheck(AHr: Int32);
begin
  if AHr < 0 then
    raise EComError.Create('COM error HRESULT=' + IntToStr(AHr), AHr);
end;

function CreateComGuid(): TComGuid;
var
  Hr: Int32;
  I: Int;
begin
  Result.D1 := 0;
  Result.D2 := 0;
  Result.D3 := 0;
  for I := 0 to 7 do
    Result.D4[I] := 0;
  Hr := CoCreateGuid(@Result);
  ComCheck(Hr);
end;

function GuidToText(const AGuid: TComGuid): string;
begin
  Result := '{' + HexU32(AGuid.D1) + '-' + HexU16(AGuid.D2) + '-' +
    HexU16(AGuid.D3) + '-' + HexByte(AGuid.D4[0]) + HexByte(AGuid.D4[1]) +
    '-' + HexByte(AGuid.D4[2]) + HexByte(AGuid.D4[3]) + HexByte(AGuid.D4[4]) +
    HexByte(AGuid.D4[5]) + HexByte(AGuid.D4[6]) + HexByte(AGuid.D4[7]) + '}';
end;

function TryProgIdToGuid(const AProgId: string; out AGuid: TComGuid): Boolean;
var
  WBuf: array[0..255] of UInt16;
  I: Int;
  Hr: Int32;
begin
  AGuid.D1 := 0;
  AGuid.D2 := 0;
  AGuid.D3 := 0;
  for I := 0 to 7 do
    AGuid.D4[I] := 0;
  if Trim(AProgId) = '' then
    Exit(False);
  ToWideNull(Trim(AProgId), WBuf, 256);
  Hr := CLSIDFromProgID(@WBuf[0], @AGuid);
  Result := Hr >= 0;
end;

function ProgIdExists(const AProgId: string): Boolean;
var
  G: TComGuid;
begin
  Result := TryProgIdToGuid(AProgId, G);
end;

function AllocBstr(const AText: string): Pointer;
var
  WBuf: array[0..1023] of UInt16;
begin
  ToWideNull(AText, WBuf, 1024);
  Result := SysAllocString(@WBuf[0]);
end;

procedure FreeBstr(ABstr: Pointer);
begin
  if ABstr <> nil then
    SysFreeString(ABstr);
end;

end.
