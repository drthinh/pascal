{
  Clean-Room Delphi 2010 Compatibility - Clipbrd (TClipboard, Clipboard)
  Original implementation backed by Win32 CF_UNICODETEXT clipboard APIs.
}
unit Clipbrd;

interface

const
  CF_TEXT = 1;
  CF_UNICODETEXT = 13;

type
  TClipboard = class
  private
    FOpenCount: Int32;
    function GetAsText(): string;
    procedure SetAsText(const AValue: string);
  public
    procedure Open;
    procedure Close;
    procedure Clear;
    function HasFormat(AFormat: UInt32): Boolean;
    property AsText: string read GetAsText write SetAsText;
  end;

function Clipboard(): TClipboard;

implementation

uses
  gui.win32;

const
  GMEM_MOVEABLE = $0002;

function cb_OpenClipboard(AHwnd: Pointer): Int32; cdecl;
external 'user32' name 'OpenClipboard';
function cb_CloseClipboard(): Int32; cdecl;
external 'user32' name 'CloseClipboard';
function cb_EmptyClipboard(): Int32; cdecl;
external 'user32' name 'EmptyClipboard';
function cb_IsClipboardFormatAvailable(AFormat: UInt32): Int32; cdecl;
external 'user32' name 'IsClipboardFormatAvailable';
function cb_GetClipboardData(AFormat: UInt32): Pointer; cdecl;
external 'user32' name 'GetClipboardData';
function cb_SetClipboardData(AFormat: UInt32; AHMem: Pointer): Pointer; cdecl;
external 'user32' name 'SetClipboardData';
function cb_GlobalAlloc(AFlags: UInt32; ABytes: UInt64): Pointer; cdecl;
external 'kernel32' name 'GlobalAlloc';
function cb_GlobalFree(AHMem: Pointer): Pointer; cdecl;
external 'kernel32' name 'GlobalFree';
function cb_GlobalLock(AHMem: Pointer): Pointer; cdecl;
external 'kernel32' name 'GlobalLock';
function cb_GlobalUnlock(AHMem: Pointer): Int32; cdecl;
external 'kernel32' name 'GlobalUnlock';

var
  GClipboard: TClipboard;

function Clipboard(): TClipboard;
begin
  if GClipboard = nil then
    GClipboard := TClipboard.Create();
  Result := GClipboard;
end;

procedure TClipboard.Open;
begin
  if FOpenCount = 0 then
    cb_OpenClipboard(nil);
  Inc(FOpenCount);
end;

procedure TClipboard.Close;
begin
  if FOpenCount > 0 then
  begin
    Dec(FOpenCount);
    if FOpenCount = 0 then
      cb_CloseClipboard();
  end;
end;

procedure TClipboard.Clear;
begin
  Open();
  try
    cb_EmptyClipboard();
  finally
    Close();
  end;
end;

function TClipboard.HasFormat(AFormat: UInt32): Boolean;
begin
  Result := (cb_IsClipboardFormatAvailable(AFormat) <> 0);
end;

function TClipboard.GetAsText(): string;
var
  HMem, PData: Pointer;
begin
  Result := '';
  if not HasFormat(CF_UNICODETEXT) then Exit;
  Open();
  try
    HMem := cb_GetClipboardData(CF_UNICODETEXT);
    if HMem = nil then Exit;
    PData := cb_GlobalLock(HMem);
    if PData <> nil then
    begin
      try
        Result := WideToUtf8(PData, -1);
      finally
        cb_GlobalUnlock(HMem);
      end;
    end;
  finally
    Close();
  end;
end;

procedure TClipboard.SetAsText(const AValue: string);
var
  W: TWideBuf;
  ByteCount: UInt64;
  HMem, PData: Pointer;
  I: Int;
begin
  W := Utf8ToWide(AValue);
  ByteCount := UInt64(Length(W)) * 2;
  if ByteCount = 0 then ByteCount := 2;
  Open();
  try
    cb_EmptyClipboard();
    HMem := cb_GlobalAlloc(GMEM_MOVEABLE, ByteCount);
    if HMem = nil then Exit;
    PData := cb_GlobalLock(HMem);
    if PData = nil then
    begin
      cb_GlobalFree(HMem);
      Exit;
    end;
    for I := 0 to Length(W) - 1 do
      PUInt16(PData + I * 2)^ := W[I];
    if Length(W) = 0 then
      PUInt16(PData)^ := 0;
    cb_GlobalUnlock(HMem);
    if cb_SetClipboardData(CF_UNICODETEXT, HMem) = nil then
      cb_GlobalFree(HMem);
  finally
    Close();
  end;
end;

finalization
GClipboard := nil;

end.
