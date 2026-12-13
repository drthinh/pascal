{$APPTYPE GUI}
{$R detail_card_frame.frm}
{
  Example 29: FlatUI Wave 3 Data Studio (flat.lists + Data.Sqlite + TFrame)
  Demonstrates:
  - flat.lists: TFlatDataGrid (sticky header, click sort, zebra stripes, fckBadge, fckProgress, FilterText, LoadFromSqlite),
                TFlatListBox (2-line cards, icons, badges, MultiSelect),
                TFlatTreeView (expand/collapse hierarchy, keyboard nav)
  - Embedded reusable TFrame compiled from detail_card_frame.frm via frm2pas v1.4.2
  - TFlatRibbon (QAT), TFlatStatusStrip (Zoom Slider), TFlatTextBox, TFlatSegmentedControl
}
program FlatUiDataStudio;

uses
  SysUtils,
  Data.Sqlite,
  gui.win32,
  gui.classes,
  gui.graphics,
  gui.controls,
  gui.forms,
  ui.theme,
  ui.layout,
  ui.widgets,
  flat.controls,
  flat.nav,
  flat.ribbon,
  flat.inputs,
  flat.overlays,
  flat.lists,
  detail_card_frame_ui;

const
  CMD_RELOAD_SQL = 101;
  CMD_EXPAND_ALL = 102;
  CMD_COLLAPSE   = 103;
  CMD_SORT_SCORE = 104;
  CMD_THEME_CLR  = 201;
  CMD_THEME_DRK  = 202;
  CMD_THEME_BLK  = 203;
  CMD_THEME_WHT  = 204;

type
  TDataStudioForm = class(TForm)
  public
    RootDock: TUiDockLayout;
    Ribbon: TFlatRibbon;
    StatusStrip: TFlatStatusStrip;
    MainSplit: TUiSplitLayout;
    LeftDock: TUiDockLayout;
    TreeHeader: TUiSectionHeader;
    LeftSplit: TUiSplitLayout;
    NavTree: TFlatTreeView;
    TaskList: TFlatListBox;
    CenterDock: TUiDockLayout;
    ToolbarFlex: TUiFlexLayout;
    TxtFilter: TFlatTextBox;
    SegView: TFlatSegmentedControl;
    RightSplit: TUiSplitLayout;
    DataGrid: TFlatDataGrid;
    DetailFrame: TDetailCardFrameBase;
    SqlGridProbe: TFlatDataGrid;

    FolderRootId: Int32;
    FolderCoreId: Int32;
    FolderFlatId: Int32;
    RowClicks: Int32;

    procedure InitStudio;
    procedure PopulateSampleData;
    procedure PopulateFromMemorySqlite(AGrid: TFlatDataGrid);
    procedure SyncInspectorFromRow(ARow: Int32);
    procedure ClearStudioEvents;
    procedure OnRibbonCmd(Sender: TObject; ACmdId: Int32);
    procedure OnTreeSelect(Sender: TObject; AIndex: Int32; const ATitle: string);
    procedure OnListSelect(Sender: TObject; AIndex: Int32; const ATitle: string);
    procedure OnFilterChange(Sender: TObject);
    procedure OnSegSelect(Sender: TObject; AIndex: Int32; const ATitle: string);
    procedure OnGridSelectRow(Sender: TObject; ARow: Int32);
    procedure OnGridSort(Sender: TObject; ACol: Int32; AAscending: Boolean);
    procedure OnStatusZoomChange(Sender: TObject);
    procedure OnThemeChanged(Sender: TObject);
  end;

procedure TDataStudioForm.PopulateSampleData;
var
  R: Int32;
