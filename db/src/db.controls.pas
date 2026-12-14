{
  DB Data-Aware Controls - TDBEdit, TDBComboBox, TDBGrid, and TDBNavigator for libdb.a
  Uses [Weak] control back-references in TDataLink subclasses to prevent ARC cycles.
}
unit db.controls;

interface

uses
  SysUtils,
  gui.win32,
  gui.classes,
  gui.graphics,
  gui.controls,
  gui.stdctrls,
  gui.extctrls,
  gui.grids,
  db.core,
  db.mem;

type
  TDBEdit = class;
  TDBComboBox = class;
  TDBGrid = class;
  TDBNavigator = class;

  TDBEditLink = class(TDataLink)
  private
    [Weak] FControl: TDBEdit;
  protected
    procedure ActiveChanged; override;
    procedure DataSetChanged; override;
    procedure RecordChanged(AFieldIndex: Int32); override;
    procedure UpdateData; override;
  public
    constructor Create(AControl: TDBEdit);
    destructor Destroy; override;
  end;

  TDBEdit = class(TEdit)
  private
    FDataLink: TDBEditLink;
    FDataField: string;
    FInternalChange: Boolean;
    FModified: Boolean;
    function GetDataSource(): TDataSource;
    procedure SetDataSource(AValue: TDataSource);
    procedure SetDataField(const AValue: string);
  protected
    procedure HandleCommand(ANotifyCode: UInt32; ACmdId: UInt32; ALParam: Int64); override;
    procedure DoExit; override;
    procedure SyncFromField;
    procedure SyncToField;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    function Field(): TField;
    property DataSource: TDataSource read GetDataSource write SetDataSource;
    property DataField: string read FDataField write SetDataField;
  end;

  TDBComboLink = class(TDataLink)
  private
    [Weak] FControl: TDBComboBox;
  protected
    procedure ActiveChanged; override;
    procedure DataSetChanged; override;
    procedure RecordChanged(AFieldIndex: Int32); override;
    procedure UpdateData; override;
  public
    constructor Create(AControl: TDBComboBox);
    destructor Destroy; override;
  end;

  TDBComboBox = class(TComboBox)
  private
    FDataLink: TDBComboLink;
    FDataField: string;
    FInternalChange: Boolean;
    function GetDataSource(): TDataSource;
    procedure SetDataSource(AValue: TDataSource);
    procedure SetDataField(const AValue: string);
  protected
    procedure HandleCommand(ANotifyCode: UInt32; ACmdId: UInt32; ALParam: Int64); override;
    procedure DoExit; override;
    procedure SyncFromField;
    procedure SyncToField;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    function Field(): TField;
    property DataSource: TDataSource read GetDataSource write SetDataSource;
    property DataField: string read FDataField write SetDataField;
  end;

  TDBGridColumn = record
    FieldName: string;
    Title: string;
    Width: Int32;
  end;

  TDBGridLink = class(TDataLink)
  private
    [Weak] FGrid: TDBGrid;
  protected
    procedure ActiveChanged; override;
    procedure DataSetChanged; override;
    procedure RecordChanged(AFieldIndex: Int32); override;
  public
    constructor Create(AGrid: TDBGrid);
    destructor Destroy; override;
  end;

  TDBGrid = class(TStringGrid)
  private
    FDataLink: TDBGridLink;
    FColumns: array of TDBGridColumn;
    FCustomColumns: Boolean;
    FAutoColumns: Boolean;
    FReadOnly: Boolean;
    FAllowHeaderSort: Boolean;
    FSortCol: Int32;
    FSortAsc: Boolean;
    FSyncing: Boolean;
    FUpdatingDataset: Boolean;
    function GetDataSource(): TDataSource;
    procedure SetDataSource(AValue: TDataSource);
    procedure SetReadOnly(AValue: Boolean);
    procedure SyncColumnsFromDataSet;
    procedure SyncDatasetCursorToRow;
  protected
    function CanEditCell(ACol, ARow: Int32): Boolean; override;
    procedure CommitEdit(ACol, ARow: Int32; const ANewValue: string); override;
    procedure DoMouseDown(AButton: TMouseButton; AX, AY: Int32); override;
    procedure HandleKeyDown(AVKey: UInt16); override;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    procedure ClearColumns;
    function AddColumn(const AFieldName: string; const ATitle: string = '';
      AWidth: Int32 = 120): Int32;
    procedure RefreshData;
    procedure SyncRowFromDataset;
    property DataSource: TDataSource read GetDataSource write SetDataSource;
    property ReadOnly: Boolean read FReadOnly write SetReadOnly;
    property AutoColumns: Boolean read FAutoColumns write FAutoColumns;
    property AllowHeaderSort: Boolean read FAllowHeaderSort write FAllowHeaderSort;
  end;

  TDBNavButtonKind = (
    nbFirst,
    nbPrior,
    nbNext,
    nbLast,
    nbInsert,
    nbDelete,
    nbEdit,
    nbPost,
    nbCancel,
    nbRefresh
  );
  TDBNavButtons = set of TDBNavButtonKind;
  TDBNavClickEvent = procedure(ASender: TObject; AButton: TDBNavButtonKind) of object;

  TDBNavLink = class(TDataLink)
  private
    [Weak] FNav: TDBNavigator;
  protected
    procedure ActiveChanged; override;
    procedure DataSetChanged; override;
    procedure EditingChanged; override;
    procedure RecordChanged(AFieldIndex: Int32); override;
  public
    constructor Create(ANav: TDBNavigator);
    destructor Destroy; override;
  end;

  TDBNavigator = class(TPanel)
  private
    FDataLink: TDBNavLink;
    FButtons: array[0..9] of TButton;
    FVisibleButtons: TDBNavButtons;
    FInRealign: Boolean;
    FOnNavClick: TDBNavClickEvent;
    function GetDataSource(): TDataSource;
    procedure SetDataSource(AValue: TDataSource);
    procedure SetVisibleButtons(AValue: TDBNavButtons);
    procedure HandleBtnClick(Sender: TObject);
  protected
    procedure DoResize; override;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    procedure Realign; override;
    procedure UpdateButtons;
    procedure BtnClick(AButton: TDBNavButtonKind);
    property DataSource: TDataSource read GetDataSource write SetDataSource;
    property VisibleButtons: TDBNavButtons read FVisibleButtons write SetVisibleButtons;
    property OnNavClick: TDBNavClickEvent read FOnNavClick write FOnNavClick;
  end;

