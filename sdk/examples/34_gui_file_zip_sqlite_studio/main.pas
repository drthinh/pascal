{$APPTYPE GUI}
{
  Example 34: GUI File Scanner, Zip Bundler, Regex & LibDB Studio
  Combines:
  - libgui + libcoreui (TUiDockLayout, ui.theme) + libflatui (TFlatCard, TFlatButton, TFlatBadge)
  - libdb (TMemDataset + BuildIndex + LocateIndexed, TDataSource, TDBGrid, TDBNavigator)
  - IO.Files (ListDirectory, DeleteTree), Compression.Checksums (Crc32),
    Compression.Zip (TZipWriter, TZipReader), Text.Regex (TRegex),
    Text.Template (TTextTemplate), Config.Ini (TIniFile), Win32.Paths (CreateTempDir)
}
program GuiFileZipSqliteStudio;

uses
  SysUtils,
  Classes,
  Generics.Collections,
  IO.Files,
  Compression.Checksums,
  Compression.Zip,
  Text.Regex,
  Text.Template,
  Config.Ini,
  Win32.Paths,
  gui.win32,
  gui.classes,
  gui.graphics,
  gui.controls,
  gui.stdctrls,
  gui.extctrls,
  gui.grids,
  gui.forms,
  ui.theme,
  ui.layout,
  flat.controls,
  db.core,
  db.mem,
  db.controls,
  db;

type
  TFileStudioForm = class (TForm)
  public
    RootDock: TUiDockLayout;
    TopCard: TFlatCard;
    TopBarFlex: TUiFlexLayout;
    BtnRescan: TFlatButton;
    BtnPackZip: TFlatButton;
    BadgeInfo: TFlatBadge;
    Nav: TDBNavigator;
    Grid: TDBGrid;
    ReportCard: TFlatCard;
    MemReport: TMemo;

    DS: TMemDataset;
    Src: TDataSource;
    WorkDir: string;
    LastZipPath: string;

    procedure InitUi;
    procedure SeedSampleFiles(const ADir: string);
    procedure ScanDirectoryToDataset(const ADir: string);
    procedure BuildAndVerifyZip(const ADir: string);
    procedure OnRescanClick(Sender: TObject);
    procedure OnPackZipClick(Sender: TObject);
    procedure OnThemeChanged(Sender: TObject);
    procedure ClearEvents;
    function RunSelfTest(): Boolean;
  end;

procedure AssertTrue(ACond: Boolean; const AMsg: string);
begin
  if not ACond then
    raise Exception.Create('ASSERT FAILED: ' + AMsg);
end;

function LoadSmallTextFile(const APath: string): string;
var
  SL: TStringList;
begin
  SL := TStringList.Create();
  try
    SL.LoadFromFile(APath);
    Result := SL.Text;
  finally
    SL.Free();
  end;
end;

procedure WriteSmallTextFile(const APath, AText: string);
var
  SL: TStringList;
begin
  SL := TStringList.Create();
  try
    SL.Text := AText;
    SL.SaveToFile(APath);
  finally
    SL.Free();
  end;
end;

procedure TFileStudioForm.SeedSampleFiles(const ADir: string);
var
  Ini: TIniFile;
