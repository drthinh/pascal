unit ide.frmdesigner;

{
  Phase 5: Complete .frm designer panel for pascal_ide.
  - Component palette toolbar (buttons from ide.palette catalog) -> TFrmPreviewBox.AddComponent()
  - Object Inspector (TValueListEditor) editing Name/Caption/Align/Left/Top/Width/Height via UpdateNodeProperty()
  - Preview canvas (TFrmPreviewBox) showing current open .frm
  - "Generate .pas" button: ToFrmText() -> temp .frm -> frm2pas.exe -> open .pas in new tab
  Uses callbacks to avoid a circular unit dependency with ide.mainform.
  Zero module-level mutable globals.
}

interface

uses
  SysUtils,
  gui.win32,
  gui.classes,
  gui.graphics,
  gui.controls,
  gui.stdctrls,
  gui.extctrls,
  gui.grids,
  flat.controls,
  ide.proc,
  ide.i18n,
  ide.icons,
  ide.settings,
  ide.toolbar,
  ide.frmpreview,
  ide.palette;

type
  TOpenPasProc = procedure(const APath: string) of object;
  TLogProc = procedure(const AText: string) of object;

  TFrmDesigner = class
  private
    FPanel: TPanel;
    FPreview: TFrmPreviewBox;
    FInspector: TValueListEditor;
    FCompPanel: TPanel;
    FBtnGenerate: TFlatButton;
    FBtnAdd: array of TButton;
    FOnOpenPas: TOpenPasProc;
    FOnLog: TLogProc;
    FSettings: TIdeSettings;
    FFrm2PasExe: string;
    procedure PreviewSelectNode(Sender: TObject; ANodeIndex: Int32);
    procedure PreviewNodesChanged(Sender: TObject);
    procedure InspectorValidate(Sender: TObject; ACol, ARow: Int32;
      const AKeyName, AKeyValue: string; var AAccept: Boolean);
    procedure AddComponentClick(Sender: TObject);
    procedure GeneratePasClick(Sender: TObject);
    procedure RefreshInspector();
    function SelectedIndex(): Int32;
  public
    constructor Create(AOwner: TWinControl; const ASettings: TIdeSettings;
      const AFrm2PasExe: string; const AOnOpenPas: TOpenPasProc;
      const AOnLog: TLogProc);
    destructor Destroy(); override;
    function Panel(): TPanel;
    procedure LoadFrmText(const AText: string);
    procedure GeneratePas();
  end;

implementation

{ TFrmDesigner }

constructor TFrmDesigner.Create(AOwner: TWinControl; const ASettings: TIdeSettings;
  const AFrm2PasExe: string; const AOnOpenPas: TOpenPasProc;
  const AOnLog: TLogProc);
var
  L: TIdeLang;
  Hdr: TIdeDockHeader;
  Split: TSplitter;
  Btn: TButton;
  I, K: Int32;
  CatItems: TPaletteList;
  Pal: TPaletteComponent;
  Lbl: TLabel;
