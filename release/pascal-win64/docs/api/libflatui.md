# Tài liệu Tham chiếu API SDK Pascal Windows x64

> Tạo tự động bởi `libinfo 1.2.0` trực tiếp từ metadata `.blaise.iface` (không cần mã nguồn `.pas`).

- **Tổng số Archive**: 1 | **Tổng số Unit**: 7

## Mục lục nhanh
| Archive | Unit | Types | Consts | Vars | Routines |
|---|---|---:|---:|---:|---:|
| `libflatui.a` | [flat.base](#unit-flat-base) | 2 | 21 | 0 | 0 |
| `libflatui.a` | [flat.controls](#unit-flat-controls) | 13 | 0 | 0 | 2 |
| `libflatui.a` | [flat.nav](#unit-flat-nav) | 6 | 0 | 0 | 0 |
| `libflatui.a` | [flat.ribbon](#unit-flat-ribbon) | 10 | 0 | 0 | 0 |
| `libflatui.a` | [flat.inputs](#unit-flat-inputs) | 10 | 0 | 0 | 0 |
| `libflatui.a` | [flat.overlays](#unit-flat-overlays) | 7 | 0 | 0 | 0 |
| `libflatui.a` | [flat.lists](#unit-flat-lists) | 14 | 0 | 0 | 0 |

---

## Unit `flat.base`

- **Archive / Object**: `libflatui.a` | **Target**: `windows-x86_64` | **Types**: 2 | **Consts**: 21 | **Vars**: 0 | **Routines**: 0 | **Source**: `flat.base.pas`
- **Uses**: `gui.win32,gui.classes,gui.controls,gui.stdctrls`

> FlatUI Base - Shared constants, delegate types, UI metrics, and TFlatEmbeddedEdit Cuts circular/horizontal coupling across flat.controls, flat.nav, flat.inputs, flat.lists, and flat.overlays.

### Cây kế thừa Class
```text
TEdit
  `-- TFlatEmbeddedEdit
```

### Hằng số (`const`)
| Tên | Giá trị | Mô tả |
|---|---|---|
| `FLAT_VK_RETURN` | `13` |  |
| `FLAT_VK_SPACE` | `32` |  |
| `FLAT_VK_PRIOR` | `33` |  |
| `FLAT_VK_NEXT` | `34` |  |
| `FLAT_VK_END` | `35` |  |
| `FLAT_VK_HOME` | `36` |  |
| `FLAT_VK_LEFT` | `37` |  |
| `FLAT_VK_UP` | `38` |  |
| `FLAT_VK_RIGHT` | `39` |  |
| `FLAT_VK_DOWN` | `40` |  |
| `FLAT_TWO_PI` | `6.283185307179586` |  |
| `FLAT_WS_EX_TOOLWINDOW` | `128` |  |
| `FLAT_WS_EX_TOPMOST` | `8` |  |
| `FLAT_SW_SHOWNOACTIVATE` | `4` |  |
| `FLAT_DEFAULT_RADIUS` | `6` |  |
| `FLAT_PAD_XS` | `4` |  |
| `FLAT_PAD_SM` | `8` |  |
| `FLAT_PAD_MD` | `12` |  |
| `FLAT_ICON_SM` | `12.0` |  |
| `FLAT_ICON_MD` | `15.0` |  |
| `FLAT_BORDER_ALPHA` | `190` |  |

### Kiểu dữ liệu cơ bản (`type`: Alias, Enum, Set, Procedural)
```pascal
type
  TFlatNavSelectEvent = procedure(Sender: TObject; AIndex: Int32; const ATitle: string) of object;
```

#### class `TFlatEmbeddedEdit` *(line 46)*

> Shared native Win32 borderless single-line edit embedded inside FlatUI Direct2D boxes.

- **Kế thừa**: `TEdit`

```pascal
  TFlatEmbeddedEdit = class(TEdit)
    protected procedure GetWindowParams(var AClassName: string; var AExStyle: UInt32; var AStyle: UInt32; var AParentHwnd: Pointer); override;
    protected procedure HandleCommand(ANotifyCode: UInt32; ACmdId: UInt32; ALParam: Int64); override;
    protected procedure HandleKeyDown(AVKey: UInt16); override;
    protected procedure DoTextChanged(); virtual;
    protected procedure DoReturnKey(); virtual;
  end;
```

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `protected` | `procedure GetWindowParams(var AClassName: string; var AExStyle: UInt32; var AStyle: UInt32; var AParentHwnd: Pointer); override;` | *(L48)* |
| `protected` | `procedure HandleCommand(ANotifyCode: UInt32; ACmdId: UInt32; ALParam: Int64); override;` | *(L50)* |
| `protected` | `procedure HandleKeyDown(AVKey: UInt16); override;` | *(L51)* |
| `protected` | `procedure DoTextChanged(); virtual;` | *(L52)* |
| `protected` | `procedure DoReturnKey(); virtual;` | *(L53)* |

**Mẫu sử dụng (`TFlatEmbeddedEdit`):**
```pascal
uses flat.base;
var
  Obj: TFlatEmbeddedEdit;
begin
  Obj := TFlatEmbeddedEdit.Create();
  try
  finally
    Obj.Free();
  end;
end.
```

---

## Unit `flat.controls`

- **Archive / Object**: `libflatui.a` | **Target**: `windows-x86_64` | **Types**: 13 | **Consts**: 0 | **Vars**: 0 | **Routines**: 2 | **Source**: `flat.controls.pas`
- **Uses**: `SysUtils,Math,gui.win32,gui.classes,gui.graphics,gui.controls,gui.stdctrls,gui.extctrls,gui.d2d,ui.theme,ui.animate,flat.base`

> FlatUI Controls — Direct2D / DirectWrite Office 2019 & Fluent UI Components Includes: TFlatIcon vector renderer, TFlatButton, TFlatSwitch, TFlatCard, TFlatBadge, TFlatProgressBar, TFlatRingProgress, TFlatSearchBox, TFlatSlider, TFlatExpander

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
TFlatEmbeddedEdit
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
  TFlatIcon = (fiNone, fiSave, fiOpen, fiNew, fiCut, fiCopy, fiPaste, fiUndo, fiRedo, fiBold, fiItalic, fiUnderline, fiAlignLeft, fiAlignCenter, fiAlignRight, fiChart, fiTable, fiSettings, fiTheme, fiExport, fiSearch, fiPlay, fiStop, fiCheck, fiClose, fiPlus, fiFolder, fiHome, fiInfo, fiWarning, fiLayout, fiDoc, fiRefresh, fiTrash, fiFilter, fiLock, fiUnlock, fiUser, fiUsers, fiCalendar, fiClock, fiBell, fiPrint, fiShare, fiPin, fiStar, fiMenu, fiUpload, fiDownload, fiZoomIn, fiZoomOut, fiChevronLeft, fiChevronRight, fiChevronUp, fiChevronDown, fiArrowLeft, fiArrowRight, fiEye, fiEyeOff, fiEdit, fiTag, fiLink, fiGlobe, fiMail);
  TFlatVariant = (fvPrimary, fvSecondary, fvOutline, fvGhost, fvSubtle, fvSuccess, fvWarning, fvDanger);
```

#### class `TFlatButton` *(line 50)*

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
    protected procedure HandleKeyDown(AVKey: UInt16); override;
    protected procedure SetCaption(const AValue: string); override;
    public constructor Create(AOwner: TComponent); override;
    public procedure Destroy(); override;
    public property Variant: TFlatVariant read FVariant write SetVariant;
    public property Icon: TFlatIcon read FIcon write SetIcon;
    public property Radius: Int32 read FRadius write SetRadius;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `Variant` | `TFlatVariant` | `read / write` |  |
| `Icon` | `TFlatIcon` | `read / write` |  |
| `Radius` | `Int32` | `read / write` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `private` | `procedure SetVariant(AValue: TFlatVariant);` | *(L57)* |
| `private` | `procedure SetIcon(AValue: TFlatIcon);` | *(L58)* |
| `private` | `procedure SetRadius(AValue: Int32);` | *(L59)* |
| `protected` | `procedure DoPaint(); override;` | *(L61)* |
| `protected` | `procedure DoMouseMove(AX: Int32; AY: Int32); override;` | *(L62)* |
| `protected` | `procedure DoMouseDown(AButton: TMouseButton; AX: Int32; AY: Int32); override;` | *(L63)* |
| `protected` | `procedure DoMouseUp(AButton: TMouseButton; AX: Int32; AY: Int32); override;` | *(L64)* |
| `protected` | `procedure DoMouseLeave(); override;` | *(L65)* |
| `protected` | `procedure HandleKeyDown(AVKey: UInt16); override;` | *(L66)* |
| `protected` | `procedure SetCaption(const AValue: string); override;` | *(L67)* |
| `public` | `constructor Create(AOwner: TComponent); override;` | *(L69)* |
| `public` | `procedure Destroy(); override;` | *(L70)* |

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

#### class `TFlatSwitch` *(line 76)*

- **Kế thừa**: `TD2DPaintBox`

```pascal
  TFlatSwitch = class(TD2DPaintBox)
    private FChecked: Boolean;
    private FHover: Boolean;
    private FKnobPos: Float32;
    private FTween: TUiTween;
    private FOnChange: TNotifyEvent;
    private procedure SetChecked(AValue: Boolean);
    private procedure HandleTweenStep(AValue: Float32; ADone: Boolean);
    protected procedure DoPaint(); override;
    protected procedure DoMouseMove(AX: Int32; AY: Int32); override;
    protected procedure DoMouseDown(AButton: TMouseButton; AX: Int32; AY: Int32); override;
    protected procedure DoMouseUp(AButton: TMouseButton; AX: Int32; AY: Int32); override;
    protected procedure DoMouseLeave(); override;
    protected procedure HandleKeyDown(AVKey: UInt16); override;
    protected procedure SetCaption(const AValue: string); override;
    public constructor Create(AOwner: TComponent); override;
    public procedure Destroy(); override;
    public procedure Toggle();
    public property Checked: Boolean read FChecked write SetChecked;
    public property OnChange: TNotifyEvent read FOnChange write FOnChange;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `Checked` | `Boolean` | `read / write` |  |
| `OnChange` | `TNotifyEvent` | `read / write` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `private` | `procedure SetChecked(AValue: Boolean);` | *(L83)* |
| `private` | `procedure HandleTweenStep(AValue: Float32; ADone: Boolean);` | *(L84)* |
| `protected` | `procedure DoPaint(); override;` | *(L86)* |
| `protected` | `procedure DoMouseMove(AX: Int32; AY: Int32); override;` | *(L87)* |
| `protected` | `procedure DoMouseDown(AButton: TMouseButton; AX: Int32; AY: Int32); override;` | *(L88)* |
| `protected` | `procedure DoMouseUp(AButton: TMouseButton; AX: Int32; AY: Int32); override;` | *(L89)* |
| `protected` | `procedure DoMouseLeave(); override;` | *(L90)* |
| `protected` | `procedure HandleKeyDown(AVKey: UInt16); override;` | *(L91)* |
| `protected` | `procedure SetCaption(const AValue: string); override;` | *(L92)* |
| `public` | `constructor Create(AOwner: TComponent); override;` | *(L94)* |
| `public` | `procedure Destroy(); override;` | *(L95)* |
| `public` | `procedure Toggle();` | *(L96)* |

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

#### class `TFlatCard` *(line 101)*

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
    private procedure SetPadding(AValue: Int32);
    protected procedure DoPaint(); override;
    protected procedure DoResize(); override;
    protected procedure HandleDestroy(); override;
    public constructor Create(AOwner: TComponent); override;
    public procedure Destroy(); override;
    public function HeaderHeight(): Int32;
    public procedure Realign(); override;
    public property Title: string read FTitle write SetTitle;
    public property Subtitle: string read FSubtitle write SetSubtitle;
    public property Radius: Int32 read FRadius write SetRadius;
    public property AccentColor: TColor read FAccentColor write SetAccentColor;
    public property ShowAccentBar: Boolean read FShowAccentBar write SetShowAccentBar;
    public property ShowShadow: Boolean read FShowShadow write SetShowShadow;
    public property Padding: Int32 read FPadding write SetPadding;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `Title` | `string` | `read / write` |  |
| `Subtitle` | `string` | `read / write` |  |
| `Radius` | `Int32` | `read / write` |  |
| `AccentColor` | `TColor` | `read / write` |  |
| `ShowAccentBar` | `Boolean` | `read / write` |  |
| `ShowShadow` | `Boolean` | `read / write` |  |
| `Padding` | `Int32` | `read / write` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `private` | `procedure SetTitle(const AValue: string);` | *(L111)* |
| `private` | `procedure SetSubtitle(const AValue: string);` | *(L112)* |
| `private` | `procedure SetRadius(AValue: Int32);` | *(L113)* |
| `private` | `procedure SetAccentColor(AValue: TColor);` | *(L114)* |
| `private` | `procedure SetShowAccentBar(AValue: Boolean);` | *(L115)* |
| `private` | `procedure SetShowShadow(AValue: Boolean);` | *(L116)* |
| `private` | `procedure SetPadding(AValue: Int32);` | *(L117)* |
| `protected` | `procedure DoPaint(); override;` | *(L119)* |
| `protected` | `procedure DoResize(); override;` | *(L120)* |
| `protected` | `procedure HandleDestroy(); override;` | *(L121)* |
| `public` | `constructor Create(AOwner: TComponent); override;` | *(L123)* |
| `public` | `procedure Destroy(); override;` | *(L124)* |
| `public` | `function HeaderHeight(): Int32;` | *(L125)* |
| `public` | `procedure Realign(); override;` | *(L126)* |

**Mẫu sử dụng (`TFlatCard`):**
```pascal
uses flat.controls;
var
  Obj: TFlatCard;
begin
  Obj := TFlatCard.Create(AAOwner);
  try
    Obj.Title := '...';
    Res := Obj.HeaderHeight();
  finally
    Obj.Free();
  end;
end.
```

#### class `TFlatBadge` *(line 136)*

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

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `Variant` | `TFlatVariant` | `read / write` |  |
| `Radius` | `Int32` | `read / write` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `private` | `procedure SetVariant(AValue: TFlatVariant);` | *(L140)* |
| `private` | `procedure SetRadius(AValue: Int32);` | *(L141)* |
| `protected` | `procedure DoPaint(); override;` | *(L143)* |
| `protected` | `procedure SetCaption(const AValue: string); override;` | *(L144)* |
| `public` | `constructor Create(AOwner: TComponent); override;` | *(L146)* |
| `public` | `procedure Destroy(); override;` | *(L147)* |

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

#### class `TFlatProgressBar` *(line 152)*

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
    private procedure SetRadius(AValue: Int32);
    private procedure SetShowPercent(AValue: Boolean);
    protected procedure DoPaint(); override;
    public constructor Create(AOwner: TComponent); override;
    public procedure Destroy(); override;
    public property Min: Int32 read FMin write SetMin;
    public property Max: Int32 read FMax write SetMax;
    public property Position: Int32 read FPosition write SetPosition;
    public property Variant: TFlatVariant read FVariant write SetVariant;
    public property Radius: Int32 read FRadius write SetRadius;
    public property ShowPercent: Boolean read FShowPercent write SetShowPercent;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `Min` | `Int32` | `read / write` |  |
| `Max` | `Int32` | `read / write` |  |
| `Position` | `Int32` | `read / write` |  |
| `Variant` | `TFlatVariant` | `read / write` |  |
| `Radius` | `Int32` | `read / write` |  |
| `ShowPercent` | `Boolean` | `read / write` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `private` | `procedure SetMin(AValue: Int32);` | *(L160)* |
| `private` | `procedure SetMax(AValue: Int32);` | *(L161)* |
| `private` | `procedure SetPosition(AValue: Int32);` | *(L162)* |
| `private` | `procedure SetVariant(AValue: TFlatVariant);` | *(L163)* |
| `private` | `procedure SetRadius(AValue: Int32);` | *(L164)* |
| `private` | `procedure SetShowPercent(AValue: Boolean);` | *(L165)* |
| `protected` | `procedure DoPaint(); override;` | *(L167)* |
| `public` | `constructor Create(AOwner: TComponent); override;` | *(L169)* |
| `public` | `procedure Destroy(); override;` | *(L170)* |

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

#### class `TFlatRingProgress` *(line 179)*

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

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `Position` | `Float32` | `read / write` |  |
| `Max` | `Float32` | `read / write` |  |
| `Thickness` | `Float32` | `read / write` |  |
| `AccentColor` | `TColor` | `read / write` |  |
| `SubLabel` | `string` | `read / write` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `private` | `procedure SetPosition(AValue: Float32);` | *(L186)* |
| `private` | `procedure SetMax(AValue: Float32);` | *(L187)* |
| `private` | `procedure SetThickness(AValue: Float32);` | *(L188)* |
| `private` | `procedure SetAccentColor(AValue: TColor);` | *(L189)* |
| `private` | `procedure SetSubLabel(const AValue: string);` | *(L190)* |
| `protected` | `procedure DoPaint(); override;` | *(L192)* |
| `public` | `constructor Create(AOwner: TComponent); override;` | *(L194)* |
| `public` | `procedure Destroy(); override;` | *(L195)* |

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

#### class `TFlatInnerEdit` *(line 205)*

- **Kế thừa**: `TFlatEmbeddedEdit`

```pascal
  TFlatInnerEdit = class(TFlatEmbeddedEdit)
    private FOwnerBox: TFlatSearchBox;
    protected procedure DoTextChanged(); override;
    protected procedure DoReturnKey(); override;
    public constructor CreateWithOwner(AOwner: TComponent; ABox: TFlatSearchBox);
  end;
```

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `protected` | `procedure DoTextChanged(); override;` | *(L209)* |
| `protected` | `procedure DoReturnKey(); override;` | *(L210)* |
| `public` | `constructor CreateWithOwner(AOwner: TComponent; ABox: TFlatSearchBox);` | *(L212)* |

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

#### class `TFlatSearchBox` *(line 215)*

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
    protected procedure DoResize(); override;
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

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `Text` | `string` | `read / write` |  |
| `Placeholder` | `string` | `read / write` |  |
| `EditControl` | `TFlatInnerEdit` | `read` |  |
| `OnChange` | `TNotifyEvent` | `read / write` |  |
| `OnSearch` | `TNotifyEvent` | `read / write` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `private` | `function GetSearchText(): string;` | *(L222)* |
| `private` | `procedure SetSearchText(const AValue: string);` | *(L223)* |
| `private` | `procedure SetPlaceholder(const AValue: string);` | *(L224)* |
| `protected` | `procedure DoPaint(); override;` | *(L226)* |
| `protected` | `procedure DoResize(); override;` | *(L227)* |
| `protected` | `procedure DoMouseMove(AX: Int32; AY: Int32); override;` | *(L228)* |
| `protected` | `procedure DoMouseLeave(); override;` | *(L229)* |
| `protected` | `procedure DoMouseUp(AButton: TMouseButton; AX: Int32; AY: Int32); override;` | *(L230)* |
| `protected` | `procedure FireChange();` | *(L231)* |
| `protected` | `procedure FireSearch();` | *(L232)* |
| `public` | `constructor Create(AOwner: TComponent); override;` | *(L234)* |
| `public` | `procedure Destroy(); override;` | *(L235)* |
| `public` | `procedure Realign(); override;` | *(L236)* |
| `public` | `procedure Clear();` | *(L237)* |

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

#### class `TFlatSlider` *(line 245)*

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
    protected procedure HandleKeyDown(AVKey: UInt16); override;
    public constructor Create(AOwner: TComponent); override;
    public procedure Destroy(); override;
    public property Min: Int32 read FMin write SetMin;
    public property Max: Int32 read FMax write SetMax;
    public property Position: Int32 read FPosition write SetPosition;
    public property OnChange: TNotifyEvent read FOnChange write FOnChange;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `Min` | `Int32` | `read / write` |  |
| `Max` | `Int32` | `read / write` |  |
| `Position` | `Int32` | `read / write` |  |
| `OnChange` | `TNotifyEvent` | `read / write` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `private` | `procedure SetMin(AValue: Int32);` | *(L253)* |
| `private` | `procedure SetMax(AValue: Int32);` | *(L254)* |
| `private` | `procedure SetPosition(AValue: Int32);` | *(L255)* |
| `private` | `procedure UpdateFromX(AX: Int32);` | *(L256)* |
| `protected` | `procedure DoPaint(); override;` | *(L258)* |
| `protected` | `procedure DoMouseMove(AX: Int32; AY: Int32); override;` | *(L259)* |
| `protected` | `procedure DoMouseDown(AButton: TMouseButton; AX: Int32; AY: Int32); override;` | *(L260)* |
| `protected` | `procedure DoMouseUp(AButton: TMouseButton; AX: Int32; AY: Int32); override;` | *(L261)* |
| `protected` | `procedure DoMouseLeave(); override;` | *(L262)* |
| `protected` | `procedure HandleKeyDown(AVKey: UInt16); override;` | *(L263)* |
| `public` | `constructor Create(AOwner: TComponent); override;` | *(L265)* |
| `public` | `procedure Destroy(); override;` | *(L266)* |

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

#### class `TFlatExpanderHeader` *(line 275)*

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

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `protected` | `procedure DoPaint(); override;` | *(L280)* |
| `protected` | `procedure DoMouseMove(AX: Int32; AY: Int32); override;` | *(L281)* |
| `protected` | `procedure DoMouseLeave(); override;` | *(L282)* |
| `protected` | `procedure DoMouseUp(AButton: TMouseButton; AX: Int32; AY: Int32); override;` | *(L283)* |
| `public` | `constructor CreateWithOwner(AOwner: TComponent; AExp: TFlatExpander);` | *(L285)* |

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

#### class `TFlatExpander` *(line 288)*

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

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `Header` | `TFlatExpanderHeader` | `read` |  |
| `Body` | `TPanel` | `read` |  |
| `Expanded` | `Boolean` | `read / write` |  |
| `HeaderHeight` | `Int32` | `read / write` |  |
| `ExpandedHeight` | `Int32` | `read / write` |  |
| `OnToggle` | `TNotifyEvent` | `read / write` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `private` | `procedure SetExpanded(AValue: Boolean);` | *(L296)* |
| `private` | `procedure SetHeaderHeight(AValue: Int32);` | *(L297)* |
| `private` | `procedure SetExpandedHeight(AValue: Int32);` | *(L298)* |
| `protected` | `procedure SetCaption(const AValue: string); override;` | *(L300)* |
| `public` | `constructor Create(AOwner: TComponent); override;` | *(L302)* |
| `public` | `procedure Destroy(); override;` | *(L303)* |
| `public` | `procedure Toggle();` | *(L304)* |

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
| Khai báo | Mẫu gọi nhanh | Mô tả |
|---|---|---|
| `procedure DrawFlatIcon(D: TD2DCanvas; AIcon: TFlatIcon; X: Float32; Y: Float32; Size: Float32; const AColor: TD2DColor);` | `DrawFlatIcon(AD, AAIcon, 1.0, 1.0, 1.0, AAColor);` | *(L313)* |
| `function FlatVariantAccent(AVar: TFlatVariant; const AT: TUiTheme): TColor;` | `Res := FlatVariantAccent(AAVar, AAT);` | *(L314)* |

---

## Unit `flat.nav`

- **Archive / Object**: `libflatui.a` | **Target**: `windows-x86_64` | **Types**: 6 | **Consts**: 0 | **Vars**: 0 | **Routines**: 0 | **Source**: `flat.nav.pas`
- **Uses**: `SysUtils,gui.win32,gui.classes,gui.graphics,gui.controls,gui.d2d,ui.theme,ui.animate,flat.base,flat.controls`

> FlatUI Navigation & Notifications — Office 2019 Direct2D Navigation Components Components: TFlatNavBar, TFlatTabBar, TFlatBreadcrumb, TFlatStepper, TFlatToast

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
  TFlatNavSelectEvent = flat.base.TFlatNavSelectEvent;
```

#### class `TFlatNavBar` *(line 24)*

- **Kế thừa**: `TD2DPaintBox`

```pascal
  TFlatNavBar = class(TD2DPaintBox)
    private FHeaderTitle: string;
    private FItems: array of string;
    private FIcons: array of flat.controls.TFlatIcon;
    private FSelectedIndex: Int32;
    private FHoverIndex: Int32;
    private FItemHeight: Int32;
    private FScrollY: Int32;
    private FOnSelect: TFlatNavSelectEvent;
    private procedure SetHeaderTitle(const AValue: string);
    private procedure SetSelectedIndex(AValue: Int32);
    private procedure SetItemHeight(AValue: Int32);
    private procedure ClampScroll();
    private function HitItemIndex(AY: Int32): Int32;
    protected procedure DoPaint(); override;
    protected procedure DoResize(); override;
    protected procedure DoMouseMove(AX: Int32; AY: Int32); override;
    protected procedure DoMouseDown(AButton: TMouseButton; AX: Int32; AY: Int32); override;
    protected procedure DoMouseUp(AButton: TMouseButton; AX: Int32; AY: Int32); override;
    protected procedure DoMouseLeave(); override;
    protected procedure DoMouseWheel(ADelta: Int32; AX: Int32; AY: Int32); override;
    protected procedure HandleKeyDown(AVKey: UInt16); override;
    public constructor Create(AOwner: TComponent); override;
    public procedure Destroy(); override;
    public function CanHandleMouseWheel(): Boolean; override;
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

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `HeaderTitle` | `string` | `read / write` |  |
| `SelectedIndex` | `Int32` | `read / write` |  |
| `ItemHeight` | `Int32` | `read / write` |  |
| `OnSelect` | `TFlatNavSelectEvent` | `read / write` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `private` | `procedure SetHeaderTitle(const AValue: string);` | *(L34)* |
| `private` | `procedure SetSelectedIndex(AValue: Int32);` | *(L35)* |
| `private` | `procedure SetItemHeight(AValue: Int32);` | *(L36)* |
| `private` | `procedure ClampScroll();` | *(L37)* |
| `private` | `function HitItemIndex(AY: Int32): Int32;` | *(L38)* |
| `protected` | `procedure DoPaint(); override;` | *(L40)* |
| `protected` | `procedure DoResize(); override;` | *(L41)* |
| `protected` | `procedure DoMouseMove(AX: Int32; AY: Int32); override;` | *(L42)* |
| `protected` | `procedure DoMouseDown(AButton: TMouseButton; AX: Int32; AY: Int32); override;` | *(L43)* |
| `protected` | `procedure DoMouseUp(AButton: TMouseButton; AX: Int32; AY: Int32); override;` | *(L44)* |
| `protected` | `procedure DoMouseLeave(); override;` | *(L45)* |
| `protected` | `procedure DoMouseWheel(ADelta: Int32; AX: Int32; AY: Int32); override;` | *(L46)* |
| `protected` | `procedure HandleKeyDown(AVKey: UInt16); override;` | *(L47)* |
| `public` | `constructor Create(AOwner: TComponent); override;` | *(L49)* |
| `public` | `procedure Destroy(); override;` | *(L50)* |
| `public` | `function CanHandleMouseWheel(): Boolean; override;` | *(L51)* |
| `public` | `function AddItem(const ATitle: string; AIcon: TFlatIcon = <default>): Int32;` | *(L52)* |
| `public` | `procedure Clear();` | *(L53)* |
| `public` | `function ItemCount(): Int32;` | *(L54)* |
| `public` | `function GetItem(AIndex: Int32): string;` | *(L55)* |

**Mẫu sử dụng (`TFlatNavBar`):**
```pascal
uses flat.nav;
var
  Obj: TFlatNavBar;
begin
  Obj := TFlatNavBar.Create(AAOwner);
  try
    Obj.HeaderTitle := '...';
    Res := Obj.CanHandleMouseWheel();
  finally
    Obj.Free();
  end;
end.
```

#### class `TFlatTabBar` *(line 62)*

- **Kế thừa**: `TD2DPaintBox`

```pascal
  TFlatTabBar = class(TD2DPaintBox)
    private FTabs: array of string;
    private FSelectedIndex: Int32;
    private FHoverIndex: Int32;
    private FTabWidth: Int32;
    private FIndicatorX: Float32;
    private FTween: TUiTween;
    private FOnSelect: TFlatNavSelectEvent;
    private procedure SetSelectedIndex(AValue: Int32);
    private procedure SetTabWidth(AValue: Int32);
    private function EffectiveTabWidth(): Float32;
    private function HitTabIndex(AX: Int32): Int32;
    private procedure HandleTweenStep(AValue: Float32; ADone: Boolean);
    protected procedure DoPaint(); override;
    protected procedure DoResize(); override;
    protected procedure DoMouseMove(AX: Int32; AY: Int32); override;
    protected procedure DoMouseDown(AButton: TMouseButton; AX: Int32; AY: Int32); override;
    protected procedure DoMouseUp(AButton: TMouseButton; AX: Int32; AY: Int32); override;
    protected procedure DoMouseLeave(); override;
    protected procedure HandleKeyDown(AVKey: UInt16); override;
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

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `SelectedIndex` | `Int32` | `read / write` |  |
| `TabWidth` | `Int32` | `read / write` |  |
| `OnSelect` | `TFlatNavSelectEvent` | `read / write` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `private` | `procedure SetSelectedIndex(AValue: Int32);` | *(L71)* |
| `private` | `procedure SetTabWidth(AValue: Int32);` | *(L72)* |
| `private` | `function EffectiveTabWidth(): Float32;` | *(L73)* |
| `private` | `function HitTabIndex(AX: Int32): Int32;` | *(L74)* |
| `private` | `procedure HandleTweenStep(AValue: Float32; ADone: Boolean);` | *(L75)* |
| `protected` | `procedure DoPaint(); override;` | *(L77)* |
| `protected` | `procedure DoResize(); override;` | *(L78)* |
| `protected` | `procedure DoMouseMove(AX: Int32; AY: Int32); override;` | *(L79)* |
| `protected` | `procedure DoMouseDown(AButton: TMouseButton; AX: Int32; AY: Int32); override;` | *(L80)* |
| `protected` | `procedure DoMouseUp(AButton: TMouseButton; AX: Int32; AY: Int32); override;` | *(L81)* |
| `protected` | `procedure DoMouseLeave(); override;` | *(L82)* |
| `protected` | `procedure HandleKeyDown(AVKey: UInt16); override;` | *(L83)* |
| `public` | `constructor Create(AOwner: TComponent); override;` | *(L85)* |
| `public` | `procedure Destroy(); override;` | *(L86)* |
| `public` | `function AddTab(const ATitle: string): Int32;` | *(L87)* |
| `public` | `procedure Clear();` | *(L88)* |
| `public` | `function TabCount(): Int32;` | *(L89)* |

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

#### class `TFlatBreadcrumb` *(line 95)*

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

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `OnItemClick` | `TFlatNavSelectEvent` | `read / write` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `private` | `function HitSegment(AX: Int32): Int32;` | *(L102)* |
| `protected` | `procedure DoPaint(); override;` | *(L104)* |
| `protected` | `procedure DoMouseMove(AX: Int32; AY: Int32); override;` | *(L105)* |
| `protected` | `procedure DoMouseUp(AButton: TMouseButton; AX: Int32; AY: Int32); override;` | *(L106)* |
| `protected` | `procedure DoMouseLeave(); override;` | *(L107)* |
| `public` | `constructor Create(AOwner: TComponent); override;` | *(L109)* |
| `public` | `procedure Destroy(); override;` | *(L110)* |
| `public` | `procedure Clear();` | *(L111)* |
| `public` | `function AddItem(const ATitle: string): Int32;` | *(L112)* |
| `public` | `procedure SetPathItems(const AItems: array of string);` | *(L113)* |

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

#### class `TFlatStepper` *(line 117)*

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

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `ActiveStep` | `Int32` | `read / write` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `private` | `procedure SetActiveStep(AValue: Int32);` | *(L121)* |
| `protected` | `procedure DoPaint(); override;` | *(L123)* |
| `public` | `constructor Create(AOwner: TComponent); override;` | *(L125)* |
| `public` | `procedure Destroy(); override;` | *(L126)* |
| `public` | `procedure Clear();` | *(L127)* |
| `public` | `function AddStep(const ATitle: string): Int32;` | *(L128)* |
| `public` | `function StepCount(): Int32;` | *(L129)* |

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

#### class `TFlatToast` *(line 133)*

- **Kế thừa**: `TD2DPaintBox`

```pascal
  TFlatToast = class(TD2DPaintBox)
    private FMessage: string;
    private FVariant: TFlatVariant;
    private FTimerId: UInt64;
    private procedure StopAutoHideTimer();
    private procedure SetVariant(AValue: TFlatVariant);
    protected procedure DoPaint(); override;
    protected procedure DoMouseUp(AButton: TMouseButton; AX: Int32; AY: Int32); override;
    public constructor Create(AOwner: TComponent); override;
    public procedure Destroy(); override;
    public procedure ShowToast(const AMsg: string; AVariant: TFlatVariant = <default>; ADurationMs: Int32 = <default>);
    public procedure HideToast();
    public property MessageText: string read FMessage;
    public property Variant: TFlatVariant read FVariant write SetVariant;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `MessageText` | `string` | `read` |  |
| `Variant` | `TFlatVariant` | `read / write` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `private` | `procedure StopAutoHideTimer();` | *(L138)* |
| `private` | `procedure SetVariant(AValue: TFlatVariant);` | *(L139)* |
| `protected` | `procedure DoPaint(); override;` | *(L141)* |
| `protected` | `procedure DoMouseUp(AButton: TMouseButton; AX: Int32; AY: Int32); override;` | *(L142)* |
| `public` | `constructor Create(AOwner: TComponent); override;` | *(L144)* |
| `public` | `procedure Destroy(); override;` | *(L145)* |
| `public` | `procedure ShowToast(const AMsg: string; AVariant: TFlatVariant = <default>; ADurationMs: Int32 = <default>);` | *(L146)* |
| `public` | `procedure HideToast();` | *(L148)* |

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

- **Archive / Object**: `libflatui.a` | **Target**: `windows-x86_64` | **Types**: 10 | **Consts**: 0 | **Vars**: 0 | **Routines**: 0 | **Source**: `flat.ribbon.pas`
- **Uses**: `SysUtils,gui.win32,gui.classes,gui.graphics,gui.controls,gui.d2d,ui.theme,flat.controls`

> FlatUI Office 2019 Ribbon, CommandBar & StatusStrip (Direct2D / DirectWrite) Components: TFlatRibbon, TFlatCommandBar, TFlatStatusStrip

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

#### record `TRibbonItem` *(line 23)*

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

#### record `TRibbonGroup` *(line 34)*

```pascal
  TRibbonGroup = record
    public Title: string;
    public Items: array of flat.ribbon.TRibbonItem;
    public X1: Float32;
    public X2: Float32;
  end;
```

#### record `TRibbonTab` *(line 40)*

```pascal
  TRibbonTab = record
    public Title: string;
    public Groups: array of flat.ribbon.TRibbonGroup;
    public TabX1: Float32;
    public TabX2: Float32;
  end;
```

#### record `TQatItem` *(line 46)*

```pascal
  TQatItem = record
    public CmdId: Int32;
    public Icon: TFlatIcon;
    public Hint: string;
    public X1: Float32;
    public X2: Float32;
  end;
```

#### class `TFlatRibbon` *(line 53)*

- **Kế thừa**: `TD2DPaintBox`

```pascal
  TFlatRibbon = class(TD2DPaintBox)
    private FFileLabel: string;
    private FShowFileTab: Boolean;
    private FCollapsed: Boolean;
    private FHeaderHeight: Int32;
    private FBodyHeight: Int32;
    private FTabs: array of flat.ribbon.TRibbonTab;
    private FQatItems: array of flat.ribbon.TQatItem;
    private FActiveTab: Int32;
    private FHoverTab: Int32;
    private FHoverQat: Int32;
    private FHoverHint: string;
    private FHoverFile: Boolean;
    private FHoverCollapse: Boolean;
    private FHoverGroupIdx: Int32;
    private FHoverItemIdx: Int32;
    private FPressedGroupIdx: Int32;
    private FPressedItemIdx: Int32;
    private FScrollX: Float32;
    private FContentWidth: Float32;
    private FGeomW: Float32;
    private FGeomDirty: Boolean;
    private FHoverScrollL: Boolean;
    private FHoverScrollR: Boolean;
    private FOnCommand: TRibbonCommandEvent;
    private FOnFileClick: TNotifyEvent;
    private FOnTabChange: TRibbonTabEvent;
    private procedure SyncHeight();
    private procedure SetCollapsed(AValue: Boolean);
    private procedure SetActiveTab(AValue: Int32);
    private procedure ComputeGeometry(W: Float32);
    private procedure HitTest(AX: Int32; AY: Int32; out AOnFile: Boolean; out AOnCollapse: Boolean; out AOnScrollL: Boolean; out AOnScrollR: Boolean; out AQatHit: Int32; out ATabHit: Int32; out AGrpHit: Int32; out AItemHit: Int32);
    protected procedure DoPaint(); override;
    protected procedure DoResize(); override;
    protected procedure DoMouseMove(AX: Int32; AY: Int32); override;
    protected procedure DoMouseDown(AButton: TMouseButton; AX: Int32; AY: Int32); override;
    protected procedure DoMouseUp(AButton: TMouseButton; AX: Int32; AY: Int32); override;
    protected procedure DoMouseLeave(); override;
    protected procedure DoMouseWheel(ADelta: Int32; AX: Int32; AY: Int32); override;
    public constructor Create(AOwner: TComponent); override;
    public procedure Destroy(); override;
    public function CanHandleMouseWheel(): Boolean; override;
    public function AddTab(const ATitle: string): Int32;
    public function AddGroup(ATabIdx: Int32; const ATitle: string): Int32;
    public function AddLargeButton(ATabIdx: Int32; AGroupIdx: Int32; ACmdId: Int32; const ACaption: string; AIcon: TFlatIcon; AIsToggle: Boolean = <default>): Int32;
    public function AddSmallButton(ATabIdx: Int32; AGroupIdx: Int32; ACmdId: Int32; const ACaption: string; AIcon: TFlatIcon; AIsToggle: Boolean = <default>): Int32;
    public procedure SetItemChecked(ACmdId: Int32; AChecked: Boolean);
    public procedure SetItemEnabled(ACmdId: Int32; AEnabled: Boolean);
    public function IsItemChecked(ACmdId: Int32): Boolean;
    public function AddQuickAction(ACmdId: Int32; AIcon: TFlatIcon; const AHint: string = <default>): Int32;
    public function QuickActionCount(): Int32;
    public function TabCount(): Int32;
    public property HoverHint: string read FHoverHint;
    public property FileLabel: string read FFileLabel write FFileLabel;
    public property ShowFileTab: Boolean read FShowFileTab write FShowFileTab;
    public property Collapsed: Boolean read FCollapsed write SetCollapsed;
    public property ActiveTabIndex: Int32 read FActiveTab write SetActiveTab;
    public property OnCommand: TRibbonCommandEvent read FOnCommand write FOnCommand;
    public property OnFileClick: TNotifyEvent read FOnFileClick write FOnFileClick;
    public property OnTabChange: TRibbonTabEvent read FOnTabChange write FOnTabChange;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `HoverHint` | `string` | `read` |  |
| `FileLabel` | `string` | `read / write` |  |
| `ShowFileTab` | `Boolean` | `read / write` |  |
| `Collapsed` | `Boolean` | `read / write` |  |
| `ActiveTabIndex` | `Int32` | `read / write` |  |
| `OnCommand` | `TRibbonCommandEvent` | `read / write` |  |
| `OnFileClick` | `TNotifyEvent` | `read / write` |  |
| `OnTabChange` | `TRibbonTabEvent` | `read / write` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `private` | `procedure SyncHeight();` | *(L81)* |
| `private` | `procedure SetCollapsed(AValue: Boolean);` | *(L82)* |
| `private` | `procedure SetActiveTab(AValue: Int32);` | *(L83)* |
| `private` | `procedure ComputeGeometry(W: Float32);` | *(L84)* |
| `private` | `procedure HitTest(AX: Int32; AY: Int32; out AOnFile: Boolean; out AOnCollapse: Boolean; out AOnScrollL: Boolean; out AOnScrollR: Boolean; out AQatHit: Int32; out ATabHit: Int32; out AGrpHit: Int32; out AItemHit: Int32);` | *(L85)* |
| `protected` | `procedure DoPaint(); override;` | *(L88)* |
| `protected` | `procedure DoResize(); override;` | *(L89)* |
| `protected` | `procedure DoMouseMove(AX: Int32; AY: Int32); override;` | *(L90)* |
| `protected` | `procedure DoMouseDown(AButton: TMouseButton; AX: Int32; AY: Int32); override;` | *(L91)* |
| `protected` | `procedure DoMouseUp(AButton: TMouseButton; AX: Int32; AY: Int32); override;` | *(L92)* |
| `protected` | `procedure DoMouseLeave(); override;` | *(L93)* |
| `protected` | `procedure DoMouseWheel(ADelta: Int32; AX: Int32; AY: Int32); override;` | *(L94)* |
| `public` | `constructor Create(AOwner: TComponent); override;` | *(L96)* |
| `public` | `procedure Destroy(); override;` | *(L97)* |
| `public` | `function CanHandleMouseWheel(): Boolean; override;` | *(L98)* |
| `public` | `function AddTab(const ATitle: string): Int32;` | *(L99)* |
| `public` | `function AddGroup(ATabIdx: Int32; const ATitle: string): Int32;` | *(L100)* |
| `public` | `function AddLargeButton(ATabIdx: Int32; AGroupIdx: Int32; ACmdId: Int32; const ACaption: string; AIcon: TFlatIcon; AIsToggle: Boolean = <default>): Int32;` | *(L101)* |
| `public` | `function AddSmallButton(ATabIdx: Int32; AGroupIdx: Int32; ACmdId: Int32; const ACaption: string; AIcon: TFlatIcon; AIsToggle: Boolean = <default>): Int32;` | *(L103)* |
| `public` | `procedure SetItemChecked(ACmdId: Int32; AChecked: Boolean);` | *(L105)* |
| `public` | `procedure SetItemEnabled(ACmdId: Int32; AEnabled: Boolean);` | *(L106)* |
| `public` | `function IsItemChecked(ACmdId: Int32): Boolean;` | *(L107)* |
| `public` | `function AddQuickAction(ACmdId: Int32; AIcon: TFlatIcon; const AHint: string = <default>): Int32;` | *(L108)* |
| `public` | `function QuickActionCount(): Int32;` | *(L109)* |
| `public` | `function TabCount(): Int32;` | *(L110)* |

**Mẫu sử dụng (`TFlatRibbon`):**
```pascal
uses flat.ribbon;
var
  Obj: TFlatRibbon;
begin
  Obj := TFlatRibbon.Create(AAOwner);
  try
    Obj.FileLabel := '...';
    Res := Obj.CanHandleMouseWheel();
  finally
    Obj.Free();
  end;
end.
```

#### record `TCommandBarItem` *(line 121)*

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

#### class `TFlatCommandBar` *(line 130)*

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

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `OnCommand` | `TRibbonCommandEvent` | `read / write` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `private` | `function HitAction(AX: Int32; AY: Int32): Int32;` | *(L136)* |
| `protected` | `procedure DoPaint(); override;` | *(L138)* |
| `protected` | `procedure DoMouseMove(AX: Int32; AY: Int32); override;` | *(L139)* |
| `protected` | `procedure DoMouseDown(AButton: TMouseButton; AX: Int32; AY: Int32); override;` | *(L140)* |
| `protected` | `procedure DoMouseUp(AButton: TMouseButton; AX: Int32; AY: Int32); override;` | *(L141)* |
| `protected` | `procedure DoMouseLeave(); override;` | *(L142)* |
| `public` | `constructor Create(AOwner: TComponent); override;` | *(L144)* |
| `public` | `procedure Destroy(); override;` | *(L145)* |
| `public` | `function AddAction(ACmdId: Int32; const ACaption: string; AIcon: TFlatIcon; AIsPrimary: Boolean = <default>): Int32;` | *(L146)* |
| `public` | `procedure AddSeparator();` | *(L148)* |
| `public` | `procedure Clear();` | *(L149)* |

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

#### class `TFlatStatusStrip` *(line 153)*

- **Kế thừa**: `TD2DPaintBox`

```pascal
  TFlatStatusStrip = class(TD2DPaintBox)
    private FLeftText: string;
    private FCenterText: string;
    private FRightText: string;
    private FShowZoom: Boolean;
    private FZoomPercent: Int32;
    private FZoomDragging: Boolean;
    private FOnZoomChange: TNotifyEvent;
    private procedure SetLeftText(const AValue: string);
    private procedure SetCenterText(const AValue: string);
    private procedure SetRightText(const AValue: string);
    private procedure SetShowZoom(AValue: Boolean);
    private procedure SetZoomPercent(AValue: Int32);
    private procedure UpdateZoomFromTrackX(AX: Int32);
    protected procedure DoPaint(); override;
    protected procedure DoMouseDown(AButton: TMouseButton; AX: Int32; AY: Int32); override;
    protected procedure DoMouseMove(AX: Int32; AY: Int32); override;
    protected procedure DoMouseUp(AButton: TMouseButton; AX: Int32; AY: Int32); override;
    public constructor Create(AOwner: TComponent); override;
    public procedure Destroy(); override;
    public property LeftText: string read FLeftText write SetLeftText;
    public property CenterText: string read FCenterText write SetCenterText;
    public property RightText: string read FRightText write SetRightText;
    public property ShowZoom: Boolean read FShowZoom write SetShowZoom;
    public property ZoomPercent: Int32 read FZoomPercent write SetZoomPercent;
    public property OnZoomChange: TNotifyEvent read FOnZoomChange write FOnZoomChange;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `LeftText` | `string` | `read / write` |  |
| `CenterText` | `string` | `read / write` |  |
| `RightText` | `string` | `read / write` |  |
| `ShowZoom` | `Boolean` | `read / write` |  |
| `ZoomPercent` | `Int32` | `read / write` |  |
| `OnZoomChange` | `TNotifyEvent` | `read / write` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `private` | `procedure SetLeftText(const AValue: string);` | *(L162)* |
| `private` | `procedure SetCenterText(const AValue: string);` | *(L163)* |
| `private` | `procedure SetRightText(const AValue: string);` | *(L164)* |
| `private` | `procedure SetShowZoom(AValue: Boolean);` | *(L165)* |
| `private` | `procedure SetZoomPercent(AValue: Int32);` | *(L166)* |
| `private` | `procedure UpdateZoomFromTrackX(AX: Int32);` | *(L167)* |
| `protected` | `procedure DoPaint(); override;` | *(L169)* |
| `protected` | `procedure DoMouseDown(AButton: TMouseButton; AX: Int32; AY: Int32); override;` | *(L170)* |
| `protected` | `procedure DoMouseMove(AX: Int32; AY: Int32); override;` | *(L171)* |
| `protected` | `procedure DoMouseUp(AButton: TMouseButton; AX: Int32; AY: Int32); override;` | *(L172)* |
| `public` | `constructor Create(AOwner: TComponent); override;` | *(L174)* |
| `public` | `procedure Destroy(); override;` | *(L175)* |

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

---

## Unit `flat.inputs`

- **Archive / Object**: `libflatui.a` | **Target**: `windows-x86_64` | **Types**: 10 | **Consts**: 0 | **Vars**: 0 | **Routines**: 0 | **Source**: `flat.inputs.pas`
- **Uses**: `SysUtils,gui.win32,gui.classes,gui.graphics,gui.controls,gui.stdctrls,gui.d2d,ui.theme,ui.animate,flat.base,flat.controls`

> FlatUI Theme-Aware Direct2D Input Controls (Office 2019 & Fluent UI) Components: TFlatTextBox, TFlatCheckBox, TFlatRadioButton, TFlatComboBox, TFlatSpinBox, TFlatSegmentedControl, TFlatColorSwatch

### Cây kế thừa Class
```text
TFlatEmbeddedEdit
  `-- TFlatTextInnerEdit
TD2DPaintBox
  `-- TFlatTextBox
TD2DPaintBox
  `-- TFlatCheckBox
TD2DPaintBox
  `-- TFlatRadioButton
TD2DPaintBox
  `-- TFlatComboPopup
TD2DPaintBox
  `-- TFlatComboBox
TD2DPaintBox
  `-- TFlatSpinBox
TD2DPaintBox
  `-- TFlatSegmentedControl
TD2DPaintBox
  `-- TFlatColorSwatch
```

### Kiểu dữ liệu cơ bản (`type`: Alias, Enum, Set, Procedural)
```pascal
type
  TFlatCheckState = (fcsUnchecked, fcsChecked, fcsIndeterminate);
```

#### class `TFlatTextInnerEdit` *(line 26)*

- **Kế thừa**: `TFlatEmbeddedEdit`

```pascal
  TFlatTextInnerEdit = class(TFlatEmbeddedEdit)
    private FOwnerBox: TFlatTextBox;
    protected procedure DoTextChanged(); override;
    protected procedure DoReturnKey(); override;
    public constructor CreateWithOwner(AOwner: TComponent; ABox: TFlatTextBox);
  end;
```

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `protected` | `procedure DoTextChanged(); override;` | *(L30)* |
| `protected` | `procedure DoReturnKey(); override;` | *(L31)* |
| `public` | `constructor CreateWithOwner(AOwner: TComponent; ABox: TFlatTextBox);` | *(L33)* |

**Mẫu sử dụng (`TFlatTextInnerEdit`):**
```pascal
uses flat.inputs;
var
  Obj: TFlatTextInnerEdit;
begin
  Obj := TFlatTextInnerEdit.Create();
  try
  finally
    Obj.Free();
  end;
end.
```

#### class `TFlatTextBox` *(line 36)*

- **Kế thừa**: `TD2DPaintBox`

```pascal
  TFlatTextBox = class(TD2DPaintBox)
    private FEdit: TFlatTextInnerEdit;
    private FPlaceholder: string;
    private FErrorText: string;
    private FIcon: TFlatIcon;
    private FShowClearButton: Boolean;
    private FHoverClear: Boolean;
    private FHover: Boolean;
    private FOnChange: TNotifyEvent;
    private FOnSubmit: TNotifyEvent;
    private function GetBoxText(): string;
    private procedure SetBoxText(const AValue: string);
    private procedure SetPlaceholder(const AValue: string);
    private procedure SetErrorText(const AValue: string);
    private procedure SetIcon(AValue: TFlatIcon);
    private procedure SetShowClearButton(AValue: Boolean);
    private function GetPasswordChar(): string;
    private procedure SetPasswordChar(const AValue: string);
    protected procedure SetAccessibleName(const AValue: string); override;
    protected procedure DoPaint(); override;
    protected procedure DoResize(); override;
    protected procedure DoMouseMove(AX: Int32; AY: Int32); override;
    protected procedure DoMouseLeave(); override;
    protected procedure DoMouseUp(AButton: TMouseButton; AX: Int32; AY: Int32); override;
    protected procedure FireChange();
    protected procedure FireSubmit();
    public constructor Create(AOwner: TComponent); override;
    public procedure Destroy(); override;
    public function GetValidationValue(): string; override;
    public procedure SetValidationError(const AMsg: string); override;
    public procedure Realign(); override;
    public procedure Clear();
    public property Text: string read GetBoxText write SetBoxText;
    public property Placeholder: string read FPlaceholder write SetPlaceholder;
    public property ErrorText: string read FErrorText write SetErrorText;
    public property Icon: TFlatIcon read FIcon write SetIcon;
    public property ShowClearButton: Boolean read FShowClearButton write SetShowClearButton;
    public property PasswordChar: string read GetPasswordChar write SetPasswordChar;
    public property EditControl: TFlatTextInnerEdit read FEdit;
    public property OnChange: TNotifyEvent read FOnChange write FOnChange;
    public property OnSubmit: TNotifyEvent read FOnSubmit write FOnSubmit;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `Text` | `string` | `read / write` |  |
| `Placeholder` | `string` | `read / write` |  |
| `ErrorText` | `string` | `read / write` |  |
| `Icon` | `TFlatIcon` | `read / write` |  |
| `ShowClearButton` | `Boolean` | `read / write` |  |
| `PasswordChar` | `string` | `read / write` |  |
| `EditControl` | `TFlatTextInnerEdit` | `read` |  |
| `OnChange` | `TNotifyEvent` | `read / write` |  |
| `OnSubmit` | `TNotifyEvent` | `read / write` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `private` | `function GetBoxText(): string;` | *(L47)* |
| `private` | `procedure SetBoxText(const AValue: string);` | *(L48)* |
| `private` | `procedure SetPlaceholder(const AValue: string);` | *(L49)* |
| `private` | `procedure SetErrorText(const AValue: string);` | *(L50)* |
| `private` | `procedure SetIcon(AValue: TFlatIcon);` | *(L51)* |
| `private` | `procedure SetShowClearButton(AValue: Boolean);` | *(L52)* |
| `private` | `function GetPasswordChar(): string;` | *(L53)* |
| `private` | `procedure SetPasswordChar(const AValue: string);` | *(L54)* |
| `protected` | `procedure SetAccessibleName(const AValue: string); override;` | *(L56)* |
| `protected` | `procedure DoPaint(); override;` | *(L57)* |
| `protected` | `procedure DoResize(); override;` | *(L58)* |
| `protected` | `procedure DoMouseMove(AX: Int32; AY: Int32); override;` | *(L59)* |
| `protected` | `procedure DoMouseLeave(); override;` | *(L60)* |
| `protected` | `procedure DoMouseUp(AButton: TMouseButton; AX: Int32; AY: Int32); override;` | *(L61)* |
| `protected` | `procedure FireChange();` | *(L62)* |
| `protected` | `procedure FireSubmit();` | *(L63)* |
| `public` | `constructor Create(AOwner: TComponent); override;` | *(L65)* |
| `public` | `procedure Destroy(); override;` | *(L66)* |
| `public` | `function GetValidationValue(): string; override;` | *(L67)* |
| `public` | `procedure SetValidationError(const AMsg: string); override;` | *(L68)* |
| `public` | `procedure Realign(); override;` | *(L69)* |
| `public` | `procedure Clear();` | *(L70)* |

**Mẫu sử dụng (`TFlatTextBox`):**
```pascal
uses flat.inputs;
var
  Obj: TFlatTextBox;
begin
  Obj := TFlatTextBox.Create(AAOwner);
  try
    Obj.Text := '...';
    Res := Obj.GetValidationValue();
  finally
    Obj.Free();
  end;
end.
```

#### class `TFlatCheckBox` *(line 84)*

- **Kế thừa**: `TD2DPaintBox`

```pascal
  TFlatCheckBox = class(TD2DPaintBox)
    private FState: TFlatCheckState;
    private FThreeState: Boolean;
    private FHover: Boolean;
    private FOnChange: TNotifyEvent;
    private function GetChecked(): Boolean;
    private procedure SetChecked(AValue: Boolean);
    private procedure SetState(AValue: TFlatCheckState);
    protected procedure DoPaint(); override;
    protected procedure DoMouseMove(AX: Int32; AY: Int32); override;
    protected procedure DoMouseDown(AButton: TMouseButton; AX: Int32; AY: Int32); override;
    protected procedure DoMouseUp(AButton: TMouseButton; AX: Int32; AY: Int32); override;
    protected procedure DoMouseLeave(); override;
    protected procedure HandleKeyDown(AVKey: UInt16); override;
    protected procedure SetCaption(const AValue: string); override;
    public constructor Create(AOwner: TComponent); override;
    public procedure Destroy(); override;
    public procedure Toggle();
    public property Checked: Boolean read GetChecked write SetChecked;
    public property State: TFlatCheckState read FState write SetState;
    public property ThreeState: Boolean read FThreeState write FThreeState;
    public property OnChange: TNotifyEvent read FOnChange write FOnChange;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `Checked` | `Boolean` | `read / write` |  |
| `State` | `TFlatCheckState` | `read / write` |  |
| `ThreeState` | `Boolean` | `read / write` |  |
| `OnChange` | `TNotifyEvent` | `read / write` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `private` | `function GetChecked(): Boolean;` | *(L90)* |
| `private` | `procedure SetChecked(AValue: Boolean);` | *(L91)* |
| `private` | `procedure SetState(AValue: TFlatCheckState);` | *(L92)* |
| `protected` | `procedure DoPaint(); override;` | *(L94)* |
| `protected` | `procedure DoMouseMove(AX: Int32; AY: Int32); override;` | *(L95)* |
| `protected` | `procedure DoMouseDown(AButton: TMouseButton; AX: Int32; AY: Int32); override;` | *(L96)* |
| `protected` | `procedure DoMouseUp(AButton: TMouseButton; AX: Int32; AY: Int32); override;` | *(L97)* |
| `protected` | `procedure DoMouseLeave(); override;` | *(L98)* |
| `protected` | `procedure HandleKeyDown(AVKey: UInt16); override;` | *(L99)* |
| `protected` | `procedure SetCaption(const AValue: string); override;` | *(L100)* |
| `public` | `constructor Create(AOwner: TComponent); override;` | *(L102)* |
| `public` | `procedure Destroy(); override;` | *(L103)* |
| `public` | `procedure Toggle();` | *(L104)* |

**Mẫu sử dụng (`TFlatCheckBox`):**
```pascal
uses flat.inputs;
var
  Obj: TFlatCheckBox;
begin
  Obj := TFlatCheckBox.Create(AAOwner);
  try
    Obj.Checked := True;
    Obj.Toggle();
  finally
    Obj.Free();
  end;
end.
```

#### class `TFlatRadioButton` *(line 111)*

- **Kế thừa**: `TD2DPaintBox`

```pascal
  TFlatRadioButton = class(TD2DPaintBox)
    private FChecked: Boolean;
    private FGroupIndex: Int32;
    private FHover: Boolean;
    private FOnChange: TNotifyEvent;
    private procedure SetChecked(AValue: Boolean);
    private procedure UncheckSiblings();
    protected procedure DoPaint(); override;
    protected procedure DoMouseMove(AX: Int32; AY: Int32); override;
    protected procedure DoMouseDown(AButton: TMouseButton; AX: Int32; AY: Int32); override;
    protected procedure DoMouseUp(AButton: TMouseButton; AX: Int32; AY: Int32); override;
    protected procedure DoMouseLeave(); override;
    protected procedure HandleKeyDown(AVKey: UInt16); override;
    protected procedure SetCaption(const AValue: string); override;
    public constructor Create(AOwner: TComponent); override;
    public procedure Destroy(); override;
    public property Checked: Boolean read FChecked write SetChecked;
    public property GroupIndex: Int32 read FGroupIndex write FGroupIndex;
    public property OnChange: TNotifyEvent read FOnChange write FOnChange;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `Checked` | `Boolean` | `read / write` |  |
| `GroupIndex` | `Int32` | `read / write` |  |
| `OnChange` | `TNotifyEvent` | `read / write` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `private` | `procedure SetChecked(AValue: Boolean);` | *(L117)* |
| `private` | `procedure UncheckSiblings();` | *(L118)* |
| `protected` | `procedure DoPaint(); override;` | *(L120)* |
| `protected` | `procedure DoMouseMove(AX: Int32; AY: Int32); override;` | *(L121)* |
| `protected` | `procedure DoMouseDown(AButton: TMouseButton; AX: Int32; AY: Int32); override;` | *(L122)* |
| `protected` | `procedure DoMouseUp(AButton: TMouseButton; AX: Int32; AY: Int32); override;` | *(L123)* |
| `protected` | `procedure DoMouseLeave(); override;` | *(L124)* |
| `protected` | `procedure HandleKeyDown(AVKey: UInt16); override;` | *(L125)* |
| `protected` | `procedure SetCaption(const AValue: string); override;` | *(L126)* |
| `public` | `constructor Create(AOwner: TComponent); override;` | *(L128)* |
| `public` | `procedure Destroy(); override;` | *(L129)* |

**Mẫu sử dụng (`TFlatRadioButton`):**
```pascal
uses flat.inputs;
var
  Obj: TFlatRadioButton;
begin
  Obj := TFlatRadioButton.Create(AAOwner);
  try
    Obj.Checked := True;
  finally
    Obj.Free();
  end;
end.
```

#### class `TFlatComboPopup` *(line 137)*

- **Kế thừa**: `TD2DPaintBox`

```pascal
  TFlatComboPopup = class(TD2DPaintBox)
    private FOwnerCombo: TFlatComboBox;
    private FHoverRow: Int32;
    protected procedure GetWindowParams(var AClassName: string; var AExStyle: UInt32; var AStyle: UInt32; var AParentHwnd: Pointer); override;
    protected procedure DoPaint(); override;
    protected procedure DoMouseMove(AX: Int32; AY: Int32); override;
    protected procedure DoMouseUp(AButton: TMouseButton; AX: Int32; AY: Int32); override;
    protected procedure DoMouseLeave(); override;
    public constructor CreateWithOwner(AOwner: TComponent; ACombo: TFlatComboBox);
  end;
```

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `protected` | `procedure GetWindowParams(var AClassName: string; var AExStyle: UInt32; var AStyle: UInt32; var AParentHwnd: Pointer); override;` | *(L142)* |
| `protected` | `procedure DoPaint(); override;` | *(L144)* |
| `protected` | `procedure DoMouseMove(AX: Int32; AY: Int32); override;` | *(L145)* |
| `protected` | `procedure DoMouseUp(AButton: TMouseButton; AX: Int32; AY: Int32); override;` | *(L146)* |
| `protected` | `procedure DoMouseLeave(); override;` | *(L147)* |
| `public` | `constructor CreateWithOwner(AOwner: TComponent; ACombo: TFlatComboBox);` | *(L149)* |

**Mẫu sử dụng (`TFlatComboPopup`):**
```pascal
uses flat.inputs;
var
  Obj: TFlatComboPopup;
begin
  Obj := TFlatComboPopup.Create();
  try
  finally
    Obj.Free();
  end;
end.
```

#### class `TFlatComboBox` *(line 152)*

- **Kế thừa**: `TD2DPaintBox`

```pascal
  TFlatComboBox = class(TD2DPaintBox)
    private FItems: array of string;
    private FItemIndex: Int32;
    private FPlaceholder: string;
    private FHover: Boolean;
    private FOpen: Boolean;
    private FPopup: TFlatComboPopup;
    private FOnChange: TNotifyEvent;
    private procedure SetItemIndex(AValue: Int32);
    private procedure SetPlaceholder(const AValue: string);
    private function GetSelectedText(): string;
    protected procedure DoPaint(); override;
    protected procedure DoMouseMove(AX: Int32; AY: Int32); override;
    protected procedure DoMouseDown(AButton: TMouseButton; AX: Int32; AY: Int32); override;
    protected procedure DoMouseUp(AButton: TMouseButton; AX: Int32; AY: Int32); override;
    protected procedure DoMouseLeave(); override;
    protected procedure HandleKeyDown(AVKey: UInt16); override;
    public constructor Create(AOwner: TComponent); override;
    public procedure Destroy(); override;
    public function AddItem(const AText: string): Int32;
    public procedure Clear();
    public function ItemCount(): Int32;
    public function GetItem(AIndex: Int32): string;
    public procedure DropDown();
    public procedure CloseDropDown();
    public property ItemIndex: Int32 read FItemIndex write SetItemIndex;
    public property SelectedText: string read GetSelectedText;
    public property Placeholder: string read FPlaceholder write SetPlaceholder;
    public property IsDroppedDown: Boolean read FOpen;
    public property OnChange: TNotifyEvent read FOnChange write FOnChange;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `ItemIndex` | `Int32` | `read / write` |  |
| `SelectedText` | `string` | `read` |  |
| `Placeholder` | `string` | `read / write` |  |
| `IsDroppedDown` | `Boolean` | `read` |  |
| `OnChange` | `TNotifyEvent` | `read / write` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `private` | `procedure SetItemIndex(AValue: Int32);` | *(L161)* |
| `private` | `procedure SetPlaceholder(const AValue: string);` | *(L162)* |
| `private` | `function GetSelectedText(): string;` | *(L163)* |
| `protected` | `procedure DoPaint(); override;` | *(L165)* |
| `protected` | `procedure DoMouseMove(AX: Int32; AY: Int32); override;` | *(L166)* |
| `protected` | `procedure DoMouseDown(AButton: TMouseButton; AX: Int32; AY: Int32); override;` | *(L167)* |
| `protected` | `procedure DoMouseUp(AButton: TMouseButton; AX: Int32; AY: Int32); override;` | *(L168)* |
| `protected` | `procedure DoMouseLeave(); override;` | *(L169)* |
| `protected` | `procedure HandleKeyDown(AVKey: UInt16); override;` | *(L170)* |
| `public` | `constructor Create(AOwner: TComponent); override;` | *(L172)* |
| `public` | `procedure Destroy(); override;` | *(L173)* |
| `public` | `function AddItem(const AText: string): Int32;` | *(L174)* |
| `public` | `procedure Clear();` | *(L175)* |
| `public` | `function ItemCount(): Int32;` | *(L176)* |
| `public` | `function GetItem(AIndex: Int32): string;` | *(L177)* |
| `public` | `procedure DropDown();` | *(L178)* |
| `public` | `procedure CloseDropDown();` | *(L179)* |

**Mẫu sử dụng (`TFlatComboBox`):**
```pascal
uses flat.inputs;
var
  Obj: TFlatComboBox;
begin
  Obj := TFlatComboBox.Create(AAOwner);
  try
    Obj.ItemIndex := 0;
    Res := Obj.AddItem('...');
  finally
    Obj.Free();
  end;
end.
```

#### class `TFlatSpinBox` *(line 187)*

- **Kế thừa**: `TD2DPaintBox`

```pascal
  TFlatSpinBox = class(TD2DPaintBox)
    private FMin: Int32;
    private FMax: Int32;
    private FStep: Int32;
    private FValue: Int32;
    private FSuffix: string;
    private FHoverPart: Int32;
    private FOnChange: TNotifyEvent;
    private procedure SetMin(AValue: Int32);
    private procedure SetMax(AValue: Int32);
    private procedure SetValue(AValue: Int32);
    private procedure SetSuffix(const AValue: string);
    private function HitPart(AX: Int32): Int32;
    protected procedure DoPaint(); override;
    protected procedure DoMouseMove(AX: Int32; AY: Int32); override;
    protected procedure DoMouseDown(AButton: TMouseButton; AX: Int32; AY: Int32); override;
    protected procedure DoMouseUp(AButton: TMouseButton; AX: Int32; AY: Int32); override;
    protected procedure DoMouseLeave(); override;
    protected procedure DoMouseWheel(ADelta: Int32; AX: Int32; AY: Int32); override;
    protected procedure HandleKeyDown(AVKey: UInt16); override;
    public constructor Create(AOwner: TComponent); override;
    public procedure Destroy(); override;
    public function CanHandleMouseWheel(): Boolean; override;
    public property MinValue: Int32 read FMin write SetMin;
    public property MaxValue: Int32 read FMax write SetMax;
    public property Step: Int32 read FStep write FStep;
    public property Value: Int32 read FValue write SetValue;
    public property Suffix: string read FSuffix write SetSuffix;
    public property OnChange: TNotifyEvent read FOnChange write FOnChange;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `MinValue` | `Int32` | `read / write` |  |
| `MaxValue` | `Int32` | `read / write` |  |
| `Step` | `Int32` | `read / write` |  |
| `Value` | `Int32` | `read / write` |  |
| `Suffix` | `string` | `read / write` |  |
| `OnChange` | `TNotifyEvent` | `read / write` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `private` | `procedure SetMin(AValue: Int32);` | *(L196)* |
| `private` | `procedure SetMax(AValue: Int32);` | *(L197)* |
| `private` | `procedure SetValue(AValue: Int32);` | *(L198)* |
| `private` | `procedure SetSuffix(const AValue: string);` | *(L199)* |
| `private` | `function HitPart(AX: Int32): Int32;` | *(L200)* |
| `protected` | `procedure DoPaint(); override;` | *(L202)* |
| `protected` | `procedure DoMouseMove(AX: Int32; AY: Int32); override;` | *(L203)* |
| `protected` | `procedure DoMouseDown(AButton: TMouseButton; AX: Int32; AY: Int32); override;` | *(L204)* |
| `protected` | `procedure DoMouseUp(AButton: TMouseButton; AX: Int32; AY: Int32); override;` | *(L205)* |
| `protected` | `procedure DoMouseLeave(); override;` | *(L206)* |
| `protected` | `procedure DoMouseWheel(ADelta: Int32; AX: Int32; AY: Int32); override;` | *(L207)* |
| `protected` | `procedure HandleKeyDown(AVKey: UInt16); override;` | *(L208)* |
| `public` | `constructor Create(AOwner: TComponent); override;` | *(L210)* |
| `public` | `procedure Destroy(); override;` | *(L211)* |
| `public` | `function CanHandleMouseWheel(): Boolean; override;` | *(L212)* |

**Mẫu sử dụng (`TFlatSpinBox`):**
```pascal
uses flat.inputs;
var
  Obj: TFlatSpinBox;
begin
  Obj := TFlatSpinBox.Create(AAOwner);
  try
    Obj.MinValue := 0;
    Res := Obj.CanHandleMouseWheel();
  finally
    Obj.Free();
  end;
end.
```

#### class `TFlatSegmentedControl` *(line 221)*

- **Kế thừa**: `TD2DPaintBox`

```pascal
  TFlatSegmentedControl = class(TD2DPaintBox)
    private FCaptions: array of string;
    private FIcons: array of flat.controls.TFlatIcon;
    private FSelectedIndex: Int32;
    private FHoverIndex: Int32;
    private FPillPos: Float32;
    private FTween: TUiTween;
    private FOnSelect: TFlatNavSelectEvent;
    private procedure SetSelectedIndex(AValue: Int32);
    private procedure HandleTweenStep(AValue: Float32; ADone: Boolean);
    private function HitSegIndex(AX: Int32): Int32;
    protected procedure DoPaint(); override;
    protected procedure DoMouseMove(AX: Int32; AY: Int32); override;
    protected procedure DoMouseDown(AButton: TMouseButton; AX: Int32; AY: Int32); override;
    protected procedure DoMouseUp(AButton: TMouseButton; AX: Int32; AY: Int32); override;
    protected procedure DoMouseLeave(); override;
    protected procedure HandleKeyDown(AVKey: UInt16); override;
    public constructor Create(AOwner: TComponent); override;
    public procedure Destroy(); override;
    public function AddSegment(const ACaption: string; AIcon: TFlatIcon = <default>): Int32;
    public procedure Clear();
    public function SegmentCount(): Int32;
    public function GetSegment(AIndex: Int32): string;
    public property SelectedIndex: Int32 read FSelectedIndex write SetSelectedIndex;
    public property OnSelect: TFlatNavSelectEvent read FOnSelect write FOnSelect;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `SelectedIndex` | `Int32` | `read / write` |  |
| `OnSelect` | `TFlatNavSelectEvent` | `read / write` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `private` | `procedure SetSelectedIndex(AValue: Int32);` | *(L230)* |
| `private` | `procedure HandleTweenStep(AValue: Float32; ADone: Boolean);` | *(L231)* |
| `private` | `function HitSegIndex(AX: Int32): Int32;` | *(L232)* |
| `protected` | `procedure DoPaint(); override;` | *(L234)* |
| `protected` | `procedure DoMouseMove(AX: Int32; AY: Int32); override;` | *(L235)* |
| `protected` | `procedure DoMouseDown(AButton: TMouseButton; AX: Int32; AY: Int32); override;` | *(L236)* |
| `protected` | `procedure DoMouseUp(AButton: TMouseButton; AX: Int32; AY: Int32); override;` | *(L237)* |
| `protected` | `procedure DoMouseLeave(); override;` | *(L238)* |
| `protected` | `procedure HandleKeyDown(AVKey: UInt16); override;` | *(L239)* |
| `public` | `constructor Create(AOwner: TComponent); override;` | *(L241)* |
| `public` | `procedure Destroy(); override;` | *(L242)* |
| `public` | `function AddSegment(const ACaption: string; AIcon: TFlatIcon = <default>): Int32;` | *(L243)* |
| `public` | `procedure Clear();` | *(L244)* |
| `public` | `function SegmentCount(): Int32;` | *(L245)* |
| `public` | `function GetSegment(AIndex: Int32): string;` | *(L246)* |

**Mẫu sử dụng (`TFlatSegmentedControl`):**
```pascal
uses flat.inputs;
var
  Obj: TFlatSegmentedControl;
begin
  Obj := TFlatSegmentedControl.Create(AAOwner);
  try
    Obj.SelectedIndex := 0;
    Res := Obj.AddSegment('...', AAIcon);
  finally
    Obj.Free();
  end;
end.
```

#### class `TFlatColorSwatch` *(line 251)*

- **Kế thừa**: `TD2DPaintBox`

```pascal
  TFlatColorSwatch = class(TD2DPaintBox)
    private FColors: array[0..15] of UInt32;
    private FSelectedColor: TColor;
    private FHoverIdx: Int32;
    private FOnChange: TNotifyEvent;
    private procedure SetSelectedColor(AValue: TColor);
    private procedure CalcSwatchGrid(W: Float32; H: Float32; out Cols: Int32; out Rows: Int32; out CellSz: Float32; out StepX: Float32; out StepY: Float32; out StartX: Float32; out StartY: Float32);
    private function HitCell(AX: Int32; AY: Int32): Int32;
    protected procedure DoPaint(); override;
    protected procedure DoMouseMove(AX: Int32; AY: Int32); override;
    protected procedure DoMouseUp(AButton: TMouseButton; AX: Int32; AY: Int32); override;
    protected procedure DoMouseLeave(); override;
    public constructor Create(AOwner: TComponent); override;
    public procedure Destroy(); override;
    public function ColorCount(): Int32;
    public function GetColorAt(AIndex: Int32): TColor;
    public property SelectedColor: TColor read FSelectedColor write SetSelectedColor;
    public property OnChange: TNotifyEvent read FOnChange write FOnChange;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `SelectedColor` | `TColor` | `read / write` |  |
| `OnChange` | `TNotifyEvent` | `read / write` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `private` | `procedure SetSelectedColor(AValue: TColor);` | *(L257)* |
| `private` | `procedure CalcSwatchGrid(W: Float32; H: Float32; out Cols: Int32; out Rows: Int32; out CellSz: Float32; out StepX: Float32; out StepY: Float32; out StartX: Float32; out StartY: Float32);` | *(L258)* |
| `private` | `function HitCell(AX: Int32; AY: Int32): Int32;` | *(L260)* |
| `protected` | `procedure DoPaint(); override;` | *(L262)* |
| `protected` | `procedure DoMouseMove(AX: Int32; AY: Int32); override;` | *(L263)* |
| `protected` | `procedure DoMouseUp(AButton: TMouseButton; AX: Int32; AY: Int32); override;` | *(L264)* |
| `protected` | `procedure DoMouseLeave(); override;` | *(L265)* |
| `public` | `constructor Create(AOwner: TComponent); override;` | *(L267)* |
| `public` | `procedure Destroy(); override;` | *(L268)* |
| `public` | `function ColorCount(): Int32;` | *(L269)* |
| `public` | `function GetColorAt(AIndex: Int32): TColor;` | *(L270)* |

**Mẫu sử dụng (`TFlatColorSwatch`):**
```pascal
uses flat.inputs;
var
  Obj: TFlatColorSwatch;
begin
  Obj := TFlatColorSwatch.Create(AAOwner);
  try
    { Obj.SelectedColor: TColor }
    Res := Obj.ColorCount();
  finally
    Obj.Free();
  end;
end.
```

---

## Unit `flat.overlays`

- **Archive / Object**: `libflatui.a` | **Target**: `windows-x86_64` | **Types**: 7 | **Consts**: 0 | **Vars**: 0 | **Routines**: 0 | **Source**: `flat.overlays.pas`
- **Uses**: `SysUtils,gui.win32,gui.classes,gui.graphics,gui.controls,gui.d2d,ui.theme,flat.base,flat.controls,flat.nav,flat.ribbon`

> FlatUI Overlays & Feedback — Direct2D InfoBar, PopupMenu, ChipBar & Avatar Components: TFlatInfoBar, TFlatPopupMenu, TFlatChipBar, TFlatAvatar

### Cây kế thừa Class
```text
TD2DPaintBox
  `-- TFlatInfoBar
TD2DPaintBox
  `-- TFlatMenuPopupWin
TComponent
  `-- TFlatPopupMenu
TD2DPaintBox
  `-- TFlatChipBar
TD2DPaintBox
  `-- TFlatAvatar
```

#### class `TFlatInfoBar` *(line 23)*

- **Kế thừa**: `TD2DPaintBox`

```pascal
  TFlatInfoBar = class(TD2DPaintBox)
    private FSeverity: TFlatVariant;
    private FTitle: string;
    private FMessageText: string;
    private FActionCaption: string;
    private FClosable: Boolean;
    private FDismissed: Boolean;
    private FHoverBtn: Int32;
    private FOnAction: TNotifyEvent;
    private FOnClose: TNotifyEvent;
    private procedure SetSeverity(AValue: TFlatVariant);
    private procedure SetTitle(const AValue: string);
    private procedure SetMessageText(const AValue: string);
    private procedure SetActionCaption(const AValue: string);
    private procedure SetDismissed(AValue: Boolean);
    private function HitButton(AX: Int32): Int32;
    protected procedure DoPaint(); override;
    protected procedure DoMouseMove(AX: Int32; AY: Int32); override;
    protected procedure DoMouseUp(AButton: TMouseButton; AX: Int32; AY: Int32); override;
    protected procedure DoMouseLeave(); override;
    public constructor Create(AOwner: TComponent); override;
    public procedure Destroy(); override;
    public procedure ShowInfo(const ATitle: string; const AMsg: string; ASeverity: TFlatVariant = <default>);
    public property Severity: TFlatVariant read FSeverity write SetSeverity;
    public property Title: string read FTitle write SetTitle;
    public property MessageText: string read FMessageText write SetMessageText;
    public property ActionCaption: string read FActionCaption write SetActionCaption;
    public property Closable: Boolean read FClosable write FClosable;
    public property Dismissed: Boolean read FDismissed write SetDismissed;
    public property OnAction: TNotifyEvent read FOnAction write FOnAction;
    public property OnClose: TNotifyEvent read FOnClose write FOnClose;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `Severity` | `TFlatVariant` | `read / write` |  |
| `Title` | `string` | `read / write` |  |
| `MessageText` | `string` | `read / write` |  |
| `ActionCaption` | `string` | `read / write` |  |
| `Closable` | `Boolean` | `read / write` |  |
| `Dismissed` | `Boolean` | `read / write` |  |
| `OnAction` | `TNotifyEvent` | `read / write` |  |
| `OnClose` | `TNotifyEvent` | `read / write` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `private` | `procedure SetSeverity(AValue: TFlatVariant);` | *(L34)* |
| `private` | `procedure SetTitle(const AValue: string);` | *(L35)* |
| `private` | `procedure SetMessageText(const AValue: string);` | *(L36)* |
| `private` | `procedure SetActionCaption(const AValue: string);` | *(L37)* |
| `private` | `procedure SetDismissed(AValue: Boolean);` | *(L38)* |
| `private` | `function HitButton(AX: Int32): Int32;` | *(L39)* |
| `protected` | `procedure DoPaint(); override;` | *(L41)* |
| `protected` | `procedure DoMouseMove(AX: Int32; AY: Int32); override;` | *(L42)* |
| `protected` | `procedure DoMouseUp(AButton: TMouseButton; AX: Int32; AY: Int32); override;` | *(L43)* |
| `protected` | `procedure DoMouseLeave(); override;` | *(L44)* |
| `public` | `constructor Create(AOwner: TComponent); override;` | *(L46)* |
| `public` | `procedure Destroy(); override;` | *(L47)* |
| `public` | `procedure ShowInfo(const ATitle: string; const AMsg: string; ASeverity: TFlatVariant = <default>);` | *(L48)* |

**Mẫu sử dụng (`TFlatInfoBar`):**
```pascal
uses flat.overlays;
var
  Obj: TFlatInfoBar;
begin
  Obj := TFlatInfoBar.Create(AAOwner);
  try
    { Obj.Severity: TFlatVariant }
    Obj.ShowInfo('...', '...', AASeverity);
  finally
    Obj.Free();
  end;
end.
```

#### record `TFlatMenuItemRec` *(line 59)*

```pascal
  TFlatMenuItemRec = record
    public CmdId: Int32;
    public Caption: string;
    public Shortcut: string;
    public Icon: TFlatIcon;
    public IsSeparator: Boolean;
    public Y1: Float32;
    public Y2: Float32;
  end;
```

#### class `TFlatMenuPopupWin` *(line 70)*

- **Kế thừa**: `TD2DPaintBox`

```pascal
  TFlatMenuPopupWin = class(TD2DPaintBox)
    private FOwnerMenu: TFlatPopupMenu;
    private FHoverIdx: Int32;
    protected procedure GetWindowParams(var AClassName: string; var AExStyle: UInt32; var AStyle: UInt32; var AParentHwnd: Pointer); override;
    protected procedure DoPaint(); override;
    protected procedure DoMouseMove(AX: Int32; AY: Int32); override;
    protected procedure DoMouseUp(AButton: TMouseButton; AX: Int32; AY: Int32); override;
    protected procedure DoMouseLeave(); override;
    public constructor CreateWithOwner(AOwner: TComponent; AMenu: TFlatPopupMenu);
  end;
```

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `protected` | `procedure GetWindowParams(var AClassName: string; var AExStyle: UInt32; var AStyle: UInt32; var AParentHwnd: Pointer); override;` | *(L75)* |
| `protected` | `procedure DoPaint(); override;` | *(L77)* |
| `protected` | `procedure DoMouseMove(AX: Int32; AY: Int32); override;` | *(L78)* |
| `protected` | `procedure DoMouseUp(AButton: TMouseButton; AX: Int32; AY: Int32); override;` | *(L79)* |
| `protected` | `procedure DoMouseLeave(); override;` | *(L80)* |
| `public` | `constructor CreateWithOwner(AOwner: TComponent; AMenu: TFlatPopupMenu);` | *(L82)* |

**Mẫu sử dụng (`TFlatMenuPopupWin`):**
```pascal
uses flat.overlays;
var
  Obj: TFlatMenuPopupWin;
begin
  Obj := TFlatMenuPopupWin.Create();
  try
  finally
    Obj.Free();
  end;
end.
```

#### class `TFlatPopupMenu` *(line 85)*

- **Kế thừa**: `TComponent`

```pascal
  TFlatPopupMenu = class(TComponent)
    private FItems: array of flat.overlays.TFlatMenuItemRec;
    private FWin: TFlatMenuPopupWin;
    private FVisibleMenu: Boolean;
    private FOnCommand: TRibbonCommandEvent;
    public constructor Create(AOwner: TComponent); override;
    public procedure Destroy(); override;
    public function AddItem(ACmdId: Int32; const ACaption: string; AIcon: TFlatIcon = <default>; const AShortcut: string = <default>): Int32;
    public procedure AddSeparator();
    public procedure Clear();
    public function ItemCount(): Int32;
    public procedure Popup(AScreenX: Int32; AScreenY: Int32);
    public procedure HideMenu();
    public procedure TriggerCommand(ACmdId: Int32);
    public property IsOpen: Boolean read FVisibleMenu;
    public property OnCommand: TRibbonCommandEvent read FOnCommand write FOnCommand;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `IsOpen` | `Boolean` | `read` |  |
| `OnCommand` | `TRibbonCommandEvent` | `read / write` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `public` | `constructor Create(AOwner: TComponent); override;` | *(L92)* |
| `public` | `procedure Destroy(); override;` | *(L93)* |
| `public` | `function AddItem(ACmdId: Int32; const ACaption: string; AIcon: TFlatIcon = <default>; const AShortcut: string = <default>): Int32;` | *(L94)* |
| `public` | `procedure AddSeparator();` | *(L96)* |
| `public` | `procedure Clear();` | *(L97)* |
| `public` | `function ItemCount(): Int32;` | *(L98)* |
| `public` | `procedure Popup(AScreenX: Int32; AScreenY: Int32);` | *(L99)* |
| `public` | `procedure HideMenu();` | *(L100)* |
| `public` | `procedure TriggerCommand(ACmdId: Int32);` | *(L101)* |

**Mẫu sử dụng (`TFlatPopupMenu`):**
```pascal
uses flat.overlays;
var
  Obj: TFlatPopupMenu;
begin
  Obj := TFlatPopupMenu.Create(AAOwner);
  try
    { Obj.OnCommand: TRibbonCommandEvent }
    Res := Obj.AddItem(0, '...', AAIcon, '...');
  finally
    Obj.Free();
  end;
end.
```

#### record `TFlatChipEntry` *(line 106)*

```pascal
  TFlatChipEntry = record
    public Caption: string;
    public Variant: TFlatVariant;
    public X1: Float32;
    public Y1: Float32;
    public X2: Float32;
    public Y2: Float32;
    public CloseX1: Float32;
  end;
```

#### class `TFlatChipBar` *(line 112)*

- **Kế thừa**: `TD2DPaintBox`

```pascal
  TFlatChipBar = class(TD2DPaintBox)
    private FChips: array of flat.overlays.TFlatChipEntry;
    private FHoverClose: Int32;
    private FScrollY: Int32;
    private FContentH: Int32;
    private FOnRemove: TFlatNavSelectEvent;
    private procedure ComputeLayout();
    private procedure ClampScroll();
    private function HitCloseBtn(AX: Int32; AY: Int32): Int32;
    protected procedure DoPaint(); override;
    protected procedure DoResize(); override;
    protected procedure DoMouseMove(AX: Int32; AY: Int32); override;
    protected procedure DoMouseUp(AButton: TMouseButton; AX: Int32; AY: Int32); override;
    protected procedure DoMouseLeave(); override;
    protected procedure DoMouseWheel(ADelta: Int32; AX: Int32; AY: Int32); override;
    public constructor Create(AOwner: TComponent); override;
    public procedure Destroy(); override;
    public function CanHandleMouseWheel(): Boolean; override;
    public function AddChip(const ALabel: string; AVariant: TFlatVariant = <default>): Int32;
    public procedure RemoveChip(AIndex: Int32);
    public procedure Clear();
    public function ChipCount(): Int32;
    public function GetChip(AIndex: Int32): string;
    public property OnRemove: TFlatNavSelectEvent read FOnRemove write FOnRemove;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `OnRemove` | `TFlatNavSelectEvent` | `read / write` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `private` | `procedure ComputeLayout();` | *(L119)* |
| `private` | `procedure ClampScroll();` | *(L120)* |
| `private` | `function HitCloseBtn(AX: Int32; AY: Int32): Int32;` | *(L121)* |
| `protected` | `procedure DoPaint(); override;` | *(L123)* |
| `protected` | `procedure DoResize(); override;` | *(L124)* |
| `protected` | `procedure DoMouseMove(AX: Int32; AY: Int32); override;` | *(L125)* |
| `protected` | `procedure DoMouseUp(AButton: TMouseButton; AX: Int32; AY: Int32); override;` | *(L126)* |
| `protected` | `procedure DoMouseLeave(); override;` | *(L127)* |
| `protected` | `procedure DoMouseWheel(ADelta: Int32; AX: Int32; AY: Int32); override;` | *(L128)* |
| `public` | `constructor Create(AOwner: TComponent); override;` | *(L130)* |
| `public` | `procedure Destroy(); override;` | *(L131)* |
| `public` | `function CanHandleMouseWheel(): Boolean; override;` | *(L132)* |
| `public` | `function AddChip(const ALabel: string; AVariant: TFlatVariant = <default>): Int32;` | *(L133)* |
| `public` | `procedure RemoveChip(AIndex: Int32);` | *(L134)* |
| `public` | `procedure Clear();` | *(L135)* |
| `public` | `function ChipCount(): Int32;` | *(L136)* |
| `public` | `function GetChip(AIndex: Int32): string;` | *(L137)* |

**Mẫu sử dụng (`TFlatChipBar`):**
```pascal
uses flat.overlays;
var
  Obj: TFlatChipBar;
begin
  Obj := TFlatChipBar.Create(AAOwner);
  try
    { Obj.OnRemove: TFlatNavSelectEvent }
    Res := Obj.CanHandleMouseWheel();
  finally
    Obj.Free();
  end;
end.
```

#### class `TFlatAvatar` *(line 141)*

- **Kế thừa**: `TD2DPaintBox`

```pascal
  TFlatAvatar = class(TD2DPaintBox)
    private FInitials: string;
    private FAvatarColor: TColor;
    private FShowStatusDot: Boolean;
    private FStatusColor: TColor;
    private procedure SetInitials(const AValue: string);
    private procedure SetAvatarColor(AValue: TColor);
    private procedure SetShowStatusDot(AValue: Boolean);
    private procedure SetStatusColor(AValue: TColor);
    protected procedure DoPaint(); override;
    public constructor Create(AOwner: TComponent); override;
    public procedure Destroy(); override;
    public property Initials: string read FInitials write SetInitials;
    public property AvatarColor: TColor read FAvatarColor write SetAvatarColor;
    public property ShowStatusDot: Boolean read FShowStatusDot write SetShowStatusDot;
    public property StatusColor: TColor read FStatusColor write SetStatusColor;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `Initials` | `string` | `read / write` |  |
| `AvatarColor` | `TColor` | `read / write` |  |
| `ShowStatusDot` | `Boolean` | `read / write` |  |
| `StatusColor` | `TColor` | `read / write` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `private` | `procedure SetInitials(const AValue: string);` | *(L147)* |
| `private` | `procedure SetAvatarColor(AValue: TColor);` | *(L148)* |
| `private` | `procedure SetShowStatusDot(AValue: Boolean);` | *(L149)* |
| `private` | `procedure SetStatusColor(AValue: TColor);` | *(L150)* |
| `protected` | `procedure DoPaint(); override;` | *(L152)* |
| `public` | `constructor Create(AOwner: TComponent); override;` | *(L154)* |
| `public` | `procedure Destroy(); override;` | *(L155)* |

**Mẫu sử dụng (`TFlatAvatar`):**
```pascal
uses flat.overlays;
var
  Obj: TFlatAvatar;
begin
  Obj := TFlatAvatar.Create(AAOwner);
  try
    Obj.Initials := '...';
  finally
    Obj.Free();
  end;
end.
```

---

## Unit `flat.lists`

- **Archive / Object**: `libflatui.a` | **Target**: `windows-x86_64` | **Types**: 14 | **Consts**: 0 | **Vars**: 0 | **Routines**: 0 | **Source**: `flat.lists.pas`
- **Uses**: `SysUtils,Data.Sqlite,gui.win32,gui.classes,gui.graphics,gui.controls,gui.d2d,ui.theme,flat.base,flat.controls`

> FlatUI Lists & Data Views — Direct2D Theme-Aware DataGrid, ListBox & TreeView Components: TFlatDataGrid (TFlatTable), TFlatListBox, TFlatTreeView

### Cây kế thừa Class
```text
TD2DPaintBox
  `-- TFlatDataGrid
TD2DPaintBox
  `-- TFlatListBox
TD2DPaintBox
  `-- TFlatTreeView
```

### Kiểu dữ liệu cơ bản (`type`: Alias, Enum, Set, Procedural)
```pascal
type
  TFlatColKind = (fckText, fckNumber, fckBadge, fckProgress);
  TFlatRowSelectEvent = procedure(Sender: TObject; ARow: Int32) of object;
  TFlatCellClickEvent = procedure(Sender: TObject; ARow: Int32; ACol: Int32) of object;
  TFlatSortEvent = procedure(Sender: TObject; ACol: Int32; AAscending: Boolean) of object;
  TFlatTable = TFlatDataGrid;
```

#### record `TFlatGridColumn` *(line 28)*

```pascal
  TFlatGridColumn = record
    public Title: string;
    public Width: Int32;
    public Kind: TFlatColKind;
    public Align: TD2DTextAlign;
  end;
```

#### record `TFlatGridCell` *(line 35)*

```pascal
  TFlatGridCell = record
    public Text: string;
    public HasBadge: Boolean;
    public BadgeVariant: TFlatVariant;
  end;
```

#### record `TFlatGridRow` *(line 41)*

```pascal
  TFlatGridRow = record
    public Cells: array of flat.lists.TFlatGridCell;
    public Tag: Int64;
  end;
```

#### class `TFlatDataGrid` *(line 46)*

- **Kế thừa**: `TD2DPaintBox`

```pascal
  TFlatDataGrid = class(TD2DPaintBox)
    private FCols: array of flat.lists.TFlatGridColumn;
    private FRows: array of flat.lists.TFlatGridRow;
    private FViewMap: array of Int32;
    private FFilterText: string;
    private FSelectedRow: Int32;
    private FSelectedCol: Int32;
    private FHoverVisRow: Int32;
    private FSortColumn: Int32;
    private FSortAscending: Boolean;
    private FZebraStripes: Boolean;
    private FHeaderHeight: Int32;
    private FRowHeight: Int32;
    private FScrollY: Int32;
    private FScrollDragging: Boolean;
    private FScrollHot: Boolean;
    private FScrollDragStartY: Int32;
    private FScrollDragStartPos: Int32;
    private FEmptyText: string;
    private FAutoFitColumns: Boolean;
    private FColX: array of Float32;
    private FColWs: array of Float32;
    private FOnSelectRow: TFlatRowSelectEvent;
    private FOnCellClick: TFlatCellClickEvent;
    private FOnSort: TFlatSortEvent;
    private procedure RebuildViewMap();
    private procedure ClampScroll();
    private procedure EnsureVisRowVisible(AVisRow: Int32);
    private procedure ComputeColumnLayout(W: Float32);
    private procedure SetFilterText(const AValue: string);
    private procedure SetSelectedRow(AValue: Int32);
    private procedure SetZebraStripes(AValue: Boolean);
    private procedure SetHeaderHeight(AValue: Int32);
    private procedure SetRowHeight(AValue: Int32);
    private procedure SetEmptyText(const AValue: string);
    private procedure SetAutoFitColumns(AValue: Boolean);
    private function HitColAtX(AX: Int32): Int32;
    private function FindVisIndexOfRow(ABackRow: Int32): Int32;
    private function CompareRows(ARowA: Int32; ARowB: Int32; ACol: Int32): Int32;
    protected procedure DoPaint(); override;
    protected procedure DoResize(); override;
    protected procedure DoMouseMove(AX: Int32; AY: Int32); override;
    protected procedure DoMouseDown(AButton: TMouseButton; AX: Int32; AY: Int32); override;
    protected procedure DoMouseUp(AButton: TMouseButton; AX: Int32; AY: Int32); override;
    protected procedure DoMouseLeave(); override;
    protected procedure DoMouseWheel(ADelta: Int32; AX: Int32; AY: Int32); override;
    protected procedure HandleCaptureChanged(); override;
    protected procedure HandleKeyDown(AVKey: UInt16); override;
    public constructor Create(AOwner: TComponent); override;
    public procedure Destroy(); override;
    public function CanHandleMouseWheel(): Boolean; override;
    public function AddColumn(const ATitle: string; AWidth: Int32 = <default>; AKind: TFlatColKind = <default>; AAlign: TD2DTextAlign = <default>): Int32;
    public procedure ClearColumns();
    public function ColumnCount(): Int32;
    public function AddRow(const ACells: array of string; ATag: Int64 = <default>): Int32;
    public procedure ClearRows();
    public function RowCount(): Int32;
    public function VisibleRowCount(): Int32;
    public function GetVisibleRow(AVisIdx: Int32): Int32;
    public function GetCell(ARow: Int32; ACol: Int32): string;
    public procedure SetCell(ARow: Int32; ACol: Int32; const AVal: string);
    public procedure SetCellBadge(ARow: Int32; ACol: Int32; const AText: string; AVariant: TFlatVariant = <default>);
    public procedure SetRowTag(ARow: Int32; ATag: Int64);
    public function GetRowTag(ARow: Int32): Int64;
    public procedure SortByColumn(ACol: Int32; AAscending: Boolean);
    public function LoadFromSqlite(ADb: TSqliteDb; const ASql: string): Int32;
    public property FilterText: string read FFilterText write SetFilterText;
    public property SelectedRow: Int32 read FSelectedRow write SetSelectedRow;
    public property SelectedCol: Int32 read FSelectedCol write FSelectedCol;
    public property SortColumn: Int32 read FSortColumn;
    public property SortAscending: Boolean read FSortAscending;
    public property ZebraStripes: Boolean read FZebraStripes write SetZebraStripes;
    public property HeaderHeight: Int32 read FHeaderHeight write SetHeaderHeight;
    public property RowHeight: Int32 read FRowHeight write SetRowHeight;
    public property ScrollY: Int32 read FScrollY;
    public property EmptyText: string read FEmptyText write SetEmptyText;
    public property AutoFitColumns: Boolean read FAutoFitColumns write SetAutoFitColumns;
    public property OnSelectRow: TFlatRowSelectEvent read FOnSelectRow write FOnSelectRow;
    public property OnCellClick: TFlatCellClickEvent read FOnCellClick write FOnCellClick;
    public property OnSort: TFlatSortEvent read FOnSort write FOnSort;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `FilterText` | `string` | `read / write` |  |
| `SelectedRow` | `Int32` | `read / write` |  |
| `SelectedCol` | `Int32` | `read / write` |  |
| `SortColumn` | `Int32` | `read` |  |
| `SortAscending` | `Boolean` | `read` |  |
| `ZebraStripes` | `Boolean` | `read / write` |  |
| `HeaderHeight` | `Int32` | `read / write` |  |
| `RowHeight` | `Int32` | `read / write` |  |
| `ScrollY` | `Int32` | `read` |  |
| `EmptyText` | `string` | `read / write` |  |
| `AutoFitColumns` | `Boolean` | `read / write` |  |
| `OnSelectRow` | `TFlatRowSelectEvent` | `read / write` |  |
| `OnCellClick` | `TFlatCellClickEvent` | `read / write` |  |
| `OnSort` | `TFlatSortEvent` | `read / write` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `private` | `procedure RebuildViewMap();` | *(L72)* |
| `private` | `procedure ClampScroll();` | *(L73)* |
| `private` | `procedure EnsureVisRowVisible(AVisRow: Int32);` | *(L74)* |
| `private` | `procedure ComputeColumnLayout(W: Float32);` | *(L75)* |
| `private` | `procedure SetFilterText(const AValue: string);` | *(L76)* |
| `private` | `procedure SetSelectedRow(AValue: Int32);` | *(L77)* |
| `private` | `procedure SetZebraStripes(AValue: Boolean);` | *(L78)* |
| `private` | `procedure SetHeaderHeight(AValue: Int32);` | *(L79)* |
| `private` | `procedure SetRowHeight(AValue: Int32);` | *(L80)* |
| `private` | `procedure SetEmptyText(const AValue: string);` | *(L81)* |
| `private` | `procedure SetAutoFitColumns(AValue: Boolean);` | *(L82)* |
| `private` | `function HitColAtX(AX: Int32): Int32;` | *(L83)* |
| `private` | `function FindVisIndexOfRow(ABackRow: Int32): Int32;` | *(L84)* |
| `private` | `function CompareRows(ARowA: Int32; ARowB: Int32; ACol: Int32): Int32;` | *(L85)* |
| `protected` | `procedure DoPaint(); override;` | *(L87)* |
| `protected` | `procedure DoResize(); override;` | *(L88)* |
| `protected` | `procedure DoMouseMove(AX: Int32; AY: Int32); override;` | *(L89)* |
| `protected` | `procedure DoMouseDown(AButton: TMouseButton; AX: Int32; AY: Int32); override;` | *(L90)* |
| `protected` | `procedure DoMouseUp(AButton: TMouseButton; AX: Int32; AY: Int32); override;` | *(L91)* |
| `protected` | `procedure DoMouseLeave(); override;` | *(L92)* |
| `protected` | `procedure DoMouseWheel(ADelta: Int32; AX: Int32; AY: Int32); override;` | *(L93)* |
| `protected` | `procedure HandleCaptureChanged(); override;` | *(L94)* |
| `protected` | `procedure HandleKeyDown(AVKey: UInt16); override;` | *(L95)* |
| `public` | `constructor Create(AOwner: TComponent); override;` | *(L97)* |
| `public` | `procedure Destroy(); override;` | *(L98)* |
| `public` | `function CanHandleMouseWheel(): Boolean; override;` | *(L99)* |
| `public` | `function AddColumn(const ATitle: string; AWidth: Int32 = <default>; AKind: TFlatColKind = <default>; AAlign: TD2DTextAlign = <default>): Int32;` | *(L100)* |
| `public` | `procedure ClearColumns();` | *(L102)* |
| `public` | `function ColumnCount(): Int32;` | *(L103)* |
| `public` | `function AddRow(const ACells: array of string; ATag: Int64 = <default>): Int32;` | *(L104)* |
| `public` | `procedure ClearRows();` | *(L105)* |
| `public` | `function RowCount(): Int32;` | *(L106)* |
| `public` | `function VisibleRowCount(): Int32;` | *(L107)* |
| `public` | `function GetVisibleRow(AVisIdx: Int32): Int32;` | *(L108)* |
| `public` | `function GetCell(ARow: Int32; ACol: Int32): string;` | *(L109)* |
| `public` | `procedure SetCell(ARow: Int32; ACol: Int32; const AVal: string);` | *(L110)* |
| `public` | `procedure SetCellBadge(ARow: Int32; ACol: Int32; const AText: string; AVariant: TFlatVariant = <default>);` | *(L111)* |
| `public` | `procedure SetRowTag(ARow: Int32; ATag: Int64);` | *(L112)* |
| `public` | `function GetRowTag(ARow: Int32): Int64;` | *(L113)* |
| `public` | `procedure SortByColumn(ACol: Int32; AAscending: Boolean);` | *(L114)* |
| `public` | `function LoadFromSqlite(ADb: TSqliteDb; const ASql: string): Int32;` | *(L115)* |

**Mẫu sử dụng (`TFlatDataGrid`):**
```pascal
uses flat.lists;
var
  Obj: TFlatDataGrid;
begin
  Obj := TFlatDataGrid.Create(AAOwner);
  try
    Obj.FilterText := '...';
    Res := Obj.CanHandleMouseWheel();
  finally
    Obj.Free();
  end;
end.
```

#### record `TFlatListItemRec` *(line 135)*

```pascal
  TFlatListItemRec = record
    public Title: string;
    public Subtitle: string;
    public Icon: TFlatIcon;
    public Badge: string;
    public BadgeVariant: TFlatVariant;
    public Selected: Boolean;
    public Tag: Int64;
  end;
```

#### class `TFlatListBox` *(line 145)*

- **Kế thừa**: `TD2DPaintBox`

```pascal
  TFlatListBox = class(TD2DPaintBox)
    private FItems: array of flat.lists.TFlatListItemRec;
    private FSelectedIndex: Int32;
    private FHoverIndex: Int32;
    private FMultiSelect: Boolean;
    private FItemHeight: Int32;
    private FScrollY: Int32;
    private FScrollDragging: Boolean;
    private FScrollHot: Boolean;
    private FScrollDragStartY: Int32;
    private FScrollDragStartPos: Int32;
    private FEmptyText: string;
    private FOnSelect: TFlatNavSelectEvent;
    private procedure ClampScroll();
    private procedure EnsureItemVisible(AIndex: Int32);
    private procedure SetSelectedIndex(AValue: Int32);
    private procedure SetMultiSelect(AValue: Boolean);
    private procedure SetItemHeight(AValue: Int32);
    private procedure SetEmptyText(const AValue: string);
    protected procedure DoPaint(); override;
    protected procedure DoResize(); override;
    protected procedure DoMouseMove(AX: Int32; AY: Int32); override;
    protected procedure DoMouseDown(AButton: TMouseButton; AX: Int32; AY: Int32); override;
    protected procedure DoMouseUp(AButton: TMouseButton; AX: Int32; AY: Int32); override;
    protected procedure DoMouseLeave(); override;
    protected procedure DoMouseWheel(ADelta: Int32; AX: Int32; AY: Int32); override;
    protected procedure HandleCaptureChanged(); override;
    protected procedure HandleKeyDown(AVKey: UInt16); override;
    public constructor Create(AOwner: TComponent); override;
    public procedure Destroy(); override;
    public function CanHandleMouseWheel(): Boolean; override;
    public function AddItem(const ATitle: string; const ASubtitle: string = <default>; AIcon: TFlatIcon = <default>; const ABadge: string = <default>; ABadgeVariant: TFlatVariant = <default>; ATag: Int64 = <default>): Int32;
    public procedure Clear();
    public function ItemCount(): Int32;
    public function GetTitle(AIndex: Int32): string;
    public function GetSubtitle(AIndex: Int32): string;
    public function IsSelected(AIndex: Int32): Boolean;
    public procedure SetSelected(AIndex: Int32; AVal: Boolean);
    public function SelectedCount(): Int32;
    public property SelectedIndex: Int32 read FSelectedIndex write SetSelectedIndex;
    public property MultiSelect: Boolean read FMultiSelect write SetMultiSelect;
    public property ItemHeight: Int32 read FItemHeight write SetItemHeight;
    public property ScrollY: Int32 read FScrollY;
    public property EmptyText: string read FEmptyText write SetEmptyText;
    public property OnSelect: TFlatNavSelectEvent read FOnSelect write FOnSelect;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `SelectedIndex` | `Int32` | `read / write` |  |
| `MultiSelect` | `Boolean` | `read / write` |  |
| `ItemHeight` | `Int32` | `read / write` |  |
| `ScrollY` | `Int32` | `read` |  |
| `EmptyText` | `string` | `read / write` |  |
| `OnSelect` | `TFlatNavSelectEvent` | `read / write` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `private` | `procedure ClampScroll();` | *(L159)* |
| `private` | `procedure EnsureItemVisible(AIndex: Int32);` | *(L160)* |
| `private` | `procedure SetSelectedIndex(AValue: Int32);` | *(L161)* |
| `private` | `procedure SetMultiSelect(AValue: Boolean);` | *(L162)* |
| `private` | `procedure SetItemHeight(AValue: Int32);` | *(L163)* |
| `private` | `procedure SetEmptyText(const AValue: string);` | *(L164)* |
| `protected` | `procedure DoPaint(); override;` | *(L166)* |
| `protected` | `procedure DoResize(); override;` | *(L167)* |
| `protected` | `procedure DoMouseMove(AX: Int32; AY: Int32); override;` | *(L168)* |
| `protected` | `procedure DoMouseDown(AButton: TMouseButton; AX: Int32; AY: Int32); override;` | *(L169)* |
| `protected` | `procedure DoMouseUp(AButton: TMouseButton; AX: Int32; AY: Int32); override;` | *(L170)* |
| `protected` | `procedure DoMouseLeave(); override;` | *(L171)* |
| `protected` | `procedure DoMouseWheel(ADelta: Int32; AX: Int32; AY: Int32); override;` | *(L172)* |
| `protected` | `procedure HandleCaptureChanged(); override;` | *(L173)* |
| `protected` | `procedure HandleKeyDown(AVKey: UInt16); override;` | *(L174)* |
| `public` | `constructor Create(AOwner: TComponent); override;` | *(L176)* |
| `public` | `procedure Destroy(); override;` | *(L177)* |
| `public` | `function CanHandleMouseWheel(): Boolean; override;` | *(L178)* |
| `public` | `function AddItem(const ATitle: string; const ASubtitle: string = <default>; AIcon: TFlatIcon = <default>; const ABadge: string = <default>; ABadgeVariant: TFlatVariant = <default>; ATag: Int64 = <default>): Int32;` | *(L179)* |
| `public` | `procedure Clear();` | *(L182)* |
| `public` | `function ItemCount(): Int32;` | *(L183)* |
| `public` | `function GetTitle(AIndex: Int32): string;` | *(L184)* |
| `public` | `function GetSubtitle(AIndex: Int32): string;` | *(L185)* |
| `public` | `function IsSelected(AIndex: Int32): Boolean;` | *(L186)* |
| `public` | `procedure SetSelected(AIndex: Int32; AVal: Boolean);` | *(L187)* |
| `public` | `function SelectedCount(): Int32;` | *(L188)* |

**Mẫu sử dụng (`TFlatListBox`):**
```pascal
uses flat.lists;
var
  Obj: TFlatListBox;
begin
  Obj := TFlatListBox.Create(AAOwner);
  try
    Obj.SelectedIndex := 0;
    Res := Obj.CanHandleMouseWheel();
  finally
    Obj.Free();
  end;
end.
```

#### record `TFlatTreeNodeRec` *(line 198)*

```pascal
  TFlatTreeNodeRec = record
    public Id: Int32;
    public ParentId: Int32;
    public Caption: string;
    public Icon: TFlatIcon;
    public Expanded: Boolean;
    public Badge: string;
    public Tag: Int64;
  end;
```

#### record `TFlatTreeVisRec` *(line 208)*

```pascal
  TFlatTreeVisRec = record
    public NodeIdx: Int32;
    public Depth: Int32;
    public HasChildren: Boolean;
  end;
```

#### class `TFlatTreeView` *(line 214)*

- **Kế thừa**: `TD2DPaintBox`

```pascal
  TFlatTreeView = class(TD2DPaintBox)
    private FNodes: array of flat.lists.TFlatTreeNodeRec;
    private FVisible: array of flat.lists.TFlatTreeVisRec;
    private FSelectedId: Int32;
    private FHoverVisIdx: Int32;
    private FIndentSize: Int32;
    private FRowHeight: Int32;
    private FScrollY: Int32;
    private FScrollDragging: Boolean;
    private FScrollHot: Boolean;
    private FScrollDragStartY: Int32;
    private FScrollDragStartPos: Int32;
    private FOnSelect: TFlatNavSelectEvent;
    private procedure RebuildVisible();
    private procedure ClampScroll();
    private procedure EnsureVisVisible(AVisIdx: Int32);
    private function NodeHasChildren(ANodeId: Int32): Boolean;
    private function FindVisIndex(ANodeId: Int32): Int32;
    private procedure SetSelectedId(AValue: Int32);
    private procedure SetIndentSize(AValue: Int32);
    private procedure SetRowHeight(AValue: Int32);
    protected procedure DoPaint(); override;
    protected procedure DoResize(); override;
    protected procedure DoMouseMove(AX: Int32; AY: Int32); override;
    protected procedure DoMouseDown(AButton: TMouseButton; AX: Int32; AY: Int32); override;
    protected procedure DoMouseUp(AButton: TMouseButton; AX: Int32; AY: Int32); override;
    protected procedure DoMouseLeave(); override;
    protected procedure DoMouseWheel(ADelta: Int32; AX: Int32; AY: Int32); override;
    protected procedure HandleCaptureChanged(); override;
    protected procedure HandleKeyDown(AVKey: UInt16); override;
    public constructor Create(AOwner: TComponent); override;
    public procedure Destroy(); override;
    public function CanHandleMouseWheel(): Boolean; override;
    public function AddNode(AParentId: Int32; const ACaption: string; AIcon: TFlatIcon = <default>; const ABadge: string = <default>; ATag: Int64 = <default>): Int32;
    public procedure Clear();
    public function NodeCount(): Int32;
    public function VisibleCount(): Int32;
    public function GetNodeCaption(ANodeId: Int32): string;
    public function GetNodeTag(ANodeId: Int32): Int64;
    public function IsExpanded(ANodeId: Int32): Boolean;
    public procedure SetExpanded(ANodeId: Int32; AExpanded: Boolean);
    public procedure ToggleExpand(ANodeId: Int32);
    public procedure ExpandAll();
    public procedure CollapseAll();
    public property SelectedId: Int32 read FSelectedId write SetSelectedId;
    public property IndentSize: Int32 read FIndentSize write SetIndentSize;
    public property RowHeight: Int32 read FRowHeight write SetRowHeight;
    public property ScrollY: Int32 read FScrollY;
    public property OnSelect: TFlatNavSelectEvent read FOnSelect write FOnSelect;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `SelectedId` | `Int32` | `read / write` |  |
| `IndentSize` | `Int32` | `read / write` |  |
| `RowHeight` | `Int32` | `read / write` |  |
| `ScrollY` | `Int32` | `read` |  |
| `OnSelect` | `TFlatNavSelectEvent` | `read / write` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `private` | `procedure RebuildVisible();` | *(L228)* |
| `private` | `procedure ClampScroll();` | *(L229)* |
| `private` | `procedure EnsureVisVisible(AVisIdx: Int32);` | *(L230)* |
| `private` | `function NodeHasChildren(ANodeId: Int32): Boolean;` | *(L231)* |
| `private` | `function FindVisIndex(ANodeId: Int32): Int32;` | *(L232)* |
| `private` | `procedure SetSelectedId(AValue: Int32);` | *(L233)* |
| `private` | `procedure SetIndentSize(AValue: Int32);` | *(L234)* |
| `private` | `procedure SetRowHeight(AValue: Int32);` | *(L235)* |
| `protected` | `procedure DoPaint(); override;` | *(L237)* |
| `protected` | `procedure DoResize(); override;` | *(L238)* |
| `protected` | `procedure DoMouseMove(AX: Int32; AY: Int32); override;` | *(L239)* |
| `protected` | `procedure DoMouseDown(AButton: TMouseButton; AX: Int32; AY: Int32); override;` | *(L240)* |
| `protected` | `procedure DoMouseUp(AButton: TMouseButton; AX: Int32; AY: Int32); override;` | *(L241)* |
| `protected` | `procedure DoMouseLeave(); override;` | *(L242)* |
| `protected` | `procedure DoMouseWheel(ADelta: Int32; AX: Int32; AY: Int32); override;` | *(L243)* |
| `protected` | `procedure HandleCaptureChanged(); override;` | *(L244)* |
| `protected` | `procedure HandleKeyDown(AVKey: UInt16); override;` | *(L245)* |
| `public` | `constructor Create(AOwner: TComponent); override;` | *(L247)* |
| `public` | `procedure Destroy(); override;` | *(L248)* |
| `public` | `function CanHandleMouseWheel(): Boolean; override;` | *(L249)* |
| `public` | `function AddNode(AParentId: Int32; const ACaption: string; AIcon: TFlatIcon = <default>; const ABadge: string = <default>; ATag: Int64 = <default>): Int32;` | *(L250)* |
| `public` | `procedure Clear();` | *(L252)* |
| `public` | `function NodeCount(): Int32;` | *(L253)* |
| `public` | `function VisibleCount(): Int32;` | *(L254)* |
| `public` | `function GetNodeCaption(ANodeId: Int32): string;` | *(L255)* |
| `public` | `function GetNodeTag(ANodeId: Int32): Int64;` | *(L256)* |
| `public` | `function IsExpanded(ANodeId: Int32): Boolean;` | *(L257)* |
| `public` | `procedure SetExpanded(ANodeId: Int32; AExpanded: Boolean);` | *(L258)* |
| `public` | `procedure ToggleExpand(ANodeId: Int32);` | *(L259)* |
| `public` | `procedure ExpandAll();` | *(L260)* |
| `public` | `procedure CollapseAll();` | *(L261)* |

**Mẫu sử dụng (`TFlatTreeView`):**
```pascal
uses flat.lists;
var
  Obj: TFlatTreeView;
begin
  Obj := TFlatTreeView.Create(AAOwner);
  try
    Obj.SelectedId := 0;
    Res := Obj.CanHandleMouseWheel();
  finally
    Obj.Free();
  end;
end.
```

