(*
  Example 10: Windows Task Manager (Clean-Room Object Pascal + Real Win64 Telemetry)
  Features:
  - Processes Tab: Live Win32 Toolhelp + K32 Private Memory + CPU% Delta + Disk I/O +
    Handles + Arch + Session + Clickable Column Sort + Filter + Priority +
    Suspend/Resume + End Task + End Process Tree + Open Location + CSV Export +
    In-place zero-flicker ListView updates preserving selection
  - Performance Tab: 4 real-time 60-sample direct-canvas charts (CPU Total/Kernel/User,
    Physical RAM, Disk I/O KB/s, Network Recv/Send KB/s) with 0 persistent TBitmap DIBs
  - Services Tab (Lazy-loaded): Live Win32 SCM Services + Filter + Running Only +
    Start / Stop / Restart controls
  - Startup & System Tab (Lazy-loaded Startup): HKCU & HKLM Run entries + Open Location +
    Live Hardware/OS TValueListEditor
  - Headless --test mode verifying live OS telemetry, tab switching, sorting,
    CSV export, memory metrics, and 0 ARC leaks under --debug
*)
program task_manager;
{$APPTYPE GUI}
{$R app.rc}

uses
  runtime.mem,
  gui.win32,
  gui.classes,
  gui.graphics,
  gui.controls,
  gui.menus,
  gui.stdctrls,
  gui.extctrls,
  gui.grids,
  gui.comctrls,
  gui.dialogs,
  gui.forms,
  gui.shell,
  gui,
  task_lang,
  task_winapi;

const
  VK_DELETE = $2E;
  VK_F5 = $74;
  DT_RIGHT = $0002;
  PROC_COLS = 12;

function GetFocus(): Pointer; cdecl;
external 'user32' name 'GetFocus';
function DrawMenuBar(AHwnd: Pointer): Int32; cdecl;
external 'user32' name 'DrawMenuBar';

const
  BM_SETIMAGE = $00F7;
  IMAGE_ICON  = 1;
  ILD_NORMAL  = $00000000;

type
  { IconButton: TButton with an ImageList icon + Hint tooltip }
  TIconButton = class(TButton)
  private
    FImageList: TImageList;
    FImageIndex: Int32;
    procedure SetImageList(AValue: TImageList);
    procedure SetImageIndex(AValue: Int32);
    procedure UpdateImage;
  public
    constructor Create(AOwner: TComponent); override;
    procedure AfterCreateHandle; override;
    property ImageList: TImageList read FImageList write SetImageList;
    property ImageIndex: Int32 read FImageIndex write SetImageIndex;
  end;

constructor TIconButton.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FImageIndex := -1;
end;

procedure TIconButton.AfterCreateHandle;
begin
  inherited AfterCreateHandle();
  UpdateImage();
end;

procedure TIconButton.SetImageList(AValue: TImageList);
begin
  FImageList := AValue;
  UpdateImage();
end;

procedure TIconButton.SetImageIndex(AValue: Int32);
begin
  FImageIndex := AValue;
  UpdateImage();
end;

function ImageList_GetIcon(Himl: Pointer; I: Int32; Flags: UInt32): Pointer; cdecl;
external 'comctl32' name 'ImageList_GetIcon';

procedure TIconButton.UpdateImage;
var
  HIcon: Pointer;
begin
  if HandleNeeded() = nil then Exit;
  if (FImageList <> nil) and (FImageIndex >= 0) then
  begin
    HIcon := ImageList_GetIcon(FImageList.Handle, FImageIndex, ILD_NORMAL);
    SendMessageW(HandleNeeded(), BM_SETIMAGE, UInt64(IMAGE_ICON), Int64(HIcon));
  end;
end;

type
  TShownProcRow = record
    Pid: UInt32;
    Suspended: Boolean;
    Pinned: Boolean;
    Kind: TProcKind;
    ExePath: string;
    Cols: array[0..PROC_COLS - 1] of string;
  end;

  TTaskMgrForm = class (TForm)
  private
    FMenu: TMainMenu;
    FMnuLangEn, FMnuLangVi: TMenuItem;
    FMLang: TMenuItem;
    FMnuTop, FMnuSpdFast, FMnuSpdNorm, FMnuSpdLow, FMnuSpdPause: TMenuItem;
    FMnuFileRunNewTask, FMnuFileExportCsv, FMnuFileTrimMem, FMnuFileExit: TMenuItem;
    FMnuViewRefresh, FMnuHelpAbout: TMenuItem;
    FMnuCtxEndTask, FMnuCtxEndTree, FMnuCtxOpenLoc, FMnuCtxRefresh: TMenuItem;
    FProcMenu: TPopupMenu;
    FMnuCtxSuspend, FMnuCtxPin: TMenuItem;
    FMnuCtxKillLock: TMenuItem;
    FStatus: TStatusBar;
    FTabs: TPageControl;
    FTabProcs, FTabNet, FTabPerf, FTabServices, FTabStartup, FTabSys: TTabSheet;
    FTimer: TTimer;

    { Tab 1: Processes }
    FTopBar: TPanel;
    FLblSearch: TLabel;
    FEdtFilter: TEdit;
    FCmbPri: TComboBox;
    FBtnSetPri: TIconButton;
    FBtnSuspend: TIconButton;
    FBtnPin: TIconButton;
    FBtnKillLock: TIconButton;
    FBtnEndTask: TIconButton;
    FBtnEndTree: TIconButton;
    FBtnOpenLoc: TIconButton;
    FBtnExport: TIconButton;
    FBtnRefresh: TIconButton;
    FLvProcs: TListView;
    FProcIcons: TImageList;
    FPinnedCache: array of UInt32;
    FPinnedLoaded: Boolean;

    { Tab 2: Performance (Direct Canvas rendering — zero persistent TBitmap DIBs) }
    FPbCpu, FPbMem, FPbIo, FPbNet: TPaintBox;
    FLblCpuHead, FLblMemHead, FLblIoHead, FLblNetHead, FLblPerfStats: TLabel;

    { Tab 3: Network Connections (new) }
    FNetBar: TPanel;
    FLblNetFilter: TLabel;
    FEdtNetFilter: TEdit;
    FBtnRefreshNet: TButton;
    FBtnExportNet: TButton;
    FLvNetConns: TListView;
    FNetCache: TNetConnectionList;
    FNetLoaded: Boolean;

    { Tab 4: Services (Lazy-loaded) }
    FSvcBar: TPanel;
    FLblSvcSearch: TLabel;
    FEdtSvcFilter: TEdit;
    FChkRunningOnly: TCheckBox;
    FBtnSvcStart, FBtnSvcStop, FBtnSvcRestart, FBtnRefreshSvc: TButton;
    FLvServices: TListView;
    FSvcCache: TServiceList;
    FShownSvcNames: array of string;
    FServicesLoaded: Boolean;

    { Tab 5: Startup (Lazy-loaded) }
    FStartupBar: TPanel;
    FLblStartupHead: TLabel;
    FBtnStartupLoc, FBtnStartupReload: TButton;
    FLvStartup: TListView;
    FStartupCache: TStartupList;
    FStartupLoaded: Boolean;

    { Tab 6: System (Lazy-loaded) }
    FSysBar: TPanel;
    FLblSysHead: TLabel;
    FBtnSysRefresh: TButton;
    FVleSys: TValueListEditor;
    FSysLoaded: Boolean;

    { Telemetry State }
    FCpuState: TCpuSampleState;
    FSnap: TSysSnapshot;
    FAllProcs: TProcList;
    FShownRows: array of TShownProcRow;
    FSuspendedPids: array of UInt32;
    FPinnedCount: Int32;
    FSysTotalPrev: UInt64;
    FTotalIoKBps: UInt64;
    FTickCount: Int32;

    FCpuHist: array[0..59] of Int32;
    FKernHist: array[0..59] of Int32;
    FMemHist: array[0..59] of Int32;
    FIoHist: array[0..59] of Int32;
    FNetRecvHist: array[0..59] of Int32;
    FNetSendHist: array[0..59] of Int32;
    FHistCount: Int32;

    FSortCol: Int32;
    FSortAsc: Boolean;
    FAlwaysOnTop: Boolean;
    FPaused: Boolean;

    procedure BuildMenus;
    procedure BuildTabs;
    procedure LayoutPerfTab;
    procedure LayoutNetworkTab;
    procedure LayoutServicesTab;
    procedure LayoutStartupTab;
    procedure LayoutSysTab;
    procedure UpdateProcColumnHeaders;
    procedure PushHistory(ACpu, AKern, AMem, AIo, ANetR, ANetS: Int32);
    procedure RenderChart(ACanvas: TCanvas; W, H: Int32;
      const APrimary, ASecondary: array of Int32; ACount, AMaxScale: Int32;
      ALine1, AFill1, ALine2, ABorderCol: TColor; const ATitle, ASubtitle: string);
    procedure RefreshTelemetry;
    procedure RefreshProcessListView;
    procedure RefreshNetworkListView(ARefetch: Boolean);
    procedure RefreshServicesListView(ARefetch: Boolean);
    procedure RefreshStartupListView;
    procedure RefreshSysVle;
    procedure EnsureTabDataLoaded(ATabIdx: Int32);
    function GetSelectedPid(out AName, APath: string; out ASuspended: Boolean): UInt32;
    function IsPidSuspended(APid: UInt32): Boolean;
    procedure MarkPidSuspended(APid: UInt32; ASuspended: Boolean);
    procedure MarkPidPinned(APid: UInt32; APinned: Boolean);
    function IsPidPinned(APid: UInt32): Boolean;
    function PinIconFile(APinned: Boolean): string;
    function KindIconFile(AKind: TProcKind): string;
    function ExportProcsCsv(const APath: string): Boolean;
    function ExportNetCsv(const APath: string): Boolean;
    procedure SetSpeedMode(AIntervalMs: UInt32; APause: Boolean; AActiveItem: TMenuItem);
    procedure ShowModalNotice(const ATitle, AMsg: string);

    procedure HandleFormResize(Sender: TObject);
    procedure HandleFormKeyDown(Sender: TObject; var Key: UInt16; Shift: TShiftState);
    procedure HandleTabChange(Sender: TObject);
    procedure HandleTimerTick(Sender: TObject);
    procedure HandleFilterChange(Sender: TObject);
    procedure HandleProcColClick(Sender: TObject; AColIndex: Int32);
    procedure HandleProcSelect(Sender: TObject);
    procedure HandleEndTaskClick(Sender: TObject);
    procedure HandleEndTreeClick(Sender: TObject);
    procedure HandleSuspendToggleClick(Sender: TObject);
    procedure HandlePinToggleClick(Sender: TObject);
    procedure HandleKillLockClick(Sender: TObject);
    procedure HandleSetPriClick(Sender: TObject);
    procedure HandleOpenLocClick(Sender: TObject);
    procedure HandleExportClick(Sender: TObject);
    procedure HandleExportNetClick(Sender: TObject);
    procedure HandleRefreshNow(Sender: TObject);
    procedure HandleTrimMemClick(Sender: TObject);
    procedure HandleSvcFilterChange(Sender: TObject);
    procedure HandleSvcReloadClick(Sender: TObject);
    procedure HandleSvcStartClick(Sender: TObject);
    procedure HandleSvcStopClick(Sender: TObject);
    procedure HandleSvcRestartClick(Sender: TObject);
    procedure HandleStartupLocClick(Sender: TObject);
    procedure HandleStartupReloadClick(Sender: TObject);
    procedure HandleSysRefreshClick(Sender: TObject);
    procedure HandlePaintCpu(Sender: TObject);
    procedure HandlePaintMem(Sender: TObject);
    procedure HandlePaintIo(Sender: TObject);
    procedure HandlePaintNet(Sender: TObject);
    procedure HandleRunNewTask(Sender: TObject);
    procedure HandleToggleOnTop(Sender: TObject);
    procedure HandleSpeedFast(Sender: TObject);
    procedure HandleSpeedNorm(Sender: TObject);
    procedure HandleSpeedLow(Sender: TObject);
    procedure HandleSpeedPause(Sender: TObject);
    procedure HandleLangEnClick(Sender: TObject);
    procedure HandleLangViClick(Sender: TObject);
    procedure RefreshUI;
    procedure HandleAboutClick(Sender: TObject);
    procedure HandleExitClick(Sender: TObject);
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    function RunSelfTest(): Boolean;
  end;

function LoadResIcon(AResId: UInt16): Pointer;
var
  HMod: Pointer;
begin
  HMod := GetModuleHandleW(nil);
  Result := LoadImageW(HMod, Pointer(UInt64(AResId)), IMAGE_ICON, 16, 16, 0);
  if Result = nil then
    Result := LoadIconW(nil, UInt64(IDI_APPLICATION));
end;

function FmtCpuX10(AV: Int32): string;
begin
  Result := IntToStrTiny(AV div 10) + '.' + IntToStrTiny(AV mod 10) + '%';
