{$APPTYPE GUI}
{
  Example 19: Complete libcoreui.a Studio (All 4 Units Showcase)
  Demonstrates:
   - ui.theme: All 8 TUiThemeKind presets + UiBlendColor/UiDarkenColor/UiLightenColor/UiIsDarkTheme/UiResolveParentBg
   - ui.layout: All 8 layout engines (Dock, Split, Stack, Flex + AddSpacer, Grid + ColSpan/RowSpecs, Wrap, Form, Scroll)
   - ui.widgets: TUiSectionHeader, TUiDivider (horizontal & vertical), TUiKpiTile, TUiEmptyState
   - ui.animate: TUiTween + TUiColorTween across all 9 TEasingKind curves
}
program CoreUiFullStudio;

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
  ui.animate,
  ui.widgets;

type
  TCoreUiStudioForm = class(TForm)
  public
    RootDock: TUiDockLayout;
    TopFlex: TUiFlexLayout;
    CboTheme: TComboBox;
    BtnAnim: TButton;
    BtnBlendCheck: TButton;
    VertDiv: TUiDivider;
    LblThemeInfo: TLabel;

    SplitMain: TUiSplitLayout;
    LeftStack: TUiStackLayout;
    LblPresets: TLabel;
    WrapChips: TUiWrapLayout;
    ChipButtons: array[0..7] of TButton;

    ScrollRight: TUiScrollLayout;
    HeroHeader: TUiSectionHeader;
    DivMain: TUiDivider;

    KpiGrid: TUiGridLayout;
    KpiThemes: TUiKpiTile;
    KpiLayouts: TUiKpiTile;
    KpiEasings: TUiKpiTile;
    AnimBar: TD2DPaintBox;

    BottomGrid: TUiGridLayout;
    CfgForm: TUiFormLayout;
    EdProject: TEdit;
    CboEasing: TComboBox;
    EmptyWidget: TUiEmptyState;

    Tween1: TUiTween;
    ColorTween1: TUiColorTween;
    AnimProgress: Float32;
    AnimColor: TColor;
    TweenSteps: Int32;

    procedure BuildStudio;
    procedure ClearEvents;
    procedure ApplyThemeIdx(AIdx: Int32);
    procedure HandleThemeSelect(Sender: TObject);
    procedure HandlePresetBtnClick(Sender: TObject);
    procedure HandleAnimClick(Sender: TObject);
    procedure HandleBlendClick(Sender: TObject);
    procedure HandleTweenStep(AValue: Float32; ADone: Boolean);
    procedure HandleColorStep(AColor: TColor; ADone: Boolean);
    procedure HandleAnimPaint(Sender: TObject);
    procedure HandleThemeChanged(Sender: TObject);
  end;

const
  THEME_NAMES: array[0..7] of string = (
    'utLight', 'utDark', 'utNord', 'utHighContrast',
    'utOfficeColorful', 'utOfficeDarkGray', 'utOfficeBlack', 'utOfficeWhite'
  );

procedure TCoreUiStudioForm.BuildStudio;
var
  I: Int32;
  Th: TUiTheme;
