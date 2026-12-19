# Hướng dẫn Sử dụng Runtime, Stdlib & GUI (Pascal Win64 SDK)

Tài liệu hướng dẫn thực hành các tính năng hiệu năng cao và API mở rộng trong `librtl.a`, `libstdlib.a` và `libgui.a`.

---

## 1. Mẹo tối ưu hiệu năng Runtime & Chuỗi

1. **Nối chuỗi lớn O(N)**:
   Biên dịch với `-O2` hoặc `-Oz` tự động hạ cấp `S := S + X` sang `_StringAppend` (tăng dung lượng 2x tại chỗ) cho **cả biến cục bộ lẫn biến toàn cục đơn giản**:
   ```pascal
   var
     LogBuf: string; // biến toàn cục cũng dùng _StringAppend khi nối thuần
   begin
     LogBuf := '';
     for I := 1 to 100000 do
       LogBuf := LogBuf + 'item;'; // không tạo rác O(N^2)
   end;
   ```
   > Mẹo: Với vòng ghép phức tạp từ nhiều nguồn, dùng `SysUtils.TStringBuilder` sẽ luôn đảm bảo O(N) bất kể ngữ cảnh tham chiếu.

2. **So sánh không phân biệt hoa/thường (`SameText`)**:
   `_StringSameText` tự tăng tốc SSE2 16 byte với chuỗi ASCII và tự chuyển sang đối chiếu chuẩn Unicode UTF-8 khi gặp tiếng Việt có dấu (`'Đà Nẵng'` == `'đà nẵng'`).

3. **Kiểm tra rò rỉ bộ nhớ & chu trình ARC**:
   - Dùng `pascal.exe --debug --source app.pas --output app_dbg.exe` khi phát triển.
   - Luôn gán `= nil` cho event handler hoặc dùng `[Weak]` cho tham chiếu ngược cha–con trước khi giải phóng đối tượng.

---

## 2. Thư viện chuẩn (`libstdlib.a`)

### 2.1 Checksum tốc độ cao (`Compression.Checksums`)
```pascal
uses Compression.Checksums;

var
  Crc, Adl: UInt32;
begin
  Crc := Crc32('123456789');              // $CBF43926 (Slicing-by-8 trên x64)
  Adl := Adler32('Wikipedia');            // $11E60398
  // Với buffer thô lớn:
  Crc := Crc32UpdateBuf(0, BufPtr, Len);
  Adl := Adler32UpdateBuf(1, BufPtr, Len);
end;
```

### 2.2 Bảo mật, KDF & Mã hóa AEAD (`Security.Crypto`)
Mọi hàm RNG dùng `BCryptGenRandom` của Windows (`bcrypt.dll` tải lười). `ChaCha20Poly1305` là thuần Pascal constant-time:
```pascal
uses Security.Crypto;

var
  Key, Nonce, Cipher, Tag, PlainOut, Derived: string;
begin
  Key   := RandomBytes(32); // CSPRNG từ Windows BCrypt
  Nonce := RandomBytes(12);

  // Kéo khóa từ mật khẩu (PBKDF2) hoặc IKM (HKDF)
  Derived := Pbkdf2HmacSha256('mat-khau', 'salt-ngau-nhien', 10000, 32);
  Derived := HkdfSha256('salt', Key, 'session-v1', 32);

  // Mã hóa xác thực AEAD ChaCha20-Poly1305 (RFC 8439)
  ChaCha20Poly1305Encrypt(Derived, Nonce, 'header-meta', 'Du lieu mat', Cipher, Tag);
  if ChaCha20Poly1305Decrypt(Derived, Nonce, 'header-meta', Cipher, Tag, PlainOut) then
    WriteLn('Giai ma hop le: ', PlainOut);
end;
```

### 2.3 `THashSet<T>` & `TPriorityQueue<T>` (`Generics.Collections`)
```pascal
uses Generics.Collections;

var
  S1, S2: THashSet<string>;
  PQ: TPriorityQueue<Int64>;
begin
  S1 := THashSet<string>.Create();
  S2 := THashSet<string>.Create();
  S1.Add('a'); S1.Add('b');
  S2.Add('b'); S2.Add('c');
  S1.UnionWith(S2); // S1 = {a, b, c}

  PQ := TPriorityQueue<Int64>.Create(
    function(A, B: Int64): Int32
    begin
      if A < B then Result := -1 else if A > B then Result := 1 else Result := 0;
    end);
  PQ.Push(30); PQ.Push(10); PQ.Push(20);
  WriteLn(PQ.Pop()); // 10 (min-heap)
  S1.Free(); S2.Free(); PQ.Free();
end;
```

