{
  Visual Project Options Dialog (pbuild GUI / IDE Project Properties)
  Configures all project.ini keys visually:
  - General: name, type, main, output, mode, optimize, defines, test-args
  - Forms & Resources: icon, manifest, frm list (ordered), rc list, res list
  - Paths & Dependencies: unit-path list, lib list (.a/.o), deps list (ordered)
  - Live Preview: exact generated project.ini content
}
unit ide.projopts;

interface

uses
  SysUtils,
  gui.win32,
  gui.classes,
  gui.graphics,
  gui.controls,
  gui.stdctrls,
  gui.extctrls,
  gui.buttons,
  gui.comctrls,
  gui.dialogs,
  gui.forms,
  ide.proc,
  ide.i18n;

type
  TFullProjectCfg = record
    IniPath: string;
    BaseDir: string;
    Name: string;
    MainFile: string;
    OutputFile: string;
    DebugOutputFile: string;
    DebugScript: string;
    ProjType: string;
    Optimize: string;
    Mode: string;
    Modes: TStringArray;
    TestMode: string;
    IconFile: string;
    ManifestFile: string;
    FrmFiles: TStringArray;
    RcFiles: TStringArray;
    ResFiles: TStringArray;
    UnitPaths: TStringArray;
    Libs: TStringArray;
    Defines: TStringArray;
    Deps: TStringArray;
    RunArgs: TStringArray;
    TestArgs: TStringArray;
    Version: string;
    Author: string;
    Description: string;
    License: string;
    FmtMode: string;
    LintMode: string;
    LintDisable: string;
    MaxRoutineLines: Int;
    CopyAssets: TStringArray;
    PreBuildCmd: string;
    PostBuildCmd: string;
    ExtraSections: string;
  end;

procedure InitDefaultFullProjectCfg(const ABaseDir: string; out ACfg: TFullProjectCfg);
function LoadFullProjectCfg(const AIniPath: string; out ACfg: TFullProjectCfg): Boolean;
function FormatProjectIniText(const ACfg: TFullProjectCfg): string;
function SaveFullProjectCfg(const ACfg: TFullProjectCfg): Boolean;

function ShowProjectOptionsDialog(AOwner: TWinControl; ALang: TIdeLang;
  var ACfg: TFullProjectCfg): Boolean;

implementation

procedure AppendSplitList(var ADest: TStringArray; const AVal: string);
var
  Parts: TStringArray;
  Tmp, S: string;
  I, P, N: Int;
begin
  Tmp := Trim(AVal);
  if Tmp = '' then Exit;
  SetLength(Parts, 0);
  while Tmp <> '' do
  begin
    P := Pos(';', Tmp);
    if P >= 0 then
    begin
      S := Trim(Copy(Tmp, 0, P));
      Tmp := Trim(Copy(Tmp, P + 1, Length(Tmp) - P - 1));
    end
    else
    begin
      S := Tmp;
      Tmp := '';
    end;
    if S <> '' then
    begin
      N := Length(Parts);
      SetLength(Parts, N + 1);
      Parts[N] := S;
    end;
  end;
  for I := 0 to Length(Parts) - 1 do
  begin
    N := Length(ADest);
    SetLength(ADest, N + 1);
    ADest[N] := Parts[I];
  end;
end;

function JoinSemi(const AArr: TStringArray): string;
var
  I: Int;
begin
  Result := '';
  for I := 0 to Length(AArr) - 1 do
  begin
    if Trim(AArr[I]) = '' then Continue;
    if Result <> '' then Result := Result + '; ';
    Result := Result + Trim(AArr[I]);
  end;
end;

function ToProjectRelPath(const ABaseDir, AFullPath: string): string;
var
  Base, P: string;
