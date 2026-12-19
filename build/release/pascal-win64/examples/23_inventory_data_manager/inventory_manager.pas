{$APPTYPE GUI}
{
  Example 23: Inventory Data Manager (libgui.a + libcoreui.a + Data.Sqlite fallback)
  Uses: TUiDockLayout, TUiSplitLayout, TUiGridLayout, TUiFormLayout, TUiKpiTile,
        TStringGrid, TValueListEditor, TMaskEdit, TDateTimePicker, TSpinEdit, TComboBox, Data.Sqlite.
}
program InventoryDataManagerApp;

uses
  SysUtils,
  Data.Sqlite,
  gui.win32,
  gui.classes,
  gui.graphics,
  gui.controls,
  gui.stdctrls,
  gui.extctrls,
  gui.grids,
  gui.comctrls,
  gui.forms,
  gui.mask,
  ui.theme,
  ui.layout,
  ui.widgets;

type
  TInventoryForm = class (TForm)
  public
    RootDock: TUiDockLayout;
    KpiGrid: TUiGridLayout;
    KpiItems, KpiStock, KpiEngine: TUiKpiTile;
    TopFilterBar: TUiFlexLayout;
    EdSearch: TEdit;
    BtnAddRow: TButton;
    BtnCsv: TButton;
    SplitMain: TUiSplitLayout;
    InvGrid: TStringGrid;
    RightStack: TUiStackLayout;
    EntryForm: TUiFormLayout;
    EdSku: TMaskEdit;
    EdName: TEdit;
    CboCat: TComboBox;
    SpinQty: TSpinEdit;
    DtRestock: TDateTimePicker;
    VleDetail: TValueListEditor;
    ExportCsvText: string;

    procedure BuildUi;
    procedure ClearEvents;
    procedure SeedData;
    procedure RefreshKpis;
    procedure AddItemRow(const ASku, AName, ACat: string; AQty: Int32; const ADate: string);
    procedure HandleAddClick(Sender: TObject);
    procedure HandleCsvClick(Sender: TObject);
    procedure HandleGridSelect(Sender: TObject; ACol, ARow: Int32; var CanSelect: Boolean);
  end;

