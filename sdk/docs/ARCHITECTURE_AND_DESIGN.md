# Tài liệu Kiến trúc & Thiết kế Pascal Windows x64 SDK

Tài liệu mô tả kiến trúc kỹ thuật của trình biên dịch `pascal.exe`, thư viện runtime (`librtl.a`), thư viện chuẩn (`libstdlib.a`) và thư viện giao diện đồ họa clean-room Win32/Direct2D (`libgui.a`).

---

## 1. Kiến trúc Trình biên dịch (`pascal.exe`, `-d WIN64_ONLY -Oz`)

### 1.1 Quy trình biên dịch & tối ưu Win64
1. **Frontend & Unit Interface (`.blaise.iface` / `.bif`)**:
   - Phân tích từ vựng/cú pháp chuẩn Pascal 0-based string, kiểm tra kiểu, gắn kiểu tĩnh cho mọi node AST.
   - Mỗi unit được biên dịch sinh ra đối tượng ELF-x86_64/COFF nội bộ có section `.blaise.iface` chứa giao diện đã giải quyết tên, kiểu, độ lệch vtable và thân hàm đủ điều kiện inline xuyên unit (`TFuncDecl.InlineBody`, ngưỡng tối đa 8 lệnh ở `-O2+` / 4 lệnh ở `-Oz`).
   - Hỗ trợ **biên dịch unit song song** (`-j` / `--jobs <N>`, mặc định tự động tối đa 8 luồng) theo đồ thị phụ thuộc DAG, đảm bảo kết quả xác định (deterministic).
2. **Quản lý bộ nhớ tự động (ARC) & Nối chuỗi tại chỗ**:
   - Chuỗi, mảng động, class, interface và closure dùng bộ đếm tham chiếu (ARC) kết hợp chuyển sang atomic khi chương trình bật đa luồng (`_ArcEnterMultiThreaded`).
   - Phân tích quyền sở hữu (`InPlaceAppendTail` / `CollectReachableLocals`) nhận diện phép gán dạng `S := S + Tail` cho **cả biến cục bộ lẫn biến toàn cục thuần** (`IsPureAppendRhs`), hạ cấp xuống `_StringAppend(@S, Tail)` tăng dung lượng 2x tại chỗ thay vì sao chép O(N²).
3. **Codegen x86-64 Native & Tối ưu hóa**:
   - **Zero-Cost EH Elision (`-O2+`)**: `ExprCannotThrow` + `StmtCannotThrow` + `TryBodyCannotThrow` chứng minh các khối `try..finally` / `try..except` chỉ chứa thao tác vô hướng thuần (gán, `if`, `for`, `while`, `repeat`, `case` số, literal) không gọi hàm/chia/raise để bỏ hoàn toàn khung `setjmp`.
   - **Closed-World Devirtualization (`-O2+`)**: `MarkClosedWorldLeafClasses` đánh dấu các lớp lá không trừu tượng không có lớp con trong thế giới đóng (luôn áp dụng cho lớp khai báo tại `program`, áp dụng cho lớp trong unit khi biên dịch whole-program không incremental). Các lời gọi phương thức ảo trên lớp lá hoặc trên kết quả constructor gọi trực tiếp `callq <symbol>` thay vì gián tiếp qua vtable.
   - **Tối ưu vòng `for` & Peephole**: Bỏ nhánh rẽ kiểm tra đầu vòng cho `for` có cận hằng số tĩnh; peephole biến `movq/movl $0 -> xorl`, gộp nạp/lưu và loại lệnh dư thừa.
   - **Safe ICF & Dead-Code Stripping**: PE linker nội bộ (`TPeLinker`) loại bỏ section không chạm tới (`GcSections`) và gộp các hàm giống hệt nhau (`FoldIdentical`).
