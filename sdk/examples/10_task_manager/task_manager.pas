(*
  Example 10: Windows Task Manager (Blaise Pascal + Real Win64 Telemetry)
  Features:
  - Processes Tab: Live Win32 Toolhelp + K32 Private Memory + CPU% Delta + Disk I/O +
    Uptime + Handles + Arch + Session + Pin-to-top + Group by kind + Clickable Column Sort +
    Filter + Bilingual Priority + Suspend/Resume + End Task + End Process Tree + Open Location +
    CSV Export + In-place zero-flicker ListView updates preserving selection
  - Performance Tab: 4 real-time 60-sample direct-canvas charts (CPU Total/Kernel/User,
    Physical RAM, Disk I/O KB/s, Network Recv/Send KB/s) + integrated 3-column System card
  - Network Tab: Live TCP connections viewer (isolated unit task_net)
  - Services Tab (Lazy-loaded): Live Win32 SCM Services + Filter + Running Only +
    Start / Stop / Restart controls
  - Startup Tab (Lazy-loaded): HKCU & HKLM Run entries + Open Location
  - Storage & Files Tab (Lazy-loaded): Logical drives, folder/file size & share %,
    locked-file inspector (Restart Manager), safe Delete / Rename / Move & Unlock
  - Modern custom About Dialog with embedded icon, version badge & live host summary
  - Headless --test mode verifying live OS telemetry, pin-to-top, grouping, disk tab,
    tab switching, sorting, CSV export, memory metrics, and 0 ARC leaks under --debug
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
  task_net,
  task_disk,
  task_winapi;

const
  VK_ESCAPE = $1B;
  VK_DELETE = $2E;
  VK_F5 = $74;
  DT_RIGHT = $0002;
  DT_WORDBREAK = $0010;
  DT_END_ELLIPSIS = $8000;
  PROC_COLS = 13;

function GetFocus(): Pointer; cdecl;
external 'user32' name 'GetFocus';
function DrawMenuBar(AHwnd: Pointer): Int32; cdecl;
external 'user32' name 'DrawMenuBar';
function DestroyIcon(AHIcon: Pointer): Int32; cdecl;
external 'user32' name 'DestroyIcon';

const
  BM_SETIMAGE = $00F7;
  IMAGE_ICON = 1;
  ILD_NORMAL = $00000000;
  BS_ICON = $00000040;
  BS_PUSHBUTTON = $00000000;

type
  { IconButton: TButton with BS_ICON style + crisp 24x24 resource HICON + Hint tooltip }
  TIconButton = class (TButton)
  private
    FImageList: TImageList;
    FImageIndex: Int32;
    FIconResId: UInt16;
    FIconHandle: Pointer;
    FOwnsIcon: Boolean;
    procedure SetImageList(AValue: TImageList);
    procedure SetImageIndex(AValue: Int32);
    procedure SetIconResId(AValue: UInt16);
    procedure ReleaseOwnIcon;
    procedure UpdateImage;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    procedure GetWindowParams(var AClassName: string; var AExStyle, AStyle: UInt32;
      var AParentHwnd: Pointer); override;
    procedure AfterCreateHandle; override;
    property ImageList: TImageList read FImageList write SetImageList;
    property ImageIndex: Int32 read FImageIndex write SetImageIndex;
    property IconResId: UInt16 read FIconResId write SetIconResId;
  end;

constructor TIconButton.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FImageIndex := -1;
  FIconResId := 0;
  FIconHandle := nil;
  FOwnsIcon := False;
  Width := 38;
  Height := 34;
end;

destructor TIconButton.Destroy;
begin
  ReleaseOwnIcon();
  inherited Destroy();
end;

procedure TIconButton.ReleaseOwnIcon;
begin
  if FOwnsIcon and (FIconHandle <> nil) then
    DestroyIcon(FIconHandle);
  FIconHandle := nil;
  FOwnsIcon := False;
end;

procedure TIconButton.GetWindowParams(var AClassName: string; var AExStyle, AStyle: UInt32;
  var AParentHwnd: Pointer);
begin
  inherited GetWindowParams(AClassName, AExStyle, AStyle, AParentHwnd);
  { Replace BS_PUSHBUTTON with BS_ICON so Windows draws the HICON from BM_SETIMAGE }
  AStyle := AStyle and (not UInt64(BS_PUSHBUTTON)) or UInt64(BS_ICON);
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

procedure TIconButton.SetIconResId(AValue: UInt16);
begin
  if FIconResId = AValue then Exit;
  FIconResId := AValue;
  ReleaseOwnIcon();
  UpdateImage();
end;

function ImageList_GetIcon(Himl: Pointer; I: Int32; Flags: UInt32): Pointer; cdecl;
external 'comctl32' name 'ImageList_GetIcon';

procedure TIconButton.UpdateImage;
var
  HMod, HIcon: Pointer;
begin
  if HandleNeeded() = nil then Exit;
  if FIconResId <> 0 then
  begin
    if FIconHandle = nil then
    begin
      HMod := GetModuleHandleW(nil);
      FIconHandle := LoadImageW(HMod, Pointer(UInt64(FIconResId)), IMAGE_ICON, 24, 24, 0);
      if FIconHandle <> nil then
        FOwnsIcon := True
      else
      begin
        FIconHandle := LoadIconW(nil, UInt64(IDI_APPLICATION));
        FOwnsIcon := False;
      end;
    end;
    SendMessageW(HandleNeeded(), BM_SETIMAGE, UInt64(IMAGE_ICON), Int64(FIconHandle));
    Exit;
  end;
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

  TAboutDialog = class (TForm)
  private
    FPbBanner: TPaintBox;
    FPbBody: TPaintBox;
    FFooter: TPanel;
    FBtnClose: TButton;
    FAppIcon: Pointer;
    FOwnsIcon: Boolean;
    FHostInfo: string;
    FCpuInfo: string;
    FRamInfo: string;
    FUptimeInfo: string;
    procedure HandlePaintBanner(Sender: TObject);
    procedure HandlePaintBody(Sender: TObject);
    procedure HandleCloseClick(Sender: TObject);
    procedure HandleKeyDown(Sender: TObject; var Key: UInt16; Shift: TShiftState);
  public
    constructor CreateForSnapshot(AOwner: TComponent; const ASnap: TSysSnapshot);
    destructor Destroy; override;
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
    FTabProcs, FTabNet, FTabPerf, FTabServices, FTabStartup, FTabDisk: TTabSheet;
    FTimer: TTimer;

    { Tab 1: Processes }
    FTopBar: TPanel;
    FLblSearch: TLabel;
    FEdtFilter: TEdit;
    FCmbPri: TComboBox;
    FChkGroup: TCheckBox;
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
    FGroupByKind: Boolean;

    { Tab 2: Performance (Direct Canvas rendering — zero persistent TBitmap DIBs) }
    FPbCpu, FPbMem, FPbIo, FPbNet, FPbPerfSummary: TPaintBox;
    FLblCpuHead, FLblMemHead, FLblIoHead, FLblNetHead: TLabel;

    { Tab 3: Network Connections (isolated unit) }
    FNetTab: TNetworkTab;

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

    { Tab 6: Storage & Files (isolated unit) }
    FDiskTab: TDiskTab;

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
    procedure PopulatePriorityCombo;
    procedure UpdateProcColumnHeaders;
    procedure PushHistory(ACpu, AKern, AMem, AIo, ANetR, ANetS: Int32);
    procedure RenderChart(ACanvas: TCanvas; W, H: Int32;
      const APrimary, ASecondary: array of Int32; ACount, AMaxScale: Int32;
      ALine1, AFill1, ALine2, ABorderCol: TColor; const ATitle, ASubtitle: string);
    procedure RefreshTelemetry;
    procedure RefreshProcessListView;
    procedure RefreshServicesListView(ARefetch: Boolean);
    procedure RefreshStartupListView;
    procedure EnsureTabDataLoaded(ATabIdx: Int32);
    function GetSelectedPid(out AName, APath: string; out ASuspended: Boolean): UInt32;
    function IsPidSuspended(APid: UInt32): Boolean;
    procedure MarkPidSuspended(APid: UInt32; ASuspended: Boolean);
    procedure MarkPidPinned(APid: UInt32; APinned: Boolean);
    function IsPidPinned(APid: UInt32): Boolean;
    function PinIconFile(APinned: Boolean): string;
    function KindIconFile(AKind: TProcKind): string;
    function ExportProcsCsv(const APath: string): Boolean;
    procedure SetSpeedMode(AIntervalMs: UInt32; APause: Boolean; AActiveItem: TMenuItem);
    procedure ShowModalNotice(const ATitle, AMsg: string);

    procedure HandleFormResize(Sender: TObject);
    procedure HandleFormKeyDown(Sender: TObject; var Key: UInt16; Shift: TShiftState);
    procedure HandleTabChange(Sender: TObject);
    procedure HandleTimerTick(Sender: TObject);
    procedure HandleFilterChange(Sender: TObject);
    procedure HandleGroupToggle(Sender: TObject);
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
    procedure HandleRefreshNow(Sender: TObject);
    procedure HandleTrimMemClick(Sender: TObject);
    procedure HandleSvcFilterChange(Sender: TObject);
    procedure HandleSvcReloadClick(Sender: TObject);
    procedure HandleSvcStartClick(Sender: TObject);
    procedure HandleSvcStopClick(Sender: TObject);
    procedure HandleSvcRestartClick(Sender: TObject);
    procedure HandleStartupLocClick(Sender: TObject);
    procedure HandleStartupReloadClick(Sender: TObject);
    procedure HandlePaintCpu(Sender: TObject);
    procedure HandlePaintMem(Sender: TObject);
    procedure HandlePaintIo(Sender: TObject);
    procedure HandlePaintNet(Sender: TObject);
    procedure HandlePaintPerfSummary(Sender: TObject);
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

function LoadResIconSize(AResId: UInt16; ASize: Int32; out AOwnsHandle: Boolean): Pointer;
var
  HMod: Pointer;
begin
  HMod := GetModuleHandleW(nil);
  Result := LoadImageW(HMod, Pointer(UInt64(AResId)), IMAGE_ICON, ASize, ASize, 0);
  if Result <> nil then
    AOwnsHandle := True
  else
  begin
    Result := LoadIconW(nil, UInt64(IDI_APPLICATION));
    AOwnsHandle := False;
  end;
end;

function LoadResIcon(AResId: UInt16): Pointer;
var
  OwnsDummy: Boolean;
begin
  Result := LoadResIconSize(AResId, 16, OwnsDummy);
end;

{ TAboutDialog }

constructor TAboutDialog.CreateForSnapshot(AOwner: TComponent; const ASnap: TSysSnapshot);
begin
  inherited Create(AOwner);
  Caption := L('About Task Manager', 'Giới thiệu Quản lý Tác vụ');
  Width := 500;
  Height := 378;
  BorderStyle := bsDialog;
  Position := poMainFormCenter;
  KeyPreview := True;
  OnKeyDown := @Self.HandleKeyDown;

  FAppIcon := LoadResIconSize(1, 48, FOwnsIcon);
  FHostInfo := ASnap.ComputerName + '  (Windows x86-64)';
  FCpuInfo := ASnap.CpuBrand + '  (' + IntToStrTiny(Int64(ASnap.CpuCores)) + ' ' +
    L('logical', 'luồng') + ' @ ' + IntToStrTiny(Int64(ASnap.CpuFreqMHz)) + ' MHz)';
  FRamInfo := IntToStrTiny(Int64(ASnap.UsedPhysMB)) + ' / ' +
    IntToStrTiny(Int64(ASnap.TotalPhysMB)) + ' MB (' +
    IntToStrTiny(ASnap.MemLoadPercent) + '%)';
  FUptimeInfo := FormatUptime(ASnap.UptimeSec);

  FPbBanner := TPaintBox.Create(Self);
  FPbBanner.Parent := Self;
  FPbBanner.Align := alTop;
  FPbBanner.Height := 94;
  FPbBanner.OnPaint := @Self.HandlePaintBanner;

  FFooter := TPanel.Create(Self);
  FFooter.Parent := Self;
  FFooter.Align := alBottom;
  FFooter.Height := 48;

  FBtnClose := TButton.Create(Self);
  FBtnClose.Parent := FFooter;
  FBtnClose.SetBounds(388, 10, 88, 28);
  FBtnClose.Caption := L('Close', 'Đóng');
  FBtnClose.Cursor := crHandPoint;
  FBtnClose.ModalResult := mrOk;
  FBtnClose.OnClick := @Self.HandleCloseClick;

  FPbBody := TPaintBox.Create(Self);
  FPbBody.Parent := Self;
  FPbBody.Align := alClient;
  FPbBody.OnPaint := @Self.HandlePaintBody;
end;

destructor TAboutDialog.Destroy;
begin
  if FPbBanner <> nil then FPbBanner.OnPaint := nil;
  if FPbBody <> nil then FPbBody.OnPaint := nil;
  if FBtnClose <> nil then FBtnClose.OnClick := nil;
  OnKeyDown := nil;
  if FOwnsIcon and (FAppIcon <> nil) then
  begin
    DestroyIcon(FAppIcon);
    FAppIcon := nil;
  end;
  inherited Destroy();
end;

procedure TAboutDialog.HandlePaintBanner(Sender: TObject);
var
  C: TCanvas;
  W, H: Int32;
begin
  C := FPbBanner.Canvas;
  W := FPbBanner.ClientWidth;
  H := FPbBanner.ClientHeight;
  if (W < 40) or (H < 40) then Exit;

  { Deep slate hero banner with teal accent strip }
  C.Brush.Color := RGB(15, 23, 42);
  C.FillRect(0, 0, W, H);
  C.Brush.Color := RGB(20, 184, 166);
  C.FillRect(0, H - 3, W, H);

  if FAppIcon <> nil then
    DrawIconEx(C.Handle, 22, 22, FAppIcon, 48, 48, 0, nil, DI_NORMAL);

  C.Font.Name := 'Segoe UI';
  C.Font.Size := 16;
  C.Font.Bold := True;
  C.Font.Color := RGB(248, 250, 252);
  C.TextOut(86, 19, L('Task Manager', 'Quản lý Tác vụ'));

  C.Font.Size := 9;
  C.Font.Bold := False;
  C.Font.Color := RGB(148, 163, 184);
  C.TextOut(86, 51, L('Blaise Pascal · Windows x64', 'Blaise Pascal · Windows x64'));

  { Version badge pill on the right }
  C.Brush.Color := RGB(15, 118, 110);
  C.Pen.Color := RGB(45, 212, 191);
  C.Pen.Width := 1;
  C.RoundRect(W - 142, 24, W - 22, 50, 10, 10);
  C.Font.Size := 8;
  C.Font.Bold := True;
  C.Font.Color := RGB(240, 253, 250);
  C.TextRect(W - 142, 24, W - 22, 50, 'v2.0 · Blaise SDK',
    DT_CENTER or DT_VCENTER or DT_SINGLELINE);
end;

procedure TAboutDialog.HandlePaintBody(Sender: TObject);
var
  C: TCanvas;
  W, H, Y, LabelX, ValX, ValR: Int32;

  procedure DrawRow(const ALabel, AValue: string; AIsHighlight: Boolean);
  begin
    C.Font.Name := 'Segoe UI';
    C.Font.Size := 9;
    C.Font.Bold := True;
    C.Font.Color := RGB(71, 85, 105);
    C.TextRect(LabelX, Y, ValX - 8, Y + 22, ALabel,
      DT_LEFT or DT_VCENTER or DT_SINGLELINE or DT_END_ELLIPSIS);

    C.Font.Bold := AIsHighlight;
    if AIsHighlight then C.Font.Color := RGB(15, 118, 110)
    else C.Font.Color := RGB(15, 23, 42);
    C.TextRect(ValX, Y, ValR, Y + 22, AValue,
      DT_LEFT or DT_VCENTER or DT_SINGLELINE or DT_END_ELLIPSIS);
    Y := Y + 24;
  end;

begin
  C := FPbBody.Canvas;
  W := FPbBody.ClientWidth;
  H := FPbBody.ClientHeight;
  if (W < 60) or (H < 60) then Exit;

  C.Brush.Color := RGB(255, 255, 255);
  C.FillRect(0, 0, W, H);

  LabelX := 22;
  ValX := 142;
  ValR := W - 20;
  Y := 14;

  DrawRow(L('Author:', 'Tác giả:'), 'Nguyễn Đức Thịnh (dr.nguyenducthinh@gmail.com)', False);
  DrawRow(L('Compiler:', 'Trình biên dịch:'), 'Blaise Object Pascal (Win64 · ARC)', False);
  DrawRow(L('GUI Engine:', 'Thư viện GUI:'), GuiVersion(), False);
  DrawRow(L('Icons:', 'Bộ biểu tượng:'), 'Tabler Icons (MIT License)', False);

  { Subtle divider before live host snapshot }
  Y := Y + 5;
  C.Pen.Color := RGB(226, 232, 240);
  C.Pen.Width := 1;
  C.MoveTo(LabelX, Y);
  C.LineTo(ValR, Y);
  Y := Y + 9;

  DrawRow(L('Computer:', 'Máy tính:'), FHostInfo, True);
  DrawRow(L('Processor:', 'Bộ xử lý:'), FCpuInfo, False);
  DrawRow(L('Memory:', 'Bộ nhớ:'), FRamInfo + '  ·  Up ' + FUptimeInfo, False);

  Y := Y + 6;
  C.Font.Name := 'Segoe UI';
  C.Font.Size := 8;
  C.Font.Bold := False;
  C.Font.Color := RGB(100, 116, 139);
  C.TextRect(LabelX, Y, ValR, H - 8,
    L('Features: Live Win64 telemetry, direct-canvas charts, TCP/UDP viewer, SCM control & lazy tabs.',
    'Tính năng: Telemetry Win64 sống, biểu đồ Canvas trực tiếp, kết nối TCP/UDP, điều khiển SCM & tab tải lười.'),
    DT_LEFT or DT_WORDBREAK);
end;

procedure TAboutDialog.HandleCloseClick(Sender: TObject);
begin
  ModalResult := mrOk;
  Close();
end;

procedure TAboutDialog.HandleKeyDown(Sender: TObject; var Key: UInt16; Shift: TShiftState);
begin
  if Key = VK_ESCAPE then
  begin
    Key := 0;
    HandleCloseClick(Self);
  end;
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
    0: Result := L('Process Name', 'Tên Tiến Trình');
    1: Result := L('PID', 'Mã PID');
    2: Result := L('Status', 'Trạng Thái');
    3: Result := L('CPU %', 'CPU %');
    4: Result := L('Memory (Private)', 'Bộ nhớ (Riêng)');
    5: Result := L('Disk I/O', 'Ổ Cứng I/O');
    6: Result := L('Threads', 'Luồng');
    7: Result := L('Handles', 'Đề mục');
    8: Result := L('Arch', 'Kiến trúc');
    9: Result := L('Priority', 'Độ ưu tiên');
    10: Result := L('Uptime', 'Thời gian chạy');
    11: Result := L('Session', 'Phiên');
    12: Result := L('Image Path', 'Đường dẫn Ảnh');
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
  Caption := L('Task Manager — Blaise Pascal (Win64)',
    'Quản lý Tác vụ — Blaise Pascal (Win64)');
  Width := 1120;
  Height := 690;
  Constraints.MinWidth := 920;
  Constraints.MinHeight := 560;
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
  FGroupByKind := False;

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
  FMnuCtxPin := FProcMenu.AddItem(L('&Pin / Unpin to top', '&Ghim / Bỏ ghim lên đầu'), @Self.HandlePinToggleClick);
  FMnuCtxKillLock := FProcMenu.AddItem(L('Find &file lock', 'Tìm ứng dụng đang &khóa tệp'), @Self.HandleKillLockClick);
  FProcMenu.AddItem(L('&Open File Location', '&Mở vị trí tệp'), @Self.HandleOpenLocClick);
  FProcMenu.AddSeparator();
  FProcMenu.AddItem(L('&Refresh Now (F5)', '&Làm mới ngay (F5)'), @Self.HandleRefreshNow);
end;

procedure TTaskMgrForm.RefreshUI;
begin
  { Rebuild menus safely (detach old menu from window handle first) }
  if Self.Menu <> nil then
    Self.Menu := nil;
  if FProcMenu <> nil then
  begin
    FProcMenu.Free();
    FProcMenu := nil;
  end;
  BuildMenus();
  Self.Menu := FMenu;
  if HandleNeeded() <> nil then
    DrawMenuBar(HandleNeeded());

  { Update window & tab captions IN-PLACE (keeps active tab, filters & state intact!) }
  Self.Caption := L('Task Manager — Blaise Pascal (Win64)', 'Quản lý Tác vụ — Blaise Pascal (Win64)');
  if FTabProcs <> nil then FTabProcs.Caption := L('Processes', 'Tiến Trình');
  if FTabPerf <> nil then FTabPerf.Caption := L('Performance', 'Hiệu Suất');
  if FTabNet <> nil then FTabNet.Caption := L('Network', 'Mạng');
  if FTabServices <> nil then FTabServices.Caption := L('Services', 'Dịch Vụ');
  if FTabStartup <> nil then FTabStartup.Caption := L('Startup', 'Khởi động Tự Động');
  if FTabDisk <> nil then FTabDisk.Caption := L('Storage & Files', 'Tệp & Đĩa');

  { Tab 1: Processes }
  if FLblSearch <> nil then FLblSearch.Caption := L('Filter:', 'Lọc:');
  if FChkGroup <> nil then FChkGroup.Caption := L('Group', 'Nhóm');
  PopulatePriorityCombo();
  if FBtnSetPri <> nil then FBtnSetPri.Hint := L('Set priority', 'Đặt độ ưu tiên');
  if FBtnSuspend <> nil then FBtnSuspend.Hint := L('Suspend / Resume', 'Tạm hoãn / Tiếp tục');
  if FBtnPin <> nil then FBtnPin.Hint := L('Pin / Unpin', 'Ghim / Bỏ ghim');
  if FBtnKillLock <> nil then FBtnKillLock.Hint := L('Find file lock', 'Tìm ứng dụng khóa tệp');
  if FBtnOpenLoc <> nil then FBtnOpenLoc.Hint := L('Open file location', 'Mở vị trí tệp');
  if FBtnExport <> nil then FBtnExport.Hint := L('Export processes CSV', 'Xuất danh sách tiến trình CSV');
  if FBtnRefresh <> nil then FBtnRefresh.Hint := L('Refresh now (F5)', 'Làm mới ngay (F5)');
  if FBtnEndTree <> nil then FBtnEndTree.Hint := L('End process tree', 'Kết thúc cây tiến trình');
  if FBtnEndTask <> nil then FBtnEndTask.Hint := L('End selected task', 'Kết thúc tác vụ đã chọn');
  if FLvProcs <> nil then
  begin
    Self.PopupMenu := FProcMenu;
    UpdateProcColumnHeaders();
  end;

  { Tab 2: Performance }
  if FLblCpuHead <> nil then FLblCpuHead.Caption := L('CPU Utilization (60s)', 'Mức Sử Dụng CPU (60s)');
  if FLblMemHead <> nil then FLblMemHead.Caption := L('Physical Memory (60s)', 'Bộ nhớ Vật Lý (60s)');
  if FLblIoHead <> nil then FLblIoHead.Caption := L('Disk I/O Activity (60s)', 'Hoạt động Ổ Cứng I/O (60s)');
  if FLblNetHead <> nil then FLblNetHead.Caption := L('Network Throughput (60s)', 'Lưu lượng Mạng (60s)');
  if FPbCpu <> nil then FPbCpu.Invalidate();
  if FPbMem <> nil then FPbMem.Invalidate();
  if FPbIo <> nil then FPbIo.Invalidate();
  if FPbNet <> nil then FPbNet.Invalidate();
  if FPbPerfSummary <> nil then FPbPerfSummary.Invalidate();

  { Tab 3: Network }
  if FNetTab <> nil then
    FNetTab.ApplyLanguage();

  { Tab 4: Services }
  if FLblSvcSearch <> nil then FLblSvcSearch.Caption := L('Filter:', 'Lọc:');
  if FChkRunningOnly <> nil then FChkRunningOnly.Caption := L('Running Only', 'Chỉ Đang Chạy');
  if FBtnSvcStart <> nil then FBtnSvcStart.Caption := L('Start', 'Khởi động');
  if FBtnSvcStop <> nil then FBtnSvcStop.Caption := L('Stop', 'Dừng');
  if FBtnSvcRestart <> nil then FBtnSvcRestart.Caption := L('Restart', 'Khởi động lại');
  if FBtnRefreshSvc <> nil then FBtnRefreshSvc.Caption := L('Reload SCM', 'Tải lại SCM');
  if FLvServices <> nil then
  begin
    FLvServices.SetColumnCaption(0, L('Service Name', 'Tên Dịch Vụ'));
    FLvServices.SetColumnCaption(1, L('Display Name', 'Tên Hiển Thị'));
    FLvServices.SetColumnCaption(2, L('Status', 'Trạng Thái'));
    FLvServices.SetColumnCaption(3, L('PID', 'Mã PID'));
  end;

  { Tab 5: Startup }
  if FLblStartupHead <> nil then
    FLblStartupHead.Caption := L('Windows Startup Entries (HKCU / HKLM Run)',
      'Các mục Khởi động Windows (HKCU / HKLM Run)');
  if FBtnStartupLoc <> nil then FBtnStartupLoc.Caption := L('Open Location', 'Mở Vị trí');
  if FBtnStartupReload <> nil then FBtnStartupReload.Caption := L('Reload', 'Tải lại');
  if FLvStartup <> nil then
  begin
    FLvStartup.SetColumnCaption(0, L('Entry Name', 'Tên mục'));
    FLvStartup.SetColumnCaption(1, L('Registry Hive', 'Hive Registry'));
    FLvStartup.SetColumnCaption(2, L('Command Line', 'Dòng lệnh'));
  end;

  { Tab 6: Storage & Files }
  if FDiskTab <> nil then
    FDiskTab.ApplyLanguage();

  RefreshTelemetry();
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
  FTopBar.Height := 48;

  FLblSearch := TLabel.Create(Self);
  FLblSearch.Parent := FTopBar;
  FLblSearch.SetBounds(10, 15, 42, 20);
  FLblSearch.Caption := L('Filter:', 'Lọc:');

  FEdtFilter := TEdit.Create(Self);
  FEdtFilter.Parent := FTopBar;
  FEdtFilter.SetBounds(52, 12, 150, 24);
  FEdtFilter.OnChange := @Self.HandleFilterChange;

  FCmbPri := TComboBox.Create(Self);
  FCmbPri.Parent := FTopBar;
  FCmbPri.Style := csDropDownList;
  FCmbPri.SetBounds(212, 12, 134, 24);
  PopulatePriorityCombo();

  { Load 16x16 Tabler MIT icons for ListView process kinds (101..104) }
  FProcIcons := TImageList.Create(Self);
  for I := 101 to 104 do
  begin
    HIcon := LoadResIcon(UInt16(I));
    if HIcon <> nil then
      FProcIcons.AddIcon(HIcon)
    else
      FProcIcons.AddIcon(LoadIconW(nil, UInt64(IDI_APPLICATION)));
  end;

  { All process-tab buttons are roomy 38x34 with crisp 24x24 Tabler icons & tooltips }
  FBtnSetPri := TIconButton.Create(Self);
  FBtnSetPri.Parent := FTopBar;
  FBtnSetPri.SetBounds(354, 7, 38, 34);
  FBtnSetPri.Caption := '';
  FBtnSetPri.IconResId := 105;
  FBtnSetPri.Hint := L('Set priority', 'Đặt độ ưu tiên');
  FBtnSetPri.ShowHint := True;
  FBtnSetPri.Cursor := crHandPoint;
  FBtnSetPri.OnClick := @Self.HandleSetPriClick;

  FBtnSuspend := TIconButton.Create(Self);
  FBtnSuspend.Parent := FTopBar;
  FBtnSuspend.SetBounds(398, 7, 38, 34);
  FBtnSuspend.Caption := '';
  FBtnSuspend.IconResId := 106;
  FBtnSuspend.Hint := L('Suspend / Resume', 'Tạm hoãn / Tiếp tục');
  FBtnSuspend.ShowHint := True;
  FBtnSuspend.Cursor := crHandPoint;
  FBtnSuspend.OnClick := @Self.HandleSuspendToggleClick;

  FBtnPin := TIconButton.Create(Self);
  FBtnPin.Parent := FTopBar;
  FBtnPin.SetBounds(442, 7, 38, 34);
  FBtnPin.Caption := '';
  FBtnPin.IconResId := 107;
  FBtnPin.Hint := L('Pin / Unpin to top', 'Ghim / Bỏ ghim lên đầu');
  FBtnPin.ShowHint := True;
  FBtnPin.Cursor := crHandPoint;
  FBtnPin.OnClick := @Self.HandlePinToggleClick;

  FBtnKillLock := TIconButton.Create(Self);
  FBtnKillLock.Parent := FTopBar;
  FBtnKillLock.SetBounds(486, 7, 38, 34);
  FBtnKillLock.Caption := '';
  FBtnKillLock.IconResId := 108;
  FBtnKillLock.Hint := L('Find file lock', 'Tìm ứng dụng khóa tệp');
  FBtnKillLock.ShowHint := True;
  FBtnKillLock.Cursor := crHandPoint;
  FBtnKillLock.OnClick := @Self.HandleKillLockClick;

  FBtnOpenLoc := TIconButton.Create(Self);
  FBtnOpenLoc.Parent := FTopBar;
  FBtnOpenLoc.SetBounds(530, 7, 38, 34);
  FBtnOpenLoc.Caption := '';
  FBtnOpenLoc.IconResId := 109;
  FBtnOpenLoc.Hint := L('Open file location', 'Mở vị trí tệp');
  FBtnOpenLoc.ShowHint := True;
  FBtnOpenLoc.Cursor := crHandPoint;
  FBtnOpenLoc.OnClick := @Self.HandleOpenLocClick;

  FBtnExport := TIconButton.Create(Self);
  FBtnExport.Parent := FTopBar;
  FBtnExport.SetBounds(574, 7, 38, 34);
  FBtnExport.Caption := '';
  FBtnExport.IconResId := 110;
  FBtnExport.Hint := L('Export processes CSV', 'Xuất danh sách tiến trình CSV');
  FBtnExport.ShowHint := True;
  FBtnExport.Cursor := crHandPoint;
  FBtnExport.OnClick := @Self.HandleExportClick;

  FBtnRefresh := TIconButton.Create(Self);
  FBtnRefresh.Parent := FTopBar;
  FBtnRefresh.SetBounds(618, 7, 38, 34);
  FBtnRefresh.Caption := '';
  FBtnRefresh.IconResId := 111;
  FBtnRefresh.Hint := L('Refresh now (F5)', 'Làm mới ngay (F5)');
  FBtnRefresh.ShowHint := True;
  FBtnRefresh.Cursor := crHandPoint;
  FBtnRefresh.OnClick := @Self.HandleRefreshNow;

  FBtnEndTree := TIconButton.Create(Self);
  FBtnEndTree.Parent := FTopBar;
  FBtnEndTree.SetBounds(662, 7, 38, 34);
  FBtnEndTree.Caption := '';
  FBtnEndTree.IconResId := 112;
  FBtnEndTree.Hint := L('End process tree', 'Kết thúc cây tiến trình');
  FBtnEndTree.ShowHint := True;
  FBtnEndTree.Cursor := crHandPoint;
  FBtnEndTree.OnClick := @Self.HandleEndTreeClick;

  FBtnEndTask := TIconButton.Create(Self);
  FBtnEndTask.Parent := FTopBar;
  FBtnEndTask.SetBounds(706, 7, 38, 34);
  FBtnEndTask.Caption := '';
  FBtnEndTask.IconResId := 113;
  FBtnEndTask.Hint := L('End selected task', 'Kết thúc tác vụ đã chọn');
  FBtnEndTask.ShowHint := True;
  FBtnEndTask.Cursor := crHandPoint;
  FBtnEndTask.OnClick := @Self.HandleEndTaskClick;

  FChkGroup := TCheckBox.Create(Self);
  FChkGroup.Parent := FTopBar;
  FChkGroup.SetBounds(758, 13, 88, 22);
  FChkGroup.Caption := L('Group', 'Nhóm');
  FChkGroup.Checked := False;
  FChkGroup.OnClick := @Self.HandleGroupToggle;

  FLvProcs := TListView.Create(Self);
  FLvProcs.Parent := FTabProcs;
  FLvProcs.Align := alClient;
  Self.PopupMenu := FProcMenu;
  FLvProcs.OnColumnClick := @Self.HandleProcColClick;
  FLvProcs.OnSelectItem := @Self.HandleProcSelect;
  FLvProcs.AddColumn(0, L('Process Name', 'Tên Tiến Trình'), 185);
  FLvProcs.AddColumn(1, L('PID', 'Mã PID'), 60);
  FLvProcs.AddColumn(2, L('Status', 'Trạng Thái'), 82);
  FLvProcs.AddColumn(3, L('CPU %', 'CPU %'), 62);
  FLvProcs.AddColumn(4, L('Memory (Private)', 'Bộ nhớ (Riêng)'), 106);
  FLvProcs.AddColumn(5, L('Disk I/O', 'Ổ Cứng I/O'), 80);
  FLvProcs.AddColumn(6, L('Threads', 'Luồng'), 58);
  FLvProcs.AddColumn(7, L('Handles', 'Đề mục'), 62);
  FLvProcs.AddColumn(8, L('Arch', 'Kiến trúc'), 54);
  FLvProcs.AddColumn(9, L('Priority', 'Độ ưu tiên'), 88);
  FLvProcs.AddColumn(10, L('Uptime', 'Thời gian chạy'), 92);
  FLvProcs.AddColumn(11, L('Session', 'Phiên'), 54);
  FLvProcs.AddColumn(12, L('Image Path', 'Đường dẫn Ảnh'), 220);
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

  FPbPerfSummary := TPaintBox.Create(Self);
  FPbPerfSummary.Parent := FTabPerf;
  FPbPerfSummary.OnPaint := @Self.HandlePaintPerfSummary;

  { === TAB 3: NETWORK CONNECTIONS (isolated unit) === }
  FTabNet := FTabs.AddPage(L('Network', 'Mạng'));
  FNetTab := TNetworkTab.Create(Self, FTabNet);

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

  { === TAB 6: STORAGE & FILES (Lazy-loaded, isolated unit) === }
  FTabDisk := FTabs.AddPage(L('Storage & Files', 'Tệp & Đĩa'));
  FDiskTab := TDiskTab.Create(FTabDisk);
end;

procedure TTaskMgrForm.PopulatePriorityCombo;
var
  PrevIdx: Int32;
begin
  if FCmbPri = nil then Exit;
  PrevIdx := FCmbPri.ItemIndex;
  if PrevIdx < 0 then PrevIdx := 0;
  FCmbPri.Items.Clear();
  FCmbPri.Items.Add(L('Normal', 'Bình thường'));
  FCmbPri.Items.Add(L('Below Normal', 'Dưới BT'));
  FCmbPri.Items.Add(L('Above Normal', 'Trên BT'));
  FCmbPri.Items.Add(L('High', 'Cao'));
  FCmbPri.Items.Add(L('Idle', 'Thấp'));
  if PrevIdx < FCmbPri.Items.Count() then
    FCmbPri.ItemIndex := PrevIdx
  else
    FCmbPri.ItemIndex := 0;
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
  StatsH := 128;
  ChartH := (CH - StatsH - 74) div 2;
  if ChartH < 95 then ChartH := 95;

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
  FPbPerfSummary.SetBounds(16, StatsY, CW - 32, StatsH);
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
  SortProcesses(FAllProcs, FSortCol, FSortAsc, FPinnedCache, FGroupByKind);

  PushHistory(FSnap.CpuPercent, FSnap.CpuKernelPercent, FSnap.MemLoadPercent,
    Int32(IoKBps), Int32(FSnap.NetRecvKBps), Int32(FSnap.NetSendKBps));

  ActiveTab := FTabs.ActivePageIndex;
  if ActiveTab = 0 then
    RefreshProcessListView()
  else if (ActiveTab = 2) and (FNetTab <> nil) then
    FNetTab.Refresh(False)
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

    FPbCpu.Invalidate();
    FPbMem.Invalidate();
    FPbIo.Invalidate();
    FPbNet.Invalidate();
    FPbPerfSummary.Invalidate();
  end;

  FStatus.SetPanelText(0, L('Processes: ', 'Tiến trình: ') + IntToStrTiny(Int64(Length(FAllProcs))));
  FStatus.SetPanelText(1, 'CPU: ' + IntToStrTiny(FSnap.CpuPercent) + '% (K:' +
    IntToStrTiny(FSnap.CpuKernelPercent) + '% U:' + IntToStrTiny(FSnap.CpuUserPercent) + '%)');
  FStatus.SetPanelText(2, 'RAM: ' + IntToStrTiny(FSnap.MemLoadPercent) + '% (' +
    IntToStrTiny(Int64(FSnap.UsedPhysMB)) + '/' + IntToStrTiny(Int64(FSnap.TotalPhysMB)) + ' MB)');
  FStatus.SetPanelText(3, 'I/O: ' + FmtRateKBps(FSnap.IoTotalKBps) + ' | ' + L('Net: ', 'Mạng: ') +
    FmtRateKBps(FSnap.NetRecvKBps + FSnap.NetSendKBps) + ' | ' + L('Up ', 'Chạy ') + FormatUptime(FSnap.UptimeSec));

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
    if FGroupByKind and (not RowData.Pinned) then
      RowData.Cols[0] := ProcKindLabel(RowData.Kind) + ' ' + FAllProcs[I].Name
    else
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
    if FAllProcs[I].HasStartTime then
      RowData.Cols[10] := FormatUptime(FAllProcs[I].UptimeSec)
    else
      RowData.Cols[10] := '—';
    RowData.Cols[11] := IntToStrTiny(Int64(FAllProcs[I].SessionId));
    RowData.Cols[12] := FAllProcs[I].ExePath;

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
    FPbPerfSummary.Invalidate();
  end
  else if ATabIdx = 2 then
  begin
    if FNetTab <> nil then FNetTab.Refresh(False);
    _MemTrimCaches();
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
    if FDiskTab <> nil then
      FDiskTab.EnsureLoaded();
    _MemTrimCaches();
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
  if FDiskTab <> nil then
    FDiskTab.Layout();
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

procedure TTaskMgrForm.HandleGroupToggle(Sender: TObject);
begin
  FGroupByKind := (FChkGroup <> nil) and FChkGroup.Checked;
  SortProcesses(FAllProcs, FSortCol, FSortAsc, FPinnedCache, FGroupByKind);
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
    FSortAsc := (AColIndex = 0) or (AColIndex = 1) or (AColIndex = 11) or (AColIndex = 12);
  end;
  UpdateProcColumnHeaders();
  SortProcesses(FAllProcs, FSortCol, FSortAsc, FPinnedCache, FGroupByKind);
  RefreshProcessListView();
end;

procedure TTaskMgrForm.HandleProcSelect(Sender: TObject);
var
  Pid: UInt32;
  PName, PPath: string;
  IsSusp: Boolean;
begin
  Pid := GetSelectedPid(PName, PPath, IsSusp);
  if (Pid > 0) and (FBtnSuspend <> nil) then
  begin
    if IsSusp then FBtnSuspend.Hint := L('Resume process', 'Tiếp tục tiến trình')
    else FBtnSuspend.Hint := L('Suspend process', 'Tạm hoãn tiến trình');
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
    ShowMessage(L('Select a process first.', 'Hãy chọn một tiến trình trước.'));
    Exit;
  end;
  if Pid = GetCurrentProcessId() then
  begin
    ShowMessage(L('Refusing to terminate Task Manager itself.', 'Không được kết thúc chính Quản lý Tác vụ.'));
    Exit;
  end;
  if MessageDlg(L('Terminate process "', 'Kết thúc tiến trình "') + PName +
    '" (PID ' + IntToStrTiny(Int64(Pid)) + ')?',
    mtConfirmation, [mbYes, mbNo]) = mrYes then
  begin
    if TerminatePid(Pid) then
    begin
      MarkPidSuspended(Pid, False);
      RefreshTelemetry();
    end
    else
      ShowMessage(L('Unable to terminate PID ', 'Không thể kết thúc PID ') + IntToStrTiny(Int64(Pid)) +
        L(' (access denied or exited).', ' (bị từ chối quyền hoặc đã thoát).'));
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
    ShowMessage(L('Select a process first.', 'Hãy chọn một tiến trình trước.'));
    Exit;
  end;
  if Pid = GetCurrentProcessId() then
  begin
    ShowMessage(L('Refusing to terminate Task Manager process tree.', 'Không được kết thúc cây tiến trình Quản lý Tác vụ.'));
    Exit;
  end;
  if MessageDlg(L('Terminate "', 'Kết thúc "') + PName + '" (PID ' + IntToStrTiny(Int64(Pid)) +
    L(') and all child processes?', ') và tất cả tiến trình con?'),
    mtConfirmation, [mbYes, mbNo]) = mrYes then
  begin
    Killed := TerminateProcessTree(Pid, FAllProcs);
    if Killed > 0 then
    begin
      FStatus.SetPanelText(3, L('Ended ', 'Đã kết thúc ') + IntToStrTiny(Killed) + L(' process(es)', ' tiến trình'));
      RefreshTelemetry();
    end
    else
      ShowMessage(L('Unable to terminate process tree (access denied or exited).',
        'Không thể kết thúc cây tiến trình (bị từ chối quyền hoặc đã thoát).'));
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
    ShowMessage(L('Select a process first.', 'Hãy chọn một tiến trình trước.'));
    Exit;
  end;
  if Pid = GetCurrentProcessId() then
  begin
    ShowMessage(L('Refusing to suspend Task Manager itself.', 'Không được tạm hoãn chính Quản lý Tác vụ.'));
    Exit;
  end;
  WantSusp := not IsSusp;
  if SuspendResumePid(Pid, WantSusp) then
  begin
    MarkPidSuspended(Pid, WantSusp);
    if WantSusp then FBtnSuspend.Hint := L('Resume process', 'Tiếp tục tiến trình')
    else FBtnSuspend.Hint := L('Suspend process', 'Tạm hoãn tiến trình');
    RefreshTelemetry();
  end
  else
    ShowMessage(L('Could not suspend/resume PID ', 'Không thể tạm hoãn/tiếp tục PID ') +
      IntToStrTiny(Int64(Pid)) + L(' (requires privileges).', ' (cần quyền cao hơn).'));
end;

procedure TTaskMgrForm.HandleSetPriClick(Sender: TObject);
var
  Pid, Pri: UInt32;
  PName, PPath: string;
  IsSusp: Boolean;
begin
  Pid := GetSelectedPid(PName, PPath, IsSusp);
  if Pid = 0 then
  begin
    ShowMessage(L('Select a process first.', 'Hãy chọn một tiến trình trước.'));
    Exit;
  end;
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
    ShowMessage(L('Could not change priority (requires sufficient privileges).',
      'Không thể thay đổi độ ưu tiên (cần quyền quản trị).'));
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
    ShowMessage(L('Executable path unavailable for selected process.',
      'Không có đường dẫn tệp thực thi cho tiến trình đã chọn.'));
    Exit;
  end;
  WOp := Utf8ToWide('open');
  WExe := Utf8ToWide('explorer.exe');
  WArg := Utf8ToWide('/select,"' + PPath + '"');
  ShellExecuteW(HandleNeeded(), WidePtr(WOp), WidePtr(WExe), WidePtr(WArg), nil, SW_SHOWNORMAL);
end;

procedure TTaskMgrForm.HandleExportClick(Sender: TObject);
var
  Dlg: TSaveDialog;
begin
  Dlg := TSaveDialog.Create(Self);
  try
    Dlg.Title := L('Export Process Snapshot CSV', 'Xuất danh sách tiến trình CSV');
    Dlg.Filter := L('CSV Files (*.csv)|*.csv|All Files (*.*)|*.*', 'Tệp CSV (*.csv)|*.csv|Tất cả (*.*)|*.*');
    Dlg.DefaultExt := 'csv';
    Dlg.FileName := 'processes.csv';
    if Dlg.Execute() then
    begin
      if ExportProcsCsv(Dlg.FileName) then
        FStatus.SetPanelText(3, L('Exported CSV OK', 'Đã xuất CSV thành công'))
      else
        ShowMessage(L('Failed to write CSV file.', 'Không thể ghi tệp CSV.'));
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
  _MemTrimCaches();
end;

procedure TTaskMgrForm.HandleTrimMemClick(Sender: TObject);
var
  WsKB, PrivKB: UInt64;
begin
  _MemTrimCaches();
  GetSelfMemoryKB(WsKB, PrivKB);
  FStatus.SetPanelText(3, L('Caches trimmed | Self Private: ', 'Đã dọn cache | Bộ nhớ riêng: ') + FmtMemKB(PrivKB));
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
    ShowMessage(L('Select a service first.', 'Hãy chọn một dịch vụ trước.'));
    Exit;
  end;
  SvcName := FShownSvcNames[Idx];
  if ControlServiceByName(SvcName, True) then
    RefreshServicesListView(True)
  else
    ShowMessage(L('Unable to start service "', 'Không thể khởi động dịch vụ "') + SvcName +
      L('" (requires Administrator privileges).', '" (cần quyền Quản trị).'));
end;

procedure TTaskMgrForm.HandleSvcStopClick(Sender: TObject);
var
  Idx: Int32;
  SvcName: string;
begin
  Idx := FLvServices.SelectedIndex;
  if (Idx < 0) or (Idx >= Length(FShownSvcNames)) then
  begin
    ShowMessage(L('Select a service first.', 'Hãy chọn một dịch vụ trước.'));
    Exit;
  end;
  SvcName := FShownSvcNames[Idx];
  if ControlServiceByName(SvcName, False) then
    RefreshServicesListView(True)
  else
    ShowMessage(L('Unable to stop service "', 'Không thể dừng dịch vụ "') + SvcName +
      L('" (requires Administrator privileges).', '" (cần quyền Quản trị).'));
end;

procedure TTaskMgrForm.HandleSvcRestartClick(Sender: TObject);
var
  Idx: Int32;
  SvcName: string;
begin
  Idx := FLvServices.SelectedIndex;
  if (Idx < 0) or (Idx >= Length(FShownSvcNames)) then
  begin
    ShowMessage(L('Select a service first.', 'Hãy chọn một dịch vụ trước.'));
    Exit;
  end;
  SvcName := FShownSvcNames[Idx];
  ControlServiceByName(SvcName, False);
  if ControlServiceByName(SvcName, True) then
    RefreshServicesListView(True)
  else
    ShowMessage(L('Restart failed for "', 'Không thể khởi động lại "') + SvcName +
      L('" (may require Administrator or longer stop wait).', '" (cần quyền Quản trị hoặc thời gian chờ).'));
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
    ShowMessage(L('Select a startup entry first.', 'Hãy chọn một mục khởi động trước.'));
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
    L('Green=Total  Orange=Kernel (', 'Xanh=Tổng  Cam=Nhân (') + IntToStrTiny(FSnap.CpuKernelPercent) + '%)');
