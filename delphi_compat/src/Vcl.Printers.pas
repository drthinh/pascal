{
  Delphi XE/2010+ Dotted Facade - Vcl.Printers
}
unit Vcl.Printers;

interface

uses
  gui.printers;

const
  poPortrait  = gui.printers.poPortrait;
  poLandscape = gui.printers.poLandscape;

type
  TPrinterOrientation = gui.printers.TPrinterOrientation;
  TPrinter            = gui.printers.TPrinter;

function Printer(): TPrinter;

implementation

function Printer(): TPrinter;
begin
  Result := gui.printers.Printer();
end;

end.
