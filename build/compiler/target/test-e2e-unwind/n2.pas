program UnwRaiseBase;
uses SysUtils;
type
  TFactory = class
    Exc: Exception;
  end;
function MakeFactory(): TFactory;
begin
  Result := TFactory.Create();
  Result.Exc := Exception.Create('owned');
end;
procedure RaiseField;
var S: string;
begin
  S := 'local';
  raise MakeFactory().Exc;
end;
begin
  try
    RaiseField();
  except
    on E: Exception do WriteLn('raise ', E.Message, ' ', E.ClassName);
  end;
end.
