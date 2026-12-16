{
  DB Memory Dataset - In-memory TMemDataset with filtering, sorting, CSV & SQLite integration.
}
unit db.mem;

interface

uses
  SysUtils,
  StrUtils,
  Data.Csv,
  Data.Sqlite,
  gui.classes,
  db.core;

type
  TMemRow = record
    Values: array of string;
    Nulls: array of Boolean;
  end;

  TMemDataset = class(TDataSet)
  private
    FRows: array of TMemRow;
    FView: array of Int32;
    FEditValues: array of string;
    FEditNulls: array of Boolean;
    FInsertAt: Int32;
    FFilterField: string;
    FFilterText: string;
    FFiltered: Boolean;
    FSortField: string;
    FSortAsc: Boolean;
    FIndexField: string;
    FIndexBuckets: array of Int32;
    FIndexNext: array of Int32;
    FIndexBuilt: Boolean;
    FIndexDirty: Boolean;
    procedure SetFilterField(const AValue: string);
    procedure SetFilterText(const AValue: string);
    procedure SetFiltered(AValue: Boolean);
    procedure ResizeAllRowsToFieldCount;
    function CompareRawRows(ARowIdxA, ARowIdxB, AFldIdx: Int32;
      AFldType: TFieldType): Int32;
    procedure QuickSortView(ALo, AHi, AFldIdx: Int32; AFldType: TFieldType;
      AAscending: Boolean);
    procedure RebuildView;
    procedure RebuildHashIndex;
    procedure MarkIndexDirty;
  protected
    procedure SetLastPostedKeyValue(AKeyIdx: Int32; const AValue: string);
    function PopulateFromSqliteStmt(ADb: TSqliteDb; const ASql: string): Int32;
    procedure InternalOpen; override;
    procedure InternalClose; override;
    procedure InternalPost; override;
    procedure InternalCancel; override;
    procedure InternalDelete; override;
    procedure InternalInitRecord; override;
    procedure InternalRefresh; override;
    function InternalRecordCount(): Int32; override;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    function AddField(const AName: string; ADataType: TFieldType = ftString;
      ASize: Int32 = 0; ARequired: Boolean = False;
      const ALabel: string = ''): TField;
    procedure ClearFields;
    procedure ClearRows;
    function GetFieldValue(AFieldIndex: Int32): string; override;
    function GetRowFieldValue(ARow, AFieldIndex: Int32): string; override;
    procedure SetFieldValue(AFieldIndex: Int32; const AValue: string); override;
    function GetFieldNull(AFieldIndex: Int32): Boolean; override;
    procedure SetFieldNull(AFieldIndex: Int32; AIsNull: Boolean); override;
    procedure SortByField(const AFieldName: string; AAscending: Boolean = True);
    procedure ApplyFilter;
    procedure LoadFromCsv(const AText: string; AHasHeader: Boolean = True;
      const ADelimiter: string = ',');
    procedure LoadFromCsvFile(const APath: string; AHasHeader: Boolean = True;
      const ADelimiter: string = ',');
    function SaveToCsv(const ADelimiter: string = ','): string;
    procedure SaveToCsvFile(const APath: string; const ADelimiter: string = ',');
    function LoadFromSqlite(ADb: TSqliteDb; const ASql: string): Int32;
    procedure BuildIndex(const AFieldName: string);
    procedure DropIndex;
    function HasIndex(): Boolean;
    function IndexedField(): string;
    function LocateIndexed(const AFieldName, AValue: string): Boolean;
    function Locate(const AFieldName, AValue: string;
      ACaseInsensitive: Boolean = True): Boolean; override;

    property FilterField: string read FFilterField write SetFilterField;
    property FilterText: string read FFilterText write SetFilterText;
    property Filtered: Boolean read FFiltered write SetFiltered;
    property SortField: string read FSortField;
    property SortAscending: Boolean read FSortAsc;
  end;

implementation

constructor TMemDataset.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FInsertAt := -1;
  FFilterField := '';
  FFilterText := '';
  FFiltered := False;
  FSortField := '';
  FSortAsc := True;
  FIndexField := '';
  FIndexBuilt := False;
  FIndexDirty := False;
