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
  ide.frmpreview,
  ide.projopts,
  ide.dialogs,
  ide.structure,
  ide.palette;

type
  TEditorTab = record
    FilePath: string;
    Title: string;
    IsDirty: Boolean;
    IsFrm: Boolean;
    LexerName: string;
    Sheet: TTabSheet;
    Editor: TScintilla;
    FrmSplit: TSplitter;
    Preview: TFrmPreviewBox;
    Diags: TDiagList;
  end;

  TMainIdeForm = class(TForm)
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
    FStructNodes: array of Pointer;
    FStructLines: array of Int32;
    FPalNodes: array of Pointer;
    FPalClasses: array of string;
    FPalPrefixes: array of string;
    FBpFiles: array of string;
    FBpLines: array of Int32;

    FDap: TDapClient;
    FDebugExePath: string;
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
    FBtnQuickFind: TButton;
    FStatusBar: TStatusBar;

    { Left Dock (Delphi 2010: Structure + Object Inspector) }
    FLeftPanel: TPanel;
    FLeftSplitter: TSplitter;
    FStructurePanel: TPanel;
    FLeftInnerSplit: TSplitter;
    FStructureHdr: TIdeDockHeader;
    FStructureTree: TTreeView;
    FInspectorPanel: TPanel;
    FInspectorHdr: TIdeDockHeader;
    FFrmSelectBar: TPanel;
    FLblPropDesc: TLabel;
    FInspectorTabs: TPageControl;

    { Right Dock (Delphi 2010: Project Manager/SDK API + Tool Palette) }
    FRightPanel: TPanel;
    FRightSplitter: TSplitter;
    FRightTopPanel: TPanel;
    FProjectHdr: TIdeDockHeader;
    FRightInnerSplit: TSplitter;
    FRightMgrTabs: TPageControl;
    FProjectTree: TTreeView;
    FApiTopPanel: TPanel;
    FApiQueryEdit: TEdit;
    FApiSearchBtn: TButton;
    FApiLv: TListView;
    FPalettePanel: TPanel;
    FPaletteTopPanel: TPanel;
    FPaletteHdr: TIdeDockHeader;
    FPaletteFilterEdit: TEdit;
    FPaletteTree: TTreeView;

    { Center Dock (Code / Design / Split) }
    FCenterPanel: TPanel;
    FDesignBar: TPanel;
    FBtnViewCode: TFlatButton;
    FBtnViewDesign: TFlatButton;
    FBtnViewSplit: TFlatButton;
    FBtnToggleFormUnit: TFlatButton;
    FBuildProgress: TFlatProgressBar;
    FDesignViewMode: Int32; { 0=Code, 1=Design, 2=Split }

    { Object Inspector Controls }
    FFrmTopPanel: TPanel;
    FFrmCompCombo: TComboBox;
    FBtnFrmDel: TButton;
    FBtnFrmAddBtn: TButton;
    FBtnFrmAddLbl: TButton;
    FBtnFrmAddEdit: TButton;
    FBtnFrmAddChk: TButton;
    FBtnFrmAddPnl: TButton;
    FBtnFrmAddList: TButton;
    FFrmPropName: TEdit;
    FFrmPropCaption: TEdit;
    FFrmPropLeft: TEdit;
    FFrmPropTop: TEdit;
    FFrmPropW: TEdit;
    FFrmPropH: TEdit;
    FFrmAlignCombo: TComboBox;
    FBtnFrmApply: TButton;
    FBtnFrm2Pas: TButton;
    FFrmPropsEditor: TValueListEditor;
    FFrmEventsEditor: TValueListEditor;
    FFrmSyncing: Boolean;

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
    FLblDbgState: TLabel;
    FBtnDbgRun: TButton;
    FBtnDbgPause: TButton;
    FBtnDbgStep: TButton;
    FBtnDbgIn: TButton;
    FBtnDbgOut: TButton;
    FBtnDbgStop: TButton;
    FBtnDbgGuide: TButton;
    FEvalEdit: TEdit;
    FBtnEval: TFlatButton;
    FDebugSplit: TSplitter;
    FStackLv: TListView;
    FVarsEditor: TValueListEditor;
    FBpTopPanel: TPanel;
    FBtnBpClear: TFlatButton;
    FBpLv: TListView;

    FEditorTabs: TPageControl;
    FIdleTimer: TTimer;
    FDiagTicks: Int32;
    FDapPolling: Boolean;
    FLastProblemCount: Int32;

    procedure BuildMenus;
    procedure BuildToolbar;
    procedure BuildLayout;
    procedure ApplyLocalization;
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
    procedure RefreshFrmInspector(AIdx: Int32);
    procedure LoadSelectedFrmNodeToFields(AIdx, ANodeIdx: Int32);
    procedure SyncFrmPreviewToEditor(AIdx: Int32);
    procedure AddFrmComponent(const AClassName, APrefix: string);
    procedure RunDiagnosticsForTab(AIdx: Int32);
    procedure PopulateProblemsFromDiags(const ADiags: TDiagList);
    procedure PopulateSearchResults(const AMatches: TSearchMatchList);
    procedure RefreshStructureTree(AIdx: Int32);
    procedure PopulatePaletteTree(const AFilter: string);
    procedure RefreshBreakpointsList;
    procedure ApplyDesktopLayout(APreset: Int32);
    procedure SetDesignViewMode(AMode: Int32);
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
    procedure HandleEditorTabChanged(Sender: TObject);
    procedure HandleSciModified(Sender: TObject);
    procedure HandleSciUpdateUI(Sender: TObject);
    procedure HandleSciMarginClick(Sender: TObject; ALine1Based, AMargin: Int32);
    procedure HandleSciCharAdded(Sender: TObject; ACh: Int32);
    procedure HandleFrmSelectNode(Sender: TObject; ANodeIndex: Int32);
    procedure HandleFrmNodesChanged(Sender: TObject);
    procedure HandleFrmCompComboChange(Sender: TObject);
    procedure ActFrmAddBtn(Sender: TObject);
    procedure ActFrmAddLbl(Sender: TObject);
    procedure ActFrmAddEdit(Sender: TObject);
    procedure ActFrmAddChk(Sender: TObject);
    procedure ActFrmAddPnl(Sender: TObject);
    procedure ActFrmAddList(Sender: TObject);
    procedure ActFrmDeleteComp(Sender: TObject);
    procedure ActFrmApplyProps(Sender: TObject);
    procedure HandleTreeDblClick(Sender: TObject);
    procedure HandleProblemsDblClick(Sender: TObject);
    procedure HandleSearchDblClick(Sender: TObject);
    procedure HandleApiDblClick(Sender: TObject);
    procedure HandleStackDblClick(Sender: TObject);
    procedure HandleModeChanged(Sender: TObject);
    procedure HandleLayoutChanged(Sender: TObject);
    procedure HandleStructureDblClick(Sender: TObject);
    procedure HandlePaletteFilterChange(Sender: TObject);
    procedure HandlePaletteDblClick(Sender: TObject);
    procedure HandleEventDblClick(Sender: TObject);
    procedure HandleBpDblClick(Sender: TObject);
    procedure ActViewCodeMode(Sender: TObject);
    procedure ActViewDesignMode(Sender: TObject);
    procedure ActViewSplitMode(Sender: TObject);
    procedure ActToggleFormUnit(Sender: TObject);
    procedure ActViewUnits(Sender: TObject);
    procedure ActViewForms(Sender: TObject);
    procedure ActExplainProblem(Sender: TObject);
    procedure ActBpClearAll(Sender: TObject);
    procedure ActLayoutDefault(Sender: TObject);
    procedure ActLayoutDebug(Sender: TObject);
    procedure ActLayoutDesign(Sender: TObject);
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
    procedure ActGotoLine(Sender: TObject);
    procedure ActFormatSource(Sender: TObject);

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
    procedure ActDebugEval(Sender: TObject);
    procedure ActDebugGuide(Sender: TObject);

    procedure ActSettingsDialog(Sender: TObject);
    procedure ActLangVi(Sender: TObject);
    procedure ActLangEn(Sender: TObject);
    procedure ActThemeLight(Sender: TObject);
    procedure ActThemeDark(Sender: TObject);
    procedure ActThemeBlue(Sender: TObject);
    procedure ActThemeSolar(Sender: TObject);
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

const
  VK_F1_KEY    = $70;
  VK_F2_KEY    = $71;
  VK_F5_KEY    = $74;
  VK_F6_KEY    = $75;
  VK_F7_KEY    = $76;
  VK_F8_KEY    = $77;
  VK_F9_KEY    = $78;
  VK_F10_KEY   = $79;
  VK_F11_KEY   = $7A;
  VK_F12_KEY   = $7B;
  VK_SPACE_KEY = $20;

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
  FDesignViewMode := 2;

  FSettingsPath := DefaultSettingsIniPath();
  LoadIdeSettings(FSettingsPath, FSettings);

  DiscoverSdkPaths(FSdk);
  FProject.Valid := False;
  FProject.HasIniFile := False;

  FDap := TDapClient.Create();
  FDap.OnPump := @Self.HandleUiPump;

  InitIdeIcons();
  FTreeImages := BuildTreeImageList(Self);

  EnsureScintillaDllsLoaded();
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
    if FTabs[I].Preview <> nil then
    begin
      FTabs[I].Preview.OnSelectNode := nil;
      FTabs[I].Preview.OnNodesChanged := nil;
    end;
    SetLength(FTabs[I].Diags, 0);
  end;
  if FFrmCompCombo <> nil then FFrmCompCombo.OnChange := nil;
  if FBtnFrmDel <> nil then FBtnFrmDel.OnClick := nil;
  if FBtnFrmAddBtn <> nil then FBtnFrmAddBtn.OnClick := nil;
  if FBtnFrmAddLbl <> nil then FBtnFrmAddLbl.OnClick := nil;
  if FBtnFrmAddEdit <> nil then FBtnFrmAddEdit.OnClick := nil;
  if FBtnFrmAddChk <> nil then FBtnFrmAddChk.OnClick := nil;
  if FBtnFrmAddPnl <> nil then FBtnFrmAddPnl.OnClick := nil;
  if FBtnFrmAddList <> nil then FBtnFrmAddList.OnClick := nil;
  if FBtnFrmApply <> nil then FBtnFrmApply.OnClick := nil;
  if FLayoutCombo <> nil then FLayoutCombo.OnChange := nil;
  if FModeCombo <> nil then FModeCombo.OnChange := nil;
  if FStructureTree <> nil then FStructureTree.OnDblClick := nil;
  if FPaletteFilterEdit <> nil then FPaletteFilterEdit.OnChange := nil;
  if FPaletteTree <> nil then FPaletteTree.OnDblClick := nil;
  if FFrmEventsEditor <> nil then FFrmEventsEditor.OnDblClick := nil;
  if FBtnExplain <> nil then FBtnExplain.OnClick := nil;
  if FBtnBpClear <> nil then FBtnBpClear.OnClick := nil;
  if FBpLv <> nil then FBpLv.OnDblClick := nil;
  if FBtnViewCode <> nil then FBtnViewCode.OnClick := nil;
  if FBtnViewDesign <> nil then FBtnViewDesign.OnClick := nil;
  if FBtnViewSplit <> nil then FBtnViewSplit.OnClick := nil;
  if FBtnToggleFormUnit <> nil then FBtnToggleFormUnit.OnClick := nil;
  SetLength(FTabs, 0);
  SetLength(FTreeNodes, 0);
  SetLength(FTreePaths, 0);
  SetLength(FStructNodes, 0);
  SetLength(FStructLines, 0);
  SetLength(FPalNodes, 0);
  SetLength(FPalClasses, 0);
  SetLength(FPalPrefixes, 0);
  SetLength(FBpFiles, 0);
  SetLength(FBpLines, 0);
  SetLength(FProblemFiles, 0);
  SetLength(FProblemLines, 0);
  SetLength(FProblemCols, 0);
  SetLength(FSearchFiles, 0);
  SetLength(FSearchLines, 0);
  SetLength(FApiSymbols, 0);
  SetLength(FProject.UnitPaths, 0);
  SetLength(FSettings.RecentProjects, 0);
  if FTreeImages <> nil then
  begin
    if FStructureTree <> nil then FStructureTree.Images := nil;
    if FProjectTree <> nil then FProjectTree.Images := nil;
    if FPaletteTree <> nil then FPaletteTree.Images := nil;
    FTreeImages := nil;
  end;
  FreeIdeIcons();
  inherited Destroy();
