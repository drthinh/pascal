{
  Main IDE Shell Form for Pascal Win64 IDE (v1.1)
  - Bilingual Vietnamese / English (ide.i18n) & Persistent Settings (ide.settings)
  - Light Theme default + Dark / Classic Blue / Solarized + Multi-lexer Scintilla/Lexilla
  - Vector-icon TIdeToolBar with automatic '>>' overflow menu
  - New Project Wizard, Open Project (project.ini), Open Folder, Recent Projects
  - Non-blocking pbuild/pascal builds & non-blocking pdr-dap Visual Debugger
  - .frm Visual Preview & frm2pas generator
}
unit ide.mainform;

interface

uses
  SysUtils,
  gui.win32,
  gui.classes,
  gui.graphics,
  gui.controls,
  gui.stdctrls,
  gui.extctrls,
  gui.buttons,
  gui.menus,
  gui.comctrls,
  gui.dialogs,
  gui.grids,
  gui.forms,
  gui.shell,
  ui.theme,
  flat.base,
  flat.controls,
  ide.proc,
  ide.i18n,
  ide.icons,
  ide.settings,
  ide.scintilla,
  ide.toolbar,
  ide.sdk,
  ide.dap,
  ide.projopts,
  ide.dialogs,
  ide.structure,
  ide.docviewer,
  ide.commands,
  ide.cmdpalette,
  ide.git,
  ide.gitpanel,
  ide.terminal,
  ide.keybindings,
  ide.plugin,
  ide.frmdesigner;

type
  TEditorTab = record
    FilePath: string;
    Title: string;
    IsDirty: Boolean;
    IsFrm: Boolean;
    LexerName: string;
    Editor: TScintilla;
    Diags: TDiagList;
  end;

  TMainIdeForm = class (TForm)
  private
    FSdk: TSdkPaths;
    FSettings: TIdeSettings;
    FSettingsPath: string;
    FProject: TProjectInfo;
    FTabs: array of TEditorTab;
    FTreeNodes: array of Pointer;
    FTreePaths: array of string;
    FProblemFiles: array of string;
    FProblemLines: array of Int32;
    FProblemCols: array of Int32;
    FSearchFiles: array of string;
    FSearchLines: array of Int32;
    FApiSymbols: array of string;
    FApiLibs: array of string;
    FApiUnits: array of string;
    FApiSigs: array of string;
    FApiHtmlFiles: array of string;
    FDocHistory: array of string;
    FCurrentDocPath: string;
    FCurrentDocHtml: string;
    FCurrentDocFocus: string;
    FStructNodes: array of Pointer;
    FStructLines: array of Int32;
    FBpFiles: array of string;
    FBpLines: array of Int32;
    FBpCondMapFile: array of string;
    FBpCondMapLine: array of Int32;
    FBpCondMapCond: array of string;
    FBpCondTmp: string;
    FExceptionBpFilters: TStringArray;

    FDap: TDapClient;
    FDebugExePath: string;

    { Phase 5: Plugin API }
    FPlugins: TPluginRegistry;

    { Phase 5: .frm Designer }
    FDesigner: TFrmDesigner;
    FDesignerHost: TPanel;
    FLastExecFile: string;
    FLastExecLine: Int32;
    FCurrentDebugFrameId: Int32;
    FCurrentDebugLoc: string;
    FLastFindText: string;
    FTabSeq: Int32;

    { UI Chrome }
    FMainMenu: TMainMenu;
    FTopPanel: TPanel;
    FTopRightPanel: TPanel;
    FToolBar: TIdeToolBar;
    FTreeImages: TImageList;
    FLayoutCombo: TComboBox;
    FModeCombo: TComboBox;
    FStatusBadge: TFlatBadge;
    FQuickFindEdit: TEdit;
    FBtnQuickFind: TFlatButton;
    FBuildProgress: TFlatProgressBar;
    FStatusBar: TStatusBar;
    FToolTip: TToolTip;
    FTooltipsAttached: Boolean;

    { Left Dock (Project Manager + File Structure) }
    FLeftPanel: TPanel;
    FLeftSplitter: TSplitter;
    FProjectPanel: TPanel;
    FProjectHdr: TIdeDockHeader;
    FProjectTree: TTreeView;
    FLeftInnerSplit: TSplitter;
    FStructurePanel: TPanel;
    FStructureHdr: TIdeDockHeader;
    FStructureTree: TTreeView;

    { Right Dock (Live SDK API & Docs Browser) }
    FRightPanel: TPanel;
    FRightSplitter: TSplitter;
    FApiHdr: TIdeDockHeader;
    FApiTopPanel: TPanel;
    FApiQueryRow: TPanel;
    FApiQueryEdit: TEdit;
    FApiSearchBar: TIdeToolBar;
    FApiActionRow: TPanel;
    FApiToolBar: TIdeToolBar;
    FLblApiCount: TLabel;
    FApiLv: TListView;
    FApiSplit: TSplitter;
    FApiDetailTabs: TPageControl;
    FApiDetailSci: TScintilla;
    FApiHtmlViewer: TRichEdit;

    { Center Dock (Code Editor Tabs) }
    FCenterPanel: TPanel;

    { Bottom Dock (Messages / Errors & Lint / Find / Call Stack & Locals / Breakpoints) }
    FBottomPanel: TPanel;
    FBottomSplitter: TSplitter;
    FBottomHdr: TIdeDockHeader;
    FBottomTabs: TPageControl;
    FOutputMemo: TMemo;
    FProblemsTopPanel: TPanel;
    FBtnExplain: TFlatButton;
    FProblemsLv: TListView;
    FSearchLv: TListView;
    FDebugTopPanel: TPanel;
    FDbgToolBar: TIdeToolBar;
    FLblDbgState: TLabel;
    FEvalEdit: TEdit;
    FBtnEval: TFlatButton;
    FBtnDbgArc: TFlatButton;
    FDebugSplit: TSplitter;
    FStackLv: TListView;
    FVarsEditor: TValueListEditor;
    FWatchLv: TListView;
    FWatchEdit: TEdit;
    FBtnWatchAdd: TFlatButton;
    FBtnWatchRemove: TFlatButton;
    FBpTopPanel: TPanel;
    FBtnBpClear: TFlatButton;
    FBpLv: TListView;

    FEditorTabStrip: TIdeTabStrip;
    FEditorHost: TPanel;
    FBreadcrumbsHost: TPanel;
    FBreadcrumbsBtns: array of Pointer;
    FBreadcrumbsLines: array of Int32;
    FActiveTabIndex: Int32;
    FIdleTimer: TTimer;
    FDiagTicks: Int32;
    FAutoSaveTicks: Int32;
    FCtrlKPending: Boolean;
    FWatches: TStringArray;
    FDapPolling: Boolean;
    FLastProblemCount: Int32;

    { Find/Replace in Files dialog controls (owned by the dialog form) }
    FFindEdt: TEdit;
    FReplaceEdt: TEdit;
    FFilterEdt: TEdit;
    FFindChkCase: TCheckBox;
    FFindChkRegex: TCheckBox;
    FFindResLv: TListView;
    FFindLblStatus: TLabel;

    procedure ActFindReplaceInFilesFind(Sender: TObject);
    procedure ActFindReplaceInFilesReplaceOne(Sender: TObject);
    procedure ActFindReplaceInFilesReplaceAll(Sender: TObject);

    { Phase 6 panels }
    FGitPanel: TGitPanel;
    FTerminalPanel: TEmbeddedTerminal;

    procedure BuildMenus;
    procedure BuildToolbar;
    procedure BuildLayout;

    { Phase 6 actions }
    procedure ActViewGit(Sender: TObject);
    procedure ActViewTerminal(Sender: TObject);
    procedure ActKeybindings(Sender: TObject);
    procedure ActToggleBreadcrumbs(Sender: TObject);
    procedure ApplyKeybindings();
    function KeyToShortcutString(Key: UInt16; Shift: TShiftState): string;
    function FindCommandByShortcut(const AShortcut: string): string;
    function FindPageIndexByCaption(APageControl: TPageControl; const ACaption: string): Int32;
    procedure RegisterCommands;
    procedure ApplyLocalization;
    procedure AttachControlTip(ACtrl: TWinControl; const AText: string);
    procedure UpdateControlTooltips;
    procedure ApplySettingsToEditors;
    procedure UpdateDebugUiState;
    procedure LogLine(const AText: string);
    procedure LogMultiLine(const AText: string);
    procedure SetStatusReady(const AMsg: string);
    procedure UpdateStatusCaret;
    function CurrentTabIndex(): Int32;
    function FindTabByPath(const APath: string): Int32;
    procedure PopulateProjectTree;
    procedure PopulateDirTree(AParentNode: Pointer; const ADir: string; ADepth: Int32);
    procedure UpdateTabTitle(AIdx: Int32);
    procedure RunDiagnosticsForTab(AIdx: Int32);
    procedure PopulateProblemsFromDiags(const ADiags: TDiagList);
    procedure PopulateSearchResults(const AMatches: TSearchMatchList);
    procedure RefreshStructureTree(AIdx: Int32);
    procedure RefreshBreakpointsList;
    procedure ApplyDesktopLayout(APreset: Int32);
    procedure SyncDapBreakpoints;
    function HasAnyBreakpoints(): Boolean;
    procedure UpdateDebuggerViews;
    procedure ClearExecLineInEditors;
    procedure SetExecLineInFile(const AFilePath: string; ALine1: Int32);
    function EnsureProjectLoaded(): Boolean;
    function GetBuildMode(): string;
    function BuildActiveUnitPaths(): TStringArray;
    procedure OpenLocationAndSelect(const APath: string; ALine1, ACol1: Int32);
    procedure RunBuildAction(const AAction, AModeOverride: string);
    procedure TriggerAutoComplete(ATabIdx: Int32);

    { Event handlers }
    procedure HandleFormResize(Sender: TObject);
    procedure HandleFormKeyDown(Sender: TObject; var Key: UInt16; Shift: TShiftState);
    procedure HandleFormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure HandleIdleTimer(Sender: TObject);
    procedure HandleUiPump(Sender: TObject);
    procedure HandleCompilerYield;
    procedure HandleToolbarHoverHint(Sender: TObject; const AHint: string);
    procedure ActivateEditorTab(AIdx: Int32);
    procedure HandleEditorTabSelect(Sender: TObject; AIndex: Int32);
    procedure HandleEditorTabClose(Sender: TObject; AIndex: Int32);
    procedure HandleSciModified(Sender: TObject);
    procedure HandleSciUpdateUI(Sender: TObject);
    procedure HandleSciMarginClick(Sender: TObject; ALine1Based, AMargin: Int32);
    procedure HandleSciCharAdded(Sender: TObject; ACh: Int32);
    procedure HandleSciFormatRequest(Sender: TObject; ALine1: Int32);

    { Phase 5: Breadcrumbs }
    procedure BuildBreadcrumbs(AIdx: Int32);
    procedure RebuildBreadcrumbs();
    procedure BreadcrumbsBtnClick(Sender: TObject);

    procedure HandleTreeDblClick(Sender: TObject);
    procedure HandleProblemsDblClick(Sender: TObject);
    procedure HandleSearchDblClick(Sender: TObject);
    procedure HandleApiQueryKeyDown(Sender: TObject; var Key: UInt16; Shift: TShiftState);
    procedure HandleApiSelect(Sender: TObject);
    procedure HandleApiDblClick(Sender: TObject);
    procedure ActAddApiUses(Sender: TObject);
    procedure ShowHtmlDocContent(const APath, AHtml: string; APushHistory, ASwitchTab: Boolean;
      const AFocusSymbol: string = '');
    procedure OpenSdkHtmlDocFile(const AFileName: string);
    procedure ActApiDocHome(Sender: TObject);
    procedure ActApiDocBack(Sender: TObject);
    procedure ActApiDocOpenExternal(Sender: TObject);
    procedure ActOpenDocsErrors(Sender: TObject);
    procedure ActOpenDocsDebug(Sender: TObject);
    procedure ActOpenDocsDelphi(Sender: TObject);
    procedure HandleStackDblClick(Sender: TObject);
    procedure HandleModeChanged(Sender: TObject);
    procedure HandleLayoutChanged(Sender: TObject);
    procedure HandleStructureDblClick(Sender: TObject);
    procedure HandleBpDblClick(Sender: TObject);
    procedure ActToggleFormUnit(Sender: TObject);
    procedure ActViewUnits(Sender: TObject);
    procedure ActViewForms(Sender: TObject);
    procedure ActExplainProblem(Sender: TObject);
    procedure ActBpClearAll(Sender: TObject);
    procedure ActLayoutDefault(Sender: TObject);
    procedure ActLayoutDebug(Sender: TObject);
    procedure ActLayoutApi(Sender: TObject);
    procedure ActShowApiBrowser(Sender: TObject);
    procedure ActBuildAllModes(Sender: TObject);
    procedure ActEmitManifest(Sender: TObject);
    procedure ActDebugInspectArc(Sender: TObject);
    procedure HandleRecentClick(Sender: TObject);

    { Menu / Toolbar Actions }
    procedure ActNewProjectWizard(Sender: TObject);
    procedure ActNewFile(Sender: TObject);
    procedure ActOpenProject(Sender: TObject);
    procedure ActOpenFolder(Sender: TObject);
    procedure ActOpenFile(Sender: TObject);
    procedure ActSaveFile(Sender: TObject);
    procedure ActSaveAll(Sender: TObject);
    procedure ActCloseTab(Sender: TObject);
    procedure ActExit(Sender: TObject);

    procedure ActUndo(Sender: TObject);
    procedure ActRedo(Sender: TObject);
    procedure ActCut(Sender: TObject);
    procedure ActCopy(Sender: TObject);
    procedure ActPaste(Sender: TObject);
    procedure ActSelectAll(Sender: TObject);
    procedure ActFind(Sender: TObject);
    procedure ActReplace(Sender: TObject);
    procedure ActFindInFiles(Sender: TObject);
    procedure ActFindReplaceInFiles(Sender: TObject);
    procedure ActGotoLine(Sender: TObject);
    procedure ActFormatSource(Sender: TObject);
    procedure ActFormatSelection(Sender: TObject);
    procedure ActQuickFix(Sender: TObject);
    procedure ActRename(Sender: TObject);
    procedure ActWatchExpression(Sender: TObject);

    procedure ActGotoDefinition(Sender: TObject);
    procedure ActFindUsages(Sender: TObject);
    procedure ActAutoComplete(Sender: TObject);
    procedure ActSearchApi(Sender: TObject);
    procedure ActExportApiDocs(Sender: TObject);
    procedure ActExportApiHtml(Sender: TObject);

    procedure ActCheckSyntax(Sender: TObject);
    procedure ActBuildProject(Sender: TObject);
    procedure ActRunProject(Sender: TObject);
    procedure ActTestProject(Sender: TObject);
    procedure ActFrm2Pas(Sender: TObject);
    procedure ActCreateIniHere(Sender: TObject);
    procedure ActProjectOptions(Sender: TObject);

    procedure ActDebugStartOrContinue(Sender: TObject);
    procedure ActDebugPause(Sender: TObject);
    procedure ActDebugStop(Sender: TObject);
    procedure ActDebugStepOver(Sender: TObject);
    procedure ActDebugStepInto(Sender: TObject);
    procedure ActDebugStepOut(Sender: TObject);
    procedure ActDebugToggleBreakpoint(Sender: TObject);
    procedure ActDebugExceptionBp(Sender: TObject);
    procedure ActDebugEval(Sender: TObject);
    procedure ActDebugGuide(Sender: TObject);
    procedure ActWatchAdd(Sender: TObject);
    procedure ActWatchRemove(Sender: TObject);
    procedure UpdateWatchPanel;

    procedure ActSettingsDialog(Sender: TObject);
    procedure ExecuteCommand(const AId: string);
    procedure ActCommandPalette(Sender: TObject);
    procedure ActLangVi(Sender: TObject);
    procedure ActLangEn(Sender: TObject);

    { Phase 5: Plugin API }
    procedure ActPlugins(Sender: TObject);
    procedure ActFrmDesigner(Sender: TObject);
    procedure DesignerOpenPas(const APath: string);
    procedure DesignerLog(const AText: string);
    procedure PluginLog(const AText: string);
    procedure PluginRegisterCommand(const AId, AName, ACategory,
      AShortcut: string; ACallback: TCommandProc);
    procedure ActThemeLight(Sender: TObject);
    procedure ActThemeDark(Sender: TObject);
    procedure ActThemeBlue(Sender: TObject);
    procedure ActThemeSolar(Sender: TObject);
    procedure ActThemeCustomize(Sender: TObject);
    procedure ActAbout(Sender: TObject);
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    function OpenProjectIni(const AIniPath: string): Boolean;
    function OpenFolderWorkspace(const ADir: string): Boolean;
    function OpenFileInTab(const AFilePath: string): Int32;
    function SaveTab(AIdx: Int32): Boolean;
    procedure CloseTab(AIdx: Int32);
    procedure ApplyLanguage(ALang: TIdeLang);
    procedure SetEditorTheme(AThm: TEditorTheme);
    function RunSelfTest(): Boolean;
  end;

implementation

function WinGetMenuItemCount(AHMenu: Pointer): Int32; cdecl;
external 'user32' name 'GetMenuItemCount';

const
  VK_F1_KEY = $70;
  VK_F2_KEY = $71;
  VK_F5_KEY = $74;
  VK_F6_KEY = $75;
  VK_F7_KEY = $76;
  VK_F8_KEY = $77;
  VK_F9_KEY = $78;
  VK_F10_KEY = $79;
  VK_F11_KEY = $7A;
  VK_F12_KEY = $7B;
  VK_SPACE_KEY = $20;
  VK_BACK_KEY = 8;
  VK_TAB_KEY = 9;
  VK_RETURN_KEY = 13;
  VK_ESCAPE_KEY = 27;

function IsSupportedProjectFileExt(const AExt: string): Boolean;
begin
  Result :=
    (AExt = '.pas') or (AExt = '.pp') or (AExt = '.inc') or
    (AExt = '.dpr') or (AExt = '.lpr') or (AExt = '.frm') or
    (AExt = '.ini') or (AExt = '.pproj') or (AExt = '.cfg') or (AExt = '.conf') or
    (AExt = '.rc') or (AExt = '.json') or (AExt = '.xml') or (AExt = '.manifest') or
    (AExt = '.bat') or (AExt = '.cmd') or (AExt = '.ps1') or
    (AExt = '.md') or (AExt = '.adoc') or (AExt = '.txt') or
    (AExt = '.c') or (AExt = '.h') or (AExt = '.cpp') or (AExt = '.asm');
end;

constructor TMainIdeForm.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  Width := 1380;
  Height := 840;
  Position := poScreenCenter;
  Color := RGB(230, 236, 245);
  KeyPreview := True;
  FTabSeq := 0;
  FLastExecFile := '';
  FLastExecLine := 0;
  FCurrentDebugFrameId := 0;
  FCurrentDebugLoc := '';
  FLastFindText := '';
  FLastProblemCount := 0;
  FActiveTabIndex := -1;

  FSettingsPath := DefaultSettingsIniPath();
  LoadIdeSettings(FSettingsPath, FSettings);
  ApplyKeybindings(); { apply saved keybindings (FSettings.Keybindings) }

  DiscoverSdkPaths(FSdk);
  FProject.Valid := False;
  FProject.HasIniFile := False;

  FDap := TDapClient.Create();
  FDap.OnPump := @Self.HandleUiPump;

  { Phase 5: Plugin registry, scans plugins\ at startup }
  FPlugins := TPluginRegistry.Create();
  FPlugins.SetServices(@Self.PluginLog, @Self.PluginRegisterCommand, @FSettings);
  FPlugins.ScanAndLoad(PathJoin(GetExeDirPath(), 'plugins'));

  { Phase 5: .frm Designer panel }
  FDesigner := TFrmDesigner.Create(Self, FSettings, FSdk.Frm2PasExe,
    @Self.DesignerOpenPas, @Self.DesignerLog);

  InitIdeIcons();
  FTreeImages := BuildTreeImageList(Self);

  EnsureScintillaDllsLoaded();
  InitCommandRegistry();
  RegisterCommands();
  BuildLayout();
  BuildMenus();
  BuildToolbar();
  ApplyLocalization();
  ApplySettingsToEditors();
  UpdateDebugUiState();

  FIdleTimer := TTimer.Create(Self);
  FIdleTimer.Interval := 80;
  FIdleTimer.Enabled := False;
  FIdleTimer.OnTimer := @Self.HandleIdleTimer;
  FDiagTicks := 0;
  FAutoSaveTicks := 0;
  FDapPolling := False;

  OnResize := @Self.HandleFormResize;
  OnKeyDown := @Self.HandleFormKeyDown;
  OnCloseQuery := @Self.HandleFormCloseQuery;

  if FSdk.Valid then
    LogLine('SDK: ' + FSdk.SdkRoot)
  else
    LogLine('Warning: SDK not auto-detected near executable.');
  SetStatusReady(Tr(FSettings.Lang, 'lbl_ready'));
end;

destructor TMainIdeForm.Destroy;
var
  I: Int32;
begin
  DoneCommandRegistry();
  OnResize := nil;
  OnKeyDown := nil;
  OnCloseQuery := nil;
  if FIdleTimer <> nil then
  begin
    FIdleTimer.Enabled := False;
    FIdleTimer.OnTimer := nil;
  end;
  if FToolBar <> nil then
    FToolBar.OnHoverHint := nil;
  if FDbgToolBar <> nil then
    FDbgToolBar.OnHoverHint := nil;
  if FDap <> nil then
  begin
    FDap.OnPump := nil;
    FDap.Disconnect();
    FDap.Free();
    FDap := nil;
  end;
  for I := Length(FTabs) - 1 downto 0 do
  begin
    if FTabs[I].Editor <> nil then
    begin
      FTabs[I].Editor.OnModified := nil;
      FTabs[I].Editor.OnUpdateUI := nil;
      FTabs[I].Editor.OnMarginClick := nil;
      FTabs[I].Editor.OnCharAdded := nil;
    end;
    SetLength(FTabs[I].Diags, 0);
  end;
  if FLayoutCombo <> nil then FLayoutCombo.OnChange := nil;
  if FModeCombo <> nil then FModeCombo.OnChange := nil;
  if FStructureTree <> nil then FStructureTree.OnDblClick := nil;
  if FProjectTree <> nil then FProjectTree.OnDblClick := nil;
  if FApiQueryEdit <> nil then FApiQueryEdit.OnKeyDown := nil;
  if FApiSearchBar <> nil then FApiSearchBar.OnHoverHint := nil;
  if FApiToolBar <> nil then FApiToolBar.OnHoverHint := nil;
  if FToolTip <> nil then
  begin
    FToolTip.Free();
    FToolTip := nil;
  end;
  if FEditorTabStrip <> nil then
  begin
    FEditorTabStrip.OnTabSelect := nil;
    FEditorTabStrip.OnTabClose := nil;
    FEditorTabStrip.OnHoverHint := nil;
  end;
  if FApiLv <> nil then
  begin
    FApiLv.OnSelectItem := nil;
    FApiLv.OnDblClick := nil;
  end;
  if FBtnExplain <> nil then FBtnExplain.OnClick := nil;
  if FBtnBpClear <> nil then FBtnBpClear.OnClick := nil;
  if FBpLv <> nil then FBpLv.OnDblClick := nil;
  if FBtnEval <> nil then FBtnEval.OnClick := nil;
  if FBtnDbgArc <> nil then FBtnDbgArc.OnClick := nil;
  SetLength(FTabs, 0);
  SetLength(FTreeNodes, 0);
  SetLength(FTreePaths, 0);
  SetLength(FStructNodes, 0);
  SetLength(FStructLines, 0);
  SetLength(FBpFiles, 0);
  SetLength(FBpLines, 0);
  SetLength(FProblemFiles, 0);
  SetLength(FProblemLines, 0);
  SetLength(FProblemCols, 0);
  SetLength(FSearchFiles, 0);
  SetLength(FSearchLines, 0);
  SetLength(FApiSymbols, 0);
  SetLength(FApiLibs, 0);
  SetLength(FApiUnits, 0);
  SetLength(FApiSigs, 0);
  SetLength(FApiHtmlFiles, 0);
  SetLength(FDocHistory, 0);
  SetLength(FProject.UnitPaths, 0);
  SetLength(FSettings.RecentProjects, 0);
  if FTreeImages <> nil then
  begin
    if FStructureTree <> nil then FStructureTree.Images := nil;
    if FProjectTree <> nil then FProjectTree.Images := nil;
    FTreeImages := nil;
  end;
  FreeIdeIcons();

  if FGitPanel <> nil then FGitPanel.Free();
  if FTerminalPanel <> nil then FTerminalPanel.Free();
  if FPlugins <> nil then
  begin
    FPlugins.Free();
    FPlugins := nil;
  end;
  if FDesigner <> nil then
  begin
    FDesigner.Free();
    FDesigner := nil;
  end;

  inherited Destroy();
end;

{ Phase 5: .frm Designer callbacks }

procedure TMainIdeForm.DesignerOpenPas(const APath: string);
begin
  OpenFileInTab(APath);
end;

procedure TMainIdeForm.DesignerLog(const AText: string);
begin
  LogLine(AText);
end;

procedure TMainIdeForm.ActFrmDesigner(Sender: TObject);
begin
  if FDesignerHost = nil then Exit;
  if FDesigner <> nil then
  begin
    { Always re-anchor the designer panel to FDesignerHost so it can never
      float at top-left of the main form (covering the toolbar/menu). }
    if FDesigner.Panel().Parent <> FDesignerHost then
      FDesigner.Panel().Parent := FDesignerHost;
    FDesigner.Panel().Align := alClient;
  end;
  FDesignerHost.Visible := not FDesignerHost.Visible;
  if FDesignerHost.Visible then
  begin
    FRightPanel.Width := 350;
    Realign();
  end;
end;

{ Phase 5: Plugin service callbacks }

procedure TMainIdeForm.PluginLog(const AText: string);
begin
  LogLine('[Plugin] ' + AText);
end;

procedure TMainIdeForm.PluginRegisterCommand(const AId, AName, ACategory,
  AShortcut: string; ACallback: TCommandProc);
begin
  CommandRegistry.Register(AId, AName, ACategory, AShortcut, ACallback);
end;

procedure TMainIdeForm.BuildMenus;
var
  NewMenu, OldMenu: TMainMenu;
  MFile, MRecent, MEdit, MSearch, MView, MProj, MDebug, MTools, MHelp, SubItem: TMenuItem;
  L: TIdeLang;
  I: Int32;
