# Tài liệu Tham chiếu API SDK Pascal Windows x64

> Tạo tự động bởi `libinfo 1.2.0` trực tiếp từ metadata `.blaise.iface` (không cần mã nguồn `.pas`).

- **Tổng số Archive**: 1 | **Tổng số Unit**: 5

## Mục lục nhanh
| Archive | Unit | Types | Consts | Vars | Routines |
|---|---|---:|---:|---:|---:|
| `libdb.a` | [db.core](#unit-db-core) | 12 | 0 | 0 | 0 |
| `libdb.a` | [db.mem](#unit-db-mem) | 2 | 0 | 0 | 0 |
| `libdb.a` | [db.sqlite](#unit-db-sqlite) | 1 | 0 | 0 | 0 |
| `libdb.a` | [db.controls](#unit-db-controls) | 12 | 0 | 0 | 0 |
| `libdb.a` | [db](#unit-db) | 0 | 0 | 0 | 1 |

---

## Unit `db.core`

- **Archive / Object**: `libdb.a` | **Target**: `windows-x86_64` | **Types**: 12 | **Consts**: 0 | **Vars**: 0 | **Routines**: 0
- **Uses**: `SysUtils,gui.classes`

### Cây kế thừa Class
```text
Exception
  `-- EDatabaseError
TObject
  `-- TDataSourceRef
TObject
  `-- TDataLinkRef
TObject
  `-- TField
TObject
  `-- TDataLink
TComponent
  `-- TDataSet
TComponent
  `-- TDataSource
```

### Kiểu dữ liệu cơ bản (`type`: Alias, Enum, Set, Procedural)
```pascal
type
  TFieldType = (ftString, ftInteger, ftInt64, ftFloat, ftBoolean, ftDateTime);
  TDataSetState = (dsInactive, dsBrowse, dsEdit, dsInsert);
  TDataEvent = (deDataChange, deStateChange, deDataSetChange, deFieldChange, deUpdateRecord);
  TDataSetNotifyEvent = procedure(ADataSet: TObject) of object;
  TFieldChangeEvent = procedure(ASender: TObject; AFieldIndex: Int32) of object;
```

#### class `EDatabaseError`

- **Kế thừa**: `Exception`

```pascal
  EDatabaseError = class(Exception)
  end;
```

**Mẫu sử dụng (`EDatabaseError`):**
```pascal
uses db.core;
var
  Obj: EDatabaseError;
begin
  Obj := EDatabaseError.Create();
  try
  finally
    Obj.Free();
  end;
end.
```

#### class `TDataSourceRef`

- **Kế thừa**: `TObject`

```pascal
  TDataSourceRef = class
    public Source: TDataSource;
    public procedure Destroy(); override;
  end;
```

| Phạm vi | Phương thức |
|---|---|
| `public` | `procedure Destroy(); override;` |

**Mẫu sử dụng (`TDataSourceRef`):**
```pascal
uses db.core;
var
  Obj: TDataSourceRef;
begin
  Obj := TDataSourceRef.Create();
  try
  finally
    Obj.Free();
  end;
end.
```

#### class `TDataLinkRef`

- **Kế thừa**: `TObject`

```pascal
  TDataLinkRef = class
    public Link: TDataLink;
    public procedure Destroy(); override;
  end;
```

| Phạm vi | Phương thức |
|---|---|
| `public` | `procedure Destroy(); override;` |

**Mẫu sử dụng (`TDataLinkRef`):**
```pascal
uses db.core;
var
  Obj: TDataLinkRef;
begin
  Obj := TDataLinkRef.Create();
  try
  finally
    Obj.Free();
  end;
end.
```

#### class `TField`

- **Kế thừa**: `TObject`

```pascal
  TField = class
    private FDataSet: TDataSet;
    private FIndex: Int32;
    private FFieldName: string;
    private FDisplayLabel: string;
    private FDataType: TFieldType;
    private FSize: Int32;
    private FDisplayWidth: Int32;
    private FRequired: Boolean;
    private FReadOnly: Boolean;
    private function GetAsString(): string;
    private procedure SetAsString(const AValue: string);
    private function GetAsInteger(): Int32;
    private procedure SetAsInteger(AValue: Int32);
    private function GetAsInt64(): Int64;
    private procedure SetAsInt64(AValue: Int64);
    private function GetAsFloat(): Float64;
    private procedure SetAsFloat(AValue: Float64);
    private function GetAsBoolean(): Boolean;
    private procedure SetAsBoolean(AValue: Boolean);
    private function GetIsNull(): Boolean;
    private function GetDisplayText(): string;
    public constructor Create(ADataSet: TDataSet; AIndex: Int32; const AName: string; ADataType: TFieldType; ASize: Int32 = <default>);
    public procedure Destroy(); override;
    public procedure Clear();
    public property DataSet: TDataSet read FDataSet;
    public property Index: Int32 read FIndex write FIndex;
    public property FieldName: string read FFieldName write FFieldName;
    public property DisplayLabel: string read FDisplayLabel write FDisplayLabel;
    public property DataType: TFieldType read FDataType write FDataType;
    public property Size: Int32 read FSize write FSize;
    public property DisplayWidth: Int32 read FDisplayWidth write FDisplayWidth;
    public property Required: Boolean read FRequired write FRequired;
    public property ReadOnly: Boolean read FReadOnly write FReadOnly;
    public property AsString: string read GetAsString write SetAsString;
    public property AsInteger: Int32 read GetAsInteger write SetAsInteger;
    public property AsInt64: Int64 read GetAsInt64 write SetAsInt64;
    public property AsFloat: Float64 read GetAsFloat write SetAsFloat;
    public property AsBoolean: Boolean read GetAsBoolean write SetAsBoolean;
    public property IsNull: Boolean read GetIsNull;
    public property DisplayText: string read GetDisplayText;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `DataSet` | `TDataSet` | `read` |
| `Index` | `Int32` | `read / write` |
| `FieldName` | `string` | `read / write` |
| `DisplayLabel` | `string` | `read / write` |
| `DataType` | `TFieldType` | `read / write` |
| `Size` | `Int32` | `read / write` |
| `DisplayWidth` | `Int32` | `read / write` |
| `Required` | `Boolean` | `read / write` |
| `ReadOnly` | `Boolean` | `read / write` |
| `AsString` | `string` | `read / write` |
| `AsInteger` | `Int32` | `read / write` |
| `AsInt64` | `Int64` | `read / write` |
| `AsFloat` | `Float64` | `read / write` |
| `AsBoolean` | `Boolean` | `read / write` |
| `IsNull` | `Boolean` | `read` |
| `DisplayText` | `string` | `read` |

| Phạm vi | Phương thức |
|---|---|
| `private` | `function GetAsString(): string;` |
| `private` | `procedure SetAsString(const AValue: string);` |
| `private` | `function GetAsInteger(): Int32;` |
| `private` | `procedure SetAsInteger(AValue: Int32);` |
| `private` | `function GetAsInt64(): Int64;` |
| `private` | `procedure SetAsInt64(AValue: Int64);` |
| `private` | `function GetAsFloat(): Float64;` |
| `private` | `procedure SetAsFloat(AValue: Float64);` |
| `private` | `function GetAsBoolean(): Boolean;` |
| `private` | `procedure SetAsBoolean(AValue: Boolean);` |
| `private` | `function GetIsNull(): Boolean;` |
| `private` | `function GetDisplayText(): string;` |
| `public` | `constructor Create(ADataSet: TDataSet; AIndex: Int32; const AName: string; ADataType: TFieldType; ASize: Int32 = <default>);` |
| `public` | `procedure Destroy(); override;` |
| `public` | `procedure Clear();` |

**Mẫu sử dụng (`TField`):**
```pascal
uses db.core;
var
  Obj: TField;
begin
  Obj := TField.Create(AADataSet, 0, '...', AADataType, 0);
  try
    Obj.Index := 0;
    Obj.Clear();
  finally
    Obj.Free();
  end;
end.
```

#### class `TDataLink`

- **Kế thừa**: `TObject`

```pascal
  TDataLink = class
    private FDataSource: TDataSource;
    private FReadOnly: Boolean;
    private function GetDataSet(): TDataSet;
    private function GetActive(): Boolean;
    private function GetEditing(): Boolean;
    private procedure SetDataSource(AValue: TDataSource);
    protected procedure ActiveChanged(); virtual;
    protected procedure DataSetChanged(); virtual;
    protected procedure EditingChanged(); virtual;
    protected procedure RecordChanged(AFieldIndex: Int32); virtual;
    protected procedure UpdateData(); virtual;
    public constructor Create();
    public procedure Destroy(); override;
    public procedure DataEvent(AEvent: TDataEvent; AFieldIndex: Int32); virtual;
    public function Edit(): Boolean;
    public procedure UpdateRecord();
    public property DataSource: TDataSource read FDataSource write SetDataSource;
    public property DataSet: TDataSet read GetDataSet;
    public property Active: Boolean read GetActive;
    public property Editing: Boolean read GetEditing;
    public property ReadOnly: Boolean read FReadOnly write FReadOnly;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `DataSource` | `TDataSource` | `read / write` |
| `DataSet` | `TDataSet` | `read` |
| `Active` | `Boolean` | `read` |
| `Editing` | `Boolean` | `read` |
| `ReadOnly` | `Boolean` | `read / write` |

| Phạm vi | Phương thức |
|---|---|
| `private` | `function GetDataSet(): TDataSet;` |
| `private` | `function GetActive(): Boolean;` |
| `private` | `function GetEditing(): Boolean;` |
| `private` | `procedure SetDataSource(AValue: TDataSource);` |
| `protected` | `procedure ActiveChanged(); virtual;` |
| `protected` | `procedure DataSetChanged(); virtual;` |
| `protected` | `procedure EditingChanged(); virtual;` |
| `protected` | `procedure RecordChanged(AFieldIndex: Int32); virtual;` |
| `protected` | `procedure UpdateData(); virtual;` |
| `public` | `constructor Create();` |
| `public` | `procedure Destroy(); override;` |
| `public` | `procedure DataEvent(AEvent: TDataEvent; AFieldIndex: Int32); virtual;` |
| `public` | `function Edit(): Boolean;` |
| `public` | `procedure UpdateRecord();` |

**Mẫu sử dụng (`TDataLink`):**
```pascal
uses db.core;
var
  Obj: TDataLink;
begin
  Obj := TDataLink.Create();
  try
    { Obj.DataSource: TDataSource }
    Obj.DataEvent(AAEvent, 0);
  finally
    Obj.Free();
  end;
end.
```

#### class `TDataSet`

- **Kế thừa**: `TComponent`

```pascal
  TDataSet = class(TComponent)
    private FFields: array of db.core.TField;
    private FDataSources: array of db.core.TDataSourceRef;
    private FState: TDataSetState;
    private FRecNo: Int32;
    private FBof: Boolean;
    private FEof: Boolean;
    private FDisableCount: Int32;
    private FBeforeOpen: TDataSetNotifyEvent;
    private FAfterOpen: TDataSetNotifyEvent;
    private FBeforeClose: TDataSetNotifyEvent;
    private FAfterClose: TDataSetNotifyEvent;
    private FBeforeScroll: TDataSetNotifyEvent;
    private FAfterScroll: TDataSetNotifyEvent;
    private FBeforePost: TDataSetNotifyEvent;
    private FAfterPost: TDataSetNotifyEvent;
    private FBeforeDelete: TDataSetNotifyEvent;
    private FAfterDelete: TDataSetNotifyEvent;
    private FOnNewRecord: TDataSetNotifyEvent;
    private function GetActive(): Boolean;
    private procedure SetActive(AValue: Boolean);
    private procedure SetRecNo(AValue: Int32);
    private procedure CompactDataSources();
    private procedure SyncCursorBounds();
    private procedure FireEvent(AEv: TDataSetNotifyEvent);
    protected function AddFieldObject(AField: TField): TField;
    protected procedure ClearFieldObjects();
    protected procedure SetState(AValue: TDataSetState);
    protected procedure SetInternalRecNo(AValue: Int32);
    protected procedure InternalOpen(); virtual;
    protected procedure InternalClose(); virtual;
    protected procedure InternalPost(); virtual;
    protected procedure InternalCancel(); virtual;
    protected procedure InternalDelete(); virtual;
    protected procedure InternalInitRecord(); virtual;
    protected procedure InternalRefresh(); virtual;
    protected function InternalRecordCount(): Int32; virtual;
    protected procedure CheckActive();
    protected procedure CheckCanModify();
    protected procedure DataEvent(AEvent: TDataEvent; AFieldIndex: Int32 = <default>); virtual;
    public constructor Create(AOwner: TComponent); override;
    public procedure Destroy(); override;
    public procedure RegisterDataSource(ASource: TDataSource);
    public procedure UnregisterDataSource(ASource: TDataSource);
    public procedure Open();
    public procedure Close();
    public procedure First();
    public procedure Prior();
    public procedure Next();
    public procedure Last();
    public function MoveBy(ADistance: Int32): Int32;
    public procedure Edit();
    public procedure Insert();
    public procedure Append();
    public procedure Post();
    public procedure Cancel();
    public procedure Delete();
    public procedure Refresh();
    public procedure DisableControls();
    public procedure EnableControls();
    public function ControlsDisabled(): Boolean;
    public function IsEmpty(): Boolean;
    public function RecordCount(): Int32; virtual;
    public function FieldCount(): Int32;
    public function GetField(AIndex: Int32): TField;
    public function FieldIndexOf(const AName: string): Int32;
    public function FieldByName(const AName: string): TField;
    public function GetFieldValue(AFieldIndex: Int32): string; virtual;
    public function GetRowFieldValue(ARow: Int32; AFieldIndex: Int32): string; virtual;
    public procedure SetFieldValue(AFieldIndex: Int32; const AValue: string); virtual;
    public function GetFieldNull(AFieldIndex: Int32): Boolean; virtual;
    public procedure SetFieldNull(AFieldIndex: Int32; AIsNull: Boolean); virtual;
    public function Locate(const AFieldName: string; const AValue: string; ACaseInsensitive: Boolean = <default>): Boolean; virtual;
    public property Active: Boolean read GetActive write SetActive;
    public property State: TDataSetState read FState;
    public property RecNo: Int32 read FRecNo write SetRecNo;
    public property Bof: Boolean read FBof;
    public property Eof: Boolean read FEof;
    public property BeforeOpen: TDataSetNotifyEvent read FBeforeOpen write FBeforeOpen;
    public property AfterOpen: TDataSetNotifyEvent read FAfterOpen write FAfterOpen;
    public property BeforeClose: TDataSetNotifyEvent read FBeforeClose write FBeforeClose;
    public property AfterClose: TDataSetNotifyEvent read FAfterClose write FAfterClose;
    public property BeforeScroll: TDataSetNotifyEvent read FBeforeScroll write FBeforeScroll;
    public property AfterScroll: TDataSetNotifyEvent read FAfterScroll write FAfterScroll;
    public property BeforePost: TDataSetNotifyEvent read FBeforePost write FBeforePost;
    public property AfterPost: TDataSetNotifyEvent read FAfterPost write FAfterPost;
    public property BeforeDelete: TDataSetNotifyEvent read FBeforeDelete write FBeforeDelete;
    public property AfterDelete: TDataSetNotifyEvent read FAfterDelete write FAfterDelete;
    public property OnNewRecord: TDataSetNotifyEvent read FOnNewRecord write FOnNewRecord;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `Active` | `Boolean` | `read / write` |
| `State` | `TDataSetState` | `read` |
| `RecNo` | `Int32` | `read / write` |
| `Bof` | `Boolean` | `read` |
| `Eof` | `Boolean` | `read` |
| `BeforeOpen` | `TDataSetNotifyEvent` | `read / write` |
| `AfterOpen` | `TDataSetNotifyEvent` | `read / write` |
| `BeforeClose` | `TDataSetNotifyEvent` | `read / write` |
| `AfterClose` | `TDataSetNotifyEvent` | `read / write` |
| `BeforeScroll` | `TDataSetNotifyEvent` | `read / write` |
| `AfterScroll` | `TDataSetNotifyEvent` | `read / write` |
| `BeforePost` | `TDataSetNotifyEvent` | `read / write` |
| `AfterPost` | `TDataSetNotifyEvent` | `read / write` |
| `BeforeDelete` | `TDataSetNotifyEvent` | `read / write` |
| `AfterDelete` | `TDataSetNotifyEvent` | `read / write` |
| `OnNewRecord` | `TDataSetNotifyEvent` | `read / write` |

| Phạm vi | Phương thức |
|---|---|
| `private` | `function GetActive(): Boolean;` |
| `private` | `procedure SetActive(AValue: Boolean);` |
| `private` | `procedure SetRecNo(AValue: Int32);` |
| `private` | `procedure CompactDataSources();` |
| `private` | `procedure SyncCursorBounds();` |
| `private` | `procedure FireEvent(AEv: TDataSetNotifyEvent);` |
| `protected` | `function AddFieldObject(AField: TField): TField;` |
| `protected` | `procedure ClearFieldObjects();` |
| `protected` | `procedure SetState(AValue: TDataSetState);` |
| `protected` | `procedure SetInternalRecNo(AValue: Int32);` |
| `protected` | `procedure InternalOpen(); virtual;` |
| `protected` | `procedure InternalClose(); virtual;` |
| `protected` | `procedure InternalPost(); virtual;` |
| `protected` | `procedure InternalCancel(); virtual;` |
| `protected` | `procedure InternalDelete(); virtual;` |
| `protected` | `procedure InternalInitRecord(); virtual;` |
| `protected` | `procedure InternalRefresh(); virtual;` |
| `protected` | `function InternalRecordCount(): Int32; virtual;` |
| `protected` | `procedure CheckActive();` |
| `protected` | `procedure CheckCanModify();` |
| `protected` | `procedure DataEvent(AEvent: TDataEvent; AFieldIndex: Int32 = <default>); virtual;` |
| `public` | `constructor Create(AOwner: TComponent); override;` |
| `public` | `procedure Destroy(); override;` |
| `public` | `procedure RegisterDataSource(ASource: TDataSource);` |
| `public` | `procedure UnregisterDataSource(ASource: TDataSource);` |
| `public` | `procedure Open();` |
| `public` | `procedure Close();` |
| `public` | `procedure First();` |
| `public` | `procedure Prior();` |
| `public` | `procedure Next();` |
| `public` | `procedure Last();` |
| `public` | `function MoveBy(ADistance: Int32): Int32;` |
| `public` | `procedure Edit();` |
| `public` | `procedure Insert();` |
| `public` | `procedure Append();` |
| `public` | `procedure Post();` |
| `public` | `procedure Cancel();` |
| `public` | `procedure Delete();` |
| `public` | `procedure Refresh();` |
| `public` | `procedure DisableControls();` |
| `public` | `procedure EnableControls();` |
| `public` | `function ControlsDisabled(): Boolean;` |
| `public` | `function IsEmpty(): Boolean;` |
| `public` | `function RecordCount(): Int32; virtual;` |
| `public` | `function FieldCount(): Int32;` |
| `public` | `function GetField(AIndex: Int32): TField;` |
| `public` | `function FieldIndexOf(const AName: string): Int32;` |
| `public` | `function FieldByName(const AName: string): TField;` |
| `public` | `function GetFieldValue(AFieldIndex: Int32): string; virtual;` |
| `public` | `function GetRowFieldValue(ARow: Int32; AFieldIndex: Int32): string; virtual;` |
| `public` | `procedure SetFieldValue(AFieldIndex: Int32; const AValue: string); virtual;` |
| `public` | `function GetFieldNull(AFieldIndex: Int32): Boolean; virtual;` |
| `public` | `procedure SetFieldNull(AFieldIndex: Int32; AIsNull: Boolean); virtual;` |
| `public` | `function Locate(const AFieldName: string; const AValue: string; ACaseInsensitive: Boolean = <default>): Boolean; virtual;` |

**Mẫu sử dụng (`TDataSet`):**
```pascal
uses db.core;
var
  Obj: TDataSet;
begin
  Obj := TDataSet.Create(AAOwner);
  try
    Obj.Active := True;
    Obj.RegisterDataSource(AASource);
  finally
    Obj.Free();
  end;
end.
```

#### class `TDataSource`

- **Kế thừa**: `TComponent`

```pascal
  TDataSource = class(TComponent)
    private FDataSet: TDataSet;
    private FLinks: array of db.core.TDataLinkRef;
    private FAutoEdit: Boolean;
    private FEnabled: Boolean;
    private FOnStateChange: TNotifyEvent;
    private FOnDataChange: TFieldChangeEvent;
    private procedure SetDataSet(AValue: TDataSet);
    private function GetState(): TDataSetState;
    private procedure CompactLinks();
    public constructor Create(AOwner: TComponent); override;
    public procedure Destroy(); override;
    public procedure RegisterLink(ALink: TDataLink);
    public procedure UnregisterLink(ALink: TDataLink);
    public procedure NotifyLinks(AEvent: TDataEvent; AFieldIndex: Int32 = <default>);
    public function Edit(): Boolean;
    public property DataSet: TDataSet read FDataSet write SetDataSet;
    public property State: TDataSetState read GetState;
    public property AutoEdit: Boolean read FAutoEdit write FAutoEdit;
    public property Enabled: Boolean read FEnabled write FEnabled;
    public property OnStateChange: TNotifyEvent read FOnStateChange write FOnStateChange;
    public property OnDataChange: TFieldChangeEvent read FOnDataChange write FOnDataChange;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `DataSet` | `TDataSet` | `read / write` |
| `State` | `TDataSetState` | `read` |
| `AutoEdit` | `Boolean` | `read / write` |
| `Enabled` | `Boolean` | `read / write` |
| `OnStateChange` | `TNotifyEvent` | `read / write` |
| `OnDataChange` | `TFieldChangeEvent` | `read / write` |

| Phạm vi | Phương thức |
|---|---|
| `private` | `procedure SetDataSet(AValue: TDataSet);` |
| `private` | `function GetState(): TDataSetState;` |
| `private` | `procedure CompactLinks();` |
| `public` | `constructor Create(AOwner: TComponent); override;` |
| `public` | `procedure Destroy(); override;` |
| `public` | `procedure RegisterLink(ALink: TDataLink);` |
| `public` | `procedure UnregisterLink(ALink: TDataLink);` |
| `public` | `procedure NotifyLinks(AEvent: TDataEvent; AFieldIndex: Int32 = <default>);` |
| `public` | `function Edit(): Boolean;` |

**Mẫu sử dụng (`TDataSource`):**
```pascal
uses db.core;
var
  Obj: TDataSource;
begin
  Obj := TDataSource.Create(AAOwner);
  try
    { Obj.DataSet: TDataSet }
    Obj.RegisterLink(AALink);
  finally
    Obj.Free();
  end;
end.
```

---

## Unit `db.mem`

- **Archive / Object**: `libdb.a` | **Target**: `windows-x86_64` | **Types**: 2 | **Consts**: 0 | **Vars**: 0 | **Routines**: 0
- **Uses**: `SysUtils,StrUtils,Data.Csv,Data.Sqlite,gui.classes,db.core`

### Cây kế thừa Class
```text
TDataSet
  `-- TMemDataset
```

#### record `TMemRow`

```pascal
  TMemRow = record
    public Values: array of string;
    public Nulls: array of Boolean;
  end;
```

#### class `TMemDataset`

- **Kế thừa**: `TDataSet`

```pascal
  TMemDataset = class(TDataSet)
    private FRows: array of db.mem.TMemRow;
    private FView: array of Int32;
    private FEditValues: array of string;
    private FEditNulls: array of Boolean;
    private FInsertAt: Int32;
    private FFilterField: string;
    private FFilterText: string;
    private FFiltered: Boolean;
    private FSortField: string;
    private FSortAsc: Boolean;
    private FIndexField: string;
    private FIndexBuckets: array of Int32;
    private FIndexNext: array of Int32;
    private FIndexBuilt: Boolean;
    private FIndexDirty: Boolean;
    private procedure SetFilterField(const AValue: string);
    private procedure SetFilterText(const AValue: string);
    private procedure SetFiltered(AValue: Boolean);
    private procedure ResizeAllRowsToFieldCount();
    private function CompareRawRows(ARowIdxA: Int32; ARowIdxB: Int32; AFldIdx: Int32; AFldType: TFieldType): Int32;
    private procedure QuickSortView(ALo: Int32; AHi: Int32; AFldIdx: Int32; AFldType: TFieldType; AAscending: Boolean);
    private procedure RebuildView();
    private procedure RebuildHashIndex();
    private procedure MarkIndexDirty();
    protected procedure SetLastPostedKeyValue(AKeyIdx: Int32; const AValue: string);
    protected function PopulateFromSqliteStmt(ADb: TSqliteDb; const ASql: string): Int32;
    protected procedure InternalOpen(); override;
    protected procedure InternalClose(); override;
    protected procedure InternalPost(); override;
    protected procedure InternalCancel(); override;
    protected procedure InternalDelete(); override;
    protected procedure InternalInitRecord(); override;
    protected procedure InternalRefresh(); override;
    protected function InternalRecordCount(): Int32; override;
    public constructor Create(AOwner: TComponent); override;
    public procedure Destroy(); override;
    public function AddField(const AName: string; ADataType: TFieldType = <default>; ASize: Int32 = <default>; ARequired: Boolean = <default>; const ALabel: string = <default>): TField;
    public procedure ClearFields();
    public procedure ClearRows();
    public function GetFieldValue(AFieldIndex: Int32): string; override;
    public function GetRowFieldValue(ARow: Int32; AFieldIndex: Int32): string; override;
    public procedure SetFieldValue(AFieldIndex: Int32; const AValue: string); override;
    public function GetFieldNull(AFieldIndex: Int32): Boolean; override;
    public procedure SetFieldNull(AFieldIndex: Int32; AIsNull: Boolean); override;
    public procedure SortByField(const AFieldName: string; AAscending: Boolean = <default>);
    public procedure ApplyFilter();
    public procedure LoadFromCsv(const AText: string; AHasHeader: Boolean = <default>; const ADelimiter: string = <default>);
    public procedure LoadFromCsvFile(const APath: string; AHasHeader: Boolean = <default>; const ADelimiter: string = <default>);
    public function SaveToCsv(const ADelimiter: string = <default>): string;
    public procedure SaveToCsvFile(const APath: string; const ADelimiter: string = <default>);
    public function LoadFromSqlite(ADb: TSqliteDb; const ASql: string): Int32;
    public procedure BuildIndex(const AFieldName: string);
    public procedure DropIndex();
    public function HasIndex(): Boolean;
    public function IndexedField(): string;
    public function LocateIndexed(const AFieldName: string; const AValue: string): Boolean;
    public function Locate(const AFieldName: string; const AValue: string; ACaseInsensitive: Boolean = <default>): Boolean; override;
    public property FilterField: string read FFilterField write SetFilterField;
    public property FilterText: string read FFilterText write SetFilterText;
    public property Filtered: Boolean read FFiltered write SetFiltered;
    public property SortField: string read FSortField;
    public property SortAscending: Boolean read FSortAsc;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `FilterField` | `string` | `read / write` |
| `FilterText` | `string` | `read / write` |
| `Filtered` | `Boolean` | `read / write` |
| `SortField` | `string` | `read` |
| `SortAscending` | `Boolean` | `read` |

| Phạm vi | Phương thức |
|---|---|
| `private` | `procedure SetFilterField(const AValue: string);` |
| `private` | `procedure SetFilterText(const AValue: string);` |
| `private` | `procedure SetFiltered(AValue: Boolean);` |
| `private` | `procedure ResizeAllRowsToFieldCount();` |
| `private` | `function CompareRawRows(ARowIdxA: Int32; ARowIdxB: Int32; AFldIdx: Int32; AFldType: TFieldType): Int32;` |
| `private` | `procedure QuickSortView(ALo: Int32; AHi: Int32; AFldIdx: Int32; AFldType: TFieldType; AAscending: Boolean);` |
| `private` | `procedure RebuildView();` |
| `private` | `procedure RebuildHashIndex();` |
| `private` | `procedure MarkIndexDirty();` |
| `protected` | `procedure SetLastPostedKeyValue(AKeyIdx: Int32; const AValue: string);` |
| `protected` | `function PopulateFromSqliteStmt(ADb: TSqliteDb; const ASql: string): Int32;` |
| `protected` | `procedure InternalOpen(); override;` |
| `protected` | `procedure InternalClose(); override;` |
| `protected` | `procedure InternalPost(); override;` |
| `protected` | `procedure InternalCancel(); override;` |
| `protected` | `procedure InternalDelete(); override;` |
| `protected` | `procedure InternalInitRecord(); override;` |
| `protected` | `procedure InternalRefresh(); override;` |
| `protected` | `function InternalRecordCount(): Int32; override;` |
| `public` | `constructor Create(AOwner: TComponent); override;` |
| `public` | `procedure Destroy(); override;` |
| `public` | `function AddField(const AName: string; ADataType: TFieldType = <default>; ASize: Int32 = <default>; ARequired: Boolean = <default>; const ALabel: string = <default>): TField;` |
| `public` | `procedure ClearFields();` |
| `public` | `procedure ClearRows();` |
| `public` | `function GetFieldValue(AFieldIndex: Int32): string; override;` |
| `public` | `function GetRowFieldValue(ARow: Int32; AFieldIndex: Int32): string; override;` |
| `public` | `procedure SetFieldValue(AFieldIndex: Int32; const AValue: string); override;` |
| `public` | `function GetFieldNull(AFieldIndex: Int32): Boolean; override;` |
| `public` | `procedure SetFieldNull(AFieldIndex: Int32; AIsNull: Boolean); override;` |
| `public` | `procedure SortByField(const AFieldName: string; AAscending: Boolean = <default>);` |
| `public` | `procedure ApplyFilter();` |
| `public` | `procedure LoadFromCsv(const AText: string; AHasHeader: Boolean = <default>; const ADelimiter: string = <default>);` |
| `public` | `procedure LoadFromCsvFile(const APath: string; AHasHeader: Boolean = <default>; const ADelimiter: string = <default>);` |
| `public` | `function SaveToCsv(const ADelimiter: string = <default>): string;` |
| `public` | `procedure SaveToCsvFile(const APath: string; const ADelimiter: string = <default>);` |
| `public` | `function LoadFromSqlite(ADb: TSqliteDb; const ASql: string): Int32;` |
| `public` | `procedure BuildIndex(const AFieldName: string);` |
| `public` | `procedure DropIndex();` |
| `public` | `function HasIndex(): Boolean;` |
| `public` | `function IndexedField(): string;` |
| `public` | `function LocateIndexed(const AFieldName: string; const AValue: string): Boolean;` |
| `public` | `function Locate(const AFieldName: string; const AValue: string; ACaseInsensitive: Boolean = <default>): Boolean; override;` |

**Mẫu sử dụng (`TMemDataset`):**
```pascal
uses db.mem;
var
  Obj: TMemDataset;
begin
  Obj := TMemDataset.Create(AAOwner);
  try
    Obj.FilterField := '...';
    Res := Obj.AddField('...', AADataType, 0, True, '...');
  finally
    Obj.Free();
  end;
end.
```

---

## Unit `db.sqlite`

- **Archive / Object**: `libdb.a` | **Target**: `windows-x86_64` | **Types**: 1 | **Consts**: 0 | **Vars**: 0 | **Routines**: 0
- **Uses**: `SysUtils,Data.Sqlite,gui.classes,db.core,db.mem`

### Cây kế thừa Class
```text
TMemDataset
  `-- TSqliteDataset
```

#### class `TSqliteDataset`

- **Kế thừa**: `TMemDataset`

```pascal
  TSqliteDataset = class(TMemDataset)
    private FDatabase: TSqliteDb;
    private FTableName: string;
    private FKeyField: string;
    private FSqlQuery: string;
    private FAutoCommit: Boolean;
    private FEditKeyVal: string;
    private FEditKeyNull: Boolean;
    private procedure BindFieldParam(AStmt: TSqliteStmt; AParamIdx: Int32; AFieldIdx: Int32);
    private procedure ExecParamStmt(const ASql: string; const ABindOrder: array of Int32; AIncludeOldKey: Boolean);
    protected procedure InternalOpen(); override;
    protected procedure InternalInitRecord(); override;
    protected procedure InternalPost(); override;
    protected procedure InternalDelete(); override;
    public constructor Create(AOwner: TComponent); override;
    public property Database: TSqliteDb read FDatabase write FDatabase;
    public property TableName: string read FTableName write FTableName;
    public property KeyField: string read FKeyField write FKeyField;
    public property SqlQuery: string read FSqlQuery write FSqlQuery;
    public property AutoCommit: Boolean read FAutoCommit write FAutoCommit;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `Database` | `TSqliteDb` | `read / write` |
| `TableName` | `string` | `read / write` |
| `KeyField` | `string` | `read / write` |
| `SqlQuery` | `string` | `read / write` |
| `AutoCommit` | `Boolean` | `read / write` |

| Phạm vi | Phương thức |
|---|---|
| `private` | `procedure BindFieldParam(AStmt: TSqliteStmt; AParamIdx: Int32; AFieldIdx: Int32);` |
| `private` | `procedure ExecParamStmt(const ASql: string; const ABindOrder: array of Int32; AIncludeOldKey: Boolean);` |
| `protected` | `procedure InternalOpen(); override;` |
| `protected` | `procedure InternalInitRecord(); override;` |
| `protected` | `procedure InternalPost(); override;` |
| `protected` | `procedure InternalDelete(); override;` |
| `public` | `constructor Create(AOwner: TComponent); override;` |

**Mẫu sử dụng (`TSqliteDataset`):**
```pascal
uses db.sqlite;
var
  Obj: TSqliteDataset;
begin
  Obj := TSqliteDataset.Create(AAOwner);
  try
    { Obj.Database: TSqliteDb }
  finally
    Obj.Free();
  end;
end.
```

---

## Unit `db.controls`

- **Archive / Object**: `libdb.a` | **Target**: `windows-x86_64` | **Types**: 12 | **Consts**: 0 | **Vars**: 0 | **Routines**: 0
- **Uses**: `SysUtils,gui.win32,gui.classes,gui.graphics,gui.controls,gui.stdctrls,gui.extctrls,gui.grids,db.core,db.mem`

### Cây kế thừa Class
```text
TDataLink
  `-- TDBEditLink
TEdit
  `-- TDBEdit
TDataLink
  `-- TDBComboLink
TComboBox
  `-- TDBComboBox
TDataLink
  `-- TDBGridLink
TStringGrid
  `-- TDBGrid
TDataLink
  `-- TDBNavLink
TPanel
  `-- TDBNavigator
```

### Kiểu dữ liệu cơ bản (`type`: Alias, Enum, Set, Procedural)
```pascal
type
  TDBNavButtonKind = (nbFirst, nbPrior, nbNext, nbLast, nbInsert, nbDelete, nbEdit, nbPost, nbCancel, nbRefresh);
  TDBNavButtons = set of TDBNavButtonKind;
  TDBNavClickEvent = procedure(ASender: TObject; AButton: TDBNavButtonKind) of object;
```

#### class `TDBEditLink`

- **Kế thừa**: `TDataLink`

```pascal
  TDBEditLink = class(TDataLink)
    private FControl: TDBEdit;
    protected procedure ActiveChanged(); override;
    protected procedure DataSetChanged(); override;
    protected procedure RecordChanged(AFieldIndex: Int32); override;
    protected procedure UpdateData(); override;
    public constructor Create(AControl: TDBEdit);
    public procedure Destroy(); override;
  end;
```

| Phạm vi | Phương thức |
|---|---|
| `protected` | `procedure ActiveChanged(); override;` |
| `protected` | `procedure DataSetChanged(); override;` |
| `protected` | `procedure RecordChanged(AFieldIndex: Int32); override;` |
| `protected` | `procedure UpdateData(); override;` |
| `public` | `constructor Create(AControl: TDBEdit);` |
| `public` | `procedure Destroy(); override;` |

**Mẫu sử dụng (`TDBEditLink`):**
```pascal
uses db.controls;
var
  Obj: TDBEditLink;
begin
  Obj := TDBEditLink.Create(AAControl);
  try
  finally
    Obj.Free();
  end;
end.
```

#### class `TDBEdit`

- **Kế thừa**: `TEdit`

```pascal
  TDBEdit = class(TEdit)
    private FDataLink: TDBEditLink;
    private FDataField: string;
    private FInternalChange: Boolean;
    private FModified: Boolean;
    private function GetDataSource(): TDataSource;
    private procedure SetDataSource(AValue: TDataSource);
    private procedure SetDataField(const AValue: string);
    protected procedure HandleCommand(ANotifyCode: UInt32; ACmdId: UInt32; ALParam: Int64); override;
    protected procedure DoExit(); override;
    protected procedure SyncFromField();
    protected procedure SyncToField();
    public constructor Create(AOwner: TComponent); override;
    public procedure Destroy(); override;
    public function Field(): TField;
    public property DataSource: TDataSource read GetDataSource write SetDataSource;
    public property DataField: string read FDataField write SetDataField;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `DataSource` | `TDataSource` | `read / write` |
| `DataField` | `string` | `read / write` |

| Phạm vi | Phương thức |
|---|---|
| `private` | `function GetDataSource(): TDataSource;` |
| `private` | `procedure SetDataSource(AValue: TDataSource);` |
| `private` | `procedure SetDataField(const AValue: string);` |
| `protected` | `procedure HandleCommand(ANotifyCode: UInt32; ACmdId: UInt32; ALParam: Int64); override;` |
| `protected` | `procedure DoExit(); override;` |
| `protected` | `procedure SyncFromField();` |
| `protected` | `procedure SyncToField();` |
| `public` | `constructor Create(AOwner: TComponent); override;` |
| `public` | `procedure Destroy(); override;` |
| `public` | `function Field(): TField;` |

**Mẫu sử dụng (`TDBEdit`):**
```pascal
uses db.controls;
var
  Obj: TDBEdit;
begin
  Obj := TDBEdit.Create(AAOwner);
  try
    { Obj.DataSource: TDataSource }
    Res := Obj.Field();
  finally
    Obj.Free();
  end;
end.
```

#### class `TDBComboLink`

- **Kế thừa**: `TDataLink`

```pascal
  TDBComboLink = class(TDataLink)
    private FControl: TDBComboBox;
    protected procedure ActiveChanged(); override;
    protected procedure DataSetChanged(); override;
    protected procedure RecordChanged(AFieldIndex: Int32); override;
    protected procedure UpdateData(); override;
    public constructor Create(AControl: TDBComboBox);
    public procedure Destroy(); override;
  end;
```

| Phạm vi | Phương thức |
|---|---|
| `protected` | `procedure ActiveChanged(); override;` |
| `protected` | `procedure DataSetChanged(); override;` |
| `protected` | `procedure RecordChanged(AFieldIndex: Int32); override;` |
| `protected` | `procedure UpdateData(); override;` |
| `public` | `constructor Create(AControl: TDBComboBox);` |
| `public` | `procedure Destroy(); override;` |

**Mẫu sử dụng (`TDBComboLink`):**
```pascal
uses db.controls;
var
  Obj: TDBComboLink;
begin
  Obj := TDBComboLink.Create(AAControl);
  try
  finally
    Obj.Free();
  end;
end.
```

#### class `TDBComboBox`

- **Kế thừa**: `TComboBox`

```pascal
  TDBComboBox = class(TComboBox)
    private FDataLink: TDBComboLink;
    private FDataField: string;
    private FInternalChange: Boolean;
    private function GetDataSource(): TDataSource;
    private procedure SetDataSource(AValue: TDataSource);
    private procedure SetDataField(const AValue: string);
    protected procedure HandleCommand(ANotifyCode: UInt32; ACmdId: UInt32; ALParam: Int64); override;
    protected procedure DoExit(); override;
    protected procedure SyncFromField();
    protected procedure SyncToField();
    public constructor Create(AOwner: TComponent); override;
    public procedure Destroy(); override;
    public function Field(): TField;
    public property DataSource: TDataSource read GetDataSource write SetDataSource;
    public property DataField: string read FDataField write SetDataField;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `DataSource` | `TDataSource` | `read / write` |
| `DataField` | `string` | `read / write` |

| Phạm vi | Phương thức |
|---|---|
| `private` | `function GetDataSource(): TDataSource;` |
| `private` | `procedure SetDataSource(AValue: TDataSource);` |
| `private` | `procedure SetDataField(const AValue: string);` |
| `protected` | `procedure HandleCommand(ANotifyCode: UInt32; ACmdId: UInt32; ALParam: Int64); override;` |
| `protected` | `procedure DoExit(); override;` |
| `protected` | `procedure SyncFromField();` |
| `protected` | `procedure SyncToField();` |
| `public` | `constructor Create(AOwner: TComponent); override;` |
| `public` | `procedure Destroy(); override;` |
| `public` | `function Field(): TField;` |

**Mẫu sử dụng (`TDBComboBox`):**
```pascal
uses db.controls;
var
  Obj: TDBComboBox;
begin
  Obj := TDBComboBox.Create(AAOwner);
  try
    { Obj.DataSource: TDataSource }
    Res := Obj.Field();
  finally
    Obj.Free();
  end;
end.
```

#### record `TDBGridColumn`

```pascal
  TDBGridColumn = record
    public FieldName: string;
    public Title: string;
    public Width: Int32;
  end;
```

#### class `TDBGridLink`

- **Kế thừa**: `TDataLink`

```pascal
  TDBGridLink = class(TDataLink)
    private FGrid: TDBGrid;
    protected procedure ActiveChanged(); override;
    protected procedure DataSetChanged(); override;
    protected procedure RecordChanged(AFieldIndex: Int32); override;
    public constructor Create(AGrid: TDBGrid);
    public procedure Destroy(); override;
  end;
```

| Phạm vi | Phương thức |
|---|---|
| `protected` | `procedure ActiveChanged(); override;` |
| `protected` | `procedure DataSetChanged(); override;` |
| `protected` | `procedure RecordChanged(AFieldIndex: Int32); override;` |
| `public` | `constructor Create(AGrid: TDBGrid);` |
| `public` | `procedure Destroy(); override;` |

**Mẫu sử dụng (`TDBGridLink`):**
```pascal
uses db.controls;
var
  Obj: TDBGridLink;
begin
  Obj := TDBGridLink.Create(AAGrid);
  try
  finally
    Obj.Free();
  end;
end.
```

#### class `TDBGrid`

- **Kế thừa**: `TStringGrid`

```pascal
  TDBGrid = class(TStringGrid)
    private FDataLink: TDBGridLink;
    private FColumns: array of db.controls.TDBGridColumn;
    private FCustomColumns: Boolean;
    private FAutoColumns: Boolean;
    private FReadOnly: Boolean;
    private FAllowHeaderSort: Boolean;
    private FSortCol: Int32;
    private FSortAsc: Boolean;
    private FSyncing: Boolean;
    private FUpdatingDataset: Boolean;
    private function GetDataSource(): TDataSource;
    private procedure SetDataSource(AValue: TDataSource);
    private procedure SetReadOnly(AValue: Boolean);
    private procedure SyncColumnsFromDataSet();
    private procedure SyncDatasetCursorToRow();
    protected function CanEditCell(ACol: Int32; ARow: Int32): Boolean; override;
    protected procedure CommitEdit(ACol: Int32; ARow: Int32; const ANewValue: string); override;
    protected procedure DoMouseDown(AButton: TMouseButton; AX: Int32; AY: Int32); override;
    protected procedure HandleKeyDown(AVKey: UInt16); override;
    public constructor Create(AOwner: TComponent); override;
    public procedure Destroy(); override;
    public procedure ClearColumns();
    public function AddColumn(const AFieldName: string; const ATitle: string = <default>; AWidth: Int32 = <default>): Int32;
    public procedure RefreshData();
    public procedure SyncRowFromDataset();
    public property DataSource: TDataSource read GetDataSource write SetDataSource;
    public property ReadOnly: Boolean read FReadOnly write SetReadOnly;
    public property AutoColumns: Boolean read FAutoColumns write FAutoColumns;
    public property AllowHeaderSort: Boolean read FAllowHeaderSort write FAllowHeaderSort;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `DataSource` | `TDataSource` | `read / write` |
| `ReadOnly` | `Boolean` | `read / write` |
| `AutoColumns` | `Boolean` | `read / write` |
| `AllowHeaderSort` | `Boolean` | `read / write` |

| Phạm vi | Phương thức |
|---|---|
| `private` | `function GetDataSource(): TDataSource;` |
| `private` | `procedure SetDataSource(AValue: TDataSource);` |
| `private` | `procedure SetReadOnly(AValue: Boolean);` |
| `private` | `procedure SyncColumnsFromDataSet();` |
| `private` | `procedure SyncDatasetCursorToRow();` |
| `protected` | `function CanEditCell(ACol: Int32; ARow: Int32): Boolean; override;` |
| `protected` | `procedure CommitEdit(ACol: Int32; ARow: Int32; const ANewValue: string); override;` |
| `protected` | `procedure DoMouseDown(AButton: TMouseButton; AX: Int32; AY: Int32); override;` |
| `protected` | `procedure HandleKeyDown(AVKey: UInt16); override;` |
| `public` | `constructor Create(AOwner: TComponent); override;` |
| `public` | `procedure Destroy(); override;` |
| `public` | `procedure ClearColumns();` |
| `public` | `function AddColumn(const AFieldName: string; const ATitle: string = <default>; AWidth: Int32 = <default>): Int32;` |
| `public` | `procedure RefreshData();` |
| `public` | `procedure SyncRowFromDataset();` |

**Mẫu sử dụng (`TDBGrid`):**
```pascal
uses db.controls;
var
  Obj: TDBGrid;
begin
  Obj := TDBGrid.Create(AAOwner);
  try
    { Obj.DataSource: TDataSource }
    Obj.ClearColumns();
  finally
    Obj.Free();
  end;
end.
```

#### class `TDBNavLink`

- **Kế thừa**: `TDataLink`

```pascal
  TDBNavLink = class(TDataLink)
    private FNav: TDBNavigator;
    protected procedure ActiveChanged(); override;
    protected procedure DataSetChanged(); override;
    protected procedure EditingChanged(); override;
    protected procedure RecordChanged(AFieldIndex: Int32); override;
    public constructor Create(ANav: TDBNavigator);
    public procedure Destroy(); override;
  end;
```

| Phạm vi | Phương thức |
|---|---|
| `protected` | `procedure ActiveChanged(); override;` |
| `protected` | `procedure DataSetChanged(); override;` |
| `protected` | `procedure EditingChanged(); override;` |
| `protected` | `procedure RecordChanged(AFieldIndex: Int32); override;` |
| `public` | `constructor Create(ANav: TDBNavigator);` |
| `public` | `procedure Destroy(); override;` |

**Mẫu sử dụng (`TDBNavLink`):**
```pascal
uses db.controls;
var
  Obj: TDBNavLink;
begin
  Obj := TDBNavLink.Create(AANav);
  try
  finally
    Obj.Free();
  end;
end.
```

#### class `TDBNavigator`

- **Kế thừa**: `TPanel`

```pascal
  TDBNavigator = class(TPanel)
    private FDataLink: TDBNavLink;
    private FButtons: array[0..9] of gui.stdctrls.TButton;
    private FVisibleButtons: TDBNavButtons;
    private FInRealign: Boolean;
    private FOnNavClick: TDBNavClickEvent;
    private function GetDataSource(): TDataSource;
    private procedure SetDataSource(AValue: TDataSource);
    private procedure SetVisibleButtons(AValue: TDBNavButtons);
    private procedure HandleBtnClick(Sender: TObject);
    protected procedure DoResize(); override;
    public constructor Create(AOwner: TComponent); override;
    public procedure Destroy(); override;
    public procedure Realign(); override;
    public procedure UpdateButtons();
    public procedure BtnClick(AButton: TDBNavButtonKind);
    public property DataSource: TDataSource read GetDataSource write SetDataSource;
    public property VisibleButtons: TDBNavButtons read FVisibleButtons write SetVisibleButtons;
    public property OnNavClick: TDBNavClickEvent read FOnNavClick write FOnNavClick;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `DataSource` | `TDataSource` | `read / write` |
| `VisibleButtons` | `TDBNavButtons` | `read / write` |
| `OnNavClick` | `TDBNavClickEvent` | `read / write` |

| Phạm vi | Phương thức |
|---|---|
| `private` | `function GetDataSource(): TDataSource;` |
| `private` | `procedure SetDataSource(AValue: TDataSource);` |
| `private` | `procedure SetVisibleButtons(AValue: TDBNavButtons);` |
| `private` | `procedure HandleBtnClick(Sender: TObject);` |
| `protected` | `procedure DoResize(); override;` |
| `public` | `constructor Create(AOwner: TComponent); override;` |
| `public` | `procedure Destroy(); override;` |
| `public` | `procedure Realign(); override;` |
| `public` | `procedure UpdateButtons();` |
| `public` | `procedure BtnClick(AButton: TDBNavButtonKind);` |

**Mẫu sử dụng (`TDBNavigator`):**
```pascal
uses db.controls;
var
  Obj: TDBNavigator;
begin
  Obj := TDBNavigator.Create(AAOwner);
  try
    { Obj.DataSource: TDataSource }
    Obj.Realign();
  finally
    Obj.Free();
  end;
end.
```

---

## Unit `db`

- **Archive / Object**: `libdb.a` | **Target**: `windows-x86_64` | **Types**: 0 | **Consts**: 0 | **Vars**: 0 | **Routines**: 1
- **Uses**: `db.core,db.mem,db.sqlite,db.controls`

### Hàm & Thủ tục (`routines`)
| Khai báo | Mẫu gọi nhanh |
|---|---|
| `function DbVersion(): string;` | `Res := DbVersion();` |

