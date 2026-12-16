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
  TProfileOverride = class
  public
    ModeName: string;
    Optimize: string;
    OutputFile: string;
    FmtMode: string;
    LintMode: string;
    LintDisable: string;
    MaxRoutineLines: Int32;
    LongLine: Int32;
    Defines: TStringList;
    Libs: TStringList;
    PreBuildCmds: TStringList;
    PostBuildCmds: TStringList;
    constructor Create(const AModeName: string);
    destructor Destroy; override;
  end;

  TProjectCfg = class
  public
    BaseDir: string;
    IniPath: string;
    Name: string;
    Version: string;
    Author: string;
    Company: string;
    Description: string;
    Copyright: string;
    License: string;
    MainFile: string;
    OutputFile: string;
    DebugOutputFile: string;
    DebugScript: string;
    ProjType: string;     { 'console' | 'gui' | 'obj' | 'lib' | 'dll' }
    Optimize: string;     { 'size' | 'none' | 'o0'..'o3' | 'os' | 'oz' }
    Mode: string;         { '' | 'debug' | 'release' | 'fast' | 'minimal' | 'tiny' }
    Modes: TStringList;   { simultaneous build modes: modes=minimal;debug }
    TestMode: string;     { optional mode override used by `pbuild test` }
    FmtMode: string;      { 'off' | 'check' | 'fix' }
    LintMode: string;     { 'off' | 'on' | 'strict' }
    LintOut: string;      { optional report file path }
    LintDisable: string;  { comma/semi list of disabled rules }
    MaxRoutineLines: Int32;
    LongLine: Int32;
    IconFile: string;
    ManifestFile: string;
    ResFiles: TStringList;
    RcFiles: TStringList;
    FrmFiles: TStringList;
    UnitPaths: TStringList;
    Libs: TStringList;
    Defines: TStringList;
    Deps: TStringList;
    RunArgs: TStringList;
    TestArgs: TStringList;
    PreBuildCmds: TStringList;
    PostBuildCmds: TStringList;
    CopyAssets: TStringList;
    Profiles: array of TProfileOverride;
    constructor Create;
    destructor Destroy; override;
    function FindProfile(const AModeName: string): TProfileOverride;
    function EnsureProfile(const AModeName: string): TProfileOverride;
  end;

constructor TProfileOverride.Create(const AModeName: string);
begin
  inherited Create();
  ModeName := LowerCase(Trim(AModeName));
  Optimize := '';
  OutputFile := '';
  FmtMode := '';
  LintMode := '';
  LintDisable := '';
  MaxRoutineLines := 0;
  LongLine := 0;
  Defines := TStringList.Create();
  Libs := TStringList.Create();
  PreBuildCmds := TStringList.Create();
  PostBuildCmds := TStringList.Create();
end;

destructor TProfileOverride.Destroy;
begin
  PostBuildCmds.Free();
  PreBuildCmds.Free();
  Libs.Free();
  Defines.Free();
  inherited Destroy();
end;

constructor TProjectCfg.Create;
begin
  inherited Create();
  ProjType := 'console';
  Optimize := 'size';
  Mode := '';
  Modes := TStringList.Create();
  TestMode := '';
  DebugOutputFile := '';
  DebugScript := '';
  FmtMode := 'off';
  LintMode := 'off';
  LintOut := '';
  LintDisable := '';
  MaxRoutineLines := 0;
  LongLine := 0;
  ResFiles := TStringList.Create();
  RcFiles := TStringList.Create();
  FrmFiles := TStringList.Create();
  UnitPaths := TStringList.Create();
  Libs := TStringList.Create();
  Defines := TStringList.Create();
  Deps := TStringList.Create();
  RunArgs := TStringList.Create();
  TestArgs := TStringList.Create();
  PreBuildCmds := TStringList.Create();
  PostBuildCmds := TStringList.Create();
  CopyAssets := TStringList.Create();
  SetLength(Profiles, 0);
end;

destructor TProjectCfg.Destroy;
var
  I: Int;
begin
  for I := 0 to Length(Profiles) - 1 do
    Profiles[I].Free();
  SetLength(Profiles, 0);
  CopyAssets.Free();
  PostBuildCmds.Free();
  PreBuildCmds.Free();
  TestArgs.Free();
  RunArgs.Free();
  Modes.Free();
  Deps.Free();
  Defines.Free();
  Libs.Free();
  UnitPaths.Free();
  FrmFiles.Free();
  RcFiles.Free();
  ResFiles.Free();
  inherited Destroy();
end;

function TProjectCfg.FindProfile(const AModeName: string): TProfileOverride;
var
  I: Int;
begin
  for I := 0 to Length(Profiles) - 1 do
    if Profiles[I].ModeName = LowerCase(Trim(AModeName)) then
      Exit(Profiles[I]);
  Result := nil;
end;

function TProjectCfg.EnsureProfile(const AModeName: string): TProfileOverride;
var
  N: Int;
begin
  Result := FindProfile(AModeName);
  if Result <> nil then Exit;
  Result := TProfileOverride.Create(AModeName);
  N := Length(Profiles);
  SetLength(Profiles, N + 1);
  Profiles[N] := Result;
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

function UnquoteIniVal(const AVal: string): string;
var
  N: Int;
begin
  Result := Trim(AVal);
  N := Length(Result);
  if (N >= 2) and (UInt8(Result[0]) = 34) and (UInt8(Result[N - 1]) = 34) then
    Result := Copy(Result, 1, N - 2);
end;

procedure AddSplitArgs(ADest: TStringList; const AVal: string);
var
  S, Tok: string;
  I, N: Int;
  InQuote: Boolean;
begin
  S := Trim(AVal);
  Tok := '';
  N := Length(S);
  InQuote := False;
  I := 0;
  while I < N do
  begin
    if S[I] = 34 then
      InQuote := not InQuote
    else if (not InQuote) and ((S[I] = Ord(';')) or (S[I] = Ord(' ')) or (S[I] = 9)) then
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

procedure AddModesList(ADest: TStringList; const AVal: string);
var
  S, Tok: string;
  I, N: Int;
begin
  S := Trim(AVal);
  Tok := '';
  N := Length(S);
  for I := 0 to N - 1 do
  begin
    if (S[I] = Ord(';')) or (S[I] = Ord(',')) then
    begin
      Tok := LowerCase(Trim(Tok));
      if Tok <> '' then AddUniqueItem(ADest, Tok);
      Tok := '';
    end
    else
      Tok := Tok + Chr(S[I]);
  end;
  Tok := LowerCase(Trim(Tok));
  if Tok <> '' then AddUniqueItem(ADest, Tok);
end;

function NormalizeProjType(const AVal: string): string;
begin
  Result := LowerCase(AVal);
  if (Result = '.o') or (Result = 'object') then Result := 'obj'
  else if (Result = '.a') or (Result = 'static') then Result := 'lib'
  else if (Result = '.dll') or (Result = 'shared') then Result := 'dll';
end;

procedure ApplyIniKey(ACfg: TProjectCfg; const ASec, AKey, AVal: string);
var
  Prof: TProfileOverride;
  ProfName, VClean: string;