begin
  L := FSettings.Lang;
  NewMenu := TMainMenu.Create(Self);

  MFile := NewMenu.AddMenu(Tr(L, 'menu_file'));
  MFile.AddItem(Tr(L, 'mi_new_proj'), @Self.ActNewProjectWizard);
  MFile.AddItem(Tr(L, 'mi_new_file'), @Self.ActNewFile);
  MFile.AddSeparator();
  MFile.AddItem(Tr(L, 'mi_open_proj'), @Self.ActOpenProject);
  MFile.AddItem(Tr(L, 'mi_open_folder'), @Self.ActOpenFolder);
  MRecent := MFile.AddSubMenu(Tr(L, 'mi_recent_proj'));
  if Length(FSettings.RecentProjects) = 0 then
    MRecent.AddItem(Tr(L, 'mi_no_recent'), nil).Enabled := False
  else
  begin
    for I := 0 to Length(FSettings.RecentProjects) - 1 do
    begin
      SubItem := MRecent.AddItem(FSettings.RecentProjects[I], @Self.HandleRecentClick);
      SubItem.Tag := I;
    end;
  end;
  MFile.AddItem(Tr(L, 'mi_open_file'), @Self.ActOpenFile);
  MFile.AddSeparator();
  MFile.AddItem(Tr(L, 'mi_save'), @Self.ActSaveFile);
  MFile.AddItem(Tr(L, 'mi_save_all'), @Self.ActSaveAll);
  MFile.AddItem(Tr(L, 'mi_close_tab'), @Self.ActCloseTab);
  MFile.AddSeparator();
  MFile.AddItem(Tr(L, 'mi_exit'), @Self.ActExit);

  MEdit := NewMenu.AddMenu(Tr(L, 'menu_edit'));
  MEdit.AddItem(Tr(L, 'mi_undo'), @Self.ActUndo);
  MEdit.AddItem(Tr(L, 'mi_redo'), @Self.ActRedo);
  MEdit.AddSeparator();
  MEdit.AddItem(Tr(L, 'mi_cut'), @Self.ActCut);
  MEdit.AddItem(Tr(L, 'mi_copy'), @Self.ActCopy);
  MEdit.AddItem(Tr(L, 'mi_paste'), @Self.ActPaste);
  MEdit.AddItem(Tr(L, 'mi_select_all'), @Self.ActSelectAll);
  MEdit.AddSeparator();
  MEdit.AddItem(Tr(L, 'mi_format'), @Self.ActFormatSource);

  MSearch := NewMenu.AddMenu(Tr(L, 'menu_search'));
  MSearch.AddItem(Tr(L, 'mi_find'), @Self.ActFind);
  MSearch.AddItem(Tr(L, 'mi_replace'), @Self.ActReplace);
  MSearch.AddItem(Tr(L, 'mi_find_files'), @Self.ActFindInFiles);
  MSearch.AddItem(Tr(L, 'mi_find_in_files_replace'), @Self.ActFindReplaceInFiles);
  MSearch.AddItem(Tr(L, 'mi_goto_line'), @Self.ActGotoLine);
  MSearch.AddSeparator();
  MSearch.AddItem(Tr(L, 'mi_goto_def'), @Self.ActGotoDefinition);
  MSearch.AddItem(Tr(L, 'mi_find_usages'), @Self.ActFindUsages);
  MSearch.AddItem(Tr(L, 'mi_autocomplete'), @Self.ActAutoComplete);

  MView := NewMenu.AddMenu(Tr(L, 'menu_view'));
  MView.AddItem(Tr(L, 'mi_layout_def'), @Self.ActLayoutDefault);
  MView.AddItem(Tr(L, 'mi_layout_dbg'), @Self.ActLayoutDebug);
  MView.AddItem(Tr(L, 'mi_layout_api'), @Self.ActLayoutApi);
  MView.AddSeparator();
  MView.AddItem(Tr(L, 'mi_toggle_form_unit'), @Self.ActToggleFormUnit);
  MView.AddItem(Tr(L, 'mi_view_units'), @Self.ActViewUnits);
  MView.AddItem(Tr(L, 'mi_view_forms'), @Self.ActViewForms);
  MView.AddSeparator();
  MView.AddItem(Tr(L, 'mi_view_git'), @Self.ActViewGit);
  MView.AddItem(Tr(L, 'mi_view_terminal'), @Self.ActViewTerminal);
  MView.AddItem(Tr(L, 'mi_view_keybindings'), @Self.ActKeybindings);
  MView.AddSeparator();
  SubItem := MView.AddItem(Tr(L, 'mi_breadcrumbs'), @Self.ActToggleBreadcrumbs);
  SubItem.Checked := FBreadcrumbsHost <> nil;
  SubItem := MView.AddItem(Tr(L, 'mi_frm_designer'), @Self.ActFrmDesigner);

  MProj := NewMenu.AddMenu(Tr(L, 'menu_build'));
  MProj.AddItem(Tr(L, 'mi_check'), @Self.ActCheckSyntax);
  MProj.AddItem(Tr(L, 'mi_build'), @Self.ActBuildProject);
  MProj.AddItem(Tr(L, 'mi_build_all_modes'), @Self.ActBuildAllModes);
  MProj.AddItem(Tr(L, 'mi_test'), @Self.ActTestProject);
  MProj.AddItem(Tr(L, 'mi_emit_manifest'), @Self.ActEmitManifest);
  MProj.AddSeparator();
  MProj.AddItem(Tr(L, 'mi_proj_opts'), @Self.ActProjectOptions);
  MProj.AddItem(Tr(L, 'mi_create_ini'), @Self.ActCreateIniHere);

  MDebug := NewMenu.AddMenu(Tr(L, 'menu_debug'));
  MDebug.AddItem(Tr(L, 'mi_run'), @Self.ActRunProject);
  MDebug.AddItem(Tr(L, 'mi_dbg_start'), @Self.ActDebugStartOrContinue);
  MDebug.AddItem(Tr(L, 'mi_dbg_pause'), @Self.ActDebugPause);
  MDebug.AddItem(Tr(L, 'mi_dbg_stop'), @Self.ActDebugStop);
  MDebug.AddSeparator();
  MDebug.AddItem(Tr(L, 'mi_dbg_over'), @Self.ActDebugStepOver);
  MDebug.AddItem(Tr(L, 'mi_dbg_into'), @Self.ActDebugStepInto);
  MDebug.AddItem(Tr(L, 'mi_dbg_out'), @Self.ActDebugStepOut);
  MDebug.AddSeparator();
  MDebug.AddItem(Tr(L, 'mi_dbg_bp'), @Self.ActDebugToggleBreakpoint);
  MDebug.AddItem(Tr(L, 'dbg_exception_bp'), @Self.ActDebugExceptionBp);
  MDebug.AddItem(Tr(L, 'mi_dbg_eval'), @Self.ActDebugEval);
  MDebug.AddItem(Tr(L, 'mi_dbg_arc'), @Self.ActDebugInspectArc);

  MTools := NewMenu.AddMenu(Tr(L, 'menu_tools'));
  MTools.AddItem(Tr(L, 'mi_explain_err'), @Self.ActExplainProblem);
  MTools.AddItem(Tr(L, 'mi_search_api'), @Self.ActSearchApi);
  MTools.AddItem(Tr(L, 'mi_export_api'), @Self.ActExportApiDocs);
  MTools.AddItem(Tr(L, 'mi_export_api_html'), @Self.ActExportApiHtml);
  MTools.AddItem(Tr(L, 'mi_frm2pas'), @Self.ActFrm2Pas);
  MTools.AddSeparator();
  MTools.AddItem(Tr(L, 'mi_keybindings'), @Self.ActKeybindings);
  MTools.AddSeparator();
  MTools.AddItem(Tr(L, 'mi_settings'), @Self.ActSettingsDialog);
  MTools.AddSeparator();
  MTools.AddItem(Tr(L, 'mi_plugin_mgr'), @Self.ActPlugins);
  SubItem := MTools.AddItem(Tr(L, 'mi_theme_light'), @Self.ActThemeLight);
  SubItem.Checked := (FSettings.Theme = etLight);
  SubItem := MTools.AddItem(Tr(L, 'mi_theme_dark'), @Self.ActThemeDark);
  SubItem.Checked := (FSettings.Theme = etDark);
  SubItem := MTools.AddItem(Tr(L, 'mi_theme_blue'), @Self.ActThemeBlue);
  SubItem.Checked := (FSettings.Theme = etClassicBlue);
  SubItem := MTools.AddItem(Tr(L, 'mi_theme_solar'), @Self.ActThemeSolar);
  SubItem.Checked := (FSettings.Theme = etSolarized);
  SubItem := MTools.AddItem(Tr(L, 'mi_theme_custom'), @Self.ActThemeCustomize);
  MTools.AddSeparator();
  SubItem := MTools.AddItem(Tr(L, 'mi_lang_vi'), @Self.ActLangVi);
  SubItem.Checked := (FSettings.Lang = langVi);
  SubItem := MTools.AddItem(Tr(L, 'mi_lang_en'), @Self.ActLangEn);
  SubItem.Checked := (FSettings.Lang = langEn);

  MHelp := NewMenu.AddMenu(Tr(L, 'menu_help'));
  MHelp.AddItem(Tr(L, 'mi_docs_home'), @Self.ActApiDocHome);
  MHelp.AddItem(Tr(L, 'mi_docs_errors'), @Self.ActOpenDocsErrors);
  MHelp.AddItem(Tr(L, 'mi_docs_debug'), @Self.ActOpenDocsDebug);
  MHelp.AddItem(Tr(L, 'mi_docs_delphi'), @Self.ActOpenDocsDelphi);
  MHelp.AddSeparator();
  MHelp.AddItem(Tr(L, 'mi_dbg_guide'), @Self.ActDebugGuide);
  MHelp.AddItem(Tr(L, 'mi_about'), @Self.ActAbout);

  OldMenu := FMainMenu;
  FMainMenu := NewMenu;
  Self.Menu := NewMenu;
  if OldMenu <> nil then OldMenu.Free();
end;

procedure TMainIdeForm.RegisterCommands;
var
  C: TIdeLang;
begin
  C := FSettings.Lang;

  CommandRegistry.Register('file.new_project', Tr(C, 'mi_new_proj'), 'File', 'Ctrl+Shift+N', @Self.ActNewProjectWizard);
  CommandRegistry.Register('file.new_file', Tr(C, 'mi_new_file'), 'File', 'Ctrl+N', @Self.ActNewFile);
  CommandRegistry.Register('file.open_project', Tr(C, 'mi_open_proj'), 'File', '', @Self.ActOpenProject);
  CommandRegistry.Register('file.open_folder', Tr(C, 'mi_open_folder'), 'File', '', @Self.ActOpenFolder);
  CommandRegistry.Register('file.open_file', Tr(C, 'mi_open_file'), 'File', 'Ctrl+O', @Self.ActOpenFile);
  CommandRegistry.Register('file.save', Tr(C, 'mi_save'), 'File', 'Ctrl+S', @Self.ActSaveFile);
  CommandRegistry.Register('file.save_all', Tr(C, 'mi_save_all'), 'File', '', @Self.ActSaveAll);
  CommandRegistry.Register('file.close_tab', Tr(C, 'mi_close_tab'), 'File', 'Ctrl+W', @Self.ActCloseTab);
  CommandRegistry.Register('file.exit', Tr(C, 'mi_exit'), 'File', '', @Self.ActExit);

  CommandRegistry.Register('edit.undo', Tr(C, 'mi_undo'), 'Edit', 'Ctrl+Z', @Self.ActUndo);
  CommandRegistry.Register('edit.redo', Tr(C, 'mi_redo'), 'Edit', 'Ctrl+Y', @Self.ActRedo);
  CommandRegistry.Register('edit.cut', Tr(C, 'mi_cut'), 'Edit', '', @Self.ActCut);
  CommandRegistry.Register('edit.copy', Tr(C, 'mi_copy'), 'Edit', '', @Self.ActCopy);
  CommandRegistry.Register('edit.paste', Tr(C, 'mi_paste'), 'Edit', '', @Self.ActPaste);
  CommandRegistry.Register('edit.select_all', Tr(C, 'mi_select_all'), 'Edit', '', @Self.ActSelectAll);
  CommandRegistry.Register('edit.format', Tr(C, 'mi_format'), 'Edit', 'Shift+Alt+F', @Self.ActFormatSource);
  CommandRegistry.Register('edit.format_selection', 'Format Selection', 'Edit', 'Ctrl+K,F', @Self.ActFormatSelection);
  CommandRegistry.Register('edit.quick_fix', 'Quick Fix (LINT)', 'Edit', 'Ctrl+.', @Self.ActQuickFix);
  CommandRegistry.Register('edit.rename', 'Rename Identifier', 'Edit', 'F2', @Self.ActRename);

  CommandRegistry.Register('search.find', Tr(C, 'mi_find'), 'Search', 'Ctrl+F', @Self.ActFind);
  CommandRegistry.Register('search.replace', Tr(C, 'mi_replace'), 'Search', 'Ctrl+H', @Self.ActReplace);
  CommandRegistry.Register('search.find_in_files', Tr(C, 'mi_find_files'), 'Search', '', @Self.ActFindInFiles);
  CommandRegistry.Register('search.goto_line', Tr(C, 'mi_goto_line'), 'Search', 'Ctrl+G', @Self.ActGotoLine);
  CommandRegistry.Register('search.goto_definition', Tr(C, 'mi_goto_def'), 'Search', 'F12', @Self.ActGotoDefinition);
  CommandRegistry.Register('search.find_usages', Tr(C, 'mi_find_usages'), 'Search', 'Shift+F12', @Self.ActFindUsages);
  CommandRegistry.Register('search.autocomplete', Tr(C, 'mi_autocomplete'), 'Search', 'Ctrl+Space', @Self.ActAutoComplete);

  CommandRegistry.Register('build.check', Tr(C, 'mi_check'), 'Build', 'F7', @Self.ActCheckSyntax);
  CommandRegistry.Register('build.build', Tr(C, 'mi_build'), 'Build', 'Ctrl+F9', @Self.ActBuildProject);
  CommandRegistry.Register('build.build_all_modes', Tr(C, 'mi_build_all_modes'), 'Build', '', @Self.ActBuildAllModes);
  CommandRegistry.Register('build.run', Tr(C, 'mi_run'), 'Build', 'F9', @Self.ActRunProject);
  CommandRegistry.Register('build.test', Tr(C, 'mi_test'), 'Build', '', @Self.ActTestProject);

  CommandRegistry.Register('debug.start', Tr(C, 'mi_dbg_start'), 'Debug', 'F5', @Self.ActDebugStartOrContinue);
  CommandRegistry.Register('debug.pause', Tr(C, 'mi_dbg_pause'), 'Debug', 'F6', @Self.ActDebugPause);
  CommandRegistry.Register('debug.stop', Tr(C, 'mi_dbg_stop'), 'Debug', 'Shift+F5', @Self.ActDebugStop);
  CommandRegistry.Register('debug.step_over', Tr(C, 'mi_dbg_over'), 'Debug', 'F10', @Self.ActDebugStepOver);
  CommandRegistry.Register('debug.step_into', Tr(C, 'mi_dbg_into'), 'Debug', 'F11', @Self.ActDebugStepInto);
  CommandRegistry.Register('debug.step_out', Tr(C, 'mi_dbg_out'), 'Debug', 'Shift+F11', @Self.ActDebugStepOut);
  CommandRegistry.Register('debug.toggle_breakpoint', Tr(C, 'mi_dbg_bp'), 'Debug', 'F8', @Self.ActDebugToggleBreakpoint);
  CommandRegistry.Register('debug.watch_expression', 'Watch Expression', 'Debug', '', @Self.ActWatchExpression);

  CommandRegistry.Register('tools.settings', Tr(C, 'mi_settings'), 'Tools', '', @Self.ActSettingsDialog);
  CommandRegistry.Register('tools.theme_light', Tr(C, 'mi_theme_light'), 'Tools', '', @Self.ActThemeLight);
  CommandRegistry.Register('tools.theme_dark', Tr(C, 'mi_theme_dark'), 'Tools', '', @Self.ActThemeDark);
  CommandRegistry.Register('tools.theme_blue', Tr(C, 'mi_theme_blue'), 'Tools', '', @Self.ActThemeBlue);
  CommandRegistry.Register('tools.theme_solar', Tr(C, 'mi_theme_solar'), 'Tools', '', @Self.ActThemeSolar);
  CommandRegistry.Register('tools.theme_customize', Tr(C, 'mi_theme_custom'), 'Tools', '', @Self.ActThemeCustomize);
  CommandRegistry.Register('tools.plugins', Tr(C, 'mi_plugin_mgr'), 'Tools', '', @Self.ActPlugins);
  CommandRegistry.Register('tools.about', Tr(C, 'mi_about'), 'Tools', '', @Self.ActAbout);

  CommandRegistry.Register('palette.show', 'Show Command Palette', 'View', 'Ctrl+Shift+P', @Self.ActCommandPalette);

  { Phase 6: Git / Terminal / Keybindings }
  CommandRegistry.Register('git.show', Tr(C, 'mi_view_git'), 'View', '', @Self.ActViewGit);
  CommandRegistry.Register('terminal.show', Tr(C, 'mi_view_terminal'), 'View', '', @Self.ActViewTerminal);
  CommandRegistry.Register('keybindings.show', Tr(C, 'mi_view_keybindings'), 'View', '', @Self.ActKeybindings);
  CommandRegistry.Register('view.breadcrumbs', Tr(C, 'mi_breadcrumbs'), 'View', '', @Self.ActToggleBreadcrumbs);
  CommandRegistry.Register('view.frm_designer', Tr(C, 'mi_frm_designer'), 'View', '', @Self.ActFrmDesigner);
end;

procedure TMainIdeForm.BuildToolbar;
var
  L: TIdeLang;
begin
  if FToolBar = nil then Exit;
  L := FSettings.Lang;
  FToolBar.ClearItems();
  FToolBar.AddItem('new_proj', icNewProj, Tr(L, 'tb_new_proj'), Tr(L, 'tb_new_proj_h'), @Self.ActNewProjectWizard);
  FToolBar.AddItem('open_proj', icOpenProj, Tr(L, 'tb_open_proj'), Tr(L, 'tb_open_proj_h'), @Self.ActOpenProject);
  FToolBar.AddItem('open_file', icOpenFile, Tr(L, 'tb_open_file'), Tr(L, 'tb_open_file_h'), @Self.ActOpenFile);
  FToolBar.AddItem('save', icSave, Tr(L, 'tb_save'), Tr(L, 'tb_save_h'), @Self.ActSaveFile);
  FToolBar.AddSeparator();
  FToolBar.AddItem('undo', icUndo, Tr(L, 'mi_undo'), 'Ctrl+Z', @Self.ActUndo);
  FToolBar.AddItem('redo', icRedo, Tr(L, 'mi_redo'), 'Ctrl+Y', @Self.ActRedo);
  FToolBar.AddItem('find', icFind, Tr(L, 'mi_find'), 'Ctrl+F', @Self.ActFind);
  FToolBar.AddSeparator();
  FToolBar.AddItem('check', icCheck, Tr(L, 'tb_check'), Tr(L, 'tb_check_h'), @Self.ActCheckSyntax);
  FToolBar.AddItem('build', icBuild, Tr(L, 'tb_build'), Tr(L, 'tb_build_h'), @Self.ActBuildProject);
  FToolBar.AddItem('run', icRun, Tr(L, 'tb_run'), Tr(L, 'tb_run_h'), @Self.ActRunProject);
  FToolBar.AddItem('test', icTest, Tr(L, 'tb_test'), Tr(L, 'tb_test_h'), @Self.ActTestProject);
  FToolBar.AddSeparator();
  FToolBar.AddItem('dbg_start', icDebug, Tr(L, 'tb_dbg_start'), Tr(L, 'tb_dbg_start_h'), @Self.ActDebugStartOrContinue);
  FToolBar.AddItem('dbg_pause', icPause, Tr(L, 'tb_dbg_pause'), Tr(L, 'tb_dbg_pause_h'), @Self.ActDebugPause);
  FToolBar.AddItem('dbg_over', icStepOver, Tr(L, 'tb_dbg_over'), Tr(L, 'tb_dbg_over_h'), @Self.ActDebugStepOver);
  FToolBar.AddItem('dbg_into', icStepInto, Tr(L, 'tb_dbg_into'), Tr(L, 'tb_dbg_into_h'), @Self.ActDebugStepInto);
  FToolBar.AddItem('dbg_out', icStepOut, Tr(L, 'tb_dbg_out'), Tr(L, 'tb_dbg_out_h'), @Self.ActDebugStepOut);
  FToolBar.AddItem('dbg_stop', icStop, Tr(L, 'tb_dbg_stop'), Tr(L, 'tb_dbg_stop_h'), @Self.ActDebugStop);
  FToolBar.AddSeparator();
  FToolBar.AddItem('godef', icGoDef, Tr(L, 'tb_godef'), Tr(L, 'tb_godef_h'), @Self.ActGotoDefinition);
  FToolBar.AddItem('usages', icUsages, Tr(L, 'tb_usages'), Tr(L, 'tb_usages_h'), @Self.ActFindUsages);
  FToolBar.AddItem('docs', icDocs, Tr(L, 'tab_api'), Tr(L, 'mi_search_api'), @Self.ActShowApiBrowser);
  FToolBar.AddItem('proj_opts', icProjOpts, Tr(L, 'mi_proj_opts'), Tr(L, 'tb_proj_opts_h'), @Self.ActProjectOptions);
  FToolBar.AddItem('settings', icSettings, Tr(L, 'tb_settings'), Tr(L, 'tb_settings_h'), @Self.ActSettingsDialog);

  if FDbgToolBar <> nil then
  begin
    FDbgToolBar.ClearItems();
    FDbgToolBar.AddItem('dbg_start', icDebug, Tr(L, 'tb_dbg_start'), Tr(L, 'tb_dbg_start_h'), @Self.ActDebugStartOrContinue);
    FDbgToolBar.AddItem('dbg_pause', icPause, Tr(L, 'tb_dbg_pause'), Tr(L, 'tb_dbg_pause_h'), @Self.ActDebugPause);
    FDbgToolBar.AddItem('dbg_over', icStepOver, Tr(L, 'tb_dbg_over'), Tr(L, 'tb_dbg_over_h'), @Self.ActDebugStepOver);
    FDbgToolBar.AddItem('dbg_into', icStepInto, Tr(L, 'tb_dbg_into'), Tr(L, 'tb_dbg_into_h'), @Self.ActDebugStepInto);
    FDbgToolBar.AddItem('dbg_out', icStepOut, Tr(L, 'tb_dbg_out'), Tr(L, 'tb_dbg_out_h'), @Self.ActDebugStepOut);
    FDbgToolBar.AddItem('dbg_stop', icStop, Tr(L, 'tb_dbg_stop'), Tr(L, 'tb_dbg_stop_h'), @Self.ActDebugStop);
    FDbgToolBar.AddSeparator();
    FDbgToolBar.AddItem('dbg_guide', icAbout, Tr(L, 'mi_dbg_guide'), Tr(L, 'mi_dbg_guide'), @Self.ActDebugGuide);
  end;
  if FApiSearchBar <> nil then
  begin
    FApiSearchBar.ClearItems();
    FApiSearchBar.AddItem('api_search', icFind, Tr(L, 'btn_query'), Tr(L, 'tb_api_search_h'), @Self.ActSearchApi);
  end;
  if FApiToolBar <> nil then
  begin
    FApiToolBar.ClearItems();
    FApiToolBar.AddItem('api_insert', icInsertSym, Tr(L, 'btn_insert_sym'), Tr(L, 'tb_insert_sym_h'), @Self.HandleApiDblClick);
    FApiToolBar.AddItem('api_uses', icAddUses, Tr(L, 'btn_add_uses'), Tr(L, 'tb_add_uses_h'), @Self.ActAddApiUses);
    FApiToolBar.AddSeparator();
    FApiToolBar.AddItem('doc_home', icDocHome, Tr(L, 'tb_doc_home'), Tr(L, 'tb_doc_home_h'), @Self.ActApiDocHome);
    FApiToolBar.AddItem('doc_back', icDocBack, Tr(L, 'tb_doc_back'), Tr(L, 'tb_doc_back_h'), @Self.ActApiDocBack);
    FApiToolBar.AddItem('doc_ext', icDocExt, Tr(L, 'tb_doc_ext'), Tr(L, 'tb_doc_ext_h'), @Self.ActApiDocOpenExternal);
  end;
  UpdateDebugUiState();
end;

procedure TMainIdeForm.BuildLayout;
var
  Sheet: TTabSheet;
begin
  FToolTip := TToolTip.Create(nil);
  FToolTip.DelayMs := 350;
  FToolTip.MaxWidth := 320;
  FTooltipsAttached := False;

  { 1. Top Toolbar + Desktop Layout + Build Config + Status Badge + Progress + Quick Find }
  FTopPanel := TPanel.Create(Self);
  FTopPanel.Parent := Self;
  FTopPanel.Align := alTop;
  FTopPanel.Height := 38;
  FTopPanel.Color := RGB(243, 246, 251);

  FTopRightPanel := TPanel.Create(Self);
  FTopRightPanel.Parent := FTopPanel;
  FTopRightPanel.Align := alRight;
  FTopRightPanel.Width := 424;
  FTopRightPanel.Color := RGB(243, 246, 251);

  FLayoutCombo := TComboBox.Create(Self);
  FLayoutCombo.Parent := FTopRightPanel;
  FLayoutCombo.Style := csDropDownList;
  FLayoutCombo.SetBounds(4, 7, 84, 24);
  FLayoutCombo.Items.Add('Default');
  FLayoutCombo.Items.Add('Debug');
  FLayoutCombo.Items.Add('API & Docs');
  FLayoutCombo.ItemIndex := 0;
  FLayoutCombo.OnChange := @Self.HandleLayoutChanged;

  FModeCombo := TComboBox.Create(Self);
  FModeCombo.Parent := FTopRightPanel;
  FModeCombo.Style := csDropDownList;
  FModeCombo.SetBounds(92, 7, 74, 24);
  FModeCombo.Items.Add('minimal');
  FModeCombo.Items.Add('debug');
  FModeCombo.Items.Add('fast');
  FModeCombo.Items.Add('release');
  FModeCombo.Items.Add('tiny');
  FModeCombo.Items.Add('all');
  FModeCombo.ItemIndex := 0;
  FModeCombo.OnChange := @Self.HandleModeChanged;

  FStatusBadge := TFlatBadge.Create(Self);
  FStatusBadge.Parent := FTopRightPanel;
  FStatusBadge.SetBounds(170, 8, 50, 22);
  FStatusBadge.Caption := 'Ready';
  FStatusBadge.Variant := fvSubtle;
  FStatusBadge.Radius := 4;

  FBuildProgress := TFlatProgressBar.Create(Self);
  FBuildProgress.Parent := FTopRightPanel;
  FBuildProgress.SetBounds(224, 12, 56, 14);
  FBuildProgress.Min := 0;
  FBuildProgress.Max := 100;
  FBuildProgress.Position := 0;
  FBuildProgress.Variant := fvPrimary;
  FBuildProgress.Radius := 4;
  FBuildProgress.ShowPercent := False;

  FQuickFindEdit := TEdit.Create(Self);
  FQuickFindEdit.Parent := FTopRightPanel;
  FQuickFindEdit.SetBounds(284, 7, 86, 24);

  FBtnQuickFind := TFlatButton.Create(Self);
  FBtnQuickFind.Parent := FTopRightPanel;
  FBtnQuickFind.SetBounds(374, 7, 46, 24);
  FBtnQuickFind.Variant := fvOutline;
  FBtnQuickFind.Radius := 4;
  FBtnQuickFind.OnClick := @Self.ActFindInFiles;

  FToolBar := TIdeToolBar.Create(Self);
  FToolBar.Parent := FTopPanel;
  FToolBar.Align := alClient;
  FToolBar.OnHoverHint := @Self.HandleToolbarHoverHint;

  { 2. StatusBar BEFORE Bottom Dock }
  FStatusBar := TStatusBar.Create(Self);
  FStatusBar.Parent := Self;
  FStatusBar.Align := alBottom;
  FStatusBar.Height := 24;
  FStatusBar.SetPanels([150, 310, 480, -1]);
  FStatusBar.SetPanelText(0, 'Ln 1, Col 1');

  { 3. Bottom Dock (160px Messages / Errors & Lint / Find / Call Stack & Locals / Breakpoints) }
  FBottomPanel := TPanel.Create(Self);
  FBottomPanel.Parent := Self;
  FBottomPanel.Align := alBottom;
  FBottomPanel.Height := 160;
  FBottomPanel.Color := RGB(255, 255, 255);

  FBottomHdr := TIdeDockHeader.Create(Self);
  FBottomHdr.Parent := FBottomPanel;
  FBottomHdr.Align := alTop;
  FBottomHdr.IconResId := ICO_HDR_MSG;
  FBottomHdr.Caption := 'Messages';

  FBottomSplitter := TSplitter.Create(Self);
  FBottomSplitter.Parent := Self;
  FBottomSplitter.Align := alBottom;
  FBottomSplitter.Height := 5;

  FBottomTabs := TPageControl.Create(Self);
  FBottomTabs.Parent := FBottomPanel;
  FBottomTabs.Align := alClient;

  Sheet := FBottomTabs.AddPage('Messages');
  FOutputMemo := TMemo.Create(Self);
  FOutputMemo.Parent := Sheet;
  FOutputMemo.Align := alClient;
  FOutputMemo.ReadOnly := True;
  FOutputMemo.WordWrap := False;
  FOutputMemo.Font.Name := 'Consolas';
  FOutputMemo.Font.Size := 9;

  Sheet := FBottomTabs.AddPage('Errors & Lint (0)');
  FProblemsTopPanel := TPanel.Create(Self);
  FProblemsTopPanel.Parent := Sheet;
  FProblemsTopPanel.Align := alTop;
  FProblemsTopPanel.Height := 28;
  FProblemsTopPanel.Color := RGB(243, 246, 251);

  FBtnExplain := TFlatButton.Create(Self);
  FBtnExplain.Parent := FProblemsTopPanel;
  FBtnExplain.SetBounds(4, 2, 130, 23);
  FBtnExplain.Variant := fvOutline;
  FBtnExplain.Radius := 4;
  FBtnExplain.Caption := 'Explain (F1)';
  FBtnExplain.OnClick := @Self.ActExplainProblem;

  FProblemsLv := TListView.Create(Self);
  FProblemsLv.Parent := Sheet;
  FProblemsLv.Align := alClient;
  FProblemsLv.RowSelect := True;
  FProblemsLv.GridLines := True;
  FProblemsLv.AddColumn(0, 'Severity', 80);
  FProblemsLv.AddColumn(1, 'File', 210);
  FProblemsLv.AddColumn(2, 'Line', 60);
  FProblemsLv.AddColumn(3, 'Message', 650);
  FProblemsLv.OnDblClick := @Self.HandleProblemsDblClick;

  Sheet := FBottomTabs.AddPage('Find Results');
  FSearchLv := TListView.Create(Self);
  FSearchLv.Parent := Sheet;
  FSearchLv.Align := alClient;
  FSearchLv.RowSelect := True;
  FSearchLv.GridLines := True;
  FSearchLv.AddColumn(0, 'File', 240);
  FSearchLv.AddColumn(1, 'Line', 60);
  FSearchLv.AddColumn(2, 'Match', 680);
  FSearchLv.OnDblClick := @Self.HandleSearchDblClick;

  Sheet := FBottomTabs.AddPage('Debug: Call Stack & Locals');
  FDebugTopPanel := TPanel.Create(Self);
  FDebugTopPanel.Parent := Sheet;
  FDebugTopPanel.Align := alTop;
  FDebugTopPanel.Height := 66;
  FDebugTopPanel.Color := RGB(243, 246, 251);

  FDbgToolBar := TIdeToolBar.Create(Self);
  FDbgToolBar.Parent := FDebugTopPanel;
  FDbgToolBar.Align := alLeft;
  FDbgToolBar.Width := 252;
  FDbgToolBar.OnHoverHint := @Self.HandleToolbarHoverHint;

  FEvalEdit := TEdit.Create(Self);
  FEvalEdit.Parent := FDebugTopPanel;
  FEvalEdit.SetBounds(258, 7, 190, 24);

  FBtnEval := TFlatButton.Create(Self);
  FBtnEval.Parent := FDebugTopPanel;
  FBtnEval.SetBounds(452, 7, 56, 24);
  FBtnEval.Variant := fvPrimary;
  FBtnEval.Radius := 4;
  FBtnEval.OnClick := @Self.ActDebugEval;

  FBtnDbgArc := TFlatButton.Create(Self);
  FBtnDbgArc.Parent := FDebugTopPanel;
  FBtnDbgArc.SetBounds(512, 7, 54, 24);
  FBtnDbgArc.Variant := fvOutline;
  FBtnDbgArc.Radius := 4;
  FBtnDbgArc.Caption := '@arc';
  FBtnDbgArc.OnClick := @Self.ActDebugInspectArc;

  FLblDbgState := TLabel.Create(Self);
  FLblDbgState.Parent := FDebugTopPanel;
  FLblDbgState.SetBounds(574, 10, 440, 20);
  FLblDbgState.Font.Size := 8;
  FLblDbgState.Font.Color := RGB(30, 64, 175);

  FWatchEdit := TEdit.Create(Self);
  FWatchEdit.Parent := FDebugTopPanel;
  FWatchEdit.SetBounds(258, 38, 190, 24);

  FBtnWatchAdd := TFlatButton.Create(Self);
  FBtnWatchAdd.Parent := FDebugTopPanel;
  FBtnWatchAdd.SetBounds(452, 38, 56, 24);
  FBtnWatchAdd.Variant := fvOutline;
  FBtnWatchAdd.Radius := 4;
  FBtnWatchAdd.Caption := Tr(FSettings.Lang, 'btn_watch_add');
  FBtnWatchAdd.OnClick := @Self.ActWatchAdd;

  FBtnWatchRemove := TFlatButton.Create(Self);
  FBtnWatchRemove.Parent := FDebugTopPanel;
  FBtnWatchRemove.SetBounds(512, 38, 56, 24);
  FBtnWatchRemove.Variant := fvOutline;
  FBtnWatchRemove.Radius := 4;
  FBtnWatchRemove.Caption := Tr(FSettings.Lang, 'btn_watch_remove');
  FBtnWatchRemove.OnClick := @Self.ActWatchRemove;

  FStackLv := TListView.Create(Self);
  FStackLv.Parent := Sheet;
  FStackLv.Align := alLeft;
  FStackLv.Width := 380;
  FStackLv.RowSelect := True;
  FStackLv.GridLines := True;
  FStackLv.AddColumn(0, '#', 34);
  FStackLv.AddColumn(1, 'Function', 150);
  FStackLv.AddColumn(2, 'Location', 180);
  FStackLv.OnDblClick := @Self.HandleStackDblClick;

  FDebugSplit := TSplitter.Create(Self);
  FDebugSplit.Parent := Sheet;
  FDebugSplit.Align := alLeft;
  FDebugSplit.Width := 5;

  FVarsEditor := TValueListEditor.Create(Self);
  FVarsEditor.Parent := Sheet;
  FVarsEditor.Align := alTop;
  FVarsEditor.Height := 150;

  FWatchLv := TListView.Create(Self);
  FWatchLv.Parent := Sheet;
  FWatchLv.Align := alClient;
  FWatchLv.RowSelect := True;
  FWatchLv.GridLines := True;
  FWatchLv.AddColumn(0, Tr(FSettings.Lang, 'col_watch_expr'), 200);
  FWatchLv.AddColumn(1, Tr(FSettings.Lang, 'col_watch_value'), 180);

  Sheet := FBottomTabs.AddPage('Debug: Breakpoints');
  FBpTopPanel := TPanel.Create(Self);
  FBpTopPanel.Parent := Sheet;
  FBpTopPanel.Align := alTop;
  FBpTopPanel.Height := 28;
  FBpTopPanel.Color := RGB(243, 246, 251);

  FBtnBpClear := TFlatButton.Create(Self);
  FBtnBpClear.Parent := FBpTopPanel;
  FBtnBpClear.SetBounds(4, 2, 130, 23);
  FBtnBpClear.Variant := fvOutline;
  FBtnBpClear.Radius := 4;
  FBtnBpClear.Caption := 'Clear All';
  FBtnBpClear.OnClick := @Self.ActBpClearAll;

  FBpLv := TListView.Create(Self);
  FBpLv.Parent := Sheet;
  FBpLv.Align := alClient;
  FBpLv.RowSelect := True;
  FBpLv.GridLines := True;
  FBpLv.AddColumn(0, 'File', 360);
  FBpLv.AddColumn(1, 'Line', 80);
  FBpLv.AddColumn(2, 'State', 140);
  FBpLv.OnDblClick := @Self.HandleBpDblClick;

  { Phase 6: Git panel tab }
  Sheet := FBottomTabs.AddPage(Tr(FSettings.Lang, 'tab_git'));
  FGitPanel := TGitPanel.Create(Self, FSettings.GitExePath,
    FProject.BaseDir, FSettings.Lang);
  FGitPanel.Parent := Sheet;
  FGitPanel.Align := alClient;

  { Phase 6: Terminal panel tab }
  Sheet := FBottomTabs.AddPage(Tr(FSettings.Lang, 'tab_terminal'));
  FTerminalPanel := TEmbeddedTerminal.Create(Self, FSettings.TerminalShell,
    FProject.BaseDir, FSettings.Lang);
  FTerminalPanel.Parent := Sheet;
  FTerminalPanel.Align := alClient;

  { 4. Left Dock (250px: Project Manager top + File Structure bottom) }
  FLeftPanel := TPanel.Create(Self);
  FLeftPanel.Parent := Self;
  FLeftPanel.Align := alLeft;
  FLeftPanel.Width := 250;
  FLeftPanel.Color := RGB(255, 255, 255);

  FLeftSplitter := TSplitter.Create(Self);
  FLeftSplitter.Parent := Self;
  FLeftSplitter.Align := alLeft;
  FLeftSplitter.Width := 5;

  FProjectPanel := TPanel.Create(Self);
  FProjectPanel.Parent := FLeftPanel;
  FProjectPanel.Align := alTop;
  FProjectPanel.Height := 280;
  FProjectPanel.Color := RGB(255, 255, 255);

  FProjectHdr := TIdeDockHeader.Create(Self);
  FProjectHdr.Parent := FProjectPanel;
  FProjectHdr.Align := alTop;
  FProjectHdr.IconResId := ICO_HDR_PROJ;
  FProjectHdr.Caption := 'Project Manager';

  FProjectTree := TTreeView.Create(Self);
  FProjectTree.Parent := FProjectPanel;
  FProjectTree.Align := alClient;
  FProjectTree.Images := FTreeImages;
  FProjectTree.OnDblClick := @Self.HandleTreeDblClick;

  FLeftInnerSplit := TSplitter.Create(Self);
  FLeftInnerSplit.Parent := FLeftPanel;
  FLeftInnerSplit.Align := alTop;
  FLeftInnerSplit.Height := 5;

  FStructurePanel := TPanel.Create(Self);
  FStructurePanel.Parent := FLeftPanel;
  FStructurePanel.Align := alClient;
  FStructurePanel.Color := RGB(255, 255, 255);

  FStructureHdr := TIdeDockHeader.Create(Self);
  FStructureHdr.Parent := FStructurePanel;
  FStructureHdr.Align := alTop;
  FStructureHdr.IconResId := ICO_HDR_STRUCT;
  FStructureHdr.Caption := 'Structure';

  FStructureTree := TTreeView.Create(Self);
  FStructureTree.Parent := FStructurePanel;
  FStructureTree.Align := alClient;
  FStructureTree.Images := FTreeImages;
  FStructureTree.OnDblClick := @Self.HandleStructureDblClick;

  { 5. Right Dock (350px: Live SDK API Browser + Code / HTML Docs Viewer) }
  FRightPanel := TPanel.Create(Self);
  FRightPanel.Parent := Self;
  FRightPanel.Align := alRight;
  FRightPanel.Width := 350;
  FRightPanel.Color := RGB(255, 255, 255);

  FRightSplitter := TSplitter.Create(Self);
  FRightSplitter.Parent := Self;
  FRightSplitter.Align := alRight;
  FRightSplitter.Width := 5;

  FApiHdr := TIdeDockHeader.Create(Self);
  FApiHdr.Parent := FRightPanel;
  FApiHdr.Align := alTop;
  FApiHdr.IconResId := ICO_DOCS;
  FApiHdr.Caption := 'SDK API Browser';

  FApiTopPanel := TPanel.Create(Self);
  FApiTopPanel.Parent := FRightPanel;
  FApiTopPanel.Align := alTop;
  FApiTopPanel.Height := 64;
  FApiTopPanel.Color := RGB(243, 246, 251);

  FApiQueryRow := TPanel.Create(Self);
  FApiQueryRow.Parent := FApiTopPanel;
  FApiQueryRow.Align := alTop;
  FApiQueryRow.Height := 30;
  FApiQueryRow.Color := RGB(243, 246, 251);

  FApiSearchBar := TIdeToolBar.Create(Self);
  FApiSearchBar.Parent := FApiQueryRow;
  FApiSearchBar.Align := alRight;
  FApiSearchBar.Width := 42;
  FApiSearchBar.OnHoverHint := @Self.HandleToolbarHoverHint;

  FApiQueryEdit := TEdit.Create(Self);
  FApiQueryEdit.Parent := FApiQueryRow;
  FApiQueryEdit.Align := alClient;
  FApiQueryEdit.Text := '';
  FApiQueryEdit.OnKeyDown := @Self.HandleApiQueryKeyDown;

  FApiActionRow := TPanel.Create(Self);
  FApiActionRow.Parent := FApiTopPanel;
  FApiActionRow.Align := alClient;
  FApiActionRow.Color := RGB(243, 246, 251);

  FLblApiCount := TLabel.Create(Self);
  FLblApiCount.Parent := FApiActionRow;
  FLblApiCount.Align := alRight;
  FLblApiCount.Width := 88;
  FLblApiCount.Font.Size := 8;
  FLblApiCount.Font.Color := RGB(71, 85, 105);
  FLblApiCount.Caption := '';

  FApiToolBar := TIdeToolBar.Create(Self);
  FApiToolBar.Parent := FApiActionRow;
  FApiToolBar.Align := alClient;
  FApiToolBar.OnHoverHint := @Self.HandleToolbarHoverHint;

  FApiDetailTabs := TPageControl.Create(Self);
  FApiDetailTabs.Parent := FRightPanel;
  FApiDetailTabs.Align := alBottom;
  FApiDetailTabs.Height := 250;

  Sheet := FApiDetailTabs.AddPage('Pascal Code');
  FApiDetailSci := TScintilla.Create(Self);
  FApiDetailSci.Parent := Sheet;
  FApiDetailSci.Align := alClient;
  FApiDetailSci.SetLexerLanguage('pascal');
  FApiDetailSci.ApplySettings(FSettings);
  FApiDetailSci.LoadReadOnlyText(Tr(FSettings.Lang, 'api_detail_empty'));

  Sheet := FApiDetailTabs.AddPage('HTML Docs');
  FApiHtmlViewer := TRichEdit.Create(Self);
  FApiHtmlViewer.Parent := Sheet;
  FApiHtmlViewer.Align := alClient;
  FApiHtmlViewer.ReadOnly := True;

  FApiSplit := TSplitter.Create(Self);
  FApiSplit.Parent := FRightPanel;
  FApiSplit.Align := alBottom;
  FApiSplit.Height := 5;

  FApiLv := TListView.Create(Self);
  FApiLv.Parent := FRightPanel;
  FApiLv.Align := alClient;
  FApiLv.RowSelect := True;
  FApiLv.GridLines := True;
  FApiLv.AddColumn(0, 'Lib', 72);
  FApiLv.AddColumn(1, 'Unit', 96);
  FApiLv.AddColumn(2, 'Kind', 52);
  FApiLv.AddColumn(3, 'Symbol', 160);
  FApiLv.OnSelectItem := @Self.HandleApiSelect;
  FApiLv.OnDblClick := @Self.HandleApiDblClick;

  { 6. Center Dock (Multi-Tab Code Workspace with per-tab close button) }
  FCenterPanel := TPanel.Create(Self);
  FCenterPanel.Parent := Self;
  FCenterPanel.Align := alClient;
  FCenterPanel.Color := RGB(255, 255, 255);

  FEditorTabStrip := TIdeTabStrip.Create(Self);
  FEditorTabStrip.Parent := FCenterPanel;
  FEditorTabStrip.Align := alTop;
  FEditorTabStrip.Height := 30;
  FEditorTabStrip.OnTabSelect := @Self.HandleEditorTabSelect;
  FEditorTabStrip.OnTabClose := @Self.HandleEditorTabClose;
  FEditorTabStrip.OnHoverHint := @Self.HandleToolbarHoverHint;

  FEditorHost := TPanel.Create(Self);
  FEditorHost.Parent := FCenterPanel;
  FEditorHost.Align := alClient;
  FEditorHost.Color := RGB(255, 255, 255);

  { Phase 5: Breadcrumbs bar (above editor) + Minimap panel (right of editor) }
  FBreadcrumbsHost := TPanel.Create(Self);
  FBreadcrumbsHost.Parent := FEditorHost;
  FBreadcrumbsHost.Align := alTop;
  FBreadcrumbsHost.Height := 22;
  FBreadcrumbsHost.Color := RGB(243, 246, 251);

  { Phase 5: .frm Designer docked in right dock }
  FDesignerHost := TPanel.Create(Self);
  FDesignerHost.Parent := FRightPanel;
  FDesignerHost.Align := alClient;
  FDesignerHost.Color := RGB(255, 255, 255);
  FDesignerHost.Visible := False;
  FDesigner.Panel().Parent := FDesignerHost;
  FDesigner.Panel().Align := alClient;
