{
  GUI Graphics - Object Pascal TColor, TFont, TPen, TBrush & TCanvas (HiDPI-aware GDI)
}
unit gui.graphics;

interface

uses
  gui.win32,
  gui.classes;

type
  TColor = UInt32;

  TFontStyle = (fsBold, fsItalic, fsUnderline, fsStrikeOut);
  TFontStyles = set of TFontStyle;

  TPenStyle = (psSolid, psDash, psDot);

const
  clBlack     = TColor($000000);
  clMaroon    = TColor($000080);
  clGreen     = TColor($008000);
  clOlive     = TColor($008080);
  clNavy      = TColor($800000);
  clPurple    = TColor($800080);
  clTeal      = TColor($808000);
  clGray      = TColor($808080);
  clSilver    = TColor($C0C0C0);
  clRed       = TColor($0000FF);
  clLime      = TColor($00FF00);
  clYellow    = TColor($00FFFF);
  clBlue      = TColor($FF0000);
  clFuchsia   = TColor($FF00FF);
  clAqua      = TColor($FFFF00);
  clWhite     = TColor($FFFFFF);
  clBtnFace   = TColor($F0F0F0);
  clWindow    = TColor($FFFFFF);
  clHighlight = TColor($D77800);

function RGB(R, G, B: UInt8): TColor;

type
  TFont = class
  private
    FName: string;
    FSize: Int32;
    FStyle: TFontStyles;
    FColor: TColor;
    FHandle: Pointer;
    FHandleDpi: UInt32;
    FHandleStyle: TFontStyles;
    FOnChange: TNotifyEvent;
    procedure Changed;
    procedure SetName(const AValue: string);
    procedure SetSize(AValue: Int32);
    procedure SetStyle(AValue: TFontStyles);
    procedure SetColor(AValue: TColor);
    function GetBold(): Boolean;
    procedure SetBold(AValue: Boolean);
  public
    constructor Create;
    destructor Destroy; override;
    procedure Assign(ASource: TFont);
    function CreateHandleForDpi(ADpi: UInt32): Pointer;
    property Name: string read FName write SetName;
    property Size: Int32 read FSize write SetSize;
    property Style: TFontStyles read FStyle write FStyle;
    property Bold: Boolean read GetBold write SetBold;
    property Color: TColor read FColor write SetColor;
    property OnChange: TNotifyEvent read FOnChange write FOnChange;
  end;

  TPen = class
  private
    FColor: TColor;
    FWidth: Int32;
    FStyle: TPenStyle;
  public
    constructor Create;
    property Color: TColor read FColor write FColor;
    property Width: Int32 read FWidth write FWidth;
    property Style: TPenStyle read FStyle write FStyle;
  end;

  TBrush = class
  private
    FColor: TColor;
  public
    constructor Create;
    property Color: TColor read FColor write FColor;
  end;

  TBitmap = class;

  TCanvas = class
  private
    FHandle: Pointer;
    FPen: TPen;
    FBrush: TBrush;
    FFont: TFont;
    FDpi: UInt32;
    FCachedBrush: Pointer;
    FCachedBrushColor: TColor;
    FCachedPen: Pointer;
    FCachedPenColor: TColor;
    FCachedPenWidth: Int32;
    FCachedPenStyle: TPenStyle;
    function ScaleCoord(V: Int32): Int32;
    function EnsureBrushHandle(): Pointer;
    function EnsurePenHandle(AUseStyle: Boolean): Pointer;
  public
    constructor Create;
    destructor Destroy; override;
    procedure Bind(AHdc: Pointer; ADpi: UInt32);
    procedure FillRect(AL, AT, AR, AB: Int32);
    procedure Rectangle(AL, AT, AR, AB: Int32);
    procedure RoundRect(AL, AT, AR, AB, ARadiusX, ARadiusY: Int32);
    procedure Ellipse(AL, AT, AR, AB: Int32);
    procedure MoveTo(X, Y: Int32);
    procedure LineTo(X, Y: Int32);
    procedure TextOut(X, Y: Int32; const AText: string);
    procedure TextRect(AL, AT, AR, AB: Int32; const AText: string; AFormat: UInt32 = DT_LEFT);
    procedure Draw(AX, AY: Int32; ABmp: TBitmap);
    procedure StretchDraw(AL, AT, AR, AB: Int32; ABmp: TBitmap);
    property Handle: Pointer read FHandle;
    property Pen: TPen read FPen;
    property Brush: TBrush read FBrush;
    property Font: TFont read FFont;
    property Dpi: UInt32 read FDpi;
  end;

  TBitmap = class
  private
    FWidth: Int32;
    FHeight: Int32;
    FHandle: Pointer;
    FMemDc: Pointer;
    FOldBmp: Pointer;
    FBits: Pointer;
    FCanvas: TCanvas;
    procedure ReleaseObjects;
  public
    constructor Create;
    destructor Destroy; override;
    procedure SetSize(AWidth, AHeight: Int32);
    procedure Clear(AColor: TColor = clWhite);
    procedure SetPixel(AX, AY: Int32; AColor: TColor);
    function GetPixel(AX, AY: Int32): TColor;
    function LoadFromFile(const AFileName: string): Boolean;
    function SaveToFile(const AFileName: string): Boolean;
    property Width: Int32 read FWidth;
    property Height: Int32 read FHeight;
    property Handle: Pointer read FHandle;
    property MemDc: Pointer read FMemDc;
    property Bits: Pointer read FBits;
    property Canvas: TCanvas read FCanvas;
  end;

