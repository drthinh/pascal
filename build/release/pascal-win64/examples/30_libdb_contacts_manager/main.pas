{$APPTYPE GUI}
program LibDbContactsManager;

uses
  SysUtils,
  gui.win32,
  gui.classes,
  gui.graphics,
  gui.controls,
  gui.stdctrls,
  gui.extctrls,
  gui.grids,
  gui.dialogs,
  gui.forms,
  db.core,
  db.mem,
  db.controls,
  db;

type
  TContactsApp = class
  public
    Form: TForm;
    TopBar: TPanel;
    FilterEdit: TEdit;
    BtnClearFilter: TButton;
    BtnSortName: TButton;
    BtnCsvRoundTrip: TButton;
    Nav: TDBNavigator;
    DetailPanel: TPanel;
    EdtName: TDBEdit;
    EdtEmail: TDBEdit;
    EdtCity: TDBEdit;
    CmbDept: TDBComboBox;
    Grid: TDBGrid;
    StatusLbl: TLabel;
    DS: TMemDataset;
    Src: TDataSource;
    procedure InitUi;
    procedure SeedData;
    procedure UpdateStatus;
    procedure OnFilterChange(Sender: TObject);
    procedure OnClearFilterClick(Sender: TObject);
    procedure OnSortNameClick(Sender: TObject);
    procedure OnCsvRoundTripClick(Sender: TObject);
    procedure OnDataStateChanged(Sender: TObject);
    procedure OnDataRowChanged(ASender: TObject; AFieldIndex: Int32);
    procedure OnFormResize(Sender: TObject);
    function RunSelfTest(): Boolean;
    procedure CleanupEvents;
  end;

function HasCmdArg(const AFlag: string): Boolean;
var
  I: Int;
begin
  for I := 1 to ParamCount() do
    if SameText(ParamStr(I), AFlag) then Exit(True);
  Result := False;
end;

procedure TContactsApp.SeedData;
begin
  DS.Close();
  DS.ClearFields();
  DS.AddField('id', ftInteger, 0, True, 'ID').DisplayWidth := 56;
  DS.AddField('name', ftString, 80, True, 'Full Name').DisplayWidth := 170;
  DS.AddField('email', ftString, 120, False, 'Email').DisplayWidth := 210;
  DS.AddField('department', ftString, 40, False, 'Department').DisplayWidth := 120;
  DS.AddField('city', ftString, 60, False, 'City').DisplayWidth := 110;
  DS.Open();

  DS.DisableControls();
  try
    DS.Append();
    DS.FieldByName('id').AsInteger := 101;
    DS.FieldByName('name').AsString := 'Nguyen Minh Anh';
    DS.FieldByName('email').AsString := 'anh.nguyen@blaise.dev';
    DS.FieldByName('department').AsString := 'Engineering';
    DS.FieldByName('city').AsString := 'Ha Noi';
    DS.Post();

    DS.Append();
    DS.FieldByName('id').AsInteger := 102;
    DS.FieldByName('name').AsString := 'Tran Quoc Bao';
    DS.FieldByName('email').AsString := 'bao.tran@blaise.dev';
    DS.FieldByName('department').AsString := 'Design';
    DS.FieldByName('city').AsString := 'Da Nang';
    DS.Post();

    DS.Append();
    DS.FieldByName('id').AsInteger := 103;
    DS.FieldByName('name').AsString := 'Le Thu Ha';
    DS.FieldByName('email').AsString := 'ha.le@blaise.dev';
    DS.FieldByName('department').AsString := 'Product';
    DS.FieldByName('city').AsString := 'Ho Chi Minh';
    DS.Post();

    DS.Append();
    DS.FieldByName('id').AsInteger := 104;
    DS.FieldByName('name').AsString := 'Pham Hoang Nam';
    DS.FieldByName('email').AsString := 'nam.pham@blaise.dev';
    DS.FieldByName('department').AsString := 'Engineering';
    DS.FieldByName('city').AsString := 'Ha Noi';
    DS.Post();
  finally
    DS.EnableControls();
  end;
  DS.First();
end;

procedure TContactsApp.UpdateStatus;
var
  StTxt: string;
begin
  if StatusLbl = nil then Exit;
  case DS.State of
    dsInactive: StTxt := 'Inactive';
    dsBrowse: StTxt := 'Browse';
    dsEdit: StTxt := 'Edit';
    dsInsert: StTxt := 'Insert';
  end;
  StatusLbl.Caption := 'libdb v' + DbVersion() + ' | State: ' + StTxt +
    ' | Record ' + IntToStr(DS.RecNo + 1) + ' of ' + IntToStr(DS.RecordCount());
