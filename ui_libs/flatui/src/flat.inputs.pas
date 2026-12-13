{
  FlatUI Theme-Aware Direct2D Input Controls (Office 2019 & Fluent UI)
  Components: TFlatTextBox, TFlatCheckBox, TFlatRadioButton, TFlatComboBox,
              TFlatSpinBox, TFlatSegmentedControl, TFlatColorSwatch
}
unit flat.inputs;

interface

uses
  SysUtils,
  gui.win32,
  gui.classes,
  gui.graphics,
  gui.controls,
  gui.stdctrls,
  gui.d2d,
  ui.theme,
  ui.animate,
  flat.controls,
  flat.nav;

type
  TFlatTextBox = class;

  TFlatTextInnerEdit = class(TEdit)
  private
    [Weak] FOwnerBox: TFlatTextBox;
  protected
    procedure GetWindowParams(var AClassName: string; var AExStyle, AStyle: UInt32;
      var AParentHwnd: Pointer); override;
    procedure HandleCommand(ANotifyCode: UInt32; ACmdId: UInt32; ALParam: Int64); override;
    procedure HandleKeyDown(AVKey: UInt16); override;
  public
    constructor CreateWithOwner(AOwner: TComponent; ABox: TFlatTextBox);
  end;

  TFlatTextBox = class(TD2DPaintBox)
  private
    FEdit: TFlatTextInnerEdit;
    FPlaceholder: string;
    FErrorText: string;
    FIcon: TFlatIcon;
    FShowClearButton: Boolean;
    FHoverClear: Boolean;
    FHover: Boolean;
    FOnChange: TNotifyEvent;
    FOnSubmit: TNotifyEvent;
    function GetBoxText(): string;
    procedure SetBoxText(const AValue: string);
    procedure SetPlaceholder(const AValue: string);
    procedure SetErrorText(const AValue: string);
    procedure SetIcon(AValue: TFlatIcon);
    procedure SetShowClearButton(AValue: Boolean);
    function GetPasswordChar(): string;
    procedure SetPasswordChar(const AValue: string);
  protected
    procedure SetAccessibleName(const AValue: string); override;
    procedure DoPaint; override;
    procedure DoResize; override;
    procedure DoMouseMove(AX, AY: Int32); override;
    procedure DoMouseLeave; override;
    procedure DoMouseUp(AButton: TMouseButton; AX, AY: Int32); override;
    procedure FireChange;
    procedure FireSubmit;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    function GetValidationValue(): string; override;
    procedure SetValidationError(const AMsg: string); override;
    procedure Realign; override;
    procedure Clear;
    property Text: string read GetBoxText write SetBoxText;
    property Placeholder: string read FPlaceholder write SetPlaceholder;
    property ErrorText: string read FErrorText write SetErrorText;
    property Icon: TFlatIcon read FIcon write SetIcon;
    property ShowClearButton: Boolean read FShowClearButton write SetShowClearButton;
    property PasswordChar: string read GetPasswordChar write SetPasswordChar;
    property EditControl: TFlatTextInnerEdit read FEdit;
    property OnChange: TNotifyEvent read FOnChange write FOnChange;
    property OnSubmit: TNotifyEvent read FOnSubmit write FOnSubmit;
  end;

  TFlatCheckState = (fcsUnchecked, fcsChecked, fcsIndeterminate);

  TFlatCheckBox = class(TD2DPaintBox)
  private
    FState: TFlatCheckState;
    FThreeState: Boolean;
    FHover: Boolean;
    FOnChange: TNotifyEvent;
    function GetChecked(): Boolean;
    procedure SetChecked(AValue: Boolean);
    procedure SetState(AValue: TFlatCheckState);
  protected
    procedure DoPaint; override;
    procedure DoMouseMove(AX, AY: Int32); override;
    procedure DoMouseDown(AButton: TMouseButton; AX, AY: Int32); override;
    procedure DoMouseUp(AButton: TMouseButton; AX, AY: Int32); override;
    procedure DoMouseLeave; override;
    procedure HandleKeyDown(AVKey: UInt16); override;
    procedure SetCaption(const AValue: string); override;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    procedure Toggle;
    property Checked: Boolean read GetChecked write SetChecked;
    property State: TFlatCheckState read FState write SetState;
    property ThreeState: Boolean read FThreeState write FThreeState;
    property OnChange: TNotifyEvent read FOnChange write FOnChange;
  end;

  TFlatRadioButton = class(TD2DPaintBox)
  private
    FChecked: Boolean;
    FGroupIndex: Int32;
    FHover: Boolean;
    FOnChange: TNotifyEvent;
    procedure SetChecked(AValue: Boolean);
    procedure UncheckSiblings;
  protected
    procedure DoPaint; override;
    procedure DoMouseMove(AX, AY: Int32); override;
    procedure DoMouseDown(AButton: TMouseButton; AX, AY: Int32); override;
    procedure DoMouseUp(AButton: TMouseButton; AX, AY: Int32); override;
    procedure DoMouseLeave; override;
    procedure HandleKeyDown(AVKey: UInt16); override;
    procedure SetCaption(const AValue: string); override;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    property Checked: Boolean read FChecked write SetChecked;
    property GroupIndex: Int32 read FGroupIndex write FGroupIndex;
    property OnChange: TNotifyEvent read FOnChange write FOnChange;
  end;

  TFlatComboBox = class;

  TFlatComboPopup = class(TD2DPaintBox)
  private
    [Weak] FOwnerCombo: TFlatComboBox;
    FHoverRow: Int32;
  protected
    procedure GetWindowParams(var AClassName: string; var AExStyle, AStyle: UInt32;
      var AParentHwnd: Pointer); override;
    procedure DoPaint; override;
    procedure DoMouseMove(AX, AY: Int32); override;
    procedure DoMouseUp(AButton: TMouseButton; AX, AY: Int32); override;
    procedure DoMouseLeave; override;
  public
    constructor CreateWithOwner(AOwner: TComponent; ACombo: TFlatComboBox);
  end;

  TFlatComboBox = class(TD2DPaintBox)
  private
    FItems: array of string;
    FItemIndex: Int32;
    FPlaceholder: string;
    FHover: Boolean;
    FOpen: Boolean;
    FPopup: TFlatComboPopup;
    FOnChange: TNotifyEvent;
    procedure SetItemIndex(AValue: Int32);
    procedure SetPlaceholder(const AValue: string);
    function GetSelectedText(): string;
  protected
    procedure DoPaint; override;
    procedure DoMouseMove(AX, AY: Int32); override;
    procedure DoMouseDown(AButton: TMouseButton; AX, AY: Int32); override;
    procedure DoMouseUp(AButton: TMouseButton; AX, AY: Int32); override;
    procedure DoMouseLeave; override;
    procedure HandleKeyDown(AVKey: UInt16); override;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    function AddItem(const AText: string): Int32;
    procedure Clear;
    function ItemCount(): Int32;
    function GetItem(AIndex: Int32): string;
    procedure DropDown;
    procedure CloseDropDown;
    property ItemIndex: Int32 read FItemIndex write SetItemIndex;
    property SelectedText: string read GetSelectedText;
    property Placeholder: string read FPlaceholder write SetPlaceholder;
    property IsDroppedDown: Boolean read FOpen;
    property OnChange: TNotifyEvent read FOnChange write FOnChange;
  end;

  TFlatSpinBox = class(TD2DPaintBox)
  private
    FMin: Int32;
    FMax: Int32;
    FStep: Int32;
    FValue: Int32;
    FSuffix: string;
    FHoverPart: Int32; { 0=none, 1=minus, 2=plus }
    FOnChange: TNotifyEvent;
    procedure SetMin(AValue: Int32);
    procedure SetMax(AValue: Int32);
    procedure SetValue(AValue: Int32);
    procedure SetSuffix(const AValue: string);
    function HitPart(AX: Int32): Int32;
  protected
    procedure DoPaint; override;
    procedure DoMouseMove(AX, AY: Int32); override;
    procedure DoMouseDown(AButton: TMouseButton; AX, AY: Int32); override;
    procedure DoMouseUp(AButton: TMouseButton; AX, AY: Int32); override;
    procedure DoMouseLeave; override;
    procedure DoMouseWheel(ADelta, AX, AY: Int32); override;
    procedure HandleKeyDown(AVKey: UInt16); override;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    function CanHandleMouseWheel(): Boolean; override;
    property MinValue: Int32 read FMin write SetMin;
    property MaxValue: Int32 read FMax write SetMax;
    property Step: Int32 read FStep write FStep;
    property Value: Int32 read FValue write SetValue;
    property Suffix: string read FSuffix write SetSuffix;
    property OnChange: TNotifyEvent read FOnChange write FOnChange;
  end;

  TFlatSegmentedControl = class(TD2DPaintBox)
  private
    FCaptions: array of string;
    FIcons: array of TFlatIcon;
    FSelectedIndex: Int32;
    FHoverIndex: Int32;
    FPillPos: Float32;
    FTween: TUiTween;
    FOnSelect: TFlatNavSelectEvent;
    procedure SetSelectedIndex(AValue: Int32);
    procedure HandleTweenStep(AValue: Float32; ADone: Boolean);
    function HitSegIndex(AX: Int32): Int32;
  protected
    procedure DoPaint; override;
    procedure DoMouseMove(AX, AY: Int32); override;
    procedure DoMouseDown(AButton: TMouseButton; AX, AY: Int32); override;
    procedure DoMouseUp(AButton: TMouseButton; AX, AY: Int32); override;
    procedure DoMouseLeave; override;
    procedure HandleKeyDown(AVKey: UInt16); override;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    function AddSegment(const ACaption: string; AIcon: TFlatIcon = fiNone): Int32;
    procedure Clear;
    function SegmentCount(): Int32;
    function GetSegment(AIndex: Int32): string;
    property SelectedIndex: Int32 read FSelectedIndex write SetSelectedIndex;
    property OnSelect: TFlatNavSelectEvent read FOnSelect write FOnSelect;
  end;

  TFlatColorSwatch = class(TD2DPaintBox)
  private
    FColors: array[0..15] of TColor;
    FSelectedColor: TColor;
    FHoverIdx: Int32;
    FOnChange: TNotifyEvent;
    procedure SetSelectedColor(AValue: TColor);
    procedure CalcSwatchGrid(W, H: Float32; out Cols, Rows: Int32;
      out CellSz, StepX, StepY, StartX, StartY: Float32);
    function HitCell(AX, AY: Int32): Int32;
  protected
    procedure DoPaint; override;
    procedure DoMouseMove(AX, AY: Int32); override;
    procedure DoMouseUp(AButton: TMouseButton; AX, AY: Int32); override;
    procedure DoMouseLeave; override;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    function ColorCount(): Int32;
    function GetColorAt(AIndex: Int32): TColor;
    property SelectedColor: TColor read FSelectedColor write SetSelectedColor;
    property OnChange: TNotifyEvent read FOnChange write FOnChange;
  end;

