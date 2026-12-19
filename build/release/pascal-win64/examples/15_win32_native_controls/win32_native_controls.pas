{$APPTYPE GUI}
{
  Example 15: Native Win32 Common Controls & Form/Scroll Layouts
  Demonstrates: TSplitButton, TCommandLink, TIPAddressEdit, TComboBoxEx,
                TReBar, TPager, TEdit.TextHint, TButton.ElevationRequired,
                TPrintDialog, TPageSetupDialog, TUiFormLayout, TUiScrollLayout
}
program Win32NativeControlsDemo;

uses
  SysUtils,
  gui.win32,
  gui.classes,
  gui.graphics,
  gui.controls,
  gui.stdctrls,
  gui.extctrls,
  gui.menus,
  gui.comctrls,
  gui.dialogs,
  gui.forms,
  ui.theme,
  ui.layout;

type
  TNativeControlsForm = class (TForm)
  public
    ScrollBox: TUiScrollLayout;
    ReBar: TReBar;
    Pager: TPager;
    PagerInner: TPanel;
    PagerBtn1: TButton;
    PagerBtn2: TButton;
    PagerBtn3: TButton;
    FormLayout: TUiFormLayout;
    EditHint: TEdit;
    IpEdit: TIPAddressEdit;
    ComboEx: TComboBoxEx;
    SplitBtn: TSplitButton;
    DropMenu: TPopupMenu;
    CmdLink: TCommandLink;
    UacBtn: TButton;
    PrintBtn: TButton;
    PageSetupBtn: TButton;
    PrintDlg: TPrintDialog;
    PageSetupDlg: TPageSetupDialog;
    StatusLbl: TLabel;

    procedure OnSplitClick(Sender: TObject);
    procedure OnSplitDrop(Sender: TObject);
    procedure OnCmdLinkClick(Sender: TObject);
    procedure OnMenuAction(Sender: TObject);
    procedure OnPrintClick(Sender: TObject);
    procedure OnPageSetupClick(Sender: TObject);
  end;

var
  MainForm: TNativeControlsForm;

procedure TNativeControlsForm.OnSplitClick(Sender: TObject);
begin
  StatusLbl.Caption := 'SplitButton clicked! IP=' + IpEdit.GetAddressStr();
end;

procedure TNativeControlsForm.OnSplitDrop(Sender: TObject);
begin
  StatusLbl.Caption := 'SplitButton dropdown triggered';
end;

procedure TNativeControlsForm.OnCmdLinkClick(Sender: TObject);
begin
  StatusLbl.Caption := 'CommandLink executed | ComboIndex=' + IntToStr(ComboEx.ItemIndex);
end;

procedure TNativeControlsForm.OnMenuAction(Sender: TObject);
begin
  StatusLbl.Caption := 'Menu item chosen: ' + TMenuItem(Sender).Caption;
end;

procedure TNativeControlsForm.OnPrintClick(Sender: TObject);
begin
  if PrintDlg.Execute() then
    StatusLbl.Caption := 'Print confirmed (' + IntToStr(PrintDlg.Copies) + ' copies)';
end;

procedure TNativeControlsForm.OnPageSetupClick(Sender: TObject);
begin
  if PageSetupDlg.Execute() then
    StatusLbl.Caption := 'PageSetup confirmed (MarginLeft=' + IntToStr(PageSetupDlg.MarginLeft) + ')';
end;

var
  IsTest: Boolean;