end;

destructor TMemDataset.Destroy;
begin
  SetLength(FIndexBuckets, 0);
  SetLength(FIndexNext, 0);
  SetLength(FEditValues, 0);
  SetLength(FEditNulls, 0);
  SetLength(FView, 0);
  SetLength(FRows, 0);
  inherited Destroy();
end;

function Fnv1aHashCI(const S: string): UInt32;
var
  I, N: Int;
  B: UInt8;
begin
  Result := UInt32(2166136261);
  N := Length(S);
  for I := 0 to N - 1 do
  begin
    B := UInt8(S[I]);
    if (B >= 65) and (B <= 90) then B := B + 32;
    Result := (Result xor UInt32(B)) * UInt32(16777619);
  end;
end;

procedure TMemDataset.MarkIndexDirty;
begin
  if FIndexField <> '' then
    FIndexDirty := True;
end;

procedure TMemDataset.RebuildHashIndex;
var
  FIdx, NView, BCap, Mask, VIdx, RawIdx, H: Int;
  Val: string;
begin
  SetLength(FIndexBuckets, 0);
  SetLength(FIndexNext, 0);
  FIndexBuilt := False;
  FIndexDirty := False;
  if FIndexField = '' then Exit;
  FIdx := FieldIndexOf(FIndexField);
  if FIdx < 0 then Exit;

  NView := Length(FView);
  BCap := 16;
  while BCap < NView * 2 do
    BCap := BCap * 2;
  SetLength(FIndexBuckets, BCap);
  for H := 0 to BCap - 1 do
    FIndexBuckets[H] := -1;
  SetLength(FIndexNext, NView);
  Mask := BCap - 1;
  for VIdx := 0 to NView - 1 do
  begin
    RawIdx := FView[VIdx];
    if (RawIdx >= 0) and (RawIdx < Int(Length(FRows))) and
       (FIdx < Int(Length(FRows[RawIdx].Values))) then
      Val := FRows[RawIdx].Values[FIdx]
    else
      Val := '';
    H := Int(Fnv1aHashCI(Val)) and Mask;
    FIndexNext[VIdx] := FIndexBuckets[H];
    FIndexBuckets[H] := Int32(VIdx);
  end;
  FIndexBuilt := True;
end;

procedure TMemDataset.BuildIndex(const AFieldName: string);
begin
  if FieldIndexOf(AFieldName) < 0 then Exit;
  FIndexField := AFieldName;
  if Active then RebuildHashIndex()
  else FIndexDirty := True;
end;

procedure TMemDataset.DropIndex;
begin
  FIndexField := '';
  FIndexBuilt := False;
  FIndexDirty := False;
  SetLength(FIndexBuckets, 0);
  SetLength(FIndexNext, 0);
end;

function TMemDataset.HasIndex(): Boolean;
begin
  Result := FIndexField <> '';
end;

function TMemDataset.IndexedField(): string;
begin
  Result := FIndexField;
end;

function TMemDataset.LocateIndexed(const AFieldName, AValue: string): Boolean;
var
  FIdx, BCap, Mask, H, VIdx, RawIdx: Int;
  Cur: string;
begin
  CheckActive();
  if State in [dsEdit, dsInsert] then Post();
  if not SameText(FIndexField, AFieldName) then
    BuildIndex(AFieldName);
  FIdx := FieldIndexOf(FIndexField);
  if FIdx < 0 then Exit(False);
  if (not FIndexBuilt) or FIndexDirty then
    RebuildHashIndex();
  BCap := Length(FIndexBuckets);
  if BCap <= 0 then Exit(False);
  Mask := BCap - 1;
  H := Int(Fnv1aHashCI(AValue)) and Mask;
  VIdx := FIndexBuckets[H];
  while VIdx >= 0 do
  begin
    RawIdx := FView[VIdx];
    if (RawIdx >= 0) and (RawIdx < Int(Length(FRows))) and
       (FIdx < Int(Length(FRows[RawIdx].Values))) then
      Cur := FRows[RawIdx].Values[FIdx]
    else
      Cur := '';
    if SameText(Cur, AValue) then
    begin
      RecNo := Int32(VIdx);
      Exit(True);
    end;
    VIdx := FIndexNext[VIdx];
  end;
  Result := False;
