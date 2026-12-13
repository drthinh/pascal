{ Generated automatically by frm2pas 1.4.1 - DO NOT EDIT MANUALLY }
unit kpi_card_frame_ui;

interface

uses
  gui.win32, gui.classes, gui.graphics, gui.controls, gui.menus,
  gui.stdctrls, gui.buttons, gui.extctrls, gui.actnlist, gui.grids,
  gui.comctrls, gui.dialogs, gui.forms, gui.mask,
  ui.theme, ui.layout, ui.animate, ui.widgets;

type
  TKpiFrameBase = class(TFrame)
  public
    CardStack: TUiStackLayout;
    KpiTile: TUiKpiTile;
    BtnBoost: TButton;
    constructor Create(AOwner: TComponent); override;
    procedure OnFrameBoostClick(Sender: TObject); virtual;
  end;

implementation

constructor TKpiFrameBase.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  Self.Width := 300;
  Self.Height := 128;
  CardStack := TUiStackLayout.Create(Self);
  CardStack.Parent := Self;
  CardStack.Align := alClient;
  CardStack.Orientation := uoVertical;
  CardStack.Gap := 6;
  CardStack.SetPadding(8);
  KpiTile := TUiKpiTile.Create(Self);
  KpiTile.Parent := CardStack;
  KpiTile.Height := 76;
  KpiTile.Title := 'Metric';
  KpiTile.ValueText := '0';
  KpiTile.DeltaText := 'Live';
  KpiTile.HintText := 'Embedded TFrame';
  BtnBoost := TButton.Create(Self);
  BtnBoost.Parent := CardStack;
  BtnBoost.Height := 28;
  BtnBoost.Caption := 'Sample Action';
  BtnBoost.OnClick := @Self.OnFrameBoostClick;
  CardStack.Realign();
  Realign();
end;

procedure TKpiFrameBase.OnFrameBoostClick(Sender: TObject);
begin
end;

end.
