{
  GUI Controls - Object Pascal Win32 GUI Hierarchy (TControl, TWinControl)
  Full Per-Monitor V2 HiDPI Scaling, TAlign/TAnchors Layout Engine, TCanvas Double-Buffering
}
unit gui.controls;

interface

uses
  gui.win32,
  gui.classes,
  gui.graphics;

const
  mrNone = 0;
  mrOk = 1;
  mrCancel = 2;
  mrAbort = 3;
  mrRetry = 4;
  mrIgnore = 5;
  mrYes = 6;
  mrNo = 7;
  mrAll = 8;

type
  TAlign = (alNone, alTop, alBottom, alLeft, alRight, alClient);
  TAnchorKind = (akLeft, akTop, akRight, akBottom);
  TAnchors = set of TAnchorKind;
  TCursor = (crDefault, crArrow, crIBeam, crWait, crCross, crHandPoint,
    crSizeAll, crNo, crSizeWE, crSizeNS);

  TDropFilesEvent = procedure(Sender: TObject; AFiles: TStringItems) of object;
  TAppNotifyHook = procedure(AEventKind: Int32);
  TAppExceptionHook = procedure(ASender: TObject; const AMessage: string);

  TWinControl = class;

  TAccessibleRole = (
    arNone, arWindow, arPanel, arButton, arCheckBox, arRadioButton,
    arText, arComboBox, arList, arListItem, arTree, arGrid, arTab,
    arSlider, arProgressBar, arToolbar, arStatusBar, arLink
  );

  TSizeConstraints = class
  private
    FMinWidth: Int32;
    FMinHeight: Int32;
    FMaxWidth: Int32;
    FMaxHeight: Int32;
  public
    property MinWidth: Int32 read FMinWidth write FMinWidth;
    property MinHeight: Int32 read FMinHeight write FMinHeight;
    property MaxWidth: Int32 read FMaxWidth write FMaxWidth;
    property MaxHeight: Int32 read FMaxHeight write FMaxHeight;
  end;

  TControl = class (TComponent)
  private
    [Weak] FParent: TWinControl;
    FLeft: Int32;
    FTop: Int32;
    FWidth: Int32;
    FHeight: Int32;
    FAlign: TAlign;
    FAnchors: TAnchors;
    FRightMargin: Int32;
    FBottomMargin: Int32;
    FVisible: Boolean;
    FEnabled: Boolean;
    FCaption: string;
    FColor: TColor;
    FFont: TFont;
    FParentFont: Boolean;
    FConstraints: TSizeConstraints;
    FCursor: TCursor;
    FCursorId: UInt64;
    FHint: string;
    FShowHint: Boolean;
    FAccessibleName: string;
    FAccessibleRole: TAccessibleRole;
    FValidationError: string;
    FOnClick: TNotifyEvent;
    FOnResize: TNotifyEvent;
    FOnMouseDown: TMouseEvent;
    FOnMouseMove: TMouseMoveEvent;
    FOnMouseUp: TMouseEvent;
    FOnMouseLeave: TNotifyEvent;
    procedure HandleFontChanged(Sender: TObject);
    procedure SetCursor(AValue: TCursor);
  protected
    procedure SetParent(AValue: TWinControl); virtual;
    procedure SetLeft(AValue: Int32); virtual;
    procedure SetTop(AValue: Int32); virtual;
    procedure SetWidth(AValue: Int32); virtual;
    procedure SetHeight(AValue: Int32); virtual;
    procedure SetAlign(AValue: TAlign); virtual;
    procedure SetVisible(AValue: Boolean); virtual;
    procedure SetEnabled(AValue: Boolean); virtual;
    procedure SetCaption(const AValue: string); virtual;
    function GetCaption(): string; virtual;
    procedure SetColor(AValue: TColor); virtual;
    procedure SetHint(const AValue: string); virtual;
    procedure SetShowHint(AValue: Boolean); virtual;
    procedure SetAccessibleName(const AValue: string); virtual;
    procedure SetAccessibleRole(AValue: TAccessibleRole); virtual;
    procedure SyncHintToHandle; virtual;
    procedure UpdateMargins; virtual;
    procedure ApplyFontToHandle; virtual;
    procedure UpdatePhysicalBounds; virtual;
    procedure NotifyParentModalResult(ARes: Int32);
    procedure DoMouseDown(AButton: TMouseButton; AX, AY: Int32); virtual;
    procedure DoMouseMove(AX, AY: Int32); virtual;
    procedure DoMouseUp(AButton: TMouseButton; AX, AY: Int32); virtual;
    procedure DoMouseLeave; virtual;
    procedure DoResize; virtual;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    function EffectiveDpi(): UInt32; virtual;
    function ScaleValue(AValue: Int32): Int32;
    function UnscaleValue(AValue: Int32): Int32;
    procedure SyncLogicalBoundsFromPhysical(APhysL, APhysT, APhysW, APhysH: Int32);
    function GetValidationValue(): string; virtual;
    procedure SetValidationError(const AMsg: string); virtual;
    procedure SetBounds(ALeft, ATop, AWidth, AHeight: Int32); virtual;
    procedure Invalidate; virtual;
    procedure Update; virtual;
    procedure Click; virtual;
    procedure BringToFront; virtual;
    procedure SendToBack; virtual;
    property Parent: TWinControl read FParent write SetParent;
    property Left: Int32 read FLeft write SetLeft;
    property Top: Int32 read FTop write SetTop;
    property Width: Int32 read FWidth write SetWidth;
    property Height: Int32 read FHeight write SetHeight;
    property Align: TAlign read FAlign write SetAlign;
    property Anchors: TAnchors read FAnchors write FAnchors;
    property Visible: Boolean read FVisible write SetVisible;
    property Enabled: Boolean read FEnabled write SetEnabled;
    property Caption: string read GetCaption write SetCaption;
    property Text: string read GetCaption write SetCaption;
    property Color: TColor read FColor write SetColor;
    property Font: TFont read FFont;
    property ParentFont: Boolean read FParentFont write FParentFont;
    property Constraints: TSizeConstraints read FConstraints;
    property Cursor: TCursor read FCursor write SetCursor;
    property CursorId: UInt64 read FCursorId write FCursorId;
    property Hint: string read FHint write SetHint;
    property ShowHint: Boolean read FShowHint write SetShowHint;
    property AccessibleName: string read FAccessibleName write SetAccessibleName;
    property AccessibleRole: TAccessibleRole read FAccessibleRole write SetAccessibleRole;
    property ValidationError: string read FValidationError write SetValidationError;
    property OnClick: TNotifyEvent read FOnClick write FOnClick;
    property OnResize: TNotifyEvent read FOnResize write FOnResize;
    property OnMouseDown: TMouseEvent read FOnMouseDown write FOnMouseDown;
    property OnMouseMove: TMouseMoveEvent read FOnMouseMove write FOnMouseMove;
    property OnMouseUp: TMouseEvent read FOnMouseUp write FOnMouseUp;
    property OnMouseLeave: TNotifyEvent read FOnMouseLeave write FOnMouseLeave;
  end;

  TWinControl = class (TControl)
  private
    FHandle: Pointer;
    FControls: array of TControl;
    FCurrentDpi: UInt32;
    FDoubleBuffered: Boolean;
    FCustomPaint: Boolean;
    FTrackingLeave: Boolean;
    FModalResult: Int32;
    FCanvas: TCanvas;
    FOnPaint: TNotifyEvent;
    FOnKeyDown: TKeyEvent;
    FOnMouseWheel: TMouseWheelEvent;
    FAcceptDropFiles: Boolean;
    FOnDropFiles: TDropFilesEvent;
    FOldDropProc: Pointer;
    FCreatingHandle: Boolean;
    FSkipGdiErase: Boolean;
    FRealigning: Boolean;
    FTabStop: Boolean;
    FTabStopSet: Boolean;
    FTabOrder: Int32;
    FFocused: Boolean;
    FOnEnter: TNotifyEvent;
    FOnExit: TNotifyEvent;
    FOnDblClick: TNotifyEvent;
    procedure InsertControl(ACtrl: TControl);
    procedure RemoveControl(ACtrl: TControl);
    procedure SetAcceptDropFiles(AValue: Boolean);
    procedure SetTabStop(AValue: Boolean);
    procedure SetTabOrder(AValue: Int32);
    function GetFocused(): Boolean;
    procedure ApplyTabStopStyle;
    procedure SyncAccessibleToHandle;
  protected
    procedure GetWindowParams(var AClassName: string; var AExStyle, AStyle: UInt32;
      var AParentHwnd: Pointer); virtual;
    procedure AfterCreateHandle; virtual;
    procedure CreateHandle; virtual;
    procedure RecreateFont;
    procedure ApplyFontToHandle; override;
    procedure UpdatePhysicalBounds; override;
    procedure SyncHintToHandle; override;
    procedure SetParent(AValue: TWinControl); override;
    procedure SetVisible(AValue: Boolean); override;
    procedure SetEnabled(AValue: Boolean); override;
    procedure SetCaption(const AValue: string); override;
    function GetCaption(): string; override;
    procedure SetAccessibleName(const AValue: string); override;
    procedure SetAccessibleRole(AValue: TAccessibleRole); override;
    function GetClientWidth(): Int32; virtual;
    function GetClientHeight(): Int32; virtual;
    procedure HandleCommand(ANotifyCode: UInt32; ACmdId: UInt32; ALParam: Int64); virtual;
    procedure HandleNotify(ANm: PNMHdr); virtual;
    function HandleNotifyResult(ANm: PNMHdr; var AHandled: Boolean): Int64; virtual;
    function HandleDrawItem(ADis: PDrawItemStruct): Boolean; virtual;
    function HandleMeasureItem(AMis: PMeasureItemStruct): Boolean; virtual;
    procedure HandleHScroll; virtual;
    procedure HandleHScrollCode(ACode, AThumbPos: Int32); virtual;
    procedure HandleVScrollCode(ACode, AThumbPos: Int32); virtual;
    procedure HandleTimer(ATimerId: UInt64); virtual;
    procedure HandleContextMenu(AXScreen, AYScreen: Int32); virtual;
    procedure HandleKeyDown(AVKey: UInt16); virtual;
    procedure HandleChar(ACh: UInt16); virtual;
    procedure DoEnter; virtual;
    procedure DoExit; virtual;
    procedure DoDblClick(AX, AY: Int32); virtual;
    procedure DoMouseWheel(ADelta, AX, AY: Int32); virtual;
    procedure HandleDropFiles(AHDrop: Pointer); virtual;
    procedure HandleCaptureChanged; virtual;
    function HandleCloseQuery(): Boolean; virtual;
    procedure HandleDestroy; virtual;
    procedure DoPaint; virtual;
    procedure ChangeScale(ANewDpi: UInt32); virtual;
    procedure DoDpiChanged(ANewDpi: UInt32); virtual;
    property CustomPaint: Boolean read FCustomPaint write FCustomPaint;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    function EffectiveDpi(): UInt32; override;
    function CanHandleMouseWheel(): Boolean; virtual;
    function HandleNeeded(): Pointer;
    function SetBoundsDeferred(var AHDwp: Pointer; ALeft, ATop, AWidth, AHeight: Int32): Boolean;
    procedure Realign; virtual;
    procedure SyncTabOrder;
    procedure SetFocus; virtual;
    procedure Invalidate; override;
    procedure Update; override;
    procedure Refresh; virtual;
    procedure BringToFront; override;
    procedure SendToBack; override;
    function ControlCount(): Int32;
    function GetControl(AIndex: Int32): TControl;
    property Handle: Pointer read HandleNeeded;
    property CurrentDpi: UInt32 read FCurrentDpi write FCurrentDpi;
    property ClientWidth: Int32 read GetClientWidth;
    property ClientHeight: Int32 read GetClientHeight;
    property DoubleBuffered: Boolean read FDoubleBuffered write FDoubleBuffered;
    property ModalResult: Int32 read FModalResult write FModalResult;
    property Canvas: TCanvas read FCanvas;
    property OnPaint: TNotifyEvent read FOnPaint write FOnPaint;
    property OnKeyDown: TKeyEvent read FOnKeyDown write FOnKeyDown;
    property OnMouseWheel: TMouseWheelEvent read FOnMouseWheel write FOnMouseWheel;
    property AcceptDropFiles: Boolean read FAcceptDropFiles write SetAcceptDropFiles;
    property OnDropFiles: TDropFilesEvent read FOnDropFiles write FOnDropFiles;
    property SkipGdiErase: Boolean read FSkipGdiErase write FSkipGdiErase;
    property TabStop: Boolean read FTabStop write SetTabStop;
    property TabOrder: Int32 read FTabOrder write SetTabOrder;
    property Focused: Boolean read GetFocused;
    property OnEnter: TNotifyEvent read FOnEnter write FOnEnter;
    property OnExit: TNotifyEvent read FOnExit write FOnExit;
    property OnDblClick: TNotifyEvent read FOnDblClick write FOnDblClick;
  end;

