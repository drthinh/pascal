{$APPTYPE GUI}
{
  Example 28: FlatUI Wave 2 Office 2019 Direct2D Studio
  Exercises all upgraded & new controls in libflatui.a:
  - flat.controls: 64 TFlatIcon vector icons, TFlatButton, TFlatSwitch (tween), TFlatSlider, TFlatCard, TFlatBadge
  - flat.nav:      TFlatNavBar, TFlatTabBar (animated indicator)
  - flat.ribbon:   TFlatRibbon (Quick Access Toolbar + HoverHint), TFlatStatusStrip (Office 2019 Zoom Slider)
  - flat.inputs:   TFlatTextBox, TFlatCheckBox (3-state), TFlatRadioButton, TFlatComboBox,
                   TFlatSpinBox, TFlatSegmentedControl, TFlatColorSwatch
  - flat.overlays: TFlatInfoBar, TFlatPopupMenu, TFlatChipBar, TFlatAvatar
}
program FlatUiWave2Studio;

uses
  SysUtils,
  gui.win32,
  gui.classes,
  gui.graphics,
  gui.controls,
  gui.stdctrls,
  gui.forms,
  ui.theme,
  ui.layout,
  ui.animate,
  ui.widgets,
  flat.controls,
  flat.nav,
  flat.ribbon,
  flat.inputs,
  flat.overlays;

const
  CMD_REFRESH  = 101;
  CMD_PIN      = 102;
  CMD_BELL     = 103;
  CMD_SHARE    = 104;
  CMD_FILTER   = 105;
  CMD_LOCK     = 106;
  CMD_CALENDAR = 107;
  CMD_PRINT    = 108;
  CMD_UPLOAD   = 109;
  CMD_DOWNLOAD = 110;
  CMD_THEME_C  = 201;
  CMD_THEME_D  = 202;
  CMD_THEME_B  = 203;
  CMD_THEME_W  = 204;
  CMD_POP_NEW  = 301;
  CMD_POP_DUP  = 302;
  CMD_POP_TAG  = 303;
  CMD_POP_RST  = 304;

type
  TWave2StudioForm = class(TForm)
  public
    RootDock: TUiDockLayout;
    Ribbon: TFlatRibbon;
    StatusStrip: TFlatStatusStrip;
    SplitMain: TUiSplitLayout;
    NavBar: TFlatNavBar;
    ContentDock: TUiDockLayout;
    HeaderFlex: TUiFlexLayout;
    TabBar: TFlatTabBar;
    BtnMenu: TFlatButton;
    Avatar: TFlatAvatar;
    MainScroll: TUiScrollLayout;
    InfoBar: TFlatInfoBar;
    BannerSec: TUiSectionHeader;
    InputsGrid: TUiGridLayout;
    CardInputs: TFlatCard;
    FormInputs: TUiFormLayout;
    TxtTitle: TFlatTextBox;
    TxtSecret: TFlatTextBox;
    CmbTheme: TFlatComboBox;
    SpnPadding: TFlatSpinBox;
    SegMode: TFlatSegmentedControl;
    SwatchAccent: TFlatColorSwatch;
    CardOverlays: TFlatCard;
    StackOverlays: TUiStackLayout;
    ChkSync: TFlatCheckBox;
    ChkAA: TFlatCheckBox;
    RadioRow: TUiFlexLayout;
    RadStd: TFlatRadioButton;
    RadPerMon: TFlatRadioButton;
    RadHigh: TFlatRadioButton;
    SwitchAnim: TFlatSwitch;
    SliderOpacity: TFlatSlider;
    ChipBar: TFlatChipBar;
    ChipBtnRow: TUiFlexLayout;
    BtnAddChip: TFlatButton;
    BtnValidate: TFlatButton;
    BtnResetInfo: TFlatButton;
    CardIcons: TFlatCard;
    IconGrid: TUiGridLayout;
    PopupMenu: TFlatPopupMenu;

    LastCommandId: Int32;
    InfoActions: Int32;
    ChipCounter: Int32;

    procedure OnRibbonCmd(Sender: TObject; ACmdId: Int32);
    procedure OnRibbonFileClick(Sender: TObject);
    procedure OnNavBarSelect(Sender: TObject; AIndex: Int32; const ATitle: string);
    procedure OnTabBarSelect(Sender: TObject; AIndex: Int32; const ATitle: string);
    procedure OnStatusZoomChange(Sender: TObject);
    procedure OnThemeComboChange(Sender: TObject);
    procedure OnSpinChange(Sender: TObject);
    procedure OnSegSelect(Sender: TObject; AIndex: Int32; const ATitle: string);
    procedure OnSwatchChange(Sender: TObject);
    procedure OnCheckSyncChange(Sender: TObject);
    procedure OnSwitchAnimChange(Sender: TObject);
    procedure OnSliderChange(Sender: TObject);
    procedure OnChipRemove(Sender: TObject; AIndex: Int32; const ATitle: string);
    procedure OnBtnMenuClick(Sender: TObject);
    procedure OnBtnAddChipClick(Sender: TObject);
    procedure OnBtnValidateClick(Sender: TObject);
    procedure OnBtnResetInfoClick(Sender: TObject);
    procedure OnInfoAction(Sender: TObject);
    procedure OnPopupCmd(Sender: TObject; ACmdId: Int32);
    procedure OnTextSubmit(Sender: TObject);
    procedure OnThemeUpdated(Sender: TObject);
    procedure ClearStudioEvents;
  end;

