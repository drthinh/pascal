{
  Delphi Compatibility Facade - Windows (Win32 types, constants and APIs)
  Maps classic Delphi Windows unit onto clean-room gui.win32 + ClassicPascalTypes.
}
unit Windows;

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

  IDOK     = 1;
  IDCANCEL = 2;
  IDABORT  = 3;
  IDRETRY  = 4;
  IDIGNORE = 5;
  IDYES    = 6;
  IDNO     = 7;

  VK_RETURN = $0D;
  VK_ESCAPE = $1B;
  VK_SPACE  = $20;
  VK_LEFT   = $25;
  VK_UP     = $26;
  VK_RIGHT  = $27;
  VK_DOWN   = $28;
  VK_DELETE = $2E;
  VK_F1     = $70;
  VK_F5     = $74;
  VK_F7     = $76;
  VK_F8     = $77;
  VK_F9     = $78;
  VK_F12    = $7B;

  SW_HIDE       = gui.win32.SW_HIDE;
  SW_SHOWNORMAL = gui.win32.SW_SHOWNORMAL;
  SW_SHOW       = gui.win32.SW_SHOW;
  SW_MINIMIZE   = gui.win32.SW_MINIMIZE;
  SW_MAXIMIZE   = gui.win32.SW_MAXIMIZE;
  SW_RESTORE    = gui.win32.SW_RESTORE;

  WM_CLOSE   = gui.win32.WM_CLOSE;
  WM_COMMAND = gui.win32.WM_COMMAND;
  WM_KEYDOWN = gui.win32.WM_KEYDOWN;
  WM_NOTIFY  = gui.win32.WM_NOTIFY;
  WM_SIZE    = gui.win32.WM_SIZE;
  WM_TIMER   = gui.win32.WM_TIMER;
  WM_USER    = $0400;

type
  HWND      = Pointer;
  HDC       = Pointer;
  HICON     = Pointer;
  HFONT     = Pointer;
  HBRUSH    = Pointer;
  HBITMAP   = Pointer;
  THandle   = Pointer;
  DWORD     = UInt32;
  BOOL      = Int32;
  WPARAM    = UInt64;
  LPARAM    = Int64;
  LRESULT   = Int64;
  COLORREF  = UInt32;
  TPoint    = gui.win32.TPoint;
  TRect     = gui.win32.TRect;
  PRect     = gui.win32.PRect;
  TMinMaxInfo = gui.win32.TMinMaxInfo;
  TMsg      = gui.win32.TMsg;

implementation

end.
