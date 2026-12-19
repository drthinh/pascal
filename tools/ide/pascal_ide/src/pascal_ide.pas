{
  Blaise Pascal IDE (Windows x64) Entry Point
  Usage:
    pascal_ide.exe                  Launch IDE
    pascal_ide.exe <project.ini>    Open project
    pascal_ide.exe <file.pas/.frm>  Open file (auto-discovers nearby project.ini)
    pascal_ide.exe --test           Run automated headless verification for Phases 1-3
}
program pascal_ide;

uses
  SysUtils,
  gui.win32,
  gui.forms,
  ui.theme,
  ide.proc,
  ide.i18n,
  ide.settings,
  ide.projopts,
  ide.mainform;

function WinGetCommandLineW(): Pointer; cdecl;
  external 'kernel32' name 'GetCommandLineW';

function FirstNonFlagArg(): string;
var
  Cmd, Tok: string;
  I, N, TokStart, ArgIdx: Int32;
  InQ: Boolean;
begin
  Result := '';
  Cmd := WideToUtf8(WinGetCommandLineW(), -1);
  N := Int32(Length(Cmd));
  I := 0;
  ArgIdx := 0;
  while I < N do
  begin
    while (I < N) and ((Cmd[I] = ' ') or (Cmd[I] = #9)) do Inc(I);
    if I >= N then Break;
    TokStart := I;
    InQ := False;
    while I < N do
    begin
      if Cmd[I] = '"' then
        InQ := not InQ
      else if (not InQ) and ((Cmd[I] = ' ') or (Cmd[I] = #9)) then
        Break;
      Inc(I);
    end;
    Tok := Copy(Cmd, TokStart, I - TokStart);
    if (Length(Tok) >= 2) and (Tok[0] = '"') and (Tok[Length(Tok) - 1] = '"') then
      Tok := Copy(Tok, 1, Length(Tok) - 2);
    if (ArgIdx > 0) and (Tok <> '') and (Tok[0] <> '-') then
      Exit(Tok);
    Inc(ArgIdx);
  end;
end;

var
  MainForm: TMainIdeForm;
  Arg, Ext, CandIni: string;
  TestMode, ProjOptsMode, TestOk: Boolean;
  FullCfg: TFullProjectCfg;
  IdeCfg: TIdeSettings;
begin
  TestMode := CmdLineHasArg('--test');
  ProjOptsMode := CmdLineHasArg('--project-options');
  Arg := FirstNonFlagArg();

  Application.Initialize();
  if ProjOptsMode then
  begin
    LoadIdeSettings(DefaultSettingsIniPath(), IdeCfg);
    if Arg = '' then Arg := 'project.ini';
    if DirExistsW(Arg) then Arg := PathJoin(Arg, 'project.ini');
    if FileExistsW(Arg) then
      LoadFullProjectCfg(Arg, FullCfg)
    else
      InitDefaultFullProjectCfg(ExtractFileDir(Arg), FullCfg);
    if ShowProjectOptionsDialog(nil, IdeCfg.Lang, FullCfg) then
      SaveFullProjectCfg(FullCfg);
    Application := nil;
    Screen := nil;
    Arg := '';
    Halt(0);
  end;

  MainForm := TMainIdeForm.Create(nil);
  Application.MainForm := MainForm;

  if TestMode then
  begin
    TestOk := MainForm.RunSelfTest();
    Application.MainForm := nil;
    MainForm := nil;
    Application := nil;
    Screen := nil;
    ReleaseUiThemeManager();
    Arg := '';
    Ext := '';
    CandIni := '';
    if not TestOk then
      Halt(1);
  end
  else
  begin
    if Arg <> '' then
    begin
      if DirExistsW(Arg) then
        MainForm.OpenFolderWorkspace(Arg)
      else
      begin
        Ext := LowerCase(ExtractFileExtLower(Arg));
        if Ext = '.ini' then
          MainForm.OpenProjectIni(Arg)
        else
        begin
          CandIni := PathJoin(ExtractFileDir(Arg), 'project.ini');
          if not FileExistsW(CandIni) then
            CandIni := PathJoin(ExtractFileDir(ExtractFileDir(Arg)), 'project.ini');
          if FileExistsW(CandIni) then
            MainForm.OpenProjectIni(CandIni);
          MainForm.OpenFileInTab(Arg);
        end;
      end;
    end;

    Application.Run();
    Application.MainForm := nil;
    MainForm := nil;
    Application := nil;
    Screen := nil;
    ReleaseUiThemeManager();
    Arg := '';
    Ext := '';
    CandIni := '';
  end;
end.