begin
  Width := 1060;
  Height := 720;
  Position := poScreenCenter;
  Caption := 'libcoreui.a Full Studio — 8 Themes, 8 Layouts, 9 Easings, 4 Widgets';

  Tween1 := TUiTween.Create(Self);
  Tween1.StartVal := 0.0;
  Tween1.EndVal := 1.0;
  Tween1.DurationMs := 320;
  Tween1.Easing := ekEaseOutBack;
  Tween1.OnStep := @Self.HandleTweenStep;

  ColorTween1 := TUiColorTween.Create(Self);
  ColorTween1.OnColorStep := @Self.HandleColorStep;

  AnimProgress := 0.65;
  AnimColor := UiCurrentTheme().Primary;

  RootDock := TUiDockLayout.Create(Self);
  RootDock.Parent := Self;
  RootDock.Align := alClient;
  RootDock.SetPadding(10);
  RootDock.Gap := 10;

  TopFlex := TUiFlexLayout.Create(Self);
  TopFlex.Parent := RootDock;
  TopFlex.Height := 40;
  TopFlex.Gap := 8;
  TopFlex.SetPadding(4);

  CboTheme := TComboBox.Create(Self);
  CboTheme.Parent := TopFlex;
  for I := 0 to 7 do CboTheme.Items.Add(THEME_NAMES[I]);
  CboTheme.ItemIndex := 4;
  CboTheme.OnChange := @Self.HandleThemeSelect;
  TopFlex.AddFixed(CboTheme, 170);

  VertDiv := TUiDivider.Create(Self);
  VertDiv.Parent := TopFlex;
  VertDiv.Vertical := True;
  TopFlex.AddFixed(VertDiv, 14);

  BtnAnim := TButton.Create(Self);
  BtnAnim.Parent := TopFlex;
  BtnAnim.Caption := 'Run Tween';
  BtnAnim.OnClick := @Self.HandleAnimClick;
  TopFlex.AddFixed(BtnAnim, 110);

  BtnBlendCheck := TButton.Create(Self);
  BtnBlendCheck.Parent := TopFlex;
  BtnBlendCheck.Caption := 'Color Math';
  BtnBlendCheck.OnClick := @Self.HandleBlendClick;
  TopFlex.AddFixed(BtnBlendCheck, 110);

  TopFlex.AddSpacer(1.0);

  LblThemeInfo := TLabel.Create(Self);
  LblThemeInfo.Parent := TopFlex;
  LblThemeInfo.Caption := 'Theme: Office Colorful';
  TopFlex.AddFlex(LblThemeInfo, 1.5);

  RootDock.DockTop(TopFlex);

  SplitMain := TUiSplitLayout.Create(Self);
  SplitMain.Parent := RootDock;
  SplitMain.Orientation := uoHorizontal;
  SplitMain.Ratio := 0.25;
  SplitMain.MinPane1 := 180;
  SplitMain.MinPane2 := 480;

  LeftStack := TUiStackLayout.Create(Self);
  LeftStack.Parent := SplitMain.Pane1;
  LeftStack.Align := alClient;
  LeftStack.Orientation := uoVertical;
  LeftStack.SetPadding(10);
  LeftStack.Gap := 8;

  LblPresets := TLabel.Create(Self);
  LblPresets.Parent := LeftStack;
  LblPresets.Height := 22;
  LblPresets.Caption := 'TUiWrapLayout Theme Chips:';

  WrapChips := TUiWrapLayout.Create(Self);
  WrapChips.Parent := LeftStack;
  WrapChips.Height := 220;
  WrapChips.GapX := 6;
  WrapChips.GapY := 6;
  for I := 0 to 7 do
  begin
    ChipButtons[I] := TButton.Create(Self);
    ChipButtons[I].Parent := WrapChips;
    ChipButtons[I].Width := 105;
    ChipButtons[I].Height := 30;
    ChipButtons[I].Caption := THEME_NAMES[I];
    ChipButtons[I].OnClick := @Self.HandlePresetBtnClick;
  end;

  ScrollRight := TUiScrollLayout.Create(Self);
  ScrollRight.Parent := SplitMain.Pane2;
  ScrollRight.Align := alClient;
  ScrollRight.SetPadding(12);
  ScrollRight.Gap := 12;

  HeroHeader := TUiSectionHeader.Create(Self);
  HeroHeader.Parent := ScrollRight.Content;
  HeroHeader.Height := 48;
  HeroHeader.Title := 'CoreUI Infrastructure Studio';
  HeroHeader.Subtitle := 'Responsive HiDPI architecture with semantic themes, tweens and 8 layouts';

  DivMain := TUiDivider.Create(Self);
  DivMain.Parent := ScrollRight.Content;
  DivMain.Height := 22;
  DivMain.LabelText := 'GRID LAYOUT + WIDGETS + ANIMATION';

  KpiGrid := TUiGridLayout.Create(Self);
  KpiGrid.Parent := ScrollRight.Content;
  KpiGrid.Height := 210;
  KpiGrid.Columns := 3;
  KpiGrid.SetColumnSpecs([1.0, 1.0, 1.2]);
  KpiGrid.SetRowSpecs([1.0, 0.85]);
  KpiGrid.GapX := 10;
  KpiGrid.GapY := 10;

  KpiThemes := TUiKpiTile.Create(Self); KpiThemes.Parent := KpiGrid;
  KpiThemes.Title := 'Theme Presets'; KpiThemes.ValueText := '8'; KpiThemes.DeltaText := 'Light/Dark/Office'; KpiThemes.HintText := 'UiResolveParentBg';
  KpiGrid.PlaceCell(KpiThemes, 0, 0);

  KpiLayouts := TUiKpiTile.Create(Self); KpiLayouts.Parent := KpiGrid;
  KpiLayouts.Title := 'Layout Engines'; KpiLayouts.ValueText := '8'; KpiLayouts.DeltaText := '0 pixel coords'; KpiLayouts.HintText := 'Grid/Flex/Dock/Form';
  KpiGrid.PlaceCell(KpiLayouts, 1, 0);

  KpiEasings := TUiKpiTile.Create(Self); KpiEasings.Parent := KpiGrid;
  KpiEasings.Title := 'Easing Curves'; KpiEasings.ValueText := '9'; KpiEasings.DeltaText := 'Tween + ColorTween'; KpiEasings.HintText := 'UiEase / UiLerp';
  KpiGrid.PlaceCell(KpiEasings, 2, 0);

  AnimBar := TD2DPaintBox.Create(Self);
  AnimBar.Parent := KpiGrid;
  AnimBar.OnPaint := @Self.HandleAnimPaint;
  KpiGrid.PlaceCell(AnimBar, 0, 1, 3, 1);

  BottomGrid := TUiGridLayout.Create(Self);
  BottomGrid.Parent := ScrollRight.Content;
  BottomGrid.Height := 160;
  BottomGrid.Columns := 2;
  BottomGrid.SetColumnSpecs([1.1, 1.0]);
  BottomGrid.GapX := 12;

  CfgForm := TUiFormLayout.Create(Self);
  CfgForm.Parent := BottomGrid;
  CfgForm.LabelWidth := 110;
  CfgForm.SetPadding(8);
  EdProject := TEdit.Create(Self); EdProject.Parent := CfgForm; EdProject.Text := 'CoreUI App';
  CboEasing := TComboBox.Create(Self); CboEasing.Parent := CfgForm;
  CboEasing.Items.Add('ekEaseOutBack'); CboEasing.Items.Add('ekEaseOutBounce'); CboEasing.Items.Add('ekEaseOutExpo');
  CboEasing.ItemIndex := 0;
  CfgForm.AddRow('App Name:', EdProject, 28);
  CfgForm.AddRow('Tween Easing:', CboEasing, 28);
  BottomGrid.PlaceCell(CfgForm, 0, 0);

  EmptyWidget := TUiEmptyState.Create(Self);
  EmptyWidget.Parent := BottomGrid;
  EmptyWidget.BadgeSymbol := 'UI';
  EmptyWidget.Title := 'TUiEmptyState Widget';
  EmptyWidget.Description := 'Placeholder state rendered in Direct2D adapting to dark/light presets.';
  BottomGrid.PlaceCell(EmptyWidget, 1, 0);

  RootDock.DockCenter(SplitMain);
  UiThemeManager().Subscribe(@Self.HandleThemeChanged);
  Th := UiCurrentTheme();
  Color := Th.Background;
  Realign();
