{$APPTYPE GUI}
program TestDb;

uses
  SysUtils,
  Data.Sqlite,
  gui.win32,
  gui.classes,
  gui.controls,
  gui.stdctrls,
  gui.forms,
  db.core,
  db.mem,
  db.sqlite,
  db.controls,
  db;

procedure AssertTrue(ACond: Boolean; const AMsg: string);
begin
  if not ACond then
    raise Exception.Create('ASSERT FAILED: ' + AMsg);
end;

procedure AssertEqStr(const AExpected, AActual, AMsg: string);
begin
  if AExpected <> AActual then
    raise Exception.Create(AMsg + ': expected "' + AExpected + '", got "' + AActual + '"');
end;

procedure AssertEqInt(AExpected, AActual: Int64; const AMsg: string);
begin
  if AExpected <> AActual then
    raise Exception.Create(AMsg + ': expected ' + IntToStr(AExpected) +
      ', got ' + IntToStr(AActual));
end;

procedure TestDatasetCore;
var
  DS: TMemDataset;
  RaisedReq: Boolean;
  CsvTxt: string;
  DS2: TMemDataset;
  SqliteDb: TSqliteDb;
  SqDS: TSqliteDataset;
begin
  DS := TMemDataset.Create(nil);
  try
    DS.AddField('id', ftInteger, 0, True, 'ID');
    DS.AddField('name', ftString, 80, True, 'Full Name');
    DS.AddField('score', ftFloat, 0, False, 'Score');
    DS.AddField('active', ftBoolean, 0, False, 'Active');
    DS.Open();
    AssertTrue(DS.Active, 'DS active');
    AssertTrue(DS.IsEmpty(), 'DS initially empty');

    DS.Append();
    DS.FieldByName('id').AsInteger := 10;
    DS.FieldByName('name').AsString := 'Alice';
    DS.FieldByName('score').AsFloat := 92.5;
    DS.FieldByName('active').AsBoolean := True;
    DS.Post();

    DS.Append();
    DS.FieldByName('id').AsInteger := 2;
    DS.FieldByName('name').AsString := 'Bob';
    DS.FieldByName('score').AsFloat := 81.0;
    DS.FieldByName('active').AsBoolean := False;
    DS.Post();

    DS.Append();
    DS.FieldByName('id').AsInteger := 5;
    DS.FieldByName('name').AsString := 'Charlie';
    DS.FieldByName('score').AsFloat := 97.25;
    DS.FieldByName('active').AsBoolean := True;
    DS.Post();

    AssertEqInt(3, DS.RecordCount(), 'RecordCount after 3 appends');

    { Numeric sort ascending vs descending }
    DS.SortByField('id', True);
    DS.First();
    AssertEqInt(2, DS.FieldByName('id').AsInteger, 'Sort id asc [0]');
    DS.Next();
    AssertEqInt(5, DS.FieldByName('id').AsInteger, 'Sort id asc [1]');
    DS.Last();
    AssertEqInt(10, DS.FieldByName('id').AsInteger, 'Sort id asc last');
    AssertTrue(DS.Eof, 'At Eof after Last');
    DS.Prior();
    AssertEqInt(5, DS.FieldByName('id').AsInteger, 'After Prior');
    AssertTrue(not DS.Bof, 'Not Bof in middle');

    { Edit & Cancel rollback }
    DS.Edit();
    DS.FieldByName('name').AsString := 'TEMP_MODIFIED';
    DS.Cancel();
    AssertEqStr('Charlie', DS.FieldByName('name').AsString, 'Cancel restored name');

    { Locate }
    AssertTrue(DS.Locate('name', 'alice', True), 'Locate case-insensitive Alice');
    AssertEqInt(10, DS.FieldByName('id').AsInteger, 'Located Alice id=10');
    AssertTrue(not DS.Locate('name', 'Nobody', True), 'Locate miss returns False');
    AssertEqInt(10, DS.FieldByName('id').AsInteger, 'Cursor unchanged on failed Locate');

    { Filter }
    DS.FilterField := 'name';
    DS.FilterText := 'li';
    DS.Filtered := True;
    AssertEqInt(2, DS.RecordCount(), 'Filter "li" matches Alice and Charlie');
    DS.Filtered := False;
    AssertEqInt(3, DS.RecordCount(), 'Unfiltered count restored');

    { Required field validation }
    RaisedReq := False;
    DS.Append();
    DS.FieldByName('id').AsInteger := 99;
    try
      DS.Post();
    except
      on E: Exception do
      begin
        RaisedReq := True;
        DS.Cancel();
      end;
    end;
    AssertTrue(RaisedReq, 'Required field raised exception on Post');
    AssertEqInt(3, DS.RecordCount(), 'Count unchanged after failed Required Post');

    { Delete middle record }
    AssertTrue(DS.Locate('id', '5', False), 'Locate id=5 before Delete');
    DS.Delete();
    AssertEqInt(2, DS.RecordCount(), 'RecordCount after Delete');

    { Hash index O(1) lookup + dirty rebuild after edit/delete }
    DS.BuildIndex('name');
    AssertTrue(DS.HasIndex() and (DS.IndexedField() = 'name'), 'BuildIndex metadata');
    AssertTrue(DS.LocateIndexed('name', 'ALICE'), 'LocateIndexed exact/CI Alice');
    AssertEqInt(10, DS.FieldByName('id').AsInteger, 'LocateIndexed Alice id=10');
    DS.Edit();
    DS.FieldByName('name').AsString := 'Alice Updated';
    DS.Post();
    AssertTrue(not DS.LocateIndexed('name', 'Alice'), 'Old indexed value removed after Edit');
    AssertTrue(DS.LocateIndexed('name', 'alice updated'), 'New indexed value found after Edit');

    { CSV round-trip }
    CsvTxt := DS.SaveToCsv(',');
    DS2 := TMemDataset.Create(nil);
    try
      DS2.LoadFromCsv(CsvTxt, True, ',');
      AssertEqInt(2, DS2.RecordCount(), 'CSV loaded 2 rows');
      AssertEqInt(4, DS2.FieldCount(), 'CSV loaded 4 fields');
    finally
      DS2.Free();
    end;

    { Optional SQLite in-memory bridge & TSqliteDataset CRUD if sqlite3.dll is available }
    if IsSqliteAvailable() then
    begin
      SqliteDb := TSqliteDb.Create();
      try
        SqliteDb.Open(':memory:');
        SqliteDb.Exec('CREATE TABLE items (id INTEGER PRIMARY KEY AUTOINCREMENT, title TEXT);');
        SqliteDb.Exec('INSERT INTO items (title) VALUES (''Alpha''), (''Beta'');');
        DS2 := TMemDataset.Create(nil);
        try
          AssertEqInt(2, DS2.LoadFromSqlite(SqliteDb, 'SELECT id, title FROM items ORDER BY id'),
            'LoadFromSqlite row count');
          AssertEqStr('Beta', DS2.GetRowFieldValue(1, 1), 'SQLite row 1 col 1');
        finally
          DS2.Free();
        end;

        SqDS := TSqliteDataset.Create(nil);
        try
          SqDS.Database := SqliteDb;
          SqDS.TableName := 'items';
          SqDS.KeyField := 'id';
          SqDS.Open();
          AssertEqInt(2, SqDS.RecordCount(), 'TSqliteDataset open count');
          SqDS.Append();
          SqDS.FieldByName('title').AsString := 'Gamma';
          SqDS.Post();
          AssertTrue(StrToInt64Def(SqDS.FieldByName('id').AsString, 0) >= 3, 'TSqliteDataset auto id');
          SqDS.Edit();
          SqDS.FieldByName('title').AsString := 'Gamma Edited';
          SqDS.Post();
          SqDS.Close();
          SqDS.Open();
          AssertTrue(SqDS.Locate('title', 'Gamma Edited', True), 'TSqliteDataset persisted UPDATE');
          SqDS.Delete();
          SqDS.Close();
          SqDS.Open();
          AssertEqInt(2, SqDS.RecordCount(), 'TSqliteDataset persisted DELETE');
        finally
          SqDS.Free();
        end;
      finally
        SqliteDb.Free();
      end;
    end
    else
    begin
      { Safe lifecycle verify even without sqlite3.dll }
      SqDS := TSqliteDataset.Create(nil);
      try
        SqDS.TableName := 'items';
        AssertEqStr('items', SqDS.TableName, 'TSqliteDataset lifecycle without sqlite3.dll');
      finally
        SqDS.Free();
      end;
    end;
  finally
    DS.Free();
  end;