end;

function FmtMemKB(AKB: UInt64): string;
var
  MB10: UInt64;
begin
  MB10 := (AKB * 10) div 1024;
  Result := IntToStrTiny(Int64(MB10 div 10)) + '.' + IntToStrTiny(Int64(MB10 mod 10)) + ' MB';
end;

function FmtRateKBps(AKBps: UInt64): string;
var
  MB10: UInt64;
begin
  if AKBps >= 1024 then
  begin
    MB10 := (AKBps * 10) div 1024;
    Result := IntToStrTiny(Int64(MB10 div 10)) + '.' + IntToStrTiny(Int64(MB10 mod 10)) + ' MB/s';
  end
  else
    Result := IntToStrTiny(Int64(AKBps)) + ' KB/s';
end;

function MaxHistScale(const AArr1, AArr2: array of Int32; ACount, AMinCap: Int32): Int32;
var
  I, Peak, Scale: Int32;
begin
  Peak := AMinCap;
  for I := 0 to ACount - 1 do
  begin
    if AArr1[I] > Peak then Peak := AArr1[I];
    if AArr2[I] > Peak then Peak := AArr2[I];
  end;
  Scale := 100;
  while (Scale < Peak) and (Scale < 10485760) do
    Scale := Scale * 2;
  if Scale < AMinCap then Scale := AMinCap;
  Result := Scale;
end;

function BaseColTitle(ACol: Int32): string;
begin
  case ACol of
    0: Result := 'Process Name';
    1: Result := 'PID';
    2: Result := 'Status';
    3: Result := 'CPU %';
    4: Result := 'Memory (Private)';
    5: Result := 'Disk I/O';
    6: Result := 'Threads';
    7: Result := 'Handles';
    8: Result := 'Arch';
    9: Result := 'Priority';
    10: Result := 'Session';
    11: Result := 'Image Path';
  else
    Result := '';
  end;
end;

function ExtractExePathFromCmd(const ACmd: string): string;
var
  S, Q: string;
  P, I, N: Int;
begin
  S := Trim(ACmd);
  if S = '' then Exit('');
  if S[0] = '"' then
  begin
    Q := Copy(S, 1, Length(S) - 1);
    P := Pos('"', Q);
    if P >= 0 then Exit(Copy(Q, 0, P));
    Exit(Q);
  end;
  N := Length(S);
  for I := 0 to N - 1 do
  begin
    if (I + 4 <= N) and
      ((S[I] = '.') and
        ((S[I + 1] = 'e') or (S[I + 1] = 'E')) and
        ((S[I + 2] = 'x') or (S[I + 2] = 'X')) and
        ((S[I + 3] = 'e') or (S[I + 3] = 'E'))) then
      Exit(Copy(S, 0, I + 4));
  end;
  P := Pos(' ', S);
  if P > 0 then Exit(Copy(S, 0, P));
  Result := S;
end;

constructor TTaskMgrForm.Create(AOwner: TComponent);
var
  I: Int32;
begin
  inherited Create(AOwner);
  Caption := L('Task Manager — Clean-Room Object Pascal (Win64)',
    'Task Manager — Pascal Thuần Khiết (Win64)');
  Width := 1040;
  Height := 660;
  Constraints.MinWidth := 820;
  Constraints.MinHeight := 540;
  Position := poScreenCenter;
  KeyPreview := True;
  OnKeyDown := @Self.HandleFormKeyDown;

  for I := 0 to 59 do
  begin
    FCpuHist[I] := 0;
    FKernHist[I] := 0;
    FMemHist[I] := 0;
    FIoHist[I] := 0;
    FNetRecvHist[I] := 0;
    FNetSendHist[I] := 0;
  end;
  FHistCount := 0;
  FSortCol := 4; { Default sort by Private Memory Descending }
  FSortAsc := False;
  FAlwaysOnTop := False;
  FPaused := False;
  FSysTotalPrev := 0;
  FTotalIoKBps := 0;
  FTickCount := 0;
  FCpuState.Initialized := False;
  FCpuState.NetInitialized := False;
  FCpuState.StaticReady := False;
  FCpuState.PrevTickMs := 0;
  FServicesLoaded := False;
  FStartupLoaded := False;
  FPinnedLoaded := False;
  FNetLoaded := False;
  FSysLoaded := False;

  BuildMenus();

  FStatus := TStatusBar.Create(Self);
  FStatus.Parent := Self;
  FStatus.SetPanels([165, 220, 240, -1]);

  BuildTabs();
  UpdateProcColumnHeaders();
  LayoutPerfTab();
  LayoutNetworkTab();
  LayoutServicesTab();
  LayoutStartupTab();
  LayoutSysTab();
  OnResize := @Self.HandleFormResize;

  FTimer := TTimer.Create(Self);
  FTimer.Interval := 1000;
  FTimer.OnTimer := @Self.HandleTimerTick;
  FTimer.Enabled := True;

  { Collect only primary telemetry & Processes at startup; Services & Startup are lazy-loaded }
  RefreshTelemetry();
  _MemTrimCaches();
end;

destructor TTaskMgrForm.Destroy;
begin
  if FTimer <> nil then FTimer.Enabled := False;
  SetLength(FAllProcs, 0);
  SetLength(FShownRows, 0);
  SetLength(FSuspendedPids, 0);
  SetLength(FPinnedCache, 0);
  SetLength(FSvcCache, 0);
  SetLength(FShownSvcNames, 0);
  SetLength(FStartupCache, 0);
  SetLength(FNetCache, 0);
  inherited Destroy();
end;

procedure TTaskMgrForm.BuildMenus;
var
  MFile, MOpts, MView, MHelp: TMenuItem;
begin
  FMenu := TMainMenu.Create(Self);

  MFile := FMenu.AddMenu(L('&File', '&Tệp'));
  FMnuFileRunNewTask := MFile.AddItem(L('&Run new task...', '&Chạy tác vụ mới...'), @Self.HandleRunNewTask);
  FMnuFileExportCsv := MFile.AddItem(L('&Export processes CSV...', '&Xuất danh sách tiến trình CSV...'), @Self.HandleExportClick);
  MFile.AddItem(L('&Trim memory caches', '&Xoá bộ nhớ đệm'), @Self.HandleTrimMemClick);
  MFile.AddSeparator();
  FMnuFileExit := MFile.AddItem(L('E&xit', 'T&hoát'), @Self.HandleExitClick);

  MOpts := FMenu.AddMenu(L('&Options', '&Tùy chọn'));
  FMnuTop := MOpts.AddItem(L('&Always on top', '&Luôn trên cùng'), @Self.HandleToggleOnTop);
  MOpts.AddSeparator();
  FMnuSpdFast := MOpts.AddItem(L('Update speed: &High (0.5s)', 'Tốc độ cập nhật: &Cao (0,5s)'), @Self.HandleSpeedFast);
  FMnuSpdNorm := MOpts.AddItem(L('Update speed: &Normal (1.0s)', 'Tốc độ cập nhật: &Bình thường (1,0s)'), @Self.HandleSpeedNorm);
  FMnuSpdNorm.Checked := True;
  FMnuSpdLow := MOpts.AddItem(L('Update speed: &Low (2.5s)', 'Tốc độ cập nhật: &Thấp (2,5s)'), @Self.HandleSpeedLow);
  FMnuSpdPause := MOpts.AddItem(L('&Paused', '&Tạm dừng'), @Self.HandleSpeedPause);

  FMLang := FMenu.AddMenu(L('&Language', '&Ngôn ngữ'));
  FMnuLangEn := FMLang.AddItem(L('&English', '&Tiếng Anh'), @Self.HandleLangEnClick);
  FMnuLangVi := FMLang.AddItem(L('Tiếng &Việt', 'Tiếng &Việt'), @Self.HandleLangViClick);
  if AppLang = liEnglish then FMnuLangEn.Checked := True
  else FMnuLangVi.Checked := True;

  MView := FMenu.AddMenu(L('&View', '&Xem'));
  FMnuViewRefresh := MView.AddItem(L('&Refresh now (F5)', '&Làm mới ngay (F5)'), @Self.HandleRefreshNow);

  MHelp := FMenu.AddMenu(L('&Help', '&Trợ giúp'));
  FMnuHelpAbout := MHelp.AddItem(L('&About Task Manager', '&Giới thiệu Task Manager'), @Self.HandleAboutClick);

  Self.Menu := FMenu;

  FProcMenu := TPopupMenu.Create(Self);
  FProcMenu.AddItem(L('&End Task (Del)', '&Kết thúc tác vụ (Del)'), @Self.HandleEndTaskClick);
  FProcMenu.AddItem(L('End Process &Tree', 'Kết thúc Quá trình &Cây'), @Self.HandleEndTreeClick);
  FProcMenu.AddSeparator();
  FMnuCtxSuspend := FProcMenu.AddItem(L('&Suspend / Resume', '&Tạm hoãn / Tiếp tục'), @Self.HandleSuspendToggleClick);
  FMnuCtxPin := FProcMenu.AddItem(L('&Pin to top (ghim)', '&Ghim lên trên cùng (ghim)'), @Self.HandlePinToggleClick);
  FMnuCtxKillLock := FProcMenu.AddItem(L('Tìm ứng dụng &khóa file', 'Tìm ứng dụng đang &khóa tệp'), @Self.HandleKillLockClick);
  FProcMenu.AddItem(L('&Open File Location', '&Mở vị trí tệp'), @Self.HandleOpenLocClick);
  FProcMenu.AddSeparator();
  FProcMenu.AddItem(L('&Refresh Now (F5)', '&Làm mới ngay (F5)'), @Self.HandleRefreshNow);
end;

procedure TTaskMgrForm.RefreshUI;
begin
  { Detach old menu from window handle before freeing }
  if Self.Menu <> nil then
    Self.Menu := nil;
  { Free old popup menu }
  if FProcMenu <> nil then
  begin
    FProcMenu.Free();
    FProcMenu := nil;
  end;
  { Free old tabs before building new ones }
  if FTabs <> nil then
  begin
    FTabs.Free();
    FTabs := nil;
  end;
  BuildMenus();
  BuildTabs();
  LayoutPerfTab();
  LayoutNetworkTab();
  LayoutServicesTab();
  LayoutStartupTab();
  LayoutSysTab();
  { Reset lazy-load flags so newly built tabs get populated on next show }
  FNetLoaded := False;
  FServicesLoaded := False;
  FStartupLoaded := False;
  FSysLoaded := False;
  { Attach new menu to window handle and refresh the bar }
  Self.Menu := FMenu;
  if HandleNeeded() <> nil then
    DrawMenuBar(HandleNeeded());
  { Populate the newly-built tabs with current telemetry & translated text }
  RefreshTelemetry();
  UpdateProcColumnHeaders();
end;

procedure TTaskMgrForm.BuildTabs;
var
  I: Int32;
  HIcon: Pointer;
