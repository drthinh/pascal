{$APPTYPE GUI}
{
  Example 36: Idiomatic Delphi 7 / Delphi 2010 Compatible Application
  Demonstrates porting standard Delphi VCL + Data.DB units directly via libdelphi.a:
  - Uses: Windows, Types, Graphics, Controls, StdCtrls, ExtCtrls, ComCtrls, Dialogs, Forms, Data.DB, DBCtrls, DBGrids
  - Exercises TForm (TBorderStyle, TPosition), TPanel, TPageControl, TEdit, TButton, TStatusBar
  - Exercises TMemDataset + TDataSource + TDBNavigator + TDBGrid + TDBEdit + EDatabaseError
  - Zero ARC leaks under `--debug`
}
program DelphiCompatApp;

uses
  SysUtils,
  Classes,
  Windows,
  Types,
  Graphics,
  Controls,
  StdCtrls,
  ExtCtrls,
  ComCtrls,
  Dialogs,
  Forms,
  Data.DB,
  DBCtrls,
  DBGrids;

type
  TCustomerForm = class (TForm)
  public
    TopPanel: TPanel;
    LblSearch: TLabel;
    EdtSearch: TEdit;
    BtnAdd: TButton;
    BtnSaveNote: TButton;
    Pages: TPageControl;
    TabGrid: TTabSheet;
    TabDetails: TTabSheet;
    NavBar: TDBNavigator;
    GridCustomers: TDBGrid;
    EdtCompany: TDBEdit;
    EdtCity: TDBEdit;
    StatusBar: TStatusBar;
    DS: TMemDataset;
    Src: TDataSource;
    procedure InitForm;
    procedure SeedCustomers;
    procedure OnAddClick(Sender: TObject);
    procedure OnSaveNoteClick(Sender: TObject);
    procedure OnSearchChange(Sender: TObject);
    procedure OnFormResize(Sender: TObject);
    procedure ClearEvents;
    function RunSelfTest(): Boolean;
  end;

procedure AssertTrue(ACond: Boolean; const AMsg: string);
begin
  if not ACond then
    raise Exception.Create('[DELPHI-COMPAT] ASSERT FAILED: ' + AMsg);
end;

procedure TCustomerForm.SeedCustomers;
begin
  DS.Close();
  DS.ClearFields();
  DS.AddField('id', ftInteger, 0, True, 'ID').DisplayWidth := 56;
  DS.AddField('company', ftString, 80, True, 'Company').DisplayWidth := 210;
  DS.AddField('city', ftString, 60, False, 'City').DisplayWidth := 140;
  DS.AddField('note', ftString, 120, False, 'Notes').DisplayWidth := 220;
  DS.Open();

  DS.DisableControls();
  try
    DS.Append();
    DS.FieldByName('id').AsInteger := 1;
    DS.FieldByName('company').AsString := 'Saigon Softworks';
    DS.FieldByName('city').AsString := 'Ho Chi Minh';
    DS.FieldByName('note').AsString := 'Delphi 7 migration';
    DS.Post();

    DS.Append();
    DS.FieldByName('id').AsInteger := 2;
    DS.FieldByName('company').AsString := 'Hanoi Systems';
    DS.FieldByName('city').AsString := 'Ha Noi';
    DS.FieldByName('note').AsString := 'Delphi 2010 ERP';
    DS.Post();
  finally
    DS.EnableControls();
  end;
  DS.First();
end;

procedure TCustomerForm.OnAddClick(Sender: TObject);
var
  NextId: Int32;
begin
  NextId := DS.RecordCount() + 1;
  DS.Append();
  DS.FieldByName('id').AsInteger := NextId;
  DS.FieldByName('company').AsString := 'Customer #' + IntToStr(NextId);
  DS.FieldByName('city').AsString := 'Da Nang';
  DS.FieldByName('note').AsString := 'Added from VCL UI';
  DS.Post();
  StatusBar.SimpleText := 'Added Customer #' + IntToStr(NextId) +
    ' (Total=' + IntToStr(DS.RecordCount()) + ')';
end;