begin
  ForceDirectories(ADir);
  WriteSmallTextFile(JoinPath(ADir, 'hello.pas'),
    'unit hello;'#10'interface'#10'// TODO-101: Add fast cache'#10'implementation'#10'end.'#10);
  WriteSmallTextFile(JoinPath(ADir, 'worker.pas'),
    'unit worker;'#10'interface'#10'// TODO-202: Thread pool hook'#10'// TODO-203: Cleanup'#10'implementation'#10'end.'#10);
  Ini := TIniFile.Create(JoinPath(ADir, 'bundle.ini'));
  try
    Ini.WriteString('package', 'name', 'Win64 Sample Bundle');
    Ini.WriteInt('package', 'count', 2);
    Ini.SaveToFile();
  finally
    Ini.Free();
  end;
end;

procedure TFileStudioForm.ScanDirectoryToDataset(const ADir: string);
var
  Entries: TList<TDirEntry>;
  Rx: TRegex;
  Matches: TList<TMatch>;
  I: Int32;
  FullP, Txt, Tags: string;
  Crc: UInt32;
begin
  DS.Close();
  DS.ClearFields();
  DS.AddField('name', ftString, 80, True, 'File Name').DisplayWidth := 160;
  DS.AddField('size', ftInteger, 0, False, 'Bytes').DisplayWidth := 75;
  DS.AddField('crc32', ftString, 16, False, 'CRC32').DisplayWidth := 100;
  DS.AddField('todos', ftInteger, 0, False, 'TODOs').DisplayWidth := 65;
  DS.AddField('tags', ftString, 120, False, 'Matched Tags').DisplayWidth := 240;
  DS.Open();

  Rx := TRegex.Create('TODO-\d+');
  Entries := ListDirectory(ADir);
  DS.DisableControls();
  try
    for I := 0 to Entries.Count - 1 do
    begin
      if Entries[I].Kind <> fkFile then Continue;
      FullP := JoinPath(ADir, Entries[I].Name);
      Txt := LoadSmallTextFile(FullP);
      Crc := Crc32(Txt);
      Matches := Rx.Matches(Txt);
      try
        Tags := '';
        if Matches.Count > 0 then
          Tags := Matches[0].Value + ' (#' + IntToStr(Matches.Count) + ')';
        DS.Append();
        DS.FieldByName('name').AsString := Entries[I].Name;
        DS.FieldByName('size').AsInteger := Int32(Entries[I].Size);
        DS.FieldByName('crc32').AsString := IntToHex(Crc, 8);
        DS.FieldByName('todos').AsInteger := Matches.Count;
        DS.FieldByName('tags').AsString := Tags;
        DS.Post();
      finally
        Matches.Free();
      end;
    end;
    DS.BuildIndex('name');
    DS.First();
  finally
    DS.EnableControls();
    Entries.Free();
    Rx.Free();
  end;
  BadgeInfo.Caption := IntToStr(DS.RecordCount()) + ' files indexed';
end;

procedure TFileStudioForm.BuildAndVerifyZip(const ADir: string);
var
  ZW: TZipWriter;
  ZR: TZipReader;
  Tpl: TTextTemplate;
  HtmlText, ReadBack: string;
  CrcExp: UInt32;
begin
  LastZipPath := JoinPath(ADir, 'studio_bundle.zip');
  Tpl := TTextTemplate.Create('<html><body><h2>{{title}}</h2><p>Files={{count}}</p></body></html>', True);
  try
    Tpl.SetVar('title', 'File & Zip Studio Report');
    Tpl.SetVar('count', IntToStr(DS.RecordCount()));
    HtmlText := Tpl.Render();
  finally
    Tpl.Free();
  end;
  MemReport.Text := HtmlText;

  CrcExp := Crc32(HtmlText);
  ZW := TZipWriter.Create(LastZipPath);
  try
    ZW.AddFile('src/hello.pas', JoinPath(ADir, 'hello.pas'));
    ZW.AddFile('src/worker.pas', JoinPath(ADir, 'worker.pas'));
    ZW.AddFile('bundle.ini', JoinPath(ADir, 'bundle.ini'));
    ZW.AddEntry('report.html', HtmlText);
    ZW.Close();
  finally
    ZW.Free();
  end;

  ZR := TZipReader.Create(LastZipPath);
  try
    AssertTrue(ZR.Count = 4, 'Expected 4 ZIP entries');
    AssertTrue(ZR.Find('src/hello.pas') <> nil, 'Find src/hello.pas');
    ReadBack := ZR.ReadBytes('report.html');
    AssertTrue(Crc32(ReadBack) = CrcExp, 'ZIP CRC32 verified');
  finally
    ZR.Free();
  end;
end;

procedure TFileStudioForm.OnRescanClick(Sender: TObject);
begin
  if WorkDir <> '' then
    ScanDirectoryToDataset(WorkDir);
end;

procedure TFileStudioForm.OnPackZipClick(Sender: TObject);
begin
  if WorkDir <> '' then
    BuildAndVerifyZip(WorkDir);
end;

procedure TFileStudioForm.OnThemeChanged(Sender: TObject);
begin
  Self.Color := UiCurrentTheme().Background;
  Self.Invalidate();
end;

procedure TFileStudioForm.InitUi;
begin
  Self.Caption := 'Example 34 — File Scanner, Regex, ZIP & LibDB Studio';
  Self.Width := 940;
  Self.Height := 600;
  Self.Position := poScreenCenter;
  Self.Color := UiCurrentTheme().Background;
  UiThemeManager().Subscribe(@Self.OnThemeChanged);

  DS := TMemDataset.Create(Self);
  Src := TDataSource.Create(Self);
  Src.DataSet := DS;

  RootDock := TUiDockLayout.Create(Self);
  RootDock.Parent := Self;
  RootDock.Align := alClient;
  RootDock.SetPadding(12);
  RootDock.Gap := 8;

  TopCard := TFlatCard.Create(RootDock);
  TopCard.Parent := RootDock;
  TopCard.Title := 'Workspace Scanner + TZipWriter/Reader + TMemDataset Index';
  TopCard.Subtitle := 'IO.Files + Crc32 + Text.Regex + Text.Template + libdb TDBGrid';
  TopCard.Padding := 10;

  TopBarFlex := TUiFlexLayout.Create(TopCard);
  TopBarFlex.Parent := TopCard;
  TopBarFlex.Align := alClient;
  TopBarFlex.Direction := uoHorizontal;
  TopBarFlex.Gap := 10;
  TopBarFlex.CrossAlign := uaCenter;
  TopBarFlex.SetPadding(0);

  BtnRescan := TFlatButton.Create(TopBarFlex);
  BtnRescan.Parent := TopBarFlex;
  BtnRescan.Height := 32;
  BtnRescan.Variant := fvPrimary;
  BtnRescan.Caption := 'Scan Files';
  BtnRescan.OnClick := @Self.OnRescanClick;
  TopBarFlex.AddFixed(BtnRescan, 130);

  BtnPackZip := TFlatButton.Create(TopBarFlex);
  BtnPackZip.Parent := TopBarFlex;
  BtnPackZip.Height := 32;
  BtnPackZip.Variant := fvSuccess;
  BtnPackZip.Caption := 'Build & Verify ZIP';
  BtnPackZip.OnClick := @Self.OnPackZipClick;
  TopBarFlex.AddFixed(BtnPackZip, 156);

  BadgeInfo := TFlatBadge.Create(TopBarFlex);
  BadgeInfo.Parent := TopBarFlex;
  BadgeInfo.Height := 26;
  BadgeInfo.Variant := fvPrimary;
  BadgeInfo.Caption := 'Idle';
  TopBarFlex.AddFixed(BadgeInfo, 190);
  TopBarFlex.AddSpacer(1.0);

  Nav := TDBNavigator.Create(RootDock);
  Nav.Parent := RootDock;
  Nav.DataSource := Src;

  ReportCard := TFlatCard.Create(RootDock);
  ReportCard.Parent := RootDock;
  ReportCard.Title := 'Generated HTML Report (Text.Template)';
  ReportCard.Padding := 8;

  MemReport := TMemo.Create(ReportCard);
  MemReport.Parent := ReportCard;
  MemReport.Align := alClient;
  MemReport.ReadOnly := True;
  MemReport.Font.Name := 'Consolas';
  MemReport.Font.Size := 10;

  Grid := TDBGrid.Create(RootDock);
  Grid.Parent := RootDock;
  Grid.ReadOnly := True;
  Grid.DataSource := Src;

  RootDock.DockTop(TopCard, 106);
  RootDock.DockTop(Nav, 32);
  RootDock.DockBottom(ReportCard, 130);
  RootDock.DockCenter(Grid);
  Self.HandleNeeded();
  RootDock.Realign();
end;

procedure TFileStudioForm.ClearEvents;
begin
  UiThemeManager().Unsubscribe(@Self.OnThemeChanged);
  if BtnRescan <> nil then BtnRescan.OnClick := nil;
  if BtnPackZip <> nil then BtnPackZip.OnClick := nil;
end;

function TFileStudioForm.RunSelfTest(): Boolean;
var
  TmpDir: string;
begin
  Self.Show();
  Application.ProcessMessages();
  AssertTrue(Nav.Top >= TopCard.Top + TopCard.Height, 'Nav must sit below TopCard');
  AssertTrue(Grid.Top >= Nav.Top + Nav.Height, 'Grid must sit below Nav');
  AssertTrue(ReportCard.Top >= Grid.Top + Grid.Height, 'ReportCard must sit below Grid');
  AssertTrue(Grid.Height > 120, 'Grid height expected > 120, got ' + IntToStr(Grid.Height));
  AssertTrue(ReportCard.Top + ReportCard.Height <= RootDock.Height, 'ReportCard inside RootDock height');

  Self.Width := 1080;
  Self.Height := 700;
  Application.ProcessMessages();
  AssertTrue(Grid.Height > 220, 'Grid grew on resize');
  AssertTrue(ReportCard.Top >= Grid.Top + Grid.Height, 'No overlap after resize');

  TmpDir := CreateTempDir('ex34_');
  WorkDir := TmpDir;
  try
    SeedSampleFiles(TmpDir);
    ScanDirectoryToDataset(TmpDir);
    AssertTrue(DS.RecordCount() = 3, 'Expected 3 scanned files');
    AssertTrue(DS.LocateIndexed('name', 'worker.pas'), 'LocateIndexed worker.pas');
    AssertTrue(DS.FieldByName('todos').AsInteger = 2, 'Expected 2 TODO matches in worker.pas');
    BuildAndVerifyZip(TmpDir);
    Self.Hide();
    WriteLn('[PASS] 34_gui_file_zip_sqlite_studio OK (files=', DS.RecordCount(), ', zip_entries=4)');
    Result := True;
  finally
    DS.Close();
    if DirectoryExists(TmpDir) then
      DeleteTree(TmpDir);
  end;
end;

function HasCmdArg(const AFlag: string): Boolean;
var
  I: Int;
begin
  for I := 1 to ParamCount() do
    if SameText(ParamStr(I), AFlag) then Exit(True);
  Result := False;
end;

procedure RunApp;
var
  F: TFileStudioForm;
  TmpGui: string;
begin
  TmpGui := '';
  F := TFileStudioForm.Create(nil);
  try
    F.InitUi();
    if HasCmdArg('--test') then
    begin
      if not F.RunSelfTest() then Halt(1);
    end
    else
    begin
      TmpGui := CreateTempDir('ex34_ui_');
      F.WorkDir := TmpGui;
      F.SeedSampleFiles(TmpGui);
      F.ScanDirectoryToDataset(TmpGui);
      F.Show();
      Application.MainForm := F;
      Application.Run();
    end;
  finally
    F.ClearEvents();
    F.Free();
    F := nil;
    ReleaseUiThemeManager();
    if (TmpGui <> '') and DirectoryExists(TmpGui) then
      DeleteTree(TmpGui);
  end;
end;

begin
  Application.Initialize();
  Application.Title := 'File & Zip Studio';
  RunApp();
end.