implementation

const
  LOCAL_CBN_EDITCHANGE = 5;

{ TDBEditLink & TDBEdit }

constructor TDBEditLink.Create(AControl: TDBEdit);
begin
  inherited Create();
  FControl := AControl;
end;

destructor TDBEditLink.Destroy;
begin
  FControl := nil;
  inherited Destroy();
end;

procedure TDBEditLink.ActiveChanged;
begin
  if FControl <> nil then FControl.SyncFromField();
end;

procedure TDBEditLink.DataSetChanged;
begin
  if FControl <> nil then FControl.SyncFromField();
end;

procedure TDBEditLink.RecordChanged(AFieldIndex: Int32);
begin
  if FControl <> nil then FControl.SyncFromField();
end;

procedure TDBEditLink.UpdateData;
begin
  if FControl <> nil then FControl.SyncToField();
end;

constructor TDBEdit.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FDataLink := TDBEditLink.Create(Self);
  FDataField := '';
  FInternalChange := False;
  FModified := False;
end;

destructor TDBEdit.Destroy;
begin
  if FDataLink <> nil then
  begin
    FDataLink.FControl := nil;
    FDataLink.DataSource := nil;
    FDataLink.Free();
    FDataLink := nil;
  end;
  inherited Destroy();
end;

function TDBEdit.GetDataSource(): TDataSource;
begin
  if FDataLink <> nil then Result := FDataLink.DataSource
  else Result := nil;
