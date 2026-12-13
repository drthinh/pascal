program flatui_dashboard;
{$APPTYPE GUI}

uses
  SysUtils,
  gui.win32,
  gui.classes,
  gui.graphics,
  gui.controls,
  gui.stdctrls,
  gui.extctrls,
  gui.d2d,
  gui.forms,
  ui.theme,
  ui.layout,
  ui.animate,
  flat.controls,
  flat.nav;

type
  TDashboardForm = class(TForm)
  private
    FNav: TFlatNavBar;
    FHeader: TPanel;
    FSearch: TFlatSearchBox;
    FSwDark: TFlatSwitch;
    FBtnNord: TFlatButton;
    FBtnAnimate: TFlatButton;
    FBtnToast: TFlatButton;
    FCards: TCardPanel;
    FGridOverview: TUiGridLayout;
    FRingCpu: TFlatRingProgress;
    FRingMem: TFlatRingProgress;
    FPbDeploy: TFlatProgressBar;
    FPbTween: TFlatProgressBar;
    FBdgStatus: TFlatBadge;
    FLblStatus: TLabel;
    FToast: TFlatToast;
    FTween: TUiTween;
    procedure HandleNavSelect(Sender: TObject; AIndex: Int32; const ATitle: string);
    procedure HandleDarkSwitch(Sender: TObject);
    procedure HandleNordClick(Sender: TObject);
    procedure HandleAnimateClick(Sender: TObject);
    procedure HandleToastClick(Sender: TObject);
    procedure HandleSearch(Sender: TObject);
    procedure HandleTweenStep(AValue: Float32; ADone: Boolean);
    procedure ApplyThemeRefresh;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    function RunSelfTest(): Boolean;
  end;

constructor TDashboardForm.Create(AOwner: TComponent);
var
  Page0, Page1, Page2: TPanel;
  C1, C2, C3, C4: TFlatCard;
  StackBtns: TUiStackLayout;
  BtnP, BtnS, BtnO, BtnG, BtnW, BtnD: TFlatButton;
  LblInfo: TLabel;
