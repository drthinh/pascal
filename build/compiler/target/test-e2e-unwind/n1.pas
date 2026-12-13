program Walk;
uses SysUtils;
function _UnwindLastWalk: Int; external name '_UnwindLastWalk';
procedure P3;
begin
  raise Exception.Create('deep');
end;
{ a managed local keeps x86-64 from inlining a one-call body }
procedure P2;
var S: string;
begin
  S := 'p' + Chr(50);
  P3();
  WriteLn(S);
end;
procedure P1;
var S: string;
begin
  S := 'p' + Chr(49);
  P2();
  WriteLn(S);
end;
procedure Recurse(N: Int);
begin
  if N = 0 then raise Exception.Create('bottom');
  Recurse(N - 1);
end;
procedure Local;
begin
  try
    raise Exception.Create('here');
  except
    on E: Exception do
      WriteLn(E.Message, ' ', _UnwindLastWalk());
  end;
end;
begin
  try
    P1();
  except
    on E: Exception do WriteLn(E.Message, ' ', _UnwindLastWalk());
  end;
  try
    Recurse(1000);
  except
    on E: Exception do WriteLn(E.Message, ' ', _UnwindLastWalk());
  end;
  Local();
end.
