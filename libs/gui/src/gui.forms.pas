{
  GUI Forms - Object Pascal TForm & TApplication
  Per-Monitor V2 HiDPI Scaling, TMainMenu/TPopupMenu integration, Message Loop
}
unit gui.forms;

interface

uses
  SysUtils,
  gui.win32,
  gui.classes,
  gui.graphics,
  gui.controls,
  gui.menus,
  gui.stdctrls,
  gui.buttons;

type
  TFormPosition = (poDesigned, poScreenCenter, poMainFormCenter, poDesktopCenter);
  TFormBorderStyle = (bsSizeable, bsDialog);
  TFormWindowState = (wsNormal, wsMinimized, wsMaximized);
  TPosition = TFormPosition;
  TBorderStyle = TFormBorderStyle;
  TWindowState = TFormWindowState;
  TFormStyle = (fsNormal, fsStayOnTop);
  TDropFilesEvent = gui.controls.TDropFilesEvent;
  TDpiChangedEvent = procedure(Sender: TObject; ANewDpi: UInt32) of object;
  TIdleEvent = procedure(Sender: TObject; var Done: Boolean) of object;
  TExceptionEvent = procedure(Sender: TObject; const AMessage: string) of object;
  TAppHintEvent = procedure(Sender: TObject; const AHint: string) of object;

  TScreen = class
  private
    function GetWidth(): Int32;
    function GetHeight(): Int32;
    function GetPixelsPerInch(): UInt32;
  public
    property Width: Int32 read GetWidth;
    property Height: Int32 read GetHeight;
    property PixelsPerInch: UInt32 read GetPixelsPerInch;
  end;

  TForm = class (TWinControl)
  private
    FPosition: TFormPosition;
    FBorderStyle: TFormBorderStyle;
    FWindowState: TFormWindowState;
    FFormStyle: TFormStyle;
    FKeyPreview: Boolean;
    FAlphaBlend: Boolean;
    FAlphaBlendValue: UInt8;
    FDarkMode: Boolean;
    FModalRunning: Boolean;
    FShownOnce: Boolean;
    FMenu: TMainMenu;
    FPopupMenu: TPopupMenu;
    FOnCreate: TNotifyEvent;
    FOnClose: TNotifyEvent;
    FOnCloseQuery: TCloseQueryEvent;
    FOnDpiChanged: TDpiChangedEvent;
    procedure SetMenu(AValue: TMainMenu);
    procedure SetWindowState(AValue: TFormWindowState);
    procedure SetFormStyle(AValue: TFormStyle);
    procedure SetAlphaBlend(AValue: Boolean);
    procedure SetAlphaBlendValue(AValue: UInt8);
    procedure SyncAlphaBlend;
    procedure SetDarkMode(AValue: Boolean);
    procedure ApplyDarkModeRecursive(ACtrl: TWinControl; AEnable: Boolean);
    procedure ApplyPositionAndClamp;
    function GetPixelsPerInch(): UInt32;
  protected
    procedure GetWindowParams(var AClassName: string; var AExStyle, AStyle: UInt32;
      var AParentHwnd: Pointer); override;
    procedure AfterCreateHandle; override;
    procedure HandleCommand(ANotifyCode: UInt32; ACmdId: UInt32; ALParam: Int64); override;
    procedure HandleContextMenu(AXScreen, AYScreen: Int32); override;
    function HandleCloseQuery(): Boolean; override;
    procedure HandleDestroy; override;
    procedure DoDpiChanged(ANewDpi: UInt32); override;
  public
    constructor Create(AOwner: TComponent); override;
    procedure DoCreate; virtual;
    procedure Show;
    function ShowModal(): Int32;
    procedure Hide;
    procedure Close;
    procedure TriggerMenuCommand(AItem: TMenuItem);
    property Position: TFormPosition read FPosition write FPosition;
    property BorderStyle: TFormBorderStyle read FBorderStyle write FBorderStyle;
    property WindowState: TFormWindowState read FWindowState write SetWindowState;
    property FormStyle: TFormStyle read FFormStyle write SetFormStyle;
    property KeyPreview: Boolean read FKeyPreview write FKeyPreview;
    property AlphaBlend: Boolean read FAlphaBlend write SetAlphaBlend;
    property AlphaBlendValue: UInt8 read FAlphaBlendValue write SetAlphaBlendValue;
    property DarkMode: Boolean read FDarkMode write SetDarkMode;
    property Menu: TMainMenu read FMenu write SetMenu;
    property PopupMenu: TPopupMenu read FPopupMenu write FPopupMenu;
    property PixelsPerInch: UInt32 read GetPixelsPerInch;
    property OnCreate: TNotifyEvent read FOnCreate write FOnCreate;
    property OnClose: TNotifyEvent read FOnClose write FOnClose;
    property OnCloseQuery: TCloseQueryEvent read FOnCloseQuery write FOnCloseQuery;
    property OnDpiChanged: TDpiChangedEvent read FOnDpiChanged write FOnDpiChanged;
  end;

  TFrame = class (TWinControl)
  private
    FOnCreate: TNotifyEvent;
  protected
    procedure GetWindowParams(var AClassName: string; var AExStyle, AStyle: UInt32;
      var AParentHwnd: Pointer); override;
  public
    constructor Create(AOwner: TComponent); override;
    procedure DoCreate; virtual;
    property OnCreate: TNotifyEvent read FOnCreate write FOnCreate;
  end;

  TApplicationEvents = class (TComponent)
  private
    FOnIdle: TIdleEvent;
    FOnException: TExceptionEvent;
    FOnActivate: TNotifyEvent;
    FOnDeactivate: TNotifyEvent;
    FOnMinimize: TNotifyEvent;
    FOnRestore: TNotifyEvent;
    FOnHint: TAppHintEvent;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    property OnIdle: TIdleEvent read FOnIdle write FOnIdle;
    property OnException: TExceptionEvent read FOnException write FOnException;
    property OnActivate: TNotifyEvent read FOnActivate write FOnActivate;
    property OnDeactivate: TNotifyEvent read FOnDeactivate write FOnDeactivate;
    property OnMinimize: TNotifyEvent read FOnMinimize write FOnMinimize;
    property OnRestore: TNotifyEvent read FOnRestore write FOnRestore;
    property OnHint: TAppHintEvent read FOnHint write FOnHint;
  end;

  TAppEventSlot = class
  public
    [Weak] Target: TApplicationEvents;
  end;

  TApplication = class
  private
    FMainForm: TForm;
    FTitle: string;
    FTerminated: Boolean;
    FInitialized: Boolean;
    FEventSlots: array of TAppEventSlot;
    procedure RegisterEvents(AEv: TApplicationEvents);
    procedure UnregisterEvents(AEv: TApplicationEvents);
    function HasIdleHandlers(): Boolean;
    function HasExceptionHandlers(): Boolean;
    procedure DispatchNotifyEvent(AKind: Int32);
  public
    constructor Create;
    destructor Destroy; override;
    procedure Initialize;
    procedure Run;
    procedure Terminate;
    procedure ProcessMessages;
    procedure TriggerIdle;
    procedure HandleException(ASender: TObject; const AMessage: string);
    procedure NotifyHint(const AHint: string);
    function ComCtlMajorVersion(): UInt32;
    function ExeName(): string;
    function MessageBox(const AText, ACaption: string; AFlags: UInt32): Int32;
    property MainForm: TForm read FMainForm write FMainForm;
    property Title: string read FTitle write FTitle;
    property Terminated: Boolean read FTerminated;
  end;

