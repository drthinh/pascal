# Tài liệu Tham chiếu API SDK Pascal Windows x64

> Tạo tự động bởi `libinfo 1.2.0` trực tiếp từ metadata `.blaise.iface` (không cần mã nguồn `.pas`).

- **Tổng số Archive**: 1 | **Tổng số Unit**: 3

## Mục lục nhanh
| Archive | Unit | Types | Consts | Vars | Routines |
|---|---|---:|---:|---:|---:|
| `libcoreui.a` | [ui.theme](#unit-ui-theme) | 4 | 0 | 0 | 12 |
| `libcoreui.a` | [ui.layout](#unit-ui-layout) | 4 | 0 | 0 | 0 |
| `libcoreui.a` | [ui.animate](#unit-ui-animate) | 3 | 0 | 0 | 4 |

---

## Unit `ui.theme`

- **Archive / Object**: `libcoreui.a` | **Target**: `windows-x86_64` | **Types**: 4 | **Consts**: 0 | **Vars**: 0 | **Routines**: 12
- **Uses**: `gui.win32,gui.classes,gui.graphics,gui.controls,gui.d2d`

### Cây kế thừa Class
```text
TObject
  `-- TUiThemeManager
```

### Kiểu dữ liệu cơ bản (`type`: Alias, Enum, Set, Procedural)
```pascal
type
  TUiThemeKind = (utLight, utDark, utNord, utHighContrast);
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
    public Radius: Int32;
    public FontName: string;
    public FontSize: Int32;
  end;
```

#### record `TUiThemeSub`

```pascal
  TUiThemeSub = record
    public Ctrl: TWinControl;
  end;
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
| `function GetThemePreset(AKind: TUiThemeKind): TUiTheme;` | `Res := GetThemePreset(AAKind);` |
| `function UiThemeManager(): TUiThemeManager;` | `Res := UiThemeManager();` |
| `function UiCurrentTheme(): TUiTheme;` | `Res := UiCurrentTheme();` |
| `procedure ReleaseUiThemeManager();` | `ReleaseUiThemeManager();` |
| `function UiBlendColor(AC1: TColor; AC2: TColor; AT: Float32): TColor;` | `Res := UiBlendColor(AAC1, AAC2, 1.0);` |
| `function UiDarkenColor(AC: TColor; AAmount: Float32): TColor;` | `Res := UiDarkenColor(AAC, 1.0);` |
| `function UiLightenColor(AC: TColor; AAmount: Float32): TColor;` | `Res := UiLightenColor(AAC, 1.0);` |
| `function UiColorToD2D(AC: TColor; AAlpha: UInt8 = <default>): TD2DColor;` | `Res := UiColorToD2D(AAC, 0);` |

---

## Unit `ui.layout`

- **Archive / Object**: `libcoreui.a` | **Target**: `windows-x86_64` | **Types**: 4 | **Consts**: 0 | **Vars**: 0 | **Routines**: 0
- **Uses**: `gui.win32,gui.classes,gui.controls,gui.extctrls`

### Cây kế thừa Class
```text
TPanel
  `-- TUiStackLayout
TPanel
  `-- TUiGridLayout
TPanel
  `-- TUiWrapLayout
```

### Kiểu dữ liệu cơ bản (`type`: Alias, Enum, Set, Procedural)
```pascal
type
  TUiOrientation = (uoHorizontal, uoVertical);
```

#### class `TUiStackLayout`

- **Kế thừa**: `TPanel`

```pascal
  TUiStackLayout = class(TPanel)
    private FOrientation: TUiOrientation;
    private FGap: Int32;
    private FPadLeft: Int32;
    private FPadTop: Int32;
    private FPadRight: Int32;
    private FPadBottom: Int32;
    private FStretchCrossAxis: Boolean;
    private procedure SetOrientation(AValue: TUiOrientation);
    private procedure SetGap(AValue: Int32);
    private procedure SetStretchCrossAxis(AValue: Boolean);
    public constructor Create(AOwner: TComponent); override;
    public procedure SetPadding(AAll: Int32);
    public procedure SetMargins(ALeft: Int32; ATop: Int32; ARight: Int32; ABottom: Int32);
    public procedure Realign(); override;
    public property Orientation: TUiOrientation read FOrientation write SetOrientation;
    public property Gap: Int32 read FGap write SetGap;
    public property PadLeft: Int32 read FPadLeft write FPadLeft;
    public property PadTop: Int32 read FPadTop write FPadTop;
    public property PadRight: Int32 read FPadRight write FPadRight;
    public property PadBottom: Int32 read FPadBottom write FPadBottom;
    public property StretchCrossAxis: Boolean read FStretchCrossAxis write SetStretchCrossAxis;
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

| Phạm vi | Phương thức |
|---|---|
| `private` | `procedure SetOrientation(AValue: TUiOrientation);` |
| `private` | `procedure SetGap(AValue: Int32);` |
| `private` | `procedure SetStretchCrossAxis(AValue: Boolean);` |
| `public` | `constructor Create(AOwner: TComponent); override;` |
| `public` | `procedure SetPadding(AAll: Int32);` |
| `public` | `procedure SetMargins(ALeft: Int32; ATop: Int32; ARight: Int32; ABottom: Int32);` |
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

#### class `TUiGridLayout`

- **Kế thừa**: `TPanel`

```pascal
  TUiGridLayout = class(TPanel)
    private FColumns: Int32;
    private FRowHeight: Int32;
    private FGapX: Int32;
    private FGapY: Int32;
    private FPadding: Int32;
    private procedure SetColumns(AValue: Int32);
    private procedure SetRowHeight(AValue: Int32);
    private procedure SetGapX(AValue: Int32);
    private procedure SetGapY(AValue: Int32);
    private procedure SetPadding(AValue: Int32);
    public constructor Create(AOwner: TComponent); override;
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
| `public` | `constructor Create(AOwner: TComponent); override;` |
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
    Obj.Realign();
  finally
    Obj.Free();
  end;
end.
```

#### class `TUiWrapLayout`

- **Kế thừa**: `TPanel`

```pascal
  TUiWrapLayout = class(TPanel)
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

---

## Unit `ui.animate`

- **Archive / Object**: `libcoreui.a` | **Target**: `windows-x86_64` | **Types**: 3 | **Consts**: 0 | **Vars**: 0 | **Routines**: 4
- **Uses**: `gui.win32,gui.classes,gui.graphics,ui.theme`
- **External Libs**: `kernel32`

### Cây kế thừa Class
```text
TComponent
  `-- TUiTween
```

### Kiểu dữ liệu cơ bản (`type`: Alias, Enum, Set, Procedural)
```pascal
type
  TEasingKind = (ekLinear, ekEaseInQuad, ekEaseOutQuad, ekEaseInOutQuad, ekEaseOutCubic, ekEaseOutBack);
  TTweenStepEvent = procedure(AValue: Float32; ADone: Boolean) of object;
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

### Hàm & Thủ tục (`routines`)
| Khai báo | Mẫu gọi nhanh |
|---|---|
| `function UiEase(AKind: TEasingKind; AT: Float32): Float32;` | `Res := UiEase(AAKind, 1.0);` |
| `function UiLerpF(A: Float32; B: Float32; AT: Float32): Float32;` | `Res := UiLerpF(1.0, 1.0, 1.0);` |
| `function UiLerpI(A: Int32; B: Int32; AT: Float32): Int32;` | `Res := UiLerpI(0, 0, 1.0);` |
| `function UiLerpColor(AC1: TColor; AC2: TColor; AT: Float32): TColor;` | `Res := UiLerpColor(AAC1, AAC2, 1.0);` |

