{$APPTYPE GUI}
{
  Example 12: Office 2019 Direct2D Studio & Resolution-Independent Layout Showcase
  Uses: libgui, libcoreui (TUiDockLayout, TUiSplitLayout, TUiFlexLayout, TUiGridLayout,
        TUiFormLayout, TUiKpiTile, TUiSectionHeader, TUiTheme),
        libflatui (TFlatRibbon, TFlatNavBar, TFlatBreadcrumb, TFlatStepper,
        TFlatSlider, TFlatExpander, TFlatCard, TFlatButton, TFlatSwitch, TFlatStatusStrip, TFlatToast)
}
program FlatUiDashboardDemo;

uses
  SysUtils,
  gui.win32,
  gui.classes,
  gui.graphics,
  gui.controls,
  gui.stdctrls,
  gui.extctrls,
  gui.forms,
  ui.theme,
  ui.layout,
  ui.animate,
  ui.widgets,
  flat.controls,
  flat.nav,
  flat.ribbon;

const
  CMD_NEW       = 101;
  CMD_SAVE      = 102;
  CMD_EXPORT    = 103;
  CMD_BOLD      = 104;
  CMD_ITALIC    = 105;
  CMD_UNDERLINE = 106;
  CMD_TH_COLOR  = 201;
  CMD_TH_DGRAY  = 202;
  CMD_TH_BLACK  = 203;
  CMD_TH_WHITE  = 204;

type
  TOfficeStudioForm = class(TForm)
  public
    RootDock: TUiDockLayout;
    Ribbon: TFlatRibbon;
    StatusStrip: TFlatStatusStrip;
    SplitMain: TUiSplitLayout;
    NavBar: TFlatNavBar;
    ContentDock: TUiDockLayout;
    TopBarFlex: TUiFlexLayout;
    Breadcrumb: TFlatBreadcrumb;
    SearchBox: TFlatSearchBox;
    MainScroll: TUiScrollLayout;
    HeaderSec: TUiSectionHeader;
    KpiGrid: TUiGridLayout;
    KpiUsers: TUiKpiTile;
    KpiLatency: TUiKpiTile;
    KpiThroughput: TUiKpiTile;
    KpiHealth: TUiKpiTile;
    CardsSplit: TUiGridLayout;
    ControlsCard: TFlatCard;
    ControlsForm: TUiFormLayout;
    SliderScale: TFlatSlider;
    SwitchSync: TFlatSwitch;
    EditProject: TEdit;
    WorkflowCard: TFlatCard;
    WorkflowStack: TUiStackLayout;
    Stepper: TFlatStepper;
    StepBtnsFlex: TUiFlexLayout;
    BtnPrevStep: TFlatButton;
    BtnNextStep: TFlatButton;
    BtnNotify: TFlatButton;
    ProgressBar: TFlatProgressBar;
    RingProg: TFlatRingProgress;
    Expander: TFlatExpander;
    ExpLabel: TLabel;
    Toast: TFlatToast;

    procedure OnRibbonCommand(Sender: TObject; ACmdId: Int32);
    procedure OnRibbonFile(Sender: TObject);
    procedure OnNavSelect(Sender: TObject; AIndex: Int32; const ATitle: string);
    procedure OnSliderChange(Sender: TObject);
    procedure OnSwitchChange(Sender: TObject);
    procedure OnPrevStepClick(Sender: TObject);
    procedure OnNextStepClick(Sender: TObject);
    procedure OnNotifyClick(Sender: TObject);
    procedure OnThemeChanged(Sender: TObject);
  end;

var
  MainForm: TOfficeStudioForm;

procedure TOfficeStudioForm.OnThemeChanged(Sender: TObject);
var
  Th: TUiTheme;
begin
  Th := UiCurrentTheme();
  Color := Th.Background;
  Invalidate();
end;

procedure TOfficeStudioForm.OnRibbonCommand(Sender: TObject; ACmdId: Int32);
begin
  case ACmdId of
    CMD_TH_COLOR:  begin UiThemeManager().ApplyPreset(utOfficeColorful); StatusStrip.RightText := 'Theme: Office Colorful'; end;
    CMD_TH_DGRAY:  begin UiThemeManager().ApplyPreset(utOfficeDarkGray); StatusStrip.RightText := 'Theme: Office Dark Gray'; end;
    CMD_TH_BLACK:  begin UiThemeManager().ApplyPreset(utOfficeBlack);    StatusStrip.RightText := 'Theme: Office Black'; end;
    CMD_TH_WHITE:  begin UiThemeManager().ApplyPreset(utOfficeWhite);    StatusStrip.RightText := 'Theme: Office White'; end;
    CMD_NEW:       Toast.ShowToast('Created new responsive layout workspace.', fvPrimary, 2400);
    CMD_SAVE:      Toast.ShowToast('Workspace configuration saved.', fvSuccess, 2400);
    CMD_EXPORT:    Toast.ShowToast('Exported snapshot to SDK telemetry report.', fvWarning, 2400);
    CMD_BOLD, CMD_ITALIC, CMD_UNDERLINE:
      StatusStrip.CenterText := 'Toggle state updated';
  end;
