{
  Delphi XE/2010+ Dotted Facade - Vcl.Dialogs
}
unit Vcl.Dialogs;

interface

uses
  gui.dialogs,
  gui.forms;

const
  mtInformation  = gui.dialogs.mtInformation;
  mtWarning      = gui.dialogs.mtWarning;
  mtError        = gui.dialogs.mtError;
  mtConfirmation = gui.dialogs.mtConfirmation;
  mbOk           = gui.dialogs.mbOk;
  mbCancel       = gui.dialogs.mbCancel;
  mbYes          = gui.dialogs.mbYes;
  mbNo           = gui.dialogs.mbNo;
  frMatchCase    = gui.dialogs.frMatchCase;
  frWholeWord    = gui.dialogs.frWholeWord;
  frFindNext     = gui.dialogs.frFindNext;
  frReplace      = gui.dialogs.frReplace;
  frReplaceAll   = gui.dialogs.frReplaceAll;

type
  TMsgDlgType         = gui.dialogs.TMsgDlgType;
  TMsgDlgBtn          = gui.dialogs.TMsgDlgBtn;
  TMsgDlgButtons      = gui.dialogs.TMsgDlgButtons;
  TCommonDialog       = gui.dialogs.TCommonDialog;
  TOpenDialog         = gui.dialogs.TOpenDialog;
  TSaveDialog         = gui.dialogs.TSaveDialog;
  TOpenPictureDialog  = gui.dialogs.TOpenPictureDialog;
  TSavePictureDialog  = gui.dialogs.TSavePictureDialog;
  TPrinterSetupDialog = gui.dialogs.TPrinterSetupDialog;
  TColorDialog        = gui.dialogs.TColorDialog;
  TFontDialog         = gui.dialogs.TFontDialog;
  TClipboard          = gui.dialogs.TClipboard;
  TTaskDialogIcon     = gui.dialogs.TTaskDialogIcon;
  TTaskDialogBtn      = gui.dialogs.TTaskDialogBtn;
  TTaskDialogButtons  = gui.dialogs.TTaskDialogButtons;
  TTaskDialog         = gui.dialogs.TTaskDialog;
  TFindOption         = gui.dialogs.TFindOption;
  TFindOptions        = gui.dialogs.TFindOptions;
  TFindDialog         = gui.dialogs.TFindDialog;
  TReplaceDialog      = gui.dialogs.TReplaceDialog;
  TPrintDialog        = gui.dialogs.TPrintDialog;
  TPageSetupDialog    = gui.dialogs.TPageSetupDialog;

procedure ShowMessage(const AMsg: string);
function MessageDlg(const AMsg: string; ADlgType: TMsgDlgType;
  AButtons: TMsgDlgButtons): Int32;
function SelectDirectory(const ACaption: string; var ADirectory: string): Boolean;
function InputQuery(const ACaption, APrompt: string; var AValue: string): Boolean;
function InputBox(const ACaption, APrompt, ADefault: string): string;

implementation

procedure ShowMessage(const AMsg: string);
begin
  gui.dialogs.ShowMessage(AMsg);
end;

function MessageDlg(const AMsg: string; ADlgType: TMsgDlgType;
  AButtons: TMsgDlgButtons): Int32;
begin
  Result := gui.dialogs.MessageDlg(AMsg, ADlgType, AButtons);
end;

function SelectDirectory(const ACaption: string; var ADirectory: string): Boolean;
begin
  Result := gui.dialogs.SelectDirectory(ACaption, ADirectory);
end;

function InputQuery(const ACaption, APrompt: string; var AValue: string): Boolean;
begin
  Result := gui.forms.InputQuery(ACaption, APrompt, AValue);
end;

function InputBox(const ACaption, APrompt, ADefault: string): string;
begin
  Result := gui.forms.InputBox(ACaption, APrompt, ADefault);
end;

end.