end;

function TMemDataset.Locate(const AFieldName, AValue: string;
  ACaseInsensitive: Boolean): Boolean;
begin
  if ACaseInsensitive and (FIndexField <> '') and SameText(AFieldName, FIndexField) then
    Exit(LocateIndexed(AFieldName, AValue));
  Result := inherited Locate(AFieldName, AValue, ACaseInsensitive);
end;

procedure TMemDataset.SetLastPostedKeyValue(AKeyIdx: Int32; const AValue: string);
var
  RawIdx: Int32;
begin
  if (RecNo < 0) or (RecNo >= Int32(Length(FView))) then Exit;
  RawIdx := FView[RecNo];
  if (RawIdx < 0) or (RawIdx >= Int32(Length(FRows))) then Exit;
  if (AKeyIdx >= 0) and (AKeyIdx < Int32(Length(FRows[RawIdx].Values))) then
  begin
    FRows[RawIdx].Values[AKeyIdx] := AValue;
    FRows[RawIdx].Nulls[AKeyIdx] := False;
    MarkIndexDirty();
  end;
end;

procedure TMemDataset.ResizeAllRowsToFieldCount;
var
  FCnt, R, OldLen, K: Int;
begin
  FCnt := FieldCount();
  for R := 0 to Length(FRows) - 1 do
  begin
    OldLen := Length(FRows[R].Values);
    if OldLen < FCnt then
    begin
      SetLength(FRows[R].Values, FCnt);
      SetLength(FRows[R].Nulls, FCnt);
      for K := OldLen to FCnt - 1 do
      begin
        FRows[R].Values[K] := '';
        FRows[R].Nulls[K] := True;
      end;
    end;
  end;
end;

function TMemDataset.AddField(const AName: string; ADataType: TFieldType;
  ASize: Int32; ARequired: Boolean; const ALabel: string): TField;
var
  F: TField;
begin
  F := TField.Create(Self, FieldCount(), AName, ADataType, ASize);
  F.Required := ARequired;
  if ALabel <> '' then F.DisplayLabel := ALabel;
  AddFieldObject(F);
  ResizeAllRowsToFieldCount();
  Result := F;
end;

procedure TMemDataset.ClearFields;
begin
  Close();
  ClearRows();
  ClearFieldObjects();
end;

procedure TMemDataset.ClearRows;
begin
  SetLength(FRows, 0);
  SetLength(FView, 0);
  SetLength(FEditValues, 0);
  SetLength(FEditNulls, 0);
  SetInternalRecNo(-1);
  if Active then
    DataEvent(deDataSetChange, -1);
end;

procedure TMemDataset.SetFilterField(const AValue: string);
begin
  if FFilterField = AValue then Exit;
  FFilterField := AValue;
  if FFiltered and Active then ApplyFilter();
end;

procedure TMemDataset.SetFilterText(const AValue: string);
begin
  if FFilterText = AValue then Exit;
  FFilterText := AValue;
  if FFiltered and Active then ApplyFilter();
end;

procedure TMemDataset.SetFiltered(AValue: Boolean);
begin
  if FFiltered = AValue then Exit;
  FFiltered := AValue;
  if Active then ApplyFilter();
end;

procedure TMemDataset.RebuildView;
var
  R, C, FilterCol, FCnt, W: Int;
  Q: string;
  Match: Boolean;