4. **Hậu kiểm Gỡ lỗi (OPDF & `--debug-pdb`)**:
   - `--debug-opdf`: phát section `.opdf` phục vụ `pdr.exe`, `pdr-dap.exe` và `pascal_ide.exe`.
   - `--debug-pdb`: nhúng `IMAGE_DIRECTORY_ENTRY_DEBUG` (chỉ số 6, `Type = 2`) cùng bản ghi CodeView `RSDS` với GUID 128-bit xác định (SHA-256 của `.text` + tên PDB) và xuất file `.pdb` chuẩn **MSF 7.00** (4 KB page, Stream 1 PDB Info khớp GUID, Stream 2 TPI, Stream 3 DBI `Machine=$8664`, Stream 4 chứa `S_PUB32` cho mọi hàm `.text` còn sống).

---

## 2. Thư viện Runtime (`librtl.a` — 23 unit)

- **Bộ cấp phát đồng thời (`runtime.mem.pas`)**: Quản lý arena 64 KB theo luồng với tra cứu size-class nhị phân, thu hồi khối trả từ luồng khác qua danh sách lock-free `RemoteFreePush`/`DrainRemoteFrees`. Bộ theo dõi rò rỉ `--debug` dùng `SRWLock` Win32 tách riêng khi kiểm thử rò rỉ.
- **Chuỗi & Định dạng số (`runtime.str.pas`)**:
  - `_StringAppend` tăng trưởng bộ đệm 2x tại chỗ khi `RefCount = 1`.
  - **SIMD SSE2 x86-64**: `_SseDiff16` tăng tốc `_StringCompare`; `_SseFindPair16` (kiểm tra cặp ký tự đầu + cuối bằng `pcmpeqb` + `bsfl`) tăng tốc `_StringPos`/`_StringPosEx`; `_SseAsciiSameText16` (`(b + 37) > 101` không nhánh trên 16 byte song song, kèm vòng 8-byte ASCII và fallback UTF-8 đầy đủ `DecodeUtf8Step` + `UnicodeLowerCP`) tăng tốc `_StringSameText` mà vẫn hỗ trợ đầy đủ tiếng Việt, Hy Lạp, Cyrillic.
  - `WriteDecimal` & `WriteDecimalU`: dùng bảng 200 byte `DIGIT_PAIRS` (`'00'..'99'`) xuất 2 chữ số mỗi phép chia `100`, xử lý an toàn `Low(Int64)`.
- **Nguyên thủy bộ nhớ freestanding (`runtime.cstub.pas`)**:
  - `memcpy` & `memset`: vòng SSE2 `_SseCopy64` / `_SseFill64` (64 byte/vòng).
  - `memmove`: hướng ngược khi vùng đích chồng lên vùng nguồn dùng `_SseCopyBack64`.
  - `memcmp`: `_SseCmpBlocks16`; `strlen`: `_SseStrLen16` căn chỉnh 16 byte rồi quét `movdqa`/`pcmpeqb`/`pmovmskb`/`bsfl`.

---

## 3. Thư viện Chuẩn (`libstdlib.a` — 67 unit / 71 object member)

- **Checksum hiệu năng cao (`Compression.Checksums`)**:
  - `Crc32UpdateBuf` x86-64 dùng **Slicing-by-8** (`CrcTable0..7`, 8 byte/lần đọc), giảm phụ thuộc tuần tự trên bảng 1 chiều.
  - `Adler32UpdateBuf` dùng con trỏ thô và mở vòng 16 byte trong từng khối `ADLER_NMAX = 5552`.
- **Mật mã học & CSPRNG (`Security.Crypto`)**:
  - `RandomBytes` / `RandomHex`: tải lười `BCryptGenRandom` (`bcrypt.dll`) với `BCRYPT_USE_SYSTEM_PREFERRED_RNG` -> giữ IAT tĩnh sạch khi chương trình không gọi RNG.
  - Băm & MAC/KDF: `Sha1`, `Sha256`, `Sha512`, `Md5`, `HmacSha256`, `HmacSha512`, `Pbkdf2HmacSha256` (RFC 2898), `HkdfExtractSha256` / `HkdfExpandSha256` / `HkdfSha256` (RFC 5869).
  - Mã hóa xác thực: `ChaCha20Xor`, `Poly1305Tag` (số học 5 limb 26-bit constant-time trong `UInt64`, không tràn), `ChaCha20Poly1305Encrypt` / `ChaCha20Poly1305Decrypt` (RFC 8439, đối chiếu tag qua `ConstantTimeEqual`).