end;

procedure TOfficeStudioForm.OnRibbonFile(Sender: TObject);
begin
  Toast.ShowToast('Office Backstage: Open, Save As, Export PDF, Options.', fvPrimary, 2500);
end;

procedure TOfficeStudioForm.OnNavSelect(Sender: TObject; AIndex: Int32; const ATitle: string);
begin
  Breadcrumb.SetPathItems(['Office Studio', 'Workspace', ATitle]);
  HeaderSec.Title := ATitle + ' Overview';
  StatusStrip.LeftText := 'Active View: ' + ATitle;
end;

procedure TOfficeStudioForm.OnSliderChange(Sender: TObject);
begin
  ProgressBar.Position := SliderScale.Position;
  RingProg.Position := Float32(SliderScale.Position);
  KpiHealth.ValueText := IntToStr(SliderScale.Position) + '%';
  StatusStrip.RightText := 'Scale: ' + IntToStr(SliderScale.Position) + '%';
end;

procedure TOfficeStudioForm.OnSwitchChange(Sender: TObject);
begin
  if SwitchSync.Checked then
    Toast.ShowToast('Real-time telemetry sync enabled.', fvSuccess, 2000)
  else
    Toast.ShowToast('Telemetry sync paused.', fvWarning, 2000);
end;

procedure TOfficeStudioForm.OnPrevStepClick(Sender: TObject);
begin
  if Stepper.ActiveStep > 0 then
    Stepper.ActiveStep := Stepper.ActiveStep - 1;
end;

procedure TOfficeStudioForm.OnNextStepClick(Sender: TObject);
begin
  if Stepper.ActiveStep < Stepper.StepCount() - 1 then
    Stepper.ActiveStep := Stepper.ActiveStep + 1;
end;

procedure TOfficeStudioForm.OnNotifyClick(Sender: TObject);
begin
  Toast.ShowToast('Direct2D Hardware Acceleration active (0 static GDI artifacts).', fvSuccess, 2600);
end;

var
  TabHome, TabView, GFile, GFmt, GTheme: Int32;
  P1, P2: TFlatBadge;
  TopRow: TUiFlexLayout;
  IsTest: Boolean;
