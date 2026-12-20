{
  Delphi 2010+ Compatibility Facade - Vcl.Clipbrd
}
unit Vcl.Clipbrd;

interface

uses
  Clipbrd;

const
  CF_TEXT = Clipbrd.CF_TEXT;
  CF_UNICODETEXT = Clipbrd.CF_UNICODETEXT;

type
  TClipboard = Clipbrd.TClipboard;

function Clipboard(): TClipboard;

implementation

function Clipboard(): TClipboard;
begin
  Result := Clipbrd.Clipboard();
end;

end.
