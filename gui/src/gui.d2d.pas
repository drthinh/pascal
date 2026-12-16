{
  GUI Direct2D + DirectWrite + WIC (Opt-in Hardware/WARP Rendering for Windows x64)
  Zero static imports: dynamically loads d2d1.dll, dwrite.dll, and ole32/WIC on demand.
}
unit gui.d2d;

interface

uses
  gui.win32,
  gui.classes,
  gui.graphics,
  gui.controls;

type
  TD2DColor = packed record
    R, G, B, A: Float32;
  end;

  TD2DPoint = packed record
    X, Y: Float32;
  end;

  TD2DRect = packed record
    Left, Top, Right, Bottom: Float32;
  end;

  TD2DRoundedRect = packed record
    Rect: TD2DRect;
    RadiusX, RadiusY: Float32;
  end;

  TD2DEllipse = packed record
    PointX, PointY: Float32;
    RadiusX, RadiusY: Float32;
  end;

  TD2DGradientStop = packed record
    Position: Float32;
    Color: TD2DColor;
  end;

  TD2DMatrix3x2 = packed record
    M11, M12: Float32;
    M21, M22: Float32;
    DX, DY: Float32;
  end;

  TD2DRadialGradProps = packed record
    CenterX, CenterY: Float32;
    OriginX, OriginY: Float32;
    RadiusX, RadiusY: Float32;
  end;

  TD2DSizeF = packed record
    Width, Height: Float32;
  end;

  TDWriteTextMetrics = packed record
    Left, Top: Float32;
    Width, WidthInclTrailing: Float32;
    Height: Float32;
    LayoutWidth, LayoutHeight: Float32;
    MaxBidiDepth, LineCount: UInt32;
  end;

  TD2DTextAlign = (dtaLeft, dtaCenter, dtaRight);
  TD2DVertAlign = (dvaTop, dvaMiddle, dvaBottom);
  TD2DDashStyle = (ddsSolid, ddsDash, ddsDot);

  TD2DImage = class
  private
    FBitmap: Pointer;
    FWidth: UInt32;
    FHeight: UInt32;
  public
    constructor Create;
    destructor Destroy; override;
    procedure ReleaseResources;
    function Valid(): Boolean;
    property Width: UInt32 read FWidth;
    property Height: UInt32 read FHeight;
  end;

  TD2DOffscreenBitmap = class
  private
    FBmpTarget: Pointer;
    FWidth: Float32;
    FHeight: Float32;
  public
    constructor Create;
    destructor Destroy; override;
    procedure ReleaseResources;
    function Valid(): Boolean;
    function BeginDraw(): Boolean;
    procedure EndDraw;
    procedure Clear(const AColor: TD2DColor);
    property TargetPtr: Pointer read FBmpTarget;
    property Width: Float32 read FWidth;
    property Height: Float32 read FHeight;
  end;

  TDWriteCacheEntry = record
    Fmt: Pointer;
    FontName: string;
    FontSizePt: Float32;
    Bold: Boolean;
    Italic: Boolean;
    HAlign: TD2DTextAlign;
    VAlign: TD2DVertAlign;
    WordWrap: Boolean;
  end;

  TD2DCanvas = class
  private
    FRenderTarget: Pointer;
    FSolidBrush: Pointer;
    FStrokeDash: Pointer;
    FStrokeDot: Pointer;
    FTargetHwnd: Pointer;
    FLastW: UInt32;
    FLastH: UInt32;
    FLastDpi: UInt32;
    FDrawing: Boolean;
    FTextCache: array[0..31] of TDWriteCacheEntry;
    FTextCacheCursor: Int32;
    FLastBrushColor: TD2DColor;
    FHasBrushColor: Boolean;
    function EnsureTarget(AHwnd: Pointer; ADpi: UInt32; APixW, APixH: UInt32): Boolean;
    function PrepareBrush(const AColor: TD2DColor): Pointer;
    function GetStrokeStyle(ADash: TD2DDashStyle): Pointer;
    function GetOrCreateTextFormat(const AFontName: string; AFontSizePt: Float32;
      ABold, AItalic: Boolean; AHAlign: TD2DTextAlign; AVAlign: TD2DVertAlign;
      AWordWrap: Boolean): Pointer;
    procedure ClearTextFormatCache;
  public
    constructor Create;
    destructor Destroy; override;
    procedure ReleaseResources;
    function HasTarget(): Boolean;
    procedure Resize(APixW, APixH: UInt32);
    function BeginPaint(AHwnd: Pointer; ADpi: UInt32; APixW, APixH: UInt32): Boolean;
    procedure EndPaint;
    procedure Clear(const AColor: TD2DColor);
    procedure PushClip(ALeft, ATop, ARight, ABottom: Float32);
    procedure PopClip;
    procedure FillRect(ALeft, ATop, ARight, ABottom: Float32; const AColor: TD2DColor);
    procedure DrawRect(ALeft, ATop, ARight, ABottom: Float32; const AColor: TD2DColor;
      AStrokeWidth: Float32 = 1.0);
    procedure FillRoundRect(ALeft, ATop, ARight, ABottom, ARadiusX, ARadiusY: Float32;
      const AColor: TD2DColor);
    procedure DrawRoundRect(ALeft, ATop, ARight, ABottom, ARadiusX, ARadiusY: Float32;
      const AColor: TD2DColor; AStrokeWidth: Float32 = 1.0);
    procedure FillEllipse(ACx, ACy, ARx, ARy: Float32; const AColor: TD2DColor);
    procedure DrawEllipse(ACx, ACy, ARx, ARy: Float32; const AColor: TD2DColor;
      AStrokeWidth: Float32 = 1.0);
    procedure DrawLine(AX1, AY1, AX2, AY2: Float32; const AColor: TD2DColor;
      AStrokeWidth: Float32 = 1.0; ADash: TD2DDashStyle = ddsSolid);
    procedure DrawPolyline(const APts: array of TD2DPoint; const AColor: TD2DColor;
      AStrokeWidth: Float32 = 1.5; ADash: TD2DDashStyle = ddsSolid);
    procedure FillPolygon(const APts: array of TD2DPoint; const AColor: TD2DColor);
    procedure FillLinearGradientRect(ALeft, ATop, ARight, ABottom: Float32;
      const AStartColor, AEndColor: TD2DColor; AVertical: Boolean = True);
    procedure FillRadialGradientEllipse(ACx, ACy, ARx, ARy: Float32;
      const ACenterColor, AEdgeColor: TD2DColor);
    procedure FillRadialGradientRect(ALeft, ATop, ARight, ABottom: Float32;
      const ACenterColor, AEdgeColor: TD2DColor);
    procedure SetTransform(const AMat: TD2DMatrix3x2);
    procedure ResetTransform;
    procedure SetTranslate(ADx, ADy: Float32);
    procedure SetScale(ASx, ASy: Float32; ACx: Float32 = 0.0; ACy: Float32 = 0.0);
    procedure SetRotate(AAngleDeg: Float32; ACx: Float32 = 0.0; ACy: Float32 = 0.0);
    function MeasureText(const AText: string; AMaxW, AMaxH: Float32;
      out AOutW, AOutH: Float32; const AFontName: string = 'Segoe UI';
      AFontSizePt: Float32 = 10.0; ABold: Boolean = False; AItalic: Boolean = False;
      AWordWrap: Boolean = True): Boolean;
    procedure DrawText(const AText: string; ALeft, ATop, ARight, ABottom: Float32;
      const AColor: TD2DColor; const AFontName: string = 'Segoe UI';
      AFontSizePt: Float32 = 10.0; ABold: Boolean = False; AItalic: Boolean = False;
      AHAlign: TD2DTextAlign = dtaLeft; AVAlign: TD2DVertAlign = dvaTop;
      AWordWrap: Boolean = True);
    function LoadImageFromFile(const AFilePath: string): TD2DImage;
    procedure DrawImage(AImg: TD2DImage; ALeft, ATop, ARight, ABottom: Float32;
      AOpacity: Float32 = 1.0);
    procedure DrawImageRect(AImg: TD2DImage;
      ASrcL, ASrcT, ASrcR, ASrcB, ADstL, ADstT, ADstR, ADstB: Float32;
      AOpacity: Float32 = 1.0);
    function CreateOffscreen(AWidth, AHeight: Float32): TD2DOffscreenBitmap;
    procedure DrawOffscreenBitmap(AOff: TD2DOffscreenBitmap;
      ADstL, ADstT, ADstR, ADstB: Float32; AOpacity: Float32 = 1.0);
  end;

  TD2DPaintBox = class(TWinControl)
  private
    FD2D: TD2DCanvas;
    FOnD2DPaint: TNotifyEvent;
  protected
    procedure DoPaint; override;
    procedure DoResize; override;
    procedure DoEnter; override;
    procedure DoExit; override;
    procedure ChangeScale(ANewDpi: UInt32); override;
    procedure HandleDestroy; override;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    function IsAvailable(): Boolean;
    property D2D: TD2DCanvas read FD2D;
    property OnPaint: TNotifyEvent read FOnD2DPaint write FOnD2DPaint;
  end;