end;

procedure TDBEdit.SetDataSource(AValue: TDataSource);
begin
  if FDataLink <> nil then
    FDataLink.DataSource := AValue;
end;

procedure TDBEdit.SetDataField(const AValue: string);
begin
  if FDataField = AValue then Exit;
  FDataField := AValue;
  SyncFromField();
end;

function TDBEdit.Field(): TField;
var
  DS: TDataSet;
begin
  if (FDataLink = nil) or (FDataField = '') then Exit(nil);
  DS := FDataLink.DataSet;
  if (DS = nil) or (not DS.Active) then Exit(nil);
  if DS.FieldIndexOf(FDataField) < 0 then Exit(nil);
  Result := DS.FieldByName(FDataField);
end;

procedure TDBEdit.SyncFromField;
var
  F: TField;
  DS: TDataSet;
  NewTxt: string;
begin
  F := Field();
  DS := nil;
  if FDataLink <> nil then DS := FDataLink.DataSet;
  if (F = nil) or (DS = nil) or ((DS.IsEmpty()) and (DS.State <> dsInsert)) then
    NewTxt := ''
  else
    NewTxt := F.AsString;
  if Text <> NewTxt then
  begin
    FInternalChange := True;
    try
      Text := NewTxt;
    finally
      FInternalChange := False;
    end;
  end;
  FModified := False;
end;

procedure TDBEdit.SyncToField;
var
  F: TField;
begin
  if not FModified then Exit;
  F := Field();
  if (F <> nil) and (not F.ReadOnly) and (FDataLink <> nil) and FDataLink.Edit() then
  begin
    F.AsString := Text;
    FModified := False;
  end;
end;

procedure TDBEdit.HandleCommand(ANotifyCode: UInt32; ACmdId: UInt32; ALParam: Int64);
var
  F: TField;
begin
  inherited HandleCommand(ANotifyCode, ACmdId, ALParam);
  if (ANotifyCode = EN_CHANGE) and (not FInternalChange) then
  begin
    FModified := True;
    F := Field();
    if (F <> nil) and (not F.ReadOnly) and (FDataLink <> nil) and FDataLink.Edit() then
    begin
      F.AsString := Text;
      FModified := False;
    end;
  end;
end;

procedure TDBEdit.DoExit;
begin
  SyncToField();
  inherited DoExit();
end;

{ TDBComboLink & TDBComboBox }

constructor TDBComboLink.Create(AControl: TDBComboBox);
begin
  inherited Create();
  FControl := AControl;
end;

destructor TDBComboLink.Destroy;
begin
  FControl := nil;
  inherited Destroy();
end;

procedure TDBComboLink.ActiveChanged;
begin
  if FControl <> nil then FControl.SyncFromField();
end;

procedure TDBComboLink.DataSetChanged;
begin
  if FControl <> nil then FControl.SyncFromField();
end;

procedure TDBComboLink.RecordChanged(AFieldIndex: Int32);
begin
  if FControl <> nil then FControl.SyncFromField();
end;

procedure TDBComboLink.UpdateData;
begin
  if FControl <> nil then FControl.SyncToField();
end;

constructor TDBComboBox.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FDataLink := TDBComboLink.Create(Self);
  FDataField := '';
  FInternalChange := False;
end;

destructor TDBComboBox.Destroy;
begin
  if FDataLink <> nil then
  begin
    FDataLink.FControl := nil;
    FDataLink.DataSource := nil;
    FDataLink.Free();
    FDataLink := nil;
  end;
  inherited Destroy();
end;

function TDBComboBox.GetDataSource(): TDataSource;
begin
  if FDataLink <> nil then Result := FDataLink.DataSource
  else Result := nil;
end;

procedure TDBComboBox.SetDataSource(AValue: TDataSource);
begin
  if FDataLink <> nil then
    FDataLink.DataSource := AValue;
end;

procedure TDBComboBox.SetDataField(const AValue: string);
begin
  if FDataField = AValue then Exit;
  FDataField := AValue;
  SyncFromField();
