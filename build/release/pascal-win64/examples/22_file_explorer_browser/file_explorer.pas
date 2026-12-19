{$APPTYPE GUI}
{
  Example 22: File Explorer Browser (libgui.a + libcoreui.a + IO.Files)
  Uses: TUiDockLayout, TUiSplitLayout, TUiFlexLayout, TEdit.TextHint, TComboBox,
        TTreeView, TListView (sortable columns), TStatusBar, TPopupMenu, TToolTip, IO.Files.ListDirectory.
}
program FileExplorerBrowserApp;

uses
  SysUtils,
  Generics.Collections,
  IO.Files,
  gui.win32,
  gui.classes,
  gui.graphics,
  gui.controls,
  gui.menus,
  gui.stdctrls,
  gui.extctrls,
  gui.comctrls,
  gui.forms,
  ui.theme,
  ui.layout;

type
  TExplorerForm = class (TForm)
  public
    RootDock: TUiDockLayout;
    TopBar: TUiFlexLayout;
    EdPath: TEdit;
    CboExt: TComboBox;
    BtnScan: TButton;
    SplitMain: TUiSplitLayout;
    DirTree: TTreeView;
    FileList: TListView;
    Status1: TStatusBar;
    Popup1: TPopupMenu;
    Tip1: TToolTip;
    CurrentDir: string;
    SortAsc: Boolean;

    procedure BuildUi;
    procedure ClearEvents;
    procedure ScanDirectory(const ADir: string);
    procedure HandleScanClick(Sender: TObject);
    procedure HandleFilterChange(Sender: TObject);
    procedure HandleColClick(Sender: TObject; AColIndex: Int32);
  end;

procedure TExplorerForm.BuildUi;
var
  ExeDir: string;
begin
  Width := 940;
  Height := 600;
  Position := poScreenCenter;
  Caption := 'File Explorer Browser — TTreeView + TListView + TUiSplitLayout';

  ExeDir := ExtractFilePath(Application.ExeName());
  if Length(ExeDir) > 1 then CurrentDir := ExeDir else CurrentDir := '.';
  SortAsc := True;

  Popup1 := TPopupMenu.Create(Self);
  Popup1.AddItem('Refresh Folder', @Self.HandleScanClick);

  RootDock := TUiDockLayout.Create(Self);
  RootDock.Parent := Self;
  RootDock.Align := alClient;
  RootDock.SetPadding(10);
  RootDock.Gap := 8;

  TopBar := TUiFlexLayout.Create(Self);
  TopBar.Parent := RootDock;
  TopBar.Height := 32;
  TopBar.Gap := 8;

  EdPath := TEdit.Create(Self);
  EdPath.Parent := TopBar;
  EdPath.TextHint := 'Directory path...';
  EdPath.Text := CurrentDir;
  TopBar.AddFlex(EdPath, 1.0);

  CboExt := TComboBox.Create(Self);
  CboExt.Parent := TopBar;
  CboExt.Items.Add('All (*.*)');
  CboExt.Items.Add('Executables (.exe)');
  CboExt.Items.Add('Pascal (.pas)');
  CboExt.ItemIndex := 0;
  CboExt.OnChange := @Self.HandleFilterChange;
  TopBar.AddFixed(CboExt, 160);

  BtnScan := TButton.Create(Self);
  BtnScan.Parent := TopBar;
  BtnScan.Caption := 'Refresh';
  BtnScan.OnClick := @Self.HandleScanClick;
  TopBar.AddFixed(BtnScan, 90);

  RootDock.DockTop(TopBar);

  Status1 := TStatusBar.Create(Self);
  Status1.Parent := RootDock;
  Status1.Height := 24;
  Status1.SetPanels([200, -1]);
  RootDock.DockBottom(Status1);

  SplitMain := TUiSplitLayout.Create(Self);
  SplitMain.Parent := RootDock;
  SplitMain.Orientation := uoHorizontal;
  SplitMain.Ratio := 0.28;
  SplitMain.MinPane1 := 180;

  DirTree := TTreeView.Create(Self);
  DirTree.Parent := SplitMain.Pane1;
  DirTree.Align := alClient;

  FileList := TListView.Create(Self);
  FileList.Parent := SplitMain.Pane2;
  FileList.Align := alClient;
  FileList.GridLines := True;
  FileList.RowSelect := True;
  FileList.AddColumn(0, 'Name', 280);
  FileList.AddColumn(1, 'Kind', 100);
  FileList.AddColumn(2, 'Size (Bytes)', 130);
  FileList.OnColumnClick := @Self.HandleColClick;

  Tip1 := TToolTip.Create(Self);
  Tip1.Attach(BtnScan, 'Re-scan directory entries using IO.Files.ListDirectory');

  RootDock.DockCenter(SplitMain);
  Realign();
  ScanDirectory(CurrentDir);