function IsDirect2DAvailable(): Boolean;
function D2DRGB(R, G, B: UInt8): TD2DColor;
function D2DRGBA(R, G, B, A: UInt8): TD2DColor;
function D2DPt(X, Y: Float32): TD2DPoint;
function ColorToD2D(AColor: TColor; AAlpha: Float32 = 1.0): TD2DColor;

implementation

const
  D2DERR_RECREATE_TARGET_VAL = Int32(-2003238900); { $8899000C }

  IID_ID2D1FactoryBytes: array[0..15] of UInt8 = (
    $47, $22, $15, $06, $50, $6F, $5A, $46,
    $92, $45, $11, $8B, $FD, $3B, $60, $07
  );
  IID_IDWriteFactoryBytes: array[0..15] of UInt8 = (
    $5A, $EE, $59, $B8, $38, $D8, $5B, $4B,
    $A2, $E8, $1A, $DC, $7D, $93, $DB, $48
  );
  CLSID_WICImagingFactoryBytes: array[0..15] of UInt8 = (
    $62, $F2, $CA, $CA, $70, $93, $15, $46,
    $A1, $3B, $9F, $55, $39, $DA, $4C, $0A
  );
  IID_IWICImagingFactoryBytes: array[0..15] of UInt8 = (
    $A9, $C8, $5E, $EC, $95, $C3, $14, $43,
    $9C, $77, $54, $D7, $A9, $35, $FF, $70
  );
  GUID_WICPixelFormat32bppPBGRA_Bytes: array[0..15] of UInt8 = (
    $24, $C3, $DD, $6F, $03, $4E, $FE, $4B,
    $B1, $85, $3D, $77, $76, $8D, $C9, $10
  );

type
  TPointerArray = array[0..127] of Pointer;
  PPointerArray = ^TPointerArray;

  TD2DCreateFactoryFn = function(AFactoryType: UInt32; ARiid, AOpts: Pointer;
    AOutFactory: PPointer): Int32; cdecl;
  TDWriteCreateFactoryFn = function(AFactoryType: UInt32; ARiid: Pointer;
    AOutFactory: PPointer): Int32; cdecl;
  TCoInitializeExFn = function(AReserved: Pointer; ACoInit: UInt32): Int32; cdecl;
  TCoCreateInstanceFn = function(AClsId, AUnkOuter: Pointer; AClsCtx: UInt32;
    ARiid: Pointer; AOutObj: PPointer): Int32; cdecl;

  TIUnknownReleaseFn = function(AThis: Pointer): UInt32; cdecl;
  TID2D1CreatePathGeomFn = function(AThis: Pointer; AOutGeom: PPointer): Int32; cdecl;
  TID2D1CreateStrokeStyleFn = function(AThis, AProps, ADashes: Pointer;
    ADashCount: UInt32; AOutStyle: PPointer): Int32; cdecl;
  TID2D1CreateHwndRtFn = function(AThis, ARtProps, AHwndRtProps: Pointer;
    AOutRt: PPointer): Int32; cdecl;

  TID2D1PathOpenFn = function(AThis: Pointer; AOutSink: PPointer): Int32; cdecl;
  TID2D1SinkBeginFigureFn = procedure(AThis: Pointer; AStartPt: UInt64;
    AFigBegin: UInt32); cdecl;
  TID2D1SinkAddLineFn = procedure(AThis: Pointer; APt: UInt64); cdecl;
  TID2D1SinkEndFigureFn = procedure(AThis: Pointer; AFigEnd: UInt32); cdecl;
  TID2D1SinkCloseFn = function(AThis: Pointer): Int32; cdecl;

  TID2D1CreateBitmapWicFn = function(AThis, AWicSrc, ABmpProps: Pointer;
    AOutBmp: PPointer): Int32; cdecl;
  TID2D1CreateBrushFn = function(AThis, AColor, ABrushProps: Pointer;
    AOutBrush: PPointer): Int32; cdecl;
  TID2D1CreateStopsFn = function(AThis, AStops: Pointer; ACount: UInt32;
    AGamma, AExtendMode: UInt32; AOutStops: PPointer): Int32; cdecl;
  TID2D1CreateLinGradFn = function(AThis, ALinProps, ABrushProps, AStops: Pointer;
    AOutBrush: PPointer): Int32; cdecl;
  TID2D1CreateRadGradFn = function(AThis, ARadProps, ABrushProps, AStops: Pointer;
    AOutBrush: PPointer): Int32; cdecl;
  TID2D1CreateCompatRtFn = function(AThis, ASizeF, ASizeU, APixFmt: Pointer;
    AOpts: UInt32; AOutRt: PPointer): Int32; cdecl;
  TID2D1GetBitmapFn = function(AThis: Pointer; AOutBmp: PPointer): Int32; cdecl;
  TID2D1SetTransformFn = procedure(AThis, AMatrixPtr: Pointer); cdecl;
  TIDWriteCreateTextLayoutFn = function(AThis, AStr: Pointer; AStrLen: UInt32;
    AFmt: Pointer; AMaxW, AMaxH: Float32; AOutLayout: PPointer): Int32; cdecl;
  TIDWriteGetMetricsFn = function(AThis, AMetricsPtr: Pointer): Int32; cdecl;
  TID2D1SetColorFn = procedure(AThis, AColor: Pointer); cdecl;
  TID2D1DrawLineFn = procedure(AThis: Pointer; AP0, AP1: UInt64;
    ABrush: Pointer; AStrokeWidth: Float32; AStrokeStyle: Pointer); cdecl;
  TID2D1DrawGeomFn = procedure(AThis, AShape, ABrush: Pointer;
    AStrokeWidth: Float32; AStrokeStyle: Pointer); cdecl;
  TID2D1FillGeomFn = procedure(AThis, AShape, ABrush: Pointer); cdecl;
  TID2D1FillPathGeomFn = procedure(AThis, AGeom, ABrush, AOpacityBrush: Pointer); cdecl;
  TID2D1DrawBitmapFn = procedure(AThis, ABmp, ADestRect: Pointer;
    AOpacity: Float32; AInterpMode: UInt32; ASrcRect: Pointer); cdecl;
  TID2D1DrawTextFn = procedure(AThis, AStr: Pointer; AStrLen: UInt32;
    ATextFormat, ALayoutRect, ABrush: Pointer;
    AOptions, AMeasuringMode: UInt32); cdecl;
  TID2D1SetModeFn = procedure(AThis: Pointer; AMode: UInt32); cdecl;
  TID2D1PushClipFn = procedure(AThis, ARectPtr: Pointer; AMode: UInt32); cdecl;
  TID2D1PopClipFn = procedure(AThis: Pointer); cdecl;
  TID2D1ClearFn = procedure(AThis, AColor: Pointer); cdecl;
  TID2D1BeginDrawFn = procedure(AThis: Pointer); cdecl;
  TID2D1EndDrawFn = function(AThis, ATag1, ATag2: Pointer): Int32; cdecl;
  TID2D1SetDpiFn = procedure(AThis: Pointer; ADpiX, ADpiY: Float32); cdecl;
  TID2D1ResizeFn = function(AThis, ASizePtr: Pointer): Int32; cdecl;

  TIDWriteCreateTextFormatFn = function(AThis, AFamily, AFontColl: Pointer;
    AWeight, AStyle, AStretch: UInt32; AFontSize: Float32;
    ALocale: Pointer; AOutFmt: PPointer): Int32; cdecl;
  TIDWriteSetUintFn = function(AThis: Pointer; AVal: UInt32): Int32; cdecl;

  TWicCreateDecoderFn = function(AThis, AFname, AVendor: Pointer;
    AAccess, AOpts: UInt32; AOutDec: PPointer): Int32; cdecl;
  TWicGetFrameFn = function(AThis: Pointer; AIndex: UInt32; AOutFrame: PPointer): Int32; cdecl;
  TWicCreateConverterFn = function(AThis: Pointer; AOutConv: PPointer): Int32; cdecl;
  TWicConvInitFn = function(AThis, ASrc, ADstFmt: Pointer; ADither: UInt32;
    APal: Pointer; AAlphaThresh: Float64; APalTrans: UInt32): Int32; cdecl;
  TWicGetSizeFn = function(AThis: Pointer; AWPtr, AHPtr: PUInt32): Int32; cdecl;

  TD2DRtProps = packed record
    RtType: UInt32;
    DxgiFormat: UInt32;
    AlphaMode: UInt32;
    DpiX: Float32;
    DpiY: Float32;
    Usage: UInt32;
    MinLevel: UInt32;
  end;

  TD2DHwndRtProps = packed record
    Hwnd: Pointer;
    PixW: UInt32;
    PixH: UInt32;
    PresentOptions: UInt32;
    Pad: UInt32;
  end;

  TD2DStrokeProps = packed record
    StartCap: UInt32;
    EndCap: UInt32;
    DashCap: UInt32;
    LineJoin: UInt32;
    MiterLimit: Float32;
    DashStyle: UInt32;
    DashOffset: Float32;
  end;

  TD2DLinearGradProps = packed record
    StartX, StartY: Float32;
    EndX, EndY: Float32;
  end;

  TD2DSizeU = packed record
    Width, Height: UInt32;
  end;

