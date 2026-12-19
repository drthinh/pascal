{$APPTYPE GUI}
{$R kpi_card_frame.frm}
{$R dashboard_main.frm}
{
  Example 27: Modular Multi-.frm Dashboard with Reusable TFrame + Zero-Coord Layouts
  Compiled by frm2pas v1.4.0:
   - kpi_card_frame.frm -> TKpiFrameBase (class of TFrame)
   - dashboard_main.frm -> TFormBase (class of TForm)
   - Embeds 2 independent TKpiFrameBase cards into TUiGridLayout + live Direct2D chart + TApplicationEvents + TTimer.
}
program DashboardFrmApp;

uses
  SysUtils,
  gui.win32,
  gui.classes,
  gui.graphics,
  gui.controls,
  gui.stdctrls,
  gui.extctrls,
  gui.forms,
  gui.d2d,
  ui.theme,
  ui.layout,
  ui.widgets,
  kpi_card_frame_ui,
  dashboard_main_ui;

type
  TMasterKpiFrame = class (TKpiFrameBase)
  public
    CountVal: Int32;
    BaseTitle: string;
    procedure OnFrameBoostClick(Sender: TObject); override;
  end;

  TDashboardForm = class (TFormBase)
  public
    FrameCpu: TMasterKpiFrame;
    FrameMem: TMasterKpiFrame;
    AppEv: TApplicationEvents;
    PulseTimer: TTimer;
    Samples: array[0..15] of Float32;
    TickNo: Int32;
    PaintHits: Int32;
    procedure InitDashboard;
    procedure ClearDashboardEvents;
    procedure OnThemeComboChange(Sender: TObject); override;
    procedure OnTelemetryPaint(Sender: TObject); override;
    procedure HandleThemeChanged(Sender: TObject);
    procedure HandlePulse(Sender: TObject);
    procedure HandleIdle(Sender: TObject; var Done: Boolean);
  end;

procedure TMasterKpiFrame.OnFrameBoostClick(Sender: TObject);
begin
  Inc(CountVal);
  KpiTile.ValueText := IntToStr(CountVal * 12) + '%';
  KpiTile.DeltaText := '+' + IntToStr(CountVal) + ' boosts';
end;

procedure TDashboardForm.InitDashboard;
var
  I: Int32;
begin
  Color := UiCurrentTheme().Background;
  CboTheme.ItemIndex := 0;

  FrameCpu := TMasterKpiFrame.Create(Self);
  FrameCpu.Parent := LeftKpiHost;
  FrameCpu.Align := alClient;
  FrameCpu.BaseTitle := 'Throughput Frame #1';
  FrameCpu.KpiTile.Title := FrameCpu.BaseTitle;
  FrameCpu.KpiTile.ValueText := '84%';
  FrameCpu.BtnBoost.Caption := 'Boost Throughput';

  FrameMem := TMasterKpiFrame.Create(Self);
  FrameMem.Parent := MidKpiHost;
  FrameMem.Align := alClient;
  FrameMem.BaseTitle := 'Cache Hit Frame #2';
  FrameMem.KpiTile.Title := FrameMem.BaseTitle;
  FrameMem.KpiTile.ValueText := '96%';
  FrameMem.BtnBoost.Caption := 'Boost Cache';

  for I := 0 to 15 do
    Samples[I] := 35.0 + Float32(((I * 19 + 7) mod 50));

  LogMemo.Text := 'Modular .frm Dashboard Ready' + #13#10 +
    '- 2x TFrame from kpi_card_frame.frm' + #13#10 +
    '- Zero-coordinate layout from dashboard_main.frm';

  AppEv := TApplicationEvents.Create(Self);
  AppEv.OnIdle := @Self.HandleIdle;

  PulseTimer := TTimer.Create(Self);
  PulseTimer.Interval := 600;
  PulseTimer.OnTimer := @Self.HandlePulse;
  PulseTimer.Enabled := False;

  UiThemeManager().Subscribe(@Self.HandleThemeChanged);
  Realign();
end;

procedure TDashboardForm.ClearDashboardEvents;
begin
  PulseTimer.Enabled := False;
  PulseTimer.OnTimer := nil;
  AppEv.OnIdle := nil;
  UiThemeManager().Unsubscribe(@Self.HandleThemeChanged);
  CboTheme.OnChange := nil;
  TelemetryBox.OnPaint := nil;
  FrameCpu.BtnBoost.OnClick := nil;
  FrameMem.BtnBoost.OnClick := nil;
