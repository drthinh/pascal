{
  Blaise Windows x64 SDK - System.Win.ComObj
  Scoped Delphi XE2+/10.4 facade over ComObj / native win32.com.
}
unit System.Win.ComObj;

interface

uses
  ComObj, win32.com;

type
  EOleError = ComObj.EOleError;
  EOleSysError = ComObj.EOleSysError;
  TComSession = ComObj.TComSession;
  TGUID = ComObj.TGUID;

procedure OleCheck(AResult: Int32);
function CreateClassID(): string;
function ProgIDToClassID(const AProgID: string): TGUID;
function ProgIdExists(const AProgID: string): Boolean;

implementation

procedure OleCheck(AResult: Int32);
begin
  ComObj.OleCheck(AResult);
end;

function CreateClassID(): string;
begin
  Result := ComObj.CreateClassID();
end;

function ProgIDToClassID(const AProgID: string): TGUID;
begin
  Result := ComObj.ProgIDToClassID(AProgID);
end;

function ProgIdExists(const AProgID: string): Boolean;
begin
  Result := ComObj.ProgIdExists(AProgID);
end;

end.
