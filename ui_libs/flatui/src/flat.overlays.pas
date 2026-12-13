{
  FlatUI Overlays & Feedback — Direct2D InfoBar, PopupMenu, ChipBar & Avatar
  Components: TFlatInfoBar, TFlatPopupMenu, TFlatChipBar, TFlatAvatar
}
unit flat.overlays;

interface

uses
  SysUtils,
  gui.win32,
  gui.classes,
  gui.graphics,
  gui.controls,
  gui.d2d,
  ui.theme,
  flat.controls,
  flat.nav,
  flat.ribbon;

type
  TFlatInfoBar = class(TD2DPaintBox)
  private
    FSeverity: TFlatVariant;
    FTitle: string;
    FMessageText: string;
    FActionCaption: string;
    FClosable: Boolean;
    FDismissed: Boolean;
    FHoverBtn: Int32; { 0=none, 1=action, 2=close }
    FOnAction: TNotifyEvent;
    FOnClose: TNotifyEvent;
    procedure SetSeverity(AValue: TFlatVariant);
    procedure SetTitle(const AValue: string);
    procedure SetMessageText(const AValue: string);
    procedure SetActionCaption(const AValue: string);
    procedure SetDismissed(AValue: Boolean);
    function HitButton(AX: Int32): Int32;
  protected
    procedure DoPaint; override;
    procedure DoMouseMove(AX, AY: Int32); override;
    procedure DoMouseUp(AButton: TMouseButton; AX, AY: Int32); override;
    procedure DoMouseLeave; override;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    procedure ShowInfo(const ATitle, AMsg: string; ASeverity: TFlatVariant = fvPrimary);
    property Severity: TFlatVariant read FSeverity write SetSeverity;
    property Title: string read FTitle write SetTitle;
    property MessageText: string read FMessageText write SetMessageText;
    property ActionCaption: string read FActionCaption write SetActionCaption;
    property Closable: Boolean read FClosable write FClosable;
    property Dismissed: Boolean read FDismissed write SetDismissed;
    property OnAction: TNotifyEvent read FOnAction write FOnAction;
    property OnClose: TNotifyEvent read FOnClose write FOnClose;
  end;

  TFlatMenuItemRec = record
    CmdId: Int32;
    Caption: string;
    Shortcut: string;
    Icon: TFlatIcon;
    IsSeparator: Boolean;
    Y1, Y2: Float32;
  end;

  TFlatPopupMenu = class;

  TFlatMenuPopupWin = class(TD2DPaintBox)
  private
    [Weak] FOwnerMenu: TFlatPopupMenu;
    FHoverIdx: Int32;
  protected
    procedure GetWindowParams(var AClassName: string; var AExStyle, AStyle: UInt32;
      var AParentHwnd: Pointer); override;
    procedure DoPaint; override;
    procedure DoMouseMove(AX, AY: Int32); override;
    procedure DoMouseUp(AButton: TMouseButton; AX, AY: Int32); override;
    procedure DoMouseLeave; override;
  public
    constructor CreateWithOwner(AOwner: TComponent; AMenu: TFlatPopupMenu);
  end;

  TFlatPopupMenu = class(TComponent)
  private
    FItems: array of TFlatMenuItemRec;
    FWin: TFlatMenuPopupWin;
    FVisibleMenu: Boolean;
    FOnCommand: TRibbonCommandEvent;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    function AddItem(ACmdId: Int32; const ACaption: string;
      AIcon: TFlatIcon = fiNone; const AShortcut: string = ''): Int32;
    procedure AddSeparator;
    procedure Clear;
    function ItemCount(): Int32;
    procedure Popup(AScreenX, AScreenY: Int32);
    procedure HideMenu;
    procedure TriggerCommand(ACmdId: Int32);
    property IsOpen: Boolean read FVisibleMenu;
    property OnCommand: TRibbonCommandEvent read FOnCommand write FOnCommand;
  end;

  TFlatChipEntry = record
    Caption: string;
    Variant: TFlatVariant;
    X1, Y1, X2, Y2, CloseX1: Float32;
  end;

  TFlatChipBar = class(TD2DPaintBox)
  private
    FChips: array of TFlatChipEntry;
    FHoverClose: Int32;
    FScrollY: Int32;
    FContentH: Int32;
    FOnRemove: TFlatNavSelectEvent;
    procedure ComputeLayout;
    procedure ClampScroll;
    function HitCloseBtn(AX, AY: Int32): Int32;
  protected
    procedure DoPaint; override;
    procedure DoResize; override;
    procedure DoMouseMove(AX, AY: Int32); override;
    procedure DoMouseUp(AButton: TMouseButton; AX, AY: Int32); override;
    procedure DoMouseLeave; override;
    procedure DoMouseWheel(ADelta: Int32; AX, AY: Int32); override;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    function CanHandleMouseWheel(): Boolean; override;
    function AddChip(const ALabel: string; AVariant: TFlatVariant = fvPrimary): Int32;
    procedure RemoveChip(AIndex: Int32);
    procedure Clear;
    function ChipCount(): Int32;
    function GetChip(AIndex: Int32): string;
    property OnRemove: TFlatNavSelectEvent read FOnRemove write FOnRemove;
  end;

  TFlatAvatar = class(TD2DPaintBox)
  private
    FInitials: string;
    FAvatarColor: TColor;
    FShowStatusDot: Boolean;
    FStatusColor: TColor;
    procedure SetInitials(const AValue: string);
    procedure SetAvatarColor(AValue: TColor);
    procedure SetShowStatusDot(AValue: Boolean);
    procedure SetStatusColor(AValue: TColor);
  protected
    procedure DoPaint; override;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    property Initials: string read FInitials write SetInitials;
    property AvatarColor: TColor read FAvatarColor write SetAvatarColor;
    property ShowStatusDot: Boolean read FShowStatusDot write SetShowStatusDot;
    property StatusColor: TColor read FStatusColor write SetStatusColor;
  end;