begin
  VClean := UnquoteIniVal(AVal);
  if (Length(ASec) > 8) and (Copy(ASec, 0, 8) = 'profile.') then
  begin
    ProfName := Trim(Copy(ASec, 8, Length(ASec) - 8));
    Prof := ACfg.EnsureProfile(ProfName);
    if AKey = 'optimize' then Prof.Optimize := LowerCase(VClean)
    else if AKey = 'output' then Prof.OutputFile := ResolveProjPath(ACfg.BaseDir, VClean)
    else if (AKey = 'fmt') or (AKey = 'mode') then Prof.FmtMode := LowerCase(VClean)
    else if AKey = 'lint' then Prof.LintMode := LowerCase(VClean)
    else if (AKey = 'lint-disable') or (AKey = 'disable') then Prof.LintDisable := VClean
    else if (AKey = 'max-routine-lines') or (AKey = 'max-lines') or (AKey = 'lint-max-lines') then
      Prof.MaxRoutineLines := StrToIntDef(VClean, 0)
    else if AKey = 'long-line' then Prof.LongLine := StrToIntDef(VClean, 0)
    else if AKey = 'define' then AddSplitList(Prof.Defines, AVal, ACfg.BaseDir, False)
    else if AKey = 'lib' then AddSplitList(Prof.Libs, AVal, ACfg.BaseDir, True)
    else if AKey = 'pre-build' then AddSplitList(Prof.PreBuildCmds, AVal, ACfg.BaseDir, False)
    else if AKey = 'post-build' then AddSplitList(Prof.PostBuildCmds, AVal, ACfg.BaseDir, False);
    Exit;
  end;

  { Section-scoped [fmt] and [lint] keys (prevents `mode=` here from clobbering [project] mode=) }
  if ASec = 'fmt' then
  begin
    if (AKey = 'mode') or (AKey = 'fmt') or (AKey = 'fmt-mode') then
      ACfg.FmtMode := LowerCase(VClean)
    else if AKey = 'long-line' then
      ACfg.LongLine := StrToIntDef(VClean, 0);
    Exit;
  end;

  if ASec = 'lint' then
  begin
    if (AKey = 'mode') or (AKey = 'lint') or (AKey = 'lint-mode') then
      ACfg.LintMode := LowerCase(VClean)
    else if (AKey = 'disable') or (AKey = 'lint-disable') then
      ACfg.LintDisable := VClean
    else if (AKey = 'out') or (AKey = 'lint-out') then
      ACfg.LintOut := ResolveProjPath(ACfg.BaseDir, VClean)
    else if (AKey = 'max-lines') or (AKey = 'max-routine-lines') or (AKey = 'lint-max-lines') then
      ACfg.MaxRoutineLines := StrToIntDef(VClean, 0);
    Exit;
  end;

  if AKey = 'name' then ACfg.Name := VClean
  else if AKey = 'version' then ACfg.Version := VClean
  else if AKey = 'author' then ACfg.Author := VClean
  else if AKey = 'company' then ACfg.Company := VClean
  else if AKey = 'description' then ACfg.Description := VClean
  else if AKey = 'copyright' then ACfg.Copyright := VClean
  else if AKey = 'license' then ACfg.License := VClean
  else if AKey = 'main' then ACfg.MainFile := ResolveProjPath(ACfg.BaseDir, VClean)
  else if AKey = 'output' then ACfg.OutputFile := ResolveProjPath(ACfg.BaseDir, VClean)
  else if AKey = 'debug-output' then ACfg.DebugOutputFile := ResolveProjPath(ACfg.BaseDir, VClean)
  else if AKey = 'debug-script' then ACfg.DebugScript := ResolveProjPath(ACfg.BaseDir, VClean)
  else if AKey = 'type' then ACfg.ProjType := NormalizeProjType(VClean)
  else if AKey = 'optimize' then ACfg.Optimize := LowerCase(VClean)
  else if AKey = 'mode' then ACfg.Mode := LowerCase(VClean)
  else if AKey = 'modes' then AddModesList(ACfg.Modes, VClean)
  else if AKey = 'test-mode' then ACfg.TestMode := LowerCase(VClean)
  else if (AKey = 'fmt') or (AKey = 'fmt-mode') or (AKey = 'fmt.mode') then ACfg.FmtMode := LowerCase(VClean)
  else if (AKey = 'lint') or (AKey = 'lint-mode') or (AKey = 'lint.mode') then ACfg.LintMode := LowerCase(VClean)
  else if (AKey = 'lint-out') or (AKey = 'lint.out') then ACfg.LintOut := ResolveProjPath(ACfg.BaseDir, VClean)
  else if (AKey = 'lint-disable') or (AKey = 'lint.disable') then ACfg.LintDisable := VClean
  else if (AKey = 'max-routine-lines') or (AKey = 'max-lines') or (AKey = 'lint-max-lines') then
    ACfg.MaxRoutineLines := StrToIntDef(VClean, 0)
  else if AKey = 'long-line' then ACfg.LongLine := StrToIntDef(VClean, 0)
  else if AKey = 'icon' then ACfg.IconFile := ResolveProjPath(ACfg.BaseDir, VClean)
  else if AKey = 'manifest' then ACfg.ManifestFile := ResolveProjPath(ACfg.BaseDir, VClean)
  else if AKey = 'res' then AddSplitList(ACfg.ResFiles, AVal, ACfg.BaseDir, True)
  else if AKey = 'rc' then AddSplitList(ACfg.RcFiles, AVal, ACfg.BaseDir, True)
  else if (AKey = 'frm') or (AKey = 'form') then AddSplitList(ACfg.FrmFiles, AVal, ACfg.BaseDir, True)
  else if AKey = 'unit-path' then AddSplitList(ACfg.UnitPaths, AVal, ACfg.BaseDir, True)
  else if AKey = 'lib' then AddSplitList(ACfg.Libs, AVal, ACfg.BaseDir, True)
  else if AKey = 'define' then AddSplitList(ACfg.Defines, AVal, ACfg.BaseDir, False)
  else if AKey = 'deps' then AddSplitList(ACfg.Deps, AVal, ACfg.BaseDir, True)
  else if AKey = 'run-args' then AddSplitArgs(ACfg.RunArgs, AVal)
  else if AKey = 'test-args' then AddSplitArgs(ACfg.TestArgs, AVal)
  else if (AKey = 'pre-build') or (AKey = 'hooks.pre-build') then AddSplitList(ACfg.PreBuildCmds, AVal, ACfg.BaseDir, False)
  else if (AKey = 'post-build') or (AKey = 'hooks.post-build') then AddSplitList(ACfg.PostBuildCmds, AVal, ACfg.BaseDir, False)
  else if AKey = 'copy-assets' then AddSplitList(ACfg.CopyAssets, AVal, ACfg.BaseDir, False);
end;

function LoadProjectCfg(const ATarget: string): TProjectCfg;
var
  IniFile, Line, Key, Val, CurSec, Stem: string;
  Lines: TStringList;
  I, EqPos, N: Int;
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

  CurSec := '';
  Lines := TStringList.Create();
  try
    Lines.LoadFromFile(IniFile);
    for I := 0 to Lines.Count - 1 do
    begin
      Line := Trim(Lines.Strings[I]);
      if I = 0 then Line := Trim(StripBom(Line));
      if Line = '' then Continue;
      if (Line[0] = Ord('#')) or (Line[0] = Ord(';')) then Continue;
      N := Length(Line);
      if (Line[0] = 91) and (Line[N - 1] = 93) then
      begin
        CurSec := LowerCase(Trim(Copy(Line, 1, N - 2)));
        Continue;
      end;
      EqPos := Pos('=', Line);
      if EqPos <= 0 then Continue;
      Key := LowerCase(Trim(Copy(Line, 0, EqPos)));
      Val := Copy(Line, EqPos + 1, N - (EqPos + 1));
      ApplyIniKey(Result, CurSec, Key, Val);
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
    if ACfg.LongLine > 0 then
    begin
      FmtArgs.Add('--long-line');
      FmtArgs.Add(IntToStr(ACfg.LongLine));
    end;
    FmtArgs.Add(ACfg.BaseDir);
    Result := RunTool(FmtExe, FmtArgs);
  finally
    FmtArgs.Free();
  end;
end;

function ReplaceSubstr(const ASrc, APat, ARepl: string): string;
var
  P, Cur, PLen: Int;
begin
  Result := '';
  PLen := Length(APat);
  if PLen = 0 then Exit(ASrc);
  Cur := 0;
  while Cur < Length(ASrc) do
  begin
    P := Pos(APat, Copy(ASrc, Cur, Length(ASrc) - Cur));
    if P < 0 then
    begin
      Result := Result + Copy(ASrc, Cur, Length(ASrc) - Cur);
      Break;
    end;
    Result := Result + Copy(ASrc, Cur, P) + ARepl;
    Cur := Cur + P + PLen;
  end;
end;

function ExpandHookVars(const ACmd, ABinDir, AOutBin, ABaseDir, AEffMode,
  AProjName: string): string;
var
  OutDir: string;
