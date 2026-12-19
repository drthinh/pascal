{$APPTYPE GUI}
{
  Example 13: 2DUI Charts & Interactive Direct2D Scene
  Demonstrates clean rounded corner clipping & shadow frames across Light & Dark themes
  with TUiDockLayout + TUiGridLayout + mouse-wheel cursor zoom on TCanvas2DScene.
}
program Charts2DUIDemo;

uses
  SysUtils,
  Math,
  gui.win32,
  gui.classes,
  gui.graphics,
  gui.controls,
  gui.extctrls,
  gui.forms,
  ui.theme,
  ui.layout,
  flat.controls,
  flat.ribbon,
  ui2d.charts,
  ui2d.scene;

const
  CMD_THEME_LIGHT = 1;
  CMD_THEME_DARK  = 2;
  CMD_ZOOM_IN     = 3;
  CMD_ZOOM_OUT    = 4;
  CMD_RESET_VIEW  = 5;
  CMD_ADD_SAMPLE  = 6;

type
  TChartsForm = class(TForm)
  public
    RootDock: TUiDockLayout;
    CmdBar: TFlatCommandBar;
    Grid: TUiGridLayout;
    LineChart: TLineChart;
    BarChart: TBarChart;
    PieChart: TPieChart;
    Gauge: TGaugeControl;
    Sparkline: TSparkline;
    Scene: TCanvas2DScene;
    StatusStrip: TFlatStatusStrip;

    procedure OnCommand(Sender: TObject; ACmdId: Int32);
    procedure OnNodeClick(Sender: TObject; ANodeIndex: Int32);
    procedure OnThemeChanged(Sender: TObject);
  end;

var
  MainForm: TChartsForm;

procedure TChartsForm.OnThemeChanged(Sender: TObject);
begin
  Color := UiCurrentTheme().Background;
  Invalidate();
end;

procedure TChartsForm.OnCommand(Sender: TObject; ACmdId: Int32);
begin
  case ACmdId of
    CMD_THEME_LIGHT: begin UiThemeManager().ApplyPreset(utOfficeColorful); StatusStrip.RightText := 'Theme: Light'; end;
    CMD_THEME_DARK:  begin UiThemeManager().ApplyPreset(utOfficeDarkGray); StatusStrip.RightText := 'Theme: Office Dark Gray'; end;
    CMD_ZOOM_IN:     Scene.ZoomBy(1.18);
    CMD_ZOOM_OUT:    Scene.ZoomBy(1.0 / 1.18);
    CMD_RESET_VIEW:  Scene.ResetView();
    CMD_ADD_SAMPLE:
      begin
        Sparkline.PushValue(35.0 + Random(60));
        Gauge.Value := 30.0 + Random(68);
        StatusStrip.LeftText := 'Pushed live telemetry sample';
      end;
  end;
end;

procedure TChartsForm.OnNodeClick(Sender: TObject; ANodeIndex: Int32);
begin
  if ANodeIndex >= 0 then
    StatusStrip.CenterText := 'Selected Scene Node #' + IntToStr(ANodeIndex)
  else
    StatusStrip.CenterText := 'Canvas Pan / Wheel Zoom';
end;

var
  IsTest: Boolean;