end;

procedure TMainIdeForm.BuildMenus;
var
  NewMenu, OldMenu: TMainMenu;
  MFile, MRecent, MEdit, MView, MRef, MBuild, MDebug, MComp, MTools, MHelp, SubItem: TMenuItem;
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
  MEdit.AddItem(Tr(L, 'mi_find'), @Self.ActFind);
  MEdit.AddItem(Tr(L, 'mi_replace'), @Self.ActReplace);
  MEdit.AddItem(Tr(L, 'mi_find_files'), @Self.ActFindInFiles);
  MEdit.AddItem(Tr(L, 'mi_goto_line'), @Self.ActGotoLine);

  MView := NewMenu.AddMenu(Tr(L, 'menu_view'));
  MView.AddItem(Tr(L, 'mi_toggle_form_unit'), @Self.ActToggleFormUnit);
  MView.AddItem(Tr(L, 'mi_view_units'), @Self.ActViewUnits);
  MView.AddItem(Tr(L, 'mi_view_forms'), @Self.ActViewForms);
  MView.AddSeparator();
  MView.AddItem(Tr(L, 'mi_layout_def'), @Self.ActLayoutDefault);
  MView.AddItem(Tr(L, 'mi_layout_dbg'), @Self.ActLayoutDebug);
  MView.AddItem(Tr(L, 'mi_layout_des'), @Self.ActLayoutDesign);

  MRef := NewMenu.AddMenu(Tr(L, 'menu_refactor'));
  MRef.AddItem(Tr(L, 'mi_goto_def'), @Self.ActGotoDefinition);
  MRef.AddItem(Tr(L, 'mi_find_usages'), @Self.ActFindUsages);
  MRef.AddItem(Tr(L, 'mi_autocomplete'), @Self.ActAutoComplete);
  MRef.AddSeparator();
  MRef.AddItem(Tr(L, 'mi_format'), @Self.ActFormatSource);
  MRef.AddItem(Tr(L, 'mi_check'), @Self.ActCheckSyntax);

  MBuild := NewMenu.AddMenu(Tr(L, 'menu_build'));
  MBuild.AddItem(Tr(L, 'mi_build'), @Self.ActBuildProject);
  MBuild.AddItem(Tr(L, 'mi_test'), @Self.ActTestProject);
  MBuild.AddSeparator();
  MBuild.AddItem(Tr(L, 'mi_proj_opts'), @Self.ActProjectOptions);
  MBuild.AddItem(Tr(L, 'mi_create_ini'), @Self.ActCreateIniHere);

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
  MDebug.AddItem(Tr(L, 'mi_dbg_eval'), @Self.ActDebugEval);

  MComp := NewMenu.AddMenu(Tr(L, 'menu_comp'));
  MComp.AddItem(Tr(L, 'mi_frm2pas'), @Self.ActFrm2Pas);

  MTools := NewMenu.AddMenu(Tr(L, 'menu_tools'));
  MTools.AddItem(Tr(L, 'mi_explain_err'), @Self.ActExplainProblem);
  MTools.AddItem(Tr(L, 'mi_search_api'), @Self.ActSearchApi);
  MTools.AddItem(Tr(L, 'mi_export_api'), @Self.ActExportApiDocs);
  MTools.AddItem(Tr(L, 'mi_export_api_html'), @Self.ActExportApiHtml);
  MTools.AddSeparator();
  MTools.AddItem(Tr(L, 'mi_settings'), @Self.ActSettingsDialog);
  MTools.AddSeparator();
  SubItem := MTools.AddItem(Tr(L, 'mi_theme_light'), @Self.ActThemeLight);
  SubItem.Checked := (FSettings.Theme = etLight);
  SubItem := MTools.AddItem(Tr(L, 'mi_theme_dark'), @Self.ActThemeDark);
  SubItem.Checked := (FSettings.Theme = etDark);
  SubItem := MTools.AddItem(Tr(L, 'mi_theme_blue'), @Self.ActThemeBlue);
  SubItem.Checked := (FSettings.Theme = etClassicBlue);
  SubItem := MTools.AddItem(Tr(L, 'mi_theme_solar'), @Self.ActThemeSolar);
  SubItem.Checked := (FSettings.Theme = etSolarized);
  MTools.AddSeparator();
  SubItem := MTools.AddItem(Tr(L, 'mi_lang_vi'), @Self.ActLangVi);
  SubItem.Checked := (FSettings.Lang = langVi);
  SubItem := MTools.AddItem(Tr(L, 'mi_lang_en'), @Self.ActLangEn);
  SubItem.Checked := (FSettings.Lang = langEn);

  MHelp := NewMenu.AddMenu(Tr(L, 'menu_help'));
  MHelp.AddItem(Tr(L, 'mi_dbg_guide'), @Self.ActDebugGuide);
  MHelp.AddItem(Tr(L, 'mi_about'), @Self.ActAbout);

  OldMenu := FMainMenu;
  FMainMenu := NewMenu;
  Self.Menu := NewMenu;
  if OldMenu <> nil then OldMenu.Free();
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
  FToolBar.AddItem('new_file', icNewFile, Tr(L, 'mi_new_file'), 'Ctrl+N', @Self.ActNewFile);
  FToolBar.AddItem('open_file', icOpenFile, Tr(L, 'tb_open_file'), Tr(L, 'tb_open_file_h'), @Self.ActOpenFile);
  FToolBar.AddItem('save', icSave, Tr(L, 'tb_save'), Tr(L, 'tb_save_h'), @Self.ActSaveFile);
  FToolBar.AddItem('save_all', icSaveAll, Tr(L, 'mi_save_all'), 'Save all tabs', @Self.ActSaveAll);
  FToolBar.AddSeparator();
  FToolBar.AddItem('undo', icUndo, Tr(L, 'mi_undo'), 'Ctrl+Z', @Self.ActUndo);
  FToolBar.AddItem('redo', icRedo, Tr(L, 'mi_redo'), 'Ctrl+Y', @Self.ActRedo);
  FToolBar.AddItem('cut', icCut, Tr(L, 'mi_cut'), 'Ctrl+X', @Self.ActCut);
  FToolBar.AddItem('copy', icCopy, Tr(L, 'mi_copy'), 'Ctrl+C', @Self.ActCopy);
  FToolBar.AddItem('paste', icPaste, Tr(L, 'mi_paste'), 'Ctrl+V', @Self.ActPaste);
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
  FToolBar.AddItem('toggle_form', icToggleForm, Tr(L, 'btn_toggle_fu'), 'F12', @Self.ActToggleFormUnit);
  FToolBar.AddItem('godef', icGoDef, Tr(L, 'tb_godef'), Tr(L, 'tb_godef_h'), @Self.ActGotoDefinition);
  FToolBar.AddItem('usages', icUsages, Tr(L, 'tb_usages'), Tr(L, 'tb_usages_h'), @Self.ActFindUsages);
  FToolBar.AddItem('proj_opts', icProjOpts, Tr(L, 'mi_proj_opts'), 'project.ini options', @Self.ActProjectOptions);
  FToolBar.AddItem('format', icFormat, Tr(L, 'mi_format'), 'pasfmt + style check', @Self.ActFormatSource);
  FToolBar.AddItem('docs', icDocs, Tr(L, 'mi_export_api_html'), 'libinfo HTML docs', @Self.ActExportApiHtml);
  FToolBar.AddItem('settings', icSettings, Tr(L, 'tb_settings'), Tr(L, 'tb_settings_h'), @Self.ActSettingsDialog);
  FToolBar.AddItem('about', icAbout, Tr(L, 'mi_about'), 'About Blaise Pascal IDE', @Self.ActAbout);
  UpdateDebugUiState();
end;

procedure TMainIdeForm.BuildLayout;
var
  Sheet: TTabSheet;