end;

function TDBComboBox.Field(): TField;
var
  DS: TDataSet;
begin
  if (FDataLink = nil) or (FDataField = '') then Exit(nil);
  DS := FDataLink.DataSet;
  if (DS = nil) or (not DS.Active) then Exit(nil);
  if DS.FieldIndexOf(FDataField) < 0 then Exit(nil);
  Result := DS.FieldByName(FDataField);
end;

procedure TDBComboBox.SyncFromField;
var
  F: TField;
  DS: TDataSet;
  Val: string;
  I, HitIdx: Int32;
begin
  F := Field();
  DS := nil;
  if FDataLink <> nil then DS := FDataLink.DataSet;
  if (F = nil) or (DS = nil) or ((DS.IsEmpty()) and (DS.State <> dsInsert)) then
  begin
    FInternalChange := True;
    try
      ItemIndex := -1;
      if DropDownStyle <> csDropDownList then Text := '';
    finally
      FInternalChange := False;
    end;
    Exit;
  end;

  Val := F.AsString;
  HitIdx := -1;
  for I := 0 to Items.Count() - 1 do
    if SameText(Items.GetString(I), Val) then
    begin
      HitIdx := I;
      Break;
    end;

  FInternalChange := True;
  try
    ItemIndex := HitIdx;
    if DropDownStyle <> csDropDownList then
      Text := Val;
  finally
    FInternalChange := False;
  end;
end;

procedure TDBComboBox.SyncToField;
var
  F: TField;
  Idx: Int32;
  Val: string;
begin
  if FInternalChange then Exit;
  F := Field();
  if (F = nil) or F.ReadOnly or (FDataLink = nil) then Exit;
  Idx := ItemIndex;
  if (Idx >= 0) and (Idx < Items.Count()) then
    Val := Items.GetString(Idx)
  else
    Val := Text;
  if F.AsString <> Val then
  begin
    if FDataLink.Edit() then
      F.AsString := Val;
  end;
end;

procedure TDBComboBox.HandleCommand(ANotifyCode: UInt32; ACmdId: UInt32; ALParam: Int64);
begin
  inherited HandleCommand(ANotifyCode, ACmdId, ALParam);
  if ((ANotifyCode = CBN_SELCHANGE) or (ANotifyCode = LOCAL_CBN_EDITCHANGE)) and
     (not FInternalChange) then
    SyncToField();
end;

procedure TDBComboBox.DoExit;
begin
  SyncToField();
  inherited DoExit();
end;

{ TDBGridLink & TDBGrid }

constructor TDBGridLink.Create(AGrid: TDBGrid);
begin
  inherited Create();
  FGrid := AGrid;
end;

destructor TDBGridLink.Destroy;
begin
  FGrid := nil;
  inherited Destroy();
end;

procedure TDBGridLink.ActiveChanged;
begin
  if FGrid <> nil then FGrid.RefreshData();
end;

procedure TDBGridLink.DataSetChanged;
begin
  if FGrid <> nil then FGrid.RefreshData();
end;

procedure TDBGridLink.RecordChanged(AFieldIndex: Int32);
begin
  if FGrid <> nil then FGrid.SyncRowFromDataset();
end;

constructor TDBGrid.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FDataLink := TDBGridLink.Create(Self);
  FCustomColumns := False;
  FAutoColumns := True;
  FReadOnly := False;
  FAllowHeaderSort := True;
  FSortCol := -1;
  FSortAsc := True;
  FSyncing := False;
  FUpdatingDataset := False;
  FixedCols := 0;
  FixedRows := 1;
  ColCount := 1;
  RowCount := 2;
  Options := [goEditing];
end;

destructor TDBGrid.Destroy;
begin
  if FDataLink <> nil then
  begin
    FDataLink.FGrid := nil;
    FDataLink.DataSource := nil;
    FDataLink.Free();
    FDataLink := nil;
  end;
  SetLength(FColumns, 0);
  inherited Destroy();