implementation

function RGB(R, G, B: UInt8): TColor;
begin
  Result := TColor(R) or (TColor(G) shl 8) or (TColor(B) shl 16);
end;

{ TFont }

constructor TFont.Create;
begin
  inherited Create();
  FName := 'Segoe UI';
  FSize := 9;
  FStyle := [];
  FColor := clBlack;
  FHandle := nil;
  FHandleDpi := 0;
end;

destructor TFont.Destroy;
begin
  if FHandle <> nil then
    DeleteObject(FHandle);
  FHandle := nil;
  inherited Destroy();
end;

procedure TFont.Changed;
var
  Ev: TNotifyEvent;
begin
  if FHandle <> nil then
  begin
    DeleteObject(FHandle);
    FHandle := nil;
    FHandleDpi := 0;
  end;
  Ev := FOnChange;
  if Assigned(Ev) then
    Ev(Self);
end;

procedure TFont.SetName(const AValue: string);
begin
  if FName <> AValue then
  begin
    FName := AValue;
    Changed();
  end;
end;

procedure TFont.SetSize(AValue: Int32);
begin
  if AValue < 1 then AValue := 1;
  if FSize <> AValue then
  begin
    FSize := AValue;
    Changed();
  end;
end;

procedure TFont.SetStyle(AValue: TFontStyles);
begin
  if FStyle <> AValue then
  begin
    FStyle := AValue;
    Changed();
  end;
end;

procedure TFont.SetColor(AValue: TColor);
begin
  if FColor <> AValue then
  begin
    FColor := AValue;
    Changed();
  end;
end;

function TFont.GetBold(): Boolean;
begin
  Result := fsBold in FStyle;
end;

procedure TFont.SetBold(AValue: Boolean);
begin
  if AValue then
    SetStyle(FStyle + [fsBold])
  else
    SetStyle(FStyle - [fsBold]);
end;

procedure TFont.Assign(ASource: TFont);
begin
  if ASource = nil then Exit;
  FName := ASource.FName;
  FSize := ASource.FSize;
  FStyle := ASource.FStyle;
  FColor := ASource.FColor;
  Changed();
end;

function TFont.CreateHandleForDpi(ADpi: UInt32): Pointer;
var
  H, Weight: Int32;
  It, Un, St: UInt32;
  WF: TWideBuf;
begin
  if ADpi < 96 then ADpi := 96;
  if (FHandle <> nil) and (FHandleDpi = ADpi) and (FHandleStyle = FStyle) then
    Exit(FHandle);
  if FHandle <> nil then
    DeleteObject(FHandle);
  H := -MulDiv(FSize, Int32(ADpi), 72);
  if fsBold in FStyle then Weight := 700 else Weight := 400;
  if fsItalic in FStyle then It := 1 else It := 0;
  if fsUnderline in FStyle then Un := 1 else Un := 0;
  if fsStrikeOut in FStyle then St := 1 else St := 0;
  WF := Utf8ToWide(FName);
  FHandle := CreateFontW(H, 0, 0, 0, Weight, It, Un, St,
    1, 0, 0, 5, 0, WidePtr(WF));
  FHandleDpi := ADpi;
  FHandleStyle := FStyle;
  Result := FHandle;
