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

  TIdeToolBar = class(TWinControl)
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
    FOnHoverHint: THoverHintEvent;
    procedure ComputeLayout;
    function HitTestIdx(AX, AY: Int32; out AIsOverflow: Boolean): Int32;
    function IconResIdForKind(AIcon: TToolIconKind): Int32;
    procedure ShowOverflowPopup;
    procedure SetDarkMode(AValue: Boolean);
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
    property DarkMode: Boolean read FDarkMode write SetDarkMode;
    property OnHoverHint: THoverHintEvent read FOnHoverHint write FOnHoverHint;
  end;

  TIdeDockHeader = class(TWinControl)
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

implementation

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
    icNewProj:    Result := ICO_NEW_PROJ;
    icOpenProj:   Result := ICO_OPEN_PROJ_ALT;
    icNewFile:    Result := ICO_NEW_FILE;
    icOpenFile:   Result := ICO_OPEN_FILE;
    icSave:       Result := ICO_SAVE;
    icSaveAll:    Result := ICO_SAVE_ALL;
    icUndo:       Result := ICO_UNDO;
    icRedo:       Result := ICO_REDO;
    icCut:        Result := ICO_CUT;
    icCopy:       Result := ICO_COPY;
    icPaste:      Result := ICO_PASTE;
    icFind:       Result := ICO_FIND;
    icCheck:      Result := ICO_CHECK;
    icBuild:      Result := ICO_BUILD;
    icRun:        Result := ICO_RUN;
    icContinue:   Result := ICO_CONTINUE;
    icTest:       Result := ICO_TEST;
    icDebug:      Result := ICO_DEBUG;
    icPause:      Result := ICO_PAUSE;
    icStepOver:   Result := ICO_STEP_OVER;
    icStepInto:   Result := ICO_STEP_INTO;
    icStepOut:    Result := ICO_STEP_OUT;
    icStop:       Result := ICO_STOP;
    icToggleForm: Result := ICO_TOGGLE_FORM;
    icGoDef:      Result := ICO_GODEF;
    icUsages:     Result := ICO_USAGES_ALT;
    icProjOpts:   Result := ICO_PROJ_OPTS_ALT;
    icFormat:     Result := ICO_FORMAT;
    icDocs:       Result := ICO_DOCS;
    icSettings:   Result := ICO_SETTINGS;
    icAbout:      Result := ICO_ABOUT;
    icInsertSym:  Result := ICO_INSERT_SYM;
    icAddUses:    Result := ICO_ADD_USES;
    icDocHome:    Result := ICO_DOC_HOME;
    icDocBack:    Result := ICO_DOC_BACK;
    icDocExt:     Result := ICO_DOC_EXT;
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
    if Assigned(FOnHoverHint) then
    begin
      H := '';
      if IsOv then H := 'More toolbar commands (>>)'
      else if (Idx >= 0) and (Idx < Length(FItems)) then
      begin
        H := FItems[Idx].Caption;
        if FItems[Idx].Hint <> '' then
          H := H + ' - ' + FItems[Idx].Hint;
      end;
      FOnHoverHint(Self, H);
    end;
  end;
end;

procedure TIdeToolBar.DoMouseLeave;
begin
  inherited DoMouseLeave();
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

end.
