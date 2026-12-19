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

- **Archive / Object**: `libdb.a` | **Target**: `windows-x86_64` | **Types**: 12 | **Consts**: 0 | **Vars**: 0 | **Routines**: 0 | **Source**: `db.core.pas`
- **Uses**: `SysUtils,gui.classes`

> DB Core - Abstract TDataSet, TField, TDataSource, and TDataLink for libdb.a Uses Blaise 0-based strings and [Weak] back-references for 0-leak ARC lifetimes.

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

#### class `EDatabaseError` *(line 14)*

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

#### class `TDataSourceRef` *(line 47)*

- **Kế thừa**: `TObject`

```pascal
  TDataSourceRef = class
    public Source: TDataSource;
    public procedure Destroy(); override;
  end;
```

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `public` | `procedure Destroy(); override;` | *(L50)* |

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

#### class `TDataLinkRef` *(line 53)*

- **Kế thừa**: `TObject`

```pascal
  TDataLinkRef = class
    public Link: TDataLink;
    public procedure Destroy(); override;
  end;
```

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `public` | `procedure Destroy(); override;` | *(L56)* |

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

#### class `TField` *(line 59)*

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

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `DataSet` | `TDataSet` | `read` |  |
| `Index` | `Int32` | `read / write` |  |
| `FieldName` | `string` | `read / write` |  |
| `DisplayLabel` | `string` | `read / write` |  |
| `DataType` | `TFieldType` | `read / write` |  |
| `Size` | `Int32` | `read / write` |  |
| `DisplayWidth` | `Int32` | `read / write` |  |
| `Required` | `Boolean` | `read / write` |  |
| `ReadOnly` | `Boolean` | `read / write` |  |
| `AsString` | `string` | `read / write` |  |
| `AsInteger` | `Int32` | `read / write` |  |
| `AsInt64` | `Int64` | `read / write` |  |
| `AsFloat` | `Float64` | `read / write` |  |
| `AsBoolean` | `Boolean` | `read / write` |  |
| `IsNull` | `Boolean` | `read` |  |
| `DisplayText` | `string` | `read` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `private` | `function GetAsString(): string;` | *(L70)* |
| `private` | `procedure SetAsString(const AValue: string);` | *(L71)* |
| `private` | `function GetAsInteger(): Int32;` | *(L72)* |
| `private` | `procedure SetAsInteger(AValue: Int32);` | *(L73)* |
| `private` | `function GetAsInt64(): Int64;` | *(L74)* |
| `private` | `procedure SetAsInt64(AValue: Int64);` | *(L75)* |
| `private` | `function GetAsFloat(): Float64;` | *(L76)* |
| `private` | `procedure SetAsFloat(AValue: Float64);` | *(L77)* |
| `private` | `function GetAsBoolean(): Boolean;` | *(L78)* |
| `private` | `procedure SetAsBoolean(AValue: Boolean);` | *(L79)* |
| `private` | `function GetIsNull(): Boolean;` | *(L80)* |
| `private` | `function GetDisplayText(): string;` | *(L81)* |
| `public` | `constructor Create(ADataSet: TDataSet; AIndex: Int32; const AName: string; ADataType: TFieldType; ASize: Int32 = <default>);` | *(L83)* |
| `public` | `procedure Destroy(); override;` | *(L85)* |
| `public` | `procedure Clear();` | *(L86)* |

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

#### class `TDataLink` *(line 105)*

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

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `DataSource` | `TDataSource` | `read / write` |  |
| `DataSet` | `TDataSet` | `read` |  |
| `Active` | `Boolean` | `read` |  |
| `Editing` | `Boolean` | `read` |  |
| `ReadOnly` | `Boolean` | `read / write` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `private` | `function GetDataSet(): TDataSet;` | *(L109)* |
| `private` | `function GetActive(): Boolean;` | *(L110)* |
| `private` | `function GetEditing(): Boolean;` | *(L111)* |
| `private` | `procedure SetDataSource(AValue: TDataSource);` | *(L112)* |
| `protected` | `procedure ActiveChanged(); virtual;` | *(L114)* |
| `protected` | `procedure DataSetChanged(); virtual;` | *(L115)* |
| `protected` | `procedure EditingChanged(); virtual;` | *(L116)* |
| `protected` | `procedure RecordChanged(AFieldIndex: Int32); virtual;` | *(L117)* |
| `protected` | `procedure UpdateData(); virtual;` | *(L118)* |
| `public` | `constructor Create();` | *(L120)* |
| `public` | `procedure Destroy(); override;` | *(L121)* |
| `public` | `procedure DataEvent(AEvent: TDataEvent; AFieldIndex: Int32); virtual;` | *(L122)* |
| `public` | `function Edit(): Boolean;` | *(L123)* |
| `public` | `procedure UpdateRecord();` | *(L124)* |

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