end;

{ TPen }

constructor TPen.Create;
begin
  inherited Create();
  FColor := clBlack;
  FWidth := 1;
  FStyle := psSolid;
end;

{ TBrush }

constructor TBrush.Create;
begin
  inherited Create();
  FColor := clWhite;
end;

{ TCanvas }

constructor TCanvas.Create;
begin
  inherited Create();
  FPen := TPen.Create();
  FBrush := TBrush.Create();
  FFont := TFont.Create();
  FDpi := 96;
  FHandle := nil;
  FCachedBrush := nil;
  FCachedBrushColor := 0;
  FCachedPen := nil;
  FCachedPenColor := 0;
  FCachedPenWidth := -1;
  FCachedPenStyle := psSolid;
end;

destructor TCanvas.Destroy;
begin
  if FCachedBrush <> nil then DeleteObject(FCachedBrush);
  if FCachedPen <> nil then DeleteObject(FCachedPen);
  FFont.Free();
  FBrush.Free();
  FPen.Free();
  inherited Destroy();
end;

procedure TCanvas.Bind(AHdc: Pointer; ADpi: UInt32);
begin
  FHandle := AHdc;
  if ADpi < 96 then ADpi := 96;
  FDpi := ADpi;
end;

function TCanvas.ScaleCoord(V: Int32): Int32;
begin
  if FDpi = 96 then
    Result := V
  else
    Result := MulDiv(V, Int32(FDpi), 96);
end;

function TCanvas.EnsureBrushHandle(): Pointer;
begin
  if (FCachedBrush = nil) or (FCachedBrushColor <> FBrush.Color) then
  begin
    if FCachedBrush <> nil then DeleteObject(FCachedBrush);
    FCachedBrushColor := FBrush.Color;
    FCachedBrush := CreateSolidBrush(FCachedBrushColor);
  end;
  Result := FCachedBrush;
end;

function TCanvas.EnsurePenHandle(AUseStyle: Boolean): Pointer;
var
  PW, PS: Int32;
  WantStyle: TPenStyle;
begin
  PW := ScaleCoord(FPen.Width);
  if PW < 1 then PW := 1;
  if AUseStyle then WantStyle := FPen.Style else WantStyle := psSolid;
  if (FCachedPen = nil) or (FCachedPenColor <> FPen.Color) or
     (FCachedPenWidth <> PW) or (FCachedPenStyle <> WantStyle) then
  begin
    if FCachedPen <> nil then DeleteObject(FCachedPen);
    FCachedPenColor := FPen.Color;
    FCachedPenWidth := PW;
    FCachedPenStyle := WantStyle;
    if WantStyle = psDash then PS := PS_DASH
    else if WantStyle = psDot then PS := PS_DOT
    else PS := PS_SOLID;
    FCachedPen := CreatePen(PS, PW, FCachedPenColor);
  end;
  Result := FCachedPen;
end;

procedure TCanvas.FillRect(AL, AT, AR, AB: Int32);
var
  RC: TRect;
begin
  if FHandle = nil then Exit;
  RC.Left := ScaleCoord(AL);
  RC.Top := ScaleCoord(AT);
  RC.Right := ScaleCoord(AR);
  RC.Bottom := ScaleCoord(AB);
  gui.win32.FillRect(FHandle, @RC, EnsureBrushHandle());
end;

procedure TCanvas.Rectangle(AL, AT, AR, AB: Int32);
var
  OldB, OldP: Pointer;
begin
  if FHandle = nil then Exit;
  OldB := SelectObject(FHandle, EnsureBrushHandle());
  OldP := SelectObject(FHandle, EnsurePenHandle(True));
  gui.win32.Rectangle(FHandle, ScaleCoord(AL), ScaleCoord(AT), ScaleCoord(AR), ScaleCoord(AB));
  SelectObject(FHandle, OldP);
  SelectObject(FHandle, OldB);