### 2.4 Đa nhân với `Sync.ThreadPool`
```pascal
uses Sync.ThreadPool;

var
  Results: array[0..99] of Int64;

procedure WorkerStep(AIdx: Int; ACtx: Pointer);
begin
  Results[AIdx] := Int64(AIdx) * Int64(AIdx);
end;

var
  Pool: TThreadPool;
begin
  Pool := TThreadPool.Create(0); // 0 = tự chọn theo số nhân CPU Windows
  try
    Pool.ParallelFor(0, 99, @WorkerStep, nil);
  finally
    Pool.Free(); // chờ xong việc và đóng toàn bộ worker sạch (0 leaks)
  end;
end;
```

### 2.5 Đọc/Ghi CSV (`Data.Csv`) & SQLite3 (`Data.Sqlite`)
```pascal
uses Data.Csv, Data.Sqlite;

var
  Tbl: TCsvTable;
  Db: TSqliteDb;
  Stmt: TSqliteStmt;
begin
  // CSV RFC 4180 (UTF-8 BOM, dấu ngoặc kép)
  Tbl := ParseCsv('Ten,Diem' + #13#10 + '"An, Nguyen",9.5');
  WriteCsvFile('out.csv', Tbl, ',', True);

  // SQLite3 (cần sqlite3.dll cạnh .exe hoặc trong PATH)
  if IsSqliteAvailable() then
  begin
    Db := TSqliteDb.Create();
    try
      Db.Open('app.db');
      Db.Exec('CREATE TABLE IF NOT EXISTS users(id INTEGER PRIMARY KEY, name TEXT);');
      Stmt := Db.Prepare('INSERT INTO users(name) VALUES(?);');
      try
        Stmt.BindText(1, 'Nguyễn Văn A');
        Stmt.Step();
      finally
        Stmt.FinalizeStmt();
        Stmt.Free();
      end;
    finally
      Db.Close();
      Db.Free();
    end;
  end;
end;
```

---

## 3. Thư viện GUI Windows x64 (`libgui.a`)

> Lưu ý quan trọng: Khi viết ứng dụng GUI dùng `.frm` hoặc `gui.*`, chỉ khai báo unit trong nhóm `gui.*` (dùng `gui.classes.TStringItems`, **không** trộn `Classes` vì trùng tên `TComponent`).

### 3.1 `TTaskDialog`, `SelectDirectory` Vista+ & `TClipboard`
```pascal
uses gui.dialogs, gui.classes;

var
  TD: TTaskDialog;
  Dir: string;
  Files: TStringItems;
begin
  TD := TTaskDialog.Create(nil);
  try
    TD.Title := 'Xác nhận cập nhật';
    TD.MainInstruction := 'Khởi động lại ứng dụng để áp dụng bản vá?';
    TD.Content := 'Mọi tệp đang mở đã được lưu tự động.';
    TD.ExpandedInfo := 'Phiên bản mới: SDK 0.17 Win64';
    TD.MainIcon := tdiInformation;
    TD.CommonButtons := [tdbYes, tdbNo];
    if TD.Execute() and (TD.ModalResult = IDYES) then ...
  finally
    TD.Free();
  end;

  if SelectDirectory('Chọn thư mục dự án', Dir) then ...

  // Clipboard danh sách tệp & ảnh DIB
  Files := TStringItems.Create();
  Files.Add('C:\temp\demo.pas');
  Clipboard.SetFiles(Files);
  Files.Free();
end;
```

### 3.2 `TListView`: Ảo hóa, Sắp xếp cột & Tô màu tùy biến
```pascal
procedure HandleCustomDraw(Sender: TObject; ARow, ACol: Int32;
  var ATextColor, ABackColor: TColor; var AChanged: Boolean);
begin
  if (ARow mod 2) = 1 then
  begin
    ABackColor := RGB(241, 245, 249);
    AChanged := True;
  end;
end;

procedure HandleColClick(Sender: TObject; ACol: Int32);
begin
  Lv.SortByColumn(ACol, True, ACol = 1 {cột 1 sort số});
end;
```
- Với bảng lớn hàng trăm nghìn dòng: bật `Lv.OwnerData := True`, gán `Lv.OnData` và cập nhật `Lv.SetVirtualCount(TotalRows)`. Dùng `Lv.SetSortColumn(Col, Asc)` để vẽ mũi tên sort trên header.

