{
  FlatUI Office 2019 Ribbon, CommandBar & StatusStrip (Direct2D / DirectWrite)
  Components: TFlatRibbon, TFlatCommandBar, TFlatStatusStrip
}
unit flat.ribbon;

interface

uses
  SysUtils,
  gui.win32,
  gui.classes,
  gui.graphics,
  gui.controls,
  gui.d2d,
  ui.theme,
  flat.controls;

type
  TRibbonCommandEvent = procedure(Sender: TObject; ACmdId: Int32) of object;
  TRibbonTabEvent = procedure(Sender: TObject; ATabIndex: Int32; const ATitle: string) of object;

  TRibbonItem = record
    CmdId: Int32;
    Caption: string;
    Icon: TFlatIcon;
    IsLarge: Boolean;
    IsToggle: Boolean;
    Checked: Boolean;
    Enabled: Boolean;
    X1, Y1, X2, Y2: Float32;
  end;

  TRibbonGroup = record
    Title: string;
    Items: array of TRibbonItem;
    X1, X2: Float32;
  end;

  TRibbonTab = record
    Title: string;
    Groups: array of TRibbonGroup;
    TabX1, TabX2: Float32;
  end;

  TFlatRibbon = class(TD2DPaintBox)
  private
    FFileLabel: string;
    FShowFileTab: Boolean;
    FCollapsed: Boolean;
    FHeaderHeight: Int32;
    FBodyHeight: Int32;
    FTabs: array of TRibbonTab;
    FActiveTab: Int32;
    FHoverTab: Int32;
    FHoverFile: Boolean;
    FHoverCollapse: Boolean;
    FHoverGroupIdx: Int32;
    FHoverItemIdx: Int32;
    FPressedGroupIdx: Int32;
    FPressedItemIdx: Int32;
    FOnCommand: TRibbonCommandEvent;
    FOnFileClick: TNotifyEvent;
    FOnTabChange: TRibbonTabEvent;
    procedure SyncHeight;
    procedure SetCollapsed(AValue: Boolean);
    procedure SetActiveTab(AValue: Int32);
    procedure ComputeGeometry(W: Float32);
    procedure HitTest(AX, AY: Int32; out AOnFile, AOnCollapse: Boolean;
      out ATabHit, AGrpHit, AItemHit: Int32);
  protected
    procedure DoPaint; override;
    procedure DoMouseMove(AX, AY: Int32); override;
    procedure DoMouseDown(AButton: TMouseButton; AX, AY: Int32); override;
    procedure DoMouseUp(AButton: TMouseButton; AX, AY: Int32); override;
    procedure DoMouseLeave; override;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    function AddTab(const ATitle: string): Int32;
    function AddGroup(ATabIdx: Int32; const ATitle: string): Int32;
    function AddLargeButton(ATabIdx, AGroupIdx, ACmdId: Int32;
      const ACaption: string; AIcon: TFlatIcon; AIsToggle: Boolean = False): Int32;
    function AddSmallButton(ATabIdx, AGroupIdx, ACmdId: Int32;
      const ACaption: string; AIcon: TFlatIcon; AIsToggle: Boolean = False): Int32;
    procedure SetItemChecked(ACmdId: Int32; AChecked: Boolean);
    procedure SetItemEnabled(ACmdId: Int32; AEnabled: Boolean);
    function IsItemChecked(ACmdId: Int32): Boolean;
    function TabCount(): Int32;
    property FileLabel: string read FFileLabel write FFileLabel;
    property ShowFileTab: Boolean read FShowFileTab write FShowFileTab;
    property Collapsed: Boolean read FCollapsed write SetCollapsed;
    property ActiveTabIndex: Int32 read FActiveTab write SetActiveTab;
    property OnCommand: TRibbonCommandEvent read FOnCommand write FOnCommand;
    property OnFileClick: TNotifyEvent read FOnFileClick write FOnFileClick;
    property OnTabChange: TRibbonTabEvent read FOnTabChange write FOnTabChange;
  end;

  TCommandBarItem = record
    CmdId: Int32;
    Caption: string;
    Icon: TFlatIcon;
    IsPrimary: Boolean;
    IsSeparator: Boolean;
    X1, X2: Float32;
  end;

  TFlatCommandBar = class(TD2DPaintBox)
  private
    FItems: array of TCommandBarItem;
    FHoverIdx: Int32;
    FPressedIdx: Int32;
    FOnCommand: TRibbonCommandEvent;
    function HitAction(AX, AY: Int32): Int32;
  protected
    procedure DoPaint; override;
    procedure DoMouseMove(AX, AY: Int32); override;
    procedure DoMouseDown(AButton: TMouseButton; AX, AY: Int32); override;
    procedure DoMouseUp(AButton: TMouseButton; AX, AY: Int32); override;
    procedure DoMouseLeave; override;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    function AddAction(ACmdId: Int32; const ACaption: string; AIcon: TFlatIcon;
      AIsPrimary: Boolean = False): Int32;
    procedure AddSeparator;
    procedure Clear;
    property OnCommand: TRibbonCommandEvent read FOnCommand write FOnCommand;
  end;

  TFlatStatusStrip = class(TD2DPaintBox)
  private
    FLeftText: string;
    FCenterText: string;
    FRightText: string;
    procedure SetLeftText(const AValue: string);
    procedure SetCenterText(const AValue: string);
    procedure SetRightText(const AValue: string);
  protected
    procedure DoPaint; override;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    property LeftText: string read FLeftText write SetLeftText;
    property CenterText: string read FCenterText write SetCenterText;
    property RightText: string read FRightText write SetRightText;
  end;

