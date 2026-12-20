{
  Win32.Registry - Least-privilege UTF-16 Windows Registry wrapper (KEY_READ / KEY_WRITE).
  Role: Lightweight stateless console/non-VCL API (TWinRegistry).
  For Delphi VCL stateful compatibility (TRegistry), use gui.registry in libs/gui.
}
unit Win32.Registry;

interface

const
  HKEY_CLASSES_ROOT = UInt64($80000000);
  HKEY_CURRENT_USER = UInt64($80000001);
  HKEY_LOCAL_MACHINE = UInt64($80000002);

type
  TWinRegistry = class
  private
    FRootKey: UInt64;
  public
    constructor Create(ARootKey: UInt64 = HKEY_CURRENT_USER);
    function KeyExists(const ASubKey: string): Boolean;
    function ValueExists(const ASubKey, AName: string): Boolean;
    function ReadString(const ASubKey, AName: string;
      const ADefault: string = ''): string;
    function WriteString(const ASubKey, AName, AValue: string): Boolean;
    function ReadDWord(const ASubKey, AName: string; ADefault: UInt32 = 0): UInt32;
    function WriteDWord(const ASubKey, AName: string; AValue: UInt32): Boolean;
    function DeleteValue(const ASubKey, AName: string): Boolean;
    function DeleteKey(const ASubKey: string): Boolean;

    property RootKey: UInt64 read FRootKey write FRootKey;
  end;

implementation

uses
  Encoding.Utf16;

const
  KEY_READ = UInt32($20019);
  KEY_WRITE = UInt32($20006);
  REG_SZ = UInt32(1);
  REG_DWORD = UInt32(4);

type
  PUInt64Ptr = ^UInt64;
  PUInt32Ptr = ^UInt32;

function wr_RegOpenKeyExW(AHKey: UInt64; ASubKey: Pointer; AOpts, ASam: UInt32;
  AOutKey: PUInt64Ptr): Int32;
external 'advapi32' name 'RegOpenKeyExW';
function wr_RegCreateKeyExW(AHKey: UInt64; ASubKey: Pointer; ARes: UInt32;
  AClass: Pointer; AOpt, ASam: UInt32; ASec: Pointer;
  AOutKey: PUInt64Ptr; ADisp: Pointer): Int32;
external 'advapi32' name 'RegCreateKeyExW';
function wr_RegQueryValueExW(AHKey: UInt64; AName, ARes: Pointer;
  AType: PUInt32Ptr; AData: Pointer; ACb: PUInt32Ptr): Int32;
external 'advapi32' name 'RegQueryValueExW';
function wr_RegSetValueExW(AHKey: UInt64; AName: Pointer; ARes, AType: UInt32;
  AData: Pointer; ACb: UInt32): Int32;
external 'advapi32' name 'RegSetValueExW';
function wr_RegDeleteValueW(AHKey: UInt64; AName: Pointer): Int32;
external 'advapi32' name 'RegDeleteValueW';
function wr_RegDeleteKeyW(AHKey: UInt64; ASubKey: Pointer): Int32;
external 'advapi32' name 'RegDeleteKeyW';
function wr_RegCloseKey(AHKey: UInt64): Int32;
external 'advapi32' name 'RegCloseKey';

function WideZ(const S: string): string;
begin
  Result := Utf16Encode(S) + #0#0;
end;

constructor TWinRegistry.Create(ARootKey: UInt64 = HKEY_CURRENT_USER);
begin
  inherited Create();
  FRootKey := ARootKey;
end;

function TWinRegistry.KeyExists(const ASubKey: string): Boolean;
var
  HK: UInt64;
  WSub: string;
begin
  HK := 0;
  WSub := WideZ(ASubKey);
  if wr_RegOpenKeyExW(FRootKey, Pointer(WSub), 0, KEY_READ, @HK) = 0 then
  begin
    wr_RegCloseKey(HK);
    Result := True;
  end
  else
    Result := False;
end;

function TWinRegistry.ValueExists(const ASubKey, AName: string): Boolean;
var
  HK: UInt64;
  WSub, WName: string;
  ValType, Cb: UInt32;
begin
  Result := False;
  HK := 0;
  WSub := WideZ(ASubKey);
  if wr_RegOpenKeyExW(FRootKey, Pointer(WSub), 0, KEY_READ, @HK) <> 0 then Exit;
  try
    WName := WideZ(AName);
    ValType := 0;
    Cb := 0;
    Result := wr_RegQueryValueExW(HK, Pointer(WName), nil, @ValType, nil, @Cb) = 0;
  finally
    wr_RegCloseKey(HK);
  end;