implementation

const
  LOCAL_VK_RETURN = 13;
  LOCAL_WS_EX_TOOLWINDOW = $00000080;
  LOCAL_WS_EX_TOPMOST    = $00000008;
  LOCAL_SW_SHOWNOACTIVATE = 4;

{ TFlatTextInnerEdit & TFlatTextBox }

constructor TFlatTextInnerEdit.CreateWithOwner(AOwner: TComponent; ABox: TFlatTextBox);
begin
  inherited Create(AOwner);
  FOwnerBox := ABox;
end;

procedure TFlatTextInnerEdit.GetWindowParams(var AClassName: string;
  var AExStyle, AStyle: UInt32; var AParentHwnd: Pointer);
begin
  inherited GetWindowParams(AClassName, AExStyle, AStyle, AParentHwnd);
  AExStyle := 0;
end;

procedure TFlatTextInnerEdit.HandleCommand(ANotifyCode: UInt32; ACmdId: UInt32; ALParam: Int64);
begin
  inherited HandleCommand(ANotifyCode, ACmdId, ALParam);
  if (ANotifyCode = EN_CHANGE) and (FOwnerBox <> nil) then
    FOwnerBox.FireChange();
end;

procedure TFlatTextInnerEdit.HandleKeyDown(AVKey: UInt16);
begin
  inherited HandleKeyDown(AVKey);
  if (AVKey = LOCAL_VK_RETURN) and (FOwnerBox <> nil) then
    FOwnerBox.FireSubmit();
end;

constructor TFlatTextBox.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  Width := 240;
  Height := 34;
  FPlaceholder := 'Enter text...';
  FErrorText := '';
  FIcon := fiNone;
  FShowClearButton := True;
  FHoverClear := False;
  FHover := False;
  FEdit := TFlatTextInnerEdit.CreateWithOwner(Self, Self);
  FEdit.Parent := Self;
  FEdit.TextHint := FPlaceholder;
  FEdit.SetBounds(10, 6, Width - 34, 20);
  AccessibleRole := arText;
  UiThemeManager().SubscribeControl(Self);
end;

destructor TFlatTextBox.Destroy;
begin
  FOnChange := nil;
  FOnSubmit := nil;
  if FEdit <> nil then FEdit.FOwnerBox := nil;
  UiThemeManager().UnsubscribeControl(Self);
  inherited Destroy();
end;

procedure TFlatTextBox.Realign;
var
  LeftPad, RightPad, BoxH, EW, EH, EY: Int32;
begin
  if (Handle = nil) or (FEdit = nil) then Exit;
  if FIcon <> fiNone then LeftPad := 28 else LeftPad := 10;
  if FShowClearButton then RightPad := 26 else RightPad := 10;
  if FErrorText <> '' then BoxH := ClientHeight - 16 else BoxH := ClientHeight;
  if BoxH < 8 then BoxH := 8;
  if ClientWidth < LeftPad + RightPad + 24 then
  begin
    if (FIcon <> fiNone) and (ClientWidth >= 56) then LeftPad := 24 else LeftPad := 4;
    RightPad := 4;
  end;
  EW := ClientWidth - LeftPad - RightPad;
  if EW < 8 then EW := 8;
  if LeftPad + EW > ClientWidth then EW := ClientWidth - LeftPad;
  if EW < 4 then EW := 4;

  EH := BoxH - 10;
  if EH > BoxH - 4 then EH := BoxH - 4;
  if (EH < 12) and (BoxH >= 14) then EH := 12;
  if EH > BoxH then EH := BoxH;
  if EH < 4 then EH := 4;
  EY := (BoxH - EH) div 2;
  if EY < 1 then EY := 1;
  if EY + EH > BoxH then
  begin
    EY := BoxH - EH;
    if EY < 0 then begin EY := 0; EH := BoxH; if EH < 1 then EH := 1; end;
  end;
  FEdit.SetBounds(LeftPad, EY, EW, EH);
end;

procedure TFlatTextBox.DoResize;
begin
  Realign();
  inherited DoResize();
end;

function TFlatTextBox.GetBoxText(): string;
begin
  if FEdit <> nil then Result := FEdit.Text else Result := '';
end;

procedure TFlatTextBox.SetBoxText(const AValue: string);
begin
  if FEdit <> nil then FEdit.Text := AValue;
  Invalidate();
end;

