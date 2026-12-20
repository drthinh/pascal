{
  Clean-Room Delphi 2010 Compatibility - IOUtils (TPath, TFile, TDirectory)
  Original implementation using Win32 Unicode File APIs on Windows x64.
  Strings are 0-based UTF-8; all Win32 paths convert via gui.win32 UTF-16 helpers.
}
unit IOUtils;

interface

uses
  SysUtils, StrUtils, Classes, gui.win32;

type
  TBytes = array of UInt8;
  TStringDynArray = array of string;

  TPath = class
  public
    const DirectorySeparatorChar = '\';
    const AltDirectorySeparatorChar = '/';
      static function Combine(const APath1, APath2: string): string;
      static function GetFileName(const APath: string): string;
      static function GetFileNameWithoutExtension(const APath: string): string;
      static function GetExtension(const APath: string): string;
      static function GetDirectoryName(const APath: string): string;
      static function ChangeExtension(const APath, AExt: string): string;
      static function HasExtension(const APath: string): Boolean;
      static function IsPathRooted(const APath: string): Boolean;
      static function GetTempPath(): string;
      static function GetTempFileName(): string;
      static function GetFullPath(const APath: string): string;
  end;

  TFile = class
  public
    static function Exists(const APath: string): Boolean;
    static function ReadAllText(const APath: string): string;
    static procedure WriteAllText(const APath, AContents: string);
    static procedure AppendAllText(const APath, AContents: string);
    static function ReadAllBytes(const APath: string): TBytes;
    static procedure WriteAllBytes(const APath: string; const ABytes: TBytes);
    static function ReadAllLines(const APath: string): TStringDynArray;
    static procedure Copy(const ASourceFileName, ADestFileName: string;
      AOverwrite: Boolean = False);
    static procedure Move(const ASourceFileName, ADestFileName: string);
    static procedure Delete(const APath: string);
    static function GetSize(const APath: string): Int64;
  end;

  TDirectory = class
  public
    static function Exists(const APath: string): Boolean;
    static procedure CreateDirectory(const APath: string);
    static procedure Delete(const APath: string; ARecursive: Boolean = False);
    static function GetFiles(const APath: string;
      const ASearchPattern: string = '*'): TStringDynArray;
    static function GetDirectories(const APath: string;
      const ASearchPattern: string = '*'): TStringDynArray;
    static function GetCurrentDirectory(): string;
    static procedure SetCurrentDirectory(const APath: string);
    static function IsEmpty(const APath: string): Boolean;
  end;

implementation

const
  IO_INVALID_ATTR = $FFFFFFFF;
  IO_ATTR_DIRECTORY = $00000010;
  IO_GENERIC_READ = $80000000;
  IO_GENERIC_WRITE = $40000000;
  IO_FILE_SHARE_READ = $00000001;
  IO_CREATE_ALWAYS = 2;
  IO_OPEN_EXISTING = 3;
  IO_OPEN_ALWAYS = 4;
  IO_FILE_END = 2;
  IO_MOVEFILE_REPLACE_EXISTING = $00000001;

type
  TWin32FindDataW = record
    DwFileAttributes: UInt32;
    FtCreationTimeLow: UInt32;
    FtCreationTimeHigh: UInt32;
    FtLastAccessTimeLow: UInt32;
    FtLastAccessTimeHigh: UInt32;
    FtLastWriteTimeLow: UInt32;
    FtLastWriteTimeHigh: UInt32;
    NFileSizeHigh: UInt32;
    NFileSizeLow: UInt32;
    DwReserved0: UInt32;
    DwReserved1: UInt32;
    CFileName: array[0..259] of UInt16;
    CAlternateFileName: array[0..13] of UInt16;
  end;