end;

procedure TTaskMgrForm.HandlePaintMem(Sender: TObject);
var
  EmptyArr: array[0..59] of Int32;
begin
  RenderChart(FPbMem.Canvas, FPbMem.ClientWidth, FPbMem.ClientHeight,
    FMemHist, EmptyArr, FHistCount, 100,
    RGB(56, 189, 248), RGB(12, 74, 110), 0, RGB(14, 165, 233),
    L('Memory: ', 'Bộ nhớ: ') + IntToStrTiny(FSnap.MemLoadPercent) + '%',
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
    L('Disk I/O: ', 'Ổ đĩa I/O: ') + FmtRateKBps(FSnap.IoTotalKBps),
    L('Scale: 0..', 'Thang: 0..') + FmtRateKBps(UInt64(MaxSc)));
end;

procedure TTaskMgrForm.HandlePaintNet(Sender: TObject);
var
  MaxSc: Int32;
begin
  MaxSc := MaxHistScale(FNetRecvHist, FNetSendHist, FHistCount, 128);
  RenderChart(FPbNet.Canvas, FPbNet.ClientWidth, FPbNet.ClientHeight,
    FNetRecvHist, FNetSendHist, FHistCount, MaxSc,
    RGB(250, 204, 21), RGB(66, 32, 6), RGB(56, 189, 248), RGB(234, 179, 8),
    L('Net Down: ', 'Tải xuống: ') + FmtRateKBps(FSnap.NetRecvKBps) + L('  Up: ', '  Tải lên: ') + FmtRateKBps(FSnap.NetSendKBps),
    L('Yellow=Recv  Blue=Send (0..', 'Vàng=Nhận  Xanh=Gửi (0..') + FmtRateKBps(UInt64(MaxSc)) + ')');
