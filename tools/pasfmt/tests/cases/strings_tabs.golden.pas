program StringsTabs;

const
  S1 = 'a	b';
  S2 = 'x'#9'y';
  S3 = 'it''s	here';

var
  Q: string;
begin
  Q := 'c1	c2	c3';
  WriteLn(Q, S1, S2);
  // comment  with  tabs
  { brace  comment }
  WriteLn('Tiếng Việt:	xin chào');
end.