end;

procedure TExplorerForm.ClearEvents;
begin
  BtnScan.OnClick := nil;
  CboExt.OnChange := nil;
  FileList.OnColumnClick := nil;
end;

procedure TExplorerForm.ScanDirectory(const ADir: string);
var
  Entries: TList<TDirEntry>;
  RootNode: Pointer;
  I, Row, Filt: Int32;
  E: TDirEntry;
  KindStr, LowN: string;
begin
  DirTree.Clear();
  FileList.Clear();
  RootNode := DirTree.AddChild(nil, ADir);
  Filt := CboExt.ItemIndex;

  try
    Entries := ListDirectory(ADir);
  except
    Status1.SetPanelText(0, '0 items');
    Status1.SetPanelText(1, 'Cannot read folder');
    Exit;
  end;

  try
    FileList.BeginUpdate();
    try
      for I := 0 to Entries.Count - 1 do
      begin
        E := Entries[I];
        if E.Kind = fkDirectory then
        begin
          DirTree.AddChild(RootNode, E.Name);
          KindStr := 'Folder';
        end
        else
          KindStr := 'File';

        LowN := LowerCase(E.Name);
        if (Filt = 1) and (Pos('.exe', LowN) < 0) then Continue;
        if (Filt = 2) and (Pos('.pas', LowN) < 0) then Continue;

        Row := FileList.AddRow(E.Name);
        FileList.SetSubItem(Row, 1, KindStr);
        FileList.SetSubItem(Row, 2, IntToStr(E.Size));
      end;
    finally
      FileList.EndUpdate();
    end;
    Status1.SetPanelText(0, IntToStr(FileList.GetItemCount()) + ' items');
    Status1.SetPanelText(1, ADir);
  finally
    Entries.Free();
  end;
end;

procedure TExplorerForm.HandleScanClick(Sender: TObject);
begin
  CurrentDir := EdPath.Text;
  ScanDirectory(CurrentDir);
end;

procedure TExplorerForm.HandleFilterChange(Sender: TObject);
begin
  ScanDirectory(EdPath.Text);
end;

procedure TExplorerForm.HandleColClick(Sender: TObject; AColIndex: Int32);
begin
  SortAsc := not SortAsc;
  FileList.SortByColumn(AColIndex, SortAsc, AColIndex = 2);
end;

procedure RunApp;
var
  F: TExplorerForm;
  IsTest: Boolean;
begin
  IsTest := CmdLineHasArg('--test');
  F := TExplorerForm.Create(nil);
  try
    F.BuildUi();
    if IsTest then
    begin
      F.Show();
      Application.ProcessMessages();
      F.FileList.SortByColumn(0, False, False);
      if F.FileList.GetItemCount() <= 0 then
      begin
        WriteLn('FAIL: file_explorer found 0 files');
        Halt(1);
      end;
      F.Hide();
      F.ClearEvents();
      WriteLn('FILE_EXPLORER_OK items=', F.FileList.GetItemCount());
    end
    else
    begin
      Application.MainForm := F;
      Application.Run();
      F.ClearEvents();
    end;
  finally
    F.Free();
    ReleaseUiThemeManager();
  end;
end;

begin
  Application.Initialize();
  Application.Title := 'File Explorer Browser';
  RunApp();
end.
