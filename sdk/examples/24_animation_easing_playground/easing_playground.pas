{$APPTYPE GUI}
{
  Example 24: Interactive Animation & Easing Playground (libcoreui.a + Direct2D)
  Plots all 9 TEasingKind curves via TD2DPaintBox and animates TUiTween + TUiColorTween.
}
program EasingPlaygroundApp;

uses
  SysUtils,
  gui.win32,
  gui.classes,
  gui.graphics,
  gui.controls,
  gui.stdctrls,
  gui.comctrls,
  gui.forms,
  gui.d2d,
  ui.theme,
  ui.layout,
  ui.animate,
  ui.widgets;

type
  TEasingLabForm = class (TForm)
  public
    RootDock: TUiDockLayout;
    Header1: TUiSectionHeader;
    CtrlBar: TUiFlexLayout;
    CboEase: TComboBox;
    TrackDur: TTrackBar;
    BtnPlay: TButton;
    LblStatus: TLabel;
    MainGrid: TUiGridLayout;
    PlotBox: TD2DPaintBox;
    RaceBox: TD2DPaintBox;
    Tween: TUiTween;
    ColorTween: TUiColorTween;
    CurEase: TEasingKind;
    AnimT: Float32;
    AnimColor: TColor;
    PaintHits: Int32;

    procedure BuildUi;
    procedure ClearEvents;
    procedure SetEasingByIdx(AIdx: Int32);
    procedure HandleEaseChange(Sender: TObject);
    procedure HandlePlayClick(Sender: TObject);
    procedure HandleTweenStep(AValue: Float32; ADone: Boolean);
    procedure HandleColorStep(AColor: TColor; ADone: Boolean);
    procedure HandlePlotPaint(Sender: TObject);
    procedure HandleRacePaint(Sender: TObject);
  end;

const
  EASE_LABELS: array[0..8] of string = (
    'ekLinear', 'ekEaseInQuad', 'ekEaseOutQuad', 'ekEaseInOutQuad',
    'ekEaseOutCubic', 'ekEaseInOutCubic', 'ekEaseOutBack',
    'ekEaseOutExpo', 'ekEaseOutBounce'
  );

procedure TEasingLabForm.BuildUi;
var
  I: Int32;
begin
  Width := 940;
  Height := 620;
  Position := poScreenCenter;
  Caption := 'Animation & Easing Playground — 9 TEasingKind + TUiTween';

  Tween := TUiTween.Create(Self);
  Tween.StartVal := 0.0;
  Tween.EndVal := 1.0;
  Tween.DurationMs := 550;
  Tween.OnStep := @Self.HandleTweenStep;

  ColorTween := TUiColorTween.Create(Self);
  ColorTween.OnColorStep := @Self.HandleColorStep;

  CurEase := ekEaseOutBack;
  AnimT := 0.72;
  AnimColor := RGB(0, 120, 212);

  RootDock := TUiDockLayout.Create(Self);
  RootDock.Parent := Self;
  RootDock.Align := alClient;
  RootDock.SetPadding(12);
  RootDock.Gap := 10;

  Header1 := TUiSectionHeader.Create(Self);
  Header1.Parent := RootDock;
  Header1.Height := 46;
  Header1.Title := 'CoreUI Animation & Easing Curves';
  Header1.Subtitle := '9 easing math functions plotted on Direct2D + live TUiTween & TUiColorTween';
  RootDock.DockTop(Header1);

  CtrlBar := TUiFlexLayout.Create(Self);
  CtrlBar.Parent := RootDock;
  CtrlBar.Height := 36;
  CtrlBar.Gap := 10;

  CboEase := TComboBox.Create(Self);
  CboEase.Parent := CtrlBar;
  for I := 0 to 8 do CboEase.Items.Add(EASE_LABELS[I]);
  CboEase.ItemIndex := 6;
  CboEase.OnChange := @Self.HandleEaseChange;
  CtrlBar.AddFixed(CboEase, 180);

  TrackDur := TTrackBar.Create(Self);
  TrackDur.Parent := CtrlBar;
  TrackDur.Min := 150;
  TrackDur.Max := 1500;
  TrackDur.Position := 550;
  CtrlBar.AddFixed(TrackDur, 160);

  BtnPlay := TButton.Create(Self);
  BtnPlay.Parent := CtrlBar;
  BtnPlay.Caption := 'Play Tween';
  BtnPlay.OnClick := @Self.HandlePlayClick;
  CtrlBar.AddFixed(BtnPlay, 110);

  LblStatus := TLabel.Create(Self);
  LblStatus.Parent := CtrlBar;
  LblStatus.Caption := 'Easing: ekEaseOutBack';
  CtrlBar.AddFlex(LblStatus, 1.0);

  RootDock.DockTop(CtrlBar);

  MainGrid := TUiGridLayout.Create(Self);
  MainGrid.Parent := RootDock;
  MainGrid.Columns := 2;
  MainGrid.SetColumnSpecs([1.2, 1.0]);
  MainGrid.GapX := 12;

  PlotBox := TD2DPaintBox.Create(Self);
  PlotBox.Parent := MainGrid;
  PlotBox.OnPaint := @Self.HandlePlotPaint;
  MainGrid.PlaceCell(PlotBox, 0, 0);

  RaceBox := TD2DPaintBox.Create(Self);
  RaceBox.Parent := MainGrid;
  RaceBox.OnPaint := @Self.HandleRacePaint;
  MainGrid.PlaceCell(RaceBox, 1, 0);

  RootDock.DockCenter(MainGrid);
  Realign();
