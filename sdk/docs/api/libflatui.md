# Tài liệu Tham chiếu API SDK Pascal Windows x64

> Tạo tự động bởi `libinfo 1.2.0` trực tiếp từ metadata `.blaise.iface` (không cần mã nguồn `.pas`).

- **Tổng số Archive**: 1 | **Tổng số Unit**: 3

## Mục lục nhanh
| Archive | Unit | Types | Consts | Vars | Routines |
|---|---|---:|---:|---:|---:|
| `libflatui.a` | [flat.controls](#unit-flat-controls) | 13 | 0 | 0 | 2 |
| `libflatui.a` | [flat.nav](#unit-flat-nav) | 6 | 0 | 0 | 0 |
| `libflatui.a` | [flat.ribbon](#unit-flat-ribbon) | 9 | 0 | 0 | 0 |

---

## Unit `flat.controls`

- **Archive / Object**: `libflatui.a` | **Target**: `windows-x86_64` | **Types**: 13 | **Consts**: 0 | **Vars**: 0 | **Routines**: 2
- **Uses**: `SysUtils,Math,gui.win32,gui.classes,gui.graphics,gui.controls,gui.stdctrls,gui.extctrls,gui.d2d,ui.theme`

### Cây kế thừa Class
```text
TD2DPaintBox
  `-- TFlatButton
TD2DPaintBox
  `-- TFlatSwitch
TPanel
  `-- TFlatCard
TD2DPaintBox
  `-- TFlatBadge
TD2DPaintBox
  `-- TFlatProgressBar
TD2DPaintBox
  `-- TFlatRingProgress
TEdit
  `-- TFlatInnerEdit
TD2DPaintBox
  `-- TFlatSearchBox
TD2DPaintBox
  `-- TFlatSlider
TD2DPaintBox
  `-- TFlatExpanderHeader
TPanel
  `-- TFlatExpander
```

### Kiểu dữ liệu cơ bản (`type`: Alias, Enum, Set, Procedural)
```pascal
type
  TFlatIcon = (fiNone, fiSave, fiOpen, fiNew, fiCut, fiCopy, fiPaste, fiUndo, fiRedo, fiBold, fiItalic, fiUnderline, fiAlignLeft, fiAlignCenter, fiAlignRight, fiChart, fiTable, fiSettings, fiTheme, fiExport, fiSearch, fiPlay, fiStop, fiCheck, fiClose, fiPlus, fiFolder, fiHome, fiInfo, fiWarning, fiLayout, fiDoc);
  TFlatVariant = (fvPrimary, fvSecondary, fvOutline, fvGhost, fvSubtle, fvSuccess, fvWarning, fvDanger);
```

#### class `TFlatButton`

- **Kế thừa**: `TD2DPaintBox`

```pascal
  TFlatButton = class(TD2DPaintBox)
    private FVariant: TFlatVariant;
    private FIcon: TFlatIcon;
    private FRadius: Int32;
    private FHover: Boolean;
    private FPressed: Boolean;
    private procedure SetVariant(AValue: TFlatVariant);
    private procedure SetIcon(AValue: TFlatIcon);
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
    public property Icon: TFlatIcon read FIcon write SetIcon;
    public property Radius: Int32 read FRadius write SetRadius;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `Variant` | `TFlatVariant` | `read / write` |
| `Icon` | `TFlatIcon` | `read / write` |
| `Radius` | `Int32` | `read / write` |

| Phạm vi | Phương thức |
|---|---|
| `private` | `procedure SetVariant(AValue: TFlatVariant);` |
| `private` | `procedure SetIcon(AValue: TFlatIcon);` |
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

- **Kế thừa**: `TD2DPaintBox`

```pascal
  TFlatSwitch = class(TD2DPaintBox)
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
    private FCardD2D: TD2DCanvas;
    private FTitle: string;
    private FSubtitle: string;
    private FRadius: Int32;
    private FAccentColor: TColor;
    private FShowAccentBar: Boolean;
    private FShowShadow: Boolean;
    private FPadding: Int32;
    private procedure SetTitle(const AValue: string);
    private procedure SetSubtitle(const AValue: string);
    private procedure SetRadius(AValue: Int32);
    private procedure SetAccentColor(AValue: TColor);
    private procedure SetShowAccentBar(AValue: Boolean);
    private procedure SetShowShadow(AValue: Boolean);
    protected procedure DoPaint(); override;
    protected procedure DoResize(); override;
    protected procedure HandleDestroy(); override;
    public constructor Create(AOwner: TComponent); override;
    public procedure Destroy(); override;
    public property Title: string read FTitle write SetTitle;
    public property Subtitle: string read FSubtitle write SetSubtitle;
    public property Radius: Int32 read FRadius write SetRadius;
    public property AccentColor: TColor read FAccentColor write SetAccentColor;
    public property ShowAccentBar: Boolean read FShowAccentBar write SetShowAccentBar;
    public property ShowShadow: Boolean read FShowShadow write SetShowShadow;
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
| `ShowShadow` | `Boolean` | `read / write` |
| `Padding` | `Int32` | `read / write` |

| Phạm vi | Phương thức |
|---|---|
| `private` | `procedure SetTitle(const AValue: string);` |
| `private` | `procedure SetSubtitle(const AValue: string);` |
| `private` | `procedure SetRadius(AValue: Int32);` |
| `private` | `procedure SetAccentColor(AValue: TColor);` |
| `private` | `procedure SetShowAccentBar(AValue: Boolean);` |
| `private` | `procedure SetShowShadow(AValue: Boolean);` |
| `protected` | `procedure DoPaint(); override;` |
| `protected` | `procedure DoResize(); override;` |
| `protected` | `procedure HandleDestroy(); override;` |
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

- **Kế thừa**: `TD2DPaintBox`

```pascal
  TFlatBadge = class(TD2DPaintBox)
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

- **Kế thừa**: `TD2DPaintBox`

```pascal
  TFlatProgressBar = class(TD2DPaintBox)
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

- **Kế thừa**: `TD2DPaintBox`

```pascal
  TFlatSearchBox = class(TD2DPaintBox)
    private FEdit: TFlatInnerEdit;
    private FPlaceholder: string;
    private FHoverClear: Boolean;
    private FOnChange: TNotifyEvent;
    private FOnSearch: TNotifyEvent;
    private function GetSearchText(): string;
    private procedure SetSearchText(const AValue: string);
    private procedure SetPlaceholder(const AValue: string);
    protected procedure DoPaint(); override;
    protected procedure DoMouseMove(AX: Int32; AY: Int32); override;
    protected procedure DoMouseLeave(); override;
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
| `protected` | `procedure DoMouseMove(AX: Int32; AY: Int32); override;` |
| `protected` | `procedure DoMouseLeave(); override;` |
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

#### class `TFlatSlider`

- **Kế thừa**: `TD2DPaintBox`

```pascal
  TFlatSlider = class(TD2DPaintBox)
    private FMin: Int32;
    private FMax: Int32;
    private FPosition: Int32;
    private FHover: Boolean;
    private FDragging: Boolean;
    private FOnChange: TNotifyEvent;
    private procedure SetMin(AValue: Int32);
    private procedure SetMax(AValue: Int32);
    private procedure SetPosition(AValue: Int32);
    private procedure UpdateFromX(AX: Int32);
    protected procedure DoPaint(); override;
    protected procedure DoMouseMove(AX: Int32; AY: Int32); override;
    protected procedure DoMouseDown(AButton: TMouseButton; AX: Int32; AY: Int32); override;
    protected procedure DoMouseUp(AButton: TMouseButton; AX: Int32; AY: Int32); override;
    protected procedure DoMouseLeave(); override;
    public constructor Create(AOwner: TComponent); override;
    public procedure Destroy(); override;
    public property Min: Int32 read FMin write SetMin;
    public property Max: Int32 read FMax write SetMax;
    public property Position: Int32 read FPosition write SetPosition;
    public property OnChange: TNotifyEvent read FOnChange write FOnChange;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `Min` | `Int32` | `read / write` |
| `Max` | `Int32` | `read / write` |
| `Position` | `Int32` | `read / write` |
| `OnChange` | `TNotifyEvent` | `read / write` |

| Phạm vi | Phương thức |
|---|---|
| `private` | `procedure SetMin(AValue: Int32);` |
| `private` | `procedure SetMax(AValue: Int32);` |
| `private` | `procedure SetPosition(AValue: Int32);` |
| `private` | `procedure UpdateFromX(AX: Int32);` |
| `protected` | `procedure DoPaint(); override;` |
| `protected` | `procedure DoMouseMove(AX: Int32; AY: Int32); override;` |
| `protected` | `procedure DoMouseDown(AButton: TMouseButton; AX: Int32; AY: Int32); override;` |
| `protected` | `procedure DoMouseUp(AButton: TMouseButton; AX: Int32; AY: Int32); override;` |
| `protected` | `procedure DoMouseLeave(); override;` |
| `public` | `constructor Create(AOwner: TComponent); override;` |
| `public` | `procedure Destroy(); override;` |

**Mẫu sử dụng (`TFlatSlider`):**
```pascal
uses flat.controls;
var
  Obj: TFlatSlider;
begin
  Obj := TFlatSlider.Create(AAOwner);
  try
    Obj.Min := 0;
  finally
    Obj.Free();
  end;
end.
```

#### class `TFlatExpanderHeader`

- **Kế thừa**: `TD2DPaintBox`

```pascal
  TFlatExpanderHeader = class(TD2DPaintBox)
    private FOwnerExp: TFlatExpander;
    private FHover: Boolean;
    protected procedure DoPaint(); override;
    protected procedure DoMouseMove(AX: Int32; AY: Int32); override;
    protected procedure DoMouseLeave(); override;
    protected procedure DoMouseUp(AButton: TMouseButton; AX: Int32; AY: Int32); override;
    public constructor CreateWithOwner(AOwner: TComponent; AExp: TFlatExpander);
  end;
```

| Phạm vi | Phương thức |
|---|---|
| `protected` | `procedure DoPaint(); override;` |
| `protected` | `procedure DoMouseMove(AX: Int32; AY: Int32); override;` |
| `protected` | `procedure DoMouseLeave(); override;` |
| `protected` | `procedure DoMouseUp(AButton: TMouseButton; AX: Int32; AY: Int32); override;` |
| `public` | `constructor CreateWithOwner(AOwner: TComponent; AExp: TFlatExpander);` |

**Mẫu sử dụng (`TFlatExpanderHeader`):**
```pascal
uses flat.controls;
var
  Obj: TFlatExpanderHeader;
begin
  Obj := TFlatExpanderHeader.Create();
  try
  finally
    Obj.Free();
  end;
end.
```

#### class `TFlatExpander`

- **Kế thừa**: `TPanel`

```pascal
  TFlatExpander = class(TPanel)
    private FHeader: TFlatExpanderHeader;
    private FBody: TPanel;
    private FExpanded: Boolean;
    private FHeaderHeight: Int32;
    private FExpandedHeight: Int32;
    private FOnToggle: TNotifyEvent;
    private procedure SetExpanded(AValue: Boolean);
    private procedure SetHeaderHeight(AValue: Int32);
    private procedure SetExpandedHeight(AValue: Int32);
    protected procedure SetCaption(const AValue: string); override;
    public constructor Create(AOwner: TComponent); override;
    public procedure Destroy(); override;
    public procedure Toggle();
    public property Header: TFlatExpanderHeader read FHeader;
    public property Body: TPanel read FBody;
    public property Expanded: Boolean read FExpanded write SetExpanded;
    public property HeaderHeight: Int32 read FHeaderHeight write SetHeaderHeight;
    public property ExpandedHeight: Int32 read FExpandedHeight write SetExpandedHeight;
    public property OnToggle: TNotifyEvent read FOnToggle write FOnToggle;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `Header` | `TFlatExpanderHeader` | `read` |
| `Body` | `TPanel` | `read` |
| `Expanded` | `Boolean` | `read / write` |
| `HeaderHeight` | `Int32` | `read / write` |
| `ExpandedHeight` | `Int32` | `read / write` |
| `OnToggle` | `TNotifyEvent` | `read / write` |

| Phạm vi | Phương thức |
|---|---|
| `private` | `procedure SetExpanded(AValue: Boolean);` |
| `private` | `procedure SetHeaderHeight(AValue: Int32);` |
| `private` | `procedure SetExpandedHeight(AValue: Int32);` |
| `protected` | `procedure SetCaption(const AValue: string); override;` |
| `public` | `constructor Create(AOwner: TComponent); override;` |
| `public` | `procedure Destroy(); override;` |
| `public` | `procedure Toggle();` |

**Mẫu sử dụng (`TFlatExpander`):**
```pascal
uses flat.controls;
var
  Obj: TFlatExpander;
begin
  Obj := TFlatExpander.Create(AAOwner);
  try
    Obj.Expanded := True;
    Obj.Toggle();
  finally
    Obj.Free();
  end;
end.
```

### Hàm & Thủ tục (`routines`)
| Khai báo | Mẫu gọi nhanh |
|---|---|
| `procedure DrawFlatIcon(D: TD2DCanvas; AIcon: TFlatIcon; X: Float32; Y: Float32; Size: Float32; const AColor: TD2DColor);` | `DrawFlatIcon(AD, AAIcon, 1.0, 1.0, 1.0, AAColor);` |
| `function FlatVariantAccent(AVar: TFlatVariant; const AT: TUiTheme): TColor;` | `Res := FlatVariantAccent(AAVar, AAT);` |

---

## Unit `flat.nav`

- **Archive / Object**: `libflatui.a` | **Target**: `windows-x86_64` | **Types**: 6 | **Consts**: 0 | **Vars**: 0 | **Routines**: 0
- **Uses**: `SysUtils,gui.win32,gui.classes,gui.graphics,gui.controls,gui.d2d,ui.theme,flat.controls`

### Cây kế thừa Class
```text
TD2DPaintBox
  `-- TFlatNavBar
TD2DPaintBox
  `-- TFlatTabBar
TD2DPaintBox
  `-- TFlatBreadcrumb
TD2DPaintBox
  `-- TFlatStepper
TD2DPaintBox
  `-- TFlatToast
```

### Kiểu dữ liệu cơ bản (`type`: Alias, Enum, Set, Procedural)
```pascal
type
  TFlatNavSelectEvent = procedure(Sender: TObject; AIndex: Int32; const ATitle: string) of object;
```

#### class `TFlatNavBar`

- **Kế thừa**: `TD2DPaintBox`

```pascal
  TFlatNavBar = class(TD2DPaintBox)
    private FHeaderTitle: string;
    private FItems: array of string;
    private FIcons: array of flat.controls.TFlatIcon;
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
    public function AddItem(const ATitle: string; AIcon: TFlatIcon = <default>): Int32;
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
| `public` | `function AddItem(const ATitle: string; AIcon: TFlatIcon = <default>): Int32;` |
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
    Res := Obj.AddItem('...', AAIcon);
  finally
    Obj.Free();
  end;
end.
```

#### class `TFlatTabBar`

- **Kế thừa**: `TD2DPaintBox`

```pascal
  TFlatTabBar = class(TD2DPaintBox)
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

#### class `TFlatBreadcrumb`

- **Kế thừa**: `TD2DPaintBox`

```pascal
  TFlatBreadcrumb = class(TD2DPaintBox)
    private FItems: array of string;
    private FItemLefts: array of Float32;
    private FItemRights: array of Float32;
    private FHoverIndex: Int32;
    private FOnItemClick: TFlatNavSelectEvent;
    private function HitSegment(AX: Int32): Int32;
    protected procedure DoPaint(); override;
    protected procedure DoMouseMove(AX: Int32; AY: Int32); override;
    protected procedure DoMouseUp(AButton: TMouseButton; AX: Int32; AY: Int32); override;
    protected procedure DoMouseLeave(); override;
    public constructor Create(AOwner: TComponent); override;
    public procedure Destroy(); override;
    public procedure Clear();
    public function AddItem(const ATitle: string): Int32;
    public procedure SetPathItems(const AItems: array of string);
    public property OnItemClick: TFlatNavSelectEvent read FOnItemClick write FOnItemClick;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `OnItemClick` | `TFlatNavSelectEvent` | `read / write` |

| Phạm vi | Phương thức |
|---|---|
| `private` | `function HitSegment(AX: Int32): Int32;` |
| `protected` | `procedure DoPaint(); override;` |
| `protected` | `procedure DoMouseMove(AX: Int32; AY: Int32); override;` |
| `protected` | `procedure DoMouseUp(AButton: TMouseButton; AX: Int32; AY: Int32); override;` |
| `protected` | `procedure DoMouseLeave(); override;` |
| `public` | `constructor Create(AOwner: TComponent); override;` |
| `public` | `procedure Destroy(); override;` |
| `public` | `procedure Clear();` |
| `public` | `function AddItem(const ATitle: string): Int32;` |
| `public` | `procedure SetPathItems(const AItems: array of string);` |

**Mẫu sử dụng (`TFlatBreadcrumb`):**
```pascal
uses flat.nav;
var
  Obj: TFlatBreadcrumb;
begin
  Obj := TFlatBreadcrumb.Create(AAOwner);
  try
    { Obj.OnItemClick: TFlatNavSelectEvent }
    Obj.Clear();
  finally
    Obj.Free();
  end;
end.
```

#### class `TFlatStepper`

- **Kế thừa**: `TD2DPaintBox`

```pascal
  TFlatStepper = class(TD2DPaintBox)
    private FSteps: array of string;
    private FActiveStep: Int32;
    private procedure SetActiveStep(AValue: Int32);
    protected procedure DoPaint(); override;
    public constructor Create(AOwner: TComponent); override;
    public procedure Destroy(); override;
    public procedure Clear();
    public function AddStep(const ATitle: string): Int32;
    public function StepCount(): Int32;
    public property ActiveStep: Int32 read FActiveStep write SetActiveStep;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `ActiveStep` | `Int32` | `read / write` |

| Phạm vi | Phương thức |
|---|---|
| `private` | `procedure SetActiveStep(AValue: Int32);` |
| `protected` | `procedure DoPaint(); override;` |
| `public` | `constructor Create(AOwner: TComponent); override;` |
| `public` | `procedure Destroy(); override;` |
| `public` | `procedure Clear();` |
| `public` | `function AddStep(const ATitle: string): Int32;` |
| `public` | `function StepCount(): Int32;` |

**Mẫu sử dụng (`TFlatStepper`):**
```pascal
uses flat.nav;
var
  Obj: TFlatStepper;
begin
  Obj := TFlatStepper.Create(AAOwner);
  try
    Obj.ActiveStep := 0;
    Obj.Clear();
  finally
    Obj.Free();
  end;
end.
```

#### class `TFlatToast`

- **Kế thừa**: `TD2DPaintBox`

```pascal
  TFlatToast = class(TD2DPaintBox)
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

---

## Unit `flat.ribbon`

- **Archive / Object**: `libflatui.a` | **Target**: `windows-x86_64` | **Types**: 9 | **Consts**: 0 | **Vars**: 0 | **Routines**: 0
- **Uses**: `SysUtils,gui.win32,gui.classes,gui.graphics,gui.controls,gui.d2d,ui.theme,flat.controls`

### Cây kế thừa Class
```text
TD2DPaintBox
  `-- TFlatRibbon
TD2DPaintBox
  `-- TFlatCommandBar
TD2DPaintBox
  `-- TFlatStatusStrip
```

### Kiểu dữ liệu cơ bản (`type`: Alias, Enum, Set, Procedural)
```pascal
type
  TRibbonCommandEvent = procedure(Sender: TObject; ACmdId: Int32) of object;
  TRibbonTabEvent = procedure(Sender: TObject; ATabIndex: Int32; const ATitle: string) of object;
```

#### record `TRibbonItem`

```pascal
  TRibbonItem = record
    public CmdId: Int32;
    public Caption: string;
    public Icon: TFlatIcon;
    public IsLarge: Boolean;
    public IsToggle: Boolean;
    public Checked: Boolean;
    public Enabled: Boolean;
    public X1: Float32;
    public Y1: Float32;
    public X2: Float32;
    public Y2: Float32;
  end;
```

#### record `TRibbonGroup`

```pascal
  TRibbonGroup = record
    public Title: string;
    public Items: array of flat.ribbon.TRibbonItem;
    public X1: Float32;
    public X2: Float32;
  end;
```

#### record `TRibbonTab`

```pascal
  TRibbonTab = record
    public Title: string;
    public Groups: array of flat.ribbon.TRibbonGroup;
    public TabX1: Float32;
    public TabX2: Float32;
  end;
```

#### class `TFlatRibbon`

- **Kế thừa**: `TD2DPaintBox`

```pascal
  TFlatRibbon = class(TD2DPaintBox)
    private FFileLabel: string;
    private FShowFileTab: Boolean;
    private FCollapsed: Boolean;
    private FHeaderHeight: Int32;
    private FBodyHeight: Int32;
    private FTabs: array of flat.ribbon.TRibbonTab;
    private FActiveTab: Int32;
    private FHoverTab: Int32;
    private FHoverFile: Boolean;
    private FHoverCollapse: Boolean;
    private FHoverGroupIdx: Int32;
    private FHoverItemIdx: Int32;
    private FPressedGroupIdx: Int32;
    private FPressedItemIdx: Int32;
    private FOnCommand: TRibbonCommandEvent;
    private FOnFileClick: TNotifyEvent;
    private FOnTabChange: TRibbonTabEvent;
    private procedure SyncHeight();
    private procedure SetCollapsed(AValue: Boolean);
    private procedure SetActiveTab(AValue: Int32);
    private procedure ComputeGeometry(W: Float32);
    private procedure HitTest(AX: Int32; AY: Int32; out AOnFile: Boolean; out AOnCollapse: Boolean; out ATabHit: Int32; out AGrpHit: Int32; out AItemHit: Int32);
    protected procedure DoPaint(); override;
    protected procedure DoMouseMove(AX: Int32; AY: Int32); override;
    protected procedure DoMouseDown(AButton: TMouseButton; AX: Int32; AY: Int32); override;
    protected procedure DoMouseUp(AButton: TMouseButton; AX: Int32; AY: Int32); override;
    protected procedure DoMouseLeave(); override;
    public constructor Create(AOwner: TComponent); override;
    public procedure Destroy(); override;
    public function AddTab(const ATitle: string): Int32;
    public function AddGroup(ATabIdx: Int32; const ATitle: string): Int32;
    public function AddLargeButton(ATabIdx: Int32; AGroupIdx: Int32; ACmdId: Int32; const ACaption: string; AIcon: TFlatIcon; AIsToggle: Boolean = <default>): Int32;
    public function AddSmallButton(ATabIdx: Int32; AGroupIdx: Int32; ACmdId: Int32; const ACaption: string; AIcon: TFlatIcon; AIsToggle: Boolean = <default>): Int32;
    public procedure SetItemChecked(ACmdId: Int32; AChecked: Boolean);
    public procedure SetItemEnabled(ACmdId: Int32; AEnabled: Boolean);
    public function IsItemChecked(ACmdId: Int32): Boolean;
    public function TabCount(): Int32;
    public property FileLabel: string read FFileLabel write FFileLabel;
    public property ShowFileTab: Boolean read FShowFileTab write FShowFileTab;
    public property Collapsed: Boolean read FCollapsed write SetCollapsed;
    public property ActiveTabIndex: Int32 read FActiveTab write SetActiveTab;
    public property OnCommand: TRibbonCommandEvent read FOnCommand write FOnCommand;
    public property OnFileClick: TNotifyEvent read FOnFileClick write FOnFileClick;
    public property OnTabChange: TRibbonTabEvent read FOnTabChange write FOnTabChange;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `FileLabel` | `string` | `read / write` |
| `ShowFileTab` | `Boolean` | `read / write` |
| `Collapsed` | `Boolean` | `read / write` |
| `ActiveTabIndex` | `Int32` | `read / write` |
| `OnCommand` | `TRibbonCommandEvent` | `read / write` |
| `OnFileClick` | `TNotifyEvent` | `read / write` |
| `OnTabChange` | `TRibbonTabEvent` | `read / write` |

| Phạm vi | Phương thức |
|---|---|
| `private` | `procedure SyncHeight();` |
| `private` | `procedure SetCollapsed(AValue: Boolean);` |
| `private` | `procedure SetActiveTab(AValue: Int32);` |
| `private` | `procedure ComputeGeometry(W: Float32);` |
| `private` | `procedure HitTest(AX: Int32; AY: Int32; out AOnFile: Boolean; out AOnCollapse: Boolean; out ATabHit: Int32; out AGrpHit: Int32; out AItemHit: Int32);` |
| `protected` | `procedure DoPaint(); override;` |
| `protected` | `procedure DoMouseMove(AX: Int32; AY: Int32); override;` |
| `protected` | `procedure DoMouseDown(AButton: TMouseButton; AX: Int32; AY: Int32); override;` |
| `protected` | `procedure DoMouseUp(AButton: TMouseButton; AX: Int32; AY: Int32); override;` |
| `protected` | `procedure DoMouseLeave(); override;` |
| `public` | `constructor Create(AOwner: TComponent); override;` |
| `public` | `procedure Destroy(); override;` |
| `public` | `function AddTab(const ATitle: string): Int32;` |
| `public` | `function AddGroup(ATabIdx: Int32; const ATitle: string): Int32;` |
| `public` | `function AddLargeButton(ATabIdx: Int32; AGroupIdx: Int32; ACmdId: Int32; const ACaption: string; AIcon: TFlatIcon; AIsToggle: Boolean = <default>): Int32;` |
| `public` | `function AddSmallButton(ATabIdx: Int32; AGroupIdx: Int32; ACmdId: Int32; const ACaption: string; AIcon: TFlatIcon; AIsToggle: Boolean = <default>): Int32;` |
| `public` | `procedure SetItemChecked(ACmdId: Int32; AChecked: Boolean);` |
| `public` | `procedure SetItemEnabled(ACmdId: Int32; AEnabled: Boolean);` |
| `public` | `function IsItemChecked(ACmdId: Int32): Boolean;` |
| `public` | `function TabCount(): Int32;` |

**Mẫu sử dụng (`TFlatRibbon`):**
```pascal
uses flat.ribbon;
var
  Obj: TFlatRibbon;
begin
  Obj := TFlatRibbon.Create(AAOwner);
  try
    Obj.FileLabel := '...';
    Res := Obj.AddTab('...');
  finally
    Obj.Free();
  end;
end.
```

#### record `TCommandBarItem`

```pascal
  TCommandBarItem = record
    public CmdId: Int32;
    public Caption: string;
    public Icon: TFlatIcon;
    public IsPrimary: Boolean;
    public IsSeparator: Boolean;
    public X1: Float32;
    public X2: Float32;
  end;
```

#### class `TFlatCommandBar`

- **Kế thừa**: `TD2DPaintBox`

```pascal
  TFlatCommandBar = class(TD2DPaintBox)
    private FItems: array of flat.ribbon.TCommandBarItem;
    private FHoverIdx: Int32;
    private FPressedIdx: Int32;
    private FOnCommand: TRibbonCommandEvent;
    private function HitAction(AX: Int32; AY: Int32): Int32;
    protected procedure DoPaint(); override;
    protected procedure DoMouseMove(AX: Int32; AY: Int32); override;
    protected procedure DoMouseDown(AButton: TMouseButton; AX: Int32; AY: Int32); override;
    protected procedure DoMouseUp(AButton: TMouseButton; AX: Int32; AY: Int32); override;
    protected procedure DoMouseLeave(); override;
    public constructor Create(AOwner: TComponent); override;
    public procedure Destroy(); override;
    public function AddAction(ACmdId: Int32; const ACaption: string; AIcon: TFlatIcon; AIsPrimary: Boolean = <default>): Int32;
    public procedure AddSeparator();
    public procedure Clear();
    public property OnCommand: TRibbonCommandEvent read FOnCommand write FOnCommand;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `OnCommand` | `TRibbonCommandEvent` | `read / write` |

| Phạm vi | Phương thức |
|---|---|
| `private` | `function HitAction(AX: Int32; AY: Int32): Int32;` |
| `protected` | `procedure DoPaint(); override;` |
| `protected` | `procedure DoMouseMove(AX: Int32; AY: Int32); override;` |
| `protected` | `procedure DoMouseDown(AButton: TMouseButton; AX: Int32; AY: Int32); override;` |
| `protected` | `procedure DoMouseUp(AButton: TMouseButton; AX: Int32; AY: Int32); override;` |
| `protected` | `procedure DoMouseLeave(); override;` |
| `public` | `constructor Create(AOwner: TComponent); override;` |
| `public` | `procedure Destroy(); override;` |
| `public` | `function AddAction(ACmdId: Int32; const ACaption: string; AIcon: TFlatIcon; AIsPrimary: Boolean = <default>): Int32;` |
| `public` | `procedure AddSeparator();` |
| `public` | `procedure Clear();` |

**Mẫu sử dụng (`TFlatCommandBar`):**
```pascal
uses flat.ribbon;
var
  Obj: TFlatCommandBar;
begin
  Obj := TFlatCommandBar.Create(AAOwner);
  try
    { Obj.OnCommand: TRibbonCommandEvent }
    Res := Obj.AddAction(0, '...', AAIcon, True);
  finally
    Obj.Free();
  end;
end.
```

#### class `TFlatStatusStrip`

- **Kế thừa**: `TD2DPaintBox`

```pascal
  TFlatStatusStrip = class(TD2DPaintBox)
    private FLeftText: string;
    private FCenterText: string;
    private FRightText: string;
    private procedure SetLeftText(const AValue: string);
    private procedure SetCenterText(const AValue: string);
    private procedure SetRightText(const AValue: string);
    protected procedure DoPaint(); override;
    public constructor Create(AOwner: TComponent); override;
    public procedure Destroy(); override;
    public property LeftText: string read FLeftText write SetLeftText;
    public property CenterText: string read FCenterText write SetCenterText;
    public property RightText: string read FRightText write SetRightText;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `LeftText` | `string` | `read / write` |
| `CenterText` | `string` | `read / write` |
| `RightText` | `string` | `read / write` |

| Phạm vi | Phương thức |
|---|---|
| `private` | `procedure SetLeftText(const AValue: string);` |
| `private` | `procedure SetCenterText(const AValue: string);` |
| `private` | `procedure SetRightText(const AValue: string);` |
| `protected` | `procedure DoPaint(); override;` |
| `public` | `constructor Create(AOwner: TComponent); override;` |
| `public` | `procedure Destroy(); override;` |

**Mẫu sử dụng (`TFlatStatusStrip`):**
```pascal
uses flat.ribbon;
var
  Obj: TFlatStatusStrip;
begin
  Obj := TFlatStatusStrip.Create(AAOwner);
  try
    Obj.LeftText := '...';
  finally
    Obj.Free();
  end;
end.
```