procedure TInventoryForm.BuildUi;
begin
  Width := 980;
  Height := 640;
  Position := poScreenCenter;
  Caption := 'Inventory Data Manager — TStringGrid + TUiFormLayout + Data.Sqlite';

  RootDock := TUiDockLayout.Create(Self);
  RootDock.Parent := Self;
  RootDock.Align := alClient;
  RootDock.SetPadding(10);
  RootDock.Gap := 10;

  KpiGrid := TUiGridLayout.Create(Self);
  KpiGrid.Parent := RootDock;
  KpiGrid.Height := 86;
  KpiGrid.Columns := 3;
  KpiGrid.SetColumnSpecs([1.0, 1.0, 1.0]);
  KpiGrid.GapX := 10;

  KpiItems := TUiKpiTile.Create(Self); KpiItems.Parent := KpiGrid;
  KpiItems.Title := 'Total SKUs'; KpiItems.ValueText := '0'; KpiItems.DeltaText := 'Catalog';
  KpiGrid.PlaceCell(KpiItems, 0, 0);

  KpiStock := TUiKpiTile.Create(Self); KpiStock.Parent := KpiGrid;
  KpiStock.Title := 'Total Units'; KpiStock.ValueText := '0'; KpiStock.DeltaText := 'Warehouse A';
  KpiGrid.PlaceCell(KpiStock, 1, 0);

  KpiEngine := TUiKpiTile.Create(Self); KpiEngine.Parent := KpiGrid;
  KpiEngine.Title := 'Backend';
  if IsSqliteAvailable() then KpiEngine.ValueText := 'SQLite3' else KpiEngine.ValueText := 'In-Memory';
  KpiEngine.DeltaText := 'Data.Sqlite';
  KpiGrid.PlaceCell(KpiEngine, 2, 0);

  RootDock.DockTop(KpiGrid);

  TopFilterBar := TUiFlexLayout.Create(Self);
  TopFilterBar.Parent := RootDock;
  TopFilterBar.Height := 34;
  TopFilterBar.Gap := 8;

  EdSearch := TEdit.Create(Self); EdSearch.Parent := TopFilterBar; EdSearch.TextHint := 'Quick note / filter...';
  TopFilterBar.AddFlex(EdSearch, 1.0);

  BtnAddRow := TButton.Create(Self); BtnAddRow.Parent := TopFilterBar; BtnAddRow.Caption := 'Add SKU';
  BtnAddRow.OnClick := @Self.HandleAddClick;
  TopFilterBar.AddFixed(BtnAddRow, 100);

  BtnCsv := TButton.Create(Self); BtnCsv.Parent := TopFilterBar; BtnCsv.Caption := 'Build CSV';
  BtnCsv.OnClick := @Self.HandleCsvClick;
  TopFilterBar.AddFixed(BtnCsv, 100);

  RootDock.DockTop(TopFilterBar);

  SplitMain := TUiSplitLayout.Create(Self);
  SplitMain.Parent := RootDock;
  SplitMain.Orientation := uoHorizontal;
  SplitMain.Ratio := 0.58;

  InvGrid := TStringGrid.Create(Self);
  InvGrid.Parent := SplitMain.Pane1;
  InvGrid.Align := alClient;
  InvGrid.ColCount := 5;
  InvGrid.RowCount := 1;
  InvGrid.FixedCols := 0;
  InvGrid.FixedRows := 1;
  InvGrid.SetColWidth(0, 90);
  InvGrid.SetColWidth(1, 150);
  InvGrid.SetColWidth(2, 100);
  InvGrid.SetColWidth(3, 65);
  InvGrid.SetColWidth(4, 95);
  InvGrid.SetCell(0, 0, 'SKU');
  InvGrid.SetCell(1, 0, 'Product Name');
  InvGrid.SetCell(2, 0, 'Category');
  InvGrid.SetCell(3, 0, 'Qty');
  InvGrid.SetCell(4, 0, 'Restocked');
  InvGrid.OnSelectCell := @Self.HandleGridSelect;

  RightStack := TUiStackLayout.Create(Self);
  RightStack.Parent := SplitMain.Pane2;
  RightStack.Align := alClient;
  RightStack.Orientation := uoVertical;
  RightStack.SetPadding(8);
  RightStack.Gap := 10;

  EntryForm := TUiFormLayout.Create(Self);
  EntryForm.Parent := RightStack;
  EntryForm.LabelWidth := 95;
  EntryForm.SetPadding(4);

  EdSku := TMaskEdit.Create(Self); EdSku.Parent := EntryForm; EdSku.EditMask := 'AA-0000'; EdSku.Text := 'HW-1042';
  EdName := TEdit.Create(Self); EdName.Parent := EntryForm; EdName.Text := 'NVMe SSD 1TB';
  CboCat := TComboBox.Create(Self); CboCat.Parent := EntryForm;
  CboCat.Items.Add('Storage'); CboCat.Items.Add('Display'); CboCat.Items.Add('Network');
  CboCat.ItemIndex := 0;
  SpinQty := TSpinEdit.Create(Self); SpinQty.Parent := EntryForm; SpinQty.MinValue := 0; SpinQty.MaxValue := 9999; SpinQty.Value := 24;
  DtRestock := TDateTimePicker.Create(Self); DtRestock.Parent := EntryForm; DtRestock.SetDate(2026, 12, 14);

  EntryForm.AddRow('SKU Mask:', EdSku, 26);
  EntryForm.AddRow('Product:', EdName, 26);
  EntryForm.AddRow('Category:', CboCat, 26);
  EntryForm.AddRow('Quantity:', SpinQty, 26);
  EntryForm.AddRow('Restock Date:', DtRestock, 26);
  EntryForm.Height := EntryForm.RequiredHeight() + 6;

  VleDetail := TValueListEditor.Create(Self);
  VleDetail.Parent := RightStack;
  VleDetail.Height := 160;
  VleDetail.KeyTitle := 'Selected Field';
  VleDetail.ValueTitle := 'Value';

  RootDock.DockCenter(SplitMain);
  SeedData();
  Realign();
end;

procedure TInventoryForm.ClearEvents;
begin
  BtnAddRow.OnClick := nil;
  BtnCsv.OnClick := nil;
  InvGrid.OnSelectCell := nil;
end;

procedure TInventoryForm.AddItemRow(const ASku, AName, ACat: string; AQty: Int32; const ADate: string);
var
  R: Int32;
begin
  R := InvGrid.RowCount;
  InvGrid.RowCount := R + 1;
  InvGrid.SetCell(0, R, ASku);
  InvGrid.SetCell(1, R, AName);
  InvGrid.SetCell(2, R, ACat);
  InvGrid.SetCell(3, R, IntToStr(AQty));
  InvGrid.SetCell(4, R, ADate);
  RefreshKpis();
