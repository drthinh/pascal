{
  Delphi Compatibility Facade - Printers (TPrinter, Printer)
}
unit Printers;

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