procedure TFlatTextBox.SetPlaceholder(const AValue: string);
begin
  FPlaceholder := AValue;
  if FEdit <> nil then FEdit.TextHint := AValue;
  Invalidate();
end;

procedure TFlatTextBox.SetAccessibleName(const AValue: string);
begin
  inherited SetAccessibleName(AValue);
  if FEdit <> nil then FEdit.AccessibleName := AValue;
end;

function TFlatTextBox.GetValidationValue(): string;
begin
  Result := GetBoxText();
end;

procedure TFlatTextBox.SetValidationError(const AMsg: string);
begin
  inherited SetValidationError(AMsg);
  SetErrorText(AMsg);
end;

procedure TFlatTextBox.SetErrorText(const AValue: string);
begin
  if FErrorText <> AValue then
  begin
    FErrorText := AValue;
    if (FErrorText <> '') and (Height < 48) then Height := 48;
    Realign();
    Invalidate();
  end;
end;

procedure TFlatTextBox.SetIcon(AValue: TFlatIcon);
begin
  if FIcon <> AValue then
  begin
    FIcon := AValue;
    Realign();
    Invalidate();
  end;
end;

procedure TFlatTextBox.SetShowClearButton(AValue: Boolean);
begin
  if FShowClearButton <> AValue then
  begin
    FShowClearButton := AValue;
    Realign();
    Invalidate();
  end;
end;

function TFlatTextBox.GetPasswordChar(): string;
begin
  if FEdit <> nil then Result := FEdit.PasswordChar else Result := '';
end;

procedure TFlatTextBox.SetPasswordChar(const AValue: string);
begin
  if FEdit <> nil then FEdit.PasswordChar := AValue;
end;

procedure TFlatTextBox.Clear;
begin
  if FEdit <> nil then FEdit.Text := '';
  Invalidate();
end;

procedure TFlatTextBox.FireChange;
var Ev: TNotifyEvent;
begin
  Invalidate();
  Ev := FOnChange;
  if Assigned(Ev) then Ev(Self);
end;

procedure TFlatTextBox.FireSubmit;
var Ev: TNotifyEvent;
begin
  Ev := FOnSubmit;
  if Assigned(Ev) then Ev(Self);
end;

procedure TFlatTextBox.DoMouseMove(AX, AY: Int32);
var
  HovClr: Boolean;
begin
  inherited DoMouseMove(AX, AY);
  HovClr := FShowClearButton and (AX >= ClientWidth - 26) and (AX <= ClientWidth);
  if (not FHover) or (HovClr <> FHoverClear) then
  begin
    FHover := True;
    FHoverClear := HovClr;
    Invalidate();
  end;
end;

procedure TFlatTextBox.DoMouseLeave;
begin
  inherited DoMouseLeave();
  if FHover or FHoverClear then
  begin
    FHover := False;
    FHoverClear := False;
    Invalidate();
  end;
end;

procedure TFlatTextBox.DoMouseUp(AButton: TMouseButton; AX, AY: Int32);
begin
  inherited DoMouseUp(AButton, AX, AY);
  if (AButton = mbLeft) and FShowClearButton and (Text <> '') and
     (AX >= ClientWidth - 26) and (AX <= ClientWidth) then
    Clear()
  else if FEdit <> nil then
    FEdit.SetFocus();
end;

procedure TFlatTextBox.DoPaint;
var
  RC: TRect;
  PW, PH: UInt32;
  D: TD2DCanvas;
  Th: TUiTheme;
  W, H, BoxH, Rad: Float32;
  OuterBg, BorderClr: TColor;
begin
  if Handle = nil then Exit;
  GetClientRect(Handle, @RC);
  if RC.Right > RC.Left then PW := UInt32(RC.Right - RC.Left) else PW := 1;
  if RC.Bottom > RC.Top then PH := UInt32(RC.Bottom - RC.Top) else PH := 1;
  Th := UiCurrentTheme();
  OuterBg := UiResolveParentBg(Self);
  if FEdit <> nil then
  begin
    if FEdit.Color <> Th.Surface then FEdit.Color := Th.Surface;
    if FEdit.Font.Color <> Th.TextPrimary then FEdit.Font.Color := Th.TextPrimary;
  end;
  D := D2D;
  if (D = nil) or (not D.BeginPaint(Handle, EffectiveDpi(), PW, PH)) then
  begin
    Color := Th.Surface;
    inherited DoPaint();
    Exit;
  end;
  try
    D.Clear(UiColorToD2D(OuterBg, 255));
    W := Float32(ClientWidth); if W < 40.0 then W := Float32(PW);
    H := Float32(ClientHeight); if H < 20.0 then H := Float32(PH);
    if FErrorText <> '' then BoxH := H - 16.0 else BoxH := H;
    if BoxH < 24.0 then BoxH := 24.0;
    Rad := Float32(Th.Radius); if Rad < 4.0 then Rad := 4.0;

    if FErrorText <> '' then BorderClr := Th.Danger
    else if FHover then BorderClr := Th.Primary
    else BorderClr := Th.Border;

    D.FillRoundRect(1.0, 1.0, W - 1.0, BoxH - 1.0, Rad, Rad, UiColorToD2D(Th.Surface, 255));
    D.DrawRoundRect(1.5, 1.5, W - 1.5, BoxH - 1.5, Rad, Rad, UiColorToD2D(BorderClr, 255), 1.0);
    if FErrorText <> '' then
      D.FillRect(4.0, BoxH - 2.5, W - 4.0, BoxH - 0.8, UiColorToD2D(Th.Danger, 255))
    else
      D.FillRect(4.0, BoxH - 2.2, W - 4.0, BoxH - 0.8, UiColorToD2D(Th.Primary, 200));

    if FIcon <> fiNone then
      DrawFlatIcon(D, FIcon, 8.0, (BoxH - 15.0) * 0.5, 15.0, UiColorToD2D(Th.TextSecondary, 255));

    if FShowClearButton and (Text <> '') then
    begin
      if FHoverClear then
        D.FillEllipse(W - 15.0, BoxH * 0.5, 9.0, 9.0, UiColorToD2D(Th.SurfaceHover, 255));
      DrawFlatIcon(D, fiClose, W - 21.0, (BoxH - 12.0) * 0.5, 12.0, UiColorToD2D(Th.TextSecondary, 255));
    end;

    if FErrorText <> '' then
      D.DrawText(FErrorText, 2.0, BoxH + 1.0, W - 2.0, H,
        UiColorToD2D(Th.Danger, 255), Th.FontName, 8.5, False, False, dtaLeft, dvaMiddle, False);
  finally
    D.EndPaint();
  end;
end;

{ TFlatCheckBox }

constructor TFlatCheckBox.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  Width := 180;
  Height := 28;
  Cursor := crHandPoint;
  FState := fcsUnchecked;
  FThreeState := False;
  FHover := False;
  TabStop := True;
  AccessibleRole := arCheckBox;
  UiThemeManager().SubscribeControl(Self);
end;

destructor TFlatCheckBox.Destroy;
begin
  FOnChange := nil;
  UiThemeManager().UnsubscribeControl(Self);
  inherited Destroy();
end;

function TFlatCheckBox.GetChecked(): Boolean;
begin
  Result := FState = fcsChecked;
end;

procedure TFlatCheckBox.SetChecked(AValue: Boolean);
begin
  if AValue then SetState(fcsChecked) else SetState(fcsUnchecked);
end;

procedure TFlatCheckBox.SetState(AValue: TFlatCheckState);
var Ev: TNotifyEvent;
begin
  if FState <> AValue then
  begin
    FState := AValue;
    Invalidate();
    Ev := FOnChange;
    if Assigned(Ev) then Ev(Self);
  end;
end;

procedure TFlatCheckBox.SetCaption(const AValue: string);
begin
  inherited SetCaption(AValue);
  Invalidate();