end;

procedure TInventoryForm.SeedData;
var
  Db: TSqliteDb;
  St: TSqliteStmt;
begin
  if IsSqliteAvailable() then
  begin
    Db := TSqliteDb.Create();
    try
      Db.Open(':memory:');
      Db.Exec('CREATE TABLE inv (sku TEXT, name TEXT, cat TEXT, qty INT, dt TEXT);');
      Db.Exec('INSERT INTO inv VALUES ("ST-0101","NVMe 2TB","Storage",35,"2026-12-10");');
      Db.Exec('INSERT INTO inv VALUES ("DP-0205","27in 4K IPS","Display",14,"2026-12-12");');
      Db.Exec('INSERT INTO inv VALUES ("NW-0318","WiFi 7 Router","Network",22,"2026-12-14");');
      St := Db.Prepare('SELECT sku, name, cat, qty, dt FROM inv;');
      try
        while St.Step() do
          AddItemRow(St.ColumnText(0), St.ColumnText(1), St.ColumnText(2), Int32(St.ColumnInt64(3)), St.ColumnText(4));
      finally
        St.FinalizeStmt();
        St.Free();
      end;
      Db.Close();
    finally
      Db.Free();
    end;
  end
  else
  begin
    AddItemRow('ST-0101', 'NVMe 2TB', 'Storage', 35, '2026-12-10');
    AddItemRow('DP-0205', '27in 4K IPS', 'Display', 14, '2026-12-12');
    AddItemRow('NW-0318', 'WiFi 7 Router', 'Network', 22, '2026-12-14');
  end;
  InvGrid.MoveSel(0, 1);
end;

procedure TInventoryForm.RefreshKpis;
var
  R, Total: Int32;
begin
  Total := 0;
  for R := 1 to InvGrid.RowCount - 1 do
    Total := Total + StrToIntDef(InvGrid.GetCell(3, R), 0);
  KpiItems.ValueText := IntToStr(InvGrid.RowCount - 1);
  KpiStock.ValueText := IntToStr(Total);
end;

procedure TInventoryForm.HandleAddClick(Sender: TObject);
var
  CatS: string;
begin
  CatS := CboCat.Items.GetString(CboCat.ItemIndex);
  if CatS = '' then CatS := 'Storage';
  AddItemRow(EdSku.Text, EdName.Text, CatS, SpinQty.Value, DtRestock.GetDateText());
end;

procedure TInventoryForm.HandleCsvClick(Sender: TObject);
var
  R, C: Int32;
  S: string;
begin
  S := '';
  for R := 0 to InvGrid.RowCount - 1 do
  begin
    for C := 0 to InvGrid.ColCount - 1 do
    begin
      if C > 0 then S := S + ',';
      S := S + InvGrid.GetCell(C, R);
    end;
    S := S + #13#10;
  end;
  ExportCsvText := S;
end;

procedure TInventoryForm.HandleGridSelect(Sender: TObject; ACol, ARow: Int32; var CanSelect: Boolean);
begin
  if ARow < 1 then Exit;
  VleDetail.SetValue('SKU', InvGrid.GetCell(0, ARow));
  VleDetail.SetValue('Product', InvGrid.GetCell(1, ARow));
  VleDetail.SetValue('Category', InvGrid.GetCell(2, ARow));
  VleDetail.SetValue('Qty', InvGrid.GetCell(3, ARow));
  VleDetail.SetValue('Date', InvGrid.GetCell(4, ARow));
end;

procedure RunApp;
var
  F: TInventoryForm;
  IsTest: Boolean;
begin
  IsTest := CmdLineHasArg('--test');
  F := TInventoryForm.Create(nil);
  try
    F.BuildUi();
    if IsTest then
    begin
      F.Show();
      Application.ProcessMessages();
      F.HandleAddClick(nil);
      F.HandleCsvClick(nil);
      if (F.InvGrid.RowCount <> 5) or (Length(F.ExportCsvText) < 40) then
      begin
        WriteLn('FAIL: inventory_manager self-test');
        Halt(1);
      end;
      F.Hide();
      F.ClearEvents();
      WriteLn('INVENTORY_OK rows=', F.InvGrid.RowCount - 1, ' total=', F.KpiStock.ValueText);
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
  Application.Title := 'Inventory Data Manager';
  RunApp();
end.