begin
  IsTest := CmdLineHasArg('--test');
  UiThemeManager().ApplyPreset(utOfficeColorful);

  MainForm := TChartsForm.Create(nil);
  try
    MainForm.Caption := '2DUI Charts & Direct2D Scene — Clean Rounded Corners & Wheel Zoom';
    MainForm.Width := 1120;
    MainForm.Height := 720;
    MainForm.Color := UiCurrentTheme().Background;
    MainForm.Position := poScreenCenter;
    UiThemeManager().Subscribe(@MainForm.OnThemeChanged);

    MainForm.RootDock := TUiDockLayout.Create(MainForm);
    MainForm.RootDock.Parent := MainForm;
    MainForm.RootDock.Align := alClient;
    MainForm.RootDock.SetPadding(0);
    MainForm.RootDock.Gap := 0;

    MainForm.CmdBar := TFlatCommandBar.Create(MainForm.RootDock);
    MainForm.CmdBar.Parent := MainForm.RootDock;
    MainForm.CmdBar.AddAction(CMD_THEME_LIGHT, 'Light Theme', fiTheme);
    MainForm.CmdBar.AddAction(CMD_THEME_DARK, 'Office Dark Gray', fiTheme);
    MainForm.CmdBar.AddSeparator();
    MainForm.CmdBar.AddAction(CMD_ZOOM_IN, 'Zoom +', fiSearch);
    MainForm.CmdBar.AddAction(CMD_ZOOM_OUT, 'Zoom -', fiSearch);
    MainForm.CmdBar.AddAction(CMD_RESET_VIEW, 'Reset Pan/Zoom', fiHome);
    MainForm.CmdBar.AddSeparator();
    MainForm.CmdBar.AddAction(CMD_ADD_SAMPLE, 'Push Live Sample', fiPlay, True);
    MainForm.CmdBar.OnCommand := @MainForm.OnCommand;
    MainForm.RootDock.DockTop(MainForm.CmdBar, 40);

    MainForm.StatusStrip := TFlatStatusStrip.Create(MainForm.RootDock);
    MainForm.StatusStrip.Parent := MainForm.RootDock;
    MainForm.StatusStrip.LeftText := '6 Direct2D Controls | PushClip + UiResolveParentBg active';
    MainForm.StatusStrip.CenterText := 'Drag Scene to Pan & Scroll Mouse Wheel to Zoom';
    MainForm.StatusStrip.RightText := 'Theme: Light';
    MainForm.RootDock.DockBottom(MainForm.StatusStrip, 26);

    MainForm.Grid := TUiGridLayout.Create(MainForm.RootDock);
    MainForm.Grid.Parent := MainForm.RootDock;
    MainForm.Grid.Columns := 3;
    MainForm.Grid.SetColumnSpecs([1.2, 1.0, 1.0]);
    MainForm.Grid.SetRowSpecs([1.0, 0.9]);
    MainForm.Grid.GapX := 12;
    MainForm.Grid.GapY := 12;
    MainForm.Grid.Padding := 12;
    MainForm.RootDock.DockCenter(MainForm.Grid);

    MainForm.LineChart := TLineChart.Create(MainForm.Grid);
    MainForm.LineChart.Parent := MainForm.Grid;
    MainForm.LineChart.Title := 'Throughput (ops/s)';
    MainForm.LineChart.SetLabels(['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat']);
    MainForm.LineChart.AddSeries('Release', RGB(0, 120, 212), [42.0, 58.0, 64.0, 79.0, 88.0, 96.0], True);
    MainForm.LineChart.AddSeries('Debug', RGB(16, 185, 129), [28.0, 34.0, 39.0, 46.0, 52.0, 59.0], False);

    MainForm.BarChart := TBarChart.Create(MainForm.Grid);
    MainForm.BarChart.Parent := MainForm.Grid;
    MainForm.BarChart.Title := 'Library Unit Counts';
    MainForm.BarChart.AddBar('RTL', 23, RGB(15, 118, 110));
    MainForm.BarChart.AddBar('Stdlib', 67, RGB(37, 99, 235));
    MainForm.BarChart.AddBar('GUI', 19, RGB(217, 119, 6));
    MainForm.BarChart.AddBar('CoreUI', 4, RGB(124, 58, 237));
    MainForm.BarChart.AddBar('FlatUI', 3, RGB(0, 120, 212));

    MainForm.PieChart := TPieChart.Create(MainForm.Grid);
    MainForm.PieChart.Parent := MainForm.Grid;
    MainForm.PieChart.Title := 'Binary Size Share';
    MainForm.PieChart.CenterText := '2.8 MB';
    MainForm.PieChart.AddSlice('Code', 48, RGB(0, 120, 212));
    MainForm.PieChart.AddSlice('D2D UI', 24, RGB(16, 185, 129));
    MainForm.PieChart.AddSlice('Resources', 18, RGB(245, 158, 11));
    MainForm.PieChart.AddSlice('Metadata', 10, RGB(139, 92, 246));

    MainForm.Gauge := TGaugeControl.Create(MainForm.Grid);
    MainForm.Gauge.Parent := MainForm.Grid;
    MainForm.Gauge.Title := 'Compiler Speedup';
    MainForm.Gauge.UnitText := '%';
    MainForm.Gauge.Value := 78.0;

    MainForm.Sparkline := TSparkline.Create(MainForm.Grid);
    MainForm.Sparkline.Parent := MainForm.Grid;
    MainForm.Sparkline.SetValues([18.0, 24.0, 22.0, 35.0, 44.0, 40.0, 58.0, 62.0, 74.0, 78.0]);

    MainForm.Scene := TCanvas2DScene.Create(MainForm.Grid);
    MainForm.Scene.Parent := MainForm.Grid;
    MainForm.Scene.AddRoundRect(24.0, 28.0, 120.0, 48.0, 8.0, RGB(0, 120, 212), RGB(15, 23, 42), 'librtl.a');
    MainForm.Scene.AddRoundRect(184.0, 28.0, 120.0, 48.0, 8.0, RGB(124, 58, 237), RGB(15, 23, 42), 'libcoreui.a');
    MainForm.Scene.AddEllipse(244.0, 142.0, 68.0, 34.0, RGB(16, 185, 129), RGB(6, 78, 59), 'lib2dui.a');
    MainForm.Scene.AddLine(144.0, 52.0, 184.0, 52.0, RGB(100, 116, 139), 2.5);
    MainForm.Scene.AddLine(244.0, 76.0, 244.0, 108.0, RGB(100, 116, 139), 2.5);
    MainForm.Scene.OnNodeClick := @MainForm.OnNodeClick;

    MainForm.Grid.PlaceCell(MainForm.LineChart, 0, 0);
    MainForm.Grid.PlaceCell(MainForm.BarChart, 1, 0);
    MainForm.Grid.PlaceCell(MainForm.PieChart, 2, 0);
    MainForm.Grid.PlaceCell(MainForm.Gauge, 0, 1);
    MainForm.Grid.PlaceCell(MainForm.Sparkline, 1, 1);
    MainForm.Grid.PlaceCell(MainForm.Scene, 2, 1);
    MainForm.RootDock.Realign();

    if IsTest then
    begin
      MainForm.Show();
      Application.ProcessMessages();
      MainForm.Scene.ZoomBy(1.25);
      UiThemeManager().ApplyPreset(utOfficeDarkGray);
      Application.ProcessMessages();
      MainForm.Close();
    end
    else
    begin
      MainForm.Show();
      Application.Run();
    end;
  finally
    UiThemeManager().Unsubscribe(@MainForm.OnThemeChanged);
    MainForm.Free();
    ReleaseUiThemeManager();
  end;
end.
