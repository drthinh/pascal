{
  DB Core - Abstract TDataSet, TField, TDataSource, and TDataLink for libdb.a
  Uses Blaise 0-based strings and [Weak] back-references for 0-leak ARC lifetimes.
}
unit db.core;

interface

uses
  SysUtils,
  gui.classes;

type
  EDatabaseError = class(Exception);

  TFieldType = (
    ftString,
    ftInteger,
    ftInt64,
    ftFloat,
    ftBoolean,
    ftDateTime
  );

  TDataSetState = (
    dsInactive,
    dsBrowse,
    dsEdit,
    dsInsert
  );

  TDataEvent = (
    deDataChange,
    deStateChange,
    deDataSetChange,
    deFieldChange,
    deUpdateRecord
  );

  TDataSetNotifyEvent = procedure(ADataSet: TObject) of object;
  TFieldChangeEvent = procedure(ASender: TObject; AFieldIndex: Int32) of object;

  TDataSet = class;
  TDataSource = class;
  TDataLink = class;

  TDataSourceRef = class
  public
    [Weak] Source: TDataSource;
    destructor Destroy; override;
  end;

  TDataLinkRef = class
  public
    [Weak] Link: TDataLink;
    destructor Destroy; override;
  end;

  TField = class
  private
    [Weak] FDataSet: TDataSet;
    FIndex: Int32;
    FFieldName: string;
    FDisplayLabel: string;
    FDataType: TFieldType;
    FSize: Int32;
    FDisplayWidth: Int32;
    FRequired: Boolean;
    FReadOnly: Boolean;
    function GetAsString(): string;
    procedure SetAsString(const AValue: string);
    function GetAsInteger(): Int32;
    procedure SetAsInteger(AValue: Int32);
    function GetAsInt64(): Int64;
    procedure SetAsInt64(AValue: Int64);
    function GetAsFloat(): Float64;
    procedure SetAsFloat(AValue: Float64);
    function GetAsBoolean(): Boolean;
    procedure SetAsBoolean(AValue: Boolean);
    function GetIsNull(): Boolean;
    function GetDisplayText(): string;
  public
    constructor Create(ADataSet: TDataSet; AIndex: Int32; const AName: string;
      ADataType: TFieldType; ASize: Int32 = 0);
    destructor Destroy; override;
    procedure Clear;
    property DataSet: TDataSet read FDataSet;
    property Index: Int32 read FIndex write FIndex;
    property FieldName: string read FFieldName write FFieldName;
    property DisplayLabel: string read FDisplayLabel write FDisplayLabel;
    property DataType: TFieldType read FDataType write FDataType;
    property Size: Int32 read FSize write FSize;
    property DisplayWidth: Int32 read FDisplayWidth write FDisplayWidth;
    property Required: Boolean read FRequired write FRequired;
    property ReadOnly: Boolean read FReadOnly write FReadOnly;
    property AsString: string read GetAsString write SetAsString;
    property AsInteger: Int32 read GetAsInteger write SetAsInteger;
    property AsInt64: Int64 read GetAsInt64 write SetAsInt64;
    property AsFloat: Float64 read GetAsFloat write SetAsFloat;
    property AsBoolean: Boolean read GetAsBoolean write SetAsBoolean;
    property IsNull: Boolean read GetIsNull;
    property DisplayText: string read GetDisplayText;
  end;

  TDataLink = class
  private
    [Weak] FDataSource: TDataSource;
    FReadOnly: Boolean;
    function GetDataSet(): TDataSet;
    function GetActive(): Boolean;
    function GetEditing(): Boolean;
    procedure SetDataSource(AValue: TDataSource);
  protected
    procedure ActiveChanged; virtual;
    procedure DataSetChanged; virtual;
    procedure EditingChanged; virtual;
    procedure RecordChanged(AFieldIndex: Int32); virtual;
    procedure UpdateData; virtual;
  public
    constructor Create;
    destructor Destroy; override;
    procedure DataEvent(AEvent: TDataEvent; AFieldIndex: Int32); virtual;
    function Edit(): Boolean;
    procedure UpdateRecord;
    property DataSource: TDataSource read FDataSource write SetDataSource;
    property DataSet: TDataSet read GetDataSet;
    property Active: Boolean read GetActive;
    property Editing: Boolean read GetEditing;
    property ReadOnly: Boolean read FReadOnly write FReadOnly;
  end;

  TDataSet = class(TComponent)
  private
    FFields: array of TField;
    FDataSources: array of TDataSourceRef;
    FState: TDataSetState;
    FRecNo: Int32;
    FBof: Boolean;
    FEof: Boolean;
    FDisableCount: Int32;
    FBeforeOpen: TDataSetNotifyEvent;
    FAfterOpen: TDataSetNotifyEvent;
    FBeforeClose: TDataSetNotifyEvent;
    FAfterClose: TDataSetNotifyEvent;
    FBeforeScroll: TDataSetNotifyEvent;
    FAfterScroll: TDataSetNotifyEvent;
    FBeforePost: TDataSetNotifyEvent;
    FAfterPost: TDataSetNotifyEvent;
    FBeforeDelete: TDataSetNotifyEvent;
    FAfterDelete: TDataSetNotifyEvent;
    FOnNewRecord: TDataSetNotifyEvent;
    function GetActive(): Boolean;
    procedure SetActive(AValue: Boolean);
    procedure SetRecNo(AValue: Int32);
    procedure CompactDataSources;
    procedure SyncCursorBounds;
    procedure FireEvent(AEv: TDataSetNotifyEvent);
  protected
    function AddFieldObject(AField: TField): TField;
    procedure ClearFieldObjects;
    procedure SetState(AValue: TDataSetState);
    procedure SetInternalRecNo(AValue: Int32);
    procedure InternalOpen; virtual;
    procedure InternalClose; virtual;
    procedure InternalPost; virtual;
    procedure InternalCancel; virtual;
    procedure InternalDelete; virtual;
    procedure InternalInitRecord; virtual;
    procedure InternalRefresh; virtual;
    function InternalRecordCount(): Int32; virtual;
    procedure CheckActive;
    procedure CheckCanModify;
    procedure DataEvent(AEvent: TDataEvent; AFieldIndex: Int32 = -1); virtual;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    procedure RegisterDataSource(ASource: TDataSource);
    procedure UnregisterDataSource(ASource: TDataSource);
    procedure Open;
    procedure Close;
    procedure First;
    procedure Prior;
    procedure Next;
    procedure Last;
    function MoveBy(ADistance: Int32): Int32;
    procedure Edit;
    procedure Insert;
    procedure Append;
    procedure Post;
    procedure Cancel;
    procedure Delete;
    procedure Refresh;
    procedure DisableControls;
    procedure EnableControls;
    function ControlsDisabled(): Boolean;
    function IsEmpty(): Boolean;
    function RecordCount(): Int32; virtual;
    function FieldCount(): Int32;
    function GetField(AIndex: Int32): TField;
    function FieldIndexOf(const AName: string): Int32;
    function FieldByName(const AName: string): TField;
    function GetFieldValue(AFieldIndex: Int32): string; virtual;
    function GetRowFieldValue(ARow, AFieldIndex: Int32): string; virtual;
    procedure SetFieldValue(AFieldIndex: Int32; const AValue: string); virtual;
    function GetFieldNull(AFieldIndex: Int32): Boolean; virtual;
    procedure SetFieldNull(AFieldIndex: Int32; AIsNull: Boolean); virtual;
    function Locate(const AFieldName, AValue: string;
      ACaseInsensitive: Boolean = True): Boolean; virtual;

    property Active: Boolean read GetActive write SetActive;
    property State: TDataSetState read FState;
    property RecNo: Int32 read FRecNo write SetRecNo;
    property Bof: Boolean read FBof;
    property Eof: Boolean read FEof;
    property BeforeOpen: TDataSetNotifyEvent read FBeforeOpen write FBeforeOpen;
    property AfterOpen: TDataSetNotifyEvent read FAfterOpen write FAfterOpen;
    property BeforeClose: TDataSetNotifyEvent read FBeforeClose write FBeforeClose;
    property AfterClose: TDataSetNotifyEvent read FAfterClose write FAfterClose;
    property BeforeScroll: TDataSetNotifyEvent read FBeforeScroll write FBeforeScroll;
    property AfterScroll: TDataSetNotifyEvent read FAfterScroll write FAfterScroll;
    property BeforePost: TDataSetNotifyEvent read FBeforePost write FBeforePost;
    property AfterPost: TDataSetNotifyEvent read FAfterPost write FAfterPost;
    property BeforeDelete: TDataSetNotifyEvent read FBeforeDelete write FBeforeDelete;
    property AfterDelete: TDataSetNotifyEvent read FAfterDelete write FAfterDelete;
    property OnNewRecord: TDataSetNotifyEvent read FOnNewRecord write FOnNewRecord;
  end;

  TDataSource = class(TComponent)
  private
    [Weak] FDataSet: TDataSet;
    FLinks: array of TDataLinkRef;
    FAutoEdit: Boolean;
    FEnabled: Boolean;
    FOnStateChange: TNotifyEvent;
    FOnDataChange: TFieldChangeEvent;
    procedure SetDataSet(AValue: TDataSet);
    function GetState(): TDataSetState;
    procedure CompactLinks;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    procedure RegisterLink(ALink: TDataLink);
    procedure UnregisterLink(ALink: TDataLink);
    procedure NotifyLinks(AEvent: TDataEvent; AFieldIndex: Int32 = -1);
    function Edit(): Boolean;
    property DataSet: TDataSet read FDataSet write SetDataSet;
    property State: TDataSetState read GetState;
    property AutoEdit: Boolean read FAutoEdit write FAutoEdit;
    property Enabled: Boolean read FEnabled write FEnabled;
    property OnStateChange: TNotifyEvent read FOnStateChange write FOnStateChange;
    property OnDataChange: TFieldChangeEvent read FOnDataChange write FOnDataChange;
  end;