end;

function TDBGrid.GetDataSource(): TDataSource;
begin
  if FDataLink <> nil then Result := FDataLink.DataSource
  else Result := nil;
end;

procedure TDBGrid.SetDataSource(AValue: TDataSource);
begin
  if FDataLink <> nil then
    FDataLink.DataSource := AValue;
end;

procedure TDBGrid.SetReadOnly(AValue: Boolean);
begin
  if FReadOnly = AValue then Exit;
  FReadOnly := AValue;
  if FReadOnly and EditorMode then
    HideEditor(False);
end;

procedure TDBGrid.ClearColumns;
begin
  FCustomColumns := False;
  SetLength(FColumns, 0);
  RefreshData();
end;

function TDBGrid.AddColumn(const AFieldName: string; const ATitle: string;
  AWidth: Int32): Int32;
var
  N: Int;
begin
  FCustomColumns := True;
  N := Length(FColumns);
  SetLength(FColumns, N + 1);
  FColumns[N].FieldName := AFieldName;
  if ATitle <> '' then FColumns[N].Title := ATitle
  else FColumns[N].Title := AFieldName;
  if AWidth < 24 then AWidth := 24;
  FColumns[N].Width := AWidth;
  RefreshData();
  Result := Int32(N);
end;

procedure TDBGrid.SyncColumnsFromDataSet;
var
  DS: TDataSet;
  FCnt, I: Int32;
  F: TField;
begin
  if FCustomColumns or (not FAutoColumns) then Exit;
  if FDataLink = nil then Exit;
  DS := FDataLink.DataSet;
  if DS = nil then
  begin
    SetLength(FColumns, 0);
    Exit;
  end;
  FCnt := DS.FieldCount();
  SetLength(FColumns, FCnt);
  for I := 0 to FCnt - 1 do
  begin
    F := DS.GetField(I);
    if F <> nil then
    begin
      FColumns[I].FieldName := F.FieldName;
      FColumns[I].Title := F.DisplayText;
      if F.DisplayWidth > 24 then FColumns[I].Width := F.DisplayWidth
      else FColumns[I].Width := 120;
    end;
  end;
end;

procedure TDBGrid.RefreshData;
var
  DS: TDataSet;
  CCnt, RCnt, R, C, FIdx: Int32;
  Val: string;
begin
  if FSyncing or FUpdatingDataset then Exit;
  FSyncing := True;
  try
    SyncColumnsFromDataSet();
    CCnt := Int32(Length(FColumns));
    if CCnt < 1 then
    begin
      ColCount := 1;
      RowCount := 2;
      FixedCols := 0;
      FixedRows := 1;
      SetCell(0, 0, '');
      SetCell(0, 1, '');
      Exit;
    end;

    DS := nil;
    if FDataLink <> nil then DS := FDataLink.DataSet;
    ColCount := CCnt;
    FixedCols := 0;
    for C := 0 to CCnt - 1 do
    begin
      SetColWidth(C, FColumns[C].Width);
      SetCell(C, 0, FColumns[C].Title);
    end;

    if (DS = nil) or (not DS.Active) or (DS.RecordCount() <= 0) then
    begin
      RowCount := 2;
      FixedRows := 1;
      for C := 0 to CCnt - 1 do
        SetCell(C, 1, '');
      MoveSel(Col, 1);
      Exit;
    end;

    RCnt := DS.RecordCount();
    RowCount := 1 + RCnt;
    FixedRows := 1;

    for R := 0 to RCnt - 1 do
    begin
      for C := 0 to CCnt - 1 do
      begin
        FIdx := DS.FieldIndexOf(FColumns[C].FieldName);
        if FIdx >= 0 then Val := DS.GetRowFieldValue(R, FIdx) else Val := '';
        SetCell(C, R + 1, Val);
      end;
    end;
  finally
    FSyncing := False;
  end;
  SyncRowFromDataset();
end;

procedure TDBGrid.SyncRowFromDataset;
var
  DS: TDataSet;
  TargetRow: Int32;