function Sin(X: Float64): Float64; external name '_BlaiseSin';
function Cos(X: Float64): Float64; external name '_BlaiseCos';

var
  GModD2D1: Pointer;
  GModDWrite: Pointer;
  GModOle32: Pointer;
  GD2DFactory: Pointer;
  GDWriteFactory: Pointer;
  GWicFactory: Pointer;
  GFactoriesInit: Boolean;
  GWicInit: Boolean;

function ComSlot(AObj: Pointer; AIndex: Int): Pointer;
begin
  Result := PPointerArray(PPointer(AObj)^)^[AIndex];
end;

procedure SafeReleaseCom(var AObj: Pointer);
var
  Fn: TIUnknownReleaseFn;
begin
  if AObj <> nil then
  begin
    Fn := TIUnknownReleaseFn(ComSlot(AObj, 2));
    Fn(AObj);
    AObj := nil;
  end;
end;

function LoadD2DModule(var ACached: Pointer; const ADllName: string): Pointer;
var
  WLib: TWideBuf;
begin
  if ACached = nil then
  begin
    WLib := Utf8ToWide(ADllName);
    ACached := GetModuleHandleW(WidePtr(WLib));
    if ACached = nil then
      ACached := LoadLibraryW(WidePtr(WLib));
  end;
  Result := ACached;
end;

function EnsureFactories(): Boolean;
var
  ModD2D, ModDW: Pointer;
  FnD2D: TD2DCreateFactoryFn;
  FnDW: TDWriteCreateFactoryFn;
  Hr: Int32;
begin
  if GFactoriesInit then
    Exit(GD2DFactory <> nil);
  GFactoriesInit := True;

  ModD2D := LoadD2DModule(GModD2D1, 'd2d1.dll');
  if ModD2D = nil then Exit(False);
  FnD2D := TD2DCreateFactoryFn(GetProcAddress(ModD2D, PChar('D2D1CreateFactory')));
  if not Assigned(FnD2D) then Exit(False);

  Hr := FnD2D(0, @IID_ID2D1FactoryBytes[0], nil, @GD2DFactory);
  if (Hr < 0) or (GD2DFactory = nil) then
  begin
    GD2DFactory := nil;
    Exit(False);
  end;

  ModDW := LoadD2DModule(GModDWrite, 'dwrite.dll');
  if ModDW <> nil then
  begin
    FnDW := TDWriteCreateFactoryFn(GetProcAddress(ModDW, PChar('DWriteCreateFactory')));
    if Assigned(FnDW) then
    begin
      Hr := FnDW(0, @IID_IDWriteFactoryBytes[0], @GDWriteFactory);
      if Hr < 0 then
        GDWriteFactory := nil;
    end;
  end;
  Result := True;
end;

function EnsureWicFactory(): Boolean;
var
  ModOle: Pointer;
  FnInit: TCoInitializeExFn;
  FnCreate: TCoCreateInstanceFn;
  Hr: Int32;
begin
  if GWicInit then
    Exit(GWicFactory <> nil);
  GWicInit := True;
  ModOle := LoadD2DModule(GModOle32, 'ole32.dll');
  if ModOle = nil then Exit(False);

  FnInit := TCoInitializeExFn(GetProcAddress(ModOle, PChar('CoInitializeEx')));
  FnCreate := TCoCreateInstanceFn(GetProcAddress(ModOle, PChar('CoCreateInstance')));
  if not Assigned(FnCreate) then Exit(False);

  if Assigned(FnInit) then
    FnInit(nil, 2); { COINIT_APARTMENTTHREADED; RPC_E_CHANGED_MODE is safe to ignore }

  Hr := FnCreate(@CLSID_WICImagingFactoryBytes[0], nil, 1 {CLSCTX_INPROC_SERVER},
    @IID_IWICImagingFactoryBytes[0], @GWicFactory);
  if Hr < 0 then
    GWicFactory := nil;
  Result := GWicFactory <> nil;
end;

function IsDirect2DAvailable(): Boolean;
begin
  Result := EnsureFactories();
end;

function D2DRGB(R, G, B: UInt8): TD2DColor;
begin
  Result.R := R / 255.0;
  Result.G := G / 255.0;
  Result.B := B / 255.0;
  Result.A := 1.0;
end;

function D2DRGBA(R, G, B, A: UInt8): TD2DColor;
begin
  Result.R := R / 255.0;
  Result.G := G / 255.0;
  Result.B := B / 255.0;
  Result.A := A / 255.0;
end;

function D2DPt(X, Y: Float32): TD2DPoint;
begin
  Result.X := X;
  Result.Y := Y;
end;

function ColorToD2D(AColor: TColor; AAlpha: Float32 = 1.0): TD2DColor;
begin
  Result.R := (AColor and $FF) / 255.0;
  Result.G := ((AColor shr 8) and $FF) / 255.0;
  Result.B := ((AColor shr 16) and $FF) / 255.0;
  Result.A := AAlpha;
end;

function PackPt(X, Y: Float32): UInt64;
var
  UX, UY: UInt32;
begin
  UX := PUInt32(@X)^;
  UY := PUInt32(@Y)^;
  Result := UInt64(UX) or (UInt64(UY) shl 32);
end;

function MakeRectF(ALeft, ATop, ARight, ABottom: Float32): TD2DRect;
begin
  Result.Left := ALeft;
  Result.Top := ATop;
  Result.Right := ARight;
  Result.Bottom := ABottom;
end;

{ TD2DImage }

constructor TD2DImage.Create;
begin
  inherited Create();
  FBitmap := nil;
  FWidth := 0;
  FHeight := 0;
end;

destructor TD2DImage.Destroy;
begin
  ReleaseResources();
  inherited Destroy();
end;

procedure TD2DImage.ReleaseResources;
begin
  SafeReleaseCom(FBitmap);
  FWidth := 0;
  FHeight := 0;
end;

function TD2DImage.Valid(): Boolean;
begin
  Result := FBitmap <> nil;
end;

{ TD2DOffscreenBitmap }

constructor TD2DOffscreenBitmap.Create;
begin
  inherited Create();
  FBmpTarget := nil;
  FWidth := 0;
  FHeight := 0;
end;

destructor TD2DOffscreenBitmap.Destroy;
begin
  ReleaseResources();
  inherited Destroy();
end;

procedure TD2DOffscreenBitmap.ReleaseResources;
begin
  SafeReleaseCom(FBmpTarget);
end;

function TD2DOffscreenBitmap.Valid(): Boolean;
begin
  Result := FBmpTarget <> nil;
end;

function TD2DOffscreenBitmap.BeginDraw(): Boolean;
var
  FnBegin: TID2D1BeginDrawFn;
begin
  if FBmpTarget = nil then Exit(False);
  FnBegin := TID2D1BeginDrawFn(ComSlot(FBmpTarget, 48));
  FnBegin(FBmpTarget);
  Result := True;
end;

procedure TD2DOffscreenBitmap.EndDraw;
var
  FnEnd: TID2D1EndDrawFn;
begin
  if FBmpTarget = nil then Exit;
  FnEnd := TID2D1EndDrawFn(ComSlot(FBmpTarget, 49));
  FnEnd(FBmpTarget, nil, nil);
end;

procedure TD2DOffscreenBitmap.Clear(const AColor: TD2DColor);
var
  C: TD2DColor;
  FnClear: TID2D1ClearFn;
begin
  if FBmpTarget = nil then Exit;
  C := AColor;
  FnClear := TID2D1ClearFn(ComSlot(FBmpTarget, 47));
  FnClear(FBmpTarget, @C);
end;

{ TD2DCanvas }

constructor TD2DCanvas.Create;
var
  I: Int32;
begin
  inherited Create();
  FRenderTarget := nil;
  FSolidBrush := nil;
  FStrokeDash := nil;
  FStrokeDot := nil;
  FTargetHwnd := nil;
  FLastW := 0;
  FLastH := 0;
  FLastDpi := 96;
  FDrawing := False;
  FHasBrushColor := False;
  FTextCacheCursor := 0;
  for I := 0 to 31 do
    FTextCache[I].Fmt := nil;
end;

destructor TD2DCanvas.Destroy;
begin
  ReleaseResources();
  ClearTextFormatCache();
  SafeReleaseCom(FStrokeDash);
  SafeReleaseCom(FStrokeDot);
  inherited Destroy();
end;

