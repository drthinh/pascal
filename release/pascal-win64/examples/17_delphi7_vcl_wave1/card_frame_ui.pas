{ Generated automatically by frm2pas 1.4.0 - DO NOT EDIT MANUALLY }
unit card_frame_ui;

interface

uses
  gui.win32, gui.classes, gui.graphics, gui.controls, gui.menus,
  gui.stdctrls, gui.buttons, gui.extctrls, gui.actnlist, gui.grids,
  gui.comctrls, gui.dialogs, gui.forms, gui.mask,
  ui.theme, ui.layout, ui.animate, ui.widgets;

type
  TCardFrameBase = class(TFrame)
  public
    FrameFlex: TUiFlexLayout;
    LblTitle: TLabel;
    LblDesc: TLabel;
    BtnAction: TButton;
    constructor Create(AOwner: TComponent); override;
    procedure OnFrameAction(Sender: TObject); virtual;
  end;

implementation

constructor TCardFrameBase.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  Self.Width := 360;
  Self.Height := 96;
  FrameFlex := TUiFlexLayout.Create(Self);
  FrameFlex.Parent := Self;
  FrameFlex.Align := alClient;
  FrameFlex.Direction := uoVertical;
  FrameFlex.Gap := 6;
  FrameFlex.SetPadding(10);
  LblTitle := TLabel.Create(Self);
  LblTitle.Parent := FrameFlex;
  LblTitle.Caption := 'Reusable TFrame Card';
  FrameFlex.AddFixed(LblTitle, 22);
  LblDesc := TLabel.Create(Self);
  LblDesc.Parent := FrameFlex;
  LblDesc.Caption := 'Compiled cleanly by frm2pas v1.4.0';
  FrameFlex.AddFixed(LblDesc, 20);
  BtnAction := TButton.Create(Self);
  BtnAction.Parent := FrameFlex;
  BtnAction.Caption := 'Ping Frame';
  BtnAction.OnClick := @Self.OnFrameAction;
  FrameFlex.AddFixed(BtnAction, 28);
  FrameFlex.Realign();
  Realign();
end;

procedure TCardFrameBase.OnFrameAction(Sender: TObject);
begin
end;

end.