end;

procedure TCanvas.RoundRect(AL, AT, AR, AB, ARadiusX, ARadiusY: Int32);
var
  OldB, OldP: Pointer;
begin
  if FHandle = nil then Exit;
  OldB := SelectObject(FHandle, EnsureBrushHandle());
  OldP := SelectObject(FHandle, EnsurePenHandle(True));
  gui.win32.RoundRect(FHandle, ScaleCoord(AL), ScaleCoord(AT), ScaleCoord(AR), ScaleCoord(AB),
    ScaleCoord(ARadiusX), ScaleCoord(ARadiusY));
  SelectObject(FHandle, OldP);
  SelectObject(FHandle, OldB);
end;

procedure TCanvas.Ellipse(AL, AT, AR, AB: Int32);
var
  OldB, OldP: Pointer;
begin
  if FHandle = nil then Exit;
  OldB := SelectObject(FHandle, EnsureBrushHandle());
  OldP := SelectObject(FHandle, EnsurePenHandle(False));
  gui.win32.Ellipse(FHandle, ScaleCoord(AL), ScaleCoord(AT), ScaleCoord(AR), ScaleCoord(AB));
  SelectObject(FHandle, OldP);
  SelectObject(FHandle, OldB);
end;

procedure TCanvas.MoveTo(X, Y: Int32);
begin
  if FHandle <> nil then
    MoveToEx(FHandle, ScaleCoord(X), ScaleCoord(Y), nil);
end;

procedure TCanvas.LineTo(X, Y: Int32);
var
  OldP: Pointer;
begin
  if FHandle = nil then Exit;
  OldP := SelectObject(FHandle, EnsurePenHandle(False));
  gui.win32.LineTo(FHandle, ScaleCoord(X), ScaleCoord(Y));
  SelectObject(FHandle, OldP);
end;

procedure TCanvas.TextOut(X, Y: Int32; const AText: string);
begin
  TextRect(X, Y, X + 2000, Y + 100, AText, DT_LEFT or DT_SINGLELINE);
end;

procedure TCanvas.TextRect(AL, AT, AR, AB: Int32; const AText: string; AFormat: UInt32 = DT_LEFT);
var
  W: TWideBuf;
  RC: TRect;
  FH, OldF: Pointer;
begin
  if FHandle = nil then Exit;
  FH := FFont.CreateHandleForDpi(FDpi);
  OldF := nil;
  if FH <> nil then
    OldF := SelectObject(FHandle, FH);
  SetBkMode(FHandle, TRANSPARENT);
  SetTextColor(FHandle, FFont.Color);
  W := Utf8ToWide(AText);
  RC.Left := ScaleCoord(AL);
  RC.Top := ScaleCoord(AT);
  RC.Right := ScaleCoord(AR);
  RC.Bottom := ScaleCoord(AB);
  DrawTextW(FHandle, WidePtr(W), -1, @RC, AFormat or DT_NOPREFIX);
  if OldF <> nil then
    SelectObject(FHandle, OldF);
end;

procedure TCanvas.Draw(AX, AY: Int32; ABmp: TBitmap);
var
  DW, DH: Int32;
begin
  if (FHandle = nil) or (ABmp = nil) or (ABmp.MemDc = nil) then Exit;
  if (ABmp.Width <= 0) or (ABmp.Height <= 0) then Exit;
  if FDpi = 96 then
    BitBlt(FHandle, AX, AY, ABmp.Width, ABmp.Height, ABmp.MemDc, 0, 0, SRCCOPY)
  else
  begin
    DW := ScaleCoord(ABmp.Width);
    DH := ScaleCoord(ABmp.Height);
    SetStretchBltMode(FHandle, HALFTONE);
    StretchBlt(FHandle, ScaleCoord(AX), ScaleCoord(AY), DW, DH,
      ABmp.MemDc, 0, 0, ABmp.Width, ABmp.Height, SRCCOPY);
  end;
end;

procedure TCanvas.StretchDraw(AL, AT, AR, AB: Int32; ABmp: TBitmap);
var
  DL, DT, DW, DH: Int32;
