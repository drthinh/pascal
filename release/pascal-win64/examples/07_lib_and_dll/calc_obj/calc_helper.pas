unit calc_helper;

interface

function SquareInt(X: Int64): Int64;

implementation

function SquareInt(X: Int64): Int64;
begin
  Result := X * X;
end;

end.
