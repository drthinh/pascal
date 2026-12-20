unit task_net;

{ ========================================================================
  Network Connections Tab - standalone unit (isolated from task_manager.pas)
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
  task_winapi;

type
  TNetworkTab = class (TObject)
  private
    FTabSheet: TTabSheet;
    FBar: TPanel;
    FLblFilter: TLabel;
    FEdtFilter: TEdit;
    FBtnRefresh: TButton;
    FBtnExport: TButton;
    FListView: TListView;
    FCache: TNetConnectionList;
    FLoaded: Boolean;
    [Weak] FOwnerForm: TObject;
    procedure HandleRefreshClick(Sender: TObject);
    procedure HandleExportClick(Sender: TObject);
    procedure HandleFilterChange(Sender: TObject);
  public
    constructor Create(AOwner: TObject; AParentTab: TTabSheet);
    destructor Destroy; override;
    procedure Refresh(ARefetch: Boolean);
    procedure ApplyLanguage;
    procedure ExportCsv(const AFilePath: string);
    property Loaded: Boolean read FLoaded;
    property ListView: TListView read FListView;
  end;

implementation

uses
  gui,
  task_lang;

constructor TNetworkTab.Create(AOwner: TObject; AParentTab: TTabSheet);
begin
  inherited Create();
  FOwnerForm := AOwner;
  FTabSheet := AParentTab;
  FLoaded := False;
  SetLength(FCache, 0);

  { Top bar panel }
  FBar := TPanel.Create(nil);
  FBar.Parent := FTabSheet;
  FBar.Align := alTop;
  FBar.Height := 42;

  FLblFilter := TLabel.Create(nil);
  FLblFilter.Parent := FBar;
  FLblFilter.SetBounds(10, 12, 42, 20);
  FLblFilter.Caption := L('Filter:', 'Lọc:');

  FEdtFilter := TEdit.Create(nil);
  FEdtFilter.Parent := FBar;
  FEdtFilter.SetBounds(54, 8, 220, 24);
  FEdtFilter.OnChange := @Self.HandleFilterChange;

  FBtnRefresh := TButton.Create(nil);
  FBtnRefresh.Parent := FBar;
  FBtnRefresh.SetBounds(280, 8, 80, 25);
  FBtnRefresh.Caption := L('Refresh', 'Làm mới');
  FBtnRefresh.Cursor := crHandPoint;
  FBtnRefresh.OnClick := @Self.HandleRefreshClick;

  FBtnExport := TButton.Create(nil);
  FBtnExport.Parent := FBar;
  FBtnExport.SetBounds(366, 8, 84, 25);
  FBtnExport.Caption := L('Export CSV', 'Xuất CSV');
  FBtnExport.Cursor := crHandPoint;
  FBtnExport.OnClick := @Self.HandleExportClick;

  { ListView }
  FListView := TListView.Create(nil);
  FListView.Parent := FTabSheet;
  FListView.Align := alClient;
  FListView.AddColumn(0, L('Local Address', 'Địa chỉ Cục bộ'), 150);
  FListView.AddColumn(1, L('Local Port', 'Cổng Cục bộ'), 70);
  FListView.AddColumn(2, L('Remote Address', 'Địa chỉ Từ xa'), 150);
  FListView.AddColumn(3, L('Remote Port', 'Cổng Từ xa'), 70);
  FListView.AddColumn(4, L('State', 'Trạng Thái'), 90);
  FListView.AddColumn(5, L('Owning PID', 'PID Chủ sở hữu'), 80);
  FListView.AddColumn(6, L('Process', 'Tiến Trình'), 200);
end;

destructor TNetworkTab.Destroy;
begin
  SetLength(FCache, 0);
  inherited Destroy();
end;

procedure TNetworkTab.HandleRefreshClick(Sender: TObject);
begin
  Refresh(True);
end;

procedure TNetworkTab.ApplyLanguage;
begin
  if FLblFilter <> nil then FLblFilter.Caption := L('Filter:', 'Lọc:');
  if FBtnRefresh <> nil then FBtnRefresh.Caption := L('Refresh', 'Làm mới');
  if FBtnExport <> nil then FBtnExport.Caption := L('Export CSV', 'Xuất CSV');
  if FListView <> nil then
  begin
    FListView.SetColumnCaption(0, L('Local Address', 'Địa chỉ Cục bộ'));
    FListView.SetColumnCaption(1, L('Local Port', 'Cổng Cục bộ'));
    FListView.SetColumnCaption(2, L('Remote Address', 'Địa chỉ Từ xa'));
    FListView.SetColumnCaption(3, L('Remote Port', 'Cổng Từ xa'));
    FListView.SetColumnCaption(4, L('State', 'Trạng Thái'));
    FListView.SetColumnCaption(5, L('Owning PID', 'PID Chủ sở hữu'));
    FListView.SetColumnCaption(6, L('Process', 'Tiến Trình'));
  end;
end;

procedure TNetworkTab.HandleExportClick(Sender: TObject);
var
  Dlg: TSaveDialog;
begin
  Dlg := TSaveDialog.Create(nil);
  try
    Dlg.Title := L('Export Network Connections CSV', 'Xuất kết nối mạng CSV');
    Dlg.Filter := 'CSV Files (*.csv)|*.csv|All Files (*.*)|*.*';
    Dlg.DefaultExt := 'csv';
    Dlg.FileName := 'network_connections.csv';
    if Dlg.Execute() then
      ExportCsv(Dlg.FileName);
  finally
    Dlg.Free();
  end;
end;

procedure TNetworkTab.HandleFilterChange(Sender: TObject);
begin
  Refresh(False);
end;

procedure TNetworkTab.Refresh(ARefetch: Boolean);
var
  FilterTxt: string;
  I, Row, Cap, Cnt: Int32;
  Match: Boolean;
  StStr: string;
begin
  if ARefetch or (not FLoaded) then
  begin
    CollectNetworkConnections(FCache);
    FLoaded := True;
  end;

  FilterTxt := Trim(FEdtFilter.Text);
  Cap := Length(FCache);
  if FListView = nil then Exit;
  FListView.BeginUpdate();
  try
    FListView.Clear();
    Cnt := 0;
    for I := 0 to Cap - 1 do
    begin
      if FilterTxt = '' then
        Match := True
      else
        Match := StrContainsCaseInsensitive(FCache[I].ProcessName, FilterTxt) or
          StrContainsCaseInsensitive(IntToStrTiny(Int64(FCache[I].OwningPid)), FilterTxt) or
          StrContainsCaseInsensitive(FCache[I].LocalAddr, FilterTxt) or
          StrContainsCaseInsensitive(FCache[I].RemoteAddr, FilterTxt);
      if not Match then Continue;

      StStr := TcpStateToStr(FCache[I].State);
      Row := FListView.AddRow(FCache[I].LocalAddr);
      if Row >= 0 then
      begin
        FListView.SetSubItem(Row, 1, IntToStrTiny(Int64(FCache[I].LocalPort)));
        FListView.SetSubItem(Row, 2, FCache[I].RemoteAddr);
        FListView.SetSubItem(Row, 3, IntToStrTiny(Int64(FCache[I].RemotePort)));
        FListView.SetSubItem(Row, 4, StStr);
        FListView.SetSubItem(Row, 5, IntToStrTiny(Int64(FCache[I].OwningPid)));
        FListView.SetSubItem(Row, 6, FCache[I].ProcessName);
      end;
      Inc(Cnt);
    end;
  finally
    FListView.EndUpdate();
  end;
end;

procedure TNetworkTab.ExportCsv(const AFilePath: string);
var
  S, TargetPath: string;
  I: Int32;
  WFile: TWideBuf;
  FH: Pointer;
  Written: UInt32;
begin
  TargetPath := AFilePath;
  if TargetPath = '' then
    TargetPath := 'network_connections.csv';
  S := 'LocalAddr,LocalPort,RemoteAddr,RemotePort,State,OwningPid,ProcessName' + #13#10;
  for I := 0 to Length(FCache) - 1 do
    S := S + '"' + FCache[I].LocalAddr + '",' +
      IntToStrTiny(Int64(FCache[I].LocalPort)) + ',"' +
      FCache[I].RemoteAddr + '",' +
      IntToStrTiny(Int64(FCache[I].RemotePort)) + ',"' +
      TcpStateToStr(FCache[I].State) + '",' +
      IntToStrTiny(Int64(FCache[I].OwningPid)) + ',"' +
      FCache[I].ProcessName + '"' + #13#10;
  WFile := Utf8ToWide(TargetPath);
  FH := CreateFileW(WidePtr(WFile), GENERIC_WRITE, 0, nil,
    CREATE_ALWAYS, FILE_ATTRIBUTE_NORMAL, nil);
  if Int64(FH) = -1 then Exit;
  try
    Written := 0;
    WriteFile(FH, PChar(S), UInt32(Length(S)), @Written, nil);
  finally
    CloseHandle(FH);
  end;
end;

end.
