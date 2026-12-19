{$APPTYPE GUI}
{
  Example 20: Rich Notepad / WordPad Editor (libgui.a)
  Uses: TMainMenu, TPopupMenu, TActionList/TAction, TToolBar, TRichEdit,
        TFindDialog, TReplaceDialog, TFontDialog, TColorDialog,
        TPrintDialog, TPrinterSetupDialog, TPrinter, TStatusBar, TClipboard, AcceptDropFiles.
}
program RichNotepadApp;

uses
  SysUtils,
  gui.win32,
  gui.classes,
  gui.graphics,
  gui.controls,
  gui.menus,
  gui.stdctrls,
  gui.extctrls,
  gui.actnlist,
  gui.comctrls,
  gui.dialogs,
  gui.forms,
  gui.printers;

type
  TNotepadForm = class (TForm)
  public
    MainMenu1: TMainMenu;
    Popup1: TPopupMenu;
    ActList: TActionList;
    ActBold, ActItalic, ActFind, ActReplace, ActCopy, ActPaste: TAction;
    ToolBar1: TToolBar;
    StatusBar1: TStatusBar;
    Editor: TRichEdit;
    FindDlg: TFindDialog;
    RepDlg: TReplaceDialog;
    FontDlg: TFontDialog;
    ColorDlg: TColorDialog;
    PrintDlg: TPrintDialog;
    PrinterSetupDlg: TPrinterSetupDialog;
    FmtCount: Int32;

    procedure BuildUi;
    procedure ClearEvents;
    procedure UpdateStats;
    procedure HandleEditorChange(Sender: TObject);
    procedure HandleBold(Sender: TObject);
    procedure HandleItalic(Sender: TObject);
    procedure HandleFind(Sender: TObject);
    procedure HandleReplace(Sender: TObject);
    procedure HandleCopy(Sender: TObject);
    procedure HandlePaste(Sender: TObject);
    procedure HandleFontClick(Sender: TObject);
    procedure HandlePrintSetupClick(Sender: TObject);
    procedure HandleDropFiles(Sender: TObject; AFiles: TStringItems);
  end;

procedure TNotepadForm.BuildUi;
var
  MFile, MEdit, MFmt: TMenuItem;
begin
  Width := 860;
  Height := 580;
  Position := poScreenCenter;
  Caption := 'Rich Notepad — libgui.a Showcase';
  AcceptDropFiles := True;
  OnDropFiles := @Self.HandleDropFiles;

  ActList := TActionList.Create(Self);
  ActBold := ActList.AddAction('Bold'); ActBold.OnExecute := @Self.HandleBold;
  ActItalic := ActList.AddAction('Italic'); ActItalic.OnExecute := @Self.HandleItalic;
  ActFind := ActList.AddAction('Find...'); ActFind.OnExecute := @Self.HandleFind;
  ActReplace := ActList.AddAction('Replace...'); ActReplace.OnExecute := @Self.HandleReplace;
  ActCopy := ActList.AddAction('Copy'); ActCopy.OnExecute := @Self.HandleCopy;
  ActPaste := ActList.AddAction('Paste'); ActPaste.OnExecute := @Self.HandlePaste;

  MainMenu1 := TMainMenu.Create(Self);
  MFile := MainMenu1.AddMenu('&File');
  MFile.AddItem('Printer Setup...', @Self.HandlePrintSetupClick);
  MEdit := MainMenu1.AddMenu('&Edit');
  MEdit.AddItem('Copy All', @Self.HandleCopy);
  MEdit.AddItem('Paste', @Self.HandlePaste);
  MEdit.AddSeparator();
  MEdit.AddItem('Find...', @Self.HandleFind);
  MEdit.AddItem('Replace...', @Self.HandleReplace);
  MFmt := MainMenu1.AddMenu('F&ormat');
  MFmt.AddItem('Bold Header', @Self.HandleBold);
  MFmt.AddItem('Italic Paragraph', @Self.HandleItalic);
  MFmt.AddItem('Font...', @Self.HandleFontClick);
  Menu := MainMenu1;

  Popup1 := TPopupMenu.Create(Self);
  Popup1.AddItem('Copy Text', @Self.HandleCopy);
  Popup1.AddItem('Bold Selection', @Self.HandleBold);
  PopupMenu := Popup1;

  ToolBar1 := TToolBar.Create(Self);
  ToolBar1.Parent := Self;
  ToolBar1.Align := alTop;
  ToolBar1.AddButton('Bold', @Self.HandleBold);
  ToolBar1.AddButton('Italic', @Self.HandleItalic);
  ToolBar1.AddSeparator();
  ToolBar1.AddButton('Find', @Self.HandleFind);
  ToolBar1.AddButton('Replace', @Self.HandleReplace);
  ToolBar1.AddSeparator();
  ToolBar1.AddButton('Font', @Self.HandleFontClick);

  StatusBar1 := TStatusBar.Create(Self);
  StatusBar1.Parent := Self;
  StatusBar1.Align := alBottom;
  StatusBar1.SetPanels([180, 180, -1]);

  Editor := TRichEdit.Create(Self);
  Editor.Parent := Self;
  Editor.Align := alClient;
  Editor.OnChange := @Self.HandleEditorChange;
  Editor.Append('Pascal Windows x64 SDK — Rich Notepad');
  Editor.Append('Supports TRichEdit formatting, Print dialogs, Clipboard and Drag-Drop.');

  FindDlg := TFindDialog.Create(Self);
  RepDlg := TReplaceDialog.Create(Self);
  FontDlg := TFontDialog.Create(Self);
  ColorDlg := TColorDialog.Create(Self);
  PrintDlg := TPrintDialog.Create(Self);
  PrinterSetupDlg := TPrinterSetupDialog.Create(Self);

  UpdateStats();