begin
  inherited Create(AOwner);
  Caption := 'Blaise FlatUI + CoreUI Dashboard';
  Width := 920;
  Height := 600;
  Position := poScreenCenter;

  UiThemeManager().ApplyPreset(utLight);

  FNav := TFlatNavBar.Create(Self);
  FNav.Parent := Self;
  FNav.Align := alLeft;
  FNav.Width := 196;
  FNav.HeaderTitle := 'CoreUI Studio';
  FNav.AddItem('Overview KPI');
  FNav.AddItem('Flat Components');
  FNav.AddItem('Theme & Layout');
  FNav.OnSelect := @Self.HandleNavSelect;

  FHeader := TPanel.Create(Self);
  FHeader.Parent := Self;
  FHeader.Align := alTop;
  FHeader.Height := 52;

  FSearch := TFlatSearchBox.Create(Self);
  FSearch.Parent := FHeader;
  FSearch.SetBounds(14, 10, 240, 32);
  FSearch.OnSearch := @Self.HandleSearch;

  FSwDark := TFlatSwitch.Create(Self);
  FSwDark.Parent := FHeader;
  FSwDark.SetBounds(270, 12, 130, 28);
  FSwDark.Caption := 'Dark Mode';
  FSwDark.OnChange := @Self.HandleDarkSwitch;

  FBtnNord := TFlatButton.Create(Self);
  FBtnNord.Parent := FHeader;
  FBtnNord.SetBounds(412, 10, 96, 32);
  FBtnNord.Variant := fvOutline;
  FBtnNord.Caption := 'Nord Polar';
  FBtnNord.OnClick := @Self.HandleNordClick;

  FBtnToast := TFlatButton.Create(Self);
  FBtnToast.Parent := FHeader;
  FBtnToast.SetBounds(520, 10, 112, 32);
  FBtnToast.Variant := fvSuccess;
  FBtnToast.Caption := 'Show Toast';
  FBtnToast.OnClick := @Self.HandleToastClick;

  FCards := TCardPanel.Create(Self);
  FCards.Parent := Self;
  FCards.Align := alClient;

  { Card 0: KPI Grid Overview }
  Page0 := FCards.AddCard('Overview');
  FGridOverview := TUiGridLayout.Create(Self);
  FGridOverview.Parent := Page0;
  FGridOverview.Align := alClient;
  FGridOverview.Columns := 2;
  FGridOverview.GapX := 16;
  FGridOverview.GapY := 16;
  FGridOverview.Padding := 16;

  C1 := TFlatCard.Create(Self);
  C1.Parent := FGridOverview;
  C1.Title := 'CPU & Worker Pool';
  C1.Subtitle := 'Direct2D Hardware Ring Gauge';
  C1.AccentColor := RGB(37, 99, 235);
  FRingCpu := TFlatRingProgress.Create(Self);
  FRingCpu.Parent := C1;
  FRingCpu.SetBounds(18, 62, 124, 124);
  FRingCpu.Position := 74.0;
  FRingCpu.SubLabel := 'CPU Load';

  FRingMem := TFlatRingProgress.Create(Self);
  FRingMem.Parent := C1;
  FRingMem.SetBounds(160, 62, 124, 124);
  FRingMem.Position := 48.0;
  FRingMem.AccentColor := RGB(22, 163, 74);
  FRingMem.SubLabel := 'Memory';

  C2 := TFlatCard.Create(Self);
  C2.Parent := FGridOverview;
  C2.Title := 'Pipeline & Tween Animation';
  C2.Subtitle := 'ui.animate EaseOutBack Demo';
  C2.AccentColor := RGB(22, 163, 74);
  FBdgStatus := TFlatBadge.Create(Self);
  FBdgStatus.Parent := C2;
  FBdgStatus.SetBounds(16, 66, 92, 24);
  FBdgStatus.Variant := fvSuccess;
  FBdgStatus.Caption := 'ONLINE';

  FPbDeploy := TFlatProgressBar.Create(Self);
  FPbDeploy.Parent := C2;
  FPbDeploy.SetBounds(16, 102, 260, 18);
  FPbDeploy.Position := 82;
  FPbDeploy.Variant := fvPrimary;

  FPbTween := TFlatProgressBar.Create(Self);
  FPbTween.Parent := C2;
  FPbTween.SetBounds(16, 132, 260, 18);
  FPbTween.Position := 20;
  FPbTween.Variant := fvWarning;

  FBtnAnimate := TFlatButton.Create(Self);
  FBtnAnimate.Parent := C2;
  FBtnAnimate.SetBounds(16, 162, 146, 32);
  FBtnAnimate.Caption := 'Animate Progress';
  FBtnAnimate.OnClick := @Self.HandleAnimateClick;

  C3 := TFlatCard.Create(Self);
  C3.Parent := FGridOverview;
  C3.Title := 'Theme Engine (ui.theme)';
  C3.Subtitle := 'Light / Dark / Nord / HighContrast';
  C3.AccentColor := RGB(217, 119, 6);
  FLblStatus := TLabel.Create(Self);
  FLblStatus.Parent := C3;
  FLblStatus.SetBounds(16, 68, 280, 44);
  FLblStatus.Caption := 'Current Theme: Light Modern';

  C4 := TFlatCard.Create(Self);
  C4.Parent := FGridOverview;
  C4.Title := 'Stack & Wrap Layouts';
  C4.Subtitle := 'Zero-boilerplate Win64 Native UI';
  C4.AccentColor := RGB(124, 58, 237);

  { Card 1: Flat Buttons Showcase }
  Page1 := FCards.AddCard('Components');
  StackBtns := TUiStackLayout.Create(Self);
  StackBtns.Parent := Page1;
  StackBtns.Align := alTop;
  StackBtns.Height := 64;
  StackBtns.Orientation := uoHorizontal;
  StackBtns.Gap := 12;
  StackBtns.SetPadding(16);
  StackBtns.StretchCrossAxis := False;

  BtnP := TFlatButton.Create(Self); BtnP.Parent := StackBtns; BtnP.Caption := 'Primary'; BtnP.Variant := fvPrimary;
  BtnS := TFlatButton.Create(Self); BtnS.Parent := StackBtns; BtnS.Caption := 'Secondary'; BtnS.Variant := fvSecondary;
  BtnO := TFlatButton.Create(Self); BtnO.Parent := StackBtns; BtnO.Caption := 'Outline'; BtnO.Variant := fvOutline;
  BtnG := TFlatButton.Create(Self); BtnG.Parent := StackBtns; BtnG.Caption := 'Ghost'; BtnG.Variant := fvGhost;
  BtnW := TFlatButton.Create(Self); BtnW.Parent := StackBtns; BtnW.Caption := 'Warning'; BtnW.Variant := fvWarning;
  BtnD := TFlatButton.Create(Self); BtnD.Parent := StackBtns; BtnD.Caption := 'Danger'; BtnD.Variant := fvDanger;

  { Card 2: Settings & Notes }
  Page2 := FCards.AddCard('Settings');
  LblInfo := TLabel.Create(Self);
  LblInfo.Parent := Page2;
  LblInfo.SetBounds(20, 20, 540, 60);
  LblInfo.Caption := 'Built with libcoreui.a + libflatui.a + libgui.a (source-free Win64 SDK).';

  FToast := TFlatToast.Create(Self);
  FToast.Parent := Self;
  FToast.SetBounds(560, 510, 320, 42);

  FTween := TUiTween.Create(Self);
  FTween.StartVal := 15.0;
  FTween.EndVal := 95.0;
  FTween.DurationMs := 420;
  FTween.Easing := ekEaseOutBack;
  FTween.OnStep := @Self.HandleTweenStep;

  ApplyThemeRefresh();