implementation

const
  LOCAL_WS_EX_TOOLWINDOW  = $00000080;
  LOCAL_WS_EX_TOPMOST     = $00000008;
  LOCAL_SW_SHOWNOACTIVATE = 4;

{ TFlatInfoBar }

constructor TFlatInfoBar.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  Width := 560;
  Height := 44;
  FSeverity := fvPrimary;
  FTitle := 'Notice';
  FMessageText := '';
  FActionCaption := '';
  FClosable := True;
  FDismissed := False;
  FHoverBtn := 0;
  UiThemeManager().SubscribeControl(Self);
end;

destructor TFlatInfoBar.Destroy;
begin
  FOnAction := nil;
  FOnClose := nil;
  UiThemeManager().UnsubscribeControl(Self);
  inherited Destroy();
end;

procedure TFlatInfoBar.SetSeverity(AValue: TFlatVariant); begin FSeverity := AValue; Invalidate(); end;
procedure TFlatInfoBar.SetTitle(const AValue: string); begin FTitle := AValue; Invalidate(); end;
procedure TFlatInfoBar.SetMessageText(const AValue: string); begin FMessageText := AValue; Invalidate(); end;
procedure TFlatInfoBar.SetActionCaption(const AValue: string); begin FActionCaption := AValue; Invalidate(); end;

procedure TFlatInfoBar.SetDismissed(AValue: Boolean);
begin
  FDismissed := AValue;
  Visible := not AValue;
end;

procedure TFlatInfoBar.ShowInfo(const ATitle, AMsg: string; ASeverity: TFlatVariant = fvPrimary);
begin
  FTitle := ATitle;
  FMessageText := AMsg;
  FSeverity := ASeverity;
  Dismissed := False;
  Invalidate();
end;

function TFlatInfoBar.HitButton(AX: Int32): Int32;
var W: Int32;
begin
  W := ClientWidth;
  if FClosable and (AX >= W - 32) and (AX <= W - 6) then Exit(2);
  if (FActionCaption <> '') and (AX >= W - 122) and (AX <= W - 36) then Exit(1);
  Result := 0;
end;

procedure TFlatInfoBar.DoMouseMove(AX, AY: Int32);
var H: Int32;
begin
  inherited DoMouseMove(AX, AY);
  H := HitButton(AX);
  if H <> FHoverBtn then begin FHoverBtn := H; Invalidate(); end;
