{
  Delphi XE/2010+ Dotted Facade - Winapi.ShellAPI
}
unit Winapi.ShellAPI;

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