begin
  FCnt := FieldCount();
  SetLength(FView, 0);
  if Length(FRows) = 0 then Exit;

  Q := Trim(FFilterText);
  if (not FFiltered) or (Q = '') then
  begin
    SetLength(FView, Length(FRows));
    for R := 0 to Length(FRows) - 1 do
      FView[R] := Int32(R);
    Exit;
  end;

  FilterCol := -1;
  if Trim(FFilterField) <> '' then
    FilterCol := FieldIndexOf(Trim(FFilterField));

  SetLength(FView, Length(FRows));
  W := 0;
  for R := 0 to Length(FRows) - 1 do
  begin
    Match := False;
    if (FilterCol >= 0) and (FilterCol < Length(FRows[R].Values)) then
    begin
      if ContainsText(FRows[R].Values[FilterCol], Q) then
        Match := True;
    end
    else
    begin
      for C := 0 to FCnt - 1 do
        if (C < Length(FRows[R].Values)) and ContainsText(FRows[R].Values[C], Q) then
        begin
          Match := True;
          Break;
        end;
    end;
    if Match then
    begin
      FView[W] := Int32(R);
      Inc(W);
    end;
  end;
  SetLength(FView, W);
end;

function TMemDataset.CompareRawRows(ARowIdxA, ARowIdxB, AFldIdx: Int32;
  AFldType: TFieldType): Int32;
var
  SA, SB: string;
  IA, IB: Int64;
  FA, FB: Float64;
  OkA, OkB: Boolean;
begin
  SA := '';
  SB := '';
  if (AFldIdx >= 0) and (AFldIdx < Length(FRows[ARowIdxA].Values)) then
    SA := FRows[ARowIdxA].Values[AFldIdx];
  if (AFldIdx >= 0) and (AFldIdx < Length(FRows[ARowIdxB].Values)) then
    SB := FRows[ARowIdxB].Values[AFldIdx];

  case AFldType of
    ftInteger, ftInt64:
      begin
        OkA := TryStrToInt64(Trim(SA), IA);
        OkB := TryStrToInt64(Trim(SB), IB);
        if OkA and OkB then
        begin
          if IA < IB then Exit(-1);
          if IA > IB then Exit(1);
          Exit(0);
        end;
      end;
    ftFloat:
      begin
        OkA := TryStrToFloat(Trim(SA), FA);
        OkB := TryStrToFloat(Trim(SB), FB);
        if OkA and OkB then
        begin
          if FA < FB then Exit(-1);
          if FA > FB then Exit(1);
          Exit(0);
        end;
      end;
  end;
  Result := CompareText(SA, SB);
end;

procedure TMemDataset.QuickSortView(ALo, AHi, AFldIdx: Int32; AFldType: TFieldType;
  AAscending: Boolean);
var
  I, J, PivotIdx, Tmp, Cmp: Int32;
begin
  if ALo >= AHi then Exit;
  I := ALo;
  J := AHi;
  PivotIdx := FView[(ALo + AHi) div 2];
  while I <= J do
  begin
    while True do
    begin
      Cmp := CompareRawRows(FView[I], PivotIdx, AFldIdx, AFldType);
      if not AAscending then Cmp := -Cmp;
      if Cmp >= 0 then Break;
      Inc(I);
    end;
    while True do
    begin
      Cmp := CompareRawRows(FView[J], PivotIdx, AFldIdx, AFldType);
      if not AAscending then Cmp := -Cmp;
      if Cmp <= 0 then Break;
      Dec(J);
    end;
    if I <= J then
    begin
      Tmp := FView[I];
      FView[I] := FView[J];
      FView[J] := Tmp;
      Inc(I);
      Dec(J);
    end;
  end;
  if ALo < J then QuickSortView(ALo, J, AFldIdx, AFldType, AAscending);
  if I < AHi then QuickSortView(I, AHi, AFldIdx, AFldType, AAscending);
end;

procedure TMemDataset.ApplyFilter;
begin
  if State in [dsEdit, dsInsert] then Cancel();
  RebuildView();
  MarkIndexDirty();
  if FSortField <> '' then
    SortByField(FSortField, FSortAsc)
  else
  begin
    if Length(FView) > 0 then SetInternalRecNo(0)
    else SetInternalRecNo(-1);
    DataEvent(deDataSetChange, -1);
  end;
end;

procedure TMemDataset.SortByField(const AFieldName: string; AAscending: Boolean);
var
  FIdx: Int32;
  F: TField;