function AccessibleRoleToMsaa(ARole: TAccessibleRole): Int32;

procedure EnsureGuiInitialized();
procedure SetAppNotifyHook(AHook: TAppNotifyHook);
procedure SetAppExceptionHook(AHook: TAppExceptionHook);
function FindWinControl(AHwnd: Pointer): TWinControl;
function GetMainFormHwnd(): Pointer;
procedure SetMainFormHwnd(AHwnd: Pointer);
procedure IncOpenTopLevelForms();
procedure DecOpenTopLevelForms();
function GetOpenTopLevelForms(): Int32;
function LoadAppExeIcon(ASmall: Boolean): Pointer;
function DispatchMouseWheelMessage(var AMsg: TMsg): Boolean;

implementation

uses
  SysUtils;

var
  GGuiInitialized: Boolean;
  GFormClass: TWideBuf;
  GPanelClass: TWideBuf;
  GHwndKeys: array of Pointer;
  GHwndVals: array of Pointer; { Non-owning: TWinControl.Destroy/HandleDestroy unregisters itself; strong ref would cause Runtime error 204 during teardown }
  GHwndCount: Int;
  GHwndTombstones: Int;
  GMainFormHwnd: Pointer;
  GOpenTopLevelForms: Int32;
  GToolTipHwnd: Pointer;
  GAppNotifyHook: TAppNotifyHook;
  GAppExceptionHook: TAppExceptionHook;
  GMainWasMinimized: Boolean;

procedure SetAppNotifyHook(AHook: TAppNotifyHook);
begin
  GAppNotifyHook := AHook;
end;

procedure SetAppExceptionHook(AHook: TAppExceptionHook);
begin
  GAppExceptionHook := AHook;
end;

procedure TrackLeaveFor(AHwnd: Pointer);
var
  Tme: TTrackMouseEvent;
begin
  Tme.CbSize := SizeOf(TTrackMouseEvent);
  Tme.DwFlags := TME_LEAVE;
  Tme.HwndTrack := AHwnd;
  Tme.DwHoverTime := 0;
  Tme.Pad0 := 0;
  TrackMouseEvent(@Tme);
end;

procedure EnsureToolTipWindow();
var
  WCls, WEmpty: TWideBuf;
begin
  if GToolTipHwnd <> nil then Exit;
  WCls := Utf8ToWide('tooltips_class32');
  WEmpty := Utf8ToWide('');
  GToolTipHwnd := CreateWindowExW(0, WidePtr(WCls), WidePtr(WEmpty),
    WS_POPUP or TTS_ALWAYSTIP or TTS_NOPREFIX,
    CW_USEDEFAULT, CW_USEDEFAULT, CW_USEDEFAULT, CW_USEDEFAULT,
    nil, nil, GetModuleHandleW(nil), nil);
  if GToolTipHwnd <> nil then
    SendMessageW(GToolTipHwnd, TTM_ACTIVATE, 1, 0);
end;

function HwndHash(H: Pointer): UInt64;
begin
  Result := (UInt64(H) shr 4) * UInt64(11400714819323198485);
end;

procedure RehashHwndMap(ANewCap: Int);
var
  OldKeys: array of Pointer;
  OldVals: array of Pointer;
  NewKeys: array of Pointer;
  NewVals: array of Pointer;
  I, OldLen, Slot: Int;
  Mask: UInt64;
  K, Tomb: Pointer;
begin
  Tomb := Pointer(1);
  OldKeys := GHwndKeys;
  OldVals := GHwndVals;
  OldLen := Length(OldKeys);
  SetLength(NewKeys, ANewCap);
  SetLength(NewVals, ANewCap);
  for I := 0 to ANewCap - 1 do
  begin
    NewKeys[I] := nil;
    NewVals[I] := nil;
  end;
  Mask := UInt64(ANewCap - 1);
  GHwndCount := 0;
  GHwndTombstones := 0;
  for I := 0 to OldLen - 1 do
  begin
    K := OldKeys[I];
    if (K <> nil) and (K <> Tomb) and (OldVals[I] <> nil) then
    begin
      Slot := Int(HwndHash(K) and Mask);
      while NewKeys[Slot] <> nil do
        Slot := (Slot + 1) and Int(Mask);
      NewKeys[Slot] := K;
      NewVals[Slot] := OldVals[I];
      Inc(GHwndCount);
    end;
  end;
  GHwndKeys := NewKeys;
  GHwndVals := NewVals;
end;

procedure RegisterWinControl(ACtrl: TWinControl);
var
  Cap, Slot, FirstTomb, NewCap: Int;
  Mask: UInt64;
  Key, Cur, Tomb: Pointer;
begin
  if (ACtrl = nil) or (ACtrl.FHandle = nil) then Exit;
  Key := ACtrl.FHandle;
  Tomb := Pointer(1);
  Cap := Length(GHwndKeys);
  if Cap = 0 then
  begin
    RehashHwndMap(64);
    Cap := 64;
  end
  else if (GHwndCount + GHwndTombstones + 1) * 10 >= Cap * 7 then
  begin
    if GHwndCount * 2 >= Cap then NewCap := Cap * 2 else NewCap := Cap;
    RehashHwndMap(NewCap);
    Cap := NewCap;
  end;
  Mask := UInt64(Cap - 1);
  Slot := Int(HwndHash(Key) and Mask);
  FirstTomb := -1;
  while True do
  begin
    Cur := GHwndKeys[Slot];
    if Cur = Key then
    begin
      GHwndVals[Slot] := Pointer(ACtrl);
      Exit;
    end;
    if Cur = nil then
    begin
      if FirstTomb >= 0 then
      begin
        Slot := FirstTomb;
        Dec(GHwndTombstones);
      end;
      GHwndKeys[Slot] := Key;
      GHwndVals[Slot] := Pointer(ACtrl);
      Inc(GHwndCount);
      Exit;
    end;
    if (Cur = Tomb) and (FirstTomb < 0) then
      FirstTomb := Slot;
    Slot := (Slot + 1) and Int(Mask);
  end;
end;

procedure UnregisterWinControl(ACtrl: TWinControl);
var
  Cap, Slot, Steps: Int;
  Mask: UInt64;
  Key, Cur: Pointer;