implementation

{ TFlatRibbon }

constructor TFlatRibbon.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  Width := 820;
  FHeaderHeight := 32;
  FBodyHeight := 94;
  FCollapsed := False;
  Height := FHeaderHeight + FBodyHeight;
  Align := alTop;
  Cursor := crHandPoint;
  FFileLabel := 'File';
  FShowFileTab := True;
  FActiveTab := -1;
  FHoverTab := -1;
  FHoverFile := False;
  FHoverCollapse := False;
  FHoverGroupIdx := -1;
  FHoverItemIdx := -1;
  FPressedGroupIdx := -1;
  FPressedItemIdx := -1;
  SetLength(FTabs, 0);
  UiThemeManager().SubscribeControl(Self);
end;

destructor TFlatRibbon.Destroy;
begin
  FOnCommand := nil;
  FOnFileClick := nil;
  FOnTabChange := nil;
  UiThemeManager().UnsubscribeControl(Self);
  inherited Destroy();
end;

procedure TFlatRibbon.SyncHeight;
begin
  if FCollapsed then Height := FHeaderHeight
  else Height := FHeaderHeight + FBodyHeight;
  if Self.Parent <> nil then Self.Parent.Realign() else Realign();
  Invalidate();
end;

procedure TFlatRibbon.SetCollapsed(AValue: Boolean);
begin
  if FCollapsed <> AValue then
  begin
    FCollapsed := AValue;
    SyncHeight();
  end;
end;

procedure TFlatRibbon.SetActiveTab(AValue: Int32);
var
  Ev: TRibbonTabEvent;
begin
  if Length(FTabs) = 0 then begin FActiveTab := -1; Exit; end;
  if AValue < 0 then AValue := 0;
  if AValue >= Int32(Length(FTabs)) then AValue := Int32(Length(FTabs)) - 1;
  if FActiveTab <> AValue then
  begin
    FActiveTab := AValue;
    Invalidate();
    Ev := FOnTabChange;
    if Assigned(Ev) then Ev(Self, FActiveTab, FTabs[FActiveTab].Title);
  end;
end;

function TFlatRibbon.TabCount(): Int32; begin Result := Int32(Length(FTabs)); end;

function TFlatRibbon.AddTab(const ATitle: string): Int32;
var
  N: Int;
begin
  N := Length(FTabs);
  SetLength(FTabs, N + 1);
  FTabs[N].Title := ATitle;
  SetLength(FTabs[N].Groups, 0);
  if FActiveTab < 0 then FActiveTab := 0;
  Invalidate();
  Result := Int32(N);
end;

function TFlatRibbon.AddGroup(ATabIdx: Int32; const ATitle: string): Int32;
var
  N: Int;
begin
  if (ATabIdx < 0) or (ATabIdx >= Int32(Length(FTabs))) then Exit(-1);
  N := Length(FTabs[ATabIdx].Groups);
  SetLength(FTabs[ATabIdx].Groups, N + 1);
  FTabs[ATabIdx].Groups[N].Title := ATitle;
  SetLength(FTabs[ATabIdx].Groups[N].Items, 0);
  Invalidate();
  Result := Int32(N);
end;

function TFlatRibbon.AddLargeButton(ATabIdx, AGroupIdx, ACmdId: Int32;
  const ACaption: string; AIcon: TFlatIcon; AIsToggle: Boolean = False): Int32;
var
  N: Int;
begin
  if (ATabIdx < 0) or (ATabIdx >= Int32(Length(FTabs))) then Exit(-1);
  if (AGroupIdx < 0) or (AGroupIdx >= Int32(Length(FTabs[ATabIdx].Groups))) then Exit(-1);
  N := Length(FTabs[ATabIdx].Groups[AGroupIdx].Items);
  SetLength(FTabs[ATabIdx].Groups[AGroupIdx].Items, N + 1);
  FTabs[ATabIdx].Groups[AGroupIdx].Items[N].CmdId := ACmdId;
  FTabs[ATabIdx].Groups[AGroupIdx].Items[N].Caption := ACaption;
  FTabs[ATabIdx].Groups[AGroupIdx].Items[N].Icon := AIcon;
  FTabs[ATabIdx].Groups[AGroupIdx].Items[N].IsLarge := True;
  FTabs[ATabIdx].Groups[AGroupIdx].Items[N].IsToggle := AIsToggle;
  FTabs[ATabIdx].Groups[AGroupIdx].Items[N].Checked := False;
  FTabs[ATabIdx].Groups[AGroupIdx].Items[N].Enabled := True;
  Invalidate();
  Result := Int32(N);