end;

function TWinRegistry.ReadString(const ASubKey, AName: string;
  const ADefault: string = ''): string;
var
  HK: UInt64;
  WSub, WName, Buf: string;
  ValType, Cb: UInt32;
  Units: Int;
begin
  Result := ADefault;
  HK := 0;
  WSub := WideZ(ASubKey);
  if wr_RegOpenKeyExW(FRootKey, Pointer(WSub), 0, KEY_READ, @HK) <> 0 then Exit;
  try
    WName := WideZ(AName);
    ValType := 0;
    Cb := 0;
    if wr_RegQueryValueExW(HK, Pointer(WName), nil, @ValType, nil, @Cb) <> 0 then Exit;
    if Cb <= 2 then Exit('');
    SetLength(Buf, Int(Cb) + 2);
    if wr_RegQueryValueExW(HK, Pointer(WName), nil, @ValType, Pointer(Buf), @Cb) <> 0 then Exit;
    Units := Int(Cb div 2);
    while (Units > 0) and
      (UInt8(Buf[(Units - 1) * 2]) = 0) and
      (UInt8(Buf[(Units - 1) * 2 + 1]) = 0) do
      Dec(Units);
    if Units <= 0 then Result := ''
    else Result := Utf16Decode(Pointer(Buf), Units);
  finally
    wr_RegCloseKey(HK);
  end;
end;

function TWinRegistry.WriteString(const ASubKey, AName, AValue: string): Boolean;
var
  HK: UInt64;
  WSub, WName, WVal: string;
begin
  Result := False;
  HK := 0;
  WSub := WideZ(ASubKey);
  if wr_RegCreateKeyExW(FRootKey, Pointer(WSub), 0, nil, 0, KEY_WRITE, nil, @HK, nil) <> 0 then
    Exit;
  try
    WName := WideZ(AName);
    WVal := WideZ(AValue);
    Result := wr_RegSetValueExW(HK, Pointer(WName), 0, REG_SZ,
      Pointer(WVal), UInt32(Length(WVal))) = 0;
  finally
    wr_RegCloseKey(HK);
  end;
end;

function TWinRegistry.ReadDWord(const ASubKey, AName: string; ADefault: UInt32 = 0): UInt32;
var
  HK: UInt64;
  WSub, WName: string;
  ValType, Cb, V: UInt32;
begin
  Result := ADefault;
  HK := 0;
  WSub := WideZ(ASubKey);
  if wr_RegOpenKeyExW(FRootKey, Pointer(WSub), 0, KEY_READ, @HK) <> 0 then Exit;
  try
    WName := WideZ(AName);
    ValType := 0;
    Cb := 4;
    V := 0;
    if (wr_RegQueryValueExW(HK, Pointer(WName), nil, @ValType, @V, @Cb) = 0) and
      (ValType = REG_DWORD) then
      Result := V;
  finally
    wr_RegCloseKey(HK);
  end;
end;

function TWinRegistry.WriteDWord(const ASubKey, AName: string; AValue: UInt32): Boolean;
var
  HK: UInt64;
  WSub, WName: string;
  V: UInt32;
begin
  Result := False;
  HK := 0;
  WSub := WideZ(ASubKey);
  if wr_RegCreateKeyExW(FRootKey, Pointer(WSub), 0, nil, 0, KEY_WRITE, nil, @HK, nil) <> 0 then
    Exit;
  try
    WName := WideZ(AName);
    V := AValue;
    Result := wr_RegSetValueExW(HK, Pointer(WName), 0, REG_DWORD, @V, 4) = 0;
  finally
    wr_RegCloseKey(HK);
  end;
end;

function TWinRegistry.DeleteValue(const ASubKey, AName: string): Boolean;
var
  HK: UInt64;
  WSub, WName: string;
begin
  Result := False;
  HK := 0;
  WSub := WideZ(ASubKey);
  if wr_RegOpenKeyExW(FRootKey, Pointer(WSub), 0, KEY_WRITE, @HK) <> 0 then Exit;
  try
    WName := WideZ(AName);
    Result := wr_RegDeleteValueW(HK, Pointer(WName)) = 0;
  finally
    wr_RegCloseKey(HK);
  end;
end;

function TWinRegistry.DeleteKey(const ASubKey: string): Boolean;
var
  WSub: string;
begin
  WSub := WideZ(ASubKey);
  Result := wr_RegDeleteKeyW(FRootKey, Pointer(WSub)) = 0;
end;

end.