procedure TCustomerForm.OnSaveNoteClick(Sender: TObject);
begin
  DS.Edit();
  DS.FieldByName('note').AsString := 'Verified on Blaise Win64';
  DS.Post();
  StatusBar.SimpleText := 'Updated active record: ' + DS.FieldByName('company').AsString;
end;

procedure TCustomerForm.OnSearchChange(Sender: TObject);
var
  Q: string;
begin
  Q := Trim(EdtSearch.Text);
  if Q = '' then
    DS.Filtered := False
  else
  begin
    DS.FilterField := 'company';
    DS.FilterText := Q;
    DS.Filtered := True;
  end;
end;

procedure TCustomerForm.OnFormResize(Sender: TObject);
var
  CW, CH, TopH, StH, TabW, TabH: Int32;
begin
  CW := Self.ClientWidth;
  CH := Self.ClientHeight;
  TopH := 48;
  StH := 24;
  if TopPanel <> nil then TopPanel.SetBounds(8, 8, CW - 16, TopH);
  if StatusBar <> nil then StatusBar.SetBounds(0, CH - StH, CW, StH);
  if Pages <> nil then Pages.SetBounds(8, 62, CW - 16, CH - 62 - StH - 6);
  if Pages <> nil then
  begin
    TabW := Pages.ClientWidth - 16;
    TabH := Pages.ClientHeight - 36;
    if NavBar <> nil then NavBar.SetBounds(4, 4, TabW - 8, 30);
    if GridCustomers <> nil then GridCustomers.SetBounds(4, 38, TabW - 8, TabH - 44);
  end;
end;

procedure TCustomerForm.InitForm;
var
  LblC, LblCity: TLabel;
  Pt: TPoint;
  Rc: TRect;
begin
  Pt := Point(10, 10);
  Rc := Rect(0, 0, 100, 100);
  AssertTrue(PtInRect(Rc, Pt), 'Types.PtInRect check');

  Self.Caption := 'Example 36 — Delphi 7 / 2010 Compatibility Showcase';
  Self.Width := 900;
  Self.Height := 580;
  Self.Position := poScreenCenter;
  Self.BorderStyle := bsSizeable;
  Self.Color := clBtnFace;
  Self.OnResize := @Self.OnFormResize;

  DS := TMemDataset.Create(Self);
  SeedCustomers();
  Src := TDataSource.Create(Self);
  Src.DataSet := DS;

  TopPanel := TPanel.Create(Self);
  TopPanel.Parent := Self;
  TopPanel.SetBounds(8, 8, 868, 48);

  LblSearch := TLabel.Create(TopPanel);
  LblSearch.Parent := TopPanel;
  LblSearch.Caption := 'Filter Company:';
  LblSearch.SetBounds(10, 14, 96, 20);

  EdtSearch := TEdit.Create(TopPanel);
  EdtSearch.Parent := TopPanel;
  EdtSearch.SetBounds(112, 10, 220, 26);
  EdtSearch.OnChange := @Self.OnSearchChange;

  BtnAdd := TButton.Create(TopPanel);
  BtnAdd.Parent := TopPanel;
  BtnAdd.Caption := 'Add Record';
  BtnAdd.SetBounds(348, 10, 110, 28);
  BtnAdd.OnClick := @Self.OnAddClick;

  BtnSaveNote := TButton.Create(TopPanel);
  BtnSaveNote.Parent := TopPanel;
  BtnSaveNote.Caption := 'Mark Verified';
  BtnSaveNote.SetBounds(468, 10, 120, 28);
  BtnSaveNote.OnClick := @Self.OnSaveNoteClick;

  Pages := TPageControl.Create(Self);
  Pages.Parent := Self;
  Pages.SetBounds(8, 62, 868, 450);
  TabGrid := Pages.AddPage('Customers Grid');
  TabDetails := Pages.AddPage('Record Editor');

  NavBar := TDBNavigator.Create(TabGrid);
  NavBar.Parent := TabGrid;
  NavBar.SetBounds(4, 4, 830, 30);
  NavBar.DataSource := Src;

  GridCustomers := TDBGrid.Create(TabGrid);
  GridCustomers.Parent := TabGrid;
  GridCustomers.SetBounds(4, 38, 830, 360);
  GridCustomers.DataSource := Src;

  LblC := TLabel.Create(TabDetails);
  LblC.Parent := TabDetails;
  LblC.Caption := 'Company Name:';
  LblC.SetBounds(16, 20, 110, 20);

  EdtCompany := TDBEdit.Create(TabDetails);
  EdtCompany.Parent := TabDetails;
  EdtCompany.SetBounds(132, 16, 300, 26);
  EdtCompany.DataSource := Src;
  EdtCompany.DataField := 'company';

  LblCity := TLabel.Create(TabDetails);
  LblCity.Parent := TabDetails;
  LblCity.Caption := 'City:';
  LblCity.SetBounds(16, 60, 110, 20);

  EdtCity := TDBEdit.Create(TabDetails);
  EdtCity.Parent := TabDetails;
  EdtCity.SetBounds(132, 56, 240, 26);
  EdtCity.DataSource := Src;
  EdtCity.DataField := 'city';

  StatusBar := TStatusBar.Create(Self);
  StatusBar.Parent := Self;
  StatusBar.SimpleText := 'Ready (libdelphi.a VCL + Data.DB)';

  Self.HandleNeeded();
  OnFormResize(Self);
