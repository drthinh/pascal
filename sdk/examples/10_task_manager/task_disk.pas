unit task_disk;

{ ========================================================================
  Windows Task Manager-style Disk Performance & Graphical Storage Tab
  - Icon-only toolbar buttons with bilingual EN/VI tooltips
  - Left chart: Live 60s Read/Write speed curve + IOPS + Active % + Uptime
  - Right chart: Graphical stacked storage bar + top-6 folder/file legend
  - Middle: Compact logical drives ListView (Total/Used/Free/Usage %)
  - Bottom: Folder & file breakdown ListView + Delete/Rename/Move
  (File-lock process hunting lives in the Processes tab.)
  ======================================================================== }

interface

uses
  gui.win32,
  gui.classes,
  gui.graphics,
  gui.controls,
  gui.stdctrls,
  gui.extctrls,
  gui.comctrls,
  gui.dialogs,
  gui.forms,
  gui.shell,
  task_ui,
  task_winapi;

type
  TDiskTab = class (TObject)
  private
    FTabSheet: TTabSheet;
    FBar: TPanel;
    FLblPath: TLabel;
    FEdtPath: TEdit;
    FBtnUp: TIconButton;
    FBtnBrowse: TIconButton;
    FBtnScan: TIconButton;
    FBtnOpen: TIconButton;
    FBtnDelete: TIconButton;
    FBtnRename: TIconButton;
    FBtnMove: TIconButton;
    FBtnRefresh: TIconButton;

    FDashPanel: TPanel;
    FPbDiskPerf: TPaintBox;
    FPbDiskBar: TPaintBox;

    FDrivesPanel: TPanel;
    FLblDrives: TLabel;
    FLvDrives: TListView;

    FItemsPanel: TPanel;
    FLblItems: TLabel;
    FLvItems: TListView;

    FDrives: TDriveList;
    FItems: TDirItemList;
    FScanTotalBytes: UInt64;
    FLoaded: Boolean;
    FCurDir: string;

    FReadHist: array[0..59] of Int32;
    FWriteHist: array[0..59] of Int32;
    FHistCount: Int32;
    FLastReadKBps: UInt64;
    FLastWriteKBps: UInt64;
    FLastReadOps: UInt64;
    FLastWriteOps: UInt64;
    FLastUptimeSec: UInt64;
    FLastActivePct: Int32;

    procedure HandleUpClick(Sender: TObject);
    procedure HandleBrowseClick(Sender: TObject);
    procedure HandleScanClick(Sender: TObject);
    procedure HandleOpenClick(Sender: TObject);
    procedure HandleDeleteClick(Sender: TObject);
    procedure HandleRenameClick(Sender: TObject);
    procedure HandleMoveClick(Sender: TObject);
    procedure HandleRefreshClick(Sender: TObject);
    procedure HandleDriveSelect(Sender: TObject);
    procedure HandlePaintDiskPerf(Sender: TObject);
    procedure HandlePaintDiskBar(Sender: TObject);
    function GetSelectedItem(out AItem: TDirItemInfo): Boolean;
    function GetDriveCount(): Int32;
    function GetItemCount(): Int32;
  public
    constructor Create(AParentTab: TTabSheet);
    destructor Destroy; override;
    procedure RefreshDrives;
    procedure ScanPath(const ADir: string);
    procedure PushDiskSample(AReadKBps, AWriteKBps, AReadOps, AWriteOps, AUptimeSec: UInt64);
    procedure ApplyLanguage;
    procedure EnsureLoaded;
    procedure Layout;
    property Loaded: Boolean read FLoaded;
    property DriveCount: Int32 read GetDriveCount;
    property ItemCount: Int32 read GetItemCount;
    property PerfChart: TPaintBox read FPbDiskPerf;
    property StorageChart: TPaintBox read FPbDiskBar;
  end;

implementation

uses
  gui,
  task_lang;

const
  DT_RIGHT = $0002;
  DT_END_ELLIPSIS = $8000;

function FmtPctX10(AV: Int32): string;
begin
  Result := IntToStrTiny(AV div 10) + '.' + IntToStrTiny(AV mod 10) + '%';
