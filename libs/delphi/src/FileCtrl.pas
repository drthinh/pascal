{
  Clean-Room Delphi 2010 Compatibility - FileCtrl
  Original implementation over IOUtils and Win32 folder picker (gui.dialogs).
}
unit FileCtrl;

interface

function DirectoryExists(const ADir: string): Boolean;
function ForceDirectories(const ADir: string): Boolean;
function SelectDirectory(const ACaption, ARoot: string; out ADirectory: string): Boolean;
function MinimizeName(const AFilename: string; AMaxChars: Int32): string;

implementation

uses
  IOUtils, gui.dialogs;

function DirectoryExists(const ADir: string): Boolean;
begin
  Result := TDirectory.Exists(ADir);
end;

function ForceDirectories(const ADir: string): Boolean;
begin
  if ADir = '' then Exit(False);
  TDirectory.CreateDirectory(ADir);
  Result := TDirectory.Exists(ADir);
end;

function SelectDirectory(const ACaption, ARoot: string; out ADirectory: string): Boolean;
var
  Dlg: TOpenDialog;
begin
  ADirectory := ARoot;
  Dlg := TOpenDialog.Create(nil);
  try
    Dlg.Title := ACaption;
    Dlg.Filter := 'All Files (*.*)|*.*';
    Result := Dlg.Execute();
    if Result then
      ADirectory := TPath.GetDirectoryName(Dlg.FileName);
  finally
    Dlg.Free();
  end;
end;

function MinimizeName(const AFilename: string; AMaxChars: Int32): string;
var
  Name, Dir: string;
  Keep: Int32;
begin
  if (AMaxChars <= 6) or (Int32(Length(AFilename)) <= AMaxChars) then
    Exit(AFilename);
  Name := TPath.GetFileName(AFilename);
  if Int32(Length(Name)) + 4 >= AMaxChars then
    Exit('...\' + Name);
  Keep := AMaxChars - Int32(Length(Name)) - 4;
  Dir := TPath.GetDirectoryName(AFilename);
  if Keep < 3 then
    Result := '...\' + Name
  else
    Result := Copy(Dir, 0, Keep) + '...\' + Name;
end;

end.