begin
  if FSyncing then Exit;
  if FDataLink = nil then Exit;
  DS := FDataLink.DataSet;
  if (DS = nil) or (not DS.Active) or (DS.IsEmpty()) then Exit;
  TargetRow := DS.RecNo + 1;
  if (TargetRow >= FixedRows) and (TargetRow < RowCount) and (Row <> TargetRow) then
  begin
    FSyncing := True;
    try
      MoveSel(Col, TargetRow);
    finally
      FSyncing := False;
    end;
  end;
end;

procedure TDBGrid.SyncDatasetCursorToRow;
var
  DS: TDataSet;
  TargetRec: Int32;
begin
  if FSyncing then Exit;
  if FDataLink = nil then Exit;
  DS := FDataLink.DataSet;
  if (DS = nil) or (not DS.Active) or (DS.IsEmpty()) then Exit;
  TargetRec := Row - FixedRows;
  if (TargetRec >= 0) and (TargetRec < DS.RecordCount()) and (DS.RecNo <> TargetRec) then
  begin
    FSyncing := True;
    try
      DS.RecNo := TargetRec;
    finally
      FSyncing := False;
    end;
  end;
end;

function TDBGrid.CanEditCell(ACol, ARow: Int32): Boolean;
var
  DS: TDataSet;
  FIdx: Int32;
  F: TField;
begin
  if FReadOnly or (not (goEditing in Options)) then Exit(False);
  if FDataLink = nil then Exit(False);
  DS := FDataLink.DataSet;
  if (DS = nil) or (not DS.Active) or DS.IsEmpty() then Exit(False);
  if (ARow < FixedRows) or (ARow >= 1 + DS.RecordCount()) then Exit(False);
  if (ACol < 0) or (ACol >= Int32(Length(FColumns))) then Exit(False);
  FIdx := DS.FieldIndexOf(FColumns[ACol].FieldName);
  if FIdx < 0 then Exit(False);
  F := DS.GetField(FIdx);
  Result := (F <> nil) and (not F.ReadOnly);
end;

procedure TDBGrid.CommitEdit(ACol, ARow: Int32; const ANewValue: string);
var
  DS: TDataSet;
  FIdx, TargetRec: Int32;
  F: TField;
  OldVal: string;
begin
  if (FDataLink = nil) or (ACol < 0) or (ACol >= Int32(Length(FColumns))) then Exit;
  DS := FDataLink.DataSet;
  if (DS = nil) or (not DS.Active) or DS.IsEmpty() then Exit;
  TargetRec := ARow - FixedRows;
  if (TargetRec < 0) or (TargetRec >= DS.RecordCount()) then Exit;
  FIdx := DS.FieldIndexOf(FColumns[ACol].FieldName);
  if FIdx < 0 then Exit;
  F := DS.GetField(FIdx);
  if (F = nil) or F.ReadOnly then Exit;

  FUpdatingDataset := True;
  try
    if DS.RecNo <> TargetRec then
      DS.RecNo := TargetRec;
    OldVal := F.AsString;
    if OldVal = ANewValue then Exit;
    try
      DS.Edit();
      F.AsString := ANewValue;
      DS.Post();
      inherited CommitEdit(ACol, ARow, F.AsString);
    except
      if DS.State in [dsEdit, dsInsert] then
        DS.Cancel();
      SetCell(ACol, ARow, OldVal);
      raise;
    end;
  finally
    FUpdatingDataset := False;
  end;
end;

procedure TDBGrid.DoMouseDown(AButton: TMouseButton; AX, AY: Int32);
var
  HitC, HitR: Int32;
  DS: TDataSet;
