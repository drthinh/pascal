{
  Blaise Windows x64 SDK - ui2d.math
  Clean-room 2D geometry, vectors, 3x2 affine transforms, rectangles,
  Bezier curves, and hit-testing helpers (headless-safe).
}
unit ui2d.math;

interface

uses
  SysUtils, Math;

type
  TVec2 = record
    X: Float32;
    Y: Float32;
  end;

  TMat2D = record
    M11: Float32;
    M12: Float32;
    M21: Float32;
    M22: Float32;
    DX: Float32;
    DY: Float32;
  end;

  TRect2D = record
    X: Float32;
    Y: Float32;
    W: Float32;
    H: Float32;
  end;

function Vec2(AX, AY: Float32): TVec2;
function Vec2Add(const A, B: TVec2): TVec2;
function Vec2Sub(const A, B: TVec2): TVec2;
function Vec2Scale(const A: TVec2; AScalar: Float32): TVec2;
function Vec2Dot(const A, B: TVec2): Float32;
function Vec2Cross(const A, B: TVec2): Float32;
function Vec2Len(const A: TVec2): Float32;
function Vec2Norm(const A: TVec2): TVec2;
function Vec2Dist(const A, B: TVec2): Float32;
function Vec2Lerp(const A, B: TVec2; AT: Float32): TVec2;
function Vec2Rotate(const A: TVec2; AAngleDeg: Float32): TVec2;

function Mat2DIdentity(): TMat2D;
function Mat2DTranslate(ADx, ADy: Float32): TMat2D;
function Mat2DScale(ASx, ASy: Float32): TMat2D;
function Mat2DRotate(AAngleDeg: Float32): TMat2D;
function Mat2DMul(const A, B: TMat2D): TMat2D;
function Mat2DTransformPoint(const AMat: TMat2D; const APt: TVec2): TVec2;

function Rect2D(AX, AY, AW, AH: Float32): TRect2D;
function Rect2DContains(const ARect: TRect2D; const APt: TVec2): Boolean;
function Rect2DIntersects(const A, B: TRect2D): Boolean;
function Rect2DUnion(const A, B: TRect2D): TRect2D;

function PointInCircle(const APt, ACenter: TVec2; ARadius: Float32): Boolean;
function PointInPolygon(const APt: TVec2; const APoly: array of TVec2): Boolean;

function BezierQuad(const AP0, AP1, AP2: TVec2; AT: Float32): TVec2;
function BezierCubic(const AP0, AP1, AP2, AP3: TVec2; AT: Float32): TVec2;
function SegmentIntersect(const AA1, AA2, AB1, AB2: TVec2;
  out AHit: TVec2): Boolean;

implementation

const
  DEG_TO_RAD = 0.017453292519943295;

function Vec2(AX, AY: Float32): TVec2;
begin
  Result.X := AX;
  Result.Y := AY;
end;

function Vec2Add(const A, B: TVec2): TVec2;
begin
  Result.X := A.X + B.X;
  Result.Y := A.Y + B.Y;
end;

function Vec2Sub(const A, B: TVec2): TVec2;
begin
  Result.X := A.X - B.X;
  Result.Y := A.Y - B.Y;
end;

function Vec2Scale(const A: TVec2; AScalar: Float32): TVec2;
begin
  Result.X := A.X * AScalar;
  Result.Y := A.Y * AScalar;
end;

function Vec2Dot(const A, B: TVec2): Float32;
begin
  Result := (A.X * B.X) + (A.Y * B.Y);
end;

function Vec2Cross(const A, B: TVec2): Float32;
begin
  Result := (A.X * B.Y) - (A.Y * B.X);
end;

function Vec2Len(const A: TVec2): Float32;
begin
  Result := Float32(Sqrt(Float64(A.X) * Float64(A.X) +
    Float64(A.Y) * Float64(A.Y)));
end;

function Vec2Norm(const A: TVec2): TVec2;
var
  Len: Float32;
begin
  Len := Vec2Len(A);
  if Len <= 0.000001 then
  begin
    Result.X := 0.0;
    Result.Y := 0.0;
    Exit;
  end;
  Result.X := A.X / Len;
  Result.Y := A.Y / Len;