begin
  NavTree.Clear();
  FolderRootId := NavTree.AddNode(-1, 'Pascal Win64 Workspace', fiFolder, '29');
  FolderCoreId := NavTree.AddNode(FolderRootId, 'Core Libraries', fiLayout, '3');
  NavTree.AddNode(FolderCoreId, 'librtl.a (23 units)', fiDoc, 'RTL', 1);
  NavTree.AddNode(FolderCoreId, 'libstdlib.a (67 units)', fiDoc, 'STD', 2);
  NavTree.AddNode(FolderCoreId, 'libgui.a (20 units)', fiDoc, 'GUI', 3);
  FolderFlatId := NavTree.AddNode(FolderRootId, 'FlatUI Wave 3', fiStar, '6');
  NavTree.AddNode(FolderFlatId, 'flat.controls.pas', fiEdit, '64i', 10);
  NavTree.AddNode(FolderFlatId, 'flat.inputs.pas', fiEdit, '7', 11);
  NavTree.AddNode(FolderFlatId, 'flat.overlays.pas', fiEdit, '4', 12);
  NavTree.AddNode(FolderFlatId, 'flat.lists.pas', fiTable, 'NEW', 13);

  TaskList.Clear();
  TaskList.AddItem('Direct2D Render Pass', 'Zero static GDI+ or D2D1 imports', fiPlay, 'PASS', fvSuccess, 1);
  TaskList.AddItem('SQLite Connector', 'LoadFromSqlite(:memory:) adapter ready', fiTable, 'DB', fvPrimary, 2);
  TaskList.AddItem('ARC Leak Detector', 'Automatic event cleanup on exit', fiCheck, '0 LEAK', fvSuccess, 3);
  TaskList.AddItem('Keyboard Navigation', 'Arrow / Home / End / PgUp / PgDn', fiSettings, 'UX', fvWarning, 4);

  DataGrid.ClearRows();
  DataGrid.ClearColumns();
  DataGrid.AddColumn('ID', 56, fckNumber, dtaRight);
  DataGrid.AddColumn('Module', 180, fckText, dtaLeft);
  DataGrid.AddColumn('Category', 125, fckText, dtaLeft);
  DataGrid.AddColumn('Status', 110, fckBadge, dtaCenter);
  DataGrid.AddColumn('Coverage', 165, fckProgress, dtaRight);

  R := DataGrid.AddRow(['101', 'flat.controls', 'Core Controls', 'Ready', '98'], 101);
  DataGrid.SetCellBadge(R, 3, 'Ready', fvSuccess);
  R := DataGrid.AddRow(['102', 'flat.nav', 'Navigation', 'Ready', '95'], 102);
  DataGrid.SetCellBadge(R, 3, 'Ready', fvSuccess);
  R := DataGrid.AddRow(['103', 'flat.ribbon', 'Office Shell', 'Active', '92'], 103);
  DataGrid.SetCellBadge(R, 3, 'Active', fvPrimary);
  R := DataGrid.AddRow(['104', 'flat.inputs', 'Form Inputs', 'Ready', '96'], 104);
  DataGrid.SetCellBadge(R, 3, 'Ready', fvSuccess);
  R := DataGrid.AddRow(['105', 'flat.overlays', 'Overlays', 'Beta', '88'], 105);
  DataGrid.SetCellBadge(R, 3, 'Beta', fvWarning);
  R := DataGrid.AddRow(['106', 'flat.lists', 'Data Views', 'New', '100'], 106);
  DataGrid.SetCellBadge(R, 3, 'New', fvPrimary);
  R := DataGrid.AddRow(['107', 'gui.d2d', 'Backend', 'Locked', '94'], 107);
  DataGrid.SetCellBadge(R, 3, 'Locked', fvSecondary);
  R := DataGrid.AddRow(['108', 'ui.layout', 'Responsive', 'Ready', '97'], 108);
  DataGrid.SetCellBadge(R, 3, 'Ready', fvSuccess);

  DataGrid.SelectedRow := 0;
  SyncInspectorFromRow(0);
end;

procedure TDataStudioForm.PopulateFromMemorySqlite(AGrid: TFlatDataGrid);
var
  Db: TSqliteDb;