begin
  P := NormalizeBackslashes(Trim(AFullPath));
  Base := NormalizeBackslashes(Trim(ABaseDir));
  if (Base <> '') and (Length(Base) > 0) and (Base[Length(Base) - 1] <> '\') then
    Base := Base + '\';
  if (Base <> '') and (Length(P) > Length(Base)) and
     (LowerAsciiStr(Copy(P, 0, Length(Base))) = LowerAsciiStr(Base)) then
    Result := Copy(P, Length(Base), Length(P) - Length(Base))
  else
    Result := P;
end;

procedure InitDefaultFullProjectCfg(const ABaseDir: string; out ACfg: TFullProjectCfg);
var
  Dir, AppName: string;
begin
  Dir := NormalizeBackslashes(Trim(ABaseDir));
  AppName := ExtractFileNameOnly(Dir);
  if AppName = '' then AppName := 'pascal_app';
  ACfg.BaseDir := Dir;
  if Dir <> '' then ACfg.IniPath := PathJoin(Dir, 'project.ini')
  else ACfg.IniPath := 'project.ini';
  ACfg.Name := AppName;
  ACfg.MainFile := 'main.pas';
  ACfg.OutputFile := 'bin\' + AppName + '.exe';
  ACfg.DebugOutputFile := '';
  ACfg.DebugScript := '';
  ACfg.ProjType := 'gui';
  ACfg.Optimize := 'size';
  ACfg.Mode := 'minimal';
  SetLength(ACfg.Modes, 0);
  ACfg.TestMode := '';
  ACfg.IconFile := '';
  ACfg.ManifestFile := '';
  SetLength(ACfg.FrmFiles, 0);
  SetLength(ACfg.RcFiles, 0);
  SetLength(ACfg.ResFiles, 0);
  SetLength(ACfg.UnitPaths, 0);
  SetLength(ACfg.Libs, 0);
  SetLength(ACfg.Defines, 0);
  SetLength(ACfg.Deps, 0);
  SetLength(ACfg.RunArgs, 0);
  SetLength(ACfg.TestArgs, 0);
  ACfg.Version := '0.1.0';
  ACfg.Author := '';
  ACfg.Description := '';
  ACfg.License := '';
  ACfg.FmtMode := '';
  ACfg.LintMode := '';
  ACfg.LintDisable := '';
  ACfg.MaxRoutineLines := 100;
  SetLength(ACfg.CopyAssets, 0);
  ACfg.PreBuildCmd := '';
  ACfg.PostBuildCmd := '';
  ACfg.ExtraSections := '';
end;

function LoadFullProjectCfg(const AIniPath: string; out ACfg: TFullProjectCfg): Boolean;
var
  Txt, Line, Key, Val, CurSec: string;
  Lines: TStringArray;
  I, EqP: Int;
  LVal: Int32;
begin
  InitDefaultFullProjectCfg(ExtractFileDir(NormalizeBackslashes(AIniPath)), ACfg);
  ACfg.IniPath := NormalizeBackslashes(AIniPath);
  if not ReadFileUtf8(ACfg.IniPath, Txt) then Exit(False);

  CurSec := '';
  SplitLines(Txt, Lines);
  for I := 0 to Length(Lines) - 1 do
  begin
    Line := Trim(Lines[I]);
    if Line = '' then Continue;
    if (Line[0] = '#') or (Line[0] = ';') then Continue;
    if (Line[0] = '[') and (Line[Length(Line) - 1] = ']') then
    begin
      CurSec := LowerAsciiStr(Trim(Copy(Line, 1, Length(Line) - 2)));
      if (CurSec <> '') and (CurSec <> 'project') and (CurSec <> 'metadata') and
         (CurSec <> 'compiler') and (CurSec <> 'build') and (CurSec <> 'fmt') and
         (CurSec <> 'lint') and (CurSec <> 'hooks') then
      begin
        if ACfg.ExtraSections <> '' then ACfg.ExtraSections := ACfg.ExtraSections + #10;
        ACfg.ExtraSections := ACfg.ExtraSections + Line;
      end;
      Continue;
    end;
    if (CurSec <> '') and (CurSec <> 'project') and (CurSec <> 'metadata') and
       (CurSec <> 'compiler') and (CurSec <> 'build') and (CurSec <> 'fmt') and
       (CurSec <> 'lint') and (CurSec <> 'hooks') then
    begin
      if ACfg.ExtraSections <> '' then ACfg.ExtraSections := ACfg.ExtraSections + #10;
      ACfg.ExtraSections := ACfg.ExtraSections + Line;
      Continue;
    end;
    EqP := Pos('=', Line);
    if EqP <= 0 then Continue;
    Key := LowerAsciiStr(Trim(Copy(Line, 0, EqP)));
    Val := Trim(Copy(Line, EqP + 1, Length(Line) - EqP - 1));
    if (CurSec = 'fmt') and (Key = 'mode') then
      ACfg.FmtMode := LowerAsciiStr(Val)
    else if (CurSec = 'lint') and (Key = 'mode') then
      ACfg.LintMode := LowerAsciiStr(Val)
    else if (CurSec = 'lint') and ((Key = 'disable') or (Key = 'lint-disable')) then
      ACfg.LintDisable := Val
    else if (CurSec = 'lint') and ((Key = 'max-lines') or (Key = 'max-routine-lines') or (Key = 'lint-max-lines')) then
    begin
      if TryStrToInt(Val, LVal) and (LVal > 0) then ACfg.MaxRoutineLines := LVal;
    end
    else if Key = 'name' then ACfg.Name := Val
    else if Key = 'main' then ACfg.MainFile := Val
    else if Key = 'output' then ACfg.OutputFile := Val
    else if Key = 'debug-output' then ACfg.DebugOutputFile := Val
    else if Key = 'debug-script' then ACfg.DebugScript := Val
    else if Key = 'type' then ACfg.ProjType := LowerAsciiStr(Val)
    else if Key = 'optimize' then ACfg.Optimize := LowerAsciiStr(Val)
    else if Key = 'mode' then ACfg.Mode := LowerAsciiStr(Val)
    else if Key = 'modes' then AppendSplitList(ACfg.Modes, Val)
    else if Key = 'test-mode' then ACfg.TestMode := LowerAsciiStr(Val)
    else if Key = 'icon' then ACfg.IconFile := Val
    else if Key = 'manifest' then ACfg.ManifestFile := Val
    else if Key = 'version' then ACfg.Version := Val
    else if Key = 'author' then ACfg.Author := Val
    else if (Key = 'description') or (Key = 'desc') then ACfg.Description := Val
    else if Key = 'license' then ACfg.License := Val
    else if (Key = 'fmt') or (Key = 'fmt-mode') or (Key = 'fmt.mode') then ACfg.FmtMode := LowerAsciiStr(Val)
    else if (Key = 'lint') or (Key = 'lint-mode') or (Key = 'lint.mode') then ACfg.LintMode := LowerAsciiStr(Val)
    else if (Key = 'lint-disable') or (Key = 'lint.disable') then ACfg.LintDisable := Val
    else if (Key = 'lint-max-lines') or (Key = 'max-routine-lines') or (Key = 'max-lines') then
    begin
      if TryStrToInt(Val, LVal) and (LVal > 0) then ACfg.MaxRoutineLines := LVal;
    end
    else if Key = 'copy-assets' then AppendSplitList(ACfg.CopyAssets, Val)
    else if (Key = 'pre-build') or (Key = 'hooks.pre-build') then ACfg.PreBuildCmd := Val
    else if (Key = 'post-build') or (Key = 'hooks.post-build') then ACfg.PostBuildCmd := Val
    else if (Key = 'form') or (Key = 'frm') then AppendSplitList(ACfg.FrmFiles, Val)
    else if Key = 'rc' then AppendSplitList(ACfg.RcFiles, Val)
    else if Key = 'res' then AppendSplitList(ACfg.ResFiles, Val)
    else if (Key = 'unit-path') or (Key = 'unitpath') then AppendSplitList(ACfg.UnitPaths, Val)
    else if Key = 'lib' then AppendSplitList(ACfg.Libs, Val)
    else if (Key = 'define') or (Key = 'defines') then AppendSplitList(ACfg.Defines, Val)
    else if Key = 'deps' then AppendSplitList(ACfg.Deps, Val)
    else if Key = 'run-args' then AppendSplitList(ACfg.RunArgs, Val)
    else if Key = 'test-args' then AppendSplitList(ACfg.TestArgs, Val);
  end;
  Result := True;
end;

function FormatProjectIniText(const ACfg: TFullProjectCfg): string;
var
  S, Extra: string;
begin
  S := '# Object Pascal Project Configuration (pbuild / Pascal Windows x64)' + #10;
  S := S + '[project]' + #10;
  if Trim(ACfg.Name) <> '' then S := S + 'name=' + Trim(ACfg.Name) + #10;
  if Trim(ACfg.MainFile) <> '' then S := S + 'main=' + Trim(ACfg.MainFile) + #10;
  if Trim(ACfg.OutputFile) <> '' then S := S + 'output=' + Trim(ACfg.OutputFile) + #10;
  if Trim(ACfg.DebugOutputFile) <> '' then S := S + 'debug-output=' + Trim(ACfg.DebugOutputFile) + #10;
  if Trim(ACfg.DebugScript) <> '' then S := S + 'debug-script=' + Trim(ACfg.DebugScript) + #10;
  if Trim(ACfg.ProjType) <> '' then S := S + 'type=' + Trim(ACfg.ProjType) + #10;
  if Trim(ACfg.Mode) <> '' then S := S + 'mode=' + Trim(ACfg.Mode) + #10;
  if Length(ACfg.Modes) > 0 then S := S + 'modes=' + JoinSemi(ACfg.Modes) + #10;
  if Trim(ACfg.TestMode) <> '' then S := S + 'test-mode=' + Trim(ACfg.TestMode) + #10;
  if Trim(ACfg.Optimize) <> '' then S := S + 'optimize=' + Trim(ACfg.Optimize) + #10;
  if Trim(ACfg.IconFile) <> '' then S := S + 'icon=' + Trim(ACfg.IconFile) + #10;
  if Trim(ACfg.ManifestFile) <> '' then S := S + 'manifest=' + Trim(ACfg.ManifestFile) + #10;
  if Length(ACfg.FrmFiles) > 0 then S := S + 'form=' + JoinSemi(ACfg.FrmFiles) + #10;
  if Length(ACfg.RcFiles) > 0 then S := S + 'rc=' + JoinSemi(ACfg.RcFiles) + #10;
  if Length(ACfg.ResFiles) > 0 then S := S + 'res=' + JoinSemi(ACfg.ResFiles) + #10;
  if Length(ACfg.UnitPaths) > 0 then S := S + 'unit-path=' + JoinSemi(ACfg.UnitPaths) + #10;
  if Length(ACfg.Libs) > 0 then S := S + 'lib=' + JoinSemi(ACfg.Libs) + #10;
  if Length(ACfg.Defines) > 0 then S := S + 'define=' + JoinSemi(ACfg.Defines) + #10;
  if Length(ACfg.Deps) > 0 then S := S + 'deps=' + JoinSemi(ACfg.Deps) + #10;
  if Length(ACfg.RunArgs) > 0 then S := S + 'run-args=' + JoinSemi(ACfg.RunArgs) + #10;
  if Length(ACfg.TestArgs) > 0 then S := S + 'test-args=' + JoinSemi(ACfg.TestArgs) + #10;
  if Length(ACfg.CopyAssets) > 0 then S := S + 'copy-assets=' + JoinSemi(ACfg.CopyAssets) + #10;

  if (Trim(ACfg.Version) <> '') or (Trim(ACfg.Author) <> '') or
     (Trim(ACfg.Description) <> '') or (Trim(ACfg.License) <> '') then
  begin
    S := S + #10 + '[metadata]' + #10;
    if Trim(ACfg.Version) <> '' then S := S + 'version=' + Trim(ACfg.Version) + #10;
    if Trim(ACfg.Author) <> '' then S := S + 'author=' + Trim(ACfg.Author) + #10;
    if Trim(ACfg.Description) <> '' then S := S + 'description=' + Trim(ACfg.Description) + #10;
    if Trim(ACfg.License) <> '' then S := S + 'license=' + Trim(ACfg.License) + #10;
  end;

  if Trim(ACfg.FmtMode) <> '' then
  begin
    S := S + #10 + '[fmt]' + #10;
    S := S + 'mode=' + Trim(ACfg.FmtMode) + #10;
  end;

  if (Trim(ACfg.LintMode) <> '') or (Trim(ACfg.LintDisable) <> '') or (ACfg.MaxRoutineLines > 0) then
  begin
    S := S + #10 + '[lint]' + #10;
    if Trim(ACfg.LintMode) <> '' then S := S + 'mode=' + Trim(ACfg.LintMode) + #10;
    if Trim(ACfg.LintDisable) <> '' then S := S + 'disable=' + Trim(ACfg.LintDisable) + #10;
    if ACfg.MaxRoutineLines > 0 then S := S + 'max-lines=' + IntToStr(ACfg.MaxRoutineLines) + #10;
  end;

  if (Trim(ACfg.PreBuildCmd) <> '') or (Trim(ACfg.PostBuildCmd) <> '') then
  begin
    S := S + #10 + '[hooks]' + #10;
    if Trim(ACfg.PreBuildCmd) <> '' then S := S + 'pre-build=' + Trim(ACfg.PreBuildCmd) + #10;
    if Trim(ACfg.PostBuildCmd) <> '' then S := S + 'post-build=' + Trim(ACfg.PostBuildCmd) + #10;
  end;

  Extra := Trim(ACfg.ExtraSections);
  if Extra <> '' then
    S := S + #10 + Extra + #10;
  Result := S;
end;

function SaveFullProjectCfg(const ACfg: TFullProjectCfg): Boolean;
var
  Dir: string;
begin
  if Trim(ACfg.IniPath) = '' then Exit(False);
  Dir := ExtractFileDir(ACfg.IniPath);
  if Dir <> '' then EnsureDirW(Dir);
  Result := WriteFileUtf8(ACfg.IniPath, FormatProjectIniText(ACfg));
end;

type
  TProjOptsHelper = class
  public
    Lang: TIdeLang;
    BaseDir: string;
    IniPath: string;
    Tabs: TPageControl;

    EdtName, EdtMain, EdtOutput, EdtDefines, EdtTestArgs: TEdit;
    CmbType, CmbMode, CmbOpt: TComboBox;
    BtnBrowseMain, BtnBrowseOut: TButton;

    EdtIcon, EdtManifest: TEdit;
    BtnBrowseIcon, BtnBrowseManifest: TButton;
    LbFrm, LbRc, LbRes: TListBox;
    BtnFrmAdd, BtnFrmDel, BtnFrmUp, BtnFrmDown: TButton;
    BtnRcAdd, BtnRcDel, BtnResAdd, BtnResDel: TButton;

    LbUnitPaths, LbLibs, LbDeps: TListBox;
    BtnUpAdd, BtnUpDel: TButton;
    BtnLibAdd, BtnLibDel: TButton;
    BtnDepAdd, BtnDepDel, BtnDepUp, BtnDepDown: TButton;

    EdtVersion, EdtAuthor, EdtDesc, EdtLicense: TEdit;
    CmbFmt, CmbLint: TComboBox;
    EdtLintDisable, EdtMaxLines, EdtCopyAssets: TEdit;
    EdtPreBuild, EdtPostBuild: TEdit;
    ExtraSectionsCache: string;

    MemPreview: TMemo;
    BtnRefreshPreview: TButton;

    procedure GatherToCfg(var ACfg: TFullProjectCfg);
    procedure RefreshPreview(Sender: TObject);
    procedure HandleTabChange(Sender: TObject);

    procedure HandleBrowseMain(Sender: TObject);
    procedure HandleBrowseOut(Sender: TObject);
    procedure HandleBrowseIcon(Sender: TObject);
    procedure HandleBrowseManifest(Sender: TObject);

    procedure HandleFrmAdd(Sender: TObject);
    procedure HandleFrmDel(Sender: TObject);
    procedure HandleFrmUp(Sender: TObject);
    procedure HandleFrmDown(Sender: TObject);

    procedure HandleRcAdd(Sender: TObject);
    procedure HandleRcDel(Sender: TObject);
    procedure HandleResAdd(Sender: TObject);
    procedure HandleResDel(Sender: TObject);

    procedure HandleUnitPathAdd(Sender: TObject);
    procedure HandleUnitPathDel(Sender: TObject);
    procedure HandleLibAdd(Sender: TObject);
    procedure HandleLibDel(Sender: TObject);
    procedure HandleDepAdd(Sender: TObject);
    procedure HandleDepDel(Sender: TObject);
    procedure HandleDepUp(Sender: TObject);
    procedure HandleDepDown(Sender: TObject);
  end;

function ListBoxToArray(ALB: TListBox): TStringArray;
var
  I, N: Int;
  S: string;
begin
  SetLength(Result, 0);
  if ALB = nil then Exit;
  for I := 0 to ALB.Items.Count() - 1 do
  begin
    S := Trim(ALB.Items.Strings[I]);
    if S <> '' then
    begin
      N := Length(Result);
      SetLength(Result, N + 1);
      Result[N] := S;
    end;
  end;
end;

procedure FillListBoxFromArray(ALB: TListBox; const AArr: TStringArray);
var
  I: Int;
begin
  if ALB = nil then Exit;
  ALB.Items.Clear();
  for I := 0 to Length(AArr) - 1 do
    if Trim(AArr[I]) <> '' then
      ALB.Items.Add(AArr[I]);
end;

procedure MoveListItem(ALB: TListBox; ADelta: Int32);
var
  Idx, NewIdx, I: Int32;
  Tmp: TStringArray;
  SwapS: string;
begin
  if ALB = nil then Exit;
  Idx := ALB.ItemIndex;
  NewIdx := Idx + ADelta;
  if (Idx < 0) or (NewIdx < 0) or (NewIdx >= ALB.Items.Count()) then Exit;
  Tmp := ListBoxToArray(ALB);
  SwapS := Tmp[Idx];
  Tmp[Idx] := Tmp[NewIdx];
  Tmp[NewIdx] := SwapS;
  ALB.Items.Clear();
  for I := 0 to Length(Tmp) - 1 do
    ALB.Items.Add(Tmp[I]);
  ALB.ItemIndex := NewIdx;
end;

procedure RemoveSelectedItem(ALB: TListBox);
var
  Idx, I: Int32;
  Tmp: TStringArray;
begin
  if ALB = nil then Exit;
  Idx := ALB.ItemIndex;
  if (Idx < 0) or (Idx >= ALB.Items.Count()) then Exit;
  Tmp := ListBoxToArray(ALB);
  ALB.Items.Clear();
  for I := 0 to Length(Tmp) - 1 do
    if I <> Idx then ALB.Items.Add(Tmp[I]);
  if ALB.Items.Count() > 0 then
  begin
    if Idx >= ALB.Items.Count() then Idx := ALB.Items.Count() - 1;
    ALB.ItemIndex := Idx;
  end;
end;

function FindComboIndex(ACmb: TComboBox; const AVal: string): Int32;
var
  I: Int32;
  LowV: string;
begin
  if ACmb = nil then Exit(-1);
  LowV := LowerAsciiStr(Trim(AVal));
  for I := 0 to ACmb.Items.Count() - 1 do
    if LowerAsciiStr(ACmb.Items.Strings[I]) = LowV then
      Exit(I);
  Result := -1;
end;

function BrowseSingleFile(const AFilter, ATitle, AInitDir: string; out APath: string): Boolean;
var
  OD: TOpenDialog;
begin
  OD := TOpenDialog.Create(nil);
  try
    OD.Title := ATitle;
    OD.Filter := AFilter;
    Result := OD.Execute();
    if Result then APath := OD.FileName;
  finally
    OD.Free();
  end;
end;

procedure TProjOptsHelper.GatherToCfg(var ACfg: TFullProjectCfg);
var
  LMax: Int32;
begin
  ACfg.IniPath := IniPath;
  ACfg.BaseDir := BaseDir;
  ACfg.Name := Trim(EdtName.Text);
  ACfg.MainFile := Trim(EdtMain.Text);
  ACfg.OutputFile := Trim(EdtOutput.Text);
  if CmbType.ItemIndex >= 0 then ACfg.ProjType := CmbType.Items.Strings[CmbType.ItemIndex] else ACfg.ProjType := 'gui';
  if CmbMode.ItemIndex >= 1 then ACfg.Mode := CmbMode.Items.Strings[CmbMode.ItemIndex] else ACfg.Mode := '';
  if CmbOpt.ItemIndex >= 0 then ACfg.Optimize := CmbOpt.Items.Strings[CmbOpt.ItemIndex] else ACfg.Optimize := 'size';
  ACfg.IconFile := Trim(EdtIcon.Text);
  ACfg.ManifestFile := Trim(EdtManifest.Text);
  ACfg.FrmFiles := ListBoxToArray(LbFrm);
  ACfg.RcFiles := ListBoxToArray(LbRc);
  ACfg.ResFiles := ListBoxToArray(LbRes);
  ACfg.UnitPaths := ListBoxToArray(LbUnitPaths);
  ACfg.Libs := ListBoxToArray(LbLibs);
  SetLength(ACfg.Defines, 0);
  AppendSplitList(ACfg.Defines, EdtDefines.Text);
  ACfg.Deps := ListBoxToArray(LbDeps);
  SetLength(ACfg.TestArgs, 0);
  AppendSplitList(ACfg.TestArgs, EdtTestArgs.Text);
  if EdtVersion <> nil then ACfg.Version := Trim(EdtVersion.Text);
  if EdtAuthor <> nil then ACfg.Author := Trim(EdtAuthor.Text);
  if EdtDesc <> nil then ACfg.Description := Trim(EdtDesc.Text);
  if EdtLicense <> nil then ACfg.License := Trim(EdtLicense.Text);
  if CmbFmt <> nil then
  begin
    if CmbFmt.ItemIndex >= 1 then ACfg.FmtMode := CmbFmt.Items.Strings[CmbFmt.ItemIndex]
    else ACfg.FmtMode := '';
  end;
  if CmbLint <> nil then
  begin
    if CmbLint.ItemIndex >= 1 then ACfg.LintMode := CmbLint.Items.Strings[CmbLint.ItemIndex]
    else ACfg.LintMode := '';
  end;
  if EdtLintDisable <> nil then ACfg.LintDisable := Trim(EdtLintDisable.Text);
  if EdtMaxLines <> nil then
  begin
    if TryStrToInt(Trim(EdtMaxLines.Text), LMax) and (LMax > 0) then
      ACfg.MaxRoutineLines := LMax
    else
      ACfg.MaxRoutineLines := 100;
  end;
  SetLength(ACfg.CopyAssets, 0);
  if EdtCopyAssets <> nil then AppendSplitList(ACfg.CopyAssets, EdtCopyAssets.Text);
  if EdtPreBuild <> nil then ACfg.PreBuildCmd := Trim(EdtPreBuild.Text);
  if EdtPostBuild <> nil then ACfg.PostBuildCmd := Trim(EdtPostBuild.Text);
  ACfg.ExtraSections := ExtraSectionsCache;
end;

procedure TProjOptsHelper.RefreshPreview(Sender: TObject);
var
  Tmp: TFullProjectCfg;
begin
  if MemPreview = nil then Exit;
  GatherToCfg(Tmp);
  MemPreview.Text := FormatProjectIniText(Tmp);
end;

procedure TProjOptsHelper.HandleTabChange(Sender: TObject);
begin
  if (Tabs <> nil) and (Tabs.ActivePageIndex = 4) then
    RefreshPreview(Self);
end;

procedure TProjOptsHelper.HandleBrowseMain(Sender: TObject);
var P: string;
begin
  if BrowseSingleFile('Pascal Source (*.pas)|*.pas|All Files (*.*)|*.*', 'Select Main Pascal File', BaseDir, P) then
    EdtMain.Text := ToProjectRelPath(BaseDir, P);
end;

procedure TProjOptsHelper.HandleBrowseOut(Sender: TObject);
var
  SD: TSaveDialog;
begin
  SD := TSaveDialog.Create(nil);
  try
    SD.Title := 'Select Output Binary Path';
    SD.Filter := 'Executable (*.exe)|*.exe|DLL (*.dll)|*.dll|Archive (*.a)|*.a|All (*.*)|*.*';
    if SD.Execute() then
      EdtOutput.Text := ToProjectRelPath(BaseDir, SD.FileName);
  finally
    SD.Free();
  end;
end;

procedure TProjOptsHelper.HandleBrowseIcon(Sender: TObject);
var P: string;
begin
  if BrowseSingleFile('Icon File (*.ico)|*.ico|All Files (*.*)|*.*', 'Select Application Icon (.ico)', BaseDir, P) then
    EdtIcon.Text := ToProjectRelPath(BaseDir, P);
end;

procedure TProjOptsHelper.HandleBrowseManifest(Sender: TObject);
var P: string;
begin
  if BrowseSingleFile('Manifest XML (*.xml;*.manifest)|*.xml;*.manifest|All (*.*)|*.*', 'Select Manifest', BaseDir, P) then
    EdtManifest.Text := ToProjectRelPath(BaseDir, P);
end;

procedure TProjOptsHelper.HandleFrmAdd(Sender: TObject);
var P: string;
begin
  if BrowseSingleFile('Pascal Form (*.frm)|*.frm|All (*.*)|*.*', 'Add Form (.frm)', BaseDir, P) then
    LbFrm.Items.Add(ToProjectRelPath(BaseDir, P));
end;
procedure TProjOptsHelper.HandleFrmDel(Sender: TObject); begin RemoveSelectedItem(LbFrm); end;
procedure TProjOptsHelper.HandleFrmUp(Sender: TObject); begin MoveListItem(LbFrm, -1); end;
procedure TProjOptsHelper.HandleFrmDown(Sender: TObject); begin MoveListItem(LbFrm, 1); end;

procedure TProjOptsHelper.HandleRcAdd(Sender: TObject);
var P: string;
begin
  if BrowseSingleFile('Resource Script (*.rc)|*.rc|All (*.*)|*.*', 'Add Resource Script (.rc)', BaseDir, P) then
    LbRc.Items.Add(ToProjectRelPath(BaseDir, P));
end;
procedure TProjOptsHelper.HandleRcDel(Sender: TObject); begin RemoveSelectedItem(LbRc); end;

procedure TProjOptsHelper.HandleResAdd(Sender: TObject);
var P: string;
begin
  if BrowseSingleFile('Compiled Resource (*.res)|*.res|All (*.*)|*.*', 'Add .res File', BaseDir, P) then
    LbRes.Items.Add(ToProjectRelPath(BaseDir, P));
end;
procedure TProjOptsHelper.HandleResDel(Sender: TObject); begin RemoveSelectedItem(LbRes); end;

procedure TProjOptsHelper.HandleUnitPathAdd(Sender: TObject);
var D: string;
begin
  D := BaseDir;
  if SelectDirectory('Select Unit Search Folder', D) then
    LbUnitPaths.Items.Add(ToProjectRelPath(BaseDir, D));
end;
procedure TProjOptsHelper.HandleUnitPathDel(Sender: TObject); begin RemoveSelectedItem(LbUnitPaths); end;

procedure TProjOptsHelper.HandleLibAdd(Sender: TObject);
var P: string;
begin
  if BrowseSingleFile('Static Library / Object (*.a;*.o)|*.a;*.o|All (*.*)|*.*', 'Add .a / .o', BaseDir, P) then
    LbLibs.Items.Add(ToProjectRelPath(BaseDir, P));
end;
procedure TProjOptsHelper.HandleLibDel(Sender: TObject); begin RemoveSelectedItem(LbLibs); end;

procedure TProjOptsHelper.HandleDepAdd(Sender: TObject);
var P: string;
begin
  if BrowseSingleFile('Dependency project.ini (*.ini)|*.ini|All (*.*)|*.*', 'Add Project Dependency (build before this project)', BaseDir, P) then
    LbDeps.Items.Add(ToProjectRelPath(BaseDir, P));
end;
procedure TProjOptsHelper.HandleDepDel(Sender: TObject); begin RemoveSelectedItem(LbDeps); end;
procedure TProjOptsHelper.HandleDepUp(Sender: TObject); begin MoveListItem(LbDeps, -1); end;
procedure TProjOptsHelper.HandleDepDown(Sender: TObject); begin MoveListItem(LbDeps, 1); end;

function MakeLbl(AParent: TWinControl; X, Y, W: Int32; const ACap: string): TLabel;
begin
  Result := TLabel.Create(AParent);
  Result.Parent := AParent;
  Result.SetBounds(X, Y, W, 20);
  Result.Caption := ACap;
end;

procedure BuildMetaHooksTab(APage: TTabSheet; H: TProjOptsHelper;
  const ACfg: TFullProjectCfg; Vi: Boolean);
var
  Idx: Int32;
  DefStr: string;
begin
  if Vi then DefStr := '(mặc định)' else DefStr := '(default)';

  if Vi then MakeLbl(APage, 14, 16, 130, 'Phiên bản (version):')
  else MakeLbl(APage, 14, 16, 130, 'Version:');
  H.EdtVersion := TEdit.Create(APage); H.EdtVersion.Parent := APage;
  H.EdtVersion.SetBounds(150, 14, 160, 24); H.EdtVersion.Text := ACfg.Version;

  if Vi then MakeLbl(APage, 330, 16, 110, 'Tác giả (author):')
  else MakeLbl(APage, 330, 16, 110, 'Author:');
  H.EdtAuthor := TEdit.Create(APage); H.EdtAuthor.Parent := APage;
  H.EdtAuthor.SetBounds(446, 14, 192, 24); H.EdtAuthor.Text := ACfg.Author;

  if Vi then MakeLbl(APage, 14, 52, 130, 'Mô tả (description):')
  else MakeLbl(APage, 14, 52, 130, 'Description:');
  H.EdtDesc := TEdit.Create(APage); H.EdtDesc.Parent := APage;
  H.EdtDesc.SetBounds(150, 50, 488, 24); H.EdtDesc.Text := ACfg.Description;

  if Vi then MakeLbl(APage, 14, 88, 130, 'Giấy phép (license):')
  else MakeLbl(APage, 14, 88, 130, 'License:');
  H.EdtLicense := TEdit.Create(APage); H.EdtLicense.Parent := APage;
  H.EdtLicense.SetBounds(150, 86, 160, 24); H.EdtLicense.Text := ACfg.License;

  if Vi then MakeLbl(APage, 330, 88, 110, 'Sao chép assets:')
  else MakeLbl(APage, 330, 88, 110, 'copy-assets (;):');
  H.EdtCopyAssets := TEdit.Create(APage); H.EdtCopyAssets.Parent := APage;
  H.EdtCopyAssets.SetBounds(446, 86, 192, 24); H.EdtCopyAssets.Text := JoinSemi(ACfg.CopyAssets);

  if Vi then MakeLbl(APage, 14, 132, 130, 'Định dạng (fmt):')
  else MakeLbl(APage, 14, 132, 130, 'Format mode (fmt):');
  H.CmbFmt := TComboBox.Create(APage); H.CmbFmt.Parent := APage;
  H.CmbFmt.Style := csDropDownList; H.CmbFmt.SetBounds(150, 130, 160, 24);
  H.CmbFmt.Items.Add(DefStr); H.CmbFmt.Items.Add('off');
  H.CmbFmt.Items.Add('check'); H.CmbFmt.Items.Add('fix');
  Idx := FindComboIndex(H.CmbFmt, ACfg.FmtMode);
  if Idx >= 0 then H.CmbFmt.ItemIndex := Idx else H.CmbFmt.ItemIndex := 0;

  if Vi then MakeLbl(APage, 330, 132, 110, 'Kiểm tra (lint):')
  else MakeLbl(APage, 330, 132, 110, 'Lint mode:');
  H.CmbLint := TComboBox.Create(APage); H.CmbLint.Parent := APage;
  H.CmbLint.Style := csDropDownList; H.CmbLint.SetBounds(446, 130, 192, 24);
  H.CmbLint.Items.Add(DefStr); H.CmbLint.Items.Add('off');
  H.CmbLint.Items.Add('on'); H.CmbLint.Items.Add('strict');
  Idx := FindComboIndex(H.CmbLint, ACfg.LintMode);
  if Idx >= 0 then H.CmbLint.ItemIndex := Idx else H.CmbLint.ItemIndex := 0;

  if Vi then MakeLbl(APage, 14, 168, 130, 'Tắt rule (lint-disable):')
  else MakeLbl(APage, 14, 168, 130, 'Disable rules:');
  H.EdtLintDisable := TEdit.Create(APage); H.EdtLintDisable.Parent := APage;
  H.EdtLintDisable.SetBounds(150, 166, 260, 24); H.EdtLintDisable.Text := ACfg.LintDisable;

  if Vi then MakeLbl(APage, 424, 168, 120, 'Số dòng tối đa/hàm:')
  else MakeLbl(APage, 424, 168, 120, 'Max routine lines:');
  H.EdtMaxLines := TEdit.Create(APage); H.EdtMaxLines.Parent := APage;
  H.EdtMaxLines.SetBounds(548, 166, 90, 24);
  if ACfg.MaxRoutineLines > 0 then H.EdtMaxLines.Text := IntToStr(ACfg.MaxRoutineLines)
  else H.EdtMaxLines.Text := '100';

  if Vi then MakeLbl(APage, 14, 212, 130, 'Lệnh pre-build:')
  else MakeLbl(APage, 14, 212, 130, 'Pre-build hook:');
  H.EdtPreBuild := TEdit.Create(APage); H.EdtPreBuild.Parent := APage;
  H.EdtPreBuild.SetBounds(150, 210, 488, 24); H.EdtPreBuild.Text := ACfg.PreBuildCmd;

  if Vi then MakeLbl(APage, 14, 248, 130, 'Lệnh post-build:')
  else MakeLbl(APage, 14, 248, 130, 'Post-build hook:');
  H.EdtPostBuild := TEdit.Create(APage); H.EdtPostBuild.Parent := APage;
  H.EdtPostBuild.SetBounds(150, 246, 488, 24); H.EdtPostBuild.Text := ACfg.PostBuildCmd;
end;

function ShowProjectOptionsDialog(AOwner: TWinControl; ALang: TIdeLang;
  var ACfg: TFullProjectCfg): Boolean;
var
  Dlg: TForm;
  H: TProjOptsHelper;
  P0, P1, P2, P3, P4: TTabSheet;
  BtnOk, BtnCancel: TBitBtn;
  Vi: Boolean;
  Idx: Int32;
begin
  Result := False;
  Vi := (ALang = langVi);
  Dlg := TForm.Create(nil);
  H := TProjOptsHelper.Create();
  H.Lang := ALang;
  H.BaseDir := ACfg.BaseDir;
  H.IniPath := ACfg.IniPath;
  H.ExtraSectionsCache := ACfg.ExtraSections;
  try
    Dlg.BorderStyle := bsDialog;
    Dlg.Position := poMainFormCenter;
    Dlg.Width := 700;
    Dlg.Height := 530;
    if Vi then
      Dlg.Caption := 'Cấu hình Dự án Trực quan (pbuild / project.ini) — ' + ACfg.Name
    else
      Dlg.Caption := 'Visual Project Options (pbuild / project.ini) — ' + ACfg.Name;

    H.Tabs := TPageControl.Create(Dlg);
    H.Tabs.Parent := Dlg;
    H.Tabs.SetBounds(12, 10, 660, 424);

    { Tab 1: General }
    if Vi then P0 := H.Tabs.AddPage('Chung & Trình biên dịch')
    else P0 := H.Tabs.AddPage('General & Compiler');

    if Vi then MakeLbl(P0, 14, 16, 140, 'Tên dự án (name):')
    else MakeLbl(P0, 14, 16, 140, 'Project name:');
    H.EdtName := TEdit.Create(P0); H.EdtName.Parent := P0;
    H.EdtName.SetBounds(160, 14, 240, 24); H.EdtName.Text := ACfg.Name;

    if Vi then MakeLbl(P0, 416, 16, 90, 'Loại (type):')
    else MakeLbl(P0, 416, 16, 90, 'Target type:');
    H.CmbType := TComboBox.Create(P0); H.CmbType.Parent := P0;
    H.CmbType.Style := csDropDownList; H.CmbType.SetBounds(510, 14, 128, 24);
    H.CmbType.Items.Add('gui'); H.CmbType.Items.Add('console');
    H.CmbType.Items.Add('dll'); H.CmbType.Items.Add('lib'); H.CmbType.Items.Add('obj');
    Idx := FindComboIndex(H.CmbType, ACfg.ProjType);
    if Idx < 0 then Idx := 0;
    H.CmbType.ItemIndex := Idx;

    if Vi then MakeLbl(P0, 14, 54, 140, 'Tệp nguồn chính (main):')
    else MakeLbl(P0, 14, 54, 140, 'Main source (main):');
    H.EdtMain := TEdit.Create(P0); H.EdtMain.Parent := P0;
    H.EdtMain.SetBounds(160, 52, 396, 24); H.EdtMain.Text := ACfg.MainFile;
    H.BtnBrowseMain := TButton.Create(P0); H.BtnBrowseMain.Parent := P0;
    H.BtnBrowseMain.SetBounds(564, 52, 74, 24);
    if Vi then H.BtnBrowseMain.Caption := 'Chọn...' else H.BtnBrowseMain.Caption := 'Browse...';

    if Vi then MakeLbl(P0, 14, 92, 140, 'Tệp đầu ra (output):')
    else MakeLbl(P0, 14, 92, 140, 'Output binary:');
    H.EdtOutput := TEdit.Create(P0); H.EdtOutput.Parent := P0;
    H.EdtOutput.SetBounds(160, 90, 396, 24); H.EdtOutput.Text := ACfg.OutputFile;
    H.BtnBrowseOut := TButton.Create(P0); H.BtnBrowseOut.Parent := P0;
    H.BtnBrowseOut.SetBounds(564, 90, 74, 24);
    if Vi then H.BtnBrowseOut.Caption := 'Chọn...' else H.BtnBrowseOut.Caption := 'Browse...';

    if Vi then MakeLbl(P0, 14, 134, 140, 'Chế độ biên dịch (mode):')
    else MakeLbl(P0, 14, 134, 140, 'Build preset (mode):');
    H.CmbMode := TComboBox.Create(P0); H.CmbMode.Parent := P0;
    H.CmbMode.Style := csDropDownList; H.CmbMode.SetBounds(160, 132, 180, 24);
    H.CmbMode.Items.Add('(optimize only)');
    H.CmbMode.Items.Add('minimal'); H.CmbMode.Items.Add('debug');
    H.CmbMode.Items.Add('release'); H.CmbMode.Items.Add('fast'); H.CmbMode.Items.Add('tiny');
    Idx := FindComboIndex(H.CmbMode, ACfg.Mode);
    if Idx < 0 then Idx := 0;
    H.CmbMode.ItemIndex := Idx;

    if Vi then MakeLbl(P0, 360, 134, 140, 'Mức tối ưu (optimize):')
    else MakeLbl(P0, 360, 134, 140, 'Optimize fallback:');
    H.CmbOpt := TComboBox.Create(P0); H.CmbOpt.Parent := P0;
    H.CmbOpt.Style := csDropDownList; H.CmbOpt.SetBounds(506, 132, 132, 24);
    H.CmbOpt.Items.Add('size'); H.CmbOpt.Items.Add('none');
    H.CmbOpt.Items.Add('o0'); H.CmbOpt.Items.Add('o1'); H.CmbOpt.Items.Add('o2'); H.CmbOpt.Items.Add('o3');
    H.CmbOpt.Items.Add('os'); H.CmbOpt.Items.Add('oz');
    Idx := FindComboIndex(H.CmbOpt, ACfg.Optimize);
    if Idx < 0 then Idx := 0;
    H.CmbOpt.ItemIndex := Idx;

    if Vi then MakeLbl(P0, 14, 174, 140, 'Ký hiệu define (-d):')
    else MakeLbl(P0, 14, 174, 140, 'Defines (-d, '';'' sep):');
    H.EdtDefines := TEdit.Create(P0); H.EdtDefines.Parent := P0;
    H.EdtDefines.SetBounds(160, 172, 478, 24); H.EdtDefines.Text := JoinSemi(ACfg.Defines);

    if Vi then MakeLbl(P0, 14, 212, 140, 'Tham số test-args:')
    else MakeLbl(P0, 14, 212, 140, 'Test args (pbuild test):');
    H.EdtTestArgs := TEdit.Create(P0); H.EdtTestArgs.Parent := P0;
    H.EdtTestArgs.SetBounds(160, 210, 478, 24); H.EdtTestArgs.Text := JoinSemi(ACfg.TestArgs);

    { Tab 2: Forms & Resources }
    if Vi then P1 := H.Tabs.AddPage('Form (.frm), Icon & Tài nguyên')
    else P1 := H.Tabs.AddPage('Forms (.frm), Icon & Resources');

    if Vi then MakeLbl(P1, 14, 16, 130, 'Biểu tượng (.ico):')
    else MakeLbl(P1, 14, 16, 130, 'App Icon (.ico):');
    H.EdtIcon := TEdit.Create(P1); H.EdtIcon.Parent := P1;
    H.EdtIcon.SetBounds(150, 14, 406, 24); H.EdtIcon.Text := ACfg.IconFile;
    H.BtnBrowseIcon := TButton.Create(P1); H.BtnBrowseIcon.Parent := P1;
    H.BtnBrowseIcon.SetBounds(564, 14, 74, 24);
    if Vi then H.BtnBrowseIcon.Caption := 'Chọn...' else H.BtnBrowseIcon.Caption := 'Browse...';

    if Vi then MakeLbl(P1, 14, 50, 130, 'Manifest XML:')
    else MakeLbl(P1, 14, 50, 130, 'Win32 Manifest:');
    H.EdtManifest := TEdit.Create(P1); H.EdtManifest.Parent := P1;
    H.EdtManifest.SetBounds(150, 48, 406, 24); H.EdtManifest.Text := ACfg.ManifestFile;
    H.BtnBrowseManifest := TButton.Create(P1); H.BtnBrowseManifest.Parent := P1;
    H.BtnBrowseManifest.SetBounds(564, 48, 74, 24);
    if Vi then H.BtnBrowseManifest.Caption := 'Chọn...' else H.BtnBrowseManifest.Caption := 'Browse...';

    if Vi then MakeLbl(P1, 14, 86, 300, 'Danh sách Form (.frm -> tự biên dịch qua frm2pas):')
    else MakeLbl(P1, 14, 86, 300, 'Forms (.frm compiled via frm2pas, ordered):');
    H.LbFrm := TListBox.Create(P1); H.LbFrm.Parent := P1;
    H.LbFrm.SetBounds(14, 108, 536, 92);
    FillListBoxFromArray(H.LbFrm, ACfg.FrmFiles);
    H.BtnFrmAdd := TButton.Create(P1); H.BtnFrmAdd.Parent := P1; H.BtnFrmAdd.SetBounds(558, 108, 80, 22);
    H.BtnFrmDel := TButton.Create(P1); H.BtnFrmDel.Parent := P1; H.BtnFrmDel.SetBounds(558, 132, 80, 22);
    H.BtnFrmUp  := TButton.Create(P1); H.BtnFrmUp.Parent := P1;  H.BtnFrmUp.SetBounds(558, 156, 38, 22);
    H.BtnFrmDown := TButton.Create(P1); H.BtnFrmDown.Parent := P1; H.BtnFrmDown.SetBounds(600, 156, 38, 22);
    H.BtnFrmAdd.Caption := '+ .frm'; H.BtnFrmDel.Caption := '-';
    H.BtnFrmUp.Caption := '^'; H.BtnFrmDown.Caption := 'v';

    if Vi then MakeLbl(P1, 14, 210, 250, 'Tài nguyên kịch bản (.rc):')
    else MakeLbl(P1, 14, 210, 250, 'Resource Scripts (.rc):');
    H.LbRc := TListBox.Create(P1); H.LbRc.Parent := P1; H.LbRc.SetBounds(14, 232, 236, 136);
    FillListBoxFromArray(H.LbRc, ACfg.RcFiles);
    H.BtnRcAdd := TButton.Create(P1); H.BtnRcAdd.Parent := P1; H.BtnRcAdd.SetBounds(256, 232, 62, 24);
    H.BtnRcDel := TButton.Create(P1); H.BtnRcDel.Parent := P1; H.BtnRcDel.SetBounds(256, 260, 62, 24);
    H.BtnRcAdd.Caption := '+ .rc'; H.BtnRcDel.Caption := '-';

    if Vi then MakeLbl(P1, 332, 210, 250, 'Tài nguyên biên dịch sẵn (.res):')
    else MakeLbl(P1, 332, 210, 250, 'Compiled Resources (.res):');
    H.LbRes := TListBox.Create(P1); H.LbRes.Parent := P1; H.LbRes.SetBounds(332, 232, 236, 136);
    FillListBoxFromArray(H.LbRes, ACfg.ResFiles);
    H.BtnResAdd := TButton.Create(P1); H.BtnResAdd.Parent := P1; H.BtnResAdd.SetBounds(574, 232, 64, 24);
    H.BtnResDel := TButton.Create(P1); H.BtnResDel.Parent := P1; H.BtnResDel.SetBounds(574, 260, 64, 24);
    H.BtnResAdd.Caption := '+ .res'; H.BtnResDel.Caption := '-';

    { Tab 3: Paths & Dependencies }
    if Vi then P2 := H.Tabs.AddPage('Thư mục, Thư viện & Thứ tự phụ thuộc')
    else P2 := H.Tabs.AddPage('Paths, Libs & Dependency Order');

    if Vi then MakeLbl(P2, 14, 12, 260, 'Thư mục Unit (unit-path):')
    else MakeLbl(P2, 14, 12, 260, 'Unit search paths (unit-path):');
    H.LbUnitPaths := TListBox.Create(P2); H.LbUnitPaths.Parent := P2;
    H.LbUnitPaths.SetBounds(14, 34, 240, 140);
    FillListBoxFromArray(H.LbUnitPaths, ACfg.UnitPaths);
    H.BtnUpAdd := TButton.Create(P2); H.BtnUpAdd.Parent := P2; H.BtnUpAdd.SetBounds(260, 34, 62, 24);
    H.BtnUpDel := TButton.Create(P2); H.BtnUpDel.Parent := P2; H.BtnUpDel.SetBounds(260, 62, 62, 24);
    H.BtnUpAdd.Caption := '+ Dir'; H.BtnUpDel.Caption := '-';

    if Vi then MakeLbl(P2, 336, 12, 280, 'Thư viện tĩnh / object (lib: .a / .o):')
    else MakeLbl(P2, 336, 12, 280, 'Extra static archives / objects (lib):');
    H.LbLibs := TListBox.Create(P2); H.LbLibs.Parent := P2;
    H.LbLibs.SetBounds(336, 34, 236, 140);
    FillListBoxFromArray(H.LbLibs, ACfg.Libs);
    H.BtnLibAdd := TButton.Create(P2); H.BtnLibAdd.Parent := P2; H.BtnLibAdd.SetBounds(578, 34, 62, 24);
    H.BtnLibDel := TButton.Create(P2); H.BtnLibDel.Parent := P2; H.BtnLibDel.SetBounds(578, 62, 62, 24);
    H.BtnLibAdd.Caption := '+ .a/.o'; H.BtnLibDel.Caption := '-';

    if Vi then MakeLbl(P2, 14, 186, 540, 'Phụ thuộc liên dự án (deps) — Thứ tự trên->dưới là thứ tự biên dịch trước:')
    else MakeLbl(P2, 14, 186, 540, 'Cross-project dependencies (deps) — Top-to-bottom compile order:');
    H.LbDeps := TListBox.Create(P2); H.LbDeps.Parent := P2;
    H.LbDeps.SetBounds(14, 208, 536, 166);
    FillListBoxFromArray(H.LbDeps, ACfg.Deps);
    H.BtnDepAdd  := TButton.Create(P2); H.BtnDepAdd.Parent := P2;  H.BtnDepAdd.SetBounds(558, 208, 82, 24);
    H.BtnDepDel  := TButton.Create(P2); H.BtnDepDel.Parent := P2;  H.BtnDepDel.SetBounds(558, 236, 82, 24);
    H.BtnDepUp   := TButton.Create(P2); H.BtnDepUp.Parent := P2;   H.BtnDepUp.SetBounds(558, 268, 39, 24);
    H.BtnDepDown := TButton.Create(P2); H.BtnDepDown.Parent := P2; H.BtnDepDown.SetBounds(601, 268, 39, 24);
    H.BtnDepAdd.Caption := '+ Dep'; H.BtnDepDel.Caption := '-';
    H.BtnDepUp.Caption := '^'; H.BtnDepDown.Caption := 'v';

    { Tab 4: Metadata, Style, Lint & Hooks }
    if Vi then P3 := H.Tabs.AddPage('Thông tin, Style & Hooks')
    else P3 := H.Tabs.AddPage('Metadata, Style & Hooks');
    BuildMetaHooksTab(P3, H, ACfg, Vi);

    { Tab 5: Preview project.ini }
    if Vi then P4 := H.Tabs.AddPage('Xem trước project.ini')
    else P4 := H.Tabs.AddPage('Preview project.ini');
    H.MemPreview := TMemo.Create(P4); H.MemPreview.Parent := P4;
    H.MemPreview.SetBounds(12, 12, 628, 326);
    H.MemPreview.ReadOnly := True;
    H.MemPreview.Font.Name := 'Consolas';
    H.MemPreview.Font.Size := 10;
    H.BtnRefreshPreview := TButton.Create(P4); H.BtnRefreshPreview.Parent := P4;
    H.BtnRefreshPreview.SetBounds(12, 346, 150, 26);
    if Vi then H.BtnRefreshPreview.Caption := 'Cập nhật xem trước' else H.BtnRefreshPreview.Caption := 'Refresh Preview';

    { Wire events }
    H.Tabs.OnChange := @H.HandleTabChange;
    H.BtnBrowseMain.OnClick := @H.HandleBrowseMain;
    H.BtnBrowseOut.OnClick := @H.HandleBrowseOut;
    H.BtnBrowseIcon.OnClick := @H.HandleBrowseIcon;
    H.BtnBrowseManifest.OnClick := @H.HandleBrowseManifest;
    H.BtnFrmAdd.OnClick := @H.HandleFrmAdd;
    H.BtnFrmDel.OnClick := @H.HandleFrmDel;
    H.BtnFrmUp.OnClick := @H.HandleFrmUp;
    H.BtnFrmDown.OnClick := @H.HandleFrmDown;
    H.BtnRcAdd.OnClick := @H.HandleRcAdd;
    H.BtnRcDel.OnClick := @H.HandleRcDel;
    H.BtnResAdd.OnClick := @H.HandleResAdd;
    H.BtnResDel.OnClick := @H.HandleResDel;
    H.BtnUpAdd.OnClick := @H.HandleUnitPathAdd;
    H.BtnUpDel.OnClick := @H.HandleUnitPathDel;
    H.BtnLibAdd.OnClick := @H.HandleLibAdd;
    H.BtnLibDel.OnClick := @H.HandleLibDel;
    H.BtnDepAdd.OnClick := @H.HandleDepAdd;
    H.BtnDepDel.OnClick := @H.HandleDepDel;
    H.BtnDepUp.OnClick := @H.HandleDepUp;
    H.BtnDepDown.OnClick := @H.HandleDepDown;
    H.BtnRefreshPreview.OnClick := @H.RefreshPreview;
    H.RefreshPreview(nil);

    BtnOk := TBitBtn.Create(Dlg);
    BtnOk.Parent := Dlg;
    BtnOk.Kind := bkOK;
    if Vi then BtnOk.Caption := 'Lưu cấu hình' else BtnOk.Caption := 'Save Options';
    BtnOk.SetBounds(458, 446, 110, 32);

    BtnCancel := TBitBtn.Create(Dlg);
    BtnCancel.Parent := Dlg;
    BtnCancel.Kind := bkCancel;
    if Vi then BtnCancel.Caption := 'Hủy' else BtnCancel.Caption := 'Cancel';
    BtnCancel.SetBounds(576, 446, 96, 32);

    if Dlg.ShowModal() = mrOk then
    begin
      H.GatherToCfg(ACfg);
      Result := True;
    end;
  finally
    H.Tabs.OnChange := nil;
    H.BtnBrowseMain.OnClick := nil;
    H.BtnBrowseOut.OnClick := nil;
    H.BtnBrowseIcon.OnClick := nil;
    H.BtnBrowseManifest.OnClick := nil;
    H.BtnFrmAdd.OnClick := nil;
    H.BtnFrmDel.OnClick := nil;
    H.BtnFrmUp.OnClick := nil;
    H.BtnFrmDown.OnClick := nil;
    H.BtnRcAdd.OnClick := nil;
    H.BtnRcDel.OnClick := nil;
    H.BtnResAdd.OnClick := nil;
    H.BtnResDel.OnClick := nil;
    H.BtnUpAdd.OnClick := nil;
    H.BtnUpDel.OnClick := nil;
    H.BtnLibAdd.OnClick := nil;
    H.BtnLibDel.OnClick := nil;
    H.BtnDepAdd.OnClick := nil;
    H.BtnDepDel.OnClick := nil;
    H.BtnDepUp.OnClick := nil;
    H.BtnDepDown.OnClick := nil;
    H.BtnRefreshPreview.OnClick := nil;
    H.Free();
    Dlg.Free();
  end;
end;

end.