begin
  FTabs := TPageControl.Create(Self);
  FTabs.Parent := Self;
  FTabs.Align := alClient;
  FTabs.OnChange := @Self.HandleTabChange;

  { === TAB 1: PROCESSES === }
  FTabProcs := FTabs.AddPage(L('Processes', 'Tiến Trình'));

  FTopBar := TPanel.Create(Self);
  FTopBar.Parent := FTabProcs;
  FTopBar.Align := alTop;
  FTopBar.Height := 42;

  FLblSearch := TLabel.Create(Self);
  FLblSearch.Parent := FTopBar;
  FLblSearch.SetBounds(10, 12, 42, 20);
  FLblSearch.Caption := L('Filter:', 'Lọc:');

  FEdtFilter := TEdit.Create(Self);
  FEdtFilter.Parent := FTopBar;
  FEdtFilter.SetBounds(52, 8, 150, 24);
  FEdtFilter.OnChange := @Self.HandleFilterChange;

  FCmbPri := TComboBox.Create(Self);
  FCmbPri.Parent := FTopBar;
  FCmbPri.Style := csDropDownList;
  FCmbPri.SetBounds(212, 8, 108, 24);
  FCmbPri.Items.Add('Normal');
  FCmbPri.Items.Add('Below Normal');
  FCmbPri.Items.Add('Above Normal');
  FCmbPri.Items.Add('High');
  FCmbPri.Items.Add('Idle');
  FCmbPri.ItemIndex := 0;

  { Create the process-icon ImageList first so buttons can reference it }
  FProcIcons := TImageList.Create(Self);
  for I := 101 to 104 do
  begin
    HIcon := LoadResIcon(UInt16(I));
    if HIcon <> nil then
      FProcIcons.AddIcon(HIcon)
    else
      FProcIcons.AddIcon(LoadIconW(nil, UInt64(IDI_APPLICATION)));
  end;

  { Icon mapping: index in FProcIcons -> process kind (0=user,1=system,2=service,3=unknown) }
  FBtnSetPri := TIconButton.Create(Self);
  FBtnSetPri.Parent := FTopBar;
  FBtnSetPri.SetBounds(326, 8, 66, 25);
  FBtnSetPri.Caption := L('Set Pri', 'Đặt Độ ưu tiên');
  FBtnSetPri.ImageList := FProcIcons;
  FBtnSetPri.ImageIndex := 0;
  FBtnSetPri.Hint := L('Set priority', 'Đặt độ ưu tiên');
  FBtnSetPri.ShowHint := True;
  FBtnSetPri.Cursor := crHandPoint;
  FBtnSetPri.OnClick := @Self.HandleSetPriClick;

  FBtnSuspend := TIconButton.Create(Self);
  FBtnSuspend.Parent := FTopBar;
  FBtnSuspend.SetBounds(398, 8, 76, 25);
  FBtnSuspend.Caption := L('Suspend', 'Tạm hoãn');
  FBtnSuspend.ImageList := FProcIcons;
  FBtnSuspend.ImageIndex := 1;
  FBtnSuspend.Hint := L('Suspend / Resume', 'Tạm hoãn / Tiếp tục');
  FBtnSuspend.ShowHint := True;
  FBtnSuspend.Cursor := crHandPoint;
  FBtnSuspend.OnClick := @Self.HandleSuspendToggleClick;

  FBtnPin := TIconButton.Create(Self);
  FBtnPin.Parent := FTopBar;
  FBtnPin.SetBounds(480, 8, 70, 25);
  FBtnPin.Caption := L('Pin', 'Ghim');
  FBtnPin.ImageList := FProcIcons;
  FBtnPin.ImageIndex := 2;
  FBtnPin.Hint := L('Pin / Unpin', 'Ghim / Bỏ ghim');
  FBtnPin.ShowHint := True;
  FBtnPin.Cursor := crHandPoint;
  FBtnPin.OnClick := @Self.HandlePinToggleClick;

  FBtnKillLock := TIconButton.Create(Self);
  FBtnKillLock.Parent := FTopBar;
  FBtnKillLock.SetBounds(556, 8, 82, 25);
  FBtnKillLock.Caption := L('Kill Lock', 'Tìm khóa');
  FBtnKillLock.ImageList := FProcIcons;
  FBtnKillLock.ImageIndex := 3;
  FBtnKillLock.Hint := L('Find file lock', 'Tìm ứng dụng khóa tệp');
  FBtnKillLock.ShowHint := True;
  FBtnKillLock.Cursor := crHandPoint;
  FBtnKillLock.OnClick := @Self.HandleKillLockClick;

  FBtnOpenLoc := TIconButton.Create(Self);
  FBtnOpenLoc.Parent := FTopBar;
  FBtnOpenLoc.SetBounds(642, 8, 76, 25);
  FBtnOpenLoc.Caption := L('Location', 'Vị trí');
  FBtnOpenLoc.ImageList := FProcIcons;
  FBtnOpenLoc.ImageIndex := 0;
  FBtnOpenLoc.Hint := L('Open file location', 'Mở vị trí tệp');
  FBtnOpenLoc.ShowHint := True;
  FBtnOpenLoc.Cursor := crHandPoint;
  FBtnOpenLoc.OnClick := @Self.HandleOpenLocClick;

  FBtnExport := TIconButton.Create(Self);
  FBtnExport.Parent := FTopBar;
  FBtnExport.SetBounds(724, 8, 52, 25);
  FBtnExport.Caption := L('CSV', 'CSV');
  FBtnExport.ImageList := FProcIcons;
  FBtnExport.ImageIndex := 1;
  FBtnExport.Hint := L('Export processes CSV', 'Xuất danh sách tiến trình CSV');
  FBtnExport.ShowHint := True;
  FBtnExport.Cursor := crHandPoint;
  FBtnExport.OnClick := @Self.HandleExportClick;

  FBtnRefresh := TIconButton.Create(Self);
  FBtnRefresh.Parent := FTopBar;
  FBtnRefresh.SetBounds(782, 8, 68, 25);
  FBtnRefresh.Caption := L('Refresh', 'Làm mới');
  FBtnRefresh.ImageList := FProcIcons;
  FBtnRefresh.ImageIndex := 2;
  FBtnRefresh.Hint := L('Refresh now (F5)', 'Làm mới ngay (F5)');
  FBtnRefresh.ShowHint := True;
  FBtnRefresh.Cursor := crHandPoint;
  FBtnRefresh.OnClick := @Self.HandleRefreshNow;

  FBtnEndTree := TIconButton.Create(Self);
  FBtnEndTree.Parent := FTopBar;
  FBtnEndTree.SetBounds(856, 8, 80, 25);
  FBtnEndTree.Caption := L('End Tree', 'Kết thúc Cây');
  FBtnEndTree.ImageList := FProcIcons;
  FBtnEndTree.ImageIndex := 3;
  FBtnEndTree.Hint := L('End process tree', 'Kết thúc cây tiến trình');
  FBtnEndTree.ShowHint := True;
  FBtnEndTree.Cursor := crHandPoint;
  FBtnEndTree.OnClick := @Self.HandleEndTreeClick;

  FBtnEndTask := TIconButton.Create(Self);
  FBtnEndTask.Parent := FTopBar;
  FBtnEndTask.SetBounds(942, 8, 84, 25);
  FBtnEndTask.Caption := L('End Task', 'Kết thúc Tác vụ');
  FBtnEndTask.ImageList := FProcIcons;
  FBtnEndTask.ImageIndex := 0;
  FBtnEndTask.Hint := L('End selected task', 'Kết thúc tác vụ đã chọn');
  FBtnEndTask.ShowHint := True;
  FBtnEndTask.Cursor := crHandPoint;
  FBtnEndTask.OnClick := @Self.HandleEndTaskClick;

  FLvProcs := TListView.Create(Self);
  FLvProcs.Parent := FTabProcs;
  FLvProcs.Align := alClient;
  Self.PopupMenu := FProcMenu;
  FLvProcs.OnColumnClick := @Self.HandleProcColClick;
  FLvProcs.OnSelectItem := @Self.HandleProcSelect;
  FLvProcs.AddColumn(0, L('Process Name', 'Tên Tiến Trình'), 175);
  FLvProcs.AddColumn(1, L('PID', 'Mã PID'), 62);
  FLvProcs.AddColumn(2, L('Status', 'Trạng Thái'), 78);
  FLvProcs.AddColumn(3, L('CPU %', 'CPU %'), 66);
  FLvProcs.AddColumn(4, L('Memory (Private)', 'Bộ nhớ (Riêng)'), 112);
  FLvProcs.AddColumn(5, L('Disk I/O', 'Ổ Cứng I/O'), 84);
  FLvProcs.AddColumn(6, L('Threads', 'Luồng'), 64);
  FLvProcs.AddColumn(7, L('Handles', 'Đề mục'), 66);
  FLvProcs.AddColumn(8, L('Arch', 'Kiến trúc'), 52);
  FLvProcs.AddColumn(9, L('Priority', 'Độ ưu tiên'), 86);
  FLvProcs.AddColumn(10, L('Session', 'Phiên'), 58);
  FLvProcs.AddColumn(11, L('Image Path', 'Đường dẫn Ảnh'), 240);
  FLvProcs.SmallImages := FProcIcons;

  { === TAB 2: PERFORMANCE === }
  FTabPerf := FTabs.AddPage(L('Performance', 'Hiệu Suất'));

  FLblCpuHead := TLabel.Create(Self);
  FLblCpuHead.Parent := FTabPerf;
  FLblCpuHead.Font.Bold := True;
  FLblCpuHead.Caption := L('CPU Utilization (60s)', 'Mức Sử Dụng CPU (60s)');

  FPbCpu := TPaintBox.Create(Self);
  FPbCpu.Parent := FTabPerf;
  FPbCpu.Cursor := crCross;
  FPbCpu.OnPaint := @Self.HandlePaintCpu;

  FLblMemHead := TLabel.Create(Self);
  FLblMemHead.Parent := FTabPerf;
  FLblMemHead.Font.Bold := True;
  FLblMemHead.Caption := L('Physical Memory (60s)', 'Bộ nhớ Vật Lý (60s)');

  FPbMem := TPaintBox.Create(Self);
  FPbMem.Parent := FTabPerf;
  FPbMem.Cursor := crCross;
  FPbMem.OnPaint := @Self.HandlePaintMem;

  FLblIoHead := TLabel.Create(Self);
  FLblIoHead.Parent := FTabPerf;
  FLblIoHead.Font.Bold := True;
  FLblIoHead.Caption := L('Disk I/O Activity (60s)', 'Hoạt động Ổ Cứng I/O (60s)');

  FPbIo := TPaintBox.Create(Self);
  FPbIo.Parent := FTabPerf;
  FPbIo.Cursor := crCross;
  FPbIo.OnPaint := @Self.HandlePaintIo;

  FLblNetHead := TLabel.Create(Self);
  FLblNetHead.Parent := FTabPerf;
  FLblNetHead.Font.Bold := True;
  FLblNetHead.Caption := L('Network Throughput (60s)', 'Lưu lượng Mạng (60s)');

  FPbNet := TPaintBox.Create(Self);
  FPbNet.Parent := FTabPerf;
  FPbNet.Cursor := crCross;
  FPbNet.OnPaint := @Self.HandlePaintNet;

  FLblPerfStats := TLabel.Create(Self);
  FLblPerfStats.Parent := FTabPerf;
  FLblPerfStats.Caption := L('Collecting system performance telemetry...', 'Đang thu thập thông số hiệu suất hệ thống...');

  { === TAB 3: NETWORK CONNECTIONS (Lazy-loaded) === }
  FTabNet := FTabs.AddPage(L('Network', 'Mạng'));

  FNetBar := TPanel.Create(Self);
  FNetBar.Parent := FTabNet;
  FNetBar.Align := alTop;
  FNetBar.Height := 42;

  FLblNetFilter := TLabel.Create(Self);
  FLblNetFilter.Parent := FNetBar;
  FLblNetFilter.SetBounds(10, 12, 42, 20);
  FLblNetFilter.Caption := L('Filter:', 'Lọc:');

  FEdtNetFilter := TEdit.Create(Self);
  FEdtNetFilter.Parent := FNetBar;
  FEdtNetFilter.SetBounds(54, 8, 220, 24);
  FEdtNetFilter.OnChange := @Self.HandleFilterChange;

  FBtnRefreshNet := TButton.Create(Self);
  FBtnRefreshNet.Parent := FNetBar;
  FBtnRefreshNet.SetBounds(280, 8, 80, 25);
  FBtnRefreshNet.Caption := L('Refresh', 'Làm mới');
  FBtnRefreshNet.Cursor := crHandPoint;
  FBtnRefreshNet.OnClick := @Self.HandleRefreshNow;

  FBtnExportNet := TButton.Create(Self);
  FBtnExportNet.Parent := FNetBar;
  FBtnExportNet.SetBounds(366, 8, 70, 25);
  FBtnExportNet.Caption := L('Export CSV', 'Xuất CSV');
  FBtnExportNet.Cursor := crHandPoint;
  FBtnExportNet.OnClick := @Self.HandleExportNetClick;

  FLvNetConns := TListView.Create(Self);
  FLvNetConns.Parent := FTabNet;
  FLvNetConns.Align := alClient;
  FLvNetConns.AddColumn(0, L('Local Address', 'Địa chỉ Cục bộ'), 150);
  FLvNetConns.AddColumn(1, L('Local Port', 'Cổng Cục bộ'), 70);
  FLvNetConns.AddColumn(2, L('Remote Address', 'Địa chỉ Từ xa'), 150);
  FLvNetConns.AddColumn(3, L('Remote Port', 'Cổng Từ xa'), 70);
  FLvNetConns.AddColumn(4, L('State', 'Trạng Thái'), 90);
  FLvNetConns.AddColumn(5, L('Owning PID', 'PID Chủ sở hữu'), 80);
  FLvNetConns.AddColumn(6, L('Process', 'Tiến Trình'), 200);

  { === TAB 4: SERVICES (Lazy-loaded) === }
  FTabServices := FTabs.AddPage(L('Services', 'Dịch Vụ'));

  FSvcBar := TPanel.Create(Self);
  FSvcBar.Parent := FTabServices;
  FSvcBar.Align := alTop;
  FSvcBar.Height := 42;

  FLblSvcSearch := TLabel.Create(Self);
  FLblSvcSearch.Parent := FSvcBar;
  FLblSvcSearch.SetBounds(10, 12, 42, 20);
  FLblSvcSearch.Caption := L('Filter:', 'Lọc:');

  FEdtSvcFilter := TEdit.Create(Self);
  FEdtSvcFilter.Parent := FSvcBar;
  FEdtSvcFilter.SetBounds(54, 8, 175, 24);
  FEdtSvcFilter.OnChange := @Self.HandleSvcFilterChange;

  FChkRunningOnly := TCheckBox.Create(Self);
  FChkRunningOnly.Parent := FSvcBar;
  FChkRunningOnly.SetBounds(240, 10, 130, 22);
  FChkRunningOnly.Caption := L('Running Only', 'Chỉ Đang Chạy');
  FChkRunningOnly.Checked := True;
  FChkRunningOnly.OnClick := @Self.HandleSvcReloadClick;

  FBtnSvcStart := TButton.Create(Self);
  FBtnSvcStart.Parent := FSvcBar;
  FBtnSvcStart.SetBounds(380, 8, 68, 25);
  FBtnSvcStart.Caption := L('Start', 'Khởi động');
  FBtnSvcStart.Cursor := crHandPoint;
  FBtnSvcStart.OnClick := @Self.HandleSvcStartClick;

  FBtnSvcStop := TButton.Create(Self);
  FBtnSvcStop.Parent := FSvcBar;
  FBtnSvcStop.SetBounds(454, 8, 68, 25);
  FBtnSvcStop.Caption := L('Stop', 'Dừng');
  FBtnSvcStop.Cursor := crHandPoint;
  FBtnSvcStop.OnClick := @Self.HandleSvcStopClick;

  FBtnSvcRestart := TButton.Create(Self);
  FBtnSvcRestart.Parent := FSvcBar;
  FBtnSvcRestart.SetBounds(528, 8, 74, 25);
  FBtnSvcRestart.Caption := L('Restart', 'Khởi động lại');
  FBtnSvcRestart.Cursor := crHandPoint;
  FBtnSvcRestart.OnClick := @Self.HandleSvcRestartClick;

  FBtnRefreshSvc := TButton.Create(Self);
  FBtnRefreshSvc.Parent := FSvcBar;
  FBtnRefreshSvc.SetBounds(608, 8, 90, 25);
  FBtnRefreshSvc.Caption := L('Reload SCM', 'Tải lại SCM');
  FBtnRefreshSvc.Cursor := crHandPoint;
  FBtnRefreshSvc.OnClick := @Self.HandleSvcReloadClick;

  FLvServices := TListView.Create(Self);
  FLvServices.Parent := FTabServices;
  FLvServices.Align := alClient;
  FLvServices.AddColumn(0, L('Service Name', 'Tên Dịch Vụ'), 200);
  FLvServices.AddColumn(1, L('Display Name', 'Tên Hiển Thị'), 390);
  FLvServices.AddColumn(2, L('Status', 'Trạng Thái'), 95);
  FLvServices.AddColumn(3, L('PID', 'Mã PID'), 80);

  { === TAB 5: STARTUP (Lazy-loaded) === }
  FTabStartup := FTabs.AddPage(L('Startup', 'Khởi động Tự Động'));

  FStartupBar := TPanel.Create(Self);
  FStartupBar.Parent := FTabStartup;
  FStartupBar.SetBounds(12, 8, 560, 34);

  FLblStartupHead := TLabel.Create(Self);
  FLblStartupHead.Parent := FStartupBar;
  FLblStartupHead.SetBounds(4, 8, 300, 20);
  FLblStartupHead.Font.Bold := True;
  FLblStartupHead.Caption := L('Windows Startup Entries (HKCU / HKLM Run)',
    'Các mục Khởi động Windows (HKCU / HKLM Run)');

  FBtnStartupLoc := TButton.Create(Self);
  FBtnStartupLoc.Parent := FStartupBar;
  FBtnStartupLoc.SetBounds(340, 4, 110, 25);
  FBtnStartupLoc.Caption := L('Open Location', 'Mở Vị trí');
  FBtnStartupLoc.Cursor := crHandPoint;
  FBtnStartupLoc.OnClick := @Self.HandleStartupLocClick;

  FBtnStartupReload := TButton.Create(Self);
  FBtnStartupReload.Parent := FStartupBar;
  FBtnStartupReload.SetBounds(456, 4, 84, 25);
  FBtnStartupReload.Caption := L('Reload', 'Tải lại');
  FBtnStartupReload.Cursor := crHandPoint;
  FBtnStartupReload.OnClick := @Self.HandleStartupReloadClick;

  FLvStartup := TListView.Create(Self);
  FLvStartup.Parent := FTabStartup;
  FLvStartup.AddColumn(0, L('Entry Name', 'Tên mục'), 170);
  FLvStartup.AddColumn(1, L('Registry Hive', 'Hive Registry'), 110);
  FLvStartup.AddColumn(2, L('Command Line', 'Dòng lệnh'), 340);

  { === TAB 6: SYSTEM (Lazy-loaded) === }
  FTabSys := FTabs.AddPage(L('System', 'Hệ thống'));

  FSysBar := TPanel.Create(Self);
  FSysBar.Parent := FTabSys;
  FSysBar.SetBounds(12, 8, 560, 34);

  FLblSysHead := TLabel.Create(Self);
  FLblSysHead.Parent := FSysBar;
  FLblSysHead.SetBounds(4, 8, 300, 20);
  FLblSysHead.Font.Bold := True;
  FLblSysHead.Caption := L('System Metrics (Live)', 'Chỉ số Hệ thống (Sống)');

  FBtnSysRefresh := TButton.Create(Self);
  FBtnSysRefresh.Parent := FSysBar;
  FBtnSysRefresh.SetBounds(340, 4, 84, 25);
  FBtnSysRefresh.Caption := L('Refresh', 'Làm mới');
  FBtnSysRefresh.Cursor := crHandPoint;
  FBtnSysRefresh.OnClick := @Self.HandleSysRefreshClick;

  FVleSys := TValueListEditor.Create(Self);
  FVleSys.Parent := FTabSys;
  FVleSys.KeyTitle := L('System Metric', 'Chỉ số Hệ thống');
  FVleSys.ValueTitle := L('Live Value', 'Giá trị Sống');
