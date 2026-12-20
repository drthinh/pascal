{
  Blaise Windows x64 SDK - ui2d.canvas
  High-level 2D drawing wrapper over Direct2D (TD2DCanvas) with transform
  stack, curves, arcs, arrows, grids, crosshairs, and badges.
}
unit ui2d.canvas;

interface

uses
  SysUtils, Math, gui.graphics, gui.d2d, ui2d.math;

type
  TUi2dCanvas = class
  private
    FD2D: TD2DCanvas;
    FStack: array of TMat2D;
    FCurrent: TMat2D;
    procedure ApplyTransform;
    function ToD2DPoint(const AV: TVec2): TD2DPoint;
  public
    constructor Create(AD2D: TD2DCanvas);
    destructor Destroy; override;

    procedure PushTransform;
    procedure PopTransform;
    procedure ResetTransform;
    procedure Translate(ADx, ADy: Float32);
    procedure Scale(ASx, ASy: Float32);
    procedure Rotate(AAngleDeg: Float32);

    procedure DrawPolyline(const APts: array of TVec2; const AColor: TD2DColor;
      AStrokeWidth: Float32 = 1.5; ADash: TD2DDashStyle = ddsSolid);
    procedure FillPolygon(const APts: array of TVec2; const AColor: TD2DColor);
    procedure DrawBezierQuad(const AP0, AP1, AP2: TVec2;
      const AColor: TD2DColor; AStrokeWidth: Float32 = 1.5;
      ASegments: Int32 = 24);
    procedure DrawBezierCubic(const AP0, AP1, AP2, AP3: TVec2;
      const AColor: TD2DColor; AStrokeWidth: Float32 = 1.5;
      ASegments: Int32 = 32);
    procedure DrawArc(ACx, ACy, ARx, ARy, AStartDeg, ASweepDeg: Float32;
      const AColor: TD2DColor; AStrokeWidth: Float32 = 1.5;
      ASegments: Int32 = 32);
    procedure DrawArrow(const AFrom, ATo: TVec2; const AColor: TD2DColor;
      AStrokeWidth: Float32 = 1.5; AHeadLen: Float32 = 9.0);
    procedure DrawGrid(ALeft, ATop, ARight, ABottom, AStep: Float32;
      const AColor: TD2DColor; AStrokeWidth: Float32 = 1.0);
    procedure DrawCrosshair(AX, AY, ASize: Float32; const AColor: TD2DColor;
      AStrokeWidth: Float32 = 1.0);
    procedure DrawBadge(AX, AY, AW, AH: Float32; const AText: string;
      const ABgColor, ATextColor: TD2DColor; ARadius: Float32 = 6.0;
      AFontSizePt: Float32 = 9.0);

    property D2D: TD2DCanvas read FD2D;
    property CurrentTransform: TMat2D read FCurrent;
  end;

implementation

const
  DEG_TO_RAD = 0.017453292519943295;

constructor TUi2dCanvas.Create(AD2D: TD2DCanvas);
begin
  inherited Create();
  FD2D := AD2D;
  FCurrent := Mat2DIdentity();
  SetLength(FStack, 0);
end;

destructor TUi2dCanvas.Destroy;
begin
  SetLength(FStack, 0);
  inherited Destroy();
end;

function TUi2dCanvas.ToD2DPoint(const AV: TVec2): TD2DPoint;
begin
  Result.X := AV.X;
  Result.Y := AV.Y;
end;

procedure TUi2dCanvas.ApplyTransform;
var
  M: TD2DMatrix3x2;
begin
  if FD2D = nil then
    Exit;
  M.M11 := FCurrent.M11;
  M.M12 := FCurrent.M12;
  M.M21 := FCurrent.M21;
  M.M22 := FCurrent.M22;
  M.DX := FCurrent.DX;
  M.DY := FCurrent.DY;
  FD2D.SetTransform(M);
end;

procedure TUi2dCanvas.PushTransform;
var
  N: Int;
begin
  N := Length(FStack);
  SetLength(FStack, N + 1);
  FStack[N] := FCurrent;
end;

procedure TUi2dCanvas.PopTransform;
var
  N: Int;
begin
  N := Length(FStack);
  if N <= 0 then
    Exit;
  FCurrent := FStack[N - 1];
  SetLength(FStack, N - 1);
  ApplyTransform();
end;

procedure TUi2dCanvas.ResetTransform;
begin
  FCurrent := Mat2DIdentity();
  if FD2D <> nil then
    FD2D.ResetTransform();
end;

procedure TUi2dCanvas.Translate(ADx, ADy: Float32);
begin
  FCurrent := Mat2DMul(Mat2DTranslate(ADx, ADy), FCurrent);
  ApplyTransform();
end;

procedure TUi2dCanvas.Scale(ASx, ASy: Float32);
begin
  FCurrent := Mat2DMul(Mat2DScale(ASx, ASy), FCurrent);
  ApplyTransform();
end;

procedure TUi2dCanvas.Rotate(AAngleDeg: Float32);
begin
  FCurrent := Mat2DMul(Mat2DRotate(AAngleDeg), FCurrent);
  ApplyTransform();
end;

procedure TUi2dCanvas.DrawPolyline(const APts: array of TVec2;
  const AColor: TD2DColor; AStrokeWidth: Float32; ADash: TD2DDashStyle);
var
  D2DPts: array of TD2DPoint;
  I: Int;
begin
  if (FD2D = nil) or (Length(APts) < 2) then
    Exit;
  SetLength(D2DPts, Length(APts));
  for I := 0 to Length(APts) - 1 do
    D2DPts[I] := ToD2DPoint(APts[I]);
  FD2D.DrawPolyline(D2DPts, AColor, AStrokeWidth, ADash);
