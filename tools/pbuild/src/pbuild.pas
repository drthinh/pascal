{
  pbuild 2.0.0 — Clean-room Object Pascal Project Builder for Windows x64
  Author: Nguyễn Đức Thịnh (dr.nguyenducthinh@gmail.com)
  Reads project.ini, resolves cross-project deps=, checks incremental mtimes,
  and drives pascal.exe (with --gui, --frm, --rc, --res, --icon, --manifest,
  -O*, --unit-cache, --debug, --debug-opdf) and pdr.exe.
}
program pbuild;

uses
  SysUtils, Classes, streams, Process;

const
  PBUILD_VERSION = '2.2.0';
  PBUILD_AUTHOR  = 'Nguyễn Đức Thịnh (dr.nguyenducthinh@gmail.com)';
  FILE_ATTRIBUTE_DIRECTORY = $10;
  INVALID_HANDLE_VALUE_U64 = UInt64($FFFFFFFFFFFFFFFF);

type
  TWin32FileAttrData = record
    DwFileAttributes: UInt32;
    FtCreationTimeLo: UInt32;
    FtCreationTimeHi: UInt32;
    FtLastAccessTimeLo: UInt32;
    FtLastAccessTimeHi: UInt32;
    FtLastWriteTimeLo: UInt32;
    FtLastWriteTimeHi: UInt32;
    NFileSizeHigh: UInt32;
    NFileSizeLow: UInt32;
  end;

  TWin32FindDataW = record
    DwFileAttributes: UInt32;
    FtCreationTimeLo: UInt32;
    FtCreationTimeHi: UInt32;
    FtLastAccessTimeLo: UInt32;
    FtLastAccessTimeHi: UInt32;
    FtLastWriteTimeLo: UInt32;
    FtLastWriteTimeHi: UInt32;
    NFileSizeHigh: UInt32;
    NFileSizeLow: UInt32;
    DwReserved0: UInt32;
    DwReserved1: UInt32;
    CFileName: array[0..259] of UInt16;
    CAlternateFileName: array[0..13] of UInt16;
  end;

  TWideBuf = array of UInt16;

function GetModuleFileNameA(AModule: Pointer; ABuf: Pointer; ASize: UInt32): UInt32;
  external 'kernel32' name 'GetModuleFileNameA';
function SetConsoleOutputCP(wCodePageID: UInt32): Int32;
  external 'kernel32' name 'SetConsoleOutputCP';
function GetFileAttributesExW(lpFileName: Pointer; fInfoLevelId: Int32;
  lpFileInformation: Pointer): Int32;
  external 'kernel32' name 'GetFileAttributesExW';
function FindFirstFileW(lpFileName: Pointer; lpFindFileData: Pointer): Pointer;
  external 'kernel32' name 'FindFirstFileW';
function FindNextFileW(hFindFile: Pointer; lpFindFileData: Pointer): Int32;
  external 'kernel32' name 'FindNextFileW';
function FindClose(hFindFile: Pointer): Int32;
  external 'kernel32' name 'FindClose';
function CopyFileW(lpExistingFileName, lpNewFileName: Pointer; bFailIfExists: Int32): Int32;
  external 'kernel32' name 'CopyFileW';
function RemoveDirectoryW(lpPathName: Pointer): Int32;
  external 'kernel32' name 'RemoveDirectoryW';

type
  TProjectCfg = class
  public
    BaseDir: string;
    IniPath: string;
    Name: string;
    MainFile: string;
    OutputFile: string;
    ProjType: string;     { 'console' | 'gui' | 'obj' | 'lib' | 'dll' }
    Optimize: string;     { 'size' | 'none' | 'o0'..'o3' | 'os' | 'oz' }
    Mode: string;         { '' | 'debug' | 'release' | 'fast' | 'minimal' | 'tiny' }
    FmtMode: string;      { 'off' | 'check' | 'fix' }
    LintMode: string;     { 'off' | 'on' | 'strict' }
    LintOut: string;      { optional report file path }
    IconFile: string;
    ManifestFile: string;
    ResFiles: TStringList;
    RcFiles: TStringList;
    FrmFiles: TStringList;
    UnitPaths: TStringList;
    Libs: TStringList;
    Defines: TStringList;
    Deps: TStringList;
    TestArgs: TStringList;
    constructor Create;
    destructor Destroy; override;
  end;

constructor TProjectCfg.Create;
begin
  inherited Create();
  ProjType := 'console';
  Optimize := 'size';
  Mode := '';
  FmtMode := 'off';
  LintMode := 'off';
  LintOut := '';
  ResFiles := TStringList.Create();
  RcFiles := TStringList.Create();
  FrmFiles := TStringList.Create();
  UnitPaths := TStringList.Create();
  Libs := TStringList.Create();
  Defines := TStringList.Create();
  Deps := TStringList.Create();
  TestArgs := TStringList.Create();
end;

destructor TProjectCfg.Destroy;
begin
  TestArgs.Free();
  Deps.Free();
  Defines.Free();
  Libs.Free();
  UnitPaths.Free();
  FrmFiles.Free();
  RcFiles.Free();
  ResFiles.Free();
  inherited Destroy();
end;

function Utf8ToWide(const S: string): TWideBuf;
var
  I, N, Cap, OutLen: Int;
  B, B2, B3, B4: UInt32;
  Cp: UInt32;
begin
  N := Length(S);
  Cap := N + 2;
  SetLength(Result, Cap);
  OutLen := 0;
  I := 0;
  while I < N do
  begin
    B := UInt32(S[I]);
    if B < $80 then
    begin
      Cp := B;
      Inc(I);
    end
    else if (B and $E0) = $C0 then
    begin
      if I + 1 < N then B2 := UInt32(S[I + 1]) and $3F else B2 := 0;
      Cp := ((B and $1F) shl 6) or B2;
      I := I + 2;
    end
    else if (B and $F0) = $E0 then
    begin
      if I + 1 < N then B2 := UInt32(S[I + 1]) and $3F else B2 := 0;
      if I + 2 < N then B3 := UInt32(S[I + 2]) and $3F else B3 := 0;
      Cp := ((B and $0F) shl 12) or (B2 shl 6) or B3;
      I := I + 3;
    end
    else
    begin
      if I + 1 < N then B2 := UInt32(S[I + 1]) and $3F else B2 := 0;
      if I + 2 < N then B3 := UInt32(S[I + 2]) and $3F else B3 := 0;
      if I + 3 < N then B4 := UInt32(S[I + 3]) and $3F else B4 := 0;
      Cp := ((B and $07) shl 18) or (B2 shl 12) or (B3 shl 6) or B4;
      I := I + 4;
    end;
    if OutLen + 3 >= Cap then
    begin
      Cap := Cap * 2;
      SetLength(Result, Cap);
    end;
    if Cp < $10000 then
    begin
      Result[OutLen] := UInt16(Cp);
      Inc(OutLen);
    end
    else
    begin
      Cp := Cp - $10000;
      Result[OutLen] := UInt16($D800 + (Cp shr 10));
      Result[OutLen + 1] := UInt16($DC00 + (Cp and $3FF));
      OutLen := OutLen + 2;
    end;
  end;
  Result[OutLen] := 0;
  SetLength(Result, OutLen + 1);
end;

function WideArrToUtf8(const W: array of UInt16): string;
var
  I, Len: Int;
  U, Lo: UInt32;
