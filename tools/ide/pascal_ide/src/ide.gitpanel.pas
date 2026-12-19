{
  TGitPanel - left-dock Git source-control panel for pascal_ide.
  Shows git status --porcelain in a list view with stage / unstage /
  commit / push / pull / branch actions. Runs all git ops non-blocking
  through TGitClient (Application.ProcessMessages on each yield tick).
}
unit ide.gitpanel;

interface

uses
  SysUtils,
  gui.win32,
  gui.classes,
  gui.graphics,
  gui.controls,
  gui.stdctrls,
  gui.extctrls,
  gui.buttons,
  gui.comctrls,
  gui.dialogs,
  gui.forms,
  flat.controls,
  ide.proc,
  ide.i18n,
  ide.settings,
  ide.git;

type
  TGitPanel = class (TPanel)
  private
    FGit: TGitClient;
    FWorkDir: string;
    FLang: TIdeLang;

    FToolBar, FBranchRow, FMsgRow: TPanel;
    FList: TListView;
    FBtnRefresh, FBtnStage, FBtnUnstage, FBtnCommit: TFlatButton;
    FBtnPush, FBtnPull, FBtnBranchNew, FBtnBranchSwitch: TFlatButton;
    FEdtCommitMsg: TEdit;
    FCmbBranch: TComboBox;
    FLblBranch: TLabel;
    FLblMsg: TLabel;
    FLblStatus: TLabel;
    FItems: TGitStatusList;

    procedure RebuildList();
    procedure OnRefresh(Sender: TObject);
    procedure OnStage(Sender: TObject);
    procedure OnUnstage(Sender: TObject);
    procedure OnCommit(Sender: TObject);
    procedure OnPush(Sender: TObject);
    procedure OnPull(Sender: TObject);
    procedure OnBranchNew(Sender: TObject);
    procedure OnBranchSwitch(Sender: TObject);
    procedure OnBranchChange(Sender: TObject);
    procedure SetStatusText(const AMsg: string);
  public
    constructor Create(AOwner: TComponent; const AGitExe: string;
      const AWorkDir: string; ALang: TIdeLang); reintroduce;
    destructor Destroy(); override;

    procedure SetWorkDir(const AWorkDir: string);
    procedure Refresh();
    property Git: TGitClient read FGit;
  end;

implementation

constructor TGitPanel.Create(AOwner: TComponent; const AGitExe: string;
  const AWorkDir: string; ALang: TIdeLang);
