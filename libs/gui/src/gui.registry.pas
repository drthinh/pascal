{
  GUI Registry - Clean-Room Windows Registry Access Wrapper (advapi32)
  Provides TRegistry using Unicode (W) Win32 Registry APIs.
  Role: Delphi VCL stateful API (OpenKey/GetKeyNames/GetValueNames; used by libs/delphi).
  For lightweight stateless console access, prefer Win32.Registry in libs/stdlib_ext.
}
unit gui.registry;

interface

uses
  gui.win32,
  gui.classes;

const
  KEY_QUERY_VALUE = $0001;
  KEY_SET_VALUE = $0002;
  KEY_CREATE_SUB_KEY = $0004;
  KEY_ENUMERATE_SUB_KEYS = $0008;
  STANDARD_RIGHTS_READ = $00020000;
  KEY_READ = $00020019;
  KEY_WRITE = $00020006;
  KEY_ALL_ACCESS = $000F003F;

  REG_NONE = 0;
  REG_SZ = 1;
  REG_EXPAND_SZ = 2;
  REG_BINARY = 3;
  REG_DWORD = 4;

var
  HKEY_CLASSES_ROOT: Pointer;
  HKEY_CURRENT_USER: Pointer;
  HKEY_LOCAL_MACHINE: Pointer;
  HKEY_USERS: Pointer;

type
  TRegistry = class
  private
    FRootKey: Pointer;
    FCurrentKey: Pointer;
    FCurrentPath: string;
    FAccess: UInt32;
    FLastError: Int32;
    procedure SetRootKey(AValue: Pointer);
  public
    constructor Create(AAccess: UInt32 = KEY_ALL_ACCESS);
    destructor Destroy; override;
    function OpenKey(const AKey: string; ACanCreate: Boolean): Boolean;
    function OpenKeyReadOnly(const AKey: string): Boolean;
    procedure CloseKey;
    function KeyExists(const AKey: string): Boolean;
    function ValueExists(const AName: string): Boolean;
    function ReadString(const AName: string): string;
    procedure WriteString(const AName, AValue: string);
    function ReadInteger(const AName: string): Int32;
    procedure WriteInteger(const AName: string; AValue: Int32);
    function ReadBool(const AName: string): Boolean;
    procedure WriteBool(const AName: string; AValue: Boolean);
    function DeleteKey(const AKey: string): Boolean;
    function DeleteValue(const AName: string): Boolean;
    procedure GetKeyNames(AStrings: TStringItems);
    procedure GetValueNames(AStrings: TStringItems);
    property RootKey: Pointer read FRootKey write SetRootKey;
    property CurrentKey: Pointer read FCurrentKey;
    property CurrentPath: string read FCurrentPath;
    property Access: UInt32 read FAccess write FAccess;
    property LastError: Int32 read FLastError;
  end;

implementation

function RegOpenKeyExW(AKey, ASubKey: Pointer; AOpt, ASam: UInt32;
  AResPtr: Pointer): Int32; cdecl;
external 'advapi32' name 'RegOpenKeyExW';
function RegCreateKeyExW(AKey, ASubKey: Pointer; ARes: UInt32; AClass: Pointer;
  AOpt, ASam: UInt32; ASec, AResPtr, ADispPtr: Pointer): Int32; cdecl;
external 'advapi32' name 'RegCreateKeyExW';
function RegQueryValueExW(AKey, AName, ARes, ATypPtr, ADataPtr, ACbPtr: Pointer): Int32; cdecl;
external 'advapi32' name 'RegQueryValueExW';
function RegSetValueExW(AKey, AName: Pointer; ARes, ATyp: UInt32;
  ADataPtr: Pointer; ACb: UInt32): Int32; cdecl;
external 'advapi32' name 'RegSetValueExW';
function RegDeleteValueW(AKey, AName: Pointer): Int32; cdecl;
external 'advapi32' name 'RegDeleteValueW';
function RegDeleteKeyW(AKey, ASubKey: Pointer): Int32; cdecl;
external 'advapi32' name 'RegDeleteKeyW';
function RegCloseKey(AKey: Pointer): Int32; cdecl;
external 'advapi32' name 'RegCloseKey';
function RegEnumKeyExW(AKey: Pointer; AIdx: UInt32; ANameBuf, ANLenPtr,
  ARes, AClassBuf, ACLenPtr, ATimePtr: Pointer): Int32; cdecl;