end;

procedure TTaskMgrForm.LayoutPerfTab;
var
  CW, CH, ColW, ChartH, Y1, Y2, StatsY, StatsH: Int32;
begin
  if (FTabPerf = nil) or (FPbCpu = nil) then Exit;
  CW := FTabPerf.ClientWidth;
  CH := FTabPerf.ClientHeight;
  if CW < 400 then CW := 980;
  if CH < 300 then CH := 520;

  ColW := (CW - 48) div 2;
  if ColW < 180 then ColW := 180;
  StatsH := 86;
  ChartH := (CH - StatsH - 74) div 2;
  if ChartH < 100 then ChartH := 100;

  Y1 := 10;
  FLblCpuHead.SetBounds(16, Y1, ColW, 20);
  FPbCpu.SetBounds(16, Y1 + 22, ColW, ChartH);
  FLblMemHead.SetBounds(32 + ColW, Y1, ColW, 20);
  FPbMem.SetBounds(32 + ColW, Y1 + 22, ColW, ChartH);

  Y2 := Y1 + 28 + ChartH;
  FLblIoHead.SetBounds(16, Y2, ColW, 20);
  FPbIo.SetBounds(16, Y2 + 22, ColW, ChartH);
  FLblNetHead.SetBounds(32 + ColW, Y2, ColW, 20);
  FPbNet.SetBounds(32 + ColW, Y2 + 22, ColW, ChartH);

  StatsY := Y2 + 28 + ChartH;
  FLblPerfStats.SetBounds(16, StatsY, CW - 32, StatsH);
end;

procedure TTaskMgrForm.LayoutServicesTab;
begin
  { FSvcBar (alTop) + FLvServices (alClient) auto-align }
end;

procedure TTaskMgrForm.LayoutNetworkTab;
begin
  { FNetBar (alTop) + FLvNetConns (alClient) auto-align }
end;

procedure TTaskMgrForm.LayoutStartupTab;
var
  CW, CH, LeftW: Int32;
begin
  if (FTabStartup = nil) or (FLvStartup = nil) then Exit;
  CW := FTabStartup.ClientWidth;
  CH := FTabStartup.ClientHeight;
  if CW < 400 then CW := 980;
  if CH < 300 then CH := 520;
  LeftW := CW - 36;
  if LeftW < 260 then LeftW := 260;
  FStartupBar.SetBounds(12, 8, LeftW, 34);
  FBtnStartupReload.SetBounds(LeftW - 86, 4, 84, 25);
  FBtnStartupLoc.SetBounds(LeftW - 202, 4, 110, 25);
  FLvStartup.SetBounds(12, 46, LeftW, CH - 58);
end;

procedure TTaskMgrForm.LayoutSysTab;
var
  CW, CH: Int32;
begin
  if (FTabSys = nil) or (FVleSys = nil) then Exit;
  CW := FTabSys.ClientWidth;
  CH := FTabSys.ClientHeight;
  if CW < 400 then CW := 980;
  if CH < 300 then CH := 520;
  FSysBar.SetBounds(12, 8, CW - 36, 34);
  FBtnSysRefresh.SetBounds(CW - 126, 4, 84, 25);
  FVleSys.SetBounds(12, 46, CW - 24, CH - 58);
end;

procedure TTaskMgrForm.RefreshSysVle;
var
  SelfWsKB, SelfPrivKB: UInt64;
begin
  GetSelfMemoryKB(SelfWsKB, SelfPrivKB);
  FVleSys.SetValue('Computer', FSnap.ComputerName);
  FVleSys.SetValue('CPU Model', FSnap.CpuBrand);
  FVleSys.SetValue('CPU Cores / Freq', IntToStrTiny(Int64(FSnap.CpuCores)) + ' logical @ ' + IntToStrTiny(Int64(FSnap.CpuFreqMHz)) + ' MHz');
  FVleSys.SetValue('CPU Usage (Total)', IntToStrTiny(FSnap.CpuPercent) + '% (U:' + IntToStrTiny(FSnap.CpuUserPercent) + '% / K:' + IntToStrTiny(FSnap.CpuKernelPercent) + '%)');
  FVleSys.SetValue('Physical RAM', IntToStrTiny(Int64(FSnap.UsedPhysMB)) + ' / ' + IntToStrTiny(Int64(FSnap.TotalPhysMB)) + ' MB (' + IntToStrTiny(FSnap.MemLoadPercent) + '%)');
  FVleSys.SetValue('Commit Charge', IntToStrTiny(Int64(FSnap.CommitUsedMB)) + ' / ' + IntToStrTiny(Int64(FSnap.CommitLimitMB)) + ' MB');
  FVleSys.SetValue('System Cache', IntToStrTiny(Int64(FSnap.SystemCacheMB)) + ' MB');
  FVleSys.SetValue('Kernel Paged/NonPaged', IntToStrTiny(Int64(FSnap.KernelPagedMB)) + ' / ' + IntToStrTiny(Int64(FSnap.KernelNonPagedMB)) + ' MB');
  FVleSys.SetValue('Disk I/O / Net', FmtRateKBps(FSnap.IoTotalKBps) + ' | R:' + FmtRateKBps(FSnap.NetRecvKBps) + ' S:' + FmtRateKBps(FSnap.NetSendKBps));
  FVleSys.SetValue('Processes / Threads', IntToStrTiny(Int64(FSnap.ProcessCount)) + ' / ' + IntToStrTiny(Int64(FSnap.ThreadCount)));
  FVleSys.SetValue('Handles', IntToStrTiny(Int64(FSnap.HandleCount)));
  FVleSys.SetValue('Self Private / WS', FmtMemKB(SelfPrivKB) + ' / ' + FmtMemKB(SelfWsKB));
  FVleSys.SetValue('Uptime', FormatUptime(FSnap.UptimeSec));
end;

procedure TTaskMgrForm.UpdateProcColumnHeaders;
var
  I: Int32;
  Title: string;
begin
  for I := 0 to PROC_COLS - 1 do
  begin
    Title := BaseColTitle(I);
    if I = FSortCol then
    begin
      if FSortAsc then Title := Title + ' ▲'
      else Title := Title + ' ▼';
    end;
    FLvProcs.SetColumnCaption(I, Title);
  end;
end;

procedure TTaskMgrForm.PushHistory(ACpu, AKern, AMem, AIo, ANetR, ANetS: Int32);
var
  I: Int32;
begin
  if FHistCount < 60 then
  begin
    FCpuHist[FHistCount] := ACpu;
    FKernHist[FHistCount] := AKern;
    FMemHist[FHistCount] := AMem;
    FIoHist[FHistCount] := AIo;
    FNetRecvHist[FHistCount] := ANetR;
    FNetSendHist[FHistCount] := ANetS;
    Inc(FHistCount);
  end
  else
  begin
    for I := 0 to 58 do
    begin
      FCpuHist[I] := FCpuHist[I + 1];
      FKernHist[I] := FKernHist[I + 1];
      FMemHist[I] := FMemHist[I + 1];
      FIoHist[I] := FIoHist[I + 1];
      FNetRecvHist[I] := FNetRecvHist[I + 1];
      FNetSendHist[I] := FNetSendHist[I + 1];
    end;
    FCpuHist[59] := ACpu;
    FKernHist[59] := AKern;
    FMemHist[59] := AMem;
    FIoHist[59] := AIo;
    FNetRecvHist[59] := ANetR;
    FNetSendHist[59] := ANetS;
  end;