end;

procedure TContactsApp.OnFilterChange(Sender: TObject);
var
  Q: string;
begin
  Q := Trim(FilterEdit.Text);
  DS.FilterField := '';
  DS.FilterText := Q;
  DS.Filtered := (Q <> '');
  UpdateStatus();
end;

procedure TContactsApp.OnClearFilterClick(Sender: TObject);
begin
  FilterEdit.Text := '';
  DS.FilterText := '';
  DS.Filtered := False;
  UpdateStatus();
end;

procedure TContactsApp.OnSortNameClick(Sender: TObject);
begin
  DS.SortByField('name', not DS.SortAscending);
  UpdateStatus();
end;

procedure TContactsApp.OnCsvRoundTripClick(Sender: TObject);
var
  Csv: string;
begin
  Csv := DS.SaveToCsv(',');
  DS.LoadFromCsv(Csv, True, ',');
  UpdateStatus();
end;

procedure TContactsApp.OnDataStateChanged(Sender: TObject);
begin
  UpdateStatus();
end;

procedure TContactsApp.OnDataRowChanged(ASender: TObject; AFieldIndex: Int32);
begin
  UpdateStatus();
end;

procedure TContactsApp.OnFormResize(Sender: TObject);
var
  CW, CH, DetH: Int32;
begin
  CW := Form.ClientWidth;
  CH := Form.ClientHeight;
  if CW < 420 then CW := 420;
  if CH < 360 then CH := 360;
  TopBar.SetBounds(8, 8, CW - 16, 40);
  DetH := 112;
  StatusLbl.SetBounds(8, CH - 26, CW - 16, 20);
  DetailPanel.SetBounds(8, CH - 30 - DetH, CW - 16, DetH);
  Grid.SetBounds(8, 54, CW - 16, CH - 54 - 36 - DetH);
end;

procedure TContactsApp.InitUi;
var
  LblF, LblN, LblE, LblD, LblC: TLabel;
begin
  Form := TForm.Create(nil);
  Form.Width := 920;
  Form.Height := 600;
  Form.Position := poScreenCenter;
  Form.Caption := 'Blaise libdb Contacts Manager';
  Form.OnResize := @OnFormResize;

  DS := TMemDataset.Create(Form);
  SeedData();

  Src := TDataSource.Create(Form);
  Src.DataSet := DS;
  Src.OnStateChange := @OnDataStateChanged;
  Src.OnDataChange := @OnDataRowChanged;

  TopBar := TPanel.Create(Form);
  TopBar.Parent := Form;
  TopBar.SetBounds(8, 8, 888, 40);

  Nav := TDBNavigator.Create(TopBar);
  Nav.Parent := TopBar;
  Nav.SetBounds(4, 5, 360, 30);
  Nav.DataSource := Src;

  LblF := TLabel.Create(TopBar);
  LblF.Parent := TopBar;
  LblF.Caption := 'Filter:';
  LblF.SetBounds(376, 10, 42, 20);

  FilterEdit := TEdit.Create(TopBar);
  FilterEdit.Parent := TopBar;
  FilterEdit.SetBounds(420, 7, 170, 26);
  FilterEdit.TextHint := 'Search contacts...';
  FilterEdit.OnChange := @OnFilterChange;

  BtnClearFilter := TButton.Create(TopBar);
  BtnClearFilter.Parent := TopBar;
  BtnClearFilter.Caption := 'Clear';
  BtnClearFilter.SetBounds(596, 7, 64, 26);
  BtnClearFilter.OnClick := @OnClearFilterClick;

  BtnSortName := TButton.Create(TopBar);
  BtnSortName.Parent := TopBar;
  BtnSortName.Caption := 'Sort Name';
  BtnSortName.SetBounds(668, 7, 92, 26);
  BtnSortName.OnClick := @OnSortNameClick;

  BtnCsvRoundTrip := TButton.Create(TopBar);
  BtnCsvRoundTrip.Parent := TopBar;
  BtnCsvRoundTrip.Caption := 'CSV Sync';
  BtnCsvRoundTrip.SetBounds(768, 7, 92, 26);
  BtnCsvRoundTrip.OnClick := @OnCsvRoundTripClick;

  Grid := TDBGrid.Create(Form);
  Grid.Parent := Form;
  Grid.SetBounds(8, 54, 888, 370);
  Grid.DataSource := Src;

  DetailPanel := TPanel.Create(Form);
  DetailPanel.Parent := Form;
  DetailPanel.SetBounds(8, 430, 888, 112);

  LblN := TLabel.Create(DetailPanel);
  LblN.Parent := DetailPanel;
  LblN.Caption := 'Full Name:';
  LblN.SetBounds(12, 12, 80, 20);

  EdtName := TDBEdit.Create(DetailPanel);
  EdtName.Parent := DetailPanel;
  EdtName.SetBounds(96, 8, 250, 26);
  EdtName.DataSource := Src;
  EdtName.DataField := 'name';

  LblE := TLabel.Create(DetailPanel);
  LblE.Parent := DetailPanel;
  LblE.Caption := 'Email:';
  LblE.SetBounds(368, 12, 60, 20);

  EdtEmail := TDBEdit.Create(DetailPanel);
  EdtEmail.Parent := DetailPanel;
  EdtEmail.SetBounds(432, 8, 280, 26);
  EdtEmail.DataSource := Src;
  EdtEmail.DataField := 'email';

  LblD := TLabel.Create(DetailPanel);
  LblD.Parent := DetailPanel;
  LblD.Caption := 'Department:';
  LblD.SetBounds(12, 52, 80, 20);

  CmbDept := TDBComboBox.Create(DetailPanel);
  CmbDept.Parent := DetailPanel;
  CmbDept.SetBounds(96, 48, 250, 26);
  CmbDept.Items.Add('Engineering');
  CmbDept.Items.Add('Design');
  CmbDept.Items.Add('Product');
  CmbDept.Items.Add('Operations');
  CmbDept.DataSource := Src;
  CmbDept.DataField := 'department';

  LblC := TLabel.Create(DetailPanel);
  LblC.Parent := DetailPanel;
  LblC.Caption := 'City:';
  LblC.SetBounds(368, 52, 60, 20);

  EdtCity := TDBEdit.Create(DetailPanel);
  EdtCity.Parent := DetailPanel;
  EdtCity.SetBounds(432, 48, 200, 26);
  EdtCity.DataSource := Src;
  EdtCity.DataField := 'city';

  StatusLbl := TLabel.Create(Form);
  StatusLbl.Parent := Form;
  StatusLbl.SetBounds(8, 550, 888, 20);

  Form.HandleNeeded();
  OnFormResize(Form);
  UpdateStatus();
