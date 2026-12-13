{ Generated automatically by frm2pas 1.4.1 - DO NOT EDIT MANUALLY }
unit desktop_form_ui;

interface

uses
  gui.win32, gui.classes, gui.graphics, gui.controls, gui.menus,
  gui.stdctrls, gui.buttons, gui.extctrls, gui.actnlist, gui.grids,
  gui.comctrls, gui.dialogs, gui.forms, gui.mask;

type
  TDesktopFormBase = class(TForm)
  public
    LblHeader: TLabel;
    HdrCols: THeaderControl;
    TabsMain: TTabControl;
    LblPhone: TLabel;
    EdtPhone: TMaskEdit;
    BtnIni: TButton;
    BtnFind: TButton;
    constructor Create(AOwner: TComponent); override;
    procedure TabsMainChange(Sender: TObject); virtual;
    procedure BtnIniClick(Sender: TObject); virtual;
    procedure BtnFindClick(Sender: TObject); virtual;
  end;

implementation

constructor TDesktopFormBase.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  Self.Caption := 'Desktop Components & Directives Demo';
  Self.Width := 540;
  Self.Height := 380;
  LblHeader := TLabel.Create(Self);
  LblHeader.Parent := Self;
  LblHeader.Left := 16;
  LblHeader.Top := 12;
  LblHeader.Width := 500;
  LblHeader.Height := 22;
  LblHeader.Caption := 'Source directives {$R app_res.rc} + {$R desktop_form.frm}';
  HdrCols := THeaderControl.Create(Self);
  HdrCols.Parent := Self;
  HdrCols.Left := 16;
  HdrCols.Top := 40;
  HdrCols.Width := 500;
  HdrCols.Height := 26;
  TabsMain := TTabControl.Create(Self);
  TabsMain.Parent := Self;
  TabsMain.Left := 16;
  TabsMain.Top := 74;
  TabsMain.Width := 500;
  TabsMain.Height := 140;
  TabsMain.OnChange := @Self.TabsMainChange;
  LblPhone := TLabel.Create(Self);
  LblPhone.Parent := Self;
  LblPhone.Left := 16;
  LblPhone.Top := 226;
  LblPhone.Width := 110;
  LblPhone.Height := 20;
  LblPhone.Caption := 'Phone (MaskEdit):';
  EdtPhone := TMaskEdit.Create(Self);
  EdtPhone.Parent := Self;
  EdtPhone.Left := 132;
  EdtPhone.Top := 224;
  EdtPhone.Width := 170;
  EdtPhone.Height := 24;
  BtnIni := TButton.Create(Self);
  BtnIni.Parent := Self;
  BtnIni.Left := 16;
  BtnIni.Top := 266;
  BtnIni.Width := 140;
  BtnIni.Height := 30;
  BtnIni.Caption := 'Test INI + Registry';
  BtnIni.OnClick := @Self.BtnIniClick;
  BtnFind := TButton.Create(Self);
  BtnFind.Parent := Self;
  BtnFind.Left := 168;
  BtnFind.Top := 266;
  BtnFind.Width := 140;
  BtnFind.Height := 30;
  BtnFind.Caption := 'Find Dialog...';
  BtnFind.OnClick := @Self.BtnFindClick;
  Realign();
end;

procedure TDesktopFormBase.TabsMainChange(Sender: TObject);
begin
end;

procedure TDesktopFormBase.BtnIniClick(Sender: TObject);
begin
end;

procedure TDesktopFormBase.BtnFindClick(Sender: TObject);
begin
end;

end.