end;

procedure TMainIdeForm.ApplyLocalization;
var
  L: TIdeLang;
  Sh: TTabSheet;
begin
  L := FSettings.Lang;
  if FProject.Valid then
    Caption := Tr(L, 'app_title') + ' - ' + FProject.Name + ' [' + FProject.ProjType + ']'
  else
    Caption := Tr(L, 'app_title');

  FBtnQuickFind.Caption := Tr(L, 'btn_find_files');
  FBtnEval.Caption := Tr(L, 'btn_eval');
  if FBtnDbgArc <> nil then FBtnDbgArc.Caption := Tr(L, 'tb_dbg_arc');
  if FBtnExplain <> nil then FBtnExplain.Caption := Tr(L, 'btn_explain');
  if FApiQueryEdit <> nil then FApiQueryEdit.TextHint := Tr(L, 'api_search_hint');
  if FStructureHdr <> nil then FStructureHdr.Caption := Tr(L, 'tab_structure');
  if FProjectHdr <> nil then FProjectHdr.Caption := Tr(L, 'tab_project');
  if FApiHdr <> nil then FApiHdr.Caption := Tr(L, 'tab_api');
  if FBottomHdr <> nil then FBottomHdr.Caption := Tr(L, 'tab_output');
  if FApiDetailTabs <> nil then
  begin
    Sh := FApiDetailTabs.GetPage(0); if Sh <> nil then Sh.Caption := Tr(L, 'tab_api_code');
    Sh := FApiDetailTabs.GetPage(1); if Sh <> nil then Sh.Caption := Tr(L, 'tab_api_html');
  end;
  if (FApiDetailSci <> nil) and (Trim(FApiDetailSci.GetText()) = '') then
    FApiDetailSci.LoadReadOnlyText(Tr(FSettings.Lang, 'api_detail_empty'));

  Sh := FBottomTabs.GetPage(0); if Sh <> nil then Sh.Caption := Tr(L, 'tab_output');
  Sh := FBottomTabs.GetPage(1); if Sh <> nil then Sh.Caption := Tr(L, 'tab_problems') + ' (' + IntToStr(FLastProblemCount) + ')';
  Sh := FBottomTabs.GetPage(2); if Sh <> nil then Sh.Caption := Tr(L, 'tab_search');
  Sh := FBottomTabs.GetPage(3); if Sh <> nil then Sh.Caption := Tr(L, 'tab_debugger');
  Sh := FBottomTabs.GetPage(4); if Sh <> nil then Sh.Caption := Tr(L, 'tab_breakpoints');

  FVarsEditor.KeyTitle := Tr(L, 'col_var');
  FVarsEditor.ValueTitle := Tr(L, 'col_val');

  FStatusBar.SetPanelText(2, Tr(L, 'lbl_mode') + ': ' + GetBuildMode() + ' | ' + ThemeToStr(FSettings.Theme));
  BuildToolbar();
  UpdateControlTooltips();
  UpdateDebugUiState();
  UpdateStatusCaret();
end;

procedure TMainIdeForm.AttachControlTip(ACtrl: TWinControl; const AText: string);
begin
  if (FToolTip = nil) or (ACtrl = nil) then Exit;
  if not FTooltipsAttached then
    FToolTip.Attach(ACtrl, AText)
  else
    FToolTip.UpdateText(ACtrl, AText);
end;

procedure TMainIdeForm.UpdateControlTooltips;
var
  L: TIdeLang;
begin
  if FToolTip = nil then Exit;
  L := FSettings.Lang;
  AttachControlTip(FLayoutCombo, Tr(L, 'cmb_layout_h'));
  AttachControlTip(FModeCombo, Tr(L, 'cmb_mode_h'));
  AttachControlTip(FQuickFindEdit, Tr(L, 'edt_quick_find_h'));
  AttachControlTip(FBtnQuickFind, Tr(L, 'btn_find_files_h'));
  AttachControlTip(FApiQueryEdit, Tr(L, 'tb_api_search_h'));
  AttachControlTip(FBtnExplain, Tr(L, 'btn_explain_h'));
  AttachControlTip(FEvalEdit, Tr(L, 'edt_eval_h'));
  AttachControlTip(FBtnEval, Tr(L, 'btn_eval_h'));
  AttachControlTip(FBtnDbgArc, Tr(L, 'tb_dbg_arc_h'));
  AttachControlTip(FBtnBpClear, Tr(L, 'btn_bp_clear_h'));
  FTooltipsAttached := True;
end;

procedure TMainIdeForm.ApplyLanguage(ALang: TIdeLang);
begin
  FSettings.Lang := ALang;
  BuildMenus();
  ApplyLocalization();
  SaveIdeSettings(FSettingsPath, FSettings);
end;

procedure TMainIdeForm.ApplySettingsToEditors;
var
  I: Int32;
  IsDark: Boolean;
begin
  IsDark := (FSettings.Theme = etDark);
  if IsDark then
    UiThemeManager().ApplyPreset(utDark)
  else
    UiThemeManager().ApplyPreset(utLight);

  if FToolBar <> nil then FToolBar.DarkMode := IsDark;
  if FDbgToolBar <> nil then FDbgToolBar.DarkMode := IsDark;
  if FApiSearchBar <> nil then FApiSearchBar.DarkMode := IsDark;
  if FApiToolBar <> nil then FApiToolBar.DarkMode := IsDark;
  if FEditorTabStrip <> nil then FEditorTabStrip.DarkMode := IsDark;
  if FStructureHdr <> nil then FStructureHdr.DarkMode := IsDark;
  if FProjectHdr <> nil then FProjectHdr.DarkMode := IsDark;
  if FApiHdr <> nil then FApiHdr.DarkMode := IsDark;
  if FBottomHdr <> nil then FBottomHdr.DarkMode := IsDark;
  if IsDark then
  begin
    Color := RGB(30, 34, 42);
    if FEditorHost <> nil then FEditorHost.Color := RGB(30, 34, 42);
    if FTopPanel <> nil then FTopPanel.Color := RGB(37, 42, 52);
    if FTopRightPanel <> nil then FTopRightPanel.Color := RGB(37, 42, 52);
    if FApiTopPanel <> nil then FApiTopPanel.Color := RGB(37, 42, 52);
    if FApiQueryRow <> nil then FApiQueryRow.Color := RGB(37, 42, 52);
    if FApiActionRow <> nil then FApiActionRow.Color := RGB(37, 42, 52);
    if FDebugTopPanel <> nil then FDebugTopPanel.Color := RGB(37, 42, 52);
    if FProblemsTopPanel <> nil then FProblemsTopPanel.Color := RGB(37, 42, 52);
    if FBpTopPanel <> nil then FBpTopPanel.Color := RGB(37, 42, 52);
    { Phase 5: theme breadcrumbs host so no white box sticks out in dark theme }
    if FBreadcrumbsHost <> nil then FBreadcrumbsHost.Color := RGB(37, 42, 52);
  end
  else
  begin
    Color := RGB(230, 236, 245);
    if FEditorHost <> nil then FEditorHost.Color := RGB(255, 255, 255);
    if FTopPanel <> nil then FTopPanel.Color := RGB(243, 246, 251);
    if FTopRightPanel <> nil then FTopRightPanel.Color := RGB(243, 246, 251);
    if FApiTopPanel <> nil then FApiTopPanel.Color := RGB(243, 246, 251);
    if FApiQueryRow <> nil then FApiQueryRow.Color := RGB(243, 246, 251);
    if FApiActionRow <> nil then FApiActionRow.Color := RGB(243, 246, 251);
    if FDebugTopPanel <> nil then FDebugTopPanel.Color := RGB(243, 246, 251);
    if FProblemsTopPanel <> nil then FProblemsTopPanel.Color := RGB(243, 246, 251);
    if FBpTopPanel <> nil then FBpTopPanel.Color := RGB(243, 246, 251);
    { Phase 5: theme breadcrumbs host so no white box sticks out in light theme }
    if FBreadcrumbsHost <> nil then FBreadcrumbsHost.Color := RGB(243, 246, 251);
  end;

  for I := 0 to Length(FTabs) - 1 do
    if FTabs[I].Editor <> nil then
      FTabs[I].Editor.ApplySettings(FSettings);
  if FApiDetailSci <> nil then
    FApiDetailSci.ApplySettings(FSettings);
  if (FApiHtmlViewer <> nil) and (FCurrentDocHtml <> '') then
    RenderHtmlDocToRichEdit(FApiHtmlViewer, FCurrentDocHtml, IsDark, FCurrentDocFocus);
  FStatusBar.SetPanelText(2, Tr(FSettings.Lang, 'lbl_mode') + ': ' + GetBuildMode() + ' | ' + ThemeToStr(FSettings.Theme));
end;

procedure TMainIdeForm.SetEditorTheme(AThm: TEditorTheme);
begin
  FSettings.Theme := AThm;
  ApplySettingsToEditors();
  BuildMenus();
  SaveIdeSettings(FSettingsPath, FSettings);
end;

procedure TMainIdeForm.UpdateDebugUiState;
var
  Active, Paused: Boolean;
  L: TIdeLang;
begin
  L := FSettings.Lang;
  Active := (FDap <> nil) and FDap.IsActive();
  Paused := Active and FDap.IsPaused();

  if not Active then
    FLblDbgState.Caption := Tr(L, 'dbg_idle_hint')
  else if Paused then
  begin
    if FCurrentDebugLoc <> '' then
    begin
      if L = langVi then
        FLblDbgState.Caption := 'TẠM DỪNG @ ' + FCurrentDebugLoc + ' | Dùng F10/F11/F5 hoặc Eval'
      else
        FLblDbgState.Caption := 'PAUSED @ ' + FCurrentDebugLoc + ' | Use F10/F11/F5 or Eval';
    end
    else
      FLblDbgState.Caption := Tr(L, 'dbg_paused_hint');
  end
  else
    FLblDbgState.Caption := Tr(L, 'dbg_running_hint');

  if FBtnEval <> nil then FBtnEval.Enabled := Active;
  if FBtnDbgArc <> nil then FBtnDbgArc.Enabled := Paused;

  if FDbgToolBar <> nil then
  begin
    if Active then
    begin
      FDbgToolBar.SetItemIcon('dbg_start', icContinue);
      FDbgToolBar.SetItemCaptionHint('dbg_start', Tr(L, 'tb_dbg_cont'), Tr(L, 'tb_dbg_cont_h'));
    end
    else
    begin
      FDbgToolBar.SetItemIcon('dbg_start', icDebug);
      FDbgToolBar.SetItemCaptionHint('dbg_start', Tr(L, 'tb_dbg_start'), Tr(L, 'tb_dbg_start_h'));
    end;
    FDbgToolBar.SetItemEnabled('dbg_start', (not Active) or Paused);
    FDbgToolBar.SetItemEnabled('dbg_pause', Active and (not Paused));
    FDbgToolBar.SetItemEnabled('dbg_over', Paused);
    FDbgToolBar.SetItemEnabled('dbg_into', Paused);
    FDbgToolBar.SetItemEnabled('dbg_out', Paused);
    FDbgToolBar.SetItemEnabled('dbg_stop', Active);
  end;

  if FToolBar <> nil then
  begin
    if Active then
    begin
      FToolBar.SetItemIcon('dbg_start', icContinue);
      FToolBar.SetItemCaptionHint('dbg_start', Tr(L, 'tb_dbg_cont'), Tr(L, 'tb_dbg_cont_h'));
    end
    else
    begin
      FToolBar.SetItemIcon('dbg_start', icDebug);
      FToolBar.SetItemCaptionHint('dbg_start', Tr(L, 'tb_dbg_start'), Tr(L, 'tb_dbg_start_h'));
    end;
    FToolBar.SetItemEnabled('dbg_start', (not Active) or Paused);
    FToolBar.SetItemEnabled('dbg_pause', Active and (not Paused));
    FToolBar.SetItemEnabled('dbg_over', Paused);
    FToolBar.SetItemEnabled('dbg_into', Paused);
    FToolBar.SetItemEnabled('dbg_out', Paused);
    FToolBar.SetItemEnabled('dbg_stop', Active);
  end;
end;

procedure TMainIdeForm.LogLine(const AText: string);
begin
  if FOutputMemo <> nil then
    FOutputMemo.Append(AText);
end;

procedure TMainIdeForm.LogMultiLine(const AText: string);
var
  Lines: TStringArray;
  I: Int32;
begin
  if AText = '' then Exit;
  SplitLines(AText, Lines);
  for I := 0 to Length(Lines) - 1 do
    LogLine(Lines[I]);
end;

procedure TMainIdeForm.SetStatusReady(const AMsg: string);
begin
  if FStatusBar <> nil then
    FStatusBar.SetPanelText(3, AMsg);
end;

procedure TMainIdeForm.UpdateStatusCaret;
var
  Idx: Int32;
  Sci: TScintilla;
  LangLabel: string;
begin
  Idx := CurrentTabIndex();
  if (Idx < 0) or (Idx >= Length(FTabs)) then
  begin
    FStatusBar.SetPanelText(0, 'Ln -, Col -');
    FStatusBar.SetPanelText(1, 'UTF-8');
    Exit;
  end;
  Sci := FTabs[Idx].Editor;
  if Sci = nil then Exit;
  FStatusBar.SetPanelText(0, 'Ln ' + IntToStr(Sci.CurrentLine()) + ', Col ' + IntToStr(Sci.CurrentCol()));
  LangLabel := 'UTF-8 | ' + FTabs[Idx].LexerName;
  FStatusBar.SetPanelText(1, LangLabel);
end;

function TMainIdeForm.CurrentTabIndex(): Int32;
begin
  if (FActiveTabIndex < 0) or (FActiveTabIndex >= Length(FTabs)) then
    Exit(-1);
  Result := FActiveTabIndex;
end;

function TMainIdeForm.FindTabByPath(const APath: string): Int32;
var
  I: Int32;
  NormTarget: string;
begin
  NormTarget := LowerCase(APath);
  for I := 0 to Length(FTabs) - 1 do
    if LowerCase(FTabs[I].FilePath) = NormTarget then
      Exit(I);
  Result := -1;
end;

procedure TMainIdeForm.UpdateTabTitle(AIdx: Int32);
var
  Cap: string;
begin
  if (AIdx < 0) or (AIdx >= Length(FTabs)) then Exit;
  Cap := FTabs[AIdx].Title;
  if FTabs[AIdx].IsDirty then
    Cap := '* ' + Cap;
  if FEditorTabStrip <> nil then
    FEditorTabStrip.SetTabCaption(AIdx, Cap);
end;

procedure TMainIdeForm.PopulateDirTree(AParentNode: Pointer; const ADir: string; ADepth: Int32);
var
  Entries: TDirEntryList;
  I, K, ImgIdx: Int32;
  ChildNode: Pointer;
  Ext, LowName: string;
begin
  if ADepth > 4 then Exit;
  Entries := ListDirEntries(ADir);

  { Pin project.ini first at depth 0 }
  if ADepth = 0 then
  begin
    for I := 0 to Length(Entries) - 1 do
      if (not Entries[I].IsDir) and (LowerAsciiStr(Entries[I].Name) = 'project.ini') then
    begin
      ChildNode := FProjectTree.AddChildImage(AParentNode, 'project.ini [Project]', IMG_INI);
      K := Length(FTreeNodes);
      SetLength(FTreeNodes, K + 1);
      SetLength(FTreePaths, K + 1);
      FTreeNodes[K] := ChildNode;
      FTreePaths[K] := Entries[I].FullPath;
    end;
  end;

  for I := 0 to Length(Entries) - 1 do
  begin
    if Entries[I].IsDir then
    begin
      LowName := LowerAsciiStr(Entries[I].Name);
      if (LowName = '.git') or (LowName = 'build') or (LowName = 'bin') or (LowName = '.pbuild-cache') then
        Continue;
      ChildNode := FProjectTree.AddChildImage(AParentNode, Entries[I].Name, IMG_FOLDER);
      K := Length(FTreeNodes);
      SetLength(FTreeNodes, K + 1);
      SetLength(FTreePaths, K + 1);
      FTreeNodes[K] := ChildNode;
      FTreePaths[K] := '';
      PopulateDirTree(ChildNode, Entries[I].FullPath, ADepth + 1);
    end;
  end;
  for I := 0 to Length(Entries) - 1 do
  begin
    if not Entries[I].IsDir then
    begin
      if (ADepth = 0) and (LowerAsciiStr(Entries[I].Name) = 'project.ini') then Continue;
      Ext := ExtractFileExtLower(Entries[I].Name);
      if IsSupportedProjectFileExt(Ext) then
      begin
        if Ext = '.frm' then ImgIdx := IMG_FORM
        else if (Ext = '.ini') or (Ext = '.rc') or (Ext = '.json') then ImgIdx := IMG_INI
        else if (Ext = '.pas') or (Ext = '.pp') or (Ext = '.dpr') or (Ext = '.lpr') then ImgIdx := IMG_PAS
        else ImgIdx := IMG_PAS;
        ChildNode := FProjectTree.AddChildImage(AParentNode, Entries[I].Name, ImgIdx);
        K := Length(FTreeNodes);
        SetLength(FTreeNodes, K + 1);
        SetLength(FTreePaths, K + 1);
        FTreeNodes[K] := ChildNode;
        FTreePaths[K] := Entries[I].FullPath;
      end;
    end;
  end;
end;

procedure TMainIdeForm.PopulateProjectTree;
var
  RootNode: Pointer;
  RootLabel: string;
begin
  FProjectTree.Clear();
  SetLength(FTreeNodes, 0);
  SetLength(FTreePaths, 0);
  if not FProject.Valid then Exit;
  RootLabel := FProject.Name;
  if RootLabel = '' then RootLabel := ExtractFileNameOnly(FProject.BaseDir);
  RootNode := FProjectTree.AddChildImage(nil, RootLabel + ' (' + FProject.ProjType + ')', IMG_EXE);
  PopulateDirTree(RootNode, FProject.BaseDir, 0);
  FProjectTree.Expand(RootNode);
end;

function TMainIdeForm.OpenProjectIni(const AIniPath: string): Boolean;
begin
  Result := LoadProjectIni(AIniPath, FProject);
  if not Result then
  begin
    LogLine('Error: Failed to load project.ini -> ' + AIniPath);
    Exit(False);
  end;
  AddRecentProject(FSettings, FProject.IniPath);
  SaveIdeSettings(FSettingsPath, FSettings);
  BuildMenus();

  Caption := Tr(FSettings.Lang, 'app_title') + ' - ' + FProject.Name + ' [' + FProject.ProjType + ']';
  PopulateProjectTree();
  LogLine('Opened project: ' + FProject.Name + ' (' + FProject.IniPath + ')');
  if FProject.Mode = 'debug' then
    FModeCombo.ItemIndex := 1
  else if FProject.Mode = 'fast' then
    FModeCombo.ItemIndex := 2
  else if FProject.Mode = 'release' then
    FModeCombo.ItemIndex := 3
  else if FProject.Mode = 'tiny' then
    FModeCombo.ItemIndex := 4
  else
    FModeCombo.ItemIndex := 0;
  FStatusBar.SetPanelText(2, Tr(FSettings.Lang, 'lbl_mode') + ': ' + GetBuildMode() + ' | ' + ThemeToStr(FSettings.Theme));
  if FileExistsW(FProject.MainFile) then
    OpenFileInTab(FProject.MainFile);
  SetStatusReady(FProject.Name);
end;

function TMainIdeForm.OpenFolderWorkspace(const ADir: string): Boolean;
begin
  Result := OpenWorkspaceFolder(ADir, FProject);
  if not Result then Exit(False);
  if FProject.HasIniFile then
  begin
    AddRecentProject(FSettings, FProject.IniPath);
    SaveIdeSettings(FSettingsPath, FSettings);
    BuildMenus();
  end;
  Caption := Tr(FSettings.Lang, 'app_title') + ' - ' + FProject.Name + ' [' + FProject.ProjType + ']';
  PopulateProjectTree();
  if FProject.HasIniFile then
    LogLine('Opened project: ' + FProject.IniPath)
  else
    LogLine('Opened folder workspace: ' + FProject.BaseDir);
  if (FProject.MainFile <> '') and FileExistsW(FProject.MainFile) then
    OpenFileInTab(FProject.MainFile);
  SetStatusReady(FProject.Name);
end;

procedure TMainIdeForm.ActivateEditorTab(AIdx: Int32);
var
  I: Int32;
begin
  if Length(FTabs) = 0 then
    FActiveTabIndex := -1
  else
  begin
    if AIdx < 0 then AIdx := 0;
    if AIdx >= Int32(Length(FTabs)) then AIdx := Int32(Length(FTabs)) - 1;
    FActiveTabIndex := AIdx;
  end;

  for I := 0 to Int32(Length(FTabs)) - 1 do
    if FTabs[I].Editor <> nil then
      FTabs[I].Editor.Visible := (I = FActiveTabIndex);

  if FEditorTabStrip <> nil then
    FEditorTabStrip.ActiveIndex := FActiveTabIndex;
  if FEditorHost <> nil then
    FEditorHost.Realign();

  if (FActiveTabIndex >= 0) and (FActiveTabIndex < Int32(Length(FTabs))) then
  begin
    if (FTabs[FActiveTabIndex].Editor <> nil) and FTabs[FActiveTabIndex].Editor.Visible then
      FTabs[FActiveTabIndex].Editor.SetFocus();
    RefreshStructureTree(FActiveTabIndex);
    if not FTabs[FActiveTabIndex].IsFrm then
      PopulateProblemsFromDiags(FTabs[FActiveTabIndex].Diags);
    RebuildBreadcrumbs();
  end
  else
    RefreshStructureTree(-1);
  UpdateStatusCaret();
end;

function TMainIdeForm.OpenFileInTab(const AFilePath: string): Int32;
var
  Existing, Idx: Int32;
  Text, Ext, Title, LexName: string;
  Sci: TScintilla;