end;

function FmtRateKBpsLocal(AKBps: UInt64): string;
var
  M10: UInt64;
begin
  if AKBps >= 1024 then
  begin
    M10 := (AKBps * 10) div 1024;
    Result := IntToStrTiny(Int64(M10 div 10)) + '.' + IntToStrTiny(Int64(M10 mod 10)) + ' MB/s';
  end
  else
    Result := IntToStrTiny(Int64(AKBps)) + ' KB/s';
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

function SliceColor(AIdx: Int32): TColor;
begin
  case AIdx of
    0: Result := RGB(56, 189, 248); { Sky }
    1: Result := RGB(52, 211, 153); { Emerald }
    2: Result := RGB(251, 146, 60); { Orange }
    3: Result := RGB(192, 132, 252); { Purple }
    4: Result := RGB(250, 204, 21); { Amber }
    5: Result := RGB(244, 114, 182); { Pink }
  else
    Result := RGB(100, 116, 139); { Slate / Other }
  end;
end;

constructor TDiskTab.Create(AParentTab: TTabSheet);
var
  I: Int32;
begin
  inherited Create();
  FTabSheet := AParentTab;
  FLoaded := False;
  FCurDir := 'C:\';
  FScanTotalBytes := 0;
  FHistCount := 0;
  FLastReadKBps := 0;
  FLastWriteKBps := 0;
  FLastReadOps := 0;
  FLastWriteOps := 0;
  FLastUptimeSec := 0;
  FLastActivePct := 0;
  for I := 0 to 59 do
  begin
    FReadHist[I] := 0;
    FWriteHist[I] := 0;
  end;
  SetLength(FDrives, 0);
  SetLength(FItems, 0);

  { Icon-only top action bar }
  FBar := TPanel.Create(nil);
  FBar.Parent := FTabSheet;
  FBar.Align := alTop;
  FBar.Height := 48;

  FLblPath := TLabel.Create(nil);
  FLblPath.Parent := FBar;
  FLblPath.SetBounds(10, 15, 62, 20);
  FLblPath.Caption := L('Path:', 'Đường dẫn:');

  FEdtPath := TEdit.Create(nil);
  FEdtPath.Parent := FBar;
  FEdtPath.SetBounds(74, 12, 320, 24);
  FEdtPath.Text := FCurDir;

  FBtnUp := MakeIconBtn(nil, FBar, 404, 7, 117, L('Up one folder', 'Lên thư mục cha'), @Self.HandleUpClick);
  FBtnBrowse := MakeIconBtn(nil, FBar, 448, 7, 118, L('Browse folder', 'Chọn thư mục'), @Self.HandleBrowseClick);
  FBtnScan := MakeIconBtn(nil, FBar, 492, 7, 119, L('Scan & chart folder', 'Quét & vẽ biểu đồ'), @Self.HandleScanClick);
  FBtnOpen := MakeIconBtn(nil, FBar, 536, 7, 109, L('Open in Explorer', 'Mở bằng Explorer'), @Self.HandleOpenClick);
  FBtnDelete := MakeIconBtn(nil, FBar, 580, 7, 120, L('Delete item', 'Xóa mục đã chọn'), @Self.HandleDeleteClick);
  FBtnRename := MakeIconBtn(nil, FBar, 624, 7, 121, L('Rename item', 'Đổi tên mục'), @Self.HandleRenameClick);
  FBtnMove := MakeIconBtn(nil, FBar, 668, 7, 122, L('Move item', 'Di chuyển mục'), @Self.HandleMoveClick);
  FBtnRefresh := MakeIconBtn(nil, FBar, 712, 7, 111, L('Refresh drives', 'Làm mới ổ đĩa'), @Self.HandleRefreshClick);

  { Top graphical dashboard: Disk Read/Write Speed Chart + Stacked Storage Bar }
  FDashPanel := TPanel.Create(nil);
  FDashPanel.Parent := FTabSheet;
  FDashPanel.Align := alTop;
  FDashPanel.Height := 168;

  FPbDiskPerf := TPaintBox.Create(nil);
  FPbDiskPerf.Parent := FDashPanel;
  FPbDiskPerf.OnPaint := @Self.HandlePaintDiskPerf;

  FPbDiskBar := TPaintBox.Create(nil);
  FPbDiskBar.Parent := FDashPanel;
  FPbDiskBar.OnPaint := @Self.HandlePaintDiskBar;

  { Compact logical drives table }
  FDrivesPanel := TPanel.Create(nil);
  FDrivesPanel.Parent := FTabSheet;
  FDrivesPanel.Align := alTop;
  FDrivesPanel.Height := 112;

  FLblDrives := TLabel.Create(nil);
  FLblDrives.Parent := FDrivesPanel;
  FLblDrives.SetBounds(10, 3, 460, 18);
  FLblDrives.Font.Bold := True;
  FLblDrives.Caption := L('Logical Drives (select a drive to analyze)', 'Ổ đĩa logic (chọn ổ để phân tích)');

  FLvDrives := TListView.Create(nil);
  FLvDrives.Parent := FDrivesPanel;
  FLvDrives.SetBounds(10, 22, 940, 84);
  FLvDrives.OnSelectItem := @Self.HandleDriveSelect;
  FLvDrives.AddColumn(0, L('Drive', 'Ổ đĩa'), 70);
  FLvDrives.AddColumn(1, L('Label', 'Nhãn'), 150);
  FLvDrives.AddColumn(2, L('Type', 'Loại'), 90);
  FLvDrives.AddColumn(3, L('FS', 'Định dạng'), 70);
  FLvDrives.AddColumn(4, L('Total', 'Tổng'), 100);
  FLvDrives.AddColumn(5, L('Used', 'Đã dùng'), 100);
  FLvDrives.AddColumn(6, L('Free', 'Còn trống'), 100);
  FLvDrives.AddColumn(7, L('Usage %', 'Tỷ lệ %'), 80);

  { Bottom folder & file breakdown }
  FItemsPanel := TPanel.Create(nil);
  FItemsPanel.Parent := FTabSheet;
  FItemsPanel.Align := alClient;

  FLblItems := TLabel.Create(nil);
  FLblItems.Parent := FItemsPanel;
  FLblItems.SetBounds(10, 3, 680, 18);
  FLblItems.Font.Bold := True;
  FLblItems.Caption := L('Folder & File Size Breakdown', 'Phân bổ dung lượng Thư mục & Tệp');

  FLvItems := TListView.Create(nil);
  FLvItems.Parent := FItemsPanel;
  FLvItems.SetBounds(10, 22, 940, 180);
  FLvItems.AddColumn(0, L('Name', 'Tên mục'), 260);
  FLvItems.AddColumn(1, L('Type', 'Loại'), 80);
  FLvItems.AddColumn(2, L('Size', 'Kích thước'), 110);
  FLvItems.AddColumn(3, L('Share %', 'Tỷ lệ %'), 80);
  FLvItems.AddColumn(4, L('Full Path', 'Đường dẫn đầy đủ'), 420);