#### class `TDataSet` *(line 132)*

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

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `Active` | `Boolean` | `read / write` |  |
| `State` | `TDataSetState` | `read` |  |
| `RecNo` | `Int32` | `read / write` |  |
| `Bof` | `Boolean` | `read` |  |
| `Eof` | `Boolean` | `read` |  |
| `BeforeOpen` | `TDataSetNotifyEvent` | `read / write` |  |
| `AfterOpen` | `TDataSetNotifyEvent` | `read / write` |  |
| `BeforeClose` | `TDataSetNotifyEvent` | `read / write` |  |
| `AfterClose` | `TDataSetNotifyEvent` | `read / write` |  |
| `BeforeScroll` | `TDataSetNotifyEvent` | `read / write` |  |
| `AfterScroll` | `TDataSetNotifyEvent` | `read / write` |  |
| `BeforePost` | `TDataSetNotifyEvent` | `read / write` |  |
| `AfterPost` | `TDataSetNotifyEvent` | `read / write` |  |
| `BeforeDelete` | `TDataSetNotifyEvent` | `read / write` |  |
| `AfterDelete` | `TDataSetNotifyEvent` | `read / write` |  |
| `OnNewRecord` | `TDataSetNotifyEvent` | `read / write` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `private` | `function GetActive(): Boolean;` | *(L152)* |
| `private` | `procedure SetActive(AValue: Boolean);` | *(L153)* |
| `private` | `procedure SetRecNo(AValue: Int32);` | *(L154)* |
| `private` | `procedure CompactDataSources();` | *(L155)* |
| `private` | `procedure SyncCursorBounds();` | *(L156)* |
| `private` | `procedure FireEvent(AEv: TDataSetNotifyEvent);` | *(L157)* |
| `protected` | `function AddFieldObject(AField: TField): TField;` | *(L159)* |
| `protected` | `procedure ClearFieldObjects();` | *(L160)* |
| `protected` | `procedure SetState(AValue: TDataSetState);` | *(L161)* |
| `protected` | `procedure SetInternalRecNo(AValue: Int32);` | *(L162)* |
| `protected` | `procedure InternalOpen(); virtual;` | *(L163)* |
| `protected` | `procedure InternalClose(); virtual;` | *(L164)* |
| `protected` | `procedure InternalPost(); virtual;` | *(L165)* |
| `protected` | `procedure InternalCancel(); virtual;` | *(L166)* |
| `protected` | `procedure InternalDelete(); virtual;` | *(L167)* |
| `protected` | `procedure InternalInitRecord(); virtual;` | *(L168)* |
| `protected` | `procedure InternalRefresh(); virtual;` | *(L169)* |
| `protected` | `function InternalRecordCount(): Int32; virtual;` | *(L170)* |
| `protected` | `procedure CheckActive();` | *(L171)* |
| `protected` | `procedure CheckCanModify();` | *(L172)* |
| `protected` | `procedure DataEvent(AEvent: TDataEvent; AFieldIndex: Int32 = <default>); virtual;` | *(L173)* |
| `public` | `constructor Create(AOwner: TComponent); override;` | *(L175)* |
| `public` | `procedure Destroy(); override;` | *(L176)* |
| `public` | `procedure RegisterDataSource(ASource: TDataSource);` | *(L177)* |
| `public` | `procedure UnregisterDataSource(ASource: TDataSource);` | *(L178)* |
| `public` | `procedure Open();` | *(L179)* |
| `public` | `procedure Close();` | *(L180)* |
| `public` | `procedure First();` | *(L181)* |
| `public` | `procedure Prior();` | *(L182)* |
| `public` | `procedure Next();` | *(L183)* |
| `public` | `procedure Last();` | *(L184)* |
| `public` | `function MoveBy(ADistance: Int32): Int32;` | *(L185)* |
| `public` | `procedure Edit();` | *(L186)* |
| `public` | `procedure Insert();` | *(L187)* |
| `public` | `procedure Append();` | *(L188)* |
| `public` | `procedure Post();` | *(L189)* |
| `public` | `procedure Cancel();` | *(L190)* |
| `public` | `procedure Delete();` | *(L191)* |
| `public` | `procedure Refresh();` | *(L192)* |
| `public` | `procedure DisableControls();` | *(L193)* |
| `public` | `procedure EnableControls();` | *(L194)* |
| `public` | `function ControlsDisabled(): Boolean;` | *(L195)* |
| `public` | `function IsEmpty(): Boolean;` | *(L196)* |
| `public` | `function RecordCount(): Int32; virtual;` | *(L197)* |
| `public` | `function FieldCount(): Int32;` | *(L198)* |
| `public` | `function GetField(AIndex: Int32): TField;` | *(L199)* |
| `public` | `function FieldIndexOf(const AName: string): Int32;` | *(L200)* |
| `public` | `function FieldByName(const AName: string): TField;` | *(L201)* |
| `public` | `function GetFieldValue(AFieldIndex: Int32): string; virtual;` | *(L202)* |
| `public` | `function GetRowFieldValue(ARow: Int32; AFieldIndex: Int32): string; virtual;` | *(L203)* |
| `public` | `procedure SetFieldValue(AFieldIndex: Int32; const AValue: string); virtual;` | *(L204)* |
| `public` | `function GetFieldNull(AFieldIndex: Int32): Boolean; virtual;` | *(L205)* |
| `public` | `procedure SetFieldNull(AFieldIndex: Int32; AIsNull: Boolean); virtual;` | *(L206)* |
| `public` | `function Locate(const AFieldName: string; const AValue: string; ACaseInsensitive: Boolean = <default>): Boolean; virtual;` | *(L207)* |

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