end;

procedure TCustomerForm.ClearEvents;
begin
  if EdtSearch <> nil then EdtSearch.OnChange := nil;
  if BtnAdd <> nil then BtnAdd.OnClick := nil;
  if BtnSaveNote <> nil then BtnSaveNote.OnClick := nil;
  Self.OnResize := nil;
end;

function TCustomerForm.RunSelfTest(): Boolean;
var
  CaughtDbErr: Boolean;
begin
  Self.Show();
  Application.ProcessMessages();
  AssertTrue(Pages.Top >= TopPanel.Top + TopPanel.Height, 'Pages sits below TopPanel');
  AssertTrue(GridCustomers.Top >= NavBar.Top + NavBar.Height, 'Grid sits below NavBar');
  AssertTrue(StatusBar.Top >= Pages.Top + Pages.Height, 'StatusBar sits below Pages');

  OnAddClick(BtnAdd);
  AssertTrue(DS.RecordCount() = 3, 'Expected 3 records after OnAddClick');
  OnSaveNoteClick(BtnSaveNote);
  AssertTrue(DS.FieldByName('note').AsString = 'Verified on Blaise Win64', 'Note updated');

  EdtSearch.Text := 'Hanoi';
  OnSearchChange(EdtSearch);
  AssertTrue(DS.RecordCount() = 1, 'Expected 1 filtered record for Hanoi');
  EdtSearch.Text := '';
  OnSearchChange(EdtSearch);
  AssertTrue(DS.RecordCount() = 3, 'Expected 3 unfiltered records');

  CaughtDbErr := False;
  try
    if DS.FieldByName('unknown_col').AsString <> '' then
      CaughtDbErr := False;
  except
    on E: EDatabaseError do
      CaughtDbErr := (E.Message <> '');
  end;
  AssertTrue(CaughtDbErr, 'Expected EDatabaseError on unknown field');

  Self.Hide();
  WriteLn('[PASS] 36_delphi_compat_app OK (records=', DS.RecordCount(), ', delphi_units=OK)');
  Result := True;
end;

function HasCmdArg(const AFlag: string): Boolean;
var
  I: Int;
begin
  for I := 1 to ParamCount() do
    if SameText(ParamStr(I), AFlag) then Exit(True);
  Result := False;
end;

procedure RunApp;
var
  F: TCustomerForm;
begin
  F := TCustomerForm.Create(nil);
  try
    F.InitForm();
    if HasCmdArg('--test') then
    begin
      if not F.RunSelfTest() then Halt(1);
    end
    else
    begin
      F.Show();
      Application.MainForm := F;
      Application.Run();
    end;
  finally
    F.ClearEvents();
    F.Free();
    F := nil;
  end;
end;

begin
  Application.Initialize();
  Application.Title := 'Delphi Compatibility Showcase';
  RunApp();
end.