end;

destructor TDiskTab.Destroy;
begin
  if FPbDiskPerf <> nil then FPbDiskPerf.OnPaint := nil;
  if FPbDiskBar <> nil then FPbDiskBar.OnPaint := nil;
  if FLvDrives <> nil then FLvDrives.OnSelectItem := nil;
  SetLength(FDrives, 0);
  SetLength(FItems, 0);
  inherited Destroy();
end;

function TDiskTab.GetDriveCount(): Int32;
begin
  Result := Int32(Length(FDrives));
end;

function TDiskTab.GetItemCount(): Int32;
begin
  Result := Int32(Length(FItems));
end;

procedure TDiskTab.Layout;
var
  CW, HalfW, IH: Int32;
begin
  if FTabSheet = nil then Exit;
  CW := FTabSheet.ClientWidth;
  if CW < 420 then CW := 1020;

  HalfW := (CW - 30) div 2;
  if HalfW < 180 then HalfW := 180;
  if FPbDiskPerf <> nil then
    FPbDiskPerf.SetBounds(10, 6, HalfW, 156);
  if FPbDiskBar <> nil then
    FPbDiskBar.SetBounds(20 + HalfW, 6, HalfW, 156);
  if FLvDrives <> nil then
    FLvDrives.SetBounds(10, 22, CW - 20, 84);
  if (FItemsPanel <> nil) and (FLvItems <> nil) then
  begin
    IH := FItemsPanel.ClientHeight - 28;
    if IH < 80 then IH := 140;
    FLvItems.SetBounds(10, 22, CW - 20, IH);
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