begin
  if (ACtrl = nil) or (ACtrl.FHandle = nil) then Exit;
  Cap := Length(GHwndKeys);
  if Cap = 0 then Exit;
  Key := ACtrl.FHandle;
  Mask := UInt64(Cap - 1);
  Slot := Int(HwndHash(Key) and Mask);
  Steps := 0;
  while Steps < Cap do
  begin
    Cur := GHwndKeys[Slot];
    if Cur = nil then Exit;
    if Cur = Key then
    begin
      GHwndKeys[Slot] := Pointer(1);
      GHwndVals[Slot] := nil;
      Dec(GHwndCount);
      Inc(GHwndTombstones);
      Exit;
    end;
    Slot := (Slot + 1) and Int(Mask);
    Inc(Steps);
  end;
end;

function FindWinControl(AHwnd: Pointer): TWinControl;
var
  Cap, Slot, Steps: Int;
  Mask: UInt64;
  Cur: Pointer;
begin
  if AHwnd = nil then Exit(nil);
  Cap := Length(GHwndKeys);
  if Cap = 0 then Exit(nil);
  Mask := UInt64(Cap - 1);
  Slot := Int(HwndHash(AHwnd) and Mask);
  Steps := 0;
  while Steps < Cap do
  begin
    Cur := GHwndKeys[Slot];
    if Cur = nil then Exit(nil);
    if Cur = AHwnd then Exit(TWinControl(GHwndVals[Slot]));
    Slot := (Slot + 1) and Int(Mask);
    Inc(Steps);
  end;
  Result := nil;
end;

function GetMainFormHwnd(): Pointer; begin Result := GMainFormHwnd; end;
procedure SetMainFormHwnd(AHwnd: Pointer); begin GMainFormHwnd := AHwnd; end;
procedure IncOpenTopLevelForms(); begin Inc(GOpenTopLevelForms); end;
procedure DecOpenTopLevelForms(); begin if GOpenTopLevelForms > 0 then Dec(GOpenTopLevelForms); end;
function GetOpenTopLevelForms(): Int32; begin Result := GOpenTopLevelForms; end;

function LoWord32(V: UInt64): UInt32; begin Result := UInt32(V and $FFFF); end;
function HiWord32(V: UInt64): UInt32; begin Result := UInt32((V shr 16) and $FFFF); end;
function SignedLo16(V: Int64): Int32;
var
  U: Int32;
begin
  U := Int32(V and $FFFF);
  if U >= $8000 then U := U - $10000;
  Result := U;
end;
function SignedHi16(V: Int64): Int32;
var
  U: Int32;
begin
  U := Int32((V shr 16) and $FFFF);
  if U >= $8000 then U := U - $10000;
  Result := U;
end;

function ChildDropWndProc(AHwnd: Pointer; AMsg: UInt32;
  AWParam: UInt64; ALParam: Int64): Int64; cdecl;
var
  Ctrl: TWinControl;
  OldP: Pointer;
begin
  Ctrl := FindWinControl(AHwnd);
  if Ctrl <> nil then
  begin
    if AMsg = WM_DROPFILES then
    begin
      Ctrl.HandleDropFiles(Pointer(AWParam));
      Exit(0);
    end
    else if AMsg = WM_DESTROY then
    begin
      OldP := Ctrl.FOldDropProc;
      Ctrl.FOldDropProc := nil;
      if OldP <> nil then
        SetWindowLongPtrW(AHwnd, GWLP_WNDPROC, Int64(OldP));
      Ctrl.HandleDestroy();
      if OldP <> nil then
        Exit(CallWindowProcW(OldP, AHwnd, AMsg, AWParam, ALParam));
    end;
    if Ctrl.FOldDropProc <> nil then
      Exit(CallWindowProcW(Ctrl.FOldDropProc, AHwnd, AMsg, AWParam, ALParam));
  end;
  Result := DefWindowProcW(AHwnd, AMsg, AWParam, ALParam);
end;

function HandleWndCommand(ACtrl: TWinControl; AWParam: UInt64; ALParam: Int64): Int64;
var
  Child: TWinControl;
begin
  if ALParam = 0 then
    ACtrl.HandleCommand(0, LoWord32(AWParam), 0)
  else
  begin
    Child := FindWinControl(Pointer(ALParam));
    if Child <> nil then
      Child.HandleCommand(HiWord32(AWParam), LoWord32(AWParam), ALParam);
  end;
  Result := 0;
end;

function HandleWndNotify(ALParam: Int64; out AHandled: Boolean): Int64;
var
  Child: TWinControl;
begin
  AHandled := False;
  Result := 0;
  if ALParam = 0 then Exit;
  Child := FindWinControl(PNMHdr(ALParam)^.HwndFrom);
  if Child = nil then Exit;
  Result := Child.HandleNotifyResult(PNMHdr(ALParam), AHandled);
  if not AHandled then
    Child.HandleNotify(PNMHdr(ALParam));
end;

procedure HandleWndScroll(ACtrl: TWinControl; AMsg: UInt32; AWParam: UInt64; ALParam: Int64);
var
  Child: TWinControl;
  Code, Pos: Int32;
begin
  Code := Int32(LoWord32(AWParam));
  Pos := Int32(HiWord32(AWParam));
  if AMsg = WM_HSCROLL then
  begin
    if ALParam <> 0 then
    begin
      Child := FindWinControl(Pointer(ALParam));
      if Child <> nil then
      begin
        Child.HandleHScroll();
        Child.HandleHScrollCode(Code, Pos);
      end;
    end
    else
      ACtrl.HandleHScrollCode(Code, Pos);
  end
  else if AMsg = WM_VSCROLL then
  begin
    if ALParam <> 0 then
    begin
      Child := FindWinControl(Pointer(ALParam));
      if Child <> nil then
        Child.HandleVScrollCode(Code, Pos);
    end
    else
      ACtrl.HandleVScrollCode(Code, Pos);
  end;
end;

function HandleWndPaint(ACtrl: TWinControl; AHwnd: Pointer): Boolean;
var
  PS: TPaintStruct;
  RC: TRect;
  Hdc, MemDc, MemBmp, OldBmp, Brush: Pointer;
  W, H: Int32;
begin
  if (not ACtrl.FCustomPaint) and (not Assigned(ACtrl.FOnPaint)) then
    Exit(False);
  Hdc := BeginPaint(AHwnd, @PS);
  GetClientRect(AHwnd, @RC);
  W := RC.Right - RC.Left;
  H := RC.Bottom - RC.Top;
  if W < 1 then W := 1;
  if H < 1 then H := 1;
  if ACtrl.FSkipGdiErase and ACtrl.FCustomPaint and (not ACtrl.FDoubleBuffered) then
  begin
    ACtrl.FCanvas.Bind(Hdc, ACtrl.EffectiveDpi());
    ACtrl.DoPaint();
    ACtrl.FCanvas.Bind(nil, 96);
  end
  else if ACtrl.FDoubleBuffered then
  begin
    Brush := CreateSolidBrush(ACtrl.Color);
    MemDc := CreateCompatibleDC(Hdc);
    MemBmp := CreateCompatibleBitmap(Hdc, W, H);
    OldBmp := SelectObject(MemDc, MemBmp);
    gui.win32.FillRect(MemDc, @RC, Brush);
    DeleteObject(Brush);
    ACtrl.FCanvas.Bind(MemDc, ACtrl.EffectiveDpi());
    ACtrl.DoPaint();
    ACtrl.FCanvas.Bind(nil, 96);
    BitBlt(Hdc, 0, 0, W, H, MemDc, 0, 0, SRCCOPY);
    SelectObject(MemDc, OldBmp);
    DeleteObject(MemBmp);
    DeleteDC(MemDc);
  end
  else
  begin
    Brush := CreateSolidBrush(ACtrl.Color);
    gui.win32.FillRect(Hdc, @RC, Brush);
    DeleteObject(Brush);
    ACtrl.FCanvas.Bind(Hdc, ACtrl.EffectiveDpi());
    ACtrl.DoPaint();
    ACtrl.FCanvas.Bind(nil, 96);
  end;
  EndPaint(AHwnd, @PS);
  Result := True;
end;

procedure HandleWndSize(ACtrl: TWinControl; AHwnd: Pointer; AWParam: UInt64);
begin
  if (AHwnd = GMainFormHwnd) and Assigned(GAppNotifyHook) then
  begin
    if AWParam = SIZE_MINIMIZED then
    begin
      GMainWasMinimized := True;
      GAppNotifyHook(2);
    end
    else if GMainWasMinimized and ((AWParam = SIZE_RESTORED) or (AWParam = SIZE_MAXIMIZED)) then
    begin
      GMainWasMinimized := False;
      GAppNotifyHook(3);
    end;
  end;
  ACtrl.Realign();
  ACtrl.DoResize();
end;

procedure HandleWndDpiChanged(ACtrl: TWinControl; AHwnd: Pointer;
  AWParam: UInt64; ALParam: Int64);
var
  NewDpi: UInt32;
  SuggRect: PRect;
begin
  NewDpi := LoWord32(AWParam);
  if ALParam <> 0 then
  begin
    SuggRect := PRect(ALParam);
    SetWindowPos(AHwnd, nil, SuggRect^.Left, SuggRect^.Top,
      SuggRect^.Right - SuggRect^.Left, SuggRect^.Bottom - SuggRect^.Top,
      SWP_NOZORDER or SWP_NOACTIVATE);
  end;
  ACtrl.ChangeScale(NewDpi);
  ACtrl.Realign();
  ACtrl.DoDpiChanged(NewDpi);
end;

procedure HandleWndMinMaxInfo(ACtrl: TWinControl; ALParam: Int64);
var
  MMI: PMinMaxInfo;
begin
  if ALParam = 0 then Exit;
  MMI := PMinMaxInfo(ALParam);
  if ACtrl.Constraints.MinWidth > 0 then
    MMI^.MinTrackSize.X := ACtrl.ScaleValue(ACtrl.Constraints.MinWidth);
  if ACtrl.Constraints.MinHeight > 0 then
    MMI^.MinTrackSize.Y := ACtrl.ScaleValue(ACtrl.Constraints.MinHeight);
  if ACtrl.Constraints.MaxWidth > 0 then
    MMI^.MaxTrackSize.X := ACtrl.ScaleValue(ACtrl.Constraints.MaxWidth);
  if ACtrl.Constraints.MaxHeight > 0 then
    MMI^.MaxTrackSize.Y := ACtrl.ScaleValue(ACtrl.Constraints.MaxHeight);
