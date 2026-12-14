{ Generated automatically by frm2pas 1.4.2 - DO NOT EDIT MANUALLY }
unit detail_card_frame_ui;

interface

uses
  gui.win32, gui.classes, gui.graphics, gui.controls, gui.menus,
  gui.stdctrls, gui.buttons, gui.extctrls, gui.actnlist, gui.grids,
  gui.comctrls, gui.dialogs, gui.forms, gui.mask,
  ui.theme, ui.layout, ui.animate, ui.widgets,
  flat.controls, flat.nav, flat.ribbon, flat.inputs, flat.overlays, flat.lists;

type
  TDetailCardFrameBase = class(TFrame)
  public
    DetailStack: TUiStackLayout;
    HeaderFlex: TUiFlexLayout;
    RowAvatar: TFlatAvatar;
    RowInfo: TFlatInfoBar;
    RowChips: TFlatChipBar;
    RowProgress: TFlatProgressBar;
    constructor Create(AOwner: TComponent); override;
  end;

implementation

constructor TDetailCardFrameBase.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  Self.Width := 680;
  Self.Height := 128;
  DetailStack := TUiStackLayout.Create(Self);
  DetailStack.Parent := Self;
  DetailStack.Align := alClient;
  DetailStack.Orientation := uoVertical;
  DetailStack.Gap := 6;
  DetailStack.SetPadding(6);
  HeaderFlex := TUiFlexLayout.Create(Self);
  HeaderFlex.Parent := DetailStack;
  HeaderFlex.Height := 44;
  HeaderFlex.Direction := uoHorizontal;
  HeaderFlex.Gap := 10;
  RowAvatar := TFlatAvatar.Create(Self);
  RowAvatar.Parent := HeaderFlex;
  RowAvatar.Initials := 'DB';
  RowAvatar.ShowStatusDot := True;
  HeaderFlex.AddFixed(RowAvatar, 40);
  RowInfo := TFlatInfoBar.Create(Self);
  RowInfo.Parent := HeaderFlex;
  RowInfo.Title := 'Selected Dataset Row';
  RowInfo.MessageText := 'Click any row in TFlatDataGrid to inspect metrics and tags.';
  RowInfo.Closable := False;
  HeaderFlex.AddFlex(RowInfo, 1.0);
  HeaderFlex.Realign();
  RowChips := TFlatChipBar.Create(Self);
  RowChips.Parent := DetailStack;
  RowChips.Height := 30;
  RowChips.AddChip('FlatUI');
  RowChips.AddChip('SQLite');
  RowChips.AddChip('Direct2D');
  RowProgress := TFlatProgressBar.Create(Self);
  RowProgress.Parent := DetailStack;
  RowProgress.Height := 22;
  RowProgress.Position := 75;
  RowProgress.ShowPercent := True;
  DetailStack.Realign();
  Realign();
end;

end.