#### class `TDataSource` *(line 228)*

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

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `DataSet` | `TDataSet` | `read / write` |  |
| `State` | `TDataSetState` | `read` |  |
| `AutoEdit` | `Boolean` | `read / write` |  |
| `Enabled` | `Boolean` | `read / write` |  |
| `OnStateChange` | `TNotifyEvent` | `read / write` |  |
| `OnDataChange` | `TFieldChangeEvent` | `read / write` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `private` | `procedure SetDataSet(AValue: TDataSet);` | *(L236)* |
| `private` | `function GetState(): TDataSetState;` | *(L237)* |
| `private` | `procedure CompactLinks();` | *(L238)* |
| `public` | `constructor Create(AOwner: TComponent); override;` | *(L240)* |
| `public` | `procedure Destroy(); override;` | *(L241)* |
| `public` | `procedure RegisterLink(ALink: TDataLink);` | *(L242)* |
| `public` | `procedure UnregisterLink(ALink: TDataLink);` | *(L243)* |
| `public` | `procedure NotifyLinks(AEvent: TDataEvent; AFieldIndex: Int32 = <default>);` | *(L244)* |
| `public` | `function Edit(): Boolean;` | *(L245)* |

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

- **Archive / Object**: `libdb.a` | **Target**: `windows-x86_64` | **Types**: 2 | **Consts**: 0 | **Vars**: 0 | **Routines**: 0 | **Source**: `db.mem.pas`
- **Uses**: `SysUtils,StrUtils,Data.Csv,Data.Sqlite,gui.classes,db.core`

> DB Memory Dataset - In-memory TMemDataset with filtering, sorting, CSV & SQLite integration.

### Cây kế thừa Class
```text
TDataSet
  `-- TMemDataset
```

#### record `TMemRow` *(line 17)*

```pascal
  TMemRow = record
    public Values: array of string;
    public Nulls: array of Boolean;
  end;