var
  Application: TApplication;
  Screen: TScreen;

function InputQuery(const ACaption, APrompt: string; var AValue: string): Boolean;
function InputBox(const ACaption, APrompt, ADefault: string): string;

implementation

{ TScreen }

function TScreen.GetWidth(): Int32;
begin
  Result := GetSystemMetrics(SM_CXSCREEN);
end;

function TScreen.GetHeight(): Int32;
begin
  Result := GetSystemMetrics(SM_CYSCREEN);
end;

function TScreen.GetPixelsPerInch(): UInt32;
begin
  Result := GetDpiForSystem();
  if Result < 96 then Result := 96;
end;

{ TForm }

constructor TForm.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  Width := 640;
  Height := 480;
  FPosition := poScreenCenter;
  FBorderStyle := bsSizeable;
  FWindowState := wsNormal;
  FFormStyle := fsNormal;
  FKeyPreview := False;
  FAlphaBlend := False;
  FAlphaBlendValue := 255;
  FDarkMode := False;
  FModalRunning := False;
  FShownOnce := False;
  FMenu := nil;
  FPopupMenu := nil;
  HandleNeeded();
  DoCreate();
end;

procedure TForm.DoCreate;
var
  Ev: TNotifyEvent;
begin
  Ev := FOnCreate;
  if Assigned(Ev) then Ev(Self);
end;