end;

function TFlatRibbon.AddSmallButton(ATabIdx, AGroupIdx, ACmdId: Int32;
  const ACaption: string; AIcon: TFlatIcon; AIsToggle: Boolean = False): Int32;
var
  N: Int;
begin
  if (ATabIdx < 0) or (ATabIdx >= Int32(Length(FTabs))) then Exit(-1);
  if (AGroupIdx < 0) or (AGroupIdx >= Int32(Length(FTabs[ATabIdx].Groups))) then Exit(-1);
  N := Length(FTabs[ATabIdx].Groups[AGroupIdx].Items);
  SetLength(FTabs[ATabIdx].Groups[AGroupIdx].Items, N + 1);
  FTabs[ATabIdx].Groups[AGroupIdx].Items[N].CmdId := ACmdId;
  FTabs[ATabIdx].Groups[AGroupIdx].Items[N].Caption := ACaption;
  FTabs[ATabIdx].Groups[AGroupIdx].Items[N].Icon := AIcon;
  FTabs[ATabIdx].Groups[AGroupIdx].Items[N].IsLarge := False;
  FTabs[ATabIdx].Groups[AGroupIdx].Items[N].IsToggle := AIsToggle;
  FTabs[ATabIdx].Groups[AGroupIdx].Items[N].Checked := False;
  FTabs[ATabIdx].Groups[AGroupIdx].Items[N].Enabled := True;
  Invalidate();
  Result := Int32(N);
end;

procedure TFlatRibbon.SetItemChecked(ACmdId: Int32; AChecked: Boolean);
var T, G, I: Int;
begin
  for T := 0 to Length(FTabs) - 1 do
    for G := 0 to Length(FTabs[T].Groups) - 1 do
      for I := 0 to Length(FTabs[T].Groups[G].Items) - 1 do
        if FTabs[T].Groups[G].Items[I].CmdId = ACmdId then
          FTabs[T].Groups[G].Items[I].Checked := AChecked;
  Invalidate();
end;

procedure TFlatRibbon.SetItemEnabled(ACmdId: Int32; AEnabled: Boolean);
var T, G, I: Int;
begin
  for T := 0 to Length(FTabs) - 1 do
    for G := 0 to Length(FTabs[T].Groups) - 1 do
      for I := 0 to Length(FTabs[T].Groups[G].Items) - 1 do
        if FTabs[T].Groups[G].Items[I].CmdId = ACmdId then
          FTabs[T].Groups[G].Items[I].Enabled := AEnabled;
  Invalidate();
end;

function TFlatRibbon.IsItemChecked(ACmdId: Int32): Boolean;
var T, G, I: Int;
begin
  for T := 0 to Length(FTabs) - 1 do
    for G := 0 to Length(FTabs[T].Groups) - 1 do
      for I := 0 to Length(FTabs[T].Groups[G].Items) - 1 do
        if FTabs[T].Groups[G].Items[I].CmdId = ACmdId then
          Exit(FTabs[T].Groups[G].Items[I].Checked);
  Result := False;
end;

procedure TFlatRibbon.ComputeGeometry(W: Float32);
var
  T, G, I, SmallRow: Int32;
  X, TabW, Gx, MaxColW, ItemW, BodyTop: Float32;
  InSmallCol: Boolean;
