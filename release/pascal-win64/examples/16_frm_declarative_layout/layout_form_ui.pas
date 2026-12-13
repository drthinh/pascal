{ Generated automatically by frm2pas 1.4.1 - DO NOT EDIT MANUALLY }
unit layout_form_ui;

interface

uses
  gui.win32, gui.classes, gui.graphics, gui.controls, gui.menus,
  gui.stdctrls, gui.buttons, gui.extctrls, gui.actnlist, gui.grids,
  gui.comctrls, gui.dialogs, gui.forms, gui.mask,
  gui.d2d,
  ui.theme, ui.layout, ui.animate, ui.widgets,
  flat.controls, flat.nav, flat.ribbon, flat.inputs, flat.overlays,
  ui2d.charts, ui2d.scene;

type
  TFormBase = class(TForm)
  public
    RootDock: TUiDockLayout;
    TopBar: TUiFlexLayout;
    Crumb: TFlatBreadcrumb;
    SearchEd: TFlatSearchBox;
    StatusStrip: TFlatStatusStrip;
    SplitMain: TUiSplitLayout;
    NavBar: TFlatNavBar;
    MainScroll: TUiScrollLayout;
    HeaderSec: TUiSectionHeader;
    KpiGrid: TUiGridLayout;
    KpiForms: TUiKpiTile;
    KpiScale: TUiKpiTile;
    KpiEngine: TUiKpiTile;
    MiddleGrid: TUiGridLayout;
    CfgForm: TUiFormLayout;
    EdHost: TEdit;
    IpAddr: TIPAddressEdit;
    SliderVal: TFlatSlider;
    SwitchDark: TFlatSwitch;
    BtnApply: TFlatButton;
    ChartNet: TLineChart;
    constructor Create(AOwner: TComponent); override;
    procedure OnNavSelect(Sender: TObject; AIndex: Int32; const ATitle: string); virtual;
    procedure OnSliderChange(Sender: TObject); virtual;
    procedure OnThemeSwitch(Sender: TObject); virtual;
    procedure OnApplyClick(Sender: TObject); virtual;
  end;

implementation