implementation

{ TDataSourceRef & TDataLinkRef }

destructor TDataSourceRef.Destroy;
begin
  Source := nil;
  inherited Destroy();
end;

destructor TDataLinkRef.Destroy;
begin
  Link := nil;
  inherited Destroy();
end;

{ TField }

constructor TField.Create(ADataSet: TDataSet; AIndex: Int32; const AName: string;
  ADataType: TFieldType; ASize: Int32);
begin
  inherited Create();
  FDataSet := ADataSet;
  FIndex := AIndex;
  FFieldName := AName;
  FDisplayLabel := '';
  FDataType := ADataType;
  FSize := ASize;
  FDisplayWidth := 120;
  FRequired := False;
  FReadOnly := False;
end;

destructor TField.Destroy;
begin
  FDataSet := nil;
  inherited Destroy();
end;

function TField.GetAsString(): string;
begin
  if FDataSet = nil then Exit('');
  Result := FDataSet.GetFieldValue(FIndex);
end;

procedure TField.SetAsString(const AValue: string);
begin
  if FDataSet = nil then Exit;
  if FReadOnly then
    raise EDatabaseError.Create('Field "' + FFieldName + '" is read-only');
  FDataSet.SetFieldValue(FIndex, AValue);
end;

function TField.GetAsInteger(): Int32;
var
  V: Int32;
