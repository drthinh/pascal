{ Generated automatically by frm2pas 1.2.0 - DO NOT EDIT MANUALLY }
unit main_form_ui;

interface

uses
  gui.win32, gui.classes, gui.graphics, gui.controls, gui.menus,
  gui.stdctrls, gui.buttons, gui.extctrls, gui.actnlist, gui.grids,
  gui.comctrls, gui.dialogs, gui.forms, gui.mask;

type
  TMainFormBase = class(TForm)
  public
    LblHeader: TLabel;
    LblResInfo: TLabel;
    BtnAbout: TButton;
    constructor Create(AOwner: TComponent); override;
    procedure BtnAboutClick(Sender: TObject); virtual;
  end;

implementation

constructor TMainFormBase.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  Self.Caption := 'Multi-Form & Multi-RC Demo';
  Self.Width := 500;
  Self.Height := 280;
  LblHeader := TLabel.Create(Self);
  LblHeader.Parent := Self;
  LblHeader.Left := 20;
  LblHeader.Top := 18;
  LblHeader.Width := 440;
  LblHeader.Height := 22;
  LblHeader.Caption := 'Ung dung 2 Form (.frm) + 2 Resource (.rc)';
  LblResInfo := TLabel.Create(Self);
  LblResInfo.Parent := Self;
  LblResInfo.Left := 20;
  LblResInfo.Top := 52;
  LblResInfo.Width := 440;
  LblResInfo.Height := 44;
  LblResInfo.Caption := 'Dang cho kiem tra tai nguyen...';
  BtnAbout := TButton.Create(Self);
  BtnAbout.Parent := Self;
  BtnAbout.Left := 20;
  BtnAbout.Top := 112;
  BtnAbout.Width := 180;
  BtnAbout.Height := 32;
  BtnAbout.Caption := 'Mo Form About';
  BtnAbout.OnClick := @Self.BtnAboutClick;
  Realign();
end;

procedure TMainFormBase.BtnAboutClick(Sender: TObject);
begin
end;

end.