```

#### class `TMemDataset` *(line 22)*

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

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `FilterField` | `string` | `read / write` |  |
| `FilterText` | `string` | `read / write` |  |
| `Filtered` | `Boolean` | `read / write` |  |
| `SortField` | `string` | `read` |  |
| `SortAscending` | `Boolean` | `read` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `private` | `procedure SetFilterField(const AValue: string);` | *(L39)* |
| `private` | `procedure SetFilterText(const AValue: string);` | *(L40)* |
| `private` | `procedure SetFiltered(AValue: Boolean);` | *(L41)* |
| `private` | `procedure ResizeAllRowsToFieldCount();` | *(L42)* |
| `private` | `function CompareRawRows(ARowIdxA: Int32; ARowIdxB: Int32; AFldIdx: Int32; AFldType: TFieldType): Int32;` | *(L43)* |
| `private` | `procedure QuickSortView(ALo: Int32; AHi: Int32; AFldIdx: Int32; AFldType: TFieldType; AAscending: Boolean);` | *(L45)* |
| `private` | `procedure RebuildView();` | *(L47)* |
| `private` | `procedure RebuildHashIndex();` | *(L48)* |
| `private` | `procedure MarkIndexDirty();` | *(L49)* |
| `protected` | `procedure SetLastPostedKeyValue(AKeyIdx: Int32; const AValue: string);` | *(L51)* |
| `protected` | `function PopulateFromSqliteStmt(ADb: TSqliteDb; const ASql: string): Int32;` | *(L52)* |
| `protected` | `procedure InternalOpen(); override;` | *(L53)* |
| `protected` | `procedure InternalClose(); override;` | *(L54)* |
| `protected` | `procedure InternalPost(); override;` | *(L55)* |
| `protected` | `procedure InternalCancel(); override;` | *(L56)* |
| `protected` | `procedure InternalDelete(); override;` | *(L57)* |
| `protected` | `procedure InternalInitRecord(); override;` | *(L58)* |
| `protected` | `procedure InternalRefresh(); override;` | *(L59)* |
| `protected` | `function InternalRecordCount(): Int32; override;` | *(L60)* |
| `public` | `constructor Create(AOwner: TComponent); override;` | *(L62)* |
| `public` | `procedure Destroy(); override;` | *(L63)* |
| `public` | `function AddField(const AName: string; ADataType: TFieldType = <default>; ASize: Int32 = <default>; ARequired: Boolean = <default>; const ALabel: string = <default>): TField;` | *(L64)* |
| `public` | `procedure ClearFields();` | *(L67)* |
| `public` | `procedure ClearRows();` | *(L68)* |
| `public` | `function GetFieldValue(AFieldIndex: Int32): string; override;` | *(L69)* |
| `public` | `function GetRowFieldValue(ARow: Int32; AFieldIndex: Int32): string; override;` | *(L70)* |
| `public` | `procedure SetFieldValue(AFieldIndex: Int32; const AValue: string); override;` | *(L71)* |
| `public` | `function GetFieldNull(AFieldIndex: Int32): Boolean; override;` | *(L72)* |
| `public` | `procedure SetFieldNull(AFieldIndex: Int32; AIsNull: Boolean); override;` | *(L73)* |
| `public` | `procedure SortByField(const AFieldName: string; AAscending: Boolean = <default>);` | *(L74)* |
| `public` | `procedure ApplyFilter();` | *(L75)* |
| `public` | `procedure LoadFromCsv(const AText: string; AHasHeader: Boolean = <default>; const ADelimiter: string = <default>);` | *(L76)* |
| `public` | `procedure LoadFromCsvFile(const APath: string; AHasHeader: Boolean = <default>; const ADelimiter: string = <default>);` | *(L78)* |
| `public` | `function SaveToCsv(const ADelimiter: string = <default>): string;` | *(L80)* |
| `public` | `procedure SaveToCsvFile(const APath: string; const ADelimiter: string = <default>);` | *(L81)* |
| `public` | `function LoadFromSqlite(ADb: TSqliteDb; const ASql: string): Int32;` | *(L82)* |
| `public` | `procedure BuildIndex(const AFieldName: string);` | *(L83)* |
| `public` | `procedure DropIndex();` | *(L84)* |
| `public` | `function HasIndex(): Boolean;` | *(L85)* |
| `public` | `function IndexedField(): string;` | *(L86)* |
| `public` | `function LocateIndexed(const AFieldName: string; const AValue: string): Boolean;` | *(L87)* |
| `public` | `function Locate(const AFieldName: string; const AValue: string; ACaseInsensitive: Boolean = <default>): Boolean; override;` | *(L88)* |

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

- **Archive / Object**: `libdb.a` | **Target**: `windows-x86_64` | **Types**: 1 | **Consts**: 0 | **Vars**: 0 | **Routines**: 0 | **Source**: `db.sqlite.pas`
- **Uses**: `SysUtils,Data.Sqlite,gui.classes,db.core,db.mem`

> DB SQLite Dataset - Live TDataSet/TMemDataset wrapper backed by Data.Sqlite with parameterized CRUD sync.

### Cây kế thừa Class
```text
TMemDataset
  `-- TSqliteDataset
```