begin
  if not TryStrToInt(Trim(GetAsString()), V) then Exit(0);
  Result := V;
end;

procedure TField.SetAsInteger(AValue: Int32);
begin
  SetAsString(IntToStr(AValue));
end;

function TField.GetAsInt64(): Int64;
var
  V: Int64;
begin
  if not TryStrToInt64(Trim(GetAsString()), V) then Exit(0);
  Result := V;
end;

procedure TField.SetAsInt64(AValue: Int64);
begin
  SetAsString(IntToStr(AValue));
end;

function TField.GetAsFloat(): Float64;
var
  V: Float64;
begin
  if not TryStrToFloat(Trim(GetAsString()), V) then Exit(0.0);
  Result := V;
end;

procedure TField.SetAsFloat(AValue: Float64);
begin
  SetAsString(FloatToStr(AValue));
end;

function TField.GetAsBoolean(): Boolean;
var
  S: string;
begin
  S := Trim(GetAsString());
  Result := SameText(S, 'true') or SameText(S, '1') or SameText(S, 'yes') or
            SameText(S, 't') or SameText(S, 'y');
end;

procedure TField.SetAsBoolean(AValue: Boolean);
begin
  if AValue then SetAsString('True')
  else SetAsString('False');
end;

function TField.GetIsNull(): Boolean;
begin
  if FDataSet = nil then Exit(True);
  Result := FDataSet.GetFieldNull(FIndex);
end;

function TField.GetDisplayText(): string;
begin
  if FDisplayLabel <> '' then Exit(FDisplayLabel);
  Result := FFieldName;
end;

procedure TField.Clear;
begin
  if FDataSet = nil then Exit;
  if FReadOnly then
    raise EDatabaseError.Create('Field "' + FFieldName + '" is read-only');
  FDataSet.SetFieldNull(FIndex, True);
end;

{ TDataLink }

constructor TDataLink.Create;
begin
  inherited Create();
  FDataSource := nil;
  FReadOnly := False;
end;

destructor TDataLink.Destroy;
begin
  SetDataSource(nil);
  inherited Destroy();
end;

function TDataLink.GetDataSet(): TDataSet;
begin
  if FDataSource <> nil then Result := FDataSource.DataSet
  else Result := nil;
end;

function TDataLink.GetActive(): Boolean;
var
  DS: TDataSet;
begin
  DS := GetDataSet();
  Result := (DS <> nil) and DS.Active;
end;

function TDataLink.GetEditing(): Boolean;
var
  DS: TDataSet;
