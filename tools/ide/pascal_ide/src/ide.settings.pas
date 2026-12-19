{
  Persistent IDE Settings (pascal_ide.ini):
  Language (VI/EN), Editor Color Theme (Light default), Font, Tab Width, Word Wrap, Auto-Check, Recent Projects.
  Zero module-level mutable globals.
}
unit ide.settings;

interface

uses
  SysUtils,
  gui.win32,
  ide.proc,
  ide.i18n;

type
  TEditorTheme = (etLight, etDark, etClassicBlue, etSolarized);

  TIdeSettings = record
    Lang: TIdeLang;
    Theme: TEditorTheme;
    FontName: string;
    FontSize: Int32;
    TabWidth: Int32;
    WordWrap: Boolean;
    AutoCheck: Boolean;
    AutoFormatOnSave: Boolean;
    AutoSaveInterval: Int32; // 0 = off; seconds between auto-saves
    DesktopLayout: Int32; // 0=Default, 1=Debug, 2=API
    RecentProjects: TStringArray;

    { Phase 6: Source Control }
    GitEnabled: Boolean; // show / hide Git panel
    GitExePath: string; // path to git.exe (empty = auto-detect)

    { Phase 6: Integrated Terminal }
    TerminalFont: string;
    TerminalFontSize: Int32;
    TerminalShell: string; // cmd / powershell / bash

    { Phase 6: Keybindings }
    Keybindings: TStringArray; // "id=shortcut" entries
    KeybindingsVersion: Int32; // settings format version for keybindings

    { Phase 5: Theme customization (editor color/font overrides; 0/empty = use theme default) }
    EditorBgColor: UInt32;
    EditorFgColor: UInt32;
    EditorSelColor: UInt32;
    EditorFontName: string;
    EditorFontSize: Int32;
  end;

function DefaultIdeSettings(): TIdeSettings;
function DefaultSettingsIniPath(): string;
function ThemeToStr(AThm: TEditorTheme): string;
function StrToTheme(const AStr: string): TEditorTheme;
function LangToStr(ALang: TIdeLang): string;
function StrToLang(const AStr: string): TIdeLang;
procedure LoadIdeSettings(const AIniPath: string; out ASet: TIdeSettings);
procedure SaveIdeSettings(const AIniPath: string; const ASet: TIdeSettings);
procedure AddRecentProject(var ASet: TIdeSettings; const APath: string);

implementation

function DefaultIdeSettings(): TIdeSettings;
begin
  Result.Lang := langVi;
  Result.Theme := etLight;
  Result.FontName := 'Consolas';
  Result.FontSize := 10;
  Result.TabWidth := 2;
  Result.WordWrap := False;
  Result.AutoCheck := True;
  Result.AutoFormatOnSave := False;
  Result.AutoSaveInterval := 0;
  Result.DesktopLayout := 0;
  SetLength(Result.RecentProjects, 0);

  { Phase 6 defaults }
  Result.GitEnabled := True;
  Result.GitExePath := '';
  Result.TerminalFont := 'Consolas';
  Result.TerminalFontSize := 10;
  Result.TerminalShell := 'cmd';
  SetLength(Result.Keybindings, 0);
  Result.KeybindingsVersion := 1;

  { Phase 5: theme customization defaults (0 = use theme palette default) }
  Result.EditorBgColor := 0;
  Result.EditorFgColor := 0;
  Result.EditorSelColor := 0;
  Result.EditorFontName := '';
  Result.EditorFontSize := 0;
end;

function DefaultSettingsIniPath(): string;
var
  ExeDir, ParentDir: string;
begin
  ExeDir := GetExeDirPath();
  ParentDir := ExtractFileDir(ExeDir);
  if (LowerAsciiStr(ExtractFileNameOnly(ExeDir)) = 'bin') and (ParentDir <> '') then
    Result := PathJoin(ParentDir, 'pascal_ide.ini')
  else
    Result := PathJoin(ExeDir, 'pascal_ide.ini');
end;

function ThemeToStr(AThm: TEditorTheme): string;
begin
  case AThm of
    etDark: Exit('dark');
    etClassicBlue: Exit('blue');
    etSolarized: Exit('solarized');
  else
    Result := 'light';
  end;
end;

function StrToTheme(const AStr: string): TEditorTheme;
var
  L: string;
begin
  L := LowerAsciiStr(Trim(AStr));
  if L = 'dark' then Exit(etDark);
  if L = 'blue' then Exit(etClassicBlue);
  if L = 'solarized' then Exit(etSolarized);
  Result := etLight;
