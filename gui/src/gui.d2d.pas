{
  GUI Direct2D + DirectWrite (Opt-in Hardware/WARP Rendering for Windows x64)
  Zero static imports: dynamically loads d2d1.dll and dwrite.dll on demand.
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

  TD2DTextAlign = (dtaLeft, dtaCenter, dtaRight);
  TD2DVertAlign = (dvaTop, dvaMiddle, dvaBottom);

  TD2DCanvas = class
  private
    FRenderTarget: Pointer;
    FSolidBrush: Pointer;
    FTargetHwnd: Pointer;
    FLastW: UInt32;
    FLastH: UInt32;
    FLastDpi: UInt32;
    FDrawing: Boolean;
    function EnsureTarget(AHwnd: Pointer; ADpi: UInt32; APixW, APixH: UInt32): Boolean;
    function PrepareBrush(const AColor: TD2DColor): Pointer;
  public
    constructor Create;
    destructor Destroy; override;
    procedure ReleaseResources;
    function HasTarget(): Boolean;
    procedure Resize(APixW, APixH: UInt32);
    function BeginPaint(AHwnd: Pointer; ADpi: UInt32; APixW, APixH: UInt32): Boolean;
    procedure EndPaint;
    procedure Clear(const AColor: TD2DColor);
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
      AStrokeWidth: Float32 = 1.0);
    procedure FillLinearGradientRect(ALeft, ATop, ARight, ABottom: Float32;
      const AStartColor, AEndColor: TD2DColor; AVertical: Boolean = True);
    procedure DrawText(const AText: string; ALeft, ATop, ARight, ABottom: Float32;
      const AColor: TD2DColor; const AFontName: string = 'Segoe UI';
      AFontSizePt: Float32 = 10.0; ABold: Boolean = False; AItalic: Boolean = False;
      AHAlign: TD2DTextAlign = dtaLeft; AVAlign: TD2DVertAlign = dvaTop;
      AWordWrap: Boolean = True);
  end;

  TD2DPaintBox = class(TWinControl)
  private
    FD2D: TD2DCanvas;
    FOnD2DPaint: TNotifyEvent;
  protected
    procedure DoPaint; override;
    procedure DoResize; override;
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

type
  TPointerArray = array[0..127] of Pointer;
  PPointerArray = ^TPointerArray;

  TD2DCreateFactoryFn = function(AFactoryType: UInt32; ARiid, AOpts: Pointer;
    AOutFactory: PPointer): Int32; cdecl;
  TDWriteCreateFactoryFn = function(AFactoryType: UInt32; ARiid: Pointer;
    AOutFactory: PPointer): Int32; cdecl;

  TIUnknownReleaseFn = function(AThis: Pointer): UInt32; cdecl;
  TID2D1CreateHwndRtFn = function(AThis, ARtProps, AHwndRtProps: Pointer;
    AOutRt: PPointer): Int32; cdecl;
  TID2D1CreateBrushFn = function(AThis, AColor, ABrushProps: Pointer;
    AOutBrush: PPointer): Int32; cdecl;
  TID2D1CreateStopsFn = function(AThis, AStops: Pointer; ACount: UInt32;
    AGamma, AExtendMode: UInt32; AOutStops: PPointer): Int32; cdecl;
  TID2D1CreateLinGradFn = function(AThis, ALinProps, ABrushProps, AStops: Pointer;
    AOutBrush: PPointer): Int32; cdecl;
  TID2D1SetColorFn = procedure(AThis, AColor: Pointer); cdecl;
  TID2D1DrawLineFn = procedure(AThis: Pointer; AP0, AP1: UInt64;
    ABrush: Pointer; AStrokeWidth: Float32; AStrokeStyle: Pointer); cdecl;
  TID2D1DrawGeomFn = procedure(AThis, AShape, ABrush: Pointer;
    AStrokeWidth: Float32; AStrokeStyle: Pointer); cdecl;
  TID2D1FillGeomFn = procedure(AThis, AShape, ABrush: Pointer); cdecl;
  TID2D1DrawTextFn = procedure(AThis, AStr: Pointer; AStrLen: UInt32;
    ATextFormat, ALayoutRect, ABrush: Pointer;
    AOptions, AMeasuringMode: UInt32); cdecl;
  TID2D1SetModeFn = procedure(AThis: Pointer; AMode: UInt32); cdecl;
  TID2D1ClearFn = procedure(AThis, AColor: Pointer); cdecl;
  TID2D1BeginDrawFn = procedure(AThis: Pointer); cdecl;
  TID2D1EndDrawFn = function(AThis, ATag1, ATag2: Pointer): Int32; cdecl;
  TID2D1SetDpiFn = procedure(AThis: Pointer; ADpiX, ADpiY: Float32); cdecl;
  TID2D1ResizeFn = function(AThis, ASizePtr: Pointer): Int32; cdecl;

  TIDWriteCreateTextFormatFn = function(AThis, AFamily, AFontColl: Pointer;
    AWeight, AStyle, AStretch: UInt32; AFontSize: Float32;
    ALocale: Pointer; AOutFmt: PPointer): Int32; cdecl;
  TIDWriteSetUintFn = function(AThis: Pointer; AVal: UInt32): Int32; cdecl;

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

  TD2DLinearGradProps = packed record
    StartX, StartY: Float32;
    EndX, EndY: Float32;
  end;

  TD2DSizeU = packed record
    Width, Height: UInt32;
  end;

