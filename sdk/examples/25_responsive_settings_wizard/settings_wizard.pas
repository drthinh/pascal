{$APPTYPE GUI}
{
  Example 25: Responsive Preferences & Settings Wizard (libgui.a + libcoreui.a)
  Uses: TCollapsiblePanel, TCardPanel, TUiScrollLayout, TUiFormLayout, TUiWrapLayout,
        TUiSectionHeader, TUiDivider, TFrame, THotKey, TIPAddressEdit, TLinkLabel,
        TColorBox, TCheckListBox, TMemIniFile, and 8-theme switching.
}
program ResponsiveSettingsWizardApp;

uses
  SysUtils,
  gui.win32,
  gui.classes,
  gui.graphics,
  gui.controls,
  gui.stdctrls,
  gui.extctrls,
  gui.comctrls,
  gui.forms,
  gui.inifiles,
  ui.theme,
  ui.layout,
  ui.widgets;

type
  TPreviewBannerFrame = class (TFrame)
  public
    LblTitle: TLabel;
    LblHint: TLabel;
    constructor Create(AOwner: TComponent); override;
  end;

  TSettingsForm = class (TForm)
  public
    RootDock: TUiDockLayout;
    SplitMain: TUiSplitLayout;
    LeftStack: TUiStackLayout;
    SecNav: TCollapsiblePanel;
    BtnPageGen, BtnPageNet, BtnPageKeys: TButton;
    Cards: TCardPanel;

    ScrollGen: TUiScrollLayout;
    HdrGen: TUiSectionHeader;
    FormGen: TUiFormLayout;
    EdProfile: TEdit;
    CboTheme: TComboBox;
    ColorAccent: TColorBox;
    DivFlags: TUiDivider;
    FlagsList: TCheckListBox;
    BannerFrame: TPreviewBannerFrame;

    PanelNet: TPanel;
    HdrNet: TUiSectionHeader;
    FormNet: TUiFormLayout;
    IpProxy: TIPAddressEdit;
    LinkDocs: TLinkLabel;

    PanelKeys: TPanel;
    HdrKeys: TUiSectionHeader;
    FormKeys: TUiFormLayout;
    HotRun: THotKey;
    WrapTags: TUiWrapLayout;

    BottomFlex: TUiFlexLayout;
    BtnSaveIni: TButton;
    LblSaved: TLabel;
    IniState: TMemIniFile;

    procedure BuildUi;
    procedure ClearEvents;
    procedure SaveToMemIni;
    procedure HandleNavClick(Sender: TObject);
    procedure HandleThemeChange(Sender: TObject);
    procedure HandleSaveClick(Sender: TObject);
  end;

constructor TPreviewBannerFrame.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  Height := 58;
  Color := RGB(236, 244, 255);
  LblTitle := TLabel.Create(Self); LblTitle.Parent := Self; LblTitle.SetBounds(10, 6, 360, 20);
  LblTitle.Caption := 'TFrame Live Summary Banner';
  LblHint := TLabel.Create(Self); LblHint.Parent := Self; LblHint.SetBounds(10, 28, 420, 20);
  LblHint.Caption := 'Settings persisted via TMemIniFile';
end;

procedure TSettingsForm.BuildUi;
var
  CardGen, CardNet, CardKeys: TPanel;
  TagBtn: TButton;
  I: Int32;