procedure TWave2StudioForm.OnRibbonCmd(Sender: TObject; ACmdId: Int32);
begin
  LastCommandId := ACmdId;
  case ACmdId of
    CMD_THEME_C: UiThemeManager().ApplyPreset(utOfficeColorful);
    CMD_THEME_D: UiThemeManager().ApplyPreset(utOfficeDarkGray);
    CMD_THEME_B: UiThemeManager().ApplyPreset(utOfficeBlack);
    CMD_THEME_W: UiThemeManager().ApplyPreset(utOfficeWhite);
    CMD_REFRESH: InfoBar.ShowInfo('Workspace Refreshed', 'QAT Refresh action executed across Direct2D panes.', fvSuccess);
    CMD_PIN:     InfoBar.ShowInfo('Layout Pinned', 'Quick Access Toolbar pinned active ribbon group.', fvPrimary);
    CMD_BELL:    InfoBar.ShowInfo('Diagnostics Clear', '0 warnings emitted across 64 vector icons & 11 Wave 2 controls.', fvPrimary);
    CMD_SHARE:   StatusStrip.LeftText := 'Snapshot ready to share';
  else
    StatusStrip.LeftText := 'Executed ribbon command #' + IntToStr(ACmdId);
  end;
end;

procedure TWave2StudioForm.OnRibbonFileClick(Sender: TObject);
begin
  InfoBar.ShowInfo('Backstage Menu', 'File backstage action triggered (Use PopupMenu for contextual commands).', fvPrimary);
end;

procedure TWave2StudioForm.OnNavBarSelect(Sender: TObject; AIndex: Int32; const ATitle: string);
begin
  if (AIndex >= 0) and (AIndex < 3) then
    TabBar.SelectedIndex := AIndex;
  StatusStrip.LeftText := 'Section: ' + ATitle;
end;

procedure TWave2StudioForm.OnTabBarSelect(Sender: TObject; AIndex: Int32; const ATitle: string);
begin
  StatusStrip.LeftText := 'Active Tab: ' + ATitle;
end;

procedure TWave2StudioForm.OnStatusZoomChange(Sender: TObject);
begin
  StatusStrip.CenterText := 'Zoom: ' + IntToStr(StatusStrip.ZoomPercent) + '% | Direct2D Hardware';
end;

procedure TWave2StudioForm.OnThemeComboChange(Sender: TObject);
begin
  case CmbTheme.ItemIndex of
    0: UiThemeManager().ApplyPreset(utOfficeColorful);
    1: UiThemeManager().ApplyPreset(utOfficeDarkGray);
    2: UiThemeManager().ApplyPreset(utOfficeBlack);
    3: UiThemeManager().ApplyPreset(utOfficeWhite);
  end;
end;

procedure TWave2StudioForm.OnSpinChange(Sender: TObject);
begin
  StatusStrip.LeftText := 'Padding updated to ' + IntToStr(SpnPadding.Value) + SpnPadding.Suffix;
end;

procedure TWave2StudioForm.OnSegSelect(Sender: TObject; AIndex: Int32; const ATitle: string);
begin
  StatusStrip.LeftText := 'View Mode: ' + ATitle;
end;

procedure TWave2StudioForm.OnSwatchChange(Sender: TObject);
begin
  Avatar.AvatarColor := SwatchAccent.SelectedColor;
  StatusStrip.LeftText := 'Accent swatch applied to profile avatar';
end;

procedure TWave2StudioForm.OnCheckSyncChange(Sender: TObject);
begin
  if ChkSync.State = fcsIndeterminate then
    StatusStrip.LeftText := 'Sync State: Indeterminate (partial units)'
  else if ChkSync.Checked then
    StatusStrip.LeftText := 'Sync State: Enabled'
  else
    StatusStrip.LeftText := 'Sync State: Disabled';
end;

procedure TWave2StudioForm.OnSwitchAnimChange(Sender: TObject);
begin
  if SwitchAnim.Checked then
    StatusStrip.LeftText := 'Tween Animation: ON'
  else
    StatusStrip.LeftText := 'Tween Animation: OFF';
end;

procedure TWave2StudioForm.OnSliderChange(Sender: TObject);
begin
  StatusStrip.CenterText := 'Zoom: ' + IntToStr(StatusStrip.ZoomPercent) + '% | Opacity: ' + IntToStr(SliderOpacity.Position) + '%';
end;

procedure TWave2StudioForm.OnChipRemove(Sender: TObject; AIndex: Int32; const ATitle: string);
begin
  StatusStrip.LeftText := 'Removed tag: ' + ATitle;
end;