begin
  inherited Create(AOwner);
  FLang := ALang;
  FWorkDir := AWorkDir;
  FGit := TGitClient.Create(AGitExe);
  Color := RGB(255, 255, 255);
  Align := alClient;

  { Top action bar (wrap in panels so buttons flow with width) }
  FToolBar := TPanel.Create(Self);
  FToolBar.Parent := Self;
  FToolBar.Align := alTop;
  FToolBar.Height := 28;
  FToolBar.Color := RGB(243, 246, 251);

  FBtnRefresh := TFlatButton.Create(FToolBar);
  FBtnRefresh.Parent := FToolBar;
  FBtnRefresh.Align := alLeft;
  FBtnRefresh.Width := 34;
  FBtnRefresh.Variant := fvOutline;
  FBtnRefresh.Radius := 4;
  FBtnRefresh.Icon := fiRefresh;
  FBtnRefresh.OnClick := @Self.OnRefresh;

  FBtnStage := TFlatButton.Create(FToolBar);
  FBtnStage.Parent := FToolBar;
  FBtnStage.Align := alLeft;
  FBtnStage.Width := 34;
  FBtnStage.Variant := fvOutline;
  FBtnStage.Radius := 4;
  FBtnStage.Icon := fiPlus;
  FBtnStage.OnClick := @Self.OnStage;

  FBtnUnstage := TFlatButton.Create(FToolBar);
  FBtnUnstage.Parent := FToolBar;
  FBtnUnstage.Align := alLeft;
  FBtnUnstage.Width := 34;
  FBtnUnstage.Variant := fvOutline;
  FBtnUnstage.Radius := 4;
  FBtnUnstage.Icon := fiTrash;
  FBtnUnstage.OnClick := @Self.OnUnstage;

  FBtnCommit := TFlatButton.Create(FToolBar);
  FBtnCommit.Parent := FToolBar;
  FBtnCommit.Align := alLeft;
  FBtnCommit.Width := 36;
  FBtnCommit.Variant := fvPrimary;
  FBtnCommit.Radius := 4;
  FBtnCommit.Icon := fiSave;
  FBtnCommit.OnClick := @Self.OnCommit;

  FBtnPush := TFlatButton.Create(FToolBar);
  FBtnPush.Parent := FToolBar;
  FBtnPush.Align := alLeft;
  FBtnPush.Width := 34;
  FBtnPush.Variant := fvOutline;
  FBtnPush.Radius := 4;
  FBtnPush.Icon := fiUpload;
  FBtnPush.OnClick := @Self.OnPush;

  FBtnPull := TFlatButton.Create(FToolBar);
  FBtnPull.Parent := FToolBar;
  FBtnPull.Align := alLeft;
  FBtnPull.Width := 34;
  FBtnPull.Variant := fvOutline;
  FBtnPull.Radius := 4;
  FBtnPull.Icon := fiDownload;
  FBtnPull.OnClick := @Self.OnPull;

  FBtnBranchNew := TFlatButton.Create(FToolBar);
  FBtnBranchNew.Parent := FToolBar;
  FBtnBranchNew.Align := alLeft;
  FBtnBranchNew.Width := 34;
  FBtnBranchNew.Variant := fvOutline;
  FBtnBranchNew.Radius := 4;
  FBtnBranchNew.Icon := fiPlus;
  FBtnBranchNew.OnClick := @Self.OnBranchNew;

  FBtnBranchSwitch := TFlatButton.Create(FToolBar);
  FBtnBranchSwitch.Parent := FToolBar;
  FBtnBranchSwitch.Align := alLeft;
  FBtnBranchSwitch.Width := 34;
  FBtnBranchSwitch.Variant := fvOutline;
  FBtnBranchSwitch.Radius := 4;
  FBtnBranchSwitch.Icon := fiEdit;
  FBtnBranchSwitch.OnClick := @Self.OnBranchSwitch;

  { Branch row }
  FBranchRow := TPanel.Create(Self);
  FBranchRow.Parent := Self;
  FBranchRow.Align := alTop;
  FBranchRow.Height := 26;
  FBranchRow.Color := RGB(255, 255, 255);

  FLblBranch := TLabel.Create(FBranchRow);
  FLblBranch.Parent := FBranchRow;
  FLblBranch.Align := alLeft;
  FLblBranch.Width := 44;
  FLblBranch.Caption := Tr(FLang, 'lbl_git_branch');

  FCmbBranch := TComboBox.Create(FBranchRow);
  FCmbBranch.Parent := FBranchRow;
  FCmbBranch.Style := csDropDownList;
  FCmbBranch.Align := alClient;
  FCmbBranch.OnChange := @Self.OnBranchChange;

  { Commit message row }
  FMsgRow := TPanel.Create(Self);
  FMsgRow.Parent := Self;
  FMsgRow.Align := alTop;
  FMsgRow.Height := 26;
  FMsgRow.Color := RGB(255, 255, 255);

  FLblMsg := TLabel.Create(FMsgRow);
  FLblMsg.Parent := FMsgRow;
  FLblMsg.Align := alLeft;
  FLblMsg.Width := 150;
  FLblMsg.Caption := Tr(FLang, 'lbl_git_commit_msg');

  FEdtCommitMsg := TEdit.Create(FMsgRow);
  FEdtCommitMsg.Parent := FMsgRow;
  FEdtCommitMsg.Align := alClient;

  { Status list }
  FList := TListView.Create(Self);
  FList.Parent := Self;
  FList.Align := alClient;
  FList.RowSelect := True;
  FList.GridLines := True;
  FList.AddColumn(0, Tr(FLang, 'col_git_status'), 56);
  FList.AddColumn(1, Tr(FLang, 'col_git_file'), 260);
  FList.AddColumn(2, Tr(FLang, 'col_git_staged'), 70);

  FLblStatus := TLabel.Create(Self);
  FLblStatus.Parent := Self;
  FLblStatus.Align := alBottom;
  FLblStatus.Height := 16;
  FLblStatus.Font.Size := 8;
  FLblStatus.Font.Color := RGB(71, 85, 105);
  FLblStatus.Caption := '';

  Refresh();
end;

destructor TGitPanel.Destroy();
begin
  if FGit <> nil then
  begin
    FGit.Free();
    FGit := nil;
  end;
  inherited Destroy();
end;

procedure TGitPanel.SetWorkDir(const AWorkDir: string);
begin
  FWorkDir := AWorkDir;
  Refresh();
end;

