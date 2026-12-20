unit task_disk;

{ ========================================================================
  Storage, Folder Usage & Locked File Manager Tab
  ======================================================================== }

interface

uses
  gui.win32,
  gui.classes,
  gui.controls,
  gui.stdctrls,
  gui.extctrls,
  gui.comctrls,
  gui.dialogs,
  gui.forms,
  gui.shell,
  task_winapi;

type
  TDiskTab = class (TObject)
  private
    FTabSheet: TTabSheet;
    FBar: TPanel;
    FLblPath: TLabel;
    FEdtPath: TEdit;
    FBtnUp: TButton;
    FBtnBrowse: TButton;
    FBtnScan: TButton;
    FBtnOpen: TButton;
    FBtnLocks: TButton;
    FBtnDelete: TButton;
    FBtnRename: TButton;
    FBtnMove: TButton;

    FDrivesPanel: TPanel;
    FLblDrives: TLabel;
    FLvDrives: TListView;

    FItemsPanel: TPanel;
    FLblItems: TLabel;
    FLvItems: TListView;

    FLockPanel: TPanel;
    FLockBar: TPanel;
    FLblLocks: TLabel;
    FBtnKillLocker: TButton;
    FBtnRecheckLock: TButton;
    FLvLocks: TListView;

    FDrives: TDriveList;
    FItems: TDirItemList;
    FLocks: TFileLockList;
    FLoaded: Boolean;
    FCurDir: string;
    FLastLockTarget: string;

    procedure HandleUpClick(Sender: TObject);
    procedure HandleBrowseClick(Sender: TObject);
    procedure HandleScanClick(Sender: TObject);
    procedure HandleOpenClick(Sender: TObject);
    procedure HandleCheckLocksClick(Sender: TObject);
    procedure HandleDeleteClick(Sender: TObject);
    procedure HandleRenameClick(Sender: TObject);
    procedure HandleMoveClick(Sender: TObject);
    procedure HandleKillLockerClick(Sender: TObject);
    procedure HandleRecheckLockClick(Sender: TObject);
    procedure HandleDriveSelect(Sender: TObject);
    function GetSelectedItem(out AItem: TDirItemInfo): Boolean;
    function GetDriveCount(): Int32;
    function GetItemCount(): Int32;
    procedure CheckLocksForPath(const APath: string; AShowNotice: Boolean);
  public
    constructor Create(AParentTab: TTabSheet);
    destructor Destroy; override;
    procedure RefreshDrives;
    procedure ScanPath(const ADir: string);
    procedure ApplyLanguage;
    procedure EnsureLoaded;
    procedure Layout;
    property Loaded: Boolean read FLoaded;
    property DriveCount: Int32 read GetDriveCount;
    property ItemCount: Int32 read GetItemCount;
  end;

implementation

uses
  gui,
  task_lang;

function FmtPctX10(AV: Int32): string;
begin
  Result := IntToStrTiny(AV div 10) + '.' + IntToStrTiny(AV mod 10) + '%';
end;

function ParentDirOf(const APath: string): string;
var
  S: string;
  I: Int;