procedure TD2DCanvas.ReleaseResources;
begin
  SafeReleaseCom(FSolidBrush);
  SafeReleaseCom(FRenderTarget);
  FTargetHwnd := nil;
  FLastW := 0;
  FLastH := 0;
  FDrawing := False;
  FHasBrushColor := False;
end;

procedure TD2DCanvas.ClearTextFormatCache;
var
  I: Int32;
begin
  for I := 0 to 31 do
  begin
    SafeReleaseCom(FTextCache[I].Fmt);
    FTextCache[I].FontName := '';
  end;
  FTextCacheCursor := 0;
end;

function TD2DCanvas.HasTarget(): Boolean;
begin
  Result := FRenderTarget <> nil;
end;

function TD2DCanvas.EnsureTarget(AHwnd: Pointer; ADpi: UInt32; APixW, APixH: UInt32): Boolean;
var
  RtProps: TD2DRtProps;
  HwProps: TD2DHwndRtProps;
  FnCreate: TID2D1CreateHwndRtFn;
  FnMode: TID2D1SetModeFn;
  FnDpi: TID2D1SetDpiFn;
  Hr: Int32;
  Sz: TD2DSizeU;
  FnResize: TID2D1ResizeFn;
begin
  if (AHwnd = nil) or not EnsureFactories() then Exit(False);
  if APixW < 1 then APixW := 1;
  if APixH < 1 then APixH := 1;
  if ADpi < 96 then ADpi := 96;

  if (FRenderTarget <> nil) and (FTargetHwnd <> AHwnd) then
    ReleaseResources();

  if FRenderTarget = nil then
  begin
    RtProps.RtType := 0;
    RtProps.DxgiFormat := 87; { DXGI_FORMAT_B8G8R8A8_UNORM }
    RtProps.AlphaMode := 1;  { D2D1_ALPHA_MODE_PREMULTIPLIED }
    RtProps.DpiX := ADpi * 1.0;
    RtProps.DpiY := ADpi * 1.0;
    RtProps.Usage := 0;
    RtProps.MinLevel := 0;

    HwProps.Hwnd := AHwnd;
    HwProps.PixW := APixW;
    HwProps.PixH := APixH;
    HwProps.PresentOptions := 2; { D2D1_PRESENT_OPTIONS_IMMEDIATELY }
    HwProps.Pad := 0;

    FnCreate := TID2D1CreateHwndRtFn(ComSlot(GD2DFactory, 14));
    Hr := FnCreate(GD2DFactory, @RtProps, @HwProps, @FRenderTarget);
    if (Hr < 0) or (FRenderTarget = nil) then
    begin
      FRenderTarget := nil;
      Exit(False);
    end;
    FTargetHwnd := AHwnd;
    FLastW := APixW;
    FLastH := APixH;
    FLastDpi := ADpi;

    FnMode := TID2D1SetModeFn(ComSlot(FRenderTarget, 32));
    FnMode(FRenderTarget, 0); { D2D1_ANTIALIAS_MODE_PER_PRIMITIVE }
    FnMode := TID2D1SetModeFn(ComSlot(FRenderTarget, 34));
    FnMode(FRenderTarget, 1); { D2D1_TEXT_ANTIALIAS_MODE_CLEARTYPE }
  end
  else
  begin
    if (APixW <> FLastW) or (APixH <> FLastH) then
    begin
      Sz.Width := APixW;
      Sz.Height := APixH;
      FnResize := TID2D1ResizeFn(ComSlot(FRenderTarget, 58));
      FnResize(FRenderTarget, @Sz);
      FLastW := APixW;
      FLastH := APixH;
    end;
    if ADpi <> FLastDpi then
    begin
      FnDpi := TID2D1SetDpiFn(ComSlot(FRenderTarget, 51));
      FnDpi(FRenderTarget, ADpi * 1.0, ADpi * 1.0);
      FLastDpi := ADpi;
    end;
  end;
  Result := True;
end;

procedure TD2DCanvas.Resize(APixW, APixH: UInt32);
var
  Sz: TD2DSizeU;
  FnResize: TID2D1ResizeFn;
begin
  if FRenderTarget = nil then Exit;
  if APixW < 1 then APixW := 1;
  if APixH < 1 then APixH := 1;
  if (APixW = FLastW) and (APixH = FLastH) then Exit;
  Sz.Width := APixW;
  Sz.Height := APixH;
  FnResize := TID2D1ResizeFn(ComSlot(FRenderTarget, 58));
  FnResize(FRenderTarget, @Sz);
  FLastW := APixW;
  FLastH := APixH;
end;

function TD2DCanvas.PrepareBrush(const AColor: TD2DColor): Pointer;
var
  FnCreate: TID2D1CreateBrushFn;
  FnSet: TID2D1SetColorFn;
  C: TD2DColor;
  Hr: Int32;
begin
  if FRenderTarget = nil then Exit(nil);
  C := AColor;
  if FSolidBrush = nil then
  begin
    FnCreate := TID2D1CreateBrushFn(ComSlot(FRenderTarget, 8));
    Hr := FnCreate(FRenderTarget, @C, nil, @FSolidBrush);
    if (Hr < 0) or (FSolidBrush = nil) then
    begin
      FSolidBrush := nil;
      FHasBrushColor := False;
      Exit(nil);
    end;
    FLastBrushColor := C;
    FHasBrushColor := True;
  end
  else if (not FHasBrushColor) or
          (FLastBrushColor.R <> C.R) or (FLastBrushColor.G <> C.G) or
          (FLastBrushColor.B <> C.B) or (FLastBrushColor.A <> C.A) then
  begin
    FnSet := TID2D1SetColorFn(ComSlot(FSolidBrush, 8));
    FnSet(FSolidBrush, @C);
    FLastBrushColor := C;
    FHasBrushColor := True;
  end;
  Result := FSolidBrush;
end;

function TD2DCanvas.GetStrokeStyle(ADash: TD2DDashStyle): Pointer;
var
  Props: TD2DStrokeProps;
  FnStyle: TID2D1CreateStrokeStyleFn;
  StyleOut: Pointer;
  Hr: Int32;
begin
  if (ADash = ddsSolid) or (GD2DFactory = nil) then Exit(nil);
  if (ADash = ddsDash) and (FStrokeDash <> nil) then Exit(FStrokeDash);
  if (ADash = ddsDot) and (FStrokeDot <> nil) then Exit(FStrokeDot);

  Props.StartCap := 2;  { D2D1_CAP_STYLE_ROUND }
  Props.EndCap := 2;
  Props.DashCap := 2;
  Props.LineJoin := 2;  { D2D1_LINE_JOIN_ROUND }
  Props.MiterLimit := 10.0;
  if ADash = ddsDash then Props.DashStyle := 1 else Props.DashStyle := 2;
  Props.DashOffset := 0.0;

  StyleOut := nil;
  FnStyle := TID2D1CreateStrokeStyleFn(ComSlot(GD2DFactory, 11));
  Hr := FnStyle(GD2DFactory, @Props, nil, 0, @StyleOut);
  if (Hr < 0) or (StyleOut = nil) then Exit(nil);

  if ADash = ddsDash then FStrokeDash := StyleOut else FStrokeDot := StyleOut;
  Result := StyleOut;
end;

function TD2DCanvas.GetOrCreateTextFormat(const AFontName: string; AFontSizePt: Float32;
  ABold, AItalic: Boolean; AHAlign: TD2DTextAlign; AVAlign: TD2DVertAlign;
  AWordWrap: Boolean): Pointer;
var
  I, SlotIdx: Int32;
  WFamily, WLocale: TWideBuf;
  Weight, StyleVal, AlignVal, VAlignVal, WrapVal: UInt32;
  DipSize: Float32;
  Fmt: Pointer;
  FnCreateFmt: TIDWriteCreateTextFormatFn;
  FnSetU: TIDWriteSetUintFn;
  Hr: Int32;
