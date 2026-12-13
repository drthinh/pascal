{
  Custom Vector-Icon Toolbar with Dynamic Overflow Menu ('>>') for Pascal Win64 IDE
  - Renders DPI-scaled GDI vector icons + concise captions
  - Reports hover tooltips to StatusBar via OnHoverHint
  - Automatically collapses hidden items into a '>>' overflow popup menu when window narrows
}
unit ide.toolbar;

interface

uses
  gui.win32,
  gui.classes,
  gui.graphics,
  gui.controls,
  gui.menus;

type
  TToolIconKind = (
    icSep,
    icNewProj,
    icOpenProj,
    icOpenFile,
    icSave,
    icSaveAll,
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
    icGoDef,
    icUsages,
    icFind,
    icSettings,
    icAbout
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

  TIdeToolBar = class(TWinControl)
  private
    FItems: array of TIdeToolItem;
    FHoverIdx: Int32;
    FOverflowVisible: Boolean;
    FOverflowX: Int32;
    FOverflowW: Int32;
    FOverflowHover: Boolean;
    FOverflowMenu: TPopupMenu;
    FOnHoverHint: THoverHintEvent;
    procedure ComputeLayout;
    function HitTestIdx(AX, AY: Int32; out AIsOverflow: Boolean): Int32;
    procedure DrawVectorIcon(C: TCanvas; AIcon: TToolIconKind; AX, AY: Int32; AEnabled: Boolean);
    procedure ShowOverflowPopup;
  protected
    procedure DoPaint; override;
    procedure DoMouseMove(AX, AY: Int32); override;
    procedure DoMouseLeave; override;
    procedure DoMouseDown(AButton: TMouseButton; AX, AY: Int32); override;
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
    property OnHoverHint: THoverHintEvent read FOnHoverHint write FOnHoverHint;
  end;

implementation

constructor TIdeToolBar.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  Height := 34;
  Width := 700;
  DoubleBuffered := True;
  CustomPaint := True;
  Color := RGB(245, 247, 250);
  FHoverIdx := -1;
  FOverflowVisible := False;
  FOverflowX := 0;
  FOverflowW := 26;
  FOverflowHover := False;
  FOverflowMenu := nil;
  Font.Name := 'Segoe UI';
  Font.Size := 8;
end;

destructor TIdeToolBar.Destroy;
var
  I: Int32;
begin
  FOnHoverHint := nil;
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
  FItems[N].DrawW := 60;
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
  FOverflowW := 26;
  NeedOverflow := False;
  X := 4;
  for I := 0 to Length(FItems) - 1 do
  begin
    if FItems[I].Icon = icSep then BW := 9
    else
    begin
      BW := 28 + Int32(Length(FItems[I].Caption)) * 6;
      if BW < 48 then BW := 48;
      if BW > 88 then BW := 88;
    end;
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

procedure TIdeToolBar.DrawVectorIcon(C: TCanvas; AIcon: TToolIconKind; AX, AY: Int32; AEnabled: Boolean);
var
  ColPrimary, ColAccent, ColGreen, ColRed, ColAmber: UInt32;
begin
  if AEnabled then
  begin
    ColPrimary := RGB(37, 99, 235);
    ColAccent := RGB(71, 85, 105);
    ColGreen := RGB(22, 163, 74);
    ColRed := RGB(220, 38, 38);
    ColAmber := RGB(217, 119, 6);
  end
  else
  begin
    ColPrimary := RGB(160, 168, 178);
    ColAccent := RGB(175, 182, 192);
    ColGreen := RGB(160, 175, 165);
    ColRed := RGB(180, 160, 160);
    ColAmber := RGB(180, 170, 150);
  end;

  C.Pen.Width := 1;
  case AIcon of
    icNewProj, icOpenProj:
    begin
      C.Pen.Color := ColAmber;
      C.Brush.Color := RGB(254, 240, 138);
      if not AEnabled then C.Brush.Color := RGB(228, 230, 234);
      C.Rectangle(AX + 1, AY + 2, AX + 7, AY + 5);
      C.Rectangle(AX + 1, AY + 4, AX + 14, AY + 13);
      if AIcon = icNewProj then
      begin
        C.Pen.Color := ColGreen;
        C.MoveTo(AX + 11, AY + 1); C.LineTo(AX + 11, AY + 6);
        C.MoveTo(AX + 9, AY + 3); C.LineTo(AX + 14, AY + 3);
      end;
    end;
    icOpenFile:
    begin
      C.Pen.Color := ColPrimary;
      C.Brush.Color := RGB(255, 255, 255);
      C.Rectangle(AX + 2, AY + 1, AX + 12, AY + 13);
      C.MoveTo(AX + 4, AY + 5); C.LineTo(AX + 10, AY + 5);
      C.MoveTo(AX + 4, AY + 8); C.LineTo(AX + 10, AY + 8);
    end;
    icSave, icSaveAll:
    begin
      C.Pen.Color := ColPrimary;
      C.Brush.Color := ColPrimary;
      C.RoundRect(AX + 1, AY + 1, AX + 14, AY + 14, 2, 2);
      C.Brush.Color := RGB(255, 255, 255);
      C.FillRect(AX + 4, AY + 2, AX + 11, AY + 6);
      C.FillRect(AX + 4, AY + 8, AX + 11, AY + 13);
    end;
    icCheck:
    begin
      C.Pen.Color := ColGreen;
      C.Pen.Width := 2;
      C.MoveTo(AX + 2, AY + 8); C.LineTo(AX + 6, AY + 12);
      C.MoveTo(AX + 6, AY + 12); C.LineTo(AX + 13, AY + 3);
    end;
    icBuild:
    begin
      C.Pen.Color := ColAmber;
      C.Brush.Color := ColAmber;
      C.FillRect(AX + 2, AY + 2, AX + 11, AY + 6);
      C.Pen.Color := ColAccent;
      C.Pen.Width := 2;
      C.MoveTo(AX + 6, AY + 6); C.LineTo(AX + 12, AY + 13);
    end;
    icRun, icContinue:
    begin
      C.Pen.Color := ColGreen;
      C.Brush.Color := ColGreen;
      C.FillRect(AX + 3, AY + 3, AX + 5, AY + 12);
      C.FillRect(AX + 5, AY + 4, AX + 7, AY + 11);
      C.FillRect(AX + 7, AY + 5, AX + 10, AY + 10);
      C.FillRect(AX + 10, AY + 6, AX + 12, AY + 9);
      if AIcon = icContinue then
      begin
        C.Pen.Color := ColPrimary;
        C.FillRect(AX + 1, AY + 3, AX + 3, AY + 12);
      end;
    end;
    icTest:
    begin
      C.Pen.Color := ColPrimary;
      C.Brush.Color := RGB(219, 234, 254);
      C.Ellipse(AX + 2, AY + 4, AX + 13, AY + 14);
      C.Pen.Color := ColGreen;
      C.Pen.Width := 2;
      C.MoveTo(AX + 4, AY + 9); C.LineTo(AX + 7, AY + 11);
      C.MoveTo(AX + 7, AY + 11); C.LineTo(AX + 12, AY + 3);
    end;
    icDebug:
    begin
      C.Pen.Color := ColRed;
      C.Brush.Color := ColRed;
      C.Ellipse(AX + 4, AY + 3, AX + 12, AY + 12);
      C.MoveTo(AX + 2, AY + 5); C.LineTo(AX + 4, AY + 6);
      C.MoveTo(AX + 2, AY + 9); C.LineTo(AX + 4, AY + 9);
      C.MoveTo(AX + 11, AY + 6); C.LineTo(AX + 14, AY + 5);
      C.MoveTo(AX + 11, AY + 9); C.LineTo(AX + 14, AY + 9);
    end;
    icPause:
    begin
      C.Brush.Color := ColAmber;
      C.FillRect(AX + 3, AY + 3, AX + 6, AY + 12);
      C.FillRect(AX + 9, AY + 3, AX + 12, AY + 12);
    end;
    icStepOver:
    begin
      C.Pen.Color := ColPrimary;
      C.Pen.Width := 2;
      C.MoveTo(AX + 2, AY + 9); C.LineTo(AX + 7, AY + 3);
      C.MoveTo(AX + 7, AY + 3); C.LineTo(AX + 12, AY + 8);
      C.MoveTo(AX + 9, AY + 8); C.LineTo(AX + 12, AY + 8);
      C.MoveTo(AX + 12, AY + 5); C.LineTo(AX + 12, AY + 8);
      C.Brush.Color := ColAccent;
      C.FillRect(AX + 6, AY + 11, AX + 9, AY + 13);
    end;
    icStepInto:
    begin
      C.Pen.Color := ColPrimary;
      C.Pen.Width := 2;
      C.MoveTo(AX + 7, AY + 2); C.LineTo(AX + 7, AY + 10);
      C.MoveTo(AX + 4, AY + 7); C.LineTo(AX + 7, AY + 10);
      C.MoveTo(AX + 10, AY + 7); C.LineTo(AX + 7, AY + 10);
      C.Brush.Color := ColAccent;
      C.FillRect(AX + 3, AY + 12, AX + 12, AY + 14);
    end;
    icStepOut:
    begin
      C.Pen.Color := ColPrimary;
      C.Pen.Width := 2;
      C.MoveTo(AX + 7, AY + 10); C.LineTo(AX + 7, AY + 2);
      C.MoveTo(AX + 4, AY + 5); C.LineTo(AX + 7, AY + 2);
      C.MoveTo(AX + 10, AY + 5); C.LineTo(AX + 7, AY + 2);
      C.Brush.Color := ColAccent;
      C.FillRect(AX + 3, AY + 12, AX + 12, AY + 14);
    end;
    icStop:
    begin
      C.Brush.Color := ColRed;
      C.FillRect(AX + 3, AY + 3, AX + 12, AY + 12);
    end;
    icGoDef:
    begin
      C.Pen.Color := ColPrimary;
      C.Pen.Width := 2;
      C.MoveTo(AX + 2, AY + 7); C.LineTo(AX + 12, AY + 7);
      C.MoveTo(AX + 8, AY + 3); C.LineTo(AX + 12, AY + 7);
      C.MoveTo(AX + 8, AY + 11); C.LineTo(AX + 12, AY + 7);
    end;
    icUsages, icFind:
    begin
      C.Pen.Color := ColPrimary;
      C.Brush.Color := RGB(255, 255, 255);
      C.Ellipse(AX + 2, AY + 2, AX + 10, AY + 10);
      C.Pen.Width := 2;
      C.MoveTo(AX + 9, AY + 9); C.LineTo(AX + 13, AY + 13);
    end;
    icSettings:
    begin
      C.Pen.Color := ColAccent;
      C.Brush.Color := RGB(226, 232, 240);
      C.Ellipse(AX + 2, AY + 2, AX + 13, AY + 13);
      C.Brush.Color := ColPrimary;
      C.Ellipse(AX + 5, AY + 5, AX + 10, AY + 10);
    end;
    icAbout:
    begin
      C.Pen.Color := ColPrimary;
      C.Brush.Color := RGB(219, 234, 254);
      C.Ellipse(AX + 2, AY + 2, AX + 13, AY + 13);
      C.Brush.Color := ColPrimary;
      C.FillRect(AX + 7, AY + 4, AX + 8, AY + 6);
      C.FillRect(AX + 7, AY + 7, AX + 8, AY + 11);
    end;
  end;
  C.Pen.Width := 1;
end;

procedure TIdeToolBar.DoPaint;
var
  C: TCanvas;
  CW, CH, I, BX, BW, MidY: Int32;
begin
  C := Self.Canvas;
  if C = nil then Exit;
  CW := ClientWidth;
  CH := ClientHeight;
  C.Brush.Color := Color;
  C.FillRect(0, 0, CW, CH);

  { Bottom hairline }
  C.Pen.Color := RGB(214, 219, 226);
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
      C.Pen.Color := RGB(203, 213, 225);
      C.MoveTo(BX + BW div 2, 5);
      C.LineTo(BX + BW div 2, CH - 6);
      Continue;
    end;

    if (Int32(I) = FHoverIdx) and FItems[I].Enabled then
    begin
      C.Brush.Color := RGB(226, 236, 250);
      C.Pen.Color := RGB(147, 197, 253);
      C.RoundRect(BX, 3, BX + BW, CH - 4, 4, 4);
    end;

    MidY := (CH - 15) div 2;
    DrawVectorIcon(C, FItems[I].Icon, BX + 4, MidY, FItems[I].Enabled);

    if FItems[I].Enabled then C.Font.Color := RGB(30, 41, 59)
    else C.Font.Color := RGB(148, 163, 184);
    C.TextRect(BX + 22, 4, BX + BW - 3, CH - 4, FItems[I].Caption,
      DT_LEFT or DT_VCENTER or DT_SINGLELINE or DT_NOPREFIX);
  end;

  if FOverflowVisible then
  begin
    if FOverflowHover then
    begin
      C.Brush.Color := RGB(226, 236, 250);
      C.Pen.Color := RGB(147, 197, 253);
    end
    else
    begin
      C.Brush.Color := RGB(236, 240, 245);
      C.Pen.Color := RGB(203, 213, 225);
    end;
    C.RoundRect(FOverflowX, 3, FOverflowX + FOverflowW, CH - 4, 4, 4);
    C.Font.Color := RGB(30, 41, 59);
    C.TextRect(FOverflowX, 3, FOverflowX + FOverflowW, CH - 4, '>>',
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
    if Assigned(FOnHoverHint) then
    begin
      H := '';
      if IsOv then H := 'More toolbar commands (>>)'
      else if (Idx >= 0) and (Idx < Length(FItems)) then H := FItems[Idx].Hint;
      FOnHoverHint(Self, H);
    end;
  end;
end;

procedure TIdeToolBar.DoMouseLeave;
begin
  inherited DoMouseLeave();
  if (FHoverIdx >= 0) or FOverflowHover then
  begin
    FHoverIdx := -1;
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
  Ev: TNotifyEvent;
begin
  inherited DoMouseDown(AButton, AX, AY);
  if AButton <> mbLeft then Exit;
  Idx := HitTestIdx(AX, AY, IsOv);
  if IsOv then
  begin
    ShowOverflowPopup();
    Exit;
  end;
  if (Idx >= 0) and (Idx < Length(FItems)) and FItems[Idx].Enabled then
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

end.