- **Tập hợp & Hàng đợi (`Generics.Collections`)**:
  - Bổ sung `THashSet<T>` (bọc `TDictionary<T, Byte>` hỗ trợ tập hợp toán học `UnionWith`, `IntersectWith`, `ExceptWith`) và `TPriorityQueue<T>` (binary min-heap O(log N) theo `TComparison<T>`).
- **Đa luồng (`Sync.ThreadPool`)**:
  - Hàng đợi vòng dùng Win32 `SRWLock` + `ConditionVariable` (`SleepConditionVariableSRW` / `WakeAllConditionVariable`) đặt trong bản ghi `TPoolState` (`PPoolState` ngoài ARC), worker kế thừa `Classes.TThread` (tự động kích hoạt `_ArcEnterMultiThreaded` và dọn thread-local arena khi kết thúc luồng) nên không giữ tham chiếu ngược về `TThreadPool`; gọi `Pool.Free()` tự dừng và chờ đủ mọi worker với 0 leak.
- **Dữ liệu (`Data.Csv`, `Data.Sqlite`)**:
  - `Data.Csv`: phân tích & xuất CSV chuẩn RFC 4180 (tự bỏ/thêm UTF-8 BOM, dấu ngoặc kép lồng nhau `""`, xuống dòng CRLF/LF trong ô).
  - `Data.Sqlite`: bọc API C chuẩn SQLite3 thông qua `LoadLibraryA('sqlite3.dll')` theo nhu cầu, kiểm tra sẵn có bằng `IsSqliteAvailable()`.
- **TLS Win32 bản địa (`Net.Tls.SChannel`)**: Tải lười `secur32.dll` dùng kho chứng chỉ hệ thống Windows khi `Net.Http.Client` / `Net.Tls` tạo phiên HTTPS/TLS.

---

## 4. Thư viện Giao diện (`libgui.a` — 19 unit)

- **Lõi điều khiển & Bố cục (`gui.controls.pas`, `gui.forms.pas`)**:
  - Tra cứu `HWND -> TWinControl` độ phức tạp O(1); `Realign` gom cập nhật vị trí mọi control con đồng cấp qua **`BeginDeferWindowPos` / `DeferWindowPos` / `EndDeferWindowPos`** rồi mới đệ quy xuống container con để giảm giật nháy khi resize.
  - Per-Monitor V2 HiDPI: xử lý `WM_DPICHANGED`, cập nhật scale + font + gọi sự kiện `TForm.OnDpiChanged`.
  - Hỗ trợ Dark Mode hệ thống (`DwmSetWindowAttribute` + `uxtheme.dll` tải lười) và kéo-thả tệp (`TForm.AcceptDropFiles` + `OnDropFiles` dùng `TStringItems`).
  - `TWinControl.HandleNotifyResult` cho phép điều khiển con trả về mã `WM_NOTIFY` trực tiếp cho Windows (phục vụ `NM_CUSTOMDRAW`).
- **Container & Điều khiển mở rộng (`gui.extctrls.pas`, `gui.comctrls.pas`)**:
  - `TStackPanel`, `TFlowPanel`, `TGridPanel` sắp xếp tự động các control con không cần neo tọa độ thủ công.
  - `TListView`: hỗ trợ ảo hóa `OwnerData` (`LVS_OWNERDATA`/`OnData` hiển thị hàng trăm nghìn dòng tức thì), mũi tên sắp xếp header (`SetSortColumn` với `HDF_SORTUP`/`HDF_SORTDOWN`), sắp xếp văn bản/số (`SortByColumn`) và tô màu từng ô (`OnCustomDraw` qua `NM_CUSTOMDRAW`).
