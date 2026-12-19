{
  Delphi Compatibility Facade - Forms (TForm, TFrame, TApplication, TScreen, Application, Screen)
}
unit Forms;

interface

uses
  gui.forms;

const
  poDesigned       = gui.forms.poDesigned;
  poScreenCenter   = gui.forms.poScreenCenter;
  poMainFormCenter = gui.forms.poMainFormCenter;
  poDesktopCenter  = gui.forms.poDesktopCenter;

  bsSizeable = gui.forms.bsSizeable;
  bsDialog   = gui.forms.bsDialog;

  wsNormal    = gui.forms.wsNormal;
  wsMinimized = gui.forms.wsMinimized;
  wsMaximized = gui.forms.wsMaximized;

  fsNormal    = gui.forms.fsNormal;
  fsStayOnTop = gui.forms.fsStayOnTop;

type
  TCloseAction       = (caNone, caHide, caFree, caMinimize);
  TFormPosition      = gui.forms.TFormPosition;
  TPosition          = gui.forms.TPosition;
  TFormBorderStyle   = gui.forms.TFormBorderStyle;
  TBorderStyle       = gui.forms.TBorderStyle;
  TFormWindowState   = gui.forms.TFormWindowState;
  TWindowState       = gui.forms.TWindowState;
  TFormStyle         = gui.forms.TFormStyle;
  TDpiChangedEvent   = gui.forms.TDpiChangedEvent;
  TIdleEvent         = gui.forms.TIdleEvent;
  TExceptionEvent    = gui.forms.TExceptionEvent;
  TAppHintEvent      = gui.forms.TAppHintEvent;
  TScreen            = gui.forms.TScreen;
  TForm              = gui.forms.TForm;
  TFrame             = gui.forms.TFrame;
  TApplicationEvents = gui.forms.TApplicationEvents;
  TApplication       = gui.forms.TApplication;

var
  Application: TApplication;
  Screen: TScreen;

implementation

initialization
  Application := gui.forms.Application;
  Screen := gui.forms.Screen;

finalization
  Application := nil;
  Screen := nil;

end.
