{ Generated automatically by frm2pas 1.4.1 - DO NOT EDIT MANUALLY }
unit main_form_ui;

interface

uses
  gui.win32, gui.classes, gui.graphics, gui.controls, gui.menus,
  gui.stdctrls, gui.buttons, gui.extctrls, gui.actnlist, gui.grids,
  gui.comctrls, gui.dialogs, gui.forms, gui.mask;

type
  TCanvasFormBase = class(TForm)
  public
    PbCanvas: TPaintBox;
    VleConfig: TValueListEditor;
    CmbTheme: TComboBox;
    EdtLimit: TEdit;
    PrgWork: TProgressBar;
    BtnAction: TButton;
    LvItems: TListView;
    SbMain: TStatusBar;
    constructor Create(AOwner: TComponent); override;
    procedure PbCanvasPaint(Sender: TObject); virtual;
    procedure CmbThemeChange(Sender: TObject); virtual;
    procedure BtnActionClick(Sender: TObject); virtual;
  end;

implementation

constructor TCanvasFormBase.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  Self.Caption := 'Object Pascal GUI 0.6.0 - Canvas, Bitmap & Editors';
  Self.Width := 700;
  Self.Height := 490;
  PbCanvas := TPaintBox.Create(Self);
  PbCanvas.Parent := Self;
  PbCanvas.Left := 16;
  PbCanvas.Top := 16;
  PbCanvas.Width := 300;
  PbCanvas.Height := 216;
  PbCanvas.OnPaint := @Self.PbCanvasPaint;
  VleConfig := TValueListEditor.Create(Self);
  VleConfig.Parent := Self;
  VleConfig.Left := 330;
  VleConfig.Top := 16;
  VleConfig.Width := 338;
  VleConfig.Height := 216;
  CmbTheme := TComboBox.Create(Self);
  CmbTheme.Parent := Self;
  CmbTheme.Left := 16;
  CmbTheme.Top := 244;
  CmbTheme.Width := 156;
  CmbTheme.Height := 24;
  CmbTheme.OnChange := @Self.CmbThemeChange;
  EdtLimit := TEdit.Create(Self);
  EdtLimit.Parent := Self;
  EdtLimit.Left := 184;
  EdtLimit.Top := 244;
  EdtLimit.Width := 132;
  EdtLimit.Height := 24;
  PrgWork := TProgressBar.Create(Self);
  PrgWork.Parent := Self;
  PrgWork.Left := 330;
  PrgWork.Top := 246;
  PrgWork.Width := 196;
  PrgWork.Height := 20;
  BtnAction := TButton.Create(Self);
  BtnAction.Parent := Self;
  BtnAction.Left := 538;
  BtnAction.Top := 242;
  BtnAction.Width := 130;
  BtnAction.Height := 28;
  BtnAction.Caption := 'Draw + BMP Test';
  BtnAction.Default := True;
  BtnAction.OnClick := @Self.BtnActionClick;
  LvItems := TListView.Create(Self);
  LvItems.Parent := Self;
  LvItems.Left := 16;
  LvItems.Top := 280;
  LvItems.Width := 652;
  LvItems.Height := 134;
  SbMain := TStatusBar.Create(Self);
  SbMain.Parent := Self;
  SbMain.Left := 0;
  SbMain.Top := 424;
  SbMain.Width := 684;
  SbMain.Height := 22;
  Realign();
end;

procedure TCanvasFormBase.PbCanvasPaint(Sender: TObject);
begin
end;

procedure TCanvasFormBase.CmbThemeChange(Sender: TObject);
begin
end;

procedure TCanvasFormBase.BtnActionClick(Sender: TObject);
begin
end;

end.