end;

procedure TFlatInfoBar.DoMouseLeave;
begin
  inherited DoMouseLeave();
  if FHoverBtn <> 0 then
  begin
    FHoverBtn := 0;
    Invalidate();
  end;
end;

procedure TFlatInfoBar.DoMouseUp(AButton: TMouseButton; AX, AY: Int32);
var
  H: Int32;
  EvAct, EvCls: TNotifyEvent;
begin
  inherited DoMouseUp(AButton, AX, AY);
  if AButton <> mbLeft then Exit;
  H := HitButton(AX);
  if H = 1 then
  begin
    EvAct := FOnAction;
    if Assigned(EvAct) then EvAct(Self);
  end
  else if H = 2 then
  begin
    Dismissed := True;
    EvCls := FOnClose;
    if Assigned(EvCls) then EvCls(Self);
  end;
end;

procedure TFlatInfoBar.DoPaint;
var
  RC: TRect;
  PW, PH: UInt32;
  D: TD2DCanvas;
  Th: TUiTheme;
  W, H, Rad, TextR: Float32;
  OuterBg, AccentClr, FillClr: TColor;
  Ic: TFlatIcon;
begin
  if Handle = nil then Exit;
  GetClientRect(Handle, @RC);
  if RC.Right > RC.Left then PW := UInt32(RC.Right - RC.Left) else PW := 1;
  if RC.Bottom > RC.Top then PH := UInt32(RC.Bottom - RC.Top) else PH := 1;
  Th := UiCurrentTheme();
  OuterBg := UiResolveParentBg(Self);
  D := D2D;
  if (D = nil) or (not D.BeginPaint(Handle, EffectiveDpi(), PW, PH)) then
  begin
    Color := Th.Surface;
    inherited DoPaint();
    Exit;
  end;
  try
    D.Clear(UiColorToD2D(OuterBg, 255));
    W := Float32(ClientWidth); if W < 60.0 then W := Float32(PW);
    H := Float32(ClientHeight); if H < 24.0 then H := Float32(PH);
    Rad := Float32(Th.Radius); if Rad < 6.0 then Rad := 6.0;
    AccentClr := FlatVariantAccent(FSeverity, Th);
    FillClr := UiBlendColor(Th.Surface, AccentClr, 0.14);

    if FSeverity = fvSuccess then Ic := fiCheck
    else if (FSeverity = fvWarning) or (FSeverity = fvDanger) then Ic := fiWarning
    else Ic := fiInfo;

    D.FillRoundRect(1.0, 1.0, W - 1.0, H - 1.0, Rad, Rad, UiColorToD2D(FillClr, 255));
    D.DrawRoundRect(1.5, 1.5, W - 1.5, H - 1.5, Rad, Rad, UiColorToD2D(AccentClr, 170), 1.0);
    D.PushClip(2.0, 2.0, W - 2.0, H - 2.0);
    D.FillRoundRect(2.0, 8.0, 5.5, H - 8.0, 1.5, 1.5, UiColorToD2D(AccentClr, 255));
    DrawFlatIcon(D, Ic, 14.0, (H - 18.0) * 0.5, 18.0, UiColorToD2D(AccentClr, 255));

    TextR := W - 14.0;
    if FClosable then
    begin
      TextR := W - 36.0;
      if FHoverBtn = 2 then
        D.FillRoundRect(W - 32.0, 8.0, W - 8.0, H - 8.0, 4.0, 4.0, UiColorToD2D(Th.SurfaceHover, 255));
      DrawFlatIcon(D, fiClose, W - 26.0, (H - 12.0) * 0.5, 12.0, UiColorToD2D(Th.TextSecondary, 255));
    end;
    if (FActionCaption <> '') and (W >= 240.0) then
    begin
      if FHoverBtn = 1 then
        D.FillRoundRect(W - 122.0, 7.0, W - 38.0, H - 7.0, 4.0, 4.0, UiColorToD2D(Th.SurfaceHover, 255));
      D.DrawRoundRect(W - 122.0, 7.0, W - 38.0, H - 7.0, 4.0, 4.0, UiColorToD2D(Th.Border, 255), 1.0);
      D.DrawText(FActionCaption, W - 120.0, 7.0, W - 40.0, H - 7.0,
        UiColorToD2D(Th.TextPrimary, 255), Th.FontName, 9.0, True, False, dtaCenter, dvaMiddle, False);
      TextR := W - 130.0;
    end;

    if TextR > 48.0 then
      D.DrawText(FTitle + '  ' + FMessageText, 40.0, 2.0, TextR, H - 2.0,
        UiColorToD2D(Th.TextPrimary, 255), Th.FontName, Float32(Th.FontSize), False, False, dtaLeft, dvaMiddle, False);
    D.PopClip();
  finally
    D.EndPaint();
  end;