### 3.3 Direct2D nâng cao (`gui.d2d.pas`) & HiDPI (`OnDpiChanged`)
```pascal
procedure HandlePaintD2D(Sender: TObject);
var
  D: TD2DCanvas;
  W, H: Float32;
  Off: TD2DOffscreenBitmap;
begin
  D := PaintBox.D2D;
  D.FillRadialGradientRect(10, 10, 210, 160, D2DRGBA(59, 130, 246, 255), D2DRGBA(30, 58, 138, 255));

  D.SetRotate(15.0, 110, 85);
  D.DrawRect(60, 45, 160, 125, D2DRGB(255, 255, 255), 2.0);
  D.ResetTransform();

  if D.MeasureText('Xin chào D2D', 300, 100, W, H, 'Segoe UI', 12.0, True) then
    D.DrawText('Xin chào D2D', 20, 175, 20 + W + 4, 175 + H + 4, D2DRGB(15, 23, 42), 'Segoe UI', 12.0, True);

  // Hoặc vẽ vào bộ đệm ngoài màn hình rồi blit:
  Off := D.CreateOffscreen(120, 60);
  if (Off <> nil) and Off.BeginDraw() then
  begin
    Off.Clear(D2DRGBA(16, 185, 129, 230));
    Off.EndDraw();
    D.DrawOffscreenBitmap(Off, 230, 10, 350, 70, 1.0);
  end;
  Off.Free();
end;
```
- `TForm.OnDpiChanged` tự động được gọi khi người dùng kéo cửa sổ sang màn hình có DPI khác (`WM_DPICHANGED`), sau khi `libgui` đã cập nhật font, tỷ lệ control và `Realign()` bằng `BeginDeferWindowPos`.

### 3.4 `TCardPanel`, `TCollapsiblePanel`, `TToolTip` & Delphi 7 VCL mở rộng (`libgui.a` 20 units)
```pascal
Cards := TCardPanel.Create(Self);
Cards.Parent := Self;
Cards.Align := alClient;
Page0 := Cards.AddCard('Tong quan');
Page1 := Cards.AddCard('Chi tiet');
Cards.ActiveCardIndex := 0;

Sec := TCollapsiblePanel.Create(Self);
Sec.Parent := LeftPanel;
Sec.Align := alTop;
Sec.Caption := 'Bo loc';
Sec.ExpandedHeight := 160; // Bam tieu de de dong/mo

Tip := TToolTip.Create(Self);
Tip.Balloon := True;
Tip.SetTitle('Meo nhanh', 1);
Tip.Attach(BtnRun, 'Bien dich va chay (F9)');

// TDrawGrid (owner-draw), TColorBox, TApplicationEvents, TPrinter & WIC PNG/JPG/ICO
CB := TColorBox.Create(Self);
CB.Parent := Self;
CB.Selected := RGB(0, 120, 212);

Printer().RefreshPrinters();
// Printer().BeginDoc(); Printer().Canvas.TextOut(100, 100, 'Hello'); Printer().EndDoc();
// Nho ReleasePrinter() khi thoat neu kiem thu --debug 0 leaks

Bmp.LoadFromFile('logo.png'); // Ho tro PNG, JPG, ICO, GIF, TIFF qua WIC (khong static import)
```
- Ngoài ra `TFrame` (hỗ trợ biên dịch từ `.frm` bằng `frm2pas v1.4.0`), `AcceptDropFiles`/`OnDropFiles` trên mọi `TWinControl`, `TListView.OwnerData` (`VirtualCount`/`OnData`), `TPrinterSetupDialog`, `TOpenPictureDialog`/`TSavePictureDialog` đều đã sẵn sàng — xem `examples\17_delphi7_vcl_wave1`.

---

## 4. Giao diện hiện đại & Đồ họa 2D (`libcoreui.a`, `libflatui.a`, `lib2dui.a`)

