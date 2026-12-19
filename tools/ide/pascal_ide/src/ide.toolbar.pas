{
  Delphi 2010 Aero Icon Toolbar & Dock Header Controls for Pascal Win64 IDE
  - Uses real 16x16 embedded Silk icons (ide.icons) with DPI-aware DrawIconEx
  - Delphi 2010 silver-blue surface (#F3F6FB) + Light/Dark theme support
  - Dynamic '>>' overflow popup menu when window narrows
}
unit ide.toolbar;

interface

uses
  gui.win32,
  gui.classes,
  gui.graphics,
  gui.controls,
  gui.menus,
  gui.comctrls,
  ide.icons;

type
  TToolIconKind = (
    icSep,
    icNewProj,
    icOpenProj,
    icNewFile,
    icOpenFile,
    icSave,
    icSaveAll,
    icUndo,
    icRedo,
    icCut,
    icCopy,
    icPaste,
    icFind,
    icCheck,
    icBuild,
    icRun,
    icTest,
    icDebug,
    icContinue,
    icPause,
    icStepOver,
    icStepInto,
    icStepOut,
    icStop,
    icToggleForm,
    icGoDef,
    icUsages,
    icProjOpts,
    icFormat,
    icDocs,
    icSettings,
    icAbout,
    icInsertSym,
    icAddUses,
    icDocHome,
    icDocBack,
    icDocExt
  );

  TIdeToolItem = record
    Id: string;
    Icon: TToolIconKind;
    Caption: string;
    Hint: string;
    Enabled: Boolean;
    OnClick: TNotifyEvent;
    DrawX: Int32;
    DrawW: Int32;
    VisibleInBar: Boolean;
  end;

  THoverHintEvent = procedure(Sender: TObject; const AHint: string) of object;
  TIdeTabIndexEvent = procedure(Sender: TObject; AIndex: Int32) of object;

  TIdeTabStripItem = record
    Caption: string;
    DrawX: Int32;
    DrawW: Int32;
    CloseL: Int32;
    CloseT: Int32;
    CloseR: Int32;
    CloseB: Int32;
    VisibleInBar: Boolean;
  end;

  TIdeToolBar = class (TWinControl)
  private
    FItems: array of TIdeToolItem;
    FHoverIdx: Int32;
    FPressedIdx: Int32;
    FOverflowVisible: Boolean;
    FOverflowX: Int32;
    FOverflowW: Int32;
    FOverflowHover: Boolean;
    FOverflowMenu: TPopupMenu;
    FDarkMode: Boolean;
    FToolTip: TToolTip;
    FTipAttached: Boolean;
    FLastTipText: string;
    FOnHoverHint: THoverHintEvent;
    procedure ComputeLayout;
    function HitTestIdx(AX, AY: Int32; out AIsOverflow: Boolean): Int32;
    function IconResIdForKind(AIcon: TToolIconKind): Int32;
    procedure ShowOverflowPopup;
    procedure SetDarkMode(AValue: Boolean);
    procedure UpdateHoverTip(const ATip: string);
  protected
    procedure DoPaint; override;
    procedure DoMouseMove(AX, AY: Int32); override;
    procedure DoMouseLeave; override;
    procedure DoMouseDown(AButton: TMouseButton; AX, AY: Int32); override;
    procedure DoMouseUp(AButton: TMouseButton; AX, AY: Int32); override;
    procedure DoResize; override;
    procedure HandleCommand(ANotifyCode: UInt32; ACmdId: UInt32; ALParam: Int64); override;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    procedure ClearItems;
    function AddItem(const AId: string; AIcon: TToolIconKind;
      const ACaption, AHint: string; AOnClick: TNotifyEvent): Int32;
    procedure AddSeparator;
    procedure SetItemEnabled(const AId: string; AEnabled: Boolean);
    procedure SetItemCaptionHint(const AId: string; const ACaption, AHint: string);
    procedure SetItemIcon(const AId: string; AIcon: TToolIconKind);
    function OverflowCount(): Int32;
    function GetItemTooltip(AIndex: Int32): string;
    property DarkMode: Boolean read FDarkMode write SetDarkMode;
    property OnHoverHint: THoverHintEvent read FOnHoverHint write FOnHoverHint;
  end;

  TIdeDockHeader = class (TWinControl)
  private
    FIconResId: Int32;
    FDarkMode: Boolean;
    procedure SetIconResId(AValue: Int32);
    procedure SetDarkMode(AValue: Boolean);
  protected
    procedure DoPaint; override;
    procedure SetCaption(const AValue: string); override;
  public
    constructor Create(AOwner: TComponent); override;
    property IconResId: Int32 read FIconResId write SetIconResId;
    property DarkMode: Boolean read FDarkMode write SetDarkMode;
  end;

  TIdeTabStrip = class (TWinControl)
  private
    FItems: array of TIdeTabStripItem;
    FActiveIndex: Int32;
    FHoverIdx: Int32;
    FHoverCloseIdx: Int32;
    FPressedCloseIdx: Int32;
    FDarkMode: Boolean;
    FOverflowVisible: Boolean;
    FOverflowX: Int32;
    FOverflowW: Int32;
    FOverflowHover: Boolean;
    FOverflowMenu: TPopupMenu;
    FToolTip: TToolTip;
    FTipAttached: Boolean;
    FLastTipText: string;
    FOnTabSelect: TIdeTabIndexEvent;
    FOnTabClose: TIdeTabIndexEvent;
    FOnHoverHint: THoverHintEvent;
    procedure ComputeLayout;
    function HitTestTab(AX, AY: Int32; out AIsOverflow: Boolean): Int32;
    procedure ShowOverflowPopup;
    procedure HandleOverflowItemClick(Sender: TObject);
    procedure SetActiveIndex(AValue: Int32);
    procedure SetDarkMode(AValue: Boolean);
    procedure UpdateHoverTip(const ATip: string);
  protected
    procedure DoPaint; override;
    procedure DoMouseMove(AX, AY: Int32); override;
    procedure DoMouseLeave; override;
    procedure DoMouseDown(AButton: TMouseButton; AX, AY: Int32); override;
    procedure DoMouseUp(AButton: TMouseButton; AX, AY: Int32); override;
    procedure DoResize; override;
    procedure HandleCommand(ANotifyCode: UInt32; ACmdId: UInt32; ALParam: Int64); override;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    function AddTab(const ACaption: string): Int32;
    procedure RemoveTab(AIndex: Int32);
    procedure SetTabCaption(AIndex: Int32; const ACaption: string);
    function TabCount(): Int32;
    function HitTestCloseButton(AX, AY: Int32): Int32;
    function GetCloseButtonCenter(AIndex: Int32; out AX, AY: Int32): Boolean;
    property ActiveIndex: Int32 read FActiveIndex write SetActiveIndex;
    property DarkMode: Boolean read FDarkMode write SetDarkMode;
    property OnTabSelect: TIdeTabIndexEvent read FOnTabSelect write FOnTabSelect;
    property OnTabClose: TIdeTabIndexEvent read FOnTabClose write FOnTabClose;
    property OnHoverHint: THoverHintEvent read FOnHoverHint write FOnHoverHint;
  end;

implementation

const
  LOCAL_TTM_POP = WM_USER + 28;

function TrimTabHint(const S: string): string;
var
  L, R: Int32;
begin
  L := 0;
  R := Length(S) - 1;
  while (L <= R) and (S[L] <= ' ') do Inc(L);
  while (R >= L) and (S[R] <= ' ') do Dec(R);
  if R < L then Exit('');
  Result := Copy(S, L, R - L + 1);
end;

{ Strip any #9 shortcut suffix from menu-derived captions before building tooltips. }
function FormatToolTipText(const ACaption, AHint: string): string;
var
  TabPos: Int32;
  CleanCap, CleanHint: string;
begin
  TabPos := Pos(#9, ACaption);
  if TabPos >= 0 then
    CleanCap := TrimTabHint(Copy(ACaption, 0, TabPos))
  else
    CleanCap := TrimTabHint(ACaption);
  CleanHint := TrimTabHint(AHint);
  if (CleanHint = '') or (CleanHint = CleanCap) then Exit(CleanCap);
  if CleanCap = '' then Exit(CleanHint);
  if (Length(CleanHint) <= 16) and (Pos(' ', CleanHint) < 0) then
    Exit(CleanCap + ' (' + CleanHint + ')');
  Result := CleanCap + ' - ' + CleanHint;
end;

{ Shared dynamic hover tooltip updater for single-HWND owner-drawn strips. }
procedure ApplyDynamicHoverTip(AControl: TWinControl; const ATip: string;
  var AToolTip: TToolTip; var AAttached: Boolean; var ALastTip: string);
begin
  if ATip = ALastTip then Exit;
  ALastTip := ATip;
  if ATip = '' then
  begin
    if (AToolTip <> nil) and AAttached then
    begin
      if AToolTip.Handle <> nil then
        SendMessageW(AToolTip.Handle, LOCAL_TTM_POP, 0, 0);
      AToolTip.UpdateText(AControl, '');
    end;
    Exit;
  end;
  if AToolTip = nil then
  begin
    AToolTip := TToolTip.Create(nil);
    AToolTip.DelayMs := 300;
    AToolTip.MaxWidth := 320;
  end;
  if not AAttached then
  begin
    AToolTip.Attach(AControl, ATip);
    AAttached := True;
  end
  else
  begin
    if AToolTip.Handle <> nil then
      SendMessageW(AToolTip.Handle, LOCAL_TTM_POP, 0, 0);
    AToolTip.UpdateText(AControl, ATip);
  end;
end;

{ TIdeToolBar }

constructor TIdeToolBar.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  Height := 38;
  Width := 880;
  DoubleBuffered := True;
  CustomPaint := True;
  Color := RGB(243, 246, 251);
  FHoverIdx := -1;
  FPressedIdx := -1;
  FOverflowVisible := False;
  FOverflowX := 0;
  FOverflowW := 24;
  FOverflowHover := False;
  FOverflowMenu := nil;
  FDarkMode := False;
  FToolTip := nil;
  FTipAttached := False;
  FLastTipText := '';
  Font.Name := 'Segoe UI';
  Font.Size := 8;
end;

destructor TIdeToolBar.Destroy;
var
  I: Int32;
begin
  FOnHoverHint := nil;
  if FToolTip <> nil then
  begin
    FToolTip.Free();
    FToolTip := nil;
  end;
  FTipAttached := False;
  FLastTipText := '';
  if FOverflowMenu <> nil then
  begin
    FOverflowMenu.Free();
    FOverflowMenu := nil;
  end;
  for I := 0 to Length(FItems) - 1 do
  begin
    FItems[I].Id := '';
    FItems[I].Caption := '';
    FItems[I].Hint := '';
    FItems[I].OnClick := nil;
  end;
  SetLength(FItems, 0);
  inherited Destroy();
end;

procedure TIdeToolBar.UpdateHoverTip(const ATip: string);
begin
  ApplyDynamicHoverTip(Self, ATip, FToolTip, FTipAttached, FLastTipText);
end;

procedure TIdeToolBar.SetDarkMode(AValue: Boolean);
begin
  if FDarkMode = AValue then Exit;
  FDarkMode := AValue;
  if FDarkMode then Color := RGB(37, 42, 52)
  else Color := RGB(243, 246, 251);
  Invalidate();
end;

procedure TIdeToolBar.ClearItems;
var
  I: Int32;
begin
  for I := 0 to Length(FItems) - 1 do
  begin
    FItems[I].Id := '';
    FItems[I].Caption := '';
    FItems[I].Hint := '';
    FItems[I].OnClick := nil;
  end;
  SetLength(FItems, 0);
  FHoverIdx := -1;
  FPressedIdx := -1;
  UpdateHoverTip('');
  Invalidate();
end;

function TIdeToolBar.AddItem(const AId: string; AIcon: TToolIconKind;
  const ACaption, AHint: string; AOnClick: TNotifyEvent): Int32;
var
  N: Int32;
begin
  N := Int32(Length(FItems));
  SetLength(FItems, N + 1);
  FItems[N].Id := AId;
  FItems[N].Icon := AIcon;
  FItems[N].Caption := ACaption;
  FItems[N].Hint := AHint;
  FItems[N].Enabled := True;
  FItems[N].OnClick := AOnClick;
  FItems[N].DrawX := 0;
  FItems[N].DrawW := 26;
  FItems[N].VisibleInBar := True;
  Result := N;
  Invalidate();
end;

procedure TIdeToolBar.AddSeparator;
var
  N: Int32;
begin
  N := Int32(Length(FItems));
  SetLength(FItems, N + 1);
  FItems[N].Id := '';
  FItems[N].Icon := icSep;
  FItems[N].Caption := '';
  FItems[N].Hint := '';
  FItems[N].Enabled := False;
  FItems[N].OnClick := nil;
  FItems[N].DrawX := 0;
  FItems[N].DrawW := 8;
  FItems[N].VisibleInBar := True;
  Invalidate();
end;

procedure TIdeToolBar.SetItemEnabled(const AId: string; AEnabled: Boolean);
var
  I: Int32;
begin
  for I := 0 to Length(FItems) - 1 do
    if FItems[I].Id = AId then
  begin
    if FItems[I].Enabled <> AEnabled then
    begin
      FItems[I].Enabled := AEnabled;
      Invalidate();
    end;
    Exit;
  end;
end;

procedure TIdeToolBar.SetItemCaptionHint(const AId: string; const ACaption, AHint: string);
var
  I: Int32;
begin
  for I := 0 to Length(FItems) - 1 do
    if FItems[I].Id = AId then
  begin
    FItems[I].Caption := ACaption;
    FItems[I].Hint := AHint;
    Invalidate();
    Exit;
  end;
end;

procedure TIdeToolBar.SetItemIcon(const AId: string; AIcon: TToolIconKind);
var
  I: Int32;
begin
  for I := 0 to Length(FItems) - 1 do
    if FItems[I].Id = AId then
  begin
    if FItems[I].Icon <> AIcon then
    begin
      FItems[I].Icon := AIcon;
      Invalidate();
    end;
    Exit;
  end;
end;

procedure TIdeToolBar.ComputeLayout;
var
  I, X, BW, MaxX, CW: Int32;
  NeedOverflow: Boolean;
begin
  CW := ClientWidth;
  if CW <= 0 then CW := Width;
  FOverflowW := 24;
  NeedOverflow := False;
  X := 6;
  for I := 0 to Length(FItems) - 1 do
  begin
    if FItems[I].Icon = icSep then BW := 8
    else BW := 30;
    FItems[I].DrawW := BW;
    if X + BW > CW - 4 then
      NeedOverflow := True;
    X := X + BW + 2;
  end;

  if NeedOverflow then MaxX := CW - FOverflowW - 6 else MaxX := CW - 4;
  X := 6;
  FOverflowVisible := NeedOverflow;
  FOverflowX := CW - FOverflowW - 4;
  if FOverflowX < 4 then FOverflowX := 4;

  for I := 0 to Length(FItems) - 1 do
  begin
    FItems[I].DrawX := X;
    if (not NeedOverflow) or (X + FItems[I].DrawW <= MaxX) then
    begin
      FItems[I].VisibleInBar := True;
      X := X + FItems[I].DrawW + 2;
    end
    else
      FItems[I].VisibleInBar := False;
  end;
end;

function TIdeToolBar.OverflowCount(): Int32;
var
  I: Int32;
begin
  ComputeLayout();
  Result := 0;
  for I := 0 to Length(FItems) - 1 do
    if (FItems[I].Icon <> icSep) and (not FItems[I].VisibleInBar) then
      Inc(Result);
end;

function TIdeToolBar.GetItemTooltip(AIndex: Int32): string;
begin
  if (AIndex < 0) or (AIndex >= Int32(Length(FItems))) then Exit('');
  if FItems[AIndex].Icon = icSep then Exit('');
  Result := FormatToolTipText(FItems[AIndex].Caption, FItems[AIndex].Hint);
end;

function TIdeToolBar.HitTestIdx(AX, AY: Int32; out AIsOverflow: Boolean): Int32;
var
  I: Int32;
begin
  AIsOverflow := False;
  Result := -1;
  if (AY < 2) or (AY > ClientHeight - 2) then Exit;
  ComputeLayout();
  if FOverflowVisible and (AX >= FOverflowX) and (AX <= FOverflowX + FOverflowW) then
  begin
    AIsOverflow := True;
    Exit(-1);
  end;
  for I := 0 to Length(FItems) - 1 do
  begin
    if FItems[I].VisibleInBar and (FItems[I].Icon <> icSep) then
      if (AX >= FItems[I].DrawX) and (AX < FItems[I].DrawX + FItems[I].DrawW) then
        Exit(I);
  end;
end;

function TIdeToolBar.IconResIdForKind(AIcon: TToolIconKind): Int32;
begin
  case AIcon of
    icNewProj: Result := ICO_NEW_PROJ;
    icOpenProj: Result := ICO_OPEN_PROJ_ALT;
    icNewFile: Result := ICO_NEW_FILE;
    icOpenFile: Result := ICO_OPEN_FILE;
    icSave: Result := ICO_SAVE;
    icSaveAll: Result := ICO_SAVE_ALL;
    icUndo: Result := ICO_UNDO;
    icRedo: Result := ICO_REDO;
    icCut: Result := ICO_CUT;
    icCopy: Result := ICO_COPY;
    icPaste: Result := ICO_PASTE;
    icFind: Result := ICO_FIND;
    icCheck: Result := ICO_CHECK;
    icBuild: Result := ICO_BUILD;
    icRun: Result := ICO_RUN;
    icContinue: Result := ICO_CONTINUE;
    icTest: Result := ICO_TEST;
    icDebug: Result := ICO_DEBUG;
    icPause: Result := ICO_PAUSE;
    icStepOver: Result := ICO_STEP_OVER;
    icStepInto: Result := ICO_STEP_INTO;
    icStepOut: Result := ICO_STEP_OUT;
    icStop: Result := ICO_STOP;
    icToggleForm: Result := ICO_TOGGLE_FORM;
    icGoDef: Result := ICO_GODEF;
    icUsages: Result := ICO_USAGES_ALT;
    icProjOpts: Result := ICO_PROJ_OPTS_ALT;
    icFormat: Result := ICO_FORMAT;
    icDocs: Result := ICO_DOCS;
    icSettings: Result := ICO_SETTINGS;
    icAbout: Result := ICO_ABOUT;
    icInsertSym: Result := ICO_INSERT_SYM;
    icAddUses: Result := ICO_ADD_USES;
    icDocHome: Result := ICO_DOC_HOME;
    icDocBack: Result := ICO_DOC_BACK;
    icDocExt: Result := ICO_DOC_EXT;
  else
    Result := 0;
  end;
end;

procedure TIdeToolBar.DoPaint;
var
  C: TCanvas;
  CW, CH, I, BX, BW, IX, IY, ResId, IconSz: Int32;
  HovBg, HovBd, PressBg, LineCol, SepCol: UInt32;
begin
  C := Self.Canvas;
  if C = nil then Exit;
  CW := ClientWidth;
  CH := ClientHeight;
  C.Brush.Color := Color;
  C.FillRect(0, 0, CW, CH);

  if FDarkMode then
  begin
    LineCol := RGB(56, 66, 82);
    SepCol := RGB(72, 82, 98);
    HovBg := RGB(55, 68, 90);
    HovBd := RGB(96, 145, 210);
    PressBg := RGB(44, 56, 76);
  end
  else
  begin
    LineCol := RGB(199, 211, 227);
    SepCol := RGB(194, 206, 222);
    HovBg := RGB(214, 230, 250);
    HovBd := RGB(125, 162, 206);
    PressBg := RGB(192, 216, 245);
  end;

  C.Pen.Color := LineCol;
  C.MoveTo(0, CH - 1);
  C.LineTo(CW, CH - 1);

  ComputeLayout();
  C.Font.Assign(Font);

  for I := 0 to Length(FItems) - 1 do
  begin
    if not FItems[I].VisibleInBar then Continue;
    BX := FItems[I].DrawX;
    BW := FItems[I].DrawW;

    if FItems[I].Icon = icSep then
    begin
      C.Pen.Color := SepCol;
      C.MoveTo(BX + BW div 2, 6);
      C.LineTo(BX + BW div 2, CH - 7);
      Continue;
    end;

    if FItems[I].Enabled and ((Int32(I) = FPressedIdx) or (Int32(I) = FHoverIdx)) then
    begin
      if Int32(I) = FPressedIdx then C.Brush.Color := PressBg
      else C.Brush.Color := HovBg;
      C.Pen.Color := HovBd;
      C.RoundRect(BX, 3, BX + BW, CH - 3, 4, 4);
    end;

    ResId := IconResIdForKind(FItems[I].Icon);
    IconSz := 20;
    IX := BX + (BW - IconSz) div 2;
    IY := (CH - IconSz) div 2;
    DrawIdeIcon(C.Handle, ResId, ScaleValue(IX), ScaleValue(IY), ScaleValue(IconSz), FItems[I].Enabled);
  end;

  if FOverflowVisible then
  begin
    if FOverflowHover then
    begin
      C.Brush.Color := HovBg;
      C.Pen.Color := HovBd;
    end
    else
    begin
      C.Brush.Color := Color;
      C.Pen.Color := LineCol;
    end;
    C.RoundRect(FOverflowX, 4, FOverflowX + FOverflowW, CH - 4, 3, 3);
    if FDarkMode then C.Font.Color := RGB(226, 232, 240)
    else C.Font.Color := RGB(30, 57, 91);
    C.TextRect(FOverflowX, 4, FOverflowX + FOverflowW, CH - 4, '>>',
      DT_CENTER or DT_VCENTER or DT_SINGLELINE or DT_NOPREFIX);
  end;
end;

procedure TIdeToolBar.DoMouseMove(AX, AY: Int32);
var
  Idx: Int32;
  IsOv: Boolean;
  H: string;
begin
  inherited DoMouseMove(AX, AY);
  Idx := HitTestIdx(AX, AY, IsOv);
  if (Idx <> FHoverIdx) or (IsOv <> FOverflowHover) then
  begin
    FHoverIdx := Idx;
    FOverflowHover := IsOv;
    Invalidate();
    H := '';
    if IsOv then H := 'More toolbar commands (>>)'
    else if (Idx >= 0) and (Idx < Int32(Length(FItems))) then
      H := FormatToolTipText(FItems[Idx].Caption, FItems[Idx].Hint);
    UpdateHoverTip(H);
    if Assigned(FOnHoverHint) then
      FOnHoverHint(Self, H);
  end;
end;

procedure TIdeToolBar.DoMouseLeave;
begin
  inherited DoMouseLeave();
  UpdateHoverTip('');
  if (FHoverIdx >= 0) or (FPressedIdx >= 0) or FOverflowHover then
  begin
    FHoverIdx := -1;
    FPressedIdx := -1;
    FOverflowHover := False;
    Invalidate();
    if Assigned(FOnHoverHint) then
      FOnHoverHint(Self, '');
  end;
end;

procedure TIdeToolBar.ShowOverflowPopup;
var
  I: Int32;
  Mi: TMenuItem;
  R: TRect;
  PT: TPoint;
begin
  ComputeLayout();
  if FOverflowMenu <> nil then
  begin
    FOverflowMenu.Free();
    FOverflowMenu := nil;
  end;
  FOverflowMenu := TPopupMenu.Create(nil);
  for I := 0 to Length(FItems) - 1 do
  begin
    if (not FItems[I].VisibleInBar) and (FItems[I].Icon <> icSep) then
    begin
      Mi := FOverflowMenu.AddItem(FItems[I].Caption + ' - ' + FItems[I].Hint, FItems[I].OnClick);
      Mi.Enabled := FItems[I].Enabled;
    end;
  end;
  GetWindowRect(HandleNeeded(), @R);
  PT.X := R.Left + ScaleValue(FOverflowX);
  PT.Y := R.Bottom;
  FOverflowMenu.Popup(HandleNeeded(), PT.X, PT.Y);
end;

procedure TIdeToolBar.DoMouseDown(AButton: TMouseButton; AX, AY: Int32);
var
  Idx: Int32;
  IsOv: Boolean;
begin
  inherited DoMouseDown(AButton, AX, AY);
  UpdateHoverTip('');
  if AButton <> mbLeft then Exit;
  Idx := HitTestIdx(AX, AY, IsOv);
  if IsOv then
  begin
    ShowOverflowPopup();
    Exit;
  end;
  if (Idx >= 0) and (Idx < Length(FItems)) and FItems[Idx].Enabled then
  begin
    FPressedIdx := Idx;
    Invalidate();
  end;
end;

procedure TIdeToolBar.DoMouseUp(AButton: TMouseButton; AX, AY: Int32);
var
  Idx, PrevPressed: Int32;
  IsOv: Boolean;
  Ev: TNotifyEvent;
begin
  inherited DoMouseUp(AButton, AX, AY);
  if AButton <> mbLeft then Exit;
  PrevPressed := FPressedIdx;
  FPressedIdx := -1;
  Invalidate();
  Idx := HitTestIdx(AX, AY, IsOv);
  if (not IsOv) and (Idx >= 0) and (Idx = PrevPressed) and
    (Idx < Length(FItems)) and FItems[Idx].Enabled then
  begin
    Ev := FItems[Idx].OnClick;
    if Assigned(Ev) then Ev(Self);
  end;
end;

procedure TIdeToolBar.DoResize;
begin
  inherited DoResize();
  Invalidate();
end;

procedure TIdeToolBar.HandleCommand(ANotifyCode: UInt32; ACmdId: UInt32; ALParam: Int64);
begin
  if (FOverflowMenu <> nil) and FOverflowMenu.DispatchCommand(ACmdId) then Exit;
  inherited HandleCommand(ANotifyCode, ACmdId, ALParam);
end;

{ TIdeDockHeader }

constructor TIdeDockHeader.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  Height := 24;
  Width := 240;
  DoubleBuffered := True;
  CustomPaint := True;
  FIconResId := 0;
  FDarkMode := False;
  Color := RGB(220, 230, 244);
  Font.Name := 'Segoe UI';
  Font.Size := 9;
  Font.Style := [fsBold];
end;

procedure TIdeDockHeader.SetIconResId(AValue: Int32);
begin
  if FIconResId = AValue then Exit;
  FIconResId := AValue;
  Invalidate();
end;

procedure TIdeDockHeader.SetDarkMode(AValue: Boolean);
begin
  if FDarkMode = AValue then Exit;
  FDarkMode := AValue;
  if FDarkMode then Color := RGB(43, 53, 68)
  else Color := RGB(220, 230, 244);
  Invalidate();
end;

procedure TIdeDockHeader.SetCaption(const AValue: string);
begin
  inherited SetCaption(AValue);
  Invalidate();
end;

procedure TIdeDockHeader.DoPaint;
var
  C: TCanvas;
  CW, CH, TxtX: Int32;
  BdCol, TopBg, BotBg, TxtCol: UInt32;
begin
  C := Self.Canvas;
  if C = nil then Exit;
  CW := ClientWidth;
  CH := ClientHeight;

  if FDarkMode then
  begin
    TopBg := RGB(48, 58, 74);
    BotBg := RGB(38, 46, 58);
    BdCol := RGB(64, 76, 94);
    TxtCol := RGB(226, 232, 240);
  end
  else
  begin
    TopBg := RGB(237, 242, 250);
    BotBg := RGB(214, 226, 242);
    BdCol := RGB(184, 199, 220);
    TxtCol := RGB(30, 57, 91);
  end;

  C.Brush.Color := TopBg;
  C.FillRect(0, 0, CW, CH div 2);
  C.Brush.Color := BotBg;
  C.FillRect(0, CH div 2, CW, CH);

  C.Pen.Color := BdCol;
  C.MoveTo(0, 0); C.LineTo(CW, 0);
  C.MoveTo(0, CH - 1); C.LineTo(CW, CH - 1);

  TxtX := 8;
  if FIconResId > 0 then
  begin
    DrawIdeIcon(C.Handle, FIconResId, ScaleValue(6), ScaleValue((CH - 16) div 2), ScaleValue(16), True);
    TxtX := 26;
  end;

  C.Font.Assign(Font);
  C.Font.Color := TxtCol;
  C.TextRect(TxtX, 2, CW - 6, CH - 2, Caption,
    DT_LEFT or DT_VCENTER or DT_SINGLELINE or DT_NOPREFIX);
end;

{ TIdeTabStrip }

const
  LOCAL_DT_END_ELLIPSIS = $00008000;

constructor TIdeTabStrip.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  Height := 30;
  Width := 600;
  DoubleBuffered := True;
  CustomPaint := True;
  Color := RGB(236, 241, 248);
  Font.Name := 'Segoe UI';
  Font.Size := 9;
  FActiveIndex := -1;
  FHoverIdx := -1;
  FHoverCloseIdx := -1;
  FPressedCloseIdx := -1;
  FDarkMode := False;
  FOverflowVisible := False;
  FOverflowX := 0;
  FOverflowW := 24;
  FOverflowHover := False;
  FOverflowMenu := nil;
  FToolTip := nil;
  FTipAttached := False;
  FLastTipText := '';
end;

destructor TIdeTabStrip.Destroy;
var
  I: Int32;
begin
  FOnTabSelect := nil;
  FOnTabClose := nil;
  FOnHoverHint := nil;
  if FToolTip <> nil then
  begin
    FToolTip.Free();
    FToolTip := nil;
  end;
  FTipAttached := False;
  FLastTipText := '';
  if FOverflowMenu <> nil then
  begin
    FOverflowMenu.Free();
    FOverflowMenu := nil;
  end;
  for I := 0 to Length(FItems) - 1 do
    FItems[I].Caption := '';
  SetLength(FItems, 0);
  inherited Destroy();
end;

procedure TIdeTabStrip.UpdateHoverTip(const ATip: string);
begin
  ApplyDynamicHoverTip(Self, ATip, FToolTip, FTipAttached, FLastTipText);
end;

procedure TIdeTabStrip.SetDarkMode(AValue: Boolean);
begin
  if FDarkMode = AValue then Exit;
  FDarkMode := AValue;
  if FDarkMode then Color := RGB(32, 37, 46)
  else Color := RGB(236, 241, 248);
  Invalidate();
end;

procedure TIdeTabStrip.SetActiveIndex(AValue: Int32);
begin
  if (AValue < -1) or (AValue >= Int32(Length(FItems))) then Exit;
  if FActiveIndex = AValue then Exit;
  FActiveIndex := AValue;
  Invalidate();
end;

function TIdeTabStrip.AddTab(const ACaption: string): Int32;
var
  N: Int32;
begin
  N := Int32(Length(FItems));
  SetLength(FItems, N + 1);
  FItems[N].Caption := ACaption;
  FItems[N].DrawX := 0;
  FItems[N].DrawW := 120;
  FItems[N].CloseL := 0;
  FItems[N].CloseT := 0;
  FItems[N].CloseR := 0;
  FItems[N].CloseB := 0;
  FItems[N].VisibleInBar := True;
  Result := N;
  Invalidate();
end;

procedure TIdeTabStrip.RemoveTab(AIndex: Int32);
var
  I, Last: Int32;
begin
  if (AIndex < 0) or (AIndex >= Int32(Length(FItems))) then Exit;
  for I := AIndex to Int32(Length(FItems)) - 2 do
    FItems[I] := FItems[I + 1];
  Last := Int32(Length(FItems)) - 1;
  FItems[Last].Caption := '';
  SetLength(FItems, Last);
  if Last = 0 then
    FActiveIndex := -1
  else if FActiveIndex >= Last then
    FActiveIndex := Last - 1;
  FHoverIdx := -1;
  FHoverCloseIdx := -1;
  FPressedCloseIdx := -1;
  UpdateHoverTip('');
  Invalidate();
end;

procedure TIdeTabStrip.SetTabCaption(AIndex: Int32; const ACaption: string);
begin
  if (AIndex < 0) or (AIndex >= Int32(Length(FItems))) then Exit;
  if FItems[AIndex].Caption = ACaption then Exit;
  FItems[AIndex].Caption := ACaption;
  Invalidate();
end;

function TIdeTabStrip.TabCount(): Int32;
begin
  Result := Int32(Length(FItems));
end;

procedure TIdeTabStrip.ComputeLayout;
var
  I, X, BW, MaxX, CW, CH: Int32;
  NeedOverflow: Boolean;
begin
  CW := ClientWidth;
  if CW <= 0 then CW := Width;
  CH := ClientHeight;
  if CH <= 0 then CH := Height;
  FOverflowW := 24;
  NeedOverflow := False;
  X := 4;
  for I := 0 to Length(FItems) - 1 do
  begin
    BW := Int32(Length(FItems[I].Caption)) * 7 + 44;
    if BW < 96 then BW := 96
    else if BW > 210 then BW := 210;
    FItems[I].DrawW := BW;
    if X + BW > CW - 4 then
      NeedOverflow := True;
    X := X + BW + 2;
  end;

  if NeedOverflow then MaxX := CW - FOverflowW - 6 else MaxX := CW - 4;
  X := 4;
  FOverflowVisible := NeedOverflow;
  FOverflowX := CW - FOverflowW - 4;
  if FOverflowX < 4 then FOverflowX := 4;

  for I := 0 to Length(FItems) - 1 do
  begin
    FItems[I].DrawX := X;
    if (not NeedOverflow) or (X + FItems[I].DrawW <= MaxX) then
    begin
      FItems[I].VisibleInBar := True;
      FItems[I].CloseL := X + FItems[I].DrawW - 22;
      FItems[I].CloseT := (CH - 16) div 2;
      FItems[I].CloseR := FItems[I].CloseL + 16;
      FItems[I].CloseB := FItems[I].CloseT + 16;
      X := X + FItems[I].DrawW + 2;
    end
    else
    begin
      FItems[I].VisibleInBar := False;
      FItems[I].CloseL := 0;
      FItems[I].CloseT := 0;
      FItems[I].CloseR := 0;
      FItems[I].CloseB := 0;
    end;
  end;
end;

function TIdeTabStrip.HitTestTab(AX, AY: Int32; out AIsOverflow: Boolean): Int32;
var
  I: Int32;
begin
  AIsOverflow := False;
  Result := -1;
  if (AY < 0) or (AY > ClientHeight) then Exit;
  ComputeLayout();
  if FOverflowVisible and (AX >= FOverflowX) and (AX <= FOverflowX + FOverflowW) then
  begin
    AIsOverflow := True;
    Exit(-1);
  end;
  for I := 0 to Length(FItems) - 1 do
  begin
    if FItems[I].VisibleInBar and
      (AX >= FItems[I].DrawX) and (AX < FItems[I].DrawX + FItems[I].DrawW) then
      Exit(I);
  end;
end;

function TIdeTabStrip.HitTestCloseButton(AX, AY: Int32): Int32;
var
  I: Int32;
begin
  Result := -1;
  ComputeLayout();
  for I := 0 to Length(FItems) - 1 do
  begin
    if FItems[I].VisibleInBar and
      (AX >= FItems[I].CloseL) and (AX <= FItems[I].CloseR) and
      (AY >= FItems[I].CloseT) and (AY <= FItems[I].CloseB) then
      Exit(I);
  end;
end;

function TIdeTabStrip.GetCloseButtonCenter(AIndex: Int32; out AX, AY: Int32): Boolean;
begin
  AX := 0;
  AY := 0;
  ComputeLayout();
  if (AIndex < 0) or (AIndex >= Int32(Length(FItems))) then Exit(False);
  if not FItems[AIndex].VisibleInBar then Exit(False);
  AX := (FItems[AIndex].CloseL + FItems[AIndex].CloseR) div 2;
  AY := (FItems[AIndex].CloseT + FItems[AIndex].CloseB) div 2;
  Result := True;
end;

procedure TIdeTabStrip.DoPaint;
var
  C: TCanvas;
  CW, CH, I, BX, BW, CL, CT, CR, CB, Pad: Int32;
  IsAct, IsHov, IsCloseHov, IsClosePress: Boolean;
  StripBg, ActBg, InactBg, HovBg, BdCol, AccCol, TxtCol, MutTxt, XCol, ClosePillBg, ClosePillBd: UInt32;
begin
  C := Self.Canvas;
  if C = nil then Exit;
  CW := ClientWidth;
  CH := ClientHeight;
  if FDarkMode then
  begin
    StripBg := RGB(32, 37, 46);
    ActBg := RGB(40, 46, 56);
    InactBg := RGB(35, 40, 50);
    HovBg := RGB(48, 56, 70);
    BdCol := RGB(60, 70, 86);
    AccCol := RGB(56, 189, 248);
    TxtCol := RGB(241, 245, 249);
    MutTxt := RGB(148, 163, 184);
  end
  else
  begin
    StripBg := RGB(236, 241, 248);
    ActBg := RGB(255, 255, 255);
    InactBg := RGB(228, 235, 245);
    HovBg := RGB(242, 246, 252);
    BdCol := RGB(193, 206, 224);
    AccCol := RGB(0, 120, 212);
    TxtCol := RGB(15, 23, 42);
    MutTxt := RGB(71, 85, 105);
  end;

  C.Brush.Color := StripBg;
  C.FillRect(0, 0, CW, CH);
  C.Pen.Color := BdCol;
  C.MoveTo(0, CH - 1);
  C.LineTo(CW, CH - 1);

  ComputeLayout();
  C.Font.Assign(Font);

  for I := 0 to Length(FItems) - 1 do
  begin
    if not FItems[I].VisibleInBar then Continue;
    BX := FItems[I].DrawX;
    BW := FItems[I].DrawW;
    IsAct := (Int32(I) = FActiveIndex);
    IsHov := (Int32(I) = FHoverIdx);

    if IsAct then
    begin
      C.Brush.Color := ActBg;
      C.Pen.Color := BdCol;
      C.Rectangle(BX, 2, BX + BW, CH);
      { Cover bottom border seamlessly and highlight active top accent }
      C.Brush.Color := ActBg;
      C.FillRect(BX + 1, CH - 2, BX + BW - 1, CH);
      C.Brush.Color := AccCol;
      C.FillRect(BX + 1, 2, BX + BW - 1, 4);
      C.Font.Color := TxtCol;
    end
    else
    begin
      if IsHov then C.Brush.Color := HovBg else C.Brush.Color := InactBg;
      C.Pen.Color := BdCol;
      C.Rectangle(BX, 4, BX + BW, CH - 1);
      C.Font.Color := MutTxt;
    end;

    CL := FItems[I].CloseL;
    CT := FItems[I].CloseT;
    CR := FItems[I].CloseR;
    CB := FItems[I].CloseB;

    C.TextRect(BX + 8, 4, CL - 4, CH - 2, FItems[I].Caption,
      DT_LEFT or DT_VCENTER or DT_SINGLELINE or LOCAL_DT_END_ELLIPSIS or DT_NOPREFIX);

    IsClosePress := (Int32(I) = FPressedCloseIdx);
    IsCloseHov := (Int32(I) = FHoverCloseIdx);
    if IsClosePress then
    begin
      ClosePillBg := RGB(220, 38, 38);
      ClosePillBd := RGB(185, 28, 28);
      XCol := RGB(255, 255, 255);
      C.Brush.Color := ClosePillBg;
      C.Pen.Color := ClosePillBd;
      C.RoundRect(CL, CT, CR, CB, 3, 3);
    end
    else if IsCloseHov then
    begin
      if FDarkMode then
      begin
        ClosePillBg := RGB(127, 29, 29);
        ClosePillBd := RGB(185, 28, 28);
        XCol := RGB(254, 202, 202);
      end
      else
      begin
        ClosePillBg := RGB(254, 226, 226);
        ClosePillBd := RGB(248, 113, 113);
        XCol := RGB(185, 28, 28);
      end;
      C.Brush.Color := ClosePillBg;
      C.Pen.Color := ClosePillBd;
      C.RoundRect(CL, CT, CR, CB, 3, 3);
    end
    else
    begin
      if IsAct then XCol := MutTxt
      else if FDarkMode then XCol := RGB(120, 134, 155)
      else XCol := RGB(115, 130, 150);
    end;

    Pad := 5;
    C.Pen.Color := XCol;
    C.MoveTo(CL + Pad, CT + Pad);
    C.LineTo(CR - Pad + 1, CB - Pad + 1);
    C.MoveTo(CR - Pad, CT + Pad);
    C.LineTo(CL + Pad - 1, CB - Pad + 1);
  end;

  if FOverflowVisible then
  begin
    if FOverflowHover then
    begin
      C.Brush.Color := HovBg;
      C.Pen.Color := AccCol;
    end
    else
    begin
      C.Brush.Color := StripBg;
      C.Pen.Color := BdCol;
    end;
    C.RoundRect(FOverflowX, 4, FOverflowX + FOverflowW, CH - 4, 3, 3);
    C.Font.Color := TxtCol;
    C.TextRect(FOverflowX, 4, FOverflowX + FOverflowW, CH - 4, '>>',
      DT_CENTER or DT_VCENTER or DT_SINGLELINE or DT_NOPREFIX);
  end;
end;

procedure TIdeTabStrip.DoMouseMove(AX, AY: Int32);
var
  Idx, CloseIdx: Int32;
  IsOv: Boolean;
  H: string;
begin
  inherited DoMouseMove(AX, AY);
  Idx := HitTestTab(AX, AY, IsOv);
  CloseIdx := HitTestCloseButton(AX, AY);
  if (Idx <> FHoverIdx) or (CloseIdx <> FHoverCloseIdx) or (IsOv <> FOverflowHover) then
  begin
    FHoverIdx := Idx;
    FHoverCloseIdx := CloseIdx;
    FOverflowHover := IsOv;
    Invalidate();
    H := '';
    if IsOv then
      H := 'Open tab list (>>)'
    else if (CloseIdx >= 0) and (CloseIdx < Int32(Length(FItems))) then
      H := 'Close ' + FItems[CloseIdx].Caption + ' (Ctrl+W / Middle-Click)'
    else if (Idx >= 0) and (Idx < Int32(Length(FItems))) then
      H := FItems[Idx].Caption;
    UpdateHoverTip(H);
    if Assigned(FOnHoverHint) then
      FOnHoverHint(Self, H);
  end;
end;

procedure TIdeTabStrip.DoMouseLeave;
begin
  inherited DoMouseLeave();
  UpdateHoverTip('');
  if (FHoverIdx >= 0) or (FHoverCloseIdx >= 0) or (FPressedCloseIdx >= 0) or FOverflowHover then
  begin
    FHoverIdx := -1;
    FHoverCloseIdx := -1;
    FPressedCloseIdx := -1;
    FOverflowHover := False;
    Invalidate();
    if Assigned(FOnHoverHint) then
      FOnHoverHint(Self, '');
  end;
end;

procedure TIdeTabStrip.HandleOverflowItemClick(Sender: TObject);
var
  Mi: TMenuItem;
  Ev: TIdeTabIndexEvent;
begin
  if not (Sender is TMenuItem) then Exit;
  Mi := TMenuItem(Sender);
  if (Mi.Tag < 0) or (Mi.Tag >= Int32(Length(FItems))) then Exit;
  SetActiveIndex(Mi.Tag);
  Ev := FOnTabSelect;
  if Assigned(Ev) then Ev(Self, Mi.Tag);
end;

procedure TIdeTabStrip.ShowOverflowPopup;
var
  I: Int32;
  Mi: TMenuItem;
  R: TRect;
  PT: TPoint;
begin
  ComputeLayout();
  if FOverflowMenu <> nil then
  begin
    FOverflowMenu.Free();
    FOverflowMenu := nil;
  end;
  FOverflowMenu := TPopupMenu.Create(nil);
  for I := 0 to Length(FItems) - 1 do
  begin
    Mi := FOverflowMenu.AddItem(FItems[I].Caption, @Self.HandleOverflowItemClick);
    Mi.Tag := I;
    Mi.Checked := (Int32(I) = FActiveIndex);
  end;
  GetWindowRect(HandleNeeded(), @R);
  PT.X := R.Left + ScaleValue(FOverflowX);
  PT.Y := R.Bottom;
  FOverflowMenu.Popup(HandleNeeded(), PT.X, PT.Y);
end;

procedure TIdeTabStrip.DoMouseDown(AButton: TMouseButton; AX, AY: Int32);
var
  Idx, CloseIdx: Int32;
  IsOv: Boolean;
  SelEv: TIdeTabIndexEvent;
  CloseEv: TIdeTabIndexEvent;
begin
  inherited DoMouseDown(AButton, AX, AY);
  UpdateHoverTip('');
  Idx := HitTestTab(AX, AY, IsOv);
  if AButton = mbMiddle then
  begin
    if (Idx >= 0) and (Idx < Int32(Length(FItems))) then
    begin
      CloseEv := FOnTabClose;
      if Assigned(CloseEv) then CloseEv(Self, Idx);
    end;
    Exit;
  end;
  if AButton <> mbLeft then Exit;
  if IsOv then
  begin
    ShowOverflowPopup();
    Exit;
  end;
  CloseIdx := HitTestCloseButton(AX, AY);
  if CloseIdx >= 0 then
  begin
    FPressedCloseIdx := CloseIdx;
    Invalidate();
    Exit;
  end;
  if (Idx >= 0) and (Idx < Int32(Length(FItems))) then
  begin
    SetActiveIndex(Idx);
    SelEv := FOnTabSelect;
    if Assigned(SelEv) then SelEv(Self, Idx);
  end;
end;

procedure TIdeTabStrip.DoMouseUp(AButton: TMouseButton; AX, AY: Int32);
var
  CloseIdx, PrevPressed: Int32;
  CloseEv: TIdeTabIndexEvent;
begin
  inherited DoMouseUp(AButton, AX, AY);
  if AButton <> mbLeft then Exit;
  PrevPressed := FPressedCloseIdx;
  FPressedCloseIdx := -1;
  Invalidate();
  CloseIdx := HitTestCloseButton(AX, AY);
  if (CloseIdx >= 0) and (CloseIdx = PrevPressed) and (CloseIdx < Int32(Length(FItems))) then
  begin
    CloseEv := FOnTabClose;
    if Assigned(CloseEv) then CloseEv(Self, CloseIdx);
  end;
end;

procedure TIdeTabStrip.DoResize;
begin
  inherited DoResize();
  Invalidate();
end;

procedure TIdeTabStrip.HandleCommand(ANotifyCode: UInt32; ACmdId: UInt32; ALParam: Int64);
begin
  if (FOverflowMenu <> nil) and FOverflowMenu.DispatchCommand(ACmdId) then Exit;
  inherited HandleCommand(ANotifyCode, ACmdId, ALParam);
end;

end.