end;

procedure TTaskMgrForm.HandlePaintPerfSummary(Sender: TObject);
var
  C: TCanvas;
  W, H, ColW, X1, X2, X3: Int32;
  SelfWsKB, SelfPrivKB: UInt64;

  procedure DrawKV(AX, AY, AColW: Int32; const AKey, AVal: string);
  var
    KeyW: Int32;
  begin
    KeyW := 104;
    if AColW < 220 then KeyW := 86;
    C.Font.Name := 'Segoe UI';
    C.Font.Size := 8;
    C.Font.Bold := False;
    C.Font.Color := RGB(148, 163, 184);
    C.TextRect(AX, AY, AX + KeyW, AY + 18, AKey,
      DT_LEFT or DT_VCENTER or DT_SINGLELINE or DT_END_ELLIPSIS);

    C.Font.Bold := True;
    C.Font.Color := RGB(241, 245, 249);
    C.TextRect(AX + KeyW + 4, AY, AX + AColW - 10, AY + 18, AVal,
      DT_LEFT or DT_VCENTER or DT_SINGLELINE or DT_END_ELLIPSIS);
  end;

  procedure DrawHeader(AX, AColW: Int32; AColor: TColor; const ATitle: string);
  begin
    C.Font.Name := 'Segoe UI';
    C.Font.Size := 8;
    C.Font.Bold := True;
    C.Font.Color := AColor;
    C.TextRect(AX, 8, AX + AColW - 10, 26, ATitle,
      DT_LEFT or DT_VCENTER or DT_SINGLELINE or DT_END_ELLIPSIS);
  end;

