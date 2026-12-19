program TryBlocks;

uses SysUtils, Classes;

var
  L: TStringList;
  I: Int32;
begin
  L := TStringList.Create();
  try
    try
      I := 0;
      repeat
        Inc(I);
        if I > 3 then Break;
      until I > 10;
    except
      on E: Exception do
        WriteLn(E.Message);
    end;
  finally
    L.Free();
  end;
  {$IFDEF DEBUG}
  WriteLn('debug');
  {$ENDIF}
  if I = 0 then begin
    WriteLn('zero');
  end else begin
    WriteLn('nonzero');
  end;
end.