procedure TForm.GetWindowParams(var AClassName: string; var AExStyle, AStyle: UInt32;
  var AParentHwnd: Pointer);
begin
  AClassName := 'GuiWindowForm';
  AExStyle := WS_EX_CONTROLPARENT;
  if FBorderStyle = bsDialog then
    AStyle := WS_DIALOGWINDOW or WS_CLIPCHILDREN
  else
    AStyle := WS_OVERLAPPEDWINDOW or WS_CLIPCHILDREN;
  AParentHwnd := nil;
end;

procedure TForm.ApplyPositionAndClamp;
var
  H, OwnerH: Pointer;
  WorkRc, ORect: TRect;
  WorkW, WorkH, MaxW, MaxH, PW, PH, OX, OY, OW, OH: Int32;
begin
  H := HandleNeeded();
  if H = nil then Exit;
  if SystemParametersInfoW(SPI_GETWORKAREA, 0, @WorkRc, 0) = 0 then
  begin
    WorkRc.Left := 0;
    WorkRc.Top := 0;
    WorkRc.Right := GetSystemMetrics(SM_CXSCREEN);
    WorkRc.Bottom := GetSystemMetrics(SM_CYSCREEN);
  end;
  WorkW := WorkRc.Right - WorkRc.Left;
  WorkH := WorkRc.Bottom - WorkRc.Top;
  MaxW := WorkW - 16;
  MaxH := WorkH - 16;
  if MaxW < 320 then MaxW := 320;
  if MaxH < 240 then MaxH := 240;

  PW := ScaleValue(Width);
  PH := ScaleValue(Height);
  if PW > MaxW then PW := MaxW;
  if PH > MaxH then PH := MaxH;

  if (FPosition = poScreenCenter) or (FPosition = poDesktopCenter) then
  begin
    OX := WorkRc.Left + (WorkW - PW) div 2;
    OY := WorkRc.Top + (WorkH - PH) div 2;
  end
  else if FPosition = poMainFormCenter then
  begin
    OwnerH := GetMainFormHwnd();
    if (OwnerH <> nil) and (OwnerH <> H) and (GetWindowRect(OwnerH, @ORect) <> 0) then
    begin
      OW := ORect.Right - ORect.Left;
      OH := ORect.Bottom - ORect.Top;
      OX := ORect.Left + (OW - PW) div 2;
      OY := ORect.Top + (OH - PH) div 2;
    end
    else
    begin
      OX := WorkRc.Left + (WorkW - PW) div 2;
      OY := WorkRc.Top + (WorkH - PH) div 2;
    end;
  end
  else
  begin
    OX := ScaleValue(Left);
    OY := ScaleValue(Top);
  end;

  if OX + PW > WorkRc.Right then OX := WorkRc.Right - PW;
  if OY + PH > WorkRc.Bottom then OY := WorkRc.Bottom - PH;
  if OX < WorkRc.Left then OX := WorkRc.Left;
  if OY < WorkRc.Top then OY := WorkRc.Top;

  SyncLogicalBoundsFromPhysical(OX, OY, PW, PH);
  SetWindowPos(H, nil, OX, OY, PW, PH, SWP_NOZORDER or SWP_NOACTIVATE);
  Realign();
end;

procedure TForm.AfterCreateHandle;
begin
  inherited AfterCreateHandle();
  IncOpenTopLevelForms();
  if GetMainFormHwnd() = nil then
    SetMainFormHwnd(HandleNeeded());
  ApplyPositionAndClamp();
  if FFormStyle = fsStayOnTop then
    SetWindowPos(HandleNeeded(), Pointer(HWND_TOPMOST_VAL), 0, 0, 0, 0,
      SWP_NOMOVE or SWP_NOSIZE or SWP_NOACTIVATE);
  if FMenu <> nil then
    gui.win32.SetMenu(HandleNeeded(), FMenu.Handle);
  SendMessageW(HandleNeeded(), WM_SETICON, ICON_BIG, Int64(LoadAppExeIcon(False)));
  SendMessageW(HandleNeeded(), WM_SETICON, ICON_SMALL, Int64(LoadAppExeIcon(True)));
  SyncAlphaBlend();
  if FDarkMode then
  begin
    ApplyWindowDarkTitleBar(HandleNeeded(), True);
    ApplyDarkModeRecursive(Self, True);
  end;
end;

procedure TForm.DoDpiChanged(ANewDpi: UInt32);
var
  Ev: TDpiChangedEvent;