begin
  if AFilePath <> '' then
  begin
    Existing := FindTabByPath(AFilePath);
    if Existing >= 0 then
    begin
      ActivateEditorTab(Existing);
      Exit(Existing);
    end;
  end;

  Text := '';
  if (AFilePath <> '') and FileExistsW(AFilePath) then
    ReadFileUtf8(AFilePath, Text);

  Title := ExtractFileNameOnly(AFilePath);
  if Title = '' then
  begin
    Inc(FTabSeq);
    Title := 'untitled_' + IntToStr(FTabSeq) + '.pas';
  end;

  Ext := ExtractFileExtLower(AFilePath);
  LexName := DetectLexerForFile(AFilePath);

  Idx := Length(FTabs);
  SetLength(FTabs, Idx + 1);
  FTabs[Idx].FilePath := AFilePath;
  FTabs[Idx].Title := Title;
  FTabs[Idx].IsDirty := False;
  FTabs[Idx].IsFrm := (Ext = '.frm');
  FTabs[Idx].LexerName := LexName;
  SetLength(FTabs[Idx].Diags, 0);

  Sci := TScintilla.Create(FEditorHost);
  Sci.Parent := FEditorHost;
  Sci.Align := alClient;
  Sci.ApplySettings(FSettings);
  Sci.SetLexerLanguage(LexName);
  Sci.HandleNeeded();
  Sci.LoadText(Text);
  Sci.SetSavePoint();
  Sci.OnModified := @Self.HandleSciModified;
  Sci.OnUpdateUI := @Self.HandleSciUpdateUI;
  Sci.OnMarginClick := @Self.HandleSciMarginClick;
  Sci.OnCharAdded := @Self.HandleSciCharAdded;
  Sci.OnFormatRequest := @Self.HandleSciFormatRequest;
  FTabs[Idx].Editor := Sci;

  if FEditorTabStrip <> nil then
    FEditorTabStrip.AddTab(Title);
  ActivateEditorTab(Idx);
  Result := Idx;
end;

function TMainIdeForm.SaveTab(AIdx: Int32): Boolean;
var
  Dlg: TSaveDialog;
  Path, Txt: string;
begin
  if (AIdx < 0) or (AIdx >= Length(FTabs)) then Exit(False);
  Path := FTabs[AIdx].FilePath;
  if Path = '' then
  begin
    Dlg := TSaveDialog.Create(Self);
    try
      Dlg.Title := 'Save File';
      Dlg.Filter := 'Pascal & Project Files|*.pas;*.pp;*.frm;*.ini;*.rc;*.json|All Files|*.*';
      Dlg.DefaultExt := 'pas';
      if not Dlg.Execute() then Exit(False);
      Path := Dlg.FileName;
    finally
      Dlg.Free();
    end;
    FTabs[AIdx].FilePath := Path;
    FTabs[AIdx].Title := ExtractFileNameOnly(Path);
    FTabs[AIdx].LexerName := DetectLexerForFile(Path);
    if FTabs[AIdx].Editor <> nil then
      FTabs[AIdx].Editor.SetLexerLanguage(FTabs[AIdx].LexerName);
  end;
  if FTabs[AIdx].Editor = nil then Exit(False);
  Txt := FTabs[AIdx].Editor.GetText();
  if not WriteFileUtf8(Path, Txt) then
  begin
    LogLine('Error writing file: ' + Path);
    Exit(False);
  end;
  FTabs[AIdx].Editor.SetSavePoint();
  FTabs[AIdx].IsDirty := False;
  UpdateTabTitle(AIdx);
  RefreshStructureTree(AIdx);
  RefreshBreakpointsList();
  SetStatusReady('Saved: ' + FTabs[AIdx].Title);
  if FSettings.AutoFormatOnSave then
    ActFormatSource(Self);
  Result := True;
end;

procedure TMainIdeForm.CloseTab(AIdx: Int32);
var
  I, NextIdx: Int32;
  ClosedEd: TScintilla;
begin
  if (AIdx < 0) or (AIdx >= Length(FTabs)) then Exit;
  ClosedEd := FTabs[AIdx].Editor;
  if ClosedEd <> nil then
  begin
    ClosedEd.OnModified := nil;
    ClosedEd.OnUpdateUI := nil;
    ClosedEd.OnMarginClick := nil;
    ClosedEd.OnCharAdded := nil;
  end;
  SetLength(FTabs[AIdx].Diags, 0);

  for I := AIdx to Length(FTabs) - 2 do
    FTabs[I] := FTabs[I + 1];
  I := Length(FTabs) - 1;
  FTabs[I].FilePath := '';
  FTabs[I].Title := '';
  FTabs[I].LexerName := '';
  FTabs[I].Editor := nil;
  SetLength(FTabs[I].Diags, 0);
  SetLength(FTabs, I);

  if ClosedEd <> nil then
  begin
    ClosedEd.Parent := nil;
    ClosedEd.Free();
  end;

  if FEditorTabStrip <> nil then
    FEditorTabStrip.RemoveTab(AIdx);

  if Length(FTabs) = 0 then
    NextIdx := -1
  else if AIdx < Int32(Length(FTabs)) then
    NextIdx := AIdx
  else
    NextIdx := Int32(Length(FTabs)) - 1;
  ActivateEditorTab(NextIdx);
end;

function TMainIdeForm.GetBuildMode(): string;
begin
  if (FModeCombo <> nil) and (FModeCombo.ItemIndex = 1) then Exit('debug');
  if (FModeCombo <> nil) and (FModeCombo.ItemIndex = 2) then Exit('fast');
  if (FModeCombo <> nil) and (FModeCombo.ItemIndex = 3) then Exit('release');
  if (FModeCombo <> nil) and (FModeCombo.ItemIndex = 4) then Exit('tiny');
  if (FModeCombo <> nil) and (FModeCombo.ItemIndex = 5) then Exit('all');
  Result := 'minimal';
end;

function TMainIdeForm.BuildActiveUnitPaths(): TStringArray;
var
  I, K, TabIdx: Int32;
  Dir: string;
begin
  SetLength(Result, 0);
  if FProject.Valid then
  begin
    for I := 0 to Length(FProject.UnitPaths) - 1 do
    begin
      K := Length(Result);
      SetLength(Result, K + 1);
      Result[K] := FProject.UnitPaths[I];
    end;
  end;
  TabIdx := CurrentTabIndex();
  if (TabIdx >= 0) and (FTabs[TabIdx].FilePath <> '') then
  begin
    Dir := ExtractFileDir(FTabs[TabIdx].FilePath);
    if Dir <> '' then
    begin
      K := Length(Result);
      SetLength(Result, K + 1);
      Result[K] := Dir;
    end;
  end;
end;

procedure TMainIdeForm.PopulateProblemsFromDiags(const ADiags: TDiagList);
var
  I, Row, ErrCnt: Int32;
  FName, FriendlyMsg: string;
  PSh: TTabSheet;
begin
  FProblemsLv.BeginUpdate();
  try
    FProblemsLv.Clear();
    SetLength(FProblemFiles, Length(ADiags));
    SetLength(FProblemLines, Length(ADiags));
    SetLength(FProblemCols, Length(ADiags));
    ErrCnt := 0;
    FLastProblemCount := Int32(Length(ADiags));
    for I := 0 to Length(ADiags) - 1 do
    begin
      if LowerCase(ADiags[I].Severity) = 'error' then Inc(ErrCnt);
      FProblemFiles[I] := ADiags[I].FilePath;
      FProblemLines[I] := ADiags[I].Line;
      FProblemCols[I] := ADiags[I].Col;
      FName := ExtractFileNameOnly(ADiags[I].FilePath);
      if FName = '' then FName := ADiags[I].UnitName;
      FriendlyMsg := FormatFriendlyCompilerMsg(FSettings.Lang, ADiags[I].Severity, ADiags[I].Kind, ADiags[I].Message);
      Row := FProblemsLv.AddRow(ADiags[I].Severity);
      FProblemsLv.SetSubItem(Row, 1, FName);
      FProblemsLv.SetSubItem(Row, 2, IntToStr(ADiags[I].Line));
      FProblemsLv.SetSubItem(Row, 3, FriendlyMsg);
    end;
    PSh := FBottomTabs.GetPage(1);
    if PSh <> nil then
      PSh.Caption := Tr(FSettings.Lang, 'tab_problems') + ' (' + IntToStr(FLastProblemCount) + ')';
    SetStatusReady(Tr(FSettings.Lang, 'tab_problems') + ': ' + IntToStr(ErrCnt) + ' error, ' +
      IntToStr(FLastProblemCount - ErrCnt) + ' warning');
  finally
    FProblemsLv.EndUpdate();
  end;
end;

procedure TMainIdeForm.PopulateSearchResults(const AMatches: TSearchMatchList);
var
  I, Row: Int32;
begin
  FSearchLv.BeginUpdate();
  try
    FSearchLv.Clear();
    SetLength(FSearchFiles, Length(AMatches));
    SetLength(FSearchLines, Length(AMatches));
    for I := 0 to Length(AMatches) - 1 do
    begin
      FSearchFiles[I] := AMatches[I].FilePath;
      FSearchLines[I] := AMatches[I].Line;
      Row := FSearchLv.AddRow(ExtractFileNameOnly(AMatches[I].FilePath));
      FSearchLv.SetSubItem(Row, 1, IntToStr(AMatches[I].Line));
      FSearchLv.SetSubItem(Row, 2, AMatches[I].Preview);
    end;
    FBottomTabs.ActivePageIndex := 2;
  finally
    FSearchLv.EndUpdate();
  end;
end;

procedure TMainIdeForm.RefreshStructureTree(AIdx: Int32);
var
  Items: TStructList;
  I, K, ParentDepth, ImgIdx: Int32;
  CatNode, NodeH: Pointer;
  LastCat: string;
  StackNodes: array of Pointer;
  StackDepths: array of Int32;
  Src: string;
begin
  if FStructureTree = nil then Exit;
  FStructureTree.Clear();
  SetLength(FStructNodes, 0);
  SetLength(FStructLines, 0);
  if (AIdx < 0) or (AIdx >= Length(FTabs)) or (FTabs[AIdx].Editor = nil) then Exit;
  Src := FTabs[AIdx].Editor.GetText();
  if FTabs[AIdx].IsFrm then
  begin
    ParseFrmStructure(Src, Items);
    SetLength(StackNodes, 0);
    SetLength(StackDepths, 0);
    for I := 0 to Int32(Length(Items)) - 1 do
    begin
      while (Length(StackDepths) > 0) and (StackDepths[Length(StackDepths) - 1] >= Items[I].Depth) do
      begin
        SetLength(StackDepths, Length(StackDepths) - 1);
        SetLength(StackNodes, Length(StackNodes) - 1);
      end;
      if Length(StackNodes) > 0 then
        CatNode := StackNodes[Length(StackNodes) - 1]
      else
        CatNode := nil;
      if Items[I].Depth = 0 then ImgIdx := IMG_FORM
      else ImgIdx := IMG_CONTROL;
      NodeH := FStructureTree.AddChildImage(CatNode, Items[I].Title, ImgIdx);
      if CatNode <> nil then FStructureTree.Expand(CatNode);
      K := Int32(Length(FStructNodes));
      SetLength(FStructNodes, K + 1);
      SetLength(FStructLines, K + 1);
      FStructNodes[K] := NodeH;
      FStructLines[K] := Items[I].Line1;

      ParentDepth := Int32(Length(StackNodes));
      SetLength(StackNodes, ParentDepth + 1);
      SetLength(StackDepths, ParentDepth + 1);
      StackNodes[ParentDepth] := NodeH;
      StackDepths[ParentDepth] := Items[I].Depth;
    end;
    SetLength(StackNodes, 0);
    SetLength(StackDepths, 0);
    Exit;
  end;

  ParsePasStructure(Src, Items);
  LastCat := '';
  CatNode := nil;
  for I := 0 to Int32(Length(Items)) - 1 do
  begin
    if Items[I].Depth = 0 then
    begin
      NodeH := FStructureTree.AddChildImage(nil, Items[I].Title, IMG_CLASS);
      CatNode := NodeH;
      LastCat := Items[I].Category;
    end
    else
    begin
      if (CatNode = nil) or (LastCat <> Items[I].Category) then
      begin
        CatNode := FStructureTree.AddChildImage(nil, Items[I].Category, IMG_FOLDER);
        LastCat := Items[I].Category;
      end;
      if (Items[I].Category = 'Uses') or (Items[I].Category = 'Fields') or (Items[I].Category = 'Types') then
        ImgIdx := IMG_FIELD
      else
        ImgIdx := IMG_METHOD;
      NodeH := FStructureTree.AddChildImage(CatNode, Items[I].Title, ImgIdx);
      FStructureTree.Expand(CatNode);
    end;
    K := Int32(Length(FStructNodes));
    SetLength(FStructNodes, K + 1);
    SetLength(FStructLines, K + 1);
    FStructNodes[K] := NodeH;
    FStructLines[K] := Items[I].Line1;
  end;
end;

procedure TMainIdeForm.RefreshBreakpointsList;
var
  I, J, K, Row: Int32;
  Lines: TInt32Array;
begin
  if FBpLv = nil then Exit;
  FBpLv.BeginUpdate();
  try
    FBpLv.Clear();
    SetLength(FBpFiles, 0);
    SetLength(FBpLines, 0);
    for I := 0 to Int32(Length(FTabs)) - 1 do
    begin
      if (FTabs[I].Editor <> nil) and (FTabs[I].FilePath <> '') then
      begin
        Lines := FTabs[I].Editor.GetBreakpointLines();
        for J := 0 to Int32(Length(Lines)) - 1 do
        begin
          K := Int32(Length(FBpFiles));
          SetLength(FBpFiles, K + 1);
          SetLength(FBpLines, K + 1);
          FBpFiles[K] := FTabs[I].FilePath;
          FBpLines[K] := Lines[J];
          Row := FBpLv.AddRow(ExtractFileNameOnly(FTabs[I].FilePath));
          FBpLv.SetSubItem(Row, 1, IntToStr(Lines[J]));
          FBpLv.SetSubItem(Row, 2, 'Enabled');
        end;
      end;
    end;
  finally
    FBpLv.EndUpdate();
  end;
end;

procedure TMainIdeForm.ApplyDesktopLayout(APreset: Int32);
begin
  if APreset = 1 then
  begin
    if FLayoutCombo <> nil then FLayoutCombo.ItemIndex := 1;
    FLeftPanel.Width := 220;
    FRightPanel.Width := 260;
    FBottomPanel.Height := 240;
    FBottomTabs.ActivePageIndex := 3;
  end
  else if APreset = 2 then
  begin
    if FLayoutCombo <> nil then FLayoutCombo.ItemIndex := 2;
    FLeftPanel.Width := 210;
    FRightPanel.Width := 460;
    FBottomPanel.Height := 120;
    if FApiQueryEdit <> nil then FApiQueryEdit.SetFocus();
  end
  else
  begin
    if FLayoutCombo <> nil then FLayoutCombo.ItemIndex := 0;
    FLeftPanel.Width := 250;
    FRightPanel.Width := 330;
    FBottomPanel.Height := 160;
    FBottomTabs.ActivePageIndex := 0;
  end;
  Realign();
end;

procedure TMainIdeForm.RunDiagnosticsForTab(AIdx: Int32);
var
  SrcPath, TempDir, TempFile, RawLog, Ext: string;
  UnitPaths: TStringArray;
  Diags: TDiagList;
  I: Int32;
  UsedShadow: Boolean;
begin
  if (AIdx < 0) or (AIdx >= Length(FTabs)) then Exit;
  if not FSdk.Valid then Exit;
  if FTabs[AIdx].Editor = nil then Exit;
  if FTabs[AIdx].IsFrm then Exit;
  Ext := ExtractFileExtLower(FTabs[AIdx].FilePath);
  if (Ext <> '.pas') and (Ext <> '.pp') and (Ext <> '') then Exit;

  UnitPaths := BuildActiveUnitPaths();
  UsedShadow := False;
  SrcPath := FTabs[AIdx].FilePath;
  if FTabs[AIdx].IsDirty or (SrcPath = '') then
  begin
    TempDir := PathJoin(GetTempDirPath(), 'blaise_ide_live');
    EnsureDirW(TempDir);
    if SrcPath <> '' then
      TempFile := PathJoin(TempDir, ExtractFileNameOnly(SrcPath))
    else
      TempFile := PathJoin(TempDir, 'live_check.pas');
    WriteFileUtf8(TempFile, FTabs[AIdx].Editor.GetText());
    SrcPath := TempFile;
    UsedShadow := True;
  end;

  CheckFileDiagnostics(FSdk, SrcPath, UnitPaths, Diags, RawLog);
  if UsedShadow and (FTabs[AIdx].FilePath <> '') then
  begin
    for I := 0 to Length(Diags) - 1 do
      if LowerCase(Diags[I].FilePath) = LowerCase(SrcPath) then
        Diags[I].FilePath := FTabs[AIdx].FilePath;
  end;
  if UsedShadow then
    DeleteFilePath(SrcPath);

  FTabs[AIdx].Diags := Diags;
  FTabs[AIdx].Editor.ClearDiagnostics();
  for I := 0 to Length(Diags) - 1 do
    FTabs[AIdx].Editor.AddDiagnosticSquiggle(
      Diags[I].Line, Diags[I].Col, 4, LowerCase(Diags[I].Severity) = 'error');

  if AIdx = CurrentTabIndex() then
    PopulateProblemsFromDiags(Diags);
end;

procedure TMainIdeForm.OpenLocationAndSelect(const APath: string; ALine1, ACol1: Int32);
var
  Idx: Int32;
begin
  if APath <> '' then
    Idx := OpenFileInTab(APath)
  else
    Idx := CurrentTabIndex();
  if (Idx >= 0) and (FTabs[Idx].Editor <> nil) then
  begin
    if ALine1 > 0 then
      FTabs[Idx].Editor.GotoLineCol(ALine1, ACol1);
    FTabs[Idx].Editor.SetFocus();
    UpdateStatusCaret();
  end;
end;

function TMainIdeForm.EnsureProjectLoaded(): Boolean;
var
  Idx: Int32;
  Dir, Cand: string;
begin
  if FProject.Valid and FProject.HasIniFile then Exit(True);
  Idx := CurrentTabIndex();
  if (Idx >= 0) and (FTabs[Idx].FilePath <> '') then
  begin
    Dir := ExtractFileDir(FTabs[Idx].FilePath);
    Cand := PathJoin(Dir, 'project.ini');
    if FileExistsW(Cand) then Exit(OpenProjectIni(Cand));
    Cand := PathJoin(ExtractFileDir(Dir), 'project.ini');
    if FileExistsW(Cand) then Exit(OpenProjectIni(Cand));
  end;
  Result := FProject.Valid and FProject.HasIniFile;
end;

procedure TMainIdeForm.RunBuildAction(const AAction, AModeOverride: string);
var
  OutLog, UseMode, Summary, SingleExe, FlagsStr: string;
  Diags: TDiagList;
  ExitCode, Idx, I: Int32;
  T0: UInt64;
  UnitPaths: TStringArray;
begin
  if not FSdk.Valid then
  begin
    LogLine('Error: Pascal SDK binaries not found.');
    Exit;
  end;
  ActSaveAll(Self);
  UseMode := AModeOverride;
  if UseMode = '' then UseMode := GetBuildMode();
  FlagsStr := DescribeBuildFlags(UseMode);

  FBottomTabs.ActivePageIndex := 0;
  T0 := GetTickCount64();

  if EnsureProjectLoaded() then
  begin
    if FStatusBadge <> nil then begin FStatusBadge.Caption := 'Build'; FStatusBadge.Variant := fvWarning; end;
    if FBuildProgress <> nil then begin FBuildProgress.Position := 35; FBuildProgress.Variant := fvPrimary; end;
    LogLine('=== pbuild ' + AAction + ' [' + UseMode + ']: ' + FProject.Name + ' ===');
    if FSettings.Lang = langVi then
      LogLine('  Mục tiêu: windows-x86_64 | Loại: ' + FProject.ProjType + ' | Cờ: ' + FlagsStr)
    else
      LogLine('  Target: windows-x86_64 | Type: ' + FProject.ProjType + ' | Flags: ' + FlagsStr);
    LogLine('  Main: ' + FProject.MainFile + ' | Unit paths: ' + IntToStr(Length(FProject.UnitPaths)));
    if FProject.OutputFile <> '' then
      LogLine('  Output target: ' + FProject.OutputFile);

    SetStatusReady('Running pbuild ' + AAction + ' [' + UseMode + ']...');
    RunPbuildYield(FSdk, AAction, FProject.IniPath, UseMode, @Self.HandleCompilerYield, OutLog, Diags, ExitCode);
    LogMultiLine(OutLog);
    for I := 0 to Length(Diags) - 1 do
      LogLine('  -> ' + FormatFriendlyCompilerMsg(FSettings.Lang, Diags[I].Severity, Diags[I].Kind, Diags[I].Message));
    Summary := FormatBuildSummary(FSettings.Lang, 'pbuild ' + AAction, FProject.OutputFile,
      ExitCode, Int64(GetTickCount64() - T0), Diags);
    LogLine(Summary);
    PopulateProblemsFromDiags(Diags);
    if FBuildProgress <> nil then FBuildProgress.Position := 100;
    if ExitCode <> 0 then
    begin
      FBottomTabs.ActivePageIndex := 1;
      if FStatusBadge <> nil then begin FStatusBadge.Caption := 'Error'; FStatusBadge.Variant := fvDanger; end;
      if FBuildProgress <> nil then FBuildProgress.Variant := fvDanger;
    end
    else
    begin
      if FStatusBadge <> nil then begin FStatusBadge.Caption := 'OK'; FStatusBadge.Variant := fvSuccess; end;
      if FBuildProgress <> nil then FBuildProgress.Variant := fvSuccess;
    end;
    SetStatusReady(Summary);
    Exit;
  end;

  { Single-file fallback when no project.ini is loaded }
  Idx := CurrentTabIndex();
  if (Idx < 0) or (FTabs[Idx].FilePath = '') then
  begin
    ActOpenProject(Self);
    Exit;
  end;
  UnitPaths := BuildActiveUnitPaths();
  LogLine('=== pascal.exe [' + UseMode + ']: ' + FTabs[Idx].Title + ' ===');
  if FSettings.Lang = langVi then
    LogLine('  Mục tiêu: windows-x86_64 | Cờ: ' + FlagsStr + ' | Unit paths: ' + IntToStr(Length(UnitPaths)))
  else
    LogLine('  Target: windows-x86_64 | Flags: ' + FlagsStr + ' | Unit paths: ' + IntToStr(Length(UnitPaths)));
  LogLine('  Source: ' + FTabs[Idx].FilePath);

  CompileSingleFile(FSdk, FTabs[Idx].FilePath, UnitPaths, UseMode,
    @Self.HandleCompilerYield, SingleExe, OutLog, Diags, ExitCode);
  LogMultiLine(OutLog);
  for I := 0 to Length(Diags) - 1 do
    LogLine('  -> ' + FormatFriendlyCompilerMsg(FSettings.Lang, Diags[I].Severity, Diags[I].Kind, Diags[I].Message));
  Summary := FormatBuildSummary(FSettings.Lang, AAction, SingleExe,
    ExitCode, Int64(GetTickCount64() - T0), Diags);
  LogLine(Summary);
  PopulateProblemsFromDiags(Diags);
  if (ExitCode = 0) and (AAction = 'run') and (SingleExe <> '') and FileExistsW(SingleExe) then
    LaunchDetached(SingleExe, '', ExtractFileDir(SingleExe));
  if ExitCode <> 0 then FBottomTabs.ActivePageIndex := 1;
  SetStatusReady(Summary);
end;

procedure TMainIdeForm.TriggerAutoComplete(ATabIdx: Int32);
var
  Sci: TScintilla;
  Prefix, ItemsStr, SrcPath: string;
  SPos, EPos: Int32;
begin
  if (ATabIdx < 0) or (ATabIdx >= Length(FTabs)) then Exit;
  if not FSdk.Valid then Exit;
  Sci := FTabs[ATabIdx].Editor;
  if (Sci = nil) or FTabs[ATabIdx].IsFrm then Exit;

  Prefix := Sci.WordAtCaret(SPos, EPos);
  SrcPath := FTabs[ATabIdx].FilePath;
  ItemsStr := CollectCompletions(FSdk, SrcPath, BuildActiveUnitPaths(), Prefix);
  if ItemsStr <> '' then
    Sci.ShowAutoComplete(Length(Prefix), ItemsStr);
end;

procedure TMainIdeForm.SyncDapBreakpoints;
var
  I, J, K, M: Int32;
  Lines: TInt32Array;
  Conds: TStringArray;
begin
  if (FDap = nil) or (not FDap.IsActive()) then Exit;
  for I := 0 to Length(FTabs) - 1 do
  begin
    if (FTabs[I].Editor <> nil) and (FTabs[I].FilePath <> '') then
    begin
      Lines := FTabs[I].Editor.GetBreakpointLines();
      if Length(Lines) > 0 then
      begin
        SetLength(Conds, Length(Lines));
        for J := 0 to Length(Lines) - 1 do
        begin
          Conds[J] := '';
          for K := 0 to Length(FBpCondMapFile) - 1 do
            if (FBpCondMapFile[K] = FTabs[I].FilePath) and (FBpCondMapLine[K] = Lines[J]) then
          begin
            Conds[J] := FBpCondMapCond[K];
            Break;
          end;
        end;
        FDap.SetBreakpoints(FTabs[I].FilePath, Lines, Conds);
        if FDap.LastBpSummary <> '' then
          LogLine('[Debug] Breakpoint (' + ExtractFileNameOnly(FTabs[I].FilePath) + '): ' + FDap.LastBpSummary);
      end;
    end;
  end;
end;

function TMainIdeForm.HasAnyBreakpoints(): Boolean;
var
  I: Int32;
  Lines: TInt32Array;
begin
  for I := 0 to Length(FTabs) - 1 do
  begin
    if (FTabs[I].Editor <> nil) and (FTabs[I].FilePath <> '') then
    begin
      Lines := FTabs[I].Editor.GetBreakpointLines();
      if Length(Lines) > 0 then Exit(True);
    end;
  end;
  Result := False;
end;

procedure TMainIdeForm.ClearExecLineInEditors;
var
  I: Int32;
begin
  for I := 0 to Length(FTabs) - 1 do
    if FTabs[I].Editor <> nil then
      FTabs[I].Editor.ClearCurrentExecLine();
  FLastExecFile := '';
  FLastExecLine := 0;
end;

procedure TMainIdeForm.SetExecLineInFile(const AFilePath: string; ALine1: Int32);
var
  Idx: Int32;
begin
  ClearExecLineInEditors();
  if ALine1 <= 0 then Exit;
  if FileExistsW(AFilePath) then
  begin
    Idx := OpenFileInTab(AFilePath);
    if (Idx >= 0) and (FTabs[Idx].Editor <> nil) then
    begin
      FTabs[Idx].Editor.SetCurrentExecLine(ALine1);
      FTabs[Idx].Editor.GotoLineCol(ALine1, 1);
      FLastExecFile := AFilePath;
      FLastExecLine := ALine1;
    end;
  end;
end;

procedure TMainIdeForm.UpdateDebuggerViews;
var
  Frames: TDapFrameList;
  Vars: TDapVarList;
  I, Row: Int32;
  LocStr: string;
begin
  if (FDap = nil) or (not FDap.IsActive()) or (not FDap.IsPaused()) then
  begin
    UpdateDebugUiState();
    Exit;
  end;
  if FDap.QueryStackTrace(Frames) then
  begin
    FStackLv.BeginUpdate();
    try
      FStackLv.Clear();
      for I := 0 to Length(Frames) - 1 do
      begin
        Row := FStackLv.AddRow(IntToStr(Frames[I].Id));
        FStackLv.SetSubItem(Row, 1, Frames[I].FuncName);
        if Frames[I].Line > 0 then
          FStackLv.SetSubItem(Row, 2, ExtractFileNameOnly(Frames[I].FilePath) + ':' + IntToStr(Frames[I].Line))
        else
          FStackLv.SetSubItem(Row, 2, Frames[I].AddrHex);
      end;
    finally
      FStackLv.EndUpdate();
    end;
    if Length(Frames) > 0 then
    begin
      FCurrentDebugFrameId := Frames[0].Id;
      if (Frames[0].FilePath <> '') and (Frames[0].Line > 0) then
      begin
        LocStr := ExtractFileNameOnly(Frames[0].FilePath) + ':' + IntToStr(Frames[0].Line) +
          ' (' + Frames[0].FuncName + ')';
        SetExecLineInFile(Frames[0].FilePath, Frames[0].Line);
      end
      else
      begin
        LocStr := Frames[0].FuncName + ' @ ' + Frames[0].AddrHex + ' (no source line)';
        ClearExecLineInEditors();
      end;

      if LocStr <> FCurrentDebugLoc then
      begin
        FCurrentDebugLoc := LocStr;
        if FSettings.Lang = langVi then
          LogLine('[Debug] Đang dừng tại: ' + LocStr + ' [' + FDap.StoppedReason + ']')
        else
          LogLine('[Debug] Paused at: ' + LocStr + ' [' + FDap.StoppedReason + ']');
        if Frames[0].Line <= 0 then
        begin
          if FSettings.Lang = langVi then
            LogLine('  -> Đang ở mã hệ thống/thư viện ngoài mã nguồn Pascal. Đặt breakpoint (F8) và nhấn F5 để chạy tiếp tới code của bạn.')
          else
            LogLine('  -> Paused outside user Pascal OPDF source. Set a breakpoint (F8) and press F5 to continue to your code.');
        end;
        SetStatusReady(LocStr);
      end;

      FVarsEditor.RowCount := 1;
      if FDap.QueryVariables(Frames[0].Id, Vars) and (Length(Vars) > 0) then
      begin
        for I := 0 to Length(Vars) - 1 do
          FVarsEditor.InsertRow(Vars[I].VarName + ' [' + Vars[I].ScopeName + ']',
            Vars[I].VarValue + ' : ' + Vars[I].VarType);
      end
      else
      begin
        if FSettings.Lang = langVi then
          FVarsEditor.InsertRow('(biến cục bộ)', '(không có biến ở khung lệnh hiện tại)')
        else
          FVarsEditor.InsertRow('(locals)', '(no variables in current scope)');
      end;
      UpdateWatchPanel();
    end;
  end;
  UpdateDebugUiState();
end;

{ Events }

procedure TMainIdeForm.HandleFormResize(Sender: TObject);
begin
  Realign();
end;

procedure TMainIdeForm.ExecuteCommand(const AId: string);
var
  Cmd: TCommand;
begin
  if CommandRegistry.Get(AId, Cmd) and (Cmd.Callback <> nil) then
    Cmd.Callback(Self);
end;

procedure TMainIdeForm.ActCommandPalette(Sender: TObject);
var
  Id: string;
begin
  Id := ShowCommandPalette(Self);
  if Id <> '' then
    ExecuteCommand(Id);
end;

procedure TMainIdeForm.HandleFormKeyDown(Sender: TObject; var Key: UInt16; Shift: TShiftState);
var
  Sc: string;
  CmdId: string;