end;

{ TFlatMenuPopupWin & TFlatPopupMenu }

constructor TFlatMenuPopupWin.CreateWithOwner(AOwner: TComponent; AMenu: TFlatPopupMenu);
begin
  inherited Create(AOwner);
  FOwnerMenu := AMenu;
  FHoverIdx := -1;
  Visible := False;
end;

procedure TFlatMenuPopupWin.GetWindowParams(var AClassName: string; var AExStyle, AStyle: UInt32;
  var AParentHwnd: Pointer);
begin
  AClassName := 'GuiWindowPanel';
  AExStyle := LOCAL_WS_EX_TOOLWINDOW or LOCAL_WS_EX_TOPMOST;
  AStyle := WS_POPUP;
  AParentHwnd := nil;
end;

procedure TFlatMenuPopupWin.DoMouseMove(AX, AY: Int32);
var I, Hit: Int32;
begin
  inherited DoMouseMove(AX, AY);
  Hit := -1;
  if FOwnerMenu <> nil then
    for I := 0 to Int32(Length(FOwnerMenu.FItems)) - 1 do
      if (not FOwnerMenu.FItems[I].IsSeparator) and
         (Float32(AY) >= FOwnerMenu.FItems[I].Y1) and (Float32(AY) <= FOwnerMenu.FItems[I].Y2) then
      begin
        Hit := I;
        Break;
      end;
  if Hit <> FHoverIdx then begin FHoverIdx := Hit; Invalidate(); end;
end;

procedure TFlatMenuPopupWin.DoMouseLeave;
begin
  inherited DoMouseLeave();
  FHoverIdx := -1;
  Invalidate();
end;

procedure TFlatMenuPopupWin.DoMouseUp(AButton: TMouseButton; AX, AY: Int32);
var I, Cmd: Int32;
begin
  inherited DoMouseUp(AButton, AX, AY);
  if (AButton = mbLeft) and (FOwnerMenu <> nil) then
  begin
    Cmd := -1;
    for I := 0 to Int32(Length(FOwnerMenu.FItems)) - 1 do
      if (not FOwnerMenu.FItems[I].IsSeparator) and
         (Float32(AY) >= FOwnerMenu.FItems[I].Y1) and (Float32(AY) <= FOwnerMenu.FItems[I].Y2) then
      begin
        Cmd := FOwnerMenu.FItems[I].CmdId;
        Break;
      end;
    FOwnerMenu.HideMenu();
    if Cmd >= 0 then FOwnerMenu.TriggerCommand(Cmd);
  end;
end;

procedure TFlatMenuPopupWin.DoPaint;
var
  RC: TRect;
  PW, PH: UInt32;
  D: TD2DCanvas;
  Th: TUiTheme;
  W, H, Y: Float32;
  I: Int32;
  Fg: TColor;
