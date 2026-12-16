{
  Delphi Compatibility Facade - UITypes (Colors, Modal Results, MsgDlg enums)
}
unit UITypes;

interface

uses
  gui.classes,
  gui.graphics,
  gui.controls,
  gui.dialogs;

const
  mrNone   = gui.controls.mrNone;
  mrOk     = gui.controls.mrOk;
  mrCancel = gui.controls.mrCancel;
  mrAbort  = gui.controls.mrAbort;
  mrRetry  = gui.controls.mrRetry;
  mrIgnore = gui.controls.mrIgnore;
  mrYes    = gui.controls.mrYes;
  mrNo     = gui.controls.mrNo;
  mrAll    = gui.controls.mrAll;

type
  TColor         = gui.graphics.TColor;
  TFontStyle     = gui.graphics.TFontStyle;
  TFontStyles    = gui.graphics.TFontStyles;
  TMsgDlgType    = gui.dialogs.TMsgDlgType;
  TMsgDlgBtn     = gui.dialogs.TMsgDlgBtn;
  TMsgDlgButtons = gui.dialogs.TMsgDlgButtons;
  TMouseButton   = gui.classes.TMouseButton;
  TAnchorKind    = gui.controls.TAnchorKind;
  TAnchors       = gui.controls.TAnchors;

implementation

end.
