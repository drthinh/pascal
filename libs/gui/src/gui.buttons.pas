{
  GUI Buttons - Object Pascal TBitBtn & TSpeedButton
}
unit gui.buttons;

interface

uses
  gui.win32,
  gui.classes,
  gui.graphics,
  gui.controls,
  gui.stdctrls;

type
  TBitBtnKind = (
    bkCustom, bkOK, bkCancel, bkHelp, bkYes, bkNo,
    bkClose, bkAbort, bkRetry, bkIgnore, bkAll
  );

  TBitBtn = class(TButton)
  private
    FKind: TBitBtnKind;
    procedure SetKind(AValue: TBitBtnKind);
  public
    constructor Create(AOwner: TComponent); override;
    property Kind: TBitBtnKind read FKind write SetKind;
  end;

  TSpeedButton = class(TWinControl)
  private
    FFlat: Boolean;
    FDown: Boolean;
    FGroupIndex: Int32;
    FAllowAllUp: Boolean;
    FHover: Boolean;
    FPressed: Boolean;
    procedure SetFlat(AValue: Boolean);
    procedure SetDown(AValue: Boolean);
    procedure UncheckSiblingsInGroup;
  protected
    procedure SetCaption(const AValue: string); override;
    procedure DoMouseDown(AButton: TMouseButton; AX, AY: Int32); override;
    procedure DoMouseMove(AX, AY: Int32); override;
    procedure DoMouseUp(AButton: TMouseButton; AX, AY: Int32); override;
    procedure DoMouseLeave; override;
    procedure DoPaint; override;
  public
    constructor Create(AOwner: TComponent); override;
    property Flat: Boolean read FFlat write SetFlat;
    property Down: Boolean read FDown write SetDown;
    property GroupIndex: Int32 read FGroupIndex write FGroupIndex;
    property AllowAllUp: Boolean read FAllowAllUp write FAllowAllUp;
  end;

implementation

{ TBitBtn }

constructor TBitBtn.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  Width := 96;
  Height := 28;
  FKind := bkCustom;
end;

procedure TBitBtn.SetKind(AValue: TBitBtnKind);
begin
  FKind := AValue;
  case AValue of
    bkOK: begin Caption := 'OK'; ModalResult := mrOk; Default := True; Cancel := False; end;
    bkCancel: begin Caption := 'Cancel'; ModalResult := mrCancel; Default := False; Cancel := True; end;
    bkHelp: begin Caption := 'Help'; ModalResult := mrNone; Default := False; Cancel := False; end;
    bkYes: begin Caption := 'Yes'; ModalResult := mrYes; Default := False; Cancel := False; end;
    bkNo: begin Caption := 'No'; ModalResult := mrNo; Default := False; Cancel := False; end;
    bkClose: begin Caption := 'Close'; ModalResult := mrCancel; Default := False; Cancel := True; end;
    bkAbort: begin Caption := 'Abort'; ModalResult := mrAbort; Default := False; Cancel := False; end;
    bkRetry: begin Caption := 'Retry'; ModalResult := mrRetry; Default := False; Cancel := False; end;
    bkIgnore: begin Caption := 'Ignore'; ModalResult := mrIgnore; Default := False; Cancel := False; end;
    bkAll: begin Caption := 'All'; ModalResult := mrAll; Default := False; Cancel := False; end;
  end;
end;

{ TSpeedButton }

constructor TSpeedButton.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  Width := 76;
  Height := 26;
  DoubleBuffered := True;
  CustomPaint := True;
  Color := clBtnFace;
  FFlat := True;
  FDown := False;
  FGroupIndex := 0;
  FAllowAllUp := False;
  FHover := False;
  FPressed := False;
end;

procedure TSpeedButton.SetCaption(const AValue: string);
begin
  inherited SetCaption(AValue);
  Invalidate();
end;

procedure TSpeedButton.SetFlat(AValue: Boolean);
begin
  FFlat := AValue;
  Invalidate();
end;