begin
  if (Handle = nil) or (FOwnerMenu = nil) then Exit;
  GetClientRect(Handle, @RC);
  if RC.Right > RC.Left then PW := UInt32(RC.Right - RC.Left) else PW := 1;
  if RC.Bottom > RC.Top then PH := UInt32(RC.Bottom - RC.Top) else PH := 1;
  Th := UiCurrentTheme();
  D := D2D;
  if (D = nil) or (not D.BeginPaint(Handle, EffectiveDpi(), PW, PH)) then
  begin
    Color := Th.Surface;
    inherited DoPaint();
    Exit;
  end;
  try
    W := Float32(ClientWidth); if W < 60.0 then W := Float32(PW);
    H := Float32(ClientHeight); if H < 20.0 then H := Float32(PH);
    D.Clear(UiColorToD2D(Th.Surface, 255));
    D.DrawRect(0.5, 0.5, W - 0.5, H - 0.5, UiColorToD2D(Th.Border, 255), 1.0);

    Y := 6.0;
    for I := 0 to Int32(Length(FOwnerMenu.FItems)) - 1 do
    begin
      if FOwnerMenu.FItems[I].IsSeparator then
      begin
        FOwnerMenu.FItems[I].Y1 := Y;
        FOwnerMenu.FItems[I].Y2 := Y + 9.0;
        D.DrawLine(8.0, Y + 4.5, W - 8.0, Y + 4.5, UiColorToD2D(Th.Border, 220), 1.0);
        Y := Y + 9.0;
        Continue;
      end;
      FOwnerMenu.FItems[I].Y1 := Y;
      FOwnerMenu.FItems[I].Y2 := Y + 30.0;
      if I = FHoverIdx then
      begin
        D.FillRoundRect(4.0, Y + 1.0, W - 4.0, Y + 29.0, 4.0, 4.0, UiColorToD2D(Th.SurfaceHover, 255));
        Fg := Th.TextPrimary;
      end
      else
        Fg := Th.TextPrimary;

      if FOwnerMenu.FItems[I].Icon <> fiNone then
        DrawFlatIcon(D, FOwnerMenu.FItems[I].Icon, 12.0, Y + 7.5, 15.0, UiColorToD2D(Fg, 255));
      D.DrawText(FOwnerMenu.FItems[I].Caption, 34.0, Y, W - 64.0, Y + 30.0,
        UiColorToD2D(Fg, 255), Th.FontName, Float32(Th.FontSize), False, False, dtaLeft, dvaMiddle, False);
      if FOwnerMenu.FItems[I].Shortcut <> '' then
        D.DrawText(FOwnerMenu.FItems[I].Shortcut, W - 68.0, Y, W - 12.0, Y + 30.0,
          UiColorToD2D(Th.TextSecondary, 255), Th.FontName, 8.5, False, False, dtaRight, dvaMiddle, False);
      Y := Y + 30.0;
    end;
  finally
    D.EndPaint();
  end;
end;

constructor TFlatPopupMenu.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FVisibleMenu := False;
  SetLength(FItems, 0);
  FWin := TFlatMenuPopupWin.CreateWithOwner(Self, Self);
end;

destructor TFlatPopupMenu.Destroy;
begin
  FOnCommand := nil;
  HideMenu();
  if FWin <> nil then FWin.FOwnerMenu := nil;
  inherited Destroy();
end;

function TFlatPopupMenu.AddItem(ACmdId: Int32; const ACaption: string;
  AIcon: TFlatIcon = fiNone; const AShortcut: string = ''): Int32;
var N: Int;
begin
  N := Length(FItems);
  SetLength(FItems, N + 1);
  FItems[N].CmdId := ACmdId;
  FItems[N].Caption := ACaption;
  FItems[N].Shortcut := AShortcut;
  FItems[N].Icon := AIcon;
  FItems[N].IsSeparator := False;
  Result := Int32(N);
end;

procedure TFlatPopupMenu.AddSeparator;
var N: Int;
begin
  N := Length(FItems);
  SetLength(FItems, N + 1);
  FItems[N].CmdId := -1;
  FItems[N].Caption := '';
  FItems[N].Shortcut := '';
  FItems[N].Icon := fiNone;
  FItems[N].IsSeparator := True;
end;

procedure TFlatPopupMenu.Clear;
begin
  SetLength(FItems, 0);
  HideMenu();
end;

function TFlatPopupMenu.ItemCount(): Int32; begin Result := Int32(Length(FItems)); end;

procedure TFlatPopupMenu.Popup(AScreenX, AScreenY: Int32);
var
  H, I: Int32;
  WinH: Pointer;
