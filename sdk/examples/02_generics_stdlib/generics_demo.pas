program generics_demo;

uses
  SysUtils, Classes, Generics.Collections;

var
  Nums: TList<Int>;
  SL: TStringList;
  I, Sum: Int;
begin
  Nums := TList<Int>.Create();
  SL := TStringList.Create();
  try
    for I := 1 to 5 do
      Nums.Add(I * 10);
    Sum := 0;
    for I := 0 to Nums.Count - 1 do
    begin
      Sum := Sum + Nums[I];
      SL.Add('item_' + IntToStr(I) + '=' + IntToStr(Nums[I]));
    end;
    WriteLn('Count=', Nums.Count, ' Sum=', Sum);
    WriteLn('Joined=', SL.CommaText);
  finally
    SL.Free();
    Nums.Free();
  end;
end.