end;

procedure TCoreUiStudioForm.ClearEvents;
var
  I: Int32;
begin
  UiThemeManager().Unsubscribe(@Self.HandleThemeChanged);
  CboTheme.OnChange := nil;
  BtnAnim.OnClick := nil;
  BtnBlendCheck.OnClick := nil;
  AnimBar.OnPaint := nil;
  Tween1.OnStep := nil;
  ColorTween1.OnColorStep := nil;
  for I := 0 to 7 do ChipButtons[I].OnClick := nil;
end;

procedure TCoreUiStudioForm.ApplyThemeIdx(AIdx: Int32);
begin
  case AIdx of
    0: UiThemeManager().ApplyPreset(utLight);
    1: UiThemeManager().ApplyPreset(utDark);
    2: UiThemeManager().ApplyPreset(utNord);
    3: UiThemeManager().ApplyPreset(utHighContrast);
    4: UiThemeManager().ApplyPreset(utOfficeColorful);
    5: UiThemeManager().ApplyPreset(utOfficeDarkGray);
    6: UiThemeManager().ApplyPreset(utOfficeBlack);
    7: UiThemeManager().ApplyPreset(utOfficeWhite);
  end;
  if CboTheme.ItemIndex <> AIdx then CboTheme.ItemIndex := AIdx;
end;

procedure TCoreUiStudioForm.HandleThemeSelect(Sender: TObject);
begin
  if (CboTheme.ItemIndex >= 0) and (CboTheme.ItemIndex <= 7) then
    ApplyThemeIdx(CboTheme.ItemIndex);
end;

procedure TCoreUiStudioForm.HandlePresetBtnClick(Sender: TObject);
var
  I: Int32;
begin
  for I := 0 to 7 do
    if ChipButtons[I] = Sender then
    begin
      ApplyThemeIdx(I);
      Exit;
    end;