end;

procedure TTaskMgrForm.RenderChart(ACanvas: TCanvas; W, H: Int32;
  const APrimary, ASecondary: array of Int32; ACount, AMaxScale: Int32;
  ALine1, AFill1, ALine2, ABorderCol: TColor; const ATitle, ASubtitle: string);
var
  PadL, PadT, PadR, PadB, GW, GH, I, X1, Y1, X2, Y2, V, V2, Slot, BaseIdx: Int32;
  HaveSec: Boolean;
begin
  if (W < 60) or (H < 50) then Exit;
  if AMaxScale < 1 then AMaxScale := 100;
  HaveSec := (ALine2 <> 0);

  ACanvas.Brush.Color := RGB(15, 23, 42);
  ACanvas.FillRect(0, 0, W, H);

  PadL := 10; PadT := 26; PadR := W - 10; PadB := H - 10;
  GW := PadR - PadL;
  GH := PadB - PadT;
  if (GW < 20) or (GH < 20) then Exit;

  { Background gridlines }
  ACanvas.Pen.Width := 1;
  ACanvas.Pen.Color := RGB(30, 41, 59);
  for I := 1 to 3 do
  begin
    Y1 := PadT + (GH * I) div 4;
    ACanvas.MoveTo(PadL, Y1);
    ACanvas.LineTo(PadR, Y1);
  end;
  for I := 1 to 5 do
  begin
    X1 := PadL + (GW * I) div 6;
    ACanvas.MoveTo(X1, PadT);
    ACanvas.LineTo(X1, PadB);
  end;

  { Plot area border }
  ACanvas.Brush.Color := RGB(15, 23, 42);
  ACanvas.Pen.Color := ABorderCol;
  ACanvas.Rectangle(PadL, PadT, PadR, PadB);

  if ACount >= 1 then
  begin
    { Area fill columns aligned to right edge (newest sample on right) }
    for I := 0 to 59 do
    begin
      Slot := 59 - I;
      if I < ACount then V := APrimary[ACount - 1 - I]
      else V := 0;
      if V < 0 then V := 0;
      if V > AMaxScale then V := AMaxScale;
      X1 := PadL + 1 + (Slot * (GW - 2)) div 59;
      Y1 := PadB - 1 - (V * (GH - 3)) div AMaxScale;
      if V > 0 then
      begin
        ACanvas.Pen.Color := AFill1;
        ACanvas.Pen.Width := 3;
        ACanvas.MoveTo(X1, PadB - 2);
        ACanvas.LineTo(X1, Y1 + 1);
      end;
    end;

    BaseIdx := 60 - ACount;
    { Primary waveform }
    if ACount >= 2 then
    begin
      ACanvas.Pen.Color := ALine1;
      ACanvas.Pen.Width := 2;
      for I := 0 to ACount - 2 do
      begin
        V := APrimary[I];
        if V < 0 then V := 0; if V > AMaxScale then V := AMaxScale;
        V2 := APrimary[I + 1];
        if V2 < 0 then V2 := 0; if V2 > AMaxScale then V2 := AMaxScale;
        X1 := PadL + 1 + ((BaseIdx + I) * (GW - 2)) div 59;
        Y1 := PadB - 1 - (V * (GH - 3)) div AMaxScale;
        X2 := PadL + 1 + ((BaseIdx + I + 1) * (GW - 2)) div 59;
        Y2 := PadB - 1 - (V2 * (GH - 3)) div AMaxScale;
        ACanvas.MoveTo(X1, Y1);
        ACanvas.LineTo(X2, Y2);
      end;

      { Optional secondary overlay (e.g. Kernel CPU or Network Send) }
      if HaveSec then
      begin
        ACanvas.Pen.Color := ALine2;
        ACanvas.Pen.Width := 2;
        for I := 0 to ACount - 2 do
        begin
          V := ASecondary[I];
          if V < 0 then V := 0; if V > AMaxScale then V := AMaxScale;
          V2 := ASecondary[I + 1];
          if V2 < 0 then V2 := 0; if V2 > AMaxScale then V2 := AMaxScale;
          X1 := PadL + 1 + ((BaseIdx + I) * (GW - 2)) div 59;
          Y1 := PadB - 1 - (V * (GH - 3)) div AMaxScale;
          X2 := PadL + 1 + ((BaseIdx + I + 1) * (GW - 2)) div 59;
          Y2 := PadB - 1 - (V2 * (GH - 3)) div AMaxScale;
          ACanvas.MoveTo(X1, Y1);
          ACanvas.LineTo(X2, Y2);
        end;
      end;
    end
    else
    begin
      { Single initial sample: draw a horizontal marker across rightmost slot }
      V := APrimary[0];
      if V < 0 then V := 0; if V > AMaxScale then V := AMaxScale;
      Y1 := PadB - 1 - (V * (GH - 3)) div AMaxScale;
      ACanvas.Pen.Color := ALine1;
      ACanvas.Pen.Width := 2;
      ACanvas.MoveTo(PadR - 12, Y1);
      ACanvas.LineTo(PadR - 2, Y1);
    end;
  end;

  ACanvas.Font.Name := 'Segoe UI';
  ACanvas.Font.Size := 9;
  ACanvas.Font.Bold := True;
  ACanvas.Font.Color := RGB(241, 245, 249);
  ACanvas.TextOut(PadL, 5, ATitle);

  if ASubtitle <> '' then
  begin
    ACanvas.Font.Bold := False;
    ACanvas.Font.Size := 8;
    ACanvas.Font.Color := RGB(148, 163, 184);
    ACanvas.TextRect(PadL + 160, 6, PadR, 24, ASubtitle, DT_RIGHT or DT_SINGLELINE);
  end;
end;

procedure TTaskMgrForm.RefreshTelemetry;
var
  NewSysSum, SysDelta, IoKBps: UInt64;
  NewProcs: TProcList;
  SelfWsKB, SelfPrivKB: UInt64;
  ActiveTab: Int32;
begin
  CollectSystemSnapshot(FCpuState, FSnap);
  NewSysSum := FCpuState.PrevKernel + FCpuState.PrevUser;
  if (FSysTotalPrev > 0) and (NewSysSum >= FSysTotalPrev) then
    SysDelta := NewSysSum - FSysTotalPrev
  else
    SysDelta := 0;
  FSysTotalPrev := NewSysSum;

  CollectProcessList(FAllProcs, FSuspendedPids, SysDelta, FCpuState.LastDeltaMs,
    NewProcs, IoKBps);
  FAllProcs := NewProcs;
  FTotalIoKBps := IoKBps;
  FSnap.IoTotalKBps := IoKBps;
  SortProcesses(FAllProcs, FSortCol, FSortAsc);

  PushHistory(FSnap.CpuPercent, FSnap.CpuKernelPercent, FSnap.MemLoadPercent,
    Int32(IoKBps), Int32(FSnap.NetRecvKBps), Int32(FSnap.NetSendKBps));

  ActiveTab := FTabs.ActivePageIndex;
  if ActiveTab = 0 then
    RefreshProcessListView()
  else if ActiveTab = 2 then
    RefreshNetworkListView(False)
  else if ActiveTab = 1 then
  begin
    FLblCpuHead.Caption := L('CPU: ', 'CPU: ') + IntToStrTiny(FSnap.CpuPercent) + '% (' +
    L('User', 'Người dùng') + ' ' + IntToStrTiny(FSnap.CpuUserPercent) + '% / ' +
    L('Kernel', 'Kernel') + ' ' + IntToStrTiny(FSnap.CpuKernelPercent) + '%)';
    FLblMemHead.Caption := L('Memory: ', 'Bộ nhớ: ') + IntToStrTiny(Int64(FSnap.UsedPhysMB)) + ' / ' +
      IntToStrTiny(Int64(FSnap.TotalPhysMB)) + ' MB (' +
      IntToStrTiny(FSnap.MemLoadPercent) + '%)';
    FLblIoHead.Caption := L('Disk I/O: ', 'Ổ Cứng I/O: ') + FmtRateKBps(FSnap.IoTotalKBps);
    FLblNetHead.Caption := L('Network: ', 'Mạng: ') + L('Down ', 'Tải ') +
      FmtRateKBps(FSnap.NetRecvKBps) + ' | ' + L('Up ', 'Tải ') +
      FmtRateKBps(FSnap.NetSendKBps);

    GetSelfMemoryKB(SelfWsKB, SelfPrivKB);
    FLblPerfStats.Caption :=
      L('Host: ', 'Máy chủ: ') + FSnap.ComputerName + '   |   ' + L('CPU: ', 'CPU: ') + FSnap.CpuBrand +
      ' (' + IntToStrTiny(Int64(FSnap.CpuCores)) + ' ' + L('logical', 'logic') + ' @ ' +
      IntToStrTiny(Int64(FSnap.CpuFreqMHz)) + ' MHz)' + #10 +
      L('Commit: ', 'Cam kết: ') + IntToStrTiny(Int64(FSnap.CommitUsedMB)) + ' / ' +
      IntToStrTiny(Int64(FSnap.CommitLimitMB)) + ' MB   |   ' + L('System Cache: ', 'Bộ nhớ đệm Hệ thống: ') +
      IntToStrTiny(Int64(FSnap.SystemCacheMB)) + ' MB   |   ' + L('Kernel Pool: ', 'Bộ nhớ Kernel: ') +
      IntToStrTiny(Int64(FSnap.KernelPagedMB)) + ' MB ' + L('Paged / ', 'Đã trang / ') +
      IntToStrTiny(Int64(FSnap.KernelNonPagedMB)) + ' MB ' + L('NonPaged', 'KhôngTrang') + #10 +
      L('Processes: ', 'Tiến trình: ') + IntToStrTiny(Int64(FSnap.ProcessCount)) +
      '   |   ' + L('Threads: ', 'Luồng: ') + IntToStrTiny(Int64(FSnap.ThreadCount)) +
      '   |   ' + L('Handles: ', 'Đề mục: ') + IntToStrTiny(Int64(FSnap.HandleCount)) +
      '   |   ' + L('Self Private RAM: ', 'Bộ nhớ Riêng bản thân: ') + FmtMemKB(SelfPrivKB) +
      ' (' + L('WS', 'ĐV') + ': ' + FmtMemKB(SelfWsKB) + ')';

    FPbCpu.Invalidate();
    FPbMem.Invalidate();
    FPbIo.Invalidate();
    FPbNet.Invalidate();
  end
  else if ActiveTab = 5 then
    RefreshSysVle();

  FStatus.SetPanelText(0, 'Processes: ' + IntToStrTiny(Int64(Length(FAllProcs))));
  FStatus.SetPanelText(1, 'CPU: ' + IntToStrTiny(FSnap.CpuPercent) + '% (K:' +
    IntToStrTiny(FSnap.CpuKernelPercent) + '% U:' + IntToStrTiny(FSnap.CpuUserPercent) + '%)');
  FStatus.SetPanelText(2, 'RAM: ' + IntToStrTiny(FSnap.MemLoadPercent) + '% (' +
    IntToStrTiny(Int64(FSnap.UsedPhysMB)) + '/' + IntToStrTiny(Int64(FSnap.TotalPhysMB)) + ' MB)');
  FStatus.SetPanelText(3, 'I/O: ' + FmtRateKBps(FSnap.IoTotalKBps) + ' | Net: ' +
    FmtRateKBps(FSnap.NetRecvKBps + FSnap.NetSendKBps) + ' | Up ' + FormatUptime(FSnap.UptimeSec));

  Inc(FTickCount);
  if (FTickCount mod 15) = 0 then
    _MemTrimCaches();
end;

procedure TTaskMgrForm.RefreshProcessListView;
var
  FilterTxt, DummyName, DummyPath: string;
  DummySusp: Boolean;
  PrevSelPid: UInt32;
  I, J, K, OldRowCnt, NewCnt, ExistingCnt, NewSelIdx, IconIdx: Int32;
  Match: Boolean;
  RowData: TShownProcRow;
  NextRows: array of TShownProcRow;
