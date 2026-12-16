# Tài liệu Tham chiếu API SDK Pascal Windows x64

> Tạo tự động bởi `libinfo 1.2.0` trực tiếp từ metadata `.blaise.iface` (không cần mã nguồn `.pas`).

- **Tổng số Archive**: 1 | **Tổng số Unit**: 4

## Mục lục nhanh
| Archive | Unit | Types | Consts | Vars | Routines |
|---|---|---:|---:|---:|---:|
| `libcoreui.a` | [ui.theme](#unit-ui-theme) | 4 | 0 | 0 | 20 |
| `libcoreui.a` | [ui.layout](#unit-ui-layout) | 20 | 0 | 0 | 3 |
| `libcoreui.a` | [ui.animate](#unit-ui-animate) | 6 | 0 | 0 | 8 |
| `libcoreui.a` | [ui.widgets](#unit-ui-widgets) | 4 | 0 | 0 | 0 |

---

## Unit `ui.theme`

- **Archive / Object**: `libcoreui.a` | **Target**: `windows-x86_64` | **Types**: 4 | **Consts**: 0 | **Vars**: 0 | **Routines**: 20
- **Uses**: `gui.win32,gui.classes,gui.graphics,gui.controls,gui.d2d`

### Cây kế thừa Class
```text
TObject
  `-- TUiThemeSub
TObject
  `-- TUiThemeManager
```

### Kiểu dữ liệu cơ bản (`type`: Alias, Enum, Set, Procedural)
```pascal
type
  TUiThemeKind = (utLight, utDark, utNord, utHighContrast, utOfficeColorful, utOfficeDarkGray, utOfficeBlack, utOfficeWhite);
```

#### record `TUiTheme`

```pascal
  TUiTheme = record
    public Kind: TUiThemeKind;
    public Name: string;
    public Background: TColor;
    public Surface: TColor;
    public SurfaceAlt: TColor;
    public SurfaceHover: TColor;
    public Border: TColor;
    public TextPrimary: TColor;
    public TextSecondary: TColor;
    public TextOnAccent: TColor;
    public Primary: TColor;
    public PrimaryHover: TColor;
    public PrimaryActive: TColor;
    public Success: TColor;
    public Warning: TColor;
    public Danger: TColor;
    public FocusRing: TColor;
    public RibbonHeaderBg: TColor;
    public RibbonBg: TColor;
    public RibbonGroupBorder: TColor;
    public StatusBarBg: TColor;
    public StatusBarText: TColor;
    public AccentSubtle: TColor;
    public ShadowAlpha: UInt8;
    public Radius: Int32;
    public FontName: string;
    public FontSize: Int32;
  end;
```

#### class `TUiThemeSub`

- **Kế thừa**: `TObject`

```pascal
  TUiThemeSub = class
    public Ctrl: TWinControl;
  end;
```

**Mẫu sử dụng (`TUiThemeSub`):**
```pascal
uses ui.theme;
var
  Obj: TUiThemeSub;
begin
  Obj := TUiThemeSub.Create();
  try
  finally
    Obj.Free();
  end;
end.
```

#### class `TUiThemeManager`

- **Kế thừa**: `TObject`

```pascal
  TUiThemeManager = class
    private FCurrent: TUiTheme;
    private FSubs: array of ui.theme.TUiThemeSub;
    private FOnChangeList: array of TNotifyEvent;
    private procedure CompactSubs();
    public constructor Create();
    public procedure Destroy(); override;
    public procedure ApplyPreset(AKind: TUiThemeKind);
    public procedure SetTheme(const ATheme: TUiTheme);
    public procedure SubscribeControl(ACtrl: TWinControl);
    public procedure UnsubscribeControl(ACtrl: TWinControl);
    public procedure Subscribe(AHandler: TNotifyEvent);
    public procedure Unsubscribe(AHandler: TNotifyEvent);
    public procedure NotifyAll();
    public procedure ApplyToTree(ARoot: TWinControl);
    public property Current: TUiTheme read FCurrent;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `Current` | `TUiTheme` | `read` |

| Phạm vi | Phương thức |
|---|---|
| `private` | `procedure CompactSubs();` |
| `public` | `constructor Create();` |
| `public` | `procedure Destroy(); override;` |
| `public` | `procedure ApplyPreset(AKind: TUiThemeKind);` |
| `public` | `procedure SetTheme(const ATheme: TUiTheme);` |
| `public` | `procedure SubscribeControl(ACtrl: TWinControl);` |
| `public` | `procedure UnsubscribeControl(ACtrl: TWinControl);` |
| `public` | `procedure Subscribe(AHandler: TNotifyEvent);` |
| `public` | `procedure Unsubscribe(AHandler: TNotifyEvent);` |
| `public` | `procedure NotifyAll();` |
| `public` | `procedure ApplyToTree(ARoot: TWinControl);` |

**Mẫu sử dụng (`TUiThemeManager`):**
```pascal
uses ui.theme;
var
  Obj: TUiThemeManager;
begin
  Obj := TUiThemeManager.Create();
  try
    { Doc thuoc tinh: Obj.Current (: TUiTheme) }
    Obj.ApplyPreset(AAKind);
  finally
    Obj.Free();
  end;
end.
```

### Hàm & Thủ tục (`routines`)
| Khai báo | Mẫu gọi nhanh |
|---|---|
| `function CreateLightTheme(): TUiTheme;` | `Res := CreateLightTheme();` |
| `function CreateDarkTheme(): TUiTheme;` | `Res := CreateDarkTheme();` |
| `function CreateNordTheme(): TUiTheme;` | `Res := CreateNordTheme();` |
| `function CreateHighContrastTheme(): TUiTheme;` | `Res := CreateHighContrastTheme();` |
| `function CreateOfficeColorfulTheme(): TUiTheme;` | `Res := CreateOfficeColorfulTheme();` |
| `function CreateOfficeDarkGrayTheme(): TUiTheme;` | `Res := CreateOfficeDarkGrayTheme();` |
| `function CreateOfficeBlackTheme(): TUiTheme;` | `Res := CreateOfficeBlackTheme();` |
| `function CreateOfficeWhiteTheme(): TUiTheme;` | `Res := CreateOfficeWhiteTheme();` |
| `function GetThemePreset(AKind: TUiThemeKind): TUiTheme;` | `Res := GetThemePreset(AAKind);` |
| `function UiThemeManager(): TUiThemeManager;` | `Res := UiThemeManager();` |
| `function UiCurrentTheme(): TUiTheme;` | `Res := UiCurrentTheme();` |
| `procedure ReleaseUiThemeManager();` | `ReleaseUiThemeManager();` |
| `procedure UiSubscribeControl(ACtrl: TWinControl);` | `UiSubscribeControl(AACtrl);` |
| `procedure UiUnsubscribeControl(ACtrl: TWinControl);` | `UiUnsubscribeControl(AACtrl);` |
| `function UiBlendColor(AC1: TColor; AC2: TColor; AT: Float32): TColor;` | `Res := UiBlendColor(AAC1, AAC2, 1.0);` |
| `function UiDarkenColor(AC: TColor; AAmount: Float32): TColor;` | `Res := UiDarkenColor(AAC, 1.0);` |
| `function UiLightenColor(AC: TColor; AAmount: Float32): TColor;` | `Res := UiLightenColor(AAC, 1.0);` |
| `function UiColorToD2D(AC: TColor; AAlpha: UInt8 = <default>): TD2DColor;` | `Res := UiColorToD2D(AAC, 0);` |
| `function UiIsDarkTheme(): Boolean;` | `Res := UiIsDarkTheme();` |
| `function UiResolveParentBg(ACtrl: TWinControl): TColor;` | `Res := UiResolveParentBg(AACtrl);` |

---

## Unit `ui.layout`

- **Archive / Object**: `libcoreui.a` | **Target**: `windows-x86_64` | **Types**: 20 | **Consts**: 0 | **Vars**: 0 | **Routines**: 3
- **Uses**: `gui.win32,gui.classes,gui.graphics,gui.controls,gui.stdctrls,gui.extctrls,ui.theme`

### Cây kế thừa Class
```text
TPanel
  `-- TUiLayoutContainer
      |-- TUiStackLayout
      |-- TUiFlexLayout
      |-- TUiGridLayout
      |-- TUiWrapLayout
      |-- TUiDockLayout
      |-- TUiFormLayout
      `-- TUiSplitLayout
TObject
  `-- TFlexSlot
TObject
  `-- TGridPlacement
TObject
  `-- TDockItem
TObject
  `-- TFormRowEntry
TWinControl
  `-- TUiSplitBar
TScrollBox
  `-- TUiScrollLayout
```

### Kiểu dữ liệu cơ bản (`type`: Alias, Enum, Set, Procedural)
```pascal
type
  TUiOrientation = (uoHorizontal, uoVertical);
  TUiAlignItem = (uaStart, uaCenter, uaEnd, uaStretch);
  TUiJustify = (ujStart, ujCenter, ujEnd, ujSpaceBetween);
  TUiDockSide = (udTop, udBottom, udLeft, udRight, udCenter);
  TLayoutContainer = TUiLayoutContainer;
```

#### record `TUiEdges`

```pascal
  TUiEdges = record
    public Left: Int32;
    public Top: Int32;
    public Right: Int32;
    public Bottom: Int32;
  end;
```

#### class `TUiLayoutContainer`

- **Kế thừa**: `TPanel`

```pascal
  TUiLayoutContainer = class(TPanel)
    private FUpdateCount: Int32;
    private FPendingRealign: Boolean;
    protected procedure RequestRealign();
    protected function CheckRealignAllowed(): Boolean;
    public constructor Create(AOwner: TComponent); override;
    public procedure BeginUpdate();
    public procedure EndUpdate();
    public function IsUpdating(): Boolean;
  end;
```

| Phạm vi | Phương thức |
|---|---|
| `protected` | `procedure RequestRealign();` |
| `protected` | `function CheckRealignAllowed(): Boolean;` |
| `public` | `constructor Create(AOwner: TComponent); override;` |
| `public` | `procedure BeginUpdate();` |
| `public` | `procedure EndUpdate();` |
| `public` | `function IsUpdating(): Boolean;` |

**Mẫu sử dụng (`TUiLayoutContainer`):**
```pascal
uses ui.layout;
var
  Obj: TUiLayoutContainer;
begin
  Obj := TUiLayoutContainer.Create(AAOwner);
  try
    Obj.BeginUpdate();
  finally
    Obj.Free();
  end;
end.
```

#### class `TUiStackLayout`

- **Kế thừa**: `TUiLayoutContainer`

```pascal
  TUiStackLayout = class(TUiLayoutContainer)
    private FOrientation: TUiOrientation;
    private FGap: Int32;
    private FPadLeft: Int32;
    private FPadTop: Int32;
    private FPadRight: Int32;
    private FPadBottom: Int32;
    private FStretchCrossAxis: Boolean;
    private FCrossAlign: TUiAlignItem;
    private procedure SetOrientation(AValue: TUiOrientation);
    private procedure SetGap(AValue: Int32);
    private procedure SetStretchCrossAxis(AValue: Boolean);
    private procedure SetCrossAlign(AValue: TUiAlignItem);
    public constructor Create(AOwner: TComponent); override;
    public procedure SetPadding(AAll: Int32);
    public procedure SetMargins(ALeft: Int32; ATop: Int32; ARight: Int32; ABottom: Int32);
    public procedure SetEdges(const AEdges: TUiEdges);
    public procedure Realign(); override;
    public property Orientation: TUiOrientation read FOrientation write SetOrientation;
    public property Gap: Int32 read FGap write SetGap;
    public property PadLeft: Int32 read FPadLeft write FPadLeft;
    public property PadTop: Int32 read FPadTop write FPadTop;
    public property PadRight: Int32 read FPadRight write FPadRight;
    public property PadBottom: Int32 read FPadBottom write FPadBottom;
    public property StretchCrossAxis: Boolean read FStretchCrossAxis write SetStretchCrossAxis;
    public property CrossAlign: TUiAlignItem read FCrossAlign write SetCrossAlign;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `Orientation` | `TUiOrientation` | `read / write` |
| `Gap` | `Int32` | `read / write` |
| `PadLeft` | `Int32` | `read / write` |
| `PadTop` | `Int32` | `read / write` |
| `PadRight` | `Int32` | `read / write` |
| `PadBottom` | `Int32` | `read / write` |
| `StretchCrossAxis` | `Boolean` | `read / write` |
| `CrossAlign` | `TUiAlignItem` | `read / write` |

| Phạm vi | Phương thức |
|---|---|
| `private` | `procedure SetOrientation(AValue: TUiOrientation);` |
| `private` | `procedure SetGap(AValue: Int32);` |
| `private` | `procedure SetStretchCrossAxis(AValue: Boolean);` |
| `private` | `procedure SetCrossAlign(AValue: TUiAlignItem);` |
| `public` | `constructor Create(AOwner: TComponent); override;` |
| `public` | `procedure SetPadding(AAll: Int32);` |
| `public` | `procedure SetMargins(ALeft: Int32; ATop: Int32; ARight: Int32; ABottom: Int32);` |
| `public` | `procedure SetEdges(const AEdges: TUiEdges);` |
| `public` | `procedure Realign(); override;` |

**Mẫu sử dụng (`TUiStackLayout`):**
```pascal
uses ui.layout;
var
  Obj: TUiStackLayout;
begin
  Obj := TUiStackLayout.Create(AAOwner);
  try
    { Obj.Orientation: TUiOrientation }
    Obj.SetPadding(0);
  finally
    Obj.Free();
  end;
end.
```

#### class `TFlexSlot`

- **Kế thừa**: `TObject`

```pascal
  TFlexSlot = class
    public Ctrl: TControl;
    public Flex: Float32;
    public FixedSize: Int32;
    public IsSpacer: Boolean;
  end;
```

**Mẫu sử dụng (`TFlexSlot`):**
```pascal
uses ui.layout;
var
  Obj: TFlexSlot;
begin
  Obj := TFlexSlot.Create();
  try
  finally
    Obj.Free();
  end;
end.
```

#### class `TUiFlexLayout`

- **Kế thừa**: `TUiLayoutContainer`

```pascal
  TUiFlexLayout = class(TUiLayoutContainer)
    private FDirection: TUiOrientation;
    private FGap: Int32;
    private FEdges: TUiEdges;
    private FCrossAlign: TUiAlignItem;
    private FJustify: TUiJustify;
    private FSlots: array of ui.layout.TFlexSlot;
    private procedure SetDirection(AValue: TUiOrientation);
    private procedure SetGap(AValue: Int32);
    private procedure SetCrossAlign(AValue: TUiAlignItem);
    private procedure SetJustify(AValue: TUiJustify);
    private procedure SetEdgesProp(const AValue: TUiEdges);
    private function FindSlot(ACtrl: TControl): Int;
    public constructor Create(AOwner: TComponent); override;
    public procedure Destroy(); override;
    public procedure AddFixed(ACtrl: TControl; ASize: Int32);
    public procedure AddFlex(ACtrl: TControl; AWeight: Float32 = <default>);
    public procedure AddSpacer(AFlexWeight: Float32 = <default>);
    public procedure SetItemFlex(ACtrl: TControl; AWeight: Float32; AFixedSize: Int32 = <default>);
    public procedure SetPadding(AAll: Int32);
    public procedure Realign(); override;
    public property Direction: TUiOrientation read FDirection write SetDirection;
    public property Gap: Int32 read FGap write SetGap;
    public property Padding: TUiEdges read FEdges write SetEdgesProp;
    public property CrossAlign: TUiAlignItem read FCrossAlign write SetCrossAlign;
    public property Justify: TUiJustify read FJustify write SetJustify;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `Direction` | `TUiOrientation` | `read / write` |
| `Gap` | `Int32` | `read / write` |
| `Padding` | `TUiEdges` | `read / write` |
| `CrossAlign` | `TUiAlignItem` | `read / write` |
| `Justify` | `TUiJustify` | `read / write` |

| Phạm vi | Phương thức |
|---|---|
| `private` | `procedure SetDirection(AValue: TUiOrientation);` |
| `private` | `procedure SetGap(AValue: Int32);` |
| `private` | `procedure SetCrossAlign(AValue: TUiAlignItem);` |
| `private` | `procedure SetJustify(AValue: TUiJustify);` |
| `private` | `procedure SetEdgesProp(const AValue: TUiEdges);` |
| `private` | `function FindSlot(ACtrl: TControl): Int;` |
| `public` | `constructor Create(AOwner: TComponent); override;` |
| `public` | `procedure Destroy(); override;` |
| `public` | `procedure AddFixed(ACtrl: TControl; ASize: Int32);` |
| `public` | `procedure AddFlex(ACtrl: TControl; AWeight: Float32 = <default>);` |
| `public` | `procedure AddSpacer(AFlexWeight: Float32 = <default>);` |
| `public` | `procedure SetItemFlex(ACtrl: TControl; AWeight: Float32; AFixedSize: Int32 = <default>);` |
| `public` | `procedure SetPadding(AAll: Int32);` |
| `public` | `procedure Realign(); override;` |

**Mẫu sử dụng (`TUiFlexLayout`):**
```pascal
uses ui.layout;
var
  Obj: TUiFlexLayout;
begin
  Obj := TUiFlexLayout.Create(AAOwner);
  try
    { Obj.Direction: TUiOrientation }
    Obj.AddFixed(AACtrl, 0);
  finally
    Obj.Free();
  end;
end.
```

#### class `TGridPlacement`

- **Kế thừa**: `TObject`

```pascal
  TGridPlacement = class
    public Ctrl: TControl;
    public Col: Int32;
    public Row: Int32;
    public ColSpan: Int32;
    public RowSpan: Int32;
  end;
```

**Mẫu sử dụng (`TGridPlacement`):**
```pascal
uses ui.layout;
var
  Obj: TGridPlacement;
begin
  Obj := TGridPlacement.Create();
  try
  finally
    Obj.Free();
  end;
end.
```

#### class `TUiGridLayout`

- **Kế thừa**: `TUiLayoutContainer`

```pascal
  TUiGridLayout = class(TUiLayoutContainer)
    private FColumns: Int32;
    private FRowHeight: Int32;
    private FGapX: Int32;
    private FGapY: Int32;
    private FPadding: Int32;
    private FColSpecs: array of Float32;
    private FRowSpecs: array of Float32;
    private FPlacements: array of ui.layout.TGridPlacement;
    private procedure SetColumns(AValue: Int32);
    private procedure SetRowHeight(AValue: Int32);
    private procedure SetGapX(AValue: Int32);
    private procedure SetGapY(AValue: Int32);
    private procedure SetPadding(AValue: Int32);
    private function FindPlacement(ACtrl: TControl): Int;
    public constructor Create(AOwner: TComponent); override;
    public procedure Destroy(); override;
    public procedure SetColumnSpecs(const ASpecs: array of Float32);
    public procedure SetRowSpecs(const ASpecs: array of Float32);
    public procedure PlaceCell(ACtrl: TControl; ACol: Int32; ARow: Int32; AColSpan: Int32 = <default>; ARowSpan: Int32 = <default>);
    public procedure Realign(); override;
    public property Columns: Int32 read FColumns write SetColumns;
    public property RowHeight: Int32 read FRowHeight write SetRowHeight;
    public property GapX: Int32 read FGapX write SetGapX;
    public property GapY: Int32 read FGapY write SetGapY;
    public property Padding: Int32 read FPadding write SetPadding;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `Columns` | `Int32` | `read / write` |
| `RowHeight` | `Int32` | `read / write` |
| `GapX` | `Int32` | `read / write` |
| `GapY` | `Int32` | `read / write` |
| `Padding` | `Int32` | `read / write` |

| Phạm vi | Phương thức |
|---|---|
| `private` | `procedure SetColumns(AValue: Int32);` |
| `private` | `procedure SetRowHeight(AValue: Int32);` |
| `private` | `procedure SetGapX(AValue: Int32);` |
| `private` | `procedure SetGapY(AValue: Int32);` |
| `private` | `procedure SetPadding(AValue: Int32);` |
| `private` | `function FindPlacement(ACtrl: TControl): Int;` |
| `public` | `constructor Create(AOwner: TComponent); override;` |
| `public` | `procedure Destroy(); override;` |
| `public` | `procedure SetColumnSpecs(const ASpecs: array of Float32);` |
| `public` | `procedure SetRowSpecs(const ASpecs: array of Float32);` |
| `public` | `procedure PlaceCell(ACtrl: TControl; ACol: Int32; ARow: Int32; AColSpan: Int32 = <default>; ARowSpan: Int32 = <default>);` |
| `public` | `procedure Realign(); override;` |

**Mẫu sử dụng (`TUiGridLayout`):**
```pascal
uses ui.layout;
var
  Obj: TUiGridLayout;
begin
  Obj := TUiGridLayout.Create(AAOwner);
  try
    Obj.Columns := 0;
    Obj.SetColumnSpecs(1.0);
  finally
    Obj.Free();
  end;
end.
```

#### class `TUiWrapLayout`

- **Kế thừa**: `TUiLayoutContainer`

```pascal
  TUiWrapLayout = class(TUiLayoutContainer)
    private FGapX: Int32;
    private FGapY: Int32;
    private FPadding: Int32;
    private procedure SetGapX(AValue: Int32);
    private procedure SetGapY(AValue: Int32);
    private procedure SetPadding(AValue: Int32);
    public constructor Create(AOwner: TComponent); override;
    public procedure Realign(); override;
    public property GapX: Int32 read FGapX write SetGapX;
    public property GapY: Int32 read FGapY write SetGapY;
    public property Padding: Int32 read FPadding write SetPadding;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `GapX` | `Int32` | `read / write` |
| `GapY` | `Int32` | `read / write` |
| `Padding` | `Int32` | `read / write` |

| Phạm vi | Phương thức |
|---|---|
| `private` | `procedure SetGapX(AValue: Int32);` |
| `private` | `procedure SetGapY(AValue: Int32);` |
| `private` | `procedure SetPadding(AValue: Int32);` |
| `public` | `constructor Create(AOwner: TComponent); override;` |
| `public` | `procedure Realign(); override;` |

**Mẫu sử dụng (`TUiWrapLayout`):**
```pascal
uses ui.layout;
var
  Obj: TUiWrapLayout;
begin
  Obj := TUiWrapLayout.Create(AAOwner);
  try
    Obj.GapX := 0;
    Obj.Realign();
  finally
    Obj.Free();
  end;
end.
```

#### class `TDockItem`

- **Kế thừa**: `TObject`

```pascal
  TDockItem = class
    public Ctrl: TControl;
    public Side: TUiDockSide;
    public DesiredSize: Int32;
    public LastAssignedSize: Int32;
  end;
```

**Mẫu sử dụng (`TDockItem`):**
```pascal
uses ui.layout;
var
  Obj: TDockItem;
begin
  Obj := TDockItem.Create();
  try
  finally
    Obj.Free();
  end;
end.
```

#### class `TUiDockLayout`

- **Kế thừa**: `TUiLayoutContainer`

```pascal
  TUiDockLayout = class(TUiLayoutContainer)
    private FGap: Int32;
    private FEdges: TUiEdges;
    private FDocks: array of ui.layout.TDockItem;
    private procedure AddDockEntry(ACtrl: TControl; ASide: TUiDockSide);
    private procedure SetGap(AValue: Int32);
    private procedure SetEdgesProp(const AValue: TUiEdges);
    public constructor Create(AOwner: TComponent); override;
    public procedure Destroy(); override;
    public procedure DockTop(ACtrl: TControl; AHeight: Int32 = <default>);
    public procedure DockBottom(ACtrl: TControl; AHeight: Int32 = <default>);
    public procedure DockLeft(ACtrl: TControl; AWidth: Int32 = <default>);
    public procedure DockRight(ACtrl: TControl; AWidth: Int32 = <default>);
    public procedure DockCenter(ACtrl: TControl);
    public procedure SetPadding(AAll: Int32);
    public procedure Realign(); override;
    public property Gap: Int32 read FGap write SetGap;
    public property Padding: TUiEdges read FEdges write SetEdgesProp;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `Gap` | `Int32` | `read / write` |
| `Padding` | `TUiEdges` | `read / write` |

| Phạm vi | Phương thức |
|---|---|
| `private` | `procedure AddDockEntry(ACtrl: TControl; ASide: TUiDockSide);` |
| `private` | `procedure SetGap(AValue: Int32);` |
| `private` | `procedure SetEdgesProp(const AValue: TUiEdges);` |
| `public` | `constructor Create(AOwner: TComponent); override;` |
| `public` | `procedure Destroy(); override;` |
| `public` | `procedure DockTop(ACtrl: TControl; AHeight: Int32 = <default>);` |
| `public` | `procedure DockBottom(ACtrl: TControl; AHeight: Int32 = <default>);` |
| `public` | `procedure DockLeft(ACtrl: TControl; AWidth: Int32 = <default>);` |
| `public` | `procedure DockRight(ACtrl: TControl; AWidth: Int32 = <default>);` |
| `public` | `procedure DockCenter(ACtrl: TControl);` |
| `public` | `procedure SetPadding(AAll: Int32);` |
| `public` | `procedure Realign(); override;` |

**Mẫu sử dụng (`TUiDockLayout`):**
```pascal
uses ui.layout;
var
  Obj: TUiDockLayout;
begin
  Obj := TUiDockLayout.Create(AAOwner);
  try
    Obj.Gap := 0;
    Obj.DockTop(AACtrl, 0);
  finally
    Obj.Free();
  end;
end.
```

#### class `TFormRowEntry`

- **Kế thừa**: `TObject`

```pascal
  TFormRowEntry = class
    public Lbl: TLabel;
    public Editor: TControl;
    public RowHeight: Int32;
  end;
```

**Mẫu sử dụng (`TFormRowEntry`):**
```pascal
uses ui.layout;
var
  Obj: TFormRowEntry;
begin
  Obj := TFormRowEntry.Create();
  try
  finally
    Obj.Free();
  end;
end.
```

#### class `TUiFormLayout`

- **Kế thừa**: `TUiLayoutContainer`

```pascal
  TUiFormLayout = class(TUiLayoutContainer)
    private FLabelWidth: Int32;
    private FRowGap: Int32;
    private FColGap: Int32;
    private FEdges: TUiEdges;
    private FRows: array of ui.layout.TFormRowEntry;
    private procedure SetLabelWidth(AValue: Int32);
    private procedure SetRowGap(AValue: Int32);
    private procedure SetColGap(AValue: Int32);
    private procedure SetPaddingEdges(const AValue: TUiEdges);
    public constructor Create(AOwner: TComponent); override;
    public procedure Destroy(); override;
    public function AddRow(const ALabelText: string; AEditor: TControl; ARowHeight: Int32 = <default>): TLabel;
    public procedure ClearRows();
    public function RequiredHeight(): Int32;
    public procedure SetPadding(AAll: Int32);
    public procedure Realign(); override;
    public property LabelWidth: Int32 read FLabelWidth write SetLabelWidth;
    public property RowGap: Int32 read FRowGap write SetRowGap;
    public property ColGap: Int32 read FColGap write SetColGap;
    public property Padding: TUiEdges read FEdges write SetPaddingEdges;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `LabelWidth` | `Int32` | `read / write` |
| `RowGap` | `Int32` | `read / write` |
| `ColGap` | `Int32` | `read / write` |
| `Padding` | `TUiEdges` | `read / write` |

| Phạm vi | Phương thức |
|---|---|
| `private` | `procedure SetLabelWidth(AValue: Int32);` |
| `private` | `procedure SetRowGap(AValue: Int32);` |
| `private` | `procedure SetColGap(AValue: Int32);` |
| `private` | `procedure SetPaddingEdges(const AValue: TUiEdges);` |
| `public` | `constructor Create(AOwner: TComponent); override;` |
| `public` | `procedure Destroy(); override;` |
| `public` | `function AddRow(const ALabelText: string; AEditor: TControl; ARowHeight: Int32 = <default>): TLabel;` |
| `public` | `procedure ClearRows();` |
| `public` | `function RequiredHeight(): Int32;` |
| `public` | `procedure SetPadding(AAll: Int32);` |
| `public` | `procedure Realign(); override;` |

**Mẫu sử dụng (`TUiFormLayout`):**
```pascal
uses ui.layout;
var
  Obj: TUiFormLayout;
begin
  Obj := TUiFormLayout.Create(AAOwner);
  try
    Obj.LabelWidth := 0;
    Res := Obj.AddRow('...', AAEditor, 0);
  finally
    Obj.Free();
  end;
end.
```

#### class `TUiSplitBar`

- **Kế thừa**: `TWinControl`

```pascal
  TUiSplitBar = class(TWinControl)
    private FOwnerSplit: TUiSplitLayout;
    private FDragging: Boolean;
    private FDragStart: Int32;
    private FStartPx: Int32;
    protected procedure DoPaint(); override;
    protected procedure DoMouseDown(AButton: TMouseButton; AX: Int32; AY: Int32); override;
    protected procedure DoMouseMove(AX: Int32; AY: Int32); override;
    protected procedure DoMouseUp(AButton: TMouseButton; AX: Int32; AY: Int32); override;
    public constructor CreateWithOwner(AOwner: TComponent; ASplit: TUiSplitLayout);
  end;
```

| Phạm vi | Phương thức |
|---|---|
| `protected` | `procedure DoPaint(); override;` |
| `protected` | `procedure DoMouseDown(AButton: TMouseButton; AX: Int32; AY: Int32); override;` |
| `protected` | `procedure DoMouseMove(AX: Int32; AY: Int32); override;` |
| `protected` | `procedure DoMouseUp(AButton: TMouseButton; AX: Int32; AY: Int32); override;` |
| `public` | `constructor CreateWithOwner(AOwner: TComponent; ASplit: TUiSplitLayout);` |

**Mẫu sử dụng (`TUiSplitBar`):**
```pascal
uses ui.layout;
var
  Obj: TUiSplitBar;
begin
  Obj := TUiSplitBar.Create();
  try
  finally
    Obj.Free();
  end;
end.
```

#### class `TUiSplitLayout`

- **Kế thừa**: `TUiLayoutContainer`

```pascal
  TUiSplitLayout = class(TUiLayoutContainer)
    private FOrientation: TUiOrientation;
    private FRatio: Float32;
    private FSplitterWidth: Int32;
    private FMinPane1: Int32;
    private FMinPane2: Int32;
    private FPane1: TPanel;
    private FPane2: TPanel;
    private FBar: TUiSplitBar;
    private procedure SetOrientation(AValue: TUiOrientation);
    private procedure SetRatio(AValue: Float32);
    private procedure SetSplitterWidth(AValue: Int32);
    public constructor Create(AOwner: TComponent); override;
    public procedure Destroy(); override;
    public procedure Realign(); override;
    public property Orientation: TUiOrientation read FOrientation write SetOrientation;
    public property Ratio: Float32 read FRatio write SetRatio;
    public property SplitterWidth: Int32 read FSplitterWidth write SetSplitterWidth;
    public property MinPane1: Int32 read FMinPane1 write FMinPane1;
    public property MinPane2: Int32 read FMinPane2 write FMinPane2;
    public property Pane1: TPanel read FPane1;
    public property Pane2: TPanel read FPane2;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `Orientation` | `TUiOrientation` | `read / write` |
| `Ratio` | `Float32` | `read / write` |
| `SplitterWidth` | `Int32` | `read / write` |
| `MinPane1` | `Int32` | `read / write` |
| `MinPane2` | `Int32` | `read / write` |
| `Pane1` | `TPanel` | `read` |
| `Pane2` | `TPanel` | `read` |

| Phạm vi | Phương thức |
|---|---|
| `private` | `procedure SetOrientation(AValue: TUiOrientation);` |
| `private` | `procedure SetRatio(AValue: Float32);` |
| `private` | `procedure SetSplitterWidth(AValue: Int32);` |
| `public` | `constructor Create(AOwner: TComponent); override;` |
| `public` | `procedure Destroy(); override;` |
| `public` | `procedure Realign(); override;` |

**Mẫu sử dụng (`TUiSplitLayout`):**
```pascal
uses ui.layout;
var
  Obj: TUiSplitLayout;
begin
  Obj := TUiSplitLayout.Create(AAOwner);
  try
    { Obj.Orientation: TUiOrientation }
    Obj.Realign();
  finally
    Obj.Free();
  end;
end.
```

#### class `TUiScrollLayout`

- **Kế thừa**: `TScrollBox`

```pascal
  TUiScrollLayout = class(TScrollBox)
    private FContent: TUiStackLayout;
    private FInRealign: Boolean;
    private procedure SetGap(AValue: Int32);
    private function GetGap(): Int32;
    public constructor Create(AOwner: TComponent); override;
    public procedure SetPadding(AAll: Int32);
    public procedure Realign(); override;
    public property Content: TUiStackLayout read FContent;
    public property Gap: Int32 read GetGap write SetGap;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `Content` | `TUiStackLayout` | `read` |
| `Gap` | `Int32` | `read / write` |

| Phạm vi | Phương thức |
|---|---|
| `private` | `procedure SetGap(AValue: Int32);` |
| `private` | `function GetGap(): Int32;` |
| `public` | `constructor Create(AOwner: TComponent); override;` |
| `public` | `procedure SetPadding(AAll: Int32);` |
| `public` | `procedure Realign(); override;` |

**Mẫu sử dụng (`TUiScrollLayout`):**
```pascal
uses ui.layout;
var
  Obj: TUiScrollLayout;
begin
  Obj := TUiScrollLayout.Create(AAOwner);
  try
    Obj.Gap := 0;
    Obj.SetPadding(0);
  finally
    Obj.Free();
  end;
end.
```

### Hàm & Thủ tục (`routines`)
| Khai báo | Mẫu gọi nhanh |
|---|---|
| `function UiEdges(AAll: Int32): TUiEdges;` | `Res := UiEdges(0);` |
| `function UiEdgesHV(AHorz: Int32; AVert: Int32): TUiEdges;` | `Res := UiEdgesHV(0, 0);` |
| `function UiEdgesLTRB(ALeft: Int32; ATop: Int32; ARight: Int32; ABottom: Int32): TUiEdges;` | `Res := UiEdgesLTRB(0, 0, 0, 0);` |

---

## Unit `ui.animate`

- **Archive / Object**: `libcoreui.a` | **Target**: `windows-x86_64` | **Types**: 6 | **Consts**: 0 | **Vars**: 0 | **Routines**: 8
- **Uses**: `Math,gui.win32,gui.classes,gui.graphics,ui.theme`
- **External Libs**: `kernel32`

### Cây kế thừa Class
```text
TComponent
  `-- TUiTween
TComponent
  `-- TUiColorTween
TComponent
  `-- TUiThemeTransition
```

### Kiểu dữ liệu cơ bản (`type`: Alias, Enum, Set, Procedural)
```pascal
type
  TEasingKind = (ekLinear, ekEaseInQuad, ekEaseOutQuad, ekEaseInOutQuad, ekEaseOutCubic, ekEaseInOutCubic, ekEaseOutBack, ekEaseOutExpo, ekEaseOutBounce);
  TTweenStepEvent = procedure(AValue: Float32; ADone: Boolean) of object;
  TColorTweenStepEvent = procedure(AColor: TColor; ADone: Boolean) of object;
```

#### class `TUiTween`

- **Kế thừa**: `TComponent`

```pascal
  TUiTween = class(TComponent)
    private FStartVal: Float32;
    private FEndVal: Float32;
    private FCurrentValue: Float32;
    private FDurationMs: Int32;
    private FIntervalMs: Int32;
    private FEasing: TEasingKind;
    private FRunning: Boolean;
    private FStartTick: UInt64;
    private FTimerId: UInt64;
    private FOnStep: TTweenStepEvent;
    private FOnComplete: TNotifyEvent;
    private procedure FireTick();
    public constructor Create(AOwner: TComponent); override;
    public procedure Destroy(); override;
    public procedure Start();
    public procedure Stop();
    public property StartVal: Float32 read FStartVal write FStartVal;
    public property EndVal: Float32 read FEndVal write FEndVal;
    public property CurrentValue: Float32 read FCurrentValue;
    public property DurationMs: Int32 read FDurationMs write FDurationMs;
    public property IntervalMs: Int32 read FIntervalMs write FIntervalMs;
    public property Easing: TEasingKind read FEasing write FEasing;
    public property IsRunning: Boolean read FRunning;
    public property OnStep: TTweenStepEvent read FOnStep write FOnStep;
    public property OnComplete: TNotifyEvent read FOnComplete write FOnComplete;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `StartVal` | `Float32` | `read / write` |
| `EndVal` | `Float32` | `read / write` |
| `CurrentValue` | `Float32` | `read` |
| `DurationMs` | `Int32` | `read / write` |
| `IntervalMs` | `Int32` | `read / write` |
| `Easing` | `TEasingKind` | `read / write` |
| `IsRunning` | `Boolean` | `read` |
| `OnStep` | `TTweenStepEvent` | `read / write` |
| `OnComplete` | `TNotifyEvent` | `read / write` |

| Phạm vi | Phương thức |
|---|---|
| `private` | `procedure FireTick();` |
| `public` | `constructor Create(AOwner: TComponent); override;` |
| `public` | `procedure Destroy(); override;` |
| `public` | `procedure Start();` |
| `public` | `procedure Stop();` |

**Mẫu sử dụng (`TUiTween`):**
```pascal
uses ui.animate;
var
  Obj: TUiTween;
begin
  Obj := TUiTween.Create(AAOwner);
  try
    { Obj.StartVal: Float32 }
    Obj.Start();
  finally
    Obj.Free();
  end;
end.
```

#### class `TUiColorTween`

- **Kế thừa**: `TComponent`

```pascal
  TUiColorTween = class(TComponent)
    private FTween: TUiTween;
    private FStartColor: TColor;
    private FEndColor: TColor;
    private FCurrentColor: TColor;
    private FOnColorStep: TColorTweenStepEvent;
    private procedure HandleStep(AValue: Float32; ADone: Boolean);
    public constructor Create(AOwner: TComponent); override;
    public procedure Destroy(); override;
    public procedure Start(AStartClr: TColor; AEndClr: TColor; ADurationMs: Int32 = <default>; AEasing: TEasingKind = <default>);
    public procedure Stop();
    public property CurrentColor: TColor read FCurrentColor;
    public property OnColorStep: TColorTweenStepEvent read FOnColorStep write FOnColorStep;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `CurrentColor` | `TColor` | `read` |
| `OnColorStep` | `TColorTweenStepEvent` | `read / write` |

| Phạm vi | Phương thức |
|---|---|
| `private` | `procedure HandleStep(AValue: Float32; ADone: Boolean);` |
| `public` | `constructor Create(AOwner: TComponent); override;` |
| `public` | `procedure Destroy(); override;` |
| `public` | `procedure Start(AStartClr: TColor; AEndClr: TColor; ADurationMs: Int32 = <default>; AEasing: TEasingKind = <default>);` |
| `public` | `procedure Stop();` |

**Mẫu sử dụng (`TUiColorTween`):**
```pascal
uses ui.animate;
var
  Obj: TUiColorTween;
begin
  Obj := TUiColorTween.Create(AAOwner);
  try
    { Obj.OnColorStep: TColorTweenStepEvent }
    Obj.Start(AAStartClr, AAEndClr, 0, AAEasing);
  finally
    Obj.Free();
  end;
end.
```

#### class `TUiThemeTransition`

- **Kế thừa**: `TComponent`

```pascal
  TUiThemeTransition = class(TComponent)
    private FTween: TUiTween;
    private FFromTheme: TUiTheme;
    private FTargetTheme: TUiTheme;
    private FOnComplete: TNotifyEvent;
    private procedure HandleStep(AValue: Float32; ADone: Boolean);
    private function GetIsRunning(): Boolean;
    public constructor Create(AOwner: TComponent); override;
    public procedure Destroy(); override;
    public procedure Start(const ATarget: TUiTheme; ADurationMs: Int32 = <default>; AEasing: TEasingKind = <default>);
    public procedure StartPreset(AKind: TUiThemeKind; ADurationMs: Int32 = <default>; AEasing: TEasingKind = <default>);
    public procedure Stop();
    public property IsRunning: Boolean read GetIsRunning;
    public property OnComplete: TNotifyEvent read FOnComplete write FOnComplete;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `IsRunning` | `Boolean` | `read` |
| `OnComplete` | `TNotifyEvent` | `read / write` |

| Phạm vi | Phương thức |
|---|---|
| `private` | `procedure HandleStep(AValue: Float32; ADone: Boolean);` |
| `private` | `function GetIsRunning(): Boolean;` |
| `public` | `constructor Create(AOwner: TComponent); override;` |
| `public` | `procedure Destroy(); override;` |
| `public` | `procedure Start(const ATarget: TUiTheme; ADurationMs: Int32 = <default>; AEasing: TEasingKind = <default>);` |
| `public` | `procedure StartPreset(AKind: TUiThemeKind; ADurationMs: Int32 = <default>; AEasing: TEasingKind = <default>);` |
| `public` | `procedure Stop();` |

**Mẫu sử dụng (`TUiThemeTransition`):**
```pascal
uses ui.animate;
var
  Obj: TUiThemeTransition;
begin
  Obj := TUiThemeTransition.Create(AAOwner);
  try
    { Obj.OnComplete: TNotifyEvent }
    Obj.Start(AATarget, 0, AAEasing);
  finally
    Obj.Free();
  end;
end.
```

### Hàm & Thủ tục (`routines`)
| Khai báo | Mẫu gọi nhanh |
|---|---|
| `function UiEase(AKind: TEasingKind; AT: Float32): Float32;` | `Res := UiEase(AAKind, 1.0);` |
| `function UiLerpF(A: Float32; B: Float32; AT: Float32): Float32;` | `Res := UiLerpF(1.0, 1.0, 1.0);` |
| `function UiLerpI(A: Int32; B: Int32; AT: Float32): Int32;` | `Res := UiLerpI(0, 0, 1.0);` |
| `function UiLerpColor(AC1: TColor; AC2: TColor; AT: Float32): TColor;` | `Res := UiLerpColor(AAC1, AAC2, 1.0);` |
| `function UiLerpTheme(const AFrom: TUiTheme; const ATo: TUiTheme; AT: Float32): TUiTheme;` | `Res := UiLerpTheme(AAFrom, AATo, 1.0);` |
| `procedure UiAnimateTheme(const ATarget: TUiTheme; ADurationMs: Int32 = <default>; AEasing: TEasingKind = <default>);` | `UiAnimateTheme(AATarget, 0, AAEasing);` |
| `procedure UiAnimateThemePreset(AKind: TUiThemeKind; ADurationMs: Int32 = <default>; AEasing: TEasingKind = <default>);` | `UiAnimateThemePreset(AAKind, 0, AAEasing);` |
| `procedure ReleaseUiThemeAnimator();` | `ReleaseUiThemeAnimator();` |

---

## Unit `ui.widgets`

- **Archive / Object**: `libcoreui.a` | **Target**: `windows-x86_64` | **Types**: 4 | **Consts**: 0 | **Vars**: 0 | **Routines**: 0
- **Uses**: `gui.win32,gui.classes,gui.graphics,gui.controls,gui.d2d,ui.theme`

### Cây kế thừa Class
```text
TD2DPaintBox
  `-- TUiDivider
TD2DPaintBox
  `-- TUiSectionHeader
TD2DPaintBox
  `-- TUiKpiTile
TD2DPaintBox
  `-- TUiEmptyState
```

#### class `TUiDivider`

- **Kế thừa**: `TD2DPaintBox`

```pascal
  TUiDivider = class(TD2DPaintBox)
    private FLabel: string;
    private FVertical: Boolean;
    private procedure SetLabelText(const AValue: string);
    private procedure SetVertical(AValue: Boolean);
    protected procedure DoPaint(); override;
    public constructor Create(AOwner: TComponent); override;
    public procedure Destroy(); override;
    public property LabelText: string read FLabel write SetLabelText;
    public property Vertical: Boolean read FVertical write SetVertical;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `LabelText` | `string` | `read / write` |
| `Vertical` | `Boolean` | `read / write` |

| Phạm vi | Phương thức |
|---|---|
| `private` | `procedure SetLabelText(const AValue: string);` |
| `private` | `procedure SetVertical(AValue: Boolean);` |
| `protected` | `procedure DoPaint(); override;` |
| `public` | `constructor Create(AOwner: TComponent); override;` |
| `public` | `procedure Destroy(); override;` |

**Mẫu sử dụng (`TUiDivider`):**
```pascal
uses ui.widgets;
var
  Obj: TUiDivider;
begin
  Obj := TUiDivider.Create(AAOwner);
  try
    Obj.LabelText := '...';
  finally
    Obj.Free();
  end;
end.
```

#### class `TUiSectionHeader`

- **Kế thừa**: `TD2DPaintBox`

```pascal
  TUiSectionHeader = class(TD2DPaintBox)
    private FTitle: string;
    private FSubtitle: string;
    private FAccentColor: TColor;
    private procedure SetTitle(const AValue: string);
    private procedure SetSubtitle(const AValue: string);
    private procedure SetAccentColor(AValue: TColor);
    protected procedure DoPaint(); override;
    public constructor Create(AOwner: TComponent); override;
    public procedure Destroy(); override;
    public property Title: string read FTitle write SetTitle;
    public property Subtitle: string read FSubtitle write SetSubtitle;
    public property AccentColor: TColor read FAccentColor write SetAccentColor;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `Title` | `string` | `read / write` |
| `Subtitle` | `string` | `read / write` |
| `AccentColor` | `TColor` | `read / write` |

| Phạm vi | Phương thức |
|---|---|
| `private` | `procedure SetTitle(const AValue: string);` |
| `private` | `procedure SetSubtitle(const AValue: string);` |
| `private` | `procedure SetAccentColor(AValue: TColor);` |
| `protected` | `procedure DoPaint(); override;` |
| `public` | `constructor Create(AOwner: TComponent); override;` |
| `public` | `procedure Destroy(); override;` |

**Mẫu sử dụng (`TUiSectionHeader`):**
```pascal
uses ui.widgets;
var
  Obj: TUiSectionHeader;
begin
  Obj := TUiSectionHeader.Create(AAOwner);
  try
    Obj.Title := '...';
  finally
    Obj.Free();
  end;
end.
```

#### class `TUiKpiTile`

- **Kế thừa**: `TD2DPaintBox`

```pascal
  TUiKpiTile = class(TD2DPaintBox)
    private FTitle: string;
    private FValueText: string;
    private FDeltaText: string;
    private FHintText: string;
    private FAccentColor: TColor;
    private FPositiveDelta: Boolean;
    private FHover: Boolean;
    private procedure SetTitle(const AValue: string);
    private procedure SetValueText(const AValue: string);
    private procedure SetDeltaText(const AValue: string);
    private procedure SetHintText(const AValue: string);
    private procedure SetAccentColor(AValue: TColor);
    protected procedure DoPaint(); override;
    protected procedure DoMouseMove(AX: Int32; AY: Int32); override;
    protected procedure DoMouseLeave(); override;
    public constructor Create(AOwner: TComponent); override;
    public procedure Destroy(); override;
    public property Title: string read FTitle write SetTitle;
    public property ValueText: string read FValueText write SetValueText;
    public property DeltaText: string read FDeltaText write SetDeltaText;
    public property HintText: string read FHintText write SetHintText;
    public property AccentColor: TColor read FAccentColor write SetAccentColor;
    public property PositiveDelta: Boolean read FPositiveDelta write FPositiveDelta;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `Title` | `string` | `read / write` |
| `ValueText` | `string` | `read / write` |
| `DeltaText` | `string` | `read / write` |
| `HintText` | `string` | `read / write` |
| `AccentColor` | `TColor` | `read / write` |
| `PositiveDelta` | `Boolean` | `read / write` |

| Phạm vi | Phương thức |
|---|---|
| `private` | `procedure SetTitle(const AValue: string);` |
| `private` | `procedure SetValueText(const AValue: string);` |
| `private` | `procedure SetDeltaText(const AValue: string);` |
| `private` | `procedure SetHintText(const AValue: string);` |
| `private` | `procedure SetAccentColor(AValue: TColor);` |
| `protected` | `procedure DoPaint(); override;` |
| `protected` | `procedure DoMouseMove(AX: Int32; AY: Int32); override;` |
| `protected` | `procedure DoMouseLeave(); override;` |
| `public` | `constructor Create(AOwner: TComponent); override;` |
| `public` | `procedure Destroy(); override;` |

**Mẫu sử dụng (`TUiKpiTile`):**
```pascal
uses ui.widgets;
var
  Obj: TUiKpiTile;
begin
  Obj := TUiKpiTile.Create(AAOwner);
  try
    Obj.Title := '...';
  finally
    Obj.Free();
  end;
end.
```

#### class `TUiEmptyState`

- **Kế thừa**: `TD2DPaintBox`

```pascal
  TUiEmptyState = class(TD2DPaintBox)
    private FBadgeSymbol: string;
    private FTitle: string;
    private FDescription: string;
    private procedure SetBadgeSymbol(const AValue: string);
    private procedure SetTitle(const AValue: string);
    private procedure SetDescription(const AValue: string);
    protected procedure DoPaint(); override;
    public constructor Create(AOwner: TComponent); override;
    public procedure Destroy(); override;
    public property BadgeSymbol: string read FBadgeSymbol write SetBadgeSymbol;
    public property Title: string read FTitle write SetTitle;
    public property Description: string read FDescription write SetDescription;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `BadgeSymbol` | `string` | `read / write` |
| `Title` | `string` | `read / write` |
| `Description` | `string` | `read / write` |

| Phạm vi | Phương thức |
|---|---|
| `private` | `procedure SetBadgeSymbol(const AValue: string);` |
| `private` | `procedure SetTitle(const AValue: string);` |
| `private` | `procedure SetDescription(const AValue: string);` |
| `protected` | `procedure DoPaint(); override;` |
| `public` | `constructor Create(AOwner: TComponent); override;` |
| `public` | `procedure Destroy(); override;` |

**Mẫu sử dụng (`TUiEmptyState`):**
```pascal
uses ui.widgets;
var
  Obj: TUiEmptyState;
begin
  Obj := TUiEmptyState.Create(AAOwner);
  try
    Obj.BadgeSymbol := '...';
  finally
    Obj.Free();
  end;
end.
```