- **Hộp thoại hiện đại & Clipboard (`gui.dialogs.pas`)**:
  - `TTaskDialog`: gọi lazy `TaskDialogIndirect` (`comctl32.dll`), tự fallback về `MessageBoxW`.
  - `SelectDirectory`: dùng COM Vista+ `IFileOpenDialog` (`FOS_PICKFOLDERS`) tải lười `ole32.dll`, tự fallback về `SHBrowseForFolderW`.
  - `TClipboard`: mở rộng đọc/ghi văn bản (`HasText`, `AsText`), danh sách tệp (`HasFiles`, `GetFiles`, `SetFiles` qua `CF_HDROP`) và ảnh bitmap (`HasBitmap`, `SetBitmap` qua `CF_DIB`).
- **Tăng tốc phần cứng Direct2D/DirectWrite (`gui.d2d.pas`)**:
  - Tải lười `d2d1.dll`, `dwrite.dll`, `ole32.dll` (WIC) -> các ứng dụng Win32 GDI thông thường có bảng import tĩnh tối giản (`kernel32.dll`, `user32.dll`, `gdi32.dll`, `comctl32.dll`).
  - Hỗ trợ tô màu chuyển sắc thẳng/tròn (`FillLinearGradientRect`, `FillRadialGradientEllipse`, `FillRadialGradientRect`), ma trận biến đổi 2D (`SetTransform`, `ResetTransform`, `SetTranslate`, `SetScale`, `SetRotate`), đo văn bản chính xác bằng `IDWriteTextLayout` (`MeasureText`), cắt ghép sprite (`DrawImageRect`) và lớp đệm ngoài màn hình (`TD2DOffscreenBitmap` / `CreateOffscreen` / `DrawOffscreenBitmap`).

### 3.4 Phân tầng 4 thư viện giao diện (`libgui` -> `libcoreui` -> `libflatui` / `lib2dui`)
- Tầng 1 (`libgui.a`): bọc trực tiếp Win32/ComCtl6 (`TSplitButton`, `TCommandLink`, `TIPAddressEdit`, `TComboBoxEx`, `TReBar`, `TPager`, `TPrintDialog`, `TPageSetupDialog`, `WM_MOUSEWHEEL`) + Direct2D/DirectWrite lõi, bảng băm HWND O(1), layout `DeferWindowPos`, và các container Win32 như `TCardPanel`, `TCollapsiblePanel`, `TToolTip`.
- Tầng 2 (`libcoreui.a`, 4 unit): tách biệt **Theme Engine** (`ui.theme` dùng `[Weak]` subscriber, bộ theme Office 2019 Colorful/DarkGray/Black/White và `UiResolveParentBg`), **Layout Engine** (`ui.layout`: `TUiStackLayout`, `TUiFlexLayout`, `TUiGridLayout` theo trọng số + span, `TUiDockLayout`, `TUiFormLayout`, `TUiSplitLayout`, `TUiScrollLayout`, `TUiWrapLayout`), **Tween Animation** (`ui.animate`: `TUiTween` + `TUiColorTween` dùng `SetTimer` + `[Weak]`), và **Widgets** (`ui.widgets`: `TUiDivider`, `TUiSectionHeader`, `TUiKpiTile`, `TUiEmptyState`).
- Tầng 3 (`libflatui.a` — 3 unit & `lib2dui.a` — 2 unit): toàn bộ control hiện đại dùng **Direct2D/DirectWrite** (`TD2DPaintBox`/`TD2DCanvas`) với 32 vector glyph `TFlatIcon` (`TFlatRibbon`, `TFlatCommandBar`, `TFlatStatusStrip`, `TFlatButton`, `TFlatSwitch`, `TFlatCard` có shadow mềm 2 lớp, `TFlatSlider`, `TFlatExpander`, `TFlatBreadcrumb`, `TFlatStepper`, `TFlatNavBar`, `TFlatTabBar`, `TFlatToast`) và biểu đồ/scene 2D (`TLineChart`, `TBarChart`, `TPieChart`, `TGaugeControl`, `TSparkline`, `TCanvas2DScene` dùng chung `Ui2DBeginCardFrame`/`Ui2DEndCardFrame` dọn góc ngoài bằng `UiResolveParentBg` + `PushClip`/`PopClip` + viền sắc nét + zoom lăn chuột quanh con trỏ). Không thư viện nào tạo static IAT tới `d2d1.dll`, `dwrite.dll` hay `comdlg32.dll`.