begin
  IsTest := CmdLineHasArg('--test');
  UiThemeManager().ApplyPreset(utOfficeColorful);

  MainForm := TOfficeStudioForm.Create(nil);
  try
    MainForm.Caption := 'Pascal Office 2019 Direct2D Studio & Layout Demo';
    MainForm.Width := 1120;
    MainForm.Height := 740;
    MainForm.Color := UiCurrentTheme().Background;
    MainForm.Position := poScreenCenter;
    UiThemeManager().Subscribe(@MainForm.OnThemeChanged);

    MainForm.RootDock := TUiDockLayout.Create(MainForm);
    MainForm.RootDock.Parent := MainForm;
    MainForm.RootDock.Align := alClient;
    MainForm.RootDock.SetPadding(0);
    MainForm.RootDock.Gap := 0;

    MainForm.Ribbon := TFlatRibbon.Create(MainForm.RootDock);
    MainForm.Ribbon.Parent := MainForm.RootDock;
    MainForm.Ribbon.FileLabel := 'File';
    TabHome := MainForm.Ribbon.AddTab('Home');
    GFile := MainForm.Ribbon.AddGroup(TabHome, 'Workspace');
    MainForm.Ribbon.AddLargeButton(TabHome, GFile, CMD_NEW, 'New', fiNew);
    MainForm.Ribbon.AddLargeButton(TabHome, GFile, CMD_SAVE, 'Save', fiSave);
    MainForm.Ribbon.AddSmallButton(TabHome, GFile, CMD_EXPORT, 'Export Snapshot', fiExport);

    GFmt := MainForm.Ribbon.AddGroup(TabHome, 'Formatting');
    MainForm.Ribbon.AddSmallButton(TabHome, GFmt, CMD_BOLD, 'Bold', fiBold, True);
    MainForm.Ribbon.AddSmallButton(TabHome, GFmt, CMD_ITALIC, 'Italic', fiItalic, True);
    MainForm.Ribbon.AddSmallButton(TabHome, GFmt, CMD_UNDERLINE, 'Underline', fiUnderline, True);

    GTheme := MainForm.Ribbon.AddGroup(TabHome, 'Office 2019 Themes');
    MainForm.Ribbon.AddLargeButton(TabHome, GTheme, CMD_TH_COLOR, 'Colorful', fiTheme);
    MainForm.Ribbon.AddSmallButton(TabHome, GTheme, CMD_TH_DGRAY, 'Dark Gray', fiTheme);
    MainForm.Ribbon.AddSmallButton(TabHome, GTheme, CMD_TH_BLACK, 'Black', fiTheme);
    MainForm.Ribbon.AddSmallButton(TabHome, GTheme, CMD_TH_WHITE, 'White', fiTheme);

    TabView := MainForm.Ribbon.AddTab('Layout & Diagnostics');
    GFile := MainForm.Ribbon.AddGroup(TabView, 'Containers');
    MainForm.Ribbon.AddLargeButton(TabView, GFile, CMD_EXPORT, 'Dock / Grid', fiLayout);

    MainForm.Ribbon.OnCommand := @MainForm.OnRibbonCommand;
    MainForm.Ribbon.OnFileClick := @MainForm.OnRibbonFile;
    MainForm.RootDock.DockTop(MainForm.Ribbon, 126);

    MainForm.StatusStrip := TFlatStatusStrip.Create(MainForm.RootDock);
    MainForm.StatusStrip.Parent := MainForm.RootDock;
    MainForm.StatusStrip.LeftText := 'Active View: Dashboard';
    MainForm.StatusStrip.CenterText := 'Engine: Direct2D / DirectWrite';
    MainForm.StatusStrip.RightText := 'Theme: Office Colorful';
    MainForm.RootDock.DockBottom(MainForm.StatusStrip, 26);

    MainForm.SplitMain := TUiSplitLayout.Create(MainForm.RootDock);
    MainForm.SplitMain.Parent := MainForm.RootDock;
    MainForm.SplitMain.Orientation := uoHorizontal;
    MainForm.SplitMain.Ratio := 0.21;
    MainForm.SplitMain.MinPane1 := 170;
    MainForm.SplitMain.MinPane2 := 480;
    MainForm.RootDock.DockCenter(MainForm.SplitMain);

    MainForm.NavBar := TFlatNavBar.Create(MainForm.SplitMain.Pane1);
    MainForm.NavBar.Parent := MainForm.SplitMain.Pane1;
    MainForm.NavBar.Align := alClient;
    MainForm.NavBar.HeaderTitle := 'WORKSPACE';
    MainForm.NavBar.AddItem('Dashboard', fiHome);
    MainForm.NavBar.AddItem('Analytics', fiChart);
    MainForm.NavBar.AddItem('Data Tables', fiTable);
    MainForm.NavBar.AddItem('Layouts', fiLayout);
    MainForm.NavBar.AddItem('Settings', fiSettings);
    MainForm.NavBar.OnSelect := @MainForm.OnNavSelect;

    MainForm.ContentDock := TUiDockLayout.Create(MainForm.SplitMain.Pane2);
    MainForm.ContentDock.Parent := MainForm.SplitMain.Pane2;
    MainForm.ContentDock.Align := alClient;
    MainForm.ContentDock.SetPadding(14);
    MainForm.ContentDock.Gap := 10;

    MainForm.TopBarFlex := TUiFlexLayout.Create(MainForm.ContentDock);
    MainForm.TopBarFlex.Parent := MainForm.ContentDock;
    MainForm.TopBarFlex.Direction := uoHorizontal;
    MainForm.TopBarFlex.Gap := 12;
    MainForm.Breadcrumb := TFlatBreadcrumb.Create(MainForm.TopBarFlex);
    MainForm.Breadcrumb.Parent := MainForm.TopBarFlex;
    MainForm.Breadcrumb.SetPathItems(['Office Studio', 'Workspace', 'Dashboard']);
    MainForm.SearchBox := TFlatSearchBox.Create(MainForm.TopBarFlex);
    MainForm.SearchBox.Parent := MainForm.TopBarFlex;
    MainForm.SearchBox.Placeholder := 'Filter components or metrics...';
    MainForm.TopBarFlex.AddFlex(MainForm.Breadcrumb, 1.0);
    MainForm.TopBarFlex.AddFixed(MainForm.SearchBox, 260);
    MainForm.ContentDock.DockTop(MainForm.TopBarFlex, 36);

    MainForm.MainScroll := TUiScrollLayout.Create(MainForm.ContentDock);
    MainForm.MainScroll.Parent := MainForm.ContentDock;
    MainForm.MainScroll.SetPadding(2);
    MainForm.MainScroll.Gap := 12;
    MainForm.ContentDock.DockCenter(MainForm.MainScroll);

    MainForm.HeaderSec := TUiSectionHeader.Create(MainForm.MainScroll.Content);
    MainForm.HeaderSec.Parent := MainForm.MainScroll.Content;
    MainForm.HeaderSec.Height := 46;
    MainForm.HeaderSec.Title := 'Dashboard Overview';
    MainForm.HeaderSec.Subtitle := 'DPI-independent nested Dock, Split, Grid, Flex & Form layouts';

    MainForm.KpiGrid := TUiGridLayout.Create(MainForm.MainScroll.Content);
    MainForm.KpiGrid.Parent := MainForm.MainScroll.Content;
    MainForm.KpiGrid.Height := 106;
    MainForm.KpiGrid.Columns := 4;
    MainForm.KpiGrid.SetColumnSpecs([1.0, 1.0, 1.0, 1.0]);
    MainForm.KpiGrid.GapX := 12;
    MainForm.KpiGrid.Padding := 0;

    MainForm.KpiUsers := TUiKpiTile.Create(MainForm.KpiGrid);
    MainForm.KpiUsers.Parent := MainForm.KpiGrid;
    MainForm.KpiUsers.Title := 'Active Builds';
    MainForm.KpiUsers.ValueText := '1,428';
    MainForm.KpiUsers.DeltaText := '+18.4% vs last wk';
    MainForm.KpiUsers.HintText := 'Incremental cache hit 94%';
    MainForm.KpiUsers.AccentColor := RGB(0, 120, 212);

    MainForm.KpiLatency := TUiKpiTile.Create(MainForm.KpiGrid);
    MainForm.KpiLatency.Parent := MainForm.KpiGrid;
    MainForm.KpiLatency.Title := 'Render Latency';
    MainForm.KpiLatency.ValueText := '1.4 ms';
    MainForm.KpiLatency.DeltaText := '-22% Direct2D';
    MainForm.KpiLatency.HintText := '60 FPS hardware present';
    MainForm.KpiLatency.AccentColor := RGB(16, 124, 16);

    MainForm.KpiThroughput := TUiKpiTile.Create(MainForm.KpiGrid);
    MainForm.KpiThroughput.Parent := MainForm.KpiGrid;
    MainForm.KpiThroughput.Title := 'Memory Footprint';
    MainForm.KpiThroughput.ValueText := '4.2 MB';
    MainForm.KpiThroughput.DeltaText := '0 ARC leaks';
    MainForm.KpiThroughput.HintText := 'Lazy-loaded Direct2D';
    MainForm.KpiThroughput.AccentColor := RGB(124, 58, 237);

    MainForm.KpiHealth := TUiKpiTile.Create(MainForm.KpiGrid);
    MainForm.KpiHealth.Parent := MainForm.KpiGrid;
    MainForm.KpiHealth.Title := 'Slider Target';
    MainForm.KpiHealth.ValueText := '72%';
    MainForm.KpiHealth.DeltaText := 'Interactive';
    MainForm.KpiHealth.HintText := 'Adjust slider below';
    MainForm.KpiHealth.AccentColor := RGB(217, 119, 6);

    MainForm.KpiGrid.PlaceCell(MainForm.KpiUsers, 0, 0);
    MainForm.KpiGrid.PlaceCell(MainForm.KpiLatency, 1, 0);
    MainForm.KpiGrid.PlaceCell(MainForm.KpiThroughput, 2, 0);
    MainForm.KpiGrid.PlaceCell(MainForm.KpiHealth, 3, 0);

    MainForm.CardsSplit := TUiGridLayout.Create(MainForm.MainScroll.Content);
    MainForm.CardsSplit.Parent := MainForm.MainScroll.Content;
    MainForm.CardsSplit.Height := 230;
    MainForm.CardsSplit.Columns := 2;
    MainForm.CardsSplit.SetColumnSpecs([1.1, 1.0]);
    MainForm.CardsSplit.GapX := 12;
    MainForm.CardsSplit.Padding := 0;

    MainForm.ControlsCard := TFlatCard.Create(MainForm.CardsSplit);
    MainForm.ControlsCard.Parent := MainForm.CardsSplit;
    MainForm.ControlsCard.Title := 'Form Settings (TUiFormLayout)';
    MainForm.ControlsCard.Subtitle := 'Bound labels and editors scale automatically';

    MainForm.ControlsForm := TUiFormLayout.Create(MainForm.ControlsCard);
    MainForm.ControlsForm.Parent := MainForm.ControlsCard;
    MainForm.ControlsForm.SetBounds(12, 54, 380, 166);
    MainForm.ControlsForm.Anchors := [akLeft, akTop, akRight, akBottom];
    MainForm.ControlsForm.LabelWidth := 115;

    MainForm.EditProject := TEdit.Create(MainForm.ControlsForm);
    MainForm.EditProject.Parent := MainForm.ControlsForm;
    MainForm.EditProject.TextHint := 'Enter workspace alias...';
    MainForm.ControlsForm.AddRow('Workspace:', MainForm.EditProject, 28);

    MainForm.SliderScale := TFlatSlider.Create(MainForm.ControlsForm);
    MainForm.SliderScale.Parent := MainForm.ControlsForm;
    MainForm.SliderScale.Position := 72;
    MainForm.SliderScale.OnChange := @MainForm.OnSliderChange;
    MainForm.ControlsForm.AddRow('Quota (%):', MainForm.SliderScale, 30);

    MainForm.SwitchSync := TFlatSwitch.Create(MainForm.ControlsForm);
    MainForm.SwitchSync.Parent := MainForm.ControlsForm;
    MainForm.SwitchSync.Checked := True;
    MainForm.SwitchSync.Caption := 'Live Sync Enabled';
    MainForm.SwitchSync.OnChange := @MainForm.OnSwitchChange;
    MainForm.ControlsForm.AddRow('Telemetry:', MainForm.SwitchSync, 30);

    MainForm.WorkflowCard := TFlatCard.Create(MainForm.CardsSplit);
    MainForm.WorkflowCard.Parent := MainForm.CardsSplit;
    MainForm.WorkflowCard.Title := 'Release Pipeline & Stepper';
    MainForm.WorkflowCard.Subtitle := 'DirectWrite anti-aliased steps & progress';

    MainForm.WorkflowStack := TUiStackLayout.Create(MainForm.WorkflowCard);
    MainForm.WorkflowStack.Parent := MainForm.WorkflowCard;
    MainForm.WorkflowStack.SetBounds(12, 54, 340, 166);
    MainForm.WorkflowStack.Anchors := [akLeft, akTop, akRight, akBottom];
    MainForm.WorkflowStack.Gap := 10;

    MainForm.Stepper := TFlatStepper.Create(MainForm.WorkflowStack);
    MainForm.Stepper.Parent := MainForm.WorkflowStack;
    MainForm.Stepper.Height := 46;
    MainForm.Stepper.AddStep('Design');
    MainForm.Stepper.AddStep('Compile');
    MainForm.Stepper.AddStep('Verify');
    MainForm.Stepper.AddStep('Ship');
    MainForm.Stepper.ActiveStep := 1;

    TopRow := TUiFlexLayout.Create(MainForm.WorkflowStack);
    TopRow.Parent := MainForm.WorkflowStack;
    TopRow.Height := 58;
    TopRow.Gap := 10;
    MainForm.ProgressBar := TFlatProgressBar.Create(TopRow);
    MainForm.ProgressBar.Parent := TopRow;
    MainForm.ProgressBar.Position := 72;
    MainForm.RingProg := TFlatRingProgress.Create(TopRow);
    MainForm.RingProg.Parent := TopRow;
    MainForm.RingProg.Position := 72.0;
    MainForm.RingProg.SubLabel := 'CPU';
    TopRow.AddFlex(MainForm.ProgressBar, 1.0);
    TopRow.AddFixed(MainForm.RingProg, 64);

    MainForm.StepBtnsFlex := TUiFlexLayout.Create(MainForm.WorkflowStack);
    MainForm.StepBtnsFlex.Parent := MainForm.WorkflowStack;
    MainForm.StepBtnsFlex.Height := 34;
    MainForm.StepBtnsFlex.Gap := 8;
    MainForm.BtnPrevStep := TFlatButton.Create(MainForm.StepBtnsFlex);
    MainForm.BtnPrevStep.Parent := MainForm.StepBtnsFlex;
    MainForm.BtnPrevStep.Caption := 'Back';
    MainForm.BtnPrevStep.Variant := fvOutline;
    MainForm.BtnPrevStep.OnClick := @MainForm.OnPrevStepClick;
    MainForm.BtnNextStep := TFlatButton.Create(MainForm.StepBtnsFlex);
    MainForm.BtnNextStep.Parent := MainForm.StepBtnsFlex;
    MainForm.BtnNextStep.Caption := 'Next Step';
    MainForm.BtnNextStep.Icon := fiPlay;
    MainForm.BtnNextStep.Variant := fvPrimary;
    MainForm.BtnNextStep.OnClick := @MainForm.OnNextStepClick;
    MainForm.BtnNotify := TFlatButton.Create(MainForm.StepBtnsFlex);
    MainForm.BtnNotify.Parent := MainForm.StepBtnsFlex;
    MainForm.BtnNotify.Caption := 'Show Toast';
    MainForm.BtnNotify.Icon := fiInfo;
    MainForm.BtnNotify.Variant := fvSuccess;
    MainForm.BtnNotify.OnClick := @MainForm.OnNotifyClick;
    MainForm.StepBtnsFlex.AddFlex(MainForm.BtnPrevStep, 1.0);
    MainForm.StepBtnsFlex.AddFlex(MainForm.BtnNextStep, 1.0);
    MainForm.StepBtnsFlex.AddFlex(MainForm.BtnNotify, 1.1);

    MainForm.CardsSplit.PlaceCell(MainForm.ControlsCard, 0, 0);
    MainForm.CardsSplit.PlaceCell(MainForm.WorkflowCard, 1, 0);

    MainForm.Expander := TFlatExpander.Create(MainForm.MainScroll.Content);
    MainForm.Expander.Parent := MainForm.MainScroll.Content;
    MainForm.Expander.Caption := 'Advanced Badges & Direct2D Diagnostics';
    MainForm.Expander.ExpandedHeight := 94;
    MainForm.Expander.Expanded := True;
    P1 := TFlatBadge.Create(MainForm.Expander.Body);
    P1.Parent := MainForm.Expander.Body;
    P1.SetBounds(12, 10, 140, 26);
    P1.Caption := 'Direct2D v1.1';
    P1.Variant := fvPrimary;
    P2 := TFlatBadge.Create(MainForm.Expander.Body);
    P2.Parent := MainForm.Expander.Body;
    P2.SetBounds(160, 10, 150, 26);
    P2.Caption := 'DPI Responsive';
    P2.Variant := fvSuccess;
    MainForm.ExpLabel := TLabel.Create(MainForm.Expander.Body);
    MainForm.ExpLabel.Parent := MainForm.Expander.Body;
    MainForm.ExpLabel.SetBounds(322, 14, 420, 22);
    MainForm.ExpLabel.Caption := 'Switch Office 2019 themes from the Ribbon bar above to inspect contrast & shadows.';

    MainForm.Toast := TFlatToast.Create(MainForm);
    MainForm.Toast.Parent := MainForm;
    MainForm.Toast.SetBounds(720, 620, 360, 44);
    MainForm.Toast.Anchors := [akRight, akBottom];

    MainForm.RootDock.Realign();

    if IsTest then
    begin
      MainForm.Show();
      Application.ProcessMessages();
      UiThemeManager().ApplyPreset(utOfficeDarkGray);
      Application.ProcessMessages();
      UiThemeManager().ApplyPreset(utOfficeBlack);
      Application.ProcessMessages();
      UiThemeManager().ApplyPreset(utOfficeColorful);
      Application.ProcessMessages();
      if MainForm.Ribbon.TabCount() < 2 then Halt(2);
      MainForm.Close();
    end
    else
    begin
      MainForm.Show();
      Application.Run();
    end;
  finally
    UiThemeManager().Unsubscribe(@MainForm.OnThemeChanged);
    MainForm.Ribbon.OnCommand := nil;
    MainForm.Ribbon.OnFileClick := nil;
    MainForm.NavBar.OnSelect := nil;
    MainForm.SliderScale.OnChange := nil;
    MainForm.SwitchSync.OnChange := nil;
    MainForm.BtnPrevStep.OnClick := nil;
    MainForm.BtnNextStep.OnClick := nil;
    MainForm.BtnNotify.OnClick := nil;
    MainForm.Free();
    ReleaseUiThemeManager();
  end;
end.