procedure TDiskTab.PushDiskSample(AReadKBps, AWriteKBps, AReadOps, AWriteOps, AUptimeSec: UInt64);
var
  I: Int32;
  TotOps, TotKB: UInt64;
  Act: Int32;
begin
  FLastReadKBps := AReadKBps;
  FLastWriteKBps := AWriteKBps;
  FLastReadOps := AReadOps;
  FLastWriteOps := AWriteOps;
  FLastUptimeSec := AUptimeSec;

  TotOps := AReadOps + AWriteOps;
  TotKB := AReadKBps + AWriteKBps;
  Act := Int32((TotOps div 2) + (TotKB div 256));
  if Act > 100 then Act := 100;
  if (TotKB > 0) and (Act = 0) then Act := 1;
  FLastActivePct := Act;

  if FHistCount < 60 then
  begin
    FReadHist[FHistCount] := Int32(AReadKBps);
    FWriteHist[FHistCount] := Int32(AWriteKBps);
    Inc(FHistCount);
  end
  else
  begin
    for I := 0 to 58 do
    begin
      FReadHist[I] := FReadHist[I + 1];
      FWriteHist[I] := FWriteHist[I + 1];
    end;
    FReadHist[59] := Int32(AReadKBps);
    FWriteHist[59] := Int32(AWriteKBps);
  end;

  if FPbDiskPerf <> nil then
    FPbDiskPerf.Invalidate();
end;

procedure TDiskTab.HandlePaintDiskPerf(Sender: TObject);
var
  C: TCanvas;
  W, H, PadL, PadT, PadR, PadB, GW, GH, I, Peak, Scale, BaseIdx, X1, Y1, X2, Y2, V, V2: Int32;
  FooterTxt: string;
