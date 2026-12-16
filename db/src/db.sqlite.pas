{
  DB SQLite Dataset - Live TDataSet/TMemDataset wrapper backed by Data.Sqlite with parameterized CRUD sync.
}
unit db.sqlite;

interface

uses
  SysUtils,
  Data.Sqlite,
  gui.classes,
  db.core,
  db.mem;

type
  TSqliteDataset = class(TMemDataset)
  private
    FDatabase: TSqliteDb;
    FTableName: string;
    FKeyField: string;
    FSqlQuery: string;
    FAutoCommit: Boolean;
    FEditKeyVal: string;
    FEditKeyNull: Boolean;
    procedure BindFieldParam(AStmt: TSqliteStmt; AParamIdx: Int32;
      AFieldIdx: Int32);
    procedure ExecParamStmt(const ASql: string; const ABindOrder: array of Int32;
      AIncludeOldKey: Boolean);
  protected
    procedure InternalOpen; override;
    procedure InternalInitRecord; override;
    procedure InternalPost; override;
    procedure InternalDelete; override;
  public
    constructor Create(AOwner: TComponent); override;

    property Database: TSqliteDb read FDatabase write FDatabase;
    property TableName: string read FTableName write FTableName;
    property KeyField: string read FKeyField write FKeyField;
    property SqlQuery: string read FSqlQuery write FSqlQuery;
    property AutoCommit: Boolean read FAutoCommit write FAutoCommit;
  end;

implementation

uses
  StrUtils;

function QuoteSqlIdent(const AName: string): string;
var
  I: Int;
begin
  Result := '"';
  for I := 0 to Length(AName) - 1 do
    if UInt8(AName[I]) = 34 then Result := Result + '""'
    else Result := Result + Copy(AName, I, 1);
  Result := Result + '"';
end;

constructor TSqliteDataset.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FDatabase := nil;
  FTableName := '';
  FKeyField := 'id';
  FSqlQuery := '';
  FAutoCommit := True;
  FEditKeyVal := '';
  FEditKeyNull := True;
end;

procedure TSqliteDataset.InternalOpen;
var
  Sql: string;
begin
  if (FDatabase <> nil) and FDatabase.IsOpen() then
  begin
    Sql := Trim(FSqlQuery);
    if (Sql = '') and (Trim(FTableName) <> '') then
      Sql := 'SELECT * FROM ' + QuoteSqlIdent(Trim(FTableName));
    if Sql <> '' then
      PopulateFromSqliteStmt(FDatabase, Sql);
  end;
  inherited InternalOpen();
end;

procedure TSqliteDataset.InternalInitRecord;
var
  KIdx: Int32;
begin
  inherited InternalInitRecord();
  FEditKeyVal := '';
  FEditKeyNull := True;
  if (State = dsEdit) and (FKeyField <> '') then
  begin
    KIdx := FieldIndexOf(FKeyField);
    if KIdx >= 0 then
    begin
      FEditKeyNull := GetFieldNull(KIdx);
      if not FEditKeyNull then FEditKeyVal := GetFieldValue(KIdx);
    end;
  end;
end;

procedure TSqliteDataset.BindFieldParam(AStmt: TSqliteStmt; AParamIdx: Int32;
  AFieldIdx: Int32);
var
  F: TField;
  Val: string;
  IsN: Boolean;
  FV: Float64;
begin
  F := GetField(AFieldIdx);
  IsN := GetRowFieldValue(RecNo, AFieldIdx) = '';
  if F = nil then
  begin
    AStmt.BindNull(AParamIdx);
    Exit;
  end;
  if State in [dsEdit, dsInsert] then
    IsN := GetFieldNull(AFieldIdx)
  else
    IsN := GetFieldNull(AFieldIdx);
  if IsN then
  begin
    AStmt.BindNull(AParamIdx);
    Exit;
  end;
  Val := GetFieldValue(AFieldIdx);
  case F.DataType of
    ftInteger: AStmt.BindInt64(AParamIdx, StrToInt64Def(Trim(Val), 0));
    ftFloat:
      begin
        if TryStrToFloat(Trim(Val), FV) then AStmt.BindDouble(AParamIdx, FV)
        else AStmt.BindDouble(AParamIdx, 0.0);
      end;
  else
    AStmt.BindText(AParamIdx, Val);
  end;
end;

procedure TSqliteDataset.ExecParamStmt(const ASql: string; const ABindOrder: array of Int32;
  AIncludeOldKey: Boolean);
var
  Stmt: TSqliteStmt;
  I: Int32;
  KIdx: Int32;
  F: TField;