end;

procedure TUi2dCanvas.FillPolygon(const APts: array of TVec2;
  const AColor: TD2DColor);
var
  D2DPts: array of TD2DPoint;
  I: Int;
begin
  if (FD2D = nil) or (Length(APts) < 3) then
    Exit;
  SetLength(D2DPts, Length(APts));
  for I := 0 to Length(APts) - 1 do
    D2DPts[I] := ToD2DPoint(APts[I]);
  FD2D.FillPolygon(D2DPts, AColor);
end;

procedure TUi2dCanvas.DrawBezierQuad(const AP0, AP1, AP2: TVec2;
  const AColor: TD2DColor; AStrokeWidth: Float32; ASegments: Int32);
var
  Pts: array of TVec2;
  I: Int32;
  T: Float32;
begin
  if (FD2D = nil) or (ASegments < 2) then
    Exit;
  SetLength(Pts, Int(ASegments + 1));
  for I := 0 to ASegments do
  begin
    T := Float32(I) / Float32(ASegments);
    Pts[I] := BezierQuad(AP0, AP1, AP2, T);
  end;
  DrawPolyline(Pts, AColor, AStrokeWidth, ddsSolid);
end;

procedure TUi2dCanvas.DrawBezierCubic(const AP0, AP1, AP2, AP3: TVec2;
  const AColor: TD2DColor; AStrokeWidth: Float32; ASegments: Int32);
var
  Pts: array of TVec2;
  I: Int32;
  T: Float32;
begin
  if (FD2D = nil) or (ASegments < 2) then
    Exit;
  SetLength(Pts, Int(ASegments + 1));
  for I := 0 to ASegments do
  begin
    T := Float32(I) / Float32(ASegments);
    Pts[I] := BezierCubic(AP0, AP1, AP2, AP3, T);
  end;
  DrawPolyline(Pts, AColor, AStrokeWidth, ddsSolid);
end;

procedure TUi2dCanvas.DrawArc(ACx, ACy, ARx, ARy, AStartDeg, ASweepDeg: Float32;
  const AColor: TD2DColor; AStrokeWidth: Float32; ASegments: Int32);
var
  Pts: array of TVec2;
  I: Int32;
  Deg: Float64;
begin
  if (FD2D = nil) or (ASegments < 2) then
    Exit;
  SetLength(Pts, Int(ASegments + 1));
  for I := 0 to ASegments do
  begin
    Deg := (Float64(AStartDeg) +
      (Float64(ASweepDeg) * Float64(I) / Float64(ASegments))) * DEG_TO_RAD;
    Pts[I].X := ACx + (ARx * Float32(Cos(Deg)));
    Pts[I].Y := ACy + (ARy * Float32(Sin(Deg)));
  end;
  DrawPolyline(Pts, AColor, AStrokeWidth, ddsSolid);
end;

procedure TUi2dCanvas.DrawArrow(const AFrom, ATo: TVec2;
  const AColor: TD2DColor; AStrokeWidth: Float32; AHeadLen: Float32);
var
  Dir: TVec2;
  Back: TVec2;
  LeftPt: TVec2;
  RightPt: TVec2;
  Head: array[0..2] of TVec2;
begin
  if FD2D = nil then
    Exit;
  FD2D.DrawLine(AFrom.X, AFrom.Y, ATo.X, ATo.Y, AColor, AStrokeWidth, ddsSolid);
  Dir := Vec2Norm(Vec2Sub(ATo, AFrom));
  Back := Vec2Scale(Dir, -AHeadLen);
  LeftPt := Vec2Add(ATo, Vec2Rotate(Back, 28.0));
  RightPt := Vec2Add(ATo, Vec2Rotate(Back, -28.0));
  Head[0] := ATo;
  Head[1] := LeftPt;
  Head[2] := RightPt;
  FillPolygon(Head, AColor);
end;

procedure TUi2dCanvas.DrawGrid(ALeft, ATop, ARight, ABottom, AStep: Float32;
  const AColor: TD2DColor; AStrokeWidth: Float32);
var
  X: Float32;
  Y: Float32;
begin
  if (FD2D = nil) or (AStep <= 1.0) then
    Exit;
  X := ALeft;
  while X <= ARight do
  begin
    FD2D.DrawLine(X, ATop, X, ABottom, AColor, AStrokeWidth, ddsSolid);
    X := X + AStep;
  end;
  Y := ATop;
  while Y <= ABottom do
  begin
    FD2D.DrawLine(ALeft, Y, ARight, Y, AColor, AStrokeWidth, ddsSolid);
    Y := Y + AStep;
  end;
end;

procedure TUi2dCanvas.DrawCrosshair(AX, AY, ASize: Float32;
  const AColor: TD2DColor; AStrokeWidth: Float32);
var
  Half: Float32;
begin
  if FD2D = nil then
    Exit;
  Half := ASize * 0.5;
  FD2D.DrawLine(AX - Half, AY, AX + Half, AY, AColor, AStrokeWidth, ddsSolid);
  FD2D.DrawLine(AX, AY - Half, AX, AY + Half, AColor, AStrokeWidth, ddsSolid);
end;

procedure TUi2dCanvas.DrawBadge(AX, AY, AW, AH: Float32; const AText: string;
  const ABgColor, ATextColor: TD2DColor; ARadius: Float32;
  AFontSizePt: Float32);
begin
  if FD2D = nil then
    Exit;
  FD2D.FillRoundRect(AX, AY, AX + AW, AY + AH, ARadius, ARadius, ABgColor);
  FD2D.DrawText(AText, AX, AY, AX + AW, AY + AH, ATextColor, 'Segoe UI',
    AFontSizePt, True, False, dtaCenter, dvaMiddle, False);
end;

end.