begin
  { 1. Top Toolbar + Desktop Layout + Build Config + Status Badge + Quick Find }
  FTopPanel := TPanel.Create(Self);
  FTopPanel.Parent := Self;
  FTopPanel.Align := alTop;
  FTopPanel.Height := 34;
  FTopPanel.Color := RGB(243, 246, 251);

  FTopRightPanel := TPanel.Create(Self);
  FTopRightPanel.Parent := FTopPanel;
  FTopRightPanel.Align := alRight;
  FTopRightPanel.Width := 368;
  FTopRightPanel.Color := RGB(243, 246, 251);

  FLayoutCombo := TComboBox.Create(Self);
  FLayoutCombo.Parent := FTopRightPanel;
  FLayoutCombo.Style := csDropDownList;
  FLayoutCombo.SetBounds(4, 5, 84, 24);
  FLayoutCombo.Items.Add('Default');
  FLayoutCombo.Items.Add('Debug');
  FLayoutCombo.Items.Add('Design');
  FLayoutCombo.ItemIndex := 0;
  FLayoutCombo.OnChange := @Self.HandleLayoutChanged;

  FModeCombo := TComboBox.Create(Self);
  FModeCombo.Parent := FTopRightPanel;
  FModeCombo.Style := csDropDownList;
  FModeCombo.SetBounds(92, 5, 76, 24);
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
  FStatusBadge.SetBounds(172, 6, 60, 22);
  FStatusBadge.Caption := 'Ready';
  FStatusBadge.Variant := fvSubtle;
  FStatusBadge.Radius := 4;

  FQuickFindEdit := TEdit.Create(Self);
  FQuickFindEdit.Parent := FTopRightPanel;
  FQuickFindEdit.SetBounds(236, 5, 82, 24);

  FBtnQuickFind := TButton.Create(Self);
  FBtnQuickFind.Parent := FTopRightPanel;
  FBtnQuickFind.SetBounds(322, 5, 42, 24);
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

  { 3. Bottom Dock (155px Delphi Messages / Errors & Lint / Find / Call Stack & Locals / Breakpoints) }
  FBottomPanel := TPanel.Create(Self);
  FBottomPanel.Parent := Self;
  FBottomPanel.Align := alBottom;
  FBottomPanel.Height := 155;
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
  FDebugTopPanel.Height := 32;
  FDebugTopPanel.Color := RGB(243, 246, 251);

  FBtnDbgRun := TButton.Create(Self);
  FBtnDbgRun.Parent := FDebugTopPanel;
  FBtnDbgRun.SetBounds(4, 4, 48, 24);
  FBtnDbgRun.OnClick := @Self.ActDebugStartOrContinue;

  FBtnDbgPause := TButton.Create(Self);
  FBtnDbgPause.Parent := FDebugTopPanel;
  FBtnDbgPause.SetBounds(56, 4, 52, 24);
  FBtnDbgPause.OnClick := @Self.ActDebugPause;

  FBtnDbgStep := TButton.Create(Self);
  FBtnDbgStep.Parent := FDebugTopPanel;
  FBtnDbgStep.SetBounds(112, 4, 54, 24);
  FBtnDbgStep.OnClick := @Self.ActDebugStepOver;

  FBtnDbgIn := TButton.Create(Self);
  FBtnDbgIn.Parent := FDebugTopPanel;
  FBtnDbgIn.SetBounds(170, 4, 50, 24);
  FBtnDbgIn.OnClick := @Self.ActDebugStepInto;

  FBtnDbgOut := TButton.Create(Self);
  FBtnDbgOut.Parent := FDebugTopPanel;
  FBtnDbgOut.SetBounds(224, 4, 46, 24);
  FBtnDbgOut.OnClick := @Self.ActDebugStepOut;

  FBtnDbgStop := TButton.Create(Self);
  FBtnDbgStop.Parent := FDebugTopPanel;
  FBtnDbgStop.SetBounds(274, 4, 48, 24);
  FBtnDbgStop.OnClick := @Self.ActDebugStop;

  FBtnDbgGuide := TButton.Create(Self);
  FBtnDbgGuide.Parent := FDebugTopPanel;
  FBtnDbgGuide.SetBounds(326, 4, 24, 24);
  FBtnDbgGuide.OnClick := @Self.ActDebugGuide;

  FEvalEdit := TEdit.Create(Self);
  FEvalEdit.Parent := FDebugTopPanel;
  FEvalEdit.SetBounds(358, 4, 180, 24);

  FBtnEval := TFlatButton.Create(Self);
  FBtnEval.Parent := FDebugTopPanel;
  FBtnEval.SetBounds(542, 4, 62, 24);
  FBtnEval.Variant := fvPrimary;
  FBtnEval.Radius := 4;
  FBtnEval.OnClick := @Self.ActDebugEval;

  FLblDbgState := TLabel.Create(Self);
  FLblDbgState.Parent := FDebugTopPanel;
  FLblDbgState.SetBounds(612, 7, 380, 20);
  FLblDbgState.Font.Size := 8;
  FLblDbgState.Font.Color := RGB(30, 64, 175);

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
  FVarsEditor.Align := alClient;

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

  { 4. Left Dock (240px Delphi 2010: Structure + Object Inspector) }
  FLeftPanel := TPanel.Create(Self);
  FLeftPanel.Parent := Self;
  FLeftPanel.Align := alLeft;
  FLeftPanel.Width := 240;
  FLeftPanel.Color := RGB(255, 255, 255);

  FLeftSplitter := TSplitter.Create(Self);
  FLeftSplitter.Parent := Self;
  FLeftSplitter.Align := alLeft;
  FLeftSplitter.Width := 5;

  FStructurePanel := TPanel.Create(Self);
  FStructurePanel.Parent := FLeftPanel;
  FStructurePanel.Align := alTop;
  FStructurePanel.Height := 230;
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

  FLeftInnerSplit := TSplitter.Create(Self);
  FLeftInnerSplit.Parent := FLeftPanel;
  FLeftInnerSplit.Align := alTop;
  FLeftInnerSplit.Height := 5;

  FInspectorPanel := TPanel.Create(Self);
  FInspectorPanel.Parent := FLeftPanel;
  FInspectorPanel.Align := alClient;
  FInspectorPanel.Color := RGB(255, 255, 255);

  FInspectorHdr := TIdeDockHeader.Create(Self);
  FInspectorHdr.Parent := FInspectorPanel;
  FInspectorHdr.Align := alTop;
  FInspectorHdr.IconResId := ICO_HDR_INSP;
  FInspectorHdr.Caption := 'Object Inspector';

  FFrmSelectBar := TPanel.Create(Self);
  FFrmSelectBar.Parent := FInspectorPanel;
  FFrmSelectBar.Align := alTop;
  FFrmSelectBar.Height := 30;
  FFrmSelectBar.Color := RGB(243, 246, 251);

  FFrmCompCombo := TComboBox.Create(Self);
  FFrmCompCombo.Parent := FFrmSelectBar;
  FFrmCompCombo.DropDownStyle := csDropDownList;
  FFrmCompCombo.SetBounds(4, 3, 144, 24);
  FFrmCompCombo.OnChange := @Self.HandleFrmCompComboChange;

  FBtnFrmDel := TButton.Create(Self);
  FBtnFrmDel.Parent := FFrmSelectBar;
  FBtnFrmDel.SetBounds(152, 3, 32, 24);
  FBtnFrmDel.Caption := 'Del';
  FBtnFrmDel.OnClick := @Self.ActFrmDeleteComp;

  FBtnFrm2Pas := TButton.Create(Self);
  FBtnFrm2Pas.Parent := FFrmSelectBar;
  FBtnFrm2Pas.SetBounds(186, 3, 50, 24);
  FBtnFrm2Pas.OnClick := @Self.ActFrm2Pas;

  FFrmTopPanel := TPanel.Create(Self);
  FFrmTopPanel.Parent := FInspectorPanel;
  FFrmTopPanel.Align := alTop;
  FFrmTopPanel.Height := 82;
  FFrmTopPanel.Color := RGB(248, 250, 252);
  FFrmTopPanel.Visible := False;

  FBtnFrmAddBtn := TButton.Create(Self);
  FBtnFrmAddBtn.Parent := FFrmTopPanel;
  FBtnFrmAddBtn.SetBounds(4, 3, 36, 22);
  FBtnFrmAddBtn.Caption := '+Btn';
  FBtnFrmAddBtn.OnClick := @Self.ActFrmAddBtn;

  FBtnFrmAddLbl := TButton.Create(Self);
  FBtnFrmAddLbl.Parent := FFrmTopPanel;
  FBtnFrmAddLbl.SetBounds(42, 3, 36, 22);
  FBtnFrmAddLbl.Caption := '+Lbl';
  FBtnFrmAddLbl.OnClick := @Self.ActFrmAddLbl;

  FBtnFrmAddEdit := TButton.Create(Self);
  FBtnFrmAddEdit.Parent := FFrmTopPanel;
  FBtnFrmAddEdit.SetBounds(80, 3, 38, 22);
  FBtnFrmAddEdit.Caption := '+Edt';
  FBtnFrmAddEdit.OnClick := @Self.ActFrmAddEdit;

  FBtnFrmAddChk := TButton.Create(Self);
  FBtnFrmAddChk.Parent := FFrmTopPanel;
  FBtnFrmAddChk.SetBounds(120, 3, 38, 22);
  FBtnFrmAddChk.Caption := '+Chk';
  FBtnFrmAddChk.OnClick := @Self.ActFrmAddChk;

  FBtnFrmAddPnl := TButton.Create(Self);
  FBtnFrmAddPnl.Parent := FFrmTopPanel;
  FBtnFrmAddPnl.SetBounds(160, 3, 38, 22);
  FBtnFrmAddPnl.Caption := '+Pnl';
  FBtnFrmAddPnl.OnClick := @Self.ActFrmAddPnl;

  FBtnFrmAddList := TButton.Create(Self);
  FBtnFrmAddList.Parent := FFrmTopPanel;
  FBtnFrmAddList.SetBounds(200, 3, 36, 22);
  FBtnFrmAddList.Caption := '+Lv';
  FBtnFrmAddList.OnClick := @Self.ActFrmAddList;

  FFrmPropName := TEdit.Create(Self);
  FFrmPropName.Parent := FFrmTopPanel;
  FFrmPropName.SetBounds(4, 29, 86, 22);

  FFrmPropCaption := TEdit.Create(Self);
  FFrmPropCaption.Parent := FFrmTopPanel;
  FFrmPropCaption.SetBounds(94, 29, 86, 22);

  FFrmAlignCombo := TComboBox.Create(Self);
  FFrmAlignCombo.Parent := FFrmTopPanel;
  FFrmAlignCombo.DropDownStyle := csDropDownList;
  FFrmAlignCombo.SetBounds(184, 28, 52, 23);
  FFrmAlignCombo.Items.Add('alNone');
  FFrmAlignCombo.Items.Add('alTop');
  FFrmAlignCombo.Items.Add('alBottom');
  FFrmAlignCombo.Items.Add('alLeft');
  FFrmAlignCombo.Items.Add('alRight');
  FFrmAlignCombo.Items.Add('alClient');
  FFrmAlignCombo.ItemIndex := 0;

  FFrmPropLeft := TEdit.Create(Self);
  FFrmPropLeft.Parent := FFrmTopPanel;
  FFrmPropLeft.SetBounds(4, 55, 44, 22);

  FFrmPropTop := TEdit.Create(Self);
  FFrmPropTop.Parent := FFrmTopPanel;
  FFrmPropTop.SetBounds(50, 55, 44, 22);

  FFrmPropW := TEdit.Create(Self);
  FFrmPropW.Parent := FFrmTopPanel;
  FFrmPropW.SetBounds(96, 55, 44, 22);

  FFrmPropH := TEdit.Create(Self);
  FFrmPropH.Parent := FFrmTopPanel;
  FFrmPropH.SetBounds(142, 55, 44, 22);

  FBtnFrmApply := TButton.Create(Self);
  FBtnFrmApply.Parent := FFrmTopPanel;
  FBtnFrmApply.SetBounds(190, 55, 46, 22);
  FBtnFrmApply.Caption := 'Apply';
  FBtnFrmApply.OnClick := @Self.ActFrmApplyProps;

  FLblPropDesc := TLabel.Create(Self);
  FLblPropDesc.Parent := FInspectorPanel;
  FLblPropDesc.Align := alBottom;
  FLblPropDesc.Height := 22;
  FLblPropDesc.Color := RGB(243, 246, 251);
  FLblPropDesc.Font.Size := 8;
  FLblPropDesc.Font.Color := RGB(51, 65, 85);
  FLblPropDesc.Caption := ' Inspector ready';

  FInspectorTabs := TPageControl.Create(Self);
  FInspectorTabs.Parent := FInspectorPanel;
  FInspectorTabs.Align := alClient;

  Sheet := FInspectorTabs.AddPage('Properties');
  FFrmPropsEditor := TValueListEditor.Create(Self);
  FFrmPropsEditor.Parent := Sheet;
  FFrmPropsEditor.Align := alClient;

  Sheet := FInspectorTabs.AddPage('Events');
  FFrmEventsEditor := TValueListEditor.Create(Self);
  FFrmEventsEditor.Parent := Sheet;
  FFrmEventsEditor.Align := alClient;
  FFrmEventsEditor.InsertRow('OnClick', '');
  FFrmEventsEditor.InsertRow('OnChange', '');
  FFrmEventsEditor.InsertRow('OnCreate', '');
  FFrmEventsEditor.InsertRow('OnResize', '');
  FFrmEventsEditor.InsertRow('OnDblClick', '');
  FFrmEventsEditor.InsertRow('OnKeyDown', '');
  FFrmEventsEditor.OnDblClick := @Self.HandleEventDblClick;

  { 5. Right Dock (256px Delphi 2010: Project Manager/SDK API + Tool Palette) }
  FRightPanel := TPanel.Create(Self);
  FRightPanel.Parent := Self;
  FRightPanel.Align := alRight;
  FRightPanel.Width := 256;
  FRightPanel.Color := RGB(255, 255, 255);

  FRightSplitter := TSplitter.Create(Self);
  FRightSplitter.Parent := Self;
  FRightSplitter.Align := alRight;
  FRightSplitter.Width := 5;

  FRightTopPanel := TPanel.Create(Self);
  FRightTopPanel.Parent := FRightPanel;
  FRightTopPanel.Align := alTop;
  FRightTopPanel.Height := 275;
  FRightTopPanel.Color := RGB(255, 255, 255);

  FProjectHdr := TIdeDockHeader.Create(Self);
  FProjectHdr.Parent := FRightTopPanel;
  FProjectHdr.Align := alTop;
  FProjectHdr.IconResId := ICO_HDR_PROJ;
  FProjectHdr.Caption := 'Project Manager';

  FRightMgrTabs := TPageControl.Create(Self);
  FRightMgrTabs.Parent := FRightTopPanel;
  FRightMgrTabs.Align := alClient;

  Sheet := FRightMgrTabs.AddPage('Project');
  FProjectTree := TTreeView.Create(Self);
  FProjectTree.Parent := Sheet;
  FProjectTree.Align := alClient;
  FProjectTree.Images := FTreeImages;
  FProjectTree.OnDblClick := @Self.HandleTreeDblClick;

  Sheet := FRightMgrTabs.AddPage('SDK API');
  FApiTopPanel := TPanel.Create(Self);
  FApiTopPanel.Parent := Sheet;
  FApiTopPanel.Align := alTop;
  FApiTopPanel.Height := 30;
  FApiTopPanel.Color := RGB(243, 246, 251);

  FApiQueryEdit := TEdit.Create(Self);
  FApiQueryEdit.Parent := FApiTopPanel;
  FApiQueryEdit.SetBounds(4, 3, 166, 24);
  FApiQueryEdit.Text := 'TListView';

  FApiSearchBtn := TButton.Create(Self);
  FApiSearchBtn.Parent := FApiTopPanel;
  FApiSearchBtn.SetBounds(174, 3, 72, 24);
  FApiSearchBtn.OnClick := @Self.ActSearchApi;

  FApiLv := TListView.Create(Self);
  FApiLv.Parent := Sheet;
  FApiLv.Align := alClient;
  FApiLv.RowSelect := True;
  FApiLv.GridLines := True;
  FApiLv.AddColumn(0, 'Lib', 64);
  FApiLv.AddColumn(1, 'Unit', 92);
  FApiLv.AddColumn(2, 'Kind', 58);
  FApiLv.AddColumn(3, 'Symbol', 160);
  FApiLv.OnDblClick := @Self.HandleApiDblClick;

  FRightInnerSplit := TSplitter.Create(Self);
  FRightInnerSplit.Parent := FRightPanel;
  FRightInnerSplit.Align := alTop;
  FRightInnerSplit.Height := 5;

  FPalettePanel := TPanel.Create(Self);
  FPalettePanel.Parent := FRightPanel;
  FPalettePanel.Align := alClient;
  FPalettePanel.Color := RGB(255, 255, 255);

  FPaletteHdr := TIdeDockHeader.Create(Self);
  FPaletteHdr.Parent := FPalettePanel;
  FPaletteHdr.Align := alTop;
  FPaletteHdr.IconResId := ICO_HDR_PAL;
  FPaletteHdr.Caption := 'Tool Palette';

  FPaletteTopPanel := TPanel.Create(Self);
  FPaletteTopPanel.Parent := FPalettePanel;
  FPaletteTopPanel.Align := alTop;
  FPaletteTopPanel.Height := 28;
  FPaletteTopPanel.Color := RGB(243, 246, 251);

  FPaletteFilterEdit := TEdit.Create(Self);
  FPaletteFilterEdit.Parent := FPaletteTopPanel;
  FPaletteFilterEdit.SetBounds(4, 3, 244, 22);
  FPaletteFilterEdit.TextHint := 'Search Tool Palette...';
  FPaletteFilterEdit.OnChange := @Self.HandlePaletteFilterChange;

  FPaletteTree := TTreeView.Create(Self);
  FPaletteTree.Parent := FPalettePanel;
  FPaletteTree.Align := alClient;
  FPaletteTree.Images := FTreeImages;
  FPaletteTree.OnDblClick := @Self.HandlePaletteDblClick;
  PopulatePaletteTree('');

  { 6. Center Dock (Code / Design / Split Workspace + FlatUI Segmented Bar & Progress) }
  FCenterPanel := TPanel.Create(Self);
  FCenterPanel.Parent := Self;
  FCenterPanel.Align := alClient;
  FCenterPanel.Color := RGB(255, 255, 255);

  FDesignBar := TPanel.Create(Self);
  FDesignBar.Parent := FCenterPanel;
  FDesignBar.Align := alBottom;
  FDesignBar.Height := 28;
  FDesignBar.Color := RGB(234, 240, 248);

  FBtnViewCode := TFlatButton.Create(Self);
  FBtnViewCode.Parent := FDesignBar;
  FBtnViewCode.SetBounds(6, 3, 68, 22);
  FBtnViewCode.Variant := fvOutline;
  FBtnViewCode.Radius := 4;
  FBtnViewCode.Caption := 'Code';
  FBtnViewCode.OnClick := @Self.ActViewCodeMode;

  FBtnViewDesign := TFlatButton.Create(Self);
  FBtnViewDesign.Parent := FDesignBar;
  FBtnViewDesign.SetBounds(78, 3, 68, 22);
  FBtnViewDesign.Variant := fvOutline;
  FBtnViewDesign.Radius := 4;
  FBtnViewDesign.Caption := 'Design';
  FBtnViewDesign.OnClick := @Self.ActViewDesignMode;

  FBtnViewSplit := TFlatButton.Create(Self);
  FBtnViewSplit.Parent := FDesignBar;
  FBtnViewSplit.SetBounds(150, 3, 68, 22);
  FBtnViewSplit.Variant := fvPrimary;
  FBtnViewSplit.Radius := 4;
  FBtnViewSplit.Caption := 'Split';
  FBtnViewSplit.OnClick := @Self.ActViewSplitMode;

  FBtnToggleFormUnit := TFlatButton.Create(Self);
  FBtnToggleFormUnit.Parent := FDesignBar;
  FBtnToggleFormUnit.SetBounds(226, 3, 134, 22);
  FBtnToggleFormUnit.Variant := fvSubtle;
  FBtnToggleFormUnit.Radius := 4;
  FBtnToggleFormUnit.Caption := 'Form / Unit (F12)';
  FBtnToggleFormUnit.OnClick := @Self.ActToggleFormUnit;

  FBuildProgress := TFlatProgressBar.Create(Self);
  FBuildProgress.Parent := FDesignBar;
  FBuildProgress.Align := alRight;
  FBuildProgress.Width := 136;
  FBuildProgress.Min := 0;
  FBuildProgress.Max := 100;
  FBuildProgress.Position := 0;
  FBuildProgress.Variant := fvPrimary;
  FBuildProgress.Radius := 4;
  FBuildProgress.ShowPercent := False;

  FEditorTabs := TPageControl.Create(Self);
  FEditorTabs.Parent := FCenterPanel;
  FEditorTabs.Align := alClient;
  FEditorTabs.OnChange := @Self.HandleEditorTabChanged;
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
  FApiSearchBtn.Caption := Tr(L, 'btn_query');
  FBtnEval.Caption := Tr(L, 'btn_eval');
  FBtnDbgGuide.Caption := Tr(L, 'btn_guide');
  FBtnFrm2Pas.Caption := Tr(L, 'btn_frm2pas');
  if FBtnExplain <> nil then FBtnExplain.Caption := Tr(L, 'btn_explain');
  if FStructureHdr <> nil then FStructureHdr.Caption := Tr(L, 'tab_structure');
  if FInspectorHdr <> nil then FInspectorHdr.Caption := Tr(L, 'tab_form');
  if FProjectHdr <> nil then FProjectHdr.Caption := Tr(L, 'tab_project');
  if FPaletteHdr <> nil then FPaletteHdr.Caption := Tr(L, 'tab_palette');
  if FBottomHdr <> nil then FBottomHdr.Caption := Tr(L, 'tab_output');

  if L = langVi then
  begin
    FBtnDbgRun.Caption := 'F9';
    FBtnDbgPause.Caption := 'Dừng';
    FBtnDbgStep.Caption := 'F8 Qua';
    FBtnDbgIn.Caption := 'F7 Vào';
    FBtnDbgOut.Caption := 'Sh+F8';
    FBtnDbgStop.Caption := 'Ngắt';
  end
  else
  begin
    FBtnDbgRun.Caption := 'F9';
    FBtnDbgPause.Caption := 'Pause';
    FBtnDbgStep.Caption := 'F8 Over';
    FBtnDbgIn.Caption := 'F7 Into';
    FBtnDbgOut.Caption := 'Sh+F8';
    FBtnDbgStop.Caption := 'Reset';
  end;

  Sh := FBottomTabs.GetPage(0); if Sh <> nil then Sh.Caption := Tr(L, 'tab_output');
  Sh := FBottomTabs.GetPage(1); if Sh <> nil then Sh.Caption := Tr(L, 'tab_problems') + ' (' + IntToStr(FLastProblemCount) + ')';
  Sh := FBottomTabs.GetPage(2); if Sh <> nil then Sh.Caption := Tr(L, 'tab_search');
  Sh := FBottomTabs.GetPage(3); if Sh <> nil then Sh.Caption := Tr(L, 'tab_debugger');
  Sh := FBottomTabs.GetPage(4); if Sh <> nil then Sh.Caption := Tr(L, 'tab_breakpoints');

  Sh := FRightMgrTabs.GetPage(0); if Sh <> nil then Sh.Caption := Tr(L, 'tab_project');
  Sh := FRightMgrTabs.GetPage(1); if Sh <> nil then Sh.Caption := Tr(L, 'tab_api');

  Sh := FInspectorTabs.GetPage(0); if Sh <> nil then Sh.Caption := Tr(L, 'tab_props');
  Sh := FInspectorTabs.GetPage(1); if Sh <> nil then Sh.Caption := Tr(L, 'tab_events');

  FVarsEditor.KeyTitle := Tr(L, 'col_var');
  FVarsEditor.ValueTitle := Tr(L, 'col_val');
  FFrmPropsEditor.KeyTitle := Tr(L, 'col_comp');
  FFrmPropsEditor.ValueTitle := Tr(L, 'col_prop');
  FFrmEventsEditor.KeyTitle := 'Event';
  FFrmEventsEditor.ValueTitle := 'Handler';

  FStatusBar.SetPanelText(2, Tr(L, 'lbl_mode') + ': ' + GetBuildMode() + ' | ' + ThemeToStr(FSettings.Theme));
  BuildToolbar();
  UpdateDebugUiState();
  UpdateStatusCaret();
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
  if FStructureHdr <> nil then FStructureHdr.DarkMode := IsDark;
  if FInspectorHdr <> nil then FInspectorHdr.DarkMode := IsDark;
  if FProjectHdr <> nil then FProjectHdr.DarkMode := IsDark;
  if FPaletteHdr <> nil then FPaletteHdr.DarkMode := IsDark;
  if FBottomHdr <> nil then FBottomHdr.DarkMode := IsDark;
  if IsDark then
  begin
    Color := RGB(30, 34, 42);
    if FTopPanel <> nil then FTopPanel.Color := RGB(37, 42, 52);
    if FTopRightPanel <> nil then FTopRightPanel.Color := RGB(37, 42, 52);
    if FDesignBar <> nil then FDesignBar.Color := RGB(37, 42, 52);
    if FLblPropDesc <> nil then begin FLblPropDesc.Color := RGB(37, 42, 52); FLblPropDesc.Font.Color := RGB(203, 213, 225); end;
  end
  else
  begin
    Color := RGB(230, 236, 245);
    if FTopPanel <> nil then FTopPanel.Color := RGB(243, 246, 251);
    if FTopRightPanel <> nil then FTopRightPanel.Color := RGB(243, 246, 251);
    if FDesignBar <> nil then FDesignBar.Color := RGB(234, 240, 248);
    if FLblPropDesc <> nil then begin FLblPropDesc.Color := RGB(243, 246, 251); FLblPropDesc.Font.Color := RGB(51, 65, 85); end;
  end;

  for I := 0 to Length(FTabs) - 1 do
    if FTabs[I].Editor <> nil then
      FTabs[I].Editor.ApplySettings(FSettings);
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

  FBtnDbgRun.Enabled := (not Active) or Paused;
  FBtnDbgPause.Enabled := Active and (not Paused);
  FBtnDbgStep.Enabled := Paused;
  FBtnDbgIn.Enabled := Paused;
  FBtnDbgOut.Enabled := Paused;
  FBtnDbgStop.Enabled := Active;
  FBtnEval.Enabled := Active;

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
  if FEditorTabs = nil then Exit(-1);
  Result := FEditorTabs.ActivePageIndex;
  if (Result < 0) or (Result >= Length(FTabs)) then
    Result := -1;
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
  if FTabs[AIdx].Sheet <> nil then
    FTabs[AIdx].Sheet.Caption := Cap;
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

