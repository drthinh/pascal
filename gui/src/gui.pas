{
  GUI Umbrella Unit - GUI-Style Object Pascal Class Library for Blaise
}
unit gui;

interface

uses
  gui.win32,
  gui.classes,
  gui.graphics,
  gui.controls,
  gui.menus,
  gui.stdctrls,
  gui.buttons,
  gui.extctrls,
  gui.actnlist,
  gui.grids,
  gui.comctrls,
  gui.dialogs,
  gui.forms,
  gui.printers,
  gui.inifiles,
  gui.registry,
  gui.shell,
  gui.mask,
  gui.validation;

function GuiVersion(): string;

implementation

function GuiVersion(): string;
begin
  Result := 'GUI 0.8.0 (Object Pascal Win32 GUI + ComCtl6 + PerMonitorV2 + Delphi 7 VCL + MSAA + Validation)';
end;

end.
