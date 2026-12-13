program charts_2dui_demo;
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
  flat.controls,
  flat.nav,
  ui2d.charts,
  ui2d.scene;

type
  TChartsDemoForm = class(TForm)
  private
    FTabs: TFlatTabBar;
    FCards: TCardPanel;
    FLine: TLineChart;
    FBar: TBarChart;
    FPie: TPieChart;
    FGauge: TGaugeControl;
    FSpark: TSparkline;
    FScene: TCanvas2DScene;
    FBtnZoomIn: TFlatButton;
    FBtnZoomOut: TFlatButton;
    FBtnReset: TFlatButton;
    FLblHit: TLabel;
    procedure HandleTabSelect(Sender: TObject; AIndex: Int32; const ATitle: string);
    procedure HandleNodeClick(Sender: TObject; ANodeIndex: Int32);
    procedure HandleZoomIn(Sender: TObject);
    procedure HandleZoomOut(Sender: TObject);
    procedure HandleZoomReset(Sender: TObject);
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    function RunSelfTest(): Boolean;
  end;

constructor TChartsDemoForm.Create(AOwner: TComponent);
var
  P0, P1: TPanel;
  TopGrid: TUiGridLayout;
  BotRow, ToolRow: TPanel;
  S1, S2, SpVals: array of Float64;
  Lbls: array of string;
begin
  inherited Create(AOwner);
  Caption := 'Blaise 2DUI Charts & Interactive Scene (Direct2D)';
  Width := 940;
  Height := 620;
  Position := poScreenCenter;

  UiThemeManager().ApplyPreset(utLight);

  FTabs := TFlatTabBar.Create(Self);
  FTabs.Parent := Self;
  FTabs.Align := alTop;
  FTabs.Height := 38;
  FTabs.TabWidth := 170;
  FTabs.AddTab('Analytics Charts');
  FTabs.AddTab('Interactive 2D Scene');
  FTabs.OnSelect := @Self.HandleTabSelect;

  FCards := TCardPanel.Create(Self);
  FCards.Parent := Self;
  FCards.Align := alClient;

  { Card 0: 5 Chart Controls }
  P0 := FCards.AddCard('Charts');
  TopGrid := TUiGridLayout.Create(Self);
  TopGrid.Parent := P0;
  TopGrid.Align := alClient;
  TopGrid.Columns := 2;
  TopGrid.GapX := 12;
  TopGrid.GapY := 12;
  TopGrid.Padding := 12;

  FLine := TLineChart.Create(Self);
  FLine.Parent := TopGrid;
  FLine.Title := 'Throughput (MB/s)';
  SetLength(Lbls, 6);
  Lbls[0] := 'Jan'; Lbls[1] := 'Feb'; Lbls[2] := 'Mar';
  Lbls[3] := 'Apr'; Lbls[4] := 'May'; Lbls[5] := 'Jun';
  FLine.SetLabels(Lbls);
  SetLength(S1, 6);
  S1[0] := 42; S1[1] := 68; S1[2] := 59; S1[3] := 86; S1[4] := 94; S1[5] := 118;
  SetLength(S2, 6);
  S2[0] := 28; S2[1] := 35; S2[2] := 44; S2[3] := 52; S2[4] := 63; S2[5] := 79;
  FLine.AddSeries('SSE2', RGB(37, 99, 235), S1, True);
  FLine.AddSeries('Base', RGB(217, 119, 6), S2, False);

  FBar := TBarChart.Create(Self);
  FBar.Parent := TopGrid;
  FBar.Title := 'Compiler Speed (ms)';
  FBar.AddBar('Stage1', 25.8, RGB(59, 130, 246));
  FBar.AddBar('Stage2', 25.4, RGB(16, 185, 129));
  FBar.AddBar('Warm', 4.5, RGB(245, 158, 11));
  FBar.AddBar('Check', 1.2, RGB(139, 92, 246));

  FPie := TPieChart.Create(Self);
  FPie.Parent := TopGrid;
  FPie.Title := 'SDK Size Share';
  FPie.DonutRatio := 0.56;
  FPie.CenterText := '8 Libs';
  FPie.AddSlice('Stdlib', 44, RGB(37, 99, 235));
  FPie.AddSlice('GUI', 16, RGB(16, 185, 129));
  FPie.AddSlice('RTL', 10, RGB(245, 158, 11));
  FPie.AddSlice('UI Ext', 8, RGB(168, 85, 247));

  BotRow := TPanel.Create(Self);
  BotRow.Parent := TopGrid;
  FGauge := TGaugeControl.Create(Self);
  FGauge.Parent := BotRow;
  FGauge.Align := alLeft;
  FGauge.Width := 210;
  FGauge.Title := 'Cache Hit Ratio';
  FGauge.UnitText := '%';
  FGauge.Value := 88.5;

  FSpark := TSparkline.Create(Self);
  FSpark.Parent := BotRow;
  FSpark.Align := alClient;
  SetLength(SpVals, 10);
  SpVals[0] := 12; SpVals[1] := 19; SpVals[2] := 15; SpVals[3] := 26; SpVals[4] := 24;
  SpVals[5] := 35; SpVals[6] := 31; SpVals[7] := 48; SpVals[8] := 44; SpVals[9] := 59;
  FSpark.SetValues(SpVals);

  { Card 1: Interactive 2D Scene }
  P1 := FCards.AddCard('Scene');
  ToolRow := TPanel.Create(Self);
  ToolRow.Parent := P1;
  ToolRow.Align := alTop;
  ToolRow.Height := 46;

  FBtnZoomIn := TFlatButton.Create(Self);
  FBtnZoomIn.Parent := ToolRow;
  FBtnZoomIn.SetBounds(12, 7, 96, 32);
  FBtnZoomIn.Caption := 'Zoom +';
  FBtnZoomIn.OnClick := @Self.HandleZoomIn;

  FBtnZoomOut := TFlatButton.Create(Self);
  FBtnZoomOut.Parent := ToolRow;
  FBtnZoomOut.SetBounds(116, 7, 96, 32);
  FBtnZoomOut.Variant := fvSecondary;
  FBtnZoomOut.Caption := 'Zoom -';
  FBtnZoomOut.OnClick := @Self.HandleZoomOut;

  FBtnReset := TFlatButton.Create(Self);
  FBtnReset.Parent := ToolRow;
  FBtnReset.SetBounds(220, 7, 100, 32);
  FBtnReset.Variant := fvOutline;
  FBtnReset.Caption := 'Reset View';
  FBtnReset.OnClick := @Self.HandleZoomReset;

  FLblHit := TLabel.Create(Self);
  FLblHit.Parent := ToolRow;
  FLblHit.SetBounds(336, 13, 460, 22);
  FLblHit.Caption := 'Drag canvas to pan, click any node for HitTest';

  FScene := TCanvas2DScene.Create(Self);
  FScene.Parent := P1;
  FScene.Align := alClient;
  FScene.AddRoundRect(40, 50, 150, 70, 10, RGB(37, 99, 235), RGB(30, 64, 175), 'Frontend');
  FScene.AddRoundRect(250, 50, 150, 70, 10, RGB(22, 163, 74), RGB(21, 128, 61), 'x64 Codegen');
  FScene.AddRoundRect(460, 50, 150, 70, 10, RGB(147, 51, 234), RGB(107, 33, 168), 'PE Linker');
  FScene.AddLine(190, 85, 250, 85, RGB(100, 116, 139), 2.5);
  FScene.AddLine(400, 85, 460, 85, RGB(100, 116, 139), 2.5);
  FScene.AddEllipse(325, 210, 68, 42, RGB(217, 119, 6), RGB(180, 83, 9), 'OPDF');
  FScene.AddLine(325, 120, 325, 168, RGB(100, 116, 139), 2.0);
  FScene.OnNodeClick := @Self.HandleNodeClick;