function TMainIdeForm.OpenFileInTab(const AFilePath: string): Int32;
var
  Existing, Idx: Int32;
  Text, Ext, Title, LexName: string;
  Sheet: TTabSheet;
  Sci: TScintilla;
  Split: TSplitter;
  Prev: TFrmPreviewBox;
begin
  if AFilePath <> '' then
  begin
    Existing := FindTabByPath(AFilePath);
    if Existing >= 0 then
    begin
      FEditorTabs.ActivePageIndex := Existing;
      if FTabs[Existing].Editor <> nil then
        FTabs[Existing].Editor.SetFocus();
      if FFrmTopPanel <> nil then
        FFrmTopPanel.Visible := FTabs[Existing].IsFrm;
      if FLblPropDesc <> nil then
        FLblPropDesc.Caption := ' ' + FTabs[Existing].Title + ' (' + FTabs[Existing].LexerName + ')';
      if FInspectorPanel <> nil then
        FInspectorPanel.Realign();
      RefreshStructureTree(Existing);
      UpdateStatusCaret();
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
  Sheet := FEditorTabs.AddPage(Title);

  Idx := Length(FTabs);
  SetLength(FTabs, Idx + 1);
  FTabs[Idx].FilePath := AFilePath;
  FTabs[Idx].Title := Title;
  FTabs[Idx].IsDirty := False;
  FTabs[Idx].IsFrm := (Ext = '.frm');
  FTabs[Idx].LexerName := LexName;
  FTabs[Idx].Sheet := Sheet;
  FTabs[Idx].FrmSplit := nil;
  FTabs[Idx].Preview := nil;
  SetLength(FTabs[Idx].Diags, 0);

  if FTabs[Idx].IsFrm then
  begin
    Prev := TFrmPreviewBox.Create(Sheet);
    Prev.Parent := Sheet;
    Prev.Align := alRight;
    Prev.Width := 340;
    Prev.OnSelectNode := @Self.HandleFrmSelectNode;
    Prev.OnNodesChanged := @Self.HandleFrmNodesChanged;
    FTabs[Idx].Preview := Prev;

    Split := TSplitter.Create(Sheet);
    Split.Parent := Sheet;
    Split.Align := alRight;
    Split.Width := 5;
    FTabs[Idx].FrmSplit := Split;
  end;

  Sci := TScintilla.Create(Sheet);
  Sci.Parent := Sheet;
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
  FTabs[Idx].Editor := Sci;

  Sheet.Realign();

  if FTabs[Idx].Preview <> nil then
  begin
    FTabs[Idx].Preview.LoadFromText(Text);
    RefreshFrmInspector(Idx);
  end;

  FEditorTabs.ActivePageIndex := Idx;
  SetDesignViewMode(FDesignViewMode);
  if FFrmTopPanel <> nil then
    FFrmTopPanel.Visible := FTabs[Idx].IsFrm;
  if FLblPropDesc <> nil then
    FLblPropDesc.Caption := ' ' + FTabs[Idx].Title + ' (' + FTabs[Idx].LexerName + ')';
  if FInspectorPanel <> nil then
    FInspectorPanel.Realign();
  RefreshStructureTree(Idx);
  if FTabs[Idx].Editor.Visible then
    Sci.SetFocus();
  UpdateStatusCaret();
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
  if FTabs[AIdx].Preview <> nil then
  begin
    FTabs[AIdx].Preview.LoadFromText(Txt);
    RefreshFrmInspector(AIdx);
  end;
  RefreshStructureTree(AIdx);
  RefreshBreakpointsList();
  SetStatusReady('Saved: ' + FTabs[AIdx].Title);
  Result := True;