end;

destructor TDashboardForm.Destroy;
begin
  if FTween <> nil then
  begin
    FTween.Stop();
    FTween.OnStep := nil;
  end;
  if FNav <> nil then FNav.OnSelect := nil;
  if FSwDark <> nil then FSwDark.OnChange := nil;
  if FBtnNord <> nil then FBtnNord.OnClick := nil;
  if FBtnToast <> nil then FBtnToast.OnClick := nil;
  if FBtnAnimate <> nil then FBtnAnimate.OnClick := nil;
  if FSearch <> nil then FSearch.OnSearch := nil;
  inherited Destroy();
end;

procedure TDashboardForm.ApplyThemeRefresh;
var
  Th: TUiTheme;
begin
  Th := UiCurrentTheme();
  UiThemeManager().ApplyToTree(Self);
  FHeader.Color := Th.Surface;
  if FLblStatus <> nil then
    FLblStatus.Caption := 'Current Theme: ' + Th.Name;
  Invalidate();
end;

procedure TDashboardForm.HandleNavSelect(Sender: TObject; AIndex: Int32; const ATitle: string);
begin
  if FCards <> nil then FCards.ActiveCardIndex := AIndex;
  if FLblStatus <> nil then FLblStatus.Caption := 'Section: ' + ATitle + ' (' + UiCurrentTheme().Name + ')';
end;

procedure TDashboardForm.HandleDarkSwitch(Sender: TObject);
begin
  if FSwDark.Checked then UiThemeManager().ApplyPreset(utDark)
  else UiThemeManager().ApplyPreset(utLight);
  ApplyThemeRefresh();
end;

procedure TDashboardForm.HandleNordClick(Sender: TObject);
begin
  UiThemeManager().ApplyPreset(utNord);
  ApplyThemeRefresh();
  if FToast <> nil then FToast.ShowToast('Switched to Nord Polar theme', fvPrimary, 2000);
end;

procedure TDashboardForm.HandleAnimateClick(Sender: TObject);
begin
  if FTween <> nil then FTween.Start();
end;

procedure TDashboardForm.HandleTweenStep(AValue: Float32; ADone: Boolean);
var
  V: Int32;
begin
  V := Trunc(AValue + 0.5);
  if V < 0 then V := 0;
  if V > 100 then V := 100;
  if FPbTween <> nil then FPbTween.Position := V;
end;

procedure TDashboardForm.HandleToastClick(Sender: TObject);
begin
  if FToast <> nil then
    FToast.ShowToast('FlatToast notification works!', fvSuccess, 2500);
end;

procedure TDashboardForm.HandleSearch(Sender: TObject);
begin
  if (FToast <> nil) and (FSearch <> nil) then
    FToast.ShowToast('Search: "' + FSearch.Text + '"', fvPrimary, 1800);
end;

function TDashboardForm.RunSelfTest(): Boolean;
var
  Eased: Float32;
begin
  HandleNeeded();
  Realign();
  FNav.SelectedIndex := 1;
  if FCards.ActiveCardIndex <> 1 then Exit(False);
  FSwDark.Checked := True;
  if UiCurrentTheme().Kind <> utDark then Exit(False);
  HandleNordClick(nil);
  if UiCurrentTheme().Kind <> utNord then Exit(False);
  Eased := UiEase(ekEaseOutCubic, 0.5);
  if (Eased <= 0.5) or (Eased >= 1.0) then Exit(False);
  FNav.SelectedIndex := 0;
  HandleToastClick(nil);
  if not FToast.Visible then Exit(False);
  FToast.HideToast();
  Update();
  WriteLn('FLATUI_DASHBOARD_OK cards=', FCards.CardCount(), ' theme=', UiCurrentTheme().Name);
  Result := True;
end;

var
  MainForm: TDashboardForm;
  Ok: Boolean;
begin
  Application.Initialize();
  MainForm := TDashboardForm.Create(nil);
  Application.MainForm := MainForm;
  if CmdLineHasArg('--test') then
  begin
    Ok := MainForm.RunSelfTest();
    Application.MainForm := nil;
    MainForm := nil;
    Application := nil;
    Screen := nil;
    ReleaseUiThemeManager();
    if not Ok then Halt(1);
  end
  else
  begin
    Application.Run();
    Application.MainForm := nil;
    MainForm := nil;
    Application := nil;
    Screen := nil;
    ReleaseUiThemeManager();
  end;
end.