begin
  if (FHandle = nil) or (ABmp = nil) or (ABmp.MemDc = nil) then Exit;
  if (ABmp.Width <= 0) or (ABmp.Height <= 0) then Exit;
  DL := ScaleCoord(AL);
  DT := ScaleCoord(AT);
  DW := ScaleCoord(AR) - DL;
  DH := ScaleCoord(AB) - DT;
  if (DW <= 0) or (DH <= 0) then Exit;
  SetStretchBltMode(FHandle, HALFTONE);
  StretchBlt(FHandle, DL, DT, DW, DH, ABmp.MemDc, 0, 0, ABmp.Width, ABmp.Height, SRCCOPY);
end;

{ TBitmap }

constructor TBitmap.Create;
begin
  inherited Create();
  FWidth := 0;
  FHeight := 0;
  FHandle := nil;
  FMemDc := nil;
  FOldBmp := nil;
  FBits := nil;
  FCanvas := TCanvas.Create();
end;

destructor TBitmap.Destroy;
begin
  ReleaseObjects();
  FCanvas.Free();
  inherited Destroy();
end;

procedure TBitmap.ReleaseObjects;
begin
  FCanvas.Bind(nil, 96);
  if (FMemDc <> nil) and (FOldBmp <> nil) then
  begin
    SelectObject(FMemDc, FOldBmp);
    FOldBmp := nil;
  end;
  if FHandle <> nil then
  begin
    DeleteObject(FHandle);
    FHandle := nil;
  end;
  if FMemDc <> nil then
  begin
    DeleteDC(FMemDc);
    FMemDc := nil;
  end;
  FBits := nil;
  FWidth := 0;
  FHeight := 0;
end;

procedure TBitmap.SetSize(AWidth, AHeight: Int32);
var
  Bmi: TBitmapInfoHeader;
  ScrDc: Pointer;
begin
  ReleaseObjects();
  if (AWidth <= 0) or (AHeight <= 0) then Exit;
  ScrDc := GetDC(nil);
  FMemDc := CreateCompatibleDC(ScrDc);
  if ScrDc <> nil then ReleaseDC(nil, ScrDc);
  if FMemDc = nil then Exit;

  Bmi.BiSize := SizeOf(TBitmapInfoHeader);
  Bmi.BiWidth := AWidth;
  Bmi.BiHeight := -AHeight; { top-down 32-bit BGRA }
  Bmi.BiPlanes := 1;
  Bmi.BiBitCount := 32;
  Bmi.BiCompression := BI_RGB;
  Bmi.BiSizeImage := UInt32(AWidth) * UInt32(AHeight) * 4;
  Bmi.BiXPelsPerMeter := 0;
  Bmi.BiYPelsPerMeter := 0;
  Bmi.BiClrUsed := 0;
  Bmi.BiClrImportant := 0;

  FHandle := CreateDIBSection(FMemDc, @Bmi, DIB_RGB_COLORS, @FBits, nil, 0);
  if FHandle = nil then
  begin
    DeleteDC(FMemDc);
    FMemDc := nil;
    Exit;
  end;
  FOldBmp := SelectObject(FMemDc, FHandle);
  FWidth := AWidth;
  FHeight := AHeight;
  FCanvas.Bind(FMemDc, 96);
  Clear(clWhite);
end;

procedure TBitmap.Clear(AColor: TColor = clWhite);
var
  Total, I: Int;
  Pix: UInt32;
begin
  if (FBits = nil) or (FWidth <= 0) or (FHeight <= 0) then Exit;
  Pix := ((AColor and $FF) shl 16) or (AColor and $FF00) or ((AColor shr 16) and $FF) or $FF000000;
  Total := Int(FWidth) * Int(FHeight);
  for I := 0 to Total - 1 do
    PUInt32(FBits + I * 4)^ := Pix;
end;

procedure TBitmap.SetPixel(AX, AY: Int32; AColor: TColor);
var
  Pix: UInt32;
begin
  if (FBits = nil) or (AX < 0) or (AY < 0) or (AX >= FWidth) or (AY >= FHeight) then Exit;
  Pix := ((AColor and $FF) shl 16) or (AColor and $FF00) or ((AColor shr 16) and $FF) or $FF000000;
  PUInt32(FBits + (Int(AY) * Int(FWidth) + Int(AX)) * 4)^ := Pix;