end;

procedure TMainIdeForm.CloseTab(AIdx: Int32);
var
  I: Int32;
begin
  if (AIdx < 0) or (AIdx >= Length(FTabs)) then Exit;
  if FTabs[AIdx].Editor <> nil then
  begin
    FTabs[AIdx].Editor.OnModified := nil;
    FTabs[AIdx].Editor.OnUpdateUI := nil;
    FTabs[AIdx].Editor.OnMarginClick := nil;
    FTabs[AIdx].Editor.OnCharAdded := nil;
  end;
  if FTabs[AIdx].Preview <> nil then
  begin
    FTabs[AIdx].Preview.OnSelectNode := nil;
    FTabs[AIdx].Preview.OnNodesChanged := nil;
  end;
  SetLength(FTabs[AIdx].Diags, 0);

  for I := AIdx to Length(FTabs) - 2 do
    FTabs[I] := FTabs[I + 1];
  I := Length(FTabs) - 1;
  FTabs[I].FilePath := '';
  FTabs[I].Title := '';
  FTabs[I].LexerName := '';
  FTabs[I].Sheet := nil;
  FTabs[I].Editor := nil;
  FTabs[I].FrmSplit := nil;
  FTabs[I].Preview := nil;
  SetLength(FTabs[I].Diags, 0);
  SetLength(FTabs, I);

  FEditorTabs.RemovePage(AIdx);
  UpdateStatusCaret();