begin
  if FShowFileTab then X := 66.0 else X := 8.0;
  for T := 0 to Length(FTabs) - 1 do
  begin
    TabW := Float32(Length(FTabs[T].Title)) * 7.6 + 26.0;
    if TabW < 58.0 then TabW := 58.0;
    FTabs[T].TabX1 := X;
    FTabs[T].TabX2 := X + TabW;
    X := X + TabW + 2.0;
  end;

  if (FActiveTab < 0) or (FActiveTab >= Int32(Length(FTabs))) then Exit;
  BodyTop := Float32(FHeaderHeight) + 5.0;
  Gx := 8.0;
  for G := 0 to Length(FTabs[FActiveTab].Groups) - 1 do
  begin
    FTabs[FActiveTab].Groups[G].X1 := Gx;
    Gx := Gx + 6.0;
    InSmallCol := False;
    SmallRow := 0;
    MaxColW := 0.0;

    for I := 0 to Length(FTabs[FActiveTab].Groups[G].Items) - 1 do
    begin
      if FTabs[FActiveTab].Groups[G].Items[I].IsLarge then
      begin
        if InSmallCol then
        begin
          Gx := Gx + MaxColW + 4.0;
          InSmallCol := False;
          SmallRow := 0;
          MaxColW := 0.0;
        end;
        ItemW := Float32(Length(FTabs[FActiveTab].Groups[G].Items[I].Caption)) * 6.8 + 16.0;
        if ItemW < 54.0 then ItemW := 54.0;
        FTabs[FActiveTab].Groups[G].Items[I].X1 := Gx;
        FTabs[FActiveTab].Groups[G].Items[I].Y1 := BodyTop;
        FTabs[FActiveTab].Groups[G].Items[I].X2 := Gx + ItemW;
        FTabs[FActiveTab].Groups[G].Items[I].Y2 := BodyTop + 66.0;
        Gx := Gx + ItemW + 3.0;
      end
      else
      begin
        if not InSmallCol then
        begin
          InSmallCol := True;
          SmallRow := 0;
          MaxColW := 0.0;
        end;
        ItemW := Float32(Length(FTabs[FActiveTab].Groups[G].Items[I].Caption)) * 6.6 + 28.0;
        if ItemW < 64.0 then ItemW := 64.0;
        if ItemW > MaxColW then MaxColW := ItemW;
        FTabs[FActiveTab].Groups[G].Items[I].X1 := Gx;
        FTabs[FActiveTab].Groups[G].Items[I].Y1 := BodyTop + Float32(SmallRow) * 22.0;
        FTabs[FActiveTab].Groups[G].Items[I].X2 := Gx + ItemW;
        FTabs[FActiveTab].Groups[G].Items[I].Y2 := BodyTop + Float32(SmallRow) * 22.0 + 21.0;
        Inc(SmallRow);
        if SmallRow >= 3 then
        begin
          Gx := Gx + MaxColW + 4.0;
          InSmallCol := False;
          SmallRow := 0;
          MaxColW := 0.0;
        end;
      end;
    end;
    if InSmallCol then Gx := Gx + MaxColW + 4.0;
    if Gx - FTabs[FActiveTab].Groups[G].X1 < Float32(Length(FTabs[FActiveTab].Groups[G].Title)) * 6.5 + 16.0 then
      Gx := FTabs[FActiveTab].Groups[G].X1 + Float32(Length(FTabs[FActiveTab].Groups[G].Title)) * 6.5 + 16.0;
    FTabs[FActiveTab].Groups[G].X2 := Gx + 4.0;
    Gx := Gx + 12.0;
  end;
end;

procedure TFlatRibbon.HitTest(AX, AY: Int32; out AOnFile, AOnCollapse: Boolean;
  out ATabHit, AGrpHit, AItemHit: Int32);
var
  T, G, I: Int32;
  Fx, Fy, W: Float32;
begin
  AOnFile := False;
  AOnCollapse := False;
  ATabHit := -1;
  AGrpHit := -1;
  AItemHit := -1;
  Fx := Float32(AX);
  Fy := Float32(AY);
  W := Float32(ClientWidth);

  if Fy < Float32(FHeaderHeight) then
  begin
    if FShowFileTab and (Fx >= 6.0) and (Fx <= 60.0) then
    begin
      AOnFile := True;
      Exit;
    end;
    if Fx >= W - 32.0 then
    begin
      AOnCollapse := True;
      Exit;
    end;
    for T := 0 to Int32(Length(FTabs)) - 1 do
      if (Fx >= FTabs[T].TabX1) and (Fx <= FTabs[T].TabX2) then
      begin
        ATabHit := T;
        Exit;
      end;
    Exit;
  end;

  if FCollapsed or (FActiveTab < 0) or (FActiveTab >= Int32(Length(FTabs))) then Exit;
  for G := 0 to Int32(Length(FTabs[FActiveTab].Groups)) - 1 do
    for I := 0 to Int32(Length(FTabs[FActiveTab].Groups[G].Items)) - 1 do
    begin
      if (Fx >= FTabs[FActiveTab].Groups[G].Items[I].X1) and
         (Fx <= FTabs[FActiveTab].Groups[G].Items[I].X2) and
         (Fy >= FTabs[FActiveTab].Groups[G].Items[I].Y1) and
         (Fy <= FTabs[FActiveTab].Groups[G].Items[I].Y2) then
      begin
        AGrpHit := G;
        AItemHit := I;
        Exit;
      end;
    end;
end;

procedure TFlatRibbon.DoMouseMove(AX, AY: Int32);
var
  OnF, OnC: Boolean;
  TH, GH, IH: Int32;
begin
  inherited DoMouseMove(AX, AY);
  ComputeGeometry(Float32(ClientWidth));
  HitTest(AX, AY, OnF, OnC, TH, GH, IH);
  if (OnF <> FHoverFile) or (OnC <> FHoverCollapse) or (TH <> FHoverTab) or
     (GH <> FHoverGroupIdx) or (IH <> FHoverItemIdx) then
  begin
    FHoverFile := OnF;
    FHoverCollapse := OnC;
    FHoverTab := TH;
    FHoverGroupIdx := GH;
    FHoverItemIdx := IH;
    Invalidate();
  end;
end;