begin
  inherited Create();
  FSettings := ASettings;
  FFrm2PasExe := AFrm2PasExe;
  FOnOpenPas := AOnOpenPas;
  FOnLog := AOnLog;
  L := FSettings.Lang;

  { Root designer panel: parent is set later by ide.mainform to FDesignerHost }
  FPanel := TPanel.Create(AOwner);
  FPanel.Parent := nil;
  FPanel.Align := alClient;
  FPanel.Color := RGB(255, 255, 255);

  Hdr := TIdeDockHeader.Create(AOwner);
  Hdr.Parent := FPanel;
  Hdr.Align := alTop;
  Hdr.IconResId := ICO_HDR_STRUCT;
  if L = langVi then Hdr.Caption := 'Thiết kế Form (.frm)'
  else Hdr.Caption := 'Form Designer (.frm)';

  { Component palette toolbar }
  FCompPanel := TPanel.Create(AOwner);
  FCompPanel.Parent := FPanel;
  FCompPanel.Align := alTop;
  FCompPanel.Height := 56;
  FCompPanel.Color := RGB(243, 246, 251);

  Lbl := TLabel.Create(AOwner);
  Lbl.Parent := FCompPanel;
  Lbl.SetBounds(6, 8, 120, 18);
  if L = langVi then Lbl.Caption := 'Thành phần:' else Lbl.Caption := 'Components:';

  GetPaletteCatalog(CatItems);
  I := 0;
  K := 0;
  while I < Length(CatItems) do
  begin
    Pal := CatItems[I];
    if (Pal.Category = 'Standard') or (Pal.Category = 'Additional') or
      (Pal.Category = 'Win32') then
    begin
      Btn := TButton.Create(AOwner);
      Btn.Parent := FCompPanel;
      Btn.SetBounds(10 + K * 62, 28, 56, 24);
      Btn.Caption := Pal.Prefix;
      Btn.Font.Size := 8;
      Btn.OnClick := @Self.AddComponentClick;
      SetLength(FBtnAdd, Length(FBtnAdd) + 1);
      FBtnAdd[K] := Btn;
      Inc(K);
    end;
    Inc(I);
  end;

  { Preview canvas }
  FPreview := TFrmPreviewBox.Create(AOwner);
  FPreview.Parent := FPanel;
  FPreview.Align := alClient;
  FPreview.OnSelectNode := @Self.PreviewSelectNode;
  FPreview.OnNodesChanged := @Self.PreviewNodesChanged;

  { Object Inspector }
  Split := TSplitter.Create(AOwner);
  Split.Parent := FPanel;
  Split.Align := alBottom;
  Split.Height := 5;

  FInspector := TValueListEditor.Create(AOwner);
  FInspector.Parent := FPanel;
  FInspector.Align := alBottom;
  FInspector.Height := 150;
  FInspector.KeyTitle := Tr(L, 'col_prop_name');
  FInspector.ValueTitle := Tr(L, 'col_prop_value');
  FInspector.OnValidate := @Self.InspectorValidate;

  { Generate .pas button row }
  FBtnGenerate := TFlatButton.Create(AOwner);
  FBtnGenerate.Parent := FPanel;
  FBtnGenerate.Align := alBottom;
  FBtnGenerate.Height := 28;
  FBtnGenerate.Variant := fvPrimary;
  FBtnGenerate.Radius := 4;
  if L = langVi then FBtnGenerate.Caption := Tr(L, 'btn_frm_generate_pas')
  else FBtnGenerate.Caption := Tr(L, 'btn_frm_generate_pas');
  FBtnGenerate.OnClick := @Self.GeneratePasClick;
end;

destructor TFrmDesigner.Destroy();
var
  I: Int32;
begin
  for I := 0 to Length(FBtnAdd) - 1 do
    if FBtnAdd[I] <> nil then FBtnAdd[I].Free();
  SetLength(FBtnAdd, 0);
  inherited Destroy();
end;

function TFrmDesigner.Panel(): TPanel;
begin
  Result := FPanel;
end;

function TFrmDesigner.SelectedIndex(): Int32;
begin
  if FPreview = nil then Exit(-1);
  Result := FPreview.SelectedIndex;
end;

procedure TFrmDesigner.PreviewSelectNode(Sender: TObject; ANodeIndex: Int32);
begin
  RefreshInspector();
end;

procedure TFrmDesigner.PreviewNodesChanged(Sender: TObject);
begin
  RefreshInspector();
end;

procedure TFrmDesigner.RefreshInspector();
var
  Idx: Int32;
  Node: TFrmNode;