end;

procedure TFlatCheckBox.Toggle;
begin
  if FThreeState then
  begin
    case FState of
      fcsUnchecked: SetState(fcsChecked);
      fcsChecked: SetState(fcsIndeterminate);
    else
      SetState(fcsUnchecked);
    end;
  end
  else
    Checked := not Checked;
end;

procedure TFlatCheckBox.DoMouseMove(AX, AY: Int32);
begin
  inherited DoMouseMove(AX, AY);
  if not FHover then begin FHover := True; Invalidate(); end;
end;

procedure TFlatCheckBox.DoMouseDown(AButton: TMouseButton; AX, AY: Int32);
begin
  inherited DoMouseDown(AButton, AX, AY);
  if AButton = mbLeft then SetFocus();
end;

procedure TFlatCheckBox.DoMouseUp(AButton: TMouseButton; AX, AY: Int32);
begin
  inherited DoMouseUp(AButton, AX, AY);
  if (AButton = mbLeft) and Enabled and
     (AX >= 0) and (AX < ClientWidth) and (AY >= 0) and (AY < ClientHeight) then
    Toggle();
end;

procedure TFlatCheckBox.DoMouseLeave;
begin
  inherited DoMouseLeave();
  if FHover then
  begin
    FHover := False;
    Invalidate();
  end;
end;

procedure TFlatCheckBox.HandleKeyDown(AVKey: UInt16);
begin
  if ((AVKey = 13) or (AVKey = 32)) and Enabled then Toggle();
  inherited HandleKeyDown(AVKey);
end;

procedure TFlatCheckBox.DoPaint;
var
  RC: TRect;
  PW, PH: UInt32;
  D: TD2DCanvas;
  Th: TUiTheme;
  W, H, BoxY, BoxSz: Float32;
  OuterBg, FillClr, BdrClr: TColor;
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
    H := Float32(ClientHeight); if H < 18.0 then H := Float32(PH);
    BoxSz := 18.0;
    BoxY := (H - BoxSz) * 0.5;

    if FState <> fcsUnchecked then
    begin
      if FHover then FillClr := Th.PrimaryHover else FillClr := Th.Primary;
      D.FillRoundRect(2.0, BoxY, 2.0 + BoxSz, BoxY + BoxSz, 4.0, 4.0, UiColorToD2D(FillClr, 255));
      if FState = fcsChecked then
        DrawFlatIcon(D, fiCheck, 4.0, BoxY + 2.0, 14.0, UiColorToD2D(Th.TextOnAccent, 255))
      else
        D.FillRect(6.0, BoxY + BoxSz * 0.5 - 1.2, 2.0 + BoxSz - 4.0, BoxY + BoxSz * 0.5 + 1.2,
          UiColorToD2D(Th.TextOnAccent, 255));
    end
    else
    begin
      if FHover then BdrClr := Th.Primary else BdrClr := Th.TextSecondary;
      D.FillRoundRect(2.0, BoxY, 2.0 + BoxSz, BoxY + BoxSz, 4.0, 4.0, UiColorToD2D(Th.Surface, 255));
      D.DrawRoundRect(2.5, BoxY + 0.5, 1.5 + BoxSz, BoxY + BoxSz - 0.5, 4.0, 4.0,
        UiColorToD2D(BdrClr, 255), 1.5);
    end;

    if Caption <> '' then
      D.DrawText(Caption, BoxSz + 10.0, 0.0, W - 2.0, H,
        UiColorToD2D(Th.TextPrimary, 255), Th.FontName, Float32(Th.FontSize), False, False, dtaLeft, dvaMiddle, False);
  finally
    D.EndPaint();
  end;
end;

{ TFlatRadioButton }

constructor TFlatRadioButton.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  Width := 180;
  Height := 28;
  Cursor := crHandPoint;
  FChecked := False;
  FGroupIndex := 0;
  FHover := False;
  TabStop := True;
  AccessibleRole := arRadioButton;
  UiThemeManager().SubscribeControl(Self);
end;

destructor TFlatRadioButton.Destroy;
begin
  FOnChange := nil;
  UiThemeManager().UnsubscribeControl(Self);
  inherited Destroy();
end;

procedure TFlatRadioButton.UncheckSiblings;
var
  I: Int32;
  C: TControl;
  RB: TFlatRadioButton;
begin
  if Parent = nil then Exit;
  for I := 0 to Parent.ControlCount() - 1 do
  begin
    C := Parent.GetControl(I);
    if (C <> Self) and (C is TFlatRadioButton) then
    begin
      RB := TFlatRadioButton(C);
      if (RB.GroupIndex = FGroupIndex) and RB.FChecked then
      begin
        RB.FChecked := False;
        RB.Invalidate();
      end;
    end;
  end;
end;

procedure TFlatRadioButton.SetChecked(AValue: Boolean);
var Ev: TNotifyEvent;
begin
  if FChecked <> AValue then
  begin
    FChecked := AValue;
    if FChecked then UncheckSiblings();
    Invalidate();
    Ev := FOnChange;
    if Assigned(Ev) then Ev(Self);
  end;
end;

procedure TFlatRadioButton.SetCaption(const AValue: string);
begin
  inherited SetCaption(AValue);
  Invalidate();
end;

procedure TFlatRadioButton.DoMouseMove(AX, AY: Int32);
begin
  inherited DoMouseMove(AX, AY);
  if not FHover then begin FHover := True; Invalidate(); end;
end;

procedure TFlatRadioButton.DoMouseDown(AButton: TMouseButton; AX, AY: Int32);
begin
  inherited DoMouseDown(AButton, AX, AY);
  if AButton = mbLeft then SetFocus();
end;

procedure TFlatRadioButton.DoMouseUp(AButton: TMouseButton; AX, AY: Int32);
begin
  inherited DoMouseUp(AButton, AX, AY);
  if (AButton = mbLeft) and Enabled and
     (AX >= 0) and (AX < ClientWidth) and (AY >= 0) and (AY < ClientHeight) then
    Checked := True;
end;

procedure TFlatRadioButton.DoMouseLeave;
begin
  inherited DoMouseLeave();
  if FHover then
  begin
    FHover := False;
    Invalidate();
  end;
end;

procedure TFlatRadioButton.HandleKeyDown(AVKey: UInt16);
begin
  if ((AVKey = 13) or (AVKey = 32)) and Enabled then Checked := True;
  inherited HandleKeyDown(AVKey);
end;

procedure TFlatRadioButton.DoPaint;
var
  RC: TRect;
  PW, PH: UInt32;
  D: TD2DCanvas;
  Th: TUiTheme;
  W, H, Cy: Float32;
  OuterBg, BdrClr: TColor;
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
    H := Float32(ClientHeight); if H < 18.0 then H := Float32(PH);
    Cy := H * 0.5;

    if FChecked then
    begin
      if FHover then BdrClr := Th.PrimaryHover else BdrClr := Th.Primary;
      D.FillEllipse(11.0, Cy, 9.0, 9.0, UiColorToD2D(BdrClr, 255));
      D.FillEllipse(11.0, Cy, 4.2, 4.2, UiColorToD2D(Th.TextOnAccent, 255));
    end
    else
    begin
      if FHover then BdrClr := Th.Primary else BdrClr := Th.TextSecondary;
      D.FillEllipse(11.0, Cy, 9.0, 9.0, UiColorToD2D(Th.Surface, 255));
      D.DrawEllipse(11.0, Cy, 8.6, 8.6, UiColorToD2D(BdrClr, 255), 1.6);
    end;

    if Caption <> '' then
      D.DrawText(Caption, 28.0, 0.0, W - 2.0, H,
        UiColorToD2D(Th.TextPrimary, 255), Th.FontName, Float32(Th.FontSize), False, False, dtaLeft, dvaMiddle, False);
  finally
    D.EndPaint();
  end;