var
  GModD2D1: Pointer;
  GModDWrite: Pointer;
  GD2DFactory: Pointer;
  GDWriteFactory: Pointer;
  GFactoriesInit: Boolean;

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

{ TD2DCanvas }

constructor TD2DCanvas.Create;
begin
  inherited Create();
  FRenderTarget := nil;
  FSolidBrush := nil;
  FTargetHwnd := nil;
  FLastW := 0;
  FLastH := 0;
  FLastDpi := 96;
  FDrawing := False;
end;

destructor TD2DCanvas.Destroy;
begin
  ReleaseResources();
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
    HwProps.PresentOptions := 0;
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
      Exit(nil);
    end;
  end
  else
  begin
    FnSet := TID2D1SetColorFn(ComSlot(FSolidBrush, 8));
    FnSet(FSolidBrush, @C);
  end;
  Result := FSolidBrush;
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
  if not FDrawing or (FRenderTarget = nil) then Exit;
  C := AColor;
  FnClear := TID2D1ClearFn(ComSlot(FRenderTarget, 47));
  FnClear(FRenderTarget, @C);
end;

procedure TD2DCanvas.FillRect(ALeft, ATop, ARight, ABottom: Float32; const AColor: TD2DColor);
var
  Brush: Pointer;
  R: TD2DRect;
  Fn: TID2D1FillGeomFn;
begin
  if not FDrawing then Exit;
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
  AStrokeWidth: Float32);
var
  Brush: Pointer;
  Fn: TID2D1DrawLineFn;
begin
  if not FDrawing then Exit;
  Brush := PrepareBrush(AColor);
  if Brush = nil then Exit;
  Fn := TID2D1DrawLineFn(ComSlot(FRenderTarget, 15));
  Fn(FRenderTarget, PackPt(AX1, AY1), PackPt(AX2, AY2), Brush, AStrokeWidth, nil);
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
  if not FDrawing or (FRenderTarget = nil) then Exit;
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
  WFamily, WLocale, WText: TWideBuf;
  Weight, StyleVal, AlignVal, VAlignVal, WrapVal, TextLen: UInt32;
  DipSize: Float32;
  Fmt, Brush: Pointer;
  FnCreateFmt: TIDWriteCreateTextFormatFn;
  FnSetU: TIDWriteSetUintFn;
  FnDraw: TID2D1DrawTextFn;
  R: TD2DRect;
  Hr: Int32;
begin
  if not FDrawing or (FRenderTarget = nil) or (GDWriteFactory = nil) then Exit;
  if Length(AText) = 0 then Exit;
  Brush := PrepareBrush(AColor);
  if Brush = nil then Exit;

  WFamily := Utf8ToWide(AFontName);
  WLocale := Utf8ToWide('en-US');
  WText := Utf8ToWide(AText);
  TextLen := Length(WText);
  while (TextLen > 0) and (WText[TextLen - 1] = 0) do
    Dec(TextLen);
  if TextLen = 0 then Exit;

  if ABold then Weight := 700 else Weight := 400;
  if AItalic then StyleVal := 2 else StyleVal := 0;
  DipSize := AFontSizePt * (96.0 / 72.0);

  Fmt := nil;
  FnCreateFmt := TIDWriteCreateTextFormatFn(ComSlot(GDWriteFactory, 15));
  Hr := FnCreateFmt(GDWriteFactory, WidePtr(WFamily), nil, Weight, StyleVal, 5,
    DipSize, WidePtr(WLocale), @Fmt);
  if (Hr < 0) or (Fmt = nil) then Exit;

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

  R := MakeRectF(ALeft, ATop, ARight, ABottom);
  FnDraw := TID2D1DrawTextFn(ComSlot(FRenderTarget, 27));
  FnDraw(FRenderTarget, WidePtr(WText), TextLen, Fmt, @R, Brush, 0, 0);

  SafeReleaseCom(Fmt);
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
