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
    RecentProjects: TStringArray;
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
  SetLength(Result.RecentProjects, 0);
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
  I, EqP, VInt: Int;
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
    else if Key = 'recent' then
    begin
      if (Val <> '') and FileExistsW(Val) then
        AddRecentProject(ASet, Val);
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
  for I := 0 to Length(ASet.RecentProjects) - 1 do
    if ASet.RecentProjects[I] <> '' then
      S := S + 'recent=' + ASet.RecentProjects[I] + #10;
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
