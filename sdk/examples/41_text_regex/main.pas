{
  Example 41: Regular expressions — compile, match & capture groups
  Demonstrates:
  - Text.Regex (TRegex.Create with options bound to a variable — see BUG-20260720 note)
  - IsMatch, Match, GroupValue for capture groups
  - Character classes, quantifiers, alternation
  - --test self-test mode
}
program TextRegexDemo;

uses
  SysUtils,
  Classes,
  Text.Regex;

procedure AssertTrue(ACond: Boolean; const AMsg: string);
begin
  if not ACond then
    raise Exception.Create('ASSERT FAILED: ' + AMsg);
end;

procedure RunSelfTest;
var
  Opts: TRegexOptions;
  Re: TRegex;
  M: TMatch;
begin
  // NOTE: pass options via a variable (Opts), not a bare set literal, to avoid
  // BUG-20260720 (set literal overload resolution against cached .bif).
  Opts := [];
  Re := TRegex.Create('^\\d{3}-\\d{2}-\\d{4}$', Opts);
  try
    AssertTrue(Re.IsMatch('123-45-6789'), 'SSN format matches');
    AssertTrue(not Re.IsMatch('12-345-6789'), 'bad SSN format rejected');
    AssertTrue(not Re.IsMatch('abc-def-ghij'), 'letters rejected');
  finally
    Re.Free();
  end;

  // Capture groups: date YYYY-MM-DD
  Opts := [];
  Re := TRegex.Create('^(\\d{4})-(\\d{2})-(\\d{2})$', Opts);
  try
    M := Re.Match('2026-12-20');
    AssertTrue(M.Success, 'date matches');
    AssertTrue(M.GroupValue(0) = '2026-12-20', 'group 0 whole match');
    AssertTrue(M.GroupValue(1) = '2026', 'group 1 year');
    AssertTrue(M.GroupValue(2) = '12', 'group 2 month');
    AssertTrue(M.GroupValue(3) = '20', 'group 3 day');

    M := Re.Match('not-a-date');
    AssertTrue(not M.Success, 'non-date does not match');
    AssertTrue(M.GroupValue(1) = '', 'group absent -> empty string');
  finally
    Re.Free();
  end;

  // Alternation + word boundary-ish pattern: hex colour #RRGGBB
  Opts := [];
  Re := TRegex.Create('^#([0-9A-Fa-f]{6})$', Opts);
  try
    AssertTrue(Re.IsMatch('#ff5733'), 'hex colour matches');
    AssertTrue(Re.IsMatch('#000000'), 'black matches');
    AssertTrue(not Re.IsMatch('#GG0000'), 'invalid hex rejected');
    AssertTrue(not Re.IsMatch('#ff573'), 'short hex rejected');
  finally
    Re.Free();
  end;

  WriteLn('[PASS] 41_text_regex OK');
end;

begin
  if (ParamCount() >= 1) and SameText(ParamStr(1), '--test') then
    RunSelfTest()
  else
    WriteLn('Usage: text_regex.exe --test');
end.