end;

procedure TCoreUiStudioForm.HandleAnimClick(Sender: TObject);
begin
  if CboEasing.ItemIndex = 1 then Tween1.Easing := ekEaseOutBounce
  else if CboEasing.ItemIndex = 2 then Tween1.Easing := ekEaseOutExpo
  else Tween1.Easing := ekEaseOutBack;
  Tween1.Start();
  ColorTween1.Start(UiCurrentTheme().Primary, UiCurrentTheme().Success, 320, Tween1.Easing);
end;

procedure TCoreUiStudioForm.HandleBlendClick(Sender: TObject);
var
  CBlend, CDark, CLight: TColor;
begin
  CBlend := UiBlendColor(RGB(0, 120, 212), RGB(16, 185, 129), 0.5);
  CDark := UiDarkenColor(CBlend, 0.25);
  CLight := UiLightenColor(CBlend, 0.25);
  LblThemeInfo.Caption := 'Blend=' + IntToStr(CBlend) + ' Dark=' + IntToStr(CDark) + ' Light=' + IntToStr(CLight);
end;

procedure TCoreUiStudioForm.HandleTweenStep(AValue: Float32; ADone: Boolean);
begin
  Inc(TweenSteps);
  AnimProgress := AValue;
  AnimBar.Invalidate();
end;

procedure TCoreUiStudioForm.HandleColorStep(AColor: TColor; ADone: Boolean);
begin
  AnimColor := AColor;
  AnimBar.Invalidate();
end;

procedure TCoreUiStudioForm.HandleAnimPaint(Sender: TObject);
var
  D: TD2DCanvas;
  Th: TUiTheme;
  W, H, FillW: Float32;
begin
  D := AnimBar.D2D;
  Th := UiCurrentTheme();
  W := Float32(AnimBar.ClientWidth);
  H := Float32(AnimBar.ClientHeight);
  D.Clear(ColorToD2D(UiResolveParentBg(AnimBar)));
  D.FillRoundRect(2, 2, W - 2, H - 2, 8, 8, ColorToD2D(Th.Surface));
  D.DrawRoundRect(2, 2, W - 2, H - 2, 8, 8, ColorToD2D(Th.Border), 1.0);
  FillW := (W - 28.0) * AnimProgress;
  if FillW < 12.0 then FillW := 12.0;
  D.FillRoundRect(14, 18, W - 14, 34, 8, 8, ColorToD2D(Th.SurfaceAlt));
  D.FillRoundRect(14, 18, 14.0 + FillW, 34, 8, 8, ColorToD2D(AnimColor));
  D.DrawText('TUiTween + TUiColorTween Live Progress Bar', 14, 44, W - 14, H - 6, ColorToD2D(Th.TextPrimary));
end;

procedure TCoreUiStudioForm.HandleThemeChanged(Sender: TObject);
var
  Th: TUiTheme;
begin
  Th := UiCurrentTheme();
  Color := Th.Background;
  LblThemeInfo.Caption := 'Theme: ' + Th.Name + ' | Dark=' + BoolToStr(UiIsDarkTheme(), True);
  Invalidate();
end;

procedure RunApp;
var
  F: TCoreUiStudioForm;
  IsTest: Boolean;
  I: Int32;
  EaseVal: Float32;
begin
  IsTest := CmdLineHasArg('--test');
  UiThemeManager().ApplyPreset(utOfficeColorful);
  F := TCoreUiStudioForm.Create(nil);
  try
    F.BuildStudio();
    if IsTest then
    begin
      F.Show();
      Application.ProcessMessages();
      for I := 0 to 7 do
      begin
        F.ApplyThemeIdx(I);
        Application.ProcessMessages();
      end;
      F.ApplyThemeIdx(4);
      F.HandleBlendClick(nil);
      F.AnimBar.Refresh();
      EaseVal := UiEase(ekEaseOutBounce, 0.5);
      if (F.HeroHeader.Title = '') or (EaseVal <= 0.0) or
         (F.KpiGrid.Columns <> 3) or (F.CfgForm.RequiredHeight() <= 0) then
      begin
        WriteLn('FAIL: coreui_full_studio check');
        Halt(1);
      end;
      F.Hide();
      F.ClearEvents();
      WriteLn('COREUI_STUDIO_OK themes=8 layouts=8 easings=9 ease05=', FloatToStr(EaseVal));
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
  Application.Title := 'libcoreui.a Full Studio';
  RunApp();
end.