end;

{ TFlatComboPopup & TFlatComboBox }

constructor TFlatComboPopup.CreateWithOwner(AOwner: TComponent; ACombo: TFlatComboBox);
begin
  inherited Create(AOwner);
  FOwnerCombo := ACombo;
  FHoverRow := -1;
  Visible := False;
end;

procedure TFlatComboPopup.GetWindowParams(var AClassName: string; var AExStyle, AStyle: UInt32;
  var AParentHwnd: Pointer);
begin
  AClassName := 'GuiWindowPanel';
  AExStyle := LOCAL_WS_EX_TOOLWINDOW or LOCAL_WS_EX_TOPMOST;
  AStyle := WS_POPUP;
  AParentHwnd := nil;
end;

procedure TFlatComboPopup.DoMouseMove(AX, AY: Int32);
var Row: Int32;
begin
  inherited DoMouseMove(AX, AY);
  Row := (AY - 4) div 28;
  if (FOwnerCombo = nil) or (Row < 0) or (Row >= FOwnerCombo.ItemCount()) then Row := -1;
  if Row <> FHoverRow then begin FHoverRow := Row; Invalidate(); end;
end;

procedure TFlatComboPopup.DoMouseLeave;
begin
  inherited DoMouseLeave();
  FHoverRow := -1;
  Invalidate();
end;

procedure TFlatComboPopup.DoMouseUp(AButton: TMouseButton; AX, AY: Int32);
var Row: Int32;
begin
  inherited DoMouseUp(AButton, AX, AY);
  if (AButton = mbLeft) and (FOwnerCombo <> nil) then
  begin
    Row := (AY - 4) div 28;
    if (Row >= 0) and (Row < FOwnerCombo.ItemCount()) then
      FOwnerCombo.ItemIndex := Row;
    FOwnerCombo.CloseDropDown();
  end;
end;

procedure TFlatComboPopup.DoPaint;
var
  RC: TRect;
  PW, PH: UInt32;
  D: TD2DCanvas;
  Th: TUiTheme;
  W, H, Y: Float32;
  I: Int32;
  Fg: TColor;
begin
  if (Handle = nil) or (FOwnerCombo = nil) then Exit;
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
    W := Float32(ClientWidth); if W < 40.0 then W := Float32(PW);
    H := Float32(ClientHeight); if H < 20.0 then H := Float32(PH);
    D.Clear(UiColorToD2D(Th.Surface, 255));
    D.DrawRect(0.5, 0.5, W - 0.5, H - 0.5, UiColorToD2D(Th.Border, 255), 1.0);

    for I := 0 to FOwnerCombo.ItemCount() - 1 do
    begin
      Y := 4.0 + Float32(I) * 28.0;
      if I = FOwnerCombo.FItemIndex then
      begin
        D.FillRoundRect(4.0, Y + 1.0, W - 4.0, Y + 27.0, 4.0, 4.0, UiColorToD2D(Th.AccentSubtle, 255));
        Fg := Th.Primary;
      end
      else if I = FHoverRow then
      begin
        D.FillRoundRect(4.0, Y + 1.0, W - 4.0, Y + 27.0, 4.0, 4.0, UiColorToD2D(Th.SurfaceHover, 255));
        Fg := Th.TextPrimary;
      end
      else
        Fg := Th.TextPrimary;

      D.DrawText(FOwnerCombo.GetItem(I), 10.0, Y, W - 10.0, Y + 28.0,
        UiColorToD2D(Fg, 255), Th.FontName, Float32(Th.FontSize), (I = FOwnerCombo.FItemIndex), False, dtaLeft, dvaMiddle, False);
    end;
  finally
    D.EndPaint();
  end;
end;

constructor TFlatComboBox.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  Width := 200;
  Height := 32;
  Cursor := crHandPoint;
  FItemIndex := -1;
  FPlaceholder := 'Select item...';
  FHover := False;
  FOpen := False;
  TabStop := True;
  AccessibleRole := arComboBox;
  SetLength(FItems, 0);
  FPopup := TFlatComboPopup.CreateWithOwner(Self, Self);
  UiThemeManager().SubscribeControl(Self);
end;

destructor TFlatComboBox.Destroy;
begin
  FOnChange := nil;
  CloseDropDown();
  if FPopup <> nil then FPopup.FOwnerCombo := nil;
  UiThemeManager().UnsubscribeControl(Self);
  inherited Destroy();
end;

function TFlatComboBox.AddItem(const AText: string): Int32;
var N: Int;
begin
  N := Length(FItems);
  SetLength(FItems, N + 1);
  FItems[N] := AText;
  if FItemIndex < 0 then FItemIndex := 0;
  Invalidate();
  Result := Int32(N);
end;

procedure TFlatComboBox.Clear;
begin
  SetLength(FItems, 0);
  FItemIndex := -1;
  CloseDropDown();
  Invalidate();
end;

function TFlatComboBox.ItemCount(): Int32; begin Result := Int32(Length(FItems)); end;
function TFlatComboBox.GetItem(AIndex: Int32): string;
begin
  if (AIndex < 0) or (AIndex >= Int32(Length(FItems))) then Exit('');
  Result := FItems[AIndex];
end;

function TFlatComboBox.GetSelectedText(): string;
begin
  if (FItemIndex < 0) or (FItemIndex >= Int32(Length(FItems))) then Exit('');
  Result := FItems[FItemIndex];
end;

procedure TFlatComboBox.SetPlaceholder(const AValue: string);
begin
  FPlaceholder := AValue;
  Invalidate();
end;

procedure TFlatComboBox.SetItemIndex(AValue: Int32);
var Ev: TNotifyEvent;
begin
  if Length(FItems) = 0 then begin FItemIndex := -1; Exit; end;
  if AValue < 0 then AValue := 0;
  if AValue >= Int32(Length(FItems)) then AValue := Int32(Length(FItems)) - 1;
  if FItemIndex <> AValue then
  begin
    FItemIndex := AValue;
    Invalidate();
    Ev := FOnChange;
    if Assigned(Ev) then Ev(Self);
  end;
end;

procedure TFlatComboBox.DropDown;
var
  Pt: TPoint;
  PopH: Pointer;
  LogicalH, PhysW, PhysH: Int32;
begin
  if (Length(FItems) = 0) or (Handle = nil) then Exit;
  FOpen := True;
  LogicalH := Int32(Length(FItems)) * 28 + 8;
  if LogicalH > 232 then LogicalH := 232;
  FPopup.CurrentDpi := EffectiveDpi();
  FPopup.SetBounds(0, 0, Width, LogicalH);
  Pt.X := 0;
  Pt.Y := ScaleValue(Height + 2);
  ClientToScreen(Handle, @Pt);
  PhysW := ScaleValue(Width);
  PhysH := ScaleValue(LogicalH);
  PopH := FPopup.HandleNeeded();
  SetWindowPos(PopH, Pointer(Int64(-1)), Pt.X, Pt.Y, PhysW, PhysH, SWP_NOACTIVATE);
  ShowWindow(PopH, LOCAL_SW_SHOWNOACTIVATE);
  FPopup.Invalidate();
  Invalidate();
end;

procedure TFlatComboBox.CloseDropDown;
begin
  if not FOpen then Exit;
  FOpen := False;
  if (FPopup <> nil) and (FPopup.HandleNeeded() <> nil) then
    ShowWindow(FPopup.HandleNeeded(), SW_HIDE);
  Invalidate();
end;