begin
  { Enforce user-saved keybindings from FSettings.Keybindings before
    hardcoded shortcuts, so custom bindings take precedence. }
  Sc := KeyToShortcutString(Key, Shift);
  if Sc <> '' then
  begin
    CmdId := FindCommandByShortcut(Sc);
    if CmdId <> '' then
    begin
      ExecuteCommand(CmdId);
      Key := 0;
      Exit;
    end;
  end;

  if (ssCtrl in Shift) and (ssShift in Shift) and (Key = Ord('P')) then
  begin
    ExecuteCommand('palette.show');
    Key := 0;
    Exit;
  end;
  if FCtrlKPending then
  begin
    FCtrlKPending := False;
    if Key = Ord('F') then
    begin
      ActFormatSelection(Sender);
      Key := 0;
      Exit;
    end;
    Key := 0;
    Exit;
  end;
  if ssCtrl in Shift then
  begin
    if (ssShift in Shift) and (Key = Ord('N')) then begin ActNewProjectWizard(Sender); Key := 0; Exit; end;
    if Key = Ord('N') then begin ActNewFile(Sender); Key := 0; Exit; end;
    if Key = Ord('S') then begin ActSaveFile(Sender); Key := 0; Exit; end;
    if Key = Ord('C') then begin ActCopy(Sender); Key := 0; Exit; end;
    if Key = Ord('X') then begin ActCut(Sender); Key := 0; Exit; end;
    if Key = Ord('V') then begin ActPaste(Sender); Key := 0; Exit; end;
    if Key = Ord('A') then begin ActSelectAll(Sender); Key := 0; Exit; end;
    if Key = Ord('O') then begin ActOpenFile(Sender); Key := 0; Exit; end;
    if Key = Ord('W') then begin ActCloseTab(Sender); Key := 0; Exit; end;
    if Key = Ord('F') then begin ActFind(Sender); Key := 0; Exit; end;
    if Key = Ord('H') then begin ActReplace(Sender); Key := 0; Exit; end;
    if Key = Ord('G') then begin ActGotoLine(Sender); Key := 0; Exit; end;
    if Key = VK_SPACE_KEY then begin ActAutoComplete(Sender); Key := 0; Exit; end;
    if (ssShift in Shift) and (ssAlt in Shift) and (Key = Ord('F')) then
    begin
      ActFormatSource(Sender);
      Key := 0;
      Exit;
    end;
    if (ssCtrl in Shift) and (Key = Ord('K')) then
    begin
      FCtrlKPending := True;
      Key := 0;
      Exit;
    end;
    if Key = VK_F2_KEY then begin ActDebugStop(Sender); Key := 0; Exit; end;
    if Key = VK_F9_KEY then begin ActBuildProject(Sender); Key := 0; Exit; end;
    if Key = VK_F12_KEY then begin ActViewUnits(Sender); Key := 0; Exit; end;
  end;
  if Key = VK_F1_KEY then begin ActExplainProblem(Sender); Key := 0; Exit; end;
  if Key = VK_F5_KEY then begin ActDebugToggleBreakpoint(Sender); Key := 0; Exit; end;
  if Key = VK_F6_KEY then begin ActDebugPause(Sender); Key := 0; Exit; end;
  if Key = VK_F7_KEY then
  begin
    if (FDap <> nil) and FDap.IsActive() and FDap.IsPaused() then ActDebugStepInto(Sender)
    else ActCheckSyntax(Sender);
    Key := 0; Exit;
  end;
  if Key = VK_F8_KEY then
  begin
    if ssShift in Shift then ActDebugStepOut(Sender) else ActDebugStepOver(Sender);
    Key := 0; Exit;
  end;
  if Key = VK_F9_KEY then
  begin
    if HasAnyBreakpoints() or (GetBuildMode() = 'debug') then ActDebugStartOrContinue(Sender)
    else ActRunProject(Sender);
    Key := 0; Exit;
  end;
  if Key = VK_F10_KEY then begin ActDebugStepOver(Sender); Key := 0; Exit; end;
  if Key = VK_F11_KEY then
  begin
    if ssShift in Shift then ActDebugStepOut(Sender) else ActDebugStepInto(Sender);
    Key := 0; Exit;
  end;
  if Key = VK_F12_KEY then
  begin
    if ssShift in Shift then ActViewForms(Sender) else ActToggleFormUnit(Sender);
    Key := 0; Exit;
  end;
end;

procedure TMainIdeForm.HandleFormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  if FDap <> nil then FDap.Disconnect();
  SaveIdeSettings(FSettingsPath, FSettings);
  CanClose := True;
end;

procedure TMainIdeForm.HandleUiPump(Sender: TObject);
begin
  if Application <> nil then
    Application.ProcessMessages();
end;

procedure TMainIdeForm.HandleCompilerYield;
begin
  if Application <> nil then
    Application.ProcessMessages();
end;

procedure TMainIdeForm.HandleToolbarHoverHint(Sender: TObject; const AHint: string);
begin
  if AHint <> '' then SetStatusReady(AHint)
  else SetStatusReady(Tr(FSettings.Lang, 'lbl_ready'));
end;

procedure TMainIdeForm.HandleIdleTimer(Sender: TObject);
var
  Idx, I: Int32;
  OutStr: string;
  WasPaused: Boolean;
begin
  if FDiagTicks > 0 then
  begin
    Dec(FDiagTicks);
    if FDiagTicks = 0 then
    begin
      Idx := CurrentTabIndex();
      if Idx >= 0 then
        RunDiagnosticsForTab(Idx);
    end;
  end;

  if FDapPolling then
  begin
    if (FDap = nil) or (not FDap.IsActive()) then
    begin
      FDapPolling := False;
      FCurrentDebugLoc := '';
      FCurrentDebugFrameId := 0;
      ClearExecLineInEditors();
      UpdateDebugUiState();
      SetStatusReady('Debug session ended');
    end
    else
    begin
      WasPaused := FDap.IsPaused();
      FDap.PollEvents();
      OutStr := FDap.ConsumeOutput();
      if OutStr <> '' then LogMultiLine('[DAP] ' + OutStr);
      if FDap.IsActive() and FDap.IsPaused() and (not WasPaused) then
      begin
        UpdateDebuggerViews();
      end
      else if not FDap.IsActive() then
      begin
        FDapPolling := False;
        FCurrentDebugLoc := '';
        FCurrentDebugFrameId := 0;
        ClearExecLineInEditors();
        UpdateDebugUiState();
        LogLine('[Debug] Target exited.');
        SetStatusReady('Debug target exited');
      end;
    end;
  end;

  if (FDiagTicks <= 0) and (not FDapPolling) and (FIdleTimer <> nil) then
    FIdleTimer.Enabled := False;

  { Periodic auto-save of dirty buffers }
  if FSettings.AutoSaveInterval > 0 then
  begin
    Inc(FAutoSaveTicks);
    if FAutoSaveTicks >= FSettings.AutoSaveInterval * 12 then { timer ticks ~80ms }
    begin
      FAutoSaveTicks := 0;
      for I := 0 to Length(FTabs) - 1 do
        if FTabs[I].IsDirty and (FTabs[I].FilePath <> '') then
          SaveTab(I);
    end;
  end;
end;

procedure TMainIdeForm.HandleEditorTabSelect(Sender: TObject; AIndex: Int32);
begin
  ActivateEditorTab(AIndex);
end;

procedure TMainIdeForm.HandleEditorTabClose(Sender: TObject; AIndex: Int32);
var
  Msg, Cap: string;
  WM, WC: TWideBuf;
  Resp: Int32;
begin
  if (AIndex < 0) or (AIndex >= Int32(Length(FTabs))) then Exit;
  if FTabs[AIndex].IsDirty and (not CmdLineHasArg('--test')) then
  begin
    if FSettings.Lang = langVi then
    begin
      Msg := 'Tệp "' + FTabs[AIndex].Title + '" có thay đổi chưa lưu. Lưu trước khi đóng tab?';
      Cap := 'Đóng tab';
    end
    else
    begin
      Msg := 'Save changes to "' + FTabs[AIndex].Title + '" before closing?';
      Cap := 'Close Tab';
    end;
    WM := Utf8ToWide(Msg);
    WC := Utf8ToWide(Cap);
    Resp := MessageBoxW(HandleNeeded(), WidePtr(WM), WidePtr(WC), MB_YESNOCANCEL or MB_ICONQUESTION);
    if Resp = IDCANCEL then Exit;
    if Resp = IDYES then
    begin
      if not SaveTab(AIndex) then Exit;
    end;
  end;
  CloseTab(AIndex);
end;

procedure TMainIdeForm.HandleSciModified(Sender: TObject);
var
  Idx: Int32;
begin
  Idx := CurrentTabIndex();
  if (Idx >= 0) and (Idx < Length(FTabs)) then
  begin
    if not FTabs[Idx].IsDirty then
    begin
      FTabs[Idx].IsDirty := True;
      UpdateTabTitle(Idx);
    end;
    if (not FTabs[Idx].IsFrm) and FSettings.AutoCheck and (FIdleTimer <> nil) then
    begin
      FDiagTicks := 10;
      FIdleTimer.Enabled := True;
    end;
  end;
end;

procedure TMainIdeForm.HandleSciUpdateUI(Sender: TObject);
begin
  UpdateStatusCaret();
end;

procedure TMainIdeForm.HandleSciMarginClick(Sender: TObject; ALine1Based, AMargin: Int32);
var
  Idx, K, M: Int32;
  Sci: TScintilla;
  OnNow: Boolean;
begin
  Idx := CurrentTabIndex();
  if (Idx < 0) or (FTabs[Idx].Editor = nil) then Exit;
  Sci := FTabs[Idx].Editor;
  if AMargin = 1 then
  begin
    OnNow := Sci.ToggleBreakpoint(ALine1Based);
    if OnNow then
    begin
      SetStatusReady('Breakpoint ON @ line ' + IntToStr(ALine1Based));
      M := -1;
      for K := 0 to Length(FBpCondMapFile) - 1 do
        if (FBpCondMapFile[K] = FTabs[Idx].FilePath) and (FBpCondMapLine[K] = ALine1Based) then
      begin
        M := K;
        Break;
      end;
      FBpCondTmp := '';
      if M >= 0 then FBpCondTmp := FBpCondMapCond[M];
      if not InputQuery(Tr(FSettings.Lang, 'dbg_cond_bp'), 'Condition (optional):', FBpCondTmp) then
        FBpCondTmp := '';
      if M >= 0 then
      begin
        FBpCondMapCond[M] := FBpCondTmp;
      end
      else if FBpCondTmp <> '' then
      begin
        M := Int32(Length(FBpCondMapFile));
        SetLength(FBpCondMapFile, M + 1);
        SetLength(FBpCondMapLine, M + 1);
        SetLength(FBpCondMapCond, M + 1);
        FBpCondMapFile[M] := FTabs[Idx].FilePath;
        FBpCondMapLine[M] := ALine1Based;
        FBpCondMapCond[M] := FBpCondTmp;
      end;
    end
    else
    begin
      SetStatusReady('Breakpoint OFF @ line ' + IntToStr(ALine1Based));
    end;
    RefreshBreakpointsList();
    SyncDapBreakpoints();
  end;
end;

procedure TMainIdeForm.HandleSciCharAdded(Sender: TObject; ACh: Int32);
var
  Idx: Int32;
begin
  if ACh = Ord('.') then
  begin
    Idx := CurrentTabIndex();
    if Idx >= 0 then
      TriggerAutoComplete(Idx);
  end;
end;

procedure TMainIdeForm.HandleSciFormatRequest(Sender: TObject; ALine1: Int32);
var
  Idx: Int32;
  Src, Fmt: string;
  Ed: TScintilla;
  LineStart, LineEnd: Int32;
begin
  Idx := CurrentTabIndex();
  if (Idx < 0) or (FTabs[Idx].Editor = nil) then Exit;
  Ed := FTabs[Idx].Editor;
  Src := Ed.GetLineText(ALine1);
  if Trim(Src) = '' then Exit;
  if not RunPasFmtStdin(FSdk, Src, Fmt) then Exit;
  { Replace the current line text with the formatted line }
  LineStart := Int32(Ed.Sci(SCI_POSITIONFROMLINE, UInt64(ALine1 - 1), 0));
  LineEnd := Int32(Ed.Sci(SCI_GETLINEENDPOSITION, UInt64(ALine1 - 1), 0));
  Ed.Sci(SCI_SETSEL, UInt64(LineStart), LineEnd);
  Ed.ReplaceSelectedText(Fmt);
end;

procedure TMainIdeForm.ActToggleBreadcrumbs(Sender: TObject);
begin
  if FBreadcrumbsHost = nil then Exit;
  FBreadcrumbsHost.Visible := not FBreadcrumbsHost.Visible;
  if FBreadcrumbsHost.Visible then RebuildBreadcrumbs();
end;

{ ============ Phase 5: Breadcrumbs ============ }

procedure TMainIdeForm.BuildBreadcrumbs(AIdx: Int32);
begin
  RebuildBreadcrumbs();
end;

procedure TMainIdeForm.RebuildBreadcrumbs();
var
  TabIdx: Int32;
  Sci: TScintilla;
  Items: TStructList;
  I, K, X, BtnW: Int32;
  Btn: Pointer;
  Lbl: string;
begin
  if FBreadcrumbsHost = nil then Exit;
  TabIdx := CurrentTabIndex();
  if (TabIdx < 0) or (TabIdx >= Int32(Length(FTabs))) or (FTabs[TabIdx].Editor = nil) then
  begin
    FBreadcrumbsHost.Visible := False;
    Exit;
  end;
  Sci := FTabs[TabIdx].Editor;

  { Clear existing buttons }
  for I := 0 to Int32(Length(FBreadcrumbsBtns)) - 1 do
  begin
    Btn := FBreadcrumbsBtns[I];
    if Btn <> nil then TWinControl(Btn).Free();
  end;
  SetLength(FBreadcrumbsBtns, 0);
  SetLength(FBreadcrumbsLines, 0);

  if FTabs[TabIdx].IsFrm then
  begin
    FBreadcrumbsHost.Visible := False;
    Exit;
  end;

  ParsePasStructure(Sci.GetText(), Items);
  if Length(Items) = 0 then
  begin
    FBreadcrumbsHost.Visible := False;
    Exit;
  end;

  FBreadcrumbsHost.Visible := True;
  FBreadcrumbsHost.Height := 22;
  X := 6;

  for I := 0 to Int32(Length(Items)) - 1 do
  begin
    Lbl := Items[I].Title;
    if Lbl = '' then Lbl := Items[I].Category;

    Btn := TButton.Create(Self);
    TButton(Btn).Parent := FBreadcrumbsHost;
    BtnW := Length(Lbl) * 7 + 14;
    if BtnW > 160 then BtnW := 160;
    TButton(Btn).SetBounds(X, 2, BtnW, 18);
    TButton(Btn).Caption := Lbl;
    TButton(Btn).Font.Size := 8;
    TButton(Btn).OnClick := @Self.BreadcrumbsBtnClick;
    X := X + TButton(Btn).Width + 4;

    K := Length(FBreadcrumbsBtns);
    SetLength(FBreadcrumbsBtns, K + 1);
    SetLength(FBreadcrumbsLines, K + 1);
    FBreadcrumbsBtns[K] := Btn;
    FBreadcrumbsLines[K] := Items[I].Line1;
  end;
  SetLength(Items, 0);
end;

procedure TMainIdeForm.BreadcrumbsBtnClick(Sender: TObject);
var
  TabIdx: Int32;
  Sci: TScintilla;
  I: Int32;
begin
  if Sender = nil then Exit;
  TabIdx := CurrentTabIndex();
  if (TabIdx < 0) or (TabIdx >= Int32(Length(FTabs))) then Exit;
  Sci := FTabs[TabIdx].Editor;
  if Sci = nil then Exit;

  for I := 0 to Int32(Length(FBreadcrumbsBtns)) - 1 do
    if FBreadcrumbsBtns[I] = Sender then
  begin
    Sci.GotoLineCol(FBreadcrumbsLines[I], 1);
    Sci.SetFocus();
    Exit;
  end;
end;

procedure TMainIdeForm.HandleTreeDblClick(Sender: TObject);
var
  Sel: Pointer;
  I: Int32;
begin
  Sel := FProjectTree.Selected;
  if Sel = nil then Exit;
  for I := 0 to Length(FTreeNodes) - 1 do
    if (FTreeNodes[I] = Sel) and (FTreePaths[I] <> '') then
  begin
    OpenFileInTab(FTreePaths[I]);
    Exit;
  end;
end;

procedure TMainIdeForm.HandleProblemsDblClick(Sender: TObject);
var
  R: Int32;
begin
  R := FProblemsLv.SelectedIndex;
  if (R < 0) or (R >= Length(FProblemFiles)) then Exit;
  OpenLocationAndSelect(FProblemFiles[R], FProblemLines[R], FProblemCols[R]);
end;

procedure TMainIdeForm.HandleSearchDblClick(Sender: TObject);
var
  R: Int32;
begin
  R := FSearchLv.SelectedIndex;
  if (R < 0) or (R >= Length(FSearchFiles)) then Exit;
  OpenLocationAndSelect(FSearchFiles[R], FSearchLines[R], 1);
end;

procedure TMainIdeForm.HandleApiQueryKeyDown(Sender: TObject; var Key: UInt16; Shift: TShiftState);
begin
  if Key = 13 then
  begin
    Key := 0;
    ActSearchApi(Sender);
  end;
end;

procedure TMainIdeForm.ShowHtmlDocContent(const APath, AHtml: string;
  APushHistory, ASwitchTab: Boolean; const AFocusSymbol: string = '');
var
  N: Int32;
  IsDark: Boolean;
begin
  if APushHistory and (FCurrentDocPath <> '') and (FCurrentDocPath <> APath) then
  begin
    N := Int32(Length(FDocHistory));
    SetLength(FDocHistory, N + 1);
    FDocHistory[N] := FCurrentDocPath;
  end;
  FCurrentDocPath := APath;
  FCurrentDocHtml := AHtml;
  FCurrentDocFocus := AFocusSymbol;
  IsDark := (FSettings.Theme = etDark);
  if FApiHtmlViewer <> nil then
    RenderHtmlDocToRichEdit(FApiHtmlViewer, AHtml, IsDark, AFocusSymbol);
  if ASwitchTab and (FApiDetailTabs <> nil) then
    FApiDetailTabs.ActivePageIndex := 1;
end;

procedure TMainIdeForm.OpenSdkHtmlDocFile(const AFileName: string);
var
  FullPath, HtmlTxt: string;
begin
  if (not FSdk.Valid) or (FSdk.DocsHtmlDir = '') then Exit;
  FullPath := PathJoin(FSdk.DocsHtmlDir, AFileName);
  if FileExistsW(FullPath) and ReadFileUtf8(FullPath, HtmlTxt) then
  begin
    if (FRightPanel <> nil) and (FRightPanel.Width < 350) then
    begin
      FRightPanel.Width := 350;
      Realign();
    end;
    ShowHtmlDocContent(FullPath, HtmlTxt, True, True);
    SetStatusReady('Docs: ' + AFileName);
  end
  else
  begin
    HtmlTxt := '<html><body><h1>' + AFileName + '</h1><p>File not found in ' +
      FSdk.DocsHtmlDir + '</p></body></html>';
    ShowHtmlDocContent('', HtmlTxt, False, True);
    SetStatusReady('Doc file missing: ' + AFileName);
  end;
end;

procedure TMainIdeForm.ActApiDocHome(Sender: TObject);
begin
  OpenSdkHtmlDocFile('index.html');
end;

procedure TMainIdeForm.ActApiDocBack(Sender: TObject);
var
  N: Int32;
  PrevPath, HtmlTxt: string;
begin
  N := Int32(Length(FDocHistory));
  if N <= 0 then Exit;
  PrevPath := FDocHistory[N - 1];
  SetLength(FDocHistory, N - 1);
  if (PrevPath <> '') and FileExistsW(PrevPath) and ReadFileUtf8(PrevPath, HtmlTxt) then
  begin
    ShowHtmlDocContent(PrevPath, HtmlTxt, False, True);
    SetStatusReady('Docs Back: ' + ExtractFileNameOnly(PrevPath));
  end;
end;

procedure TMainIdeForm.ActApiDocOpenExternal(Sender: TObject);
var
  TmpHtml: string;
begin
  if (FCurrentDocPath <> '') and FileExistsW(FCurrentDocPath) then
  begin
    ShellOpen(FCurrentDocPath);
    Exit;
  end;
  if FCurrentDocHtml <> '' then
  begin
    TmpHtml := PathJoin(GetTempDirPath(), 'blaise_ide_doc_preview.html');
    WriteFileUtf8(TmpHtml, FCurrentDocHtml);
    ShellOpen(TmpHtml);
    Exit;
  end;
  OpenSdkHtmlDocFile('index.html');
  if (FCurrentDocPath <> '') and FileExistsW(FCurrentDocPath) then
    ShellOpen(FCurrentDocPath);
end;

procedure TMainIdeForm.ActOpenDocsErrors(Sender: TObject); begin OpenSdkHtmlDocFile('errors.html'); end;
procedure TMainIdeForm.ActOpenDocsDebug(Sender: TObject); begin OpenSdkHtmlDocFile('debug.html'); end;
procedure TMainIdeForm.ActOpenDocsDelphi(Sender: TObject); begin OpenSdkHtmlDocFile('delphi.html'); end;

procedure TMainIdeForm.HandleApiSelect(Sender: TObject);
var
  R, I, DotP, MatchLine: Int32;
  DetailTxt, HtmlPath, HtmlTxt, SymNeedle, LineLow: string;
  Lines: TStringArray;