begin
  IsTest := CmdLineHasArg('--test');

  MainForm := TNativeControlsForm.Create(nil);
  try
    MainForm.Caption := 'Native Win32 ComCtl6 Controls (TSplitButton, TCommandLink, ReBar, Pager)';
    MainForm.Width := 760;
    MainForm.Height := 580;
    MainForm.Position := poScreenCenter;

    MainForm.ReBar := TReBar.Create(MainForm);
    MainForm.ReBar.Parent := MainForm;
    MainForm.ReBar.Align := alTop;
    MainForm.ReBar.Height := 38;

    MainForm.Pager := TPager.Create(MainForm.ReBar);
    MainForm.Pager.Parent := MainForm.ReBar;
    MainForm.Pager.Horizontal := True;
    MainForm.Pager.SetBounds(0, 0, 560, 32);

    MainForm.PagerInner := TPanel.Create(MainForm.Pager);
    MainForm.PagerInner.Parent := MainForm.Pager;
    MainForm.PagerInner.SetBounds(0, 0, 720, 30);

    MainForm.PagerBtn1 := TButton.Create(MainForm.PagerInner);
    MainForm.PagerBtn1.Parent := MainForm.PagerInner;
    MainForm.PagerBtn1.Caption := 'Action A';
    MainForm.PagerBtn1.SetBounds(4, 2, 110, 26);

    MainForm.PagerBtn2 := TButton.Create(MainForm.PagerInner);
    MainForm.PagerBtn2.Parent := MainForm.PagerInner;
    MainForm.PagerBtn2.Caption := 'Action B';
    MainForm.PagerBtn2.SetBounds(122, 2, 110, 26);

    MainForm.PagerBtn3 := TButton.Create(MainForm.PagerInner);
    MainForm.PagerBtn3.Parent := MainForm.PagerInner;
    MainForm.PagerBtn3.Caption := 'Action C';
    MainForm.PagerBtn3.SetBounds(240, 2, 110, 26);

    MainForm.Pager.ChildControl := MainForm.PagerInner;
    MainForm.ReBar.AddBand(MainForm.Pager, 'Pager:', 560);

    MainForm.ScrollBox := TUiScrollLayout.Create(MainForm);
    MainForm.ScrollBox.Parent := MainForm;
    MainForm.ScrollBox.Align := alClient;
    MainForm.ScrollBox.SetPadding(16);
    MainForm.ScrollBox.Gap := 12;

    MainForm.FormLayout := TUiFormLayout.Create(MainForm.ScrollBox.Content);
    MainForm.FormLayout.Parent := MainForm.ScrollBox.Content;
    MainForm.FormLayout.LabelWidth := 170;
    MainForm.FormLayout.RowGap := 10;

    MainForm.EditHint := TEdit.Create(MainForm.FormLayout);
    MainForm.EditHint.Parent := MainForm.FormLayout;
    MainForm.EditHint.TextHint := 'Type server hostname (EM_SETCUEBANNER)...';
    MainForm.FormLayout.AddRow('Hostname (TextHint):', MainForm.EditHint, 28);

    MainForm.IpEdit := TIPAddressEdit.Create(MainForm.FormLayout);
    MainForm.IpEdit.Parent := MainForm.FormLayout;
    MainForm.IpEdit.SetAddressBytes(192, 168, 1, 100);
    MainForm.FormLayout.AddRow('IPv4 (SysIPAddress32):', MainForm.IpEdit, 28);

    MainForm.ComboEx := TComboBoxEx.Create(MainForm.FormLayout);
    MainForm.ComboEx.Parent := MainForm.FormLayout;
    MainForm.ComboEx.AddItem('Windows x86-64 Target');
    MainForm.ComboEx.AddItem('ComCtl6 Visual Styles');
    MainForm.ComboEx.AddItem('Direct2D Hardware Surface');
    MainForm.ComboEx.ItemIndex := 0;
    MainForm.FormLayout.AddRow('ComboBoxEx:', MainForm.ComboEx, 30);

    MainForm.DropMenu := TPopupMenu.Create(MainForm);
    MainForm.DropMenu.AddItem('Build Debug (-O0)', @MainForm.OnMenuAction);
    MainForm.DropMenu.AddItem('Build Tiny (-Oz)', @MainForm.OnMenuAction);

    MainForm.SplitBtn := TSplitButton.Create(MainForm.FormLayout);
    MainForm.SplitBtn.Parent := MainForm.FormLayout;
    MainForm.SplitBtn.Caption := 'Deploy Target';
    MainForm.SplitBtn.DropDownMenu := MainForm.DropMenu;
    MainForm.SplitBtn.OnClick := @MainForm.OnSplitClick;
    MainForm.SplitBtn.OnDropDown := @MainForm.OnSplitDrop;
    MainForm.FormLayout.AddRow('TSplitButton:', MainForm.SplitBtn, 32);

    MainForm.UacBtn := TButton.Create(MainForm.FormLayout);
    MainForm.UacBtn.Parent := MainForm.FormLayout;
    MainForm.UacBtn.Caption := 'Install System Service';
    MainForm.UacBtn.ElevationRequired := True;
    MainForm.FormLayout.AddRow('UAC Shield (BCM_SETSHIELD):', MainForm.UacBtn, 32);

    MainForm.FormLayout.Height := MainForm.FormLayout.RequiredHeight() + 8;

    MainForm.CmdLink := TCommandLink.Create(MainForm.ScrollBox.Content);
    MainForm.CmdLink.Parent := MainForm.ScrollBox.Content;
    MainForm.CmdLink.Height := 58;
    MainForm.CmdLink.Caption := 'Generate Offline Javadoc HTML Docs';
    MainForm.CmdLink.Note := 'Uses libinfo.exe --export-html with SVG inheritance & dependency graphs';
    MainForm.CmdLink.OnClick := @MainForm.OnCmdLinkClick;

    MainForm.PrintBtn := TButton.Create(MainForm.ScrollBox.Content);
    MainForm.PrintBtn.Parent := MainForm.ScrollBox.Content;
    MainForm.PrintBtn.Height := 32;
    MainForm.PrintBtn.Caption := 'Open TPrintDialog (Lazy comdlg32)...';
    MainForm.PrintBtn.OnClick := @MainForm.OnPrintClick;

    MainForm.PageSetupBtn := TButton.Create(MainForm.ScrollBox.Content);
    MainForm.PageSetupBtn.Parent := MainForm.ScrollBox.Content;
    MainForm.PageSetupBtn.Height := 32;
    MainForm.PageSetupBtn.Caption := 'Open TPageSetupDialog (Lazy comdlg32)...';
    MainForm.PageSetupBtn.OnClick := @MainForm.OnPageSetupClick;

    MainForm.PrintDlg := TPrintDialog.Create(MainForm);
    MainForm.PageSetupDlg := TPageSetupDialog.Create(MainForm);

    MainForm.StatusLbl := TLabel.Create(MainForm.ScrollBox.Content);
    MainForm.StatusLbl.Parent := MainForm.ScrollBox.Content;
    MainForm.StatusLbl.Height := 24;
    MainForm.StatusLbl.Caption := 'Ready. Scroll mouse wheel to scroll form vertically.';

    MainForm.ScrollBox.Realign();

    if IsTest then
    begin
      MainForm.Show();
      Application.ProcessMessages();
      if MainForm.IpEdit.GetAddressStr() <> '192.168.1.100' then
      begin
        WriteLn('[FAIL] IPAddressEdit value mismatch: ', MainForm.IpEdit.GetAddressStr());
        Halt(2);
      end;
      MainForm.Close();
    end
    else
    begin
      MainForm.Show();
      Application.Run();
    end;
  finally
    MainForm.Free();
    ReleaseUiThemeManager();
  end;
end.