begin
  FIdx := FieldIndexOf(AFieldName);
  if FIdx < 0 then Exit;
  FSortField := AFieldName;
  FSortAsc := AAscending;
  if not Active then Exit;
  if State in [dsEdit, dsInsert] then Post();
  F := GetField(FIdx);
  if Length(FView) > 1 then
    QuickSortView(0, Int32(Length(FView)) - 1, FIdx, F.DataType, AAscending);
  MarkIndexDirty();
  if Length(FView) > 0 then SetInternalRecNo(0)
  else SetInternalRecNo(-1);
  DataEvent(deDataSetChange, -1);
end;

procedure TMemDataset.InternalOpen;
begin
  ResizeAllRowsToFieldCount();
  RebuildView();
  if (FSortField <> '') and (FieldIndexOf(FSortField) >= 0) and (Length(FView) > 1) then
    QuickSortView(0, Int32(Length(FView)) - 1, FieldIndexOf(FSortField),
      FieldByName(FSortField).DataType, FSortAsc);
end;

procedure TMemDataset.InternalClose;
begin
  SetLength(FEditValues, 0);
  SetLength(FEditNulls, 0);
  SetLength(FView, 0);
  FInsertAt := -1;
end;

procedure TMemDataset.InternalInitRecord;
var
  FCnt, I, RawIdx: Int;
begin
  FCnt := FieldCount();
  SetLength(FEditValues, FCnt);
  SetLength(FEditNulls, FCnt);
  if State = dsInsert then
  begin
    for I := 0 to FCnt - 1 do
    begin
      FEditValues[I] := '';
      FEditNulls[I] := True;
    end;
    if (RecNo >= 0) and (RecNo < Int32(Length(FView))) then
      FInsertAt := RecNo
    else
      FInsertAt := Int32(Length(FView));
  end
  else if (State = dsEdit) and (RecNo >= 0) and (RecNo < Int32(Length(FView))) then
  begin
    FInsertAt := -1;
    RawIdx := FView[RecNo];
    for I := 0 to FCnt - 1 do
    begin
      if I < Length(FRows[RawIdx].Values) then
      begin
        FEditValues[I] := FRows[RawIdx].Values[I];
        FEditNulls[I] := FRows[RawIdx].Nulls[I];
      end
      else
      begin
        FEditValues[I] := '';
        FEditNulls[I] := True;
      end;
    end;
  end;
end;

procedure TMemDataset.InternalPost;
var
  FCnt, I, RawIdx, VLen, K: Int;
  F: TField;
begin
  FCnt := FieldCount();
  for I := 0 to FCnt - 1 do
  begin
    F := GetField(I);
    if (F <> nil) and F.Required then
    begin
      if FEditNulls[I] or (Trim(FEditValues[I]) = '') then
      begin
        {$IFDEF DEBUG}
        raise EDatabaseError.Create('Required field "' + F.FieldName +
          '" cannot be empty [db.mem.TMemDataset.InternalPost] (RecNo=' + IntToStr(RecNo) +
          '; hint: libinfo --explain EDatabaseError)');
        {$ELSE}
        raise EDatabaseError.Create('Required field "' + F.FieldName + '" cannot be empty');
        {$ENDIF}
      end;
    end;
  end;

  if State = dsEdit then
  begin
    if (RecNo >= 0) and (RecNo < Int32(Length(FView))) then
    begin
      RawIdx := FView[RecNo];
      SetLength(FRows[RawIdx].Values, FCnt);
      SetLength(FRows[RawIdx].Nulls, FCnt);
      for I := 0 to FCnt - 1 do
      begin
        FRows[RawIdx].Values[I] := FEditValues[I];
        FRows[RawIdx].Nulls[I] := FEditNulls[I];
      end;
    end;
  end
  else if State = dsInsert then
  begin
    RawIdx := Int(Length(FRows));
    SetLength(FRows, RawIdx + 1);
    SetLength(FRows[RawIdx].Values, FCnt);
    SetLength(FRows[RawIdx].Nulls, FCnt);
    for I := 0 to FCnt - 1 do
    begin
      FRows[RawIdx].Values[I] := FEditValues[I];
      FRows[RawIdx].Nulls[I] := FEditNulls[I];
    end;

    VLen := Length(FView);
    if (FInsertAt < 0) or (FInsertAt > VLen) then
      FInsertAt := Int32(VLen);
    SetLength(FView, VLen + 1);
    for K := VLen downto FInsertAt + 1 do
      FView[K] := FView[K - 1];
    FView[FInsertAt] := Int32(RawIdx);
    SetInternalRecNo(FInsertAt);
  end;

  FInsertAt := -1;
  SetLength(FEditValues, 0);
  SetLength(FEditNulls, 0);
  MarkIndexDirty();