begin
  if Length(FItems) = 0 then Exit;
  H := 12;
  for I := 0 to Int32(Length(FItems)) - 1 do
    if FItems[I].IsSeparator then H := H + 9 else H := H + 30;
  FVisibleMenu := True;
  FWin.SetBounds(0, 0, 224, H);
  WinH := FWin.HandleNeeded();
  SetWindowPos(WinH, Pointer(Int64(-1)), AScreenX, AScreenY,
    FWin.ScaleValue(224), FWin.ScaleValue(H), SWP_NOACTIVATE);
  ShowWindow(WinH, LOCAL_SW_SHOWNOACTIVATE);
  FWin.Invalidate();
end;

procedure TFlatPopupMenu.HideMenu;
begin
  if not FVisibleMenu then Exit;
  FVisibleMenu := False;
  if (FWin <> nil) and (FWin.HandleNeeded() <> nil) then
    ShowWindow(FWin.HandleNeeded(), SW_HIDE);
end;

procedure TFlatPopupMenu.TriggerCommand(ACmdId: Int32);
var Ev: TRibbonCommandEvent;
begin
  Ev := FOnCommand;
  if Assigned(Ev) then Ev(Self, ACmdId);
end;

{ TFlatChipBar }

constructor TFlatChipBar.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  Width := 380;
  Height := 36;
  FHoverClose := -1;
  SetLength(FChips, 0);
  UiThemeManager().SubscribeControl(Self);
end;

destructor TFlatChipBar.Destroy;
begin
  FOnRemove := nil;
  UiThemeManager().UnsubscribeControl(Self);
  inherited Destroy();
end;

function TFlatChipBar.AddChip(const ALabel: string; AVariant: TFlatVariant = fvPrimary): Int32;
var N: Int;
begin
  N := Length(FChips);
  SetLength(FChips, N + 1);
  FChips[N].Caption := ALabel;
  FChips[N].Variant := AVariant;
  Invalidate();
  Result := Int32(N);
end;

procedure TFlatChipBar.RemoveChip(AIndex: Int32);
var
  I, N: Int;
  RemovedTxt: string;
  Ev: TFlatNavSelectEvent;
begin
  N := Length(FChips);
  if (AIndex < 0) or (AIndex >= N) then Exit;
  RemovedTxt := FChips[AIndex].Caption;
  for I := AIndex to N - 2 do
    FChips[I] := FChips[I + 1];
  SetLength(FChips, N - 1);
  FHoverClose := -1;
  Invalidate();
  Ev := FOnRemove;
  if Assigned(Ev) then Ev(Self, AIndex, RemovedTxt);
end;

procedure TFlatChipBar.Clear;
begin
  SetLength(FChips, 0);
  Invalidate();
end;

function TFlatChipBar.ChipCount(): Int32; begin Result := Int32(Length(FChips)); end;
function TFlatChipBar.GetChip(AIndex: Int32): string;
begin
  if (AIndex < 0) or (AIndex >= Int32(Length(FChips))) then Exit('');
  Result := FChips[AIndex].Caption;
end;

procedure TFlatChipBar.ComputeLayout;
var
  I: Int32;
  X, Y, W, Cw: Float32;
begin
  W := Float32(ClientWidth);
  if W < 80.0 then W := 360.0;
  X := 4.0;
  Y := 4.0;
  for I := 0 to Int32(Length(FChips)) - 1 do
  begin
    Cw := Float32(Length(FChips[I].Caption)) * 7.2 + 34.0;
    if Cw > W - 8.0 then Cw := W - 8.0;
    if Cw < 36.0 then Cw := 36.0;
    if (X > 4.0) and (X + Cw > W - 4.0) then
    begin
      X := 4.0;
      Y := Y + 30.0;
    end;
    FChips[I].X1 := X;
    FChips[I].Y1 := Y - Float32(FScrollY);
    FChips[I].X2 := X + Cw;
    FChips[I].Y2 := Y + 24.0 - Float32(FScrollY);
    FChips[I].CloseX1 := X + Cw - 20.0;
    X := X + Cw + 6.0;
  end;
  if Length(FChips) > 0 then FContentH := Trunc(Y + 28.0) else FContentH := 0;
end;

procedure TFlatChipBar.ClampScroll;
var
  MaxS: Int32;
