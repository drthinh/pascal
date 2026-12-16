# Tài liệu Tham chiếu API SDK Pascal Windows x64

> Tạo tự động bởi `libinfo 1.2.0` trực tiếp từ metadata `.blaise.iface` (không cần mã nguồn `.pas`).

- **Tổng số Archive**: 1 | **Tổng số Unit**: 2

## Mục lục nhanh
| Archive | Unit | Types | Consts | Vars | Routines |
|---|---|---:|---:|---:|---:|
| `lib2dui.a` | [ui2d.charts](#unit-ui2d-charts) | 8 | 0 | 0 | 2 |
| `lib2dui.a` | [ui2d.scene](#unit-ui2d-scene) | 4 | 0 | 0 | 0 |

---

## Unit `ui2d.charts`

- **Archive / Object**: `lib2dui.a` | **Target**: `windows-x86_64` | **Types**: 8 | **Consts**: 0 | **Vars**: 0 | **Routines**: 2 | **Source**: `ui2d.charts.pas`
- **Uses**: `SysUtils,Math,gui.win32,gui.classes,gui.graphics,gui.controls,gui.d2d,ui.theme`

> 2DUI Charts — Hardware-Accelerated Direct2D Data Visualization Controls Components: TLineChart, TBarChart, TPieChart (Pie & Donut), TGaugeControl, TSparkline

### Cây kế thừa Class
```text
TD2DPaintBox
  `-- TLineChart
TD2DPaintBox
  `-- TBarChart
TD2DPaintBox
  `-- TPieChart
TD2DPaintBox
  `-- TGaugeControl
TD2DPaintBox
  `-- TSparkline
```

#### record `TChartSeries` *(line 20)*

```pascal
  TChartSeries = record
    public Name: string;
    public Color: TColor;
    public Values: array of Float64;
    public FillArea: Boolean;
  end;
```

#### class `TLineChart` *(line 27)*

- **Kế thừa**: `TD2DPaintBox`

```pascal
  TLineChart = class(TD2DPaintBox)
    private FTitle: string;
    private FShowGrid: Boolean;
    private FShowLegend: Boolean;
    private FShowPoints: Boolean;
    private FOuterBgColor: TColor;
    private FSurfaceColor: TColor;
    private FBorderColor: TColor;
    private FCornerRadius: Float32;
    private FShowBorder: Boolean;
    private FShowShadow: Boolean;
    private FSeries: array of ui2d.charts.TChartSeries;
    private FLabels: array of string;
    protected procedure DoPaint(); override;
    public constructor Create(AOwner: TComponent); override;
    public procedure Destroy(); override;
    public procedure ClearSeries();
    public function AddSeries(const AName: string; AColor: TColor; const AValues: array of Float64; AFillArea: Boolean = <default>): Int32;
    public procedure SetLabels(const ALabels: array of string);
    public property Title: string read FTitle write FTitle;
    public property ShowGrid: Boolean read FShowGrid write FShowGrid;
    public property ShowLegend: Boolean read FShowLegend write FShowLegend;
    public property ShowPoints: Boolean read FShowPoints write FShowPoints;
    public property OuterBackgroundColor: TColor read FOuterBgColor write FOuterBgColor;
    public property SurfaceColor: TColor read FSurfaceColor write FSurfaceColor;
    public property BorderColor: TColor read FBorderColor write FBorderColor;
    public property CornerRadius: Float32 read FCornerRadius write FCornerRadius;
    public property ShowBorder: Boolean read FShowBorder write FShowBorder;
    public property ShowShadow: Boolean read FShowShadow write FShowShadow;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `Title` | `string` | `read / write` |  |
| `ShowGrid` | `Boolean` | `read / write` |  |
| `ShowLegend` | `Boolean` | `read / write` |  |
| `ShowPoints` | `Boolean` | `read / write` |  |
| `OuterBackgroundColor` | `TColor` | `read / write` |  |
| `SurfaceColor` | `TColor` | `read / write` |  |
| `BorderColor` | `TColor` | `read / write` |  |
| `CornerRadius` | `Float32` | `read / write` |  |
| `ShowBorder` | `Boolean` | `read / write` |  |
| `ShowShadow` | `Boolean` | `read / write` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `protected` | `procedure DoPaint(); override;` | *(L42)* |
| `public` | `constructor Create(AOwner: TComponent); override;` | *(L44)* |
| `public` | `procedure Destroy(); override;` | *(L45)* |
| `public` | `procedure ClearSeries();` | *(L46)* |
| `public` | `function AddSeries(const AName: string; AColor: TColor; const AValues: array of Float64; AFillArea: Boolean = <default>): Int32;` | *(L47)* |
| `public` | `procedure SetLabels(const ALabels: array of string);` | *(L49)* |

**Mẫu sử dụng (`TLineChart`):**
```pascal
uses ui2d.charts;
var
  Obj: TLineChart;
begin
  Obj := TLineChart.Create(AAOwner);
  try
    Obj.Title := '...';
    Obj.ClearSeries();
  finally
    Obj.Free();
  end;
end.
```

#### record `TBarItem` *(line 62)*

```pascal
  TBarItem = record
    public LabelText: string;
    public Value: Float64;
    public Color: TColor;
  end;
```

#### class `TBarChart` *(line 68)*

- **Kế thừa**: `TD2DPaintBox`

```pascal
  TBarChart = class(TD2DPaintBox)
    private FTitle: string;
    private FShowGrid: Boolean;
    private FShowValues: Boolean;
    private FDefaultColor: TColor;
    private FOuterBgColor: TColor;
    private FSurfaceColor: TColor;
    private FBorderColor: TColor;
    private FCornerRadius: Float32;
    private FShowBorder: Boolean;
    private FShowShadow: Boolean;
    private FBars: array of ui2d.charts.TBarItem;
    protected procedure DoPaint(); override;
    public constructor Create(AOwner: TComponent); override;
    public procedure Destroy(); override;
    public procedure Clear();
    public function AddBar(const ALabel: string; AValue: Float64; AColor: TColor = <default>): Int32;
    public property Title: string read FTitle write FTitle;
    public property ShowGrid: Boolean read FShowGrid write FShowGrid;
    public property ShowValues: Boolean read FShowValues write FShowValues;
    public property DefaultColor: TColor read FDefaultColor write FDefaultColor;
    public property OuterBackgroundColor: TColor read FOuterBgColor write FOuterBgColor;
    public property SurfaceColor: TColor read FSurfaceColor write FSurfaceColor;
    public property BorderColor: TColor read FBorderColor write FBorderColor;
    public property CornerRadius: Float32 read FCornerRadius write FCornerRadius;
    public property ShowBorder: Boolean read FShowBorder write FShowBorder;
    public property ShowShadow: Boolean read FShowShadow write FShowShadow;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `Title` | `string` | `read / write` |  |
| `ShowGrid` | `Boolean` | `read / write` |  |
| `ShowValues` | `Boolean` | `read / write` |  |
| `DefaultColor` | `TColor` | `read / write` |  |
| `OuterBackgroundColor` | `TColor` | `read / write` |  |
| `SurfaceColor` | `TColor` | `read / write` |  |
| `BorderColor` | `TColor` | `read / write` |  |
| `CornerRadius` | `Float32` | `read / write` |  |
| `ShowBorder` | `Boolean` | `read / write` |  |
| `ShowShadow` | `Boolean` | `read / write` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `protected` | `procedure DoPaint(); override;` | *(L82)* |
| `public` | `constructor Create(AOwner: TComponent); override;` | *(L84)* |
| `public` | `procedure Destroy(); override;` | *(L85)* |
| `public` | `procedure Clear();` | *(L86)* |
| `public` | `function AddBar(const ALabel: string; AValue: Float64; AColor: TColor = <default>): Int32;` | *(L87)* |

**Mẫu sử dụng (`TBarChart`):**
```pascal
uses ui2d.charts;
var
  Obj: TBarChart;
begin
  Obj := TBarChart.Create(AAOwner);
  try
    Obj.Title := '...';
    Obj.Clear();
  finally
    Obj.Free();
  end;
end.
```

#### record `TPieSlice` *(line 100)*

```pascal
  TPieSlice = record
    public LabelText: string;
    public Value: Float64;
    public Color: TColor;
  end;
```

#### class `TPieChart` *(line 106)*

- **Kế thừa**: `TD2DPaintBox`

```pascal
  TPieChart = class(TD2DPaintBox)
    private FTitle: string;
    private FDonutRatio: Float32;
    private FCenterText: string;
    private FOuterBgColor: TColor;
    private FSurfaceColor: TColor;
    private FBorderColor: TColor;
    private FCornerRadius: Float32;
    private FShowBorder: Boolean;
    private FShowShadow: Boolean;
    private FSlices: array of ui2d.charts.TPieSlice;
    protected procedure DoPaint(); override;
    public constructor Create(AOwner: TComponent); override;
    public procedure Destroy(); override;
    public procedure Clear();
    public function AddSlice(const ALabel: string; AValue: Float64; AColor: TColor): Int32;
    public property Title: string read FTitle write FTitle;
    public property DonutRatio: Float32 read FDonutRatio write FDonutRatio;
    public property CenterText: string read FCenterText write FCenterText;
    public property OuterBackgroundColor: TColor read FOuterBgColor write FOuterBgColor;
    public property SurfaceColor: TColor read FSurfaceColor write FSurfaceColor;
    public property BorderColor: TColor read FBorderColor write FBorderColor;
    public property CornerRadius: Float32 read FCornerRadius write FCornerRadius;
    public property ShowBorder: Boolean read FShowBorder write FShowBorder;
    public property ShowShadow: Boolean read FShowShadow write FShowShadow;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `Title` | `string` | `read / write` |  |
| `DonutRatio` | `Float32` | `read / write` |  |
| `CenterText` | `string` | `read / write` |  |
| `OuterBackgroundColor` | `TColor` | `read / write` |  |
| `SurfaceColor` | `TColor` | `read / write` |  |
| `BorderColor` | `TColor` | `read / write` |  |
| `CornerRadius` | `Float32` | `read / write` |  |
| `ShowBorder` | `Boolean` | `read / write` |  |
| `ShowShadow` | `Boolean` | `read / write` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `protected` | `procedure DoPaint(); override;` | *(L119)* |
| `public` | `constructor Create(AOwner: TComponent); override;` | *(L121)* |
| `public` | `procedure Destroy(); override;` | *(L122)* |
| `public` | `procedure Clear();` | *(L123)* |
| `public` | `function AddSlice(const ALabel: string; AValue: Float64; AColor: TColor): Int32;` | *(L124)* |

**Mẫu sử dụng (`TPieChart`):**
```pascal
uses ui2d.charts;
var
  Obj: TPieChart;
begin
  Obj := TPieChart.Create(AAOwner);
  try
    Obj.Title := '...';
    Obj.Clear();
  finally
    Obj.Free();
  end;
end.
```

#### class `TGaugeControl` *(line 136)*

- **Kế thừa**: `TD2DPaintBox`

```pascal
  TGaugeControl = class(TD2DPaintBox)
    private FTitle: string;
    private FUnitText: string;
    private FMinVal: Float64;
    private FMaxVal: Float64;
    private FValue: Float64;
    private FAccentColor: TColor;
    private FWarnThreshold: Float64;
    private FDangerThreshold: Float64;
    private FOuterBgColor: TColor;
    private FSurfaceColor: TColor;
    private FBorderColor: TColor;
    private FCornerRadius: Float32;
    private FShowBorder: Boolean;
    private FShowShadow: Boolean;
    private procedure SetValue(AValue: Float64);
    protected procedure DoPaint(); override;
    public constructor Create(AOwner: TComponent); override;
    public procedure Destroy(); override;
    public property Title: string read FTitle write FTitle;
    public property UnitText: string read FUnitText write FUnitText;
    public property MinVal: Float64 read FMinVal write FMinVal;
    public property MaxVal: Float64 read FMaxVal write FMaxVal;
    public property Value: Float64 read FValue write SetValue;
    public property AccentColor: TColor read FAccentColor write FAccentColor;
    public property WarnThreshold: Float64 read FWarnThreshold write FWarnThreshold;
    public property DangerThreshold: Float64 read FDangerThreshold write FDangerThreshold;
    public property OuterBackgroundColor: TColor read FOuterBgColor write FOuterBgColor;
    public property SurfaceColor: TColor read FSurfaceColor write FSurfaceColor;
    public property BorderColor: TColor read FBorderColor write FBorderColor;
    public property CornerRadius: Float32 read FCornerRadius write FCornerRadius;
    public property ShowBorder: Boolean read FShowBorder write FShowBorder;
    public property ShowShadow: Boolean read FShowShadow write FShowShadow;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `Title` | `string` | `read / write` |  |
| `UnitText` | `string` | `read / write` |  |
| `MinVal` | `Float64` | `read / write` |  |
| `MaxVal` | `Float64` | `read / write` |  |
| `Value` | `Float64` | `read / write` |  |
| `AccentColor` | `TColor` | `read / write` |  |
| `WarnThreshold` | `Float64` | `read / write` |  |
| `DangerThreshold` | `Float64` | `read / write` |  |
| `OuterBackgroundColor` | `TColor` | `read / write` |  |
| `SurfaceColor` | `TColor` | `read / write` |  |
| `BorderColor` | `TColor` | `read / write` |  |
| `CornerRadius` | `Float32` | `read / write` |  |
| `ShowBorder` | `Boolean` | `read / write` |  |
| `ShowShadow` | `Boolean` | `read / write` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `private` | `procedure SetValue(AValue: Float64);` | *(L152)* |
| `protected` | `procedure DoPaint(); override;` | *(L154)* |
| `public` | `constructor Create(AOwner: TComponent); override;` | *(L156)* |
| `public` | `procedure Destroy(); override;` | *(L157)* |

**Mẫu sử dụng (`TGaugeControl`):**
```pascal
uses ui2d.charts;
var
  Obj: TGaugeControl;
begin
  Obj := TGaugeControl.Create(AAOwner);
  try
    Obj.Title := '...';
  finally
    Obj.Free();
  end;
end.
```

#### class `TSparkline` *(line 174)*

- **Kế thừa**: `TD2DPaintBox`

```pascal
  TSparkline = class(TD2DPaintBox)
    private FLineColor: TColor;
    private FFillColor: TColor;
    private FMaxPoints: Int32;
    private FOuterBgColor: TColor;
    private FSurfaceColor: TColor;
    private FBorderColor: TColor;
    private FCornerRadius: Float32;
    private FShowBorder: Boolean;
    private FShowShadow: Boolean;
    private FValues: array of Float64;
    protected procedure DoPaint(); override;
    public constructor Create(AOwner: TComponent); override;
    public procedure Destroy(); override;
    public procedure SetValues(const AVals: array of Float64);
    public procedure PushValue(AVal: Float64);
    public property LineColor: TColor read FLineColor write FLineColor;
    public property FillColor: TColor read FFillColor write FFillColor;
    public property MaxPoints: Int32 read FMaxPoints write FMaxPoints;
    public property OuterBackgroundColor: TColor read FOuterBgColor write FOuterBgColor;
    public property SurfaceColor: TColor read FSurfaceColor write FSurfaceColor;
    public property BorderColor: TColor read FBorderColor write FBorderColor;
    public property CornerRadius: Float32 read FCornerRadius write FCornerRadius;
    public property ShowBorder: Boolean read FShowBorder write FShowBorder;
    public property ShowShadow: Boolean read FShowShadow write FShowShadow;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `LineColor` | `TColor` | `read / write` |  |
| `FillColor` | `TColor` | `read / write` |  |
| `MaxPoints` | `Int32` | `read / write` |  |
| `OuterBackgroundColor` | `TColor` | `read / write` |  |
| `SurfaceColor` | `TColor` | `read / write` |  |
| `BorderColor` | `TColor` | `read / write` |  |
| `CornerRadius` | `Float32` | `read / write` |  |
| `ShowBorder` | `Boolean` | `read / write` |  |
| `ShowShadow` | `Boolean` | `read / write` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `protected` | `procedure DoPaint(); override;` | *(L187)* |
| `public` | `constructor Create(AOwner: TComponent); override;` | *(L189)* |
| `public` | `procedure Destroy(); override;` | *(L190)* |
| `public` | `procedure SetValues(const AVals: array of Float64);` | *(L191)* |
| `public` | `procedure PushValue(AVal: Float64);` | *(L192)* |

**Mẫu sử dụng (`TSparkline`):**
```pascal
uses ui2d.charts;
var
  Obj: TSparkline;
begin
  Obj := TSparkline.Create(AAOwner);
  try
    { Obj.LineColor: TColor }
    Obj.SetValues(1.0);
  finally
    Obj.Free();
  end;
end.
```

### Hàm & Thủ tục (`routines`)
| Khai báo | Mẫu gọi nhanh | Mô tả |
|---|---|---|
| `procedure Ui2DBeginCardFrame(ACtrl: TWinControl; D: TD2DCanvas; const Th: TUiTheme; W: Float32; H: Float32; AOuterBg: TColor; ASurfaceClr: TColor; ACornerRadius: Float32; AShowShadow: Boolean; out APad: Float32; out ALeft: Float32; out ATop: Float32; out ARight: Float32; out ABottom: Float32);` | `Ui2DBeginCardFrame(AACtrl, AD, ATh, 1.0, 1.0, AAOuterBg, AASurfaceClr, 1.0, True, OutAPad, OutALeft, OutATop, OutARight, OutABottom);` | *(L204)* |
| `procedure Ui2DEndCardFrame(D: TD2DCanvas; const Th: TUiTheme; ALeft: Float32; ATop: Float32; ARight: Float32; ABottom: Float32; ABorderClr: TColor; ACornerRadius: Float32; AShowBorder: Boolean);` | `Ui2DEndCardFrame(AD, ATh, 1.0, 1.0, 1.0, 1.0, AABorderClr, 1.0, True);` | *(L209)* |

---

## Unit `ui2d.scene`

- **Archive / Object**: `lib2dui.a` | **Target**: `windows-x86_64` | **Types**: 4 | **Consts**: 0 | **Vars**: 0 | **Routines**: 0 | **Source**: `ui2d.scene.pas`
- **Uses**: `SysUtils,gui.win32,gui.classes,gui.graphics,gui.controls,gui.d2d,ui.theme,ui2d.charts`

> 2DUI Interactive Scene — Pan/Zoom Direct2D Canvas with Retained Shape Nodes & Hit-Testing

### Cây kế thừa Class
```text
TD2DPaintBox
  `-- TCanvas2DScene
```

### Kiểu dữ liệu cơ bản (`type`: Alias, Enum, Set, Procedural)
```pascal
type
  TSceneNodeKind = (snRect, snRoundRect, snEllipse, snLine, snText);
  TSceneNodeEvent = procedure(Sender: TObject; ANodeIndex: Int32) of object;
```

#### record `TSceneNode` *(line 21)*

```pascal
  TSceneNode = record
    public Id: Int32;
    public Kind: TSceneNodeKind;
    public X: Float32;
    public Y: Float32;
    public W: Float32;
    public H: Float32;
    public Radius: Float32;
    public StrokeWidth: Float32;
    public FillColor: TColor;
    public StrokeColor: TColor;
    public FillAlpha: UInt8;
    public LabelText: string;
    public Tag: Int64;
    public Selected: Boolean;
  end;
```

#### class `TCanvas2DScene` *(line 40)*

- **Kế thừa**: `TD2DPaintBox`

```pascal
  TCanvas2DScene = class(TD2DPaintBox)
    private FNodes: array of ui2d.scene.TSceneNode;
    private FPanX: Float32;
    private FPanY: Float32;
    private FZoom: Float32;
    private FShowGrid: Boolean;
    private FSelectedIndex: Int32;
    private FDragging: Boolean;
    private FDragStartX: Int32;
    private FDragStartY: Int32;
    private FDragStartPanX: Float32;
    private FDragStartPanY: Float32;
    private FDragMoved: Boolean;
    private FOuterBgColor: TColor;
    private FSurfaceColor: TColor;
    private FBorderColor: TColor;
    private FCornerRadius: Float32;
    private FShowBorder: Boolean;
    private FShowShadow: Boolean;
    private FOnNodeClick: TSceneNodeEvent;
    private procedure SetZoom(AValue: Float32);
    private procedure SetShowGrid(AValue: Boolean);
    protected procedure DoPaint(); override;
    protected procedure DoMouseDown(AButton: TMouseButton; AX: Int32; AY: Int32); override;
    protected procedure DoMouseMove(AX: Int32; AY: Int32); override;
    protected procedure DoMouseUp(AButton: TMouseButton; AX: Int32; AY: Int32); override;
    protected procedure DoMouseWheel(ADelta: Int32; AX: Int32; AY: Int32); override;
    public constructor Create(AOwner: TComponent); override;
    public procedure Destroy(); override;
    public procedure ClearNodes();
    public function NodeCount(): Int32;
    public function AddRect(AX: Float32; AY: Float32; AW: Float32; AH: Float32; AFill: TColor; AStroke: TColor; const ALabel: string = <default>; ATag: Int64 = <default>): Int32;
    public function AddRoundRect(AX: Float32; AY: Float32; AW: Float32; AH: Float32; ARadius: Float32; AFill: TColor; AStroke: TColor; const ALabel: string = <default>; ATag: Int64 = <default>): Int32;
    public function AddEllipse(ACx: Float32; ACy: Float32; ARx: Float32; ARy: Float32; AFill: TColor; AStroke: TColor; const ALabel: string = <default>; ATag: Int64 = <default>): Int32;
    public function AddLine(AX1: Float32; AY1: Float32; AX2: Float32; AY2: Float32; AStroke: TColor; AWidth: Float32 = <default>): Int32;
    public function AddText(AX: Float32; AY: Float32; AW: Float32; AH: Float32; const AText: string; AColor: TColor): Int32;
    public function HitTest(AScreenX: Int32; AScreenY: Int32): Int32;
    public procedure SelectNode(AIndex: Int32);
    public procedure ZoomBy(AFactor: Float32);
    public procedure ResetView();
    public property PanX: Float32 read FPanX write FPanX;
    public property PanY: Float32 read FPanY write FPanY;
    public property Zoom: Float32 read FZoom write SetZoom;
    public property ShowGrid: Boolean read FShowGrid write SetShowGrid;
    public property SelectedIndex: Int32 read FSelectedIndex;
    public property OuterBackgroundColor: TColor read FOuterBgColor write FOuterBgColor;
    public property SurfaceColor: TColor read FSurfaceColor write FSurfaceColor;
    public property BorderColor: TColor read FBorderColor write FBorderColor;
    public property CornerRadius: Float32 read FCornerRadius write FCornerRadius;
    public property ShowBorder: Boolean read FShowBorder write FShowBorder;
    public property ShowShadow: Boolean read FShowShadow write FShowShadow;
    public property OnNodeClick: TSceneNodeEvent read FOnNodeClick write FOnNodeClick;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `PanX` | `Float32` | `read / write` |  |
| `PanY` | `Float32` | `read / write` |  |
| `Zoom` | `Float32` | `read / write` |  |
| `ShowGrid` | `Boolean` | `read / write` |  |
| `SelectedIndex` | `Int32` | `read` |  |
| `OuterBackgroundColor` | `TColor` | `read / write` |  |
| `SurfaceColor` | `TColor` | `read / write` |  |
| `BorderColor` | `TColor` | `read / write` |  |
| `CornerRadius` | `Float32` | `read / write` |  |
| `ShowBorder` | `Boolean` | `read / write` |  |
| `ShowShadow` | `Boolean` | `read / write` |  |
| `OnNodeClick` | `TSceneNodeEvent` | `read / write` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `private` | `procedure SetZoom(AValue: Float32);` | *(L61)* |
| `private` | `procedure SetShowGrid(AValue: Boolean);` | *(L62)* |
| `protected` | `procedure DoPaint(); override;` | *(L64)* |
| `protected` | `procedure DoMouseDown(AButton: TMouseButton; AX: Int32; AY: Int32); override;` | *(L65)* |
| `protected` | `procedure DoMouseMove(AX: Int32; AY: Int32); override;` | *(L66)* |
| `protected` | `procedure DoMouseUp(AButton: TMouseButton; AX: Int32; AY: Int32); override;` | *(L67)* |
| `protected` | `procedure DoMouseWheel(ADelta: Int32; AX: Int32; AY: Int32); override;` | *(L68)* |
| `public` | `constructor Create(AOwner: TComponent); override;` | *(L70)* |
| `public` | `procedure Destroy(); override;` | *(L71)* |
| `public` | `procedure ClearNodes();` | *(L72)* |
| `public` | `function NodeCount(): Int32;` | *(L73)* |
| `public` | `function AddRect(AX: Float32; AY: Float32; AW: Float32; AH: Float32; AFill: TColor; AStroke: TColor; const ALabel: string = <default>; ATag: Int64 = <default>): Int32;` | *(L74)* |
| `public` | `function AddRoundRect(AX: Float32; AY: Float32; AW: Float32; AH: Float32; ARadius: Float32; AFill: TColor; AStroke: TColor; const ALabel: string = <default>; ATag: Int64 = <default>): Int32;` | *(L76)* |
| `public` | `function AddEllipse(ACx: Float32; ACy: Float32; ARx: Float32; ARy: Float32; AFill: TColor; AStroke: TColor; const ALabel: string = <default>; ATag: Int64 = <default>): Int32;` | *(L78)* |
| `public` | `function AddLine(AX1: Float32; AY1: Float32; AX2: Float32; AY2: Float32; AStroke: TColor; AWidth: Float32 = <default>): Int32;` | *(L80)* |
| `public` | `function AddText(AX: Float32; AY: Float32; AW: Float32; AH: Float32; const AText: string; AColor: TColor): Int32;` | *(L82)* |
| `public` | `function HitTest(AScreenX: Int32; AScreenY: Int32): Int32;` | *(L83)* |
| `public` | `procedure SelectNode(AIndex: Int32);` | *(L84)* |
| `public` | `procedure ZoomBy(AFactor: Float32);` | *(L85)* |
| `public` | `procedure ResetView();` | *(L86)* |

**Mẫu sử dụng (`TCanvas2DScene`):**
```pascal
uses ui2d.scene;
var
  Obj: TCanvas2DScene;
begin
  Obj := TCanvas2DScene.Create(AAOwner);
  try
    { Obj.PanX: Float32 }
    Obj.ClearNodes();
  finally
    Obj.Free();
  end;
end.
```