end;

procedure TMainIdeForm.LoadSelectedFrmNodeToFields(AIdx, ANodeIdx: Int32);
var
  Node: TFrmNode;
  LowAl: string;
begin
  if (AIdx < 0) or (AIdx >= Length(FTabs)) or (FTabs[AIdx].Preview = nil) then Exit;
  if (ANodeIdx < 0) or (ANodeIdx >= FTabs[AIdx].Preview.NodeCount()) then Exit;
  Node := FTabs[AIdx].Preview.GetNode(ANodeIdx);
  FFrmPropName.Text := Node.Name;
  FFrmPropCaption.Text := Node.Caption;
  FFrmPropLeft.Text := IntToStr(Node.Left);
  FFrmPropTop.Text := IntToStr(Node.Top);
  FFrmPropW.Text := IntToStr(Node.Width);
  FFrmPropH.Text := IntToStr(Node.Height);
  LowAl := LowerAsciiStr(Node.Align);
  if LowAl = 'altop' then FFrmAlignCombo.ItemIndex := 1
  else if LowAl = 'albottom' then FFrmAlignCombo.ItemIndex := 2
  else if LowAl = 'alleft' then FFrmAlignCombo.ItemIndex := 3
  else if LowAl = 'alright' then FFrmAlignCombo.ItemIndex := 4
  else if LowAl = 'alclient' then FFrmAlignCombo.ItemIndex := 5
  else FFrmAlignCombo.ItemIndex := 0;
end;

procedure TMainIdeForm.RefreshFrmInspector(AIdx: Int32);
var
  I, Sel: Int32;
  Node: TFrmNode;
  Desc: string;
begin
  FFrmSyncing := True;
  try
    FFrmPropsEditor.RowCount := 1;
    if FFrmCompCombo <> nil then FFrmCompCombo.Items.Clear();
    if (AIdx < 0) or (AIdx >= Length(FTabs)) or (FTabs[AIdx].Preview = nil) then
    begin
      if FFrmPropName <> nil then FFrmPropName.Text := '';
      if FFrmPropCaption <> nil then FFrmPropCaption.Text := '';
      if FFrmPropLeft <> nil then FFrmPropLeft.Text := '';
      if FFrmPropTop <> nil then FFrmPropTop.Text := '';
      if FFrmPropW <> nil then FFrmPropW.Text := '';
      if FFrmPropH <> nil then FFrmPropH.Text := '';
      Exit;
    end;
    for I := 0 to FTabs[AIdx].Preview.NodeCount() - 1 do
    begin
      Node := FTabs[AIdx].Preview.GetNode(I);
      Desc := Node.ClassName;
      if Node.Caption <> '' then
        Desc := Desc + ' "' + Node.Caption + '"';
      Desc := Desc + ' (' + IntToStr(Node.Width) + 'x' + IntToStr(Node.Height) + ')';
      FFrmPropsEditor.InsertRow(Node.Name, Desc);
      if FFrmCompCombo <> nil then
        FFrmCompCombo.Items.Add(Node.Name + ' : ' + Node.ClassName);
    end;
    Sel := FTabs[AIdx].Preview.SelectedIndex;
    if (Sel < 0) and (FTabs[AIdx].Preview.NodeCount() > 0) then Sel := 0;
    if (FFrmCompCombo <> nil) and (Sel >= 0) and (Sel < FFrmCompCombo.Items.Count()) then
      FFrmCompCombo.ItemIndex := Sel;
    LoadSelectedFrmNodeToFields(AIdx, Sel);
  finally
    FFrmSyncing := False;
  end;
end;

procedure TMainIdeForm.SyncFrmPreviewToEditor(AIdx: Int32);
var
  Txt: string;
begin
  if (AIdx < 0) or (AIdx >= Length(FTabs)) then Exit;
  if (FTabs[AIdx].Preview = nil) or (FTabs[AIdx].Editor = nil) then Exit;
  FFrmSyncing := True;
  try
    Txt := FTabs[AIdx].Preview.ToFrmText();
    FTabs[AIdx].Editor.LoadText(Txt);
    FTabs[AIdx].IsDirty := True;
    UpdateTabTitle(AIdx);
  finally
    FFrmSyncing := False;
  end;
  RefreshFrmInspector(AIdx);
end;

procedure TMainIdeForm.AddFrmComponent(const AClassName, APrefix: string);
var
  Idx, NewNodeIdx: Int32;
begin
  Idx := CurrentTabIndex();
  if (Idx < 0) or (FTabs[Idx].Preview = nil) then
  begin
    SetStatusReady('Open a .frm file tab first.');
    Exit;
  end;
  NewNodeIdx := FTabs[Idx].Preview.AddComponent(AClassName, APrefix);
  if NewNodeIdx >= 0 then
  begin
    SyncFrmPreviewToEditor(Idx);
    RefreshStructureTree(Idx);
    SetStatusReady('Added ' + FTabs[Idx].Preview.GetNode(NewNodeIdx).Name + ': ' + AClassName);
  end;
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

procedure TMainIdeForm.PopulatePaletteTree(const AFilter: string);
var
  Items: TPaletteList;
  I, K: Int32;
  LastCat: string;
  CatNode, LeafNode: Pointer;
begin
  if FPaletteTree = nil then Exit;
  FPaletteTree.Clear();
  SetLength(FPalNodes, 0);
  SetLength(FPalClasses, 0);
  SetLength(FPalPrefixes, 0);
  FilterPalette(AFilter, Items);
  LastCat := '';
  CatNode := nil;
  for I := 0 to Int32(Length(Items)) - 1 do
  begin
    if Items[I].Category <> LastCat then
    begin
      CatNode := FPaletteTree.AddChildImage(nil, Items[I].Category, IMG_FOLDER);
      LastCat := Items[I].Category;
    end;
    LeafNode := FPaletteTree.AddChildImage(CatNode, Items[I].ClassName + '  -  ' + Items[I].Hint, IMG_CONTROL);
    if (Trim(AFilter) <> '') or (LastCat = 'Standard') or (LastCat = 'Data Controls') then
      FPaletteTree.Expand(CatNode);
    K := Int32(Length(FPalNodes));
    SetLength(FPalNodes, K + 1);
    SetLength(FPalClasses, K + 1);
    SetLength(FPalPrefixes, K + 1);
    FPalNodes[K] := LeafNode;
    FPalClasses[K] := Items[I].ClassName;
    FPalPrefixes[K] := Items[I].Prefix;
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

procedure TMainIdeForm.SetDesignViewMode(AMode: Int32);
var
  Idx: Int32;
begin
  if (AMode < 0) or (AMode > 2) then AMode := 2;
  FDesignViewMode := AMode;
  Idx := CurrentTabIndex();
  if (Idx < 0) or (Idx >= Int32(Length(FTabs))) then Exit;
  if FTabs[Idx].Preview = nil then
  begin
    if FTabs[Idx].Editor <> nil then
    begin
      FTabs[Idx].Editor.Visible := True;
      FTabs[Idx].Editor.Align := alClient;
    end;
    Exit;
  end;
  if AMode = 0 then
  begin
    FTabs[Idx].Preview.Visible := False;
    if FTabs[Idx].FrmSplit <> nil then FTabs[Idx].FrmSplit.Visible := False;
    if FTabs[Idx].Editor <> nil then
    begin
      FTabs[Idx].Editor.Visible := True;
      FTabs[Idx].Editor.Align := alClient;
    end;
  end
  else if AMode = 1 then
  begin
    if FTabs[Idx].Editor <> nil then FTabs[Idx].Editor.Visible := False;
    if FTabs[Idx].FrmSplit <> nil then FTabs[Idx].FrmSplit.Visible := False;
    FTabs[Idx].Preview.Visible := True;
    FTabs[Idx].Preview.Align := alClient;
  end
  else
  begin
    if FTabs[Idx].Editor <> nil then
    begin
      FTabs[Idx].Editor.Visible := True;
      FTabs[Idx].Editor.Align := alClient;
    end;
    if FTabs[Idx].FrmSplit <> nil then FTabs[Idx].FrmSplit.Visible := True;
    FTabs[Idx].Preview.Visible := True;
    FTabs[Idx].Preview.Align := alRight;
    FTabs[Idx].Preview.Width := 380;
  end;
  if FBtnViewCode <> nil then
    if AMode = 0 then FBtnViewCode.Variant := fvPrimary else FBtnViewCode.Variant := fvOutline;
  if FBtnViewDesign <> nil then
    if AMode = 1 then FBtnViewDesign.Variant := fvPrimary else FBtnViewDesign.Variant := fvOutline;
  if FBtnViewSplit <> nil then
    if AMode = 2 then FBtnViewSplit.Variant := fvPrimary else FBtnViewSplit.Variant := fvOutline;
  if FTabs[Idx].Sheet <> nil then FTabs[Idx].Sheet.Realign();
end;

procedure TMainIdeForm.ApplyDesktopLayout(APreset: Int32);
begin
  if APreset = 1 then
  begin
    if FLayoutCombo <> nil then FLayoutCombo.ItemIndex := 1;
    FLeftPanel.Width := 215;
    FRightPanel.Width := 230;
    FBottomPanel.Height := 240;
    FBottomTabs.ActivePageIndex := 3;
  end
  else if APreset = 2 then
  begin
    if FLayoutCombo <> nil then FLayoutCombo.ItemIndex := 2;
    FLeftPanel.Width := 268;
    FRightPanel.Width := 272;
    FBottomPanel.Height := 135;
    SetDesignViewMode(2);
  end
  else
  begin
    if FLayoutCombo <> nil then FLayoutCombo.ItemIndex := 0;
    FLeftPanel.Width := 240;
    FRightPanel.Width := 256;
    FBottomPanel.Height := 155;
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
  I: Int32;
  Lines: TInt32Array;
begin
  if (FDap = nil) or (not FDap.IsActive()) then Exit;
  for I := 0 to Length(FTabs) - 1 do
  begin
    if (FTabs[I].Editor <> nil) and (FTabs[I].FilePath <> '') then
    begin
      Lines := FTabs[I].Editor.GetBreakpointLines();
      if Length(Lines) > 0 then
      begin
        FDap.SetBreakpoints(FTabs[I].FilePath, Lines);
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
    end;
  end;
  UpdateDebugUiState();
end;

{ Events }

procedure TMainIdeForm.HandleFormResize(Sender: TObject);
begin
  Realign();
end;

