unit greeter;

interface

function AddNumbers(A, B: Int64): Int64; cdecl;
function DoubleValue(X: Int64): Int64; cdecl;

implementation

function AddNumbers(A, B: Int64): Int64; cdecl;
begin
  Result := A + B;
end;

function DoubleValue(X: Int64): Int64; cdecl;
begin
  Result := X * 2;
end;

end.