end;

destructor TChartsDemoForm.Destroy;
begin
  if FTabs <> nil then FTabs.OnSelect := nil;
  if FScene <> nil then FScene.OnNodeClick := nil;
  if FBtnZoomIn <> nil then FBtnZoomIn.OnClick := nil;
  if FBtnZoomOut <> nil then FBtnZoomOut.OnClick := nil;
  if FBtnReset <> nil then FBtnReset.OnClick := nil;
  inherited Destroy();
end;

procedure TChartsDemoForm.HandleTabSelect(Sender: TObject; AIndex: Int32; const ATitle: string);
begin
  if FCards <> nil then FCards.ActiveCardIndex := AIndex;
end;

procedure TChartsDemoForm.HandleNodeClick(Sender: TObject; ANodeIndex: Int32);
begin
  if ANodeIndex >= 0 then
    FLblHit.Caption := 'Selected Node Index: ' + IntToStr(ANodeIndex)
  else
    FLblHit.Caption := 'Background clicked (no node)';
end;

procedure TChartsDemoForm.HandleZoomIn(Sender: TObject); begin FScene.ZoomBy(1.2); end;
procedure TChartsDemoForm.HandleZoomOut(Sender: TObject); begin FScene.ZoomBy(0.8); end;
procedure TChartsDemoForm.HandleZoomReset(Sender: TObject); begin FScene.ResetView(); end;

function TChartsDemoForm.RunSelfTest(): Boolean;
var
  HitIdx: Int32;
begin
  HandleNeeded();
  Realign();
  FLine.Invalidate(); FLine.Update();
  FBar.Invalidate(); FBar.Update();
  FPie.Invalidate(); FPie.Update();
  FGauge.Invalidate(); FGauge.Update();
  FSpark.PushValue(66.0);
  FSpark.Invalidate(); FSpark.Update();

  FTabs.SelectedIndex := 1;
  FScene.Invalidate(); FScene.Update();
  HitIdx := FScene.HitTest(80, 75);
  if HitIdx <> 0 then Exit(False);
  FScene.ZoomBy(1.25);
  if FScene.Zoom <= 1.0 then Exit(False);
  FScene.ResetView();
  WriteLn('CHARTS_2DUI_OK d2d=', FLine.IsAvailable(), ' nodes=', FScene.NodeCount(), ' hit=', HitIdx);
  Result := True;
end;

var
  MainForm: TChartsDemoForm;
  Ok: Boolean;
begin
  Application.Initialize();
  MainForm := TChartsDemoForm.Create(nil);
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