begin
  C := FPbPerfSummary.Canvas;
  W := FPbPerfSummary.ClientWidth;
  H := FPbPerfSummary.ClientHeight;
  if (W < 180) or (H < 80) then Exit;

  GetSelfMemoryKB(SelfWsKB, SelfPrivKB);

  { Dark slate overview card matching the 4 live charts }
  C.Brush.Color := RGB(15, 23, 42);
  C.Pen.Width := 1;
  C.Pen.Color := RGB(51, 65, 85);
  C.Rectangle(0, 0, W, H);

  ColW := (W - 24) div 3;
  X1 := 14;
  X2 := X1 + ColW;
  X3 := X2 + ColW;

  { Subtle vertical column separators }
  C.Pen.Color := RGB(30, 41, 59);
  C.MoveTo(X2 - 8, 12);
  C.LineTo(X2 - 8, H - 12);
  C.MoveTo(X3 - 8, 12);
  C.LineTo(X3 - 8, H - 12);

  { Column 1: System & CPU }
  DrawHeader(X1, ColW, RGB(52, 211, 153), L('SYSTEM & PROCESSOR', 'HỆ THỐNG & BỘ XỬ LÝ'));
  DrawKV(X1, 29, ColW, L('Host / OS', 'Máy / HĐH'), FSnap.ComputerName + ' (Win x64)');
  DrawKV(X1, 47, ColW, L('Uptime', 'Thời gian chạy'), FormatUptime(FSnap.UptimeSec));
  DrawKV(X1, 65, ColW, L('CPU Model', 'Tên CPU'), FSnap.CpuBrand);
  DrawKV(X1, 83, ColW, L('Topology', 'Cấu hình'),
    IntToStrTiny(Int64(FSnap.CpuCores)) + ' ' + L('logical @ ', 'luồng @ ') +
    IntToStrTiny(Int64(FSnap.CpuFreqMHz)) + ' MHz');
  DrawKV(X1, 101, ColW, L('CPU Split', 'Phân bổ CPU'),
    L('User ', 'Dùng ') + IntToStrTiny(FSnap.CpuUserPercent) + '% / ' +
    L('Kernel ', 'Nhân ') + IntToStrTiny(FSnap.CpuKernelPercent) + '%');

  { Column 2: Memory & Kernel }
  DrawHeader(X2, ColW, RGB(56, 189, 248), L('MEMORY & KERNEL', 'BỘ NHỚ & NHÂN'));
  DrawKV(X2, 29, ColW, L('Physical RAM', 'RAM vật lý'),
    IntToStrTiny(Int64(FSnap.UsedPhysMB)) + ' / ' + IntToStrTiny(Int64(FSnap.TotalPhysMB)) +
    ' MB (' + IntToStrTiny(FSnap.MemLoadPercent) + '%)');
  DrawKV(X2, 47, ColW, L('Commit Charge', 'Cam kết'),
    IntToStrTiny(Int64(FSnap.CommitUsedMB)) + ' / ' + IntToStrTiny(Int64(FSnap.CommitLimitMB)) + ' MB');
  DrawKV(X2, 65, ColW, L('System Cache', 'Bộ nhớ đệm'),
    IntToStrTiny(Int64(FSnap.SystemCacheMB)) + ' MB');
  DrawKV(X2, 83, ColW, L('Paged Pool', 'Vùng Paged'),
    IntToStrTiny(Int64(FSnap.KernelPagedMB)) + ' MB');
  DrawKV(X2, 101, ColW, L('NonPaged Pool', 'Không trang'),
    IntToStrTiny(Int64(FSnap.KernelNonPagedMB)) + ' MB');

  { Column 3: Resources & I/O }
  DrawHeader(X3, ColW, RGB(250, 204, 21), L('RESOURCES & I/O', 'TÀI NGUYÊN & I/O'));
  DrawKV(X3, 29, ColW, L('Processes', 'Tiến trình'),
    IntToStrTiny(Int64(FSnap.ProcessCount)) + ' (' + IntToStrTiny(Int64(FSnap.ThreadCount)) + ' ' +
    L('threads', 'luồng') + ')');
  DrawKV(X3, 47, ColW, L('Open Handles', 'Số Handle'),
    IntToStrTiny(Int64(FSnap.HandleCount)));
  DrawKV(X3, 65, ColW, L('Disk I/O', 'Ổ đĩa I/O'),
    FmtRateKBps(FSnap.IoTotalKBps));
  DrawKV(X3, 83, ColW, L('Network', 'Mạng'),
    L('Down ', 'Tải ') + FmtRateKBps(FSnap.NetRecvKBps) + ' / ' +
    L('Up ', 'Gửi ') + FmtRateKBps(FSnap.NetSendKBps));
  DrawKV(X3, 101, ColW, L('Self RAM', 'RAM ứng dụng'),
    FmtMemKB(SelfPrivKB) + ' (' + L('WS ', 'WS ') + FmtMemKB(SelfWsKB) + ')');
