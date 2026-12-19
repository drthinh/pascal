{
  GUI Hello Example - Idiomatic Object Pascal OOP Style
  Demonstrates TForm inheritance, TNotifyEvent (@Self.BtnClick), HiDPI TCanvas,
  TStatusBar, ComCtl32 v6 + PerMonitorV2 Manifest.
}
program gui_hello;

uses
  gui.win32,
  gui.classes,
  gui.graphics,
  gui.controls,
  gui.stdctrls,
  gui.extctrls,
  gui.comctrls,
  gui.forms;

type
  THelloForm = class(TForm)
  private
    FBanner: TPaintBox;
    FLblCount: TLabel;
    FBtnClick: TButton;
    FBtnQuit: TButton;
    FStatus: TStatusBar;
    FClicks: Int32;
    FPainted: Int32;
    procedure BannerPaint(Sender: TObject);
    procedure ClickBtnClick(Sender: TObject);
    procedure QuitBtnClick(Sender: TObject);
  public
    constructor Create(AOwner: TComponent); override;
  end;

constructor THelloForm.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  Caption := 'GUI GUI — Hello Win32 (ComCtl6 + HiDPI)';
  SetBounds(0, 0, 480, 260);
  Position := poScreenCenter;

  FBanner := TPaintBox.Create(Self);
  FBanner.Parent := Self;
  FBanner.SetBounds(16, 14, 432, 62);
  FBanner.Anchors := [akLeft, akTop, akRight];
  FBanner.OnPaint := @Self.BannerPaint;

  FLblCount := TLabel.Create(Self);
  FLblCount.Parent := Self;
  FLblCount.SetBounds(16, 92, 432, 22);
  FLblCount.Anchors := [akLeft, akTop, akRight];
  FLblCount.Caption := 'Số lần bấm nút: 0 (Kiểu class Object Pascal)';

  FBtnClick := TButton.Create(Self);
  FBtnClick.Parent := Self;
  FBtnClick.SetBounds(16, 130, 125, 32);
  FBtnClick.Caption := 'Bấm thử!';
  FBtnClick.Default := True;
  FBtnClick.OnClick := @Self.ClickBtnClick;

  FBtnQuit := TButton.Create(Self);
  FBtnQuit.Parent := Self;
  FBtnQuit.SetBounds(152, 130, 100, 32);
  FBtnQuit.Caption := 'Thoát';
  FBtnQuit.OnClick := @Self.QuitBtnClick;

  FStatus := TStatusBar.Create(Self);
  FStatus.Parent := Self;
  FStatus.SimpleText := 'ComCtl v' + IntToStrTiny(Application.ComCtlMajorVersion()) +
    ' | DPI: ' + IntToStrTiny(CurrentDpi);
end;

procedure THelloForm.BannerPaint(Sender: TObject);
var
  C: TCanvas;
begin
  Inc(FPainted);
  C := FBanner.Canvas;
  C.Brush.Color := RGB(242, 247, 255);
  C.Pen.Color := RGB(180, 205, 238);
  C.Pen.Width := 1;
  C.RoundRect(0, 0, FBanner.ClientWidth, FBanner.ClientHeight, 10, 10);

  C.Brush.Color := RGB(0, 103, 192);
  C.Pen.Color := RGB(0, 82, 160);
  C.Ellipse(14, 12, 48, 46);

  C.Font.Name := 'Segoe UI';
  C.Font.Size := 11;
  C.Font.Bold := True;
  C.Font.Color := RGB(20, 45, 85);
  C.TextRect(60, 12, FBanner.ClientWidth - 12, 48,
    'GUI Object Pascal OOP — ComCtl6 & HiDPI Ready',
    DT_LEFT or DT_VCENTER or DT_SINGLELINE);
end;

procedure THelloForm.ClickBtnClick(Sender: TObject);
begin
  Inc(FClicks);
  FLblCount.Caption := 'Số lần bấm nút: ' + IntToStrTiny(FClicks) +
    ' (Kiểu class Object Pascal)';
  FStatus.SimpleText := 'Đã bấm ' + IntToStrTiny(FClicks) + ' lần | ComCtl v' +
    IntToStrTiny(Application.ComCtlMajorVersion());
end;

procedure THelloForm.QuitBtnClick(Sender: TObject);
begin
  Close();
end;

var
  MainForm: THelloForm;

begin
  Application.Initialize();
  MainForm := THelloForm.Create(nil);
  Application.MainForm := MainForm;

  if CmdLineHasArg('--test') then
  begin
    MainForm.Show();
    Application.ProcessMessages();
    MainForm.FBanner.Invalidate();
    MainForm.FBanner.Update();
    MainForm.FBtnClick.Click();
    Application.ProcessMessages();
    if Application.ComCtlMajorVersion() < 6 then Halt(10);
    if MainForm.CurrentDpi < 96 then Halt(11);
    if (MainForm.FClicks <> 1) or (MainForm.FPainted < 1) then Halt(12);
    MainForm.Close();
    Application.ProcessMessages();
    Halt(0);
  end;

  Application.Run();
end.