begin
  if (FApiLv = nil) or (FApiDetailSci = nil) then Exit;
  R := FApiLv.SelectedIndex;
  if (R < 0) or (R >= Int32(Length(FApiUnits))) or (R >= Int32(Length(FApiLibs))) then Exit;

  if QueryLibInfoUnit(FSdk, FApiLibs[R], FApiUnits[R], DetailTxt) then
  begin
    FApiDetailSci.LoadReadOnlyText(DetailTxt);
    SymNeedle := FApiSymbols[R];
    DotP := Pos('.', SymNeedle);
    if DotP >= 0 then
      SymNeedle := Copy(SymNeedle, DotP + 1, Length(SymNeedle) - DotP - 1);
    SymNeedle := LowerAsciiStr(Trim(SymNeedle));
    if SymNeedle <> '' then
    begin
      SplitLines(DetailTxt, Lines);
      MatchLine := 1;
      for I := 0 to Int32(Length(Lines)) - 1 do
      begin
        LineLow := LowerAsciiStr(Lines[I]);
        if (Pos(SymNeedle, LineLow) >= 0) and (Pos('unit ', Trim(LineLow)) <> 0) then
        begin
          MatchLine := I + 1;
          Break;
        end;
      end;
      FApiDetailSci.GotoLineCol(MatchLine, 1);
    end;
    SetStatusReady(FApiLibs[R] + ' -> ' + FApiUnits[R] + ' (' + FApiSymbols[R] + ')');
  end
  else
  begin
    if (R < Int32(Length(FApiSigs))) and (FApiSigs[R] <> '') then
      FApiDetailSci.LoadReadOnlyText('// ' + FApiLibs[R] + ' / ' + FApiUnits[R] + #10 + FApiSigs[R])
    else
      FApiDetailSci.LoadReadOnlyText(FApiLibs[R] + ' / ' + FApiUnits[R] + ' :: ' + FApiSymbols[R]);
  end;

  HtmlPath := '';
  if R < Int32(Length(FApiHtmlFiles)) then HtmlPath := FApiHtmlFiles[R];
  if QueryLibInfoUnitHtml(FSdk, FApiLibs[R], FApiUnits[R], HtmlPath, HtmlPath, HtmlTxt) then
    ShowHtmlDocContent(HtmlPath, HtmlTxt, True, False, FApiSymbols[R])
  else if DetailTxt <> '' then
    ShowHtmlDocContent('', '<html><body><h1>' + FApiUnits[R] + '</h1><pre><code>' +
      DetailTxt + '</code></pre></body></html>', False, False, FApiSymbols[R]);
end;

procedure TMainIdeForm.HandleApiDblClick(Sender: TObject);
var
  R, Idx: Int32;
begin
  R := FApiLv.SelectedIndex;
  Idx := CurrentTabIndex();
  if (R < 0) or (R >= Int32(Length(FApiSymbols))) or (Idx < 0) or (FTabs[Idx].Editor = nil) then Exit;
  FTabs[Idx].Editor.ReplaceSelection(FApiSymbols[R]);
  FTabs[Idx].Editor.SetFocus();
  SetStatusReady('Inserted symbol: ' + FApiSymbols[R]);
end;

procedure TMainIdeForm.ActAddApiUses(Sender: TObject);
var
  R, Idx, UsesPos, SemiPos: Int32;
  UnitNameStr, Txt, UsesClause, NewTxt: string;
begin
  R := FApiLv.SelectedIndex;
  Idx := CurrentTabIndex();
  if (R < 0) or (R >= Int32(Length(FApiUnits))) or (Idx < 0) or (FTabs[Idx].Editor = nil) then Exit;
  UnitNameStr := Trim(FApiUnits[R]);
  if UnitNameStr = '' then Exit;
  Txt := FTabs[Idx].Editor.GetText();
  if Pos(LowerCase(UnitNameStr), LowerCase(Txt)) >= 0 then
  begin
    UsesPos := Pos('uses', LowerCase(Txt));
    if UsesPos >= 0 then
    begin
      SemiPos := Pos(';', Copy(Txt, UsesPos, Length(Txt) - UsesPos));
      if SemiPos >= 0 then
      begin
        UsesClause := Copy(Txt, UsesPos, SemiPos + 1);
        if Pos(LowerCase(UnitNameStr), LowerCase(UsesClause)) >= 0 then
        begin
          SetStatusReady('Unit already in uses: ' + UnitNameStr);
          Exit;
        end;
      end;
    end;
  end;
  UsesPos := Pos('uses', LowerCase(Txt));
  if UsesPos >= 0 then
  begin
    SemiPos := Pos(';', Copy(Txt, UsesPos, Length(Txt) - UsesPos));
    if SemiPos >= 0 then
    begin
      NewTxt := Copy(Txt, 0, UsesPos + SemiPos) + ', ' + UnitNameStr +
        Copy(Txt, UsesPos + SemiPos, Length(Txt) - (UsesPos + SemiPos));
      FTabs[Idx].Editor.LoadText(NewTxt);
      FTabs[Idx].IsDirty := True;
      UpdateTabTitle(Idx);
      SetStatusReady('Added to uses: ' + UnitNameStr);
      Exit;
    end;
  end;
  SetStatusReady('Open a .pas file with a "uses" section to add ' + UnitNameStr);
end;

procedure TMainIdeForm.HandleStackDblClick(Sender: TObject);
var
  R: Int32;
  Frames: TDapFrameList;
  Vars: TDapVarList;
  I: Int32;
begin
  R := FStackLv.SelectedIndex;
  if (R < 0) or (FDap = nil) or (not FDap.IsActive()) then Exit;
  if FDap.QueryStackTrace(Frames) and (R < Length(Frames)) then
  begin
    FCurrentDebugFrameId := Frames[R].Id;
    if (Frames[R].FilePath <> '') and (Frames[R].Line > 0) then
      OpenLocationAndSelect(Frames[R].FilePath, Frames[R].Line, 1);
    FVarsEditor.RowCount := 1;
    if FDap.QueryVariables(Frames[R].Id, Vars) then
      for I := 0 to Length(Vars) - 1 do
        FVarsEditor.InsertRow(Vars[I].VarName + ' [' + Vars[I].ScopeName + ']',
          Vars[I].VarValue + ' : ' + Vars[I].VarType);
  end;
end;

procedure TMainIdeForm.HandleModeChanged(Sender: TObject);
begin
  FStatusBar.SetPanelText(2, Tr(FSettings.Lang, 'lbl_mode') + ': ' + GetBuildMode() + ' | ' + ThemeToStr(FSettings.Theme));
end;

procedure TMainIdeForm.HandleLayoutChanged(Sender: TObject);
begin
  if FLayoutCombo <> nil then
    ApplyDesktopLayout(FLayoutCombo.ItemIndex);
end;

procedure TMainIdeForm.HandleStructureDblClick(Sender: TObject);
var
  Sel: Pointer;
  I, Idx: Int32;
begin
  if FStructureTree = nil then Exit;
  Sel := FStructureTree.Selected;
  if Sel = nil then Exit;
  Idx := CurrentTabIndex();
  if (Idx < 0) or (FTabs[Idx].Editor = nil) then Exit;
  for I := 0 to Int32(Length(FStructNodes)) - 1 do
    if (FStructNodes[I] = Sel) and (FStructLines[I] > 0) then
  begin
    FTabs[Idx].Editor.GotoLineCol(FStructLines[I], 1);
    if FTabs[Idx].Editor.Visible then FTabs[Idx].Editor.SetFocus();
    UpdateStatusCaret();
    Exit;
  end;
end;

procedure TMainIdeForm.HandleBpDblClick(Sender: TObject);
var
  R: Int32;
begin
  if FBpLv = nil then Exit;
  R := FBpLv.SelectedIndex;
  if (R < 0) or (R >= Int32(Length(FBpFiles))) then Exit;
  OpenLocationAndSelect(FBpFiles[R], FBpLines[R], 1);
end;

procedure TMainIdeForm.ActToggleFormUnit(Sender: TObject);
var
  Idx: Int32;
  CurPath, Companion: string;
begin
  Idx := CurrentTabIndex();
  if Idx < 0 then Exit;
  CurPath := FTabs[Idx].FilePath;
  if CurPath = '' then Exit;
  if FTabs[Idx].IsFrm then
  begin
    Companion := Copy(CurPath, 0, Length(CurPath) - 4) + '.pas';
    if FileExistsW(Companion) then OpenFileInTab(Companion)
    else SetStatusReady('No companion .pas for ' + FTabs[Idx].Title);
  end
  else
  begin
    Companion := Copy(CurPath, 0, Length(CurPath) - 4) + '.frm';
    if FileExistsW(Companion) then OpenFileInTab(Companion)
    else SetStatusReady('No companion .frm for ' + FTabs[Idx].Title);
  end;
end;

procedure TMainIdeForm.ActViewUnits(Sender: TObject);
var
  I, StartIdx, NextIdx: Int32;
begin
  if Length(FTabs) = 0 then Exit;
  StartIdx := CurrentTabIndex();
  for I := 1 to Int32(Length(FTabs)) do
  begin
    NextIdx := (StartIdx + I) mod Int32(Length(FTabs));
    if not FTabs[NextIdx].IsFrm then
    begin
      ActivateEditorTab(NextIdx);
      Exit;
    end;
  end;
end;

procedure TMainIdeForm.ActViewForms(Sender: TObject);
var
  I, StartIdx, NextIdx: Int32;
begin
  if Length(FTabs) = 0 then Exit;
  StartIdx := CurrentTabIndex();
  for I := 1 to Int32(Length(FTabs)) do
  begin
    NextIdx := (StartIdx + I) mod Int32(Length(FTabs));
    if FTabs[NextIdx].IsFrm then
    begin
      ActivateEditorTab(NextIdx);
      Exit;
    end;
  end;
end;

procedure TMainIdeForm.ActExplainProblem(Sender: TObject);
var
  Idx, SelRow: Int32;
  Code, ExplainTxt, MsgRaw: string;
begin
  Code := 'LINT-001';
  SelRow := -1;
  if FProblemsLv <> nil then SelRow := FProblemsLv.SelectedIndex;
  Idx := CurrentTabIndex();
  if (SelRow >= 0) and (Idx >= 0) and (SelRow < Int32(Length(FTabs[Idx].Diags))) then
  begin
    MsgRaw := FTabs[Idx].Diags[SelRow].Message + ' ' + FTabs[Idx].Diags[SelRow].Kind;
    Code := ExtractExplainCode(MsgRaw);
  end;
  if not InputQuery('libinfo --explain', 'Error / Lint Code:', Code) then Exit;
  if ExplainDiagnosticCode(FSdk, Code, ExplainTxt) then
  begin
    LogLine('=== libinfo --explain ' + Code + ' ===');
    LogMultiLine(ExplainTxt);
    FBottomTabs.ActivePageIndex := 0;
    SetStatusReady('Explained: ' + Code);
  end
  else
    SetStatusReady('Explain code not found: ' + Code);
end;

procedure TMainIdeForm.ActBpClearAll(Sender: TObject);
var
  I, J: Int32;
  Lines: TInt32Array;
begin
  for I := 0 to Int32(Length(FTabs)) - 1 do
    if FTabs[I].Editor <> nil then
  begin
    Lines := FTabs[I].Editor.GetBreakpointLines();
    for J := 0 to Int32(Length(Lines)) - 1 do
      FTabs[I].Editor.ToggleBreakpoint(Lines[J]);
  end;
  RefreshBreakpointsList();
  SyncDapBreakpoints();
end;

procedure TMainIdeForm.ActLayoutDefault(Sender: TObject); begin ApplyDesktopLayout(0); end;
procedure TMainIdeForm.ActLayoutDebug(Sender: TObject); begin ApplyDesktopLayout(1); end;
procedure TMainIdeForm.ActLayoutApi(Sender: TObject); begin ApplyDesktopLayout(2); end;

procedure TMainIdeForm.ActShowApiBrowser(Sender: TObject);
begin
  ApplyDesktopLayout(2);
  if FApiLv.GetItemCount() = 0 then ActSearchApi(Sender);
  if FApiQueryEdit <> nil then FApiQueryEdit.SetFocus();
end;

procedure TMainIdeForm.ActBuildAllModes(Sender: TObject);
begin
  RunBuildAction('build', 'all');
end;

procedure TMainIdeForm.ActEmitManifest(Sender: TObject);
var
  OutLog: string;
  Diags: TDiagList;
  ExitCode: Int32;
begin
  if not EnsureProjectLoaded() then
  begin
    ActOpenProject(Self);
    if not EnsureProjectLoaded() then Exit;
  end;
  FBottomTabs.ActivePageIndex := 0;
  RunPbuildYield(FSdk, 'manifest', FProject.IniPath, '', @Self.HandleCompilerYield, OutLog, Diags, ExitCode);
  LogMultiLine(OutLog);
  if ExitCode = 0 then SetStatusReady('Manifest generated: compile_commands.json')
  else SetStatusReady('Manifest generation failed');
end;

procedure TMainIdeForm.ActDebugInspectArc(Sender: TObject);
var
  ResStr: string;
begin
  if (FDap = nil) or (not FDap.IsActive()) then
  begin
    LogLine('[Debug] Start a debug session (F5) and pause at a breakpoint before querying @arc.');
    Exit;
  end;
  FBottomTabs.ActivePageIndex := 3;
  if FDap.EvaluateExpr(FCurrentDebugFrameId, '@arc', ResStr) then
  begin
    FVarsEditor.SetValue('@arc', ResStr);
    LogLine('[Debug @arc] ' + ResStr);
  end
  else
    LogLine('[Debug @arc] ' + ResStr);
end;

procedure TMainIdeForm.HandleRecentClick(Sender: TObject);
var
  Idx: Int32;
begin
  if not (Sender is TMenuItem) then Exit;
  Idx := Int32(TMenuItem(Sender).Tag);
  if (Idx >= 0) and (Idx < Length(FSettings.RecentProjects)) then
    OpenProjectIni(FSettings.RecentProjects[Idx]);
end;

{ Menu / Toolbar Actions }

procedure TMainIdeForm.ActNewProjectWizard(Sender: TObject);
var
  ProjName, ParentDir, ProjType, ModeStr, CreatedIni, OutLog: string;
begin
  ProjName := 'my_pascal_app';
  if FProject.Valid and (FProject.BaseDir <> '') then
    ParentDir := ExtractFileDir(FProject.BaseDir)
  else
    ParentDir := ExtractFileDir(GetExeDirPath());
  ProjType := 'gui';
  ModeStr := 'minimal';

  if not ShowNewProjectDialog(Self, FSettings.Lang, ProjName, ParentDir, ProjType, ModeStr) then Exit;
  FBottomTabs.ActivePageIndex := 0;
  if CreateNewProjectEx(FSdk, LowerAsciiStr(ProjType) = 'gui', ProjName, ParentDir, ModeStr, CreatedIni, OutLog) then
  begin
    LogMultiLine(OutLog);
    if FileExistsW(CreatedIni) then
      OpenProjectIni(CreatedIni)
    else
      OpenFolderWorkspace(PathJoin(ParentDir, ProjName));
  end
  else
    LogMultiLine(OutLog);
end;

procedure TMainIdeForm.ActNewFile(Sender: TObject);
begin
  OpenFileInTab('');
end;

procedure TMainIdeForm.ActOpenProject(Sender: TObject);
var
  Dlg: TOpenDialog;
begin
  Dlg := TOpenDialog.Create(Self);
  try
    if FSettings.Lang = langVi then Dlg.Title := 'Mở Dự Án Pascal (project.ini)'
    else Dlg.Title := 'Open Pascal Project (project.ini)';
    Dlg.Filter := 'Project Ini|project.ini;*.ini;*.pproj|All Files|*.*';
    if Dlg.Execute() then
      OpenProjectIni(Dlg.FileName);
  finally
    Dlg.Free();
  end;
end;

procedure TMainIdeForm.ActOpenFolder(Sender: TObject);
var
  Dir, Cap: string;
begin
  Dir := '';
  if FSettings.Lang = langVi then Cap := 'Chọn thư mục dự án / workspace'
  else Cap := 'Select project or workspace folder';
  if SelectDirectory(Cap, Dir) then
    OpenFolderWorkspace(Dir);
end;

procedure TMainIdeForm.ActOpenFile(Sender: TObject);
var
  Dlg: TOpenDialog;
begin
  Dlg := TOpenDialog.Create(Self);
  try
    if FSettings.Lang = langVi then Dlg.Title := 'Mở tệp'
    else Dlg.Title := 'Open File';
    Dlg.Filter := 'Pascal & Project|*.pas;*.pp;*.inc;*.frm;*.ini;*.rc;*.json;*.bat;*.ps1;*.md|All Files|*.*';
    if Dlg.Execute() then
      OpenFileInTab(Dlg.FileName);
  finally
    Dlg.Free();
  end;
end;

procedure TMainIdeForm.ActSaveFile(Sender: TObject);
var
  Idx: Int32;
begin
  Idx := CurrentTabIndex();
  if Idx >= 0 then
    SaveTab(Idx);
end;

procedure TMainIdeForm.ActSaveAll(Sender: TObject);
var
  I: Int32;
begin
  for I := 0 to Length(FTabs) - 1 do
    if FTabs[I].IsDirty and (FTabs[I].FilePath <> '') then
      SaveTab(I);
end;

procedure TMainIdeForm.ActCloseTab(Sender: TObject);
var
  Idx: Int32;
begin
  Idx := CurrentTabIndex();
  if Idx >= 0 then
    HandleEditorTabClose(Self, Idx);
end;

procedure TMainIdeForm.ActExit(Sender: TObject);
begin
  Close();
end;

procedure TMainIdeForm.ActUndo(Sender: TObject);
var Idx: Int32;
begin
  Idx := CurrentTabIndex();
  if (Idx >= 0) and (FTabs[Idx].Editor <> nil) then FTabs[Idx].Editor.Undo();
end;

procedure TMainIdeForm.ActRedo(Sender: TObject);
var Idx: Int32;
begin
  Idx := CurrentTabIndex();
  if (Idx >= 0) and (FTabs[Idx].Editor <> nil) then FTabs[Idx].Editor.Redo();
end;

procedure TMainIdeForm.ActCut(Sender: TObject);
var Idx: Int32;
begin
  Idx := CurrentTabIndex();
  if (Idx >= 0) and (FTabs[Idx].Editor <> nil) then FTabs[Idx].Editor.Cut();
end;

procedure TMainIdeForm.ActCopy(Sender: TObject);
var Idx: Int32;
begin
  Idx := CurrentTabIndex();
  if (Idx >= 0) and (FTabs[Idx].Editor <> nil) then FTabs[Idx].Editor.Copy();
end;

procedure TMainIdeForm.ActPaste(Sender: TObject);
var Idx: Int32;
begin
  Idx := CurrentTabIndex();
  if (Idx >= 0) and (FTabs[Idx].Editor <> nil) then FTabs[Idx].Editor.Paste();
end;

procedure TMainIdeForm.ActSelectAll(Sender: TObject);
var Idx: Int32;
begin
  Idx := CurrentTabIndex();
  if (Idx >= 0) and (FTabs[Idx].Editor <> nil) then FTabs[Idx].Editor.SelectAll();
end;

procedure TMainIdeForm.ActFormatSource(Sender: TObject);
var
  Idx, CurLine, CurCol: Int32;
  OutLog, NewTxt: string;
begin
  Idx := CurrentTabIndex();
  if (Idx < 0) or (FTabs[Idx].Editor = nil) or (FTabs[Idx].FilePath = '') then Exit;
  if FTabs[Idx].IsDirty then SaveTab(Idx);
  CurLine := FTabs[Idx].Editor.CurrentLine();
  CurCol := FTabs[Idx].Editor.CurrentCol();
  if RunPasFmt(FSdk, FTabs[Idx].FilePath, True, OutLog) then
  begin
    if ReadFileUtf8(FTabs[Idx].FilePath, NewTxt) then
    begin
      FTabs[Idx].Editor.LoadText(NewTxt);
      FTabs[Idx].Editor.GotoLineCol(CurLine, CurCol);
      FTabs[Idx].IsDirty := False;
      UpdateTabTitle(Idx);
    end;
    LogLine('[pasfmt] ' + Trim(OutLog));
    RunDiagnosticsForTab(Idx);
    SetStatusReady('Formatted: ' + FTabs[Idx].Title);
  end
  else
  begin
    LogLine('[pasfmt] Failed: ' + Trim(OutLog));
    SetStatusReady('pasfmt failed');
  end;
end;

procedure TMainIdeForm.ActFormatSelection(Sender: TObject);
var
  Idx, StartPos, EndPos, CurLine, CurCol: Int32;
  SelTxt, FmtTxt: string;
  Ed: TScintilla;
begin
  Idx := CurrentTabIndex();
  if (Idx < 0) or (FTabs[Idx].Editor = nil) then Exit;
  Ed := FTabs[Idx].Editor;
  if not Ed.GetSelection(StartPos, EndPos) then Exit;
  SelTxt := Ed.GetSelectedText();
  if Trim(SelTxt) = '' then Exit;
  CurLine := Ed.CurrentLine();
  CurCol := Ed.CurrentCol();
  Ed.BeginUndoAction();
  try
    if RunPasFmtStdin(FSdk, SelTxt, FmtTxt) then
    begin
      Ed.ReplaceSelectedText(FmtTxt);
      Ed.GotoLineCol(CurLine, CurCol);
      FTabs[Idx].IsDirty := True;
      UpdateTabTitle(Idx);
      LogLine('[pasfmt] Selection formatted');
      SetStatusReady('Selection formatted');
    end
    else
    begin
      SetStatusReady('pasfmt selection format failed');
    end;
  finally
    Ed.EndUndoAction();
  end;
end;

procedure TMainIdeForm.ActQuickFix(Sender: TObject);
var
  Idx, Line, Col, I: Int32;
  Diag: TDiagItem;
  Msg, FixMsg: string;
begin
  Idx := CurrentTabIndex();
  if (Idx < 0) or (FTabs[Idx].Editor = nil) then Exit;
  Line := FTabs[Idx].Editor.CurrentLine();
  Col := FTabs[Idx].Editor.CurrentCol();
  Diag := FTabs[Idx].Diags[0];
  if Length(FTabs[Idx].Diags) = 0 then
  begin
    SetStatusReady('No diagnostic at caret');
    Exit;
  end;
  { Find a diagnostic at/near the caret line }
  Diag := FTabs[Idx].Diags[0];
  for I := 0 to Length(FTabs[Idx].Diags) - 1 do
    if FTabs[Idx].Diags[I].Line = Line then
  begin
    Diag := FTabs[Idx].Diags[I];
    Break;
  end;

  Msg := Diag.Message;
  if Msg = '' then Msg := Diag.Kind;
  FixMsg := 'Quick fix not yet implemented for: ' + Msg;
  if Pos('LINT-', Msg) > 0 then
    FixMsg := 'Apply pasfmt --fix to resolve: ' + Msg;
  SetStatusReady(FixMsg);
  LogLine('[quick-fix] ' + Diag.Kind + ': ' + Msg);
end;

procedure TMainIdeForm.ActRename(Sender: TObject);
var
  Idx, SPos, EPos: Int32;
  Ident, NewName: string;
begin
  Idx := CurrentTabIndex();
  if (Idx < 0) or (FTabs[Idx].Editor = nil) then Exit;
  Ident := FTabs[Idx].Editor.WordAtCaret(SPos, EPos);
  if Ident = '' then
  begin
    SetStatusReady('Place cursor on an identifier to rename');
    Exit;
  end;
  if not InputQuery('Rename', 'New name for "' + Ident + '":', NewName) then Exit;
  if Trim(NewName) = '' then Exit;
  { Placeholder: actual multi-file rename to be implemented in next iteration }
  SetStatusReady('Rename "' + Ident + '" -> "' + Trim(NewName) + '" (placeholder)');
  LogLine('[rename] ' + Ident + ' -> ' + Trim(NewName));
end;

procedure TMainIdeForm.ActWatchExpression(Sender: TObject);
var
  Expr: string;
begin
  if not InputQuery('Watch Expression', 'Expression:', Expr) then Exit;
  if Trim(Expr) = '' then Exit;
  SetLength(FWatches, Length(FWatches) + 1);
  FWatches[Length(FWatches) - 1] := Trim(Expr);
  SetStatusReady('Watch added: ' + Trim(Expr));
  LogLine('[watch] added: ' + Trim(Expr));
end;

procedure TMainIdeForm.ActFind(Sender: TObject);
var
  Idx: Int32;
  Q: string;
begin
  Idx := CurrentTabIndex();
  if (Idx < 0) or (FTabs[Idx].Editor = nil) then Exit;
  Q := FLastFindText;
  if not InputQuery('Find Text', 'Search text:', Q) then Exit;
  if Q = '' then Exit;
  FLastFindText := Q;
  if not FTabs[Idx].Editor.FindAndSelect(Q, False, True) then
    SetStatusReady('Not found: ' + Q)
  else
    SetStatusReady('Found: ' + Q);
end;

procedure TMainIdeForm.ActReplace(Sender: TObject);
var
  Idx: Int32;
  Q, Rep: string;
begin
  Idx := CurrentTabIndex();
  if (Idx < 0) or (FTabs[Idx].Editor = nil) then Exit;
  Q := FLastFindText;
  if not InputQuery('Replace Text', 'Find what:', Q) then Exit;
  if Q = '' then Exit;
  FLastFindText := Q;
  Rep := '';
  if not InputQuery('Replace Text', 'Replace with:', Rep) then Exit;
  if FTabs[Idx].Editor.FindAndSelect(Q, False, True) then
  begin
    FTabs[Idx].Editor.ReplaceSelection(Rep);
    SetStatusReady('Replaced "' + Q + '"');
  end
  else
    SetStatusReady('Not found: ' + Q);
end;

procedure TMainIdeForm.ActFindInFiles(Sender: TObject);
var
  Query, RootDir: string;
  Matches: TSearchMatchList;
  Idx: Int32;
begin
  Query := Trim(FQuickFindEdit.Text);
  if Query = '' then
    if not InputQuery('Find in Workspace', 'Text to search:', Query) then Exit;
  if Query = '' then Exit;
  if FProject.Valid then RootDir := FProject.BaseDir
  else
  begin
    Idx := CurrentTabIndex();
    if (Idx >= 0) and (FTabs[Idx].FilePath <> '') then
      RootDir := ExtractFileDir(FTabs[Idx].FilePath)
    else
      RootDir := GetExeDirPath();
  end;
  SearchInWorkspace(RootDir, Query, Matches);
  PopulateSearchResults(Matches);
  SetStatusReady('Matches: ' + IntToStr(Length(Matches)));
end;

procedure TMainIdeForm.ActFindReplaceInFiles(Sender: TObject);
var
  Dlg: TForm;
  LblFind, LblReplace, LblFilter, LblStatus: TLabel;
  ChkCase, ChkRegex: TCheckBox;
  BtnFind, BtnRepOne, BtnRepAll: TFlatButton;
  BtnClose: TBitBtn;
  ResLv: TListView;
  Vi: Boolean;
  RootDir: string;
  Idx: Int32;
  Matches: TSearchMatchList;
  FilesModified, Replacements: Int32;
begin
  Vi := (FSettings.Lang = langVi);
  Dlg := TForm.Create(nil);
  FFindEdt := nil;
  FReplaceEdt := nil;
  FFilterEdt := nil;
  FFindChkCase := nil;
  FFindChkRegex := nil;
  FFindResLv := nil;
  FFindLblStatus := nil;
  try
    Dlg.BorderStyle := bsDialog;
    Dlg.Position := poMainFormCenter;
    Dlg.Width := 720;
    Dlg.Height := 420;
    if Vi then Dlg.Caption := Tr(FSettings.Lang, 'dlg_find_files_title')
    else Dlg.Caption := 'Find / Replace in Files';

    LblFind := TLabel.Create(Dlg);
    LblFind.Parent := Dlg;
    LblFind.SetBounds(12, 14, 90, 22);
    if Vi then LblFind.Caption := Tr(FSettings.Lang, 'dlg_find_files_find')
    else LblFind.Caption := 'Find what:';

    FFindEdt := TEdit.Create(Dlg);
    FFindEdt.Parent := Dlg;
    FFindEdt.SetBounds(100, 12, 260, 24);
    FFindEdt.Text := Trim(FLastFindText);

    LblReplace := TLabel.Create(Dlg);
    LblReplace.Parent := Dlg;
    LblReplace.SetBounds(372, 14, 80, 22);
    if Vi then LblReplace.Caption := Tr(FSettings.Lang, 'dlg_find_files_replace')
    else LblReplace.Caption := 'Replace with:';

    FReplaceEdt := TEdit.Create(Dlg);
    FReplaceEdt.Parent := Dlg;
    FReplaceEdt.SetBounds(450, 12, 250, 24);

    LblFilter := TLabel.Create(Dlg);
    LblFilter.Parent := Dlg;
    LblFilter.SetBounds(12, 48, 70, 22);
    if Vi then LblFilter.Caption := Tr(FSettings.Lang, 'dlg_find_files_filter')
    else LblFilter.Caption := 'File filter:';

    FFilterEdt := TEdit.Create(Dlg);
    FFilterEdt.Parent := Dlg;
    FFilterEdt.SetBounds(86, 46, 220, 24);
    FFilterEdt.Text := '*.pas;*.frm';

    ChkCase := TCheckBox.Create(Dlg);
    ChkCase.Parent := Dlg;
    ChkCase.SetBounds(320, 46, 150, 24);
    if Vi then ChkCase.Caption := Tr(FSettings.Lang, 'dlg_find_files_case')
    else ChkCase.Caption := 'Case sensitive';
    ChkCase.Checked := False;

    ChkRegex := TCheckBox.Create(Dlg);
    ChkRegex.Parent := Dlg;
    ChkRegex.SetBounds(474, 46, 90, 24);
    if Vi then ChkRegex.Caption := Tr(FSettings.Lang, 'dlg_find_files_regex')
    else ChkRegex.Caption := 'Regex';
    ChkRegex.Checked := False;

    FFindChkCase := ChkCase;
    FFindChkRegex := ChkRegex;
    FFilterEdt := FFilterEdt;

    ResLv := TListView.Create(Dlg);
    ResLv.Parent := Dlg;
    ResLv.SetBounds(12, 80, 696, 260);
    ResLv.Align := alClient;
    ResLv.RowSelect := True;
    ResLv.GridLines := True;
    ResLv.AddColumn(0, Tr(FSettings.Lang, 'col_file'), 200);
    ResLv.AddColumn(1, Tr(FSettings.Lang, 'col_line'), 60);
    ResLv.AddColumn(2, Tr(FSettings.Lang, 'col_match'), 400);
    FFindResLv := ResLv;

    LblStatus := TLabel.Create(Dlg);
    LblStatus.Parent := Dlg;
    LblStatus.SetBounds(12, 352, 696, 20);
    LblStatus.Font.Size := 8;
    LblStatus.Font.Color := RGB(70, 70, 70);
    FFindLblStatus := LblStatus;

    BtnFind := TFlatButton.Create(Dlg);
    BtnFind.Parent := Dlg;
    BtnFind.SetBounds(42, 350, 110, 30);
    BtnFind.Variant := fvPrimary;
    BtnFind.Radius := 4;
    if Vi then BtnFind.Caption := Tr(FSettings.Lang, 'btn_find_files_find')
    else BtnFind.Caption := 'Find';
    BtnFind.OnClick := @Self.ActFindReplaceInFilesFind;

    BtnRepOne := TFlatButton.Create(Dlg);
    BtnRepOne.Parent := Dlg;
    BtnRepOne.SetBounds(158, 350, 120, 30);
    BtnRepOne.Variant := fvOutline;
    BtnRepOne.Radius := 4;
    if Vi then BtnRepOne.Caption := Tr(FSettings.Lang, 'btn_find_files_replace_one')
    else BtnRepOne.Caption := 'Replace One';
    BtnRepOne.OnClick := @Self.ActFindReplaceInFilesReplaceOne;

    BtnRepAll := TFlatButton.Create(Dlg);
    BtnRepAll.Parent := Dlg;
    BtnRepAll.SetBounds(284, 350, 120, 30);
    BtnRepAll.Variant := fvOutline;
    BtnRepAll.Radius := 4;
    if Vi then BtnRepAll.Caption := Tr(FSettings.Lang, 'btn_find_files_replace_all')
    else BtnRepAll.Caption := 'Replace All';
    BtnRepAll.OnClick := @Self.ActFindReplaceInFilesReplaceAll;

    BtnClose := TBitBtn.Create(Dlg);
    BtnClose.Parent := Dlg;
    BtnClose.Kind := bkCancel;
    if Vi then BtnClose.Caption := 'Đóng' else BtnClose.Caption := 'Close';
    BtnClose.SetBounds(606, 350, 100, 30);

    if FProject.Valid then RootDir := FProject.BaseDir
    else
    begin
      Idx := CurrentTabIndex();
      if (Idx >= 0) and (FTabs[Idx].FilePath <> '') then
        RootDir := ExtractFileDir(FTabs[Idx].FilePath)
      else
        RootDir := GetExeDirPath();
    end;

    if Dlg.ShowModal() = mrOk then
    begin
      { no-op: all actions handled by buttons }
    end;
  finally
    FFindEdt := nil;
    FReplaceEdt := nil;
    FFilterEdt := nil;
    FFindChkCase := nil;
    FFindChkRegex := nil;
    FFindResLv := nil;
    FFindLblStatus := nil;
    Dlg.Free();
  end;
end;

procedure TMainIdeForm.ActFindReplaceInFilesFind(Sender: TObject);
var
  Needle, RootDir, Filter: string;
  Idx, Row: Int32;
  Matches: TSearchMatchList;
begin
  if FFindEdt = nil then Exit;
  Needle := Trim(FFindEdt.Text);
  if Needle = '' then
  begin
    if FSettings.Lang = langVi then SetStatusReady('Nhập văn bản cần tìm.')
    else SetStatusReady('Enter text to find.');
    Exit;
  end;
  if FProject.Valid then RootDir := FProject.BaseDir
  else
  begin
    Idx := CurrentTabIndex();
    if (Idx >= 0) and (FTabs[Idx].FilePath <> '') then
      RootDir := ExtractFileDir(FTabs[Idx].FilePath)
    else
      RootDir := GetExeDirPath();
  end;
  Filter := '';
  if FFilterEdt <> nil then Filter := Trim(FFilterEdt.Text);
  SearchInWorkspace(RootDir, Needle, Matches,
    (FFindChkCase <> nil) and FFindChkCase.Checked,
    (FFindChkRegex <> nil) and FFindChkRegex.Checked,
    Filter);
  { Populate dialog results list + shared arrays for Replace One/All }
  FSearchFiles := nil;
  FSearchLines := nil;
  if FFindResLv <> nil then
  begin
    FFindResLv.BeginUpdate();
    try
      FFindResLv.Clear();
      SetLength(FSearchFiles, Length(Matches));
      SetLength(FSearchLines, Length(Matches));
      for Idx := 0 to Length(Matches) - 1 do
      begin
        FSearchFiles[Idx] := Matches[Idx].FilePath;
        FSearchLines[Idx] := Matches[Idx].Line;
        Row := FFindResLv.AddRow(ExtractFileNameOnly(Matches[Idx].FilePath));
        FFindResLv.SetSubItem(Row, 1, IntToStr(Matches[Idx].Line));
        FFindResLv.SetSubItem(Row, 2, Matches[Idx].Preview);
      end;
    finally
      FFindResLv.EndUpdate();
    end;
  end;
  PopulateSearchResults(Matches);
  if FFindLblStatus <> nil then
    FFindLblStatus.Caption := 'Matches: ' + IntToStr(Length(Matches));
  if FSettings.Lang = langVi then
    SetStatusReady('Tìm thấy ' + IntToStr(Length(Matches)) + ' khớp')
  else
    SetStatusReady(IntToStr(Length(Matches)) + ' match(es)');
end;

procedure TMainIdeForm.ActFindReplaceInFilesReplaceOne(Sender: TObject);
var
  R, Idx, Ln, Col, P, Idx2: Int32;
  Txt, NewTxt, Filter, Needle: string;
  Lines: TStringArray;
  Matches: TSearchMatchList;
  CaseSens, Regex: Boolean;
begin
  if FFindEdt = nil then Exit;
  R := FFindResLv.SelectedIndex;
  if (R < 0) or (R >= Length(FSearchFiles)) then Exit;
  Idx := R;
  if not ReadFileUtf8(FSearchFiles[Idx], Txt) then Exit;
  SplitLines(Txt, Lines);
  Ln := FSearchLines[R];
  if (Ln < 1) or (Ln > Length(Lines)) then Exit;
  CaseSens := (FFindChkCase <> nil) and FFindChkCase.Checked;
  Filter := '';
  if FFilterEdt <> nil then Filter := Trim(FFilterEdt.Text);
  P := 0;
  if CaseSens then P := Pos(FFindEdt.Text, Lines[Ln - 1])
  else P := Int(StrPosCI(Lines[Ln - 1], FFindEdt.Text));
  if P <= 0 then Exit;
  NewTxt := Copy(Lines[Ln - 1], 1, P - 1) + FReplaceEdt.Text +
    Copy(Lines[Ln - 1], P + Length(FFindEdt.Text), Length(Lines[Ln - 1]) - P - Length(FFindEdt.Text) + 1);
  Lines[Ln - 1] := NewTxt;
  Txt := '';
  for Col := 0 to Length(Lines) - 1 do
  begin
    if Col > 0 then Txt := Txt + #10;
    Txt := Txt + Lines[Col];
  end;
  if WriteFileUtf8(FSearchFiles[Idx], Txt) then
  begin
    { Refresh results after the edit }
    if FProject.Valid then Filter := FProject.BaseDir
    else
    begin
      Idx2 := CurrentTabIndex();
      if (Idx2 >= 0) and (FTabs[Idx2].FilePath <> '') then
        Filter := ExtractFileDir(FTabs[Idx2].FilePath)
      else
        Filter := GetExeDirPath();
    end;
    Needle := Trim(FFindEdt.Text);
    SetLength(Matches, 0);
    SearchInWorkspace(Filter, Needle, Matches, CaseSens, Regex, '');
    PopulateSearchResults(Matches);
    SetStatusReady('Replaced one occurrence in ' + ExtractFileNameOnly(FSearchFiles[Idx]));
    LogLine('[find-replace] Replaced one in ' + FSearchFiles[Idx]);
  end
  else
    SetStatusReady('Write failed: ' + FSearchFiles[Idx]);
end;

procedure TMainIdeForm.ActFindReplaceInFilesReplaceAll(Sender: TObject);
var
  RootDir, Needle, Replace, Filter: string;
  CaseSens, Regex: Boolean;
  FilesModified, Replacements: Int32;
  Matches: TSearchMatchList;
  Idx2: Int32;
begin
  if FFindEdt = nil then Exit;
  Needle := Trim(FFindEdt.Text);
  if Needle = '' then Exit;
  if FProject.Valid then RootDir := FProject.BaseDir
  else
  begin
    Idx2 := CurrentTabIndex();
    if (Idx2 >= 0) and (FTabs[Idx2].FilePath <> '') then
      RootDir := ExtractFileDir(FTabs[Idx2].FilePath)
    else
      RootDir := GetExeDirPath();
  end;
  Replace := '';
  if FReplaceEdt <> nil then Replace := FReplaceEdt.Text;
  Filter := '';
  if FFilterEdt <> nil then Filter := Trim(FFilterEdt.Text);
  CaseSens := (FFindChkCase <> nil) and FFindChkCase.Checked;
  Regex := (FFindChkRegex <> nil) and FFindChkRegex.Checked;
  if not ReplaceInFiles(RootDir, Needle, Replace, CaseSens, Regex, Filter, FilesModified, Replacements) then
  begin
    SetStatusReady('Replace All failed.');
    Exit;
  end;
  SearchInWorkspace(RootDir, Needle, Matches, CaseSens, Regex, Filter);
  PopulateSearchResults(Matches);
  if FFindLblStatus <> nil then
    FFindLblStatus.Caption := Format(Tr(FSettings.Lang, 'msg_find_files_replaced'), [FilesModified, Replacements]);
  SetStatusReady(Format(Tr(FSettings.Lang, 'msg_find_files_replaced'), [FilesModified, Replacements]));
  LogLine('[find-replace] Replace All: ' + IntToStr(FilesModified) + ' files, ' + IntToStr(Replacements) + ' replacements');
end;

procedure TMainIdeForm.ActGotoLine(Sender: TObject);
var
  Idx, Ln: Int32;
  S: string;
begin
  Idx := CurrentTabIndex();
  if (Idx < 0) or (FTabs[Idx].Editor = nil) then Exit;
  S := IntToStr(FTabs[Idx].Editor.CurrentLine());
  if not InputQuery('Go to Line', 'Line number:', S) then Exit;
  Ln := StrToIntDef(S, 1);
  if Ln < 1 then Ln := 1;
  FTabs[Idx].Editor.GotoLineCol(Ln, 1);
  FTabs[Idx].Editor.SetFocus();
  UpdateStatusCaret();
end;

procedure TMainIdeForm.ActGotoDefinition(Sender: TObject);
var
  Idx, SPos, EPos, TargetLine: Int32;
  Ident, TargetFile, ProjDir: string;
begin
  Idx := CurrentTabIndex();
  if (Idx < 0) or (FTabs[Idx].Editor = nil) then Exit;
  if FTabs[Idx].FilePath = '' then
  begin
    if FSettings.Lang = langVi then
      SetStatusReady('Hãy lưu tệp (.pas) trước khi dùng Đi tới định nghĩa (F12).')
    else
      SetStatusReady('Save the .pas file first before Go to Definition (F12).');
    Exit;
  end;
  Ident := FTabs[Idx].Editor.WordAtCaret(SPos, EPos);
  if Ident = '' then
  begin
    if FSettings.Lang = langVi then
      SetStatusReady('Đặt con trỏ lên tên biến/hàm để tìm định nghĩa (F12).')
    else
      SetStatusReady('Place cursor on an identifier for Go to Definition (F12).');
    Exit;
  end;
  if FProject.Valid then ProjDir := FProject.BaseDir
  else ProjDir := ExtractFileDir(FTabs[Idx].FilePath);

  if FindDefinition(FSdk, FTabs[Idx].FilePath, ProjDir, BuildActiveUnitPaths(),
    FTabs[Idx].Editor.CurrentLine(), FTabs[Idx].Editor.CurrentCol(), Ident,
    TargetFile, TargetLine) then
  begin
    OpenLocationAndSelect(TargetFile, TargetLine, 1);
    SetStatusReady(Ident + ' -> ' + ExtractFileNameOnly(TargetFile) + ':' + IntToStr(TargetLine));
  end
  else
  begin
    if FSettings.Lang = langVi then
      SetStatusReady('Không tìm thấy định nghĩa trong mã nguồn cho: ' + Ident)
    else
      SetStatusReady('Definition not found in source for: ' + Ident);
  end;
end;

procedure TMainIdeForm.ActFindUsages(Sender: TObject);
var
  Idx, SPos, EPos: Int32;
  Ident: string;
  Matches: TSearchMatchList;
begin
  Idx := CurrentTabIndex();
  if (Idx < 0) or (FTabs[Idx].Editor = nil) then Exit;
  if FTabs[Idx].FilePath = '' then
  begin
    if FSettings.Lang = langVi then
      SetStatusReady('Hãy lưu tệp (.pas) trước khi tìm tham chiếu (Shift+F12).')
    else
      SetStatusReady('Save the .pas file first before Find Usages (Shift+F12).');
    Exit;
  end;
  Ident := FTabs[Idx].Editor.WordAtCaret(SPos, EPos);
  if Ident = '' then
  begin
    if FSettings.Lang = langVi then
      SetStatusReady('Đặt con trỏ lên tên định danh để tìm tham chiếu (Shift+F12).')
    else
      SetStatusReady('Place cursor on an identifier to Find Usages (Shift+F12).');
    Exit;
  end;
  FindUsages(FSdk, FTabs[Idx].FilePath, BuildActiveUnitPaths(),
    FTabs[Idx].Editor.CurrentLine(), FTabs[Idx].Editor.CurrentCol(), Ident, Matches);
  PopulateSearchResults(Matches);
  if FSettings.Lang = langVi then
    SetStatusReady('Tham chiếu "' + Ident + '": ' + IntToStr(Length(Matches)) + ' kết quả')
  else
    SetStatusReady('Usages "' + Ident + '": ' + IntToStr(Length(Matches)) + ' match(es)');
end;

procedure TMainIdeForm.ActAutoComplete(Sender: TObject);
var
  Idx: Int32;
begin
  Idx := CurrentTabIndex();
  if Idx >= 0 then
    TriggerAutoComplete(Idx);
end;

procedure TMainIdeForm.ActSearchApi(Sender: TObject);
var
  Q: string;
  Res: TApiList;
  I, Row: Int32;
begin
  if FApiQueryEdit = nil then Exit;
  Q := Trim(FApiQueryEdit.Text);
  if Q = '' then Q := 'T';
  QueryLibInfo(FSdk, Q, Res);
  FApiLv.BeginUpdate();
  try
    FApiLv.Clear();
    SetLength(FApiSymbols, Length(Res));
    SetLength(FApiLibs, Length(Res));
    SetLength(FApiUnits, Length(Res));
    SetLength(FApiSigs, Length(Res));
    SetLength(FApiHtmlFiles, Length(Res));
    for I := 0 to Length(Res) - 1 do
    begin
      FApiLibs[I] := Res[I].LibName;
      FApiUnits[I] := Res[I].UnitName;
      FApiSymbols[I] := Res[I].SymbolName;
      FApiSigs[I] := Res[I].Signature;
      FApiHtmlFiles[I] := Res[I].HtmlFile;
      Row := FApiLv.AddRow(Res[I].LibName);
      FApiLv.SetSubItem(Row, 1, Res[I].UnitName);
      FApiLv.SetSubItem(Row, 2, Res[I].Kind);
      FApiLv.SetSubItem(Row, 3, Res[I].SymbolName);
    end;
    if FLblApiCount <> nil then
      FLblApiCount.Caption := IntToStr(Length(Res)) + ' match(es)';
    SetStatusReady('API "' + Q + '": ' + IntToStr(Length(Res)));
  finally
    FApiLv.EndUpdate();
  end;
  if Length(Res) > 0 then
  begin
    FApiLv.SelectedIndex := 0;
    HandleApiSelect(Self);
  end
  else
  begin
    if FApiDetailSci <> nil then
      FApiDetailSci.LoadReadOnlyText(Tr(FSettings.Lang, 'api_detail_empty'));
    ShowHtmlDocContent('', '<html><body><p>' + Tr(FSettings.Lang, 'api_detail_empty') + '</p></body></html>', False, False);
  end;
end;

procedure TMainIdeForm.ActCheckSyntax(Sender: TObject);
var
  Idx, I, ErrCnt, WarnCnt: Int32;
  T0: UInt64;
  Elapsed: Int64;
  Summary: string;
begin
  Idx := CurrentTabIndex();
  if Idx < 0 then Exit;
  T0 := GetTickCount64();
  RunDiagnosticsForTab(Idx);
  Elapsed := Int64(GetTickCount64() - T0);
  ErrCnt := 0;
  WarnCnt := 0;
  for I := 0 to Length(FTabs[Idx].Diags) - 1 do
  begin
    if LowerAsciiStr(FTabs[Idx].Diags[I].Severity) = 'error' then Inc(ErrCnt)
    else Inc(WarnCnt);
  end;
  if FSettings.Lang = langVi then
    Summary := '[Kiểm tra cú pháp] ' + FTabs[Idx].Title + ': ' + IntToStr(ErrCnt) + ' lỗi, ' +
      IntToStr(WarnCnt) + ' cảnh báo (' + IntToStr(Elapsed) + ' ms)'
  else
    Summary := '[Check Syntax] ' + FTabs[Idx].Title + ': ' + IntToStr(ErrCnt) + ' error(s), ' +
      IntToStr(WarnCnt) + ' warning(s) (' + IntToStr(Elapsed) + ' ms)';
  LogLine(Summary);
  SetStatusReady(Summary);
  if Length(FTabs[Idx].Diags) > 0 then
    FBottomTabs.ActivePageIndex := 1
  else
    FBottomTabs.ActivePageIndex := 0;
end;

procedure TMainIdeForm.ActBuildProject(Sender: TObject); begin RunBuildAction('build', ''); end;
procedure TMainIdeForm.ActRunProject(Sender: TObject); begin RunBuildAction('run', ''); end;
procedure TMainIdeForm.ActTestProject(Sender: TObject); begin RunBuildAction('test', ''); end;

procedure TMainIdeForm.ActFrm2Pas(Sender: TObject);
var
  Idx: Int32;
  LogOut: string;
begin
  Idx := CurrentTabIndex();
  if (Idx < 0) or (not FTabs[Idx].IsFrm) or (FTabs[Idx].FilePath = '') then
  begin
    LogLine('Select an open .frm tab first.');
    Exit;
  end;
  SaveTab(Idx);
  FBottomTabs.ActivePageIndex := 0;
  if CompileFrmWithTool(FSdk.Frm2PasExe, FTabs[Idx].FilePath, LogOut) then
  begin
    LogMultiLine(LogOut);
    PopulateProjectTree();
    SetStatusReady('frm2pas OK');
  end
  else
  begin
    LogMultiLine(LogOut);
    SetStatusReady('frm2pas failed');
  end;
end;

procedure TMainIdeForm.ActCreateIniHere(Sender: TObject);
var
  Dir, MainPas, IniOut: string;
  Idx: Int32;
begin
  if FProject.Valid and (FProject.BaseDir <> '') then Dir := FProject.BaseDir
  else
  begin
    Idx := CurrentTabIndex();
    if (Idx >= 0) and (FTabs[Idx].FilePath <> '') then
      Dir := ExtractFileDir(FTabs[Idx].FilePath)
    else
      Dir := '';
  end;
  if (Dir = '') or (not DirExistsW(Dir)) then
    if not SelectDirectory('Select folder for project.ini', Dir) then Exit;
  MainPas := '';
  Idx := CurrentTabIndex();
  if (Idx >= 0) and (FTabs[Idx].FilePath <> '') then MainPas := FTabs[Idx].FilePath
  else MainPas := FProject.MainFile;
  if CreateDefaultProjectIni(Dir, ExtractFileNameOnly(Dir), MainPas, False, IniOut) then
    OpenProjectIni(IniOut);
end;

procedure TMainIdeForm.ActProjectOptions(Sender: TObject);
var
  Cfg: TFullProjectCfg;
  BaseDir: string;
  Idx: Int32;
begin
  if FProject.Valid and (FProject.IniPath <> '') and FileExistsW(FProject.IniPath) then
    LoadFullProjectCfg(FProject.IniPath, Cfg)
  else
  begin
    BaseDir := '';
    if FProject.Valid and (FProject.BaseDir <> '') then BaseDir := FProject.BaseDir
    else
    begin
      Idx := CurrentTabIndex();
      if (Idx >= 0) and (FTabs[Idx].FilePath <> '') then
        BaseDir := ExtractFileDir(FTabs[Idx].FilePath);
    end;
    if (BaseDir = '') or (not DirExistsW(BaseDir)) then
      if not SelectDirectory('Select project directory', BaseDir) then Exit;
    InitDefaultFullProjectCfg(BaseDir, Cfg);
  end;

  if ShowProjectOptionsDialog(Self, FSettings.Lang, Cfg) then
  begin
    if SaveFullProjectCfg(Cfg) then
    begin
      OpenProjectIni(Cfg.IniPath);
      LogLine('[Project Options] Saved ' + Cfg.IniPath);
      SetStatusReady('Saved project.ini');
    end;
  end;
end;

procedure TMainIdeForm.ActExportApiDocs(Sender: TObject);
var
  SD: TSaveDialog;
  OutPath, LogOut, Ext: string;
  AsMd: Boolean;
begin
  if not FSdk.Valid then Exit;
  SD := TSaveDialog.Create(nil);
  try
    SD.Filter := 'Markdown API Docs (*.md)|*.md|Text API Docs (*.txt)|*.txt';
    SD.DefaultExt := 'md';
    SD.FileName := 'sdk_api_reference.md';
    if not SD.Execute() then Exit;
    OutPath := SD.FileName;
  finally
    SD.Free();
  end;
  Ext := ExtractFileExtLower(OutPath);
  AsMd := (Ext <> '.txt');
  if ExportLibInfoDocs(FSdk, '', '', OutPath, AsMd, LogOut) then
  begin
    LogLine('[libinfo] ' + OutPath);
    OpenFileInTab(OutPath);
    SetStatusReady('Exported API docs');
  end
  else
  begin
    LogMultiLine(LogOut);
    SetStatusReady('libinfo export failed');
  end;
end;

procedure TMainIdeForm.ActExportApiHtml(Sender: TObject);
var
  OutDir, LogOut, IndexHtml: string;
begin
  if not FSdk.Valid then Exit;
  OutDir := PathJoin(FSdk.SdkRoot, 'docs\html');
  if not SelectDirectory('Select output folder for Javadoc HTML Site', OutDir) then Exit;
  if Trim(OutDir) = '' then Exit;
  SetStatusReady('Generating HTML Docs Site...');
  if ExportLibInfoHtmlSite(FSdk, OutDir, LogOut) then
  begin
    LogLine('[libinfo-html] ' + LogOut);
    IndexHtml := PathJoin(OutDir, 'index.html');
    if FileExistsW(IndexHtml) then
      ShellOpen(IndexHtml);
    SetStatusReady('Exported Javadoc HTML docs');
  end
  else
  begin
    LogMultiLine(LogOut);
    SetStatusReady('libinfo HTML export failed');
  end;
end;

procedure TMainIdeForm.ActDebugStartOrContinue(Sender: TObject);
var
  OutLog, ExePath, Summary: string;
  Diags: TDiagList;
  ExitCode: Int32;
  T0, Deadline: UInt64;
  HasBps: Boolean;
begin
  if (FDap <> nil) and FDap.IsActive() then
  begin
    FCurrentDebugLoc := '';
    ClearExecLineInEditors();
    if FSettings.Lang = langVi then
      LogLine('[Debug] Tiếp tục chạy (F5)...')
    else
      LogLine('[Debug] Continue (F5)...');
    FDap.ContinueAsync();
    FDapPolling := True;
    if FIdleTimer <> nil then FIdleTimer.Enabled := True;
    UpdateDebuggerViews();
    SetStatusReady(Tr(FSettings.Lang, 'dbg_running_hint'));
    Exit;
  end;

  if not EnsureProjectLoaded() then
  begin
    ActOpenProject(Self);
    if not EnsureProjectLoaded() then Exit;
  end;
  ActSaveAll(Self);
  FBottomTabs.ActivePageIndex := 0;
  ExePath := GetDebugOutputExe(FProject);
  T0 := GetTickCount64();
  LogLine('=== Debug build (--debug-opdf): ' + FProject.Name + ' ===');
  LogLine('  Target: windows-x86_64 | Flags: ' + DescribeBuildFlags('debug'));
  LogLine('  Main: ' + FProject.MainFile + ' -> ' + ExePath);
  RunPbuildYield(FSdk, 'build', FProject.IniPath, 'debug', @Self.HandleCompilerYield, OutLog, Diags, ExitCode);
  LogMultiLine(OutLog);
  Summary := FormatBuildSummary(FSettings.Lang, 'build(debug)', ExePath,
    ExitCode, Int64(GetTickCount64() - T0), Diags);
  LogLine(Summary);
  PopulateProblemsFromDiags(Diags);
  if ExitCode <> 0 then
  begin
    FBottomTabs.ActivePageIndex := 1;
    SetStatusReady(Summary);
    Exit;
  end;

  if not FileExistsW(ExePath) then
  begin
    LogLine('Debug binary not found: ' + ExePath);
    Exit;
  end;

  FDebugExePath := ExePath;
  FCurrentDebugLoc := '';
  FCurrentDebugFrameId := 0;
  ApplyDesktopLayout(1);
  FBottomTabs.ActivePageIndex := 3;
  HasBps := HasAnyBreakpoints();
  if FDap.StartSession(FSdk.PdrDapExe, ExePath, FProject.BaseDir, not HasBps) then
  begin
    if HasBps then
    begin
      if FSettings.Lang = langVi then
        LogLine('[Debug] Đã gắn trình gỡ lỗi — đồng bộ breakpoint và chạy tới điểm dừng...')
      else
        LogLine('[Debug] Debugger attached — syncing breakpoints and running to first hit...');
    end
    else
    begin
      if FSettings.Lang = langVi then
        LogLine('[Debug] Chưa có breakpoint (F8 / nhấp lề trái) — tạm dừng tại điểm khởi đầu. Hãy đặt breakpoint rồi nhấn F5.')
      else
        LogLine('[Debug] No breakpoints set (F8 / click left margin) — stopping at entry. Set a breakpoint and press F5.');
    end;
    SyncDapBreakpoints();
    FDap.ConfigurationDone();
    Deadline := GetTickCount64() + 450;
    while FDap.IsActive() and (not FDap.IsPaused()) and (GetTickCount64() < Deadline) do
    begin
      FDap.PollEvents();
      if Application <> nil then Application.ProcessMessages();
      Sleep(10);
    end;
    FDapPolling := True;
    if FIdleTimer <> nil then FIdleTimer.Enabled := True;
    UpdateDebuggerViews();
    if not FDap.IsPaused() then
      SetStatusReady('DAP attached: ' + ExtractFileNameOnly(ExePath) + ' (running)');
  end
  else
  begin
    LogLine('DAP error: ' + FormatFriendlyCompilerMsg(FSettings.Lang, 'error', 'dap', FDap.LastError));
    UpdateDebugUiState();
  end;
end;

procedure TMainIdeForm.ActDebugPause(Sender: TObject);
begin
  if (FDap <> nil) and FDap.IsActive() and (not FDap.IsPaused()) then
  begin
    FCurrentDebugLoc := '';
    if FSettings.Lang = langVi then LogLine('[Debug] Tạm dừng (F6)...')
    else LogLine('[Debug] Pause (F6)...');
    FDap.PauseExec();
    UpdateDebuggerViews();
  end;
end;

procedure TMainIdeForm.ActDebugStop(Sender: TObject);
begin
  if FDap <> nil then FDap.Disconnect();
  FDapPolling := False;
  FCurrentDebugLoc := '';
  FCurrentDebugFrameId := 0;
  ClearExecLineInEditors();
  FStackLv.Clear();
  FVarsEditor.RowCount := 1;
  UpdateDebugUiState();
  if FSettings.Lang = langVi then LogLine('[Debug] Đã dừng phiên gỡ lỗi.')
  else LogLine('[Debug] Debug session stopped.');
  SetStatusReady(Tr(FSettings.Lang, 'lbl_ready'));
end;

procedure TMainIdeForm.ActDebugStepOver(Sender: TObject);
begin
  if (FDap <> nil) and FDap.IsActive() and FDap.IsPaused() then
  begin
    FCurrentDebugLoc := '';
    if FSettings.Lang = langVi then LogLine('[Debug] Bước qua (Step Over - F10)...')
    else LogLine('[Debug] Step Over (F10)...');
    FDap.StepOverAsync();
    FDapPolling := True;
    if FIdleTimer <> nil then FIdleTimer.Enabled := True;
    UpdateDebuggerViews();
  end;
end;

procedure TMainIdeForm.ActDebugStepInto(Sender: TObject);
begin
  if (FDap <> nil) and FDap.IsActive() and FDap.IsPaused() then
  begin
    FCurrentDebugLoc := '';
    if FSettings.Lang = langVi then LogLine('[Debug] Bước vào (Step Into - F11)...')
    else LogLine('[Debug] Step Into (F11)...');
    FDap.StepInAsync();
    FDapPolling := True;
    if FIdleTimer <> nil then FIdleTimer.Enabled := True;
    UpdateDebuggerViews();
  end;
end;

procedure TMainIdeForm.ActDebugStepOut(Sender: TObject);
begin
  if (FDap <> nil) and FDap.IsActive() and FDap.IsPaused() then
  begin
    FCurrentDebugLoc := '';
    if FSettings.Lang = langVi then LogLine('[Debug] Bước ra (Step Out - Shift+F11)...')
    else LogLine('[Debug] Step Out (Shift+F11)...');
    FDap.StepOutAsync();
    FDapPolling := True;
    if FIdleTimer <> nil then FIdleTimer.Enabled := True;
    UpdateDebuggerViews();
  end;
end;

procedure TMainIdeForm.ActDebugToggleBreakpoint(Sender: TObject);
var
  Idx: Int32;
begin
  Idx := CurrentTabIndex();
  if (Idx < 0) or (FTabs[Idx].Editor = nil) then Exit;
  HandleSciMarginClick(Self, FTabs[Idx].Editor.CurrentLine(), 1);
end;

procedure TMainIdeForm.ActDebugExceptionBp(Sender: TObject);
var
  Filters: string;
  Parts, Arr: TStringArray;
  I, K, P: Int32;
  S: string;
begin
  if (FDap = nil) or (not FDap.IsActive()) then Exit;
  Filters := '';
  for I := 0 to Length(FExceptionBpFilters) - 1 do
  begin
    if I > 0 then Filters := Filters + ',';
    Filters := Filters + FExceptionBpFilters[I];
  end;
  if not InputQuery(Tr(FSettings.Lang, 'dbg_exception_bp'),
    'Exception filters (comma-separated, e.g. raised,uncaught):', Filters) then Exit;
  S := Filters;
  SetLength(Parts, 0);
  while Length(S) > 0 do
  begin
    P := Pos(',', S);
    if P > 0 then
    begin
      K := Length(Parts);
      SetLength(Parts, K + 1);
      Parts[K] := Trim(Copy(S, 1, P - 1));
      S := Copy(S, P + 1, Length(S) - P);
    end
    else
    begin
      K := Length(Parts);
      SetLength(Parts, K + 1);
      Parts[K] := Trim(S);
      S := '';
    end;
  end;
  SetLength(Arr, 0);
  for I := 0 to Length(Parts) - 1 do
  begin
    if Parts[I] = '' then Continue;
    K := Length(Arr);
    SetLength(Arr, K + 1);
    Arr[K] := Parts[I];
  end;
  FExceptionBpFilters := Arr;
  if not FDap.SetExceptionBreakpoints(Arr) then
  begin
    LogLine('[Debug] SetExceptionBreakpoints failed: ' + FDap.LastError);
    SetStatusReady('Exception breakpoint: ' + FDap.LastError);
    Exit;
  end;
  SetStatusReady('Exception breakpoints set: ' + IntToStr(Length(Arr)));
  LogLine('[Debug] Exception breakpoints: ' + Filters);
end;

procedure TMainIdeForm.ActDebugEval(Sender: TObject);
var
  Expr, ResStr: string;
begin
  if (FDap = nil) or (not FDap.IsActive()) then
  begin
    if FSettings.Lang = langVi then
      LogLine('[Debug] Hãy bắt đầu phiên gỡ lỗi (F5) và dừng tại breakpoint trước khi Eval.')
    else
      LogLine('[Debug] Start a debug session (F5) and pause at a breakpoint before evaluating.');
    Exit;
  end;
  Expr := Trim(FEvalEdit.Text);
  if Expr = '' then
    if not InputQuery('Evaluate Expression', 'Expression:', Expr) then Exit;
  if Expr = '' then Exit;
  if FDap.EvaluateExpr(FCurrentDebugFrameId, Expr, ResStr) then
  begin
    FVarsEditor.SetValue(Expr, ResStr);
    LogLine('[Eval] ' + Expr + ' = ' + ResStr);
  end
  else
  begin
    if FSettings.Lang = langVi then
      LogLine('[Eval] Lỗi (' + Expr + '): ' + ResStr)
    else
      LogLine('[Eval] Failed (' + Expr + '): ' + ResStr);
    if Pos('.', Expr) >= 0 then
    begin
      if FSettings.Lang = langVi then
        LogLine('  -> Gợi ý: Trình gỡ lỗi chỉ đọc biến/trường dữ liệu (vd: Self.FCount, LblInfo.FCaption, Acc), không gọi được hàm property (như .Caption).')
      else
        LogLine('  -> Hint: Debugger inspects variables & raw fields (e.g. Self.FCount, LblInfo.FCaption, Acc), not getter properties (like .Caption).');
    end;
  end;
end;

procedure TMainIdeForm.ActWatchAdd(Sender: TObject);
var
  Expr: string;
begin
  if (FDap = nil) or (not FDap.IsActive()) then Exit;
  Expr := Trim(FWatchEdit.Text);
  if Expr = '' then Exit;
  SetLength(FWatches, Length(FWatches) + 1);
  FWatches[Length(FWatches) - 1] := Expr;
  FWatchEdit.Text := '';
  UpdateWatchPanel();
end;

procedure TMainIdeForm.ActWatchRemove(Sender: TObject);
var
  R: Int32;
  I: Int32;
begin
  if (FDap = nil) or (not FDap.IsActive()) then Exit;
  R := FWatchLv.SelectedIndex;
  if R < 0 then Exit;
  for I := R to Length(FWatches) - 2 do
    FWatches[I] := FWatches[I + 1];
  SetLength(FWatches, Length(FWatches) - 1);
  UpdateWatchPanel();
end;

procedure TMainIdeForm.UpdateWatchPanel;
var
  I, Row: Int32;
  ResStr: string;
begin
  if FWatchLv = nil then Exit;
  FWatchLv.BeginUpdate();
  try
    FWatchLv.Clear();
    for I := 0 to Length(FWatches) - 1 do
    begin
      if (FDap = nil) or (not FDap.IsActive()) or (not FDap.IsPaused()) then
        ResStr := '(pause to evaluate)'
      else if not FDap.EvaluateExpr(FCurrentDebugFrameId, FWatches[I], ResStr) then
        ResStr := 'ERROR: ' + ResStr;
      Row := FWatchLv.AddRow(FWatches[I]);
      FWatchLv.SetSubItem(Row, 1, ResStr);
    end;
  finally
    FWatchLv.EndUpdate();
  end;
end;

procedure TMainIdeForm.ActDebugGuide(Sender: TObject);
begin
  ShowDebugGuideDialog(Self, FSettings.Lang);
end;

procedure TMainIdeForm.ActSettingsDialog(Sender: TObject);
var
  OldLang: TIdeLang;
begin
  OldLang := FSettings.Lang;
  if ShowSettingsDialog(Self, FSettings) then
  begin
    ApplySettingsToEditors();
    if FSettings.Lang <> OldLang then
      ApplyLanguage(FSettings.Lang)
    else
    begin
      BuildMenus();
      SaveIdeSettings(FSettingsPath, FSettings);
    end;
  end;
end;

procedure TMainIdeForm.ActLangVi(Sender: TObject); begin ApplyLanguage(langVi); end;
procedure TMainIdeForm.ActLangEn(Sender: TObject); begin ApplyLanguage(langEn); end;

procedure TMainIdeForm.ActPlugins(Sender: TObject);
var
  I, K: Int32;
  Rec: TPluginRecord;
  Lbl: string;
  L: TIdeLang;
begin
  L := FSettings.Lang;
  if FPlugins = nil then Exit;
  { Rebuild the plugins submenu each time it opens }
  { For now, log the plugin list and show status }
  K := FPlugins.Count();
  for I := 0 to K - 1 do
  begin
    Rec := FPlugins.Item(I);
    if Rec.Loaded then
      Lbl := Tr(L, 'msg_plugin_loaded') + ' ' + Rec.Name
    else
      Lbl := Tr(L, 'msg_plugin_failed') + ' ' + Rec.Name + ': ' + Rec.Error;
    LogLine('[Plugin] ' + Lbl);
  end;
  if K = 0 then LogLine(Tr(L, 'msg_plugin_none'))
  else SetStatusReady(IntToStr(K) + ' plugin(s) loaded');
end;
procedure TMainIdeForm.ActThemeLight(Sender: TObject); begin SetEditorTheme(etLight); end;
procedure TMainIdeForm.ActThemeDark(Sender: TObject); begin SetEditorTheme(etDark); end;
procedure TMainIdeForm.ActThemeBlue(Sender: TObject); begin SetEditorTheme(etClassicBlue); end;
procedure TMainIdeForm.ActThemeSolar(Sender: TObject); begin SetEditorTheme(etSolarized); end;

procedure TMainIdeForm.ActThemeCustomize(Sender: TObject);
begin
  if ShowThemeCustomizeDialog(Self, FSettings.Lang, FSettings) then
  begin
    ApplySettingsToEditors();
    BuildMenus();
    SaveIdeSettings(FSettingsPath, FSettings);
    SetStatusReady(Tr(FSettings.Lang, 'btn_theme_apply'));
  end;
end;

procedure TMainIdeForm.ActAbout(Sender: TObject);
begin
  ShowAboutDialog(Self, FSettings.Lang, FSdk.SdkRoot);
end;

function TMainIdeForm.FindPageIndexByCaption(APageControl: TPageControl; const ACaption: string): Int32;
var
  I: Int32;
begin
  Result := -1;
  for I := 0 to APageControl.PageCount() - 1 do
    if APageControl.GetPage(I).Caption = ACaption then Exit(I);
end;

procedure TMainIdeForm.ActViewGit(Sender: TObject);
var
  Pg: Int32;
begin
  if FGitPanel <> nil then FGitPanel.Refresh();
  if FBottomTabs <> nil then
  begin
    Pg := FindPageIndexByCaption(FBottomTabs, Tr(FSettings.Lang, 'tab_git'));
    if Pg >= 0 then FBottomTabs.ActivePageIndex := Pg;
  end;
end;

procedure TMainIdeForm.ActViewTerminal(Sender: TObject);
var
  Pg: Int32;
begin
  if FBottomTabs <> nil then
  begin
    Pg := FindPageIndexByCaption(FBottomTabs, Tr(FSettings.Lang, 'tab_terminal'));
    if Pg >= 0 then FBottomTabs.ActivePageIndex := Pg;
  end;
end;

procedure TMainIdeForm.ActKeybindings(Sender: TObject);
begin
  if TKeyBindingsDialog.Show(Self, FSettings.Lang, FSettings) then
  begin
    ApplyKeybindings();
    SaveIdeSettings(FSettingsPath, FSettings);
  end;
end;

function TMainIdeForm.KeyToShortcutString(Key: UInt16; Shift: TShiftState): string;
var
  Parts: TStringArray;
  N: Int32;
  KeyName: string;
begin
  SetLength(Parts, 0);
  N := 0;
  if ssShift in Shift then
  begin
    SetLength(Parts, N + 1); Parts[N] := 'Shift'; Inc(N);
  end;
  if ssCtrl in Shift then
  begin
    SetLength(Parts, N + 1); Parts[N] := 'Ctrl'; Inc(N);
  end;
  if ssAlt in Shift then
  begin
    SetLength(Parts, N + 1); Parts[N] := 'Alt'; Inc(N);
  end;
  if Key = VK_BACK_KEY then KeyName := 'Back'
  else if Key = VK_TAB_KEY then KeyName := 'Tab'
  else if Key = VK_RETURN_KEY then KeyName := 'Enter'
  else if Key = VK_ESCAPE_KEY then KeyName := 'Esc'
  else if Key = VK_SPACE_KEY then KeyName := 'Space'
  else if (Key >= $70) and (Key <= $7B) then KeyName := 'F' + IntToStr(Key - $70 + 1)
  else if (Key >= Ord('0')) and (Key <= Ord('9')) then KeyName := Chr(Key)
  else if (Key >= Ord('A')) and (Key <= Ord('Z')) then KeyName := Chr(Key)
  else KeyName := IntToStr(Key);
  if KeyName <> '' then
  begin
    SetLength(Parts, N + 1); Parts[N] := KeyName; Inc(N);
  end;
  Result := '';
  if N > 0 then
  begin
    Result := Parts[0];
    for N := 1 to Length(Parts) - 1 do
      Result := Parts[N] + '+' + Result;
  end;
end;

function TMainIdeForm.FindCommandByShortcut(const AShortcut: string): string;
var
  I: Int32;
  Entry, CmdId, Sc: string;
  EqP: Int32;
begin
  Result := '';
  for I := 0 to Length(FSettings.Keybindings) - 1 do
  begin
    Entry := FSettings.Keybindings[I];
    EqP := Pos('=', Entry);
    if EqP <= 0 then Continue;
    CmdId := Copy(Entry, 0, EqP - 1);
    Sc := Copy(Entry, EqP + 1, Length(Entry) - EqP);
    if LowerAsciiStr(Sc) = LowerAsciiStr(AShortcut) then
    begin
      Result := CmdId;
      Exit;
    end;
  end;
end;

procedure TMainIdeForm.ApplyKeybindings();
var
  I: Int32;
  Entry, CmdId, Sc: string;
  EqP: Int32;
begin
  { Apply saved keybindings (id=shortcut) to the command registry }
  for I := 0 to Length(FSettings.Keybindings) - 1 do
  begin
    Entry := FSettings.Keybindings[I];
    EqP := Pos('=', Entry);
    if EqP <= 0 then Continue;
    CmdId := Copy(Entry, 0, EqP - 1);
    Sc := Copy(Entry, EqP + 1, Length(Entry) - EqP);
    CommandRegistry.SetShortcut(CmdId, Sc);
  end;
  BuildMenus();
end;

function TMainIdeForm.RunSelfTest(): Boolean;
var
  TmpRoot, MainPas, HelperPas, OutLog, FrmText, DefFile, CompItems, EvalRes, CaretWord: string;
  CreatedIni, SavedIni: string;
  TabIdx, DefLine, ExitCode, PrevW, NewW, SPos, EPos, StepLine1, StepLine2: Int32;
  DapDeadline: UInt64;
  Diags: TDiagList;
  ApiRes: TApiList;
  Matches: TSearchMatchList;
  Xrefs: TXrefList;
  Frames: TDapFrameList;
  Vars: TDapVarList;
  LoadedSettings: TIdeSettings;
  FullCfg, ReloadCfg: TFullProjectCfg;
  DocMdPath, DocTxt: string;
  FrmTabIdx, PrevTabCnt, CloseX, CloseY: Int32;
begin
  Result := True;
  HandleNeeded();

  { Verify startup does NOT pre-populate TFlat / slow down initial IDE load }
  if (FApiQueryEdit.Text <> '') or (FApiLv.GetItemCount() <> 0) then
  begin
    WriteLn('[FAIL] Startup should not auto-search API SDK (query="',
      FApiQueryEdit.Text, '", rows=', FApiLv.GetItemCount(), ')');
    Exit(False);
  end;

  if not FSdk.Valid then
  begin
    WriteLn('[FAIL] DiscoverSdkPaths');
    Exit(False);
  end;
  if Pos('..', FSdk.SdkRoot) >= 0 then
  begin
    WriteLn('[FAIL] DiscoverSdkPaths returned uncanonicalized SdkRoot: ', FSdk.SdkRoot);
    Exit(False);
  end;

  { Test New Project Wizard helper CreateNewProjectEx + Reopen + RecentProjects }
  TmpRoot := PathJoin(GetTempDirPath(), 'pascal_ide_selftest_ws');
  EnsureDirW(TmpRoot);
  FSettingsPath := PathJoin(TmpRoot, 'pascal_ide.ini');
  FSettings := DefaultIdeSettings();
  ApplySettingsToEditors();
  if not CreateNewProjectEx(FSdk, False, 'ide_test_proj', TmpRoot, 'minimal', CreatedIni, OutLog) then
  begin
    WriteLn('[FAIL] CreateNewProjectEx: ', OutLog);
    Exit(False);
  end;

  HelperPas := PathJoin(ExtractFileDir(CreatedIni), 'uhelper.pas');
  MainPas := PathJoin(ExtractFileDir(CreatedIni), 'main.pas');

  WriteFileUtf8(HelperPas,
    'unit uhelper;' + #10 +
    'interface' + #10 +
    'function AddNums(A, B: Int32): Int32;' + #10 +
    'implementation' + #10 +
    'function AddNums(A, B: Int32): Int32;' + #10 +
    'begin' + #10 +
    '  Result := A + B;' + #10 +
    'end;' + #10 +
    'end.' + #10);

  WriteFileUtf8(MainPas,
    'program ide_selftest;' + #10 +
    'uses uhelper;' + #10 +
    'var' + #10 +
    '  SumVal: Int32;' + #10 +
    'begin' + #10 +
    '  // Tieng Viet UTF-8 test' + #10 +
    '  SumVal := AddNums(19, 23);' + #10 +
    '  WriteLn(SumVal);' + #10 +
    'end.' + #10);

  if not OpenProjectIni(CreatedIni) then
  begin
    WriteLn('[FAIL] OpenProjectIni');
    Exit(False);
  end;

  TabIdx := CurrentTabIndex();
  if (TabIdx < 0) or (FTabs[TabIdx].Editor = nil) then
  begin
    WriteLn('[FAIL] OpenFileInTab');
    Exit(False);
  end;

  { Test Light theme default + Multi-lexer detection + Settings persistence }
  if FSettings.Theme <> etLight then
  begin
    WriteLn('[FAIL] Default theme is not etLight');
    Exit(False);
  end;
  if (DetectLexerForFile('a.ini') <> 'props') or (DetectLexerForFile('app.rc') <> 'cpp') or
    (DetectLexerForFile('build.bat') <> 'batch') or (DetectLexerForFile('cfg.json') <> 'json') then
  begin
    WriteLn('[FAIL] DetectLexerForFile multi-file check');
    Exit(False);
  end;
  SavedIni := PathJoin(TmpRoot, 'test_settings.ini');
  FSettings.Theme := etDark;
  SaveIdeSettings(SavedIni, FSettings);
  LoadIdeSettings(SavedIni, LoadedSettings);
  if LoadedSettings.Theme <> etDark then
  begin
    WriteLn('[FAIL] Settings save/load roundtrip');
    Exit(False);
  end;
  FSettings.Theme := etLight;
  ApplySettingsToEditors();

  { Test EN/VI bilingual switch + Toolbar overflow calculation + TSplitter target }
  ApplyLanguage(langEn);
  if FProjectHdr.Caption <> 'Project' then
  begin
    WriteLn('[FAIL] English localization: got "', FProjectHdr.Caption, '"');
    Exit(False);
  end;
  ApplyLanguage(langVi);
  if FProjectHdr.Caption <> 'Dự án' then
  begin
    WriteLn('[FAIL] Vietnamese localization: got "', FProjectHdr.Caption, '"');
    Exit(False);
  end;

  PrevW := FTabs[TabIdx].Editor.Width;
  FBottomPanel.Height := 140;
  FLeftPanel.Width := 300;
  Realign();
  NewW := FTabs[TabIdx].Editor.Width;
  if NewW = PrevW then
  begin
    WriteLn('[FAIL] Realign/Splitter resize did not resize TScintilla (PrevW=', PrevW, ', NewW=', NewW, ')');
    Exit(False);
  end;
  if FToolBar.OverflowCount() < 0 then
  begin
    WriteLn('[FAIL] OverflowCount invalid');
    Exit(False);
  end;

  { Test UTF-8 Vietnamese roundtrip + --check diagnostics }
  FTabs[TabIdx].Editor.LoadText('// Tiếng Việt: xin chào Pascal Win64' + #10 + FTabs[TabIdx].Editor.GetText());
  if Pos('xin chào', FTabs[TabIdx].Editor.GetText()) < 0 then
  begin
    WriteLn('[FAIL] TScintilla UTF-8 roundtrip');
    Exit(False);
  end;
  SaveTab(TabIdx);

  WriteFileUtf8(PathJoin(ExtractFileDir(CreatedIni), 'bad_check.pas'),
    'program bad_check;' + #10 +
    'begin' + #10 +
    '  UnknownSymbolCall(123);' + #10 +
    'end.' + #10);
  CheckFileDiagnostics(FSdk, PathJoin(ExtractFileDir(CreatedIni), 'bad_check.pas'),
    BuildActiveUnitPaths(), Diags, OutLog);
  if Length(Diags) = 0 then
  begin
    WriteLn('[FAIL] CheckFileDiagnostics returned 0 errors');
    Exit(False);
  end;
  DeleteFilePath(PathJoin(ExtractFileDir(CreatedIni), 'bad_check.pas'));
  WriteLn('[PASS] Phase 1: Light theme + i18n EN/VI + Realign + UTF-8 + diagnostics (', Length(Diags), ')');

  { Test pbuild minimal }
  RunPbuild(FSdk, 'build', FProject.IniPath, 'minimal', OutLog, Diags, ExitCode);
  if ExitCode <> 0 then
  begin
    WriteLn('[FAIL] pbuild minimal failed: ', OutLog);
    Exit(False);
  end;
  WriteLn('[PASS] Phase 1: Project wizard + pbuild build minimal');

  { Phase 2: Scintilla ABI (WordAtCaret + FindAndSelect) + xref + libinfo + autocomplete }
  FTabs[TabIdx].Editor.GotoLineCol(8, 15);
  CaretWord := FTabs[TabIdx].Editor.WordAtCaret(SPos, EPos);
  if CaretWord <> 'AddNums' then
  begin
    WriteLn('[FAIL] Scintilla WordAtCaret returned "', CaretWord, '" expected "AddNums"');
    Exit(False);
  end;
  if not FTabs[TabIdx].Editor.FindAndSelect('SumVal', False, True) then
  begin
    WriteLn('[FAIL] Scintilla FindAndSelect("SumVal") returned False');
    Exit(False);
  end;

  AnalyzeXref(FSdk, MainPas, BuildActiveUnitPaths(), Xrefs);
  if not FindDefinition(FSdk, MainPas, ExtractFileDir(CreatedIni), BuildActiveUnitPaths(),
    8, 15, CaretWord, DefFile, DefLine) then
  begin
    WriteLn('[FAIL] FindDefinition for ', CaretWord);
    Exit(False);
  end;
  FindUsages(FSdk, MainPas, BuildActiveUnitPaths(), 8, 15, CaretWord, Matches);
  if Length(Matches) = 0 then
  begin
    WriteLn('[FAIL] FindUsages');
    Exit(False);
  end;
  QueryLibInfo(FSdk, 'TPageControl', ApiRes);
  if Length(ApiRes) = 0 then
  begin
    WriteLn('[FAIL] QueryLibInfo');
    Exit(False);
  end;
  CompItems := CollectCompletions(FSdk, MainPas, BuildActiveUnitPaths(), 'Add');
  if Pos('AddNums', CompItems) < 0 then
  begin
    WriteLn('[FAIL] CollectCompletions');
    Exit(False);
  end;
  WriteLn('[PASS] Phase 2: Scintilla WordAtCaret/FindAndSelect + xref (', Length(Xrefs), '), GoDef -> ',
    ExtractFileNameOnly(DefFile), ':', DefLine, ', libinfo (', Length(ApiRes), '), autocomplete');

  { Phase 3: Debug build + real OPDF breakpoint + StepOver + EvaluateExpr }
  RunPbuild(FSdk, 'build', FProject.IniPath, 'debug', OutLog, Diags, ExitCode);
  if ExitCode <> 0 then
  begin
    WriteLn('[FAIL] pbuild debug failed: ', OutLog);
    Exit(False);
  end;
  if not FDap.StartSession(FSdk.PdrDapExe, GetDebugOutputExe(FProject), ExtractFileDir(CreatedIni), False) then
  begin
    WriteLn('[FAIL] TDapClient StartSession: ', FDap.LastError);
    Exit(False);
  end;
  if (not FDap.SetBreakpoints(MainPas, [8])) or (FDap.LastBpVerifiedCount < 1) then
  begin
    WriteLn('[FAIL] SetBreakpoints not verified: ', FDap.LastBpSummary);
    FDap.Disconnect();
    Exit(False);
  end;
  FDap.ConfigurationDone();
  DapDeadline := GetTickCount64() + 2500;
  while FDap.IsActive() and (not FDap.IsPaused()) and (GetTickCount64() < DapDeadline) do
  begin
    FDap.PollEvents();
    Sleep(15);
  end;
  if (not FDap.IsPaused()) or (not FDap.QueryStackTrace(Frames)) or (Length(Frames) = 0) then
  begin
    WriteLn('[FAIL] TDapClient breakpoint pause / QueryStackTrace');
    FDap.Disconnect();
    Exit(False);
  end;
  StepLine1 := Frames[0].Line;
  if (StepLine1 <= 0) or (Frames[0].FilePath = '') then
  begin
    WriteLn('[FAIL] OPDF frame missing line/file: line=', StepLine1, ' file=', Frames[0].FilePath);
    FDap.Disconnect();
    Exit(False);
  end;
  FTabs[TabIdx].Editor.SetCurrentExecLine(StepLine1);
  if not FDap.StepOver() then
  begin
    WriteLn('[FAIL] TDapClient StepOver');
    FDap.Disconnect();
    Exit(False);
  end;
  DapDeadline := GetTickCount64() + 2000;
  while FDap.IsActive() and (not FDap.IsPaused()) and (GetTickCount64() < DapDeadline) do
  begin
    FDap.PollEvents();
    Sleep(15);
  end;
  if (not FDap.QueryStackTrace(Frames)) or (Length(Frames) = 0) then
  begin
    WriteLn('[FAIL] TDapClient QueryStackTrace after StepOver');
    FDap.Disconnect();
    Exit(False);
  end;
  StepLine2 := Frames[0].Line;
  if StepLine2 = StepLine1 then
  begin
    WriteLn('[FAIL] StepOver did not advance line (still line ', StepLine2, ')');
    FDap.Disconnect();
    Exit(False);
  end;
  FDap.QueryVariables(Frames[0].Id, Vars);
  if not FDap.EvaluateExpr(Frames[0].Id, 'SumVal', EvalRes) then
  begin
    WriteLn('[FAIL] TDapClient EvaluateExpr(SumVal): ', EvalRes);
    FDap.Disconnect();
    Exit(False);
  end;
  if EvalRes <> '42' then
  begin
    WriteLn('[FAIL] TDapClient EvaluateExpr(SumVal)=', EvalRes, ' expected 42');
    FDap.Disconnect();
    Exit(False);
  end;
  FTabs[TabIdx].Editor.ClearCurrentExecLine();
  FDap.ContinueExec();
  FDap.Disconnect();
  WriteLn('[PASS] Phase 3: Real OPDF breakpoint (', StepLine1, ' -> StepOver ', StepLine2,
    '), frames=', Length(Frames), ', SumVal=', EvalRes);

  { Phase 3b: .frm text editing + frm2pas CLI tool integration }
  FrmText :=
    'object LayForm: TForm' + #10 +
    '  Width = 640' + #10 +
    '  Height = 400' + #10 +
    '  object Dock1: TUiDockLayout' + #10 +
    '    Align = alClient' + #10 +
    '    object TopFlex: TUiFlexLayout' + #10 +
    '      Dock = udTop' + #10 +
    '      Height = 36' + #10 +
    '      object EdQ: TEdit' + #10 +
    '        Flex = 1.0' + #10 +
    '      end' + #10 +
    '    end' + #10 +
    '    object Grid1: TUiGridLayout' + #10 +
    '      Dock = udCenter' + #10 +
    '      ColumnSpecs = (1.0, 1.0)' + #10 +
    '      object CardA: TFlatCard' + #10 +
    '        GridCol = 0' + #10 +
    '        GridRow = 0' + #10 +
    '      end' + #10 +
    '    end' + #10 +
    '  end' + #10 +
    'end' + #10;
  WriteFileUtf8(PathJoin(ExtractFileDir(CreatedIni), 'layout_check.frm'), FrmText);
  TabIdx := OpenFileInTab(PathJoin(ExtractFileDir(CreatedIni), 'layout_check.frm'));
  if (TabIdx < 0) or (not FTabs[TabIdx].IsFrm) or (Length(FStructNodes) = 0) then
  begin
    WriteLn('[FAIL] Phase 3b: .frm open or structure parsing failed');
    Exit(False);
  end;
  if FileExistsW(FSdk.Frm2PasExe) then
    if not CompileFrmWithTool(FSdk.Frm2PasExe, PathJoin(ExtractFileDir(CreatedIni), 'layout_check.frm'), OutLog) then
  begin
    WriteLn('[FAIL] Phase 4: frm2pas layout_check.frm failed: ', OutLog);
    CloseTab(TabIdx);
    Exit(False);
  end;
  CloseTab(TabIdx);
  WriteLn('[PASS] Phase 3 & 4: .frm structure + frm2pas + LoadAppExeIcon');
  if LoadAppExeIcon(False) = nil then
  begin
    WriteLn('[FAIL] LoadAppExeIcon returned nil');
    Exit(False);
  end;

  { Phase 5: Project Options round-trip + UI Libs QueryLibInfo + libinfo --export-md }
  LoadFullProjectCfg(CreatedIni, FullCfg);
  FullCfg.IconFile := 'app.ico';
  FullCfg.Version := '2.1.0.0';
  FullCfg.Author := 'Nguyễn Đức Thịnh';
  FullCfg.Description := 'Ứng dụng thử nghiệm có dấu cách';
  FullCfg.FmtMode := 'check';
  FullCfg.LintMode := 'on';
  FullCfg.LintDisable := 'LINT-004';
  FullCfg.MaxRoutineLines := 200;
  SetLength(FullCfg.CopyAssets, 1);
  FullCfg.CopyAssets[0] := 'assets\hello.txt';
  FullCfg.ExtraSections := '[profile.release]' + #10 + 'define=PROD_OK' + #10;
  SetLength(FullCfg.Deps, 2);
  FullCfg.Deps[0] := '..\lib_core';
  FullCfg.Deps[1] := '..\lib_ui';
  SetLength(FullCfg.FrmFiles, 1);
  FullCfg.FrmFiles[0] := 'main.frm';
  if not SaveFullProjectCfg(FullCfg) then
  begin
    WriteLn('[FAIL] Phase 5: SaveFullProjectCfg failed');
    Exit(False);
  end;
  if (not LoadFullProjectCfg(CreatedIni, ReloadCfg)) or
    (Length(ReloadCfg.Deps) <> 2) or (ReloadCfg.Deps[0] <> '..\lib_core') or
    (ReloadCfg.Deps[1] <> '..\lib_ui') or (Length(ReloadCfg.FrmFiles) <> 1) or
    (ReloadCfg.IconFile <> 'app.ico') or
    (ReloadCfg.Version <> '2.1.0.0') or
    (ReloadCfg.Description <> 'Ứng dụng thử nghiệm có dấu cách') or
    (ReloadCfg.LintMode <> 'on') or (ReloadCfg.LintDisable <> 'LINT-004') or
    (ReloadCfg.MaxRoutineLines <> 200) or (Length(ReloadCfg.CopyAssets) <> 1) or
    (Pos('PROD_OK', ReloadCfg.ExtraSections) < 0) then
  begin
    WriteLn('[FAIL] Phase 5: FullProjectCfg round-trip mismatch');
    Exit(False);
  end;
  QueryLibInfo(FSdk, 'TFlatButton', ApiRes);
  if Length(ApiRes) = 0 then
  begin
    WriteLn('[FAIL] Phase 5: QueryLibInfo missing TFlatButton');
    Exit(False);
  end;
  QueryLibInfo(FSdk, 'TLineChart', ApiRes);
  if Length(ApiRes) = 0 then
  begin
    WriteLn('[FAIL] Phase 5: QueryLibInfo missing TLineChart');
    Exit(False);
  end;
  DocMdPath := PathJoin(TmpRoot, 'flat_api.md');
  if (not ExportLibInfoDocs(FSdk, FSdk.FlatUiLib, 'flat.controls', DocMdPath, True, OutLog)) or
    (not ReadFileUtf8(DocMdPath, DocTxt)) or (Pos('Mẫu sử dụng', DocTxt) < 0) then
  begin
    WriteLn('[FAIL] Phase 5: libinfo --export-md failed: ', OutLog);
    Exit(False);
  end;
  DocMdPath := PathJoin(TmpRoot, 'html_docs');
  if (not ExportLibInfoHtmlSite(FSdk, DocMdPath, OutLog)) or
    (not FileExistsW(PathJoin(DocMdPath, 'index.html'))) or
    (not FileExistsW(PathJoin(DocMdPath, 'hierarchy.html'))) or
    (not FileExistsW(PathJoin(DocMdPath, 'assets\search_index.js'))) then
  begin
    WriteLn('[FAIL] Phase 5: libinfo --export-html failed: ', OutLog);
    Exit(False);
  end;
  WriteLn('[PASS] Phase 5: FullProjectCfg round-trip + UI Libs libinfo + --export-md + --export-html (', Length(DocTxt), ' B)');

  { Layer 1 & Layer 3 verification inside IDE: pasfmt + --check --lint diagnostics }
  DocMdPath := PathJoin(TmpRoot, 'style_lint_probe.pas');
  WriteFileUtf8(DocMdPath,
    'PROGRAM StyleLintProbe;' + #13#10 +
    'uses ClassicPascalTypes;' + #10 +
    'var' + #10 +
    '  LegacyX: Integer;' + #10 +
    'BEGIN' + #10 +
    '  LegacyX := 1;' + #10 +
    'END.');
  if (not RunPasFmt(FSdk, DocMdPath, True, OutLog)) or
    (not ReadFileUtf8(DocMdPath, DocTxt)) or (Pos('program StyleLintProbe;', DocTxt) < 0) then
  begin
    WriteLn('[FAIL] Phase 5b: RunPasFmt formatting failed: ', OutLog);
    Exit(False);
  end;
  CheckFileDiagnostics(FSdk, DocMdPath, BuildActiveUnitPaths(), Diags, OutLog);
  if (Length(Diags) = 0) or (Pos('LINT-001', Diags[0].Message) < 0) then
  begin
    WriteLn('[FAIL] Phase 5b: IDE --lint diagnostic missing LINT-001: ', OutLog);
    Exit(False);
  end;
  DeleteFilePath(DocMdPath);
  WriteLn('[PASS] Phase 5b: IDE pasfmt + --check --lint diagnostics (', Diags[0].Kind, ')');

  { Phase 6: 8 Systematic Menus, Structure Parser, Live SDK API Browser, Docs Viewer, F12 Form/Unit }
  if (FMainMenu = nil) or (WinGetMenuItemCount(FMainMenu.Handle) <> 8) then
  begin
    WriteLn('[FAIL] Phase 6: Systematic menu hierarchy expected 8 top-level menus');
    Exit(False);
  end;
  QueryLibInfo(FSdk, 'HWND', ApiRes);
  if (Length(ApiRes) = 0) or (Pos(':', ApiRes[0].UnitName) >= 0) then
  begin
    WriteLn('[FAIL] Phase 6: QueryLibInfo(HWND) returned invalid/colon unit');
    Exit(False);
  end;
  if (not QueryLibInfoUnit(FSdk, 'libgui.a', 'gui.win32', DocTxt)) or (Pos('HWND', DocTxt) < 0) then
  begin
    WriteLn('[FAIL] Phase 6: QueryLibInfoUnit(gui.win32) failed');
    Exit(False);
  end;
  if (not QueryLibInfoUnitHtml(FSdk, 'libgui.a', 'gui.win32', '', DocMdPath, DocTxt)) or
    (Length(DocTxt) < 500) then
  begin
    WriteLn('[FAIL] Phase 6: QueryLibInfoUnitHtml(gui.win32) failed');
    Exit(False);
  end;
  FApiQueryEdit.Text := 'TFlatButton';
  ActSearchApi(Self);
  if (FApiLv.GetItemCount() = 0) or (FApiDetailSci = nil) or
    (Pos('TFlatButton', FApiDetailSci.GetText()) < 0) or
    (Length(FCurrentDocHtml) < 500) or (Trim(FApiHtmlViewer.Text) = '') then
  begin
    WriteLn('[FAIL] Phase 6: Live SDK API Browser failed to populate Code/HTML viewer');
    Exit(False);
  end;
  DocTxt := FApiHtmlViewer.Text;
  if (Pos('flat.controls', DocTxt) < 0) or (Pos('TFlatButton', DocTxt) < 0) or
    (Pos('Copytype', DocTxt) >= 0) or (Pos('???', DocTxt) >= 0) then
  begin
    WriteLn('[FAIL] Phase 6: HTML DocViewer content corrupt for flat.controls: ', Copy(DocTxt, 0, 240));
    Exit(False);
  end;
  if (not QueryLibInfoUnitHtml(FSdk, 'libflatui.a', 'flat.base', '', DocMdPath, DocTxt)) or
    (Length(DocTxt) < 500) then
  begin
    WriteLn('[FAIL] Phase 6: QueryLibInfoUnitHtml(flat.base) failed');
    Exit(False);
  end;
  ShowHtmlDocContent(DocMdPath, DocTxt, False, True, 'TFlatEmbeddedEdit');
  DocTxt := FApiHtmlViewer.Text;
  if (Pos('FLAT_VK_RETURN', DocTxt) < 0) or (Pos('FLAT_BORDER_ALPHA', DocTxt) < 0) or
    (Pos('TFlatNavSelectEvent', DocTxt) < 0) or (Pos('TFlatEmbeddedEdit', DocTxt) < 0) or
    (Pos('Obj.Free()', DocTxt) < 0) then
  begin
    WriteLn('[FAIL] Phase 6: flat.base post-SVG/post-button HTML content missing! len=', Length(DocTxt));
    Exit(False);
  end;
  ActOpenDocsErrors(Self);
  DocTxt := FApiHtmlViewer.Text;
  if (Pos('LINT-001', DocTxt) < 0) or (Pos('Sử dụng kiểu', DocTxt) < 0) or
    (Pos('LINT-006', DocTxt) < 0) or (Pos('Destroy thiếu', DocTxt) < 0) or
    (Pos('???', DocTxt) >= 0) then
  begin
    WriteLn('[FAIL] Phase 6: HTML DocViewer UTF-8 / multi-card check failed for errors.html');
    Exit(False);
  end;
  ActApiDocHome(Self);
  if Pos('index.html', LowerCase(FCurrentDocPath)) < 0 then
  begin
    WriteLn('[FAIL] Phase 6: ActApiDocHome did not load index.html (got: ', FCurrentDocPath, ')');
    Exit(False);
  end;

  TabIdx := OpenFileInTab(MainPas);
  if (TabIdx < 0) or (Length(FStructNodes) = 0) then
  begin
    WriteLn('[FAIL] Phase 6: Structure parser returned 0 items for main.pas');
    Exit(False);
  end;
  WriteFileUtf8(PathJoin(ExtractFileDir(MainPas), 'main.frm'),
    'object MainForm: TForm' + #10 +
    '  Width = 400' + #10 +
    '  Height = 300' + #10 +
    'end' + #10);
  ActToggleFormUnit(Self);
  if not FTabs[CurrentTabIndex()].IsFrm then
  begin
    WriteLn('[FAIL] Phase 6: ActToggleFormUnit did not switch main.pas -> main.frm');
    Exit(False);
  end;
  if Length(FStructNodes) = 0 then
  begin
    WriteLn('[FAIL] Phase 6: Structure parser returned 0 items for main.frm');
    Exit(False);
  end;
  ActToggleFormUnit(Self);
  if FTabs[CurrentTabIndex()].IsFrm then
  begin
    WriteLn('[FAIL] Phase 6: ActToggleFormUnit did not switch main.frm -> main.pas');
    Exit(False);
  end;
  FrmTabIdx := FindTabByPath(PathJoin(ExtractFileDir(MainPas), 'main.frm'));
  PrevTabCnt := FEditorTabStrip.TabCount();
  if (FrmTabIdx < 0) or (PrevTabCnt < 2) then
  begin
    WriteLn('[FAIL] Phase 6: Expected >= 2 open editor tabs with close button, count=', PrevTabCnt);
    Exit(False);
  end;
  if (not FEditorTabStrip.GetCloseButtonCenter(FrmTabIdx, CloseX, CloseY)) or
    (FEditorTabStrip.HitTestCloseButton(CloseX, CloseY) <> FrmTabIdx) then
  begin
    WriteLn('[FAIL] Phase 6: TIdeTabStrip close button hit-test failed for tab ', FrmTabIdx);
    Exit(False);
  end;
  HandleEditorTabClose(Self, FrmTabIdx);
  if FEditorTabStrip.TabCount() <> (PrevTabCnt - 1) then
  begin
    WriteLn('[FAIL] Phase 6: HandleEditorTabClose did not reduce TabCount by 1');
    Exit(False);
  end;

  ApplyDesktopLayout(1);
  if FBottomTabs.ActivePageIndex <> 3 then
  begin
    WriteLn('[FAIL] Phase 6: Debug Desktop Layout did not focus Call Stack tab');
    Exit(False);
  end;
  ApplyDesktopLayout(2);
  ApplyDesktopLayout(0);

  if (not ExplainDiagnosticCode(FSdk, 'LINT-006', OutLog)) or (Pos('inherited Destroy', OutLog) < 0) then
  begin
    WriteLn('[FAIL] Phase 6: ExplainDiagnosticCode LINT-006 failed');
    Exit(False);
  end;
  if IdeIconLoadedCount() < 54 then
  begin
    WriteLn('[FAIL] Phase 6: IdeIconLoadedCount expected >= 54, got ', IdeIconLoadedCount());
    Exit(False);
  end;
  if (FTreeImages = nil) or (FTreeImages.Count() < 10) then
  begin
    WriteLn('[FAIL] Phase 6: FTreeImages expected >= 10 icons');
    Exit(False);
  end;
  if (FToolBar <> nil) and (FToolBar.OverflowCount() > 0) then
  begin
    WriteLn('[FAIL] Phase 6: FToolBar overflow=', FToolBar.OverflowCount(), ' expected 0 at default width');
    Exit(False);
  end;
  if (FDbgToolBar = nil) or (FDbgToolBar.OverflowCount() > 0) then
  begin
    WriteLn('[FAIL] Phase 6: FDbgToolBar invalid or overflowing');
    Exit(False);
  end;
  if (FApiSearchBar = nil) or (FApiSearchBar.OverflowCount() > 0) or
    (FApiSearchBar.GetItemTooltip(0) = '') then
  begin
    WriteLn('[FAIL] Phase 6: FApiSearchBar missing tooltip or overflowing');
    Exit(False);
  end;
  if (FApiToolBar = nil) or (FApiToolBar.OverflowCount() > 0) then
  begin
    WriteLn('[FAIL] Phase 6: FApiToolBar invalid or overflowing');
    Exit(False);
  end;
  if (FToolBar = nil) or (FToolBar.GetItemTooltip(5) = '') or
    (Pos(#9, FToolBar.GetItemTooltip(5)) >= 0) then
  begin
    WriteLn('[FAIL] Phase 6: FToolBar tooltip invalid or contains raw #9 tab');
    Exit(False);
  end;
  if FToolTip = nil then
  begin
    WriteLn('[FAIL] Phase 6: Form FToolTip not initialized');
    Exit(False);
  end;
  if (Pos('.html', Tr(langVi, 'mi_docs_home')) >= 0) or
    (Pos('.html', Tr(langVi, 'mi_docs_errors')) >= 0) or
    (Pos('.html', Tr(langVi, 'mi_docs_debug')) >= 0) or
    (Pos('.html', Tr(langVi, 'mi_docs_delphi')) >= 0) or
    (Pos('.html', Tr(langEn, 'mi_docs_home')) >= 0) or
    (Pos('.html', Tr(langEn, 'mi_docs_errors')) >= 0) or
    (Pos('.html', Tr(langEn, 'mi_docs_debug')) >= 0) or
    (Pos('.html', Tr(langEn, 'mi_docs_delphi')) >= 0) then
  begin
    WriteLn('[FAIL] Phase 6: Help menu label still contains .html filename');
    Exit(False);
  end;
  WriteLn('[PASS] Phase 6: 8 Menus + SDK API Code/HTML Viewer (', FApiLv.GetItemCount(),
    ') + Icons (', IdeIconLoadedCount(), ') + Tooltips + Overflow=0 + F12 + Explain(F1)');
end;

end.