begin
  FilterTxt := Trim(FEdtFilter.Text);
  PrevSelPid := GetSelectedPid(DummyName, DummyPath, DummySusp);
  NewSelIdx := -1;

  SetLength(NextRows, Length(FAllProcs));
  NewCnt := 0;

  for I := 0 to Length(FAllProcs) - 1 do
  begin
    if FilterTxt = '' then
      Match := True
    else
      Match := StrContainsCaseInsensitive(FAllProcs[I].Name, FilterTxt) or
        StrContainsCaseInsensitive(IntToStrTiny(Int64(FAllProcs[I].Pid)), FilterTxt) or
        StrContainsCaseInsensitive(FAllProcs[I].ExePath, FilterTxt);
    if not Match then Continue;

    RowData.Pid := FAllProcs[I].Pid;
    RowData.Suspended := FAllProcs[I].Suspended;
    RowData.Pinned := IsPidPinned(FAllProcs[I].Pid);
    RowData.Kind := ProcKindByName(FAllProcs[I].Name);
    RowData.ExePath := FAllProcs[I].ExePath;
    RowData.Cols[0] := FAllProcs[I].Name;
    RowData.Cols[1] := IntToStrTiny(Int64(FAllProcs[I].Pid));
    if RowData.Pinned then RowData.Cols[2] := L('★ Pinned', '★ Đã ghim')
    else if FAllProcs[I].Suspended then RowData.Cols[2] := L('Suspended', 'Tạm hoãn')
    else RowData.Cols[2] := L('Running', 'Đang chạy');
    RowData.Cols[3] := FmtCpuX10(FAllProcs[I].CpuPercentX10);
    RowData.Cols[4] := FmtMemKB(FAllProcs[I].PrivateKB);
    if FAllProcs[I].IoRateKBps > 0 then RowData.Cols[5] := FmtRateKBps(FAllProcs[I].IoRateKBps)
    else RowData.Cols[5] := '0 KB/s';
    RowData.Cols[6] := IntToStrTiny(Int64(FAllProcs[I].Threads));
    RowData.Cols[7] := IntToStrTiny(Int64(FAllProcs[I].Handles));
    if FAllProcs[I].IsWow64 then RowData.Cols[8] := '32-bit'
    else RowData.Cols[8] := '64-bit';
    RowData.Cols[9] := PriorityClassToStr(FAllProcs[I].PriorityClass);
    RowData.Cols[10] := IntToStrTiny(Int64(FAllProcs[I].SessionId));
    RowData.Cols[11] := FAllProcs[I].ExePath;

    if (PrevSelPid > 0) and (RowData.Pid = PrevSelPid) then
      NewSelIdx := NewCnt;

    NextRows[NewCnt] := RowData;
    Inc(NewCnt);
  end;
  SetLength(NextRows, NewCnt);

  FLvProcs.BeginUpdate();
  try
    ExistingCnt := FLvProcs.ItemCount;
    OldRowCnt := Length(FShownRows);

    for I := 0 to NewCnt - 1 do
    begin
      if I < ExistingCnt then
      begin
        { Update only cells that changed compared to our cached row }
        for K := 0 to PROC_COLS - 1 do
        begin
          if (I >= OldRowCnt) or (FShownRows[I].Cols[K] <> NextRows[I].Cols[K]) then
            FLvProcs.SetSubItem(I, K, NextRows[I].Cols[K]);
        end;
      end
      else
      begin
        IconIdx := Ord(NextRows[I].Kind);
        J := FLvProcs.AddRowImage(NextRows[I].Cols[0], IconIdx);
        for K := 1 to PROC_COLS - 1 do
          FLvProcs.SetSubItem(J, K, NextRows[I].Cols[K]);
      end;
    end;

    { Delete surplus trailing rows }
    for I := ExistingCnt - 1 downto NewCnt do
      FLvProcs.DeleteRow(I);

    FShownRows := NextRows;

    if NewSelIdx >= 0 then
      FLvProcs.SelectedIndex := NewSelIdx;
  finally
    FLvProcs.EndUpdate();
  end;
end;

procedure TTaskMgrForm.RefreshServicesListView(ARefetch: Boolean);
var
  FilterTxt, StStr, PidStr: string;
  I, Row, Cap, Cnt: Int32;
  Match: Boolean;
begin
  if ARefetch or (not FServicesLoaded) then
  begin
    CollectServices(FChkRunningOnly.Checked, FSvcCache);
    FServicesLoaded := True;
  end;

  FilterTxt := Trim(FEdtSvcFilter.Text);
  Cap := Length(FSvcCache);
  SetLength(FShownSvcNames, Cap);
  Cnt := 0;

  FLvServices.BeginUpdate();
  try
    FLvServices.Clear();
    for I := 0 to Cap - 1 do
    begin
      if FilterTxt = '' then
        Match := True
      else
        Match := StrContainsCaseInsensitive(FSvcCache[I].Name, FilterTxt) or
          StrContainsCaseInsensitive(FSvcCache[I].DisplayName, FilterTxt);
      if not Match then Continue;

      StStr := ServiceStateToStr(FSvcCache[I].State);
      if FSvcCache[I].Pid > 0 then PidStr := IntToStrTiny(Int64(FSvcCache[I].Pid))
      else PidStr := '-';

      Row := FLvServices.AddRow(FSvcCache[I].Name);
      FLvServices.SetSubItem(Row, 1, FSvcCache[I].DisplayName);
      FLvServices.SetSubItem(Row, 2, StStr);
      FLvServices.SetSubItem(Row, 3, PidStr);
      FShownSvcNames[Cnt] := FSvcCache[I].Name;
      Inc(Cnt);
    end;
    SetLength(FShownSvcNames, Cnt);
  finally
    FLvServices.EndUpdate();
  end;
end;

procedure TTaskMgrForm.RefreshNetworkListView(ARefetch: Boolean);
var
  FilterTxt: string;
  I, Row, Cap, Cnt: Int32;
  Match: Boolean;
  StStr: string;
begin
  if ARefetch or (not FNetLoaded) then
  begin
    CollectNetworkConnections(FNetCache);
    FNetLoaded := True;
  end;

  FilterTxt := Trim(FEdtNetFilter.Text);
  Cap := Length(FNetCache);
  if FLvNetConns = nil then Exit;
  FLvNetConns.BeginUpdate();
  try
    FLvNetConns.Clear();
    Cnt := 0;
    for I := 0 to Cap - 1 do
    begin
      if FilterTxt = '' then
        Match := True
      else
        Match := StrContainsCaseInsensitive(FNetCache[I].ProcessName, FilterTxt) or
          StrContainsCaseInsensitive(IntToStrTiny(Int64(FNetCache[I].OwningPid)), FilterTxt) or
          StrContainsCaseInsensitive(FNetCache[I].LocalAddr, FilterTxt) or
          StrContainsCaseInsensitive(FNetCache[I].RemoteAddr, FilterTxt);
      if not Match then Continue;

      StStr := TcpStateToStr(FNetCache[I].State);
      Row := FLvNetConns.AddRow(FNetCache[I].LocalAddr);
      if Row >= 0 then
      begin
        FLvNetConns.SetSubItem(Row, 1, IntToStrTiny(Int64(FNetCache[I].LocalPort)));
        FLvNetConns.SetSubItem(Row, 2, FNetCache[I].RemoteAddr);
        FLvNetConns.SetSubItem(Row, 3, IntToStrTiny(Int64(FNetCache[I].RemotePort)));
        FLvNetConns.SetSubItem(Row, 4, StStr);
        FLvNetConns.SetSubItem(Row, 5, IntToStrTiny(Int64(FNetCache[I].OwningPid)));
        FLvNetConns.SetSubItem(Row, 6, FNetCache[I].ProcessName);
      end;
      Inc(Cnt);
    end;
  finally
    FLvNetConns.EndUpdate();
  end;
end;

procedure TTaskMgrForm.RefreshStartupListView;
var
  I, Row: Int32;
begin
  CollectStartupEntries(FStartupCache);
  FStartupLoaded := True;
  FLvStartup.BeginUpdate();
  try
    FLvStartup.Clear();
    for I := 0 to Length(FStartupCache) - 1 do
    begin
      Row := FLvStartup.AddRow(FStartupCache[I].Name);
      FLvStartup.SetSubItem(Row, 1, FStartupCache[I].Scope);
      FLvStartup.SetSubItem(Row, 2, FStartupCache[I].Command);
    end;
  finally
    FLvStartup.EndUpdate();
  end;
end;


procedure TTaskMgrForm.EnsureTabDataLoaded(ATabIdx: Int32);
begin
  if ATabIdx = 1 then
  begin
    LayoutPerfTab();
    FPbCpu.Invalidate();
    FPbMem.Invalidate();
    FPbIo.Invalidate();
    FPbNet.Invalidate();
  end
  else if ATabIdx = 2 then
  begin
    if not FNetLoaded then
    begin
      RefreshNetworkListView(True);
      _MemTrimCaches();
    end;
  end
  else if ATabIdx = 3 then
  begin
    if not FServicesLoaded then
    begin
      RefreshServicesListView(True);
      _MemTrimCaches();
    end;
  end
  else if ATabIdx = 4 then
  begin
    LayoutStartupTab();
    if not FStartupLoaded then
    begin
      RefreshStartupListView();
      _MemTrimCaches();
    end;
  end
  else if ATabIdx = 5 then
  begin
    LayoutSysTab();
    if not FSysLoaded then
    begin
      RefreshSysVle();
      FSysLoaded := True;
      _MemTrimCaches();
    end;
  end;
end;

function TTaskMgrForm.GetSelectedPid(out AName, APath: string; out ASuspended: Boolean): UInt32;
var
  Idx: Int32;
begin
  AName := '';
  APath := '';
  ASuspended := False;
  Idx := FLvProcs.SelectedIndex;
  if (Idx < 0) or (Idx >= Length(FShownRows)) then Exit(0);
  AName := FShownRows[Idx].Cols[0];
  APath := FShownRows[Idx].ExePath;
  ASuspended := FShownRows[Idx].Suspended;
  Result := FShownRows[Idx].Pid;
end;

function TTaskMgrForm.IsPidSuspended(APid: UInt32): Boolean;
var
  I: Int;
begin
  for I := 0 to Length(FSuspendedPids) - 1 do
    if FSuspendedPids[I] = APid then Exit(True);
  Result := False;
end;

procedure TTaskMgrForm.MarkPidSuspended(APid: UInt32; ASuspended: Boolean);
var
  I, J, N: Int;
begin
  N := Length(FSuspendedPids);
  if ASuspended then
  begin
    if IsPidSuspended(APid) then Exit;
    SetLength(FSuspendedPids, N + 1);
    FSuspendedPids[N] := APid;
  end
  else
  begin
    for I := 0 to N - 1 do
      if FSuspendedPids[I] = APid then
    begin
      for J := I to N - 2 do
        FSuspendedPids[J] := FSuspendedPids[J + 1];
      SetLength(FSuspendedPids, N - 1);
      Exit;
    end;
  end;
end;

function TTaskMgrForm.ExportProcsCsv(const APath: string): Boolean;
var
  S, StatusStr: string;
  I: Int32;
  WFile: TWideBuf;
  FH: Pointer;
  Written: UInt32;
begin
  S := 'PID,Name,Status,CPU_Percent,Private_KB,WorkingSet_KB,IoRate_KBps,Threads,Handles,Arch,Priority,Session,ImagePath' + #13#10;
  for I := 0 to Length(FAllProcs) - 1 do
  begin
    if FAllProcs[I].Suspended then StatusStr := 'Suspended' else StatusStr := 'Running';
    S := S + IntToStrTiny(Int64(FAllProcs[I].Pid)) + ',"' + FAllProcs[I].Name + '",' +
      StatusStr + ',' +
      FmtCpuX10(FAllProcs[I].CpuPercentX10) + ',' +
      IntToStrTiny(Int64(FAllProcs[I].PrivateKB)) + ',' +
      IntToStrTiny(Int64(FAllProcs[I].WorkingSetKB)) + ',' +
      IntToStrTiny(Int64(FAllProcs[I].IoRateKBps)) + ',' +
      IntToStrTiny(Int64(FAllProcs[I].Threads)) + ',' +
      IntToStrTiny(Int64(FAllProcs[I].Handles)) + ',';
    if FAllProcs[I].IsWow64 then S := S + '32-bit,' else S := S + '64-bit,';
    S := S + PriorityClassToStr(FAllProcs[I].PriorityClass) + ',' +
      IntToStrTiny(Int64(FAllProcs[I].SessionId)) + ',"' +
      FAllProcs[I].ExePath + '"' + #13#10;
  end;

  WFile := Utf8ToWide(APath);
  FH := CreateFileW(WidePtr(WFile), GENERIC_WRITE, 0, nil,
    CREATE_ALWAYS, FILE_ATTRIBUTE_NORMAL, nil);
  if Int64(FH) = -1 then Exit(False);
  try
    Written := 0;
    Result := (WriteFile(FH, PChar(S), UInt32(Length(S)), @Written, nil) <> 0);
  finally
    CloseHandle(FH);
  end;
end;

procedure TTaskMgrForm.SetSpeedMode(AIntervalMs: UInt32; APause: Boolean; AActiveItem: TMenuItem);
begin
  FPaused := APause;
  if AIntervalMs > 0 then FTimer.Interval := AIntervalMs;
  FMnuSpdFast.Checked := (AActiveItem = FMnuSpdFast);
  FMnuSpdNorm.Checked := (AActiveItem = FMnuSpdNorm);
  FMnuSpdLow.Checked := (AActiveItem = FMnuSpdLow);
  FMnuSpdPause.Checked := (AActiveItem = FMnuSpdPause);