end;

procedure TNotepadForm.ClearEvents;
begin
  OnDropFiles := nil;
  Editor.OnChange := nil;
  ActBold.OnExecute := nil;
  ActItalic.OnExecute := nil;
  ActFind.OnExecute := nil;
  ActReplace.OnExecute := nil;
  ActCopy.OnExecute := nil;
  ActPaste.OnExecute := nil;
end;

procedure TNotepadForm.UpdateStats;
var
  S: string;
begin
  S := Editor.Caption;
  StatusBar1.SetPanelText(0, 'Length: ' + IntToStr(Length(S)) + ' B');
  StatusBar1.SetPanelText(1, 'Printers: ' + IntToStr(Printer().Printers.Count()));
  StatusBar1.SetPanelText(2, 'RichEdit Ready');
end;

procedure TNotepadForm.HandleEditorChange(Sender: TObject);
begin
  UpdateStats();
end;

procedure TNotepadForm.HandleBold(Sender: TObject);
begin
  Inc(FmtCount);
  Editor.SetSelection(0, 22);
  Editor.SetSelFormat(True, False, RGB(0, 102, 204), 'Segoe UI', 12);
end;

procedure TNotepadForm.HandleItalic(Sender: TObject);
begin
  Inc(FmtCount);
  Editor.SetSelection(23, 55);
  Editor.SetSelFormat(False, True, RGB(16, 124, 16), 'Segoe UI', 10);
end;

procedure TNotepadForm.HandleFind(Sender: TObject);
begin
  FindDlg.Execute();
end;

procedure TNotepadForm.HandleReplace(Sender: TObject);
begin
  RepDlg.Execute();
end;

procedure TNotepadForm.HandleCopy(Sender: TObject);
begin
  Clipboard.AsText := Editor.Caption;
  StatusBar1.SetPanelText(2, 'Copied to Clipboard');
end;

procedure TNotepadForm.HandlePaste(Sender: TObject);
begin
  if Clipboard.HasText() then
    Editor.Append(Clipboard.AsText);
end;

procedure TNotepadForm.HandleFontClick(Sender: TObject);
begin
  if FontDlg.Execute() then
    Editor.SetSelFormat(FontDlg.Font.Bold, False, FontDlg.Font.Color,
      FontDlg.Font.Name, FontDlg.Font.Size);
end;

procedure TNotepadForm.HandlePrintSetupClick(Sender: TObject);
begin
  PrinterSetupDlg.Execute();
end;

procedure TNotepadForm.HandleDropFiles(Sender: TObject; AFiles: TStringItems);
var
  I: Int32;
begin
  if AFiles = nil then Exit;
  for I := 0 to AFiles.Count() - 1 do
    Editor.Append('[Dropped] ' + AFiles.GetString(I));
end;

procedure RunApp;
var
  F: TNotepadForm;
  IsTest: Boolean;
begin
  IsTest := CmdLineHasArg('--test');
  Printer().RefreshPrinters();
  F := TNotepadForm.Create(nil);
  try
    F.BuildUi();
    if IsTest then
    begin
      F.Show();
      Application.ProcessMessages();
      F.ActBold.Execute();
      F.ActItalic.Execute();
      F.UpdateStats();
      if (F.FmtCount <> 2) or (Length(F.Editor.Caption) < 20) then
      begin
        WriteLn('FAIL: rich_notepad self-test');
        Halt(1);
      end;
      F.Hide();
      F.ClearEvents();
      WriteLn('RICH_NOTEPAD_OK len=', Length(F.Editor.Caption), ' fmt=', F.FmtCount);
    end
    else
    begin
      Application.MainForm := F;
      Application.Run();
      F.ClearEvents();
    end;
  finally
    F.Free();
    ReleasePrinter();
  end;
end;

begin
  Application.Initialize();
  Application.Title := 'Rich Notepad';
  RunApp();
end.
