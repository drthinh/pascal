{ Generated automatically by frm2pas 1.2.0 - DO NOT EDIT MANUALLY }
unit about_form_ui;

interface

uses
  gui.win32, gui.classes, gui.graphics, gui.controls, gui.menus,
  gui.stdctrls, gui.buttons, gui.extctrls, gui.actnlist, gui.grids,
  gui.comctrls, gui.dialogs, gui.forms, gui.mask;

type
  TAboutFormBase = class(TForm)
  public
    LblAbout: TLabel;
    BtnClose: TButton;
    constructor Create(AOwner: TComponent); override;
    procedure BtnCloseClick(Sender: TObject); virtual;
  end;

implementation

constructor TAboutFormBase.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  Self.Caption := 'Gioi thieu (Form thu 2)';
  Self.Width := 360;
  Self.Height := 200;
  LblAbout := TLabel.Create(Self);
  LblAbout.Parent := Self;
  LblAbout.Left := 20;
  LblAbout.Top := 24;
  LblAbout.Width := 310;
  LblAbout.Height := 24;
  LblAbout.Caption := 'Day la Form thu 2 tu about_form.frm';
  BtnClose := TButton.Create(Self);
  BtnClose.Parent := Self;
  BtnClose.Left := 20;
  BtnClose.Top := 80;
  BtnClose.Width := 120;
  BtnClose.Height := 30;
  BtnClose.Caption := 'Dong';
  BtnClose.OnClick := @Self.BtnCloseClick;
  Realign();
end;

procedure TAboutFormBase.BtnCloseClick(Sender: TObject);
begin
end;

end.