procedure TFlatRibbon.DoMouseDown(AButton: TMouseButton; AX, AY: Int32);
var
  OnF, OnC: Boolean;
  TH, GH, IH: Int32;
begin
  inherited DoMouseDown(AButton, AX, AY);
  if AButton <> mbLeft then Exit;
  ComputeGeometry(Float32(ClientWidth));
  HitTest(AX, AY, OnF, OnC, TH, GH, IH);
  FPressedGroupIdx := GH;
  FPressedItemIdx := IH;
  if (GH >= 0) and (IH >= 0) then Invalidate();
end;

procedure TFlatRibbon.DoMouseUp(AButton: TMouseButton; AX, AY: Int32);
var
  OnF, OnC: Boolean;
  TH, GH, IH, Cmd: Int32;
  EvCmd: TRibbonCommandEvent;
  EvFile: TNotifyEvent;
begin
  inherited DoMouseUp(AButton, AX, AY);
  if AButton <> mbLeft then Exit;
  FPressedGroupIdx := -1;
  FPressedItemIdx := -1;
  ComputeGeometry(Float32(ClientWidth));
  HitTest(AX, AY, OnF, OnC, TH, GH, IH);
  if OnF then
  begin
    EvFile := FOnFileClick;
    if Assigned(EvFile) then EvFile(Self);
  end
  else if OnC then
    Collapsed := not FCollapsed
  else if TH >= 0 then
    ActiveTabIndex := TH
  else if (GH >= 0) and (IH >= 0) and FTabs[FActiveTab].Groups[GH].Items[IH].Enabled then
  begin
    if FTabs[FActiveTab].Groups[GH].Items[IH].IsToggle then
      FTabs[FActiveTab].Groups[GH].Items[IH].Checked :=
        not FTabs[FActiveTab].Groups[GH].Items[IH].Checked;
    Cmd := FTabs[FActiveTab].Groups[GH].Items[IH].CmdId;
    Invalidate();
    EvCmd := FOnCommand;
    if Assigned(EvCmd) then EvCmd(Self, Cmd);
  end
  else
    Invalidate();
end;

procedure TFlatRibbon.DoMouseLeave;
begin
  inherited DoMouseLeave();
  FHoverFile := False;
  FHoverCollapse := False;
  FHoverTab := -1;
  FHoverGroupIdx := -1;
  FHoverItemIdx := -1;
  FPressedGroupIdx := -1;
  FPressedItemIdx := -1;
  Invalidate();
end;

procedure TFlatRibbon.DoPaint;
var
  RC: TRect;
  PW, PH: UInt32;
  D: TD2DCanvas;
  Th: TUiTheme;
  W, H, HdrH, ColX, ColY: Float32;
  T, G, I: Int32;
  IsDarkHdr, IsHov, IsPrs: Boolean;
  HdrTxtClr, TabFg, ItBg, ItFg: TColor;
  It: TRibbonItem;