begin
  Ev := FOnDpiChanged;
  if Assigned(Ev) then Ev(Self, ANewDpi);
end;

procedure TForm.SyncAlphaBlend;
var
  H: Pointer;
  ExS: Int64;
begin
  H := HandleNeeded();
  if H = nil then Exit;
  ExS := GetWindowLongPtrW(H, GWL_EXSTYLE);
  if FAlphaBlend then
  begin
    if (ExS and WS_EX_LAYERED) = 0 then
      SetWindowLongPtrW(H, GWL_EXSTYLE, ExS or WS_EX_LAYERED);
    SetLayeredWindowAttributes(H, 0, FAlphaBlendValue, LWA_ALPHA);
  end
  else if (ExS and WS_EX_LAYERED) <> 0 then
    SetWindowLongPtrW(H, GWL_EXSTYLE, ExS and (not WS_EX_LAYERED));
end;

procedure TForm.SetAlphaBlend(AValue: Boolean);
begin
  FAlphaBlend := AValue;
  SyncAlphaBlend();
end;

procedure TForm.SetAlphaBlendValue(AValue: UInt8);
begin
  FAlphaBlendValue := AValue;
  SyncAlphaBlend();
end;

procedure TForm.ApplyDarkModeRecursive(ACtrl: TWinControl; AEnable: Boolean);
var
  I: Int32;
  Child: TControl;
begin
  if ACtrl = nil then Exit;
  if (ACtrl <> Self) and (ACtrl.Handle <> nil) then
    ApplyControlDarkTheme(ACtrl.Handle, AEnable);
  for I := 0 to ACtrl.ControlCount() - 1 do
  begin
    Child := ACtrl.GetControl(I);
    if Child is TWinControl then
      ApplyDarkModeRecursive(TWinControl(Child), AEnable);
  end;
end;

procedure TForm.SetDarkMode(AValue: Boolean);
var
  H: Pointer;
begin
  FDarkMode := AValue;
  H := HandleNeeded();
  if H = nil then Exit;
  ApplyWindowDarkTitleBar(H, AValue);
  ApplyDarkModeRecursive(Self, AValue);
  Invalidate();
end;

procedure TForm.SetWindowState(AValue: TFormWindowState);
begin
  FWindowState := AValue;
  if HandleNeeded() = nil then Exit;
  case AValue of
    wsMaximized: ShowWindow(HandleNeeded(), SW_MAXIMIZE);
    wsMinimized: ShowWindow(HandleNeeded(), SW_MINIMIZE);
  else
    ShowWindow(HandleNeeded(), SW_RESTORE);
  end;
end;

procedure TForm.SetFormStyle(AValue: TFormStyle);
begin
  FFormStyle := AValue;
  if HandleNeeded() = nil then Exit;
  if AValue = fsStayOnTop then
    SetWindowPos(HandleNeeded(), Pointer(HWND_TOPMOST_VAL), 0, 0, 0, 0,
      SWP_NOMOVE or SWP_NOSIZE or SWP_NOACTIVATE)
  else
    SetWindowPos(HandleNeeded(), Pointer(HWND_NOTOPMOST_VAL), 0, 0, 0, 0,
      SWP_NOMOVE or SWP_NOSIZE or SWP_NOACTIVATE);
end;

function TForm.GetPixelsPerInch(): UInt32;
begin
  Result := CurrentDpi;
end;

procedure TForm.SetMenu(AValue: TMainMenu);
begin
  FMenu := AValue;
  if (AValue <> nil) and (HandleNeeded() <> nil) then
    gui.win32.SetMenu(HandleNeeded(), AValue.Handle);
end;

procedure TForm.HandleCommand(ANotifyCode: UInt32; ACmdId: UInt32; ALParam: Int64);
begin
  if (FMenu <> nil) and FMenu.DispatchCommand(ACmdId) then Exit;
  if (FPopupMenu <> nil) and FPopupMenu.DispatchCommand(ACmdId) then Exit;
end;

procedure TForm.HandleContextMenu(AXScreen, AYScreen: Int32);
var
  PT: TPoint;
begin
  if FPopupMenu = nil then Exit;
  if (AXScreen = -1) and (AYScreen = -1) then
  begin
    PT.X := 16;
    PT.Y := 16;
    ClientToScreen(HandleNeeded(), @PT);
    AXScreen := PT.X;
    AYScreen := PT.Y;
  end;
  FPopupMenu.Popup(HandleNeeded(), AXScreen, AYScreen);
end;

