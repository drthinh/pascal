{
  Blaise Windows x64 SDK - gui.imaging
  Clean-room GDI+ Flat API imaging helpers (PNG / JPEG / BMP / GIF / TIFF):
  load, save, resize, crop, grayscale, and dimension probing.
}
unit gui.imaging;

interface

uses
  gui.win32,
  gui.graphics;

type
  TImageFormat = (ifPng, ifJpeg, ifBmp, ifGif, ifTiff);

function LoadImageToBitmap(const AFileName: string; ADest: TBitmap): Boolean;
function SaveBitmapToImage(ASrc: TBitmap; const AFileName: string;
  AFormat: TImageFormat = ifPng): Boolean;
function GetImageDimensions(const AFileName: string; out AWidth, AHeight: Int32): Boolean;
function ResizeBitmap(ASrc, ADest: TBitmap; ANewWidth, ANewHeight: Int32): Boolean;
function CropBitmap(ASrc, ADest: TBitmap; AX, AY, AWidth, AHeight: Int32): Boolean;
function GrayscaleBitmap(ABmp: TBitmap): Boolean;

implementation

const
  GP_PIXEL_32ARGB = $0026200A;
  GP_IMAGE_LOCK_READ = 1;
  GP_IMAGE_LOCK_WRITE = 2;
  GP_INTERP_HIGH_BICUBIC = 7;

type
  TGpStartupInput = record
    GdiplusVersion: UInt32;
    Pad: UInt32;
    DebugEventCallback: Pointer;
    SuppressBackgroundThread: Int32;
    SuppressExternalCodecs: Int32;
  end;

  TGpRect = record
    X: Int32;
    Y: Int32;
    Width: Int32;
    Height: Int32;
  end;

  TGpBitmapData = record
    Width: UInt32;
    Height: UInt32;
    Stride: Int32;
    PixelFormat: Int32;
    Scan0: Pointer;
    Reserved: UInt64;
  end;

  TClsidBytes = array[0..15] of UInt8;

function GdiplusStartup(AToken: Pointer; AInput, AOutput: Pointer): Int32; cdecl;
external 'gdiplus' name 'GdiplusStartup';
procedure GdiplusShutdown(AToken: UInt64); cdecl;
external 'gdiplus' name 'GdiplusShutdown';
function GdipCreateBitmapFromFile(AFilename: Pointer; ABitmap: Pointer): Int32; cdecl;
external 'gdiplus' name 'GdipCreateBitmapFromFile';
function GdipCreateBitmapFromScan0(AWidth, AHeight, AStride, AFormat: Int32;
  AScan0: Pointer; ABitmap: Pointer): Int32; cdecl;
external 'gdiplus' name 'GdipCreateBitmapFromScan0';
function GdipSaveImageToFile(AImage, AFilename, AClsidEncoder, AEncoderParams: Pointer): Int32; cdecl;
external 'gdiplus' name 'GdipSaveImageToFile';
function GdipDisposeImage(AImage: Pointer): Int32; cdecl;
external 'gdiplus' name 'GdipDisposeImage';
function GdipGetImageWidth(AImage: Pointer; AWidth: Pointer): Int32; cdecl;
external 'gdiplus' name 'GdipGetImageWidth';
function GdipGetImageHeight(AImage: Pointer; AHeight: Pointer): Int32; cdecl;
external 'gdiplus' name 'GdipGetImageHeight';
function GdipBitmapLockBits(ABitmap, ARect: Pointer; AFlags: UInt32;
  AFormat: Int32; ALockedData: Pointer): Int32; cdecl;
external 'gdiplus' name 'GdipBitmapLockBits';
function GdipBitmapUnlockBits(ABitmap, ALockedData: Pointer): Int32; cdecl;
external 'gdiplus' name 'GdipBitmapUnlockBits';
function GdipGetImageGraphicsContext(AImage, AGraphics: Pointer): Int32; cdecl;
external 'gdiplus' name 'GdipGetImageGraphicsContext';
function GdipDeleteGraphics(AGraphics: Pointer): Int32; cdecl;
external 'gdiplus' name 'GdipDeleteGraphics';
function GdipSetInterpolationMode(AGraphics: Pointer; AMode: Int32): Int32; cdecl;
external 'gdiplus' name 'GdipSetInterpolationMode';
function GdipDrawImageRectI(AGraphics, AImage: Pointer; AX, AY, AW, AH: Int32): Int32; cdecl;
external 'gdiplus' name 'GdipDrawImageRectI';

var
  GGpToken: UInt64 = 0;
  GGpStarted: Boolean = False;

function EnsureGdiplus(): Boolean;
var
  SI: TGpStartupInput;