begin
  if not IsSqliteAvailable() then
  begin
    AGrid.LoadFromSqlite(nil, 'SELECT 1');
    Exit;
  end;
  Db := TSqliteDb.Create();
  try
    Db.Open(':memory:');
    Db.Exec('CREATE TABLE metrics(id INTEGER, module TEXT, tier TEXT, pct INTEGER);');
    Db.Exec('INSERT INTO metrics VALUES (1, ''flat.lists'', ''Wave 3'', 100);');
    Db.Exec('INSERT INTO metrics VALUES (2, ''flat.inputs'', ''Wave 2'', 96);');
    Db.Exec('INSERT INTO metrics VALUES (3, ''flat.overlays'', ''Wave 2'', 88);');
    AGrid.LoadFromSqlite(Db, 'SELECT id, module, tier, pct FROM metrics ORDER BY id ASC');
    Db.Close();
  finally
    Db.Free();
  end;
end;

procedure TDataStudioForm.SyncInspectorFromRow(ARow: Int32);
var
  ModName, CatName, StatTxt, CovTxt: string;
  PctVal: Int32;
begin
  if (ARow < 0) or (ARow >= DataGrid.RowCount()) then Exit;
  ModName := DataGrid.GetCell(ARow, 1);
  CatName := DataGrid.GetCell(ARow, 2);
  StatTxt := DataGrid.GetCell(ARow, 3);
  CovTxt  := DataGrid.GetCell(ARow, 4);
  PctVal := StrToIntDef(CovTxt, 0);

  if Length(ModName) >= 2 then
    DetailFrame.RowAvatar.Initials := UpperCase(Copy(ModName, 0, 2))
  else
    DetailFrame.RowAvatar.Initials := 'FL';
  DetailFrame.RowInfo.ShowInfo(ModName + ' (' + StatTxt + ')',
    'Category: ' + CatName + ' | Coverage: ' + CovTxt + '% | Row Tag #' + IntToStr(DataGrid.GetRowTag(ARow)),
    fvPrimary);
  DetailFrame.RowProgress.Position := PctVal;
end;

procedure TDataStudioForm.OnRibbonCmd(Sender: TObject; ACmdId: Int32);
begin
  case ACmdId of
    CMD_THEME_CLR: UiThemeManager().ApplyPreset(utOfficeColorful);
    CMD_THEME_DRK: UiThemeManager().ApplyPreset(utOfficeDarkGray);
    CMD_THEME_BLK: UiThemeManager().ApplyPreset(utOfficeBlack);
    CMD_THEME_WHT: UiThemeManager().ApplyPreset(utOfficeWhite);
    CMD_RELOAD_SQL: PopulateSampleData();
    CMD_EXPAND_ALL: NavTree.ExpandAll();
    CMD_COLLAPSE:   NavTree.CollapseAll();
    CMD_SORT_SCORE: DataGrid.SortByColumn(4, False);
  end;
end;

procedure TDataStudioForm.OnTreeSelect(Sender: TObject; AIndex: Int32; const ATitle: string);
begin
  StatusStrip.LeftText := 'Tree: ' + ATitle + ' (Visible: ' + IntToStr(NavTree.VisibleCount()) + ')';
end;

procedure TDataStudioForm.OnListSelect(Sender: TObject; AIndex: Int32; const ATitle: string);
begin
  StatusStrip.LeftText := 'Queue Selected: ' + IntToStr(TaskList.SelectedCount()) + ' (' + ATitle + ')';
end;

procedure TDataStudioForm.OnFilterChange(Sender: TObject);
begin
  DataGrid.FilterText := TxtFilter.Text;
  StatusStrip.LeftText := 'Filtered rows: ' + IntToStr(DataGrid.VisibleRowCount()) + '/' + IntToStr(DataGrid.RowCount());
end;

procedure TDataStudioForm.OnSegSelect(Sender: TObject; AIndex: Int32; const ATitle: string);
begin
  case AIndex of
    0: DataGrid.FilterText := '';
    1: DataGrid.FilterText := 'Ready';
    2: DataGrid.FilterText := 'New';
  end;
  StatusStrip.LeftText := 'Filter Preset: ' + ATitle + ' (' + IntToStr(DataGrid.VisibleRowCount()) + ' rows)';
end;

procedure TDataStudioForm.OnGridSelectRow(Sender: TObject; ARow: Int32);
begin
  Inc(RowClicks);
  SyncInspectorFromRow(ARow);
end;