function io_GetFileAttributesW(APath: Pointer): UInt32; cdecl;
external 'kernel32' name 'GetFileAttributesW';
function io_CreateDirectoryW(APath, ASec: Pointer): Int32; cdecl;
external 'kernel32' name 'CreateDirectoryW';
function io_RemoveDirectoryW(APath: Pointer): Int32; cdecl;
external 'kernel32' name 'RemoveDirectoryW';
function io_CopyFileW(ASrc, ADst: Pointer; AFailIfExists: Int32): Int32; cdecl;
external 'kernel32' name 'CopyFileW';
function io_MoveFileExW(ASrc, ADst: Pointer; AFlags: UInt32): Int32; cdecl;
external 'kernel32' name 'MoveFileExW';
function io_GetFullPathNameW(AName: Pointer; ABufLen: UInt32; ABuf, AFilePart: Pointer): UInt32; cdecl;
external 'kernel32' name 'GetFullPathNameW';
function io_GetTempPathW(ABufLen: UInt32; ABuf: Pointer): UInt32; cdecl;
external 'kernel32' name 'GetTempPathW';
function io_DeleteFileW(APath: Pointer): Int32; cdecl;
external 'kernel32' name 'DeleteFileW';
function io_GetTempFileNameW(APath, APrefix: Pointer; AUnique: UInt32; AOut: Pointer): UInt32; cdecl;
external 'kernel32' name 'GetTempFileNameW';
function io_GetCurrentDirectoryW(ABufLen: UInt32; ABuf: Pointer): UInt32; cdecl;
external 'kernel32' name 'GetCurrentDirectoryW';
function io_SetCurrentDirectoryW(APath: Pointer): Int32; cdecl;
external 'kernel32' name 'SetCurrentDirectoryW';
function io_SetFilePointerEx(AHandle: Pointer; ADist: Int64; ANewPos: Pointer; AMethod: UInt32): Int32; cdecl;
external 'kernel32' name 'SetFilePointerEx';
function io_GetFileSizeEx(AHandle: Pointer; ASize: Pointer): Int32; cdecl;
external 'kernel32' name 'GetFileSizeEx';
function io_FindFirstFileW(APattern, AData: Pointer): Pointer; cdecl;
external 'kernel32' name 'FindFirstFileW';
function io_FindNextFileW(AHandle, AData: Pointer): Int32; cdecl;
external 'kernel32' name 'FindNextFileW';
function io_FindClose(AHandle: Pointer): Int32; cdecl;
external 'kernel32' name 'FindClose';