end;

procedure TTaskMgrForm.HandleFormResize(Sender: TObject);
begin
  LayoutPerfTab();
  LayoutSysTab();
end;

procedure TTaskMgrForm.HandleFormKeyDown(Sender: TObject; var Key: UInt16; Shift: TShiftState);
begin
  if Key = VK_F5 then
  begin
    HandleRefreshNow(Self);
    Key := 0;
  end
  else if (Key = VK_DELETE) and (FTabs.ActivePageIndex = 0) and
    (GetFocus() <> FEdtFilter.HandleNeeded()) then
  begin
    HandleEndTaskClick(Self);
    Key := 0;
  end;
end;

procedure TTaskMgrForm.HandleTabChange(Sender: TObject);
begin
  EnsureTabDataLoaded(FTabs.ActivePageIndex);
end;

procedure TTaskMgrForm.HandleTimerTick(Sender: TObject);
begin
  if not FPaused then
    RefreshTelemetry();
end;

procedure TTaskMgrForm.HandleFilterChange(Sender: TObject);
begin
  RefreshProcessListView();
end;

procedure TTaskMgrForm.HandleProcColClick(Sender: TObject; AColIndex: Int32);
begin
  if AColIndex = FSortCol then
    FSortAsc := not FSortAsc
  else
  begin
    FSortCol := AColIndex;
    { Numeric/metric columns default descending; text/PID columns default ascending }
    FSortAsc := (AColIndex = 0) or (AColIndex = 1) or (AColIndex = 10) or (AColIndex = 11);
  end;
  UpdateProcColumnHeaders();
  SortProcesses(FAllProcs, FSortCol, FSortAsc);
  RefreshProcessListView();
end;

procedure TTaskMgrForm.HandleProcSelect(Sender: TObject);
var
  Pid: UInt32;
  PName, PPath: string;
  IsSusp: Boolean;
begin
  Pid := GetSelectedPid(PName, PPath, IsSusp);
  if Pid > 0 then
  begin
    if IsSusp then FBtnSuspend.Caption := L('Resume', 'Tiếp tục')
    else FBtnSuspend.Caption := L('Suspend', 'Tạm hoãn');
  end;
end;

procedure TTaskMgrForm.HandleEndTaskClick(Sender: TObject);
var
  Pid: UInt32;
  PName, PPath: string;
  IsSusp: Boolean;
begin
  Pid := GetSelectedPid(PName, PPath, IsSusp);
  if Pid = 0 then
  begin
    ShowMessage('Select a process first.');
    Exit;
  end;
  if Pid = GetCurrentProcessId() then
  begin
    ShowMessage('Refusing to terminate Task Manager itself.');
    Exit;
  end;
  if MessageDlg('Terminate process "' + PName + '" (PID ' + IntToStrTiny(Int64(Pid)) + ')?',
    mtConfirmation, [mbYes, mbNo]) = mrYes then
  begin
    if TerminatePid(Pid) then
    begin
      MarkPidSuspended(Pid, False);
      RefreshTelemetry();
    end
    else
      ShowMessage('Unable to terminate PID ' + IntToStrTiny(Int64(Pid)) + ' (access denied or exited).');
  end;
end;

procedure TTaskMgrForm.HandleEndTreeClick(Sender: TObject);
var
  Pid: UInt32;
  PName, PPath: string;
  IsSusp: Boolean;
  Killed: Int32;
begin
  Pid := GetSelectedPid(PName, PPath, IsSusp);
  if Pid = 0 then
  begin
    ShowMessage('Select a process first.');
    Exit;
  end;
  if Pid = GetCurrentProcessId() then
  begin
    ShowMessage('Refusing to terminate Task Manager process tree.');
    Exit;
  end;
  if MessageDlg('Terminate "' + PName + '" (PID ' + IntToStrTiny(Int64(Pid)) + ') and all child processes?',
    mtConfirmation, [mbYes, mbNo]) = mrYes then
  begin
    Killed := TerminateProcessTree(Pid, FAllProcs);
    if Killed > 0 then
    begin
      FStatus.SetPanelText(3, 'Ended ' + IntToStrTiny(Killed) + ' process(es)');
      RefreshTelemetry();
    end
    else
      ShowMessage('Unable to terminate process tree (access denied or exited).');
  end;
end;

procedure TTaskMgrForm.HandleSuspendToggleClick(Sender: TObject);
var
  Pid: UInt32;
  PName, PPath: string;
  IsSusp, WantSusp: Boolean;
begin
  Pid := GetSelectedPid(PName, PPath, IsSusp);
  if Pid = 0 then
  begin
    ShowMessage('Select a process first.');
    Exit;
  end;
  if Pid = GetCurrentProcessId() then
  begin
    ShowMessage('Refusing to suspend Task Manager itself.');
    Exit;
  end;
  WantSusp := not IsSusp;
  if SuspendResumePid(Pid, WantSusp) then
  begin
    MarkPidSuspended(Pid, WantSusp);
    if WantSusp then FBtnSuspend.Caption := L('Resume', 'Tiếp tục')
    else FBtnSuspend.Caption := L('Suspend', 'Tạm hoãn');
    RefreshTelemetry();
  end
  else
    ShowMessage('Could not suspend/resume PID ' + IntToStrTiny(Int64(Pid)) + ' (requires privileges).');
end;

procedure TTaskMgrForm.HandleSetPriClick(Sender: TObject);
var
  Pid, Pri: UInt32;
  PName, PPath: string;
  IsSusp: Boolean;
begin
  Pid := GetSelectedPid(PName, PPath, IsSusp);
  if Pid = 0 then Exit;
  case FCmbPri.ItemIndex of
    1: Pri := BELOW_NORMAL_PRIORITY_CLASS;
    2: Pri := ABOVE_NORMAL_PRIORITY_CLASS;
    3: Pri := HIGH_PRIORITY_CLASS;
    4: Pri := IDLE_PRIORITY_CLASS;
  else
    Pri := NORMAL_PRIORITY_CLASS;
  end;
  if SetPidPriority(Pid, Pri) then
    RefreshTelemetry()
  else
    ShowMessage('Could not change priority (requires sufficient privileges).');
end;

procedure TTaskMgrForm.HandleOpenLocClick(Sender: TObject);
var
  Pid: UInt32;
  PName, PPath: string;
  IsSusp: Boolean;
  WOp, WExe, WArg: TWideBuf;
begin
  Pid := GetSelectedPid(PName, PPath, IsSusp);
  if (Pid = 0) or (PPath = '') then
  begin
    ShowMessage('Executable path unavailable for selected process.');
    Exit;
  end;
  WOp := Utf8ToWide('open');
  WExe := Utf8ToWide('explorer.exe');
  WArg := Utf8ToWide('/select,"' + PPath + '"');
  ShellExecuteW(HandleNeeded(), WidePtr(WOp), WidePtr(WExe), WidePtr(WArg), nil, SW_SHOWNORMAL);
end;

procedure TTaskMgrForm.HandleExportNetClick(Sender: TObject);
var
  Dlg: TSaveDialog;
begin
  Dlg := TSaveDialog.Create(Self);
  try
    Dlg.Title := 'Export Network Connections CSV';
    Dlg.Filter := 'CSV Files (*.csv)|*.csv|All Files (*.*)|*.*';
    Dlg.DefaultExt := 'csv';
    Dlg.FileName := 'network_connections.csv';
    if Dlg.Execute() then
    begin
      if ExportNetCsv(Dlg.FileName) then
        FStatus.SetPanelText(3, 'Network CSV exported OK')
      else
        ShowModalNotice('Export', 'Failed to write network CSV file.');
    end;
  finally
    Dlg.Free();
  end;
end;

procedure TTaskMgrForm.HandleExportClick(Sender: TObject);
var
  Dlg: TSaveDialog;
begin
  Dlg := TSaveDialog.Create(Self);
  try
    Dlg.Title := 'Export Process Snapshot CSV';
    Dlg.Filter := 'CSV Files (*.csv)|*.csv|All Files (*.*)|*.*';
    Dlg.DefaultExt := 'csv';
    Dlg.FileName := 'processes.csv';
    if Dlg.Execute() then
    begin
      if ExportProcsCsv(Dlg.FileName) then
        FStatus.SetPanelText(3, 'Exported CSV OK')
      else
        ShowMessage('Failed to write CSV file.');
    end;
  finally
    Dlg.Free();
  end;
end;

procedure TTaskMgrForm.HandleRefreshNow(Sender: TObject);
begin
  RefreshTelemetry();
  if FServicesLoaded or (FTabs.ActivePageIndex = 3) then
    RefreshServicesListView(True);
  if FStartupLoaded or (FTabs.ActivePageIndex = 4) then
    RefreshStartupListView();
  if FTabs.ActivePageIndex = 5 then
    RefreshSysVle();
  _MemTrimCaches();
end;

procedure TTaskMgrForm.HandleTrimMemClick(Sender: TObject);
var
  WsKB, PrivKB: UInt64;
begin
  _MemTrimCaches();
  GetSelfMemoryKB(WsKB, PrivKB);
  FStatus.SetPanelText(3, 'Caches trimmed | Self Private: ' + FmtMemKB(PrivKB));
end;

procedure TTaskMgrForm.HandleSvcFilterChange(Sender: TObject);
begin
  RefreshServicesListView(False);
end;

procedure TTaskMgrForm.HandleSvcReloadClick(Sender: TObject);
begin
  RefreshServicesListView(True);
end;

procedure TTaskMgrForm.HandleSvcStartClick(Sender: TObject);
var
  Idx: Int32;
  SvcName: string;
begin
  Idx := FLvServices.SelectedIndex;
  if (Idx < 0) or (Idx >= Length(FShownSvcNames)) then
  begin
    ShowMessage('Select a service first.');
    Exit;
  end;
  SvcName := FShownSvcNames[Idx];
  if ControlServiceByName(SvcName, True) then
    RefreshServicesListView(True)
  else
    ShowMessage('Unable to start service "' + SvcName + '" (requires Administrator privileges).');
end;

procedure TTaskMgrForm.HandleSvcStopClick(Sender: TObject);
var
  Idx: Int32;
  SvcName: string;
begin
  Idx := FLvServices.SelectedIndex;
  if (Idx < 0) or (Idx >= Length(FShownSvcNames)) then
  begin
    ShowMessage('Select a service first.');
    Exit;
  end;
  SvcName := FShownSvcNames[Idx];
  if ControlServiceByName(SvcName, False) then
    RefreshServicesListView(True)
  else
    ShowMessage('Unable to stop service "' + SvcName + '" (requires Administrator privileges).');
end;

procedure TTaskMgrForm.HandleSvcRestartClick(Sender: TObject);
var
  Idx: Int32;
  SvcName: string;
begin
  Idx := FLvServices.SelectedIndex;
  if (Idx < 0) or (Idx >= Length(FShownSvcNames)) then
  begin
    ShowMessage('Select a service first.');
    Exit;
  end;
  SvcName := FShownSvcNames[Idx];
  ControlServiceByName(SvcName, False);
  if ControlServiceByName(SvcName, True) then
    RefreshServicesListView(True)
  else
    ShowMessage('Restart failed for "' + SvcName + '" (may require Administrator or longer stop wait).');
end;

procedure TTaskMgrForm.HandleStartupLocClick(Sender: TObject);
var
  Idx: Int32;
  ExeP: string;
  WOp, WExe, WArg: TWideBuf;
begin
  Idx := FLvStartup.SelectedIndex;
  if (Idx < 0) or (Idx >= Length(FStartupCache)) then
  begin
    ShowMessage('Select a startup entry first.');
    Exit;
  end;
  ExeP := ExtractExePathFromCmd(FStartupCache[Idx].Command);
  if ExeP = '' then Exit;
  WOp := Utf8ToWide('open');
  WExe := Utf8ToWide('explorer.exe');
  WArg := Utf8ToWide('/select,"' + ExeP + '"');
  ShellExecuteW(HandleNeeded(), WidePtr(WOp), WidePtr(WExe), WidePtr(WArg), nil, SW_SHOWNORMAL);
end;

procedure TTaskMgrForm.HandleStartupReloadClick(Sender: TObject);
begin
  RefreshStartupListView();
end;

procedure TTaskMgrForm.HandlePaintCpu(Sender: TObject);
begin
  RenderChart(FPbCpu.Canvas, FPbCpu.ClientWidth, FPbCpu.ClientHeight,
    FCpuHist, FKernHist, FHistCount, 100,
    RGB(52, 211, 153), RGB(6, 78, 59), RGB(251, 146, 60), RGB(16, 185, 129),
    'CPU: ' + IntToStrTiny(FSnap.CpuPercent) + '%',
    'Green=Total  Orange=Kernel (' + IntToStrTiny(FSnap.CpuKernelPercent) + '%)');