function TForm.HandleCloseQuery(): Boolean;
var
  EvQ: TCloseQueryEvent;
  EvC: TNotifyEvent;
begin
  Result := True;
  EvQ := FOnCloseQuery;
  if Assigned(EvQ) then EvQ(Self, Result);
  if Result and FModalRunning then
  begin
    ModalResult := mrCancel;
    Hide();
    Result := False;
    Exit;
  end;
  if Result then
  begin
    EvC := FOnClose;
    if Assigned(EvC) then EvC(Self);
  end;
end;

procedure TForm.HandleDestroy;
var
  IsMain: Boolean;
begin
  IsMain := (GetMainFormHwnd() = HandleNeeded()) or
    ((Application <> nil) and (Application.FMainForm = Self));
  inherited HandleDestroy();
  DecOpenTopLevelForms();
  if IsMain then
    SetMainFormHwnd(nil);
  if IsMain or (GetOpenTopLevelForms() = 0) then
    PostQuitMessage(0);
end;

procedure TForm.Show;
begin
  if not FShownOnce then
  begin
    FShownOnce := True;
    if FWindowState = wsNormal then
      ApplyPositionAndClamp();
  end;
  case FWindowState of
    wsMaximized: ShowWindow(HandleNeeded(), SW_MAXIMIZE);
    wsMinimized: ShowWindow(HandleNeeded(), SW_MINIMIZE);
  else
    ShowWindow(HandleNeeded(), SW_SHOWNORMAL);
  end;
  UpdateWindow(HandleNeeded());
end;

function TForm.ShowModal(): Int32;
var
  SelfH, OwnerH: Pointer;
  M: TMsg;
begin
  SelfH := HandleNeeded();
  if SelfH = nil then Exit(mrCancel);
  OwnerH := GetMainFormHwnd();
  ModalResult := mrNone;
  FModalRunning := True;
  if (OwnerH <> nil) and (OwnerH <> SelfH) then
    EnableWindow(OwnerH, 0);
  try
    Show();
    while (ModalResult = mrNone) and (not Application.Terminated) and FModalRunning do
    begin
      if GetMessageW(@M, nil, 0, 0) <= 0 then
      begin
        if M.Message = WM_QUIT then
          PostQuitMessage(Int32(M.WParam));
        Break;
      end;
      if (M.Message = WM_MOUSEWHEEL) and DispatchMouseWheelMessage(M) then Continue;
      if IsDialogMessageW(SelfH, @M) = 0 then
      begin
        TranslateMessage(@M);
        DispatchMessageW(@M);
      end;
    end;
  finally
    FModalRunning := False;
    if (OwnerH <> nil) and (OwnerH <> SelfH) then
    begin
      EnableWindow(OwnerH, 1);
      gui.win32.SetFocus(OwnerH);
    end;
    Hide();
  end;
  if ModalResult = mrNone then Result := mrCancel
  else Result := ModalResult;
end;

procedure TForm.Hide;
begin
  if HandleNeeded() <> nil then
    ShowWindow(HandleNeeded(), SW_HIDE);
end;

procedure TForm.Close;
begin
  if HandleNeeded() <> nil then
    PostMessageW(HandleNeeded(), WM_CLOSE, 0, 0);
end;

procedure TForm.TriggerMenuCommand(AItem: TMenuItem);
begin
  if AItem <> nil then
    SendMessageW(HandleNeeded(), WM_COMMAND, UInt64(AItem.CommandId), 0);
end;

{ TFrame }

constructor TFrame.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  Width := 320;
  Height := 240;
  Color := clBtnFace;
  DoCreate();
end;

procedure TFrame.GetWindowParams(var AClassName: string; var AExStyle, AStyle: UInt32;
  var AParentHwnd: Pointer);
begin
  AClassName := 'GuiWindowPanel';
  AExStyle := WS_EX_CONTROLPARENT;
  AStyle := WS_CHILD or WS_VISIBLE or WS_CLIPCHILDREN or WS_CLIPSIBLINGS;
  if not Visible then AStyle := AStyle and (not WS_VISIBLE);
  if Parent <> nil then AParentHwnd := Parent.HandleNeeded()
  else AParentHwnd := nil;
end;

procedure TFrame.DoCreate;
var
  Ev: TNotifyEvent;
begin
  Ev := FOnCreate;
  if Assigned(Ev) then Ev(Self);
end;

{ TApplicationEvents }

constructor TApplicationEvents.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  if Application <> nil then
    Application.RegisterEvents(Self);
