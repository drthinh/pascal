program PasfmtOff;

const
// pasfmt:off
  KeyTable: array[0..2] of Int32 = (
    1,   10,   100
  );
  Names   =   'a';
// pasfmt:on
  Normal   =   'b';

var
  X : Int32;
begin
  X:=1;
  // pasfmt:off
  X   :=   2;
      X := 3;
  // pasfmt:on
  X   :=   4;
end.