begin
  S := Trim(APath);
  while (Length(S) > 3) and ((S[Length(S) - 1] = '\') or (S[Length(S) - 1] = '/')) do
    S := Copy(S, 0, Length(S) - 1);
  for I := Length(S) - 1 downto 0 do
  begin
    if (S[I] = '\') or (S[I] = '/') then
    begin
      if I <= 2 then Exit(Copy(S, 0, 3));
      Exit(Copy(S, 0, I));
    end;
  end;
  Result := S;
end;

constructor TDiskTab.Create(AParentTab: TTabSheet);
begin
  inherited Create();
  FTabSheet := AParentTab;
  FLoaded := False;
  FCurDir := 'C:\';
  FLastLockTarget := '';
  SetLength(FDrives, 0);
  SetLength(FItems, 0);
  SetLength(FLocks, 0);

  { Top action bar }
  FBar := TPanel.Create(nil);
  FBar.Parent := FTabSheet;
  FBar.Align := alTop;
  FBar.Height := 42;

  FLblPath := TLabel.Create(nil);
  FLblPath.Parent := FBar;
  FLblPath.SetBounds(8, 12, 46, 20);
  FLblPath.Caption := L('Path:', 'Đường dẫn:');

  FEdtPath := TEdit.Create(nil);
  FEdtPath.Parent := FBar;
  FEdtPath.SetBounds(62, 9, 250, 24);
  FEdtPath.Text := FCurDir;

  FBtnUp := TButton.Create(nil);
  FBtnUp.Parent := FBar;
  FBtnUp.SetBounds(318, 8, 36, 26);
  FBtnUp.Caption := '..';
  FBtnUp.Cursor := crHandPoint;
  FBtnUp.OnClick := @Self.HandleUpClick;

  FBtnBrowse := TButton.Create(nil);
  FBtnBrowse.Parent := FBar;
  FBtnBrowse.SetBounds(360, 8, 74, 26);
  FBtnBrowse.Caption := L('Browse', 'Chọn...');
  FBtnBrowse.Cursor := crHandPoint;
  FBtnBrowse.OnClick := @Self.HandleBrowseClick;

  FBtnScan := TButton.Create(nil);
  FBtnScan.Parent := FBar;
  FBtnScan.SetBounds(440, 8, 66, 26);
  FBtnScan.Caption := L('Scan', 'Quét');
  FBtnScan.Cursor := crHandPoint;
  FBtnScan.OnClick := @Self.HandleScanClick;

  FBtnOpen := TButton.Create(nil);
  FBtnOpen.Parent := FBar;
  FBtnOpen.SetBounds(512, 8, 66, 26);
  FBtnOpen.Caption := L('Open', 'Mở');
  FBtnOpen.Cursor := crHandPoint;
  FBtnOpen.OnClick := @Self.HandleOpenClick;

  FBtnLocks := TButton.Create(nil);
  FBtnLocks.Parent := FBar;
  FBtnLocks.SetBounds(584, 8, 92, 26);
  FBtnLocks.Caption := L('Check Locks', 'Kiểm khóa');
  FBtnLocks.Cursor := crHandPoint;
  FBtnLocks.OnClick := @Self.HandleCheckLocksClick;

  FBtnDelete := TButton.Create(nil);
  FBtnDelete.Parent := FBar;
  FBtnDelete.SetBounds(682, 8, 64, 26);
  FBtnDelete.Caption := L('Delete', 'Xóa');
  FBtnDelete.Cursor := crHandPoint;
  FBtnDelete.OnClick := @Self.HandleDeleteClick;

  FBtnRename := TButton.Create(nil);
  FBtnRename.Parent := FBar;
  FBtnRename.SetBounds(752, 8, 74, 26);
  FBtnRename.Caption := L('Rename', 'Đổi tên');
  FBtnRename.Cursor := crHandPoint;
  FBtnRename.OnClick := @Self.HandleRenameClick;

  FBtnMove := TButton.Create(nil);
  FBtnMove.Parent := FBar;
  FBtnMove.SetBounds(832, 8, 74, 26);
  FBtnMove.Caption := L('Move', 'Di chuyển');
  FBtnMove.Cursor := crHandPoint;
  FBtnMove.OnClick := @Self.HandleMoveClick;

  { Drives section }
  FDrivesPanel := TPanel.Create(nil);
  FDrivesPanel.Parent := FTabSheet;
  FDrivesPanel.Align := alTop;
  FDrivesPanel.Height := 130;

  FLblDrives := TLabel.Create(nil);
  FLblDrives.Parent := FDrivesPanel;
  FLblDrives.SetBounds(8, 4, 420, 18);
  FLblDrives.Font.Bold := True;
  FLblDrives.Caption := L('Logical Drives (select a drive to scan)', 'Ổ đĩa logic (chọn ổ để quét)');

  FLvDrives := TListView.Create(nil);
  FLvDrives.Parent := FDrivesPanel;
  FLvDrives.SetBounds(8, 24, 940, 100);
  FLvDrives.OnSelectItem := @Self.HandleDriveSelect;
  FLvDrives.AddColumn(0, L('Drive', 'Ổ đĩa'), 70);
  FLvDrives.AddColumn(1, L('Label', 'Nhãn'), 150);
  FLvDrives.AddColumn(2, L('Type', 'Loại'), 90);
  FLvDrives.AddColumn(3, L('FS', 'Định dạng'), 70);
  FLvDrives.AddColumn(4, L('Total', 'Tổng'), 100);
  FLvDrives.AddColumn(5, L('Used', 'Đã dùng'), 100);
  FLvDrives.AddColumn(6, L('Free', 'Còn trống'), 100);
  FLvDrives.AddColumn(7, L('Usage %', 'Tỷ lệ %'), 80);

  { Bottom lock inspector panel }
  FLockPanel := TPanel.Create(nil);
  FLockPanel.Parent := FTabSheet;
  FLockPanel.Align := alBottom;
  FLockPanel.Height := 130;

  FLockBar := TPanel.Create(nil);
  FLockBar.Parent := FLockPanel;
  FLockBar.Align := alTop;
  FLockBar.Height := 30;

  FLblLocks := TLabel.Create(nil);
  FLblLocks.Parent := FLockBar;
  FLblLocks.SetBounds(8, 6, 480, 18);
  FLblLocks.Font.Bold := True;
  FLblLocks.Caption := L('Locked File Inspector', 'Trình kiểm tra tệp bị khóa');

  FBtnRecheckLock := TButton.Create(nil);
  FBtnRecheckLock.Parent := FLockBar;
  FBtnRecheckLock.SetBounds(640, 3, 104, 24);
  FBtnRecheckLock.Caption := L('Recheck', 'Kiểm tra lại');
  FBtnRecheckLock.Cursor := crHandPoint;
  FBtnRecheckLock.OnClick := @Self.HandleRecheckLockClick;

  FBtnKillLocker := TButton.Create(nil);
  FBtnKillLocker.Parent := FLockBar;
  FBtnKillLocker.SetBounds(752, 3, 150, 24);
  FBtnKillLocker.Caption := L('End Locking Process', 'Kết thúc tiến trình khóa');
  FBtnKillLocker.Cursor := crHandPoint;
  FBtnKillLocker.OnClick := @Self.HandleKillLockerClick;

  FLvLocks := TListView.Create(nil);
  FLvLocks.Parent := FLockPanel;
  FLvLocks.Align := alClient;
  FLvLocks.AddColumn(0, L('PID', 'Mã PID'), 80);
  FLvLocks.AddColumn(1, L('Locking Process', 'Tiến trình đang khóa'), 240);
  FLvLocks.AddColumn(2, L('Locked File Path', 'Đường dẫn tệp bị khóa'), 520);

  { Middle folder breakdown section }
  FItemsPanel := TPanel.Create(nil);
  FItemsPanel.Parent := FTabSheet;
  FItemsPanel.Align := alClient;

  FLblItems := TLabel.Create(nil);
  FLblItems.Parent := FItemsPanel;
  FLblItems.SetBounds(8, 4, 620, 18);
  FLblItems.Font.Bold := True;
  FLblItems.Caption := L('Folder & File Size Breakdown', 'Phân bổ dung lượng Thư mục & Tệp');

  FLvItems := TListView.Create(nil);
  FLvItems.Parent := FItemsPanel;
  FLvItems.SetBounds(8, 24, 940, 220);
  FLvItems.AddColumn(0, L('Name', 'Tên mục'), 260);
  FLvItems.AddColumn(1, L('Type', 'Loại'), 80);
  FLvItems.AddColumn(2, L('Size', 'Kích thước'), 110);
  FLvItems.AddColumn(3, L('Share %', 'Tỷ lệ %'), 80);
  FLvItems.AddColumn(4, L('Full Path', 'Đường dẫn đầy đủ'), 380);
end;

destructor TDiskTab.Destroy;
begin
  if FBtnUp <> nil then FBtnUp.OnClick := nil;
  if FBtnBrowse <> nil then FBtnBrowse.OnClick := nil;
  if FBtnScan <> nil then FBtnScan.OnClick := nil;
  if FBtnOpen <> nil then FBtnOpen.OnClick := nil;
  if FBtnLocks <> nil then FBtnLocks.OnClick := nil;
  if FBtnDelete <> nil then FBtnDelete.OnClick := nil;
  if FBtnRename <> nil then FBtnRename.OnClick := nil;
  if FBtnMove <> nil then FBtnMove.OnClick := nil;
  if FBtnKillLocker <> nil then FBtnKillLocker.OnClick := nil;
  if FBtnRecheckLock <> nil then FBtnRecheckLock.OnClick := nil;
  if FLvDrives <> nil then FLvDrives.OnSelectItem := nil;
  SetLength(FDrives, 0);
  SetLength(FItems, 0);
  SetLength(FLocks, 0);
  inherited Destroy();
end;

procedure TDiskTab.Layout;
var
  CW, IH: Int32;
begin
  if FTabSheet = nil then Exit;
  CW := FTabSheet.ClientWidth;
  if CW < 400 then CW := 980;
  if FLvDrives <> nil then
    FLvDrives.SetBounds(8, 24, CW - 16, 100);
  if (FItemsPanel <> nil) and (FLvItems <> nil) then
  begin
    IH := FItemsPanel.ClientHeight - 30;
    if IH < 80 then IH := 160;
    FLvItems.SetBounds(8, 24, CW - 16, IH);
  end;
  if (FBtnKillLocker <> nil) and (FBtnRecheckLock <> nil) then
  begin
    FBtnKillLocker.SetBounds(CW - 162, 3, 152, 24);
    FBtnRecheckLock.SetBounds(CW - 274, 3, 106, 24);
  end;
end;

procedure TDiskTab.EnsureLoaded;
begin
  Layout();
  if FLoaded then Exit;
  RefreshDrives();
  if Length(FDrives) > 0 then
    ScanPath(FDrives[0].RootPath);
  FLoaded := True;
end;

procedure TDiskTab.ApplyLanguage;
begin
  if FLblPath <> nil then FLblPath.Caption := L('Path:', 'Đường dẫn:');
  if FBtnBrowse <> nil then FBtnBrowse.Caption := L('Browse', 'Chọn...');
  if FBtnScan <> nil then FBtnScan.Caption := L('Scan', 'Quét');
  if FBtnOpen <> nil then FBtnOpen.Caption := L('Open', 'Mở');
  if FBtnLocks <> nil then FBtnLocks.Caption := L('Check Locks', 'Kiểm khóa');
  if FBtnDelete <> nil then FBtnDelete.Caption := L('Delete', 'Xóa');
  if FBtnRename <> nil then FBtnRename.Caption := L('Rename', 'Đổi tên');
  if FBtnMove <> nil then FBtnMove.Caption := L('Move', 'Di chuyển');
  if FLblDrives <> nil then
    FLblDrives.Caption := L('Logical Drives (select a drive to scan)', 'Ổ đĩa logic (chọn ổ để quét)');
  if FLblItems <> nil then
    FLblItems.Caption := L('Folder & File Size Breakdown', 'Phân bổ dung lượng Thư mục & Tệp');
  if FLblLocks <> nil then
    FLblLocks.Caption := L('Locked File Inspector', 'Trình kiểm tra tệp bị khóa');
  if FBtnRecheckLock <> nil then FBtnRecheckLock.Caption := L('Recheck', 'Kiểm tra lại');
  if FBtnKillLocker <> nil then
    FBtnKillLocker.Caption := L('End Locking Process', 'Kết thúc tiến trình khóa');
  if FLvDrives <> nil then
  begin
    FLvDrives.SetColumnCaption(0, L('Drive', 'Ổ đĩa'));
    FLvDrives.SetColumnCaption(1, L('Label', 'Nhãn'));
    FLvDrives.SetColumnCaption(2, L('Type', 'Loại'));
    FLvDrives.SetColumnCaption(3, L('FS', 'Định dạng'));
    FLvDrives.SetColumnCaption(4, L('Total', 'Tổng'));
    FLvDrives.SetColumnCaption(5, L('Used', 'Đã dùng'));
    FLvDrives.SetColumnCaption(6, L('Free', 'Còn trống'));
    FLvDrives.SetColumnCaption(7, L('Usage %', 'Tỷ lệ %'));
  end;
  if FLvItems <> nil then
  begin
    FLvItems.SetColumnCaption(0, L('Name', 'Tên mục'));
    FLvItems.SetColumnCaption(1, L('Type', 'Loại'));
    FLvItems.SetColumnCaption(2, L('Size', 'Kích thước'));
    FLvItems.SetColumnCaption(3, L('Share %', 'Tỷ lệ %'));
    FLvItems.SetColumnCaption(4, L('Full Path', 'Đường dẫn đầy đủ'));
  end;
  if FLvLocks <> nil then
  begin
    FLvLocks.SetColumnCaption(0, L('PID', 'Mã PID'));
    FLvLocks.SetColumnCaption(1, L('Locking Process', 'Tiến trình đang khóa'));
    FLvLocks.SetColumnCaption(2, L('Locked File Path', 'Đường dẫn tệp bị khóa'));
  end;
  if FLoaded then
    RefreshDrives();
end;

procedure TDiskTab.RefreshDrives;
var
  I, Row: Int32;
begin
  CollectLogicalDrives(FDrives);
  if FLvDrives = nil then Exit;
  FLvDrives.BeginUpdate();
  try
    FLvDrives.Clear();
    for I := 0 to Length(FDrives) - 1 do
    begin
      Row := FLvDrives.AddRow(FDrives[I].RootPath);
      FLvDrives.SetSubItem(Row, 1, FDrives[I].VolumeLabel);
      FLvDrives.SetSubItem(Row, 2, DriveTypeLabel(FDrives[I].DriveType));
      FLvDrives.SetSubItem(Row, 3, FDrives[I].FileSystem);
      FLvDrives.SetSubItem(Row, 4, FmtBytesHuman(FDrives[I].TotalBytes));
      FLvDrives.SetSubItem(Row, 5, FmtBytesHuman(FDrives[I].UsedBytes));
      FLvDrives.SetSubItem(Row, 6, FmtBytesHuman(FDrives[I].FreeBytes));
      FLvDrives.SetSubItem(Row, 7, FmtPctX10(FDrives[I].UsedPercentX10));
    end;
  finally
    FLvDrives.EndUpdate();
  end;
end;

procedure TDiskTab.ScanPath(const ADir: string);
var
  TotalB: UInt64;
  I, Row: Int32;
  KindStr: string;
begin
  if Trim(ADir) = '' then Exit;
  FCurDir := Trim(ADir);
  if FEdtPath <> nil then FEdtPath.Text := FCurDir;
  ScanDirectoryUsage(FCurDir, FItems, TotalB);
  if FLblItems <> nil then
    FLblItems.Caption := L('Folder & File Size Breakdown — ', 'Phân bổ dung lượng — ') +
      FCurDir + ' (' + IntToStrTiny(Int64(Length(FItems))) + ' ' + L('items, ', 'mục, ') +
      FmtBytesHuman(TotalB) + ')';
  if FLvItems = nil then Exit;
  FLvItems.BeginUpdate();
  try
    FLvItems.Clear();
    for I := 0 to Length(FItems) - 1 do
    begin
      Row := FLvItems.AddRow(FItems[I].Name);
      if FItems[I].IsDir then KindStr := L('Folder', 'Thư mục')
      else KindStr := L('File', 'Tệp');
      FLvItems.SetSubItem(Row, 1, KindStr);
      FLvItems.SetSubItem(Row, 2, FmtBytesHuman(FItems[I].SizeBytes));
      FLvItems.SetSubItem(Row, 3, FmtPctX10(FItems[I].SharePercentX10));
      FLvItems.SetSubItem(Row, 4, FItems[I].FullPath);
    end;
  finally
    FLvItems.EndUpdate();
  end;
end;

function TDiskTab.GetDriveCount(): Int32;
begin
  Result := Int32(Length(FDrives));
end;

function TDiskTab.GetItemCount(): Int32;
begin
  Result := Int32(Length(FItems));
end;

function TDiskTab.GetSelectedItem(out AItem: TDirItemInfo): Boolean;
var
  Idx: Int32;
begin
  Result := False;
  Idx := FLvItems.SelectedIndex;
  if (Idx < 0) or (Idx >= Length(FItems)) then Exit;
  AItem := FItems[Idx];
  Result := True;
end;

procedure TDiskTab.CheckLocksForPath(const APath: string; AShowNotice: Boolean);
var
  Cnt, I, Row: Int32;
begin
  FLastLockTarget := APath;
  Cnt := FindFileLocks(APath, FLocks);
  FLvLocks.BeginUpdate();
  try
    FLvLocks.Clear();
    for I := 0 to Length(FLocks) - 1 do
    begin
      Row := FLvLocks.AddRow(IntToStrTiny(Int64(FLocks[I].Pid)));
      FLvLocks.SetSubItem(Row, 1, FLocks[I].ProcessName);
      FLvLocks.SetSubItem(Row, 2, FLocks[I].FilePath);
    end;
  finally
    FLvLocks.EndUpdate();
  end;
  FLblLocks.Caption := L('Locked File Inspector — ', 'Kiểm tra khóa tệp — ') +
    IntToStrTiny(Cnt) + ' ' + L('locking process(es)', 'tiến trình đang khóa');
  if AShowNotice then
  begin
    if Cnt = 0 then
      ShowMessage(L('No active process lock found for: ', 'Không phát hiện tiến trình nào đang khóa: ') + APath)
    else
      ShowMessage(IntToStrTiny(Cnt) + L(' process(es) are locking: ', ' tiến trình đang khóa: ') + APath);
  end;
end;

procedure TDiskTab.HandleDriveSelect(Sender: TObject);
var
  Idx: Int32;
begin
  Idx := FLvDrives.SelectedIndex;
  if (Idx >= 0) and (Idx < Length(FDrives)) then
    ScanPath(FDrives[Idx].RootPath);
end;

procedure TDiskTab.HandleUpClick(Sender: TObject);
begin
  ScanPath(ParentDirOf(FCurDir));
end;

procedure TDiskTab.HandleBrowseClick(Sender: TObject);
var
  Dlg: TOpenDialog;
  Picked: string;
begin
  Dlg := TOpenDialog.Create(nil);
  try
    Dlg.Title := L('Select any file inside the target folder', 'Chọn một tệp bất kỳ trong thư mục cần quét');
    Dlg.Filter := L('All Files (*.*)|*.*', 'Tất cả tệp (*.*)|*.*');
    if Dlg.Execute() then
    begin
      Picked := Dlg.FileName;
      if Picked <> '' then
      begin
        ScanPath(ParentDirOf(Picked));
        CheckLocksForPath(Picked, False);
      end;
    end;
  finally
    Dlg.Free();
  end;
end;

procedure TDiskTab.HandleScanClick(Sender: TObject);
var
  Item: TDirItemInfo;
begin
  if GetSelectedItem(Item) and Item.IsDir then
    ScanPath(Item.FullPath)
  else
    ScanPath(FEdtPath.Text);
end;

procedure TDiskTab.HandleOpenClick(Sender: TObject);
var
  Item: TDirItemInfo;
  Target: string;
  WOp, WExe, WArg: TWideBuf;
begin
  if GetSelectedItem(Item) then
    Target := Item.FullPath
  else
    Target := FCurDir;
  WOp := Utf8ToWide('open');
  WExe := Utf8ToWide('explorer.exe');
  if GetSelectedItem(Item) then
    WArg := Utf8ToWide('/select,"' + Target + '"')
  else
    WArg := Utf8ToWide('"' + Target + '"');
  ShellExecuteW(nil, WidePtr(WOp), WidePtr(WExe), WidePtr(WArg), nil, SW_SHOWNORMAL);
end;

procedure TDiskTab.HandleCheckLocksClick(Sender: TObject);
var
  Item: TDirItemInfo;
  Target: string;
begin
  if GetSelectedItem(Item) then
    Target := Item.FullPath
  else
  begin
    ShowMessage(L('Select a file or folder in the list first.', 'Hãy chọn một tệp hoặc thư mục trong danh sách trước.'));
    Exit;
  end;
  CheckLocksForPath(Target, True);
end;

procedure TDiskTab.HandleDeleteClick(Sender: TObject);
var
  Item: TDirItemInfo;
  Err: UInt32;
begin
  if not GetSelectedItem(Item) then
  begin
    ShowMessage(L('Select a file or folder first.', 'Hãy chọn một tệp hoặc thư mục trước.'));
    Exit;
  end;
  if MessageDlg(L('Delete "', 'Xóa "') + Item.Name + '"?', mtConfirmation, [mbYes, mbNo]) <> mrYes then
    Exit;
  Err := DeletePathSafe(Item.FullPath, Item.IsDir);
  if Err = 0 then
    ScanPath(FCurDir)
  else
  begin
    CheckLocksForPath(Item.FullPath, False);
    ShowMessage(L('Cannot delete "', 'Không thể xóa "') + Item.Name + '": ' + WinErrMsg(Err));
  end;
end;

procedure TDiskTab.HandleRenameClick(Sender: TObject);
var
  Item: TDirItemInfo;
  NewName, NewPath: string;
  Err: UInt32;
begin
  if not GetSelectedItem(Item) then
  begin
    ShowMessage(L('Select a file or folder first.', 'Hãy chọn một tệp hoặc thư mục trước.'));
    Exit;
  end;
  NewName := Item.Name;
  if not InputQuery(L('Rename', 'Đổi tên'), L('New name:', 'Tên mới:'), NewName) then Exit;
  NewName := Trim(NewName);
  if (NewName = '') or (NewName = Item.Name) then Exit;
  NewPath := ParentDirOf(Item.FullPath);
  if (Length(NewPath) > 0) and (NewPath[Length(NewPath) - 1] <> '\') then
    NewPath := NewPath + '\';
  NewPath := NewPath + NewName;
  Err := RenameOrMovePathSafe(Item.FullPath, NewPath);
  if Err = 0 then
    ScanPath(FCurDir)
  else
  begin
    CheckLocksForPath(Item.FullPath, False);
    ShowMessage(L('Cannot rename "', 'Không thể đổi tên "') + Item.Name + '": ' + WinErrMsg(Err));
  end;
end;

procedure TDiskTab.HandleMoveClick(Sender: TObject);
var
  Item: TDirItemInfo;
  DestPath: string;
  Err: UInt32;
begin
  if not GetSelectedItem(Item) then
  begin
    ShowMessage(L('Select a file or folder first.', 'Hãy chọn một tệp hoặc thư mục trước.'));
    Exit;
  end;
  DestPath := Item.FullPath;
  if not InputQuery(L('Move', 'Di chuyển'), L('Destination full path:', 'Đường dẫn đích đầy đủ:'), DestPath) then Exit;
  DestPath := Trim(DestPath);
  if (DestPath = '') or (DestPath = Item.FullPath) then Exit;
  Err := RenameOrMovePathSafe(Item.FullPath, DestPath);
  if Err = 0 then
    ScanPath(FCurDir)
  else
  begin
    CheckLocksForPath(Item.FullPath, False);
    ShowMessage(L('Cannot move "', 'Không thể di chuyển "') + Item.Name + '": ' + WinErrMsg(Err));
  end;
end;

procedure TDiskTab.HandleRecheckLockClick(Sender: TObject);
begin
  if FLastLockTarget <> '' then
    CheckLocksForPath(FLastLockTarget, False);
end;

procedure TDiskTab.HandleKillLockerClick(Sender: TObject);
var
  Idx: Int32;
  Pid: UInt32;
  PName: string;
begin
  Idx := FLvLocks.SelectedIndex;
  if (Idx < 0) or (Idx >= Length(FLocks)) then
  begin
    ShowMessage(L('Select a locking process first.', 'Hãy chọn một tiến trình đang khóa trước.'));
    Exit;
  end;
  Pid := FLocks[Idx].Pid;
  PName := FLocks[Idx].ProcessName;
  if Pid = GetCurrentProcessId() then
  begin
    ShowMessage(L('Refusing to terminate Task Manager itself.', 'Không được kết thúc chính Quản lý Tác vụ.'));
    Exit;
  end;
  if MessageDlg(L('Terminate locking process "', 'Kết thúc tiến trình khóa "') + PName +
    '" (PID ' + IntToStrTiny(Int64(Pid)) + ')?', mtConfirmation, [mbYes, mbNo]) = mrYes then
  begin
    if TerminatePid(Pid) then
      CheckLocksForPath(FLastLockTarget, False)
    else
      ShowMessage(L('Unable to terminate PID ', 'Không thể kết thúc PID ') + IntToStrTiny(Int64(Pid)) +
        L(' (access denied or exited).', ' (bị từ chối quyền hoặc đã thoát).'));
  end;
end;

end.