begin
  if FInspector = nil then Exit;
  FInspector.Clear();
  Idx := SelectedIndex();
  if Idx < 0 then Exit;
  Node := FPreview.GetNode(Idx);
  FInspector.InsertRow('Name', Node.Name);
  FInspector.InsertRow('Caption', Node.Caption);
  FInspector.InsertRow('Align', Node.Align);
  FInspector.InsertRow('Left', IntToStr(Node.Left));
  FInspector.InsertRow('Top', IntToStr(Node.Top));
  FInspector.InsertRow('Width', IntToStr(Node.Width));
  FInspector.InsertRow('Height', IntToStr(Node.Height));
end;

procedure TFrmDesigner.InspectorValidate(Sender: TObject; ACol, ARow: Int32;
  const AKeyName, AKeyValue: string; var AAccept: Boolean);
var
  Idx: Int32;
  Node: TFrmNode;
  CaptionS, AlignS: string;
  L, T, W, H: Int32;
begin
  AAccept := True;
  Idx := SelectedIndex();
  if Idx < 0 then Exit;
  Node := FPreview.GetNode(Idx);
  CaptionS := FInspector.GetValue('Caption');
  AlignS := FInspector.GetValue('Align');
  L := StrToIntDef(FInspector.GetValue('Left'), Node.Left);
  T := StrToIntDef(FInspector.GetValue('Top'), Node.Top);
  W := StrToIntDef(FInspector.GetValue('Width'), Node.Width);
  H := StrToIntDef(FInspector.GetValue('Height'), Node.Height);
  FPreview.UpdateNodeProperty(Idx, '', CaptionS, AlignS, L, T, W, H);
end;

procedure TFrmDesigner.AddComponentClick(Sender: TObject);
var
  Btn: TButton;
  Prefix: string;
  Item: TPaletteComponent;
  All: TPaletteList;
  I: Int32;
  NewIdx: Int32;
begin
  if FPreview = nil then Exit;
  if not (Sender is TButton) then Exit;
  Btn := TButton(Sender);
  Prefix := Btn.Caption;
  GetPaletteCatalog(All);
  for I := 0 to Length(All) - 1 do
  begin
    if LowerAsciiStr(All[I].Prefix) = LowerAsciiStr(Prefix) then
    begin
      Item := All[I];
      NewIdx := FPreview.AddComponent(Item.ClassName, Item.Prefix);
      if Assigned(FOnLog) then FOnLog('Designer: added ' + Item.ClassName);
      Exit;
    end;
  end;
end;

procedure TFrmDesigner.GeneratePasClick(Sender: TObject);
begin
  GeneratePas();
end;

procedure TFrmDesigner.LoadFrmText(const AText: string);
begin
  if FPreview = nil then Exit;
  FPreview.LoadFromText(AText);
  RefreshInspector();
end;

procedure TFrmDesigner.GeneratePas();
var
  FrmText, FrmPath, PasPath, OutLog: string;
  TmpDir: string;
begin
  if FPreview = nil then Exit;
  FrmText := FPreview.ToFrmText();
  TmpDir := PathJoin(GetTempDirPath(), 'blaise_ide_designer');
  EnsureDirW(TmpDir);
  FrmPath := PathJoin(TmpDir, 'designer.frm');
  PasPath := PathJoin(TmpDir, 'designer.pas');
  if not WriteFileUtf8(FrmPath, FrmText) then
  begin
    if Assigned(FOnLog) then FOnLog('Designer: write .frm failed');
    Exit;
  end;
  if not CompileFrmWithTool(FFrm2PasExe, FrmPath, OutLog) then
  begin
    if Assigned(FOnLog) then FOnLog('Designer: frm2pas failed: ' + OutLog);
    Exit;
  end;
  if not FileExistsW(PasPath) then
    PasPath := FrmPath + '.pas';
  if FileExistsW(PasPath) then
  begin
    if Assigned(FOnOpenPas) then FOnOpenPas(PasPath);
    if Assigned(FOnLog) then FOnLog('Designer: generated ' + PasPath);
  end
  else
  begin
    if Assigned(FOnLog) then FOnLog('Designer: output .pas not found');
  end;
end;

end.