end;

procedure TTaskMgrForm.HandlePaintMem(Sender: TObject);
var
  EmptyArr: array[0..59] of Int32;
begin
  RenderChart(FPbMem.Canvas, FPbMem.ClientWidth, FPbMem.ClientHeight,
    FMemHist, EmptyArr, FHistCount, 100,
    RGB(56, 189, 248), RGB(12, 74, 110), 0, RGB(14, 165, 233),
    'Memory: ' + IntToStrTiny(FSnap.MemLoadPercent) + '%',
    IntToStrTiny(Int64(FSnap.UsedPhysMB)) + ' / ' + IntToStrTiny(Int64(FSnap.TotalPhysMB)) + ' MB');
end;

procedure TTaskMgrForm.HandlePaintIo(Sender: TObject);
var
  EmptyArr: array[0..59] of Int32;
  MaxSc: Int32;
begin
  MaxSc := MaxHistScale(FIoHist, EmptyArr, FHistCount, 256);
  RenderChart(FPbIo.Canvas, FPbIo.ClientWidth, FPbIo.ClientHeight,
    FIoHist, EmptyArr, FHistCount, MaxSc,
    RGB(192, 132, 252), RGB(59, 7, 100), 0, RGB(168, 85, 247),
    'Disk I/O: ' + FmtRateKBps(FSnap.IoTotalKBps),
    'Scale: 0..' + FmtRateKBps(UInt64(MaxSc)));
end;

procedure TTaskMgrForm.HandlePaintNet(Sender: TObject);
var
  MaxSc: Int32;
begin
  MaxSc := MaxHistScale(FNetRecvHist, FNetSendHist, FHistCount, 128);
  RenderChart(FPbNet.Canvas, FPbNet.ClientWidth, FPbNet.ClientHeight,
    FNetRecvHist, FNetSendHist, FHistCount, MaxSc,
    RGB(250, 204, 21), RGB(66, 32, 6), RGB(56, 189, 248), RGB(234, 179, 8),
    'Net Down: ' + FmtRateKBps(FSnap.NetRecvKBps) + '  Up: ' + FmtRateKBps(FSnap.NetSendKBps),
    'Yellow=Recv  Blue=Send (0..' + FmtRateKBps(UInt64(MaxSc)) + ')');
end;

procedure TTaskMgrForm.HandleRunNewTask(Sender: TObject);
var
  Cmd: string;
begin
  Cmd := 'notepad.exe';
  if InputQuery('Create new task', 'Type the name of a program or URL:', Cmd) then
    if Trim(Cmd) <> '' then
      ShellOpen(Trim(Cmd));
end;

procedure TTaskMgrForm.HandleToggleOnTop(Sender: TObject);
begin
  FAlwaysOnTop := not FAlwaysOnTop;
  FMnuTop.Checked := FAlwaysOnTop;
  if FAlwaysOnTop then FormStyle := fsStayOnTop
  else FormStyle := fsNormal;
end;

procedure TTaskMgrForm.HandleSpeedFast(Sender: TObject);
begin
  SetSpeedMode(500, False, FMnuSpdFast);
end;

procedure TTaskMgrForm.HandleSpeedNorm(Sender: TObject);
begin
  SetSpeedMode(1000, False, FMnuSpdNorm);
end;

procedure TTaskMgrForm.HandleSpeedLow(Sender: TObject);
begin
  SetSpeedMode(2500, False, FMnuSpdLow);
end;

procedure TTaskMgrForm.HandleSpeedPause(Sender: TObject);
begin
  SetSpeedMode(0, True, FMnuSpdPause);
end;

procedure TTaskMgrForm.HandleAboutClick(Sender: TObject);
begin
  ShowMessage(L('Clean-Room Object Pascal Task Manager', 'Task Manager Pascal Thuần Khiết') + #10 +
    L('Author: ', 'Tác giả: ') + 'Nguyễn Đức Thịnh (dr.nguyenducthinh@gmail.com)' + #10 +
    'GUI: ' + GuiVersion() + #10 +
    L('Features: Live Telemetry, Direct-Canvas Perf Charts, In-Place Updates, SCM Control & Lazy Tabs',
      'Tính năng: Thông số thực-time, Biểu đồ Canvas trực tiếp, Cập nhật tại chỗ, Kiểm soát SCM & Tab tải lười'));
end;

procedure TTaskMgrForm.HandleExitClick(Sender: TObject);
begin
  Close();
end;

procedure TTaskMgrForm.HandleLangEnClick(Sender: TObject);
begin
  SetLang(liEnglish);
  RefreshUI();
end;

procedure TTaskMgrForm.HandleLangViClick(Sender: TObject);
begin
  SetLang(liVietnamese);
  RefreshUI();
end;

procedure TTaskMgrForm.ShowModalNotice(const ATitle, AMsg: string);
begin
  { Modal notice - reuse MessageDlg (task-dialog style) for a professional look }
  MessageDlg(ATitle + #10 + AMsg, mtInformation, [mbOK]);
end;

procedure TTaskMgrForm.MarkPidPinned(APid: UInt32; APinned: Boolean);
var
  I, J, N: Int;
begin
  if APinned then
  begin
    if IsPidPinned(APid) then Exit;
    N := Length(FPinnedCache);
    SetLength(FPinnedCache, N + 1);
    FPinnedCache[N] := APid;
  end
  else
  begin
    for I := 0 to Length(FPinnedCache) - 1 do
      if FPinnedCache[I] = APid then
      begin
        for J := I to N - 2 do
          FPinnedCache[J] := FPinnedCache[J + 1];
        SetLength(FPinnedCache, N - 1);
        Exit;
      end;
  end;
end;

function TTaskMgrForm.IsPidPinned(APid: UInt32): Boolean;
var
  I: Int;
begin
  for I := 0 to Length(FPinnedCache) - 1 do
    if FPinnedCache[I] = APid then Exit(True);
  Result := False;
end;

function TTaskMgrForm.PinIconFile(APinned: Boolean): string;
begin
  if APinned then Result := 'pin.ico' else Result := 'unpin.ico';
end;

function TTaskMgrForm.KindIconFile(AKind: TProcKind): string;
begin
  case AKind of
    pkSystemProcess: Result := 'system.ico';
    pkSystemService: Result := 'service.ico';
    pkUserApp: Result := 'user.ico';
  else
    Result := 'unknown.ico';
  end;
end;

procedure TTaskMgrForm.HandlePinToggleClick(Sender: TObject);
var
  Pid: UInt32;
  PName, PPath: string;
  IsSusp: Boolean;
  NowPinned: Boolean;
  I, J, N: Int;
begin
  Pid := GetSelectedPid(PName, PPath, IsSusp);
  if Pid = 0 then
  begin
    ShowModalNotice('Pin process', 'Select a process first.');
    Exit;
  end;
  NowPinned := not IsPidPinned(Pid);
  MarkPidPinned(Pid, NowPinned);
  RefreshProcessListView();
  if NowPinned then ShowModalNotice('Pinned', PName + ' (PID ' + IntToStrTiny(Int64(Pid)) + ') pinned to top.')
  else ShowModalNotice('Unpinned', PName + ' unpinned.');
  I := 0; J := 0; N := 0; { keep declared vars referenced }
end;

procedure TTaskMgrForm.HandleKillLockClick(Sender: TObject);
var
  Pid: UInt32;
  PName, PPath: string;
  IsSusp: Boolean;
  Locks: TFileLockList;
  N: Int32;
begin
  Pid := GetSelectedPid(PName, PPath, IsSusp);
  if Pid = 0 then
  begin
    ShowModalNotice('File lock finder', 'Select a process first.');
    Exit;
  end;
  if PPath = '' then
  begin
    ShowModalNotice('File lock finder', 'No executable path available for selected process.');
    Exit;
  end;
  { Offer to pick a folder/file to scan for locks }
  N := FindFileLocks(PPath, Locks);
  if N = 0 then
    ShowModalNotice('File lock finder', 'No file locks found on "' + PPath + '".')
  else
    ShowModalNotice('File lock finder', IntToStrTiny(N) + ' lock(s) found on "' + PPath + '".');
end;

procedure TTaskMgrForm.HandleSysRefreshClick(Sender: TObject);
begin
  RefreshSysVle();
end;

function TTaskMgrForm.ExportNetCsv(const APath: string): Boolean;
var
  S: string;
  I: Int32;
  WFile: TWideBuf;
  FH: Pointer;
  Written: UInt32;
begin
  S := 'LocalAddr,LocalPort,RemoteAddr,RemotePort,State,OwningPid,ProcessName' + #13#10;
  for I := 0 to Length(FNetCache) - 1 do
    S := S + '"' + FNetCache[I].LocalAddr + '",' +
      IntToStrTiny(Int64(FNetCache[I].LocalPort)) + ',"' +
      FNetCache[I].RemoteAddr + '",' +
      IntToStrTiny(Int64(FNetCache[I].RemotePort)) + ',"' +
      TcpStateToStr(FNetCache[I].State) + '",' +
      IntToStrTiny(Int64(FNetCache[I].OwningPid)) + ',"' +
      FNetCache[I].ProcessName + '"' + #13#10;
  WFile := Utf8ToWide(APath);
  FH := CreateFileW(WidePtr(WFile), GENERIC_WRITE, 0, nil,
    CREATE_ALWAYS, FILE_ATTRIBUTE_NORMAL, nil);
  if Int64(FH) = -1 then Exit(False);
  try
    Written := 0;
    Result := (WriteFile(FH, PChar(S), UInt32(Length(S)), @Written, nil) <> 0);
  finally
    CloseHandle(FH);
  end;
end;

function TTaskMgrForm.RunSelfTest(): Boolean;
var
  SelfPid: UInt32;
  I: Int32;
  FoundSelf: Boolean;
  WBuf, WF: TWideBuf;
  N: UInt32;
  CsvPath: string;
  WsKB, PrivKB: UInt64;
begin
  Result := False;
  if FSnap.TotalPhysMB = 0 then Exit(False);
  if FSnap.CpuCores < 1 then Exit(False);
  if Length(FAllProcs) < 5 then Exit(False);

  { Verify lazy loading: Services and Startup should NOT be loaded at startup }
  if FServicesLoaded then Exit(False);
  if FStartupLoaded then Exit(False);

  SelfPid := GetCurrentProcessId();
  FoundSelf := False;
  for I := 0 to Length(FAllProcs) - 1 do
    if FAllProcs[I].Pid = SelfPid then FoundSelf := True;
  if not FoundSelf then Exit(False);

  { Exercise second telemetry sample, filter, column sort & in-place update }
  RefreshTelemetry();
  if FHistCount < 2 then Exit(False);

  FEdtFilter.Text := IntToStrTiny(Int64(SelfPid));
  RefreshProcessListView();
  if Length(FShownRows) <> 1 then Exit(False);
  FEdtFilter.Text := '';
  HandleProcColClick(FLvProcs, 3);
  if Length(FShownRows) < 5 then Exit(False);

  { Exercise tab switching: Performance -> Network -> Services -> Startup -> System -> Processes }
  FTabs.ActivePageIndex := 1;
  EnsureTabDataLoaded(1);
  RefreshTelemetry();
  FTabs.ActivePageIndex := 3;
  EnsureTabDataLoaded(3);
  if (not FServicesLoaded) or (FLvServices.ItemCount < 5) then Exit(False);
  FTabs.ActivePageIndex := 4;
  EnsureTabDataLoaded(4);
  FTabs.ActivePageIndex := 5;
  EnsureTabDataLoaded(5);
  if (not FSysLoaded) or (FVleSys.GetValue('Computer') = '') then Exit(False);
  FTabs.ActivePageIndex := 0;

  GetSelfMemoryKB(WsKB, PrivKB);
  if PrivKB = 0 then Exit(False);

  SetLength(WBuf, 512);
  N := GetTempPathW(512, @WBuf[0]);
  if N = 0 then Exit(False);
  CsvPath := WideToUtf8(@WBuf[0], Int(N)) + 'pascal_taskmgr_test.csv';
  if not ExportProcsCsv(CsvPath) then Exit(False);
  WF := Utf8ToWide(CsvPath);
  DeleteFileW(WidePtr(WF));

  _MemTrimCaches();
  Result := True;
end;

var
  MainForm: TTaskMgrForm;
begin
  Application.Initialize();
  Application.Title := 'Task Manager';
  MainForm := TTaskMgrForm.Create(nil);
  Application.MainForm := MainForm;

  if CmdLineHasArg('--test') then
  begin
    if not MainForm.RunSelfTest() then Halt(1);
    Application.MainForm := nil;
    MainForm := nil;
    Application := nil;
    Screen := nil;
  end
  else
  begin
    MainForm.Show();
    Application.Run();
    Application.MainForm := nil;
    MainForm := nil;
    Application := nil;
    Screen := nil;
  end;
end.
