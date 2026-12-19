program demo_app;

uses
  calc_helper,
  mathutil;

function DllAdd(A, B: Int64): Int64; cdecl; external 'greeter.dll' name 'greeter_AddNumbers';
function DllDouble(X: Int64): Int64; cdecl; external 'greeter.dll' name 'greeter_DoubleValue';

var
  Acc: TAccumulator;
  Sq, Clamped, Added, Dbl: Int64;
begin
  Sq := SquareInt(7);
  Clamped := ClampInt(120, 0, 100);
  Acc := TAccumulator.Create(10);
  try
    Acc.Add(Sq);
    Added := DllAdd(15, 27);
    Dbl := DllDouble(21);
    WriteLn('OBJ SquareInt(7)=', Sq);
    WriteLn('LIB ClampInt=', Clamped, ' Acc.Total=', Acc.Total);
    WriteLn('DLL Add(15,27)=', Added, ' Double(21)=', Dbl);
  finally
    Acc.Free();
  end;
end.