end;

function HandleWndMouseWheel(ACtrl: TWinControl; AHwnd: Pointer;
  AWParam: UInt64; ALParam: Int64): Boolean;
var
  Delta, SX, SY: Int32;
  Target: TWinControl;
  Pt: TPoint;
begin
  Delta := Int32(Int16((UInt64(AWParam) shr 16) and $FFFF));
  SX := SignedLo16(ALParam);
  SY := SignedHi16(ALParam);
  Target := ACtrl;
  while (Target <> nil) and (not Target.CanHandleMouseWheel()) do
    Target := Target.Parent;
  if Target <> nil then
  begin
    Pt.X := SX;
    Pt.Y := SY;
    if Target.Handle <> nil then ScreenToClient(Target.Handle, @Pt);
    Target.DoMouseWheel(Delta, Target.UnscaleValue(Pt.X), Target.UnscaleValue(Pt.Y));
    Exit(True);
  end;
  Pt.X := SX;
  Pt.Y := SY;
  ScreenToClient(AHwnd, @Pt);
  ACtrl.DoMouseWheel(Delta, ACtrl.UnscaleValue(Pt.X), ACtrl.UnscaleValue(Pt.Y));
  Result := False;
end;

function HandleWndMouse(ACtrl: TWinControl; AHwnd: Pointer; AMsg: UInt32;
  AWParam: UInt64; ALParam: Int64; out AHandled: Boolean): Int64;
begin
  AHandled := False;
  Result := 0;
  case AMsg of
    WM_LBUTTONDOWN:
      ACtrl.DoMouseDown(mbLeft, ACtrl.UnscaleValue(SignedLo16(ALParam)),
        ACtrl.UnscaleValue(SignedHi16(ALParam)));
    WM_LBUTTONDBLCLK:
      ACtrl.DoDblClick(ACtrl.UnscaleValue(SignedLo16(ALParam)),
        ACtrl.UnscaleValue(SignedHi16(ALParam)));
    WM_RBUTTONDOWN:
      ACtrl.DoMouseDown(mbRight, ACtrl.UnscaleValue(SignedLo16(ALParam)),
        ACtrl.UnscaleValue(SignedHi16(ALParam)));
    WM_MOUSEMOVE:
      begin
        if (not ACtrl.FTrackingLeave) and
          (ACtrl.FCustomPaint or Assigned(ACtrl.FOnMouseLeave)) then
        begin
          ACtrl.FTrackingLeave := True;
          TrackLeaveFor(AHwnd);
        end;
        ACtrl.DoMouseMove(ACtrl.UnscaleValue(SignedLo16(ALParam)),
          ACtrl.UnscaleValue(SignedHi16(ALParam)));
      end;
    WM_MOUSELEAVE:
      begin
        ACtrl.FTrackingLeave := False;
        ACtrl.DoMouseLeave();
      end;
    WM_MOUSEWHEEL:
      if HandleWndMouseWheel(ACtrl, AHwnd, AWParam, ALParam) then
        AHandled := True;
    WM_CAPTURECHANGED:
      ACtrl.HandleCaptureChanged();
    WM_LBUTTONUP:
      ACtrl.DoMouseUp(mbLeft, ACtrl.UnscaleValue(SignedLo16(ALParam)),
        ACtrl.UnscaleValue(SignedHi16(ALParam)));
    WM_RBUTTONUP:
      ACtrl.DoMouseUp(mbRight, ACtrl.UnscaleValue(SignedLo16(ALParam)),
        ACtrl.UnscaleValue(SignedHi16(ALParam)));
    WM_CONTEXTMENU:
      ACtrl.HandleContextMenu(SignedLo16(ALParam), SignedHi16(ALParam));
    WM_SETCURSOR:
      if ((UInt64(ALParam) and $FFFF) = HTCLIENT) and (ACtrl.FCursorId <> 0) then
        begin
          Win32SetCursor(LoadCursorW(nil, ACtrl.FCursorId));
          AHandled := True;
          Result := 1;
        end;
  end;
end;

function WinControlWndProc(AHwnd: Pointer; AMsg: UInt32;
  AWParam: UInt64; ALParam: Int64): Int64; cdecl;
var
  Ctrl, Child: TWinControl;
  Handled: Boolean;
  Res: Int64;
  WMsg, WCap: TWideBuf;
begin
  Ctrl := FindWinControl(AHwnd);
  if Ctrl <> nil then
  begin
    try
      case AMsg of
        WM_COMMAND:
          Exit(HandleWndCommand(Ctrl, AWParam, ALParam));
        WM_NOTIFY:
          begin
            Res := HandleWndNotify(ALParam, Handled);
            if Handled then Exit(Res);
          end;
        WM_HSCROLL, WM_VSCROLL:
          HandleWndScroll(Ctrl, AMsg, AWParam, ALParam);
        WM_ERASEBKGND:
          if Ctrl.FSkipGdiErase or
            (Ctrl.FDoubleBuffered and (Ctrl.FCustomPaint or Assigned(Ctrl.FOnPaint))) then
            Exit(1);
        WM_PAINT:
          if HandleWndPaint(Ctrl, AHwnd) then Exit(0);
        WM_SIZE:
          HandleWndSize(Ctrl, AHwnd, AWParam);
        WM_ACTIVATEAPP:
          if (AHwnd = GMainFormHwnd) and Assigned(GAppNotifyHook) then
            begin
              if AWParam <> 0 then GAppNotifyHook(0)
              else GAppNotifyHook(1);
            end;
        WM_DRAWITEM:
          if ALParam <> 0 then
            begin
              Child := FindWinControl(PDrawItemStruct(ALParam)^.HwndItem);
              if (Child <> nil) and Child.HandleDrawItem(PDrawItemStruct(ALParam)) then
                Exit(1);
            end;
        WM_MEASUREITEM:
          if (ALParam <> 0) and Ctrl.HandleMeasureItem(PMeasureItemStruct(ALParam)) then
            Exit(1);
        WM_DPICHANGED:
          begin
            HandleWndDpiChanged(Ctrl, AHwnd, AWParam, ALParam);
            Exit(0);
          end;
        WM_GETMINMAXINFO:
          HandleWndMinMaxInfo(Ctrl, ALParam);
        WM_LBUTTONDOWN, WM_LBUTTONDBLCLK, WM_RBUTTONDOWN, WM_MOUSEMOVE,
          WM_MOUSELEAVE, WM_MOUSEWHEEL, WM_CAPTURECHANGED, WM_LBUTTONUP,
          WM_RBUTTONUP, WM_CONTEXTMENU, WM_SETCURSOR:
          begin
            Res := HandleWndMouse(Ctrl, AHwnd, AMsg, AWParam, ALParam, Handled);
            if Handled then Exit(Res);
          end;
        WM_SETFOCUS:
          begin
            Ctrl.FFocused := True;
            Ctrl.DoEnter();
          end;
        WM_KILLFOCUS:
          begin
            Ctrl.FFocused := False;
            Ctrl.DoExit();
          end;
        WM_KEYDOWN:
          Ctrl.HandleKeyDown(UInt16(AWParam));
        WM_CHAR:
          Ctrl.HandleChar(UInt16(AWParam));
        WM_TIMER:
          begin
            Ctrl.HandleTimer(AWParam);
            Exit(0);
          end;
        WM_DROPFILES:
          begin
            Ctrl.HandleDropFiles(Pointer(AWParam));
            Exit(0);
          end;
        WM_CLOSE:
          begin
            if Ctrl.HandleCloseQuery() then
              DestroyWindow(AHwnd);
            Exit(0);
          end;
        WM_DESTROY:
          begin
            Ctrl.HandleDestroy();
            Exit(0);
          end;
      end;
    except
      on E: Exception do
      begin
        if Assigned(GAppExceptionHook) then
          GAppExceptionHook(Ctrl, E.Message)
        else
        begin
          WMsg := Utf8ToWide(E.Message);
          WCap := Utf8ToWide('Application Error');
          MessageBoxW(AHwnd, WidePtr(WMsg), WidePtr(WCap), $10);
        end;
        Exit(0);
      end;
    end;
  end;
  Result := DefWindowProcW(AHwnd, AMsg, AWParam, ALParam);
end;

function LoadAppExeIcon(ASmall: Boolean): Pointer;
var
  HInst, HIcon: Pointer;
  W, H: Int32;
  WName: TWideBuf;
begin
  HInst := GetModuleHandleW(nil);
  if ASmall then
  begin
    W := GetSystemMetrics(SM_CXSMICON);
    H := GetSystemMetrics(SM_CYSMICON);
  end
  else
  begin
    W := GetSystemMetrics(SM_CXICON);
    H := GetSystemMetrics(SM_CYICON);
  end;
  if W <= 0 then begin if ASmall then W := 16 else W := 32; end;
  if H <= 0 then begin if ASmall then H := 16 else H := 32; end;

  HIcon := LoadImageW(HInst, Pointer(1), IMAGE_ICON, W, H, LR_SHARED);
  if HIcon = nil then
  begin
    WName := Utf8ToWide('MAINICON');
    HIcon := LoadImageW(HInst, WidePtr(WName), IMAGE_ICON, W, H, LR_SHARED);
  end;
  if HIcon = nil then
    HIcon := LoadIconW(nil, IDI_APPLICATION);
  Result := HIcon;
end;

procedure EnsureGuiInitialized();
var
  Icc: TInitCommonControlsEx;
  WC: TWndClassExW;
  HInst: Pointer;