end;

function TBitmap.GetPixel(AX, AY: Int32): TColor;
var
  Pix: UInt32;
begin
  if (FBits = nil) or (AX < 0) or (AY < 0) or (AX >= FWidth) or (AY >= FHeight) then Exit(0);
  Pix := PUInt32(FBits + (Int(AY) * Int(FWidth) + Int(AX)) * 4)^;
  Result := TColor(((Pix and $FF) shl 16) or (Pix and $FF00) or ((Pix shr 16) and $FF));
end;

function ReadBmpU16(P: Pointer): UInt16;
begin
  Result := UInt16(PUInt8(P)^) or (UInt16(PUInt8(P + 1)^) shl 8);
end;

function ReadBmpI32(P: Pointer): Int32;
var
  U: UInt32;
begin
  U := UInt32(PUInt8(P)^) or (UInt32(PUInt8(P + 1)^) shl 8) or
       (UInt32(PUInt8(P + 2)^) shl 16) or (UInt32(PUInt8(P + 3)^) shl 24);
  Result := Int32(U);
end;

procedure WriteBmpU16(P: Pointer; V: UInt16);
begin
  PUInt8(P)^ := UInt8(V and $FF);
  PUInt8(P + 1)^ := UInt8((V shr 8) and $FF);
end;

procedure WriteBmpU32(P: Pointer; V: UInt32);
begin
  PUInt8(P)^ := UInt8(V and $FF);
  PUInt8(P + 1)^ := UInt8((V shr 8) and $FF);
  PUInt8(P + 2)^ := UInt8((V shr 16) and $FF);
  PUInt8(P + 3)^ := UInt8((V shr 24) and $FF);
end;

const
  CLSID_WICFactory: array[0..15] of UInt8 = (
    $62, $F2, $CA, $CA, $70, $93, $15, $46,
    $A1, $3B, $9F, $55, $39, $DA, $4C, $0A
  );
  IID_IWICFactory: array[0..15] of UInt8 = (
    $A9, $C8, $5E, $EC, $95, $C3, $14, $43,
    $9C, $77, $54, $D7, $A9, $35, $FF, $70
  );
  GUID_WIC32bppBGRA: array[0..15] of UInt8 = (
    $24, $C3, $DD, $6F, $03, $4E, $FE, $4B,
    $B1, $85, $3D, $77, $76, $8D, $C9, $0F
  );

type
  TWicPtrArr = array[0..63] of Pointer;
  PWicPtrArr = ^TWicPtrArr;
  TWicRelFn = function(AThis: Pointer): UInt32; cdecl;
  TWicCreateDecFn = function(AThis, AFname, AVendor: Pointer;
    AAccess, AOpts: UInt32; AOutDec: PPointer): Int32; cdecl;
  TWicGetFrmFn = function(AThis: Pointer; AIdx: UInt32; AOutFrm: PPointer): Int32; cdecl;
  TWicGetSzFn = function(AThis: Pointer; AWPtr, AHPtr: PUInt32): Int32; cdecl;
  TWicCreateConvFn = function(AThis: Pointer; AOutConv: PPointer): Int32; cdecl;
  TWicConvInitFn = function(AThis, ASrc, ADstFmt: Pointer; ADither: UInt32;
    APal: Pointer; AAlphaThresh: Float64; APalTrans: UInt32): Int32; cdecl;
  TWicCopyPixFn = function(AThis, ARectPtr: Pointer; AStride, ABufSize: UInt32;
    ABuf: Pointer): Int32; cdecl;

function WicVSlot(AObj: Pointer; ASlot: Int32): Pointer;
var
  VT: PPointer;
begin
  VT := PPointer(AObj)^;
  Result := PWicPtrArr(VT)^[ASlot];
end;

procedure WicSafeRelease(var AObj: Pointer);
var
  Fn: TWicRelFn;
begin
  if AObj <> nil then
  begin
    Fn := TWicRelFn(WicVSlot(AObj, 2));
    Fn(AObj);
    AObj := nil;
  end;
end;