- **Quy chuẩn mã nguồn & Công cụ `pasfmt.exe`**:
  - Tài liệu chuẩn phong cách code và hợp đồng sở hữu ARC `[Weak]`: [CODING_STYLE.md](CODING_STYLE.md).
  - Công cụ kiểm tra & sửa tự động `tools\pasfmt\src\pasfmt.pas` (`--check`, `--fix`, `--strict`, `--max-line=N`), phân tích từ vựng an toàn để giữ nguyên chuỗi, comment, directive, khối `asm ... end` và field truy cập sau dấu chấm.
- **Thư viện dữ liệu `libdb.a` (`db/` — 4 unit: `db.core`, `db.mem`, `db.controls`, `db`)**:
  - Tầng trừu tượng (`db.core`): `TField`, `TDataLink`, `TDataSet`, `TDataSource` với wrapper `[Weak]` (`TDataSourceRef`, `TDataLinkRef`) tránh chu trình ARC.
  - Bộ nhớ & lưu trữ (`db.mem`): `TMemDataset` hỗ trợ lọc (`Filtered`/`FilterField`/`FilterText`), sắp xếp nhanh đa kiểu (`SortByField`), kiểm tra trường bắt buộc (`Required`), nhập/xuất CSV (`Data.Csv`) và nạp trực tiếp từ SQLite (`Data.Sqlite`).
  - Control liên kết dữ liệu (`db.controls`): `TDBEdit`, `TDBComboBox`, `TDBGrid` (sửa trực tiếp trong ô & bấm tiêu đề cột để sắp xếp), `TDBNavigator` (10 nút điều hướng/chỉnh sửa tự đồng bộ trạng thái).

### 3.5 Kiến trúc Công cụ (`libinfo v1.3.0`, `frm2pas`, `pbuild v2.2.0` + `ide.projopts`, `pasfmt v1.0.0`)
- **`libinfo.exe` + `libinfo.html.pas`**: đọc `.blaise.iface` để xuất Markdown/Text (`--export-md`, `--export-txt`) và **Website Javadoc HTML offline** (`--export-html <dir>`) gồm đồ thị SVG phụ thuộc chéo thư viện, cây kế thừa class SVG bấm nhảy được xuyên thư viện, liên kết chéo `uses`/`Used By`, index A–Z và search bar tức thì; đồng thời cấp dữ liệu cho `pascal_ide` (API Browser, Autocomplete, Export Markdown & HTML Docs) và `pbuild docs --html`.
- **`frm2pas.exe`**: độc lập khỏi `pascal.exe`, tự nhận diện thêm `ui.widgets` và `flat.ribbon`.
- **`pbuild` + `ide.projopts.pas`**: `pbuild.exe` giữ thuần CLI không kéo `libgui.a`; giao diện cấu hình `project.ini` dùng chung unit `ide.projopts.pas` bên trong `pascal_ide.exe` (mở trực tiếp trong IDE hoặc qua `pbuild gui` -> `pascal_ide.exe --project-options`).
- **`pasfmt.exe`**: CLI thuần console kiểm tra/chuẩn hóa encoding UTF-8 không BOM, LF, 2 spaces thay Tab, khoảng trắng thừa, dòng trống thừa và chữ thường từ khóa Pascal.