begin
  if GGuiInitialized then Exit;
  GGuiInitialized := True;
  SetProcessDpiAwarenessContext(DPI_AWARENESS_CONTEXT_PER_MONITOR_AWARE_V2);
  Icc.Size := SizeOf(TInitCommonControlsEx);
  Icc.ICC := ICC_WIN95_CLASSES or ICC_ANIMATE_CLASS or ICC_DATE_CLASSES or
    ICC_USEREX_CLASSES or ICC_COOL_CLASSES or ICC_INTERNET_CLASSES or
    ICC_PAGESCROLLER_CLASS or ICC_STANDARD_CLASSES or ICC_LINK_CLASS;
  InitCommonControlsEx(@Icc);

  HInst := GetModuleHandleW(nil);
  GFormClass := Utf8ToWide('GuiWindowForm');
  GPanelClass := Utf8ToWide('GuiWindowPanel');

  WC.Size := SizeOf(TWndClassExW);
  WC.Style := CS_HREDRAW or CS_VREDRAW or CS_DBLCLKS;
  WC.WndProc := Pointer(@WinControlWndProc);
  WC.ClsExtra := 0;
  WC.WndExtra := 0;
  WC.Instance := HInst;
  WC.Icon := LoadAppExeIcon(False);
  WC.Cursor := LoadCursorW(nil, IDC_ARROW);
  WC.Background := Pointer(COLOR_BTNFACE + 1);
  WC.MenuName := nil;
  WC.ClassName := WidePtr(GFormClass);
  WC.IconSm := LoadAppExeIcon(True);
  RegisterClassExW(@WC);

  WC.Icon := nil;
  WC.ClassName := WidePtr(GPanelClass);
  RegisterClassExW(@WC);
end;

{ TControl }

constructor TControl.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FLeft := 0;
  FTop := 0;
  FWidth := 100;
  FHeight := 25;
  FAlign := alNone;
  FAnchors := [akLeft, akTop];
  FVisible := True;
  FEnabled := True;
  FColor := clBtnFace;
  FParentFont := True;
  FFont := TFont.Create();
  FFont.OnChange := @Self.HandleFontChanged;
  FConstraints := TSizeConstraints.Create();
  FCursor := crDefault;
  FCursorId := 0;
  FHint := '';
  FShowHint := True;
  FAccessibleName := '';
  FAccessibleRole := arNone;
  FValidationError := '';
end;

destructor TControl.Destroy;
begin
  FOnClick := nil;
  FOnResize := nil;
  FOnMouseDown := nil;
  FOnMouseMove := nil;
  FOnMouseUp := nil;
  FOnMouseLeave := nil;
  if FParent <> nil then
    FParent.RemoveControl(Self);
  if FFont <> nil then
    FFont.OnChange := nil;
  FConstraints.Free();
  FFont.Free();
  inherited Destroy();
end;

procedure TControl.HandleFontChanged(Sender: TObject);
begin
  FParentFont := False;
  ApplyFontToHandle();
end;

procedure TControl.SetCursor(AValue: TCursor);
begin
  FCursor := AValue;
  case AValue of
    crArrow: FCursorId := IDC_ARROW;
    crIBeam: FCursorId := IDC_IBEAM;
    crWait: FCursorId := IDC_WAIT;
    crCross: FCursorId := IDC_CROSS;
    crHandPoint: FCursorId := IDC_HAND;
    crSizeAll: FCursorId := IDC_SIZEALL;
    crNo: FCursorId := IDC_NO;
    crSizeWE: FCursorId := IDC_SIZEWE;
    crSizeNS: FCursorId := IDC_SIZENS;
  else
    FCursorId := 0;
  end;
end;

function TControl.EffectiveDpi(): UInt32;
begin
  if FParent <> nil then
    Result := FParent.EffectiveDpi()
  else
  begin
    Result := GetDpiForSystem();
    if Result < 96 then Result := 96;
  end;
end;

function TControl.ScaleValue(AValue: Int32): Int32;
var
  D: UInt32;
begin
  D := EffectiveDpi();
  if D = 96 then Exit(AValue);
  Result := MulDiv(AValue, Int32(D), 96);
end;

function TControl.UnscaleValue(AValue: Int32): Int32;
var
  D: UInt32;
begin
  D := EffectiveDpi();
  if D = 96 then Exit(AValue);
  Result := MulDiv(AValue, 96, Int32(D));
end;

procedure TControl.SyncLogicalBoundsFromPhysical(APhysL, APhysT, APhysW, APhysH: Int32);
begin
  FLeft := UnscaleValue(APhysL);
  FTop := UnscaleValue(APhysT);
  FWidth := UnscaleValue(APhysW);
  FHeight := UnscaleValue(APhysH);
end;

procedure TControl.UpdateMargins;
begin
  if FParent <> nil then
  begin
    FRightMargin := FParent.ClientWidth - (FLeft + FWidth);
    FBottomMargin := FParent.ClientHeight - (FTop + FHeight);
  end;
end;

procedure TControl.SetParent(AValue: TWinControl);
begin
  if FParent = AValue then Exit;
  if FParent <> nil then
    FParent.RemoveControl(Self);
  FParent := AValue;
  if FParent <> nil then
  begin
    FParent.InsertControl(Self);
    if FParentFont then
      FFont.Assign(FParent.Font);
    UpdateMargins();
    if FAlign <> alNone then
      FParent.Realign();
  end;
end;

procedure TControl.SetLeft(AValue: Int32);
begin
  SetBounds(AValue, FTop, FWidth, FHeight);
end;

procedure TControl.SetTop(AValue: Int32);
begin
  SetBounds(FLeft, AValue, FWidth, FHeight);
end;

procedure TControl.SetWidth(AValue: Int32);
begin
  SetBounds(FLeft, FTop, AValue, FHeight);
end;

procedure TControl.SetHeight(AValue: Int32);
begin
  SetBounds(FLeft, FTop, FWidth, AValue);
end;

procedure TControl.SetAlign(AValue: TAlign);
begin
  if FAlign = AValue then Exit;
  FAlign := AValue;
  if FParent <> nil then
    FParent.Realign();
end;

procedure TControl.SetVisible(AValue: Boolean); begin FVisible := AValue; end;
procedure TControl.SetEnabled(AValue: Boolean); begin FEnabled := AValue; end;
procedure TControl.SetCaption(const AValue: string); begin FCaption := AValue; end;
function TControl.GetCaption(): string; begin Result := FCaption; end;
procedure TControl.SetColor(AValue: TColor);
begin
  if FColor = AValue then Exit;
  FColor := AValue;
  Invalidate();
end;
procedure TControl.SetHint(const AValue: string); begin FHint := AValue; SyncHintToHandle(); end;
procedure TControl.SetShowHint(AValue: Boolean);
begin
  if FShowHint = AValue then Exit;
  FShowHint := AValue;
  SyncHintToHandle();
end;
procedure TControl.SyncHintToHandle; begin end;
procedure TControl.ApplyFontToHandle; begin end;
procedure TControl.UpdatePhysicalBounds; begin end;

procedure TControl.SetBounds(ALeft, ATop, AWidth, AHeight: Int32);
begin
  if (FConstraints.MinWidth > 0) and (AWidth < FConstraints.MinWidth) then
    AWidth := FConstraints.MinWidth;
  if (FConstraints.MinHeight > 0) and (AHeight < FConstraints.MinHeight) then
    AHeight := FConstraints.MinHeight;
  if (FConstraints.MaxWidth > 0) and (AWidth > FConstraints.MaxWidth) then
    AWidth := FConstraints.MaxWidth;
  if (FConstraints.MaxHeight > 0) and (AHeight > FConstraints.MaxHeight) then
    AHeight := FConstraints.MaxHeight;
  if (ALeft = FLeft) and (ATop = FTop) and (AWidth = FWidth) and (AHeight = FHeight) then
    Exit;
  FLeft := ALeft;
  FTop := ATop;
  FWidth := AWidth;
  FHeight := AHeight;
  UpdatePhysicalBounds();
  UpdateMargins();
end;

procedure TControl.Invalidate; begin end;
procedure TControl.Update; begin end;
procedure TControl.BringToFront; begin end;
procedure TControl.SendToBack; begin end;

procedure TControl.NotifyParentModalResult(ARes: Int32);
var
  P: TWinControl;
begin
  P := FParent;
  if P = nil then
  begin
    if Self is TWinControl then
      TWinControl(Self).ModalResult := ARes;
    Exit;
  end;
  while P.Parent <> nil do
    P := P.Parent;
  P.ModalResult := ARes;
end;

procedure TControl.Click;
var
  Ev: TNotifyEvent;
begin
  Ev := FOnClick;
  if Assigned(Ev) then Ev(Self);
end;

procedure TControl.DoMouseDown(AButton: TMouseButton; AX, AY: Int32);
var
  Ev: TMouseEvent;
begin
  Ev := FOnMouseDown;
  if Assigned(Ev) then Ev(Self, AButton, [], AX, AY);
end;

procedure TControl.DoMouseMove(AX, AY: Int32);
var
  Ev: TMouseMoveEvent;
begin
  Ev := FOnMouseMove;
  if Assigned(Ev) then Ev(Self, [], AX, AY);
end;

procedure TControl.DoMouseUp(AButton: TMouseButton; AX, AY: Int32);
var
  Ev: TMouseEvent;
begin
  Ev := FOnMouseUp;
  if Assigned(Ev) then Ev(Self, AButton, [], AX, AY);
end;

procedure TControl.DoMouseLeave;
var
  Ev: TNotifyEvent;
begin
  Ev := FOnMouseLeave;
  if Assigned(Ev) then Ev(Self);
end;

procedure TControl.DoResize;
var
  Ev: TNotifyEvent;