begin
  if Handle = nil then Exit;
  GetClientRect(Handle, @RC);
  if RC.Right > RC.Left then PW := UInt32(RC.Right - RC.Left) else PW := 1;
  if RC.Bottom > RC.Top then PH := UInt32(RC.Bottom - RC.Top) else PH := 1;
  Th := UiCurrentTheme();
  D := D2D;
  if (D = nil) or (not D.BeginPaint(Handle, EffectiveDpi(), PW, PH)) then
  begin
    Color := Th.RibbonBg;
    inherited DoPaint();
    Exit;
  end;
  try
    W := Float32(ClientWidth); if W < 80.0 then W := Float32(PW);
    H := Float32(ClientHeight); if H < 24.0 then H := Float32(PH);
    HdrH := Float32(FHeaderHeight);
    ComputeGeometry(W);

    D.Clear(UiColorToD2D(Th.RibbonBg, 255));
    D.FillRect(0.0, 0.0, W, HdrH, UiColorToD2D(Th.RibbonHeaderBg, 255));

    IsDarkHdr := (Th.Kind = utOfficeColorful) or (Th.Kind = utOfficeDarkGray) or
                 (Th.Kind = utOfficeBlack) or (Th.Kind = utDark) or (Th.Kind = utNord) or
                 (Th.Kind = utHighContrast);
    if IsDarkHdr then HdrTxtClr := Th.TextOnAccent else HdrTxtClr := Th.TextPrimary;

    if FShowFileTab then
    begin
      if FHoverFile then
        D.FillRoundRect(6.0, 3.0, 60.0, HdrH - 3.0, 3.0, 3.0, UiColorToD2D(Th.PrimaryHover, 255))
      else
        D.FillRoundRect(6.0, 3.0, 60.0, HdrH - 3.0, 3.0, 3.0, UiColorToD2D(Th.Primary, 255));
      D.DrawText(FFileLabel, 6.0, 3.0, 60.0, HdrH - 3.0,
        UiColorToD2D(Th.TextOnAccent, 255), Th.FontName, 9.5, True, False, dtaCenter, dvaMiddle, False);
    end;

    for T := 0 to Int32(Length(FTabs)) - 1 do
    begin
      if T = FActiveTab then
      begin
        D.FillRoundRect(FTabs[T].TabX1, 3.0, FTabs[T].TabX2, HdrH + 2.0, 3.0, 3.0,
          UiColorToD2D(Th.RibbonBg, 255));
        if (Th.Kind = utOfficeWhite) or (Th.Kind = utLight) then
          D.FillRect(FTabs[T].TabX1 + 8.0, HdrH - 2.5, FTabs[T].TabX2 - 8.0, HdrH,
            UiColorToD2D(Th.Primary, 255));
        if IsDarkHdr and (Th.Kind <> utOfficeColorful) then TabFg := Th.TextPrimary
        else TabFg := Th.Primary;
      end
      else
      begin
        if T = FHoverTab then
          D.FillRoundRect(FTabs[T].TabX1, 4.0, FTabs[T].TabX2, HdrH - 2.0, 3.0, 3.0,
            UiColorToD2D(Th.PrimaryHover, 120));
        TabFg := HdrTxtClr;
      end;
      D.DrawText(FTabs[T].Title, FTabs[T].TabX1, 2.0, FTabs[T].TabX2, HdrH,
        UiColorToD2D(TabFg, 255), Th.FontName, 9.5, (T = FActiveTab), False, dtaCenter, dvaMiddle, False);
    end;

    ColX := W - 26.0;
    ColY := HdrH * 0.5;
    if FHoverCollapse then
      D.FillRoundRect(ColX - 6.0, 4.0, W - 4.0, HdrH - 4.0, 3.0, 3.0, UiColorToD2D(Th.PrimaryHover, 120));
    if FCollapsed then
    begin
      D.DrawLine(ColX, ColY - 3.0, ColX + 5.0, ColY + 3.0, UiColorToD2D(HdrTxtClr, 255), 1.5);
      D.DrawLine(ColX + 5.0, ColY + 3.0, ColX + 10.0, ColY - 3.0, UiColorToD2D(HdrTxtClr, 255), 1.5);
    end
    else
    begin
      D.DrawLine(ColX, ColY + 3.0, ColX + 5.0, ColY - 3.0, UiColorToD2D(HdrTxtClr, 255), 1.5);
      D.DrawLine(ColX + 5.0, ColY - 3.0, ColX + 10.0, ColY + 3.0, UiColorToD2D(HdrTxtClr, 255), 1.5);
    end;

    if (not FCollapsed) and (FActiveTab >= 0) and (FActiveTab < Int32(Length(FTabs))) then
    begin
      for G := 0 to Int32(Length(FTabs[FActiveTab].Groups)) - 1 do
      begin
        for I := 0 to Int32(Length(FTabs[FActiveTab].Groups[G].Items)) - 1 do
        begin
          It := FTabs[FActiveTab].Groups[G].Items[I];
          IsHov := (G = FHoverGroupIdx) and (I = FHoverItemIdx);
          IsPrs := (G = FPressedGroupIdx) and (I = FPressedItemIdx);
          if not It.Enabled then ItFg := Th.TextSecondary else ItFg := Th.TextPrimary;

          if It.Enabled and (IsPrs or It.Checked or IsHov) then
          begin
            if IsPrs or It.Checked then
              ItBg := UiBlendColor(Th.RibbonBg, Th.Primary, 0.20)
            else
              ItBg := Th.SurfaceHover;
            D.FillRoundRect(It.X1, It.Y1, It.X2, It.Y2, 3.0, 3.0, UiColorToD2D(ItBg, 255));
            if It.Checked then
              D.DrawRoundRect(It.X1 + 0.5, It.Y1 + 0.5, It.X2 - 0.5, It.Y2 - 0.5, 3.0, 3.0,
                UiColorToD2D(Th.Primary, 190), 1.0);
          end;

          if It.IsLarge then
          begin
            DrawFlatIcon(D, It.Icon, (It.X1 + It.X2) * 0.5 - 12.0, It.Y1 + 6.0, 24.0,
              UiColorToD2D(ItFg, 255));
            D.DrawText(It.Caption, It.X1 + 2.0, It.Y1 + 34.0, It.X2 - 2.0, It.Y2 - 2.0,
              UiColorToD2D(ItFg, 255), Th.FontName, 8.6, It.Checked, False, dtaCenter, dvaMiddle, True);
          end
          else
          begin
            DrawFlatIcon(D, It.Icon, It.X1 + 5.0, It.Y1 + 3.0, 15.0, UiColorToD2D(ItFg, 255));
            D.DrawText(It.Caption, It.X1 + 24.0, It.Y1, It.X2 - 4.0, It.Y2,
              UiColorToD2D(ItFg, 255), Th.FontName, 8.8, It.Checked, False, dtaLeft, dvaMiddle, False);
          end;
        end;

        D.DrawText(FTabs[FActiveTab].Groups[G].Title,
          FTabs[FActiveTab].Groups[G].X1 + 2.0, H - 19.0,
          FTabs[FActiveTab].Groups[G].X2 - 2.0, H - 2.0,
          UiColorToD2D(Th.TextSecondary, 255), Th.FontName, 8.0, False, False, dtaCenter, dvaMiddle, False);

        D.DrawLine(FTabs[FActiveTab].Groups[G].X2 + 5.0, HdrH + 7.0,
          FTabs[FActiveTab].Groups[G].X2 + 5.0, H - 6.0,
          UiColorToD2D(Th.RibbonGroupBorder, 255), 1.0);
      end;
    end;

    D.DrawLine(0.0, H - 0.5, W, H - 0.5, UiColorToD2D(Th.RibbonGroupBorder, 255), 1.0);
  finally
    D.EndPaint();
  end;
