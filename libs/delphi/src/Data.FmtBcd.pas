{
  Blaise Windows x64 SDK - Data.FmtBcd
  Delphi XE2+/10.4 scoped namespace wrapper for FmtBcd (clean-room).
}
unit Data.FmtBcd;

interface

uses
  FmtBcd;

type
  TBcd = FmtBcd.TBcd;
  EBcdException = FmtBcd.EBcdException;
  EBcdOverflowException = FmtBcd.EBcdOverflowException;

function NullBcd: TBcd;
function StrToBcd(const AValue: string): TBcd;
function TryStrToBcd(const AValue: string; out ABcd: TBcd): Boolean;
function BcdToStr(const ABcd: TBcd): string;
function IntegerToBcd(AValue: Int64): TBcd;
function BcdToInteger(const ABcd: TBcd; ATruncate: Boolean = False): Int64;
function DoubleToBcd(AValue: Float64): TBcd;
function BcdToDouble(const ABcd: TBcd): Float64;

procedure BcdAdd(const A, B: TBcd; out C: TBcd);
procedure BcdSubtract(const A, B: TBcd; out C: TBcd);
procedure BcdMultiply(const A, B: TBcd; out C: TBcd);
procedure BcdDivide(const ADividend, ADivisor: TBcd; out AResult: TBcd;
  AScale: Int32 = 8);

function BcdCompare(const A, B: TBcd): Int32;
function BcdPrecision(const ABcd: TBcd): Int32;
function BcdScale(const ABcd: TBcd): Int32;
function IsBcdNegative(const ABcd: TBcd): Boolean;
function IsBcdZero(const ABcd: TBcd): Boolean;
function BcdRoundTo(const ABcd: TBcd; ADigits: Int32): TBcd;

implementation

function NullBcd: TBcd;
begin
  Result := FmtBcd.NullBcd();
end;

function StrToBcd(const AValue: string): TBcd;
begin
  Result := FmtBcd.StrToBcd(AValue);
end;

function TryStrToBcd(const AValue: string; out ABcd: TBcd): Boolean;
begin
  Result := FmtBcd.TryStrToBcd(AValue, ABcd);
end;

function BcdToStr(const ABcd: TBcd): string;
begin
  Result := FmtBcd.BcdToStr(ABcd);
end;

function IntegerToBcd(AValue: Int64): TBcd;
begin
  Result := FmtBcd.IntegerToBcd(AValue);
end;

function BcdToInteger(const ABcd: TBcd; ATruncate: Boolean): Int64;
begin
  Result := FmtBcd.BcdToInteger(ABcd, ATruncate);
end;

function DoubleToBcd(AValue: Float64): TBcd;
begin
  Result := FmtBcd.DoubleToBcd(AValue);
end;

function BcdToDouble(const ABcd: TBcd): Float64;
begin
  Result := FmtBcd.BcdToDouble(ABcd);
end;

procedure BcdAdd(const A, B: TBcd; out C: TBcd);
begin
  FmtBcd.BcdAdd(A, B, C);
end;

procedure BcdSubtract(const A, B: TBcd; out C: TBcd);
begin
  FmtBcd.BcdSubtract(A, B, C);
end;

procedure BcdMultiply(const A, B: TBcd; out C: TBcd);
begin
  FmtBcd.BcdMultiply(A, B, C);
end;

procedure BcdDivide(const ADividend, ADivisor: TBcd; out AResult: TBcd;
  AScale: Int32);
begin
  FmtBcd.BcdDivide(ADividend, ADivisor, AResult, AScale);
end;

function BcdCompare(const A, B: TBcd): Int32;
begin
  Result := FmtBcd.BcdCompare(A, B);
end;

function BcdPrecision(const ABcd: TBcd): Int32;
begin
  Result := FmtBcd.BcdPrecision(ABcd);
end;

function BcdScale(const ABcd: TBcd): Int32;
begin
  Result := FmtBcd.BcdScale(ABcd);
end;

function IsBcdNegative(const ABcd: TBcd): Boolean;
begin
  Result := FmtBcd.IsBcdNegative(ABcd);
end;

function IsBcdZero(const ABcd: TBcd): Boolean;
begin
  Result := FmtBcd.IsBcdZero(ABcd);
end;

function BcdRoundTo(const ABcd: TBcd; ADigits: Int32): TBcd;
begin
  Result := FmtBcd.BcdRoundTo(ABcd, ADigits);
end;

end.
