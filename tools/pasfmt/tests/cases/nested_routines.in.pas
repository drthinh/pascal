program NestedRoutines;

procedure Outer;
    function Mid(X: Int32): Int32;
        function Leaf(Y: Int32): Int32;
        begin
            Result := Y * 2;
        end;
    var
        T: Int32;
    begin
        T := Leaf(X);
        Result := T + 1;
    end;
var
    A: Int32;
begin
    A := Mid(1);
    WriteLn(A);
end;

procedure OneLiner; begin WriteLn(1); end;

function TwoLiner(A: Int32): Int32;
begin Result := A; end;

procedure After;
var
    B: Int32;
begin
    B := 1;
end;

begin
    Outer();
    After();
end.
