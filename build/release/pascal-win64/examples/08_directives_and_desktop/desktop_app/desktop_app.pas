program desktop_app;

{$APPTYPE GUI}
{$R desktop_form.frm}
{$R app_res.rc}

uses
  res_unit,
  gui.win32,
  gui.classes,
  gui.graphics,
  gui.controls,
  gui.stdctrls,
  gui.comctrls,
  gui.dialogs,
  gui.forms,
  gui.inifiles,
  gui.registry,
  gui.shell,
  gui.mask,
  desktop_form_ui;

function GetTempPathW(ABufLen: UInt32; ABuf: Pointer): UInt32; cdecl;
  external 'kernel32' name 'GetTempPathW';
function DeleteFileW(AFileName: Pointer): Int32; cdecl;
  external 'kernel32' name 'DeleteFileW';
function LoadResStringW(ALib, AId: UInt32): string; forward;

function GetModuleHandleW(AName: Pointer): Pointer; cdecl;
  external 'kernel32' name 'GetModuleHandleW';
function LoadStringW(AHInst: Pointer; AId: UInt32; ABuf: Pointer;
  AMaxChars: Int32): Int32; cdecl;
  external 'user32' name 'LoadStringW';

function LoadResStringW(ALib, AId: UInt32): string;
var
  Buf: array[0..255] of UInt16;
  N: Int32;
begin
  N := LoadStringW(GetModuleHandleW(nil), AId, @Buf[0], 256);
  if N <= 0 then Exit('');
  Result := WideToUtf8(@Buf[0], N);
end;

type
  TAppWindow = class(TDesktopFormBase)
  private
    FImages: TImageList;
    FFindDlg: TFindDialog;
  public
    constructor Create(AOwner: TComponent); override;
    procedure TabsMainChange(Sender: TObject); override;
    procedure BtnIniClick(Sender: TObject); override;
    procedure BtnFindClick(Sender: TObject); override;
    function VerifyAll(): Boolean;
  end;

constructor TAppWindow.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  Position := poScreenCenter;
  HdrCols.AddSection('Feature', 180);
  HdrCols.AddSection('Source / Component', 290);
  TabsMain.AddTab('INI & Registry');
  TabsMain.AddTab('Resources ($R)');
  TabsMain.AddTab('Mask & Dialogs');
  EdtPhone.EditMask := '000-000-0000';
  EdtPhone.Text := '0901234567';
  FImages := TImageList.Create(Self);
  FImages.AddIcon(LoadIconW(nil, UInt64(IDI_APPLICATION)));
  FFindDlg := TFindDialog.Create(Self);
  FFindDlg.FindText := 'Object Pascal';
end;

procedure TAppWindow.TabsMainChange(Sender: TObject);
begin
  LblHeader.Caption := 'Tab #' + IntToStrTiny(TabsMain.TabIndex) + ': ' +
    LoadResStringW(0, 701);
end;

procedure TAppWindow.BtnIniClick(Sender: TObject);
var
  Reg: TRegistry;
  TempVal: string;
begin
  Reg := TRegistry.Create(KEY_READ);
  try
    Reg.RootKey := HKEY_CURRENT_USER;
    if Reg.OpenKeyReadOnly('Environment') then
      TempVal := Reg.ReadString('TEMP')
    else
      TempVal := '';
  finally
    Reg.Free();
  end;
  ShowMessage(LoadResStringW(0, 701) + #10 +
    LoadResStringW(0, 602) + #10 +
    'Exe: ' + Application.ExeName() + #10 +
    'HKCU\Environment TEMP=' + TempVal);
end;

procedure TAppWindow.BtnFindClick(Sender: TObject);
begin
  if FFindDlg.Execute() then
    LblHeader.Caption := 'Find: ' + FFindDlg.FindText;
end;

function TAppWindow.VerifyAll(): Boolean;
var
  WBuf: TWideBuf;
  N: UInt32;
  TmpDir, IniPath, S701, S602: string;
  Ini: TIniFile;
  Reg: TRegistry;
  WF: TWideBuf;
begin
  Result := False;
  S701 := LoadResStringW(0, 701);
  S602 := LoadResStringW(0, 602);
  if S701 <> 'Resource from static .a via $R directive' then Exit(False);
  if S602 <> 'App resource from {$R app_res.rc}' then Exit(False);
  if ResUnitVersion() = '' then Exit(False);
  if not EdtPhone.ValidateEdit() then Exit(False);
  if EdtPhone.Text <> '090-123-4567' then Exit(False);
  if HdrCols.SectionCount() <> 2 then Exit(False);
  if TabsMain.Tabs.Count() <> 3 then Exit(False);
  if FImages.Count() <> 1 then Exit(False);
  if Application.ExeName() = '' then Exit(False);

  SetLength(WBuf, 512);
  N := GetTempPathW(512, @WBuf[0]);
  if N = 0 then Exit(False);
  TmpDir := WideToUtf8(@WBuf[0], Int(N));
  IniPath := TmpDir + 'pascal_sdk_verify.ini';

  Ini := TIniFile.Create(IniPath);
  try
    Ini.WriteString('App', 'Title', 'PascalWin64');
    Ini.WriteInteger('App', 'Build', 2026);
    Ini.WriteBool('App', 'Enabled', True);
  finally
    Ini.Free();
  end;

  Ini := TIniFile.Create(IniPath);
  try
    if Ini.ReadString('App', 'Title', '') <> 'PascalWin64' then Exit(False);
    if Ini.ReadInteger('App', 'Build', 0) <> 2026 then Exit(False);
    if not Ini.ReadBool('App', 'Enabled', False) then Exit(False);
  finally
    Ini.Free();
  end;
  WF := Utf8ToWide(IniPath);
  DeleteFileW(WidePtr(WF));

  Reg := TRegistry.Create(KEY_READ);
  try
    Reg.RootKey := HKEY_CURRENT_USER;
    if not Reg.OpenKeyReadOnly('Environment') then Exit(False);
  finally
    Reg.Free();
  end;
  Result := True;
end;

var
  MainFrm: TAppWindow;
begin
  Application.Initialize();
  Application.Title := 'Directives & Desktop Demo';
  MainFrm := TAppWindow.Create(nil);
  Application.MainForm := MainFrm;
  if CmdLineHasArg('--test') then
  begin
    if not MainFrm.VerifyAll() then Halt(1);
    Application.MainForm := nil;
    MainFrm := nil;
    Application := nil;
    Screen := nil;
  end
  else
  begin
    MainFrm.Show();
    Application.Run();
  end;
end.