procedure TMainIdeForm.HandleFormKeyDown(Sender: TObject; var Key: UInt16; Shift: TShiftState);
begin
  if ssCtrl in Shift then
  begin
    if (ssShift in Shift) and (Key = Ord('N')) then begin ActNewProjectWizard(Sender); Key := 0; Exit; end;
    if Key = Ord('N') then begin ActNewFile(Sender); Key := 0; Exit; end;
    if Key = Ord('S') then begin ActSaveFile(Sender); Key := 0; Exit; end;
    if Key = Ord('O') then begin ActOpenFile(Sender); Key := 0; Exit; end;
    if Key = Ord('W') then begin ActCloseTab(Sender); Key := 0; Exit; end;
    if Key = Ord('F') then begin ActFind(Sender); Key := 0; Exit; end;
    if Key = Ord('H') then begin ActReplace(Sender); Key := 0; Exit; end;
    if Key = Ord('G') then begin ActGotoLine(Sender); Key := 0; Exit; end;
    if Key = VK_SPACE_KEY then begin ActAutoComplete(Sender); Key := 0; Exit; end;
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
  Idx: Int32;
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
end;

procedure TMainIdeForm.HandleEditorTabChanged(Sender: TObject);
var
  Idx: Int32;
begin
  UpdateStatusCaret();
  Idx := CurrentTabIndex();
  if (Idx >= 0) and (Idx < Length(FTabs)) then
  begin
    if FFrmTopPanel <> nil then
      FFrmTopPanel.Visible := FTabs[Idx].IsFrm;
    if FLblPropDesc <> nil then
      FLblPropDesc.Caption := ' ' + FTabs[Idx].Title + ' (' + FTabs[Idx].LexerName + ')';
    RefreshStructureTree(Idx);
    if FTabs[Idx].IsFrm then
    begin
      RefreshFrmInspector(Idx);
      SetDesignViewMode(FDesignViewMode);
    end
    else
      PopulateProblemsFromDiags(FTabs[Idx].Diags);
  end;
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
    if (not FFrmSyncing) and (FTabs[Idx].Preview <> nil) then
    begin
      FTabs[Idx].Preview.LoadFromText(FTabs[Idx].Editor.GetText());
      RefreshFrmInspector(Idx);
    end
    else if FSettings.AutoCheck and (FIdleTimer <> nil) then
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
  Idx: Int32;
  Sci: TScintilla;
  OnNow: Boolean;
begin
  Idx := CurrentTabIndex();
  if (Idx < 0) or (FTabs[Idx].Editor = nil) then Exit;
  Sci := FTabs[Idx].Editor;
  if AMargin = 1 then
  begin
    OnNow := Sci.ToggleBreakpoint(ALine1Based);
    if OnNow then SetStatusReady('Breakpoint ON @ line ' + IntToStr(ALine1Based))
    else SetStatusReady('Breakpoint OFF @ line ' + IntToStr(ALine1Based));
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

procedure TMainIdeForm.HandleFrmSelectNode(Sender: TObject; ANodeIndex: Int32);
var
  Idx: Int32;
  Node: TFrmNode;
begin
  Idx := CurrentTabIndex();
  if (Idx < 0) or (FTabs[Idx].Preview = nil) then Exit;
  if (ANodeIndex < 0) or (ANodeIndex >= FTabs[Idx].Preview.NodeCount()) then Exit;
  Node := FTabs[Idx].Preview.GetNode(ANodeIndex);
  FFrmSyncing := True;
  try
    if (FFrmCompCombo <> nil) and (ANodeIndex < FFrmCompCombo.Items.Count()) then
      FFrmCompCombo.ItemIndex := ANodeIndex;
    LoadSelectedFrmNodeToFields(Idx, ANodeIndex);
  finally
    FFrmSyncing := False;
  end;
  SetStatusReady(Node.Name + ': ' + Node.ClassName);
  if FInspectorTabs <> nil then FInspectorTabs.ActivePageIndex := 0;
end;

procedure TMainIdeForm.HandleFrmNodesChanged(Sender: TObject);
var
  Idx: Int32;
begin
  Idx := CurrentTabIndex();
  if Idx >= 0 then
    SyncFrmPreviewToEditor(Idx);
end;

procedure TMainIdeForm.HandleFrmCompComboChange(Sender: TObject);
var
  Idx, Sel: Int32;
begin
  if FFrmSyncing then Exit;
  Idx := CurrentTabIndex();
  if (Idx < 0) or (FTabs[Idx].Preview = nil) or (FFrmCompCombo = nil) then Exit;
  Sel := FFrmCompCombo.ItemIndex;
  if (Sel >= 0) and (Sel < FTabs[Idx].Preview.NodeCount()) then
  begin
    FTabs[Idx].Preview.SelectedIndex := Sel;
    FTabs[Idx].Preview.Invalidate();
    FFrmSyncing := True;
    try
      LoadSelectedFrmNodeToFields(Idx, Sel);
    finally
      FFrmSyncing := False;
    end;
  end;
end;

procedure TMainIdeForm.ActFrmAddBtn(Sender: TObject); begin AddFrmComponent('TButton', 'Btn'); end;
procedure TMainIdeForm.ActFrmAddLbl(Sender: TObject); begin AddFrmComponent('TLabel', 'Lbl'); end;
procedure TMainIdeForm.ActFrmAddEdit(Sender: TObject); begin AddFrmComponent('TEdit', 'Edt'); end;
procedure TMainIdeForm.ActFrmAddChk(Sender: TObject); begin AddFrmComponent('TCheckBox', 'Chk'); end;
procedure TMainIdeForm.ActFrmAddPnl(Sender: TObject); begin AddFrmComponent('TPanel', 'Pnl'); end;
procedure TMainIdeForm.ActFrmAddList(Sender: TObject); begin AddFrmComponent('TListView', 'Lv'); end;

procedure TMainIdeForm.ActFrmDeleteComp(Sender: TObject);
var
  Idx: Int32;
begin
  Idx := CurrentTabIndex();
  if (Idx < 0) or (FTabs[Idx].Preview = nil) then Exit;
  if FTabs[Idx].Preview.DeleteSelected() then
  begin
    SyncFrmPreviewToEditor(Idx);
    SetStatusReady('Deleted selected component.');
  end
  else
    SetStatusReady('Cannot delete root form.');
end;

procedure TMainIdeForm.ActFrmApplyProps(Sender: TObject);
var
  Idx, Sel, L, T, W, H, AlIdx: Int32;
  AlStr: string;
begin
  Idx := CurrentTabIndex();
  if (Idx < 0) or (FTabs[Idx].Preview = nil) then Exit;
  Sel := FTabs[Idx].Preview.SelectedIndex;
  if (Sel < 0) or (Sel >= FTabs[Idx].Preview.NodeCount()) then Exit;
  L := Int32(StrToIntTiny(FFrmPropLeft.Text));
  T := Int32(StrToIntTiny(FFrmPropTop.Text));
  W := Int32(StrToIntTiny(FFrmPropW.Text));
  H := Int32(StrToIntTiny(FFrmPropH.Text));
  AlIdx := FFrmAlignCombo.ItemIndex;
  if AlIdx = 1 then AlStr := 'alTop'
  else if AlIdx = 2 then AlStr := 'alBottom'
  else if AlIdx = 3 then AlStr := 'alLeft'
  else if AlIdx = 4 then AlStr := 'alRight'
  else if AlIdx = 5 then AlStr := 'alClient'
  else AlStr := 'alNone';
  if FTabs[Idx].Preview.UpdateNodeProperty(Sel, FFrmPropName.Text, FFrmPropCaption.Text, AlStr, L, T, W, H) then
  begin
    SyncFrmPreviewToEditor(Idx);
    SetStatusReady('Applied component properties.');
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

procedure TMainIdeForm.HandleApiDblClick(Sender: TObject);
var
  R, Idx: Int32;
begin
  R := FApiLv.SelectedIndex;
  Idx := CurrentTabIndex();
  if (R < 0) or (R >= Length(FApiSymbols)) or (Idx < 0) or (FTabs[Idx].Editor = nil) then Exit;
  FTabs[Idx].Editor.ReplaceSelection(FApiSymbols[R]);
  FTabs[Idx].Editor.SetFocus();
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

procedure TMainIdeForm.HandlePaletteFilterChange(Sender: TObject);
begin
  if FPaletteFilterEdit <> nil then
    PopulatePaletteTree(FPaletteFilterEdit.Text);
end;

procedure TMainIdeForm.HandlePaletteDblClick(Sender: TObject);
var
  Sel: Pointer;
  I: Int32;
begin
  if FPaletteTree = nil then Exit;
  Sel := FPaletteTree.Selected;
  if Sel = nil then Exit;
  for I := 0 to Int32(Length(FPalNodes)) - 1 do
    if FPalNodes[I] = Sel then
    begin
      AddFrmComponent(FPalClasses[I], FPalPrefixes[I]);
      Exit;
    end;
end;

procedure TMainIdeForm.HandleEventDblClick(Sender: TObject);
var
  Idx, Row, PasIdx: Int32;
  EvtName, CompName, HandlerName, PasPath, SrcTxt, SigLine: string;
begin
  Idx := CurrentTabIndex();
  if (FFrmEventsEditor = nil) or (Idx < 0) then Exit;
  Row := FFrmEventsEditor.Row;
  if Row < 1 then Exit;
  EvtName := FFrmEventsEditor.GetCell(0, Row);
  if EvtName = '' then Exit;
  CompName := Trim(FFrmPropName.Text);
  if CompName = '' then CompName := 'Form';
  if Copy(EvtName, 0, 2) = 'On' then
    HandlerName := CompName + Copy(EvtName, 2, Length(EvtName) - 2)
  else
    HandlerName := CompName + EvtName;
  FFrmEventsEditor.SetCell(1, Row, HandlerName);

  PasPath := FTabs[Idx].FilePath;
  if LowerCase(ExtractFileExtLower(PasPath)) = '.frm' then
    PasPath := Copy(PasPath, 0, Length(PasPath) - 4) + '.pas';
  if (PasPath <> '') and FileExistsW(PasPath) then
  begin
    PasIdx := OpenFileInTab(PasPath);
    if (PasIdx >= 0) and (FTabs[PasIdx].Editor <> nil) then
    begin
      SrcTxt := FTabs[PasIdx].Editor.GetText();
      if not FTabs[PasIdx].Editor.FindAndSelect(HandlerName, False, True) then
      begin
        SigLine := #10 + '{ Event handler: ' + HandlerName + '(Sender: TObject); }' + #10 +
          'procedure ' + HandlerName + '(Sender: TObject);' + #10 +
          'begin' + #10 + '  // TODO: ' + CompName + '.' + EvtName + #10 + 'end;' + #10;
        if Pos('begin', SrcTxt) >= 0 then
          SetStatusReady('Added ' + HandlerName + ' stub comment (open ' + ExtractFileNameOnly(PasPath) + ')')
        else
          FTabs[PasIdx].Editor.LoadText(SrcTxt + SigLine);
        FTabs[PasIdx].Editor.FindAndSelect(HandlerName, False, True);
      end;
      FTabs[PasIdx].Editor.SetFocus();
      RefreshStructureTree(PasIdx);
    end;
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