end;

procedure TMemDataset.InternalCancel;
begin
  FInsertAt := -1;
  SetLength(FEditValues, 0);
  SetLength(FEditNulls, 0);
  MarkIndexDirty();
end;

procedure TMemDataset.InternalDelete;
var
  CurV, RawIdx, K, N: Int;
begin
  CurV := RecNo;
  if (CurV < 0) or (CurV >= Length(FView)) then Exit;
  RawIdx := FView[CurV];

  N := Length(FView);
  for K := CurV to N - 2 do
    FView[K] := FView[K + 1];
  SetLength(FView, N - 1);

  N := Length(FRows);
  for K := RawIdx to N - 2 do
    FRows[K] := FRows[K + 1];
  SetLength(FRows, N - 1);

  for K := 0 to Length(FView) - 1 do
    if FView[K] > RawIdx then
      FView[K] := FView[K] - 1;
  MarkIndexDirty();

  if Length(FView) = 0 then
    SetInternalRecNo(-1)
  else if CurV >= Length(FView) then
    SetInternalRecNo(Int32(Length(FView)) - 1);
end;

procedure TMemDataset.InternalRefresh;
begin
  RebuildView();
  if (FSortField <> '') and (FieldIndexOf(FSortField) >= 0) and (Length(FView) > 1) then
    QuickSortView(0, Int32(Length(FView)) - 1, FieldIndexOf(FSortField),
      FieldByName(FSortField).DataType, FSortAsc);
end;

function TMemDataset.InternalRecordCount(): Int32;
begin
  Result := Int32(Length(FView));
end;

function TMemDataset.GetFieldValue(AFieldIndex: Int32): string;
var
  RawIdx: Int32;
begin
  if not Active then Exit('');
  if (AFieldIndex < 0) or (AFieldIndex >= FieldCount()) then Exit('');
  if State in [dsEdit, dsInsert] then
  begin
    if AFieldIndex < Length(FEditValues) then Exit(FEditValues[AFieldIndex]);
    Exit('');
  end;
  if (RecNo < 0) or (RecNo >= Int32(Length(FView))) then Exit('');
  RawIdx := FView[RecNo];
  if (RawIdx < 0) or (RawIdx >= Int32(Length(FRows))) then Exit('');
  if AFieldIndex < Length(FRows[RawIdx].Values) then
    Result := FRows[RawIdx].Values[AFieldIndex]
  else
    Result := '';
end;

function TMemDataset.GetRowFieldValue(ARow, AFieldIndex: Int32): string;
var
  RawIdx: Int32;
begin
  if not Active then Exit('');
  if (AFieldIndex < 0) or (AFieldIndex >= FieldCount()) then Exit('');
  if (ARow = RecNo) and (State in [dsEdit, dsInsert]) then
  begin
    if AFieldIndex < Length(FEditValues) then Exit(FEditValues[AFieldIndex]);
    Exit('');
  end;
  if (ARow < 0) or (ARow >= Int32(Length(FView))) then Exit('');
  RawIdx := FView[ARow];
  if (RawIdx < 0) or (RawIdx >= Int32(Length(FRows))) then Exit('');
  if AFieldIndex < Length(FRows[RawIdx].Values) then
    Result := FRows[RawIdx].Values[AFieldIndex]
  else
    Result := '';
end;

procedure TMemDataset.SetFieldValue(AFieldIndex: Int32; const AValue: string);
begin
  CheckActive();
  if (AFieldIndex < 0) or (AFieldIndex >= FieldCount()) then Exit;
  if not (State in [dsEdit, dsInsert]) then
    Edit();
  if AFieldIndex < Length(FEditValues) then
  begin
    FEditValues[AFieldIndex] := AValue;
    FEditNulls[AFieldIndex] := False;
    DataEvent(deFieldChange, AFieldIndex);
  end;