begin
  OutDir := ExcludeTrailingPathDelimiter(ExtractFilePath(ExpandFileName(AOutBin)));
  Result := ACmd;
  Result := ReplaceSubstr(Result, '${BIN_DIR}', ExcludeTrailingPathDelimiter(ABinDir));
  Result := ReplaceSubstr(Result, '${OUTPUT}', AOutBin);
  Result := ReplaceSubstr(Result, '${OUT_DIR}', OutDir);
  Result := ReplaceSubstr(Result, '${BASE_DIR}', ABaseDir);
  Result := ReplaceSubstr(Result, '${MODE}', AEffMode);
  Result := ReplaceSubstr(Result, '${NAME}', AProjName);
end;

function RunShellHookList(ACmds: TStringList; const ABinDir, AOutBin,
  ABaseDir, AEffMode, AProjName, APhase: string): Int;
var
  I, Rc: Int;
  ComSpec, CmdStr, TmpCmd: string;
  Args: TStringList;
begin
  Result := 0;
  if (ACmds = nil) or (ACmds.Count = 0) then Exit(0);
  ComSpec := GetEnvironmentVariable('COMSPEC');
  if ComSpec = '' then ComSpec := 'cmd.exe';
  for I := 0 to ACmds.Count - 1 do
  begin
    CmdStr := ExpandHookVars(ACmds.Strings[I], ABinDir, AOutBin, ABaseDir, AEffMode, AProjName);
    WriteLn('[pbuild] ', APhase, ': ', CmdStr);
    TmpCmd := IncludeTrailingPathDelimiter(ABaseDir) + '.pbuild-cache\_hook_' + IntToStr(I) + '.cmd';
    WriteTextNoBom(TmpCmd, '@echo off' + #13#10 + 'chcp 65001 >nul' + #13#10 +
      'cd /d "' + ABaseDir + '"' + #13#10 + CmdStr + #13#10);
    Args := TStringList.Create();
    try
      Args.Add('/d');
      Args.Add('/c');
      Args.Add(TmpCmd);
      Rc := RunTool(ComSpec, Args);
      if Rc <> 0 then Exit(Rc);
    finally
      Args.Free();
      if FileExists(TmpCmd) then DeleteFile(TmpCmd);
    end;
  end;
end;

procedure CopyDirAssetsWorker(const ASrcDir, ADstDir: string);
var
  SR: TWin32FindDataW;
  H: Pointer;
  Pat, WSrc, WDst: TWideBuf;
  Item, SrcItem, DstItem: string;
begin
  ForceDirectories(ADstDir);
  Pat := Utf8ToWide(IncludeTrailingPathDelimiter(ASrcDir) + '*');
  H := FindFirstFileW(Pointer(Pat), @SR);
  if (H = nil) or (UInt64(H) = INVALID_HANDLE_VALUE_U64) then Exit;
  try
    repeat
      Item := WideArrToUtf8(SR.CFileName);
      if (Item = '.') or (Item = '..') then Continue;
      SrcItem := IncludeTrailingPathDelimiter(ASrcDir) + Item;
      DstItem := IncludeTrailingPathDelimiter(ADstDir) + Item;
      if (SR.DwFileAttributes and FILE_ATTRIBUTE_DIRECTORY) <> 0 then
        CopyDirAssetsWorker(SrcItem, DstItem)
      else
      begin
        WSrc := Utf8ToWide(SrcItem);
        WDst := Utf8ToWide(DstItem);
        CopyFileW(Pointer(WSrc), Pointer(WDst), 0);
      end;
    until FindNextFileW(H, @SR) = 0;
  finally
    FindClose(H);
  end;
end;

procedure RunCopyAssets(ACfg: TProjectCfg; const AOutDir: string);
var
  I: Int;
  Spec, Src, Dst: string;
  WSrc, WDst: TWideBuf;
begin
  if (ACfg.CopyAssets.Count = 0) or (AOutDir = '') then Exit;
  ForceDirectories(AOutDir);
  for I := 0 to ACfg.CopyAssets.Count - 1 do
  begin
    Spec := Trim(ACfg.CopyAssets.Strings[I]);
    if Spec = '' then Continue;
    Src := ResolveProjPath(ACfg.BaseDir, Spec);
    if DirectoryExists(Src) then
    begin
      Dst := IncludeTrailingPathDelimiter(AOutDir) + ExtractFileName(ExcludeTrailingPathDelimiter(Src));
      CopyDirAssetsWorker(Src, Dst);
      WriteLn('[pbuild] Copied asset dir -> ', Dst);
    end
    else if FileExists(Src) then
    begin
      Dst := IncludeTrailingPathDelimiter(AOutDir) + ExtractFileName(Src);
      WSrc := Utf8ToWide(Src);
      WDst := Utf8ToWide(Dst);
      CopyFileW(Pointer(WSrc), Pointer(WDst), 0);
      WriteLn('[pbuild] Copied asset -> ', Dst);
    end
    else
      WriteLn(StdErr, '[pbuild] warning: copy-assets path not found: ', Src);
  end;
end;

function HasAppMetadata(ACfg: TProjectCfg): Boolean;
begin
  Result :=
    (ACfg.Version <> '') or (ACfg.Author <> '') or
    (ACfg.Company <> '') or (ACfg.Description <> '') or (ACfg.Copyright <> '');
end;

function FormatRcVersionTuple(const AVer: string): string;
var
  Parts: array[0..3] of Int;
  Idx, I, Cur: Int;
  B: UInt8;
begin
  for I := 0 to 3 do Parts[I] := 0;
  Idx := 0;
  Cur := 0;
  for I := 0 to Length(AVer) - 1 do
  begin
    B := UInt8(AVer[I]);
    if (B >= 48) and (B <= 57) then
      Cur := Cur * 10 + Int(B - 48)
    else if (B = 46) or (B = 44) then
    begin
      if Idx < 4 then Parts[Idx] := Cur;
      Inc(Idx);
      Cur := 0;
    end;
  end;
  if Idx < 4 then Parts[Idx] := Cur;
  Result := IntToStr(Parts[0]) + ',' + IntToStr(Parts[1]) + ',' +
            IntToStr(Parts[2]) + ',' + IntToStr(Parts[3]);
end;

function RcEscapeStr(const S: string): string;
var
  I: Int;
begin
  Result := '';
  for I := 0 to Length(S) - 1 do
    if UInt8(S[I]) = 34 then Result := Result + ''''
    else Result := Result + Copy(S, I, 1);
end;

function EnsureAutoVersionRes(ACfg: TProjectCfg; const ACacheDir: string;
  out AResPath: string): Int;
var
  RccExe, RcPath, VerTuple, VerStr, Comp, Desc, CopyStr, RcBody: string;
  Args: TStringList;
begin
  AResPath := '';
  Result := 0;
  if (not HasAppMetadata(ACfg)) or
     ((ACfg.ProjType <> 'gui') and (ACfg.ProjType <> 'console') and (ACfg.ProjType <> 'dll')) then
    Exit(0);
  RccExe := FindSiblingExe('rcc.exe');
  if not FileExists(RccExe) then Exit(0);

  if ACfg.Version <> '' then VerStr := ACfg.Version else VerStr := '1.0.0.0';
  VerTuple := FormatRcVersionTuple(VerStr);
  if ACfg.Company <> '' then Comp := ACfg.Company else Comp := ACfg.Author;
  if ACfg.Description <> '' then Desc := ACfg.Description else Desc := ACfg.Name;
  if ACfg.Copyright <> '' then CopyStr := ACfg.Copyright
  else if ACfg.Author <> '' then CopyStr := 'Copyright (c) ' + ACfg.Author
  else CopyStr := 'Copyright (c)';

  RcBody :=
    '1 VERSIONINFO' + #10 +
    'FILEVERSION ' + VerTuple + #10 +
    'PRODUCTVERSION ' + VerTuple + #10 +
    'BEGIN' + #10 +
    '  BLOCK "StringFileInfo"' + #10 +
    '  BEGIN' + #10 +
    '    BLOCK "040904B0"' + #10 +
    '    BEGIN' + #10 +
    '      VALUE "CompanyName", "' + RcEscapeStr(Comp) + '"' + #10 +
    '      VALUE "FileDescription", "' + RcEscapeStr(Desc) + '"' + #10 +
    '      VALUE "FileVersion", "' + RcEscapeStr(VerStr) + '"' + #10 +
    '      VALUE "LegalCopyright", "' + RcEscapeStr(CopyStr) + '"' + #10 +
    '      VALUE "ProductName", "' + RcEscapeStr(ACfg.Name) + '"' + #10 +
    '      VALUE "ProductVersion", "' + RcEscapeStr(VerStr) + '"' + #10 +
    '    END' + #10 +
    '  END' + #10 +
    '  BLOCK "VarFileInfo"' + #10 +
    '  BEGIN' + #10 +
    '    VALUE "Translation", 0x0409, 1200' + #10 +
    '  END' + #10 +
    'END' + #10;

  RcPath := IncludeTrailingPathDelimiter(ACacheDir) + 'auto_version.rc';
  AResPath := IncludeTrailingPathDelimiter(ACacheDir) + 'auto_version.res';
  if FileExists(AResPath) and (ReadTextSafe(RcPath) = RcBody) then Exit(0);

  WriteTextNoBom(RcPath, RcBody);
  Args := TStringList.Create();
  try
    Args.Add(RcPath);
    Args.Add(AResPath);
    Result := RunTool(RccExe, Args);
  finally
    Args.Free();
  end;
end;

function EnsureCachedRcFiles(ACfg: TProjectCfg; const ACacheDir: string;
  ACachedRes: TStringList; AFallbackRc: TStringList): Int;
var
  RccExe, RcPath, ResPath, Stem: string;
  I, Rc: Int;
  Args: TStringList;
begin
  Result := 0;
  RccExe := FindSiblingExe('rcc.exe');
  for I := 0 to ACfg.RcFiles.Count - 1 do
  begin
    RcPath := ACfg.RcFiles.Strings[I];
    if (not FileExists(RccExe)) or (not FileExists(RcPath)) then
    begin
      AFallbackRc.Add(RcPath);
      Continue;
    end;
    Stem := ChangeFileExt(ExtractFileName(RcPath), '');
    ResPath := IncludeTrailingPathDelimiter(ACacheDir) + 'rc_' + IntToStr(I) + '_' + Stem + '.res';
    if (GetFileMTimeU64(ResPath) = 0) or (GetFileMTimeU64(RcPath) > GetFileMTimeU64(ResPath)) then
    begin
      Args := TStringList.Create();
      try
        Args.Add(RcPath);
        Args.Add(ResPath);
        Rc := RunTool(RccExe, Args);
        if Rc <> 0 then Exit(Rc);
      finally
        Args.Free();
      end;
    end;
    ACachedRes.Add(ResPath);
  end;
end;

function EnsureCachedFrmFiles(ACfg: TProjectCfg; const ACacheDir: string;
  out AUsedCacheUnitPath: Boolean; AFallbackFrm: TStringList): Int;
var
  FrmExe, FrmPath, Stem, OutPas: string;
  I, Rc: Int;
  Args: TStringList;
begin
  Result := 0;
  AUsedCacheUnitPath := False;
  FrmExe := FindSiblingExe('frm2pas.exe');
  for I := 0 to ACfg.FrmFiles.Count - 1 do
  begin
    FrmPath := ACfg.FrmFiles.Strings[I];
    if (not FileExists(FrmExe)) or (not FileExists(FrmPath)) then
    begin
      AFallbackFrm.Add(FrmPath);
      Continue;
    end;
    Stem := ChangeFileExt(ExtractFileName(FrmPath), '');
    OutPas := IncludeTrailingPathDelimiter(ACacheDir) + Stem + '_ui.pas';
    if (GetFileMTimeU64(OutPas) = 0) or (GetFileMTimeU64(FrmPath) > GetFileMTimeU64(OutPas)) then
    begin
      Args := TStringList.Create();
      try
        Args.Add(FrmPath);
        Args.Add(OutPas);
        Rc := RunTool(FrmExe, Args);
        if Rc <> 0 then Exit(Rc);
      finally
        Args.Free();
      end;
    end;
    AUsedCacheUnitPath := True;
  end;
end;

function Fnv1a64Hex(const S: string): string;
const
  HEX_CH = '0123456789abcdef';
var
  H: UInt64;
  I: Int;
begin
  H := UInt64(14695981039346656037);
  for I := 0 to Length(S) - 1 do
    H := (H xor UInt64(UInt8(S[I]))) * UInt64(1099511628211);
  Result := '';
  for I := 15 downto 0 do
    Result := Result + Chr(UInt8(HEX_CH[Int((H shr (I * 4)) and $0F)]));
end;

function ComputeConfigStamp(ACfg: TProjectCfg; const AOutBin, AEffMode, AEffOpt,
  AEffLint, AEffLintDis: string; AEffMaxLines: Int32;
  AProf: TProfileOverride): string;
var
  SL: TStringList;
  I: Int;
  Raw: string;
begin
  SL := TStringList.Create();
  try
    SL.Add(LowerCase(AOutBin));
    SL.Add(AEffMode);
    SL.Add(ACfg.ProjType);
    SL.Add(AEffOpt);
    SL.Add(ACfg.Version + '|' + ACfg.Company + '|' + ACfg.Description + '|' + ACfg.Copyright);
    SL.Add(LowerCase(ACfg.IconFile) + '|' + LowerCase(ACfg.ManifestFile));
    SL.Add(AEffLint + '|' + LowerCase(AEffLintDis) + '|' + IntToStr(AEffMaxLines));
    SL.Add(LowerCase(ACfg.DebugOutputFile) + '|' + ACfg.TestMode + '|' + ACfg.RunArgs.Text);
    for I := 0 to ACfg.Defines.Count - 1 do SL.Add('D:' + ACfg.Defines.Strings[I]);
    for I := 0 to ACfg.Libs.Count - 1 do SL.Add('L:' + LowerCase(ACfg.Libs.Strings[I]));
    for I := 0 to ACfg.UnitPaths.Count - 1 do SL.Add('U:' + LowerCase(ACfg.UnitPaths.Strings[I]));
    for I := 0 to ACfg.RcFiles.Count - 1 do SL.Add('RC:' + LowerCase(ACfg.RcFiles.Strings[I]));
    for I := 0 to ACfg.ResFiles.Count - 1 do SL.Add('RES:' + LowerCase(ACfg.ResFiles.Strings[I]));
    for I := 0 to ACfg.FrmFiles.Count - 1 do SL.Add('FRM:' + LowerCase(ACfg.FrmFiles.Strings[I]));
    if AProf <> nil then
    begin
      SL.Add('PO:' + LowerCase(AProf.OutputFile));
      for I := 0 to AProf.Defines.Count - 1 do SL.Add('PD:' + AProf.Defines.Strings[I]);
      for I := 0 to AProf.Libs.Count - 1 do SL.Add('PL:' + LowerCase(AProf.Libs.Strings[I]));
      for I := 0 to AProf.PreBuildCmds.Count - 1 do SL.Add('PPRE:' + AProf.PreBuildCmds.Strings[I]);
      for I := 0 to AProf.PostBuildCmds.Count - 1 do SL.Add('PPOST:' + AProf.PostBuildCmds.Strings[I]);
    end;
    Raw := SL.Text;
  finally
    SL.Free();
  end;
  Result := LowerCase(AOutBin) + '|' + AEffMode + '|' + ACfg.ProjType + '|' + Fnv1a64Hex(Raw);
end;

procedure CollectDebugSdkArgs(const APascalExe: string; AArgs: TStringList);
var
  DbgDir: string;
  SR: TWin32FindDataW;
  H: Pointer;
  Pat: TWideBuf;
  Item: string;
begin
  DbgDir := ExpandFileName(ExtractFilePath(APascalExe) + '..\lib-debug');
  if not FileExists(DbgDir + '\librtl.a') then Exit;
  AArgs.Add('--rtl-lib');
  AArgs.Add(DbgDir);
  Pat := Utf8ToWide(DbgDir + '\*.a');
  H := FindFirstFileW(Pointer(Pat), @SR);
  if (H = nil) or (UInt64(H) = INVALID_HANDLE_VALUE_U64) then Exit;
  try
    repeat
      Item := LowerCase(WideArrToUtf8(SR.CFileName));
      if (Item <> '') and (Item <> 'librtl_start.a') and (Item <> 'librtl_start_min.a') then
      begin
        AArgs.Add('--lib');
        AArgs.Add(DbgDir + '\' + WideArrToUtf8(SR.CFileName));
      end;
    until FindNextFileW(H, @SR) = 0;
  finally
    FindClose(H);
  end;
end;

var
  GCliLintDisable: string = '';
  GCliLintMaxLines: Int32 = 0;

function RunProjectLint(ACfg: TProjectCfg; const AEffLint, AEffLintOut: string): Int;
var
  PascalExe, EffDis: string;
  EffMaxL: Int32;
  Args: TStringList;
  I: Int;
begin
  PascalExe := FindSiblingExe('pascal.exe');
  if GCliLintDisable <> '' then EffDis := GCliLintDisable else EffDis := ACfg.LintDisable;
  if GCliLintMaxLines > 0 then EffMaxL := GCliLintMaxLines else EffMaxL := ACfg.MaxRoutineLines;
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
    if EffDis <> '' then
    begin
      Args.Add('--lint-disable');
      Args.Add(EffDis);
    end;
    if EffMaxL > 0 then
    begin
      Args.Add('--lint-max-lines');
      Args.Add(IntToStr(EffMaxL));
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

procedure AddOptFlagsForMode(ACfg: TProjectCfg; ADebugCmd: Boolean;
  const AEffMode, AEffOpt: string; AArgs: TStringList);
begin
  if ADebugCmd then
  begin
    AArgs.Add('-O0');
    AArgs.Add('--debug');
    AArgs.Add('--debug-opdf');
  end
  else if AEffMode = 'debug' then
  begin
    AArgs.Add('-O0');
    AArgs.Add('--debug');
    AArgs.Add('--debug-opdf');
    AArgs.Add('-d');
    AArgs.Add('DEBUG');
  end
  else if (AEffMode = 'fast') or (AEffMode = 'speed') or (AEffMode = 'perf') then
  begin
    AArgs.Add('-O3');
    AArgs.Add('-d');
    AArgs.Add('RELEASE');
  end
  else if AEffMode = 'release' then
  begin
    AArgs.Add('-O2');
    AArgs.Add('-d');
    AArgs.Add('RELEASE');
  end
  else if (AEffMode = 'tiny') or (AEffMode = 'minsize') then
  begin
    if ACfg.ProjType <> 'obj' then AArgs.Add('-Oz') else AArgs.Add('-O3');
    AArgs.Add('-d');
    AArgs.Add('RELEASE');
  end
  else if (AEffMode = 'minimal') or (AEffMode = 'size') then
  begin
    if ACfg.ProjType <> 'obj' then AArgs.Add('-Os') else AArgs.Add('-O2');
    AArgs.Add('-d');
    AArgs.Add('RELEASE');
  end
  else
  begin
    if (AEffOpt = 'none') or (AEffOpt = 'o0') then AArgs.Add('-O0')
    else if AEffOpt = 'o1' then AArgs.Add('-O1')
    else if AEffOpt = 'o2' then AArgs.Add('-O2')
    else if AEffOpt = 'o3' then AArgs.Add('-O3')
    else if AEffOpt = 'oz' then
    begin
      if ACfg.ProjType <> 'obj' then AArgs.Add('-Oz') else AArgs.Add('-O3');
    end
    else if ((AEffOpt = 'size') or (AEffOpt = 'os')) and (ACfg.ProjType <> 'obj') then
      AArgs.Add('-Os');
  end;
end;

procedure AddProjectLibArg(const APat: string; AArgs: TStringList);
begin
  if LowerCase(ExtractFileExt(APat)) = '.o' then
  begin
    AArgs.Add('--unit-path');
    AArgs.Add(ExcludeTrailingPathDelimiter(ExtractFilePath(APat)));
  end
  else
  begin
    AArgs.Add('--lib');
    AArgs.Add(APat);
  end;
end;

function BuildSingleProject(ACfg: TProjectCfg; ADebugCmd: Boolean;
  const AModeOverride, AFmtOverride, ALintOverride, ALintOutOverride: string;
  AForce, AIsMultiMode, AIsPrimaryMode: Boolean; ADepOuts: TStringList; out AOutBin: string): Int;
var
  PascalExe, OutDir, EffMode, EffFmt, EffLint, EffLintOut, EffOpt, EffLintDis: string;
  CacheDir, StampPath, StampExpect, AutoVerRes: string;
  Args, CachedRes, FallbackRc, FallbackFrm: TStringList;
  I, Rc: Int;
  EffMaxLines: Int32;
  OutMT, InMT: UInt64;
  Prof: TProfileOverride;
  UseFrmCache: Boolean;
begin
  PascalExe := FindSiblingExe('pascal.exe');
  EffMode := EffectiveModeName(ACfg, ADebugCmd, AModeOverride);
  Prof := ACfg.FindProfile(EffMode);

  if (Prof <> nil) and (Prof.OutputFile <> '') then
    AOutBin := Prof.OutputFile
  else if (EffMode = 'debug') and (ACfg.DebugOutputFile <> '') then
    AOutBin := ACfg.DebugOutputFile
  else if (EffMode = 'debug') and (LowerCase(Trim(ACfg.Mode)) <> 'debug') then
    AOutBin := ChangeFileExt(ACfg.OutputFile, '') + '_dbg' + ExtractFileExt(ACfg.OutputFile)
  else if AIsMultiMode and (not AIsPrimaryMode) then
    AOutBin := ChangeFileExt(ACfg.OutputFile, '') + '_' + EffMode + ExtractFileExt(ACfg.OutputFile)
  else
    AOutBin := ACfg.OutputFile;

  OutDir := ExtractFilePath(AOutBin);
  if OutDir <> '' then ForceDirectories(OutDir);

  EffOpt := ACfg.Optimize;
  EffFmt := ACfg.FmtMode;
  EffLint := ACfg.LintMode;
  EffLintOut := ACfg.LintOut;
  EffLintDis := ACfg.LintDisable;
  EffMaxLines := ACfg.MaxRoutineLines;
  if Prof <> nil then
  begin
    if Prof.Optimize <> '' then EffOpt := Prof.Optimize;
    if Prof.FmtMode <> '' then EffFmt := Prof.FmtMode;
    if Prof.LintMode <> '' then EffLint := Prof.LintMode;
    if Prof.LintDisable <> '' then EffLintDis := Prof.LintDisable;
    if Prof.MaxRoutineLines > 0 then EffMaxLines := Prof.MaxRoutineLines;
    if (Prof.LongLine > 0) and (ACfg.LongLine = 0) then ACfg.LongLine := Prof.LongLine;
  end;
  if AFmtOverride <> '' then EffFmt := AFmtOverride;
  if ALintOverride <> '' then EffLint := ALintOverride;
  if ALintOutOverride <> '' then EffLintOut := ALintOutOverride;
  if GCliLintDisable <> '' then EffLintDis := GCliLintDisable;
  if GCliLintMaxLines > 0 then EffMaxLines := GCliLintMaxLines;
  if (EffLintOut <> '') and ((EffLint = '') or (EffLint = 'off')) then EffLint := 'on';

  Rc := RunPasFmtForProject(ACfg, EffFmt);
  if Rc <> 0 then Exit(Rc);

  CacheDir := IncludeTrailingPathDelimiter(ACfg.BaseDir) + '.pbuild-cache\' + EffMode;
  StampPath := CacheDir + '\build.stamp';
  StampExpect := ComputeConfigStamp(ACfg, AOutBin, EffMode, EffOpt, EffLint, EffLintDis, EffMaxLines, Prof);

  OutMT := GetFileMTimeU64(AOutBin);
  if (not AForce) and (not ADebugCmd) and (OutMT > 0) and
     (ReadTextSafe(StampPath) = StampExpect) then
  begin
    InMT := ComputeInputsMaxMTime(ACfg, ADepOuts);
    if (InMT > 0) and (OutMT >= InMT) then
    begin
      if (EffLint = 'on') or (EffLint = 'strict') then
      begin
        Rc := RunProjectLint(ACfg, EffLint, EffLintOut);
        if Rc <> 0 then Exit(Rc);
      end;
      WriteLn('[pbuild] Up-to-date: ', AOutBin);
      Exit(0);
    end;
  end;

  if AForce then DeleteTree(CacheDir);
  ForceDirectories(CacheDir);

  Rc := RunShellHookList(ACfg.PreBuildCmds, GetSelfDir(), AOutBin, ACfg.BaseDir, EffMode, ACfg.Name, 'pre-build');
  if Rc <> 0 then Exit(Rc);
  if Prof <> nil then
  begin
    Rc := RunShellHookList(Prof.PreBuildCmds, GetSelfDir(), AOutBin, ACfg.BaseDir, EffMode, ACfg.Name, 'pre-build');
    if Rc <> 0 then Exit(Rc);
  end;

  Args := TStringList.Create();
  CachedRes := TStringList.Create();
  FallbackRc := TStringList.Create();
  FallbackFrm := TStringList.Create();
  try
    if ACfg.ProjType = 'gui' then Args.Add('--gui')
    else if ACfg.ProjType = 'dll' then Args.Add('--shared');
    AddOptFlagsForMode(ACfg, ADebugCmd, EffMode, EffOpt, Args);

    Rc := EnsureAutoVersionRes(ACfg, CacheDir, AutoVerRes);
    if Rc <> 0 then Exit(Rc);
    if AutoVerRes <> '' then begin Args.Add('--res'); Args.Add(AutoVerRes); end;

    Rc := EnsureCachedRcFiles(ACfg, CacheDir, CachedRes, FallbackRc);
    if Rc <> 0 then Exit(Rc);
    for I := 0 to CachedRes.Count - 1 do begin Args.Add('--res'); Args.Add(CachedRes.Strings[I]); end;
    for I := 0 to FallbackRc.Count - 1 do begin Args.Add('--rc'); Args.Add(FallbackRc.Strings[I]); end;

    Rc := EnsureCachedFrmFiles(ACfg, CacheDir, UseFrmCache, FallbackFrm);
    if Rc <> 0 then Exit(Rc);
    for I := 0 to FallbackFrm.Count - 1 do begin Args.Add('--frm'); Args.Add(FallbackFrm.Strings[I]); end;
    if UseFrmCache then begin Args.Add('--unit-path'); Args.Add(CacheDir); end;

    for I := 0 to ACfg.ResFiles.Count - 1 do begin Args.Add('--res'); Args.Add(ACfg.ResFiles.Strings[I]); end;
    if ACfg.IconFile <> '' then begin Args.Add('--icon'); Args.Add(ACfg.IconFile); end;
    if ACfg.ManifestFile <> '' then begin Args.Add('--manifest'); Args.Add(ACfg.ManifestFile); end;

    if (EffMode = 'debug') or ADebugCmd then CollectDebugSdkArgs(PascalExe, Args);
    for I := 0 to ACfg.UnitPaths.Count - 1 do begin Args.Add('--unit-path'); Args.Add(ACfg.UnitPaths.Strings[I]); end;
    for I := 0 to ACfg.Libs.Count - 1 do AddProjectLibArg(ACfg.Libs.Strings[I], Args);
    for I := 0 to ACfg.Defines.Count - 1 do begin Args.Add('-d'); Args.Add(ACfg.Defines.Strings[I]); end;
    if Prof <> nil then
    begin
      for I := 0 to Prof.Libs.Count - 1 do AddProjectLibArg(Prof.Libs.Strings[I], Args);
      for I := 0 to Prof.Defines.Count - 1 do begin Args.Add('-d'); Args.Add(Prof.Defines.Strings[I]); end;
    end;

    if (EffLint = 'on') or (EffLint = 'strict') then
    begin
      if EffLint = 'strict' then Args.Add('--lint-strict') else Args.Add('--lint');
      if EffLintOut <> '' then begin Args.Add('--lint-out'); Args.Add(EffLintOut); end;
      if EffLintDis <> '' then begin Args.Add('--lint-disable'); Args.Add(EffLintDis); end;
      if EffMaxLines > 0 then begin Args.Add('--lint-max-lines'); Args.Add(IntToStr(EffMaxLines)); end;
    end;
    Args.Add('--source');
    Args.Add(ACfg.MainFile);
    if ACfg.ProjType = 'lib' then
    begin
      Args.Add('--unit-cache'); Args.Add(CacheDir);
      Args.Add('--emit-lib'); Args.Add(AOutBin);
    end
    else
    begin
      if ACfg.ProjType <> 'obj' then begin Args.Add('--unit-cache'); Args.Add(CacheDir); end;
      Args.Add('--output'); Args.Add(AOutBin);
    end;

    WriteLn('[pbuild] Building ', ACfg.Name, ' (', EffMode, ') -> ', AOutBin);
    Result := RunTool(PascalExe, Args);
    if Result = 0 then
    begin
      RunCopyAssets(ACfg, OutDir);
      Rc := RunShellHookList(ACfg.PostBuildCmds, GetSelfDir(), AOutBin, ACfg.BaseDir, EffMode, ACfg.Name, 'post-build');
      if Rc = 0 then
      begin
        if Prof <> nil then
          Rc := RunShellHookList(Prof.PostBuildCmds, GetSelfDir(), AOutBin, ACfg.BaseDir, EffMode, ACfg.Name, 'post-build');
      end;
      if Rc <> 0 then Result := Rc
      else WriteTextNoBom(StampPath, StampExpect);
    end;
  finally
    FallbackFrm.Free();
    FallbackRc.Free();
    CachedRes.Free();
    Args.Free();
  end;
end;

function BuildWithDeps(const ATarget: string; ADebugCmd: Boolean;
  const AModeOverride, AFmtOverride, ALintOverride, ALintOutOverride: string;
  AForce, AIsMultiMode, AIsPrimaryMode: Boolean;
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
        Rc := BuildWithDeps(DepTarget, False, AModeOverride, '', '', '', AForce, False, True,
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
        AFmtOverride, ALintOverride, ALintOutOverride, AForce, AIsMultiMode, AIsPrimaryMode, DepOuts, AOutBin);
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

procedure CleanModeSuffixFile(ACfg: TProjectCfg; const ASuf: string);
var
  P: string;
begin
  P := ChangeFileExt(ACfg.OutputFile, '') + '_' + ASuf + ExtractFileExt(ACfg.OutputFile);
  if FileExists(P) then
  begin
    DeleteFile(P);
    WriteLn('[pbuild] Removed ', P);
  end;
end;

procedure CleanProject(const ATarget: string; AAllDeps: Boolean; AVisited: TStringList);
var
  Cfg: TProjectCfg;
  OpdfFile, UiFile, FrmPath, Stem, FrmDir, Key, CacheRoot: string;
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
    if (Cfg.DebugOutputFile <> '') and FileExists(Cfg.DebugOutputFile) then
    begin
      DeleteFile(Cfg.DebugOutputFile);
      WriteLn('[pbuild] Removed ', Cfg.DebugOutputFile);
    end;
    for I := 0 to Length(Cfg.Profiles) - 1 do
    begin
      if (Cfg.Profiles[I].OutputFile <> '') and FileExists(Cfg.Profiles[I].OutputFile) then
      begin
        DeleteFile(Cfg.Profiles[I].OutputFile);
        WriteLn('[pbuild] Removed ', Cfg.Profiles[I].OutputFile);
      end;
    end;
    CleanModeSuffixFile(Cfg, 'dbg');
    CleanModeSuffixFile(Cfg, 'release');
    CleanModeSuffixFile(Cfg, 'minimal');
    CleanModeSuffixFile(Cfg, 'tiny');
    CleanModeSuffixFile(Cfg, 'fast');
    for I := 0 to Cfg.Modes.Count - 1 do
      CleanModeSuffixFile(Cfg, Cfg.Modes.Strings[I]);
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
    '[project]' + #10 +
    'name=' + NameStr + #10 +
    'main=main.pas' + #10 +
    'output=bin\' + NameStr + '.exe' + #10 +
    'type=gui' + #10 +
    'mode=minimal' + #10 +
    'form=main.frm' + #10 +
    'rc=app.rc' + #10 +
    'test-args=--test' + #10 + #10 +
    '[metadata]' + #10 +
    'version=1.0.0.0' + #10 +
    'author=Tác giả dự án' + #10 +
    'description=Ứng dụng GUI ' + NameStr + ' viết bằng Pascal Windows x64' + #10 + #10 +
    '[fmt]' + #10 +
    'mode=off' + #10 + #10 +
    '[lint]' + #10 +
    'mode=on' + #10 +
    'disable=LINT-004' + #10 + #10 +
    '[profile.debug]' + #10 +
    'define=VERBOSE_LOG' + #10 + #10 +
    '[profile.release]' + #10 +
    'define=PROD_BUILD' + #10);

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
    '"' + PbuildExe + '" build "%~dp0project.ini"' + #13#10 +
    'exit /b %errorlevel%' + #13#10);

  WriteLn('[pbuild] Created GUI project template in ', Dir);
  WriteLn('');
  WriteLn('Huong dan nhanh (Quickstart):');
  WriteLn('  1) Bien dich nhanh      : pbuild build "', Dir, '"');
  WriteLn('  2) Chay & test (--debug): pbuild test --debug "', Dir, '"');
  WriteLn('  3) Kiem tra style/lint  : pbuild fmt "', Dir, '" && pbuild lint "', Dir, '"');
  WriteLn('  4) Chinh sua project.ini: pbuild gui "', Dir, '\project.ini"');
  WriteLn('  5) Xem huong dan day du : pbuild guide');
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
    '[project]' + #10 +
    'name=' + NameStr + #10 +
    'main=main.pas' + #10 +
    'output=bin\' + NameStr + '.exe' + #10 +
    'type=console' + #10 +
    'mode=minimal' + #10 + #10 +
    '[metadata]' + #10 +
    'version=1.0.0.0' + #10 +
    'author=Tác giả dự án' + #10 +
    'description=Ứng dụng Console ' + NameStr + ' trên Blaise Win64' + #10 + #10 +
    '[fmt]' + #10 +
    'mode=off' + #10 + #10 +
    '[lint]' + #10 +
    'mode=on' + #10 + #10 +
    '[profile.debug]' + #10 +
    'define=VERBOSE_LOG' + #10);

  WriteTextNoBom(Dir + '\main.pas',
    'program ' + NameStr + ';' + #10 +
    '{$APPTYPE CONSOLE}' + #10 + #10 +
    'begin' + #10 +
    '  WriteLn(''Hello from ' + NameStr + '!'');' + #10 +
    'end.' + #10);

  WriteTextNoBom(Dir + '\build.bat',
    '@echo off' + #13#10 +
    'chcp 65001 >nul' + #13#10 +
    '"' + PbuildExe + '" build "%~dp0project.ini"' + #13#10 +
    'exit /b %errorlevel%' + #13#10);

  WriteLn('[pbuild] Created console project template in ', Dir);
  WriteLn('');
  WriteLn('Huong dan nhanh (Quickstart):');
  WriteLn('  1) Bien dich          : pbuild build "', Dir, '"');
  WriteLn('  2) Chay ung dung      : pbuild run "', Dir, '"');
  WriteLn('  3) Debug voi lib-debug: pbuild debug "', Dir, '"');
  WriteLn('  4) Chuan hoa & lint   : pbuild fmt "', Dir, '" && pbuild lint "', Dir, '"');
  WriteLn('  5) Huong dan chi tiet : pbuild guide');
end;

procedure PrintCreateProjectGuide;
begin
  WriteLn('=========================================================================');
  WriteLn('  HUONG DAN TAO & QUAN LY DU AN VOI pbuild (Blaise Windows x64 SDK)');
  WriteLn('=========================================================================');
  WriteLn('');
  WriteLn('1. Tao du an mau moi:');
  WriteLn('   - Ung dung Console : pbuild init-console DuAnCuaToi');
  WriteLn('   - Ung dung GUI     : pbuild init-gui DuAnGui  (co san .frm + .rc)');
  WriteLn('');
  WriteLn('2. Cau truc file project.ini chuan (ho tro dau cach sau dau "=", v.d. author=Nguyen A):');
  WriteLn('   [project]    name, main, output, debug-output, debug-script, type (gui|console|dll|lib|obj)');
  WriteLn('                mode (debug|release|fast|minimal|tiny), modes=minimal;debug, test-mode, run-args, test-args');
  WriteLn('                form=main.frm; sub.frm | rc=app.rc | res=... | icon=... | unit-path=... | lib=... | deps=...');
  WriteLn('   [metadata]   version=1.0.0.0 | author=... | company=... | description=... | copyright=... | license=...');
  WriteLn('                (pbuild tu dong sinh VERSIONINFO resource tu [metadata] va cache tai .pbuild-cache\)');
  WriteLn('   [fmt]        mode=off|check|fix | long-line=120');
  WriteLn('   [lint]       mode=off|on|strict | out=report.txt | disable=LINT-004 | max-lines=180');
  WriteLn('   [hooks]      pre-build=... | post-build=... | copy-assets=assets\;config.ini');
  WriteLn('                (bien hook: ${BIN_DIR}, ${OUTPUT}, ${OUT_DIR}, ${BASE_DIR}, ${MODE}, ${NAME})');
  WriteLn('   [profile.<mode>]  Ghi de output, optimize, define, lib, lint, pre-build, post-build theo che do');
  WriteLn('');
  WriteLn('3. Quy trinh build / debug / kiem tra hang ngay:');
  WriteLn('   - Build tang toc (incremental cache .rc/.res/.frm/.o + hash build.stamp):  pbuild build');
  WriteLn('   - Debug sau vao SDK/RTL (xuat ra *_dbg.exe hoac debug-output=):            pbuild debug  hoac  pbuild build --debug');
  WriteLn('   - Format ma nguon theo CODING_STYLE:                                      pbuild fmt  (hoac pbuild fmt --check)');
  WriteLn('   - Kiem tra AST/semantic LINT-001..015:                                    pbuild lint --strict --lint-out=lint.txt');
  WriteLn('   - Tra cuu nguyen nhan loi & code mau:                                     pbuild explain <MA_LOI>  (v.d. LINT-006, EDatabaseError)');
  WriteLn('   - Mo giao dien cau hinh truc quan trong pascal_ide:                       pbuild gui');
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
  WriteLn('  pbuild debug   [dir|ini]                   Build -O0 --debug --debug-opdf (uses lib-debug\ if present)');
  WriteLn('  pbuild graph   [dir|ini]                   Print project dependency DAG');
  WriteLn('  pbuild fmt     [--check] [dir|ini]         Format/check project Pascal files via pasfmt');
  WriteLn('  pbuild lint    [--strict] [--lint-out=f] [dir|ini]  Run AST style linter (pascal --check --lint)');
  WriteLn('  pbuild clean   [--all] [dir|ini]           Remove outputs, cache, *_ui.pas');
  WriteLn('  pbuild inspect [libinfo args...]           Inspect .a / .o declarations via libinfo.exe');
  WriteLn('  pbuild explain [code|keyword|all]          Explain errors/lint rules with fix examples (libinfo)');
  WriteLn('  pbuild docs    [--html [dir] | libinfo]    Export SDK Markdown/Text/Javadoc HTML docs');
  WriteLn('  pbuild gui     [dir|project.ini]           Open visual Project Options dialog (pascal_ide)');
  WriteLn('  pbuild init-gui <dir>                      Scaffold GUI project ([project]+[metadata]+[lint]+[profile])');
  WriteLn('  pbuild init-console <dir>                  Scaffold Console project with quickstart guide');
  WriteLn('  pbuild guide                               Show step-by-step project creation & CLI guide');
  WriteLn('  pbuild --version | --help');
  WriteLn('');
  WriteLn('Overrides (CLI): --debug | --release | --fast | --minimal | --tiny | --mode <name> | --modes=<list> | --all-modes');
  WriteLn('Style flags:     --fmt-check | --fmt-fix | --lint | --lint-strict | --lint-out <f> | --lint-disable <csv> | --lint-max-lines <N>');
  WriteLn('');
  WriteLn('project.ini sections & keys (supports spaces after "=", ";" lists, or repeat lines):');
  WriteLn('  [project]  name, main, output, debug-output, debug-script, type, mode, modes, test-mode, optimize, deps,');
  WriteLn('             form/frm, rc, res, icon, manifest, unit-path, lib, define, run-args, test-args');
  WriteLn('  [metadata] version, author, company, description, copyright, license -> auto VERSIONINFO');
  WriteLn('  [fmt]      mode=off|check|fix, long-line=120');
  WriteLn('  [lint]     mode=off|on|strict, out=<file>, disable=<csv>, max-lines=180');
  WriteLn('  [hooks]    pre-build, post-build, copy-assets (vars: ${BIN_DIR},${OUTPUT},${OUT_DIR},${BASE_DIR},${MODE},${NAME})');
  WriteLn('  [profile.<mode>] output, optimize, fmt, lint, disable, max-lines, define, lib, pre-build, post-build');
end;

var
  Cmd, Target, OutBin, OutType, DbgScript, PdrExe, InfoExe, ModeOverride, Arg, PrimaryMode, ModeTok: string;
  FmtOverride, LintOverride, LintOutOverride: string;
  Cfg: TProjectCfg;
  Rc, K, MI: Int;
  PdrArgs, InfoArgs, RunArgs, ActiveStack, BuiltKeys, BuiltBins, BuiltTypes, BuiltDlls, Visited: TStringList;
  CliModes, TargetModes, SummaryModes, SummaryBins: TStringList;
  HasCmd, HasTarget, ForceBuild, CleanAll, FmtCheckFlag, AllModesFlag, IsMulti: Boolean;
  BinSz: UInt32;
  FSz: TFileInputStream;
begin
  SetConsoleOutputCP(65001);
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
  AllModesFlag := False;
  CliModes := TStringList.Create();
  TargetModes := TStringList.Create();
  SummaryModes := TStringList.Create();
  SummaryBins := TStringList.Create();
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

  if (ParamCount() >= 1) and (ParamStr(1) = 'explain') then
  begin
    InfoExe := FindSiblingExe('libinfo.exe');
    InfoArgs := TStringList.Create();
    try
      if ParamCount() < 2 then
        InfoArgs.Add('--list-errors')
      else
      begin
        InfoArgs.Add('--explain');
        InfoArgs.Add(ParamStr(2));
      end;
      Rc := RunTool(InfoExe, InfoArgs);
      Halt(Rc);
    finally
      InfoArgs.Free();
    end;
  end;

  if (ParamCount() >= 1) and (ParamStr(1) = 'guide') then
  begin
    PrintCreateProjectGuide();
    Halt(0);
  end;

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
    else if (Arg = '--modes') and (K < ParamCount()) then
    begin
      Inc(K);
      AddModesList(CliModes, ParamStr(K));
    end
    else if Copy(Arg, 0, 8) = '--modes=' then
      AddModesList(CliModes, Copy(Arg, 8, Length(Arg) - 8))
    else if Arg = '--all-modes' then AllModesFlag := True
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
    else if (Arg = '--lint-disable') and (K < ParamCount()) then
    begin
      Inc(K);
      GCliLintDisable := ParamStr(K);
    end
    else if Copy(Arg, 0, 15) = '--lint-disable=' then
      GCliLintDisable := Copy(Arg, 15, Length(Arg) - 15)
    else if (Arg = '--lint-max-lines') and (K < ParamCount()) then
    begin
      Inc(K);
      GCliLintMaxLines := StrToIntDef(ParamStr(K), 0);
    end
    else if Copy(Arg, 0, 17) = '--lint-max-lines=' then
      GCliLintMaxLines := StrToIntDef(Copy(Arg, 17, Length(Arg) - 17), 0)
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

  if (Cmd = 'test') and (ModeOverride = '') then
  begin
    Cfg := LoadProjectCfg(Target);
    try
      if Cfg.TestMode <> '' then ModeOverride := Cfg.TestMode;
    finally
      Cfg.Free();
    end;
  end;

  Cfg := LoadProjectCfg(Target);
  try
    if CliModes.Count > 0 then
    begin
      for K := 0 to CliModes.Count - 1 do
        AddUniqueItem(TargetModes, CliModes.Strings[K]);
    end
    else if AllModesFlag then
    begin
      if Trim(Cfg.Mode) <> '' then AddUniqueItem(TargetModes, LowerCase(Trim(Cfg.Mode)));
      for K := 0 to Cfg.Modes.Count - 1 do
        AddUniqueItem(TargetModes, Cfg.Modes.Strings[K]);
      for K := 0 to Length(Cfg.Profiles) - 1 do
        if Cfg.Profiles[K].ModeName <> '' then AddUniqueItem(TargetModes, Cfg.Profiles[K].ModeName);
      if TargetModes.Count = 0 then TargetModes.Add('minimal');
    end
    else if (ModeOverride = '') and (Cmd = 'build') and (Cfg.Modes.Count > 0) then
    begin
      for K := 0 to Cfg.Modes.Count - 1 do
        AddUniqueItem(TargetModes, Cfg.Modes.Strings[K]);
    end
    else
      TargetModes.Add(ModeOverride);

    PrimaryMode := LowerCase(Trim(Cfg.Mode));
    if (PrimaryMode = '') and (TargetModes.Count > 0) then
      PrimaryMode := TargetModes.Strings[0];
  finally
    Cfg.Free();
  end;

  IsMulti := (Cmd = 'build') and (TargetModes.Count > 1);
  if (not IsMulti) and (TargetModes.Count >= 1) and (ModeOverride = '') then
    ModeOverride := TargetModes.Strings[0];

  if IsMulti then
  begin
    for MI := 0 to TargetModes.Count - 1 do
    begin
      ModeTok := TargetModes.Strings[MI];
      ActiveStack := TStringList.Create();
      BuiltKeys := TStringList.Create();
      BuiltBins := TStringList.Create();
      BuiltTypes := TStringList.Create();
      BuiltDlls := TStringList.Create();
      try
        Rc := BuildWithDeps(Target, False, ModeTok,
          FmtOverride, LintOverride, LintOutOverride, ForceBuild,
          True, SameText(ModeTok, PrimaryMode),
          ActiveStack, BuiltKeys, BuiltBins, BuiltTypes, BuiltDlls, OutBin, OutType);
        if Rc <> 0 then
        begin
          WriteLn(StdErr, '[pbuild] Build failed in mode ', ModeTok, ' (exit ', Rc, ')');
          Halt(Rc);
        end;
        SummaryModes.Add(ModeTok);
        SummaryBins.Add(OutBin);
      finally
        BuiltDlls.Free();
        BuiltTypes.Free();
        BuiltBins.Free();
        BuiltKeys.Free();
        ActiveStack.Free();
      end;
    end;
    for MI := 0 to SummaryModes.Count - 1 do
    begin
      BinSz := 0;
      if FileExists(SummaryBins.Strings[MI]) then
      begin
        FSz := TFileInputStream.Create(SummaryBins.Strings[MI]);
        try
          BinSz := UInt32(FSz.Size());
        finally
          FSz.Free();
        end;
      end;
      WriteLn('[pbuild] Multi-mode summary: ', SummaryModes.Strings[MI], ' -> ', SummaryBins.Strings[MI], ' (', BinSz, ' B)');
    end;
    SummaryBins.Free();
    SummaryModes.Free();
    TargetModes.Free();
    CliModes.Free();
    Halt(0);
  end;

  ActiveStack := TStringList.Create();
  BuiltKeys := TStringList.Create();
  BuiltBins := TStringList.Create();
  BuiltTypes := TStringList.Create();
  BuiltDlls := TStringList.Create();
  try
    Rc := BuildWithDeps(Target, Cmd = 'debug', ModeOverride,
      FmtOverride, LintOverride, LintOutOverride, ForceBuild, False, True,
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
    SummaryBins.Free();
    SummaryModes.Free();
    TargetModes.Free();
    CliModes.Free();
  end;

  if Cmd = 'run' then
  begin
    Cfg := LoadProjectCfg(Target);
    RunArgs := TStringList.Create();
    try
      for K := 0 to Cfg.RunArgs.Count - 1 do
        RunArgs.Add(Cfg.RunArgs.Strings[K]);
      WriteLn('[pbuild] Running ', OutBin);
      if RunArgs.Count > 0 then Rc := RunTool(OutBin, RunArgs)
      else Rc := RunTool(OutBin, nil);
      Halt(Rc);
    finally
      RunArgs.Free();
      Cfg.Free();
    end;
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
      if Cfg.DebugScript <> '' then DbgScript := Cfg.DebugScript
      else DbgScript := IncludeTrailingPathDelimiter(Cfg.BaseDir) + 'debug.pdr';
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