begin
  DS := GetDataSet();
  Result := (DS <> nil) and (DS.State in [dsEdit, dsInsert]);
end;

procedure TDataLink.SetDataSource(AValue: TDataSource);
begin
  if FDataSource = AValue then Exit;
  if FDataSource <> nil then
    FDataSource.UnregisterLink(Self);
  FDataSource := AValue;
  if FDataSource <> nil then
    FDataSource.RegisterLink(Self);
  ActiveChanged();
end;

procedure TDataLink.ActiveChanged;
begin
end;

procedure TDataLink.DataSetChanged;
begin
end;

procedure TDataLink.EditingChanged;
begin
end;

procedure TDataLink.RecordChanged(AFieldIndex: Int32);
begin
end;

procedure TDataLink.UpdateData;
begin
end;

procedure TDataLink.DataEvent(AEvent: TDataEvent; AFieldIndex: Int32);
begin
  case AEvent of
    deDataChange:
      RecordChanged(AFieldIndex);
    deFieldChange:
      RecordChanged(AFieldIndex);
    deStateChange:
      begin
        ActiveChanged();
        EditingChanged();
      end;
    deDataSetChange:
      DataSetChanged();
    deUpdateRecord:
      UpdateData();
  end;
end;

function TDataLink.Edit(): Boolean;
begin
  if FReadOnly or (FDataSource = nil) then Exit(False);
  Result := FDataSource.Edit();
end;

procedure TDataLink.UpdateRecord;
begin
  UpdateData();
end;

{ TDataSet }

constructor TDataSet.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FState := dsInactive;
  FRecNo := -1;
  FBof := True;
  FEof := True;
  FDisableCount := 0;
end;

destructor TDataSet.Destroy;
var
  I: Int;
begin
  FBeforeOpen := nil;
  FAfterOpen := nil;
  FBeforeClose := nil;
  FAfterClose := nil;
  FBeforeScroll := nil;
  FAfterScroll := nil;
  FBeforePost := nil;
  FAfterPost := nil;
  FBeforeDelete := nil;
  FAfterDelete := nil;
  FOnNewRecord := nil;

  if FState <> dsInactive then
  begin
    FState := dsInactive;
    InternalClose();
  end;
  for I := 0 to Length(FDataSources) - 1 do
    if (FDataSources[I] <> nil) and (FDataSources[I].Source <> nil) then
      FDataSources[I].Source.FDataSet := nil;
  SetLength(FDataSources, 0);
  ClearFieldObjects();
  inherited Destroy();
end;

procedure TDataSet.FireEvent(AEv: TDataSetNotifyEvent);
begin
  if Assigned(AEv) then AEv(Self);
end;

procedure TDataSet.CompactDataSources;
var
  I, W: Int;
begin
  W := 0;
  for I := 0 to Length(FDataSources) - 1 do
  begin
    if (FDataSources[I] <> nil) and (FDataSources[I].Source <> nil) then
    begin
      if W <> I then FDataSources[W] := FDataSources[I];
      Inc(W);
    end;
  end;
  if W < Length(FDataSources) then
  begin
    for I := W to Length(FDataSources) - 1 do
      FDataSources[I] := nil;
    SetLength(FDataSources, W);
  end;
end;

procedure TDataSet.RegisterDataSource(ASource: TDataSource);
var
  I, N: Int;
  Ref: TDataSourceRef;
begin
  if ASource = nil then Exit;
  CompactDataSources();
  for I := 0 to Length(FDataSources) - 1 do
    if (FDataSources[I] <> nil) and (FDataSources[I].Source = ASource) then Exit;
  Ref := TDataSourceRef.Create();
  Ref.Source := ASource;
  N := Length(FDataSources);
  SetLength(FDataSources, N + 1);
  FDataSources[N] := Ref;
end;

procedure TDataSet.UnregisterDataSource(ASource: TDataSource);
var
  I, J, N: Int;
begin
  if ASource = nil then Exit;
  N := Length(FDataSources);
  for I := 0 to N - 1 do
    if (FDataSources[I] <> nil) and (FDataSources[I].Source = ASource) then
    begin
      for J := I to N - 2 do
        FDataSources[J] := FDataSources[J + 1];
      FDataSources[N - 1] := nil;
      SetLength(FDataSources, N - 1);
      Exit;
    end;
end;

function TDataSet.AddFieldObject(AField: TField): TField;
var
  N: Int;
begin
  if AField = nil then Exit(nil);
  N := Length(FFields);
  AField.Index := Int32(N);
  SetLength(FFields, N + 1);
  FFields[N] := AField;
  Result := AField;
end;

procedure TDataSet.ClearFieldObjects;
var
  I: Int;
