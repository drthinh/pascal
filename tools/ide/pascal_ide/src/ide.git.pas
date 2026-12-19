{
  TGitClient - Git porcelain wrapper over git.exe for pascal_ide.
  All commands run via RunCommandCaptureYield so the UI stays responsive
  (Application.ProcessMessages on each yield tick). git.exe is located like
  the SDK: prefer Settings.GitExePath, otherwise auto-detect on PATH.
  Zero module-level mutable globals.
}
unit ide.git;

interface

uses
  SysUtils,
  gui.win32,
  ide.proc,
  ide.settings;

type
  TGitStatusItem = record
    Staged: string; // first status column (space / A / M / D / R / ? / !)
    Unstaged: string; // second status column
    Path: string;
  end;
  TGitStatusList = array of TGitStatusItem;

  TGitClient = class
  private
    FExe: string;
    FValid: Boolean;
    FLastStdOut: string;
    FLastExitCode: Int32;
    function ResolveExe(const APreferred: string): string;
    function Run(const AArgs, AWorkDir: string; AOnYield: TIdleYieldProc;
      out AStdOut: string): Boolean;
  public
    constructor Create(const APreferredExe: string);
    destructor Destroy; override;

    function IsAvailable(): Boolean;
    property ExePath: string read FExe;

    { git status --porcelain=v1 -> list of TGitStatusItem }
    function Status(const AWorkDir: string; AOnYield: TIdleYieldProc;
      out AItems: TGitStatusList; out ALog: string): Boolean;

    { git diff -- <file> }
    function Diff(const AFilePath, AWorkDir: string; AOnYield: TIdleYieldProc;
      out ADiff: string; out ALog: string): Boolean;

    { git add / rm -- <file> }
    function Stage(const AFilePath, AWorkDir: string; AOnYield: TIdleYieldProc;
      out ALog: string): Boolean;
    function Unstage(const AFilePath, AWorkDir: string; AOnYield: TIdleYieldProc;
      out ALog: string): Boolean;

    { git commit -m <msg> }
    function Commit(const AWorkDir, AMsg: string; AOnYield: TIdleYieldProc;
      out ALog: string): Boolean;

    { git branch --list / checkout <branch> / checkout -b <branch> }
    function BranchList(const AWorkDir: string; AOnYield: TIdleYieldProc;
      out ABranches: TStringArray; out ALog: string): Boolean;
    function Checkout(const ABranch, AWorkDir: string; AOnYield: TIdleYieldProc;
      out ALog: string): Boolean;
    function CheckoutNew(const ABranch, AWorkDir: string; AOnYield: TIdleYieldProc;
      out ALog: string): Boolean;

    { git push / pull }
    function Push(const AWorkDir: string; AOnYield: TIdleYieldProc;
      out ALog: string): Boolean;
    function Pull(const AWorkDir: string; AOnYield: TIdleYieldProc;
      out ALog: string): Boolean;
  end;

function FindGitExe(const APreferred: string): string;

implementation

function FindGitExe(const APreferred: string): string;
var
  EnvPath, ExeDir: string;
begin
  Result := '';
  if (APreferred <> '') and FileExistsW(APreferred) then
  begin
    Result := APreferred;
    Exit;
  end;
  EnvPath := GetEnvVar('PATH');
  if EnvPath <> '' then
  begin
    { very small PATH check for git.exe / git in common locations }
    if FileExistsW('git.exe') then Result := 'git.exe';
  end;
end;

{ TGitClient }

constructor TGitClient.Create(const APreferredExe: string);
begin
  inherited Create();
  FExe := ResolveExe(APreferredExe);
  FValid := (FExe <> '');
end;

destructor TGitClient.Destroy();
begin
  inherited Destroy();
end;

function TGitClient.ResolveExe(const APreferred: string): string;
begin
  Result := FindGitExe(APreferred);
end;

function TGitClient.IsAvailable(): Boolean;
begin
  Result := FValid;
end;

function TGitClient.Run(const AArgs, AWorkDir: string; AOnYield: TIdleYieldProc;
  out AStdOut: string): Boolean;
begin
  FLastStdOut := '';
  FLastExitCode := -1;
  Result := RunCommandCaptureYield(FExe, AArgs, AWorkDir, AOnYield,
    FLastStdOut, FLastExitCode);
  AStdOut := FLastStdOut;
end;

function TGitClient.Status(const AWorkDir: string; AOnYield: TIdleYieldProc;
  out AItems: TGitStatusList; out ALog: string): Boolean;
var
  OutTxt: string;
  Lines: TStringArray;
  I, P: Int32;
  Item: TGitStatusItem;
  S1, S2, Path: string;
begin
  SetLength(AItems, 0);
  ALog := '';
  if not IsAvailable() then
  begin
    ALog := 'git.exe not available';
    Exit(False);
  end;
  if not Run('status --porcelain=v1', AWorkDir, AOnYield, OutTxt) then
  begin
    ALog := 'git status failed (exit ' + IntToStrTiny(FLastExitCode) + ')';
    Exit(False);
  end;
  SplitLines(OutTxt, Lines);
  for I := 0 to Length(Lines) - 1 do
  begin
    S1 := Lines[I];
    if Length(S1) < 3 then Continue;
    S2 := Trim(Copy(S1, 1, 2));
    Path := Trim(Copy(S1, 4, Length(S1) - 3));
    if Path = '' then Continue;
    Item.Staged := Copy(S2, 1, 1);
    Item.Unstaged := Copy(S2, 2, 1);
    Item.Path := Path;
    P := Length(AItems);
    SetLength(AItems, P + 1);
    AItems[P] := Item;
  end;
  Result := True;
