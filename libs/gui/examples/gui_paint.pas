{
  GUI Paint Example - Object Pascal OOP: TPaintBox + TCanvas + TTimer + TTrackBar + TColorDialog
}
program gui_paint;

uses
  gui.win32,
  gui.classes,
  gui.graphics,
  gui.controls,
  gui.stdctrls,
  gui.extctrls,
  gui.comctrls,
  gui.dialogs,
  gui.forms;

type
  TPaintForm = class(TForm)
  private
    FPaintBox: TPaintBox;
    FBottomPanel: TPanel;
    FProgress: TProgressBar;
    FBtnToggle: TButton;
    FBtnColor: TButton;
    FTrackSpeed: TTrackBar;
    FLblInfo: TLabel;
    FStatus: TStatusBar;
    FTimer: TTimer;
    FTick: Int32;
    FSpeed: Int32;
    FPaused: Boolean;
    FPaintCalls: Int32;
    FOrbColor: TColor;
    FPinX, FPinY: Int32;
    FHasPin: Boolean;
    procedure CanvasPaint(Sender: TObject);
    procedure CanvasMouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Int32);
    procedure AnimTimer(Sender: TObject);
    procedure ToggleClick(Sender: TObject);
    procedure ColorClick(Sender: TObject);
    procedure SpeedChange(Sender: TObject);
  public
    constructor Create(AOwner: TComponent); override;
  end;

constructor TPaintForm.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  Caption := 'GUI GUI — PaintBox & HiDPI Canvas';
  SetBounds(0, 0, 520, 360);
  Constraints.MinWidth := 420;
  Constraints.MinHeight := 280;
  Position := poScreenCenter;

  FOrbColor := RGB(64, 175, 255);
  FSpeed := 5;
  FPaused := False;

  FStatus := TStatusBar.Create(Self);
  FStatus.Parent := Self;
  FStatus.SimpleText := 'Nhấn chuột lên PaintBox để ghim điểm | ComCtl v' +
    IntToStrTiny(Application.ComCtlMajorVersion());

  FBottomPanel := TPanel.Create(Self);
  FBottomPanel.Parent := Self;
  FBottomPanel.Height := 72;
  FBottomPanel.Align := alBottom;

  FProgress := TProgressBar.Create(Self);
  FProgress.Parent := FBottomPanel;
  FProgress.SetBounds(12, 8, 480, 16);
  FProgress.Anchors := [akLeft, akTop, akRight];
  FProgress.Min := 0;
  FProgress.Max := 100;
  FProgress.Position := 25;

  FBtnToggle := TButton.Create(Self);
  FBtnToggle.Parent := FBottomPanel;
  FBtnToggle.SetBounds(12, 32, 96, 30);
  FBtnToggle.Caption := 'Tạm dừng';
  FBtnToggle.Default := True;
  FBtnToggle.OnClick := @Self.ToggleClick;

  FBtnColor := TButton.Create(Self);
  FBtnColor.Parent := FBottomPanel;
  FBtnColor.SetBounds(116, 32, 96, 30);
  FBtnColor.Caption := 'Chọn màu...';
  FBtnColor.OnClick := @Self.ColorClick;

  FTrackSpeed := TTrackBar.Create(Self);
  FTrackSpeed.Parent := FBottomPanel;
  FTrackSpeed.SetBounds(220, 32, 130, 30);
  FTrackSpeed.Min := 1;
  FTrackSpeed.Max := 15;
  FTrackSpeed.Position := FSpeed;
  FTrackSpeed.OnChange := @Self.SpeedChange;

  FLblInfo := TLabel.Create(Self);
  FLblInfo.Parent := FBottomPanel;
  FLblInfo.SetBounds(360, 38, 140, 20);
  FLblInfo.Anchors := [akLeft, akTop, akRight];
  FLblInfo.Caption := 'Tick: 0 | Tốc độ: 5';

  FPaintBox := TPaintBox.Create(Self);
  FPaintBox.Parent := Self;
  FPaintBox.Align := alClient;
  FPaintBox.Color := clBtnFace;
  FPaintBox.OnPaint := @Self.CanvasPaint;
  FPaintBox.OnMouseDown := @Self.CanvasMouseDown;

  FTimer := TTimer.Create(Self);
  FTimer.Interval := 33;
  FTimer.OnTimer := @Self.AnimTimer;
  FTimer.Enabled := True;
end;

procedure TPaintForm.CanvasPaint(Sender: TObject);
var
  C: TCanvas;
  W, H, CX, CY, OffX, BarW, I: Int32;
