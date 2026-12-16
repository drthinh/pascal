{
  Delphi Compatibility Facade - Types (Point, Rect, Size geometry helpers)
}
unit Types;

interface

uses
  gui.win32;

type
  TPoint = gui.win32.TPoint;
  TRect  = gui.win32.TRect;
  PRect  = gui.win32.PRect;

  TSize = record
    cx: Int32;
    cy: Int32;
  end;

function Point(AX, AY: Int32): TPoint;
function Rect(ALeft, ATop, ARight, ABottom: Int32): TRect;
function PtInRect(const ARect: TRect; const APt: TPoint): Boolean;
function RectWidth(const ARect: TRect): Int32;
function RectHeight(const ARect: TRect): Int32;

implementation

function Point(AX, AY: Int32): TPoint;
begin
  Result.X := AX;
  Result.Y := AY;
end;

function Rect(ALeft, ATop, ARight, ABottom: Int32): TRect;
begin
  Result.Left := ALeft;
  Result.Top := ATop;
  Result.Right := ARight;
  Result.Bottom := ABottom;
end;

function PtInRect(const ARect: TRect; const APt: TPoint): Boolean;
begin
  Result := (APt.X >= ARect.Left) and (APt.X < ARect.Right) and
            (APt.Y >= ARect.Top) and (APt.Y < ARect.Bottom);
end;

function RectWidth(const ARect: TRect): Int32;
begin
  Result := ARect.Right - ARect.Left;
end;

function RectHeight(const ARect: TRect): Int32;
begin
  Result := ARect.Bottom - ARect.Top;
end;

end.
