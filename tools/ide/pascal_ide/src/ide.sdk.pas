{
  SDK Compiler & Tool Integration Backend for Pascal Win64 IDE:
  - pascal.exe --check --diagnostics=json (live syntax/semantic diagnostics)
  - pascal.exe --emit-xref (Go to Definition / Find Usages)
  - pascal.exe --emit-tokens (buffer token extraction for Autocomplete)
  - libinfo.exe --search (SDK .a library API browser & Autocomplete)
  - pbuild.exe build / run / test / init-gui / init-console
  - Workspace Find in Files
}
unit ide.sdk;

interface

uses
  Json.Types,
  Json.Parser,
  gui.win32,
  gui.classes,
  ide.proc,
  ide.i18n;

type
  TSdkPaths = record
    Valid: Boolean;
    SdkRoot: string;
    PascalExe: string;
    PbuildExe: string;
    LibInfoExe: string;
    Frm2PasExe: string;
    RccExe: string;
    PasFmtExe: string;
    PdrDapExe: string;
    LibDir: string;
    DebugLibDir: string;
    DocsDir: string;
    DocsHtmlDir: string;
    RtlLib: string;
    StdlibLib: string;
    GuiLib: string;
    CoreUiLib: string;
    FlatUiLib: string;
    Ui2DLib: string;
    DbLib: string;
    DelphiLib: string;
  end;

  TProjectInfo = record
    Valid: Boolean;
    HasIniFile: Boolean;
    IniPath: string;
    BaseDir: string;
    Name: string;
    MainFile: string;
    OutputFile: string;
    DebugOutputFile: string;
    ProjType: string;
    Mode: string;
    UnitPaths: TStringArray;
  end;

  TDiagItem = record
    Severity: string;
    Kind: string;
    Message: string;
    FilePath: string;
    UnitName: string;
    Line: Int32;
    Col: Int32;
  end;
  TDiagList = array of TDiagItem;

  TXrefEntry = record
    FilePath: string;
    Line: Int32;
    Col: Int32;
    Ident: string;
    Kind: string;
    UnitName: string;
    QualifiedSym: string;
  end;
  TXrefList = array of TXrefEntry;

  TApiEntry = record
    LibName: string;
    UnitName: string;
    Kind: string;
    SymbolName: string;
    Signature: string;
    HtmlFile: string;
    RawLine: string;
  end;
  TApiList = array of TApiEntry;

  TSearchMatch = record
    FilePath: string;
    Line: Int32;
    Col: Int32;
    Preview: string;
  end;
  TSearchMatchList = array of TSearchMatch;

function DiscoverSdkPaths(out ASdk: TSdkPaths): Boolean;
function LoadProjectIni(const AIniPath: string; out AInfo: TProjectInfo): Boolean;
function GetDebugOutputExe(const AInfo: TProjectInfo): string;
function OpenWorkspaceFolder(const ADir: string; out AInfo: TProjectInfo): Boolean;
function CreateDefaultProjectIni(const ADir, AName, AMainFile: string;
  AIsGui: Boolean; out AIniPath: string): Boolean;

function CheckFileDiagnostics(const ASdk: TSdkPaths; const ASourceFile: string;
  const AUnitPaths: TStringArray; out ADiags: TDiagList; out ARawLog: string): Boolean;
function RunPasFmt(const ASdk: TSdkPaths; const ATargetPath: string;
  AFix: Boolean; out AOutput: string): Boolean;
function RunPasFmtStdin(const ASdk: TSdkPaths; const AInput: string;
  out AOutput: string): Boolean;
function CompileFrmWithTool(const AFrm2PasExe, AFrmPath: string;
  out ALog: string): Boolean;

function RunPbuild(const ASdk: TSdkPaths; const AAction, AIniPath, AModeOverride: string;
  out AOutput: string; out ADiags: TDiagList; out AExitCode: Int32): Boolean;
function RunPbuildYield(const ASdk: TSdkPaths; const AAction, AIniPath, AModeOverride: string;
  AOnYield: TIdleYieldProc; out AOutput: string; out ADiags: TDiagList; out AExitCode: Int32): Boolean;
function CompileSingleFile(const ASdk: TSdkPaths; const ASourceFile: string;
  const AUnitPaths: TStringArray; const AMode: string; AOnYield: TIdleYieldProc;
  out AOutExe, AOutput: string; out ADiags: TDiagList; out AExitCode: Int32): Boolean;

function CreateNewProject(const ASdk: TSdkPaths; AIsGui: Boolean;
  const ADir: string; out AOutput: string): Boolean;
function CreateNewProjectEx(const ASdk: TSdkPaths; AIsGui: Boolean;
  const AProjName, AParentDir, AMode: string; out AIniPath, AOutput: string): Boolean;
function DescribeBuildFlags(const AMode: string): string;
function FormatBuildSummary(ALang: TIdeLang; const AAction, AExePath: string;
  AExitCode: Int32; AElapsedMs: Int64; const ADiags: TDiagList): string;

function AnalyzeXref(const ASdk: TSdkPaths; const ASourceFile: string;
  const AUnitPaths: TStringArray; out AXrefs: TXrefList): Boolean;

function FindDefinition(const ASdk: TSdkPaths; const ASourceFile, AProjectDir: string;
  const AUnitPaths: TStringArray; ALine1, ACol1: Int32; const AIdent: string;
  out ATargetFile: string; out ATargetLine: Int32): Boolean;

function FindUsages(const ASdk: TSdkPaths; const ASourceFile: string;
  const AUnitPaths: TStringArray; ALine1, ACol1: Int32; const AIdent: string;
  out AMatches: TSearchMatchList): Boolean;

function QueryLibInfo(const ASdk: TSdkPaths; const AQuery: string;
  out AResults: TApiList): Boolean;
function QueryLibInfoUnit(const ASdk: TSdkPaths; const ALibName, AUnitName: string;
  out ADetailText: string): Boolean;
function QueryLibInfoUnitHtml(const ASdk: TSdkPaths; const ALibName, AUnitName, AHtmlFile: string;
  out AResolvedHtmlPath, AHtmlContent: string): Boolean;

function ExportLibInfoDocs(const ASdk: TSdkPaths; const ALibPath, AUnitName, AOutPath: string;
  AAsMarkdown: Boolean; out AOutput: string): Boolean;
function ExportLibInfoHtmlSite(const ASdk: TSdkPaths; const AOutDir: string;
  out AOutput: string): Boolean;
function ExplainDiagnosticCode(const ASdk: TSdkPaths; const ACode: string;
  out AOutput: string): Boolean;
function ExtractExplainCode(const AMsg: string): string;

function CollectCompletions(const ASdk: TSdkPaths; const ASourceFile: string;
  const AUnitPaths: TStringArray; const APrefix: string): string;

procedure SearchInWorkspace(const ARootDir, ANeedle: string;
  out AMatches: TSearchMatchList); overload;
procedure SearchInWorkspace(const ARootDir, ANeedle: string;
  out AMatches: TSearchMatchList;
  ACaseSensitive: Boolean; ARegex: Boolean;
  const AFileFilter: string); overload;
function ReplaceInFiles(const ARootDir, AFind, AReplace: string;
  ACaseSensitive: Boolean; ARegex: Boolean;
  const AFileFilter: string;
  out AFilesModified, AReplacements: Int32): Boolean;

implementation

function IsSdkRootDir(const ADir: string): Boolean;
begin
  Result := FileExistsW(PathJoin(ADir, 'bin\pascal.exe')) and
    FileExistsW(PathJoin(ADir, 'bin\pbuild.exe'));
end;

function StripTrailingColon(const AStr: string): string;
var
  S: string;
begin
  S := Trim(AStr);
  while (Length(S) > 0) and (S[Length(S) - 1] = ':') do
    S := Trim(Copy(S, 0, Length(S) - 1));
  Result := S;
end;

function ResolveCfgPath(const ABaseDir, AVal: string): string;
var
  V: string;