begin
  ComputeLayout();
  MaxS := FContentH - ClientHeight;
  if MaxS < 0 then MaxS := 0;
  if FScrollY < 0 then FScrollY := 0;
  if FScrollY > MaxS then FScrollY := MaxS;
end;

procedure TFlatChipBar.DoResize;
begin
  ClampScroll();
  inherited DoResize();
end;

function TFlatChipBar.CanHandleMouseWheel(): Boolean;
begin
  Result := True;
end;

procedure TFlatChipBar.DoMouseWheel(ADelta: Int32; AX, AY: Int32);
var
  Step: Int32;
begin
  inherited DoMouseWheel(ADelta, AX, AY);
  Step := (ADelta * 24) div 120;
  if (Step = 0) and (ADelta <> 0) then
  begin
    if ADelta > 0 then Step := 12 else Step := -12;
  end;
  FScrollY := FScrollY - Step;
  ClampScroll();
  Invalidate();
end;

function TFlatChipBar.HitCloseBtn(AX, AY: Int32): Int32;
var I: Int32;
begin
  ComputeLayout();
  for I := 0 to Int32(Length(FChips)) - 1 do
    if (Float32(AX) >= FChips[I].CloseX1) and (Float32(AX) <= FChips[I].X2) and
       (Float32(AY) >= FChips[I].Y1) and (Float32(AY) <= FChips[I].Y2) then
      Exit(I);
  Result := -1;
end;

procedure TFlatChipBar.DoMouseMove(AX, AY: Int32);
var H: Int32;
begin
  inherited DoMouseMove(AX, AY);
  H := HitCloseBtn(AX, AY);
  if H <> FHoverClose then begin FHoverClose := H; Invalidate(); end;
end;

procedure TFlatChipBar.DoMouseLeave;
begin
  inherited DoMouseLeave();
  if FHoverClose <> -1 then
  begin
    FHoverClose := -1;
    Invalidate();
  end;
end;

procedure TFlatChipBar.DoMouseUp(AButton: TMouseButton; AX, AY: Int32);
var Idx: Int32;
begin
  inherited DoMouseUp(AButton, AX, AY);
  if AButton = mbLeft then
  begin
    Idx := HitCloseBtn(AX, AY);
    if Idx >= 0 then RemoveChip(Idx);
  end;
end;

procedure TFlatChipBar.DoPaint;
var
  RC: TRect;
  PW, PH: UInt32;
  D: TD2DCanvas;
  Th: TUiTheme;
  I: Int32;
  W, H: Float32;
  OuterBg, AccentClr, PillBg: TColor;
begin
  if Handle = nil then Exit;
  GetClientRect(Handle, @RC);
  if RC.Right > RC.Left then PW := UInt32(RC.Right - RC.Left) else PW := 1;
  if RC.Bottom > RC.Top then PH := UInt32(RC.Bottom - RC.Top) else PH := 1;
  Th := UiCurrentTheme();
  OuterBg := UiResolveParentBg(Self);
  D := D2D;
  if (D = nil) or (not D.BeginPaint(Handle, EffectiveDpi(), PW, PH)) then
  begin
    Color := OuterBg;
    inherited DoPaint();
    Exit;
  end;
  try
    D.Clear(UiColorToD2D(OuterBg, 255));
    W := Float32(ClientWidth); if W < 40.0 then W := Float32(PW);
    H := Float32(ClientHeight); if H < 20.0 then H := Float32(PH);
    ComputeLayout();
    D.PushClip(2.0, 2.0, W - 2.0, H - 2.0);
    for I := 0 to Int32(Length(FChips)) - 1 do
    begin
      if (FChips[I].Y2 < 0.0) or (FChips[I].Y1 > H) then Continue;
      AccentClr := FlatVariantAccent(FChips[I].Variant, Th);
      PillBg := UiBlendColor(Th.Surface, AccentClr, 0.18);
      D.FillRoundRect(FChips[I].X1, FChips[I].Y1, FChips[I].X2, FChips[I].Y2, 12.0, 12.0,
        UiColorToD2D(PillBg, 255));
      D.DrawRoundRect(FChips[I].X1 + 0.5, FChips[I].Y1 + 0.5, FChips[I].X2 - 0.5, FChips[I].Y2 - 0.5, 12.0, 12.0,
        UiColorToD2D(AccentClr, 170), 1.0);
      D.DrawText(FChips[I].Caption, FChips[I].X1 + 10.0, FChips[I].Y1, FChips[I].CloseX1, FChips[I].Y2,
        UiColorToD2D(Th.TextPrimary, 255), Th.FontName, 8.8, False, False, dtaLeft, dvaMiddle, False);
      if I = FHoverClose then
        D.FillEllipse(FChips[I].CloseX1 + 9.0, (FChips[I].Y1 + FChips[I].Y2) * 0.5, 7.5, 7.5,
          UiColorToD2D(Th.SurfaceHover, 255));
      DrawFlatIcon(D, fiClose, FChips[I].CloseX1 + 4.0, FChips[I].Y1 + 7.0, 10.0,
        UiColorToD2D(Th.TextSecondary, 255));
    end;
    D.PopClip();
  finally
    D.EndPaint();
  end;