### 4.1 Giao diện Office 2019 Direct2D, Theme & Animation (`libcoreui.a`, `libflatui.a` 6 units)
```pascal
uses ui.theme, ui.layout, ui.animate, ui.widgets,
     flat.controls, flat.nav, flat.ribbon, flat.inputs, flat.overlays, flat.lists;

UiThemeManager().ApplyPreset(utOfficeColorful); // hoac utOfficeDarkGray, utOfficeBlack, utOfficeWhite, utDark, utLight

Ribbon := TFlatRibbon.Create(Dock);
Ribbon.Parent := Dock;
Ribbon.AddQuickAction(1, fiRefresh, 'Lam moi'); // Quick Access Toolbar (64 vector TFlatIcon)
TabHome := Ribbon.AddTab('Home');
Grp := Ribbon.AddGroup(TabHome, 'Workspace');
Ribbon.AddLargeButton(TabHome, Grp, 101, 'Save', fiSave);
Dock.DockTop(Ribbon, 126);

// Thanh trang thai Office 2019 voi Zoom Slider (25%..400%)
StatusStrip := TFlatStatusStrip.Create(Dock);
StatusStrip.ShowZoom := True;
StatusStrip.ZoomPercent := 100;
Dock.DockBottom(StatusStrip, 28);

// Input, Overlay & Data List Direct2D trong Wave 2 & Wave 3 (flat.inputs, flat.overlays, flat.lists)
Box := TFlatTextBox.Create(FormPanel); Box.Icon := fiEdit; Box.ShowClearButton := True;
Cmb := TFlatComboBox.Create(FormPanel); Cmb.AddItem('Colorful'); Cmb.AddItem('Dark Gray');
Info := TFlatInfoBar.Create(MainPanel); Info.ShowInfo('San sang', 'Direct2D hoat dong on dinh.', fvPrimary);

Grid := TFlatDataGrid.Create(MainPanel);
Grid.AddColumn('Module', 180, fckText);
Grid.AddColumn('Status', 110, fckBadge, dtaCenter);
Grid.AddColumn('Coverage', 150, fckProgress, dtaRight);
// Grid.LoadFromSqlite(Db, 'SELECT id, module, status, pct FROM metrics');

Tween := TUiTween.Create(Self);
Tween.StartVal := 0.0;
Tween.EndVal := 100.0;
Tween.DurationMs := 350;
Tween.Easing := ekEaseOutExpo;
Tween.OnStep := @Self.HandleStep;
Tween.Start();
```
- Chi tiết toàn bộ 64 icon, input & overlay (`examples\28_flatui_wave2_studio`) và `TFlatDataGrid`/`TFlatListBox`/`TFlatTreeView` + SQLite & `TFrame` xem tại `examples\29_flatui_data_studio`.
- Nhớ gọi `ReleaseUiThemeManager();` khi thoát chương trình sau `MainForm.Free();` nếu kiểm thử không rò rỉ với `--debug`.

### 4.2 Layout đáp ứng không phụ thuộc tọa độ (`ui.layout` & `.frm` với `frm2pas v1.4.0`)
- Thay vì đặt cứng `SetBounds(X, Y, W, H)`, hãy phối hợp:
  - `TUiDockLayout` (`DockTop`/`DockBottom`/`DockLeft`/`DockRight`/`DockCenter`) cho khung Ribbon + Sidebar + StatusStrip.
  - `TUiSplitLayout` (chia 2 pane có thanh kéo tỉ lệ `Ratio`).
  - `TUiGridLayout` (`SetColumnSpecs([1.2, 1.0, 1.0])`, `SetRowSpecs`, `PlaceCell(Ctrl, Col, Row, ColSpan, RowSpan)`).
  - `TUiFlexLayout` (`AddFixed`, `AddFlex`, `AddSpacer`) và `TUiFormLayout` (`AddRow('Label:', Edit, 28)`).
  - `TUiScrollLayout` (tự bật thanh cuộn dọc và hỗ trợ lăn chuột `WM_MOUSEWHEEL`).
- Bạn cũng có thể mô tả trực tiếp cây layout trong `.frm` (không cần `Left`/`Top`) — xem đầy đủ trong `examples\16_frm_declarative_layout`:
```pascal
object RootDock: TUiDockLayout
  Align = alClient
  Padding = 12
  Gap = 10
  object ToolbarFlex: TUiFlexLayout
    Dock = Top
    Height = 36
    Direction = uoHorizontal
    Gap = 8
    object EdQuery: TEdit
      Flex = 1.0
      TextHint = 'Tim kiem...'
    end
    object Spacer1: TUiSpacer
      Width = 8
    end
    object BtnRun: TFlatButton
      FixedSize = 110
      Caption = 'Ap dung'
      OnClick = BtnRunClick
    end
  end
end
```

### 4.3 Biểu đồ & Scene 2D Direct2D (`lib2dui.a`)
```pascal
uses gui.d2d, ui2d.charts, ui2d.scene;

Chart := TLineChart.Create(Grid);
Chart.Parent := Grid;
Chart.Title := 'Luu luong (MB/s)';
Chart.AddSeries('SSE2', RGB(37, 99, 235), [42, 68, 86, 118], True);

Scene := TCanvas2DScene.Create(Grid);
Scene.Parent := Grid;
Idx := Scene.AddRoundRect(40, 50, 140, 64, 10, RGB(37, 99, 235), RGB(30, 64, 175), 'Compiler');
// Keo chuot de Pan, lan con lan chuot (DoMouseWheel) de Zoom quanh vi tri con tro, HitTest(X, Y) de chon node
```