procedure TSpeedButton.UncheckSiblingsInGroup;
var
  I: Int;
  C: TControl;
  Sb: TSpeedButton;
begin
  if (FGroupIndex <= 0) or (Parent = nil) then Exit;
  for I := 0 to Parent.ControlCount() - 1 do
  begin
    C := Parent.GetControl(I);
    if (C <> Self) and (C is TSpeedButton) then
    begin
      Sb := TSpeedButton(C);
      if (Sb.GroupIndex = FGroupIndex) and Sb.Down then
      begin
        Sb.FDown := False;
        Sb.Invalidate();
      end;
    end;
  end;
end;

procedure TSpeedButton.SetDown(AValue: Boolean);
begin
  if FDown = AValue then Exit;
  if AValue and (FGroupIndex > 0) then
    UncheckSiblingsInGroup();
  FDown := AValue;
  Invalidate();
end;

procedure TSpeedButton.DoMouseDown(AButton: TMouseButton; AX, AY: Int32);
begin
  inherited DoMouseDown(AButton, AX, AY);
  if (AButton = mbLeft) and Enabled then
  begin
    FPressed := True;
    Invalidate();
  end;
end;

procedure TSpeedButton.DoMouseMove(AX, AY: Int32);
begin
  inherited DoMouseMove(AX, AY);
  if not FHover then
  begin
    FHover := True;
    Invalidate();
  end;
end;

procedure TSpeedButton.DoMouseUp(AButton: TMouseButton; AX, AY: Int32);
var
  Inside: Boolean;
begin
  if (AButton = mbLeft) and FPressed then
  begin
    FPressed := False;
    Inside := (AX >= 0) and (AY >= 0) and (AX < ClientWidth) and (AY < ClientHeight);
    if Inside and Enabled then
    begin
      if FGroupIndex > 0 then
      begin
        if not FDown then
          SetDown(True)
        else if FAllowAllUp then
          SetDown(False);
      end;
      Click();
    end;
    Invalidate();
  end;
  inherited DoMouseUp(AButton, AX, AY);
end;

procedure TSpeedButton.DoMouseLeave;
begin
  FHover := False;
  FPressed := False;
  Invalidate();
  inherited DoMouseLeave();
end;

procedure TSpeedButton.DoPaint;
var
  CW, CH: Int32;
  BgCol, BorderCol, TxtCol: TColor;
  DrawFrame: Boolean;
begin
  CW := ClientWidth;
  CH := ClientHeight;
  BgCol := Color;
  BorderCol := RGB(173, 173, 173);
  if Enabled then TxtCol := Font.Color else TxtCol := clGray;
  DrawFrame := (not FFlat) or FHover or FPressed or FDown;

  if FDown or FPressed then
  begin
    BgCol := RGB(204, 228, 247);
    BorderCol := RGB(0, 120, 215);
  end
  else if FHover and Enabled then
  begin
    BgCol := RGB(229, 241, 251);
    BorderCol := RGB(0, 120, 215);
  end
  else if not FFlat then
  begin
    BgCol := RGB(253, 253, 253);
    BorderCol := RGB(173, 173, 173);
  end;

  Self.Canvas.Brush.Color := Color;
  Self.Canvas.FillRect(0, 0, CW, CH);
  if DrawFrame then
  begin
    Self.Canvas.Brush.Color := BgCol;
    Self.Canvas.Pen.Color := BorderCol;
    Self.Canvas.Pen.Width := 1;
    Self.Canvas.RoundRect(0, 0, CW, CH, 4, 4);
  end;
  Self.Canvas.Font.Assign(Font);
  Self.Canvas.Font.Color := TxtCol;
  if FPressed or FDown then
    Self.Canvas.TextRect(2, 2, CW - 1, CH - 1, Caption, DT_CENTER or DT_VCENTER or DT_SINGLELINE)
  else
    Self.Canvas.TextRect(1, 1, CW - 2, CH - 2, Caption, DT_CENTER or DT_VCENTER or DT_SINGLELINE);
end;

end.
