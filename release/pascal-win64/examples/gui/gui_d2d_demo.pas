{
  Direct2D + DirectWrite Demo (Opt-in Hardware/WARP Rendering via gui.d2d)
  Supports --test for automated verification.
}
program gui_d2d_demo;

{$APPTYPE GUI}

uses
  gui.win32,
  gui.classes,
  gui.graphics,
  gui.controls,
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
begin
  Inc(PaintCount);
  Box := TD2DPaintBox(Sender);
  Box.D2D.FillLinearGradientRect(0, 0, Box.ClientWidth, 84,
    D2DRGB(20, 56, 118), D2DRGB(42, 112, 188), True);
  Box.D2D.FillRoundRect(20, 100, 300, 190, 12, 12, D2DRGBA(242, 247, 255, 255));
  Box.D2D.DrawRoundRect(20, 100, 300, 190, 12, 12, D2DRGB(42, 112, 188), 2.0);
  Box.D2D.FillEllipse(390, 145, 52, 36, D2DRGBA(225, 78, 58, 225));
  Box.D2D.DrawEllipse(390, 145, 52, 36, D2DRGB(120, 24, 18), 2.0);
  Box.D2D.DrawLine(20, 210, Box.ClientWidth - 20, 210, D2DRGB(180, 192, 208), 1.5);
  Box.D2D.DrawText('Direct2D + DirectWrite (Pascal Windows x64 SDK)',
    22, 18, Box.ClientWidth - 22, 68, D2DRGB(255, 255, 255),
    'Segoe UI', 14.0, True, False, dtaLeft, dvaMiddle, False);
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
  PB: TD2DPaintBox;
  App: TDemoApp;
  Avail: Boolean;
begin
  Application.Initialize();
  F := TForm.Create(nil);
  App := TDemoApp.Create();
  try
    F.Caption := 'Pascal Win64 Direct2D Demo';
    F.Width := 520;
    F.Height := 300;
    PB := TD2DPaintBox.Create(F);
    PB.Parent := F;
    PB.Align := alClient;
    PB.OnPaint := @App.HandlePaint;
    Avail := PB.IsAvailable();
    F.Show();
    PB.Invalidate();
    Application.ProcessMessages();

    if IsTestMode() then
    begin
      F.Width := 560;
      F.Height := 340;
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