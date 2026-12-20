{
  Blaise Windows x64 SDK - FmtBcd
  Clean-room Delphi-compatible fixed-point decimal (TBcd) built on upstream
  Numerics.Decimal (TDecimal). Zero copying from Embarcadero sources.
}
unit FmtBcd;

interface

uses
  SysUtils, Numerics.Decimal;

type
  TBcd = TDecimal;
  EBcdException = class (Exception);
  EBcdOverflowException = class (EBcdException);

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
  Result := DecFromInt(0);
end;

function StrToBcd(const AValue: string): TBcd;
begin
  try
    Result := DecFromStr(Trim(AValue));
  except
    on E: Exception do
      raise EBcdException.Create('Invalid BCD value "' + AValue + '": ' +
        E.Message);
  end;
end;

function TryStrToBcd(const AValue: string; out ABcd: TBcd): Boolean;
begin
  ABcd := DecFromInt(0);
  try
    ABcd := DecFromStr(Trim(AValue));
    Result := True;
  except
    Result := False;
  end;
end;

function BcdToStr(const ABcd: TBcd): string;
begin
  Result := ABcd.ToPlainString();
end;

function IntegerToBcd(AValue: Int64): TBcd;
begin
  Result := DecFromInt64(AValue);
end;

function BcdToInteger(const ABcd: TBcd; ATruncate: Boolean): Int64;
var
  Rounded: TBcd;
begin
  try
    if ATruncate then
      Result := ABcd.ToInt64()
    else
    begin
      Rounded := ABcd.RoundTo(0, rmHalfEven);
      Result := Rounded.ToInt64();
    end;
  except
    on E: Exception do
      raise EBcdOverflowException.Create('BCD integer conversion overflow: ' +
        E.Message);
  end;
end;

function DoubleToBcd(AValue: Float64): TBcd;
begin
  Result := DecFromFloat(AValue);
end;

function BcdToDouble(const ABcd: TBcd): Float64;
begin
  Result := ABcd.ToDouble();
end;

procedure BcdAdd(const A, B: TBcd; out C: TBcd);
begin
  C := A.Add(B);
end;

procedure BcdSubtract(const A, B: TBcd; out C: TBcd);
begin
  C := A.Subtract(B);
end;

procedure BcdMultiply(const A, B: TBcd; out C: TBcd);
begin
  C := A.Multiply(B);
end;

procedure BcdDivide(const ADividend, ADivisor: TBcd; out AResult: TBcd;
  AScale: Int32);
begin
  if ADivisor.IsZero() then
    raise EBcdException.Create('BCD division by zero');
  AResult := ADividend.Divide(ADivisor, AScale, rmHalfEven);
end;

function BcdCompare(const A, B: TBcd): Int32;
begin
  Result := A.Compare(B);
end;

function BcdPrecision(const ABcd: TBcd): Int32;
var
  S: string;
  I: Int;
  Count: Int32;
  Ch: UInt8;
begin
  S := ABcd.StripTrailingZeros().ToPlainString();
  Count := 0;
  for I := 0 to Length(S) - 1 do
  begin
    Ch := UInt8(S[I]);
    if (Ch >= 48) and (Ch <= 57) then
      Inc(Count);
  end;
  if Count = 0 then
    Result := 1
  else
    Result := Count;
end;

function BcdScale(const ABcd: TBcd): Int32;
begin
  Result := ABcd.Scale();
end;

function IsBcdNegative(const ABcd: TBcd): Boolean;
begin
  Result := ABcd.Sign() < 0;
end;

function IsBcdZero(const ABcd: TBcd): Boolean;
begin
  Result := ABcd.IsZero();
end;

function BcdRoundTo(const ABcd: TBcd; ADigits: Int32): TBcd;
begin
  Result := ABcd.RoundTo(ADigits, rmHalfEven);
end;

end.