#### class `TSqliteDataset` *(line 16)*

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

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `Database` | `TSqliteDb` | `read / write` |  |
| `TableName` | `string` | `read / write` |  |
| `KeyField` | `string` | `read / write` |  |
| `SqlQuery` | `string` | `read / write` |  |
| `AutoCommit` | `Boolean` | `read / write` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `private` | `procedure BindFieldParam(AStmt: TSqliteStmt; AParamIdx: Int32; AFieldIdx: Int32);` | *(L25)* |
| `private` | `procedure ExecParamStmt(const ASql: string; const ABindOrder: array of Int32; AIncludeOldKey: Boolean);` | *(L27)* |
| `protected` | `procedure InternalOpen(); override;` | *(L30)* |
| `protected` | `procedure InternalInitRecord(); override;` | *(L31)* |
| `protected` | `procedure InternalPost(); override;` | *(L32)* |
| `protected` | `procedure InternalDelete(); override;` | *(L33)* |
| `public` | `constructor Create(AOwner: TComponent); override;` | *(L35)* |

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

- **Archive / Object**: `libdb.a` | **Target**: `windows-x86_64` | **Types**: 12 | **Consts**: 0 | **Vars**: 0 | **Routines**: 0 | **Source**: `db.controls.pas`
- **Uses**: `SysUtils,gui.win32,gui.classes,gui.graphics,gui.controls,gui.stdctrls,gui.extctrls,gui.grids,db.core,db.mem`

> DB Data-Aware Controls - TDBEdit, TDBComboBox, TDBGrid, and TDBNavigator for libdb.a Uses [Weak] control back-references in TDataLink subclasses to prevent ARC cycles.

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

#### class `TDBEditLink` *(line 27)*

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

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `protected` | `procedure ActiveChanged(); override;` | *(L31)* |
| `protected` | `procedure DataSetChanged(); override;` | *(L32)* |
| `protected` | `procedure RecordChanged(AFieldIndex: Int32); override;` | *(L33)* |
| `protected` | `procedure UpdateData(); override;` | *(L34)* |
| `public` | `constructor Create(AControl: TDBEdit);` | *(L36)* |
| `public` | `procedure Destroy(); override;` | *(L37)* |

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

#### class `TDBEdit` *(line 40)*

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

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `DataSource` | `TDataSource` | `read / write` |  |
| `DataField` | `string` | `read / write` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `private` | `function GetDataSource(): TDataSource;` | *(L46)* |
| `private` | `procedure SetDataSource(AValue: TDataSource);` | *(L47)* |
| `private` | `procedure SetDataField(const AValue: string);` | *(L48)* |
| `protected` | `procedure HandleCommand(ANotifyCode: UInt32; ACmdId: UInt32; ALParam: Int64); override;` | *(L50)* |
| `protected` | `procedure DoExit(); override;` | *(L51)* |
| `protected` | `procedure SyncFromField();` | *(L52)* |
| `protected` | `procedure SyncToField();` | *(L53)* |
| `public` | `constructor Create(AOwner: TComponent); override;` | *(L55)* |
| `public` | `procedure Destroy(); override;` | *(L56)* |
| `public` | `function Field(): TField;` | *(L57)* |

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

#### class `TDBComboLink` *(line 62)*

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

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `protected` | `procedure ActiveChanged(); override;` | *(L66)* |
| `protected` | `procedure DataSetChanged(); override;` | *(L67)* |
| `protected` | `procedure RecordChanged(AFieldIndex: Int32); override;` | *(L68)* |
| `protected` | `procedure UpdateData(); override;` | *(L69)* |
| `public` | `constructor Create(AControl: TDBComboBox);` | *(L71)* |
| `public` | `procedure Destroy(); override;` | *(L72)* |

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

#### class `TDBComboBox` *(line 75)*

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

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `DataSource` | `TDataSource` | `read / write` |  |
| `DataField` | `string` | `read / write` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `private` | `function GetDataSource(): TDataSource;` | *(L80)* |
| `private` | `procedure SetDataSource(AValue: TDataSource);` | *(L81)* |
| `private` | `procedure SetDataField(const AValue: string);` | *(L82)* |
| `protected` | `procedure HandleCommand(ANotifyCode: UInt32; ACmdId: UInt32; ALParam: Int64); override;` | *(L84)* |
| `protected` | `procedure DoExit(); override;` | *(L85)* |
| `protected` | `procedure SyncFromField();` | *(L86)* |
| `protected` | `procedure SyncToField();` | *(L87)* |
| `public` | `constructor Create(AOwner: TComponent); override;` | *(L89)* |
| `public` | `procedure Destroy(); override;` | *(L90)* |
| `public` | `function Field(): TField;` | *(L91)* |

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

#### record `TDBGridColumn` *(line 96)*

```pascal
  TDBGridColumn = record
    public FieldName: string;
    public Title: string;
    public Width: Int32;
  end;
```