begin
  for I := 0 to Length(FFields) - 1 do
    if FFields[I] <> nil then
    begin
      FFields[I].FDataSet := nil;
      FFields[I].Free();
      FFields[I] := nil;
    end;
  SetLength(FFields, 0);
end;

function TDataSet.GetActive(): Boolean;
begin
  Result := FState <> dsInactive;
end;

procedure TDataSet.SetActive(AValue: Boolean);
begin
  if AValue then Open()
  else Close();
end;

procedure TDataSet.SetState(AValue: TDataSetState);
begin
  if FState = AValue then Exit;
  FState := AValue;
  DataEvent(deStateChange, -1);
end;

procedure TDataSet.SetInternalRecNo(AValue: Int32);
begin
  FRecNo := AValue;
end;

procedure TDataSet.SyncCursorBounds;
var
  Cnt: Int32;
begin
  if FState = dsInactive then
  begin
    FRecNo := -1;
    FBof := True;
    FEof := True;
    Exit;
  end;
  Cnt := RecordCount();
  if Cnt <= 0 then
  begin
    FRecNo := -1;
    FBof := True;
    FEof := True;
    Exit;
  end;
  if FRecNo < 0 then
  begin
    FRecNo := 0;
    FBof := True;
  end
  else
    FBof := (FRecNo = 0);
  if FRecNo >= Cnt then
  begin
    FRecNo := Cnt - 1;
    FEof := True;
  end
  else
    FEof := False;
end;

procedure TDataSet.CheckActive;
begin
  if FState = dsInactive then
  begin
    {$IFDEF DEBUG}
    raise EDatabaseError.Create('DataSet is not active [db.core.TDataSet.CheckActive] ' +
      '(call Open() first; hint: libinfo --explain EDatabaseError)');
    {$ELSE}
    raise EDatabaseError.Create('DataSet is not active');
    {$ENDIF}
  end;
end;

procedure TDataSet.CheckCanModify;
begin
  if FState = dsInactive then
  begin
    {$IFDEF DEBUG}
    raise EDatabaseError.Create('Cannot modify inactive DataSet [db.core.TDataSet.CheckCanModify] ' +
      '(call Open() before Edit/Append; hint: libinfo --explain EDatabaseError)');
    {$ELSE}
    raise EDatabaseError.Create('DataSet is not active');
    {$ENDIF}
  end;
end;

procedure TDataSet.DataEvent(AEvent: TDataEvent; AFieldIndex: Int32);
var
  I: Int;
begin
  if FDisableCount > 0 then Exit;
  CompactDataSources();
  for I := 0 to Length(FDataSources) - 1 do
    if (FDataSources[I] <> nil) and (FDataSources[I].Source <> nil) then
      FDataSources[I].Source.NotifyLinks(AEvent, AFieldIndex);
end;

procedure TDataSet.InternalOpen;
begin
end;

procedure TDataSet.InternalClose;
begin
end;

procedure TDataSet.InternalPost;
begin
end;

procedure TDataSet.InternalCancel;
begin
end;

procedure TDataSet.InternalDelete;
begin
end;

procedure TDataSet.InternalInitRecord;
begin
end;

procedure TDataSet.InternalRefresh;
begin
end;

function TDataSet.InternalRecordCount(): Int32;
begin
  Result := 0;
end;

procedure TDataSet.Open;
var
  Cnt: Int32;
begin
  if FState <> dsInactive then Exit;
  FireEvent(FBeforeOpen);
  InternalOpen();
  FState := dsBrowse;
  Cnt := RecordCount();
  if Cnt > 0 then
  begin
    FRecNo := 0;
    FBof := True;
    FEof := False;
  end
  else
  begin
    FRecNo := -1;
    FBof := True;
    FEof := True;
  end;
  DataEvent(deStateChange, -1);
  DataEvent(deDataSetChange, -1);
  FireEvent(FAfterOpen);
end;

procedure TDataSet.Close;
begin
  if FState = dsInactive then Exit;
  FireEvent(FBeforeClose);
  if FState in [dsEdit, dsInsert] then
    InternalCancel();
  InternalClose();
  FState := dsInactive;
  FRecNo := -1;
  FBof := True;
  FEof := True;
  DataEvent(deStateChange, -1);
  DataEvent(deDataSetChange, -1);
  FireEvent(FAfterClose);
end;

procedure TDataSet.First;
begin
  CheckActive();
  if FState in [dsEdit, dsInsert] then Post();
  if RecordCount() <= 0 then
  begin
    FRecNo := -1;
    FBof := True;
    FEof := True;
    Exit;
  end;
  FireEvent(FBeforeScroll);
  FRecNo := 0;
  FBof := True;
  FEof := False;
  DataEvent(deDataChange, -1);
  FireEvent(FAfterScroll);