constructor TFormBase.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  Self.Caption := 'Declarative Layout Studio (.frm + frm2pas v1.3.0)';
  Self.Width := 1040;
  Self.Height := 680;
  Self.Position := poScreenCenter;
  RootDock := TUiDockLayout.Create(Self);
  RootDock.Parent := Self;
  RootDock.Align := alClient;
  RootDock.SetPadding(0);
  RootDock.Gap := 0;
  TopBar := TUiFlexLayout.Create(Self);
  TopBar.Parent := RootDock;
  TopBar.Height := 44;
  TopBar.Gap := 10;
  TopBar.SetPadding(8);
  RootDock.DockTop(TopBar);
  Crumb := TFlatBreadcrumb.Create(Self);
  Crumb.Parent := TopBar;
  Crumb.AddItem('SDK');
  Crumb.AddItem('Forms');
  Crumb.AddItem('Declarative Layout');
  TopBar.AddFlex(Crumb, 1.0);
  SearchEd := TFlatSearchBox.Create(Self);
  SearchEd.Parent := TopBar;
  SearchEd.Placeholder := 'Filter workspace...';
  TopBar.AddFixed(SearchEd, 250);
  TopBar.Realign();
  StatusStrip := TFlatStatusStrip.Create(Self);
  StatusStrip.Parent := RootDock;
  StatusStrip.Height := 26;
  StatusStrip.LeftText := 'Generated via frm2pas v1.3.0 (0 pixel coordinates)';
  StatusStrip.CenterText := 'Dock + Split + Scroll + Grid + Flex + Form';
  StatusStrip.RightText := 'Office Colorful';
  RootDock.DockBottom(StatusStrip);
  SplitMain := TUiSplitLayout.Create(Self);
  SplitMain.Parent := RootDock;
  SplitMain.Orientation := uoHorizontal;
  SplitMain.Ratio := 0.22;
  SplitMain.MinPane1 := 160;
  SplitMain.MinPane2 := 420;
  RootDock.DockCenter(SplitMain);
  NavBar := TFlatNavBar.Create(Self);
  NavBar.Parent := SplitMain.Pane1;
  NavBar.Align := alClient;
  NavBar.HeaderTitle := 'SECTIONS';
  NavBar.AddItem('Overview');
  NavBar.AddItem('Network Config');
  NavBar.AddItem('Telemetry');
  NavBar.OnSelect := @Self.OnNavSelect;
  MainScroll := TUiScrollLayout.Create(Self);
  MainScroll.Parent := SplitMain.Pane2;
  MainScroll.Align := alClient;
  MainScroll.Gap := 12;
  MainScroll.SetPadding(14);
  HeaderSec := TUiSectionHeader.Create(Self);
  HeaderSec.Parent := MainScroll.Content;
  HeaderSec.Height := 44;
  HeaderSec.Title := 'Declarative Layout Studio';
  HeaderSec.Subtitle := 'Responsive HiDPI tree defined inside layout_form.frm via frm2pas v1.3.0';
  KpiGrid := TUiGridLayout.Create(Self);
  KpiGrid.Parent := MainScroll.Content;
  KpiGrid.Height := 98;
  KpiGrid.Columns := 3;
  KpiGrid.SetColumnSpecs([1.0, 1.0, 1.0]);
  KpiGrid.GapX := 12;
  KpiGrid.Padding := 0;
  KpiForms := TUiKpiTile.Create(Self);
  KpiForms.Parent := KpiGrid;
  KpiForms.Title := 'Pixel Coordinates';
  KpiForms.ValueText := '0';
  KpiForms.DeltaText := '100% declarative';
  KpiForms.HintText := 'Auto DPI scaling';
  KpiGrid.PlaceCell(KpiForms, 0, 0, 1, 1);
  KpiScale := TUiKpiTile.Create(Self);
  KpiScale.Parent := KpiGrid;
  KpiScale.Title := 'Quota Target';
  KpiScale.ValueText := '75%';
  KpiScale.DeltaText := 'Slider bound';
  KpiScale.HintText := 'Move slider below';
  KpiGrid.PlaceCell(KpiScale, 1, 0, 1, 1);
  KpiEngine := TUiKpiTile.Create(Self);
  KpiEngine.Parent := KpiGrid;
  KpiEngine.Title := 'Form Compiler';
  KpiEngine.ValueText := 'frm2pas 1.3';
  KpiEngine.DeltaText := 'Zero RTTI';
  KpiEngine.HintText := 'Static codegen';
  KpiGrid.PlaceCell(KpiEngine, 2, 0, 1, 1);
  KpiGrid.Realign();
  MiddleGrid := TUiGridLayout.Create(Self);
  MiddleGrid.Parent := MainScroll.Content;
  MiddleGrid.Height := 240;
  MiddleGrid.Columns := 2;
  MiddleGrid.SetColumnSpecs([1.05, 1.15]);
  MiddleGrid.GapX := 12;
  MiddleGrid.Padding := 0;
  CfgForm := TUiFormLayout.Create(Self);
  CfgForm.Parent := MiddleGrid;
  CfgForm.LabelWidth := 115;
  CfgForm.RowGap := 10;
  CfgForm.SetPadding(10);
  MiddleGrid.PlaceCell(CfgForm, 0, 0, 1, 1);
  EdHost := TEdit.Create(Self);
  EdHost.Parent := CfgForm;
  EdHost.TextHint := 'api.pascal.local';
  CfgForm.AddRow('Server Host:', EdHost, 28);
  IpAddr := TIPAddressEdit.Create(Self);
  IpAddr.Parent := CfgForm;
  CfgForm.AddRow('IPv4 Address:', IpAddr, 28);
  SliderVal := TFlatSlider.Create(Self);
  SliderVal.Parent := CfgForm;
  SliderVal.Position := 75;
  SliderVal.OnChange := @Self.OnSliderChange;
  CfgForm.AddRow('Quota (%):', SliderVal, 28);
  SwitchDark := TFlatSwitch.Create(Self);
  SwitchDark.Parent := CfgForm;
  SwitchDark.Caption := 'Office Dark Gray';
  SwitchDark.OnChange := @Self.OnThemeSwitch;
  CfgForm.AddRow('Dark Theme:', SwitchDark, 28);
  BtnApply := TFlatButton.Create(Self);
  BtnApply.Parent := CfgForm;
  BtnApply.Caption := 'Save Settings';
  BtnApply.Variant := fvPrimary;
  BtnApply.OnClick := @Self.OnApplyClick;
  CfgForm.AddRow('Apply:', BtnApply, 32);
  CfgForm.Height := CfgForm.RequiredHeight() + 4;
  CfgForm.Realign();
  ChartNet := TLineChart.Create(Self);
  ChartNet.Parent := MiddleGrid;
  ChartNet.Title := 'Throughput (req/s)';
  MiddleGrid.PlaceCell(ChartNet, 1, 0, 1, 1);
  MiddleGrid.Realign();
  MainScroll.Realign();
  SplitMain.Realign();
  RootDock.Realign();
  Realign();
end;

procedure TFormBase.OnNavSelect(Sender: TObject; AIndex: Int32; const ATitle: string);
begin
end;

procedure TFormBase.OnSliderChange(Sender: TObject);
begin
end;

procedure TFormBase.OnThemeSwitch(Sender: TObject);
begin
end;

procedure TFormBase.OnApplyClick(Sender: TObject);
begin
end;

end.