#### class `TDBGridLink` *(line 102)*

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

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `protected` | `procedure ActiveChanged(); override;` | *(L106)* |
| `protected` | `procedure DataSetChanged(); override;` | *(L107)* |
| `protected` | `procedure RecordChanged(AFieldIndex: Int32); override;` | *(L108)* |
| `public` | `constructor Create(AGrid: TDBGrid);` | *(L110)* |
| `public` | `procedure Destroy(); override;` | *(L111)* |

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

#### class `TDBGrid` *(line 114)*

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

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `DataSource` | `TDataSource` | `read / write` |  |
| `ReadOnly` | `Boolean` | `read / write` |  |
| `AutoColumns` | `Boolean` | `read / write` |  |
| `AllowHeaderSort` | `Boolean` | `read / write` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `private` | `function GetDataSource(): TDataSource;` | *(L126)* |
| `private` | `procedure SetDataSource(AValue: TDataSource);` | *(L127)* |
| `private` | `procedure SetReadOnly(AValue: Boolean);` | *(L128)* |
| `private` | `procedure SyncColumnsFromDataSet();` | *(L129)* |
| `private` | `procedure SyncDatasetCursorToRow();` | *(L130)* |
| `protected` | `function CanEditCell(ACol: Int32; ARow: Int32): Boolean; override;` | *(L132)* |
| `protected` | `procedure CommitEdit(ACol: Int32; ARow: Int32; const ANewValue: string); override;` | *(L133)* |
| `protected` | `procedure DoMouseDown(AButton: TMouseButton; AX: Int32; AY: Int32); override;` | *(L134)* |
| `protected` | `procedure HandleKeyDown(AVKey: UInt16); override;` | *(L135)* |
| `public` | `constructor Create(AOwner: TComponent); override;` | *(L137)* |
| `public` | `procedure Destroy(); override;` | *(L138)* |
| `public` | `procedure ClearColumns();` | *(L139)* |
| `public` | `function AddColumn(const AFieldName: string; const ATitle: string = <default>; AWidth: Int32 = <default>): Int32;` | *(L140)* |
| `public` | `procedure RefreshData();` | *(L142)* |
| `public` | `procedure SyncRowFromDataset();` | *(L143)* |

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

#### class `TDBNavLink` *(line 165)*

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

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `protected` | `procedure ActiveChanged(); override;` | *(L169)* |
| `protected` | `procedure DataSetChanged(); override;` | *(L170)* |
| `protected` | `procedure EditingChanged(); override;` | *(L171)* |
| `protected` | `procedure RecordChanged(AFieldIndex: Int32); override;` | *(L172)* |
| `public` | `constructor Create(ANav: TDBNavigator);` | *(L174)* |
| `public` | `procedure Destroy(); override;` | *(L175)* |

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

#### class `TDBNavigator` *(line 178)*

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

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `DataSource` | `TDataSource` | `read / write` |  |
| `VisibleButtons` | `TDBNavButtons` | `read / write` |  |
| `OnNavClick` | `TDBNavClickEvent` | `read / write` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `private` | `function GetDataSource(): TDataSource;` | *(L185)* |
| `private` | `procedure SetDataSource(AValue: TDataSource);` | *(L186)* |
| `private` | `procedure SetVisibleButtons(AValue: TDBNavButtons);` | *(L187)* |
| `private` | `procedure HandleBtnClick(Sender: TObject);` | *(L188)* |
| `protected` | `procedure DoResize(); override;` | *(L190)* |
| `public` | `constructor Create(AOwner: TComponent); override;` | *(L192)* |
| `public` | `procedure Destroy(); override;` | *(L193)* |
| `public` | `procedure Realign(); override;` | *(L194)* |
| `public` | `procedure UpdateButtons();` | *(L195)* |
| `public` | `procedure BtnClick(AButton: TDBNavButtonKind);` | *(L196)* |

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

- **Archive / Object**: `libdb.a` | **Target**: `windows-x86_64` | **Types**: 0 | **Consts**: 0 | **Vars**: 0 | **Routines**: 1 | **Source**: `db.pas`
- **Uses**: `db.core,db.mem,db.sqlite,db.controls`

> libdb - Standalone Data Layer & Data-Aware Controls Library for Blaise Win64 SDK

### Hàm & Thủ tục (`routines`)
| Khai báo | Mẫu gọi nhanh | Mô tả |
|---|---|---|
| `function DbVersion(): string;` | `Res := DbVersion();` | *(L14)* |