function LoadBitmapViaWic(const AFileName: string; ABmp: TBitmap): Boolean;
var
  Fac, Dec, Frm, Conv: Pointer;
  WPath: TWideBuf;
  Hr: Int32;
  W, H, Stride, BufSz: UInt32;
  FnDec: TWicCreateDecFn;
  FnFrm: TWicGetFrmFn;
  FnSz: TWicGetSzFn;
  FnConv: TWicCreateConvFn;
  FnInit: TWicConvInitFn;
  FnCopy: TWicCopyPixFn;
begin
  Result := False;
  if (ABmp = nil) or (AFileName = '') then Exit(False);
  CoInitializeEx(nil, 2 {COINIT_APARTMENTTHREADED});
  Fac := nil;
  Dec := nil;
  Frm := nil;
  Conv := nil;
  Hr := CoCreateInstance(@CLSID_WICFactory[0], nil, 1, @IID_IWICFactory[0], @Fac);
  if (Hr < 0) or (Fac = nil) then Exit(False);
  try
    WPath := Utf8ToWide(AFileName);
    FnDec := TWicCreateDecFn(WicVSlot(Fac, 3));
    Hr := FnDec(Fac, WidePtr(WPath), nil, $80000000 {GENERIC_READ}, 0, @Dec);
    if (Hr < 0) or (Dec = nil) then Exit(False);

    FnFrm := TWicGetFrmFn(WicVSlot(Dec, 13));
    Hr := FnFrm(Dec, 0, @Frm);
    if (Hr < 0) or (Frm = nil) then Exit(False);

    W := 0; H := 0;
    FnSz := TWicGetSzFn(WicVSlot(Frm, 3));
    Hr := FnSz(Frm, @W, @H);
    if (Hr < 0) or (W = 0) or (H = 0) or (W > 16384) or (H > 16384) then Exit(False);

    FnConv := TWicCreateConvFn(WicVSlot(Fac, 10));
    Hr := FnConv(Fac, @Conv);
    if (Hr < 0) or (Conv = nil) then Exit(False);

    FnInit := TWicConvInitFn(WicVSlot(Conv, 8));
    Hr := FnInit(Conv, Frm, @GUID_WIC32bppBGRA[0], 0, nil, Float64(0.0), 0);
    if Hr < 0 then Exit(False);

    ABmp.SetSize(Int32(W), Int32(H));
    if ABmp.Bits = nil then Exit(False);
    Stride := W * 4;
    BufSz := Stride * H;
    FnCopy := TWicCopyPixFn(WicVSlot(Conv, 7));
    Hr := FnCopy(Conv, nil, Stride, BufSz, ABmp.Bits);
    Result := Hr >= 0;
  finally
    WicSafeRelease(Conv);
    WicSafeRelease(Frm);
    WicSafeRelease(Dec);
    WicSafeRelease(Fac);
  end;
end;

function TBitmap.LoadFromFile(const AFileName: string): Boolean;
var
  WFile: TWideBuf;
  FH: Pointer;
  FSz, BytesRead: UInt32;
  Buf: array of UInt8;
  P: Pointer;
  DataOff, W, RawH, AbsH, Bpp, Comp, Stride, X, Y, SrcY: Int32;
  TopDown: Boolean;
  B, G, R: UInt32;
  SrcPix: Pointer;
