{
  libdb - Standalone Data Layer & Data-Aware Controls Library for Blaise Win64 SDK
}
unit db;

interface

uses
  db.core,
  db.mem,
  db.sqlite,
  db.controls;

function DbVersion(): string;

implementation

function DbVersion(): string;
begin
  Result := '1.0.0';
end;

end.