procedure TFlatComboBox.DoMouseMove(AX, AY: Int32);
begin
  inherited DoMouseMove(AX, AY);
  if not FHover then begin FHover := True; Invalidate(); end;
end;

procedure TFlatComboBox.DoMouseDown(AButton: TMouseButton; AX, AY: Int32);
begin
  inherited DoMouseDown(AButton, AX, AY);
  if AButton = mbLeft then SetFocus();
end;

procedure TFlatComboBox.DoMouseUp(AButton: TMouseButton; AX, AY: Int32);
begin
  inherited DoMouseUp(AButton, AX, AY);
  if (AButton = mbLeft) and Enabled then
  begin
    if FOpen then CloseDropDown() else DropDown();
  end;
end;

procedure TFlatComboBox.DoMouseLeave;
begin
  inherited DoMouseLeave();
  if FHover then
  begin
    FHover := False;
    Invalidate();
  end;
end;

procedure TFlatComboBox.HandleKeyDown(AVKey: UInt16);
begin
  case AVKey of
    27: CloseDropDown();
    32, 13: if FOpen then CloseDropDown() else DropDown();
    38: if FItemIndex > 0 then ItemIndex := FItemIndex - 1;
    40: if FItemIndex + 1 < Int32(Length(FItems)) then ItemIndex := FItemIndex + 1;
  end;
  inherited HandleKeyDown(AVKey);
end;

procedure TFlatComboBox.DoPaint;
var
  RC: TRect;
  PW, PH: UInt32;
  D: TD2DCanvas;
  Th: TUiTheme;
  W, H, Rad: Float32;
  OuterBg, BdrClr, TxtClr: TColor;
  DispTxt: string;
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
    W := Float32(ClientWidth); if W < 40.0 then W := Float32(PW);
    H := Float32(ClientHeight); if H < 20.0 then H := Float32(PH);
    Rad := Float32(Th.Radius); if Rad < 4.0 then Rad := 4.0;
    if FOpen or FHover then BdrClr := Th.Primary else BdrClr := Th.Border;

    D.FillRoundRect(1.0, 1.0, W - 1.0, H - 1.0, Rad, Rad, UiColorToD2D(Th.Surface, 255));
    D.DrawRoundRect(1.5, 1.5, W - 1.5, H - 1.5, Rad, Rad, UiColorToD2D(BdrClr, 255), 1.0);

    if FItemIndex >= 0 then begin DispTxt := FItems[FItemIndex]; TxtClr := Th.TextPrimary; end
    else begin DispTxt := FPlaceholder; TxtClr := Th.TextSecondary; end;

    D.DrawText(DispTxt, 10.0, 0.0, W - 28.0, H,
      UiColorToD2D(TxtClr, 255), Th.FontName, Float32(Th.FontSize), False, False, dtaLeft, dvaMiddle, False);
    if FOpen then
      DrawFlatIcon(D, fiChevronUp, W - 22.0, (H - 12.0) * 0.5, 12.0, UiColorToD2D(Th.TextSecondary, 255))
    else
      DrawFlatIcon(D, fiChevronDown, W - 22.0, (H - 12.0) * 0.5, 12.0, UiColorToD2D(Th.TextSecondary, 255));
  finally
    D.EndPaint();
  end;
end;

{ TFlatSpinBox }

constructor TFlatSpinBox.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  Width := 140;
  Height := 32;
  FMin := 0;
  FMax := 100;
  FStep := 1;
  FValue := 10;
  FSuffix := '';
  FHoverPart := 0;
  TabStop := True;
  AccessibleRole := arText;
  UiThemeManager().SubscribeControl(Self);
end;

destructor TFlatSpinBox.Destroy;
begin
  FOnChange := nil;
  UiThemeManager().UnsubscribeControl(Self);
  inherited Destroy();
end;

procedure TFlatSpinBox.SetMin(AValue: Int32); begin FMin := AValue; if FValue < FMin then Value := FMin; Invalidate(); end;
procedure TFlatSpinBox.SetMax(AValue: Int32); begin if AValue < FMin then AValue := FMin; FMax := AValue; if FValue > FMax then Value := FMax; Invalidate(); end;
procedure TFlatSpinBox.SetSuffix(const AValue: string); begin FSuffix := AValue; Invalidate(); end;

procedure TFlatSpinBox.SetValue(AValue: Int32);
var Ev: TNotifyEvent;
begin
  if AValue < FMin then AValue := FMin;
  if AValue > FMax then AValue := FMax;
  if FValue <> AValue then
  begin
    FValue := AValue;
    Invalidate();
    Ev := FOnChange;
    if Assigned(Ev) then Ev(Self);
  end;
end;

function TFlatSpinBox.HitPart(AX: Int32): Int32;
begin
  if (AX >= 0) and (AX <= 28) then Exit(1);
  if (AX >= ClientWidth - 28) and (AX <= ClientWidth) then Exit(2);
  Result := 0;
end;

procedure TFlatSpinBox.DoMouseMove(AX, AY: Int32);
var P: Int32;
begin
  inherited DoMouseMove(AX, AY);
  P := HitPart(AX);
  if P <> FHoverPart then begin FHoverPart := P; Invalidate(); end;
end;

procedure TFlatSpinBox.DoMouseDown(AButton: TMouseButton; AX, AY: Int32);
begin
  inherited DoMouseDown(AButton, AX, AY);
  if AButton = mbLeft then SetFocus();
end;

procedure TFlatSpinBox.DoMouseUp(AButton: TMouseButton; AX, AY: Int32);
var P: Int32;
begin
  inherited DoMouseUp(AButton, AX, AY);
  if (AButton = mbLeft) and Enabled then
  begin
    P := HitPart(AX);
    if P = 1 then Value := FValue - FStep
    else if P = 2 then Value := FValue + FStep;
  end;
end;

procedure TFlatSpinBox.DoMouseLeave;
begin
  inherited DoMouseLeave();
  if FHoverPart <> 0 then
  begin
    FHoverPart := 0;
    Invalidate();
  end;
end;

function TFlatSpinBox.CanHandleMouseWheel(): Boolean;
begin
  Result := True;
end;

procedure TFlatSpinBox.DoMouseWheel(ADelta, AX, AY: Int32);
begin
  if ADelta > 0 then Value := FValue + FStep else Value := FValue - FStep;
  inherited DoMouseWheel(ADelta, AX, AY);
end;

procedure TFlatSpinBox.HandleKeyDown(AVKey: UInt16);
begin
  case AVKey of
    37, 40: Value := FValue - FStep;
    38, 39: Value := FValue + FStep;
  end;
  inherited HandleKeyDown(AVKey);
end;

procedure TFlatSpinBox.DoPaint;
var
  RC: TRect;
  PW, PH: UInt32;
  D: TD2DCanvas;
  Th: TUiTheme;
  W, H, Rad: Float32;
  OuterBg: TColor;
  Txt: string;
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
    W := Float32(ClientWidth); if W < 40.0 then W := Float32(PW);
    H := Float32(ClientHeight); if H < 20.0 then H := Float32(PH);
    Rad := Float32(Th.Radius); if Rad < 4.0 then Rad := 4.0;

    D.FillRoundRect(1.0, 1.0, W - 1.0, H - 1.0, Rad, Rad, UiColorToD2D(Th.Surface, 255));
    D.DrawRoundRect(1.5, 1.5, W - 1.5, H - 1.5, Rad, Rad, UiColorToD2D(Th.Border, 255), 1.0);

    if FHoverPart = 1 then
      D.FillRoundRect(2.0, 2.0, 28.0, H - 2.0, Rad - 1.0, Rad - 1.0, UiColorToD2D(Th.SurfaceHover, 255));
    if FHoverPart = 2 then
      D.FillRoundRect(W - 28.0, 2.0, W - 2.0, H - 2.0, Rad - 1.0, Rad - 1.0, UiColorToD2D(Th.SurfaceHover, 255));

    D.DrawLine(28.0, 4.0, 28.0, H - 4.0, UiColorToD2D(Th.Border, 180), 1.0);
    D.DrawLine(W - 28.0, 4.0, W - 28.0, H - 4.0, UiColorToD2D(Th.Border, 180), 1.0);

    D.DrawLine(10.0, H * 0.5, 19.0, H * 0.5, UiColorToD2D(Th.TextPrimary, 255), 1.6);
    DrawFlatIcon(D, fiPlus, W - 21.0, (H - 13.0) * 0.5, 13.0, UiColorToD2D(Th.TextPrimary, 255));

    Txt := IntToStr(FValue) + FSuffix;
    D.DrawText(Txt, 30.0, 0.0, W - 30.0, H,
      UiColorToD2D(Th.TextPrimary, 255), Th.FontName, Float32(Th.FontSize), True, False, dtaCenter, dvaMiddle, False);
  finally
    D.EndPaint();
  end;
