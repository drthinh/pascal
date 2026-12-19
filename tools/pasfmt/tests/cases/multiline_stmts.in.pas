program MultiLineStmts;

uses SysUtils;

var
  A, B, N: Int32;
  S: string;

begin
  A := 1;
  if (A > 0) and
   (A < 10) then
        Exit;
  if (A > 0) and
        (A < 10) and
     (B > 0) then
  begin
    B := 2;
  end
  else
    B := 3;
  while (A < 100) and
      (B < 100) do
    Inc(A);
  for N := 0 to
      10 do
    Inc(B);
  S := 'a' +
         'b' +
    'c';
  if A > 0 then
    if B > 0 then
      Inc(A)
    else
      Dec(A);
  case A of
    1: WriteLn(1);
    2:
      begin
        WriteLn(2);
      end;
    3,
    4: WriteLn(34);
  else
    WriteLn(0);
  end;
  WriteLn(Format('%d %d',
  [A, B]));
  if A > 0 then
    S := 'x' +
      'y';
end.