begin
  MouseToCell(AX, AY, HitC, HitR);
  if (AButton = mbLeft) and (HitR = 0) and (HitC >= 0) and
     (HitC < Int32(Length(FColumns))) and FAllowHeaderSort then
  begin
    SetFocus();
    if (FDataLink <> nil) and (FDataLink.DataSet <> nil) then
    begin
      DS := FDataLink.DataSet;
      if DS is TMemDataset then
      begin
        if FSortCol = HitC then FSortAsc := not FSortAsc
        else
        begin
          FSortCol := HitC;
          FSortAsc := True;
        end;
        TMemDataset(DS).SortByField(FColumns[HitC].FieldName, FSortAsc);
        Exit;
      end;
    end;
  end;
  inherited DoMouseDown(AButton, AX, AY);
  SyncDatasetCursorToRow();
end;

procedure TDBGrid.HandleKeyDown(AVKey: UInt16);
begin
  inherited HandleKeyDown(AVKey);
  SyncDatasetCursorToRow();
end;

{ TDBNavLink & TDBNavigator }

constructor TDBNavLink.Create(ANav: TDBNavigator);
begin
  inherited Create();
  FNav := ANav;
end;

destructor TDBNavLink.Destroy;
begin
  FNav := nil;
  inherited Destroy();
end;

procedure TDBNavLink.ActiveChanged;
begin
  if FNav <> nil then FNav.UpdateButtons();
end;

procedure TDBNavLink.DataSetChanged;
begin
  if FNav <> nil then FNav.UpdateButtons();
end;

procedure TDBNavLink.EditingChanged;
begin
  if FNav <> nil then FNav.UpdateButtons();
end;

procedure TDBNavLink.RecordChanged(AFieldIndex: Int32);
begin
  if FNav <> nil then FNav.UpdateButtons();
end;

constructor TDBNavigator.Create(AOwner: TComponent);
const
  CAPS: array[0..9] of string = (
    '|<', '<', '>', '>|', '+', '-', 'E', 'OK', 'X', 'R'
  );
  HINTS: array[0..9] of string = (
    'First Record', 'Prior Record', 'Next Record', 'Last Record',
    'Insert Record', 'Delete Record', 'Edit Record', 'Post Edits',
    'Cancel Edits', 'Refresh Data'
  );
var
  I: Int32;
  B: TButton;
begin
  inherited Create(AOwner);
  Width := 320;
  Height := 30;
  FInRealign := False;
  FDataLink := TDBNavLink.Create(Self);
  FVisibleButtons := [
    nbFirst, nbPrior, nbNext, nbLast,
    nbInsert, nbDelete, nbEdit, nbPost, nbCancel, nbRefresh
  ];
  for I := 0 to 9 do
  begin
    B := TButton.Create(Self);
    B.Parent := Self;
    B.Caption := CAPS[I];
    B.Hint := HINTS[I];
    B.ShowHint := True;
    B.Tag := Int64(I);
    B.OnClick := @HandleBtnClick;
    FButtons[I] := B;
  end;
  Realign();
  UpdateButtons();
end;

destructor TDBNavigator.Destroy;
var
  I: Int32;
begin
  FOnNavClick := nil;
  for I := 0 to 9 do
    if FButtons[I] <> nil then
    begin
      FButtons[I].OnClick := nil;
      FButtons[I] := nil;
    end;
  if FDataLink <> nil then
  begin
    FDataLink.FNav := nil;
    FDataLink.DataSource := nil;
    FDataLink.Free();
    FDataLink := nil;
  end;
  inherited Destroy();
end;

function TDBNavigator.GetDataSource(): TDataSource;
begin
  if FDataLink <> nil then Result := FDataLink.DataSource
  else Result := nil;
end;

procedure TDBNavigator.SetDataSource(AValue: TDataSource);
begin
  if FDataLink <> nil then
    FDataLink.DataSource := AValue;
  UpdateButtons();
end;

procedure TDBNavigator.SetVisibleButtons(AValue: TDBNavButtons);
begin
  if FVisibleButtons = AValue then Exit;
  FVisibleButtons := AValue;
  Realign();
end;

procedure TDBNavigator.DoResize;
begin
  inherited DoResize();
  Realign();
end;