end;

{ TFlatSegmentedControl }

constructor TFlatSegmentedControl.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  Width := 320;
  Height := 34;
  Cursor := crHandPoint;
  FSelectedIndex := -1;
  FHoverIndex := -1;
  FPillPos := 0.0;
  TabStop := True;
  AccessibleRole := arTab;
  FTween := TUiTween.Create(Self);
  FTween.DurationMs := 150;
  FTween.Easing := ekEaseOutCubic;
  FTween.OnStep := @Self.HandleTweenStep;
  UiThemeManager().SubscribeControl(Self);
end;

destructor TFlatSegmentedControl.Destroy;
begin
  FOnSelect := nil;
  if FTween <> nil then
  begin
    FTween.Stop();
    FTween.OnStep := nil;
  end;
  UiThemeManager().UnsubscribeControl(Self);
  inherited Destroy();
end;

procedure TFlatSegmentedControl.HandleTweenStep(AValue: Float32; ADone: Boolean);
begin
  FPillPos := AValue;
  Invalidate();
end;

function TFlatSegmentedControl.AddSegment(const ACaption: string; AIcon: TFlatIcon = fiNone): Int32;
var N: Int;
begin
  N := Length(FCaptions);
  SetLength(FCaptions, N + 1);
  SetLength(FIcons, N + 1);
  FCaptions[N] := ACaption;
  FIcons[N] := AIcon;
  if FSelectedIndex < 0 then
  begin
    FSelectedIndex := 0;
    FPillPos := 0.0;
  end;
  Invalidate();
  Result := Int32(N);
end;

procedure TFlatSegmentedControl.Clear;
begin
  SetLength(FCaptions, 0);
  SetLength(FIcons, 0);
  FSelectedIndex := -1;
  FHoverIndex := -1;
  FPillPos := 0.0;
  Invalidate();
end;

function TFlatSegmentedControl.SegmentCount(): Int32; begin Result := Int32(Length(FCaptions)); end;
function TFlatSegmentedControl.GetSegment(AIndex: Int32): string;
begin
  if (AIndex < 0) or (AIndex >= Int32(Length(FCaptions))) then Exit('');
  Result := FCaptions[AIndex];
end;

procedure TFlatSegmentedControl.SetSelectedIndex(AValue: Int32);
var Ev: TFlatNavSelectEvent;
begin
  if Length(FCaptions) = 0 then begin FSelectedIndex := -1; Exit; end;
  if AValue < 0 then AValue := 0;
  if AValue >= Int32(Length(FCaptions)) then AValue := Int32(Length(FCaptions)) - 1;
  if FSelectedIndex <> AValue then
  begin
    FSelectedIndex := AValue;
    if Handle <> nil then
    begin
      FTween.Stop();
      FTween.StartVal := FPillPos;
      FTween.EndVal := Float32(FSelectedIndex);
      FTween.Start();
    end
    else
    begin
      FPillPos := Float32(FSelectedIndex);
      Invalidate();
    end;
    Ev := FOnSelect;
    if Assigned(Ev) then Ev(Self, FSelectedIndex, FCaptions[FSelectedIndex]);
  end;
end;

function TFlatSegmentedControl.HitSegIndex(AX: Int32): Int32;
var N, Idx: Int32;
begin
  N := Int32(Length(FCaptions));
  if (N <= 0) or (ClientWidth <= 4) then Exit(-1);
  Idx := (AX * N) div ClientWidth;
  if (Idx < 0) or (Idx >= N) then Exit(-1);
  Result := Idx;
end;

procedure TFlatSegmentedControl.DoMouseMove(AX, AY: Int32);
var H: Int32;
begin
  inherited DoMouseMove(AX, AY);
  H := HitSegIndex(AX);
  if H <> FHoverIndex then begin FHoverIndex := H; Invalidate(); end;
end;

procedure TFlatSegmentedControl.DoMouseDown(AButton: TMouseButton; AX, AY: Int32);
begin
  inherited DoMouseDown(AButton, AX, AY);
  if AButton = mbLeft then SetFocus();
end;

procedure TFlatSegmentedControl.DoMouseUp(AButton: TMouseButton; AX, AY: Int32);
var Idx: Int32;
begin
  inherited DoMouseUp(AButton, AX, AY);
  if AButton = mbLeft then
  begin
    Idx := HitSegIndex(AX);
    if Idx >= 0 then SelectedIndex := Idx;
  end;
end;

procedure TFlatSegmentedControl.DoMouseLeave;
begin
  inherited DoMouseLeave();
  if FHoverIndex <> -1 then
  begin
    FHoverIndex := -1;
    Invalidate();
  end;
end;

procedure TFlatSegmentedControl.HandleKeyDown(AVKey: UInt16);
begin
  case AVKey of
    37: if FSelectedIndex > 0 then SelectedIndex := FSelectedIndex - 1;
    39: if FSelectedIndex + 1 < Int32(Length(FCaptions)) then SelectedIndex := FSelectedIndex + 1;
  end;
  inherited HandleKeyDown(AVKey);
end;

procedure TFlatSegmentedControl.DoPaint;
var
  RC: TRect;
  PW, PH: UInt32;
  D: TD2DCanvas;
  Th: TUiTheme;
  W, H, SegW, PillX, X, Rad: Float32;
  I, N: Int32;
  OuterBg, Fg: TColor;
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
    Color := Th.SurfaceAlt;
    inherited DoPaint();
    Exit;
  end;
  try
    D.Clear(UiColorToD2D(OuterBg, 255));
    W := Float32(ClientWidth); if W < 40.0 then W := Float32(PW);
    H := Float32(ClientHeight); if H < 20.0 then H := Float32(PH);
    Rad := Float32(Th.Radius); if Rad < 5.0 then Rad := 5.0;

    D.FillRoundRect(1.0, 1.0, W - 1.0, H - 1.0, Rad, Rad, UiColorToD2D(Th.SurfaceAlt, 255));
    D.DrawRoundRect(1.5, 1.5, W - 1.5, H - 1.5, Rad, Rad, UiColorToD2D(Th.Border, 200), 1.0);

    N := Int32(Length(FCaptions));
    if N > 0 then
    begin
      D.PushClip(2.0, 2.0, W - 2.0, H - 2.0);
      SegW := (W - 6.0) / Float32(N);
      if FSelectedIndex >= 0 then
      begin
        PillX := 3.0 + FPillPos * SegW;
        D.FillRoundRect(PillX, 3.0, PillX + SegW, H - 3.0, Rad - 1.5, Rad - 1.5, UiColorToD2D(Th.Primary, 255));
      end;

      for I := 0 to N - 1 do
      begin
        X := 3.0 + Float32(I) * SegW;
        if I = FSelectedIndex then Fg := Th.TextOnAccent
        else if I = FHoverIndex then Fg := Th.TextPrimary
        else Fg := Th.TextSecondary;
        D.DrawText(FCaptions[I], X + 4.0, 0.0, X + SegW - 4.0, H,
          UiColorToD2D(Fg, 255), Th.FontName, Float32(Th.FontSize), (I = FSelectedIndex), False, dtaCenter, dvaMiddle, False);
      end;
      D.PopClip();
    end;
  finally
    D.EndPaint();
  end;