end;

destructor TApplicationEvents.Destroy;
begin
  FOnIdle := nil;
  FOnException := nil;
  FOnActivate := nil;
  FOnDeactivate := nil;
  FOnMinimize := nil;
  FOnRestore := nil;
  FOnHint := nil;
  if Application <> nil then
    Application.UnregisterEvents(Self);
  inherited Destroy();
end;

procedure GlobalAppNotifyDispatch(AKind: Int32);
begin
  if Application <> nil then
    Application.DispatchNotifyEvent(AKind);
end;

procedure GlobalAppExceptionDispatch(ASender: TObject; const AMessage: string);
begin
  if Application <> nil then
    Application.HandleException(ASender, AMessage);
end;

{ TApplication }

constructor TApplication.Create;
begin
  inherited Create();
  FTerminated := False;
  FInitialized := False;
  FMainForm := nil;
  FTitle := 'GUI Application';
end;

destructor TApplication.Destroy;
begin
  SetLength(FEventSlots, 0);
  inherited Destroy();
end;

procedure TApplication.RegisterEvents(AEv: TApplicationEvents);
var
  I, N: Int;
  Slot: TAppEventSlot;
begin
  if AEv = nil then Exit;
  for I := 0 to Length(FEventSlots) - 1 do
    if (FEventSlots[I] <> nil) and (FEventSlots[I].Target = AEv) then Exit;
  Slot := TAppEventSlot.Create();
  Slot.Target := AEv;
  N := Length(FEventSlots);
  SetLength(FEventSlots, N + 1);
  FEventSlots[N] := Slot;
end;

procedure TApplication.UnregisterEvents(AEv: TApplicationEvents);
var
  I, J, N: Int;
begin
  N := Length(FEventSlots);
  for I := 0 to N - 1 do
    if (FEventSlots[I] <> nil) and (FEventSlots[I].Target = AEv) then
  begin
    FEventSlots[I].Target := nil;
    for J := I to N - 2 do
      FEventSlots[J] := FEventSlots[J + 1];
    FEventSlots[N - 1] := nil;
    SetLength(FEventSlots, N - 1);
    Exit;
  end;
end;

function TApplication.HasIdleHandlers(): Boolean;
var
  I: Int;
  Ev: TIdleEvent;
begin
  for I := 0 to Length(FEventSlots) - 1 do
    if (FEventSlots[I] <> nil) and (FEventSlots[I].Target <> nil) then
  begin
    Ev := FEventSlots[I].Target.FOnIdle;
    if Assigned(Ev) then Exit(True);
  end;
  Result := False;
end;

function TApplication.HasExceptionHandlers(): Boolean;
var
  I: Int;
  Ev: TExceptionEvent;
begin
  for I := 0 to Length(FEventSlots) - 1 do
    if (FEventSlots[I] <> nil) and (FEventSlots[I].Target <> nil) then
  begin
    Ev := FEventSlots[I].Target.FOnException;
    if Assigned(Ev) then Exit(True);
  end;
  Result := False;
end;

procedure TApplication.DispatchNotifyEvent(AKind: Int32);
var
  I: Int;
  T: TApplicationEvents;
  Ev: TNotifyEvent;
begin
  for I := 0 to Length(FEventSlots) - 1 do
  begin
    if FEventSlots[I] = nil then Continue;
    T := FEventSlots[I].Target;
    if T = nil then Continue;
    case AKind of
      0: Ev := T.FOnActivate;
      1: Ev := T.FOnDeactivate;
      2: Ev := T.FOnMinimize;
      3: Ev := T.FOnRestore;
    else
      Ev := nil;
    end;
    if Assigned(Ev) then Ev(Self);
  end;
end;

procedure TApplication.TriggerIdle;
var
  I: Int;
  T: TApplicationEvents;
  Ev: TIdleEvent;
  Done: Boolean;
begin
  for I := 0 to Length(FEventSlots) - 1 do
  begin
    if FEventSlots[I] = nil then Continue;
    T := FEventSlots[I].Target;
    if T = nil then Continue;
    Ev := T.FOnIdle;
    if Assigned(Ev) then
    begin
      Done := True;
      Ev(Self, Done);
    end;
  end;
end;

function gf_GetTempPathW(ABufLen: UInt32; ABuf: Pointer): UInt32; cdecl;
external 'kernel32' name 'GetTempPathW';
function gf_SetFilePointerEx(AHandle: Pointer; ADist: Int64; ANewPos: Pointer; AMethod: UInt32): Int32; cdecl;
external 'kernel32' name 'SetFilePointerEx';
procedure gf_GetLocalTime(ASysTime: Pointer); cdecl;
external 'kernel32' name 'GetLocalTime';