begin
  Ev := FOnResize;
  if Assigned(Ev) then Ev(Self);
end;

function AccessibleRoleToMsaa(ARole: TAccessibleRole): Int32;
begin
  case ARole of
    arWindow: Result := $09; { ROLE_SYSTEM_WINDOW }
    arPanel: Result := $0A; { ROLE_SYSTEM_CLIENT }
    arButton: Result := $2B; { ROLE_SYSTEM_PUSHBUTTON }
    arCheckBox: Result := $2C; { ROLE_SYSTEM_CHECKBUTTON }
    arRadioButton: Result := $2D; { ROLE_SYSTEM_RADIOBUTTON }
    arText: Result := $2A; { ROLE_SYSTEM_TEXT }
    arComboBox: Result := $2E; { ROLE_SYSTEM_COMBOBOX }
    arList: Result := $21; { ROLE_SYSTEM_LIST }
    arListItem: Result := $22; { ROLE_SYSTEM_LISTITEM }
    arTree: Result := $23; { ROLE_SYSTEM_OUTLINE }
    arGrid: Result := $18; { ROLE_SYSTEM_TABLE }
    arTab: Result := $3C; { ROLE_SYSTEM_PAGETABLIST }
    arSlider: Result := $33; { ROLE_SYSTEM_SLIDER }
    arProgressBar: Result := $30; { ROLE_SYSTEM_PROGRESSBAR }
    arToolbar: Result := $16; { ROLE_SYSTEM_TOOLBAR }
    arStatusBar: Result := $17; { ROLE_SYSTEM_STATUSBAR }
    arLink: Result := $1E; { ROLE_SYSTEM_LINK }
  else
    Result := 0;
  end;
end;

procedure TControl.SetAccessibleName(const AValue: string);
begin
  FAccessibleName := AValue;
end;

procedure TControl.SetAccessibleRole(AValue: TAccessibleRole);
begin
  FAccessibleRole := AValue;
end;

function TControl.GetValidationValue(): string;
begin
  Result := Caption;
end;

procedure TControl.SetValidationError(const AMsg: string);
begin
  FValidationError := AMsg;
end;

{ TWinControl }

constructor TWinControl.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FHandle := nil;
  FCurrentDpi := GetDpiForSystem();
  if FCurrentDpi < 96 then FCurrentDpi := 96;
  FDoubleBuffered := False;
  FCustomPaint := False;
  FTrackingLeave := False;
  FModalResult := 0;
  FCanvas := TCanvas.Create();
  FCreatingHandle := False;
  FSkipGdiErase := False;
  FRealigning := False;
  FTabStop := False;
  FTabStopSet := False;
  FTabOrder := -1;
  FFocused := False;
end;

destructor TWinControl.Destroy;
begin
  FOnPaint := nil;
  FOnKeyDown := nil;
  FOnMouseWheel := nil;
  FOnDropFiles := nil;
  FOnEnter := nil;
  FOnExit := nil;
  FOnDblClick := nil;
  SetLength(FControls, 0);
  if FHandle <> nil then
  begin
    UnregisterWinControl(Self);
    DestroyWindow(FHandle);
    FHandle := nil;
  end;
  FCanvas.Free();
  inherited Destroy();
end;

function TWinControl.EffectiveDpi(): UInt32;
begin
  if FParent <> nil then
    Result := FParent.EffectiveDpi()
  else
  begin
    if FCurrentDpi < 96 then FCurrentDpi := 96;
    Result := FCurrentDpi;
  end;
end;

procedure TWinControl.InsertControl(ACtrl: TControl);
var
  I, N: Int;
begin
  if ACtrl = nil then Exit;
  for I := 0 to Length(FControls) - 1 do
    if FControls[I] = ACtrl then Exit;
  N := Length(FControls);
  SetLength(FControls, N + 1);
  FControls[N] := ACtrl;
end;

procedure TWinControl.RemoveControl(ACtrl: TControl);
var
  I, J, N: Int;
begin
  N := Length(FControls);
  for I := 0 to N - 1 do
    if FControls[I] = ACtrl then
  begin
    for J := I to N - 2 do
      FControls[J] := FControls[J + 1];
    SetLength(FControls, N - 1);
    Exit;
  end;
end;

function TWinControl.ControlCount(): Int32;
begin
  Result := Int32(Length(FControls));
end;

function TWinControl.GetControl(AIndex: Int32): TControl;
begin
  if (AIndex < 0) or (Int(AIndex) >= Length(FControls)) then Exit(nil);
  Result := FControls[AIndex];
end;

procedure TWinControl.GetWindowParams(var AClassName: string;
  var AExStyle, AStyle: UInt32; var AParentHwnd: Pointer);
begin
  AClassName := 'GuiWindowPanel';
  AExStyle := WS_EX_CONTROLPARENT;
  AStyle := WS_CHILD or WS_VISIBLE or WS_CLIPCHILDREN or WS_CLIPSIBLINGS;
  if not Visible then AStyle := AStyle and (not WS_VISIBLE);
  if Parent <> nil then AParentHwnd := Parent.HandleNeeded()
  else AParentHwnd := nil;
end;

procedure TWinControl.AfterCreateHandle;
var
  I: Int;
begin
  ApplyFontToHandle();
  SyncHintToHandle();
  if not Enabled then
    EnableWindow(FHandle, 0);
  if FAcceptDropFiles then
  begin
    if (GetWindowLongPtrW(FHandle, GWLP_WNDPROC) <> Int64(@WinControlWndProc)) and
      (FOldDropProc = nil) then
      FOldDropProc := Pointer(SetWindowLongPtrW(FHandle, GWLP_WNDPROC, Int64(@ChildDropWndProc)));
    DragAcceptFiles(FHandle, 1);
  end;
  for I := 0 to Length(FControls) - 1 do
    if FControls[I] is TWinControl then
      TWinControl(FControls[I]).HandleNeeded();
  if FTabStopSet then
    ApplyTabStopStyle()
  else
    FTabStop := (GetWindowLongPtrW(FHandle, GWL_STYLE) and WS_TABSTOP) <> 0;
  SyncAccessibleToHandle();
  if (Self.Parent <> nil) and (FTabOrder >= 0) then
    Self.Parent.SyncTabOrder();
  Realign();
end;

procedure TWinControl.ApplyTabStopStyle;
var
  St: Int64;
begin
  if FHandle = nil then Exit;
  St := GetWindowLongPtrW(FHandle, GWL_STYLE);
  if FTabStop then
    St := St or WS_TABSTOP
  else
    St := St and (not Int64(WS_TABSTOP));
  SetWindowLongPtrW(FHandle, GWL_STYLE, St);
end;

procedure TWinControl.SetTabStop(AValue: Boolean);
begin
  FTabStop := AValue;
  FTabStopSet := True;
  if FHandle <> nil then
    ApplyTabStopStyle();
end;

procedure TWinControl.SetTabOrder(AValue: Int32);
begin
  FTabOrder := AValue;
  if (Self.Parent <> nil) and (Self.Parent.FHandle <> nil) then
    Self.Parent.SyncTabOrder();
end;

function TWinControl.GetFocused(): Boolean;
begin
  if FHandle = nil then Exit(False);
  Result := FFocused or (GetFocus() = FHandle);
end;

procedure TWinControl.SyncTabOrder;
var
  Items: array of TWinControl;
  Keys: array of Int32;
  I, J, N, TmpK: Int;
  TmpC: TWinControl;
  C: TControl;
  PrevH: Pointer;
begin
  if FHandle = nil then Exit;
  N := 0;
  SetLength(Items, 0);
  SetLength(Keys, 0);
  for I := 0 to Length(FControls) - 1 do
  begin
    C := FControls[I];
    if (C is TWinControl) and (TWinControl(C).FHandle <> nil) then
    begin
      Inc(N);
      SetLength(Items, N);
      SetLength(Keys, N);
      Items[N - 1] := TWinControl(C);
      if TWinControl(C).FTabOrder >= 0 then
        Keys[N - 1] := TWinControl(C).FTabOrder
      else
        Keys[N - 1] := 1000000 + Int32(I);
    end;
  end;
  if N <= 1 then Exit;
  for I := 1 to N - 1 do
  begin
    TmpC := Items[I];
    TmpK := Keys[I];
    J := I - 1;
    while (J >= 0) and (Keys[J] > TmpK) do
    begin
      Items[J + 1] := Items[J];
      Keys[J + 1] := Keys[J];
      Dec(J);
    end;
    Items[J + 1] := TmpC;
    Keys[J + 1] := TmpK;
  end;
  PrevH := Pointer(HWND_TOP);
  for I := 0 to N - 1 do
  begin
    SetWindowPos(Items[I].FHandle, PrevH, 0, 0, 0, 0,
      SWP_NOMOVE or SWP_NOSIZE or SWP_NOACTIVATE);
    PrevH := Items[I].FHandle;
  end;
end;

procedure TWinControl.SyncAccessibleToHandle;
var
  RoleId: Int32;
begin
  if FHandle = nil then Exit;
  if FAccessibleName <> '' then
    SetHwndAccessibleName(FHandle, FAccessibleName);
  if FAccessibleRole <> arNone then
  begin
    RoleId := AccessibleRoleToMsaa(FAccessibleRole);
    if RoleId > 0 then
      SetHwndAccessibleRole(FHandle, RoleId);
  end;
end;

procedure TWinControl.SetAccessibleName(const AValue: string);
begin
  inherited SetAccessibleName(AValue);
  if FHandle <> nil then
    SetHwndAccessibleName(FHandle, AValue);
end;

procedure TWinControl.SetAccessibleRole(AValue: TAccessibleRole);
var
  RoleId: Int32;
