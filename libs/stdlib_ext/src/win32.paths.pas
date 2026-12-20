{
  Win32.Paths - Standard Windows executable, KnownFolder, Temp, and unique temp path utilities.
}
unit Win32.Paths;

interface

function GetExePath(): string;
function GetExeDir(): string;
function GetTempDir(): string;
function GetAppDataDir(): string;
function GetLocalAppDataDir(): string;
function GetUserProfileDir(): string;
function JoinPath(const ABase, AChild: string): string;
function CreateTempFilePath(const APrefix: string = 'bl_';
  const AExt: string = '.tmp'): string;
function CreateTempDir(const APrefix: string = 'bl_dir_'): string;

implementation

uses
  SysUtils, Encoding.Utf16;

const
  CSIDL_APPDATA       = $001A;
  CSIDL_LOCAL_APPDATA = $001C;
  CSIDL_PROFILE       = $0028;
  CSIDL_FLAG_CREATE   = $8000;

var
  GTempSeq: UInt64 = 0;

function wp_GetModuleFileNameW(AMod, ABuf: Pointer; ASize: UInt32): UInt32;
  external 'kernel32' name 'GetModuleFileNameW';
function wp_GetTempPathW(ABufLen: UInt32; ABuf: Pointer): UInt32;
  external 'kernel32' name 'GetTempPathW';
function wp_SHGetFolderPathW(AHwnd: Pointer; ACSIDL: Int32; AToken: Pointer;
  AFlags: UInt32; ABuf: Pointer): Int32;
  external 'shell32' name 'SHGetFolderPathW';
function wp_GetTickCount64(): UInt64;
  external 'kernel32' name 'GetTickCount64';
function wp_GetCurrentProcessId(): UInt32;
  external 'kernel32' name 'GetCurrentProcessId';

function MeasureWideLen(const ABuf: string; AMaxChars: Int): Int;
var
  I: Int;
  Lo, Hi: UInt8;
begin
  for I := 0 to AMaxChars - 1 do
  begin
    Lo := UInt8(ABuf[I * 2]);
    Hi := UInt8(ABuf[I * 2 + 1]);
    if (Lo = 0) and (Hi = 0) then Exit(I);
  end;
  Result := AMaxChars;
end;

function QueryKnownFolder(ACsidl: Int32): string;
var
  WBuf: string;
  Hr: Int32;
begin
  SetLength(WBuf, 520 * 2);
  Hr := wp_SHGetFolderPathW(nil, ACsidl or CSIDL_FLAG_CREATE, nil, 0, Pointer(WBuf));
  if Hr <> 0 then Exit('');
  Result := IncludeTrailingPathDelimiter(Utf16Decode(Pointer(WBuf), MeasureWideLen(WBuf, 520)));
end;

function GetExePath(): string;
var
  WBuf: string;
  Got: UInt32;
begin
  SetLength(WBuf, 1024 * 2);
  Got := wp_GetModuleFileNameW(nil, Pointer(WBuf), 1024);
  if Got = 0 then Exit(ExpandFileName(ParamStr(0)));
  Result := Utf16Decode(Pointer(WBuf), Int(Got));
end;

function GetExeDir(): string;
begin
  Result := IncludeTrailingPathDelimiter(ExtractFilePath(GetExePath()));
end;

function GetTempDir(): string;
var
  WBuf: string;
  Got: UInt32;
begin
  SetLength(WBuf, 520 * 2);
  Got := wp_GetTempPathW(520, Pointer(WBuf));
  if Got = 0 then Exit('');
  Result := IncludeTrailingPathDelimiter(Utf16Decode(Pointer(WBuf), Int(Got)));
end;

function GetAppDataDir(): string;
begin
  Result := QueryKnownFolder(CSIDL_APPDATA);
end;

function GetLocalAppDataDir(): string;
begin
  Result := QueryKnownFolder(CSIDL_LOCAL_APPDATA);
end;

function GetUserProfileDir(): string;
begin
  Result := QueryKnownFolder(CSIDL_PROFILE);
end;

function JoinPath(const ABase, AChild: string): string;
var
  C: string;
begin
  if ABase = '' then Exit(AChild);
  if AChild = '' then Exit(ABase);
  C := AChild;
  if (UInt8(C[0]) = 92) or (UInt8(C[0]) = 47) then
    C := Copy(C, 1, Length(C) - 1);
  Result := IncludeTrailingPathDelimiter(ABase) + C;
end;

function CreateTempFilePath(const APrefix: string = 'bl_';
  const AExt: string = '.tmp'): string;
var
  Stamp: string;
begin
  Inc(GTempSeq);
  Stamp := IntToStr(wp_GetCurrentProcessId()) + '_' +
           IntToStr(wp_GetTickCount64()) + '_' + IntToStr(GTempSeq);
  Result := JoinPath(GetTempDir(), APrefix + Stamp + AExt);
end;

function CreateTempDir(const APrefix: string = 'bl_dir_'): string;
begin
  Result := CreateTempFilePath(APrefix, '');
  ForceDirectories(Result);
end;

end.