begin
  if GDWriteFactory = nil then Exit(nil);

  for I := 0 to 31 do
  begin
    if (FTextCache[I].Fmt <> nil) and
       (FTextCache[I].Bold = ABold) and
       (FTextCache[I].Italic = AItalic) and
       (FTextCache[I].HAlign = AHAlign) and
       (FTextCache[I].VAlign = AVAlign) and
       (FTextCache[I].WordWrap = AWordWrap) and
       (FTextCache[I].FontSizePt = AFontSizePt) and
       (FTextCache[I].FontName = AFontName) then
      Exit(FTextCache[I].Fmt);
  end;

  WFamily := Utf8ToWide(AFontName);
  WLocale := Utf8ToWide('en-US');
  if ABold then Weight := 700 else Weight := 400;
  if AItalic then StyleVal := 2 else StyleVal := 0;
  DipSize := AFontSizePt * (96.0 / 72.0);

  Fmt := nil;
  FnCreateFmt := TIDWriteCreateTextFormatFn(ComSlot(GDWriteFactory, 15));
  Hr := FnCreateFmt(GDWriteFactory, WidePtr(WFamily), nil, Weight, StyleVal, 5,
    DipSize, WidePtr(WLocale), @Fmt);
  if (Hr < 0) or (Fmt = nil) then Exit(nil);

  case AHAlign of
    dtaCenter: AlignVal := 2;
    dtaRight:  AlignVal := 1;
  else
    AlignVal := 0;
  end;
  FnSetU := TIDWriteSetUintFn(ComSlot(Fmt, 3));
  FnSetU(Fmt, AlignVal);

  case AVAlign of
    dvaMiddle: VAlignVal := 2;
    dvaBottom: VAlignVal := 1;
  else
    VAlignVal := 0;
  end;
  FnSetU := TIDWriteSetUintFn(ComSlot(Fmt, 4));
  FnSetU(Fmt, VAlignVal);

  if AWordWrap then WrapVal := 0 else WrapVal := 1;
  FnSetU := TIDWriteSetUintFn(ComSlot(Fmt, 5));
  FnSetU(Fmt, WrapVal);

  SlotIdx := FTextCacheCursor;
  FTextCacheCursor := (FTextCacheCursor + 1) and 31;
  SafeReleaseCom(FTextCache[SlotIdx].Fmt);
  FTextCache[SlotIdx].Fmt := Fmt;
  FTextCache[SlotIdx].FontName := AFontName;
  FTextCache[SlotIdx].FontSizePt := AFontSizePt;
  FTextCache[SlotIdx].Bold := ABold;
  FTextCache[SlotIdx].Italic := AItalic;
  FTextCache[SlotIdx].HAlign := AHAlign;
  FTextCache[SlotIdx].VAlign := AVAlign;
  FTextCache[SlotIdx].WordWrap := AWordWrap;
  Result := Fmt;
end;

function TD2DCanvas.BeginPaint(AHwnd: Pointer; ADpi: UInt32; APixW, APixH: UInt32): Boolean;
var
  FnBegin: TID2D1BeginDrawFn;
begin
  if not EnsureTarget(AHwnd, ADpi, APixW, APixH) then Exit(False);
  FnBegin := TID2D1BeginDrawFn(ComSlot(FRenderTarget, 48));
  FnBegin(FRenderTarget);
  FDrawing := True;
  Result := True;
end;

procedure TD2DCanvas.EndPaint;
var
  FnEnd: TID2D1EndDrawFn;
  Hr: Int32;
begin
  if (FRenderTarget = nil) or not FDrawing then Exit;
  FDrawing := False;
  FnEnd := TID2D1EndDrawFn(ComSlot(FRenderTarget, 49));
  Hr := FnEnd(FRenderTarget, nil, nil);
  if Hr = D2DERR_RECREATE_TARGET_VAL then
    ReleaseResources();
end;

procedure TD2DCanvas.Clear(const AColor: TD2DColor);
var
  FnClear: TID2D1ClearFn;
  C: TD2DColor;
begin
  if not FDrawing or (FRenderTarget = nil) then
  begin
    {$IFDEF DEBUG}
    if not FDrawing then
      WriteLn(StdErr, '[DEBUG gui.d2d] D2D call outside BeginPaint/EndPaint (hint: libinfo --explain LINT-010)');
    {$ENDIF}
    Exit;
  end;
  C := AColor;
  FnClear := TID2D1ClearFn(ComSlot(FRenderTarget, 47));
  FnClear(FRenderTarget, @C);
end;

procedure TD2DCanvas.PushClip(ALeft, ATop, ARight, ABottom: Float32);
var
  R: TD2DRect;
  FnPush: TID2D1PushClipFn;
begin
  if not FDrawing or (FRenderTarget = nil) then
  begin
    {$IFDEF DEBUG}
    if not FDrawing then
      WriteLn(StdErr, '[DEBUG gui.d2d] D2D call outside BeginPaint/EndPaint (hint: libinfo --explain LINT-010)');
    {$ENDIF}
    Exit;
  end;
  R := MakeRectF(ALeft, ATop, ARight, ABottom);
  FnPush := TID2D1PushClipFn(ComSlot(FRenderTarget, 45));
  FnPush(FRenderTarget, @R, 0);
end;

procedure TD2DCanvas.PopClip;
var
  FnPop: TID2D1PopClipFn;
begin
  if not FDrawing or (FRenderTarget = nil) then
  begin
    {$IFDEF DEBUG}
    if not FDrawing then
      WriteLn(StdErr, '[DEBUG gui.d2d] D2D call outside BeginPaint/EndPaint (hint: libinfo --explain LINT-010)');
    {$ENDIF}
    Exit;
  end;
  FnPop := TID2D1PopClipFn(ComSlot(FRenderTarget, 46));
  FnPop(FRenderTarget);
end;

procedure TD2DCanvas.FillRect(ALeft, ATop, ARight, ABottom: Float32; const AColor: TD2DColor);
var
  Brush: Pointer;
  R: TD2DRect;
  Fn: TID2D1FillGeomFn;
begin
  if not FDrawing then
  begin
    {$IFDEF DEBUG}
    WriteLn(StdErr, '[DEBUG gui.d2d.FillRect] Draw call outside BeginPaint/EndPaint (hint: libinfo --explain LINT-010)');
    {$ENDIF}
    Exit;
  end;
  Brush := PrepareBrush(AColor);
  if Brush = nil then Exit;
  R := MakeRectF(ALeft, ATop, ARight, ABottom);
  Fn := TID2D1FillGeomFn(ComSlot(FRenderTarget, 17));
  Fn(FRenderTarget, @R, Brush);
end;

procedure TD2DCanvas.DrawRect(ALeft, ATop, ARight, ABottom: Float32; const AColor: TD2DColor;
  AStrokeWidth: Float32);
var
  Brush: Pointer;
  R: TD2DRect;
  Fn: TID2D1DrawGeomFn;
begin
  if not FDrawing then Exit;
  Brush := PrepareBrush(AColor);
  if Brush = nil then Exit;
  R := MakeRectF(ALeft, ATop, ARight, ABottom);
  Fn := TID2D1DrawGeomFn(ComSlot(FRenderTarget, 16));
  Fn(FRenderTarget, @R, Brush, AStrokeWidth, nil);
end;

procedure TD2DCanvas.FillRoundRect(ALeft, ATop, ARight, ABottom, ARadiusX, ARadiusY: Float32;
  const AColor: TD2DColor);
var
  Brush: Pointer;
  RR: TD2DRoundedRect;
  Fn: TID2D1FillGeomFn;
begin
  if not FDrawing then Exit;
  Brush := PrepareBrush(AColor);
  if Brush = nil then Exit;
  RR.Rect := MakeRectF(ALeft, ATop, ARight, ABottom);
  RR.RadiusX := ARadiusX;
  RR.RadiusY := ARadiusY;
  Fn := TID2D1FillGeomFn(ComSlot(FRenderTarget, 19));
  Fn(FRenderTarget, @RR, Brush);
end;

procedure TD2DCanvas.DrawRoundRect(ALeft, ATop, ARight, ABottom, ARadiusX, ARadiusY: Float32;
  const AColor: TD2DColor; AStrokeWidth: Float32);
var
  Brush: Pointer;
  RR: TD2DRoundedRect;
  Fn: TID2D1DrawGeomFn;
begin
  if not FDrawing then Exit;
  Brush := PrepareBrush(AColor);
  if Brush = nil then Exit;
  RR.Rect := MakeRectF(ALeft, ATop, ARight, ABottom);
  RR.RadiusX := ARadiusX;
  RR.RadiusY := ARadiusY;
  Fn := TID2D1DrawGeomFn(ComSlot(FRenderTarget, 18));
  Fn(FRenderTarget, @RR, Brush, AStrokeWidth, nil);
end;

procedure TD2DCanvas.FillEllipse(ACx, ACy, ARx, ARy: Float32; const AColor: TD2DColor);
var
  Brush: Pointer;
  E: TD2DEllipse;
  Fn: TID2D1FillGeomFn;
begin
  if not FDrawing then Exit;
  Brush := PrepareBrush(AColor);
  if Brush = nil then Exit;
  E.PointX := ACx;
  E.PointY := ACy;
  E.RadiusX := ARx;
  E.RadiusY := ARy;
  Fn := TID2D1FillGeomFn(ComSlot(FRenderTarget, 21));
  Fn(FRenderTarget, @E, Brush);
end;

procedure TD2DCanvas.DrawEllipse(ACx, ACy, ARx, ARy: Float32; const AColor: TD2DColor;
  AStrokeWidth: Float32);
var
  Brush: Pointer;
  E: TD2DEllipse;
  Fn: TID2D1DrawGeomFn;
begin
  if not FDrawing then Exit;
  Brush := PrepareBrush(AColor);
  if Brush = nil then Exit;
  E.PointX := ACx;
  E.PointY := ACy;
  E.RadiusX := ARx;
  E.RadiusY := ARy;
  Fn := TID2D1DrawGeomFn(ComSlot(FRenderTarget, 20));
  Fn(FRenderTarget, @E, Brush, AStrokeWidth, nil);