end;

procedure TDashboardForm.OnThemeComboChange(Sender: TObject);
begin
  case CboTheme.ItemIndex of
    0: UiThemeManager().ApplyPreset(utOfficeColorful);
    1: UiThemeManager().ApplyPreset(utOfficeDarkGray);
    2: UiThemeManager().ApplyPreset(utOfficeBlack);
    3: UiThemeManager().ApplyPreset(utNord);
    4: UiThemeManager().ApplyPreset(utLight);
  end;
end;

procedure TDashboardForm.HandleThemeChanged(Sender: TObject);
begin
  Color := UiCurrentTheme().Background;
  Invalidate();
end;

procedure TDashboardForm.HandlePulse(Sender: TObject);
var
  I: Int32;
begin
  Inc(TickNo);
  for I := 0 to 14 do Samples[I] := Samples[I + 1];
  Samples[15] := 30.0 + Float32(((TickNo * 23 + 11) mod 60));
  TelemetryBox.Invalidate();
end;

procedure TDashboardForm.HandleIdle(Sender: TObject; var Done: Boolean);
begin
  Done := True;
end;

procedure TDashboardForm.OnTelemetryPaint(Sender: TObject);
var
  D: TD2DCanvas;
  Th: TUiTheme;
  W, H, PL, PT, PW, PH, X, Y: Float32;
  Pts: array[0..15] of TD2DPoint;
  I: Int32;
begin
  Inc(PaintHits);
  D := TelemetryBox.D2D;
  Th := UiCurrentTheme();
  W := Float32(TelemetryBox.ClientWidth);
  H := Float32(TelemetryBox.ClientHeight);
  D.Clear(ColorToD2D(UiResolveParentBg(TelemetryBox)));
  D.FillRoundRect(2, 2, W - 2, H - 2, 10, 10, ColorToD2D(Th.Surface));
  D.DrawRoundRect(2, 2, W - 2, H - 2, 10, 10, ColorToD2D(Th.Border), 1.0);
  D.DrawText('Live Direct2D Telemetry Sparkline', 16, 10, W - 16, 32, ColorToD2D(Th.TextPrimary));

  PL := 20; PT := 42; PW := W - 40; PH := H - 62;
  if (PW > 20) and (PH > 20) then
  begin
    for I := 0 to 15 do
    begin
      X := PL + (Float32(I) / 15.0) * PW;
      Y := PT + PH - (Samples[I] / 100.0) * PH;
      Pts[I] := D2DPt(X, Y);
    end;
    D.DrawPolyline(Pts, ColorToD2D(Th.Primary), 2.5, ddsSolid);
  end;
end;

procedure RunApp;
var
  F: TDashboardForm;
  IsTest: Boolean;
begin
  IsTest := CmdLineHasArg('--test');
  UiThemeManager().ApplyPreset(utOfficeColorful);
  F := TDashboardForm.Create(nil);
  try
    F.InitDashboard();
    if IsTest then
    begin
      F.Show();
      Application.ProcessMessages();
      F.FrameCpu.BtnBoost.Click();
      F.FrameMem.BtnBoost.Click();
      F.FrameMem.BtnBoost.Click();
      F.HandlePulse(nil);
      F.TelemetryBox.Refresh();
      if (F.FrameCpu.CountVal <> 1) or (F.FrameMem.CountVal <> 2) or (F.PaintHits <= 0) then
      begin
        WriteLn('FAIL: dashboard_frm_app self-test');
        Halt(1);
      end;
      F.Hide();
      F.ClearDashboardEvents();
      WriteLn('DASHBOARD_FRM_OK cpu=', F.FrameCpu.CountVal, ' mem=', F.FrameMem.CountVal, ' paints=', F.PaintHits);
    end
    else
    begin
      F.PulseTimer.Enabled := True;
      Application.MainForm := F;
      Application.Run();
      F.ClearDashboardEvents();
    end;
  finally
    F.Free();
    ReleaseUiThemeManager();
  end;
end;

begin
  Application.Initialize();
  Application.Title := 'Modular Multi-.frm Dashboard';
  RunApp();
end.