begin
  C := FPbDiskPerf.Canvas;
  W := FPbDiskPerf.ClientWidth;
  H := FPbDiskPerf.ClientHeight;
  if (W < 120) or (H < 80) then Exit;

  C.Brush.Color := RGB(15, 23, 42);
  C.Pen.Color := RGB(51, 65, 85);
  C.Pen.Width := 1;
  C.Rectangle(0, 0, W, H);

  PadL := 10; PadT := 26; PadR := W - 10; PadB := H - 30;
  GW := PadR - PadL; GH := PadB - PadT;

  C.Font.Name := 'Segoe UI';
  C.Font.Size := 8;
  C.Font.Bold := True;
  C.Font.Color := RGB(52, 211, 153);
  C.TextOut(PadL, 6, L('DISK READ / WRITE (60s)', 'TỐC ĐỘ ĐỌC / GHI Ổ ĐĨA (60s)'));

  Peak := 256;
  for I := 0 to FHistCount - 1 do
  begin
    if FReadHist[I] > Peak then Peak := FReadHist[I];
    if FWriteHist[I] > Peak then Peak := FWriteHist[I];
  end;
  Scale := 256;
  while (Scale < Peak) and (Scale < 10485760) do
    Scale := Scale * 2;

  C.Font.Bold := False;
  C.Font.Color := RGB(148, 163, 184);
  C.TextRect(PadL + 160, 6, PadR, 24,
    L('Active ', 'Hoạt động ') + IntToStrTiny(FLastActivePct) + '%  ·  0..' + FmtRateKBpsLocal(UInt64(Scale)),
    DT_RIGHT or DT_SINGLELINE);

  { Gridlines }
  C.Pen.Color := RGB(30, 41, 59);
  for I := 1 to 2 do
  begin
    Y1 := PadT + (GH * I) div 3;
    C.MoveTo(PadL, Y1); C.LineTo(PadR, Y1);
  end;
  for I := 1 to 5 do
  begin
    X1 := PadL + (GW * I) div 6;
    C.MoveTo(X1, PadT); C.LineTo(X1, PadB);
  end;
  C.Pen.Color := RGB(16, 185, 129);
  C.Rectangle(PadL, PadT, PadR, PadB);

  if FHistCount >= 2 then
  begin
    BaseIdx := 60 - FHistCount;
    { Read curve (Emerald) }
    C.Pen.Width := 2;
    C.Pen.Color := RGB(52, 211, 153);
    for I := 0 to FHistCount - 2 do
    begin
      V := FReadHist[I]; if V > Scale then V := Scale;
      V2 := FReadHist[I + 1]; if V2 > Scale then V2 := Scale;
      X1 := PadL + 1 + ((BaseIdx + I) * (GW - 2)) div 59;
      Y1 := PadB - 1 - (V * (GH - 3)) div Scale;
      X2 := PadL + 1 + ((BaseIdx + I + 1) * (GW - 2)) div 59;
      Y2 := PadB - 1 - (V2 * (GH - 3)) div Scale;
      C.MoveTo(X1, Y1); C.LineTo(X2, Y2);
    end;
    { Write curve (Amber) }
    C.Pen.Color := RGB(251, 146, 60);
    for I := 0 to FHistCount - 2 do
    begin
      V := FWriteHist[I]; if V > Scale then V := Scale;
      V2 := FWriteHist[I + 1]; if V2 > Scale then V2 := Scale;
      X1 := PadL + 1 + ((BaseIdx + I) * (GW - 2)) div 59;
      Y1 := PadB - 1 - (V * (GH - 3)) div Scale;
      X2 := PadL + 1 + ((BaseIdx + I + 1) * (GW - 2)) div 59;
      Y2 := PadB - 1 - (V2 * (GH - 3)) div Scale;
      C.MoveTo(X1, Y1); C.LineTo(X2, Y2);
    end;
  end;

  FooterTxt := L('R: ', 'Đọc: ') + FmtRateKBpsLocal(FLastReadKBps) +
    L('  |  W: ', '  |  Ghi: ') + FmtRateKBpsLocal(FLastWriteKBps) +
    '  |  IOPS: ' + IntToStrTiny(Int64(FLastReadOps)) + '/' + IntToStrTiny(Int64(FLastWriteOps)) +
    L('  |  Up: ', '  |  Chạy: ') + FormatUptime(FLastUptimeSec);
  C.Font.Size := 8;
  C.Font.Bold := True;
  C.Font.Color := RGB(241, 245, 249);
  C.TextRect(PadL, PadB + 4, PadR, H - 4, FooterTxt,
    DT_LEFT or DT_VCENTER or DT_SINGLELINE or DT_END_ELLIPSIS);
end;

procedure TDiskTab.HandlePaintDiskBar(Sender: TObject);
var
  C: TCanvas;
  W, H, BarL, BarT, BarR, BarB, BarW, CurX, SegW, TopN, I, ColX, RowY: Int32;
  ShownBytes, OtherBytes, Sz: UInt64;
  Col: TColor;
  LblTxt: string;