end;

{ TFlatCommandBar }

constructor TFlatCommandBar.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  Width := 620;
  Height := 40;
  Align := alTop;
  Cursor := crHandPoint;
  FHoverIdx := -1;
  FPressedIdx := -1;
  SetLength(FItems, 0);
  UiThemeManager().SubscribeControl(Self);
end;

destructor TFlatCommandBar.Destroy;
begin
  FOnCommand := nil;
  UiThemeManager().UnsubscribeControl(Self);
  inherited Destroy();
end;

function TFlatCommandBar.AddAction(ACmdId: Int32; const ACaption: string; AIcon: TFlatIcon;
  AIsPrimary: Boolean = False): Int32;
var N: Int;
begin
  N := Length(FItems);
  SetLength(FItems, N + 1);
  FItems[N].CmdId := ACmdId;
  FItems[N].Caption := ACaption;
  FItems[N].Icon := AIcon;
  FItems[N].IsPrimary := AIsPrimary;
  FItems[N].IsSeparator := False;
  Invalidate();
  Result := Int32(N);
end;

procedure TFlatCommandBar.AddSeparator;
var N: Int;
begin
  N := Length(FItems);
  SetLength(FItems, N + 1);
  FItems[N].IsSeparator := True;
  Invalidate();
end;

procedure TFlatCommandBar.Clear;
begin
  SetLength(FItems, 0);
  FHoverIdx := -1;
  Invalidate();
end;

function TFlatCommandBar.HitAction(AX, AY: Int32): Int32;
var I: Int32;
begin
  for I := 0 to Int32(Length(FItems)) - 1 do
    if (not FItems[I].IsSeparator) and (Float32(AX) >= FItems[I].X1) and (Float32(AX) <= FItems[I].X2) then
      Exit(I);
  Result := -1;
end;

procedure TFlatCommandBar.DoMouseMove(AX, AY: Int32);
var H: Int32;
begin
  inherited DoMouseMove(AX, AY);
  H := HitAction(AX, AY);
  if H <> FHoverIdx then begin FHoverIdx := H; Invalidate(); end;
end;

procedure TFlatCommandBar.DoMouseDown(AButton: TMouseButton; AX, AY: Int32);
begin
  inherited DoMouseDown(AButton, AX, AY);
  if AButton = mbLeft then begin FPressedIdx := HitAction(AX, AY); Invalidate(); end;
end;

procedure TFlatCommandBar.DoMouseUp(AButton: TMouseButton; AX, AY: Int32);
var Idx: Int32; Ev: TRibbonCommandEvent;
begin
  inherited DoMouseUp(AButton, AX, AY);
  if AButton = mbLeft then
  begin
    FPressedIdx := -1;
    Idx := HitAction(AX, AY);
    Invalidate();
    if Idx >= 0 then
    begin
      Ev := FOnCommand;
      if Assigned(Ev) then Ev(Self, FItems[Idx].CmdId);
    end;
  end;
end;

procedure TFlatCommandBar.DoMouseLeave;
begin
  inherited DoMouseLeave();
  FHoverIdx := -1;
  FPressedIdx := -1;
  Invalidate();
end;

procedure TFlatCommandBar.DoPaint;
var
  RC: TRect;
  PW, PH: UInt32;
  D: TD2DCanvas;
  Th: TUiTheme;
  W, H, X, Iw: Float32;
  I: Int32;
  Bg, Fg: TColor;