begin
  if GGpStarted then Exit(True);
  SI.GdiplusVersion := 1;
  SI.Pad := 0;
  SI.DebugEventCallback := nil;
  SI.SuppressBackgroundThread := 0;
  SI.SuppressExternalCodecs := 0;
  GGpToken := 0;
  if GdiplusStartup(@GGpToken, @SI, nil) = 0 then
  begin
    GGpStarted := True;
    Exit(True);
  end;
  Result := False;
end;

procedure FillEncoderClsid(AFormat: TImageFormat; out AClsid: TClsidBytes);
var
  Code: UInt8;
begin
  case AFormat of
    ifBmp: Code := $00;
    ifJpeg: Code := $01;
    ifGif: Code := $02;
    ifTiff: Code := $05;
  else
    Code := $06; { PNG }
  end;
  { Standard Windows GDI+ encoder CLSID: 557CF40x-1A04-11D3-9A73-0000F81EF32E }
  AClsid[0] := Code;
  AClsid[1] := $F4;
  AClsid[2] := $7C;
  AClsid[3] := $55;
  AClsid[4] := $04;
  AClsid[5] := $1A;
  AClsid[6] := $D3;
  AClsid[7] := $11;
  AClsid[8] := $9A;
  AClsid[9] := $73;
  AClsid[10] := $00;
  AClsid[11] := $00;
  AClsid[12] := $F8;
  AClsid[13] := $1E;
  AClsid[14] := $F3;
  AClsid[15] := $2E;
end;

procedure CopyRows(ADst: Pointer; ADstStride: Int32; ASrc: Pointer; ASrcStride, ARowBytes, AHeight: Int32);
var
  Y, X: Int32;
  DP, SP: Pointer;
begin
  for Y := 0 to AHeight - 1 do
  begin
    DP := ADst + Y * ADstStride;
    SP := ASrc + Y * ASrcStride;
    for X := 0 to (ARowBytes div 4) - 1 do
      PUInt32(DP + X * 4)^ := PUInt32(SP + X * 4)^;
  end;
end;

function GetImageDimensions(const AFileName: string; out AWidth, AHeight: Int32): Boolean;
var
  WPath: TWideBuf;
  GpBmp: Pointer;
  W, H: UInt32;
begin
  Result := False;
  AWidth := 0;
  AHeight := 0;
  if (AFileName = '') or (not EnsureGdiplus()) then Exit;
  WPath := Utf8ToWide(AFileName);
  GpBmp := nil;
  if GdipCreateBitmapFromFile(WidePtr(WPath), @GpBmp) <> 0 then Exit;
  try
    W := 0; H := 0;
    if (GdipGetImageWidth(GpBmp, @W) = 0) and (GdipGetImageHeight(GpBmp, @H) = 0) then
    begin
      AWidth := Int32(W);
      AHeight := Int32(H);
      Result := True;
    end;
  finally
    GdipDisposeImage(GpBmp);
  end;
end;

function LoadImageToBitmap(const AFileName: string; ADest: TBitmap): Boolean;
var
  WPath: TWideBuf;
  GpBmp: Pointer;
  W, H: UInt32;
  Rc: TGpRect;
  BD: TGpBitmapData;
begin
  Result := False;
  if (ADest = nil) or (AFileName = '') or (not EnsureGdiplus()) then Exit;
  WPath := Utf8ToWide(AFileName);
  GpBmp := nil;
  if GdipCreateBitmapFromFile(WidePtr(WPath), @GpBmp) <> 0 then Exit;
  try
    W := 0; H := 0;
    if (GdipGetImageWidth(GpBmp, @W) <> 0) or (GdipGetImageHeight(GpBmp, @H) <> 0) then Exit;
    if (W = 0) or (H = 0) or (W > 16384) or (H > 16384) then Exit;
    ADest.SetSize(Int32(W), Int32(H));
    if ADest.Bits = nil then Exit;

    Rc.X := 0; Rc.Y := 0; Rc.Width := Int32(W); Rc.Height := Int32(H);
    BD.Width := 0; BD.Height := 0; BD.Stride := 0; BD.PixelFormat := 0;
    BD.Scan0 := nil; BD.Reserved := 0;
    if GdipBitmapLockBits(GpBmp, @Rc, GP_IMAGE_LOCK_READ, GP_PIXEL_32ARGB, @BD) <> 0 then Exit;
    try
      CopyRows(ADest.Bits, Int32(W) * 4, BD.Scan0, BD.Stride, Int32(W) * 4, Int32(H));
      Result := True;
    finally
      GdipBitmapUnlockBits(GpBmp, @BD);
    end;
  finally
    GdipDisposeImage(GpBmp);
  end;
end;

function SaveBitmapToImage(ASrc: TBitmap; const AFileName: string;
  AFormat: TImageFormat = ifPng): Boolean;
var
  GpBmp: Pointer;
  WPath: TWideBuf;
  Clsid: TClsidBytes;