begin
  Result := '';
  Len := Length(W);
  I := 0;
  while (I < Len) and (W[I] <> 0) do
  begin
    U := UInt32(W[I]);
    Inc(I);
    if (U >= $D800) and (U < $DC00) and (I < Len) and (W[I] <> 0) then
    begin
      Lo := UInt32(W[I]);
      if (Lo >= $DC00) and (Lo < $E000) then
      begin
        U := $10000 + ((U - $D800) shl 10) + (Lo - $DC00);
        Inc(I);
      end;
    end;
    if U < $80 then
      Result := Result + Chr(U)
    else if U < $800 then
      Result := Result + Chr($C0 or (U shr 6)) + Chr($80 or (U and $3F))
    else if U < $10000 then
      Result := Result + Chr($E0 or (U shr 12)) + Chr($80 or ((U shr 6) and $3F)) +
        Chr($80 or (U and $3F))
    else
      Result := Result + Chr($F0 or (U shr 18)) + Chr($80 or ((U shr 12) and $3F)) +
        Chr($80 or ((U shr 6) and $3F)) + Chr($80 or (U and $3F));
  end;
end;

function GetFileMTimeU64(const APath: string): UInt64;
var
  W: TWideBuf;
  D: TWin32FileAttrData;
begin
  if APath = '' then Exit(0);
  W := Utf8ToWide(APath);
  if GetFileAttributesExW(@W[0], 0, @D) = 0 then
    Exit(0);
  Result := (UInt64(D.FtLastWriteTimeHi) shl 32) or UInt64(D.FtLastWriteTimeLo);
end;

function CopyFileWin(const ASrc, ADst: string): Boolean;
var
  WS, WD: TWideBuf;
begin
  ForceDirectories(ExtractFilePath(ExpandFileName(ADst)));
  WS := Utf8ToWide(ASrc);
  WD := Utf8ToWide(ADst);
  Result := CopyFileW(@WS[0], @WD[0], 0) <> 0;
end;

procedure DeleteTree(const ADir: string);
var
  Pattern, SubPath: string;
  WP: TWideBuf;
  FD: TWin32FindDataW;
  H: Pointer;
  Name: string;
begin
  if not DirectoryExists(ADir) then Exit;
  Pattern := IncludeTrailingPathDelimiter(ADir) + '*';
  WP := Utf8ToWide(Pattern);
  H := FindFirstFileW(@WP[0], @FD);
  if UInt64(H) <> INVALID_HANDLE_VALUE_U64 then
  begin
    repeat
      Name := WideArrToUtf8(FD.CFileName);
      if (Name <> '.') and (Name <> '..') then
      begin
        SubPath := IncludeTrailingPathDelimiter(ADir) + Name;
        if (FD.DwFileAttributes and FILE_ATTRIBUTE_DIRECTORY) <> 0 then
          DeleteTree(SubPath)
        else
          DeleteFile(SubPath);
      end;
    until FindNextFileW(H, @FD) = 0;
    FindClose(H);
  end;
  WP := Utf8ToWide(ADir);
  RemoveDirectoryW(@WP[0]);
end;

function IsWatchedSourceExt(const AName: string): Boolean;
var
  Ext: string;
begin
  Ext := LowerCase(ExtractFileExt(AName));
  Result := (Ext = '.pas') or (Ext = '.inc') or (Ext = '.frm') or
            (Ext = '.rc') or (Ext = '.res') or (Ext = '.ico') or
            (Ext = '.xml') or (LowerCase(AName) = 'project.ini');
end;

function MaxDirSourceMTime(const ADir: string; AMaxDepth: Int): UInt64;
var
  Pattern, SubPath, LowName: string;
  WP: TWideBuf;
  FD: TWin32FindDataW;
  H: Pointer;
  T: UInt64;
begin
  Result := 0;
  if (AMaxDepth < 0) or (not DirectoryExists(ADir)) then Exit;
  Pattern := IncludeTrailingPathDelimiter(ADir) + '*';
  WP := Utf8ToWide(Pattern);
  H := FindFirstFileW(@WP[0], @FD);
  if UInt64(H) = INVALID_HANDLE_VALUE_U64 then Exit;
  repeat
    LowName := LowerCase(WideArrToUtf8(FD.CFileName));
    if (LowName <> '.') and (LowName <> '..') then
    begin
      SubPath := IncludeTrailingPathDelimiter(ADir) + WideArrToUtf8(FD.CFileName);
      if (FD.DwFileAttributes and FILE_ATTRIBUTE_DIRECTORY) <> 0 then
      begin
        if (LowName <> 'bin') and (LowName <> '.pbuild-cache') and
           (LowName <> '_obj_cache') and (LowName <> '.git') then
        begin
          T := MaxDirSourceMTime(SubPath, AMaxDepth - 1);
          if T > Result then Result := T;
        end;
      end
      else
      begin
        { Skip generated *_ui.pas so regeneration does not invalidate on itself if older }
        if IsWatchedSourceExt(LowName) and (Pos('_ui.pas', LowName) < 0) then
        begin
          T := (UInt64(FD.FtLastWriteTimeHi) shl 32) or UInt64(FD.FtLastWriteTimeLo);
          if T > Result then Result := T;
        end;
      end;
    end;
  until FindNextFileW(H, @FD) = 0;
  FindClose(H);
end;

function GetSelfDir(): string;
var
  Buf: string;
  N: UInt32;
  SelfPath: string;
begin
  SetLength(Buf, 1024);
  N := GetModuleFileNameA(nil, PChar(Buf), 1024);
  if N > 0 then
    SelfPath := Copy(Buf, 0, Int(N))
  else
    SelfPath := ExpandFileName(ParamStr(0));
  Result := IncludeTrailingPathDelimiter(ExtractFilePath(SelfPath));
end;

function FindSiblingExe(const AName: string): string;
var
  Cand: string;
begin
  Cand := GetSelfDir() + AName;
  if FileExists(Cand) then
    Exit(Cand);
  Result := AName;
end;

function StripBom(const S: string): string;
begin
  if (Length(S) >= 3) and (S[0] = $EF) and (S[1] = $BB) and (S[2] = $BF) then
    Result := Copy(S, 3, Length(S) - 3)
  else
    Result := S;
end;

function ResolveProjPath(const ABaseDir, AVal: string): string;
var
  V: string;