end;

function Vec2Dist(const A, B: TVec2): Float32;
begin
  Result := Vec2Len(Vec2Sub(B, A));
end;

function Vec2Lerp(const A, B: TVec2; AT: Float32): TVec2;
begin
  Result.X := A.X + ((B.X - A.X) * AT);
  Result.Y := A.Y + ((B.Y - A.Y) * AT);
end;

function Vec2Rotate(const A: TVec2; AAngleDeg: Float32): TVec2;
var
  Rad: Float64;
  C: Float32;
  S: Float32;
begin
  Rad := Float64(AAngleDeg) * DEG_TO_RAD;
  C := Float32(Cos(Rad));
  S := Float32(Sin(Rad));
  Result.X := (A.X * C) - (A.Y * S);
  Result.Y := (A.X * S) + (A.Y * C);
end;

function Mat2DIdentity(): TMat2D;
begin
  Result.M11 := 1.0;
  Result.M12 := 0.0;
  Result.M21 := 0.0;
  Result.M22 := 1.0;
  Result.DX := 0.0;
  Result.DY := 0.0;
end;

function Mat2DTranslate(ADx, ADy: Float32): TMat2D;
begin
  Result := Mat2DIdentity();
  Result.DX := ADx;
  Result.DY := ADy;
end;

function Mat2DScale(ASx, ASy: Float32): TMat2D;
begin
  Result := Mat2DIdentity();
  Result.M11 := ASx;
  Result.M22 := ASy;
end;

function Mat2DRotate(AAngleDeg: Float32): TMat2D;
var
  Rad: Float64;
  C: Float32;
  S: Float32;
begin
  Rad := Float64(AAngleDeg) * DEG_TO_RAD;
  C := Float32(Cos(Rad));
  S := Float32(Sin(Rad));
  Result.M11 := C;
  Result.M12 := S;
  Result.M21 := -S;
  Result.M22 := C;
  Result.DX := 0.0;
  Result.DY := 0.0;
end;

function Mat2DMul(const A, B: TMat2D): TMat2D;
begin
  Result.M11 := (A.M11 * B.M11) + (A.M12 * B.M21);
  Result.M12 := (A.M11 * B.M12) + (A.M12 * B.M22);
  Result.M21 := (A.M21 * B.M11) + (A.M22 * B.M21);
  Result.M22 := (A.M21 * B.M12) + (A.M22 * B.M22);
  Result.DX := (A.DX * B.M11) + (A.DY * B.M21) + B.DX;
  Result.DY := (A.DX * B.M12) + (A.DY * B.M22) + B.DY;
end;

function Mat2DTransformPoint(const AMat: TMat2D; const APt: TVec2): TVec2;
begin
  Result.X := (APt.X * AMat.M11) + (APt.Y * AMat.M21) + AMat.DX;
  Result.Y := (APt.X * AMat.M12) + (APt.Y * AMat.M22) + AMat.DY;
end;

function Rect2D(AX, AY, AW, AH: Float32): TRect2D;
begin
  Result.X := AX;
  Result.Y := AY;
  Result.W := AW;
  Result.H := AH;
end;

function Rect2DContains(const ARect: TRect2D; const APt: TVec2): Boolean;
begin
  Result := (APt.X >= ARect.X) and (APt.X <= (ARect.X + ARect.W)) and
    (APt.Y >= ARect.Y) and (APt.Y <= (ARect.Y + ARect.H));
end;

function Rect2DIntersects(const A, B: TRect2D): Boolean;
begin
  Result := (A.X < (B.X + B.W)) and ((A.X + A.W) > B.X) and
    (A.Y < (B.Y + B.H)) and ((A.Y + A.H) > B.Y);
end;

function Rect2DUnion(const A, B: TRect2D): TRect2D;
var
  MinX: Float32;
  MinY: Float32;
  MaxX: Float32;
  MaxY: Float32;