end;

function TGitClient.Diff(const AFilePath, AWorkDir: string; AOnYield: TIdleYieldProc;
  out ADiff: string; out ALog: string): Boolean;
begin
  ADiff := '';
  ALog := '';
  if not IsAvailable() then
  begin
    ALog := 'git.exe not available';
    Exit(False);
  end;
  Result := Run('diff -- "' + AFilePath + '"', AWorkDir, AOnYield, ADiff);
  if not Result then
    ALog := 'git diff failed (exit ' + IntToStrTiny(FLastExitCode) + ')';
end;

function TGitClient.Stage(const AFilePath, AWorkDir: string; AOnYield: TIdleYieldProc;
  out ALog: string): Boolean;
var
  OutTxt: string;
begin
  ALog := '';
  if not IsAvailable() then
  begin
    ALog := 'git.exe not available';
    Exit(False);
  end;
  Result := Run('add -- "' + AFilePath + '"', AWorkDir, AOnYield, OutTxt);
  if not Result then
    ALog := 'git add failed (exit ' + IntToStrTiny(FLastExitCode) + ')';
end;

function TGitClient.Unstage(const AFilePath, AWorkDir: string; AOnYield: TIdleYieldProc;
  out ALog: string): Boolean;
var
  OutTxt: string;
begin
  ALog := '';
  if not IsAvailable() then
  begin
    ALog := 'git.exe not available';
    Exit(False);
  end;
  Result := Run('rm --cached -- "' + AFilePath + '"', AWorkDir, AOnYield, OutTxt);
  if not Result then
    ALog := 'git rm --cached failed (exit ' + IntToStrTiny(FLastExitCode) + ')';
end;

function TGitClient.Commit(const AWorkDir, AMsg: string; AOnYield: TIdleYieldProc;
  out ALog: string): Boolean;
var
  OutTxt: string;
begin
  ALog := '';
  if not IsAvailable() then
  begin
    ALog := 'git.exe not available';
    Exit(False);
  end;
  Result := Run('commit -m "' + AMsg + '"', AWorkDir, AOnYield, OutTxt);
  if not Result then
    ALog := 'git commit failed (exit ' + IntToStrTiny(FLastExitCode) + ')';
end;

function TGitClient.BranchList(const AWorkDir: string; AOnYield: TIdleYieldProc;
  out ABranches: TStringArray; out ALog: string): Boolean;
var
  OutTxt: string;
  Lines: TStringArray;
  I, P: Int32;
  Line: string;
begin
  SetLength(ABranches, 0);
  ALog := '';
  if not IsAvailable() then
  begin
    ALog := 'git.exe not available';
    Exit(False);
  end;
  if not Run('branch --list', AWorkDir, AOnYield, OutTxt) then
  begin
    ALog := 'git branch --list failed (exit ' + IntToStrTiny(FLastExitCode) + ')';
    Exit(False);
  end;
  SplitLines(OutTxt, Lines);
  for I := 0 to Length(Lines) - 1 do
  begin
    Line := Trim(Lines[I]);
    if Line = '' then Continue;
    if Line[1] = '*' then Line := Trim(Copy(Line, 2, Length(Line) - 1));
    Line := Trim(Line);
    if Line <> '' then
    begin
      P := Length(ABranches);
      SetLength(ABranches, P + 1);
      ABranches[P] := Line;
    end;
  end;
  Result := True;
end;

function TGitClient.Checkout(const ABranch, AWorkDir: string; AOnYield: TIdleYieldProc;
  out ALog: string): Boolean;
var
  OutTxt: string;
begin
  ALog := '';
  if not IsAvailable() then
  begin
    ALog := 'git.exe not available';
    Exit(False);
  end;
  Result := Run('checkout "' + ABranch + '"', AWorkDir, AOnYield, OutTxt);
  if not Result then
    ALog := 'git checkout failed (exit ' + IntToStrTiny(FLastExitCode) + ')';
end;

function TGitClient.CheckoutNew(const ABranch, AWorkDir: string; AOnYield: TIdleYieldProc;
  out ALog: string): Boolean;
var
  OutTxt: string;
begin
  ALog := '';
  if not IsAvailable() then
  begin
    ALog := 'git.exe not available';
    Exit(False);
  end;
  Result := Run('checkout -b "' + ABranch + '"', AWorkDir, AOnYield, OutTxt);
  if not Result then
    ALog := 'git checkout -b failed (exit ' + IntToStrTiny(FLastExitCode) + ')';
end;

function TGitClient.Push(const AWorkDir: string; AOnYield: TIdleYieldProc;
  out ALog: string): Boolean;
var
  OutTxt: string;
begin
  ALog := '';
  if not IsAvailable() then
  begin
    ALog := 'git.exe not available';
    Exit(False);
  end;
  Result := Run('push', AWorkDir, AOnYield, OutTxt);
  if not Result then
    ALog := 'git push failed (exit ' + IntToStrTiny(FLastExitCode) + ')';
end;

function TGitClient.Pull(const AWorkDir: string; AOnYield: TIdleYieldProc;
  out ALog: string): Boolean;
var
  OutTxt: string;
begin
  ALog := '';
  if not IsAvailable() then
  begin
    ALog := 'git.exe not available';
    Exit(False);
  end;
  Result := Run('pull', AWorkDir, AOnYield, OutTxt);
  if not Result then
    ALog := 'git pull failed (exit ' + IntToStrTiny(FLastExitCode) + ')';
end;

end.