procedure TGitPanel.Refresh();
var
  Log: string;
begin
  if FList = nil then Exit;
  Log := '';
  if not FGit.IsAvailable() then
  begin
    SetStatusText(Tr(FLang, 'git_not_installed'));
    FList.Clear();
    Exit;
  end;
  if not FGit.Status(FWorkDir, nil, FItems, Log) then
  begin
    SetStatusText(Log);
    Exit;
  end;
  RebuildList();
  SetStatusText('');
end;

procedure TGitPanel.RebuildList();
var
  I: Int32;
  Row: Int32;
  Disp: string;
begin
  if FList = nil then Exit;
  FList.BeginUpdate();
  try
    FList.Clear();
    for I := 0 to Length(FItems) - 1 do
    begin
      Disp := FItems[I].Staged + FItems[I].Unstaged;
      Row := FList.AddRow(Disp);
      FList.SetSubItem(Row, 1, FItems[I].Path);
      FList.SetSubItem(Row, 2, FItems[I].Unstaged);
    end;
  finally
    FList.EndUpdate();
  end;
end;

procedure TGitPanel.SetStatusText(const AMsg: string);
begin
  if FLblStatus <> nil then FLblStatus.Caption := AMsg;
end;

procedure TGitPanel.OnRefresh(Sender: TObject);
begin
  Refresh();
end;

procedure TGitPanel.OnStage(Sender: TObject);
var
  Row: Int32;
  Log: string;
begin
  if FList = nil then Exit;
  Row := FList.SelectedIndex;
  if Row < 0 then Exit;
  if Row >= Length(FItems) then Exit;
  if not FGit.Stage(FItems[Row].Path, FWorkDir, nil, Log) then
  begin
    SetStatusText(Log);
    Exit;
  end;
  Refresh();
end;

procedure TGitPanel.OnUnstage(Sender: TObject);
var
  Row: Int32;
  Log: string;
begin
  if FList = nil then Exit;
  Row := FList.SelectedIndex;
  if Row < 0 then Exit;
  if Row >= Length(FItems) then Exit;
  if not FGit.Unstage(FItems[Row].Path, FWorkDir, nil, Log) then
  begin
    SetStatusText(Log);
    Exit;
  end;
  Refresh();
end;

procedure TGitPanel.OnCommit(Sender: TObject);
var
  Msg: string;
  Log: string;
begin
  if FEdtCommitMsg = nil then Exit;
  Msg := Trim(FEdtCommitMsg.Text);
  if Msg = '' then Exit;
  if not FGit.Commit(FWorkDir, Msg, nil, Log) then
  begin
    SetStatusText(Log);
    Exit;
  end;
  FEdtCommitMsg.Text := '';
  Refresh();
end;

procedure TGitPanel.OnPush(Sender: TObject);
var
  Log: string;
begin
  if not FGit.Push(FWorkDir, nil, Log) then
  begin
    SetStatusText(Log);
    Exit;
  end;
  Refresh();
end;

procedure TGitPanel.OnPull(Sender: TObject);
var
  Log: string;
begin
  if not FGit.Pull(FWorkDir, nil, Log) then
  begin
    SetStatusText(Log);
    Exit;
  end;
  Refresh();
end;

procedure TGitPanel.OnBranchNew(Sender: TObject);
var
  Br, Log, Prompt: string;
begin
  if not FGit.IsAvailable() then
  begin
    SetStatusText(Tr(FLang, 'git_not_installed'));
    Exit;
  end;
  if FLang = langVi then Prompt := 'Tên nhánh mới:' else Prompt := 'New branch name:';
  if not InputQuery(Tr(FLang, 'btn_git_branch_new'), Prompt, Br) then Exit;
  if Trim(Br) = '' then Exit;
  Br := Trim(Br);
  if not FGit.CheckoutNew(Br, FWorkDir, nil, Log) then
  begin
    SetStatusText(Log);
    Exit;
  end;
  Refresh();
end;

procedure TGitPanel.OnBranchSwitch(Sender: TObject);
var
  Log: string;
  Br: string;
begin
  if FCmbBranch = nil then Exit;
  Br := Trim(FCmbBranch.Text);
  if Br = '' then Exit;
  if not FGit.Checkout(Br, FWorkDir, nil, Log) then
  begin
    SetStatusText(Log);
    Exit;
  end;
  Refresh();
end;

procedure TGitPanel.OnBranchChange(Sender: TObject);
begin
  { no-op; switch happens via button }
end;

end.