end;

function TMemDataset.GetFieldNull(AFieldIndex: Int32): Boolean;
var
  RawIdx: Int32;
begin
  if not Active then Exit(True);
  if (AFieldIndex < 0) or (AFieldIndex >= FieldCount()) then Exit(True);
  if State in [dsEdit, dsInsert] then
  begin
    if AFieldIndex < Length(FEditNulls) then Exit(FEditNulls[AFieldIndex]);
    Exit(True);
  end;
  if (RecNo < 0) or (RecNo >= Int32(Length(FView))) then Exit(True);
  RawIdx := FView[RecNo];
  if (RawIdx < 0) or (RawIdx >= Int32(Length(FRows))) then Exit(True);
  if AFieldIndex < Length(FRows[RawIdx].Nulls) then
    Result := FRows[RawIdx].Nulls[AFieldIndex]
  else
    Result := True;
end;

procedure TMemDataset.SetFieldNull(AFieldIndex: Int32; AIsNull: Boolean);
begin
  CheckActive();
  if (AFieldIndex < 0) or (AFieldIndex >= FieldCount()) then Exit;
  if not (State in [dsEdit, dsInsert]) then
    Edit();
  if AFieldIndex < Length(FEditNulls) then
  begin
    FEditNulls[AFieldIndex] := AIsNull;
    if AIsNull then FEditValues[AFieldIndex] := '';
    DataEvent(deFieldChange, AFieldIndex);
  end;
end;

procedure TMemDataset.LoadFromCsv(const AText: string; AHasHeader: Boolean;
  const ADelimiter: string);
var
  Tbl: TCsvTable;
  StartRow, MaxCols, R, C, FCnt, OutIdx: Int;
  FName: string;
begin
  Close();
  ClearRows();
  Tbl := ParseCsv(AText, ADelimiter);
  if Length(Tbl) = 0 then
  begin
    Open();
    Exit;
  end;

  MaxCols := 0;
  for R := 0 to Length(Tbl) - 1 do
    if Length(Tbl[R]) > MaxCols then MaxCols := Length(Tbl[R]);

  if FieldCount() = 0 then
  begin
    for C := 0 to MaxCols - 1 do
    begin
      if AHasHeader and (C < Length(Tbl[0])) and (Trim(Tbl[0][C]) <> '') then
        FName := Trim(Tbl[0][C])
      else
        FName := 'Col' + IntToStr(C);
      AddField(FName, ftString);
    end;
  end;

  if AHasHeader then StartRow := 1 else StartRow := 0;
  FCnt := FieldCount();
  if Length(Tbl) > StartRow then
  begin
    SetLength(FRows, Length(Tbl) - StartRow);
    OutIdx := 0;
    for R := StartRow to Length(Tbl) - 1 do
    begin
      SetLength(FRows[OutIdx].Values, FCnt);
      SetLength(FRows[OutIdx].Nulls, FCnt);
      for C := 0 to FCnt - 1 do
      begin
        if C < Length(Tbl[R]) then
        begin
          FRows[OutIdx].Values[C] := Tbl[R][C];
          FRows[OutIdx].Nulls[C] := (Tbl[R][C] = '');
        end
        else
        begin
          FRows[OutIdx].Values[C] := '';
          FRows[OutIdx].Nulls[C] := True;
        end;
      end;
      Inc(OutIdx);
    end;
  end;
  Open();
end;

procedure TMemDataset.LoadFromCsvFile(const APath: string; AHasHeader: Boolean;
  const ADelimiter: string);
var
  Tbl: TCsvTable;
  Txt: string;
begin
  if not FileExists(APath) then
    raise EDatabaseError.Create('CSV file not found: ' + APath);
  Tbl := ParseCsvFile(APath, ADelimiter);
  Txt := FormatCsv(Tbl, ADelimiter, False);
  LoadFromCsv(Txt, AHasHeader, ADelimiter);
end;