end;

procedure TDataSet.Last;
var
  Cnt: Int32;
begin
  CheckActive();
  if FState in [dsEdit, dsInsert] then Post();
  Cnt := RecordCount();
  if Cnt <= 0 then
  begin
    FRecNo := -1;
    FBof := True;
    FEof := True;
    Exit;
  end;
  FireEvent(FBeforeScroll);
  FRecNo := Cnt - 1;
  FBof := (FRecNo = 0);
  FEof := True;
  DataEvent(deDataChange, -1);
  FireEvent(FAfterScroll);
end;

procedure TDataSet.Prior;
begin
  CheckActive();
  if FState in [dsEdit, dsInsert] then Post();
  if RecordCount() <= 0 then
  begin
    FBof := True;
    FEof := True;
    Exit;
  end;
  if FRecNo <= 0 then
  begin
    FRecNo := 0;
    FBof := True;
    Exit;
  end;
  FireEvent(FBeforeScroll);
  Dec(FRecNo);
  FBof := (FRecNo = 0);
  FEof := False;
  DataEvent(deDataChange, -1);
  FireEvent(FAfterScroll);
end;

procedure TDataSet.Next;
var
  Cnt: Int32;
begin
  CheckActive();
  if FState in [dsEdit, dsInsert] then Post();
  Cnt := RecordCount();
  if Cnt <= 0 then
  begin
    FBof := True;
    FEof := True;
    Exit;
  end;
  if FRecNo >= Cnt - 1 then
  begin
    FRecNo := Cnt - 1;
    FEof := True;
    Exit;
  end;
  FireEvent(FBeforeScroll);
  Inc(FRecNo);
  FBof := False;
  FEof := (FRecNo >= Cnt - 1);
  DataEvent(deDataChange, -1);
  FireEvent(FAfterScroll);
end;

function TDataSet.MoveBy(ADistance: Int32): Int32;
var
  Cnt, OldNo, NewNo: Int32;
begin
  CheckActive();
  if FState in [dsEdit, dsInsert] then Post();
  Cnt := RecordCount();
  if Cnt <= 0 then
  begin
    FRecNo := -1;
    FBof := True;
    FEof := True;
    Exit(0);
  end;
  if FRecNo < 0 then OldNo := 0 else OldNo := FRecNo;
  NewNo := OldNo + ADistance;
  if NewNo <= 0 then
  begin
    NewNo := 0;
    FBof := True;
  end
  else
    FBof := False;
  if NewNo >= Cnt - 1 then
  begin
    NewNo := Cnt - 1;
    FEof := True;
  end
  else
    FEof := False;
  Result := NewNo - OldNo;
  if NewNo <> FRecNo then
  begin
    FireEvent(FBeforeScroll);
    FRecNo := NewNo;
    DataEvent(deDataChange, -1);
    FireEvent(FAfterScroll);
  end;
end;

procedure TDataSet.SetRecNo(AValue: Int32);
var
  Cnt: Int32;
begin
  CheckActive();
  if FState in [dsEdit, dsInsert] then Post();
  Cnt := RecordCount();
  if Cnt <= 0 then
  begin
    FRecNo := -1;
    FBof := True;
    FEof := True;
    Exit;
  end;
  if AValue < 0 then AValue := 0;
  if AValue >= Cnt then AValue := Cnt - 1;
  if AValue = FRecNo then Exit;
  FireEvent(FBeforeScroll);
  FRecNo := AValue;
  FBof := (FRecNo = 0);
  FEof := (FRecNo >= Cnt - 1);
  DataEvent(deDataChange, -1);
  FireEvent(FAfterScroll);
end;

procedure TDataSet.Edit;
begin
  CheckCanModify();
  if FState = dsEdit then Exit;
  if FState = dsInsert then Exit;
  if IsEmpty() then
  begin
    Append();
    Exit;
  end;
  SetState(dsEdit);
  InternalInitRecord();
end;

procedure TDataSet.Insert;
begin
  CheckCanModify();
  if FState in [dsEdit, dsInsert] then Post();
  SetState(dsInsert);
  InternalInitRecord();
  FireEvent(FOnNewRecord);
  DataEvent(deDataChange, -1);
end;

procedure TDataSet.Append;
begin
  CheckCanModify();
  if FState in [dsEdit, dsInsert] then Post();
  if RecordCount() > 0 then
    FRecNo := RecordCount();
  SetState(dsInsert);
  InternalInitRecord();
  FireEvent(FOnNewRecord);
  DataEvent(deDataChange, -1);
end;

