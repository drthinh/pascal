{ Generated automatically by frm2pas 1.4.0 - DO NOT EDIT MANUALLY }
unit gui_frm_demo_ui;

interface

uses
  gui.win32, gui.classes, gui.graphics, gui.controls, gui.menus,
  gui.stdctrls, gui.buttons, gui.extctrls, gui.actnlist, gui.grids,
  gui.comctrls, gui.dialogs, gui.forms, gui.mask;

type
  TDemoFormBase = class(TForm)
  public
    TopBanner: TPanel;
    LblTitle: TLabel;
    MainStatus: TStatusBar;
    EdNote: TLabeledEdit;
    RgMode: TRadioGroup;
    SpnCount: TSpinEdit;
    BtnRun: TBitBtn;
    LblResult: TLabel;
    constructor Create(AOwner: TComponent); override;
    procedure RgModeClick(Sender: TObject); virtual;
    procedure BtnRunClick(Sender: TObject); virtual;
  end;

implementation

constructor TDemoFormBase.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  Self.Caption := 'GUI Form Compiler (.frm) + Win32 Resource (.rc) Demo';
  Self.Width := 640;
  Self.Height := 420;
  TopBanner := TPanel.Create(Self);
  TopBanner.Parent := Self;
  TopBanner.Align := alTop;
  TopBanner.Height := 46;
  TopBanner.Color := $F2F4F8;
  LblTitle := TLabel.Create(Self);
  LblTitle.Parent := TopBanner;
  LblTitle.Left := 14;
  LblTitle.Top := 12;
  LblTitle.Width := 580;
  LblTitle.Height := 22;
  LblTitle.Font.Size := 11;
  LblTitle.Font.Bold := True;
  LblTitle.Caption := 'Giao diện sinh từ tệp .frm và tài nguyên nhúng từ .rc';
  MainStatus := TStatusBar.Create(Self);
  MainStatus.Parent := Self;
  MainStatus.SimpleText := 'Sẵn sàng — Biên dịch qua pascal.exe --frm --rc --gui -Os';
  EdNote := TLabeledEdit.Create(Self);
  EdNote.Parent := Self;
  EdNote.Left := 16;
  EdNote.Top := 62;
  EdNote.Width := 360;
  EdNote.Height := 46;
  EdNote.EditLabel.Caption := 'Nội dung kiểm tra sự kiện (.frm):';
  EdNote.Text := 'Xin chào từ gui_frm_demo.frm';
  RgMode := TRadioGroup.Create(Self);
  RgMode.Parent := Self;
  RgMode.Left := 16;
  RgMode.Top := 120;
  RgMode.Width := 360;
  RgMode.Height := 88;
  RgMode.Columns := 2;
  RgMode.Caption := 'Chế độ hiển thị (TRadioGroup)';
  RgMode.AddItem('Chế độ Chuẩn');
  RgMode.AddItem('Chế độ Mở rộng');
  RgMode.AddItem('Kiểm tra DPI');
  RgMode.AddItem('Tài nguyên .rc');
  RgMode.OnClick := @Self.RgModeClick;
  SpnCount := TSpinEdit.Create(Self);
  SpnCount.Parent := Self;
  SpnCount.Left := 16;
  SpnCount.Top := 222;
  SpnCount.Width := 120;
  SpnCount.Height := 26;
  SpnCount.MinValue := 1;
  SpnCount.MaxValue := 100;
  SpnCount.Value := 10;
  BtnRun := TBitBtn.Create(Self);
  BtnRun.Parent := Self;
  BtnRun.Left := 152;
  BtnRun.Top := 220;
  BtnRun.Width := 140;
  BtnRun.Height := 30;
  BtnRun.Caption := 'Thực thi sự kiện';
  BtnRun.Hint := 'Nhấn để kích hoạt handler nối tự động từ .frm';
  BtnRun.OnClick := @Self.BtnRunClick;
  LblResult := TLabel.Create(Self);
  LblResult.Parent := Self;
  LblResult.Left := 16;
  LblResult.Top := 266;
  LblResult.Width := 580;
  LblResult.Height := 24;
  LblResult.Caption := 'Trạng thái: Chưa bấm nút';
  Realign();
end;

procedure TDemoFormBase.RgModeClick(Sender: TObject);
begin
end;

procedure TDemoFormBase.BtnRunClick(Sender: TObject);
begin
end;

end.
