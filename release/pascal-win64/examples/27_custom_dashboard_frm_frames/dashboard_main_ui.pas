{ Generated automatically by frm2pas 1.4.1 - DO NOT EDIT MANUALLY }
unit dashboard_main_ui;

interface

uses
  gui.win32, gui.classes, gui.graphics, gui.controls, gui.menus,
  gui.stdctrls, gui.buttons, gui.extctrls, gui.actnlist, gui.grids,
  gui.comctrls, gui.dialogs, gui.forms, gui.mask,
  gui.d2d,
  ui.theme, ui.layout, ui.animate, ui.widgets;

type
  TFormBase = class(TForm)
  public
    RootDock: TUiDockLayout;
    TopFlex: TUiFlexLayout;
    HeaderBar: TUiSectionHeader;
    CboTheme: TComboBox;
    Div1: TUiDivider;
    MainGrid: TUiGridLayout;
    LeftKpiHost: TPanel;
    MidKpiHost: TPanel;
    RightKpiTile: TUiKpiTile;
    TelemetryBox: TD2DPaintBox;
    LogMemo: TMemo;
    constructor Create(AOwner: TComponent); override;
    procedure OnThemeComboChange(Sender: TObject); virtual;
    procedure OnTelemetryPaint(Sender: TObject); virtual;
  end;

implementation

constructor TFormBase.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  Self.Caption := 'Multi-.frm Modular Dashboard (TForm + TFrame via frm2pas v1.4.0)';
  Self.Width := 1020;
  Self.Height := 660;
  Self.Position := poScreenCenter;
  RootDock := TUiDockLayout.Create(Self);
  RootDock.Parent := Self;
  RootDock.Align := alClient;
  RootDock.SetPadding(12);
  RootDock.Gap := 10;
  TopFlex := TUiFlexLayout.Create(Self);
  TopFlex.Parent := RootDock;
  TopFlex.Height := 46;
  TopFlex.Direction := uoHorizontal;
  TopFlex.Gap := 10;
  RootDock.DockTop(TopFlex);
  HeaderBar := TUiSectionHeader.Create(Self);
  HeaderBar.Parent := TopFlex;
  HeaderBar.Title := 'Modular Multi-.frm Dashboard';
  HeaderBar.Subtitle := 'Zero pixel coordinates across dashboard_main.frm + kpi_card_frame.frm';
  TopFlex.AddFlex(HeaderBar, 1.0);
  CboTheme := TComboBox.Create(Self);
  CboTheme.Parent := TopFlex;
  CboTheme.Items.Add('Office Colorful');
  CboTheme.Items.Add('Office Dark Gray');
  CboTheme.Items.Add('Office Black');
  CboTheme.Items.Add('Nord');
  CboTheme.Items.Add('Light');
  CboTheme.OnChange := @Self.OnThemeComboChange;
  TopFlex.AddFixed(CboTheme, 175);
  TopFlex.Realign();
  Div1 := TUiDivider.Create(Self);
  Div1.Parent := RootDock;
  Div1.Height := 18;
  Div1.LabelText := 'REUSABLE TFRAME CARDS + DIRECT2D SPARKLINE';
  RootDock.DockTop(Div1);
  MainGrid := TUiGridLayout.Create(Self);
  MainGrid.Parent := RootDock;
  MainGrid.Columns := 3;
  MainGrid.SetColumnSpecs([1.0, 1.0, 1.0]);
  MainGrid.SetRowSpecs([140.0, 1.0]);
  MainGrid.GapX := 12;
  MainGrid.GapY := 12;
  RootDock.DockCenter(MainGrid);
  LeftKpiHost := TPanel.Create(Self);
  LeftKpiHost.Parent := MainGrid;
  MainGrid.PlaceCell(LeftKpiHost, 0, 0, 1, 1);
  MidKpiHost := TPanel.Create(Self);
  MidKpiHost.Parent := MainGrid;
  MainGrid.PlaceCell(MidKpiHost, 1, 0, 1, 1);
  RightKpiTile := TUiKpiTile.Create(Self);
  RightKpiTile.Parent := MainGrid;
  RightKpiTile.Title := 'Compilation Mode';
  RightKpiTile.ValueText := 'WIN64 -Oz';
  RightKpiTile.DeltaText := '0 static imports';
  RightKpiTile.HintText := 'Direct2D lazy loaded';
  MainGrid.PlaceCell(RightKpiTile, 2, 0, 1, 1);
  TelemetryBox := TD2DPaintBox.Create(Self);
  TelemetryBox.Parent := MainGrid;
  TelemetryBox.OnPaint := @Self.OnTelemetryPaint;
  MainGrid.PlaceCell(TelemetryBox, 0, 1, 2, 1);
  LogMemo := TMemo.Create(Self);
  LogMemo.Parent := MainGrid;
  LogMemo.ReadOnly := True;
  MainGrid.PlaceCell(LogMemo, 2, 1, 1, 1);
  MainGrid.Realign();
  RootDock.Realign();
  Realign();
end;

procedure TFormBase.OnThemeComboChange(Sender: TObject);
begin
end;

procedure TFormBase.OnTelemetryPaint(Sender: TObject);
begin
end;

end.