procedure TDataSet.Post;
begin
  CheckActive();
  if not (FState in [dsEdit, dsInsert]) then Exit;
  DataEvent(deUpdateRecord, -1);
  FireEvent(FBeforePost);
  InternalPost();
  FState := dsBrowse;
  SyncCursorBounds();
  DataEvent(deStateChange, -1);
  DataEvent(deDataSetChange, -1);
  FireEvent(FAfterPost);
end;

procedure TDataSet.Cancel;
begin
  CheckActive();
  if not (FState in [dsEdit, dsInsert]) then Exit;
  InternalCancel();
  FState := dsBrowse;
  SyncCursorBounds();
  DataEvent(deStateChange, -1);
  DataEvent(deDataSetChange, -1);
end;

procedure TDataSet.Delete;
begin
  CheckCanModify();
  if FState = dsInsert then
  begin
    Cancel();
    Exit;
  end;
  if IsEmpty() then Exit;
  FireEvent(FBeforeDelete);
  InternalDelete();
  FState := dsBrowse;
  SyncCursorBounds();
  DataEvent(deStateChange, -1);
  DataEvent(deDataSetChange, -1);
  FireEvent(FAfterDelete);
end;

procedure TDataSet.Refresh;
begin
  CheckActive();
  InternalRefresh();
  SyncCursorBounds();
  DataEvent(deDataSetChange, -1);
end;

procedure TDataSet.DisableControls;
begin
  Inc(FDisableCount);
end;

procedure TDataSet.EnableControls;
begin
  if FDisableCount > 0 then
    Dec(FDisableCount);
  if FDisableCount = 0 then
    DataEvent(deDataSetChange, -1);
end;

function TDataSet.ControlsDisabled(): Boolean;
begin
  Result := FDisableCount > 0;
end;

function TDataSet.IsEmpty(): Boolean;
begin
  if FState = dsInactive then Exit(True);
  Result := RecordCount() <= 0;
end;

function TDataSet.RecordCount(): Int32;
begin
  if FState = dsInactive then Exit(0);
  Result := InternalRecordCount();
end;

function TDataSet.FieldCount(): Int32;
begin
  Result := Int32(Length(FFields));
end;

function TDataSet.GetField(AIndex: Int32): TField;
begin
  if (AIndex < 0) or (Int(AIndex) >= Length(FFields)) then Exit(nil);
  Result := FFields[AIndex];
end;

function TDataSet.FieldIndexOf(const AName: string): Int32;
var
  I: Int;
begin
  for I := 0 to Length(FFields) - 1 do
    if (FFields[I] <> nil) and SameText(FFields[I].FieldName, AName) then
      Exit(Int32(I));
  Result := -1;
end;

function TDataSet.FieldByName(const AName: string): TField;
var
  Idx: Int32;
  {$IFDEF DEBUG}
  Avail: string;
  J: Int;
  {$ENDIF}
begin
  Idx := FieldIndexOf(AName);
  if Idx < 0 then
  begin
    {$IFDEF DEBUG}
    Avail := '';
    for J := 0 to Length(FFields) - 1 do
      if FFields[J] <> nil then
      begin
        if Avail <> '' then Avail := Avail + ', ';
        Avail := Avail + FFields[J].FieldName;
      end;
    raise EDatabaseError.Create('Field "' + AName + '" not found [db.core.TDataSet.FieldByName] ' +
      '(available=[' + Avail + ']; hint: libinfo --explain EDatabaseError)');
    {$ELSE}
    raise EDatabaseError.Create('Field "' + AName + '" not found');
    {$ENDIF}
  end;
  Result := FFields[Idx];
end;

function TDataSet.GetFieldValue(AFieldIndex: Int32): string;
begin
  Result := '';
end;

function TDataSet.GetRowFieldValue(ARow, AFieldIndex: Int32): string;
begin
  if ARow = FRecNo then Result := GetFieldValue(AFieldIndex)
  else Result := '';
end;

procedure TDataSet.SetFieldValue(AFieldIndex: Int32; const AValue: string);
begin
end;

function TDataSet.GetFieldNull(AFieldIndex: Int32): Boolean;
begin
  Result := True;
end;

procedure TDataSet.SetFieldNull(AFieldIndex: Int32; AIsNull: Boolean);
begin
end;

function TDataSet.Locate(const AFieldName, AValue: string;
  ACaseInsensitive: Boolean): Boolean;
var
  FIdx, Cnt, SavedRec, R: Int32;
  Cur: string;
  Hit: Boolean;