end;

function TContactsApp.RunSelfTest(): Boolean;
begin
  Result := False;
  Form.Show();
  Application.ProcessMessages();
  if Grid.Top < TopBar.Top + TopBar.Height then Exit;
  if DetailPanel.Top < Grid.Top + Grid.Height then Exit;
  if StatusLbl.Top < DetailPanel.Top + DetailPanel.Height then Exit;
  if DS.RecordCount() <> 4 then Exit;
  if EdtName.Text <> 'Nguyen Minh Anh' then Exit;

  FilterEdit.Text := 'Engineering';
  OnFilterChange(FilterEdit);
  if DS.RecordCount() <> 2 then Exit;

  OnClearFilterClick(BtnClearFilter);
  if DS.RecordCount() <> 4 then Exit;

  Nav.BtnClick(nbLast);
  if EdtName.Text <> 'Pham Hoang Nam' then Exit;

  Nav.BtnClick(nbEdit);
  DS.FieldByName('city').AsString := 'Hai Phong';
  Nav.BtnClick(nbPost);
  if Grid.GetCell(4, 4) <> 'Hai Phong' then Exit;

  OnCsvRoundTripClick(BtnCsvRoundTrip);
  if DS.RecordCount() <> 4 then Exit;
  Form.Hide();
  Result := True;
end;

procedure TContactsApp.CleanupEvents;
begin
  if FilterEdit <> nil then FilterEdit.OnChange := nil;
  if BtnClearFilter <> nil then BtnClearFilter.OnClick := nil;
  if BtnSortName <> nil then BtnSortName.OnClick := nil;
  if BtnCsvRoundTrip <> nil then BtnCsvRoundTrip.OnClick := nil;
  if Src <> nil then
  begin
    Src.OnStateChange := nil;
    Src.OnDataChange := nil;
  end;
  if Form <> nil then Form.OnResize := nil;
end;

var
  App: TContactsApp;
begin
  Application.Initialize();
  App := TContactsApp.Create();
  try
    App.InitUi();
    if HasCmdArg('--test') then
    begin
      if not App.RunSelfTest() then Halt(1);
      WriteLn('LIBDB_CONTACTS_OK');
    end
    else
    begin
      App.Form.Show();
      Application.Run();
    end;
  finally
    App.CleanupEvents();
    if App.Form <> nil then
    begin
      App.Form.Free();
      App.Form := nil;
    end;
    App.Free();
  end;
end.