end;

procedure TD2DCanvas.DrawLine(AX1, AY1, AX2, AY2: Float32; const AColor: TD2DColor;
  AStrokeWidth: Float32; ADash: TD2DDashStyle);
var
  Brush, StylePtr: Pointer;
  Fn: TID2D1DrawLineFn;
begin
  if not FDrawing then Exit;
  Brush := PrepareBrush(AColor);
  if Brush = nil then Exit;
  StylePtr := GetStrokeStyle(ADash);
  Fn := TID2D1DrawLineFn(ComSlot(FRenderTarget, 15));
  Fn(FRenderTarget, PackPt(AX1, AY1), PackPt(AX2, AY2), Brush, AStrokeWidth, StylePtr);
end;

procedure TD2DCanvas.DrawPolyline(const APts: array of TD2DPoint; const AColor: TD2DColor;
  AStrokeWidth: Float32; ADash: TD2DDashStyle);
var
  Geom, Sink, Brush, StylePtr: Pointer;
  FnCreateGeom: TID2D1CreatePathGeomFn;
  FnOpen: TID2D1PathOpenFn;
  FnBeginFig: TID2D1SinkBeginFigureFn;
  FnAddLine: TID2D1SinkAddLineFn;
  FnEndFig: TID2D1SinkEndFigureFn;
  FnClose: TID2D1SinkCloseFn;
  FnDrawGeom: TID2D1DrawGeomFn;
  I, N, Hr: Int32;
begin
  N := Length(APts);
  if (not FDrawing) or (FRenderTarget = nil) or (GD2DFactory = nil) or (N < 2) then Exit;
  Brush := PrepareBrush(AColor);
  if Brush = nil then Exit;

  Geom := nil;
  FnCreateGeom := TID2D1CreatePathGeomFn(ComSlot(GD2DFactory, 10));
  Hr := FnCreateGeom(GD2DFactory, @Geom);
  if (Hr < 0) or (Geom = nil) then Exit;

  Sink := nil;
  FnOpen := TID2D1PathOpenFn(ComSlot(Geom, 17));
  Hr := FnOpen(Geom, @Sink);
  if (Hr >= 0) and (Sink <> nil) then
  begin
    FnBeginFig := TID2D1SinkBeginFigureFn(ComSlot(Sink, 5));
    FnAddLine := TID2D1SinkAddLineFn(ComSlot(Sink, 10));
    FnEndFig := TID2D1SinkEndFigureFn(ComSlot(Sink, 8));
    FnClose := TID2D1SinkCloseFn(ComSlot(Sink, 9));

    FnBeginFig(Sink, PackPt(APts[0].X, APts[0].Y), 1 {HOLLOW});
    for I := 1 to N - 1 do
      FnAddLine(Sink, PackPt(APts[I].X, APts[I].Y));
    FnEndFig(Sink, 0 {OPEN});
    FnClose(Sink);
    SafeReleaseCom(Sink);

    StylePtr := GetStrokeStyle(ADash);
    FnDrawGeom := TID2D1DrawGeomFn(ComSlot(FRenderTarget, 22));
    FnDrawGeom(FRenderTarget, Geom, Brush, AStrokeWidth, StylePtr);
  end;
  SafeReleaseCom(Geom);
end;

procedure TD2DCanvas.FillPolygon(const APts: array of TD2DPoint; const AColor: TD2DColor);
var
  Geom, Sink, Brush: Pointer;
  FnCreateGeom: TID2D1CreatePathGeomFn;
  FnOpen: TID2D1PathOpenFn;
  FnBeginFig: TID2D1SinkBeginFigureFn;
  FnAddLine: TID2D1SinkAddLineFn;
  FnEndFig: TID2D1SinkEndFigureFn;
  FnClose: TID2D1SinkCloseFn;
  FnFillGeom: TID2D1FillPathGeomFn;
  I, N, Hr: Int32;
begin
  N := Length(APts);
  if (not FDrawing) or (FRenderTarget = nil) or (GD2DFactory = nil) or (N < 3) then Exit;
  Brush := PrepareBrush(AColor);
  if Brush = nil then Exit;

  Geom := nil;
  FnCreateGeom := TID2D1CreatePathGeomFn(ComSlot(GD2DFactory, 10));
  Hr := FnCreateGeom(GD2DFactory, @Geom);
  if (Hr < 0) or (Geom = nil) then Exit;

  Sink := nil;
  FnOpen := TID2D1PathOpenFn(ComSlot(Geom, 17));
  Hr := FnOpen(Geom, @Sink);
  if (Hr >= 0) and (Sink <> nil) then
  begin
    FnBeginFig := TID2D1SinkBeginFigureFn(ComSlot(Sink, 5));
    FnAddLine := TID2D1SinkAddLineFn(ComSlot(Sink, 10));
    FnEndFig := TID2D1SinkEndFigureFn(ComSlot(Sink, 8));
    FnClose := TID2D1SinkCloseFn(ComSlot(Sink, 9));

    FnBeginFig(Sink, PackPt(APts[0].X, APts[0].Y), 0 {FILLED});
    for I := 1 to N - 1 do
      FnAddLine(Sink, PackPt(APts[I].X, APts[I].Y));
    FnEndFig(Sink, 1 {CLOSED});
    FnClose(Sink);
    SafeReleaseCom(Sink);

    FnFillGeom := TID2D1FillPathGeomFn(ComSlot(FRenderTarget, 23));
    FnFillGeom(FRenderTarget, Geom, Brush, nil);
  end;
  SafeReleaseCom(Geom);
end;

procedure TD2DCanvas.FillLinearGradientRect(ALeft, ATop, ARight, ABottom: Float32;
  const AStartColor, AEndColor: TD2DColor; AVertical: Boolean);
var
  Stops: array[0..1] of TD2DGradientStop;
  StopColl, GradBrush: Pointer;
  LinProps: TD2DLinearGradProps;
  R: TD2DRect;
  FnStops: TID2D1CreateStopsFn;
  FnGrad: TID2D1CreateLinGradFn;
  FnFill: TID2D1FillGeomFn;
  Hr: Int32;
begin
  if not FDrawing or (FRenderTarget = nil) then
  begin
    {$IFDEF DEBUG}
    if not FDrawing then
      WriteLn(StdErr, '[DEBUG gui.d2d] D2D call outside BeginPaint/EndPaint (hint: libinfo --explain LINT-010)');
    {$ENDIF}
    Exit;
  end;
  Stops[0].Position := 0.0;
  Stops[0].Color := AStartColor;
  Stops[1].Position := 1.0;
  Stops[1].Color := AEndColor;

  StopColl := nil;
  FnStops := TID2D1CreateStopsFn(ComSlot(FRenderTarget, 9));
  Hr := FnStops(FRenderTarget, @Stops[0], 2, 1, 0, @StopColl);
  if (Hr < 0) or (StopColl = nil) then Exit;

  if AVertical then
  begin
    LinProps.StartX := ALeft;
    LinProps.StartY := ATop;
    LinProps.EndX := ALeft;
    LinProps.EndY := ABottom;
  end
  else
  begin
    LinProps.StartX := ALeft;
    LinProps.StartY := ATop;
    LinProps.EndX := ARight;
    LinProps.EndY := ATop;
  end;

  GradBrush := nil;
  FnGrad := TID2D1CreateLinGradFn(ComSlot(FRenderTarget, 10));
  Hr := FnGrad(FRenderTarget, @LinProps, nil, StopColl, @GradBrush);
  if (Hr >= 0) and (GradBrush <> nil) then
  begin
    R := MakeRectF(ALeft, ATop, ARight, ABottom);
    FnFill := TID2D1FillGeomFn(ComSlot(FRenderTarget, 17));
    FnFill(FRenderTarget, @R, GradBrush);
    SafeReleaseCom(GradBrush);
  end;
  SafeReleaseCom(StopColl);
end;

procedure TD2DCanvas.DrawText(const AText: string; ALeft, ATop, ARight, ABottom: Float32;
  const AColor: TD2DColor; const AFontName: string; AFontSizePt: Float32;
  ABold, AItalic: Boolean; AHAlign: TD2DTextAlign; AVAlign: TD2DVertAlign;
  AWordWrap: Boolean);
var
  WText: TWideBuf;
  TextLen: UInt32;
  Fmt, Brush: Pointer;
  FnDraw: TID2D1DrawTextFn;
  R: TD2DRect;