external 'advapi32' name 'RegEnumKeyExW';
function RegEnumValueW(AKey: Pointer; AIdx: UInt32; ANameBuf, ANLenPtr,
  ARes, ATypPtr, ADataPtr, ADLenPtr: Pointer): Int32; cdecl;
external 'advapi32' name 'RegEnumValueW';

function StripLeadingSlash(const S: string): string;
begin
  Result := S;
  while (Length(Result) > 0) and ((Result[0] = Ord('\')) or (Result[0] = Ord('/'))) do
    Result := Copy(Result, 1, Length(Result) - 1);
end;

constructor TRegistry.Create(AAccess: UInt32 = KEY_ALL_ACCESS);
begin
  inherited Create();
  FRootKey := HKEY_CURRENT_USER;
  FCurrentKey := nil;
  FCurrentPath := '';
  FAccess := AAccess;
  FLastError := 0;
end;

destructor TRegistry.Destroy;
begin
  CloseKey();
  inherited Destroy();
end;

procedure TRegistry.SetRootKey(AValue: Pointer);
begin
  if FRootKey <> AValue then
  begin
    CloseKey();
    FRootKey := AValue;
  end;
end;

procedure TRegistry.CloseKey;
begin
  if FCurrentKey <> nil then
  begin
    RegCloseKey(FCurrentKey);
    FCurrentKey := nil;
  end;
  FCurrentPath := '';
end;

function TRegistry.OpenKey(const AKey: string; ACanCreate: Boolean): Boolean;
var
  Clean: string;
  WK: TWideBuf;
  NewH: Pointer;
  Disp: UInt32;
begin
  CloseKey();
  Clean := StripLeadingSlash(AKey);
  WK := Utf8ToWide(Clean);
  NewH := nil;
  if ACanCreate then
  begin
    Disp := 0;
    FLastError := RegCreateKeyExW(FRootKey, WidePtr(WK), 0, nil, 0,
      FAccess, nil, @NewH, @Disp);
  end
  else
    FLastError := RegOpenKeyExW(FRootKey, WidePtr(WK), 0, FAccess, @NewH);
  Result := (FLastError = 0) and (NewH <> nil);
  if Result then
  begin
    FCurrentKey := NewH;
    FCurrentPath := Clean;
  end;
end;

function TRegistry.OpenKeyReadOnly(const AKey: string): Boolean;
var
  Saved: UInt32;
begin
  Saved := FAccess;
  FAccess := KEY_READ;
  try
    Result := OpenKey(AKey, False);
  finally
    FAccess := Saved;
  end;
end;

function TRegistry.KeyExists(const AKey: string): Boolean;
var
  Clean: string;
  WK: TWideBuf;
  H: Pointer;
begin
  Clean := StripLeadingSlash(AKey);
  WK := Utf8ToWide(Clean);
  H := nil;
  FLastError := RegOpenKeyExW(FRootKey, WidePtr(WK), 0, KEY_READ, @H);
  Result := (FLastError = 0) and (H <> nil);
  if H <> nil then RegCloseKey(H);
end;

function TRegistry.ValueExists(const AName: string): Boolean;
var
  WN: TWideBuf;
  Typ, Sz: UInt32;
begin
  if FCurrentKey = nil then Exit(False);
  WN := Utf8ToWide(AName);
  Typ := 0;
  Sz := 0;
  FLastError := RegQueryValueExW(FCurrentKey, WidePtr(WN), nil, @Typ, nil, @Sz);
  Result := FLastError = 0;
end;

function TRegistry.ReadString(const AName: string): string;
var
  WN, Buf: TWideBuf;
  Typ, Sz: UInt32;
begin
  Result := '';
  if FCurrentKey = nil then Exit;
  WN := Utf8ToWide(AName);
  Typ := 0;
  Sz := 0;
  FLastError := RegQueryValueExW(FCurrentKey, WidePtr(WN), nil, @Typ, nil, @Sz);
  if (FLastError <> 0) or (Sz = 0) then Exit;
  SetLength(Buf, Int(Sz div 2) + 2);
  FLastError := RegQueryValueExW(FCurrentKey, WidePtr(WN), nil, @Typ, @Buf[0], @Sz);
  if FLastError = 0 then
    Result := WideToUtf8(@Buf[0], -1);
end;

procedure TRegistry.WriteString(const AName, AValue: string);
var
  WN, WV: TWideBuf;
begin
  if FCurrentKey = nil then Exit;
  WN := Utf8ToWide(AName);
  WV := Utf8ToWide(AValue);
  FLastError := RegSetValueExW(FCurrentKey, WidePtr(WN), 0, REG_SZ,
    WidePtr(WV), UInt32(Length(WV) * 2));
end;

function TRegistry.ReadInteger(const AName: string): Int32;
var
  WN: TWideBuf;
  Typ, Sz: UInt32;
  V: Int32;
begin
  Result := 0;
  if FCurrentKey = nil then Exit;
  WN := Utf8ToWide(AName);
  Typ := 0;
  Sz := 4;
  V := 0;
  FLastError := RegQueryValueExW(FCurrentKey, WidePtr(WN), nil, @Typ, @V, @Sz);
  if FLastError = 0 then Result := V;
end;

procedure TRegistry.WriteInteger(const AName: string; AValue: Int32);
var
  WN: TWideBuf;
  V: Int32;
begin
  if FCurrentKey = nil then Exit;
  WN := Utf8ToWide(AName);
  V := AValue;
  FLastError := RegSetValueExW(FCurrentKey, WidePtr(WN), 0, REG_DWORD, @V, 4);
end;

function TRegistry.ReadBool(const AName: string): Boolean;
begin
  Result := ReadInteger(AName) <> 0;
end;

procedure TRegistry.WriteBool(const AName: string; AValue: Boolean);
begin
  if AValue then WriteInteger(AName, 1)
  else WriteInteger(AName, 0);
end;

function TRegistry.DeleteKey(const AKey: string): Boolean;
var
  WK: TWideBuf;
begin
  WK := Utf8ToWide(StripLeadingSlash(AKey));
  FLastError := RegDeleteKeyW(FRootKey, WidePtr(WK));
  Result := FLastError = 0;
end;

function TRegistry.DeleteValue(const AName: string): Boolean;
var
  WN: TWideBuf;
begin
  if FCurrentKey = nil then Exit(False);
  WN := Utf8ToWide(AName);
  FLastError := RegDeleteValueW(FCurrentKey, WidePtr(WN));
  Result := FLastError = 0;
end;

procedure TRegistry.GetKeyNames(AStrings: TStringItems);
var
  Idx, NLen: UInt32;
  Buf: TWideBuf;
begin
  if AStrings = nil then Exit;
  AStrings.Clear();
  if FCurrentKey = nil then Exit;
  SetLength(Buf, 260);
  Idx := 0;
  while True do
  begin
    NLen := 259;
    if RegEnumKeyExW(FCurrentKey, Idx, @Buf[0], @NLen, nil, nil, nil, nil) <> 0 then
      Break;
    AStrings.Add(WideToUtf8(@Buf[0], Int(NLen)));
    Inc(Idx);
  end;
end;

procedure TRegistry.GetValueNames(AStrings: TStringItems);
var
  Idx, NLen: UInt32;
  Buf: TWideBuf;
begin
  if AStrings = nil then Exit;
  AStrings.Clear();
  if FCurrentKey = nil then Exit;
  SetLength(Buf, 512);
  Idx := 0;
  while True do
  begin
    NLen := 511;
    if RegEnumValueW(FCurrentKey, Idx, @Buf[0], @NLen, nil, nil, nil, nil) <> 0 then
      Break;
    AStrings.Add(WideToUtf8(@Buf[0], Int(NLen)));
    Inc(Idx);
  end;
end;

initialization
HKEY_CLASSES_ROOT := Pointer(Int64(-2147483648));
HKEY_CURRENT_USER := Pointer(Int64(-2147483647));
HKEY_LOCAL_MACHINE := Pointer(Int64(-2147483646));
HKEY_USERS := Pointer(Int64(-2147483645));

end.