end;

function LangToStr(ALang: TIdeLang): string;
begin
  if ALang = langEn then Exit('en');
  Result := 'vi';
end;

function StrToLang(const AStr: string): TIdeLang;
begin
  if LowerAsciiStr(Trim(AStr)) = 'en' then Exit(langEn);
  Result := langVi;
end;

procedure LoadIdeSettings(const AIniPath: string; out ASet: TIdeSettings);
var
  Txt, Line, Key, Val: string;
  Lines: TStringArray;
  I, EqP, VInt, K: Int;
begin
  ASet := DefaultIdeSettings();
  if not ReadFileUtf8(AIniPath, Txt) then Exit;
  SplitLines(Txt, Lines);
  for I := 0 to Length(Lines) - 1 do
  begin
    Line := Trim(Lines[I]);
    if (Line = '') or (Line[0] = '#') or (Line[0] = ';') then Continue;
    EqP := Pos('=', Line);
    if EqP <= 0 then Continue;
    Key := LowerAsciiStr(Trim(Copy(Line, 0, EqP)));
    Val := Trim(Copy(Line, EqP + 1, Length(Line) - EqP - 1));
    if Key = 'lang' then ASet.Lang := StrToLang(Val)
    else if Key = 'theme' then ASet.Theme := StrToTheme(Val)
    else if Key = 'font_name' then begin if Val <> '' then ASet.FontName := Val; end
    else if Key = 'font_size' then
    begin
      VInt := Int(StrToIntTiny(Val, 10));
      if (VInt >= 8) and (VInt <= 24) then ASet.FontSize := Int32(VInt);
    end
    else if Key = 'tab_width' then
    begin
      VInt := Int(StrToIntTiny(Val, 2));
      if (VInt >= 1) and (VInt <= 8) then ASet.TabWidth := Int32(VInt);
    end
    else if Key = 'word_wrap' then ASet.WordWrap := (LowerAsciiStr(Val) = '1') or (LowerAsciiStr(Val) = 'true')
    else if Key = 'auto_check' then ASet.AutoCheck := (LowerAsciiStr(Val) <> '0') and (LowerAsciiStr(Val) <> 'false')
    else if Key = 'auto_format_on_save' then ASet.AutoFormatOnSave := (LowerAsciiStr(Val) <> '0') and (LowerAsciiStr(Val) <> 'false')
    else if Key = 'auto_save_interval' then
    begin
      VInt := Int(StrToIntTiny(Val, 0));
      if (VInt >= 0) and (VInt <= 3600) then ASet.AutoSaveInterval := Int32(VInt);
    end
    else if Key = 'desktop_layout' then
    begin
      VInt := Int(StrToIntTiny(Val, 0));
      if (VInt >= 0) and (VInt <= 2) then ASet.DesktopLayout := Int32(VInt);
    end
    else if Key = 'recent' then
    begin
      if (Val <> '') and FileExistsW(Val) then
        AddRecentProject(ASet, Val);
    end
    else if Key = 'git_enabled' then
    begin
      ASet.GitEnabled := (LowerAsciiStr(Val) <> '0') and (LowerAsciiStr(Val) <> 'false');
    end
    else if Key = 'git_exe_path' then
    begin
      if Val <> '' then ASet.GitExePath := Val;
    end
    else if Key = 'terminal_font' then
    begin
      if Val <> '' then ASet.TerminalFont := Val;
    end
    else if Key = 'terminal_font_size' then
    begin
      VInt := Int(StrToIntTiny(Val, 10));
      if (VInt >= 8) and (VInt <= 72) then ASet.TerminalFontSize := Int32(VInt);
    end
    else if Key = 'terminal_shell' then
    begin
      if Val <> '' then ASet.TerminalShell := Val;
    end
    else if Key = 'keybinding' then
    begin
      if Val <> '' then
      begin
        K := Length(ASet.Keybindings);
        SetLength(ASet.Keybindings, K + 1);
        ASet.Keybindings[K] := Val;
      end;
    end
    else if Key = 'editor_bg_color' then
    begin
      if Val <> '' then ASet.EditorBgColor := UInt32(StrToIntTiny(Val, 0));
    end
    else if Key = 'editor_fg_color' then
    begin
      if Val <> '' then ASet.EditorFgColor := UInt32(StrToIntTiny(Val, 0));
    end
    else if Key = 'editor_sel_color' then
    begin
      if Val <> '' then ASet.EditorSelColor := UInt32(StrToIntTiny(Val, 0));
    end
    else if Key = 'editor_font_name' then
    begin
      if Val <> '' then ASet.EditorFontName := Val;
    end
    else if Key = 'editor_font_size' then
    begin
      VInt := Int(StrToIntTiny(Val, 0));
      if (VInt >= 8) and (VInt <= 72) then ASet.EditorFontSize := Int32(VInt);
    end;
  end;