begin
  C := FPbDiskBar.Canvas;
  W := FPbDiskBar.ClientWidth;
  H := FPbDiskBar.ClientHeight;
  if (W < 120) or (H < 80) then Exit;

  C.Brush.Color := RGB(15, 23, 42);
  C.Pen.Color := RGB(51, 65, 85);
  C.Pen.Width := 1;
  C.Rectangle(0, 0, W, H);

  C.Font.Name := 'Segoe UI';
  C.Font.Size := 8;
  C.Font.Bold := True;
  C.Font.Color := RGB(56, 189, 248);
  C.TextRect(10, 6, W - 10, 24,
    L('STORAGE COMPOSITION — ', 'BIỂU ĐỒ DUNG LƯỢNG — ') + FCurDir,
    DT_LEFT or DT_VCENTER or DT_SINGLELINE or DT_END_ELLIPSIS);

  BarL := 12; BarT := 30; BarR := W - 12; BarB := 56;
  BarW := BarR - BarL;
  C.Brush.Color := RGB(30, 41, 59);
  C.FillRect(BarL, BarT, BarR, BarB);

  if (FScanTotalBytes = 0) or (Length(FItems) = 0) then
  begin
    C.Font.Bold := False;
    C.Font.Color := RGB(148, 163, 184);
    C.TextRect(BarL, BarT, BarR, BarB,
      L('No folder scanned yet', 'Chưa có dữ liệu quét thư mục'),
      DT_CENTER or DT_VCENTER or DT_SINGLELINE);
    Exit;
  end;

  TopN := Length(FItems);
  if TopN > 6 then TopN := 6;
  ShownBytes := 0;
  CurX := BarL;

  for I := 0 to TopN - 1 do
  begin
    Sz := FItems[I].SizeBytes;
    ShownBytes := ShownBytes + Sz;
    SegW := Int32((Sz * UInt64(BarW)) div FScanTotalBytes);
    if (Sz > 0) and (SegW < 2) then SegW := 2;
    if CurX + SegW > BarR then SegW := BarR - CurX;
    if SegW > 0 then
    begin
      C.Brush.Color := SliceColor(I);
      C.FillRect(CurX, BarT, CurX + SegW, BarB);
      CurX := CurX + SegW;
    end;
  end;

  if FScanTotalBytes > ShownBytes then
    OtherBytes := FScanTotalBytes - ShownBytes
  else
    OtherBytes := 0;
  if (OtherBytes > 0) and (CurX < BarR) then
  begin
    C.Brush.Color := SliceColor(6);
    C.FillRect(CurX, BarT, BarR, BarB);
  end;

  { 2-column legend below stacked bar }
  for I := 0 to TopN - 1 do
  begin
    if I < 4 then begin ColX := 12; RowY := 66 + I * 21; end
    else begin ColX := W div 2 + 4; RowY := 66 + (I - 4) * 21; end;
    Col := SliceColor(I);
    C.Brush.Color := Col;
    C.FillRect(ColX, RowY + 4, ColX + 10, RowY + 14);
    C.Font.Bold := False;
    C.Font.Size := 8;
    C.Font.Color := RGB(241, 245, 249);
    LblTxt := FItems[I].Name + '  (' + FmtBytesHuman(FItems[I].SizeBytes) + ' · ' +
      FmtPctX10(FItems[I].SharePercentX10) + ')';
    C.TextRect(ColX + 15, RowY, ColX + (W div 2) - 18, RowY + 18, LblTxt,
      DT_LEFT or DT_VCENTER or DT_SINGLELINE or DT_END_ELLIPSIS);
  end;

  if OtherBytes > 0 then
  begin
    ColX := W div 2 + 4;
    RowY := 66 + 2 * 21;
    C.Brush.Color := SliceColor(6);
    C.FillRect(ColX, RowY + 4, ColX + 10, RowY + 14);
    C.Font.Bold := False;
    C.Font.Size := 8;
    C.Font.Color := RGB(148, 163, 184);
    LblTxt := L('Other', 'Khác') + '  (' + FmtBytesHuman(OtherBytes) + ' · ' +
      FmtPctX10(Int32((OtherBytes * 1000) div FScanTotalBytes)) + ')';
    C.TextRect(ColX + 15, RowY, W - 12, RowY + 18, LblTxt,
      DT_LEFT or DT_VCENTER or DT_SINGLELINE or DT_END_ELLIPSIS);
  end;
end;

