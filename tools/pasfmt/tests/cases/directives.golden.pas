program AsmDirectives;

{$APPTYPE CONSOLE}

function Add1(A: Int32): Int32;
begin
  Result := A + 1;
end;

begin
  WriteLn(Add1(1));
end.