procedure TWave2StudioForm.OnBtnMenuClick(Sender: TObject);
var
  Pt: TPoint;
begin
  if BtnMenu.Handle = nil then Exit;
  Pt.X := 0;
  Pt.Y := BtnMenu.ScaleValue(BtnMenu.Height + 2);
  ClientToScreen(BtnMenu.Handle, @Pt);
  PopupMenu.Popup(Pt.X, Pt.Y);
end;

procedure TWave2StudioForm.OnBtnAddChipClick(Sender: TObject);
begin
  Inc(ChipCounter);
  ChipBar.AddChip('Tag-' + IntToStr(ChipCounter), fvPrimary);
end;

procedure TWave2StudioForm.OnBtnValidateClick(Sender: TObject);
begin
  if Length(TxtSecret.Text) < 4 then
  begin
    TxtSecret.ErrorText := 'Minimum 4 characters required';
    InfoBar.ShowInfo('Validation Failed', 'Enter at least 4 characters in the API Secret field.', fvWarning);
  end
  else
  begin
    TxtSecret.ErrorText := '';
    InfoBar.ShowInfo('Validation Passed', 'Project "' + TxtTitle.Text + '" verified cleanly.', fvSuccess);
  end;
end;

procedure TWave2StudioForm.OnBtnResetInfoClick(Sender: TObject);
begin
  InfoBar.ShowInfo('FlatUI Wave 2 Ready', 'Try QAT buttons, 3-state checkbox, popup menu, and zoom slider.', fvPrimary);
end;

procedure TWave2StudioForm.OnInfoAction(Sender: TObject);
begin
  Inc(InfoActions);
  StatusStrip.LeftText := 'InfoBar action invoked (' + IntToStr(InfoActions) + ')';
end;

procedure TWave2StudioForm.OnPopupCmd(Sender: TObject; ACmdId: Int32);
begin
  LastCommandId := ACmdId;
  case ACmdId of
    CMD_POP_NEW: ChipBar.AddChip('New-Tag', fvSuccess);
    CMD_POP_DUP: TxtTitle.Text := TxtTitle.Text + ' (Copy)';
    CMD_POP_TAG: SwatchAccent.SelectedColor := RGB(16, 124, 16);
    CMD_POP_RST: StatusStrip.ZoomPercent := 100;
  end;
  StatusStrip.LeftText := 'Popup command #' + IntToStr(ACmdId) + ' executed';
end;

procedure TWave2StudioForm.OnTextSubmit(Sender: TObject);
begin
  StatusStrip.LeftText := 'Submitted title: ' + TxtTitle.Text;
end;

procedure TWave2StudioForm.OnThemeUpdated(Sender: TObject);
var
  Th: TUiTheme;
begin
  Th := UiCurrentTheme();
  Self.Color := Th.Background;
  StatusStrip.RightText := 'Theme: ' + Th.Name;
  Self.Invalidate();
end;

procedure TWave2StudioForm.ClearStudioEvents;
begin
  UiThemeManager().Unsubscribe(@OnThemeUpdated);
  if Ribbon <> nil then
  begin
    Ribbon.OnCommand := nil;
    Ribbon.OnFileClick := nil;
  end;
  if NavBar <> nil then NavBar.OnSelect := nil;
  if TabBar <> nil then TabBar.OnSelect := nil;
  if StatusStrip <> nil then StatusStrip.OnZoomChange := nil;
  if TxtTitle <> nil then TxtTitle.OnSubmit := nil;
  if CmbTheme <> nil then CmbTheme.OnChange := nil;
  if SpnPadding <> nil then SpnPadding.OnChange := nil;
  if SegMode <> nil then SegMode.OnSelect := nil;
  if SwatchAccent <> nil then SwatchAccent.OnChange := nil;
  if ChkSync <> nil then ChkSync.OnChange := nil;
  if SwitchAnim <> nil then SwitchAnim.OnChange := nil;
  if SliderOpacity <> nil then SliderOpacity.OnChange := nil;
  if ChipBar <> nil then ChipBar.OnRemove := nil;
  if BtnMenu <> nil then BtnMenu.OnClick := nil;
  if BtnAddChip <> nil then BtnAddChip.OnClick := nil;
  if BtnValidate <> nil then BtnValidate.OnClick := nil;
  if BtnResetInfo <> nil then BtnResetInfo.OnClick := nil;
  if InfoBar <> nil then InfoBar.OnAction := nil;
  if PopupMenu <> nil then PopupMenu.OnCommand := nil;
end;

procedure AddIconTile(AGrid: TUiGridLayout; ACol, ARow: Int32; const AName: string; AIcon: TFlatIcon);
var
  Btn: TFlatButton;
begin
  Btn := TFlatButton.Create(AGrid);
  Btn.Parent := AGrid;
  Btn.Caption := AName;
  Btn.Icon := AIcon;
  Btn.Variant := fvGhost;
  AGrid.PlaceCell(Btn, ACol, ARow);
end;

procedure RunApp;
var
  F: TWave2StudioForm;
  TabW, TabT, G1, G2, G3: Int32;
  IsTest: Boolean;
  OldChips: Int32;