procedure TDataStudioForm.OnGridSort(Sender: TObject; ACol: Int32; AAscending: Boolean);
begin
  if AAscending then
    StatusStrip.LeftText := 'Sorted Col #' + IntToStr(ACol) + ' (Ascending)'
  else
    StatusStrip.LeftText := 'Sorted Col #' + IntToStr(ACol) + ' (Descending)';
end;

procedure TDataStudioForm.OnStatusZoomChange(Sender: TObject);
begin
  StatusStrip.CenterText := 'Zoom: ' + IntToStr(StatusStrip.ZoomPercent) + '% | Direct2D + SQLite';
end;

procedure TDataStudioForm.OnThemeChanged(Sender: TObject);
begin
  Self.Color := UiCurrentTheme().Background;
  StatusStrip.RightText := 'Theme: ' + UiCurrentTheme().Name;
  Self.Invalidate();
end;

procedure TDataStudioForm.InitStudio;
var
  TabData, TabTheme, G1, G2, G3: Int32;
begin
  Self.Caption := 'Example 29 — FlatUI Wave 3 Data Studio (DataGrid, ListBox, TreeView + TFrame)';
  Self.Width := 1100;
  Self.Height := 700;
  Self.Color := UiCurrentTheme().Background;
  Self.Position := poScreenCenter;
  UiThemeManager().Subscribe(@Self.OnThemeChanged);

  RootDock := TUiDockLayout.Create(Self);
  RootDock.Parent := Self;
  RootDock.Align := alClient;
  RootDock.SetPadding(0);
  RootDock.Gap := 0;

  Ribbon := TFlatRibbon.Create(RootDock);
  Ribbon.Parent := RootDock;
  Ribbon.FileLabel := 'Data';
  Ribbon.AddQuickAction(CMD_RELOAD_SQL, fiRefresh, 'Reload Dataset');
  Ribbon.AddQuickAction(CMD_SORT_SCORE, fiFilter, 'Top Coverage');
  Ribbon.AddQuickAction(CMD_EXPAND_ALL, fiChevronDown, 'Expand Tree');
  Ribbon.AddQuickAction(CMD_COLLAPSE, fiChevronRight, 'Collapse Tree');

  TabData := Ribbon.AddTab('Explorer & Data');
  G1 := Ribbon.AddGroup(TabData, 'Dataset');
  Ribbon.AddLargeButton(TabData, G1, CMD_RELOAD_SQL, 'Reload', fiRefresh);
  Ribbon.AddLargeButton(TabData, G1, CMD_SORT_SCORE, 'Sort %', fiChart);
  G2 := Ribbon.AddGroup(TabData, 'Tree Nodes');
  Ribbon.AddSmallButton(TabData, G2, CMD_EXPAND_ALL, 'Expand All', fiChevronDown);
  Ribbon.AddSmallButton(TabData, G2, CMD_COLLAPSE, 'Collapse All', fiChevronRight);

  TabTheme := Ribbon.AddTab('Office 2019 Themes');
  G3 := Ribbon.AddGroup(TabTheme, 'Theme');
  Ribbon.AddLargeButton(TabTheme, G3, CMD_THEME_CLR, 'Colorful', fiTheme);
  Ribbon.AddSmallButton(TabTheme, G3, CMD_THEME_DRK, 'Dark Gray', fiEye);
  Ribbon.AddSmallButton(TabTheme, G3, CMD_THEME_BLK, 'Black', fiStar);
  Ribbon.AddSmallButton(TabTheme, G3, CMD_THEME_WHT, 'White', fiGlobe);
  Ribbon.OnCommand := @Self.OnRibbonCmd;
  RootDock.DockTop(Ribbon, 126);

  StatusStrip := TFlatStatusStrip.Create(RootDock);
  StatusStrip.Parent := RootDock;
  StatusStrip.LeftText := 'Wave 3 Data Studio Ready';
  StatusStrip.CenterText := 'Zoom: 100% | Direct2D + SQLite';
  StatusStrip.RightText := 'Theme: Office Colorful';
  StatusStrip.ShowZoom := True;
  StatusStrip.ZoomPercent := 100;
  StatusStrip.OnZoomChange := @Self.OnStatusZoomChange;
  RootDock.DockBottom(StatusStrip, 28);

  MainSplit := TUiSplitLayout.Create(RootDock);
  MainSplit.Parent := RootDock;
  MainSplit.Orientation := uoHorizontal;
  MainSplit.Ratio := 0.28;
  MainSplit.MinPane1 := 240;
  MainSplit.MinPane2 := 540;
  RootDock.DockCenter(MainSplit);

  { Left Pane: TFlatTreeView + MultiSelect TFlatListBox }
  LeftDock := TUiDockLayout.Create(MainSplit.Pane1);
  LeftDock.Parent := MainSplit.Pane1;
  LeftDock.Align := alClient;
  LeftDock.SetPadding(10);
  LeftDock.Gap := 8;

  TreeHeader := TUiSectionHeader.Create(LeftDock);
  TreeHeader.Parent := LeftDock;
  TreeHeader.Title := 'Workspace & Pipeline';
  TreeHeader.Subtitle := 'TFlatTreeView + MultiSelect TFlatListBox';
  LeftDock.DockTop(TreeHeader, 48);

  LeftSplit := TUiSplitLayout.Create(LeftDock);
  LeftSplit.Parent := LeftDock;
  LeftSplit.Orientation := uoVertical;
  LeftSplit.Ratio := 0.52;
  LeftSplit.MinPane1 := 140;
  LeftSplit.MinPane2 := 140;
  LeftDock.DockCenter(LeftSplit);

  NavTree := TFlatTreeView.Create(LeftSplit.Pane1);
  NavTree.Parent := LeftSplit.Pane1;
  NavTree.Align := alClient;
  NavTree.OnSelect := @Self.OnTreeSelect;

  TaskList := TFlatListBox.Create(LeftSplit.Pane2);
  TaskList.Parent := LeftSplit.Pane2;
  TaskList.Align := alClient;
  TaskList.MultiSelect := True;
  TaskList.OnSelect := @Self.OnListSelect;

  { Right Pane: Filter Bar + TFlatDataGrid + Embedded .frm TFrame }
  CenterDock := TUiDockLayout.Create(MainSplit.Pane2);
  CenterDock.Parent := MainSplit.Pane2;
  CenterDock.Align := alClient;
  CenterDock.SetPadding(10);
  CenterDock.Gap := 10;

  ToolbarFlex := TUiFlexLayout.Create(CenterDock);
  ToolbarFlex.Parent := CenterDock;
  ToolbarFlex.Direction := uoHorizontal;
  ToolbarFlex.Gap := 10;

  TxtFilter := TFlatTextBox.Create(ToolbarFlex);
  TxtFilter.Parent := ToolbarFlex;
  TxtFilter.Placeholder := 'Filter grid rows (e.g. flat, Ready, Beta)...';
  TxtFilter.Icon := fiSearch;
  TxtFilter.ShowClearButton := True;
  TxtFilter.OnChange := @Self.OnFilterChange;

  SegView := TFlatSegmentedControl.Create(ToolbarFlex);
  SegView.Parent := ToolbarFlex;
  SegView.AddSegment('All', fiTable);
  SegView.AddSegment('Ready', fiCheck);
  SegView.AddSegment('New', fiStar);
  SegView.OnSelect := @Self.OnSegSelect;

  ToolbarFlex.AddFlex(TxtFilter, 1.0);
  ToolbarFlex.AddFixed(SegView, 260);
  CenterDock.DockTop(ToolbarFlex, 34);

  RightSplit := TUiSplitLayout.Create(CenterDock);
  RightSplit.Parent := CenterDock;
  RightSplit.Orientation := uoVertical;
  RightSplit.Ratio := 0.66;
  RightSplit.MinPane1 := 140;
  RightSplit.MinPane2 := 124;
  CenterDock.DockCenter(RightSplit);

  DataGrid := TFlatDataGrid.Create(RightSplit.Pane1);
  DataGrid.Parent := RightSplit.Pane1;
  DataGrid.Align := alClient;
  DataGrid.OnSelectRow := @Self.OnGridSelectRow;
  DataGrid.OnSort := @Self.OnGridSort;

  DetailFrame := TDetailCardFrameBase.Create(RightSplit.Pane2);
  DetailFrame.Parent := RightSplit.Pane2;
  DetailFrame.Align := alClient;

  SqlGridProbe := TFlatDataGrid.Create(Self);
  SqlGridProbe.Parent := nil;
  SqlGridProbe.Visible := False;

  PopulateSampleData();
  RootDock.Realign();