begin
  Width := 940;
  Height := 620;
  Position := poScreenCenter;
  Caption := 'Responsive Settings Wizard — TCardPanel + TCollapsiblePanel + TUiFormLayout';

  IniState := TMemIniFile.Create('');

  RootDock := TUiDockLayout.Create(Self);
  RootDock.Parent := Self;
  RootDock.Align := alClient;
  RootDock.SetPadding(10);
  RootDock.Gap := 10;

  BottomFlex := TUiFlexLayout.Create(Self);
  BottomFlex.Parent := RootDock;
  BottomFlex.Height := 34;
  BottomFlex.Gap := 10;

  LblSaved := TLabel.Create(Self); LblSaved.Parent := BottomFlex; LblSaved.Caption := 'Ready';
  BottomFlex.AddFlex(LblSaved, 1.0);
  BtnSaveIni := TButton.Create(Self); BtnSaveIni.Parent := BottomFlex; BtnSaveIni.Caption := 'Save Ini Settings';
  BtnSaveIni.OnClick := @Self.HandleSaveClick;
  BottomFlex.AddFixed(BtnSaveIni, 140);
  RootDock.DockBottom(BottomFlex);

  SplitMain := TUiSplitLayout.Create(Self);
  SplitMain.Parent := RootDock;
  SplitMain.Orientation := uoHorizontal;
  SplitMain.Ratio := 0.25;
  SplitMain.MinPane1 := 190;

  LeftStack := TUiStackLayout.Create(Self);
  LeftStack.Parent := SplitMain.Pane1;
  LeftStack.Align := alClient;
  LeftStack.Orientation := uoVertical;
  LeftStack.SetPadding(6);
  LeftStack.Gap := 8;

  SecNav := TCollapsiblePanel.Create(Self);
  SecNav.Parent := LeftStack;
  SecNav.Caption := 'Preferences Categories';
  SecNav.ExpandedHeight := 160;

  BtnPageGen := TButton.Create(Self); BtnPageGen.Parent := SecNav.Body; BtnPageGen.SetBounds(8, 8, 175, 30);
  BtnPageGen.Caption := '1. General & Theme'; BtnPageGen.OnClick := @Self.HandleNavClick;
  BtnPageNet := TButton.Create(Self); BtnPageNet.Parent := SecNav.Body; BtnPageNet.SetBounds(8, 44, 175, 30);
  BtnPageNet.Caption := '2. Network & IP'; BtnPageNet.OnClick := @Self.HandleNavClick;
  BtnPageKeys := TButton.Create(Self); BtnPageKeys.Parent := SecNav.Body; BtnPageKeys.SetBounds(8, 80, 175, 30);
  BtnPageKeys.Caption := '3. HotKeys & Tags'; BtnPageKeys.OnClick := @Self.HandleNavClick;

  Cards := TCardPanel.Create(Self);
  Cards.Parent := SplitMain.Pane2;
  Cards.Align := alClient;

  { Card 0: General }
  CardGen := Cards.AddCard('General');
  ScrollGen := TUiScrollLayout.Create(Self);
  ScrollGen.Parent := CardGen;
  ScrollGen.Align := alClient;
  ScrollGen.SetPadding(12);
  ScrollGen.Gap := 10;

  HdrGen := TUiSectionHeader.Create(Self); HdrGen.Parent := ScrollGen.Content; HdrGen.Height := 44;
  HdrGen.Title := 'General Preferences'; HdrGen.Subtitle := 'TUiFormLayout + TColorBox + TCheckListBox + TFrame';

  FormGen := TUiFormLayout.Create(Self); FormGen.Parent := ScrollGen.Content; FormGen.LabelWidth := 130;
  EdProfile := TEdit.Create(Self); EdProfile.Parent := FormGen; EdProfile.Text := 'Default Developer';
  CboTheme := TComboBox.Create(Self); CboTheme.Parent := FormGen;
  CboTheme.Items.Add('Office Colorful'); CboTheme.Items.Add('Office Dark Gray');
  CboTheme.Items.Add('Nord'); CboTheme.Items.Add('Light');
  CboTheme.ItemIndex := 0;
  CboTheme.OnChange := @Self.HandleThemeChange;
  ColorAccent := TColorBox.Create(Self); ColorAccent.Parent := FormGen; ColorAccent.Selected := RGB(0, 120, 212);
  FormGen.AddRow('Profile Name:', EdProfile, 26);
  FormGen.AddRow('Color Theme:', CboTheme, 26);
  FormGen.AddRow('Accent Color:', ColorAccent, 26);
  FormGen.Height := FormGen.RequiredHeight() + 6;

  DivFlags := TUiDivider.Create(Self); DivFlags.Parent := ScrollGen.Content; DivFlags.Height := 20;
  DivFlags.LabelText := 'FEATURE TOGGLES';

  FlagsList := TCheckListBox.Create(Self); FlagsList.Parent := ScrollGen.Content; FlagsList.Height := 90;
  FlagsList.AddItem('Enable Direct2D hardware acceleration', True);
  FlagsList.AddItem('Auto-save before build', True);
  FlagsList.AddItem('Check SDK updates silently', False);

  BannerFrame := TPreviewBannerFrame.Create(Self);
  BannerFrame.Parent := ScrollGen.Content;

  { Card 1: Network }
  CardNet := Cards.AddCard('Network');
  HdrNet := TUiSectionHeader.Create(Self); HdrNet.Parent := CardNet; HdrNet.Align := alTop; HdrNet.Height := 48;
  HdrNet.Title := 'Network Configuration'; HdrNet.Subtitle := 'TIPAddressEdit & TLinkLabel inside TUiFormLayout';
  FormNet := TUiFormLayout.Create(Self); FormNet.Parent := CardNet; FormNet.Align := alClient; FormNet.SetPadding(14);
  IpProxy := TIPAddressEdit.Create(Self); IpProxy.Parent := FormNet; IpProxy.SetAddressBytes(192, 168, 1, 1);
  LinkDocs := TLinkLabel.Create(Self); LinkDocs.Parent := FormNet; LinkDocs.Caption := '<a href="https://local">Open SDK Docs</a>';
  FormNet.AddRow('Gateway IP:', IpProxy, 26);
  FormNet.AddRow('Reference:', LinkDocs, 26);

  { Card 2: HotKeys }
  CardKeys := Cards.AddCard('HotKeys');
  HdrKeys := TUiSectionHeader.Create(Self); HdrKeys.Parent := CardKeys; HdrKeys.Align := alTop; HdrKeys.Height := 48;
  HdrKeys.Title := 'HotKey & Quick Presets'; HdrKeys.Subtitle := 'THotKey + TUiWrapLayout chips';
  FormKeys := TUiFormLayout.Create(Self); FormKeys.Parent := CardKeys; FormKeys.Align := alTop; FormKeys.Height := 70; FormKeys.SetPadding(14);
  HotRun := THotKey.Create(Self); HotRun.Parent := FormKeys;
  FormKeys.AddRow('Build Shortcut:', HotRun, 26);
  WrapTags := TUiWrapLayout.Create(Self); WrapTags.Parent := CardKeys; WrapTags.Align := alClient; WrapTags.SetPadding(14);
  for I := 0 to 5 do
  begin
    TagBtn := TButton.Create(Self);
    TagBtn.Parent := WrapTags;
    TagBtn.Width := 115;
    TagBtn.Height := 28;
    TagBtn.Caption := 'Preset #' + IntToStr(I + 1);
  end;

  Cards.ActiveCardIndex := 0;
  RootDock.DockCenter(SplitMain);
  Realign();