end;

{ TFlatAvatar }

constructor TFlatAvatar.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  Width := 42;
  Height := 42;
  FInitials := 'NT';
  FAvatarColor := RGB(0, 120, 212);
  FShowStatusDot := True;
  FStatusColor := RGB(16, 185, 129);
  UiThemeManager().SubscribeControl(Self);
end;

destructor TFlatAvatar.Destroy;
begin
  UiThemeManager().UnsubscribeControl(Self);
  inherited Destroy();
end;

procedure TFlatAvatar.SetInitials(const AValue: string); begin FInitials := AValue; Invalidate(); end;
procedure TFlatAvatar.SetAvatarColor(AValue: TColor); begin FAvatarColor := AValue; Invalidate(); end;
procedure TFlatAvatar.SetShowStatusDot(AValue: Boolean); begin FShowStatusDot := AValue; Invalidate(); end;
procedure TFlatAvatar.SetStatusColor(AValue: TColor); begin FStatusColor := AValue; Invalidate(); end;

procedure TFlatAvatar.DoPaint;
var
  RC: TRect;
  PW, PH: UInt32;
  D: TD2DCanvas;
  Th: TUiTheme;
  W, H, R, Cx, Cy: Float32;
  OuterBg: TColor;
begin
  if Handle = nil then Exit;
  GetClientRect(Handle, @RC);
  if RC.Right > RC.Left then PW := UInt32(RC.Right - RC.Left) else PW := 1;
  if RC.Bottom > RC.Top then PH := UInt32(RC.Bottom - RC.Top) else PH := 1;
  Th := UiCurrentTheme();
  OuterBg := UiResolveParentBg(Self);
  D := D2D;
  if (D = nil) or (not D.BeginPaint(Handle, EffectiveDpi(), PW, PH)) then
  begin
    Color := OuterBg;
    inherited DoPaint();
    Exit;
  end;
  try
    D.Clear(UiColorToD2D(OuterBg, 255));
    W := Float32(ClientWidth); if W < 20.0 then W := Float32(PW);
    H := Float32(ClientHeight); if H < 20.0 then H := Float32(PH);
    D.PushClip(0.0, 0.0, W, H);
    if W < H then R := W * 0.42 else R := H * 0.42;
    if R < 4.0 then R := 4.0;
    Cx := W * 0.5;
    Cy := H * 0.5;
    D.FillEllipse(Cx, Cy, R, R, UiColorToD2D(FAvatarColor, 255));
    D.DrawText(FInitials, Cx - R, Cy - R, Cx + R, Cy + R,
      UiColorToD2D(clWhite, 255), Th.FontName, R * 0.68, True, False, dtaCenter, dvaMiddle, False);
    if FShowStatusDot and (R >= 10.0) then
    begin
      D.FillEllipse(Cx + R * 0.68, Cy + R * 0.68, 5.5, 5.5, UiColorToD2D(OuterBg, 255));
      D.FillEllipse(Cx + R * 0.68, Cy + R * 0.68, 4.0, 4.0, UiColorToD2D(FStatusColor, 255));
    end;
    D.PopClip();
  finally
    D.EndPaint();
  end;
end;

end.
