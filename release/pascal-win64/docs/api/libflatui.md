# Tài liệu Tham chiếu API SDK Pascal Windows x64

> Tạo tự động bởi `libinfo 1.2.0` trực tiếp từ metadata `.blaise.iface` (không cần mã nguồn `.pas`).

- **Tổng số Archive**: 1 | **Tổng số Unit**: 2

## Mục lục nhanh
| Archive | Unit | Types | Consts | Vars | Routines |
|---|---|---:|---:|---:|---:|
| `libflatui.a` | [flat.controls](#unit-flat-controls) | 9 | 0 | 0 | 0 |
| `libflatui.a` | [flat.nav](#unit-flat-nav) | 4 | 0 | 0 | 0 |

---

## Unit `flat.controls`

- **Archive / Object**: `libflatui.a` | **Target**: `windows-x86_64` | **Types**: 9 | **Consts**: 0 | **Vars**: 0 | **Routines**: 0
- **Uses**: `SysUtils,Math,gui.win32,gui.classes,gui.graphics,gui.controls,gui.stdctrls,gui.extctrls,gui.d2d,ui.theme`

### Cây kế thừa Class
```text
TWinControl
  `-- TFlatButton
TWinControl
  `-- TFlatSwitch
TPanel
  `-- TFlatCard
TWinControl
  `-- TFlatBadge
TWinControl
  `-- TFlatProgressBar
TD2DPaintBox
  `-- TFlatRingProgress
TEdit
  `-- TFlatInnerEdit
TWinControl
  `-- TFlatSearchBox
```

### Kiểu dữ liệu cơ bản (`type`: Alias, Enum, Set, Procedural)
```pascal
type
  TFlatVariant = (fvPrimary, fvSecondary, fvOutline, fvGhost, fvSuccess, fvWarning, fvDanger);
```

#### class `TFlatButton`

- **Kế thừa**: `TWinControl`

```pascal
  TFlatButton = class(TWinControl)
    private FVariant: TFlatVariant;
    private FRadius: Int32;
    private FHover: Boolean;
    private FPressed: Boolean;
    private procedure SetVariant(AValue: TFlatVariant);
    private procedure SetRadius(AValue: Int32);
    protected procedure DoPaint(); override;
    protected procedure DoMouseMove(AX: Int32; AY: Int32); override;
    protected procedure DoMouseDown(AButton: TMouseButton; AX: Int32; AY: Int32); override;
    protected procedure DoMouseUp(AButton: TMouseButton; AX: Int32; AY: Int32); override;
    protected procedure DoMouseLeave(); override;
    protected procedure SetCaption(const AValue: string); override;
    public constructor Create(AOwner: TComponent); override;
    public procedure Destroy(); override;
    public property Variant: TFlatVariant read FVariant write SetVariant;
    public property Radius: Int32 read FRadius write SetRadius;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `Variant` | `TFlatVariant` | `read / write` |
| `Radius` | `Int32` | `read / write` |

| Phạm vi | Phương thức |
|---|---|
| `private` | `procedure SetVariant(AValue: TFlatVariant);` |
| `private` | `procedure SetRadius(AValue: Int32);` |
| `protected` | `procedure DoPaint(); override;` |
| `protected` | `procedure DoMouseMove(AX: Int32; AY: Int32); override;` |
| `protected` | `procedure DoMouseDown(AButton: TMouseButton; AX: Int32; AY: Int32); override;` |
| `protected` | `procedure DoMouseUp(AButton: TMouseButton; AX: Int32; AY: Int32); override;` |
| `protected` | `procedure DoMouseLeave(); override;` |
| `protected` | `procedure SetCaption(const AValue: string); override;` |
| `public` | `constructor Create(AOwner: TComponent); override;` |
| `public` | `procedure Destroy(); override;` |

**Mẫu sử dụng (`TFlatButton`):**
```pascal
uses flat.controls;
var
  Obj: TFlatButton;
begin
  Obj := TFlatButton.Create(AAOwner);
  try
    { Obj.Variant: TFlatVariant }
  finally
    Obj.Free();
  end;
end.
```

#### class `TFlatSwitch`

- **Kế thừa**: `TWinControl`

```pascal
  TFlatSwitch = class(TWinControl)
    private FChecked: Boolean;
    private FHover: Boolean;
    private FOnChange: TNotifyEvent;
    private procedure SetChecked(AValue: Boolean);
    protected procedure DoPaint(); override;
    protected procedure DoMouseMove(AX: Int32; AY: Int32); override;
    protected procedure DoMouseUp(AButton: TMouseButton; AX: Int32; AY: Int32); override;
    protected procedure DoMouseLeave(); override;
    protected procedure SetCaption(const AValue: string); override;
    public constructor Create(AOwner: TComponent); override;
    public procedure Destroy(); override;
    public procedure Toggle();
    public property Checked: Boolean read FChecked write SetChecked;
    public property OnChange: TNotifyEvent read FOnChange write FOnChange;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `Checked` | `Boolean` | `read / write` |
| `OnChange` | `TNotifyEvent` | `read / write` |

| Phạm vi | Phương thức |
|---|---|
| `private` | `procedure SetChecked(AValue: Boolean);` |
| `protected` | `procedure DoPaint(); override;` |
| `protected` | `procedure DoMouseMove(AX: Int32; AY: Int32); override;` |
| `protected` | `procedure DoMouseUp(AButton: TMouseButton; AX: Int32; AY: Int32); override;` |
| `protected` | `procedure DoMouseLeave(); override;` |
| `protected` | `procedure SetCaption(const AValue: string); override;` |
| `public` | `constructor Create(AOwner: TComponent); override;` |
| `public` | `procedure Destroy(); override;` |
| `public` | `procedure Toggle();` |

**Mẫu sử dụng (`TFlatSwitch`):**
```pascal
uses flat.controls;
var
  Obj: TFlatSwitch;
begin
  Obj := TFlatSwitch.Create(AAOwner);
  try
    Obj.Checked := True;
    Obj.Toggle();
  finally
    Obj.Free();
  end;
end.
```

#### class `TFlatCard`

- **Kế thừa**: `TPanel`

```pascal
  TFlatCard = class(TPanel)
    private FTitle: string;
    private FSubtitle: string;
    private FRadius: Int32;
    private FAccentColor: TColor;
    private FShowAccentBar: Boolean;
    private FPadding: Int32;
    private procedure SetTitle(const AValue: string);
    private procedure SetSubtitle(const AValue: string);
    private procedure SetRadius(AValue: Int32);
    private procedure SetAccentColor(AValue: TColor);
    private procedure SetShowAccentBar(AValue: Boolean);
    protected procedure DoPaint(); override;
    public constructor Create(AOwner: TComponent); override;
    public procedure Destroy(); override;
    public property Title: string read FTitle write SetTitle;
    public property Subtitle: string read FSubtitle write SetSubtitle;
    public property Radius: Int32 read FRadius write SetRadius;
    public property AccentColor: TColor read FAccentColor write SetAccentColor;
    public property ShowAccentBar: Boolean read FShowAccentBar write SetShowAccentBar;
    public property Padding: Int32 read FPadding write FPadding;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `Title` | `string` | `read / write` |
| `Subtitle` | `string` | `read / write` |
| `Radius` | `Int32` | `read / write` |
| `AccentColor` | `TColor` | `read / write` |
| `ShowAccentBar` | `Boolean` | `read / write` |
| `Padding` | `Int32` | `read / write` |

| Phạm vi | Phương thức |
|---|---|
| `private` | `procedure SetTitle(const AValue: string);` |
| `private` | `procedure SetSubtitle(const AValue: string);` |
| `private` | `procedure SetRadius(AValue: Int32);` |
| `private` | `procedure SetAccentColor(AValue: TColor);` |
| `private` | `procedure SetShowAccentBar(AValue: Boolean);` |
| `protected` | `procedure DoPaint(); override;` |
| `public` | `constructor Create(AOwner: TComponent); override;` |
| `public` | `procedure Destroy(); override;` |

**Mẫu sử dụng (`TFlatCard`):**
```pascal
uses flat.controls;
var
  Obj: TFlatCard;
begin
  Obj := TFlatCard.Create(AAOwner);
  try
    Obj.Title := '...';
  finally
    Obj.Free();
  end;
end.
```

#### class `TFlatBadge`

- **Kế thừa**: `TWinControl`

```pascal
  TFlatBadge = class(TWinControl)
    private FVariant: TFlatVariant;
    private FRadius: Int32;
    private procedure SetVariant(AValue: TFlatVariant);
    private procedure SetRadius(AValue: Int32);
    protected procedure DoPaint(); override;
    protected procedure SetCaption(const AValue: string); override;
    public constructor Create(AOwner: TComponent); override;
    public procedure Destroy(); override;
    public property Variant: TFlatVariant read FVariant write SetVariant;
    public property Radius: Int32 read FRadius write SetRadius;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `Variant` | `TFlatVariant` | `read / write` |
| `Radius` | `Int32` | `read / write` |

| Phạm vi | Phương thức |
|---|---|
| `private` | `procedure SetVariant(AValue: TFlatVariant);` |
| `private` | `procedure SetRadius(AValue: Int32);` |
| `protected` | `procedure DoPaint(); override;` |
| `protected` | `procedure SetCaption(const AValue: string); override;` |
| `public` | `constructor Create(AOwner: TComponent); override;` |
| `public` | `procedure Destroy(); override;` |

**Mẫu sử dụng (`TFlatBadge`):**
```pascal
uses flat.controls;
var
  Obj: TFlatBadge;
begin
  Obj := TFlatBadge.Create(AAOwner);
  try
    { Obj.Variant: TFlatVariant }
  finally
    Obj.Free();
  end;
end.
```

#### class `TFlatProgressBar`

- **Kế thừa**: `TWinControl`

```pascal
  TFlatProgressBar = class(TWinControl)
    private FMin: Int32;
    private FMax: Int32;
    private FPosition: Int32;
    private FVariant: TFlatVariant;
    private FRadius: Int32;
    private FShowPercent: Boolean;
    private procedure SetMin(AValue: Int32);
    private procedure SetMax(AValue: Int32);
    private procedure SetPosition(AValue: Int32);
    private procedure SetVariant(AValue: TFlatVariant);
    private procedure SetShowPercent(AValue: Boolean);
    protected procedure DoPaint(); override;
    public constructor Create(AOwner: TComponent); override;
    public procedure Destroy(); override;
    public property Min: Int32 read FMin write SetMin;
    public property Max: Int32 read FMax write SetMax;
    public property Position: Int32 read FPosition write SetPosition;
    public property Variant: TFlatVariant read FVariant write SetVariant;
    public property Radius: Int32 read FRadius write FRadius;
    public property ShowPercent: Boolean read FShowPercent write SetShowPercent;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `Min` | `Int32` | `read / write` |
| `Max` | `Int32` | `read / write` |
| `Position` | `Int32` | `read / write` |
| `Variant` | `TFlatVariant` | `read / write` |
| `Radius` | `Int32` | `read / write` |
| `ShowPercent` | `Boolean` | `read / write` |

| Phạm vi | Phương thức |
|---|---|
| `private` | `procedure SetMin(AValue: Int32);` |
| `private` | `procedure SetMax(AValue: Int32);` |
| `private` | `procedure SetPosition(AValue: Int32);` |
| `private` | `procedure SetVariant(AValue: TFlatVariant);` |
| `private` | `procedure SetShowPercent(AValue: Boolean);` |
| `protected` | `procedure DoPaint(); override;` |
| `public` | `constructor Create(AOwner: TComponent); override;` |
| `public` | `procedure Destroy(); override;` |

**Mẫu sử dụng (`TFlatProgressBar`):**
```pascal
uses flat.controls;
var
  Obj: TFlatProgressBar;
begin
  Obj := TFlatProgressBar.Create(AAOwner);
  try
    Obj.Min := 0;
  finally
    Obj.Free();
  end;
end.
```

#### class `TFlatRingProgress`

- **Kế thừa**: `TD2DPaintBox`

```pascal
  TFlatRingProgress = class(TD2DPaintBox)
    private FPosition: Float32;
    private FMax: Float32;
    private FThickness: Float32;
    private FAccentColor: TColor;
    private FSubLabel: string;
    private procedure SetPosition(AValue: Float32);
    private procedure SetMax(AValue: Float32);
    private procedure SetThickness(AValue: Float32);
    private procedure SetAccentColor(AValue: TColor);
    private procedure SetSubLabel(const AValue: string);
    protected procedure DoPaint(); override;
    public constructor Create(AOwner: TComponent); override;
    public procedure Destroy(); override;
    public property Position: Float32 read FPosition write SetPosition;
    public property Max: Float32 read FMax write SetMax;
    public property Thickness: Float32 read FThickness write SetThickness;
    public property AccentColor: TColor read FAccentColor write SetAccentColor;
    public property SubLabel: string read FSubLabel write SetSubLabel;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `Position` | `Float32` | `read / write` |
| `Max` | `Float32` | `read / write` |
| `Thickness` | `Float32` | `read / write` |
| `AccentColor` | `TColor` | `read / write` |
| `SubLabel` | `string` | `read / write` |

| Phạm vi | Phương thức |
|---|---|
| `private` | `procedure SetPosition(AValue: Float32);` |
| `private` | `procedure SetMax(AValue: Float32);` |
| `private` | `procedure SetThickness(AValue: Float32);` |
| `private` | `procedure SetAccentColor(AValue: TColor);` |
| `private` | `procedure SetSubLabel(const AValue: string);` |
| `protected` | `procedure DoPaint(); override;` |
| `public` | `constructor Create(AOwner: TComponent); override;` |
| `public` | `procedure Destroy(); override;` |

**Mẫu sử dụng (`TFlatRingProgress`):**
```pascal
uses flat.controls;
var
  Obj: TFlatRingProgress;
begin
  Obj := TFlatRingProgress.Create(AAOwner);
  try
    { Obj.Position: Float32 }
  finally
    Obj.Free();
  end;
end.
```

#### class `TFlatInnerEdit`

- **Kế thừa**: `TEdit`

```pascal
  TFlatInnerEdit = class(TEdit)
    private FOwnerBox: TFlatSearchBox;
    protected procedure GetWindowParams(var AClassName: string; var AExStyle: UInt32; var AStyle: UInt32; var AParentHwnd: Pointer); override;
    protected procedure HandleCommand(ANotifyCode: UInt32; ACmdId: UInt32; ALParam: Int64); override;
    protected procedure HandleKeyDown(AVKey: UInt16); override;
    public constructor CreateWithOwner(AOwner: TComponent; ABox: TFlatSearchBox);
  end;
```

| Phạm vi | Phương thức |
|---|---|
| `protected` | `procedure GetWindowParams(var AClassName: string; var AExStyle: UInt32; var AStyle: UInt32; var AParentHwnd: Pointer); override;` |
| `protected` | `procedure HandleCommand(ANotifyCode: UInt32; ACmdId: UInt32; ALParam: Int64); override;` |
| `protected` | `procedure HandleKeyDown(AVKey: UInt16); override;` |
| `public` | `constructor CreateWithOwner(AOwner: TComponent; ABox: TFlatSearchBox);` |

**Mẫu sử dụng (`TFlatInnerEdit`):**
```pascal
uses flat.controls;
var
  Obj: TFlatInnerEdit;
begin
  Obj := TFlatInnerEdit.Create();
  try
  finally
    Obj.Free();
  end;
end.
```

#### class `TFlatSearchBox`

- **Kế thừa**: `TWinControl`

```pascal
  TFlatSearchBox = class(TWinControl)
    private FEdit: TFlatInnerEdit;
    private FPlaceholder: string;
    private FOnChange: TNotifyEvent;
    private FOnSearch: TNotifyEvent;
    private function GetSearchText(): string;
    private procedure SetSearchText(const AValue: string);
    private procedure SetPlaceholder(const AValue: string);
    protected procedure DoPaint(); override;
    protected procedure DoMouseUp(AButton: TMouseButton; AX: Int32; AY: Int32); override;
    protected procedure FireChange();
    protected procedure FireSearch();
    public constructor Create(AOwner: TComponent); override;
    public procedure Destroy(); override;
    public procedure Realign(); override;
    public procedure Clear();
    public property Text: string read GetSearchText write SetSearchText;
    public property Placeholder: string read FPlaceholder write SetPlaceholder;
    public property EditControl: TFlatInnerEdit read FEdit;
    public property OnChange: TNotifyEvent read FOnChange write FOnChange;
    public property OnSearch: TNotifyEvent read FOnSearch write FOnSearch;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `Text` | `string` | `read / write` |
| `Placeholder` | `string` | `read / write` |
| `EditControl` | `TFlatInnerEdit` | `read` |
| `OnChange` | `TNotifyEvent` | `read / write` |
| `OnSearch` | `TNotifyEvent` | `read / write` |

| Phạm vi | Phương thức |
|---|---|
| `private` | `function GetSearchText(): string;` |
| `private` | `procedure SetSearchText(const AValue: string);` |
| `private` | `procedure SetPlaceholder(const AValue: string);` |
| `protected` | `procedure DoPaint(); override;` |
| `protected` | `procedure DoMouseUp(AButton: TMouseButton; AX: Int32; AY: Int32); override;` |
| `protected` | `procedure FireChange();` |
| `protected` | `procedure FireSearch();` |
| `public` | `constructor Create(AOwner: TComponent); override;` |
| `public` | `procedure Destroy(); override;` |
| `public` | `procedure Realign(); override;` |
| `public` | `procedure Clear();` |

**Mẫu sử dụng (`TFlatSearchBox`):**
```pascal
uses flat.controls;
var
  Obj: TFlatSearchBox;
begin
  Obj := TFlatSearchBox.Create(AAOwner);
  try
    Obj.Text := '...';
    Obj.Realign();
  finally
    Obj.Free();
  end;
end.
```

---

## Unit `flat.nav`

- **Archive / Object**: `libflatui.a` | **Target**: `windows-x86_64` | **Types**: 4 | **Consts**: 0 | **Vars**: 0 | **Routines**: 0
- **Uses**: `SysUtils,gui.win32,gui.classes,gui.graphics,gui.controls,ui.theme,flat.controls`

### Cây kế thừa Class
```text
TWinControl
  `-- TFlatNavBar
TWinControl
  `-- TFlatTabBar
TWinControl
  `-- TFlatToast
```

### Kiểu dữ liệu cơ bản (`type`: Alias, Enum, Set, Procedural)
```pascal
type
  TFlatNavSelectEvent = procedure(Sender: TObject; AIndex: Int32; const ATitle: string) of object;
```

#### class `TFlatNavBar`

- **Kế thừa**: `TWinControl`

```pascal
  TFlatNavBar = class(TWinControl)
    private FHeaderTitle: string;
    private FItems: array of string;
    private FSelectedIndex: Int32;
    private FHoverIndex: Int32;
    private FItemHeight: Int32;
    private FOnSelect: TFlatNavSelectEvent;
    private procedure SetHeaderTitle(const AValue: string);
    private procedure SetSelectedIndex(AValue: Int32);
    private procedure SetItemHeight(AValue: Int32);
    private function HitItemIndex(AY: Int32): Int32;
    protected procedure DoPaint(); override;
    protected procedure DoMouseMove(AX: Int32; AY: Int32); override;
    protected procedure DoMouseUp(AButton: TMouseButton; AX: Int32; AY: Int32); override;
    protected procedure DoMouseLeave(); override;
    public constructor Create(AOwner: TComponent); override;
    public procedure Destroy(); override;
    public function AddItem(const ATitle: string): Int32;
    public procedure Clear();
    public function ItemCount(): Int32;
    public function GetItem(AIndex: Int32): string;
    public property HeaderTitle: string read FHeaderTitle write SetHeaderTitle;
    public property SelectedIndex: Int32 read FSelectedIndex write SetSelectedIndex;
    public property ItemHeight: Int32 read FItemHeight write SetItemHeight;
    public property OnSelect: TFlatNavSelectEvent read FOnSelect write FOnSelect;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `HeaderTitle` | `string` | `read / write` |
| `SelectedIndex` | `Int32` | `read / write` |
| `ItemHeight` | `Int32` | `read / write` |
| `OnSelect` | `TFlatNavSelectEvent` | `read / write` |

| Phạm vi | Phương thức |
|---|---|
| `private` | `procedure SetHeaderTitle(const AValue: string);` |
| `private` | `procedure SetSelectedIndex(AValue: Int32);` |
| `private` | `procedure SetItemHeight(AValue: Int32);` |
| `private` | `function HitItemIndex(AY: Int32): Int32;` |
| `protected` | `procedure DoPaint(); override;` |
| `protected` | `procedure DoMouseMove(AX: Int32; AY: Int32); override;` |
| `protected` | `procedure DoMouseUp(AButton: TMouseButton; AX: Int32; AY: Int32); override;` |
| `protected` | `procedure DoMouseLeave(); override;` |
| `public` | `constructor Create(AOwner: TComponent); override;` |
| `public` | `procedure Destroy(); override;` |
| `public` | `function AddItem(const ATitle: string): Int32;` |
| `public` | `procedure Clear();` |
| `public` | `function ItemCount(): Int32;` |
| `public` | `function GetItem(AIndex: Int32): string;` |

**Mẫu sử dụng (`TFlatNavBar`):**
```pascal
uses flat.nav;
var
  Obj: TFlatNavBar;
begin
  Obj := TFlatNavBar.Create(AAOwner);
  try
    Obj.HeaderTitle := '...';
    Res := Obj.AddItem('...');
  finally
    Obj.Free();
  end;
end.
```

#### class `TFlatTabBar`

- **Kế thừa**: `TWinControl`

```pascal
  TFlatTabBar = class(TWinControl)
    private FTabs: array of string;
    private FSelectedIndex: Int32;
    private FHoverIndex: Int32;
    private FTabWidth: Int32;
    private FOnSelect: TFlatNavSelectEvent;
    private procedure SetSelectedIndex(AValue: Int32);
    private procedure SetTabWidth(AValue: Int32);
    private function HitTabIndex(AX: Int32): Int32;
    protected procedure DoPaint(); override;
    protected procedure DoMouseMove(AX: Int32; AY: Int32); override;
    protected procedure DoMouseUp(AButton: TMouseButton; AX: Int32; AY: Int32); override;
    protected procedure DoMouseLeave(); override;
    public constructor Create(AOwner: TComponent); override;
    public procedure Destroy(); override;
    public function AddTab(const ATitle: string): Int32;
    public procedure Clear();
    public function TabCount(): Int32;
    public property SelectedIndex: Int32 read FSelectedIndex write SetSelectedIndex;
    public property TabWidth: Int32 read FTabWidth write SetTabWidth;
    public property OnSelect: TFlatNavSelectEvent read FOnSelect write FOnSelect;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `SelectedIndex` | `Int32` | `read / write` |
| `TabWidth` | `Int32` | `read / write` |
| `OnSelect` | `TFlatNavSelectEvent` | `read / write` |

| Phạm vi | Phương thức |
|---|---|
| `private` | `procedure SetSelectedIndex(AValue: Int32);` |
| `private` | `procedure SetTabWidth(AValue: Int32);` |
| `private` | `function HitTabIndex(AX: Int32): Int32;` |
| `protected` | `procedure DoPaint(); override;` |
| `protected` | `procedure DoMouseMove(AX: Int32; AY: Int32); override;` |
| `protected` | `procedure DoMouseUp(AButton: TMouseButton; AX: Int32; AY: Int32); override;` |
| `protected` | `procedure DoMouseLeave(); override;` |
| `public` | `constructor Create(AOwner: TComponent); override;` |
| `public` | `procedure Destroy(); override;` |
| `public` | `function AddTab(const ATitle: string): Int32;` |
| `public` | `procedure Clear();` |
| `public` | `function TabCount(): Int32;` |

**Mẫu sử dụng (`TFlatTabBar`):**
```pascal
uses flat.nav;
var
  Obj: TFlatTabBar;
begin
  Obj := TFlatTabBar.Create(AAOwner);
  try
    Obj.SelectedIndex := 0;
    Res := Obj.AddTab('...');
  finally
    Obj.Free();
  end;
end.
```

#### class `TFlatToast`

- **Kế thừa**: `TWinControl`

```pascal
  TFlatToast = class(TWinControl)
    private FMessage: string;
    private FVariant: TFlatVariant;
    private FTimerId: UInt64;
    private procedure StopAutoHideTimer();
    protected procedure DoPaint(); override;
    protected procedure DoMouseUp(AButton: TMouseButton; AX: Int32; AY: Int32); override;
    public constructor Create(AOwner: TComponent); override;
    public procedure Destroy(); override;
    public procedure ShowToast(const AMsg: string; AVariant: TFlatVariant = <default>; ADurationMs: Int32 = <default>);
    public procedure HideToast();
    public property MessageText: string read FMessage;
    public property Variant: TFlatVariant read FVariant write FVariant;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `MessageText` | `string` | `read` |
| `Variant` | `TFlatVariant` | `read / write` |

| Phạm vi | Phương thức |
|---|---|
| `private` | `procedure StopAutoHideTimer();` |
| `protected` | `procedure DoPaint(); override;` |
| `protected` | `procedure DoMouseUp(AButton: TMouseButton; AX: Int32; AY: Int32); override;` |
| `public` | `constructor Create(AOwner: TComponent); override;` |
| `public` | `procedure Destroy(); override;` |
| `public` | `procedure ShowToast(const AMsg: string; AVariant: TFlatVariant = <default>; ADurationMs: Int32 = <default>);` |
| `public` | `procedure HideToast();` |

**Mẫu sử dụng (`TFlatToast`):**
```pascal
uses flat.nav;
var
  Obj: TFlatToast;
begin
  Obj := TFlatToast.Create(AAOwner);
  try
    { Obj.Variant: TFlatVariant }
    Obj.ShowToast('...', AAVariant, 0);
  finally
    Obj.Free();
  end;
end.
```