end;

procedure TDataStudioForm.ClearStudioEvents;
begin
  UiThemeManager().Unsubscribe(@Self.OnThemeChanged);
  if Ribbon <> nil then Ribbon.OnCommand := nil;
  if StatusStrip <> nil then StatusStrip.OnZoomChange := nil;
  if NavTree <> nil then NavTree.OnSelect := nil;
  if TaskList <> nil then TaskList.OnSelect := nil;
  if TxtFilter <> nil then TxtFilter.OnChange := nil;
  if SegView <> nil then SegView.OnSelect := nil;
  if DataGrid <> nil then
  begin
    DataGrid.OnSelectRow := nil;
    DataGrid.OnSort := nil;
  end;
end;

procedure RunApp;
var
  F: TDataStudioForm;
  IsTest: Boolean;
  AllNodes, VisAll, VisCol, VisRows, MultiCnt, SX, SY1, SY2: Int32;
  WinRc, WorkRc: TRect;
  Pt: TPoint;
  LParamPt: Int64;
begin
  IsTest := CmdLineHasArg('--test');
  UiThemeManager().ApplyPreset(utOfficeColorful);

  F := TDataStudioForm.Create(nil);
  try
    F.InitStudio();
    if IsTest then
    begin
      F.Show();
      Application.ProcessMessages();

      { 0. Work-area fit check on Show (HiDPI protection) }
      GetWindowRect(F.Handle, @WinRc);
      if SystemParametersInfoW(SPI_GETWORKAREA, 0, @WorkRc, 0) <> 0 then
      begin
        if (WinRc.Top < WorkRc.Top) or (WinRc.Bottom > WorkRc.Bottom) or
           (WinRc.Left < WorkRc.Left) or (WinRc.Right > WorkRc.Right) then
          Halt(25);
      end;

      { 1. TreeView checks }
      AllNodes := F.NavTree.NodeCount();
      VisAll := F.NavTree.VisibleCount();
      if (AllNodes < 8) or (VisAll <> AllNodes) then Halt(10);
      F.NavTree.CollapseAll();
      VisCol := F.NavTree.VisibleCount();
      if VisCol >= VisAll then Halt(11);
      F.NavTree.ExpandAll();
      if F.NavTree.VisibleCount() <> VisAll then Halt(12);

      { 2. ListBox MultiSelect checks }
      F.TaskList.SetSelected(0, True);
      F.TaskList.SetSelected(1, True);
      MultiCnt := F.TaskList.SelectedCount();
      if MultiCnt < 2 then Halt(13);

      { 3. DataGrid sorting & filtering checks }
      if F.DataGrid.RowCount() <> 8 then Halt(14);
      F.DataGrid.SortByColumn(4, False); { Descending Coverage -> 100 first }
      if F.DataGrid.GetCell(0, 4) <> '100' then Halt(15);
      F.DataGrid.FilterText := 'Ready';
      VisRows := F.DataGrid.VisibleRowCount();
      if (VisRows <= 0) or (VisRows >= 8) then Halt(16);
      F.DataGrid.FilterText := '';
      if F.DataGrid.VisibleRowCount() <> 8 then Halt(17);

      { 4. SQLite adapter + TFrame inspector check }
      F.PopulateFromMemorySqlite(F.SqlGridProbe);
      F.DataGrid.SelectedRow := 2;
      if F.DetailFrame.RowProgress.Position <= 0 then Halt(18);

      { 5. Theme switch check }
      UiThemeManager().ApplyPreset(utOfficeDarkGray);
      Application.ProcessMessages();
      UiThemeManager().ApplyPreset(utOfficeColorful);
      Application.ProcessMessages();

      { 6. Resize & anti-clipping verification }
      F.Width := 900; F.Height := 620;
      Application.ProcessMessages();
      if (F.DataGrid.Width <= 100) or (F.DataGrid.Height < 100) then Halt(20);
      if F.DetailFrame.Height < 100 then Halt(21);
      if F.DetailFrame.Width > F.CenterDock.ClientWidth then Halt(22);
      if (F.TxtFilter.EditControl.Left + F.TxtFilter.EditControl.Width > F.TxtFilter.ClientWidth) or
         (F.TxtFilter.EditControl.Top + F.TxtFilter.EditControl.Height > F.TxtFilter.ClientHeight) then Halt(23);

      { 7. Precision mouse-wheel & draggable scrollbar checks at 900x620 }
      Pt.X := F.DataGrid.ScaleValue(40);
      Pt.Y := F.DataGrid.ScaleValue(60);
      ClientToScreen(F.DataGrid.Handle, @Pt);
      LParamPt := Int64((UInt32(Pt.X) and $FFFF) or (UInt32(Pt.Y) shl 16));
      SendMessageW(F.DataGrid.Handle, WM_MOUSEWHEEL, UInt64(UInt16(Int16(-60))) shl 16, LParamPt);
      Pt.X := F.NavTree.ScaleValue(40);
      Pt.Y := F.NavTree.ScaleValue(40);
      ClientToScreen(F.NavTree.Handle, @Pt);
      LParamPt := Int64((UInt32(Pt.X) and $FFFF) or (UInt32(Pt.Y) shl 16));
      SendMessageW(F.NavTree.Handle, WM_MOUSEWHEEL, UInt64(UInt16(Int16(-60))) shl 16, LParamPt);
      if (F.DataGrid.ScrollY <= 0) or (F.NavTree.ScrollY <= 0) then Halt(26);

      SendMessageW(F.DataGrid.Handle, WM_MOUSEWHEEL, UInt64(UInt16(Int16(240))) shl 16, LParamPt);
      SendMessageW(F.NavTree.Handle, WM_MOUSEWHEEL, UInt64(UInt16(Int16(240))) shl 16, LParamPt);
      if (F.DataGrid.ScrollY <> 0) or (F.NavTree.ScrollY <> 0) then Halt(27);

      SX := F.DataGrid.ScaleValue(F.DataGrid.ClientWidth - 6);
      SY1 := F.DataGrid.ScaleValue(F.DataGrid.HeaderHeight + 14);
      SY2 := F.DataGrid.ScaleValue(F.DataGrid.ClientHeight - 16);
      SendMessageW(F.DataGrid.Handle, WM_LBUTTONDOWN, 1,
        Int64((UInt32(SX) and $FFFF) or (UInt32(SY1) shl 16)));
      SendMessageW(F.DataGrid.Handle, WM_MOUSEMOVE, 1,
        Int64((UInt32(SX) and $FFFF) or (UInt32(SY2) shl 16)));
      SendMessageW(F.DataGrid.Handle, WM_LBUTTONUP, 0,
        Int64((UInt32(SX) and $FFFF) or (UInt32(SY2) shl 16)));
      if F.DataGrid.ScrollY <= 0 then Halt(28);

      F.Width := 1180; F.Height := 740;
      Application.ProcessMessages();
      if (F.DataGrid.Width <= 100) or (F.DataGrid.Height < 140) or
         (F.DetailFrame.Width > F.CenterDock.ClientWidth) then Halt(24);

      F.Width := 1100; F.Height := 700;
      Application.ProcessMessages();

      F.Hide();
      F.ClearStudioEvents();
      WriteLn('FLATUI_DATA_STUDIO_OK nodes=', AllNodes, ' multi=', MultiCnt, ' filter=', VisRows, ' sql_rows=', F.SqlGridProbe.RowCount());
    end
    else
    begin
      F.Show();
      Application.MainForm := F;
      Application.Run();
      F.ClearStudioEvents();
    end;
  finally
    F.ClearStudioEvents();
    F.Free();
    ReleaseUiThemeManager();
  end;
end;

begin
  Application.Initialize();
  Application.Title := 'FlatUI Wave 3 Data Studio';
  RunApp();
end.