procedure AppendGuiErrorLog(const AMessage: string);
const
  LOG_GENERIC_WRITE = $40000000;
  LOG_FILE_SHARE_READ = $00000001;
  LOG_OPEN_ALWAYS = 4;
  LOG_FILE_END = 2;
var
  DirBuf: TWideBuf;
  N: UInt32;
  LogPath, Line: string;
  WPath: TWideBuf;
  H: Pointer;
  NewPos: Int64;
  Written: UInt32;
  ST: array[0..7] of UInt16;

  function TwoD(V: UInt16): string;
  begin
    if V < 10 then Result := '0' + IntToStr(Int64(V))
    else Result := IntToStr(Int64(V));
  end;

begin
  try
    SetLength(DirBuf, 512);
    N := gf_GetTempPathW(512, @DirBuf[0]);
    if N = 0 then Exit;
    LogPath := WideToUtf8(@DirBuf[0], Int(N)) + 'blaise_gui_errors.log';
    gf_GetLocalTime(@ST[0]);
    Line := '[' + IntToStr(Int64(ST[0])) + '-' + TwoD(ST[1]) + '-' + TwoD(ST[3]) + ' ' +
      TwoD(ST[4]) + ':' + TwoD(ST[5]) + ':' + TwoD(ST[6]) + '] ' + AMessage + #13#10;
    WPath := Utf8ToWide(LogPath);
    H := CreateFileW(WidePtr(WPath), LOG_GENERIC_WRITE, LOG_FILE_SHARE_READ, nil,
      LOG_OPEN_ALWAYS, FILE_ATTRIBUTE_NORMAL, nil);
    if Int64(H) = -1 then Exit;
    try
      NewPos := 0;
      gf_SetFilePointerEx(H, 0, @NewPos, LOG_FILE_END);
      Written := 0;
      WriteFile(H, PChar(Line), UInt32(Length(Line)), @Written, nil);
    finally
      CloseHandle(H);
    end;
  except
    { Logging must never raise a secondary error }
  end;
end;

procedure TApplication.HandleException(ASender: TObject; const AMessage: string);
var
  I: Int;
  T: TApplicationEvents;
  Ev: TExceptionEvent;
  Handled: Boolean;
begin
  AppendGuiErrorLog(AMessage);
  Handled := False;
  for I := 0 to Length(FEventSlots) - 1 do
  begin
    if FEventSlots[I] = nil then Continue;
    T := FEventSlots[I].Target;
    if T = nil then Continue;
    Ev := T.FOnException;
    if Assigned(Ev) then
    begin
      Ev(ASender, AMessage);
      Handled := True;
    end;
  end;
  if not Handled then
    MessageBox(AMessage, 'Application Error', $10);
end;

procedure TApplication.NotifyHint(const AHint: string);
var
  I: Int;
  T: TApplicationEvents;
  Ev: TAppHintEvent;
begin
  for I := 0 to Length(FEventSlots) - 1 do
  begin
    if FEventSlots[I] = nil then Continue;
    T := FEventSlots[I].Target;
    if T = nil then Continue;
    Ev := T.FOnHint;
    if Assigned(Ev) then Ev(Self, AHint);
  end;
end;

procedure TApplication.Initialize;
begin
  if FInitialized then Exit;
  FInitialized := True;
  EnsureGuiInitialized();
  SetAppNotifyHook(@GlobalAppNotifyDispatch);
  SetAppExceptionHook(@GlobalAppExceptionDispatch);
end;

function TApplication.ComCtlMajorVersion(): UInt32;
begin
  Initialize();
  Result := QueryComCtlMajorVersion();
end;

function TApplication.ExeName(): string;
var
  Buf: TWideBuf;
  N: UInt32;
begin
  SetLength(Buf, 1024);
  N := GetModuleFileNameW(nil, @Buf[0], 1024);
  if N = 0 then Exit('');
  Result := WideToUtf8(@Buf[0], Int(N));
end;

function TApplication.MessageBox(const AText, ACaption: string; AFlags: UInt32): Int32;
var
  WT, WC: TWideBuf;
begin
  WT := Utf8ToWide(AText);
  WC := Utf8ToWide(ACaption);
  Result := MessageBoxW(GetMainFormHwnd(), WidePtr(WT), WidePtr(WC), AFlags);