begin
  inherited SetAccessibleRole(AValue);
  if FHandle <> nil then
  begin
    RoleId := AccessibleRoleToMsaa(AValue);
    if RoleId > 0 then
      SetHwndAccessibleRole(FHandle, RoleId);
  end;
end;

procedure TWinControl.DoEnter;
var
  Ev: TNotifyEvent;
begin
  FFocused := True;
  Ev := FOnEnter;
  if Assigned(Ev) then Ev(Self);
end;

procedure TWinControl.DoExit;
var
  Ev: TNotifyEvent;
begin
  FFocused := False;
  Ev := FOnExit;
  if Assigned(Ev) then Ev(Self);
end;

procedure TWinControl.DoDblClick(AX, AY: Int32);
var
  Ev: TNotifyEvent;
begin
  Ev := FOnDblClick;
  if Assigned(Ev) then Ev(Self);
end;

procedure TWinControl.HandleChar(ACh: UInt16);
begin
end;

procedure TWinControl.SetAcceptDropFiles(AValue: Boolean);
begin
  FAcceptDropFiles := AValue;
  if FHandle <> nil then
  begin
    if AValue then
    begin
      if (GetWindowLongPtrW(FHandle, GWLP_WNDPROC) <> Int64(@WinControlWndProc)) and
        (FOldDropProc = nil) then
        FOldDropProc := Pointer(SetWindowLongPtrW(FHandle, GWLP_WNDPROC, Int64(@ChildDropWndProc)));
      DragAcceptFiles(FHandle, 1);
    end
    else
      DragAcceptFiles(FHandle, 0);
  end;
end;

procedure TWinControl.CreateHandle;
var
  ClsName: string;
  ExStyle, Style, WinDpi: UInt32;
  ParentHwnd: Pointer;
  WCls, WCap: TWideBuf;
begin
  if (FHandle <> nil) or FCreatingHandle then Exit;
  FCreatingHandle := True;
  try
    EnsureGuiInitialized();
    ClsName := 'GuiWindowPanel';
    ExStyle := 0;
    Style := WS_CHILD or WS_VISIBLE;
    ParentHwnd := nil;
    GetWindowParams(ClsName, ExStyle, Style, ParentHwnd);
    if (Parent = nil) and ((Style and WS_CHILD) <> 0) then Exit;
    WCls := Utf8ToWide(ClsName);
    WCap := Utf8ToWide(FCaption);
    FHandle := CreateWindowExW(
      ExStyle,
      WidePtr(WCls),
      WidePtr(WCap),
      Style,
      ScaleValue(Left), ScaleValue(Top), ScaleValue(Width), ScaleValue(Height),
      ParentHwnd,
      nil,
      GetModuleHandleW(nil),
      nil);
    if FHandle <> nil then
    begin
      RegisterWinControl(Self);
      if Parent = nil then
      begin
        WinDpi := GetDpiForWindow(FHandle);
        if WinDpi >= 96 then FCurrentDpi := WinDpi;
      end;
      AfterCreateHandle();
    end;
  finally
    FCreatingHandle := False;
  end;
end;

function TWinControl.HandleNeeded(): Pointer;
begin
  if FHandle = nil then
    CreateHandle();
  Result := FHandle;
end;

procedure TWinControl.RecreateFont;
begin
  ApplyFontToHandle();
end;

procedure TWinControl.ApplyFontToHandle;
var
  FH: Pointer;
begin
  if FHandle = nil then Exit;
  FH := Font.CreateHandleForDpi(EffectiveDpi());
  if FH <> nil then
    SendMessageW(FHandle, WM_SETFONT, UInt64(FH), 1);
end;

procedure TWinControl.UpdatePhysicalBounds;
begin
  if FHandle <> nil then
    MoveWindow(FHandle, ScaleValue(Left), ScaleValue(Top),
      ScaleValue(Width), ScaleValue(Height), 1);
end;

procedure TWinControl.SetParent(AValue: TWinControl);
var
  NeedCreate: Boolean;
begin
  inherited SetParent(AValue);
  NeedCreate := (AValue <> nil) and (AValue.FHandle <> nil);
  if NeedCreate and (FHandle = nil) then
    HandleNeeded();
  if FHandle <> nil then
    UpdatePhysicalBounds();
end;

procedure TWinControl.SetVisible(AValue: Boolean);
begin
  inherited SetVisible(AValue);
  if FHandle <> nil then
  begin
    if AValue then ShowWindow(FHandle, SW_SHOW)
    else ShowWindow(FHandle, SW_HIDE);
  end;
  if Self.Parent <> nil then
    Self.Parent.Realign();
end;

procedure TWinControl.SetEnabled(AValue: Boolean);
var
  E: Int32;
begin
  inherited SetEnabled(AValue);
  if FHandle <> nil then
  begin
    if AValue then E := 1 else E := 0;
    EnableWindow(FHandle, E);
  end;
end;

procedure TWinControl.SetCaption(const AValue: string);
var
  W: TWideBuf;
begin
  inherited SetCaption(AValue);
  if FHandle <> nil then
  begin
    W := Utf8ToWide(AValue);
    SetWindowTextW(FHandle, WidePtr(W));
  end;
end;

function TWinControl.GetCaption(): string;
var
  Len: Int32;
  Buf: TWideBuf;
begin
  if FHandle = nil then Exit(inherited GetCaption());
  Len := GetWindowTextLengthW(FHandle);
  if Len <= 0 then Exit('');
  SetLength(Buf, Len + 1);
  Len := GetWindowTextW(FHandle, @Buf[0], Len + 1);
  Result := WideToUtf8(@Buf[0], Len);
end;

function TWinControl.GetClientWidth(): Int32;
var
  RC: TRect;
begin
  if FHandle = nil then Exit(Width);
  GetClientRect(FHandle, @RC);
  Result := UnscaleValue(RC.Right - RC.Left);
end;

function TWinControl.GetClientHeight(): Int32;
var
  RC: TRect;
begin
  if FHandle = nil then Exit(Height);
  GetClientRect(FHandle, @RC);
  Result := UnscaleValue(RC.Bottom - RC.Top);
end;

function TWinControl.SetBoundsDeferred(var AHDwp: Pointer; ALeft, ATop, AWidth, AHeight: Int32): Boolean;
var
  SizeChanged: Boolean;
  NewDwp: Pointer;
begin
  if (FConstraints.MinWidth > 0) and (AWidth < FConstraints.MinWidth) then
    AWidth := FConstraints.MinWidth;
  if (FConstraints.MinHeight > 0) and (AHeight < FConstraints.MinHeight) then
    AHeight := FConstraints.MinHeight;
  if (FConstraints.MaxWidth > 0) and (AWidth > FConstraints.MaxWidth) then
    AWidth := FConstraints.MaxWidth;
  if (FConstraints.MaxHeight > 0) and (AHeight > FConstraints.MaxHeight) then
    AHeight := FConstraints.MaxHeight;
  if (ALeft = FLeft) and (ATop = FTop) and (AWidth = FWidth) and (AHeight = FHeight) then
    Exit(False);
  SizeChanged := (AWidth <> FWidth) or (AHeight <> FHeight);
  FLeft := ALeft;
  FTop := ATop;
  FWidth := AWidth;
  FHeight := AHeight;
  UpdateMargins();
  if FHandle <> nil then
  begin
    if AHDwp <> nil then
    begin
      NewDwp := DeferWindowPos(AHDwp, FHandle, nil,
        ScaleValue(ALeft), ScaleValue(ATop), ScaleValue(AWidth), ScaleValue(AHeight),
        SWP_NOZORDER or SWP_NOACTIVATE);
      if NewDwp <> nil then
        AHDwp := NewDwp
      else
        UpdatePhysicalBounds();
    end
    else
      UpdatePhysicalBounds();
  end
  else
    SizeChanged := False;
  Result := SizeChanged and (FHandle <> nil) and
    (GetWindowLongPtrW(FHandle, GWLP_WNDPROC) = Int64(@WinControlWndProc));
end;

procedure TWinControl.Realign;
var
  RL, RT, RR, RB, CW, CH: Int32;
  I: Int;
  C: TControl;
  NL, NT, NW, NH: Int32;
  HDwp: Pointer;
  ChildResized: array of Boolean;

  procedure PlaceChild(AIdx: Int; AChild: TControl; AL, AT, AW, AH: Int32);
  begin
    if AW < 8 then AW := 8;
    if AH < 8 then AH := 8;
    if AChild is TWinControl then
      ChildResized[AIdx] := TWinControl(AChild).SetBoundsDeferred(HDwp, AL, AT, AW, AH)
    else
      AChild.SetBounds(AL, AT, AW, AH);
  end;