begin
  if not FDrawing or (FRenderTarget = nil) then
  begin
    {$IFDEF DEBUG}
    if not FDrawing then
      WriteLn(StdErr, '[DEBUG gui.d2d] D2D call outside BeginPaint/EndPaint (hint: libinfo --explain LINT-010)');
    {$ENDIF}
    Exit;
  end;
  if Length(AText) = 0 then Exit;
  Brush := PrepareBrush(AColor);
  if Brush = nil then Exit;

  Fmt := GetOrCreateTextFormat(AFontName, AFontSizePt, ABold, AItalic, AHAlign, AVAlign, AWordWrap);
  if Fmt = nil then Exit;

  WText := Utf8ToWide(AText);
  TextLen := Length(WText);
  while (TextLen > 0) and (WText[TextLen - 1] = 0) do
    Dec(TextLen);
  if TextLen = 0 then Exit;

  R := MakeRectF(ALeft, ATop, ARight, ABottom);
  FnDraw := TID2D1DrawTextFn(ComSlot(FRenderTarget, 27));
  FnDraw(FRenderTarget, WidePtr(WText), TextLen, Fmt, @R, Brush, 0, 0);
end;

function TD2DCanvas.LoadImageFromFile(const AFilePath: string): TD2DImage;
var
  WPath: TWideBuf;
  Dec, Frame, Conv, Bmp: Pointer;
  FnDec: TWicCreateDecoderFn;
  FnFrame: TWicGetFrameFn;
  FnConv: TWicCreateConverterFn;
  FnConvInit: TWicConvInitFn;
  FnSize: TWicGetSizeFn;
  FnBmp: TID2D1CreateBitmapWicFn;
  W, H: UInt32;
  Hr: Int32;
begin
  Result := nil;
  if (FRenderTarget = nil) or (AFilePath = '') or not EnsureWicFactory() then Exit;

  Dec := nil;
  Frame := nil;
  Conv := nil;
  Bmp := nil;
  W := 0;
  H := 0;

  WPath := Utf8ToWide(AFilePath);
  FnDec := TWicCreateDecoderFn(ComSlot(GWicFactory, 3));
  Hr := FnDec(GWicFactory, WidePtr(WPath), nil, $80000000 {GENERIC_READ}, 0, @Dec);
  if (Hr < 0) or (Dec = nil) then Exit;

  try
    FnFrame := TWicGetFrameFn(ComSlot(Dec, 13));
    Hr := FnFrame(Dec, 0, @Frame);
    if (Hr < 0) or (Frame = nil) then Exit;

    FnSize := TWicGetSizeFn(ComSlot(Frame, 3));
    FnSize(Frame, @W, @H);

    FnConv := TWicCreateConverterFn(ComSlot(GWicFactory, 10));
    Hr := FnConv(GWicFactory, @Conv);
    if (Hr < 0) or (Conv = nil) then Exit;

    FnConvInit := TWicConvInitFn(ComSlot(Conv, 8));
    Hr := FnConvInit(Conv, Frame, @GUID_WICPixelFormat32bppPBGRA_Bytes[0],
      0 {None}, nil, 0.0, 0 {MedianCut});
    if Hr < 0 then Exit;

    FnBmp := TID2D1CreateBitmapWicFn(ComSlot(FRenderTarget, 5));
    Hr := FnBmp(FRenderTarget, Conv, nil, @Bmp);
    if (Hr >= 0) and (Bmp <> nil) then
    begin
      Result := TD2DImage.Create();
      Result.FBitmap := Bmp;
      Result.FWidth := W;
      Result.FHeight := H;
      Bmp := nil;
    end;
  finally
    SafeReleaseCom(Bmp);
    SafeReleaseCom(Conv);
    SafeReleaseCom(Frame);
    SafeReleaseCom(Dec);
  end;
end;

procedure TD2DCanvas.DrawImage(AImg: TD2DImage; ALeft, ATop, ARight, ABottom: Float32;
  AOpacity: Float32);
var
  R: TD2DRect;
  FnDraw: TID2D1DrawBitmapFn;
begin
  if (not FDrawing) or (FRenderTarget = nil) or (AImg = nil) or (not AImg.Valid()) then Exit;
  R := MakeRectF(ALeft, ATop, ARight, ABottom);
  FnDraw := TID2D1DrawBitmapFn(ComSlot(FRenderTarget, 26));
  FnDraw(FRenderTarget, AImg.FBitmap, @R, AOpacity, 1 {LINEAR}, nil);
end;

procedure TD2DCanvas.DrawImageRect(AImg: TD2DImage;
  ASrcL, ASrcT, ASrcR, ASrcB, ADstL, ADstT, ADstR, ADstB: Float32;
  AOpacity: Float32);
var
  RSrc, RDst: TD2DRect;
  FnDraw: TID2D1DrawBitmapFn;
begin
  if (not FDrawing) or (FRenderTarget = nil) or (AImg = nil) or (not AImg.Valid()) then Exit;
  RSrc := MakeRectF(ASrcL, ASrcT, ASrcR, ASrcB);
  RDst := MakeRectF(ADstL, ADstT, ADstR, ADstB);
  FnDraw := TID2D1DrawBitmapFn(ComSlot(FRenderTarget, 26));
  FnDraw(FRenderTarget, AImg.FBitmap, @RDst, AOpacity, 1 {LINEAR}, @RSrc);
end;

procedure TD2DCanvas.FillRadialGradientEllipse(ACx, ACy, ARx, ARy: Float32;
  const ACenterColor, AEdgeColor: TD2DColor);
var
  Stops: array[0..1] of TD2DGradientStop;
  StopColl, GradBrush: Pointer;
  RadProps: TD2DRadialGradProps;
  El: TD2DEllipse;
  FnStops: TID2D1CreateStopsFn;
  FnRad: TID2D1CreateRadGradFn;
  FnFill: TID2D1FillGeomFn;
  Hr: Int32;
begin
  if (not FDrawing) or (FRenderTarget = nil) then Exit;
  Stops[0].Position := 0.0; Stops[0].Color := ACenterColor;
  Stops[1].Position := 1.0; Stops[1].Color := AEdgeColor;
  StopColl := nil;
  FnStops := TID2D1CreateStopsFn(ComSlot(FRenderTarget, 9));
  Hr := FnStops(FRenderTarget, @Stops[0], 2, 1, 0, @StopColl);
  if (Hr < 0) or (StopColl = nil) then Exit;
  RadProps.CenterX := ACx; RadProps.CenterY := ACy;
  RadProps.OriginX := 0.0; RadProps.OriginY := 0.0;
  RadProps.RadiusX := ARx; RadProps.RadiusY := ARy;
  GradBrush := nil;
  FnRad := TID2D1CreateRadGradFn(ComSlot(FRenderTarget, 11));
  Hr := FnRad(FRenderTarget, @RadProps, nil, StopColl, @GradBrush);
  if (Hr >= 0) and (GradBrush <> nil) then
  begin
    El.PointX := ACx; El.PointY := ACy; El.RadiusX := ARx; El.RadiusY := ARy;
    FnFill := TID2D1FillGeomFn(ComSlot(FRenderTarget, 21));
    FnFill(FRenderTarget, @El, GradBrush);
    SafeReleaseCom(GradBrush);
  end;
  SafeReleaseCom(StopColl);
end;

procedure TD2DCanvas.FillRadialGradientRect(ALeft, ATop, ARight, ABottom: Float32;
  const ACenterColor, AEdgeColor: TD2DColor);
var
  Stops: array[0..1] of TD2DGradientStop;
  StopColl, GradBrush: Pointer;
  RadProps: TD2DRadialGradProps;
  R: TD2DRect;
  Cx, Cy, Rx, Ry: Float32;
  FnStops: TID2D1CreateStopsFn;
  FnRad: TID2D1CreateRadGradFn;
  FnFill: TID2D1FillGeomFn;
  Hr: Int32;
begin
  if (not FDrawing) or (FRenderTarget = nil) then Exit;
  Stops[0].Position := 0.0; Stops[0].Color := ACenterColor;
  Stops[1].Position := 1.0; Stops[1].Color := AEdgeColor;
  StopColl := nil;
  FnStops := TID2D1CreateStopsFn(ComSlot(FRenderTarget, 9));
  Hr := FnStops(FRenderTarget, @Stops[0], 2, 1, 0, @StopColl);
  if (Hr < 0) or (StopColl = nil) then Exit;
  Cx := (ALeft + ARight) * 0.5;
  Cy := (ATop + ABottom) * 0.5;
  Rx := (ARight - ALeft) * 0.5;
  Ry := (ABottom - ATop) * 0.5;
  RadProps.CenterX := Cx; RadProps.CenterY := Cy;
  RadProps.OriginX := 0.0; RadProps.OriginY := 0.0;
  RadProps.RadiusX := Rx; RadProps.RadiusY := Ry;
  GradBrush := nil;
  FnRad := TID2D1CreateRadGradFn(ComSlot(FRenderTarget, 11));
  Hr := FnRad(FRenderTarget, @RadProps, nil, StopColl, @GradBrush);
  if (Hr >= 0) and (GradBrush <> nil) then
  begin
    R := MakeRectF(ALeft, ATop, ARight, ABottom);
    FnFill := TID2D1FillGeomFn(ComSlot(FRenderTarget, 17));
    FnFill(FRenderTarget, @R, GradBrush);
    SafeReleaseCom(GradBrush);
  end;
  SafeReleaseCom(StopColl);