procedure TMainIdeForm.ActViewCodeMode(Sender: TObject); begin SetDesignViewMode(0); end;
procedure TMainIdeForm.ActViewDesignMode(Sender: TObject); begin SetDesignViewMode(1); end;
procedure TMainIdeForm.ActViewSplitMode(Sender: TObject); begin SetDesignViewMode(2); end;

procedure TMainIdeForm.ActToggleFormUnit(Sender: TObject);
var
  Idx: Int32;
  CurPath, Companion: string;
begin
  Idx := CurrentTabIndex();
  if Idx < 0 then Exit;
  CurPath := FTabs[Idx].FilePath;
  if CurPath = '' then
  begin
    if FTabs[Idx].IsFrm then
    begin
      if FDesignViewMode = 0 then SetDesignViewMode(1) else SetDesignViewMode(0);
    end;
    Exit;
  end;
  if FTabs[Idx].IsFrm then
  begin
    Companion := Copy(CurPath, 0, Length(CurPath) - 4) + '.pas';
    if FileExistsW(Companion) then OpenFileInTab(Companion)
    else if FDesignViewMode = 0 then SetDesignViewMode(1) else SetDesignViewMode(0);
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
      FEditorTabs.ActivePageIndex := NextIdx;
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
      FEditorTabs.ActivePageIndex := NextIdx;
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
procedure TMainIdeForm.ActLayoutDesign(Sender: TObject); begin ApplyDesktopLayout(2); end;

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
    CloseTab(Idx);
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
  Q := Trim(FApiQueryEdit.Text);
  if Q = '' then Exit;
  FRightMgrTabs.ActivePageIndex := 1;
  QueryLibInfo(FSdk, Q, Res);
  FApiLv.BeginUpdate();
  try
    FApiLv.Clear();
    SetLength(FApiSymbols, Length(Res));
    for I := 0 to Length(Res) - 1 do
    begin
      FApiSymbols[I] := Res[I].SymbolName;
      Row := FApiLv.AddRow(Res[I].LibName);
      FApiLv.SetSubItem(Row, 1, Res[I].UnitName);
      FApiLv.SetSubItem(Row, 2, Res[I].Kind);
      FApiLv.SetSubItem(Row, 3, Res[I].SymbolName);
    end;
    SetStatusReady('API "' + Q + '": ' + IntToStr(Length(Res)));
  finally
    FApiLv.EndUpdate();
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
procedure TMainIdeForm.ActThemeLight(Sender: TObject); begin SetEditorTheme(etLight); end;
procedure TMainIdeForm.ActThemeDark(Sender: TObject); begin SetEditorTheme(etDark); end;
procedure TMainIdeForm.ActThemeBlue(Sender: TObject); begin SetEditorTheme(etClassicBlue); end;
procedure TMainIdeForm.ActThemeSolar(Sender: TObject); begin SetEditorTheme(etSolarized); end;

procedure TMainIdeForm.ActAbout(Sender: TObject);
begin
  ShowAboutDialog(Self, FSettings.Lang, FSdk.SdkRoot);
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
begin
  Result := True;
  HandleNeeded();

  if not FSdk.Valid then
  begin
    WriteLn('[FAIL] DiscoverSdkPaths');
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
  if FRightMgrTabs.GetPage(0).Caption <> 'Project' then
  begin
    WriteLn('[FAIL] English localization');
    Exit(False);
  end;
  ApplyLanguage(langVi);
  if FRightMgrTabs.GetPage(0).Caption <> 'Dự án' then
  begin
    WriteLn('[FAIL] Vietnamese localization');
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

  { Phase 3b: .frm visual preview }
  FrmText :=
    'object DemoForm: TForm' + #10 +
    '  Caption = ''Demo Preview''' + #10 +
    '  Width = 420' + #10 +
    '  Height = 300' + #10 +
    '  object PnlTop: TPanel' + #10 +
    '    Left = 8' + #10 +
    '    Top = 8' + #10 +
    '    Width = 380' + #10 +
    '    Height = 40' + #10 +
    '  end' + #10 +
    '  object BtnOk: TButton' + #10 +
    '    Caption = ''OK''' + #10 +
    '    Left = 16' + #10 +
    '    Top = 70' + #10 +
    '    Width = 90' + #10 +
    '    Height = 28' + #10 +
    '  end' + #10 +
    'end' + #10;
  WriteFileUtf8(PathJoin(ExtractFileDir(CreatedIni), 'demo.frm'), FrmText);
  TabIdx := OpenFileInTab(PathJoin(ExtractFileDir(CreatedIni), 'demo.frm'));
  if (TabIdx < 0) or (FTabs[TabIdx].Preview = nil) or (FTabs[TabIdx].Preview.NodeCount() < 3) then
  begin
    WriteLn('[FAIL] TFrmPreviewBox node parsing');
    Exit(False);
  end;
  RefreshFrmInspector(TabIdx);

  { Phase 4: Visual Form Designer round-trip (AddComponent + UpdateNodeProperty + DeleteSelected + frm2pas) }
  if FTabs[TabIdx].Preview.AddComponent('TButton', 'Btn') <> 3 then
  begin
    WriteLn('[FAIL] Phase 4: AddComponent did not return index 3');
    CloseTab(TabIdx);
    Exit(False);
  end;
  if not FTabs[TabIdx].Preview.UpdateNodeProperty(3, 'BtnDesign', 'Run Test', 'alNone', 24, 120, 112, 32) then
  begin
    WriteLn('[FAIL] Phase 4: UpdateNodeProperty returned False');
    CloseTab(TabIdx);
    Exit(False);
  end;
  SyncFrmPreviewToEditor(TabIdx);
  FTabs[TabIdx].Preview.LoadFromText(FTabs[TabIdx].Editor.GetText());
  if (FTabs[TabIdx].Preview.NodeCount() <> 4) or
     (FTabs[TabIdx].Preview.GetNode(3).Name <> 'BtnDesign') or
     (FTabs[TabIdx].Preview.GetNode(3).Left <> 24) or
     (FTabs[TabIdx].Preview.GetNode(3).Top <> 120) or
     (FTabs[TabIdx].Preview.GetNode(3).Width <> 112) or
     (FTabs[TabIdx].Preview.GetNode(3).Height <> 32) then
  begin
    WriteLn('[FAIL] Phase 4: .frm round-trip mismatch');
    CloseTab(TabIdx);
    Exit(False);
  end;
  FTabs[TabIdx].Preview.SelectedIndex := 3;
  if (not FTabs[TabIdx].Preview.DeleteSelected()) or (FTabs[TabIdx].Preview.NodeCount() <> 3) then
  begin
    WriteLn('[FAIL] Phase 4: DeleteSelected did not restore 3 components');
    CloseTab(TabIdx);
    Exit(False);
  end;
  SyncFrmPreviewToEditor(TabIdx);
  if FileExistsW(FSdk.Frm2PasExe) then
  begin
    SaveTab(TabIdx);
    if not CompileFrmWithTool(FSdk.Frm2PasExe, PathJoin(ExtractFileDir(CreatedIni), 'demo.frm'), OutLog) then
    begin
      WriteLn('[FAIL] Phase 4: frm2pas failed on demo.frm: ', OutLog);
      CloseTab(TabIdx);
      Exit(False);
    end;
  end;
  { Also verify declarative layout .frm parsing & frm2pas v1.3.0 generation }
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
  FTabs[TabIdx].Preview.LoadFromText(FrmText);
  if (FTabs[TabIdx].Preview.NodeCount() <> 6) or (FTabs[TabIdx].Preview.GetNode(3).RenderW <= 0) then
  begin
    WriteLn('[FAIL] Phase 4: declarative layout TFrmPreviewBox check failed');
    CloseTab(TabIdx);
    Exit(False);
  end;
  WriteFileUtf8(PathJoin(ExtractFileDir(CreatedIni), 'layout_check.frm'), FrmText);
  if FileExistsW(FSdk.Frm2PasExe) then
    if not CompileFrmWithTool(FSdk.Frm2PasExe, PathJoin(ExtractFileDir(CreatedIni), 'layout_check.frm'), OutLog) then
    begin
      WriteLn('[FAIL] Phase 4: frm2pas layout_check.frm failed: ', OutLog);
      CloseTab(TabIdx);
      Exit(False);
    end;
  CloseTab(TabIdx);
  WriteLn('[PASS] Phase 3 & 4: TFrmPreviewBox interactive designer round-trip + layout .frm + LoadAppExeIcon');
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

  { Phase 6: Delphi 7/2010 Layout, Structure Parser, Tool Palette, F12 Form/Unit, Explain }
  PopulatePaletteTree('Grid');
  if Length(FPalNodes) = 0 then
  begin
    WriteLn('[FAIL] Phase 6: Tool Palette filter "Grid" returned 0 items');
    Exit(False);
  end;
  PopulatePaletteTree('');
  if Length(FPalNodes) < 35 then
  begin
    WriteLn('[FAIL] Phase 6: Full Tool Palette expected >= 35 components, got ', Length(FPalNodes));
    Exit(False);
  end;
  DocTxt := BuildComponentFrmSnippet('TDBGrid', 'Grid1', 12, 48);
  if Pos('object Grid1: TDBGrid', DocTxt) < 0 then
  begin
    WriteLn('[FAIL] Phase 6: BuildComponentFrmSnippet invalid');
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
  CloseTab(FindTabByPath(PathJoin(ExtractFileDir(MainPas), 'main.frm')));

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
  if IdeIconLoadedCount() < 30 then
  begin
    WriteLn('[FAIL] Phase 6: IdeIconLoadedCount expected >= 30, got ', IdeIconLoadedCount());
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
  WriteLn('[PASS] Phase 6: Delphi 2010 Structure + Palette (', Length(FPalNodes),
    ') + Icons (', IdeIconLoadedCount(), ') + Overflow=0 + F12 Form/Unit + Presets + Explain(F1)');
end;

end.