begin
  Result := False;
  WFile := Utf8ToWide(AFileName);
  FH := CreateFileW(WidePtr(WFile), GENERIC_READ, FILE_SHARE_READ, nil,
    OPEN_EXISTING, FILE_ATTRIBUTE_NORMAL, nil);
  if Int64(FH) = -1 then Exit(False);
  try
    FSz := GetFileSize(FH, nil);
    if (FSz < 54) or (FSz > 64 * 1024 * 1024) then Exit(False);
    SetLength(Buf, Int(FSz));
    BytesRead := 0;
    if ReadFile(FH, @Buf[0], FSz, @BytesRead, nil) = 0 then Exit(False);
    if BytesRead < 54 then Exit(False);
  finally
    CloseHandle(FH);
  end;

  P := @Buf[0];
  if (Buf[0] <> 66) or (Buf[1] <> 77) then
    Exit(LoadBitmapViaWic(AFileName, Self)); { Try WIC for PNG/JPG/GIF/ICO/TIFF }
  DataOff := ReadBmpI32(P + 10);
  W := ReadBmpI32(P + 18);
  RawH := ReadBmpI32(P + 22);
  TopDown := RawH < 0;
  if TopDown then AbsH := -RawH else AbsH := RawH;
  Bpp := Int32(ReadBmpU16(P + 28));
  Comp := ReadBmpI32(P + 30);
  if (W <= 0) or (AbsH <= 0) or (Comp <> 0) or ((Bpp <> 24) and (Bpp <> 32)) then
    Exit(LoadBitmapViaWic(AFileName, Self));

  if Bpp = 24 then Stride := ((W * 3) + 3) and (not 3) else Stride := W * 4;
  if Int64(DataOff) + Int64(Stride) * Int64(AbsH) > Int64(BytesRead) then Exit(False);

  SetSize(W, AbsH);
  if FBits = nil then Exit(False);

  for Y := 0 to AbsH - 1 do
  begin
    if TopDown then SrcY := Y else SrcY := AbsH - 1 - Y;
    for X := 0 to W - 1 do
    begin
      SrcPix := P + DataOff + SrcY * Stride + X * (Bpp div 8);
      B := UInt32(PUInt8(SrcPix)^);
      G := UInt32(PUInt8(SrcPix + 1)^);
      R := UInt32(PUInt8(SrcPix + 2)^);
      PUInt32(FBits + (Int(Y) * Int(W) + Int(X)) * 4)^ :=
        (R shl 16) or (G shl 8) or B or $FF000000;
    end;
  end;
  Result := True;
end;

function TBitmap.SaveToFile(const AFileName: string): Boolean;
var
  WFile: TWideBuf;
  FH: Pointer;
  Stride, ImgBytes, TotalBytes, Written: UInt32;
  OutBuf: array of UInt8;
  P, RowDst: Pointer;
  X, Y, SrcY: Int32;
  Pix: UInt32;
begin
  Result := False;
  if (FBits = nil) or (FWidth <= 0) or (FHeight <= 0) then Exit(False);
  Stride := UInt32(((FWidth * 3) + 3) and (not 3));
  ImgBytes := Stride * UInt32(FHeight);
  TotalBytes := 54 + ImgBytes;
  SetLength(OutBuf, Int(TotalBytes));
  for X := 0 to Int(TotalBytes) - 1 do OutBuf[X] := 0;
  P := @OutBuf[0];

  { 14-byte BITMAPFILEHEADER }
  OutBuf[0] := 66; OutBuf[1] := 77; { 'BM' }
  WriteBmpU32(P + 2, TotalBytes);
  WriteBmpU32(P + 10, 54);
  { 40-byte BITMAPINFOHEADER }
  WriteBmpU32(P + 14, 40);
  WriteBmpU32(P + 18, UInt32(FWidth));
  WriteBmpU32(P + 22, UInt32(FHeight));
  WriteBmpU16(P + 26, 1);
  WriteBmpU16(P + 28, 24);
  WriteBmpU32(P + 34, ImgBytes);

  for Y := 0 to FHeight - 1 do
  begin
    SrcY := FHeight - 1 - Y;
    RowDst := P + 54 + Int(Y) * Int(Stride);
    for X := 0 to FWidth - 1 do
    begin
      Pix := PUInt32(FBits + (Int(SrcY) * Int(FWidth) + Int(X)) * 4)^;
      PUInt8(RowDst + X * 3)^     := UInt8(Pix and $FF);
      PUInt8(RowDst + X * 3 + 1)^ := UInt8((Pix shr 8) and $FF);
      PUInt8(RowDst + X * 3 + 2)^ := UInt8((Pix shr 16) and $FF);
    end;
  end;

  WFile := Utf8ToWide(AFileName);
  FH := CreateFileW(WidePtr(WFile), GENERIC_WRITE, 0, nil,
    CREATE_ALWAYS, FILE_ATTRIBUTE_NORMAL, nil);
  if Int64(FH) = -1 then Exit(False);
  try
    Written := 0;
    Result := (WriteFile(FH, P, TotalBytes, @Written, nil) <> 0) and (Written = TotalBytes);
  finally
    CloseHandle(FH);
  end;
end;

end.