begin
  Result := False;
  if (ASrc = nil) or (ASrc.Bits = nil) or (ASrc.Width <= 0) or (ASrc.Height <= 0) then Exit;
  if (AFileName = '') or (not EnsureGdiplus()) then Exit;
  GpBmp := nil;
  if GdipCreateBitmapFromScan0(ASrc.Width, ASrc.Height, ASrc.Width * 4,
    GP_PIXEL_32ARGB, ASrc.Bits, @GpBmp) <> 0 then Exit;
  try
    WPath := Utf8ToWide(AFileName);
    FillEncoderClsid(AFormat, Clsid);
    Result := (GdipSaveImageToFile(GpBmp, WidePtr(WPath), @Clsid[0], nil) = 0);
  finally
    GdipDisposeImage(GpBmp);
  end;
end;

function ResizeBitmap(ASrc, ADest: TBitmap; ANewWidth, ANewHeight: Int32): Boolean;
var
  GpSrc, GpDst, GpGfx: Pointer;
begin
  Result := False;
  if (ASrc = nil) or (ADest = nil) or (ASrc.Bits = nil) then Exit;
  if (ASrc.Width <= 0) or (ASrc.Height <= 0) or (ANewWidth <= 0) or (ANewHeight <= 0) then Exit;
  if not EnsureGdiplus() then Exit;

  ADest.SetSize(ANewWidth, ANewHeight);
  if ADest.Bits = nil then Exit;

  GpSrc := nil;
  GpDst := nil;
  GpGfx := nil;
  if GdipCreateBitmapFromScan0(ASrc.Width, ASrc.Height, ASrc.Width * 4,
    GP_PIXEL_32ARGB, ASrc.Bits, @GpSrc) <> 0 then Exit;
  try
    if GdipCreateBitmapFromScan0(ANewWidth, ANewHeight, ANewWidth * 4,
      GP_PIXEL_32ARGB, ADest.Bits, @GpDst) <> 0 then Exit;
    try
      if GdipGetImageGraphicsContext(GpDst, @GpGfx) <> 0 then Exit;
      try
        GdipSetInterpolationMode(GpGfx, GP_INTERP_HIGH_BICUBIC);
        Result := (GdipDrawImageRectI(GpGfx, GpSrc, 0, 0, ANewWidth, ANewHeight) = 0);
      finally
        GdipDeleteGraphics(GpGfx);
      end;
    finally
      GdipDisposeImage(GpDst);
    end;
  finally
    GdipDisposeImage(GpSrc);
  end;
end;

function CropBitmap(ASrc, ADest: TBitmap; AX, AY, AWidth, AHeight: Int32): Boolean;
var
  X0, Y0, CW, CH, Y, X: Int32;
  DP, SP: Pointer;
begin
  Result := False;
  if (ASrc = nil) or (ADest = nil) or (ASrc.Bits = nil) then Exit;
  if (AWidth <= 0) or (AHeight <= 0) then Exit;
  X0 := AX; Y0 := AY;
  if X0 < 0 then X0 := 0;
  if Y0 < 0 then Y0 := 0;
  CW := AWidth; CH := AHeight;
  if X0 + CW > ASrc.Width then CW := ASrc.Width - X0;
  if Y0 + CH > ASrc.Height then CH := ASrc.Height - Y0;
  if (CW <= 0) or (CH <= 0) then Exit;

  ADest.SetSize(CW, CH);
  if ADest.Bits = nil then Exit;
  for Y := 0 to CH - 1 do
  begin
    DP := ADest.Bits + Y * CW * 4;
    SP := ASrc.Bits + ((Y0 + Y) * ASrc.Width + X0) * 4;
    for X := 0 to CW - 1 do
      PUInt32(DP + X * 4)^ := PUInt32(SP + X * 4)^;
  end;
  Result := True;
end;

function GrayscaleBitmap(ABmp: TBitmap): Boolean;
var
  I, Total: Int32;
  Px, A, R, G, B, Lum: UInt32;
  P: Pointer;
begin
  Result := False;
  if (ABmp = nil) or (ABmp.Bits = nil) or (ABmp.Width <= 0) or (ABmp.Height <= 0) then Exit;
  Total := ABmp.Width * ABmp.Height;
  P := ABmp.Bits;
  for I := 0 to Total - 1 do
  begin
    Px := PUInt32(P + I * 4)^;
    A := Px and $FF000000;
    R := (Px shr 16) and $FF;
    G := (Px shr 8) and $FF;
    B := Px and $FF;
    Lum := (R * 77 + G * 150 + B * 29) shr 8;
    PUInt32(P + I * 4)^ := A or (Lum shl 16) or (Lum shl 8) or Lum;
  end;
  Result := True;
end;

finalization
if GGpStarted and (GGpToken <> 0) then
begin
  GdiplusShutdown(GGpToken);
  GGpToken := 0;
  GGpStarted := False;
end;

end.