begin
  MinX := A.X;
  if B.X < MinX then
    MinX := B.X;
  MinY := A.Y;
  if B.Y < MinY then
    MinY := B.Y;
  MaxX := A.X + A.W;
  if (B.X + B.W) > MaxX then
    MaxX := B.X + B.W;
  MaxY := A.Y + A.H;
  if (B.Y + B.H) > MaxY then
    MaxY := B.Y + B.H;
  Result.X := MinX;
  Result.Y := MinY;
  Result.W := MaxX - MinX;
  Result.H := MaxY - MinY;
end;

function PointInCircle(const APt, ACenter: TVec2; ARadius: Float32): Boolean;
var
  Dx: Float32;
  Dy: Float32;
begin
  Dx := APt.X - ACenter.X;
  Dy := APt.Y - ACenter.Y;
  Result := ((Dx * Dx) + (Dy * Dy)) <= (ARadius * ARadius);
end;

function PointInPolygon(const APt: TVec2; const APoly: array of TVec2): Boolean;
var
  N: Int;
  I: Int;
  J: Int;
  Inside: Boolean;
  Yi: Float32;
  Yj: Float32;
  Xi: Float32;
  Xj: Float32;
  CondY: Boolean;
  CrossX: Float32;
begin
  N := Length(APoly);
  if N < 3 then
    Exit(False);
  Inside := False;
  J := N - 1;
  for I := 0 to N - 1 do
  begin
    Xi := APoly[I].X;
    Yi := APoly[I].Y;
    Xj := APoly[J].X;
    Yj := APoly[J].Y;
    CondY := (Yi > APt.Y) <> (Yj > APt.Y);
    if CondY then
    begin
      CrossX := ((Xj - Xi) * (APt.Y - Yi) / (Yj - Yi)) + Xi;
      if APt.X < CrossX then
        Inside := not Inside;
    end;
    J := I;
  end;
  Result := Inside;
end;

function BezierQuad(const AP0, AP1, AP2: TVec2; AT: Float32): TVec2;
var
  U: Float32;
  W0: Float32;
  W1: Float32;
  W2: Float32;
begin
  U := 1.0 - AT;
  W0 := U * U;
  W1 := 2.0 * U * AT;
  W2 := AT * AT;
  Result.X := (W0 * AP0.X) + (W1 * AP1.X) + (W2 * AP2.X);
  Result.Y := (W0 * AP0.Y) + (W1 * AP1.Y) + (W2 * AP2.Y);
end;

function BezierCubic(const AP0, AP1, AP2, AP3: TVec2; AT: Float32): TVec2;
var
  U: Float32;
  U2: Float32;
  T2: Float32;
  W0: Float32;
  W1: Float32;
  W2: Float32;
  W3: Float32;
begin
  U := 1.0 - AT;
  U2 := U * U;
  T2 := AT * AT;
  W0 := U2 * U;
  W1 := 3.0 * U2 * AT;
  W2 := 3.0 * U * T2;
  W3 := T2 * AT;
  Result.X := (W0 * AP0.X) + (W1 * AP1.X) + (W2 * AP2.X) + (W3 * AP3.X);
  Result.Y := (W0 * AP0.Y) + (W1 * AP1.Y) + (W2 * AP2.Y) + (W3 * AP3.Y);
end;

function SegmentIntersect(const AA1, AA2, AB1, AB2: TVec2;
  out AHit: TVec2): Boolean;
var
  R: TVec2;
  S: TVec2;
  Denom: Float32;
  QMinP: TVec2;
  T: Float32;
  U: Float32;
begin
  AHit := Vec2(0.0, 0.0);
  R := Vec2Sub(AA2, AA1);
  S := Vec2Sub(AB2, AB1);
  Denom := Vec2Cross(R, S);
  if (Denom > -0.000001) and (Denom < 0.000001) then
    Exit(False);
  QMinP := Vec2Sub(AB1, AA1);
  T := Vec2Cross(QMinP, S) / Denom;
  U := Vec2Cross(QMinP, R) / Denom;
  if (T >= 0.0) and (T <= 1.0) and (U >= 0.0) and (U <= 1.0) then
  begin
    AHit := Vec2Add(AA1, Vec2Scale(R, T));
    Exit(True);
  end;
  Result := False;
end;

end.