function IsSep(B: UInt8): Boolean;
begin
  Result := (B = 92) or (B = 47); { '\' or '/' }
end;

function LastSepIdx(const APath: string): Int;
var
  I: Int;
begin
  Result := -1;
  for I := Length(APath) - 1 downto 0 do
  begin
    if IsSep(UInt8(APath[I])) then
      Exit(I);
  end;
end;

function FindExtIdx(const APath: string): Int;
var
  I, Sep: Int;
begin
  Sep := LastSepIdx(APath);
  Result := -1;
  for I := Length(APath) - 1 downto Sep + 1 do
  begin
    if UInt8(APath[I]) = 46 then { '.' }
      Exit(I);
  end;
end;

{ TPath }

static function TPath.IsPathRooted(const APath: string): Boolean;
var
  N: Int;
begin
  N := Length(APath);
  if N = 0 then Exit(False);
  if IsSep(UInt8(APath[0])) then Exit(True);
  Result := (N >= 2) and (UInt8(APath[1]) = 58); { ':' }
end;

static function TPath.Combine(const APath1, APath2: string): string;
var
  L1: Int;
begin
  if APath2 = '' then Exit(APath1);
  if (APath1 = '') or IsPathRooted(APath2) then Exit(APath2);
  L1 := Length(APath1);
  if IsSep(UInt8(APath1[L1 - 1])) then
    Result := APath1 + APath2
  else
    Result := APath1 + '\' + APath2;
end;

static function TPath.GetFileName(const APath: string): string;
var
  Sep: Int;
begin
  Sep := LastSepIdx(APath);
  if Sep < 0 then Result := APath
  else Result := Copy(APath, Sep + 1, Length(APath) - Sep - 1);
end;

static function TPath.GetFileNameWithoutExtension(const APath: string): string;
var
  Name: string;
  Dot: Int;
begin
  Name := GetFileName(APath);
  Dot := FindExtIdx(Name);
  if Dot < 0 then Result := Name
  else Result := Copy(Name, 0, Dot);
end;

static function TPath.GetExtension(const APath: string): string;
var
  Dot: Int;
begin
  Dot := FindExtIdx(APath);
  if Dot < 0 then Result := ''
  else Result := Copy(APath, Dot, Length(APath) - Dot);
end;

static function TPath.GetDirectoryName(const APath: string): string;
var
  Sep: Int;
begin
  Sep := LastSepIdx(APath);
  if Sep < 0 then Exit('');
  if (Sep = 2) and (Length(APath) >= 3) and (UInt8(APath[1]) = 58) then
    Exit(Copy(APath, 0, 3));
  if Sep = 0 then Exit('\');
  Result := Copy(APath, 0, Sep);
end;

static function TPath.ChangeExtension(const APath, AExt: string): string;
var
  Dot: Int;
  Base, Ext: string;
begin
  if APath = '' then Exit('');
  Dot := FindExtIdx(APath);
  if Dot < 0 then Base := APath
  else Base := Copy(APath, 0, Dot);
  if AExt = '' then Exit(Base);
  if UInt8(AExt[0]) = 46 then Ext := AExt
  else Ext := '.' + AExt;
  Result := Base + Ext;
end;

static function TPath.HasExtension(const APath: string): Boolean;
begin
  Result := (FindExtIdx(APath) >= 0);
end;

static function TPath.GetTempPath(): string;
var
  Buf: TWideBuf;
  N: UInt32;
begin
  SetLength(Buf, 512);
  N := io_GetTempPathW(512, @Buf[0]);
  if N = 0 then Exit('');
  Result := WideToUtf8(@Buf[0], Int(N));
end;

static function TPath.GetTempFileName(): string;
var
  DirBuf, OutBuf, PrefBuf: TWideBuf;
  N: UInt32;
begin
  SetLength(DirBuf, 512);
  N := io_GetTempPathW(512, @DirBuf[0]);
  if N = 0 then Exit('');
  SetLength(OutBuf, 512);
  PrefBuf := Utf8ToWide('bls');
  if io_GetTempFileNameW(@DirBuf[0], WidePtr(PrefBuf), 0, @OutBuf[0]) = 0 then
    Exit('');
  Result := WideToUtf8(@OutBuf[0], -1);
end;

static function TPath.GetFullPath(const APath: string): string;
var
  WIn, WOut: TWideBuf;
  N: UInt32;
begin
  if APath = '' then Exit('');
  WIn := Utf8ToWide(APath);
  SetLength(WOut, 1024);
  N := io_GetFullPathNameW(WidePtr(WIn), 1024, @WOut[0], nil);
  if (N = 0) or (N >= 1024) then Exit(APath);
  Result := WideToUtf8(@WOut[0], Int(N));
end;

{ TFile }

static function TFile.Exists(const APath: string): Boolean;
var
  W: TWideBuf;
  Attr: UInt32;
begin
  if APath = '' then Exit(False);
  W := Utf8ToWide(APath);
  Attr := io_GetFileAttributesW(WidePtr(W));
  Result := (Attr <> IO_INVALID_ATTR) and ((Attr and IO_ATTR_DIRECTORY) = 0);
end;

static function TFile.GetSize(const APath: string): Int64;
var
  W: TWideBuf;
  H: Pointer;
  Sz: Int64;
begin
  Result := -1;
  if APath = '' then Exit;
  W := Utf8ToWide(APath);
  H := CreateFileW(WidePtr(W), IO_GENERIC_READ, IO_FILE_SHARE_READ, nil,
    IO_OPEN_EXISTING, FILE_ATTRIBUTE_NORMAL, nil);
  if Int64(H) = -1 then Exit;
  try
    Sz := 0;
    if io_GetFileSizeEx(H, @Sz) <> 0 then
      Result := Sz;
  finally
    CloseHandle(H);
  end;
end;

static function TFile.ReadAllBytes(const APath: string): TBytes;
var
  W: TWideBuf;
  H: Pointer;
  Sz: Int64;
  ReadN, Chunk, PosOff: UInt32;
begin
  SetLength(Result, 0);
  if APath = '' then Exit;
  W := Utf8ToWide(APath);
  H := CreateFileW(WidePtr(W), IO_GENERIC_READ, IO_FILE_SHARE_READ, nil,
    IO_OPEN_EXISTING, FILE_ATTRIBUTE_NORMAL, nil);
  if Int64(H) = -1 then Exit;
  try
    Sz := 0;
    if (io_GetFileSizeEx(H, @Sz) = 0) or (Sz <= 0) then Exit;
    SetLength(Result, Int(Sz));
    PosOff := 0;
    while Int64(PosOff) < Sz do
    begin
      if (Sz - Int64(PosOff)) > 16777216 then Chunk := 16777216
      else Chunk := UInt32(Sz - Int64(PosOff));
      ReadN := 0;
      if (ReadFile(H, @Result[Int(PosOff)], Chunk, @ReadN, nil) = 0) or (ReadN = 0) then
        Break;
      PosOff := PosOff + ReadN;
    end;
    if Int64(PosOff) < Sz then
      SetLength(Result, Int(PosOff));
  finally
    CloseHandle(H);
  end;
end;

static procedure TFile.WriteAllBytes(const APath: string; const ABytes: TBytes);
var
  W: TWideBuf;
  H: Pointer;
  Written: UInt32;
begin
  if APath = '' then Exit;
  W := Utf8ToWide(APath);
  H := CreateFileW(WidePtr(W), IO_GENERIC_WRITE, 0, nil,
    IO_CREATE_ALWAYS, FILE_ATTRIBUTE_NORMAL, nil);
  if Int64(H) = -1 then Exit;
  try
    if Length(ABytes) > 0 then
    begin
      Written := 0;
      WriteFile(H, @ABytes[0], UInt32(Length(ABytes)), @Written, nil);
    end;
  finally
    CloseHandle(H);
  end;
end;

static function TFile.ReadAllText(const APath: string): string;
var
  Data: TBytes;
  I, N: Int;
  SB: TStringBuilder;
begin
  Data := ReadAllBytes(APath);
  N := Length(Data);
  if N = 0 then Exit('');
  SB := TStringBuilder.Create();
  try
    for I := 0 to N - 1 do
      SB.AppendByte(Data[I]);
    Result := SB.ToString();
  finally
    SB.Free();
  end;
end;

static procedure TFile.WriteAllText(const APath, AContents: string);
var
  W: TWideBuf;
  H: Pointer;
  Written: UInt32;
begin
  if APath = '' then Exit;
  W := Utf8ToWide(APath);
  H := CreateFileW(WidePtr(W), IO_GENERIC_WRITE, 0, nil,
    IO_CREATE_ALWAYS, FILE_ATTRIBUTE_NORMAL, nil);
  if Int64(H) = -1 then Exit;
  try
    if Length(AContents) > 0 then
    begin
      Written := 0;
      WriteFile(H, PChar(AContents), UInt32(Length(AContents)), @Written, nil);
    end;
  finally
    CloseHandle(H);
  end;
end;

static procedure TFile.AppendAllText(const APath, AContents: string);
var
  W: TWideBuf;
  H: Pointer;
  Written: UInt32;
  NewPos: Int64;
begin
  if APath = '' then Exit;
  W := Utf8ToWide(APath);
  H := CreateFileW(WidePtr(W), IO_GENERIC_WRITE, 0, nil,
    IO_OPEN_ALWAYS, FILE_ATTRIBUTE_NORMAL, nil);
  if Int64(H) = -1 then Exit;
  try
    NewPos := 0;
    io_SetFilePointerEx(H, 0, @NewPos, IO_FILE_END);
    if Length(AContents) > 0 then
    begin
      Written := 0;
      WriteFile(H, PChar(AContents), UInt32(Length(AContents)), @Written, nil);
    end;
  finally
    CloseHandle(H);
  end;
end;

static function TFile.ReadAllLines(const APath: string): TStringDynArray;
var
  Txt: string;
  SL: TStringList;
  I: Int;
begin
  SetLength(Result, 0);
  Txt := ReadAllText(APath);
  if Txt = '' then Exit;
  SL := TStringList.Create();
  try
    SL.Text := Txt;
    SetLength(Result, SL.Count);
    for I := 0 to SL.Count - 1 do
      Result[I] := SL[I];
  finally
    SL.Free();
  end;
end;

static procedure TFile.Copy(const ASourceFileName, ADestFileName: string;
  AOverwrite: Boolean = False);
var
  WS, WD: TWideBuf;
  FailIfExists: Int32;
begin
  WS := Utf8ToWide(ASourceFileName);
  WD := Utf8ToWide(ADestFileName);
  if AOverwrite then FailIfExists := 0
  else FailIfExists := 1;
  io_CopyFileW(WidePtr(WS), WidePtr(WD), FailIfExists);
end;

static procedure TFile.Move(const ASourceFileName, ADestFileName: string);
var
  WS, WD: TWideBuf;
begin
  WS := Utf8ToWide(ASourceFileName);
  WD := Utf8ToWide(ADestFileName);
  io_MoveFileExW(WidePtr(WS), WidePtr(WD), IO_MOVEFILE_REPLACE_EXISTING);
end;

static procedure TFile.Delete(const APath: string);
var
  W: TWideBuf;
begin
  if APath = '' then Exit;
  W := Utf8ToWide(APath);
  io_DeleteFileW(WidePtr(W));
end;

{ TDirectory }

static function TDirectory.Exists(const APath: string): Boolean;
var
  W: TWideBuf;
  Attr: UInt32;
begin
  if APath = '' then Exit(False);
  W := Utf8ToWide(APath);
  Attr := io_GetFileAttributesW(WidePtr(W));
  Result := (Attr <> IO_INVALID_ATTR) and ((Attr and IO_ATTR_DIRECTORY) <> 0);
end;

static procedure TDirectory.CreateDirectory(const APath: string);
var
  Parent: string;
  W: TWideBuf;
begin
  if (APath = '') or Exists(APath) then Exit;
  Parent := TPath.GetDirectoryName(APath);
  if (Parent <> '') and (Parent <> APath) and (not Exists(Parent)) then
    CreateDirectory(Parent);
  W := Utf8ToWide(APath);
  io_CreateDirectoryW(WidePtr(W), nil);
end;

function EnumEntries(const APath, APattern: string; AWantDirs: Boolean): TStringDynArray;
var
  WP: TWideBuf;
  FD: TWin32FindDataW;
  HF: Pointer;
  Name, Full: string;
  Cnt, Cap: Int;
  IsDir: Boolean;
begin
  SetLength(Result, 0);
  if APath = '' then Exit;
  WP := Utf8ToWide(TPath.Combine(APath, APattern));
  HF := io_FindFirstFileW(WidePtr(WP), @FD);
  if Int64(HF) = -1 then Exit;
  Cap := 32;
  Cnt := 0;
  SetLength(Result, Cap);
  try
    repeat
      Name := WideToUtf8(@FD.CFileName[0], -1);
      if (Name <> '.') and (Name <> '..') then
      begin
        IsDir := (FD.DwFileAttributes and IO_ATTR_DIRECTORY) <> 0;
        if IsDir = AWantDirs then
        begin
          Full := TPath.Combine(APath, Name);
          if Cnt >= Cap then
          begin
            Cap := Cap * 2;
            SetLength(Result, Cap);
          end;
          Result[Cnt] := Full;
          Inc(Cnt);
        end;
      end;
    until io_FindNextFileW(HF, @FD) = 0;
  finally
    io_FindClose(HF);
  end;
  SetLength(Result, Cnt);
end;

static function TDirectory.GetFiles(const APath: string;
  const ASearchPattern: string = '*'): TStringDynArray;
begin
  Result := EnumEntries(APath, ASearchPattern, False);
end;

static function TDirectory.GetDirectories(const APath: string;
  const ASearchPattern: string = '*'): TStringDynArray;
begin
  Result := EnumEntries(APath, ASearchPattern, True);
end;

static procedure TDirectory.Delete(const APath: string; ARecursive: Boolean = False);
var
  Files, Dirs: TStringDynArray;
  I: Int;
  W: TWideBuf;
begin
  if not Exists(APath) then Exit;
  if ARecursive then
  begin
    Files := GetFiles(APath, '*');
    for I := 0 to Length(Files) - 1 do
      TFile.Delete(Files[I]);
    Dirs := GetDirectories(APath, '*');
    for I := 0 to Length(Dirs) - 1 do
      Delete(Dirs[I], True);
  end;
  W := Utf8ToWide(APath);
  io_RemoveDirectoryW(WidePtr(W));
end;

static function TDirectory.GetCurrentDirectory(): string;
var
  Buf: TWideBuf;
  N: UInt32;
begin
  SetLength(Buf, 1024);
  N := io_GetCurrentDirectoryW(1024, @Buf[0]);
  if (N = 0) or (N >= 1024) then Exit('');
  Result := WideToUtf8(@Buf[0], Int(N));
end;

static procedure TDirectory.SetCurrentDirectory(const APath: string);
var
  W: TWideBuf;
begin
  if APath = '' then Exit;
  W := Utf8ToWide(APath);
  io_SetCurrentDirectoryW(WidePtr(W));
end;

static function TDirectory.IsEmpty(const APath: string): Boolean;
begin
  Result := (Length(GetFiles(APath, '*')) = 0) and
    (Length(GetDirectories(APath, '*')) = 0);
end;

end.