begin
  Inc(FPaintCalls);
  C := FPaintBox.Canvas;
  W := FPaintBox.ClientWidth;
  H := FPaintBox.ClientHeight;

  C.Brush.Color := RGB(20, 26, 40);
  C.Pen.Color := RGB(70, 95, 130);
  C.Pen.Width := 1;
  C.RoundRect(12, 12, W - 12, H - 12, 12, 12);

  C.Pen.Color := RGB(34, 44, 64);
  for I := 1 to 6 do
  begin
    C.MoveTo(18, 16 + I * 28);
    C.LineTo(W - 18, 16 + I * 28);
  end;

  BarW := W - 96;
  if BarW < 60 then BarW := 60;
  OffX := (FTick * FSpeed) mod BarW;
  CX := 44 + OffX;
  CY := H div 2;

  C.Brush.Color := FOrbColor;
  C.Pen.Color := RGB(220, 240, 255);
  C.Pen.Width := 2;
  C.Ellipse(CX - 22, CY - 22, CX + 22, CY + 22);

  if FHasPin then
  begin
    C.Brush.Color := RGB(255, 200, 60);
    C.Pen.Color := RGB(255, 240, 180);
    C.Pen.Width := 1;
    C.Ellipse(FPinX - 8, FPinY - 8, FPinX + 8, FPinY + 8);
  end;

  C.Brush.Color := RGB(36, 95, 165);
  C.Pen.Color := RGB(120, 195, 255);
  C.RoundRect(24, 24, 210, 52, 8, 8);
  C.Font.Name := 'Segoe UI';
  C.Font.Size := 9;
  C.Font.Bold := True;
  C.Font.Color := clWhite;
  C.TextRect(30, 24, 204, 52, 'HiDPI TCanvas Tick: ' + IntToStrTiny(FTick),
    DT_LEFT or DT_VCENTER or DT_SINGLELINE);
end;

procedure TPaintForm.CanvasMouseDown(Sender: TObject; Button: TMouseButton;
  Shift: TShiftState; X, Y: Int32);
begin
  FHasPin := True;
  FPinX := X;
  FPinY := Y;
  FStatus.SimpleText := 'Ghim tại (' + IntToStrTiny(X) + ', ' + IntToStrTiny(Y) + ')';
  FPaintBox.Invalidate();
end;

procedure TPaintForm.AnimTimer(Sender: TObject);
begin
  if FPaused then Exit;
  Inc(FTick);
  FProgress.Position := (FTick * 4) mod 101;
  FLblInfo.Caption := 'Tick: ' + IntToStrTiny(FTick) + ' | Tốc độ: ' + IntToStrTiny(FSpeed);
  FPaintBox.Invalidate();
end;

procedure TPaintForm.ToggleClick(Sender: TObject);
begin
  FPaused := not FPaused;
  if FPaused then
    FBtnToggle.Caption := 'Tiếp tục'
  else
    FBtnToggle.Caption := 'Tạm dừng';
end;

procedure TPaintForm.ColorClick(Sender: TObject);
var
  Dlg: TColorDialog;
begin
  Dlg := TColorDialog.Create(Self);
  try
    Dlg.Color := FOrbColor;
    if Dlg.Execute() then
    begin
      FOrbColor := Dlg.Color;
      FPaintBox.Invalidate();
    end;
  finally
    Dlg.Free();
  end;
end;

procedure TPaintForm.SpeedChange(Sender: TObject);
begin
  FSpeed := FTrackSpeed.Position;
  if FSpeed < 1 then FSpeed := 1;
  FStatus.SimpleText := 'Tốc độ: ' + IntToStrTiny(FSpeed);
end;

var
  MainForm: TPaintForm;

begin
  Application.Initialize();
  MainForm := TPaintForm.Create(nil);
  Application.MainForm := MainForm;

  if CmdLineHasArg('--test') then
  begin
    MainForm.Show();
    Application.ProcessMessages();
    MainForm.FPaintBox.Invalidate();
    MainForm.FPaintBox.Update();
    MainForm.FBtnToggle.Click();
    Application.ProcessMessages();
    if Application.ComCtlMajorVersion() < 6 then Halt(10);
    if MainForm.CurrentDpi < 96 then Halt(11);
    if (not MainForm.FPaused) or (MainForm.FPaintCalls < 1) then Halt(12);
    MainForm.FTimer.Enabled := False;
    MainForm.Close();
    Application.ProcessMessages();
    Halt(0);
  end;

  Application.Run();
end.