function TMemDataset.SaveToCsv(const ADelimiter: string): string;
var
  Tbl: TCsvTable;
  FCnt, RCnt, R, C, RawIdx: Int;
  F: TField;
begin
  FCnt := FieldCount();
  if Active then RCnt := Length(FView) else RCnt := Length(FRows);
  SetLength(Tbl, RCnt + 1);
  SetLength(Tbl[0], FCnt);
  for C := 0 to FCnt - 1 do
  begin
    F := GetField(C);
    if F <> nil then Tbl[0][C] := F.FieldName
    else Tbl[0][C] := '';
  end;
  for R := 0 to RCnt - 1 do
  begin
    if Active then RawIdx := FView[R] else RawIdx := Int32(R);
    SetLength(Tbl[R + 1], FCnt);
    for C := 0 to FCnt - 1 do
      if C < Length(FRows[RawIdx].Values) then
        Tbl[R + 1][C] := FRows[RawIdx].Values[C]
      else
        Tbl[R + 1][C] := '';
  end;
  Result := FormatCsv(Tbl, ADelimiter, False);
end;

procedure TMemDataset.SaveToCsvFile(const APath: string; const ADelimiter: string);
var
  Tbl: TCsvTable;
  FCnt, RCnt, R, C, RawIdx: Int;
  F: TField;
begin
  FCnt := FieldCount();
  if Active then RCnt := Length(FView) else RCnt := Length(FRows);
  SetLength(Tbl, RCnt + 1);
  SetLength(Tbl[0], FCnt);
  for C := 0 to FCnt - 1 do
  begin
    F := GetField(C);
    if F <> nil then Tbl[0][C] := F.FieldName
    else Tbl[0][C] := '';
  end;
  for R := 0 to RCnt - 1 do
  begin
    if Active then RawIdx := FView[R] else RawIdx := Int32(R);
    SetLength(Tbl[R + 1], FCnt);
    for C := 0 to FCnt - 1 do
      if C < Length(FRows[RawIdx].Values) then
        Tbl[R + 1][C] := FRows[RawIdx].Values[C]
      else
        Tbl[R + 1][C] := '';
  end;
  WriteCsvFile(APath, Tbl, ADelimiter, False);
end;

function TMemDataset.PopulateFromSqliteStmt(ADb: TSqliteDb; const ASql: string): Int32;
var
  Stmt: TSqliteStmt;
  I, ColCnt, RowCap, RowIdx: Int32;
  AutoCols: Boolean;
begin
  if (ADb = nil) or (not ADb.IsOpen()) or (Trim(ASql) = '') then Exit(0);
  AutoCols := (FieldCount() = 0);

  Stmt := ADb.Prepare(ASql);
  try
    ColCnt := Stmt.ColumnCount();
    if AutoCols then
      for I := 0 to ColCnt - 1 do
        AddField(Stmt.ColumnName(I), ftString);

    RowCap := 16;
    RowIdx := 0;
    SetLength(FRows, RowCap);
    while Stmt.Step() do
    begin
      if RowIdx >= RowCap then
      begin
        RowCap := RowCap * 2;
        SetLength(FRows, RowCap);
      end;
      SetLength(FRows[RowIdx].Values, ColCnt);
      SetLength(FRows[RowIdx].Nulls, ColCnt);
      for I := 0 to ColCnt - 1 do
      begin
        if Stmt.ColumnIsNull(I) then
        begin
          FRows[RowIdx].Values[I] := '';
          FRows[RowIdx].Nulls[I] := True;
        end
        else
        begin
          FRows[RowIdx].Values[I] := Stmt.ColumnText(I);
          FRows[RowIdx].Nulls[I] := False;
        end;
      end;
      Inc(RowIdx);
    end;
    SetLength(FRows, RowIdx);
  finally
    Stmt.FinalizeStmt();
    Stmt.Free();
  end;
  MarkIndexDirty();
  Result := Int32(Length(FRows));
end;

function TMemDataset.LoadFromSqlite(ADb: TSqliteDb; const ASql: string): Int32;
begin
  Close();
  ClearFields();
  PopulateFromSqliteStmt(ADb, ASql);
  Open();
  Result := RecordCount();
end;

end.