begin
  Stmt := FDatabase.Prepare(ASql);
  try
    for I := 0 to Int32(Length(ABindOrder)) - 1 do
      BindFieldParam(Stmt, I + 1, ABindOrder[I]);
    if AIncludeOldKey then
    begin
      KIdx := FieldIndexOf(FKeyField);
      if FEditKeyNull then
        Stmt.BindNull(Int32(Length(ABindOrder)) + 1)
      else if (KIdx >= 0) then
      begin
        F := GetField(KIdx);
        if (F <> nil) and (F.DataType = ftInteger) then
          Stmt.BindInt64(Int32(Length(ABindOrder)) + 1, StrToInt64Def(Trim(FEditKeyVal), 0))
        else
          Stmt.BindText(Int32(Length(ABindOrder)) + 1, FEditKeyVal);
      end
      else
        Stmt.BindText(Int32(Length(ABindOrder)) + 1, FEditKeyVal);
    end;
    Stmt.Step();
  finally
    Stmt.FinalizeStmt();
    Stmt.Free();
  end;
end;

procedure TSqliteDataset.InternalPost;
var
  WasInsert: Boolean;
  FCnt, I, KIdx, BCnt: Int32;
  Cols, Placeholders, Sets, Sql: string;
  BindIdx: array of Int32;
  SkipAutoId: Boolean;
  F: TField;
  NewId: Int64;
begin
  WasInsert := (State = dsInsert);
  FCnt := FieldCount();
  KIdx := -1;
  if FKeyField <> '' then KIdx := FieldIndexOf(FKeyField);

  if FAutoCommit and (FDatabase <> nil) and FDatabase.IsOpen() and
     (Trim(FTableName) <> '') and (FCnt > 0) then
  begin
    if WasInsert then
    begin
      SkipAutoId := (KIdx >= 0) and GetFieldNull(KIdx);
      Cols := '';
      Placeholders := '';
      SetLength(BindIdx, 0);
      BCnt := 0;
      for I := 0 to FCnt - 1 do
      begin
        if SkipAutoId and (I = KIdx) then Continue;
        F := GetField(I);
        if F = nil then Continue;
        if BCnt > 0 then
        begin
          Cols := Cols + ', ';
          Placeholders := Placeholders + ', ';
        end;
        Cols := Cols + QuoteSqlIdent(F.FieldName);
        Placeholders := Placeholders + '?';
        SetLength(BindIdx, BCnt + 1);
        BindIdx[BCnt] := I;
        Inc(BCnt);
      end;
      if BCnt > 0 then
      begin
        Sql := 'INSERT INTO ' + QuoteSqlIdent(Trim(FTableName)) +
               ' (' + Cols + ') VALUES (' + Placeholders + ')';
        ExecParamStmt(Sql, BindIdx, False);
      end;
      NewId := FDatabase.LastInsertRowId();
      inherited InternalPost();
      if SkipAutoId and (KIdx >= 0) and (NewId > 0) then
        SetLastPostedKeyValue(KIdx, IntToStr(NewId));
      Exit;
    end
    else if (State = dsEdit) and (KIdx >= 0) then
    begin
      Sets := '';
      SetLength(BindIdx, 0);
      BCnt := 0;
      for I := 0 to FCnt - 1 do
      begin
        F := GetField(I);
        if F = nil then Continue;
        if BCnt > 0 then Sets := Sets + ', ';
        Sets := Sets + QuoteSqlIdent(F.FieldName) + ' = ?';
        SetLength(BindIdx, BCnt + 1);
        BindIdx[BCnt] := I;
        Inc(BCnt);
      end;
      if BCnt > 0 then
      begin
        Sql := 'UPDATE ' + QuoteSqlIdent(Trim(FTableName)) + ' SET ' + Sets +
               ' WHERE ' + QuoteSqlIdent(FKeyField) + ' = ?';
        ExecParamStmt(Sql, BindIdx, True);
      end;
    end;
  end;
  inherited InternalPost();
end;

procedure TSqliteDataset.InternalDelete;
var
  KIdx: Int32;
  KeyVal, Sql: string;
  KeyNull: Boolean;
  Stmt: TSqliteStmt;
  F: TField;
begin
  if FAutoCommit and (FDatabase <> nil) and FDatabase.IsOpen() and
     (Trim(FTableName) <> '') and (FKeyField <> '') then
  begin
    KIdx := FieldIndexOf(FKeyField);
    if KIdx >= 0 then
    begin
      KeyNull := GetFieldNull(KIdx);
      KeyVal := GetFieldValue(KIdx);
      if not KeyNull then
      begin
        Sql := 'DELETE FROM ' + QuoteSqlIdent(Trim(FTableName)) +
               ' WHERE ' + QuoteSqlIdent(FKeyField) + ' = ?';
        Stmt := FDatabase.Prepare(Sql);
        try
          F := GetField(KIdx);
          if (F <> nil) and (F.DataType = ftInteger) then
            Stmt.BindInt64(1, StrToInt64Def(Trim(KeyVal), 0))
          else
            Stmt.BindText(1, KeyVal);
          Stmt.Step();
        finally
          Stmt.FinalizeStmt();
          Stmt.Free();
        end;
      end;
    end;
  end;
  inherited InternalDelete();
end;

end.