end;

procedure TApplication.ProcessMessages;
var
  M: TMsg;
  MainH: Pointer;
begin
  MainH := GetMainFormHwnd();
  while PeekMessageW(@M, nil, 0, 0, 1) <> 0 do
  begin
    if M.Message = WM_QUIT then
    begin
      FTerminated := True;
      Break;
    end;
    if (M.Message = WM_MOUSEWHEEL) and DispatchMouseWheelMessage(M) then Continue;
    if (MainH = nil) or (IsDialogMessageW(MainH, @M) = 0) then
    begin
      TranslateMessage(@M);
      DispatchMessageW(@M);
    end;
  end;
end;

procedure TApplication.Run;
var
  M: TMsg;
  MainH: Pointer;
  IdleDone: Boolean;
  I: Int;
  T: TApplicationEvents;
  Ev: TIdleEvent;

  procedure DispatchOneMsg(var AMsg: TMsg);
  begin
    if (AMsg.Message = WM_MOUSEWHEEL) and DispatchMouseWheelMessage(AMsg) then Exit;
    MainH := GetMainFormHwnd();
    if (MainH = nil) or (IsDialogMessageW(MainH, @AMsg) = 0) then
    begin
      TranslateMessage(@AMsg);
      if HasExceptionHandlers() then
      begin
        try
          DispatchMessageW(@AMsg);
        except
          on E: Exception do
            HandleException(Self, E.Message);
        end;
      end
      else
        DispatchMessageW(@AMsg);
    end;
  end;

begin
  Initialize();
  if FMainForm <> nil then
  begin
    SetMainFormHwnd(FMainForm.Handle);
    FMainForm.Show();
  end;
  while not FTerminated do
  begin
    if HasIdleHandlers() then
    begin
      if PeekMessageW(@M, nil, 0, 0, 1) <> 0 then
      begin
        if M.Message = WM_QUIT then
        begin
          FTerminated := True;
          Break;
        end;
        DispatchOneMsg(M);
      end
      else
      begin
        IdleDone := True;
        for I := 0 to Length(FEventSlots) - 1 do
        begin
          if FEventSlots[I] = nil then Continue;
          T := FEventSlots[I].Target;
          if T = nil then Continue;
          Ev := T.FOnIdle;
          if Assigned(Ev) then
            Ev(Self, IdleDone);
        end;
        if IdleDone and (not FTerminated) then
          WaitMessage();
      end;
    end
    else
    begin
      if GetMessageW(@M, nil, 0, 0) <= 0 then Break;
      DispatchOneMsg(M);
    end;
  end;
end;

procedure TApplication.Terminate;
begin
  FTerminated := True;
  PostQuitMessage(0);
end;

function InputQuery(const ACaption, APrompt: string; var AValue: string): Boolean;
var
  Dlg: TForm;
  Lbl: TLabel;
  Edt: TEdit;
  BtnOk, BtnCancel: TBitBtn;
begin
  Result := False;
  Dlg := TForm.Create(nil);
  try
    Dlg.BorderStyle := bsDialog;
    Dlg.Position := poScreenCenter;
    Dlg.Width := 360;
    Dlg.Height := 148;
    Dlg.Caption := ACaption;

    Lbl := TLabel.Create(Dlg);
    Lbl.Parent := Dlg;
    Lbl.SetBounds(16, 12, 320, 18);
    Lbl.Caption := APrompt;

    Edt := TEdit.Create(Dlg);
    Edt.Parent := Dlg;
    Edt.SetBounds(16, 34, 320, 24);
    Edt.Text := AValue;

    BtnOk := TBitBtn.Create(Dlg);
    BtnOk.Parent := Dlg;
    BtnOk.Kind := bkOK;
    BtnOk.SetBounds(164, 70, 82, 28);

    BtnCancel := TBitBtn.Create(Dlg);
    BtnCancel.Parent := Dlg;
    BtnCancel.Kind := bkCancel;
    BtnCancel.SetBounds(254, 70, 82, 28);

    if Dlg.ShowModal() = mrOk then
    begin
      AValue := Edt.Text;
      Result := True;
    end;
  finally
    Dlg.Free();
  end;
end;

function InputBox(const ACaption, APrompt, ADefault: string): string;
var
  S: string;
begin
  S := ADefault;
  if InputQuery(ACaption, APrompt, S) then Result := S
  else Result := ADefault;
end;

initialization
Application := TApplication.Create();
Screen := TScreen.Create();

end.