begin
  V := Trim(AVal);
  if V = '' then Exit('');
  if (Length(V) >= 2) and (V[1] = Ord(':')) then Exit(ExpandFileName(V));
  if (Length(V) >= 1) and ((V[0] = Ord('\')) or (V[0] = Ord('/'))) then Exit(ExpandFileName(V));
  Result := ExpandFileName(IncludeTrailingPathDelimiter(ABaseDir) + V);
end;

function ResolveIniFile(const ATarget: string): string;
var
  T: string;
begin
  T := Trim(ATarget);
  while (Length(T) > 0) and (T[Length(T) - 1] = Ord('"')) do
    T := Copy(T, 0, Length(T) - 1);
  T := Trim(T);
  if T = '' then
    T := '.';
  if DirectoryExists(T) then
    Result := ExpandFileName(IncludeTrailingPathDelimiter(T) + 'project.ini')
  else
    Result := ExpandFileName(T);
end;

procedure AddUniqueItem(ADest: TStringList; const AItem: string);
var
  I: Int;
begin
  if (ADest = nil) or (AItem = '') then Exit;
  for I := 0 to ADest.Count - 1 do
    if LowerCase(ADest.Strings[I]) = LowerCase(AItem) then Exit;
  ADest.Add(AItem);
end;

procedure AddSplitList(ADest: TStringList; const AVal, ABaseDir: string; AIsPath: Boolean);
var
  S, Tok: string;
  P: Int;
begin
  S := Trim(AVal);
  while S <> '' do
  begin
    P := Pos(';', S);
    if P >= 0 then
    begin
      Tok := Trim(Copy(S, 0, P));
      S := Trim(Copy(S, P + 1, Length(S) - (P + 1)));
    end
    else
    begin
      Tok := Trim(S);
      S := '';
    end;
    if Tok = '' then Continue;
    if AIsPath then
      Tok := ResolveProjPath(ABaseDir, Tok);
    AddUniqueItem(ADest, Tok);
  end;
end;

procedure AddSplitSpaceOrSemi(ADest: TStringList; const AVal: string);
var
  S, Tok: string;
  I, N: Int;
begin
  S := Trim(AVal);
  Tok := '';
  N := Length(S);
  I := 0;
  while I < N do
  begin
    if (S[I] = Ord(';')) or (S[I] = Ord(' ')) or (S[I] = 9) then
    begin
      if Tok <> '' then
      begin
        ADest.Add(Tok);
        Tok := '';
      end;
    end
    else
      Tok := Tok + Chr(S[I]);
    Inc(I);
  end;
  if Tok <> '' then ADest.Add(Tok);
end;

function LoadProjectCfg(const ATarget: string): TProjectCfg;
var
  IniFile, Line, Key, Val, Stem: string;
  Lines: TStringList;
  I, EqPos: Int;
begin
  IniFile := ResolveIniFile(ATarget);
  if not FileExists(IniFile) then
  begin
    WriteLn(StdErr, 'pbuild error: project.ini not found: ', IniFile);
    Halt(1);
  end;
  Result := TProjectCfg.Create();
  Result.IniPath := IniFile;
  Result.BaseDir := ExcludeTrailingPathDelimiter(ExtractFilePath(IniFile));

  Lines := TStringList.Create();
  try
    Lines.LoadFromFile(IniFile);
    for I := 0 to Lines.Count - 1 do
    begin
      Line := Trim(Lines.Strings[I]);
      if I = 0 then Line := Trim(StripBom(Line));
      if Line = '' then Continue;
      if (Line[0] = Ord('#')) or (Line[0] = Ord(';')) or (Line[0] = Ord('[')) then Continue;
      EqPos := Pos('=', Line);
      if EqPos <= 0 then Continue;
      Key := LowerCase(Trim(Copy(Line, 0, EqPos)));
      Val := Trim(Copy(Line, EqPos + 1, Length(Line) - (EqPos + 1)));
      if Key = 'name' then Result.Name := Val
      else if Key = 'main' then Result.MainFile := ResolveProjPath(Result.BaseDir, Val)
      else if Key = 'output' then Result.OutputFile := ResolveProjPath(Result.BaseDir, Val)
      else if Key = 'type' then
      begin
        Result.ProjType := LowerCase(Val);
        if (Result.ProjType = '.o') or (Result.ProjType = 'object') then Result.ProjType := 'obj'
        else if (Result.ProjType = '.a') or (Result.ProjType = 'static') then Result.ProjType := 'lib'
        else if (Result.ProjType = '.dll') or (Result.ProjType = 'shared') then Result.ProjType := 'dll';
      end
      else if Key = 'optimize' then Result.Optimize := LowerCase(Val)
      else if Key = 'mode' then Result.Mode := LowerCase(Val)
      else if Key = 'fmt' then Result.FmtMode := LowerCase(Val)
      else if Key = 'lint' then Result.LintMode := LowerCase(Val)
      else if Key = 'lint-out' then Result.LintOut := ResolveProjPath(Result.BaseDir, Val)
      else if Key = 'icon' then Result.IconFile := ResolveProjPath(Result.BaseDir, Val)
      else if Key = 'manifest' then Result.ManifestFile := ResolveProjPath(Result.BaseDir, Val)
      else if Key = 'res' then AddSplitList(Result.ResFiles, Val, Result.BaseDir, True)
      else if Key = 'rc' then AddSplitList(Result.RcFiles, Val, Result.BaseDir, True)
      else if (Key = 'frm') or (Key = 'form') then AddSplitList(Result.FrmFiles, Val, Result.BaseDir, True)
      else if Key = 'unit-path' then AddSplitList(Result.UnitPaths, Val, Result.BaseDir, True)
      else if Key = 'lib' then AddSplitList(Result.Libs, Val, Result.BaseDir, True)
      else if Key = 'define' then AddSplitList(Result.Defines, Val, Result.BaseDir, False)
      else if Key = 'deps' then AddSplitList(Result.Deps, Val, Result.BaseDir, True)
      else if Key = 'test-args' then AddSplitSpaceOrSemi(Result.TestArgs, Val);
    end;
  finally
    Lines.Free();
  end;

  if Result.MainFile = '' then
  begin
    WriteLn(StdErr, 'pbuild error: main= is required in ', IniFile);
    Result.Free();
    Halt(1);
  end;
  Stem := ChangeFileExt(ExtractFileName(Result.MainFile), '');
  if Result.Name = '' then Result.Name := Stem;
  if Result.OutputFile = '' then
  begin
    if Result.ProjType = 'obj' then
      Result.OutputFile := ResolveProjPath(Result.BaseDir, 'bin\' + Stem + '.o')
    else if Result.ProjType = 'lib' then
      Result.OutputFile := ResolveProjPath(Result.BaseDir, 'bin\lib' + Stem + '.a')
    else if Result.ProjType = 'dll' then
      Result.OutputFile := ResolveProjPath(Result.BaseDir, 'bin\' + Stem + '.dll')
    else
      Result.OutputFile := ResolveProjPath(Result.BaseDir, 'bin\' + Stem + '.exe');
  end;
end;

function RunTool(const AExe: string; AArgs: TStringList): Int;
var
  Proc: TProcess;
  I: Int;
  Chunk: string;
begin
  Proc := TProcess.Create(nil);
  try
    Proc.Executable := AExe;
    if AArgs <> nil then
      for I := 0 to AArgs.Count - 1 do
        Proc.Parameters.Add(AArgs.Strings[I]);
    Proc.Execute();
    repeat
      Chunk := Proc.ReadOutput();
      if Chunk <> '' then
        Write(Chunk);
    until (Chunk = '') and (not Proc.Running);
    Proc.WaitOnExit();
    Result := Proc.ExitCode;
  finally
    Proc.Free();
  end;
end;

procedure WriteTextNoBom(const APath, AText: string);
var
  FS: TFileOutputStream;
begin
  ForceDirectories(ExtractFilePath(ExpandFileName(APath)));
  FS := TFileOutputStream.Create(APath);
  try
    if Length(AText) > 0 then
      FS.Write(PChar(AText), Length(AText));
  finally
    FS.Close();
    FS.Free();
  end;
end;

function ReadTextSafe(const APath: string): string;
var
  FS: TFileInputStream;
  Sz: Int64;
begin
  if not FileExists(APath) then Exit('');
  FS := TFileInputStream.Create(APath);
  try
    Sz := FS.Size();
    if Sz <= 0 then Exit('');
    SetLength(Result, Int(Sz));
    FS.Read(PChar(Result), Int(Sz));
  finally
    FS.Close();
    FS.Free();
  end;
end;

function EffectiveModeName(ACfg: TProjectCfg; ADebugCmd: Boolean;
  const AModeOverride: string): string;
begin
  if ADebugCmd then Exit('debug');
  Result := LowerCase(Trim(AModeOverride));
  if Result = '' then Result := LowerCase(Trim(ACfg.Mode));
  if Result = '' then Result := 'opt_' + ACfg.Optimize;
end;

function ComputeInputsMaxMTime(ACfg: TProjectCfg; const ADepOuts: TStringList): UInt64;
var
  I: Int;
  T: UInt64;
  procedure Bump(MT: UInt64);
  begin
    if MT > Result then Result := MT;
  end;
begin
  Result := 0;
  Bump(MaxDirSourceMTime(ACfg.BaseDir, 4));
  Bump(GetFileMTimeU64(ACfg.IniPath));
  Bump(GetFileMTimeU64(ACfg.MainFile));
  Bump(GetFileMTimeU64(ACfg.IconFile));
  Bump(GetFileMTimeU64(ACfg.ManifestFile));
  for I := 0 to ACfg.FrmFiles.Count - 1 do
    Bump(GetFileMTimeU64(ACfg.FrmFiles.Strings[I]));
  for I := 0 to ACfg.RcFiles.Count - 1 do
    Bump(GetFileMTimeU64(ACfg.RcFiles.Strings[I]));
  for I := 0 to ACfg.ResFiles.Count - 1 do
    Bump(GetFileMTimeU64(ACfg.ResFiles.Strings[I]));
  for I := 0 to ACfg.Libs.Count - 1 do
    Bump(GetFileMTimeU64(ACfg.Libs.Strings[I]));
  for I := 0 to ACfg.UnitPaths.Count - 1 do
  begin
    T := MaxDirSourceMTime(ACfg.UnitPaths.Strings[I], 2);
    Bump(T);
  end;
  if ADepOuts <> nil then
    for I := 0 to ADepOuts.Count - 1 do
      Bump(GetFileMTimeU64(ADepOuts.Strings[I]));
end;

function RunPasFmtForProject(ACfg: TProjectCfg; const AEffFmt: string): Int;
var
  FmtExe: string;
  FmtArgs: TStringList;
begin
  Result := 0;
  if (AEffFmt = '') or (AEffFmt = 'off') then Exit(0);
  FmtExe := FindSiblingExe('pasfmt.exe');
  if not FileExists(FmtExe) then
  begin
    WriteLn(StdErr, 'pbuild warning: pasfmt.exe not found beside pbuild.exe; skipping fmt');
    Exit(0);
  end;
  FmtArgs := TStringList.Create();
  try
    if AEffFmt = 'fix' then FmtArgs.Add('--fix')
    else FmtArgs.Add('--check');
    FmtArgs.Add(ACfg.BaseDir);
    Result := RunTool(FmtExe, FmtArgs);
  finally
    FmtArgs.Free();
  end;
end;

function RunProjectLint(ACfg: TProjectCfg; const AEffLint, AEffLintOut: string): Int;
var
  PascalExe: string;
  Args: TStringList;
  I: Int;
begin
  PascalExe := FindSiblingExe('pascal.exe');
  Args := TStringList.Create();
  try
    Args.Add('--check');
    if AEffLint = 'strict' then Args.Add('--lint-strict')
    else Args.Add('--lint');
    if AEffLintOut <> '' then
    begin
      Args.Add('--lint-out');
      Args.Add(AEffLintOut);
    end;
    for I := 0 to ACfg.UnitPaths.Count - 1 do
    begin
      Args.Add('--unit-path');
      Args.Add(ACfg.UnitPaths.Strings[I]);
    end;
    for I := 0 to ACfg.Libs.Count - 1 do
    begin
      if LowerCase(ExtractFileExt(ACfg.Libs.Strings[I])) = '.o' then
      begin
        Args.Add('--unit-path');
        Args.Add(ExcludeTrailingPathDelimiter(ExtractFilePath(ACfg.Libs.Strings[I])));
      end
      else
      begin
        Args.Add('--lib');
        Args.Add(ACfg.Libs.Strings[I]);
      end;
    end;
    for I := 0 to ACfg.Defines.Count - 1 do
    begin
      Args.Add('-d');
      Args.Add(ACfg.Defines.Strings[I]);
    end;
    Args.Add('--source');
    Args.Add(ACfg.MainFile);
    WriteLn('[pbuild] Linting ', ACfg.Name, ' -> ', ACfg.MainFile);
    Result := RunTool(PascalExe, Args);
  finally
    Args.Free();
  end;
end;

function BuildSingleProject(ACfg: TProjectCfg; ADebugCmd: Boolean;
  const AModeOverride, AFmtOverride, ALintOverride, ALintOutOverride: string;
  AForce: Boolean; ADepOuts: TStringList; out AOutBin: string): Int;
var
  PascalExe, OutDir, EffMode, EffFmt, EffLint, EffLintOut, CacheDir, StampPath, StampExpect: string;
  Args: TStringList;
  I, FmtRc: Int;
  OutMT, InMT: UInt64;
begin
  PascalExe := FindSiblingExe('pascal.exe');
  if ADebugCmd then
    AOutBin := ChangeFileExt(ACfg.OutputFile, '') + '_dbg.exe'
  else
    AOutBin := ACfg.OutputFile;

  OutDir := ExtractFilePath(AOutBin);
  if OutDir <> '' then ForceDirectories(OutDir);

  if AFmtOverride <> '' then EffFmt := AFmtOverride else EffFmt := ACfg.FmtMode;
  if ALintOverride <> '' then EffLint := ALintOverride else EffLint := ACfg.LintMode;
  if ALintOutOverride <> '' then EffLintOut := ALintOutOverride else EffLintOut := ACfg.LintOut;
  if (EffLintOut <> '') and ((EffLint = '') or (EffLint = 'off')) then
    EffLint := 'on';

  FmtRc := RunPasFmtForProject(ACfg, EffFmt);
  if FmtRc <> 0 then Exit(FmtRc);

  EffMode := EffectiveModeName(ACfg, ADebugCmd, AModeOverride);
  CacheDir := IncludeTrailingPathDelimiter(ACfg.BaseDir) + '.pbuild-cache\' + EffMode;
  StampPath := CacheDir + '\build.stamp';
  StampExpect := LowerCase(AOutBin) + '|' + EffMode + '|' + ACfg.ProjType;

  OutMT := GetFileMTimeU64(AOutBin);
  if (not AForce) and (not ADebugCmd) and (OutMT > 0) and
     (ReadTextSafe(StampPath) = StampExpect) then
  begin
    InMT := ComputeInputsMaxMTime(ACfg, ADepOuts);
    if (InMT > 0) and (OutMT >= InMT) then
    begin
      if (EffLint = 'on') or (EffLint = 'strict') then
      begin
        FmtRc := RunProjectLint(ACfg, EffLint, EffLintOut);
        if FmtRc <> 0 then Exit(FmtRc);
      end;
      WriteLn('[pbuild] Up-to-date: ', AOutBin);
      Exit(0);
    end;
  end;

  if AForce then
    DeleteTree(CacheDir);
  ForceDirectories(CacheDir);

  Args := TStringList.Create();
  try
    if ACfg.ProjType = 'gui' then
      Args.Add('--gui')
    else if ACfg.ProjType = 'dll' then
      Args.Add('--shared');
    if ADebugCmd then
    begin
      Args.Add('-O0');
      Args.Add('--debug');
      Args.Add('--debug-opdf');
    end
    else if EffMode = 'debug' then
    begin
      Args.Add('-O0');
      Args.Add('--debug');
      Args.Add('--debug-opdf');
      Args.Add('-d');
      Args.Add('DEBUG');
    end
    else if (EffMode = 'fast') or (EffMode = 'speed') or (EffMode = 'perf') then
    begin
      Args.Add('-O3');
      Args.Add('-d');
      Args.Add('RELEASE');
    end
    else if EffMode = 'release' then
    begin
      Args.Add('-O2');
      Args.Add('-d');
      Args.Add('RELEASE');
    end
    else if (EffMode = 'tiny') or (EffMode = 'minsize') then
    begin
      if ACfg.ProjType <> 'obj' then
        Args.Add('-Oz')
      else
        Args.Add('-O3');
      Args.Add('-d');
      Args.Add('RELEASE');
    end
    else if (EffMode = 'minimal') or (EffMode = 'size') then
    begin
      if ACfg.ProjType <> 'obj' then
        Args.Add('-Os')
      else
        Args.Add('-O2');
      Args.Add('-d');
      Args.Add('RELEASE');
    end
    else
    begin
      if (ACfg.Optimize = 'none') or (ACfg.Optimize = 'o0') then Args.Add('-O0')
      else if ACfg.Optimize = 'o1' then Args.Add('-O1')
      else if ACfg.Optimize = 'o2' then Args.Add('-O2')
      else if ACfg.Optimize = 'o3' then Args.Add('-O3')
      else if ACfg.Optimize = 'oz' then
      begin
        if ACfg.ProjType <> 'obj' then Args.Add('-Oz') else Args.Add('-O3');
      end
      else if ((ACfg.Optimize = 'size') or (ACfg.Optimize = 'os')) and
              (ACfg.ProjType <> 'obj') then
        Args.Add('-Os');
    end;

    for I := 0 to ACfg.FrmFiles.Count - 1 do
    begin
      Args.Add('--frm');
      Args.Add(ACfg.FrmFiles.Strings[I]);
    end;
    for I := 0 to ACfg.RcFiles.Count - 1 do
    begin
      Args.Add('--rc');
      Args.Add(ACfg.RcFiles.Strings[I]);
    end;
    for I := 0 to ACfg.ResFiles.Count - 1 do
    begin
      Args.Add('--res');
      Args.Add(ACfg.ResFiles.Strings[I]);
    end;
    if ACfg.IconFile <> '' then
    begin
      Args.Add('--icon');
      Args.Add(ACfg.IconFile);
    end;
    if ACfg.ManifestFile <> '' then
    begin
      Args.Add('--manifest');
      Args.Add(ACfg.ManifestFile);
    end;
    for I := 0 to ACfg.UnitPaths.Count - 1 do
    begin
      Args.Add('--unit-path');
      Args.Add(ACfg.UnitPaths.Strings[I]);
    end;
    for I := 0 to ACfg.Libs.Count - 1 do
    begin
      if LowerCase(ExtractFileExt(ACfg.Libs.Strings[I])) = '.o' then
      begin
        Args.Add('--unit-path');
        Args.Add(ExcludeTrailingPathDelimiter(ExtractFilePath(ACfg.Libs.Strings[I])));
      end
      else
      begin
        Args.Add('--lib');
        Args.Add(ACfg.Libs.Strings[I]);
      end;
    end;
    for I := 0 to ACfg.Defines.Count - 1 do
    begin
      Args.Add('-d');
      Args.Add(ACfg.Defines.Strings[I]);
    end;
    if (EffLint = 'on') or (EffLint = 'strict') then
    begin
      if EffLint = 'strict' then Args.Add('--lint-strict')
      else Args.Add('--lint');
      if EffLintOut <> '' then
      begin
        Args.Add('--lint-out');
        Args.Add(EffLintOut);
      end;
    end;
    Args.Add('--source');
    Args.Add(ACfg.MainFile);
    if ACfg.ProjType = 'lib' then
    begin
      Args.Add('--unit-cache');
      Args.Add(CacheDir);
      Args.Add('--emit-lib');
      Args.Add(AOutBin);
    end
    else
    begin
      if ACfg.ProjType <> 'obj' then
      begin
        Args.Add('--unit-cache');
        Args.Add(CacheDir);
      end;
      Args.Add('--output');
      Args.Add(AOutBin);
    end;

    WriteLn('[pbuild] Building ', ACfg.Name, ' (', EffMode, ') -> ', AOutBin);
    Result := RunTool(PascalExe, Args);
    if Result = 0 then
      WriteTextNoBom(StampPath, StampExpect);
  finally
    Args.Free();
  end;
end;

function BuildWithDeps(const ATarget: string; ADebugCmd: Boolean;
  const AModeOverride, AFmtOverride, ALintOverride, ALintOutOverride: string; AForce: Boolean;
  AActiveStack, ABuiltKeys, ABuiltBins, ABuiltTypes, ABuiltDlls: TStringList;
  out AOutBin: string; out AOutType: string): Int;
var
  Cfg: TProjectCfg;
  Key, DepTarget, DepOut, DepType, DstDll, MyOutDir: string;
  I, J, Idx, Rc: Int;
  DepOuts, LocalDlls: TStringList;
begin
  Cfg := LoadProjectCfg(ATarget);
  DepOuts := TStringList.Create();
  LocalDlls := TStringList.Create();
  try
    Key := LowerCase(Cfg.IniPath);
    if AActiveStack.IndexOf(Key) >= 0 then
    begin
      WriteLn(StdErr, 'pbuild error: dependency cycle detected at ', Cfg.IniPath);
      Exit(1);
    end;
    Idx := ABuiltKeys.IndexOf(Key);
    if Idx >= 0 then
    begin
      AOutBin := ABuiltBins.Strings[Idx];
      AOutType := ABuiltTypes.Strings[Idx];
      Exit(0);
    end;

    AActiveStack.Add(Key);
    try
      for I := 0 to Cfg.Deps.Count - 1 do
      begin
        DepTarget := ResolveIniFile(Cfg.Deps.Strings[I]);
        { Propagate debug or explicit mode override; keep obj/lib/dll types }
        Rc := BuildWithDeps(DepTarget, False, AModeOverride, '', '', '', AForce,
          AActiveStack, ABuiltKeys, ABuiltBins, ABuiltTypes, ABuiltDlls, DepOut, DepType);
        if Rc <> 0 then Exit(Rc);

        DepOuts.Add(DepOut);
        if DepType = 'obj' then
          AddUniqueItem(Cfg.UnitPaths, ExcludeTrailingPathDelimiter(ExtractFilePath(DepOut)))
        else if DepType = 'lib' then
          AddUniqueItem(Cfg.Libs, DepOut)
        else if DepType = 'dll' then
          AddUniqueItem(LocalDlls, DepOut);
      end;

      Rc := BuildSingleProject(Cfg, ADebugCmd, AModeOverride,
        AFmtOverride, ALintOverride, ALintOutOverride, AForce, DepOuts, AOutBin);
      if Rc <> 0 then Exit(Rc);
      AOutType := Cfg.ProjType;

      if (Cfg.ProjType = 'console') or (Cfg.ProjType = 'gui') then
      begin
        MyOutDir := IncludeTrailingPathDelimiter(ExtractFilePath(ExpandFileName(AOutBin)));
        for J := 0 to LocalDlls.Count - 1 do
        begin
          DstDll := MyOutDir + ExtractFileName(LocalDlls.Strings[J]);
          if (LowerCase(DstDll) <> LowerCase(LocalDlls.Strings[J])) and
             ((not FileExists(DstDll)) or
              (GetFileMTimeU64(LocalDlls.Strings[J]) > GetFileMTimeU64(DstDll))) then
          begin
            if CopyFileWin(LocalDlls.Strings[J], DstDll) then
              WriteLn('[pbuild] Copied DLL: ', DstDll);
          end;
        end;
      end;

      ABuiltKeys.Add(Key);
      ABuiltBins.Add(AOutBin);
      ABuiltTypes.Add(AOutType);
      Result := 0;
    finally
      AActiveStack.Delete(AActiveStack.Count - 1);
    end;
  finally
    LocalDlls.Free();
    DepOuts.Free();
    Cfg.Free();
  end;
end;

procedure PrintGraphNode(const ATarget, APrefix: string; AVisited: TStringList);
var
  Cfg: TProjectCfg;
  I: Int;
  Key, ChildPrefix: string;
begin
  Cfg := LoadProjectCfg(ATarget);
  try
    Key := LowerCase(Cfg.IniPath);
    WriteLn(APrefix, Cfg.Name, ' [', Cfg.ProjType, '] -> ', ExtractFileName(Cfg.OutputFile));
    if AVisited.IndexOf(Key) >= 0 then
    begin
      WriteLn(APrefix, '  (already listed)');
      Exit;
    end;
    AVisited.Add(Key);
    for I := 0 to Cfg.Deps.Count - 1 do
    begin
      ChildPrefix := APrefix + '  +-- ';
      PrintGraphNode(Cfg.Deps.Strings[I], ChildPrefix, AVisited);
    end;
  finally
    Cfg.Free();
  end;
end;

procedure CleanProject(const ATarget: string; AAllDeps: Boolean; AVisited: TStringList);
var
  Cfg: TProjectCfg;
  DbgBin, OpdfFile, UiFile, FrmPath, Stem, FrmDir, Key, CacheRoot: string;
  I: Int;
begin
  Cfg := LoadProjectCfg(ATarget);
  try
    Key := LowerCase(Cfg.IniPath);
    if AVisited.IndexOf(Key) >= 0 then Exit;
    AVisited.Add(Key);

    if AAllDeps then
      for I := 0 to Cfg.Deps.Count - 1 do
        CleanProject(Cfg.Deps.Strings[I], True, AVisited);

    if FileExists(Cfg.OutputFile) then
    begin
      DeleteFile(Cfg.OutputFile);
      WriteLn('[pbuild] Removed ', Cfg.OutputFile);
    end;
    DbgBin := ChangeFileExt(Cfg.OutputFile, '') + '_dbg.exe';
    if FileExists(DbgBin) then
    begin
      DeleteFile(DbgBin);
      WriteLn('[pbuild] Removed ', DbgBin);
    end;
    OpdfFile := Cfg.OutputFile + '.opdf';
    if FileExists(OpdfFile) then
    begin
      DeleteFile(OpdfFile);
      WriteLn('[pbuild] Removed ', OpdfFile);
    end;
    CacheRoot := IncludeTrailingPathDelimiter(Cfg.BaseDir) + '.pbuild-cache';
    if DirectoryExists(CacheRoot) then
    begin
      DeleteTree(CacheRoot);
      WriteLn('[pbuild] Removed ', CacheRoot);
    end;
    for I := 0 to Cfg.FrmFiles.Count - 1 do
    begin
      FrmPath := Cfg.FrmFiles.Strings[I];
      Stem := ChangeFileExt(ExtractFileName(FrmPath), '');
      FrmDir := ExtractFilePath(FrmPath);
      UiFile := FrmDir + Stem + '_ui.pas';
      if FileExists(UiFile) then
      begin
        DeleteFile(UiFile);
        WriteLn('[pbuild] Removed ', UiFile);
      end;
    end;
  finally
    Cfg.Free();
  end;
end;

procedure ScaffoldGui(const ADir: string);
var
  Dir, NameStr, PascalExe, PbuildExe: string;
begin
  Dir := ExpandFileName(ADir);
  ForceDirectories(Dir);
  NameStr := ExtractFileName(ExcludeTrailingPathDelimiter(Dir));
  if NameStr = '' then NameStr := 'MyGuiApp';
  PascalExe := FindSiblingExe('pascal.exe');
  PbuildExe := FindSiblingExe('pbuild.exe');

  WriteTextNoBom(Dir + '\project.ini',
    '# Object Pascal GUI Project (Windows x64)' + #10 +
    'name=' + NameStr + #10 +
    'main=main.pas' + #10 +
    'output=bin\' + NameStr + '.exe' + #10 +
    'type=gui' + #10 +
    'mode=minimal' + #10 +
    'form=main.frm' + #10 +
    'rc=app.rc' + #10 +
    'test-args=--test' + #10);

  WriteTextNoBom(Dir + '\main.frm',
    'object MainForm: TMainForm' + #10 +
    '  Caption = ''' + NameStr + '''' + #10 +
    '  Width = 440' + #10 +
    '  Height = 260' + #10 +
    '  object LblInfo: TLabel' + #10 +
    '    Left = 20' + #10 +
    '    Top = 20' + #10 +
    '    Width = 380' + #10 +
    '    Height = 24' + #10 +
    '    Caption = ''Xin chào từ ứng dụng GUI Object Pascal!''' + #10 +
    '  end' + #10 +
    '  object BtnHello: TButton' + #10 +
    '    Left = 20' + #10 +
    '    Top = 62' + #10 +
    '    Width = 148' + #10 +
    '    Height = 32' + #10 +
    '    Caption = ''Bấm thử''' + #10 +
    '    Default = True' + #10 +
    '    OnClick = BtnHelloClick' + #10 +
    '  end' + #10 +
    'end' + #10);

  WriteTextNoBom(Dir + '\app.rc',
    '1 VERSIONINFO' + #10 +
    'FILEVERSION 1,0,0,0' + #10 +
    'PRODUCTVERSION 1,0,0,0' + #10 +
    'BEGIN' + #10 +
    '  BLOCK "StringFileInfo"' + #10 +
    '  BEGIN' + #10 +
    '    BLOCK "040904B0"' + #10 +
    '    BEGIN' + #10 +
    '      VALUE "CompanyName", "Nguyễn Đức Thịnh"' + #10 +
    '      VALUE "FileDescription", "' + NameStr + '"' + #10 +
    '      VALUE "FileVersion", "1.0.0.0"' + #10 +
    '      VALUE "ProductName", "' + NameStr + '"' + #10 +
    '      VALUE "ProductVersion", "1.0.0.0"' + #10 +
    '    END' + #10 +
    '  END' + #10 +
    '  BLOCK "VarFileInfo"' + #10 +
    '  BEGIN' + #10 +
    '    VALUE "Translation", 0x0409, 1200' + #10 +
    '  END' + #10 +
    'END' + #10);

  WriteTextNoBom(Dir + '\main.pas',
    'program ' + NameStr + ';' + #10 +
    '{$APPTYPE GUI}' + #10 +
    '{$R main.frm}' + #10 +
    '{$R app.rc}' + #10 + #10 +
    'uses' + #10 +
    '  gui.win32, gui.classes, gui.controls, gui.stdctrls, gui.forms, main_ui;' + #10 + #10 +
    'type' + #10 +
    '  TAppForm = class(TMainFormBase)' + #10 +
    '  private' + #10 +
    '    FCount: Int32;' + #10 +
    '  public' + #10 +
    '    procedure BtnHelloClick(Sender: TObject); override;' + #10 +
    '  end;' + #10 + #10 +
    'procedure TAppForm.BtnHelloClick(Sender: TObject);' + #10 +
    'begin' + #10 +
    '  Inc(FCount);' + #10 +
    '  LblInfo.Caption := ''Đã bấm '' + IntToStrTiny(FCount) + '' lần!'';' + #10 +
    'end;' + #10 + #10 +
    'var' + #10 +
    '  MainForm: TAppForm;' + #10 +
    'begin' + #10 +
    '  Application.Initialize();' + #10 +
    '  MainForm := TAppForm.Create(nil);' + #10 +
    '  Application.MainForm := MainForm;' + #10 +
    '  if CmdLineHasArg(''--test'') then' + #10 +
    '  begin' + #10 +
    '    MainForm.BtnHelloClick(MainForm.BtnHello);' + #10 +
    '    Application.MainForm := nil;' + #10 +
    '    MainForm := nil;' + #10 +
    '    Application := nil;' + #10 +
    '    Screen := nil;' + #10 +
    '  end' + #10 +
    '  else' + #10 +
    '  begin' + #10 +
    '    MainForm.Show();' + #10 +
    '    Application.Run();' + #10 +
    '  end;' + #10 +
    'end.' + #10);

  WriteTextNoBom(Dir + '\build.bat',
    '@echo off' + #13#10 +
    'chcp 65001 >nul' + #13#10 +
    'REM 1) Build project (minimal mode, incremental cache)' + #13#10 +
    '"' + PbuildExe + '" build "%~dp0project.ini"' + #13#10 +
    'if errorlevel 1 exit /b %errorlevel%' + #13#10 +
    'REM 2) Run self-test with --debug leak check' + #13#10 +
    '"' + PbuildExe + '" test --debug "%~dp0project.ini"' + #13#10 +
    'echo Built OK using "' + PascalExe + '" (run "pbuild inspect --search <sym>" to inspect SDK libs)' + #13#10);

  WriteLn('[pbuild] Created GUI project template in ', Dir);
end;

procedure ScaffoldConsole(const ADir: string);
var
  Dir, NameStr, PbuildExe: string;
begin
  Dir := ExpandFileName(ADir);
  ForceDirectories(Dir);
  NameStr := ExtractFileName(ExcludeTrailingPathDelimiter(Dir));
  if NameStr = '' then NameStr := 'MyConsoleApp';
  PbuildExe := FindSiblingExe('pbuild.exe');

  WriteTextNoBom(Dir + '\project.ini',
    '# Object Pascal Console Project (Windows x64)' + #10 +
    'name=' + NameStr + #10 +
    'main=main.pas' + #10 +
    'output=bin\' + NameStr + '.exe' + #10 +
    'type=console' + #10 +
    'mode=minimal' + #10);

  WriteTextNoBom(Dir + '\main.pas',
    'program ' + NameStr + ';' + #10 +
    '{$APPTYPE CONSOLE}' + #10 + #10 +
    'begin' + #10 +
    '  WriteLn(''Hello from ' + NameStr + '!'');' + #10 +
    'end.' + #10);

  WriteTextNoBom(Dir + '\build.bat',
    '@echo off' + #13#10 +
    '"' + PbuildExe + '" build "%~dp0project.ini"' + #13#10 +
    'if errorlevel 1 exit /b %errorlevel%' + #13#10 +
    '"' + PbuildExe + '" test --debug "%~dp0project.ini"' + #13#10);

  WriteLn('[pbuild] Created console project template in ', Dir);
end;

procedure PrintHelp();
begin
  WriteLn('pbuild ', PBUILD_VERSION, ' - Object Pascal Project Builder (Windows x64)');
  WriteLn('Author: ', PBUILD_AUTHOR);
  WriteLn('');
  WriteLn('Usage:');
  WriteLn('  pbuild build   [mode] [--force] [dir|ini]  Incremental build + resolve deps=');
  WriteLn('  pbuild rebuild [mode] [dir|ini]            Force clean rebuild');
  WriteLn('  pbuild run     [mode] [dir|ini]            Build and run output executable');
  WriteLn('  pbuild test    [mode] [dir|ini]            Build and run with test-args=');
  WriteLn('  pbuild debug   [dir|ini]                   Build -O0 --debug --debug-opdf & run pdr');
  WriteLn('  pbuild graph   [dir|ini]                   Print project dependency DAG');
  WriteLn('  pbuild fmt     [--check] [dir|ini]         Format/check project Pascal files via pasfmt');
  WriteLn('  pbuild lint    [--strict] [--lint-out=f] [dir|ini]  Run AST style linter (pascal --check --lint)');
  WriteLn('  pbuild clean   [--all] [dir|ini]           Remove outputs, cache, *_ui.pas');
  WriteLn('  pbuild inspect [libinfo args...]           Inspect .a / .o declarations via libinfo.exe');
  WriteLn('  pbuild docs    [--html [dir] | libinfo]  Export SDK Markdown/Text/Javadoc HTML docs');
  WriteLn('  pbuild gui     [dir|project.ini]           Open visual Project Options dialog (pascal_ide)');
  WriteLn('  pbuild init-gui <dir>                      Scaffold GUI project ({$APPTYPE GUI}+{$R})');
  WriteLn('  pbuild init-console <dir>                  Scaffold Console project');
  WriteLn('  pbuild --version | --help');
  WriteLn('');
  WriteLn('Overrides (CLI): --debug | --release | --fast | --minimal | --tiny | --mode <name>');
  WriteLn('Style flags:     --fmt-check | --fmt-fix | --lint | --lint-strict | --lint-out <file>');
  WriteLn('');
  WriteLn('project.ini keys (deps/form/rc/res/lib/unit-path/define accept '';'' lists OR repeat lines):');
  WriteLn('  name=<app>                 Project display name');
  WriteLn('  main=<file.pas>            Main Pascal program or library unit (required)');
  WriteLn('  output=<out>               Output .exe / .dll / .a / .o path');
  WriteLn('  type=console|gui|obj|lib|dll  Build target type (default: console)');
  WriteLn('  mode=debug|release|fast|minimal|tiny  Build preset (-O0/-O2/-O3/-Os/-Oz)');
  WriteLn('  optimize=size|none|o0..o3|os|oz       Fallback optimization if mode= omitted');
  WriteLn('  deps=..\libA; ..\dllB      Cross-project/dir dependencies (built recursively)');
  WriteLn('  test-args=--test           Default arguments passed by "pbuild test"');
  WriteLn('  form=f1.frm; f2.frm        Form file(s) compiled via frm2pas.exe (alias: frm=)');
  WriteLn('  rc=r1.rc; r2.rc            Resource script(s) compiled via rcc.exe');
  WriteLn('  res=a.res; b.res           Precompiled Win32 .res resource file(s)');
  WriteLn('  icon=<app.ico>             Application icon');
  WriteLn('  manifest=<app.xml>         Custom Win32 manifest XML');
  WriteLn('  unit-path=dir1; dir2       Extra unit search directory(s)');
  WriteLn('  lib=a.a; b.o               Extra static .a archive(s) or .o object(s)');
  WriteLn('  define=SYM1; SYM2          Conditional define(s) (-d)');
  WriteLn('  fmt=off|check|fix          Pre-build pasfmt check/fix (default: off)');
  WriteLn('  lint=off|on|strict         Compile-time AST coding-style linter (default: off)');
  WriteLn('  lint-out=<file>            Write lint report to <file> (.json or text)');
end;

var
  Cmd, Target, OutBin, OutType, DbgScript, PdrExe, InfoExe, ModeOverride, Arg: string;
  FmtOverride, LintOverride, LintOutOverride: string;
  Cfg: TProjectCfg;
  Rc, K: Int;
  PdrArgs, InfoArgs, RunArgs, ActiveStack, BuiltKeys, BuiltBins, BuiltTypes, BuiltDlls, Visited: TStringList;
  HasCmd, HasTarget, ForceBuild, CleanAll, FmtCheckFlag: Boolean;
begin
  SetConsoleOutputCP(65001);
  if ParamCount() >= 1 then
  begin
    if (ParamStr(1) = '--version') or (ParamStr(1) = '-v') then
    begin
      WriteLn('pbuild ', PBUILD_VERSION, ' - Object Pascal Project Builder (Windows x64)');
      WriteLn('Author: ', PBUILD_AUTHOR);
      Halt(0);
    end;
    if (ParamStr(1) = '--help') or (ParamStr(1) = '-h') then
    begin
      PrintHelp();
      Halt(0);
    end;
  end;

  Cmd := 'build';
  Target := '.';
  ModeOverride := '';
  FmtOverride := '';
  LintOverride := '';
  LintOutOverride := '';
  HasCmd := False;
  HasTarget := False;
  ForceBuild := False;
  CleanAll := False;
  FmtCheckFlag := False;

  if (ParamCount() >= 1) and (ParamStr(1) = 'inspect') then
  begin
    InfoExe := FindSiblingExe('libinfo.exe');
    InfoArgs := TStringList.Create();
    try
      for K := 2 to ParamCount() do
        InfoArgs.Add(ParamStr(K));
      Rc := RunTool(InfoExe, InfoArgs);
      Halt(Rc);
    finally
      InfoArgs.Free();
    end;
  end;

  if (ParamCount() >= 1) and (ParamStr(1) = 'docs') then
  begin
    InfoExe := FindSiblingExe('libinfo.exe');
    InfoArgs := TStringList.Create();
    try
      if ParamCount() < 2 then
      begin
        InfoArgs.Add('--all');
        InfoArgs.Add('--export-md');
        InfoArgs.Add('sdk_api_reference.md');
      end
      else if (ParamCount() >= 2) and (ParamStr(2) = '--html') then
      begin
        InfoArgs.Add('--all');
        InfoArgs.Add('--export-html');
        if ParamCount() >= 3 then InfoArgs.Add(ParamStr(3))
        else InfoArgs.Add('docs\html');
      end
      else
        for K := 2 to ParamCount() do
          InfoArgs.Add(ParamStr(K));
      Rc := RunTool(InfoExe, InfoArgs);
      Halt(Rc);
    finally
      InfoArgs.Free();
    end;
  end;

  if (ParamCount() >= 1) and (ParamStr(1) = 'gui') then
  begin
    InfoExe := FindSiblingExe('pascal_ide.exe');
    if not FileExists(InfoExe) then
    begin
      WriteLn(StdErr, 'pbuild error: pascal_ide.exe not found beside pbuild.exe');
      Halt(1);
    end;
    InfoArgs := TStringList.Create();
    try
      InfoArgs.Add('--project-options');
      if ParamCount() >= 2 then
        InfoArgs.Add(ExpandFileName(ParamStr(2)))
      else
        InfoArgs.Add(ExpandFileName('project.ini'));
      Rc := RunTool(InfoExe, InfoArgs);
      Halt(Rc);
    finally
      InfoArgs.Free();
    end;
  end;

  K := 1;
  while K <= ParamCount() do
  begin
    Arg := ParamStr(K);
    if (Arg = '--mode') and (K < ParamCount()) then
    begin
      Inc(K);
      ModeOverride := LowerCase(ParamStr(K));
    end
    else if Arg = '--debug' then ModeOverride := 'debug'
    else if Arg = '--release' then ModeOverride := 'release'
    else if (Arg = '--fast') or (Arg = '--speed') then ModeOverride := 'fast'
    else if Arg = '--minimal' then ModeOverride := 'minimal'
    else if Arg = '--tiny' then ModeOverride := 'tiny'
    else if Arg = '--fmt-check' then FmtOverride := 'check'
    else if Arg = '--fmt-fix' then FmtOverride := 'fix'
    else if Arg = '--lint' then
    begin
      if LintOverride = '' then LintOverride := 'on';
    end
    else if (Arg = '--lint-strict') or (Arg = '--strict') then LintOverride := 'strict'
    else if (Arg = '--lint-out') and (K < ParamCount()) then
    begin
      Inc(K);
      LintOutOverride := ExpandFileName(ParamStr(K));
    end
    else if Copy(Arg, 0, 11) = '--lint-out=' then
      LintOutOverride := ExpandFileName(Copy(Arg, 11, Length(Arg) - 11))
    else if Arg = '--check' then FmtCheckFlag := True
    else if (Arg = '--force') or (Arg = '-f') then ForceBuild := True
    else if Arg = '--all' then CleanAll := True
    else if (not HasCmd) and (
       (Arg = 'build') or (Arg = 'rebuild') or (Arg = 'run') or
       (Arg = 'test') or (Arg = 'debug') or (Arg = 'graph') or
       (Arg = 'clean') or (Arg = 'fmt') or (Arg = 'lint') or
       (Arg = 'init-gui') or (Arg = 'init-console')) then
    begin
      Cmd := Arg;
      HasCmd := True;
    end
    else if not HasTarget then
    begin
      Target := Arg;
      HasTarget := True;
    end;
    Inc(K);
  end;

  if Cmd = 'rebuild' then
  begin
    Cmd := 'build';
    ForceBuild := True;
  end;

  if Cmd = 'init-gui' then
  begin
    if Target = '.' then Target := 'MyGuiApp';
    ScaffoldGui(Target);
    Halt(0);
  end;
  if Cmd = 'init-console' then
  begin
    if Target = '.' then Target := 'MyConsoleApp';
    ScaffoldConsole(Target);
    Halt(0);
  end;

  if Cmd = 'graph' then
  begin
    Visited := TStringList.Create();
    try
      PrintGraphNode(Target, '', Visited);
    finally
      Visited.Free();
    end;
    Halt(0);
  end;

  if Cmd = 'clean' then
  begin
    Visited := TStringList.Create();
    try
      CleanProject(Target, CleanAll, Visited);
    finally
      Visited.Free();
    end;
    Halt(0);
  end;

  if Cmd = 'fmt' then
  begin
    Cfg := LoadProjectCfg(Target);
    try
      if FmtCheckFlag or (FmtOverride = 'check') then Rc := RunPasFmtForProject(Cfg, 'check')
      else Rc := RunPasFmtForProject(Cfg, 'fix');
      Halt(Rc);
    finally
      Cfg.Free();
    end;
  end;

  if Cmd = 'lint' then
  begin
    Cfg := LoadProjectCfg(Target);
    try
      if LintOverride = '' then
      begin
        if Cfg.LintMode = 'strict' then LintOverride := 'strict'
        else LintOverride := 'on';
      end;
      if LintOutOverride = '' then LintOutOverride := Cfg.LintOut;
      Rc := RunProjectLint(Cfg, LintOverride, LintOutOverride);
      Halt(Rc);
    finally
      Cfg.Free();
    end;
  end;

  ActiveStack := TStringList.Create();
  BuiltKeys := TStringList.Create();
  BuiltBins := TStringList.Create();
  BuiltTypes := TStringList.Create();
  BuiltDlls := TStringList.Create();
  try
    Rc := BuildWithDeps(Target, Cmd = 'debug', ModeOverride,
      FmtOverride, LintOverride, LintOutOverride, ForceBuild,
      ActiveStack, BuiltKeys, BuiltBins, BuiltTypes, BuiltDlls, OutBin, OutType);
    if Rc <> 0 then
    begin
      WriteLn(StdErr, '[pbuild] Build failed (exit ', Rc, ')');
      Halt(Rc);
    end;
  finally
    BuiltDlls.Free();
    BuiltTypes.Free();
    BuiltBins.Free();
    BuiltKeys.Free();
    ActiveStack.Free();
  end;

  if Cmd = 'run' then
  begin
    WriteLn('[pbuild] Running ', OutBin);
    Rc := RunTool(OutBin, nil);
    Halt(Rc);
  end;

  if Cmd = 'test' then
  begin
    Cfg := LoadProjectCfg(Target);
    RunArgs := TStringList.Create();
    try
      for K := 0 to Cfg.TestArgs.Count - 1 do
        RunArgs.Add(Cfg.TestArgs.Strings[K]);
      WriteLn('[pbuild] Testing ', OutBin);
      Rc := RunTool(OutBin, RunArgs);
      Halt(Rc);
    finally
      RunArgs.Free();
      Cfg.Free();
    end;
  end;

  if Cmd = 'debug' then
  begin
    Cfg := LoadProjectCfg(Target);
    try
      PdrExe := FindSiblingExe('pdr.exe');
      DbgScript := IncludeTrailingPathDelimiter(Cfg.BaseDir) + 'debug.pdr';
      if FileExists(DbgScript) then
      begin
        PdrArgs := TStringList.Create();
        try
          PdrArgs.Add('--batch');
          PdrArgs.Add('--source');
          PdrArgs.Add(DbgScript);
          PdrArgs.Add(OutBin);
          WriteLn('[pbuild] Debugging with ', DbgScript);
          Rc := RunTool(PdrExe, PdrArgs);
          Halt(Rc);
        finally
          PdrArgs.Free();
        end;
      end
      else
      begin
        WriteLn('[pbuild] Debug binary ready: ', OutBin);
        WriteLn('[pbuild] Run interactive debugger: "', PdrExe, '" "', OutBin, '"');
      end;
    finally
      Cfg.Free();
    end;
  end;
end.