end;

procedure TTaskMgrForm.HandleRunNewTask(Sender: TObject);
var
  Cmd: string;
begin
  Cmd := 'notepad.exe';
  if InputQuery(L('Create new task', 'Chạy tác vụ mới'),
    L('Type the name of a program or URL:', 'Nhập tên chương trình hoặc địa chỉ URL:'), Cmd) then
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
var
  Dlg: TAboutDialog;
begin
  Dlg := TAboutDialog.CreateForSnapshot(Self, FSnap);
  try
    Dlg.ShowModal();
  finally
    Dlg.Free();
  end;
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
    N := Length(FPinnedCache);
    for I := 0 to N - 1 do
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
begin
  Pid := GetSelectedPid(PName, PPath, IsSusp);
  if Pid = 0 then
  begin
    ShowModalNotice(L('Pin process', 'Ghim tiến trình'), L('Select a process first.', 'Hãy chọn một tiến trình trước.'));
    Exit;
  end;
  NowPinned := not IsPidPinned(Pid);
  MarkPidPinned(Pid, NowPinned);
  SortProcesses(FAllProcs, FSortCol, FSortAsc, FPinnedCache, FGroupByKind);
  RefreshProcessListView();
  if NowPinned then
    ShowModalNotice(L('Pinned', 'Đã ghim'), PName + ' (PID ' + IntToStrTiny(Int64(Pid)) +
      L(') pinned to top.', ') đã ghim lên đầu danh sách.'))
  else
    ShowModalNotice(L('Unpinned', 'Đã bỏ ghim'), PName + L(' unpinned.', ' đã bỏ ghim.'));
