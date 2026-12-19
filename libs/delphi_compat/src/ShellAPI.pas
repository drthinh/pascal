{
  Delphi Compatibility Facade - ShellAPI (ShellOpen, Tray constants)
}
unit ShellAPI;

interface

uses
  gui.shell;

function ShellOpen(const AFile: string; const AParams: string = '';
  const ADir: string = ''): Boolean;

implementation

function ShellOpen(const AFile: string; const AParams: string;
  const ADir: string): Boolean;
begin
  Result := gui.shell.ShellOpen(AFile, AParams, ADir);
end;

end.