end;

procedure TD2DCanvas.SetTransform(const AMat: TD2DMatrix3x2);
var
  M: TD2DMatrix3x2;
  FnTr: TID2D1SetTransformFn;
begin
  if FRenderTarget = nil then Exit;
  M := AMat;
  FnTr := TID2D1SetTransformFn(ComSlot(FRenderTarget, 30));
  FnTr(FRenderTarget, @M);
end;

procedure TD2DCanvas.ResetTransform;
var
  M: TD2DMatrix3x2;
begin
  M.M11 := 1.0; M.M12 := 0.0;
  M.M21 := 0.0; M.M22 := 1.0;
  M.DX := 0.0;  M.DY := 0.0;
  SetTransform(M);
end;

procedure TD2DCanvas.SetTranslate(ADx, ADy: Float32);
var
  M: TD2DMatrix3x2;
begin
  M.M11 := 1.0; M.M12 := 0.0;
  M.M21 := 0.0; M.M22 := 1.0;
  M.DX := ADx;  M.DY := ADy;
  SetTransform(M);
end;

procedure TD2DCanvas.SetScale(ASx, ASy: Float32; ACx: Float32; ACy: Float32);
var
  M: TD2DMatrix3x2;
begin
  M.M11 := ASx; M.M12 := 0.0;
  M.M21 := 0.0; M.M22 := ASy;
  M.DX := ACx - ASx * ACx;
  M.DY := ACy - ASy * ACy;
  SetTransform(M);
end;

procedure TD2DCanvas.SetRotate(AAngleDeg: Float32; ACx: Float32; ACy: Float32);
var
  Rad, C, S: Float64;
  M: TD2DMatrix3x2;
begin
  Rad := Float64(AAngleDeg) * 0.017453292519943295;
  C := Cos(Rad);
  S := Sin(Rad);
  M.M11 := Float32(C);
  M.M12 := Float32(S);
  M.M21 := Float32(-S);
  M.M22 := Float32(C);
  M.DX := Float32(Float64(ACx) * (1.0 - C) + Float64(ACy) * S);
  M.DY := Float32(Float64(ACy) * (1.0 - C) - Float64(ACx) * S);
  SetTransform(M);
end;

function TD2DCanvas.MeasureText(const AText: string; AMaxW, AMaxH: Float32;
  out AOutW, AOutH: Float32; const AFontName: string;
  AFontSizePt: Float32; ABold, AItalic: Boolean; AWordWrap: Boolean): Boolean;
var
  Fmt, Layout: Pointer;
  WText: TWideBuf;
  TextLen: UInt32;
  FnLayout: TIDWriteCreateTextLayoutFn;
  FnMetrics: TIDWriteGetMetricsFn;
  Metrics: TDWriteTextMetrics;
  Hr: Int32;
begin
  AOutW := 0.0;
  AOutH := 0.0;
  if not EnsureFactories() then Exit(False);
  Fmt := GetOrCreateTextFormat(AFontName, AFontSizePt, ABold, AItalic, dtaLeft, dvaTop, AWordWrap);
  if Fmt = nil then Exit(False);
  if Length(AText) = 0 then Exit(True);

  WText := Utf8ToWide(AText);
  TextLen := Length(WText);
  while (TextLen > 0) and (WText[TextLen - 1] = 0) do
    Dec(TextLen);
  if TextLen = 0 then Exit(True);

  Layout := nil;
  FnLayout := TIDWriteCreateTextLayoutFn(ComSlot(GDWriteFactory, 18));
  Hr := FnLayout(GDWriteFactory, WidePtr(WText), TextLen, Fmt, AMaxW, AMaxH, @Layout);
  if (Hr < 0) or (Layout = nil) then Exit(False);
  try
    FillByte(Metrics, SizeOf(Metrics), 0);
    FnMetrics := TIDWriteGetMetricsFn(ComSlot(Layout, 60));
    Hr := FnMetrics(Layout, @Metrics);
    if Hr >= 0 then
    begin
      AOutW := Metrics.WidthInclTrailing;
      AOutH := Metrics.Height;
      Result := True;
    end
    else
      Result := False;
  finally
    SafeReleaseCom(Layout);
  end;
end;

function TD2DCanvas.CreateOffscreen(AWidth, AHeight: Float32): TD2DOffscreenBitmap;
var
  SzF: TD2DSizeF;
  RtOut: Pointer;
  FnCompat: TID2D1CreateCompatRtFn;
  Hr: Int32;
begin
  Result := nil;
  if (FRenderTarget = nil) or (AWidth <= 0.0) or (AHeight <= 0.0) then Exit;
  SzF.Width := AWidth;
  SzF.Height := AHeight;
  RtOut := nil;
  FnCompat := TID2D1CreateCompatRtFn(ComSlot(FRenderTarget, 12));
  Hr := FnCompat(FRenderTarget, @SzF, nil, nil, 0, @RtOut);
  if (Hr >= 0) and (RtOut <> nil) then
  begin
    Result := TD2DOffscreenBitmap.Create();
    Result.FBmpTarget := RtOut;
    Result.FWidth := AWidth;
    Result.FHeight := AHeight;
  end;
end;

procedure TD2DCanvas.DrawOffscreenBitmap(AOff: TD2DOffscreenBitmap;
  ADstL, ADstT, ADstR, ADstB: Float32; AOpacity: Float32);
var
  Bmp: Pointer;
  FnGetBmp: TID2D1GetBitmapFn;
  FnDraw: TID2D1DrawBitmapFn;
  R: TD2DRect;
  Hr: Int32;
begin
  if (not FDrawing) or (FRenderTarget = nil) or (AOff = nil) or (not AOff.Valid()) then Exit;
  Bmp := nil;
  FnGetBmp := TID2D1GetBitmapFn(ComSlot(AOff.TargetPtr, 57));
  Hr := FnGetBmp(AOff.TargetPtr, @Bmp);
  if (Hr >= 0) and (Bmp <> nil) then
  begin
    try
      R := MakeRectF(ADstL, ADstT, ADstR, ADstB);
      FnDraw := TID2D1DrawBitmapFn(ComSlot(FRenderTarget, 26));
      FnDraw(FRenderTarget, Bmp, @R, AOpacity, 1 {LINEAR}, nil);
    finally
      SafeReleaseCom(Bmp);
    end;
  end;
end;

{ TD2DPaintBox }

constructor TD2DPaintBox.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FD2D := TD2DCanvas.Create();
  Width := 320;
  Height := 200;
  DoubleBuffered := False;
  CustomPaint := True;
  SkipGdiErase := True;
  Color := clWindow;
end;

destructor TD2DPaintBox.Destroy;
begin
  FD2D.Free();
  inherited Destroy();
end;

function TD2DPaintBox.IsAvailable(): Boolean;
begin
  Result := IsDirect2DAvailable();
end;

procedure TD2DPaintBox.HandleDestroy;
begin
  if FD2D <> nil then
    FD2D.ReleaseResources();
  inherited HandleDestroy();
end;

procedure TD2DPaintBox.DoResize;
var
  RC: TRect;
  PW, PH: UInt32;
begin
  if (FD2D <> nil) and FD2D.HasTarget() then
  begin
    GetClientRect(Handle, @RC);
    if RC.Right > RC.Left then PW := UInt32(RC.Right - RC.Left) else PW := 1;
    if RC.Bottom > RC.Top then PH := UInt32(RC.Bottom - RC.Top) else PH := 1;
    FD2D.Resize(PW, PH);
  end;
  inherited DoResize();
end;

procedure TD2DPaintBox.ChangeScale(ANewDpi: UInt32);
begin
  inherited ChangeScale(ANewDpi);
  Invalidate();
end;

procedure TD2DPaintBox.DoEnter;
begin
  inherited DoEnter();
  Invalidate();
end;

procedure TD2DPaintBox.DoExit;
begin
  inherited DoExit();
  Invalidate();
end;

procedure TD2DPaintBox.DoPaint;
var
  RC: TRect;
  PW, PH: UInt32;
  Ev: TNotifyEvent;
begin
  if Handle = nil then Exit;
  GetClientRect(Handle, @RC);
  if RC.Right > RC.Left then PW := UInt32(RC.Right - RC.Left) else PW := 1;
  if RC.Bottom > RC.Top then PH := UInt32(RC.Bottom - RC.Top) else PH := 1;

  if FD2D.BeginPaint(Handle, EffectiveDpi(), PW, PH) then
  begin
    try
      FD2D.Clear(ColorToD2D(Color));
      Ev := FOnD2DPaint;
      if Assigned(Ev) then Ev(Self);
    finally
      FD2D.EndPaint();
    end;
  end
  else
    inherited DoPaint();
end;

end.