end;

procedure TestDataAwareControls;
var
  Form: TForm;
  DS: TMemDataset;
  Src: TDataSource;
  Grid: TDBGrid;
  EdtName: TDBEdit;
  CmbRole: TDBComboBox;
  Nav: TDBNavigator;
begin
  Form := TForm.Create(nil);
  try
    Form.Width := 760;
    Form.Height := 480;
    Form.Caption := 'libdb Controls Test';

    DS := TMemDataset.Create(Form);
    DS.AddField('name', ftString, 64, True, 'Name');
    DS.AddField('role', ftString, 32, False, 'Role');
    DS.Open();

    DS.Append();
    DS.FieldByName('name').AsString := 'Linh';
    DS.FieldByName('role').AsString := 'Admin';
    DS.Post();

    DS.Append();
    DS.FieldByName('name').AsString := 'Minh';
    DS.FieldByName('role').AsString := 'Editor';
    DS.Post();

    DS.First();

    Src := TDataSource.Create(Form);
    Src.DataSet := DS;

    Nav := TDBNavigator.Create(Form);
    Nav.Parent := Form;
    Nav.SetBounds(12, 12, 420, 30);
    Nav.DataSource := Src;

    EdtName := TDBEdit.Create(Form);
    EdtName.Parent := Form;
    EdtName.SetBounds(12, 52, 220, 26);
    EdtName.DataSource := Src;
    EdtName.DataField := 'name';

    CmbRole := TDBComboBox.Create(Form);
    CmbRole.Parent := Form;
    CmbRole.SetBounds(244, 52, 180, 26);
    CmbRole.Items.Add('Admin');
    CmbRole.Items.Add('Editor');
    CmbRole.Items.Add('Viewer');
    CmbRole.DataSource := Src;
    CmbRole.DataField := 'role';

    Grid := TDBGrid.Create(Form);
    Grid.Parent := Form;
    Grid.SetBounds(12, 88, 720, 320);
    Grid.DataSource := Src;

    Form.HandleNeeded();
    Application.ProcessMessages();

    AssertEqStr('Linh', EdtName.Text, 'Initial TDBEdit text');
    AssertEqInt(0, CmbRole.ItemIndex, 'Initial TDBComboBox ItemIndex (Admin)');
    AssertEqInt(3, Grid.RowCount, 'Grid RowCount (1 header + 2 rows)');
    AssertEqStr('Linh', Grid.GetCell(0, 1), 'Grid cell (0,1)');
    AssertEqStr('Editor', Grid.GetCell(1, 2), 'Grid cell (1,2)');

    Nav.BtnClick(nbNext);
    AssertEqStr('Minh', EdtName.Text, 'After nbNext TDBEdit text');
    AssertEqInt(1, CmbRole.ItemIndex, 'After nbNext TDBComboBox ItemIndex (Editor)');
    AssertEqInt(2, Grid.Row, 'Grid Row follows cursor to 2');

    Nav.BtnClick(nbEdit);
    AssertTrue(DS.State = dsEdit, 'State dsEdit after nbEdit');
    DS.FieldByName('name').AsString := 'Minh Updated';
    Nav.BtnClick(nbPost);
    AssertTrue(DS.State = dsBrowse, 'State dsBrowse after nbPost');
    AssertEqStr('Minh Updated', EdtName.Text, 'TDBEdit updated after Post');
    AssertEqStr('Minh Updated', Grid.GetCell(0, 2), 'Grid cell updated after Post');

    { Test navigator Insert + Cancel }
    Nav.BtnClick(nbInsert);
    AssertTrue(DS.State = dsInsert, 'State dsInsert after nbInsert');
    Nav.BtnClick(nbCancel);
    AssertTrue(DS.State = dsBrowse, 'State dsBrowse after nbCancel');
    AssertEqInt(2, DS.RecordCount(), 'RecordCount unchanged after Cancel');
  finally
    Form.Free();
  end;
end;

begin
  Application.Initialize();
  TestDatasetCore();
  TestDataAwareControls();
  WriteLn('LIBDB_TEST_OK');
end.
