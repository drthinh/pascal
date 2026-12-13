{
  Direct2D + DirectWrite + DarkMode + TStackPanel Demo (gui.d2d + gui.forms + gui.extctrls)
  Supports --test for automated verification.
}
program gui_d2d_demo;

{$APPTYPE GUI}

uses
  gui.win32,
  gui.classes,
  gui.graphics,
  gui.controls,
  gui.stdctrls,
  gui.extctrls,
  gui.forms,
  gui.d2d;

type
  TDemoApp = class
  public
    PaintCount: Int32;
    procedure HandlePaint(Sender: TObject);
  end;

procedure TDemoApp.HandlePaint(Sender: TObject);
var
  Box: TD2DPaintBox;
  W, H: Float32;
  Poly: array of TD2DPoint;
  Area: array of TD2DPoint;
  I: Int32;
begin
  Inc(PaintCount);
  Box := TD2DPaintBox(Sender);
  W := Box.ClientWidth;
  H := Box.ClientHeight;
  if W < 200 then W := 200;
  if H < 140 then H := 140;

  Box.D2D.FillLinearGradientRect(0, 0, W, 68,
    D2DRGB(20, 44, 88), D2DRGB(36, 92, 162), True);
  Box.D2D.DrawText('Direct2D + DirectWrite (DarkMode & TStackPanel)',
    18, 12, W - 18, 56, D2DRGB(255, 255, 255),
    'Segoe UI', 13.0, True, False, dtaLeft, dvaMiddle, False);

  { Dashed reference grid clipped inside chart box }
  Box.D2D.FillRoundRect(16, 82, W - 16, H - 16, 10, 10, D2DRGB(28, 32, 42));
  Box.D2D.DrawRoundRect(16, 82, W - 16, H - 16, 10, 10, D2DRGB(62, 74, 96), 1.5);
  Box.D2D.PushClip(20, 86, W - 20, H - 20);
  try
    for I := 1 to 3 do
      Box.D2D.DrawLine(20, 86 + I * ((H - 106) / 4.0), W - 20, 86 + I * ((H - 106) / 4.0),
        D2DRGBA(140, 155, 180, 90), 1.0, ddsDash);

    SetLength(Poly, 6);
    SetLength(Area, 8);
    for I := 0 to 5 do
    begin
      Poly[I].X := 28 + I * ((W - 56) / 5.0);
      case I of
        0: Poly[I].Y := H - 48;
        1: Poly[I].Y := H - 88;
        2: Poly[I].Y := H - 64;
        3: Poly[I].Y := H - 118;
        4: Poly[I].Y := H - 92;
      else
        Poly[I].Y := H - 130;
      end;
      Area[I] := Poly[I];
    end;
    Area[6] := D2DPt(Poly[5].X, H - 24);
    Area[7] := D2DPt(Poly[0].X, H - 24);

    Box.D2D.FillPolygon(Area, D2DRGBA(56, 152, 236, 70));
    Box.D2D.DrawPolyline(Poly, D2DRGB(92, 188, 255), 2.5, ddsSolid);
    for I := 0 to 5 do
      Box.D2D.FillEllipse(Poly[I].X, Poly[I].Y, 4.0, 4.0, D2DRGB(255, 255, 255));
  finally
    Box.D2D.PopClip();
  end;
end;

function IsTestMode(): Boolean;
var
  I: Int32;
begin
  Result := False;
  for I := 1 to ParamCount() do
    if ParamStr(I) = '--test' then
      Exit(True);
end;

var
  F: TForm;
  TopBar: TStackPanel;
  Lbl: TLabel;
  PB: TD2DPaintBox;
  App: TDemoApp;
  Avail: Boolean;
begin
  Application.Initialize();
  F := TForm.Create(nil);
  App := TDemoApp.Create();
  try
    F.Caption := 'Pascal Win64 Direct2D + DarkMode Demo';
    F.Width := 560;
    F.Height := 340;
    F.Color := RGB(24, 27, 34);
    F.DarkMode := True;

    TopBar := TStackPanel.Create(F);
    TopBar.Parent := F;
    TopBar.Align := alTop;
    TopBar.Height := 36;
    TopBar.Color := RGB(32, 36, 46);
    TopBar.Orientation := soHorizontal;
    TopBar.PadLeft := 12;
    TopBar.PadTop := 8;
    TopBar.PadRight := 12;
    TopBar.PadBottom := 6;

    Lbl := TLabel.Create(F);
    Lbl.Parent := TopBar;
    Lbl.Width := 380;
    Lbl.Caption := 'Win11 DarkMode + TStackPanel + Direct2D Canvas';
    Lbl.Font.Color := clWhite;

    PB := TD2DPaintBox.Create(F);
    PB.Parent := F;
    PB.Align := alClient;
    PB.Color := RGB(20, 23, 30);
    PB.OnPaint := @App.HandlePaint;
    Avail := PB.IsAvailable();
    F.Show();
    PB.Invalidate();
    Application.ProcessMessages();

    if IsTestMode() then
    begin
      F.Width := 620;
      F.Height := 380;
      PB.Invalidate();
      Application.ProcessMessages();
      if (not Avail) or (App.PaintCount < 1) then
        Halt(2);
      WriteLn('GUI_D2D_DEMO_OK paints=', App.PaintCount);
    end
    else
      Application.Run();
  finally
    F.Free();
    App.Free();
  end;
end.