procedure TDiskTab.ApplyLanguage;
begin
  if FLblPath <> nil then FLblPath.Caption := L('Path:', 'Đường dẫn:');
  if FBtnUp <> nil then FBtnUp.Hint := L('Up one folder', 'Lên thư mục cha');
  if FBtnBrowse <> nil then FBtnBrowse.Hint := L('Browse folder', 'Chọn thư mục');
  if FBtnScan <> nil then FBtnScan.Hint := L('Scan & chart folder', 'Quét & vẽ biểu đồ');
  if FBtnOpen <> nil then FBtnOpen.Hint := L('Open in Explorer', 'Mở bằng Explorer');
  if FBtnDelete <> nil then FBtnDelete.Hint := L('Delete item', 'Xóa mục đã chọn');
  if FBtnRename <> nil then FBtnRename.Hint := L('Rename item', 'Đổi tên mục');
  if FBtnMove <> nil then FBtnMove.Hint := L('Move item', 'Di chuyển mục');
  if FBtnRefresh <> nil then FBtnRefresh.Hint := L('Refresh drives', 'Làm mới ổ đĩa');
  if FLblDrives <> nil then
    FLblDrives.Caption := L('Logical Drives (select a drive to analyze)', 'Ổ đĩa logic (chọn ổ để phân tích)');
  if FLblItems <> nil then
    FLblItems.Caption := L('Folder & File Size Breakdown', 'Phân bổ dung lượng Thư mục & Tệp');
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
  if FPbDiskPerf <> nil then FPbDiskPerf.Invalidate();
  if FPbDiskBar <> nil then FPbDiskBar.Invalidate();
  if FLoaded then RefreshDrives();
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
  I, Row: Int32;
  KindStr: string;
begin
  if Trim(ADir) = '' then Exit;
  FCurDir := Trim(ADir);
  if FEdtPath <> nil then FEdtPath.Text := FCurDir;
  ScanDirectoryUsage(FCurDir, FItems, FScanTotalBytes);
  if FLblItems <> nil then
    FLblItems.Caption := L('Folder & File Size Breakdown — ', 'Phân bổ dung lượng — ') +
      FCurDir + ' (' + IntToStrTiny(Int64(Length(FItems))) + ' ' + L('items, ', 'mục, ') +
      FmtBytesHuman(FScanTotalBytes) + ')';
  if FPbDiskBar <> nil then
    FPbDiskBar.Invalidate();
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
begin
  Dlg := TOpenDialog.Create(nil);
  try
    Dlg.Title := L('Select any file inside the target folder', 'Chọn một tệp bất kỳ trong thư mục cần quét');
    Dlg.Filter := L('All Files (*.*)|*.*', 'Tất cả tệp (*.*)|*.*');
    if Dlg.Execute() and (Dlg.FileName <> '') then
      ScanPath(ParentDirOf(Dlg.FileName));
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
  if GetSelectedItem(Item) then Target := Item.FullPath
  else Target := FCurDir;
  WOp := Utf8ToWide('open');
  WExe := Utf8ToWide('explorer.exe');
  if GetSelectedItem(Item) then WArg := Utf8ToWide('/select,"' + Target + '"')
  else WArg := Utf8ToWide('"' + Target + '"');
  ShellExecuteW(nil, WidePtr(WOp), WidePtr(WExe), WidePtr(WArg), nil, SW_SHOWNORMAL);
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
  if Err = 0 then ScanPath(FCurDir)
  else ShowMessage(L('Cannot delete "', 'Không thể xóa "') + Item.Name + '": ' + WinErrMsg(Err) +
    L(' (Use the Processes tab lock-finder to release locked files.)',
    ' (Dùng nút tìm khóa tệp ở tab Tiến Trình để xử lý tiến trình giữ tệp.)'));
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
  if Err = 0 then ScanPath(FCurDir)
  else ShowMessage(L('Cannot rename "', 'Không thể đổi tên "') + Item.Name + '": ' + WinErrMsg(Err));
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
  if Err = 0 then ScanPath(FCurDir)
  else ShowMessage(L('Cannot move "', 'Không thể di chuyển "') + Item.Name + '": ' + WinErrMsg(Err));
end;

procedure TDiskTab.HandleRefreshClick(Sender: TObject);
begin
  RefreshDrives();
  ScanPath(FCurDir);
end;

end.