procedure TDBNavigator.Realign;
var
  VisCount, I, X, BW, BH, Rem, W: Int32;
  WantVis: Boolean;
begin
  if FInRealign then Exit;
  FInRealign := True;
  try
    inherited Realign();
    VisCount := 0;
    for I := 0 to 9 do
    begin
      WantVis := TDBNavButtonKind(I) in FVisibleButtons;
      if (FButtons[I] <> nil) and (FButtons[I].Visible <> WantVis) then
        FButtons[I].Visible := WantVis;
      if WantVis then
        Inc(VisCount);
    end;
    if VisCount = 0 then Exit;
    W := ClientWidth;
    if W < VisCount * 20 then W := Width;
    BH := ClientHeight;
    if BH < 20 then BH := Height;
    BW := W div VisCount;
    Rem := W mod VisCount;
    X := 0;
    for I := 0 to 9 do
    begin
      if (TDBNavButtonKind(I) in FVisibleButtons) and (FButtons[I] <> nil) then
      begin
        if Rem > 0 then
        begin
          FButtons[I].SetBounds(X, 0, BW + 1, BH);
          X := X + BW + 1;
          Dec(Rem);
        end
        else
        begin
          FButtons[I].SetBounds(X, 0, BW, BH);
          X := X + BW;
        end;
      end;
    end;
  finally
    FInRealign := False;
  end;
end;

procedure TDBNavigator.UpdateButtons;
var
  DS: TDataSet;
  IsAct, CanPrev, CanNext, Editing, HasRecs: Boolean;
begin
  DS := nil;
  if FDataLink <> nil then DS := FDataLink.DataSet;
  IsAct := (DS <> nil) and DS.Active;
  Editing := IsAct and (DS.State in [dsEdit, dsInsert]);
  HasRecs := IsAct and (not DS.IsEmpty());
  CanPrev := HasRecs and (not Editing) and (not DS.Bof);
  CanNext := HasRecs and (not Editing) and (not DS.Eof);

  if FButtons[0] <> nil then FButtons[0].Enabled := CanPrev;
  if FButtons[1] <> nil then FButtons[1].Enabled := CanPrev;
  if FButtons[2] <> nil then FButtons[2].Enabled := CanNext;
  if FButtons[3] <> nil then FButtons[3].Enabled := CanNext;
  if FButtons[4] <> nil then FButtons[4].Enabled := IsAct and (not Editing);
  if FButtons[5] <> nil then FButtons[5].Enabled := HasRecs and (not Editing);
  if FButtons[6] <> nil then FButtons[6].Enabled := HasRecs and (not Editing);
  if FButtons[7] <> nil then FButtons[7].Enabled := Editing;
  if FButtons[8] <> nil then FButtons[8].Enabled := Editing;
  if FButtons[9] <> nil then FButtons[9].Enabled := IsAct and (not Editing);
end;

procedure TDBNavigator.HandleBtnClick(Sender: TObject);
var
  TagVal: Int64;
begin
  if Sender is TComponent then
  begin
    TagVal := TComponent(Sender).Tag;
    if (TagVal >= 0) and (TagVal <= 9) then
      BtnClick(TDBNavButtonKind(TagVal));
  end;
end;

procedure TDBNavigator.BtnClick(AButton: TDBNavButtonKind);
var
  DS: TDataSet;
  Ev: TDBNavClickEvent;
begin
  DS := nil;
  if FDataLink <> nil then DS := FDataLink.DataSet;
  if (DS <> nil) and DS.Active then
  begin
    case AButton of
      nbFirst: DS.First();
      nbPrior: DS.Prior();
      nbNext: DS.Next();
      nbLast: DS.Last();
      nbInsert: DS.Insert();
      nbDelete: DS.Delete();
      nbEdit: DS.Edit();
      nbPost: DS.Post();
      nbCancel: DS.Cancel();
      nbRefresh: DS.Refresh();
    end;
  end;
  Ev := FOnNavClick;
  if Assigned(Ev) then Ev(Self, AButton);
end;

end.