end;

procedure TEasingLabForm.ClearEvents;
begin
  Tween.OnStep := nil;
  ColorTween.OnColorStep := nil;
  CboEase.OnChange := nil;
  BtnPlay.OnClick := nil;
  PlotBox.OnPaint := nil;
  RaceBox.OnPaint := nil;
end;

procedure TEasingLabForm.SetEasingByIdx(AIdx: Int32);
begin
  case AIdx of
    0: CurEase := ekLinear;
    1: CurEase := ekEaseInQuad;
    2: CurEase := ekEaseOutQuad;
    3: CurEase := ekEaseInOutQuad;
    4: CurEase := ekEaseOutCubic;
    5: CurEase := ekEaseInOutCubic;
    6: CurEase := ekEaseOutBack;
    7: CurEase := ekEaseOutExpo;
    8: CurEase := ekEaseOutBounce;
  end;
  LblStatus.Caption := 'Easing: ' + EASE_LABELS[AIdx];
  PlotBox.Invalidate();
  RaceBox.Invalidate();
end;

procedure TEasingLabForm.HandleEaseChange(Sender: TObject);
begin
  if (CboEase.ItemIndex >= 0) and (CboEase.ItemIndex <= 8) then
    SetEasingByIdx(CboEase.ItemIndex);
end;

procedure TEasingLabForm.HandlePlayClick(Sender: TObject);
begin
  Tween.DurationMs := TrackDur.Position;
  Tween.Easing := CurEase;
  Tween.Start();
  ColorTween.Start(RGB(37, 99, 235), RGB(16, 185, 129), TrackDur.Position, CurEase);
end;

procedure TEasingLabForm.HandleTweenStep(AValue: Float32; ADone: Boolean);
begin
  AnimT := AValue;
  PlotBox.Invalidate();
  RaceBox.Invalidate();
end;

procedure TEasingLabForm.HandleColorStep(AColor: TColor; ADone: Boolean);
begin
  AnimColor := AColor;
  RaceBox.Invalidate();
end;

procedure TEasingLabForm.HandlePlotPaint(Sender: TObject);
var
  D: TD2DCanvas;
  Th: TUiTheme;
  W, H, PL, PT, PW, PH, T, V: Float32;
  Pts: array[0..40] of TD2DPoint;
  I: Int32;
