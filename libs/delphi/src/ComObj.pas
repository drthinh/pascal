{
  Blaise Windows x64 SDK - ComObj
  Thin Delphi-compatible facade over native win32.com (libstdlib.a).
}
unit ComObj;

interface

uses
  SysUtils, win32.com;

type
  EOleError = win32.com.EComError;
  EOleSysError = win32.com.EComError;
  TComSession = win32.com.TComSession;
  TGUID = win32.com.TComGuid;

procedure OleCheck(AResult: Int32);
function CreateClassID(): string;
function ProgIDToClassID(const AProgID: string): TGUID;
function ProgIdExists(const AProgID: string): Boolean;

implementation

procedure OleCheck(AResult: Int32);
begin
  win32.com.ComCheck(AResult);
end;

function CreateClassID(): string;
begin
  Result := win32.com.GuidToText(win32.com.CreateComGuid());
end;

function ProgIDToClassID(const AProgID: string): TGUID;
begin
  if not win32.com.TryProgIdToGuid(AProgID, Result) then
    raise EOleSysError.Create('Invalid ProgID: ' + AProgID, -2147221005);
end;

function ProgIdExists(const AProgID: string): Boolean;
begin
  Result := win32.com.ProgIdExists(AProgID);
end;

end.
