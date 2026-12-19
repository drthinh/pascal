program multi_app;
{$APPTYPE GUI}
{$R main_form.frm}
{$R about_form.frm}
{$R app_meta.rc}
{$R extra_res.rc}

uses
  gui.win32,
  gui.classes,
  gui.controls,
  gui.stdctrls,
  gui.forms,
  main_form_ui,
  about_form_ui;

function LoadStringW(HInst: Pointer; UID: UInt32; Buf: Pointer; MaxChars: Int32): Int32;
  external 'user32' name 'LoadStringW';
function FindResourceW(HMod, Name, ResType: Pointer): Pointer;
  external 'kernel32' name 'FindResourceW';
function LoadResource(HMod, HResInfo: Pointer): Pointer;
  external 'kernel32' name 'LoadResource';
function LockResource(HResData: Pointer): Pointer;
  external 'kernel32' name 'LockResource';
function SizeofResource(HMod, HResInfo: Pointer): UInt32;
  external 'kernel32' name 'SizeofResource';

type
  PUInt16 = ^UInt16;
  PByte = ^Byte;

function ReadResString(AId: UInt32): string;
var
  Buf: array[0..255] of UInt16;
  N, I: Int;
  Ch: UInt16;
begin
  N := LoadStringW(GetModuleHandleW(nil), AId, @Buf[0], 256);
  Result := '';
  for I := 0 to N - 1 do
  begin
    Ch := Buf[I];
    if (Ch > 0) and (Ch < 128) then
      Result := Result + Chr(Byte(Ch))
    else if Ch <> 0 then
      Result := Result + '?';
  end;
end;

function ReadRcDataText(AId: Int): string;
var
  HMod, HRes, HData, Ptr: Pointer;
  Sz, I: Int;
  B: Byte;
begin
  Result := '';
  HMod := GetModuleHandleW(nil);
  HRes := FindResourceW(HMod, Pointer(AId), Pointer(10)); { 10 = RT_RCDATA }
  if HRes = nil then Exit;
  Sz := Int(SizeofResource(HMod, HRes));
  if Sz <= 0 then Exit;
  HData := LoadResource(HMod, HRes);
  if HData = nil then Exit;
  Ptr := LockResource(HData);
  if Ptr = nil then Exit;
  for I := 0 to Sz - 1 do
  begin
    B := PByte(Ptr + I)^;
    Result := Result + Chr(B);
  end;
end;

type
  TAboutDlg = class(TAboutFormBase)
  public
    ClosedByBtn: Boolean;
    procedure BtnCloseClick(Sender: TObject); override;
  end;

  TAppMain = class(TMainFormBase)
  public
    AboutDlg: TAboutDlg;
    procedure BtnAboutClick(Sender: TObject); override;
  end;

procedure TAboutDlg.BtnCloseClick(Sender: TObject);
begin
  ClosedByBtn := True;
  Hide();
end;

procedure TAppMain.BtnAboutClick(Sender: TObject);
begin
  if AboutDlg = nil then
    AboutDlg := TAboutDlg.Create(nil);
  AboutDlg.Show();
end;

var
  MainForm: TAppMain;
  S101, S201, RcText: string;
begin
  Application.Initialize();
  MainForm := TAppMain.Create(nil);
  Application.MainForm := MainForm;

  S101 := ReadResString(101);
  S201 := ReadResString(201);
  RcText := ReadRcDataText(301);
  MainForm.LblResInfo.Caption := S101 + ' | ' + S201 + ' | ' + RcText;

  if CmdLineHasArg('--test') then
  begin
    MainForm.Show();
    Application.ProcessMessages();

    if S101 <> 'AppMeta 101 OK' then Halt(20);
    if S201 <> 'Loaded from second .rc file' then Halt(21);
    if RcText <> 'Hello from embedded RCDATA 301!' then Halt(22);

    MainForm.BtnAbout.Click();
    Application.ProcessMessages();
    if MainForm.AboutDlg = nil then Halt(23);
    if MainForm.AboutDlg.LblAbout.Caption <> 'Day la Form thu 2 tu about_form.frm' then Halt(24);
    MainForm.AboutDlg.BtnClose.Click();
    if not MainForm.AboutDlg.ClosedByBtn then Halt(25);
    MainForm.AboutDlg := nil;
    Application.MainForm := nil;
    MainForm := nil;
    Application := nil;
    Screen := nil;
  end
  else
  begin
    MainForm.Show();
    Application.Run();
  end;
end.