begin
  Inc(PaintHits);
  D := PlotBox.D2D;
  Th := UiCurrentTheme();
  W := Float32(PlotBox.ClientWidth);
  H := Float32(PlotBox.ClientHeight);
  D.Clear(ColorToD2D(UiResolveParentBg(PlotBox)));
  D.FillRoundRect(2, 2, W - 2, H - 2, 10, 10, ColorToD2D(Th.Surface));
  D.DrawRoundRect(2, 2, W - 2, H - 2, 10, 10, ColorToD2D(Th.Border), 1.0);

  PL := 28; PT := 38; PW := W - 56; PH := H - 72;
  if (PW > 20) and (PH > 20) then
  begin
    D.DrawRect(PL, PT, PL + PW, PT + PH, ColorToD2D(Th.Border), 1.0);
    for I := 0 to 40 do
    begin
      T := Float32(I) / 40.0;
      V := UiEase(CurEase, T);
      Pts[I] := D2DPt(PL + T * PW, PT + PH - V * PH * 0.85 - PH * 0.05);
    end;
    D.DrawPolyline(Pts, ColorToD2D(Th.Primary), 2.5, ddsSolid);
    V := UiEase(CurEase, AnimT);
    D.FillEllipse(PL + AnimT * PW, PT + PH - V * PH * 0.85 - PH * 0.05, 6, 6, ColorToD2D(AnimColor));
  end;
  D.DrawText('Curve: f(t) in [0..1]', 16, 10, W - 16, 32, ColorToD2D(Th.TextPrimary));
end;

procedure TEasingLabForm.HandleRacePaint(Sender: TObject);
var
  D: TD2DCanvas;
  Th: TUiTheme;
  W, H, RowY, XPos: Float32;
  I: Int32;
  EK: TEasingKind;
begin
  Inc(PaintHits);
  D := RaceBox.D2D;
  Th := UiCurrentTheme();
  W := Float32(RaceBox.ClientWidth);
  H := Float32(RaceBox.ClientHeight);
  D.Clear(ColorToD2D(UiResolveParentBg(RaceBox)));
  D.FillRoundRect(2, 2, W - 2, H - 2, 10, 10, ColorToD2D(Th.Surface));
  D.DrawRoundRect(2, 2, W - 2, H - 2, 10, 10, ColorToD2D(Th.Border), 1.0);

  for I := 0 to 8 do
  begin
    RowY := 24.0 + Float32(I) * 42.0;
    if RowY + 26.0 > H then Break;
    case I of
      0: EK := ekLinear;
      1: EK := ekEaseInQuad;
      2: EK := ekEaseOutQuad;
      3: EK := ekEaseInOutQuad;
      4: EK := ekEaseOutCubic;
      5: EK := ekEaseInOutCubic;
      6: EK := ekEaseOutBack;
      7: EK := ekEaseOutExpo;
    else
      EK := ekEaseOutBounce;
    end;
    D.DrawText(EASE_LABELS[I], 14, RowY, 130, RowY + 18, ColorToD2D(Th.TextSecondary));
    D.FillRoundRect(136, RowY + 4, W - 24, RowY + 12, 4, 4, ColorToD2D(Th.SurfaceAlt));
    XPos := 142.0 + UiEase(EK, AnimT) * (W - 180.0);
    D.FillEllipse(XPos, RowY + 8, 7, 7, ColorToD2D(UiLerpColor(Th.Primary, AnimColor, AnimT)));
  end;
end;

procedure RunApp;
var
  F: TEasingLabForm;
  IsTest: Boolean;
begin
  IsTest := CmdLineHasArg('--test');
  UiThemeManager().ApplyPreset(utOfficeColorful);
  F := TEasingLabForm.Create(nil);
  try
    F.BuildUi();
    if IsTest then
    begin
      F.Show();
      Application.ProcessMessages();
      F.SetEasingByIdx(8);
      F.PlotBox.Refresh();
      F.RaceBox.Refresh();
      if F.PaintHits < 2 then
      begin
        WriteLn('FAIL: easing_playground paint hits');
        Halt(1);
      end;
      F.Hide();
      F.ClearEvents();
      WriteLn('EASING_PLAYGROUND_OK curves=9 hits=', F.PaintHits);
    end
    else
    begin
      Application.MainForm := F;
      Application.Run();
      F.ClearEvents();
    end;
  finally
    F.Free();
    ReleaseUiThemeManager();
  end;
end;

begin
  Application.Initialize();
  Application.Title := 'Easing Playground';
  RunApp();
end.
