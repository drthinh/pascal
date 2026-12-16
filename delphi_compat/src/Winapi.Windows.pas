{
  Delphi XE/2010+ Dotted Facade - Winapi.Windows
}
unit Winapi.Windows;

interface

uses
  ClassicPascalTypes,
  gui.win32;

const
  MB_OK              = gui.win32.MB_OK;
  MB_OKCANCEL        = gui.win32.MB_OKCANCEL;
  MB_YESNO           = gui.win32.MB_YESNO;
  MB_YESNOCANCEL     = gui.win32.MB_YESNOCANCEL;
  MB_ICONERROR       = gui.win32.MB_ICONERROR;
  MB_ICONQUESTION    = gui.win32.MB_ICONQUESTION;
  MB_ICONWARNING     = gui.win32.MB_ICONWARNING;
  MB_ICONINFORMATION = gui.win32.MB_ICONINFORMATION;
  IDOK               = 1;
  IDCANCEL           = 2;
  IDYES              = 6;
  IDNO               = 7;
  VK_RETURN          = $0D;
  VK_ESCAPE          = $1B;
  VK_F1              = $70;
  VK_F5              = $74;
  VK_F7              = $76;
  VK_F8              = $77;
  VK_F9              = $78;
  VK_F12             = $7B;
  SW_HIDE            = gui.win32.SW_HIDE;
  SW_SHOW            = gui.win32.SW_SHOW;

type
  HWND        = Pointer;
  HDC         = Pointer;
  HICON       = Pointer;
  HFONT       = Pointer;
  HBRUSH      = Pointer;
  HBITMAP     = Pointer;
  THandle     = Pointer;
  DWORD       = UInt32;
  BOOL        = Int32;
  WPARAM      = UInt64;
  LPARAM      = Int64;
  LRESULT     = Int64;
  COLORREF    = UInt32;
  TPoint      = gui.win32.TPoint;
  TRect       = gui.win32.TRect;
  PRect       = gui.win32.PRect;
  TMinMaxInfo = gui.win32.TMinMaxInfo;
  TMsg        = gui.win32.TMsg;

implementation

end.