end;

{ TFlatColorSwatch }

constructor TFlatColorSwatch.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  Width := 232;
  Height := 64;
  Cursor := crHandPoint;
  FHoverIdx := -1;
  FColors[0]  := RGB(43, 87, 154);   FColors[1]  := RGB(0, 120, 212);
  FColors[2]  := RGB(0, 153, 188);   FColors[3]  := RGB(16, 124, 16);
  FColors[4]  := RGB(33, 115, 70);   FColors[5]  := RGB(209, 52, 56);
  FColors[6]  := RGB(216, 59, 1);    FColors[7]  := RGB(234, 179, 8);
  FColors[8]  := RGB(135, 100, 184); FColors[9]  := RGB(194, 57, 179);
  FColors[10] := RGB(15, 23, 42);    FColors[11] := RGB(71, 85, 105);
  FColors[12] := RGB(100, 116, 139); FColors[13] := RGB(148, 163, 184);
  FColors[14] := RGB(226, 232, 240); FColors[15] := RGB(255, 255, 255);
  FSelectedColor := FColors[1];
  UiThemeManager().SubscribeControl(Self);
end;

destructor TFlatColorSwatch.Destroy;
begin
  FOnChange := nil;
  UiThemeManager().UnsubscribeControl(Self);
  inherited Destroy();
end;

function TFlatColorSwatch.ColorCount(): Int32; begin Result := 16; end;
function TFlatColorSwatch.GetColorAt(AIndex: Int32): TColor;
begin
  if (AIndex < 0) or (AIndex > 15) then Exit(FSelectedColor);
  Result := FColors[AIndex];
end;

procedure TFlatColorSwatch.SetSelectedColor(AValue: TColor);
var Ev: TNotifyEvent;
begin
  if FSelectedColor <> AValue then
  begin
    FSelectedColor := AValue;
    Invalidate();
    Ev := FOnChange;
    if Assigned(Ev) then Ev(Self);
  end;
end;

procedure TFlatColorSwatch.CalcSwatchGrid(W, H: Float32; out Cols, Rows: Int32;
  out CellSz, StepX, StepY, StartX, StartY: Float32);
var
  Pad, MaxW, MaxH, Gap: Float32;
begin
  Pad := 6.0;
  Gap := 4.0;
  if H < 50.0 then
  begin
    Rows := 1;
    Cols := 16;
    if W < 220.0 then Cols := 8;
  end
  else
  begin
    Rows := 2;
    Cols := 8;
  end;
  MaxW := (W - Pad * 2.0 - Gap * Float32(Cols - 1)) / Float32(Cols);
  MaxH := (H - Pad * 2.0 - Gap * Float32(Rows - 1)) / Float32(Rows);
  CellSz := MaxW;
  if MaxH < CellSz then CellSz := MaxH;
  if CellSz > 24.0 then CellSz := 24.0;
  if CellSz < 10.0 then CellSz := 10.0;
  StepX := CellSz + Gap;
  StepY := CellSz + Gap;
  StartX := Pad;
  StartY := (H - (Float32(Rows) * CellSz + Float32(Rows - 1) * Gap)) * 0.5;
  if StartY < 3.0 then StartY := 3.0;
end;

function TFlatColorSwatch.HitCell(AX, AY: Int32): Int32;
var
  Cols, Rows, C, R, Idx: Int32;
  CellSz, StepX, StepY, StartX, StartY: Float32;
begin
  CalcSwatchGrid(Float32(ClientWidth), Float32(ClientHeight), Cols, Rows, CellSz, StepX, StepY, StartX, StartY);
  if (Float32(AX) < StartX) or (Float32(AY) < StartY) then Exit(-1);
  C := Trunc((Float32(AX) - StartX) / StepX);
  R := Trunc((Float32(AY) - StartY) / StepY);
  if (C < 0) or (C >= Cols) or (R < 0) or (R >= Rows) then Exit(-1);
  Idx := R * Cols + C;
  if (Idx < 0) or (Idx > 15) then Exit(-1);
  Result := Idx;
end;

procedure TFlatColorSwatch.DoMouseMove(AX, AY: Int32);
var H: Int32;
begin
  inherited DoMouseMove(AX, AY);
  H := HitCell(AX, AY);
  if H <> FHoverIdx then begin FHoverIdx := H; Invalidate(); end;
end;

procedure TFlatColorSwatch.DoMouseUp(AButton: TMouseButton; AX, AY: Int32);
var Idx: Int32;
begin
  inherited DoMouseUp(AButton, AX, AY);
  if AButton = mbLeft then
  begin
    Idx := HitCell(AX, AY);
    if (Idx >= 0) and (Idx <= 15) then
      SelectedColor := FColors[Idx];
  end;
end;

procedure TFlatColorSwatch.DoMouseLeave;
begin
  inherited DoMouseLeave();
  if FHoverIdx <> -1 then
  begin
    FHoverIdx := -1;
    Invalidate();
  end;
end;

procedure TFlatColorSwatch.DoPaint;
var
  RC: TRect;
  PW, PH: UInt32;
  D: TD2DCanvas;
  Th: TUiTheme;
  W, H, X, Y, CellSz, StepX, StepY, StartX, StartY: Float32;
  Cols, Rows, I, R, C, VisCount: Int32;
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
    Color := Th.Surface;
    inherited DoPaint();
    Exit;
  end;
  try
    D.Clear(UiColorToD2D(OuterBg, 255));
    W := Float32(ClientWidth); if W < 60.0 then W := Float32(PW);
    H := Float32(ClientHeight); if H < 20.0 then H := Float32(PH);
    D.FillRoundRect(1.0, 1.0, W - 1.0, H - 1.0, 6.0, 6.0, UiColorToD2D(Th.Surface, 255));
    D.DrawRoundRect(1.5, 1.5, W - 1.5, H - 1.5, 6.0, 6.0, UiColorToD2D(Th.Border, 220), 1.0);

    D.PushClip(2.0, 2.0, W - 2.0, H - 2.0);
    CalcSwatchGrid(W, H, Cols, Rows, CellSz, StepX, StepY, StartX, StartY);
    VisCount := Cols * Rows;
    if VisCount > 16 then VisCount := 16;
    for I := 0 to VisCount - 1 do
    begin
      R := I div Cols;
      C := I mod Cols;
      X := StartX + Float32(C) * StepX;
      Y := StartY + Float32(R) * StepY;
      D.FillRoundRect(X, Y, X + CellSz, Y + CellSz, 3.5, 3.5, UiColorToD2D(FColors[I], 255));
      if FColors[I] = FSelectedColor then
        D.DrawRoundRect(X - 1.5, Y - 1.5, X + CellSz + 1.5, Y + CellSz + 1.5, 4.5, 4.5, UiColorToD2D(Th.Primary, 255), 2.0)
      else if I = FHoverIdx then
        D.DrawRoundRect(X - 1.0, Y - 1.0, X + CellSz + 1.0, Y + CellSz + 1.0, 4.0, 4.0, UiColorToD2D(Th.TextSecondary, 255), 1.4);
    end;
    D.PopClip();
  finally
    D.EndPaint();
  end;
end;

end.