begin
  CheckActive();
  if FState in [dsEdit, dsInsert] then Post();
  FIdx := FieldIndexOf(AFieldName);
  if FIdx < 0 then Exit(False);
  Cnt := RecordCount();
  if Cnt <= 0 then Exit(False);
  SavedRec := FRecNo;
  for R := 0 to Cnt - 1 do
  begin
    FRecNo := R;
    Cur := GetFieldValue(FIdx);
    if ACaseInsensitive then Hit := SameText(Cur, AValue)
    else Hit := (Cur = AValue);
    if Hit then
    begin
      FBof := (FRecNo = 0);
      FEof := (FRecNo >= Cnt - 1);
      DataEvent(deDataChange, -1);
      FireEvent(FAfterScroll);
      Exit(True);
    end;
  end;
  FRecNo := SavedRec;
  Result := False;
end;

{ TDataSource }

constructor TDataSource.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FDataSet := nil;
  FAutoEdit := True;
  FEnabled := True;
end;

destructor TDataSource.Destroy;
var
  I: Int;
begin
  FOnStateChange := nil;
  FOnDataChange := nil;
  if FDataSet <> nil then
    FDataSet.UnregisterDataSource(Self);
  FDataSet := nil;
  for I := 0 to Length(FLinks) - 1 do
    if (FLinks[I] <> nil) and (FLinks[I].Link <> nil) then
      FLinks[I].Link.FDataSource := nil;
  SetLength(FLinks, 0);
  inherited Destroy();
end;

procedure TDataSource.CompactLinks;
var
  I, W: Int;
begin
  W := 0;
  for I := 0 to Length(FLinks) - 1 do
  begin
    if (FLinks[I] <> nil) and (FLinks[I].Link <> nil) then
    begin
      if W <> I then FLinks[W] := FLinks[I];
      Inc(W);
    end;
  end;
  if W < Length(FLinks) then
  begin
    for I := W to Length(FLinks) - 1 do
      FLinks[I] := nil;
    SetLength(FLinks, W);
  end;
end;

procedure TDataSource.SetDataSet(AValue: TDataSet);
begin
  if FDataSet = AValue then Exit;
  if FDataSet <> nil then
    FDataSet.UnregisterDataSource(Self);
  FDataSet := AValue;
  if FDataSet <> nil then
    FDataSet.RegisterDataSource(Self);
  NotifyLinks(deStateChange, -1);
  NotifyLinks(deDataSetChange, -1);
end;

function TDataSource.GetState(): TDataSetState;
begin
  if FDataSet = nil then Result := dsInactive
  else Result := FDataSet.State;
end;

procedure TDataSource.RegisterLink(ALink: TDataLink);
var
  I, N: Int;
  Ref: TDataLinkRef;
begin
  if ALink = nil then Exit;
  CompactLinks();
  for I := 0 to Length(FLinks) - 1 do
    if (FLinks[I] <> nil) and (FLinks[I].Link = ALink) then Exit;
  Ref := TDataLinkRef.Create();
  Ref.Link := ALink;
  N := Length(FLinks);
  SetLength(FLinks, N + 1);
  FLinks[N] := Ref;
end;

procedure TDataSource.UnregisterLink(ALink: TDataLink);
var
  I, J, N: Int;
begin
  if ALink = nil then Exit;
  N := Length(FLinks);
  for I := 0 to N - 1 do
    if (FLinks[I] <> nil) and (FLinks[I].Link = ALink) then
    begin
      for J := I to N - 2 do
        FLinks[J] := FLinks[J + 1];
      FLinks[N - 1] := nil;
      SetLength(FLinks, N - 1);
      Exit;
    end;
end;

procedure TDataSource.NotifyLinks(AEvent: TDataEvent; AFieldIndex: Int32);
var
  I: Int;
  EvState: TNotifyEvent;
  EvData: TFieldChangeEvent;
begin
  if not FEnabled then Exit;
  CompactLinks();
  for I := 0 to Length(FLinks) - 1 do
    if (FLinks[I] <> nil) and (FLinks[I].Link <> nil) then
      FLinks[I].Link.DataEvent(AEvent, AFieldIndex);
  if AEvent = deStateChange then
  begin
    EvState := FOnStateChange;
    if Assigned(EvState) then EvState(Self);
  end
  else if (AEvent = deDataChange) or (AEvent = deFieldChange) then
  begin
    EvData := FOnDataChange;
    if Assigned(EvData) then EvData(Self, AFieldIndex);
  end;
end;

function TDataSource.Edit(): Boolean;
begin
  if (not FEnabled) or (FDataSet = nil) or (not FDataSet.Active) then Exit(False);
  if FDataSet.State in [dsEdit, dsInsert] then Exit(True);
  if not FAutoEdit then Exit(False);
  FDataSet.Edit();
  Result := FDataSet.State in [dsEdit, dsInsert];
end;

end.