end;

procedure SaveIdeSettings(const AIniPath: string; const ASet: TIdeSettings);
var
  S: string;
  I: Int32;
begin
  S := '# Blaise Pascal IDE Settings' + #10 +
    'lang=' + LangToStr(ASet.Lang) + #10 +
    'theme=' + ThemeToStr(ASet.Theme) + #10 +
    'font_name=' + ASet.FontName + #10 +
    'font_size=' + IntToStrTiny(ASet.FontSize) + #10 +
    'tab_width=' + IntToStrTiny(ASet.TabWidth) + #10;
  if ASet.WordWrap then S := S + 'word_wrap=1' + #10 else S := S + 'word_wrap=0' + #10;
  if ASet.AutoCheck then S := S + 'auto_check=1' + #10 else S := S + 'auto_check=0' + #10;
  if ASet.AutoFormatOnSave then S := S + 'auto_format_on_save=1' + #10 else S := S + 'auto_format_on_save=0' + #10;
  if ASet.AutoSaveInterval > 0 then S := S + 'auto_save_interval=' + IntToStrTiny(ASet.AutoSaveInterval) + #10;
  if ASet.DesktopLayout <> 0 then S := S + 'desktop_layout=' + IntToStrTiny(ASet.DesktopLayout) + #10;
  if ASet.GitEnabled then S := S + 'git_enabled=1' + #10 else S := S + 'git_enabled=0' + #10;
  if ASet.GitExePath <> '' then S := S + 'git_exe_path=' + ASet.GitExePath + #10;
  if ASet.TerminalFont <> '' then S := S + 'terminal_font=' + ASet.TerminalFont + #10;
  if ASet.TerminalFontSize > 0 then S := S + 'terminal_font_size=' + IntToStrTiny(ASet.TerminalFontSize) + #10;
  if ASet.TerminalShell <> '' then S := S + 'terminal_shell=' + ASet.TerminalShell + #10;
  for I := 0 to Length(ASet.RecentProjects) - 1 do
    if ASet.RecentProjects[I] <> '' then
      S := S + 'recent=' + ASet.RecentProjects[I] + #10;
  for I := 0 to Length(ASet.Keybindings) - 1 do
    if ASet.Keybindings[I] <> '' then
      S := S + 'keybinding=' + ASet.Keybindings[I] + #10;
  if ASet.KeybindingsVersion <> 0 then S := S + 'keybinding_version=' + IntToStrTiny(ASet.KeybindingsVersion) + #10;
  if ASet.EditorBgColor <> 0 then S := S + 'editor_bg_color=' + IntToStrTiny(ASet.EditorBgColor) + #10;
  if ASet.EditorFgColor <> 0 then S := S + 'editor_fg_color=' + IntToStrTiny(ASet.EditorFgColor) + #10;
  if ASet.EditorSelColor <> 0 then S := S + 'editor_sel_color=' + IntToStrTiny(ASet.EditorSelColor) + #10;
  if ASet.EditorFontName <> '' then S := S + 'editor_font_name=' + ASet.EditorFontName + #10;
  if ASet.EditorFontSize > 0 then S := S + 'editor_font_size=' + IntToStrTiny(ASet.EditorFontSize) + #10;
  WriteFileUtf8(AIniPath, S);
end;

procedure AddRecentProject(var ASet: TIdeSettings; const APath: string);
var
  Norm, LowNorm: string;
  NewList: TStringArray;
  I, K: Int32;
begin
  Norm := NormalizeBackslashes(Trim(APath));
  if Norm = '' then Exit;
  LowNorm := LowerAsciiStr(Norm);
  SetLength(NewList, 1);
  NewList[0] := Norm;
  K := 1;
  for I := 0 to Length(ASet.RecentProjects) - 1 do
  begin
    if K >= 8 then Break;
    if (ASet.RecentProjects[I] <> '') and (LowerAsciiStr(ASet.RecentProjects[I]) <> LowNorm) then
    begin
      SetLength(NewList, K + 1);
      NewList[K] := ASet.RecentProjects[I];
      Inc(K);
    end;
  end;
  ASet.RecentProjects := NewList;
end;

end.