begin
  if (FHandle = nil) or FRealigning then Exit;
  FRealigning := True;
  try
    CW := GetClientWidth();
    CH := GetClientHeight();
    RL := 0; RT := 0; RR := CW; RB := CH;

    SetLength(ChildResized, Length(FControls));
    for I := 0 to Length(ChildResized) - 1 do
      ChildResized[I] := False;

    if Length(FControls) > 1 then
      HDwp := BeginDeferWindowPos(Int32(Length(FControls)))
    else
      HDwp := nil;

    for I := 0 to Length(FControls) - 1 do
    begin
      C := FControls[I];
      if not C.Visible then Continue;
      if C.Align = alTop then
      begin
        PlaceChild(I, C, RL, RT, RR - RL, C.Height);
        RT := RT + C.Height;
      end
      else if C.Align = alBottom then
      begin
        PlaceChild(I, C, RL, RB - C.Height, RR - RL, C.Height);
        RB := RB - C.Height;
      end
      else if C.Align = alLeft then
      begin
        PlaceChild(I, C, RL, RT, C.Width, RB - RT);
        RL := RL + C.Width;
      end
      else if C.Align = alRight then
      begin
        PlaceChild(I, C, RR - C.Width, RT, C.Width, RB - RT);
        RR := RR - C.Width;
      end;
    end;

    for I := 0 to Length(FControls) - 1 do
    begin
      C := FControls[I];
      if not C.Visible then Continue;
      if C.Align = alClient then
        PlaceChild(I, C, RL, RT, RR - RL, RB - RT)
      else if C.Align = alNone then
      begin
        if (akLeft in C.Anchors) and (akRight in C.Anchors) then
        begin
          NL := C.Left;
          NW := CW - C.FRightMargin - NL;
        end
        else if (akRight in C.Anchors) and (not (akLeft in C.Anchors)) then
        begin
          NW := C.Width;
          NL := CW - C.FRightMargin - NW;
        end
        else
        begin
          NL := C.Left;
          NW := C.Width;
        end;

        if (akTop in C.Anchors) and (akBottom in C.Anchors) then
        begin
          NT := C.Top;
          NH := CH - C.FBottomMargin - NT;
        end
        else if (akBottom in C.Anchors) and (not (akTop in C.Anchors)) then
        begin
          NH := C.Height;
          NT := CH - C.FBottomMargin - NH;
        end
        else
        begin
          NT := C.Top;
          NH := C.Height;
        end;

        if (NL <> C.Left) or (NT <> C.Top) or (NW <> C.Width) or (NH <> C.Height) then
          PlaceChild(I, C, NL, NT, NW, NH);
      end;
    end;

    if HDwp <> nil then
      EndDeferWindowPos(HDwp);

    for I := 0 to Length(FControls) - 1 do
    begin
      C := FControls[I];
      if C.Visible and (C is TWinControl) and (C.Align <> alNone) and (not ChildResized[I]) then
        TWinControl(C).Realign();
    end;
  finally
    FRealigning := False;
  end;
end;

procedure TWinControl.ChangeScale(ANewDpi: UInt32);
var
  I: Int;
begin
  if ANewDpi < 96 then ANewDpi := 96;
  FCurrentDpi := ANewDpi;
  ApplyFontToHandle();
  if FParent <> nil then
    UpdatePhysicalBounds();
  for I := 0 to Length(FControls) - 1 do
  begin
    if FControls[I] is TWinControl then
      TWinControl(FControls[I]).ChangeScale(ANewDpi)
    else
      FControls[I].UpdatePhysicalBounds();
  end;
end;

procedure TWinControl.SetFocus;
begin
  if HandleNeeded() <> nil then
    gui.win32.SetFocus(FHandle);
end;

procedure TWinControl.Invalidate;
begin
  if FHandle <> nil then
    InvalidateRect(FHandle, nil, 0);
end;

procedure TWinControl.Update;
begin
  if FHandle <> nil then
    UpdateWindow(FHandle);
end;

procedure TWinControl.Refresh;
begin
  Invalidate();
  Update();
end;

procedure TWinControl.HandleCommand(ANotifyCode: UInt32; ACmdId: UInt32; ALParam: Int64); begin end;
procedure TWinControl.HandleNotify(ANm: PNMHdr); begin end;
function TWinControl.HandleNotifyResult(ANm: PNMHdr; var AHandled: Boolean): Int64;
begin
  AHandled := False;
  Result := 0;
end;
function TWinControl.HandleDrawItem(ADis: PDrawItemStruct): Boolean;
begin
  Result := False;
end;
function TWinControl.HandleMeasureItem(AMis: PMeasureItemStruct): Boolean;
begin
  Result := False;
end;
procedure TWinControl.DoDpiChanged(ANewDpi: UInt32); begin end;
procedure TWinControl.HandleHScroll; begin end;
procedure TWinControl.HandleTimer(ATimerId: UInt64); begin end;
procedure TWinControl.HandleContextMenu(AXScreen, AYScreen: Int32); begin end;
procedure TWinControl.HandleKeyDown(AVKey: UInt16);
var
  Ev: TKeyEvent;
begin
  Ev := FOnKeyDown;
  if Assigned(Ev) then Ev(Self, AVKey, []);
end;
procedure TWinControl.HandleDropFiles(AHDrop: Pointer);
var
  Count, I, Len: UInt32;
  Buf: TWideBuf;
  Files: TStringItems;
  Ev: TDropFilesEvent;
begin
  if AHDrop = nil then Exit;
  Files := TStringItems.Create();
  try
    try
      Count := DragQueryFileW(AHDrop, $FFFFFFFF, nil, 0);
      if Count > 0 then
      begin
        for I := 0 to Count - 1 do
        begin
          Len := DragQueryFileW(AHDrop, I, nil, 0);
          if Len > 0 then
          begin
            SetLength(Buf, Len + 1);
            if DragQueryFileW(AHDrop, I, @Buf[0], Len + 1) > 0 then
              Files.Add(WideToUtf8(@Buf[0], Int(Len)));
          end;
        end;
      end;
    finally
      DragFinish(AHDrop);
    end;
    Ev := FOnDropFiles;
    if Assigned(Ev) then Ev(Self, Files);
  finally
    Files.Free();
  end;
end;
function TWinControl.HandleCloseQuery(): Boolean; begin Result := True; end;
procedure TWinControl.HandleDestroy;
begin
  if (FHandle <> nil) and ((FAccessibleName <> '') or (FAccessibleRole <> arNone)) then
    ClearHwndAccessibleProps(FHandle);
  UnregisterWinControl(Self);
  FHandle := nil;
end;

procedure TWinControl.DoPaint;
var
  Ev: TNotifyEvent;
begin
  Ev := FOnPaint;
  if Assigned(Ev) then Ev(Self);
end;

procedure TWinControl.SyncHintToHandle;
var
  Ti: TToolInfoW;
  W: TWideBuf;
begin
  if FHandle = nil then Exit;
  EnsureToolTipWindow();
  if GToolTipHwnd = nil then Exit;
  Ti.CbSize := SizeOf(TToolInfoW);
  Ti.UFlags := TTF_IDISHWND or TTF_SUBCLASS;
  Ti.Hwnd := FHandle;
  Ti.UId := UInt64(FHandle);
  Ti.Rect.Left := 0;
  Ti.Rect.Top := 0;
  Ti.Rect.Right := 0;
  Ti.Rect.Bottom := 0;
  Ti.HInst := nil;
  Ti.LParam := 0;
  Ti.LpReserved := nil;
  if FShowHint and (Length(FHint) > 0) then
  begin
    W := Utf8ToWide(FHint);
    Ti.LpszText := WidePtr(W);
    if SendMessageW(GToolTipHwnd, TTM_ADDTOOLW, 0, Int64(@Ti)) = 0 then
      SendMessageW(GToolTipHwnd, TTM_UPDATETIPTEXTW, 0, Int64(@Ti));
  end
  else
  begin
    W := Utf8ToWide('');
    Ti.LpszText := WidePtr(W);
    SendMessageW(GToolTipHwnd, TTM_UPDATETIPTEXTW, 0, Int64(@Ti));
  end;
end;

procedure TWinControl.BringToFront;
begin
  if HandleNeeded() <> nil then
    SetWindowPos(FHandle, Pointer(HWND_TOP), 0, 0, 0, 0,
      SWP_NOMOVE or SWP_NOSIZE or SWP_NOACTIVATE);
end;

procedure TWinControl.SendToBack;
begin
  if HandleNeeded() <> nil then
    SetWindowPos(FHandle, Pointer(HWND_BOTTOM), 0, 0, 0, 0,
      SWP_NOMOVE or SWP_NOSIZE or SWP_NOACTIVATE);
end;

procedure TWinControl.HandleHScrollCode(ACode, AThumbPos: Int32); begin end;
procedure TWinControl.HandleVScrollCode(ACode, AThumbPos: Int32); begin end;

procedure TWinControl.HandleCaptureChanged; begin end;
function TWinControl.CanHandleMouseWheel(): Boolean;
begin
  Result := Assigned(FOnMouseWheel);
end;

procedure TWinControl.DoMouseWheel(ADelta, AX, AY: Int32);
var
  Ev: TMouseWheelEvent;
begin
  Ev := FOnMouseWheel;
  if Assigned(Ev) then Ev(Self, ADelta, AX, AY);
end;

function DispatchMouseWheelMessage(var AMsg: TMsg): Boolean;
var
  Delta, SX, SY: Int32;
  HoverH, RootMsg, RootHover, WalkH: Pointer;
  Target: TWinControl;
  Pt: TPoint;
begin
  if AMsg.Message <> WM_MOUSEWHEEL then Exit(False);
  Delta := Int32(Int16((UInt64(AMsg.WParam) shr 16) and $FFFF));
  SX := SignedLo16(AMsg.LParam);
  SY := SignedHi16(AMsg.LParam);
  HoverH := WindowFromPointPacked(UInt64(UInt32(SX)) or (UInt64(UInt32(SY)) shl 32));
  if HoverH = nil then Exit(False);
  RootMsg := GetAncestor(AMsg.Hwnd, GA_ROOT);
  RootHover := GetAncestor(HoverH, GA_ROOT);
  if (RootMsg <> nil) and (RootHover <> RootMsg) then Exit(False);

  WalkH := HoverH;
  while WalkH <> nil do
  begin
    Target := FindWinControl(WalkH);
    if (Target <> nil) and Target.Visible and Target.Enabled and Target.CanHandleMouseWheel() then
    begin
      Pt.X := SX;
      Pt.Y := SY;
      ScreenToClient(WalkH, @Pt);
      Target.DoMouseWheel(Delta, Target.UnscaleValue(Pt.X), Target.UnscaleValue(Pt.Y));
      Exit(True);
    end;
    if WalkH = RootHover then Break;
    WalkH := GetParent(WalkH);
  end;

  if HoverH <> AMsg.Hwnd then
    AMsg.Hwnd := HoverH;
  Result := False;
end;

end.
