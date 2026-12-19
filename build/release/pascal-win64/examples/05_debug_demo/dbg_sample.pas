program dbg_sample;

function ComputeSum(N: Int64): Int64;
var
  I, Acc: Int64;
begin
  Acc := 0;
  for I := 1 to N do
    Acc := Acc + I * 2;
  Result := Acc;
end;

var
  Total: Int64;
begin
  Total := ComputeSum(5);
  WriteLn('Total=', Total);
end.