begin
  if Handle = nil then Exit;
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
    D.Clear(UiColorToD2D(Th.Surface, 255));
    W := Float32(ClientWidth); if W < 40.0 then W := Float32(PW);
    H := Float32(ClientHeight); if H < 20.0 then H := Float32(PH);
    D.DrawLine(0.0, H - 0.5, W, H - 0.5, UiColorToD2D(Th.Border, 255), 1.0);

    X := 8.0;
    for I := 0 to Int32(Length(FItems)) - 1 do
    begin
      if FItems[I].IsSeparator then
      begin
        D.DrawLine(X + 3.0, 8.0, X + 3.0, H - 8.0, UiColorToD2D(Th.Border, 220), 1.0);
        X := X + 10.0;
        Continue;
      end;
      Iw := Float32(Length(FItems[I].Caption)) * 7.2 + 18.0;
      if FItems[I].Icon <> fiNone then Iw := Iw + 20.0;
      if Iw < 40.0 then Iw := 40.0;
      FItems[I].X1 := X;
      FItems[I].X2 := X + Iw;

      if FItems[I].IsPrimary then
      begin
        if I = FPressedIdx then Bg := Th.PrimaryActive
        else if I = FHoverIdx then Bg := Th.PrimaryHover
        else Bg := Th.Primary;
        Fg := Th.TextOnAccent;
        D.FillRoundRect(X, 5.0, X + Iw, H - 5.0, 4.0, 4.0, UiColorToD2D(Bg, 255));
      end
      else
      begin
        Fg := Th.TextPrimary;
        if I = FPressedIdx then
          D.FillRoundRect(X, 5.0, X + Iw, H - 5.0, 4.0, 4.0, UiColorToD2D(Th.SurfaceAlt, 255))
        else if I = FHoverIdx then
          D.FillRoundRect(X, 5.0, X + Iw, H - 5.0, 4.0, 4.0, UiColorToD2D(Th.SurfaceHover, 255));
      end;

      if FItems[I].Icon <> fiNone then
      begin
        DrawFlatIcon(D, FItems[I].Icon, X + 8.0, (H - 16.0) * 0.5, 16.0, UiColorToD2D(Fg, 255));
        D.DrawText(FItems[I].Caption, X + 28.0, 0.0, X + Iw - 6.0, H,
          UiColorToD2D(Fg, 255), Th.FontName, 9.5, FItems[I].IsPrimary, False, dtaLeft, dvaMiddle, False);
      end
      else
        D.DrawText(FItems[I].Caption, X + 6.0, 0.0, X + Iw - 6.0, H,
          UiColorToD2D(Fg, 255), Th.FontName, 9.5, FItems[I].IsPrimary, False, dtaCenter, dvaMiddle, False);
      X := X + Iw + 4.0;
    end;
  finally
    D.EndPaint();
  end;
end;

{ TFlatStatusStrip }

constructor TFlatStatusStrip.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  Width := 640;
  Height := 26;
  Align := alBottom;
  FLeftText := 'Ready';
  FCenterText := '';
  FRightText := '100%';
  UiThemeManager().SubscribeControl(Self);
end;

destructor TFlatStatusStrip.Destroy;
begin
  UiThemeManager().UnsubscribeControl(Self);
  inherited Destroy();
end;

procedure TFlatStatusStrip.SetLeftText(const AValue: string); begin FLeftText := AValue; Invalidate(); end;
procedure TFlatStatusStrip.SetCenterText(const AValue: string); begin FCenterText := AValue; Invalidate(); end;
procedure TFlatStatusStrip.SetRightText(const AValue: string); begin FRightText := AValue; Invalidate(); end;

procedure TFlatStatusStrip.DoPaint;
var
  RC: TRect;
  PW, PH: UInt32;
  D: TD2DCanvas;
  Th: TUiTheme;
  W, H: Float32;
begin
  if Handle = nil then Exit;
  GetClientRect(Handle, @RC);
  if RC.Right > RC.Left then PW := UInt32(RC.Right - RC.Left) else PW := 1;
  if RC.Bottom > RC.Top then PH := UInt32(RC.Bottom - RC.Top) else PH := 1;
  Th := UiCurrentTheme();
  D := D2D;
  if (D = nil) or (not D.BeginPaint(Handle, EffectiveDpi(), PW, PH)) then
  begin
    Color := Th.StatusBarBg;
    inherited DoPaint();
    Exit;
  end;
  try
    D.Clear(UiColorToD2D(Th.StatusBarBg, 255));
    W := Float32(ClientWidth); if W < 60.0 then W := Float32(PW);
    H := Float32(ClientHeight); if H < 16.0 then H := Float32(PH);
    D.DrawLine(0.0, 0.5, W, 0.5, UiColorToD2D(Th.Border, 140), 1.0);
    if FLeftText <> '' then
      D.DrawText(FLeftText, 12.0, 0.0, W * 0.45, H, UiColorToD2D(Th.StatusBarText, 255),
        Th.FontName, 8.8, False, False, dtaLeft, dvaMiddle, False);
    if FCenterText <> '' then
      D.DrawText(FCenterText, W * 0.35, 0.0, W * 0.65, H, UiColorToD2D(Th.StatusBarText, 255),
        Th.FontName, 8.8, False, False, dtaCenter, dvaMiddle, False);
    if FRightText <> '' then
      D.DrawText(FRightText, W * 0.60, 0.0, W - 12.0, H, UiColorToD2D(Th.StatusBarText, 255),
        Th.FontName, 8.8, False, False, dtaRight, dvaMiddle, False);
  finally
    D.EndPaint();
  end;
end;

end.
