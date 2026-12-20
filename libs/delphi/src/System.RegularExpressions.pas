{
  Delphi 2010+ Compatibility Facade - System.RegularExpressions (TRegEx, TMatch)
}
unit System.RegularExpressions;

interface

uses
  Text.Regex;

type
  TRegExOption = Text.Regex.TRegexOption;
  TRegExOptions = Text.Regex.TRegexOptions;
  TGroup = Text.Regex.TGroup;
  TMatch = Text.Regex.TMatch;
  TRegEx = Text.Regex.TRegex;

function NoRegexOptions(): TRegExOptions;

implementation

function NoRegexOptions(): TRegExOptions;
begin
  Result := Text.Regex.NoOptions();
end;

end.