begin
  IsTest := CmdLineHasArg('--test');
  UiThemeManager().ApplyPreset(utOfficeColorful);

  F := TWave2StudioForm.Create(nil);
  try
    F.Caption := 'Example 28 — FlatUI Wave 2 Office Studio (64 Icons, Inputs & Overlays)';
    F.Width := 1180;
    F.Height := 780;
    F.Color := UiCurrentTheme().Background;
    F.Position := poScreenCenter;
    UiThemeManager().Subscribe(@F.OnThemeUpdated);

    F.RootDock := TUiDockLayout.Create(F);
    F.RootDock.Parent := F;
    F.RootDock.Align := alClient;
    F.RootDock.SetPadding(0);
    F.RootDock.Gap := 0;

    { Ribbon with Quick Access Toolbar & Expanded Icons }
    F.Ribbon := TFlatRibbon.Create(F.RootDock);
    F.Ribbon.Parent := F.RootDock;
    F.Ribbon.FileLabel := 'Studio';
    F.Ribbon.AddQuickAction(CMD_REFRESH, fiRefresh, 'Refresh Workspace');
    F.Ribbon.AddQuickAction(CMD_PIN, fiPin, 'Pin Active Ribbon');
    F.Ribbon.AddQuickAction(CMD_BELL, fiBell, 'Diagnostics');
    F.Ribbon.AddQuickAction(CMD_SHARE, fiShare, 'Share');

    TabW := F.Ribbon.AddTab('Home & Tools');
    G1 := F.Ribbon.AddGroup(TabW, 'Actions');
    F.Ribbon.AddLargeButton(TabW, G1, CMD_REFRESH, 'Refresh', fiRefresh);
    F.Ribbon.AddLargeButton(TabW, G1, CMD_PRINT, 'Print', fiPrint);
    F.Ribbon.AddSmallButton(TabW, G1, CMD_FILTER, 'Filter View', fiFilter);
    F.Ribbon.AddSmallButton(TabW, G1, CMD_LOCK, 'Security', fiLock);
    F.Ribbon.AddSmallButton(TabW, G1, CMD_CALENDAR, 'Schedule', fiCalendar);

    G2 := F.Ribbon.AddGroup(TabW, 'Transfer');
    F.Ribbon.AddSmallButton(TabW, G2, CMD_UPLOAD, 'Upload Package', fiUpload);
    F.Ribbon.AddSmallButton(TabW, G2, CMD_DOWNLOAD, 'Download SDK', fiDownload);
    F.Ribbon.AddSmallButton(TabW, G2, CMD_SHARE, 'Publish Link', fiLink);

    TabT := F.Ribbon.AddTab('Office 2019 Themes');
    G3 := F.Ribbon.AddGroup(TabT, 'Palette');
    F.Ribbon.AddLargeButton(TabT, G3, CMD_THEME_C, 'Colorful', fiTheme);
    F.Ribbon.AddSmallButton(TabT, G3, CMD_THEME_D, 'Dark Gray', fiEye);
    F.Ribbon.AddSmallButton(TabT, G3, CMD_THEME_B, 'Black', fiStar);
    F.Ribbon.AddSmallButton(TabT, G3, CMD_THEME_W, 'White', fiGlobe);

    F.Ribbon.OnCommand := @F.OnRibbonCmd;
    F.Ribbon.OnFileClick := @F.OnRibbonFileClick;
    F.RootDock.DockTop(F.Ribbon, 128);

    { StatusStrip with Office 2019 Zoom Slider }
    F.StatusStrip := TFlatStatusStrip.Create(F.RootDock);
    F.StatusStrip.Parent := F.RootDock;
    F.StatusStrip.LeftText := 'Wave 2 Studio Ready';
    F.StatusStrip.CenterText := 'Zoom: 100% | Direct2D Hardware';
    F.StatusStrip.RightText := 'Theme: Office Colorful';
    F.StatusStrip.ShowZoom := True;
    F.StatusStrip.ZoomPercent := 100;
    F.StatusStrip.OnZoomChange := @F.OnStatusZoomChange;
    F.RootDock.DockBottom(F.StatusStrip, 28);

    { Split Workspace: Left NavBar + Main Scrollable Studio }
    F.SplitMain := TUiSplitLayout.Create(F.RootDock);
    F.SplitMain.Parent := F.RootDock;
    F.SplitMain.Orientation := uoHorizontal;
    F.SplitMain.Ratio := 0.19;
    F.SplitMain.MinPane1 := 175;
    F.SplitMain.MinPane2 := 560;
    F.RootDock.DockCenter(F.SplitMain);

    F.NavBar := TFlatNavBar.Create(F.SplitMain.Pane1);
    F.NavBar.Parent := F.SplitMain.Pane1;
    F.NavBar.Align := alClient;
    F.NavBar.HeaderTitle := 'WAVE 2 SUITE';
    F.NavBar.AddItem('Inputs', fiEdit);
    F.NavBar.AddItem('Overlays', fiBell);
    F.NavBar.AddItem('Icon Matrix', fiStar);
    F.NavBar.AddItem('Team', fiUsers);
    F.NavBar.AddItem('Schedule', fiClock);
    F.NavBar.OnSelect := @F.OnNavBarSelect;

    F.ContentDock := TUiDockLayout.Create(F.SplitMain.Pane2);
    F.ContentDock.Parent := F.SplitMain.Pane2;
    F.ContentDock.Align := alClient;
    F.ContentDock.SetPadding(12);
    F.ContentDock.Gap := 10;

    { Header Bar: Animated TabBar + Popup Menu Button + Avatar }
    F.HeaderFlex := TUiFlexLayout.Create(F.ContentDock);
    F.HeaderFlex.Parent := F.ContentDock;
    F.HeaderFlex.Direction := uoHorizontal;
    F.HeaderFlex.Gap := 10;

    F.TabBar := TFlatTabBar.Create(F.HeaderFlex);
    F.TabBar.Parent := F.HeaderFlex;
    F.TabBar.AddTab('Inputs & Selection');
    F.TabBar.AddTab('Overlays & Chips');
    F.TabBar.AddTab('64 Vector Icons');
    F.TabBar.OnSelect := @F.OnTabBarSelect;

    F.BtnMenu := TFlatButton.Create(F.HeaderFlex);
    F.BtnMenu.Parent := F.HeaderFlex;
    F.BtnMenu.Caption := 'Quick Actions';
    F.BtnMenu.Icon := fiMenu;
    F.BtnMenu.Variant := fvOutline;
    F.BtnMenu.OnClick := @F.OnBtnMenuClick;

    F.Avatar := TFlatAvatar.Create(F.HeaderFlex);
    F.Avatar.Parent := F.HeaderFlex;
    F.Avatar.Initials := 'NT';
    F.Avatar.AvatarColor := UiCurrentTheme().Primary;
    F.Avatar.ShowStatusDot := True;
    F.Avatar.StatusColor := RGB(34, 197, 94);

    F.HeaderFlex.AddFlex(F.TabBar, 1.0);
    F.HeaderFlex.AddFixed(F.BtnMenu, 145);
    F.HeaderFlex.AddFixed(F.Avatar, 38);
    F.ContentDock.DockTop(F.HeaderFlex, 38);

    { Scroll Content }
    F.MainScroll := TUiScrollLayout.Create(F.ContentDock);
    F.MainScroll.Parent := F.ContentDock;
    F.MainScroll.SetPadding(2);
    F.MainScroll.Gap := 12;
    F.ContentDock.DockCenter(F.MainScroll);

    F.InfoBar := TFlatInfoBar.Create(F.MainScroll.Content);
    F.InfoBar.Parent := F.MainScroll.Content;
    F.InfoBar.Height := 48;
    F.InfoBar.ShowInfo('FlatUI Wave 2 Loaded', 'Direct2D inputs, overlays, QAT ribbon, zoom slider, and tweened controls active.', fvPrimary);
    F.InfoBar.ActionCaption := 'Acknowledge';
    F.InfoBar.Closable := True;
    F.InfoBar.OnAction := @F.OnInfoAction;

    F.BannerSec := TUiSectionHeader.Create(F.MainScroll.Content);
    F.BannerSec.Parent := F.MainScroll.Content;
    F.BannerSec.Height := 34;
    F.BannerSec.Title := 'Interactive Wave 2 Controls';
    F.BannerSec.Subtitle := 'Responsive TUiGridLayout + TUiFormLayout + TUiStackLayout';

    F.InputsGrid := TUiGridLayout.Create(F.MainScroll.Content);
    F.InputsGrid.Parent := F.MainScroll.Content;
    F.InputsGrid.Height := 315;
    F.InputsGrid.Columns := 2;
    F.InputsGrid.SetColumnSpecs([1.05, 1.0]);
    F.InputsGrid.GapX := 12;
    F.InputsGrid.Padding := 0;

    { Left Card: flat.inputs }
    F.CardInputs := TFlatCard.Create(F.InputsGrid);
    F.CardInputs.Parent := F.InputsGrid;
    F.CardInputs.Title := 'Direct2D Inputs (flat.inputs)';
    F.CardInputs.Subtitle := 'TextBox, ComboBox, SpinBox, Segmented, ColorSwatch';

    F.FormInputs := TUiFormLayout.Create(F.CardInputs);
    F.FormInputs.Parent := F.CardInputs;
    F.FormInputs.SetBounds(12, 54, 420, 248);
    F.FormInputs.Anchors := [akLeft, akTop, akRight, akBottom];
    F.FormInputs.LabelWidth := 112;
    F.FormInputs.RowGap := 8;

    F.TxtTitle := TFlatTextBox.Create(F.FormInputs);
    F.TxtTitle.Parent := F.FormInputs;
    F.TxtTitle.Text := 'Pascal Studio v2';
    F.TxtTitle.Placeholder := 'Project title...';
    F.TxtTitle.Icon := fiEdit;
    F.TxtTitle.ShowClearButton := True;
    F.TxtTitle.OnSubmit := @F.OnTextSubmit;
    F.FormInputs.AddRow('Project:', F.TxtTitle, 32);

    F.TxtSecret := TFlatTextBox.Create(F.FormInputs);
    F.TxtSecret.Parent := F.FormInputs;
    F.TxtSecret.Text := 'sdk-2026';
    F.TxtSecret.Placeholder := 'Enter secret key...';
    F.TxtSecret.PasswordChar := '*';
    F.TxtSecret.Icon := fiLock;
    F.FormInputs.AddRow('API Secret:', F.TxtSecret, 32);

    F.CmbTheme := TFlatComboBox.Create(F.FormInputs);
    F.CmbTheme.Parent := F.FormInputs;
    F.CmbTheme.AddItem('Office Colorful');
    F.CmbTheme.AddItem('Office Dark Gray');
    F.CmbTheme.AddItem('Office Black');
    F.CmbTheme.AddItem('Office White');
    F.CmbTheme.ItemIndex := 0;
    F.CmbTheme.OnChange := @F.OnThemeComboChange;
    F.FormInputs.AddRow('Theme Preset:', F.CmbTheme, 32);

    F.SpnPadding := TFlatSpinBox.Create(F.FormInputs);
    F.SpnPadding.Parent := F.FormInputs;
    F.SpnPadding.MinValue := 8;
    F.SpnPadding.MaxValue := 120;
    F.SpnPadding.Step := 4;
    F.SpnPadding.Value := 24;
    F.SpnPadding.Suffix := ' px';
    F.SpnPadding.OnChange := @F.OnSpinChange;
    F.FormInputs.AddRow('Grid Gap:', F.SpnPadding, 30);

    F.SegMode := TFlatSegmentedControl.Create(F.FormInputs);
    F.SegMode.Parent := F.FormInputs;
    F.SegMode.AddSegment('Design', fiLayout);
    F.SegMode.AddSegment('Code', fiEdit);
    F.SegMode.AddSegment('Preview', fiEye);
    F.SegMode.OnSelect := @F.OnSegSelect;
    F.FormInputs.AddRow('Mode:', F.SegMode, 32);

    F.SwatchAccent := TFlatColorSwatch.Create(F.FormInputs);
    F.SwatchAccent.Parent := F.FormInputs;
    F.SwatchAccent.OnChange := @F.OnSwatchChange;
    F.FormInputs.AddRow('Accent Color:', F.SwatchAccent, 28);

    { Right Card: Check/Radio/Switch/Slider/Chips }
    F.CardOverlays := TFlatCard.Create(F.InputsGrid);
    F.CardOverlays.Parent := F.InputsGrid;
    F.CardOverlays.Title := 'Toggles, Overlays & Tags (flat.overlays)';
    F.CardOverlays.Subtitle := '3-state CheckBox, Radios, Switch, Slider, ChipBar';

    F.StackOverlays := TUiStackLayout.Create(F.CardOverlays);
    F.StackOverlays.Parent := F.CardOverlays;
    F.StackOverlays.SetBounds(12, 54, 410, 248);
    F.StackOverlays.Anchors := [akLeft, akTop, akRight, akBottom];
    F.StackOverlays.Orientation := uoVertical;
    F.StackOverlays.Gap := 8;

    F.ChkSync := TFlatCheckBox.Create(F.StackOverlays);
    F.ChkSync.Parent := F.StackOverlays;
    F.ChkSync.Height := 26;
    F.ChkSync.ThreeState := True;
    F.ChkSync.State := fcsChecked;
    F.ChkSync.Caption := 'Auto-sync Direct2D layout tokens (3-state)';
    F.ChkSync.OnChange := @F.OnCheckSyncChange;

    F.ChkAA := TFlatCheckBox.Create(F.StackOverlays);
    F.ChkAA.Parent := F.StackOverlays;
    F.ChkAA.Height := 26;
    F.ChkAA.Checked := True;
    F.ChkAA.Caption := 'ClearType & Per-Monitor V2 Scaling';

    F.RadioRow := TUiFlexLayout.Create(F.StackOverlays);
    F.RadioRow.Parent := F.StackOverlays;
    F.RadioRow.Height := 28;
    F.RadioRow.Direction := uoHorizontal;
    F.RadioRow.Gap := 6;
    F.RadStd := TFlatRadioButton.Create(F.RadioRow);
    F.RadStd.Parent := F.RadioRow;
    F.RadStd.GroupIndex := 1;
    F.RadStd.Caption := 'Standard';
    F.RadPerMon := TFlatRadioButton.Create(F.RadioRow);
    F.RadPerMon.Parent := F.RadioRow;
    F.RadPerMon.GroupIndex := 1;
    F.RadPerMon.Checked := True;
    F.RadPerMon.Caption := 'HiDPI V2';
    F.RadHigh := TFlatRadioButton.Create(F.RadioRow);
    F.RadHigh.Parent := F.RadioRow;
    F.RadHigh.GroupIndex := 1;
    F.RadHigh.Caption := 'High Contrast';
    F.RadioRow.AddFlex(F.RadStd, 1.0);
    F.RadioRow.AddFlex(F.RadPerMon, 1.0);
    F.RadioRow.AddFlex(F.RadHigh, 1.1);

    F.SwitchAnim := TFlatSwitch.Create(F.StackOverlays);
    F.SwitchAnim.Parent := F.StackOverlays;
    F.SwitchAnim.Height := 28;
    F.SwitchAnim.Checked := True;
    F.SwitchAnim.Caption := 'Smooth Cubic Tween Animations';
    F.SwitchAnim.OnChange := @F.OnSwitchAnimChange;

    F.SliderOpacity := TFlatSlider.Create(F.StackOverlays);
    F.SliderOpacity.Parent := F.StackOverlays;
    F.SliderOpacity.Height := 28;
    F.SliderOpacity.Position := 85;
    F.SliderOpacity.OnChange := @F.OnSliderChange;

    F.ChipBar := TFlatChipBar.Create(F.StackOverlays);
    F.ChipBar.Parent := F.StackOverlays;
    F.ChipBar.Height := 34;
    F.ChipBar.AddChip('Direct2D', fvPrimary);
    F.ChipBar.AddChip('Office 2019', fvSuccess);
    F.ChipBar.AddChip('Win64 Native', fvWarning);
    F.ChipBar.OnRemove := @F.OnChipRemove;

    F.ChipBtnRow := TUiFlexLayout.Create(F.StackOverlays);
    F.ChipBtnRow.Parent := F.StackOverlays;
    F.ChipBtnRow.Height := 32;
    F.ChipBtnRow.Direction := uoHorizontal;
    F.ChipBtnRow.Gap := 8;
    F.BtnAddChip := TFlatButton.Create(F.ChipBtnRow);
    F.BtnAddChip.Parent := F.ChipBtnRow;
    F.BtnAddChip.Caption := 'Add Tag';
    F.BtnAddChip.Icon := fiTag;
    F.BtnAddChip.Variant := fvPrimary;
    F.BtnAddChip.OnClick := @F.OnBtnAddChipClick;
    F.BtnValidate := TFlatButton.Create(F.ChipBtnRow);
    F.BtnValidate.Parent := F.ChipBtnRow;
    F.BtnValidate.Caption := 'Validate';
    F.BtnValidate.Icon := fiCheck;
    F.BtnValidate.Variant := fvSuccess;
    F.BtnValidate.OnClick := @F.OnBtnValidateClick;
    F.BtnResetInfo := TFlatButton.Create(F.ChipBtnRow);
    F.BtnResetInfo.Parent := F.ChipBtnRow;
    F.BtnResetInfo.Caption := 'Banner';
    F.BtnResetInfo.Icon := fiInfo;
    F.BtnResetInfo.Variant := fvOutline;
    F.BtnResetInfo.OnClick := @F.OnBtnResetInfoClick;
    F.ChipBtnRow.AddFlex(F.BtnAddChip, 1.0);
    F.ChipBtnRow.AddFlex(F.BtnValidate, 1.0);
    F.ChipBtnRow.AddFlex(F.BtnResetInfo, 1.0);

    F.InputsGrid.PlaceCell(F.CardInputs, 0, 0);
    F.InputsGrid.PlaceCell(F.CardOverlays, 1, 0);

    { New Vector Icons Gallery Card }
    F.CardIcons := TFlatCard.Create(F.MainScroll.Content);
    F.CardIcons.Parent := F.MainScroll.Content;
    F.CardIcons.Height := 168;
    F.CardIcons.Title := 'Wave 2 Vector Icon Expansion (64 Total Icons)';
    F.CardIcons.Subtitle := 'Sample of newly added crisp geometric Direct2D icons';

    F.IconGrid := TUiGridLayout.Create(F.CardIcons);
    F.IconGrid.Parent := F.CardIcons;
    F.IconGrid.SetBounds(12, 54, 830, 102);
    F.IconGrid.Anchors := [akLeft, akTop, akRight, akBottom];
    F.IconGrid.Columns := 6;
    F.IconGrid.GapX := 8;
    F.IconGrid.GapY := 8;
    F.IconGrid.Padding := 0;

    AddIconTile(F.IconGrid, 0, 0, 'Users', fiUsers);
    AddIconTile(F.IconGrid, 1, 0, 'Calendar', fiCalendar);
    AddIconTile(F.IconGrid, 2, 0, 'Clock', fiClock);
    AddIconTile(F.IconGrid, 3, 0, 'Bell', fiBell);
    AddIconTile(F.IconGrid, 4, 0, 'Print', fiPrint);
    AddIconTile(F.IconGrid, 5, 0, 'Mail', fiMail);
    AddIconTile(F.IconGrid, 0, 1, 'Upload', fiUpload);
    AddIconTile(F.IconGrid, 1, 1, 'Download', fiDownload);
    AddIconTile(F.IconGrid, 2, 1, 'ZoomIn', fiZoomIn);
    AddIconTile(F.IconGrid, 3, 1, 'ZoomOut', fiZoomOut);
    AddIconTile(F.IconGrid, 4, 1, 'Unlock', fiUnlock);
    AddIconTile(F.IconGrid, 5, 1, 'Trash', fiTrash);

    { Popup Menu }
    F.PopupMenu := TFlatPopupMenu.Create(F);
    F.PopupMenu.AddItem(CMD_POP_NEW, 'Add Workspace Tag', fiTag, 'Ctrl+T');
    F.PopupMenu.AddItem(CMD_POP_DUP, 'Duplicate Project Title', fiEdit, 'Ctrl+D');
    F.PopupMenu.AddSeparator();
    F.PopupMenu.AddItem(CMD_POP_TAG, 'Apply Green Avatar', fiUser, '');
    F.PopupMenu.AddItem(CMD_POP_RST, 'Reset Zoom 100%', fiZoomIn, 'Ctrl+0');
    F.PopupMenu.OnCommand := @F.OnPopupCmd;

    F.RootDock.Realign();

    if IsTest then
    begin
      F.Show();
      Application.ProcessMessages();

      { Verify QAT + Ribbon + Zoom Strip }
      if F.Ribbon.QuickActionCount() <> 4 then Halt(10);
      F.StatusStrip.ZoomPercent := 160;
      if F.StatusStrip.ZoomPercent <> 160 then Halt(11);

      { Verify TabBar & NavBar }
      F.TabBar.SelectedIndex := 1;
      Application.ProcessMessages();

      { Verify Inputs }
      F.TxtSecret.Text := 'ab';
      F.OnBtnValidateClick(nil);
      if F.TxtSecret.ErrorText = '' then Halt(12);
      F.TxtSecret.Text := 'valid-token-99';
      F.OnBtnValidateClick(nil);
      if F.TxtSecret.ErrorText <> '' then Halt(13);

      F.CmbTheme.DropDown();
      if not F.CmbTheme.IsDroppedDown then Halt(14);
      F.CmbTheme.ItemIndex := 1;
      F.CmbTheme.CloseDropDown();
      if F.CmbTheme.ItemIndex <> 1 then Halt(15);

      F.SpnPadding.Value := 48;
      F.SegMode.SelectedIndex := 2;
      if F.SwatchAccent.ColorCount() <= 0 then Halt(16);
      F.SwatchAccent.SelectedColor := F.SwatchAccent.GetColorAt(0);

      { Verify 3-State Checkbox + Radio + Switch + Slider }
      F.ChkSync.Toggle();
      F.ChkSync.Toggle();
      if F.ChkSync.State <> fcsUnchecked then Halt(17);
      F.SwitchAnim.Toggle();
      F.SliderOpacity.Position := 50;

      { Verify Overlays: InfoBar, PopupMenu, ChipBar }
      OldChips := F.ChipBar.ChipCount();
      F.PopupMenu.TriggerCommand(CMD_POP_NEW);
      if F.ChipBar.ChipCount() <> OldChips + 1 then Halt(18);
      F.ChipBar.RemoveChip(0);
      if F.ChipBar.ChipCount() <> OldChips then Halt(19);

      { Theme cycling sanity }
      UiThemeManager().ApplyPreset(utOfficeBlack);
      Application.ProcessMessages();
      UiThemeManager().ApplyPreset(utOfficeColorful);
      Application.ProcessMessages();

      { Resize & anti-clipping verification }
      F.Width := 680; F.Height := 500;
      Application.ProcessMessages();
      if (F.FormInputs.Left + F.FormInputs.Width > F.CardInputs.ClientWidth) or
         (F.FormInputs.Top + F.FormInputs.Height > F.CardInputs.ClientHeight) then Halt(20);
      if F.MainScroll.Content.Width > F.MainScroll.ClientWidth then Halt(21);
      if F.TxtTitle.EditControl.Left + F.TxtTitle.EditControl.Width > F.TxtTitle.ClientWidth then Halt(22);

      F.Width := 1320; F.Height := 840;
      Application.ProcessMessages();
      if (F.FormInputs.Left + F.FormInputs.Width > F.CardInputs.ClientWidth) or
         (F.FormInputs.Top + F.FormInputs.Height > F.CardInputs.ClientHeight) then Halt(23);
      if F.MainScroll.Content.Width > F.MainScroll.ClientWidth then Halt(24);

      F.Width := 1180; F.Height := 780;
      Application.ProcessMessages();

      F.Hide();
      F.ClearStudioEvents();
      WriteLn('FLATUI_WAVE2_STUDIO_OK qat=', F.Ribbon.QuickActionCount(), ' zoom=', F.StatusStrip.ZoomPercent, ' chips=', F.ChipBar.ChipCount());
    end
    else
    begin
      F.Show();
      Application.MainForm := F;
      Application.Run();
      F.ClearStudioEvents();
    end;
  finally
    F.ClearStudioEvents();
    F.Free();
    ReleaseUiThemeManager();
  end;
end;

begin
  Application.Initialize();
  Application.Title := 'FlatUI Wave 2 Studio';
  RunApp();
end.
