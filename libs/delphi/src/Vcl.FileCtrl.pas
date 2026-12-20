{
  Delphi 2010+ Compatibility Facade - Vcl.FileCtrl
}
unit Vcl.FileCtrl;

interface

function DirectoryExists(const ADir: string): Boolean;
function ForceDirectories(const ADir: string): Boolean;
function SelectDirectory(const ACaption, ARoot: string; out ADirectory: string): Boolean;
function MinimizeName(const AFilename: string; AMaxChars: Int32): string;

implementation

uses
  FileCtrl;

function DirectoryExists(const ADir: string): Boolean;
begin
  Result := FileCtrl.DirectoryExists(ADir);
end;

function ForceDirectories(const ADir: string): Boolean;
begin
  Result := FileCtrl.ForceDirectories(ADir);
end;

function SelectDirectory(const ACaption, ARoot: string; out ADirectory: string): Boolean;
begin
  Result := FileCtrl.SelectDirectory(ACaption, ARoot, ADirectory);
end;

function MinimizeName(const AFilename: string; AMaxChars: Int32): string;
begin
  Result := FileCtrl.MinimizeName(AFilename, AMaxChars);
end;

end.