end;

procedure TTaskMgrForm.HandleKillLockClick(Sender: TObject);
var
  Pid: UInt32;
  PName, PPath, Msg: string;
  IsSusp: Boolean;
  Locks: TFileLockList;
  N, I: Int32;
begin
  Pid := GetSelectedPid(PName, PPath, IsSusp);
  if Pid = 0 then
  begin
    ShowModalNotice(L('File lock finder', 'Tìm ứng dụng khóa tệp'),
      L('Select a process first.', 'Hãy chọn một tiến trình trước.'));
    Exit;
  end;
  if PPath = '' then
  begin
    ShowModalNotice(L('File lock finder', 'Tìm ứng dụng khóa tệp'),
      L('No executable path available for selected process.', 'Không có đường dẫn tệp thực thi cho tiến trình đã chọn.'));
    Exit;
  end;
  N := FindFileLocks(PPath, Locks);
  if N = 0 then
    ShowModalNotice(L('File lock finder', 'Tìm ứng dụng khóa tệp'),
      L('No file locks found on "', 'Không phát hiện tiến trình khóa tệp "') + PPath + '".')
  else
  begin
    Msg := IntToStrTiny(N) + L(' lock(s) found on "', ' tiến trình đang khóa "') + PPath + '":' + #10;
    for I := 0 to Length(Locks) - 1 do
      Msg := Msg + '- ' + Locks[I].ProcessName + ' (PID ' + IntToStrTiny(Int64(Locks[I].Pid)) + ')' + #10;
    ShowModalNotice(L('File lock finder', 'Tìm ứng dụng khóa tệp'), Msg);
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
  AboutDlg: TAboutDialog;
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

  { Verify Pin-to-top moves SelfPid to row 0 regardless of sort order }
  MarkPidPinned(SelfPid, True);
  SortProcesses(FAllProcs, FSortCol, FSortAsc, FPinnedCache, FGroupByKind);
  RefreshProcessListView();
  if (Length(FShownRows) < 1) or (FShownRows[0].Pid <> SelfPid) then Exit(False);
  MarkPidPinned(SelfPid, False);

  { Verify Group-by-kind toggle works cleanly }
  FGroupByKind := True;
  SortProcesses(FAllProcs, FSortCol, FSortAsc, FPinnedCache, FGroupByKind);
  RefreshProcessListView();
  FGroupByKind := False;
  SortProcesses(FAllProcs, FSortCol, FSortAsc, FPinnedCache, FGroupByKind);

  { Exercise tab switching: Performance -> Network -> Services -> Startup -> Storage -> Processes }
  FTabs.ActivePageIndex := 1;
  EnsureTabDataLoaded(1);
  if FPbPerfSummary = nil then Exit(False);
  RefreshTelemetry();
  FTabs.ActivePageIndex := 2;
  EnsureTabDataLoaded(2);
  if FNetTab = nil then Exit(False);
  FNetTab.Refresh(True);
  FTabs.ActivePageIndex := 3;
  EnsureTabDataLoaded(3);
  if (not FServicesLoaded) or (FLvServices.ItemCount < 5) then Exit(False);
  FTabs.ActivePageIndex := 4;
  EnsureTabDataLoaded(4);
  FTabs.ActivePageIndex := 5;
  EnsureTabDataLoaded(5);
  if (FDiskTab = nil) or (not FDiskTab.Loaded) or (FDiskTab.DriveCount < 1) then Exit(False);

  { Verify in-place EN/VI language switching updates all 6 tabs + priority combo }
  SetLang(liEnglish);
  RefreshUI();
  if (FTabPerf.Caption <> 'Performance') or (FTabNet.Caption <> 'Network') or
    (FTabServices.Caption <> 'Services') or (FTabStartup.Caption <> 'Startup') or
    (FTabDisk.Caption <> 'Storage & Files') or (FCmbPri.Items[0] <> 'Normal') then Exit(False);
  SetLang(liVietnamese);
  RefreshUI();
  if (FTabPerf.Caption <> 'Hiệu Suất') or (FTabNet.Caption <> 'Mạng') or
    (FTabServices.Caption <> 'Dịch Vụ') or (FTabStartup.Caption <> 'Khởi động Tự Động') or
    (FTabDisk.Caption <> 'Tệp & Đĩa') or (FCmbPri.Items[0] <> 'Bình thường') then Exit(False);
  FTabs.ActivePageIndex := 0;

  { Verify About dialog creation/destruction (without blocking ShowModal) }
  AboutDlg := TAboutDialog.CreateForSnapshot(Self, FSnap);
  AboutDlg.Free();
  AboutDlg := nil;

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