begin
  V := Trim(AVal);
  if V = '' then Exit('');
  V := NormalizeBackslashes(V);
  if (Length(V) >= 2) and (V[1] = ':') then
    Result := CanonicalPath(V)
  else if (Length(V) >= 2) and (V[0] = '\') and (V[1] = '\') then
    Result := V
  else
    Result := CanonicalPath(PathJoin(ABaseDir, V));
end;

procedure LoadSdkConfigFile(var ASdk: TSdkPaths);
var
  CfgPath, BinDir, Txt, Line, K, V: string;
  Lines: TStringArray;
  I, EqPos: Int;
begin
  BinDir := PathJoin(ASdk.SdkRoot, 'bin');
  CfgPath := PathJoin(BinDir, 'blaise.cfg');
  if not FileExistsW(CfgPath) then Exit;
  if not ReadFileUtf8(CfgPath, Txt) then Exit;
  SplitLines(Txt, Lines);
  for I := 0 to Length(Lines) - 1 do
  begin
    Line := Trim(Lines[I]);
    if (Line = '') or (Line[0] = '#') or (Line[0] = ';') then Continue;
    EqPos := Pos('=', Line);
    if EqPos < 1 then Continue;
    K := LowerAsciiStr(Trim(Copy(Line, 0, EqPos)));
    V := Trim(Copy(Line, EqPos + 1, Length(Line) - EqPos - 1));
    if K = 'rtl-lib' then
      ASdk.LibDir := ResolveCfgPath(BinDir, V)
    else if K = 'debug-lib' then
      ASdk.DebugLibDir := ResolveCfgPath(BinDir, V)
    else if K = 'docs-dir' then
      ASdk.DocsDir := ResolveCfgPath(BinDir, V)
    else if K = 'docs-html' then
      ASdk.DocsHtmlDir := ResolveCfgPath(BinDir, V);
  end;
end;

function DiscoverSdkPaths(out ASdk: TSdkPaths): Boolean;
var
  ExeDir, EnvRoot, Cand, Root: string;
  I: Int;
begin
  ASdk.Valid := False;
  ASdk.SdkRoot := '';
  ExeDir := CanonicalPath(GetExeDirPath());
  EnvRoot := Trim(GetEnvVar('PASCAL_SDK_ROOT'));
  Root := '';

  { Release layout first (<ExeDir>\..), then dev workspace fallbacks }
  for I := 0 to 6 do
  begin
    case I of
      0: Cand := EnvRoot;
      1: Cand := PathJoin(ExeDir, '..');
      2: Cand := ExeDir;
      3: Cand := PathJoin(ExeDir, '..\..\build\release\pascal-win64');
      4: Cand := PathJoin(ExeDir, '..\..\..\build\release\pascal-win64');
      5: Cand := PathJoin(ExeDir, '..\..\..\..\build\release\pascal-win64');
    else
      Cand := PathJoin(ExeDir, '..\build\release\pascal-win64');
    end;
    Cand := Trim(Cand);
    if Cand = '' then Continue;
    Cand := CanonicalPath(Cand);
    if (Cand <> '') and IsSdkRootDir(Cand) then
    begin
      Root := Cand;
      Break;
    end;
  end;

  if Root = '' then Exit(False);

  ASdk.Valid := True;
  ASdk.SdkRoot := Root;
  ASdk.PascalExe := PathJoin(Root, 'bin\pascal.exe');
  ASdk.PbuildExe := PathJoin(Root, 'bin\pbuild.exe');
  ASdk.LibInfoExe := PathJoin(Root, 'bin\libinfo.exe');
  ASdk.Frm2PasExe := PathJoin(Root, 'bin\frm2pas.exe');
  ASdk.RccExe := PathJoin(Root, 'bin\rcc.exe');
  ASdk.PasFmtExe := PathJoin(Root, 'bin\pasfmt.exe');
  ASdk.PdrDapExe := PathJoin(Root, 'bin\pdr-dap.exe');
  ASdk.LibDir := PathJoin(Root, 'lib');
  ASdk.DebugLibDir := PathJoin(Root, 'lib-debug');
  ASdk.DocsDir := PathJoin(Root, 'docs');
  ASdk.DocsHtmlDir := PathJoin(Root, 'docs\html');

  LoadSdkConfigFile(ASdk);
  if ASdk.LibDir = '' then ASdk.LibDir := PathJoin(Root, 'lib');
  if ASdk.DebugLibDir = '' then ASdk.DebugLibDir := PathJoin(Root, 'lib-debug');
  if ASdk.DocsDir = '' then ASdk.DocsDir := PathJoin(Root, 'docs');
  if ASdk.DocsHtmlDir = '' then ASdk.DocsHtmlDir := PathJoin(ASdk.DocsDir, 'html');

  ASdk.RtlLib := PathJoin(ASdk.LibDir, 'librtl.a');
  ASdk.StdlibLib := PathJoin(ASdk.LibDir, 'libstdlib.a');
  ASdk.GuiLib := PathJoin(ASdk.LibDir, 'libgui.a');
  ASdk.CoreUiLib := PathJoin(ASdk.LibDir, 'libcoreui.a');
  ASdk.FlatUiLib := PathJoin(ASdk.LibDir, 'libflatui.a');
  ASdk.Ui2DLib := PathJoin(ASdk.LibDir, 'lib2dui.a');
  ASdk.DbLib := PathJoin(ASdk.LibDir, 'libdb.a');
  ASdk.DelphiLib := PathJoin(ASdk.LibDir, 'libdelphi.a');
  Result := True;
end;

function GetDebugOutputExe(const AInfo: TProjectInfo): string;
var
  I, DotPos: Int;
  OutF: string;
begin
  if Trim(AInfo.DebugOutputFile) <> '' then
    Exit(AInfo.DebugOutputFile);
  OutF := Trim(AInfo.OutputFile);
  if OutF = '' then Exit('');
  if LowerAsciiStr(Trim(AInfo.Mode)) = 'debug' then
    Exit(OutF);
  DotPos := -1;
  for I := Length(OutF) - 1 downto 0 do
  begin
    if (OutF[I] = '\') or (OutF[I] = '/') then Break;
    if OutF[I] = '.' then
    begin
      DotPos := I;
      Break;
    end;
  end;
  if DotPos >= 0 then
    Result := Copy(OutF, 0, DotPos) + '_dbg' + Copy(OutF, DotPos, Length(OutF) - DotPos)
  else
    Result := OutF + '_dbg.exe';
end;

function LoadProjectIni(const AIniPath: string; out AInfo: TProjectInfo): Boolean;
var
  Txt, Line, Key, Val, FullU, CurSec: string;
  Lines: TStringArray;
  I, EqP, N: Int;
begin
  AInfo.Valid := False;
  AInfo.HasIniFile := False;
  AInfo.IniPath := NormalizeBackslashes(AIniPath);
  AInfo.BaseDir := ExtractFileDir(AInfo.IniPath);
  AInfo.Name := '';
  AInfo.MainFile := '';
  AInfo.OutputFile := '';
  AInfo.DebugOutputFile := '';
  AInfo.ProjType := 'gui';
  AInfo.Mode := 'minimal';
  SetLength(AInfo.UnitPaths, 0);

  if not ReadFileUtf8(AInfo.IniPath, Txt) then Exit(False);
  CurSec := '';
  SplitLines(Txt, Lines);
  for I := 0 to Length(Lines) - 1 do
  begin
    Line := Trim(Lines[I]);
    if (Line = '') or (Line[0] = '#') or (Line[0] = ';') then Continue;
    if (Line[0] = '[') and (Line[Length(Line) - 1] = ']') then
    begin
      CurSec := LowerAsciiStr(Trim(Copy(Line, 1, Length(Line) - 2)));
      Continue;
    end;
    if (CurSec <> '') and (CurSec <> 'project') and (CurSec <> 'build') then Continue;
    EqP := Pos('=', Line);
    if EqP <= 0 then Continue;
    Key := LowerAsciiStr(Trim(Copy(Line, 0, EqP)));
    Val := Trim(Copy(Line, EqP + 1, Length(Line) - EqP - 1));
    if Key = 'name' then AInfo.Name := Val
    else if Key = 'main' then AInfo.MainFile := PathJoin(AInfo.BaseDir, Val)
    else if Key = 'output' then AInfo.OutputFile := PathJoin(AInfo.BaseDir, Val)
    else if Key = 'debug-output' then AInfo.DebugOutputFile := PathJoin(AInfo.BaseDir, Val)
    else if Key = 'type' then AInfo.ProjType := LowerAsciiStr(Val)
    else if Key = 'mode' then AInfo.Mode := LowerAsciiStr(Val)
    else if Key = 'unit-path' then
    begin
      FullU := PathJoin(AInfo.BaseDir, Val);
      N := Length(AInfo.UnitPaths);
      SetLength(AInfo.UnitPaths, N + 1);
      AInfo.UnitPaths[N] := FullU;
    end;
  end;
  AInfo.Valid := (AInfo.MainFile <> '');
  AInfo.HasIniFile := AInfo.Valid;
  Result := AInfo.Valid;
end;

function OpenWorkspaceFolder(const ADir: string; out AInfo: TProjectInfo): Boolean;
var
  Dir, CandIni: string;
  Ents: TDirEntryList;
  I: Int32;
  Ext: string;
begin
  Dir := NormalizeBackslashes(Trim(ADir));
  if (Dir = '') or (not DirExistsW(Dir)) then Exit(False);

  CandIni := PathJoin(Dir, 'project.ini');
  if FileExistsW(CandIni) and LoadProjectIni(CandIni, AInfo) then
    Exit(True);

  AInfo.Valid := True;
  AInfo.HasIniFile := False;
  AInfo.IniPath := '';
  AInfo.BaseDir := Dir;
  AInfo.Name := ExtractFileNameOnly(Dir);
  if AInfo.Name = '' then AInfo.Name := 'Workspace';
  AInfo.MainFile := '';
  AInfo.OutputFile := '';
  AInfo.DebugOutputFile := '';
  AInfo.ProjType := 'workspace';
  AInfo.Mode := 'minimal';
  SetLength(AInfo.UnitPaths, 1);
  AInfo.UnitPaths[0] := Dir;
  if DirExistsW(PathJoin(Dir, 'src')) then
  begin
    SetLength(AInfo.UnitPaths, 2);
    AInfo.UnitPaths[1] := PathJoin(Dir, 'src');
  end;

  Ents := ListDirEntries(Dir);
  for I := 0 to Length(Ents) - 1 do
    if not Ents[I].IsDir then
  begin
    Ext := ExtractFileExtLower(Ents[I].Name);
    if (Ext = '.pas') and (AInfo.MainFile = '') then
      AInfo.MainFile := Ents[I].FullPath;
  end;
  if (AInfo.MainFile = '') and DirExistsW(PathJoin(Dir, 'src')) then
  begin
    Ents := ListDirEntries(PathJoin(Dir, 'src'));
    for I := 0 to Length(Ents) - 1 do
      if (not Ents[I].IsDir) and (ExtractFileExtLower(Ents[I].Name) = '.pas') then
    begin
      AInfo.MainFile := Ents[I].FullPath;
      Break;
    end;
  end;
  Result := True;
end;

function CreateDefaultProjectIni(const ADir, AName, AMainFile: string;
  AIsGui: Boolean; out AIniPath: string): Boolean;
var
  Dir, RelMain, SafeName, OutRel, TypeStr, Content: string;
begin
  Result := False;
  Dir := NormalizeBackslashes(Trim(ADir));
  if (Dir = '') or (not DirExistsW(Dir)) then Exit(False);
  AIniPath := PathJoin(Dir, 'project.ini');
  SafeName := Trim(AName);
  if SafeName = '' then SafeName := ExtractFileNameOnly(Dir);
  if SafeName = '' then SafeName := 'pascal_app';

  RelMain := NormalizeBackslashes(AMainFile);
  if (Length(RelMain) > Length(Dir) + 1) and
    (LowerAsciiStr(Copy(RelMain, 0, Length(Dir))) = LowerAsciiStr(Dir)) then
    RelMain := Copy(RelMain, Length(Dir) + 1, Length(RelMain) - Length(Dir) - 1)
  else if RelMain = '' then
    RelMain := 'main.pas';

  if AIsGui then TypeStr := 'gui' else TypeStr := 'console';
  OutRel := 'bin\' + SafeName + '.exe';
  Content :=
    '# Object Pascal Project (Windows x64)' + #10 +
    'name=' + SafeName + #10 +
    'main=' + RelMain + #10 +
    'output=' + OutRel + #10 +
    'type=' + TypeStr + #10 +
    'mode=minimal' + #10;
  if DirExistsW(PathJoin(Dir, 'src')) then
    Content := Content + 'unit-path=src' + #10;
  Result := WriteFileUtf8(AIniPath, Content);
end;

function BuildUnitPathArgs(const ASourceFile: string; const AUnitPaths: TStringArray): string;
var
  I: Int;
  SrcDir: string;
begin
  Result := '';
  SrcDir := ExtractFileDir(ASourceFile);
  if SrcDir <> '' then
    Result := Result + ' --unit-path "' + SrcDir + '"';
  for I := 0 to Length(AUnitPaths) - 1 do
    if AUnitPaths[I] <> '' then
      Result := Result + ' --unit-path "' + AUnitPaths[I] + '"';
end;

function ParseDiagJsonLine(const ALine, ADefaultFile: string; out AItem: TDiagItem): Boolean;
var
  P: TJSONParser;
  D: TJSONData;
  Obj: TJSONObject;
  F: TJSONData;
begin
  Result := False;
  if (Length(ALine) < 2) or (ALine[0] <> '{') then Exit(False);
  AItem.Severity := 'error';
  AItem.Kind := '';
  AItem.Message := '';
  AItem.FilePath := ADefaultFile;
  AItem.UnitName := '';
  AItem.Line := 1;
  AItem.Col := 1;

  P := TJSONParser.Create(ALine);
  D := nil;
  try
    try
      D := P.Parse();
    except
      D := nil;
    end;
    if (D = nil) or (not (D is TJSONObject)) then Exit(False);
    Obj := TJSONObject(D);
    F := Obj.Find('severity'); if F <> nil then AItem.Severity := F.AsString;
    F := Obj.Find('kind'); if F <> nil then AItem.Kind := F.AsString;
    F := Obj.Find('message'); if F <> nil then AItem.Message := F.AsString;
    F := Obj.Find('unit'); if F <> nil then AItem.UnitName := F.AsString;
    F := Obj.Find('line'); if F <> nil then AItem.Line := Int32(F.AsInt64);
    F := Obj.Find('col'); if F <> nil then AItem.Col := Int32(F.AsInt64);
    F := Obj.Find('file'); if (F <> nil) and (F.AsString <> '') then AItem.FilePath := F.AsString;
    Result := (AItem.Message <> '');
  finally
    if D <> nil then D.Free();
    P.Free();
  end;
end;

function ParseDigitsBeforeSpace(const S: string; AStart: Int; out ANum: Int32): Boolean;
var
  I, N, Val: Int;
begin
  Result := False;
  ANum := 0;
  N := Length(S);
  I := AStart;
  while (I < N) and (S[I] = ' ') do Inc(I);
  if (I >= N) or (Ord(S[I]) < Ord('0')) or (Ord(S[I]) > Ord('9')) then Exit(False);
  Val := 0;
  while (I < N) and (Ord(S[I]) >= Ord('0')) and (Ord(S[I]) <= Ord('9')) do
  begin
    Val := Val * 10 + (Ord(S[I]) - Ord('0'));
    Inc(I);
  end;
  ANum := Int32(Val);
  Result := True;
end;

procedure ParseTextErrorLine(const ALine, ADefaultFile: string; var ADiags: TDiagList);
var
  PLine, PCol, PIn, N: Int;
  LnNum, ColNum: Int32;
  UnitStr: string;
  Item: TDiagItem;
begin
  if (StrPosCI(ALine, 'error:') < 0) and (StrPosCI(ALine, 'Compiler error') < 0) and
    (StrPosCI(ALine, 'Syntax error') < 0) and (StrPosCI(ALine, 'Semantic error') < 0) and
    (StrPosCI(ALine, 'pe linker error') < 0) and (StrPosCI(ALine, 'warning:') < 0) and
    (StrPosCI(ALine, '[LINT-') < 0) and
    (not StrStartsWithCI(Trim(ALine), 'Error:')) then
    Exit;

  if (StrPosCI(ALine, 'warning:') >= 0) or (StrPosCI(ALine, '[LINT-') >= 0) then
    Item.Severity := 'warning'
  else
    Item.Severity := 'error';
  if StrPosCI(ALine, '[LINT-') >= 0 then Item.Kind := 'lint'
  else Item.Kind := 'compiler';
  Item.Message := Trim(ALine);
  Item.FilePath := ADefaultFile;
  Item.UnitName := '';
  Item.Line := 1;
  Item.Col := 1;

  PLine := Pos('at line ', ALine);
  if PLine >= 0 then
  begin
    if ParseDigitsBeforeSpace(ALine, PLine + 8, LnNum) then Item.Line := LnNum;
    PCol := Pos(' col ', ALine);
    if (PCol > PLine) and ParseDigitsBeforeSpace(ALine, PCol + 5, ColNum) then Item.Col := ColNum;
    PIn := Pos(' in ', ALine);
    if PIn > PLine then
    begin
      UnitStr := Trim(Copy(ALine, PIn + 4, Length(ALine) - PIn - 4));
      Item.UnitName := UnitStr;
      if FileExistsW(UnitStr) then
        Item.FilePath := UnitStr;
    end;
  end;

  N := Length(ADiags);
  SetLength(ADiags, N + 1);
  ADiags[N] := Item;
end;

function CheckFileDiagnostics(const ASdk: TSdkPaths; const ASourceFile: string;
  const AUnitPaths: TStringArray; out ADiags: TDiagList; out ARawLog: string): Boolean;
var
  Args, OutTxt: string;
  ExCode: Int32;
  Lines: TStringArray;
  I, Cnt: Int;
  Item: TDiagItem;
begin
  SetLength(ADiags, 0);
  ARawLog := '';
  if (not ASdk.Valid) or (not FileExistsW(ASourceFile)) then Exit(False);

  Args := '--check --lint --diagnostics=json --source "' + NormalizeBackslashes(ASourceFile) + '"' +
    BuildUnitPathArgs(ASourceFile, AUnitPaths);
  if not RunCommandCapture(ASdk.PascalExe, Args, ExtractFileDir(ASourceFile), OutTxt, ExCode) then
    Exit(False);

  ARawLog := OutTxt;
  SplitLines(OutTxt, Lines);
  Cnt := 0;
  SetLength(ADiags, Length(Lines));
  for I := 0 to Length(Lines) - 1 do
  begin
    if ParseDiagJsonLine(Trim(Lines[I]), ASourceFile, Item) then
    begin
      ADiags[Cnt] := Item;
      Inc(Cnt);
    end;
  end;
  SetLength(ADiags, Cnt);
  Result := (ExCode = 0);
end;

function RunPbuild(const ASdk: TSdkPaths; const AAction, AIniPath, AModeOverride: string;
  out AOutput: string; out ADiags: TDiagList; out AExitCode: Int32): Boolean;
begin
  Result := RunPbuildYield(ASdk, AAction, AIniPath, AModeOverride, nil, AOutput, ADiags, AExitCode);
end;

function RunPbuildYield(const ASdk: TSdkPaths; const AAction, AIniPath, AModeOverride: string;
  AOnYield: TIdleYieldProc; out AOutput: string; out ADiags: TDiagList; out AExitCode: Int32): Boolean;
var
  Args, WorkDir: string;
  Lines: TStringArray;
  I: Int;
begin
  AOutput := '';
  SetLength(ADiags, 0);
  AExitCode := -1;
  if (not ASdk.Valid) or (not FileExistsW(AIniPath)) then Exit(False);

  Args := AAction;
  if (AModeOverride <> '') and (AAction = 'build') then
  begin
    if AModeOverride = 'all' then
      Args := Args + ' --all-modes --force'
    else
      Args := Args + ' --' + AModeOverride + ' --force';
  end;
  Args := Args + ' "' + NormalizeBackslashes(AIniPath) + '"';
  WorkDir := ExtractFileDir(AIniPath);

  Result := RunCommandCaptureYield(ASdk.PbuildExe, Args, WorkDir, AOnYield, AOutput, AExitCode);
  SplitLines(AOutput, Lines);
  for I := 0 to Length(Lines) - 1 do
    ParseTextErrorLine(Lines[I], '', ADiags);
end;

function CompileSingleFile(const ASdk: TSdkPaths; const ASourceFile: string;
  const AUnitPaths: TStringArray; const AMode: string; AOnYield: TIdleYieldProc;
  out AOutExe, AOutput: string; out ADiags: TDiagList; out AExitCode: Int32): Boolean;
var
  SrcDir, BinDir, BaseName, Args: string;
  Lines: TStringArray;
  I: Int;
begin
  AOutExe := '';
  AOutput := '';
  SetLength(ADiags, 0);
  AExitCode := -1;
  if (not ASdk.Valid) or (not FileExistsW(ASourceFile)) then Exit(False);

  SrcDir := ExtractFileDir(ASourceFile);
  BinDir := PathJoin(SrcDir, 'bin');
  EnsureDirW(BinDir);
  BaseName := ExtractFileNameOnly(ASourceFile);
  if Length(BaseName) > 4 then
    BaseName := Copy(BaseName, 0, Length(BaseName) - 4);
  AOutExe := PathJoin(BinDir, BaseName + '.exe');

  Args := '--source "' + NormalizeBackslashes(ASourceFile) + '" --output "' + AOutExe + '"' +
    BuildUnitPathArgs(ASourceFile, AUnitPaths);
  if AMode = 'debug' then Args := Args + ' --debug --debug-opdf -O0'
  else if AMode = 'fast' then Args := Args + ' -O3'
  else Args := Args + ' -Os --minimal-startup';

  Result := RunCommandCaptureYield(ASdk.PascalExe, Args, SrcDir, AOnYield, AOutput, AExitCode);
  SplitLines(AOutput, Lines);
  for I := 0 to Length(Lines) - 1 do
    ParseTextErrorLine(Lines[I], ASourceFile, ADiags);
end;

function CreateNewProject(const ASdk: TSdkPaths; AIsGui: Boolean;
  const ADir: string; out AOutput: string): Boolean;
var
  Cmd, Args: string;
  ExCode: Int32;
begin
  AOutput := '';
  if not ASdk.Valid then Exit(False);
  EnsureDirW(ADir);
  if AIsGui then Cmd := 'init-gui' else Cmd := 'init-console';
  Args := Cmd + ' "' + NormalizeBackslashes(ADir) + '"';
  if not RunCommandCapture(ASdk.PbuildExe, Args, ExtractFileDir(ADir), AOutput, ExCode) then
    Exit(False);
  Result := (ExCode = 0);
end;

function CreateNewProjectEx(const ASdk: TSdkPaths; AIsGui: Boolean;
  const AProjName, AParentDir, AMode: string; out AIniPath, AOutput: string): Boolean;
var
  TargetDir, IniTxt, NewTxt, Line, SafeName, UseMode, MainPas, CurSec, TrimL: string;
  Lines: TStringArray;
  I: Int;
begin
  AOutput := '';
  AIniPath := '';
  SafeName := Trim(AProjName);
  if SafeName = '' then SafeName := 'my_pascal_app';
  TargetDir := PathJoin(NormalizeBackslashes(AParentDir), SafeName);
  EnsureDirW(TargetDir);

  CreateNewProject(ASdk, AIsGui, TargetDir, AOutput);
  AIniPath := PathJoin(TargetDir, 'project.ini');
  UseMode := LowerAsciiStr(Trim(AMode));
  if (UseMode <> 'debug') and (UseMode <> 'fast') then UseMode := 'minimal';

  if FileExistsW(AIniPath) and ReadFileUtf8(AIniPath, IniTxt) then
  begin
    CurSec := '';
    SplitLines(IniTxt, Lines);
    NewTxt := '';
    for I := 0 to Length(Lines) - 1 do
    begin
      Line := Lines[I];
      TrimL := Trim(Line);
      if (Length(TrimL) >= 2) and (TrimL[0] = '[') and (TrimL[Length(TrimL) - 1] = ']') then
        CurSec := LowerAsciiStr(Trim(Copy(TrimL, 1, Length(TrimL) - 2)))
      else if (CurSec = '') or (CurSec = 'project') or (CurSec = 'build') then
      begin
        if StrStartsWithCI(TrimL, 'name=') then
          Line := 'name=' + SafeName
        else if StrStartsWithCI(TrimL, 'mode=') then
          Line := 'mode=' + UseMode;
      end;
      NewTxt := NewTxt + Line + #10;
    end;
    WriteFileUtf8(AIniPath, NewTxt);
    Exit(True);
  end;

  { Fallback project scaffold if pbuild init failed }
  MainPas := PathJoin(TargetDir, 'main.pas');
  if not FileExistsW(MainPas) then
    WriteFileUtf8(MainPas,
      'program ' + SafeName + ';' + #10 +
      'begin' + #10 +
      '  WriteLn(''Hello from ' + SafeName + ''');' + #10 +
      'end.' + #10);
  Result := CreateDefaultProjectIni(TargetDir, SafeName, MainPas, False, AIniPath);
end;

function DescribeBuildFlags(const AMode: string): string;
var
  LowM: string;
begin
  LowM := LowerAsciiStr(Trim(AMode));
  if LowM = 'debug' then
    Result := '-O0 --debug --debug-opdf (OPDF symbols + ARC leak check)'
  else if LowM = 'fast' then
    Result := '-O3 (maximum speed)'
  else
    Result := '-Os --minimal-startup (compact binary)';
end;

function FormatBuildSummary(ALang: TIdeLang; const AAction, AExePath: string;
  AExitCode: Int32; AElapsedMs: Int64; const ADiags: TDiagList): string;
var
  I, ErrCnt, WarnCnt: Int32;
  SzBytes, SzKB: Int64;
  SizePart: string;
begin
  ErrCnt := 0;
  WarnCnt := 0;
  for I := 0 to Length(ADiags) - 1 do
  begin
    if LowerAsciiStr(ADiags[I].Severity) = 'error' then Inc(ErrCnt)
    else Inc(WarnCnt);
  end;

  SizePart := '';
  if (AExitCode = 0) and (AExePath <> '') and FileExistsW(AExePath) then
  begin
    SzBytes := GetFileSizeBytes(AExePath);
    if SzBytes >= 0 then
    begin
      SzKB := (SzBytes + 512) div 1024;
      if ALang = langVi then
        SizePart := ' | Tệp xuất: ' + ExtractFileNameOnly(AExePath) + ' (' +
          IntToStrTiny(SzKB) + ' KB / ' + IntToStrTiny(SzBytes) + ' bytes)'
      else
        SizePart := ' | Output: ' + ExtractFileNameOnly(AExePath) + ' (' +
          IntToStrTiny(SzKB) + ' KB / ' + IntToStrTiny(SzBytes) + ' bytes)';
    end;
  end;

  if ALang = langVi then
  begin
    if AExitCode = 0 then
      Result := '[THÀNH CÔNG] ' + AAction + ' hoàn tất trong ' + IntToStrTiny(AElapsedMs) + ' ms | ' +
        IntToStrTiny(ErrCnt) + ' lỗi, ' + IntToStrTiny(WarnCnt) + ' cảnh báo' + SizePart
    else
      Result := '[THẤT BẠI] ' + AAction + ' dừng với mã thoát ' + IntToStrTiny(AExitCode) + ' (' +
        IntToStrTiny(AElapsedMs) + ' ms) | ' + IntToStrTiny(ErrCnt) + ' lỗi, ' +
        IntToStrTiny(WarnCnt) + ' cảnh báo';
  end
  else
  begin
    if AExitCode = 0 then
      Result := '[SUCCESS] ' + AAction + ' finished in ' + IntToStrTiny(AElapsedMs) + ' ms | ' +
        IntToStrTiny(ErrCnt) + ' error(s), ' + IntToStrTiny(WarnCnt) + ' warning(s)' + SizePart
    else
      Result := '[FAILED] ' + AAction + ' exited with code ' + IntToStrTiny(AExitCode) + ' (' +
        IntToStrTiny(AElapsedMs) + ' ms) | ' + IntToStrTiny(ErrCnt) + ' error(s), ' +
        IntToStrTiny(WarnCnt) + ' warning(s)';
  end;
end;

function AnalyzeXref(const ASdk: TSdkPaths; const ASourceFile: string;
  const AUnitPaths: TStringArray; out AXrefs: TXrefList): Boolean;
var
  TmpFile, Args, OutTxt, Txt: string;
  ExCode: Int32;
  Lines, Cols: TStringArray;
  I, Cnt, Cap: Int;
  WFile: TWideBuf;
  Ent: TXrefEntry;
begin
  SetLength(AXrefs, 0);
  if (not ASdk.Valid) or (not FileExistsW(ASourceFile)) then Exit(False);

  TmpFile := PathJoin(GetTempDirPath(), 'pascal_ide_xref_' + IntToStrTiny(Int64(GetTickCount64() and $FFFF)) + '.tsv');
  Args := '--check --source "' + NormalizeBackslashes(ASourceFile) + '"' +
    BuildUnitPathArgs(ASourceFile, AUnitPaths) +
    ' --emit-xref "' + TmpFile + '"';
  RunCommandCapture(ASdk.PascalExe, Args, ExtractFileDir(ASourceFile), OutTxt, ExCode);

  if not FileExistsW(TmpFile) then Exit(False);
  try
    if not ReadFileUtf8(TmpFile, Txt) then Exit(False);
    SplitLines(Txt, Lines);
    Cap := Length(Lines);
    SetLength(AXrefs, Cap);
    Cnt := 0;
    for I := 0 to Cap - 1 do
    begin
      if Trim(Lines[I]) = '' then Continue;
      SplitTab(Lines[I], Cols);
      if Length(Cols) < 7 then Continue;
      Ent.FilePath := Cols[0];
      Ent.Line := Int32(StrToIntTiny(Cols[1]));
      Ent.Col := Int32(StrToIntTiny(Cols[2]));
      Ent.Ident := Cols[3];
      Ent.Kind := Cols[4];
      Ent.UnitName := Cols[5];
      Ent.QualifiedSym := Cols[6];
      AXrefs[Cnt] := Ent;
      Inc(Cnt);
    end;
    SetLength(AXrefs, Cnt);
    Result := (Cnt > 0);
  finally
    WFile := Utf8ToWide(TmpFile);
    DeleteFileW(WidePtr(WFile));
  end;
end;

procedure CollectPasFilesRecursive(const ADir: string; ADepth: Int; var AFiles: TStringArray);
var
  Ents: TDirEntryList;
  I, N: Int;
  Ext: string;
begin
  if ADepth > 4 then Exit;
  Ents := ListDirEntries(ADir);
  for I := 0 to Length(Ents) - 1 do
  begin
    if Ents[I].IsDir then
    begin
      if (Ents[I].Name <> 'bin') and (Ents[I].Name <> '.pbuild-cache') and (Ents[I].Name[0] <> '.') then
        CollectPasFilesRecursive(Ents[I].FullPath, ADepth + 1, AFiles);
    end
    else
    begin
      Ext := ExtractFileExtLower(Ents[I].Name);
      if Ext = '.pas' then
      begin
        N := Length(AFiles);
        SetLength(AFiles, N + 1);
        AFiles[N] := Ents[I].FullPath;
      end;
    end;
  end;
end;

function IsIdentChar(B: UInt8): Boolean;
begin
  Result := ((B >= Ord('A')) and (B <= Ord('Z'))) or
    ((B >= Ord('a')) and (B <= Ord('z'))) or
    ((B >= Ord('0')) and (B <= Ord('9'))) or
    (B = Ord('_'));
end;

function LineDefinesDecl(const ALine, ASym: string): Boolean;
var
  T, LowT, LowSym: string;
  P, EndIdx: Int;
begin
  T := Trim(ALine);
  if T = '' then Exit(False);
  LowT := LowerAsciiStr(T);
  LowSym := LowerAsciiStr(ASym);
  P := Pos(LowSym, LowT);
  if P < 0 then Exit(False);
  { Reject calls/assignments unless declaration keyword or type = class/record }
  if (StrStartsWithCI(T, 'procedure ') or StrStartsWithCI(T, 'function ') or
    StrStartsWithCI(T, 'constructor ') or StrStartsWithCI(T, 'destructor ')) then
  begin
    if P > 0 then
    begin
      EndIdx := P + Length(LowSym);
      if (EndIdx >= Length(LowT)) or (not IsIdentChar(UInt8(LowT[EndIdx]))) then
        Exit(True);
    end;
  end;
  if (Pos(LowSym + ' =', LowT) >= 0) or (Pos(LowSym + '=', LowT) >= 0) or
    (Pos(LowSym + ':', LowT) >= 0) or (Pos(LowSym + ' :', LowT) >= 0) then
  begin
    if (P = 0) or (not IsIdentChar(UInt8(LowT[P - 1]))) then
      Exit(True);
  end;
  Result := False;
end;

function FindDefinition(const ASdk: TSdkPaths; const ASourceFile, AProjectDir: string;
  const AUnitPaths: TStringArray; ALine1, ACol1: Int32; const AIdent: string;
  out ATargetFile: string; out ATargetLine: Int32): Boolean;
var
  Xrefs: TXrefList;
  I, J, BestDist, Dist: Int;
  SymLeaf, DotSym, Txt: string;
  SearchFiles: TStringArray;
  Lines: TStringArray;
begin
  ATargetFile := '';
  ATargetLine := 1;
  SymLeaf := AIdent;

  if AnalyzeXref(ASdk, ASourceFile, AUnitPaths, Xrefs) then
  begin
    BestDist := 1000000;
    for I := 0 to Length(Xrefs) - 1 do
    begin
      if (Xrefs[I].Line = ALine1) and
        ((UpperAsciiStr(Xrefs[I].Ident) = UpperAsciiStr(AIdent)) or (AIdent = '')) then
      begin
        Dist := Abs(Int(Xrefs[I].Col) - Int(ACol1));
        if Dist < BestDist then
        begin
          BestDist := Dist;
          if Xrefs[I].QualifiedSym <> '' then SymLeaf := Xrefs[I].QualifiedSym
          else SymLeaf := Xrefs[I].Ident;
        end;
      end;
    end;
  end;

  if SymLeaf = '' then Exit(False);
  { Keep both qualified (TFoo.Bar) and short (Bar) forms }
  DotSym := SymLeaf;
  I := Pos('.', SymLeaf);
  if I >= 0 then
    DotSym := Copy(SymLeaf, I + 1, Length(SymLeaf) - I - 1);

  SetLength(SearchFiles, 1);
  SearchFiles[0] := NormalizeBackslashes(ASourceFile);
  if AProjectDir <> '' then
    CollectPasFilesRecursive(AProjectDir, 0, SearchFiles);
  for I := 0 to Length(AUnitPaths) - 1 do
    if AUnitPaths[I] <> '' then
      CollectPasFilesRecursive(AUnitPaths[I], 0, SearchFiles);

  for I := 0 to Length(SearchFiles) - 1 do
  begin
    if not ReadFileUtf8(SearchFiles[I], Txt) then Continue;
    SplitLines(Txt, Lines);
    for J := 0 to Length(Lines) - 1 do
    begin
      if LineDefinesDecl(Lines[J], SymLeaf) or
        ((DotSym <> SymLeaf) and LineDefinesDecl(Lines[J], DotSym)) then
      begin
        ATargetFile := SearchFiles[I];
        ATargetLine := Int32(J) + 1;
        Exit(True);
      end;
    end;
  end;
  Result := False;
end;

function FindUsages(const ASdk: TSdkPaths; const ASourceFile: string;
  const AUnitPaths: TStringArray; ALine1, ACol1: Int32; const AIdent: string;
  out AMatches: TSearchMatchList): Boolean;
var
  Xrefs: TXrefList;
  I, BestDist, Dist, Cnt: Int;
  TargetQSym, Txt: string;
  Lines: TStringArray;
  M: TSearchMatch;
begin
  SetLength(AMatches, 0);
  if not AnalyzeXref(ASdk, ASourceFile, AUnitPaths, Xrefs) then Exit(False);

  TargetQSym := AIdent;
  BestDist := 1000000;
  for I := 0 to Length(Xrefs) - 1 do
  begin
    if (Xrefs[I].Line = ALine1) and
      ((UpperAsciiStr(Xrefs[I].Ident) = UpperAsciiStr(AIdent)) or (AIdent = '')) then
    begin
      Dist := Abs(Int(Xrefs[I].Col) - Int(ACol1));
      if Dist < BestDist then
      begin
        BestDist := Dist;
        if Xrefs[I].QualifiedSym <> '' then TargetQSym := Xrefs[I].QualifiedSym
        else TargetQSym := Xrefs[I].Ident;
      end;
    end;
  end;

  if TargetQSym = '' then Exit(False);
  ReadFileUtf8(ASourceFile, Txt);
  SplitLines(Txt, Lines);

  SetLength(AMatches, Length(Xrefs));
  Cnt := 0;
  for I := 0 to Length(Xrefs) - 1 do
  begin
    if (UpperAsciiStr(Xrefs[I].QualifiedSym) = UpperAsciiStr(TargetQSym)) or
      (UpperAsciiStr(Xrefs[I].Ident) = UpperAsciiStr(TargetQSym)) then
    begin
      M.FilePath := Xrefs[I].FilePath;
      M.Line := Xrefs[I].Line;
      M.Col := Xrefs[I].Col;
      if (Xrefs[I].Line >= 1) and (Int(Xrefs[I].Line) <= Length(Lines)) then
        M.Preview := Trim(Lines[Xrefs[I].Line - 1])
      else
        M.Preview := Xrefs[I].Kind + ' ' + Xrefs[I].QualifiedSym;
      AMatches[Cnt] := M;
      Inc(Cnt);
    end;
  end;
  SetLength(AMatches, Cnt);
  Result := (Cnt > 0);
end;

procedure AppendLibInfoSearch(const ALibInfoExe, ALibPath, ALibLabel, AQuery: string;
  var AResults: TApiList);
var
  Args, OutTxt, L, LibStr, UnitStr, KindStr, SymStr, SigStr, HtmlStr: string;
  ExCode: Int32;
  Lines, Cols: TStringArray;
  I, N, P1, P2: Int;
  Ent: TApiEntry;
begin
  if ALibPath <> '' then
  begin
    if not FileExistsW(ALibPath) then Exit;
    Args := '--search-tsv "' + AQuery + '" "' + NormalizeBackslashes(ALibPath) + '"';
  end
  else
    Args := '--search-tsv "' + AQuery + '"';
  if not RunCommandCapture(ALibInfoExe, Args, '', OutTxt, ExCode) then Exit;
  SplitLines(OutTxt, Lines);
  for I := 0 to Length(Lines) - 1 do
  begin
    L := Trim(Lines[I]);
    if L = '' then Continue;
    if Pos(#9, L) >= 0 then
    begin
      SplitTab(L, Cols);
      if Length(Cols) < 4 then Continue;
      LibStr := Trim(Cols[0]);
      if (LibStr = '') and (ALibLabel <> '') then LibStr := ALibLabel;
      UnitStr := StripTrailingColon(Cols[1]);
      KindStr := Trim(Cols[2]);
      SymStr := Trim(Cols[3]);
      if Length(Cols) >= 5 then SigStr := Trim(Cols[4]) else SigStr := SymStr;
      if Length(Cols) >= 6 then HtmlStr := Trim(Cols[5]) else HtmlStr := '';
      Ent.LibName := LibStr;
      Ent.UnitName := UnitStr;
      Ent.Kind := KindStr;
      Ent.SymbolName := SymStr;
      Ent.Signature := SigStr;
      Ent.HtmlFile := HtmlStr;
      Ent.RawLine := '[' + LibStr + '] ' + UnitStr + ': ' + KindStr + ' ' + SigStr;
    end
    else
    begin
      if UInt8(L[0]) <> Ord('[') then Continue;
      P1 := Pos('] ', L);
      if P1 < 0 then Continue;
      LibStr := Trim(Copy(L, 1, P1 - 1));
      if (LibStr = '') and (ALibLabel <> '') then LibStr := ALibLabel;
      UnitStr := Trim(Copy(L, P1 + 2, Length(L) - P1 - 2));
      P2 := Pos(' ', UnitStr);
      if P2 < 0 then Continue;
      SymStr := Trim(Copy(UnitStr, P2 + 1, Length(UnitStr) - P2 - 1));
      UnitStr := StripTrailingColon(Copy(UnitStr, 0, P2));
      P2 := Pos(' ', SymStr);
      if P2 >= 0 then
      begin
        KindStr := Copy(SymStr, 0, P2);
        SigStr := Trim(Copy(SymStr, P2 + 1, Length(SymStr) - P2 - 1));
      end
      else
      begin
        KindStr := 'symbol';
        SigStr := SymStr;
      end;
      Ent.LibName := LibStr;
      Ent.UnitName := UnitStr;
      Ent.Kind := KindStr;
      Ent.SymbolName := SigStr;
      Ent.Signature := SigStr;
      Ent.HtmlFile := '';
      Ent.RawLine := L;
    end;
    N := Length(AResults);
    if N >= 300 then Break;
    SetLength(AResults, N + 1);
    AResults[N] := Ent;
  end;
end;

function QueryLibInfo(const ASdk: TSdkPaths; const AQuery: string;
  out AResults: TApiList): Boolean;
var
  Q: string;
begin
  SetLength(AResults, 0);
  Q := Trim(AQuery);
  if Q = '' then Q := 'T';
  if (not ASdk.Valid) or (not FileExistsW(ASdk.LibInfoExe)) then Exit(False);
  AppendLibInfoSearch(ASdk.LibInfoExe, '', '', Q, AResults);
  Result := Length(AResults) > 0;
end;

function QueryLibInfoUnit(const ASdk: TSdkPaths; const ALibName, AUnitName: string;
  out ADetailText: string): Boolean;
var
  LibPath, UnitClean, Args: string;
  ExCode: Int32;
begin
  ADetailText := '';
  UnitClean := StripTrailingColon(AUnitName);
  if (not ASdk.Valid) or (not FileExistsW(ASdk.LibInfoExe)) or (UnitClean = '') then
    Exit(False);
  LibPath := '';
  if Trim(ALibName) <> '' then
  begin
    LibPath := PathJoin(ASdk.LibDir, Trim(ALibName));
    if not FileExistsW(LibPath) then LibPath := '';
  end;
  if LibPath <> '' then
    Args := '--unit "' + UnitClean + '" "' + NormalizeBackslashes(LibPath) + '"'
  else
    Args := '--unit "' + UnitClean + '"';
  Result := RunCommandCapture(ASdk.LibInfoExe, Args, '', ADetailText, ExCode) and
    (Trim(ADetailText) <> '');
end;

function UnitNameToHtmlFile(const AUnitName: string): string;
var
  S: string;
  I: Int;
begin
  S := LowerAsciiStr(StripTrailingColon(AUnitName));
  for I := 0 to Length(S) - 1 do
    if S[I] = '.' then S[I] := '_';
  if S = '' then Exit('');
  Result := 'unit_' + S + '.html';
end;

function QueryLibInfoUnitHtml(const ASdk: TSdkPaths; const ALibName, AUnitName, AHtmlFile: string;
  out AResolvedHtmlPath, AHtmlContent: string): Boolean;
var
  UnitClean, CandName, CandPath, LibPath, Args: string;
  ExCode: Int32;
begin
  AResolvedHtmlPath := '';
  AHtmlContent := '';
  if not ASdk.Valid then Exit(False);

  UnitClean := StripTrailingColon(AUnitName);
  CandName := Trim(AHtmlFile);
  if (CandName = '') and (UnitClean <> '') then
    CandName := UnitNameToHtmlFile(UnitClean);

  if (CandName <> '') and (ASdk.DocsHtmlDir <> '') then
  begin
    CandPath := PathJoin(ASdk.DocsHtmlDir, CandName);
    if FileExistsW(CandPath) and ReadFileUtf8(CandPath, AHtmlContent) and
      (Trim(AHtmlContent) <> '') then
    begin
      AResolvedHtmlPath := CandPath;
      Exit(True);
    end;
  end;

  if (UnitClean = '') or (not FileExistsW(ASdk.LibInfoExe)) then Exit(False);
  LibPath := '';
  if Trim(ALibName) <> '' then
  begin
    LibPath := PathJoin(ASdk.LibDir, Trim(ALibName));
    if not FileExistsW(LibPath) then LibPath := '';
  end;
  if LibPath <> '' then
    Args := '--doc-html "' + UnitClean + '" "' + NormalizeBackslashes(LibPath) + '"'
  else
    Args := '--doc-html "' + UnitClean + '"';
  Result := RunCommandCapture(ASdk.LibInfoExe, Args, '', AHtmlContent, ExCode) and
    (Trim(AHtmlContent) <> '');
end;

function RunPasFmt(const ASdk: TSdkPaths; const ATargetPath: string;
  AFix: Boolean; out AOutput: string): Boolean;
var
  Args: string;
  ExCode: Int32;
begin
  AOutput := '';
  if (not ASdk.Valid) or (not FileExistsW(ASdk.PasFmtExe)) or (Trim(ATargetPath) = '') then
    Exit(False);
  if AFix then Args := '--fix "' + NormalizeBackslashes(ATargetPath) + '"'
  else Args := '--check "' + NormalizeBackslashes(ATargetPath) + '"';
  Result := RunCommandCapture(ASdk.PasFmtExe, Args, ExtractFileDir(ATargetPath), AOutput, ExCode) and
    (ExCode = 0);
end;

function RunPasFmtStdin(const ASdk: TSdkPaths; const AInput: string;
  out AOutput: string): Boolean;
var
  Args: string;
  ExCode: Int32;
begin
  AOutput := '';
  if (not ASdk.Valid) or (not FileExistsW(ASdk.PasFmtExe)) then Exit(False);
  Args := '--stdin --stdout';
  Result := RunCommandCaptureStdin(ASdk.PasFmtExe, Args, ExtractFileDir(ASdk.PasFmtExe),
    AInput, AOutput, ExCode) and (ExCode = 0);
end;

function ExportLibInfoDocs(const ASdk: TSdkPaths; const ALibPath, AUnitName, AOutPath: string;
  AAsMarkdown: Boolean; out AOutput: string): Boolean;
var
  Args: string;
  ExCode: Int32;
begin
  AOutput := '';
  if (not ASdk.Valid) or (not FileExistsW(ASdk.LibInfoExe)) or (Trim(AOutPath) = '') then Exit(False);
  if AAsMarkdown then
    Args := '--export-md "' + NormalizeBackslashes(AOutPath) + '"'
  else
    Args := '--export-txt "' + NormalizeBackslashes(AOutPath) + '"';
  if Trim(ALibPath) <> '' then
    Args := Args + ' "' + NormalizeBackslashes(ALibPath) + '"'
  else
    Args := Args + ' --all';
  if Trim(AUnitName) <> '' then
    Args := Args + ' --unit "' + Trim(AUnitName) + '"';
  Result := RunCommandCapture(ASdk.LibInfoExe, Args, ASdk.SdkRoot, AOutput, ExCode) and (ExCode = 0);
end;

function ExportLibInfoHtmlSite(const ASdk: TSdkPaths; const AOutDir: string;
  out AOutput: string): Boolean;
var
  Args: string;
  ExCode: Int32;
begin
  AOutput := '';
  if (not ASdk.Valid) or (not FileExistsW(ASdk.LibInfoExe)) or (Trim(AOutDir) = '') then Exit(False);
  Args := '--export-html "' + NormalizeBackslashes(AOutDir) + '" --all';
  Result := RunCommandCapture(ASdk.LibInfoExe, Args, ASdk.SdkRoot, AOutput, ExCode) and (ExCode = 0);
end;

function ExtractExplainCode(const AMsg: string): string;
var
  S: string;
  P, J, N: Int;
  Ch: UInt8;
begin
  S := AMsg;
  for P := 0 to Length(S) - 1 do
  begin
    if (S[P] = 'L') and (Copy(S, P, 5) = 'LINT-') then
    begin
      J := P + 5;
      N := Length(S);
      while (J < N) and (UInt8(S[J]) >= Ord('0')) and (UInt8(S[J]) <= Ord('9')) do Inc(J);
      Exit(Copy(S, P, J - P));
    end;
    if ((S[P] = 'E') and (P + 1 < Length(S)) and (S[P + 1] = '-')) or
      (Copy(S, P, 4) = 'ARC-') or (Copy(S, P, 4) = 'WIN-') or (Copy(S, P, 3) = 'DB-') then
    begin
      J := P;
      N := Length(S);
      while (J < N) do
      begin
        Ch := UInt8(S[J]);
        if ((Ch >= Ord('A')) and (Ch <= Ord('Z'))) or
          ((Ch >= Ord('0')) and (Ch <= Ord('9'))) or (Ch = Ord('-')) then Inc(J)
        else Break;
      end;
      if J - P >= 4 then Exit(Copy(S, P, J - P));
    end;
  end;
  if StrPosCI(S, 'EDatabaseError') >= 0 then Exit('EDatabaseError');
  if StrPosCI(S, 'leak') >= 0 then Exit('ARC-LEAK');
  if StrPosCI(S, 'not found') >= 0 then Exit('E-UNKNOWN-IDENT');
  Result := 'LINT-001';
end;

function ExplainDiagnosticCode(const ASdk: TSdkPaths; const ACode: string;
  out AOutput: string): Boolean;
var
  Q, Args: string;
  ExCode: Int32;
begin
  AOutput := '';
  Q := Trim(ACode);
  if Q = '' then Q := 'LINT-001';
  if (not ASdk.Valid) or (not FileExistsW(ASdk.LibInfoExe)) then Exit(False);
  Args := '--explain "' + Q + '"';
  Result := RunCommandCapture(ASdk.LibInfoExe, Args, ASdk.SdkRoot, AOutput, ExCode) and (ExCode = 0);
end;

procedure AddUniqueWord(var AList: TStringArray; const AWord: string);
var
  I, N: Int;
begin
  if Length(AWord) < 2 then Exit;
  for I := 0 to Length(AList) - 1 do
    if UpperAsciiStr(AList[I]) = UpperAsciiStr(AWord) then Exit;
  N := Length(AList);
  SetLength(AList, N + 1);
  AList[N] := AWord;
end;

function CollectCompletions(const ASdk: TSdkPaths; const ASourceFile: string;
  const AUnitPaths: TStringArray; const APrefix: string): string;
const
  CKWs: array[0..35] of string = (
    'begin', 'end', 'procedure', 'function', 'constructor', 'destructor',
    'class', 'record', 'interface', 'property', 'program', 'unit', 'uses',
    'const', 'type', 'var', 'if', 'then', 'else', 'for', 'while', 'repeat',
    'until', 'case', 'try', 'finally', 'except', 'raise', 'Exit', 'Result',
    'Boolean', 'Int32', 'Int64', 'UInt32', 'UInt64', 'string'
  );
var
  TmpTok, Args, OutTxt, Txt, TokName: string;
  ExCode: Int32;
  Lines, Cols, Words: TStringArray;
  ApiRes: TApiList;
  I, J: Int;
  WFile: TWideBuf;
  TmpStr: string;
begin
  Result := '';
  SetLength(Words, 0);

  for I := 0 to High(CKWs) do
    if (APrefix = '') or StrStartsWithCI(CKWs[I], APrefix) then
      AddUniqueWord(Words, CKWs[I]);

  { Extract live buffer identifiers via pascal --emit-tokens }
  if ASdk.Valid and FileExistsW(ASourceFile) then
  begin
    TmpTok := PathJoin(GetTempDirPath(), 'pascal_ide_tok_' + IntToStrTiny(Int64(GetTickCount64() and $FFFF)) + '.tsv');
    Args := '--source "' + NormalizeBackslashes(ASourceFile) + '" --emit-tokens "' + TmpTok + '"';
    RunCommandCapture(ASdk.PascalExe, Args, ExtractFileDir(ASourceFile), OutTxt, ExCode);
    if FileExistsW(TmpTok) then
    begin
      try
        if ReadFileUtf8(TmpTok, Txt) then
        begin
          SplitLines(Txt, Lines);
          for I := 0 to Length(Lines) - 1 do
          begin
            SplitTab(Lines[I], Cols);
            if (Length(Cols) >= 4) and (Cols[2] = 'identifier') then
            begin
              TokName := Cols[3];
              if (APrefix = '') or StrStartsWithCI(TokName, APrefix) then
                AddUniqueWord(Words, TokName);
            end;
          end;
        end;
      finally
        WFile := Utf8ToWide(TmpTok);
        DeleteFileW(WidePtr(WFile));
      end;
    end;
  end;

  { Query SDK .a symbols matching prefix via libinfo.exe }
  if Length(APrefix) >= 2 then
  begin
    if QueryLibInfo(ASdk, APrefix, ApiRes) then
    begin
      for I := 0 to Length(ApiRes) - 1 do
      begin
        TokName := ApiRes[I].SymbolName;
        { Strip signature parens or dot prefix for clean insertion }
        J := Pos('(', TokName);
        if J > 0 then TokName := Copy(TokName, 0, J);
        J := Pos('.', TokName);
        if J >= 0 then
          AddUniqueWord(Words, Copy(TokName, J + 1, Length(TokName) - J - 1))
        else
          AddUniqueWord(Words, TokName);
        if Length(Words) >= 80 then Break;
      end;
    end;
  end;

  { Sort alphabetically (case-insensitive) for Scintilla AutoC }
  for I := 0 to Length(Words) - 2 do
    for J := I + 1 to Length(Words) - 1 do
      if UpperAsciiStr(Words[J]) < UpperAsciiStr(Words[I]) then
  begin
    TmpStr := Words[I];
    Words[I] := Words[J];
    Words[J] := TmpStr;
  end;

  for I := 0 to Length(Words) - 1 do
  begin
    if I > 0 then Result := Result + ' ';
    Result := Result + Words[I];
  end;
end;

function MatchGlobSimple(const AName, APattern: string): Boolean;
var
  PI, NI: Int;
begin
  Result := False;
  PI := 1;
  NI := 1;
  while PI <= Length(APattern) do
  begin
    if APattern[PI] = '*' then
    begin
      Inc(PI);
      if PI > Length(APattern) then
      begin
        Result := True;
        Exit;
      end;
      while NI <= Length(AName) do
      begin
        if MatchGlobSimple(Copy(AName, NI, Length(AName) - NI + 1),
          Copy(APattern, PI, Length(APattern) - PI + 1)) then
        begin
          Result := True;
          Exit;
        end;
        Inc(NI);
      end;
      Exit;
    end
    else if (APattern[PI] = '?') or (APattern[PI] = AName[NI]) then
    begin
      Inc(PI);
      Inc(NI);
    end
    else
      Exit;
  end;
  Result := NI > Length(AName);
end;

function FilterMatchesExt(const AFileName, AFilter: string): Boolean;
var
  Parts: TStringArray;
  I: Int;
  Ext: string;
begin
  Result := False;
  if AFilter = '' then Exit(True);
  Ext := ExtractFileExtLower(AFileName);
  if Ext = '' then Exit(False);
  SplitComma(AFilter, Parts);
  for I := 0 to Length(Parts) - 1 do
  begin
    if Trim(Parts[I]) = '' then Continue;
    if MatchGlobSimple(Ext, Trim(Parts[I])) then Exit(True);
  end;
end;

procedure SplitComma(const AText: string; out AOut: TStringArray);
var
  S: string;
  I: Int;
begin
  SetLength(AOut, 0);
  S := AText;
  while Length(S) > 0 do
  begin
    I := Pos(',', S);
    if I > 0 then
    begin
      SetLength(AOut, Length(AOut) + 1);
      AOut[Length(AOut) - 1] := Copy(S, 1, I - 1);
      S := Copy(S, I + 1, Length(S) - I);
    end
    else
    begin
      SetLength(AOut, Length(AOut) + 1);
      AOut[Length(AOut) - 1] := S;
      S := '';
    end;
  end;
end;

procedure SearchFileWorker(const ARootDir, ANeedle: string; ADepth: Int;
  var AMatches: TSearchMatchList; ACaseSensitive, ARegex: Boolean;
  const AFileFilter: string);
var
  Ents: TDirEntryList;
  I, J, P, N: Int;
  Ext, Txt: string;
  Lines: TStringArray;
  M: TSearchMatch;
  MatchFound: Boolean;
begin
  if (ADepth > 4) or (Length(AMatches) >= 300) then Exit;
  Ents := ListDirEntries(ARootDir);
  for I := 0 to Length(Ents) - 1 do
  begin
    if Length(AMatches) >= 300 then Break;
    if Ents[I].IsDir then
    begin
      if (Ents[I].Name <> 'bin') and (Ents[I].Name <> '.pbuild-cache') and (Ents[I].Name[0] <> '.') then
        SearchFileWorker(Ents[I].FullPath, ANeedle, ADepth + 1, AMatches, ACaseSensitive, ARegex, AFileFilter);
    end
    else
    begin
      Ext := ExtractFileExtLower(Ents[I].Name);
      if not FilterMatchesExt(Ents[I].Name, AFileFilter) then Continue;
      if not ReadFileUtf8(Ents[I].FullPath, Txt) then Continue;
      SplitLines(Txt, Lines);
      for J := 0 to Length(Lines) - 1 do
      begin
        MatchFound := False;
        if ARegex then
          MatchFound := MatchGlobSimple(Lines[J], ANeedle)
        else if ACaseSensitive then
          MatchFound := Pos(ANeedle, Lines[J]) > 0
        else
          MatchFound := StrPosCI(Lines[J], ANeedle) >= 0;
        if MatchFound then
        begin
          if ARegex then P := 1 else P := Int(StrPosCI(Lines[J], ANeedle));
          M.FilePath := Ents[I].FullPath;
          M.Line := Int32(J) + 1;
          M.Col := Int32(P) + 1;
          M.Preview := Trim(Lines[J]);
          N := Length(AMatches);
          SetLength(AMatches, N + 1);
          AMatches[N] := M;
          if Length(AMatches) >= 300 then Break;
        end;
      end;
    end;
  end;
end;

procedure SearchInWorkspace(const ARootDir, ANeedle: string; out AMatches: TSearchMatchList);
begin
  SetLength(AMatches, 0);
  if (ARootDir = '') or (ANeedle = '') then Exit;
  SearchFileWorker(ARootDir, ANeedle, 0, AMatches, False, False, '');
end;

procedure SearchInWorkspace(const ARootDir, ANeedle: string;
  out AMatches: TSearchMatchList;
  ACaseSensitive: Boolean; ARegex: Boolean;
  const AFileFilter: string);
begin
  SetLength(AMatches, 0);
  if (ARootDir = '') or (ANeedle = '') then Exit;
  SearchFileWorker(ARootDir, ANeedle, 0, AMatches, ACaseSensitive, ARegex, AFileFilter);
end;

function ReplaceInFiles(const ARootDir, AFind, AReplace: string;
  ACaseSensitive, ARegex: Boolean;
  const AFileFilter: string;
  out AFilesModified, AReplacements: Int32): Boolean;
var
  Ents: TDirEntryList;
  I, J, P: Int;
  Ext, Txt, NewTxt: string;
  Lines: TStringArray;
  MatchFound: Boolean;
begin
  AFilesModified := 0;
  AReplacements := 0;
  Result := False;
  if (ARootDir = '') or (AFind = '') then Exit;
  Ents := ListDirEntries(ARootDir);
  for I := 0 to Length(Ents) - 1 do
  begin
    if Ents[I].IsDir then
    begin
      if (Ents[I].Name <> 'bin') and (Ents[I].Name <> '.pbuild-cache') and (Ents[I].Name[0] <> '.') then
        ReplaceInFiles(Ents[I].FullPath, AFind, AReplace, ACaseSensitive, ARegex, AFileFilter, AFilesModified, AReplacements);
    end
    else
    begin
      if not FilterMatchesExt(Ents[I].Name, AFileFilter) then Continue;
      if not ReadFileUtf8(Ents[I].FullPath, Txt) then Continue;
      SplitLines(Txt, Lines);
      NewTxt := '';
      for J := 0 to Length(Lines) - 1 do
      begin
        MatchFound := False;
        if ARegex then
          MatchFound := MatchGlobSimple(Lines[J], AFind)
        else if ACaseSensitive then
          MatchFound := Pos(AFind, Lines[J]) > 0
        else
          MatchFound := StrPosCI(Lines[J], AFind) >= 0;
        if MatchFound then
        begin
          if ACaseSensitive then
            P := Pos(AFind, Lines[J])
          else
            P := Int(StrPosCI(Lines[J], AFind));
          if P > 0 then
          begin
            Lines[J] := Copy(Lines[J], 1, P - 1) + AReplace +
              Copy(Lines[J], P + Length(AFind), Length(Lines[J]) - P - Length(AFind) + 1);
            Inc(AReplacements);
          end;
        end;
        if J > 0 then NewTxt := NewTxt + #10;
        NewTxt := NewTxt + Lines[J];
      end;
      if NewTxt <> Txt then
      begin
        if WriteFileUtf8(Ents[I].FullPath, NewTxt) then
          Inc(AFilesModified);
      end;
    end;
  end;
  Result := True;
end;

function CompileFrmWithTool(const AFrm2PasExe, AFrmPath: string; out ALog: string): Boolean;
var
  ExCode: Int32;
  Args: string;
begin
  ALog := '';
  if (not FileExistsW(AFrm2PasExe)) or (not FileExistsW(AFrmPath)) then
  begin
    ALog := 'frm2pas.exe or .frm file missing.';
    Exit(False);
  end;
  Args := '"' + NormalizeBackslashes(AFrmPath) + '"';
  if not RunCommandCapture(AFrm2PasExe, Args, ExtractFileDir(AFrmPath), ALog, ExCode) then
    Exit(False);
  Result := (ExCode = 0);
end;

end.