end;

procedure TSettingsForm.ClearEvents;
begin
  BtnPageGen.OnClick := nil;
  BtnPageNet.OnClick := nil;
  BtnPageKeys.OnClick := nil;
  CboTheme.OnChange := nil;
  BtnSaveIni.OnClick := nil;
end;

procedure TSettingsForm.SaveToMemIni;
begin
  IniState.WriteString('General', 'Profile', EdProfile.Text);
  IniState.WriteInteger('General', 'ThemeIdx', CboTheme.ItemIndex);
  IniState.WriteInteger('General', 'Accent', ColorAccent.Selected);
  IniState.WriteString('Network', 'Gateway', IpProxy.GetAddressStr());
  IniState.UpdateFile();
  LblSaved.Caption := 'Saved profile "' + IniState.ReadString('General', 'Profile', '') +
    '" | IP ' + IniState.ReadString('Network', 'Gateway', '');
  BannerFrame.LblHint.Caption := LblSaved.Caption;
end;

procedure TSettingsForm.HandleNavClick(Sender: TObject);
begin
  if Sender = BtnPageGen then Cards.ActiveCardIndex := 0
  else if Sender = BtnPageNet then Cards.ActiveCardIndex := 1
  else if Sender = BtnPageKeys then Cards.ActiveCardIndex := 2;
end;

procedure TSettingsForm.HandleThemeChange(Sender: TObject);
begin
  case CboTheme.ItemIndex of
    0: UiThemeManager().ApplyPreset(utOfficeColorful);
    1: UiThemeManager().ApplyPreset(utOfficeDarkGray);
    2: UiThemeManager().ApplyPreset(utNord);
    3: UiThemeManager().ApplyPreset(utLight);
  end;
  Color := UiCurrentTheme().Background;
end;

procedure TSettingsForm.HandleSaveClick(Sender: TObject);
begin
  SaveToMemIni();
end;

procedure RunApp;
var
  F: TSettingsForm;
  IsTest: Boolean;
begin
  IsTest := CmdLineHasArg('--test');
  UiThemeManager().ApplyPreset(utOfficeColorful);
  F := TSettingsForm.Create(nil);
  try
    F.BuildUi();
    if IsTest then
    begin
      F.Show();
      Application.ProcessMessages();
      F.Cards.ActiveCardIndex := 1;
      Application.ProcessMessages();
      F.Cards.ActiveCardIndex := 2;
      Application.ProcessMessages();
      F.Cards.ActiveCardIndex := 0;
      F.SaveToMemIni();
      if (F.Cards.CardCount() <> 3) or
        (F.IniState.ReadString('Network', 'Gateway', '') <> '192.168.1.1') then
      begin
        WriteLn('FAIL: settings_wizard self-test');
        Halt(1);
      end;
      F.Hide();
      F.ClearEvents();
      WriteLn('SETTINGS_WIZARD_OK cards=', F.Cards.CardCount(), ' ip=', F.IpProxy.GetAddressStr());
    end
    else
    begin
      Application.MainForm := F;
      Application.Run();
      F.ClearEvents();
    end;
  finally
    if F.IniState <> nil then F.IniState.Free();
    F.Free();
    ReleaseUiThemeManager();
  end;
end;

begin
  Application.Initialize();
  Application.Title := 'Responsive Settings Wizard';
  RunApp();
end.
