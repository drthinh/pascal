# Hướng dẫn Công cụ & Xây dựng Dự án (`pascal.exe`, `pbuild.exe`, Debugger, `libinfo.exe`, `blaise-migrate.exe`)

| Mã tài liệu | Phiên bản | Ngày cập nhật | Trạng thái | Người phụ trách |
|---|---|---|---|---|
| **DOC-007** | `v1.1` | `2026-12-22` | Hoạt động | Nhóm SDK Blaise Win64 |

---

## 1. Trình biên dịch `bin\pascal.exe`

`pascal.exe` là bản biên dịch tối ưu hóa chuyên biệt cho **Windows x64 (`windows-x86_64`)** do **Nguyễn Đức Thịnh** (`dr.nguyenducthinh@gmail.com`) phát triển mở rộng từ Blaise compiler. Toàn bộ chuỗi công cụ (`pascal.exe`, `pbuild.exe`, `libinfo.exe`, `pascal_ide.exe`) đều dùng chung **`bin\blaise.cfg`** (`rtl-lib=../lib`, `debug-lib=../lib-debug`, `docs-dir=../docs`, `docs-html=../docs/html`, `lib=..\lib\*.a`) làm nguồn chuẩn duy nhất giúp bộ SDK chạy di động trên mọi máy mà không phụ thuộc đường dẫn tương đối tới cây mã nguồn dev; đồng thời nhúng **bộ icon mặc định theo ngữ cảnh** trong `bin\assets\`: `app_gui.ico` và `app_console.ico`.

### Các chế độ tối ưu hóa (tương đồng GCC)

| Cờ | Mức tối ưu & hành vi cụ thể | Phù hợp cho |
|---|---|---|
| `-O0` | Tắt register promotion và peephole pass; tắt ICF; bật đầy đủ unwind table | Gỡ lỗi từng dòng (`--debug-opdf`) |
| `-O1` | Register promotion cơ bản (2 thanh ghi) + tối ưu luồng điều khiển (Pass 1) | Biên dịch nhanh lúc dev |
| `-O2` | *(Mặc định của `pascal.exe`)* Đầy đủ 5-reg promotion + Pass 2 (khử tải/lưu thừa, gộp trường, rút gọn ARC dư) + Safe ICF ở PE linker | Bản phát hành cân bằng tốc độ & kích thước |
| `-O3` | Thêm **Pass 3 peephole** (`movq -> movl` 32-bit zero-extend, strength reduction `imulq $2^k -> shlq`, khử `addq/subq/orq $0`, gộp `pushq/popq`) | Tối ưu tốc độ thực thi |
| `-Os` | Pass 1–3 + Safe ICF + `--minimal-startup` + `--strip` + bỏ unwind tables | File `.exe`/`.dll` gọn nhẹ cho phân phối thực tế |
| `-Oz` | Mức tối ưu nhỏ kích thước tối đa (Pass 1–3 + `--minimal-startup` + `--strip` + bỏ unwind tables) | Ứng dụng nhúng / yêu cầu dung lượng cực tiểu |

> **Tối ưu runtime tự động**: Mọi bản build đều hưởng lợi từ `runtime.cstub` (QWORD 64-bit copy + unroll 32-byte, `strlen` SWAR 8-byte), `runtime.str` (`_StringAppend` tăng trưởng 2x tại chỗ khi đủ dung lượng, `_StringSameText` fast-path), `runtime.weak` (lock-free fast path khi chưa cấp phát weak slot), `runtime.mem` (binary search `SizeClassIndex`) và `runtime.arc` (cold sanity check).

### Icon riêng theo công cụ & Icon mặc định theo ngữ cảnh
- Toàn bộ 10 công cụ thực thi trong `bin\` đều có PE icon đa độ phân giải (`RT_GROUP_ICON`) và `VERSIONINFO` riêng (`pascal.exe`, `pbuild.exe`, `rcc.exe`, `frm2pas.exe`, `libinfo.exe`, `pasfmt.exe`, `pascal_ide.exe`, `pdr.exe`, `pdr-dap.exe`, `opdf_dump.exe`).
- Khi biên dịch ứng dụng `.exe` mới mà chưa khai báo `--icon` / `{$R app.ico}` và `.rc` chưa chứa `RT_GROUP_ICON`:
  - **Ứng dụng GUI** (`--gui`, `type=gui`, `{$APPTYPE GUI}`): tự động nhúng **`bin\assets\app_gui.ico`** (biểu tượng cửa sổ đồ họa).
  - **Ứng dụng Console** (`-O0`..`-O3` hoặc `-Os`): tự động nhúng **`bin\assets\app_console.ico`** (biểu tượng terminal `>_`). Riêng `-Oz` bỏ qua icon mặc định để đạt kích thước tối thiểu tuyệt đối (~5.6 KB).
  - **`bin\assets\app_default.ico`**: biểu tượng trung tính dự phòng.

### Biên dịch đầu ra `.exe`, `.dll`, `.o`, `.a`

```powershell
# EXE Console / GUI (tự dùng app_default.ico nếu không truyền --icon)
bin\pascal.exe -Os --source app.pas --output app.exe
bin\pascal.exe -Os --gui --rc app.rc --source gui_app.pas --output gui_app.exe

# Object đơn lẻ (.o - nhúng sẵn .blaise.iface và .blaise.res nếu có {$R})
bin\pascal.exe -O2 --source helper.pas --output helper.o

# Thư viện tĩnh (.a - gom unit và phụ thuộc, kèm metadata & resource)
bin\pascal.exe -Os --emit-lib libhelper.a --source helper.pas

# Thư viện động Windows (.dll)
bin\pascal.exe -O2 --shared --source mydll.pas --output mydll.dll
```

---

## 2. Trình quản lý dự án `bin\pbuild.exe` (v2.3.0)

### Lệnh hỗ trợ
- `pbuild build   [mode] [--target <t>] [-j N] [--force] [dir|project.ini]` — Build tăng dần + tự động phân giải `deps=` & sóng phụ thuộc `[target:*]`
- `pbuild rebuild [mode] [dir|project.ini]` — Xóa `.pbuild-cache` của mode hiện tại và build lại từ đầu
- `pbuild run     [mode] [--target <t>] [dir|project.ini]` — Build và chạy file thực thi
- `pbuild test    [mode] [--target <t>] [dir|project.ini]` — Build và chạy kèm tham số trong `test-args=` (ví dụ `--test`)
- `pbuild debug   [dir|project.ini]` — Build `-O0 --debug --debug-opdf` (tự nối `lib-debug\*.a` nếu có) và chạy `debug.pdr` qua `pdr.exe`
- `pbuild manifest [dir|project.ini] [--out <file>]` — Xuất JSON Compile Database (`compile_commands.json`) cho công cụ/IDE (hoặc kèm `--emit-manifest` khi `build`)
- `pbuild graph   [dir|project.ini]` — In cây phụ thuộc liên dự án (DAG) từ `deps=`
- `pbuild clean   [--all] [dir|project.ini]` — Xóa nhị phân đầu ra, `.pbuild-cache`, `*_ui.pas` (thêm `--all` để dọn cả các dự án trong `deps=`)
- `pbuild inspect <libinfo args...>` — Gọi nhanh `libinfo.exe`
- `pbuild explain [code|keyword|all]` — Giải thích mã lỗi/LINT kèm code mẫu khắc phục (`libinfo --explain`)
- `pbuild docs    [--html [dir] | libinfo]` — Xuất tài liệu API Markdown/Text hoặc Website Javadoc HTML (`--html docs\html`) qua `libinfo.exe`
- `pbuild gui     [dir|project.ini]` — Mở hộp thoại **Cấu hình Dự án Trực quan (`pascal_ide --project-options`)**
- `pbuild init-gui <dir>` / `pbuild init-console <dir>` — Tạo khung dự án mới theo chuẩn `{$APPTYPE}` + `{$R}` + `--debug`

### Incremental Content-Hash Cache, Multi-Target & Worker Pool (`-j N`)
- **Content-Hash `.hash` Cache**: Trước khi gọi `rcc.exe` và `frm2pas.exe`, `pbuild` tính hash nội dung FNV-1a của tệp `.rc` (bao gồm toàn bộ asset `.ico`/`.manifest`/`.bmp` tham chiếu bên trong) và tệp `.frm`, lưu tại `.pbuild-cache\<mode>\*.hash` (hoặc `<target>_<mode>`). Thay đổi mtime nhưng giữ nguyên nội dung sẽ bỏ qua biên dịch tài nguyên; ngược lại sửa nội dung icon được tham chiếu (dù giữ nguyên timestamp cũ) vẫn kích hoạt biên dịch lại đúng `.res` và relink.
- **Đa mục tiêu (`[target:<name>]` / `targets=`)**: Hỗ trợ nhiều target trong cùng `project.ini` (ví dụ `targets=core;app`, `[target:core]` `type=lib`, `[target:app]` `deps=target:core`), dùng `--target <name>` hoặc `--all-targets` để build theo đúng thứ tự topo.
- **Parallel Worker Pool (`-j N` / `--jobs N`) & Multi-Mode**: Các mode độc lập (`--modes=minimal,tiny` hoặc `--all-modes`) và các wave target không phụ thuộc chạy song song trên tối đa 16 worker Win32 (`CreateProcessW` + `WaitForMultipleObjects`), gom log theo từng job để đầu ra console không bị chèn lẫn.
- **Build liên dự án (`deps=`)**: Khai báo `deps=..\calc_obj; ..\math_lib; ..\greeter_dll` (hoặc `deps=target:core` trong cùng file): `type=obj` -> thêm `--unit-path`, `type=lib` -> thêm `--lib`, `type=dll` -> tự copy `.dll` cạnh `.exe`.

### Chế độ build (`mode=` trong `project.ini` hoặc cờ CLI)

| `mode=` / Cờ CLI | Cờ truyền cho `pascal.exe` | Ý nghĩa |
|---|---|---|
| `debug` / `--debug` | `-O0 --debug --debug-opdf -d DEBUG` | Debug OPDF (từng dòng/biến) + báo cáo ARC leak khi thoát |
| `release` / `--release` | `-O2 -d RELEASE` | Phát hành chuẩn cân bằng tốc độ & kích thước (-O2) |
| `fast` / `--fast` | `-O3 -d RELEASE` | Tối ưu hiệu năng cao nhất (-O3) |
| `minimal` / `--minimal` | `-Os -d RELEASE` | Phát hành tối ưu kích thước (-Os) |
| `tiny` / `--tiny` | `-Oz -d RELEASE` | Kích thước siêu nhỏ (-Oz) |

### Cấu trúc `project.ini` (hỗ trợ danh sách `;` trên 1 dòng hoặc lặp nhiều dòng)

```ini
name=multi_app
main=multi_app.pas
output=bin\multi_app.exe
type=gui                  # console | gui | obj (.o) | lib (.a) | dll (.dll)
mode=minimal              # debug | release | fast | minimal | tiny
deps=..\res_unit          # Dự án / thư mục phụ thuộc (tự build & nối .o/.a/.dll)
test-args=--test          # Tham số dùng cho lệnh "pbuild test"
form = main_form.frm; about_form.frm
rc   = app_meta.rc; extra_res.rc
res  = prebuilt.res
icon = app.ico            # Tùy chọn; GUI bỏ trống sẽ dùng assets\app_default.ico
manifest = app.manifest
unit-path = src; generated
lib  = ..\math_lib\bin\libmathutil.a; ..\calc_obj\bin\calc_helper.o
define = APP_PRO; LOGGING
```

> Khuyến khích viết trực tiếp `{$APPTYPE GUI}`, `{$R main_form.frm}`, `{$R app_meta.rc}` trong `.pas` để không phải khai báo lặp lại `form=` hay `rc=` trong `project.ini`!

---

## 3. Bộ công cụ Gỡ lỗi OPDF v0.6.0 (`pdr.exe`, `pdr-dap.exe`, `opdf_dump.exe`)

- **Gỡ lỗi OPDF & `lib-debug\*.a`**:
  1. Kiểm tra rò rỉ bộ nhớ ARC hàng ngày: dùng **`pascal.exe --debug`** (hoặc `pbuild test --debug`) là đủ, gọn và cho báo cáo leak trực tiếp.
  2. Gỡ lỗi tương tác Win64 sâu: dùng **`--debug-opdf`** (hoặc `pbuild debug` để tự động liên kết `lib-debug\*.a`). Runtime `uDebugOPDF` xuất cả helper ARC/Heap (`rhkLeakTrackerEnabled..rhkLargeMapped`) và bản ghi **`recWeakRef` (26)** cho biến/field `[Weak]`.
- **Khả năng chi tiết của 3 công cụ (nâng cấp `opdebugger v0.6.0`)**:
  - **`pdr.exe`**: CLI tương tác & `--batch --source debug.pdr <app.exe>`. Từ `v0.6.0`, dùng **Win32 Debug API pending-event model** (đóng băng mọi thread khi dừng, hỗ trợ `Attach(PID)`, slide PE ASLR theo `ImageBase`, gọi hàm nội bộ theo quy ước **System V** `RDI, RSI, RDX, RCX, R8, R9`), **tự giải tham chiếu `[Weak]`** qua `PWeakBox` (không còn in địa chỉ box thô), chọn đúng frame tại `_Raise`/`_RuntimeError`, `return` đúng caller, cùng các lệnh mở rộng của `blaise2`: `x <addr> [N]`, `disasm`/`disassemble [addr] [N]`, `arc`/`heap` và watchpoint phần cứng (`DR0..DR3`/`DR6`).
  - **`pdr-dap.exe`**: Máy chủ **DAP (Debug Adapter Protocol) v0.6.0** cho IDE: hỗ trợ `launch` & `attach` (`processId`), `hitCondition`, `setVariable`, `readMemory`, `disassemble`, `variablesReference` mở rộng record/array/collection, `memoryReference`, `--help`/`--version`, và biểu thức đặc biệt `@arc` / `@heap` trong `evaluate`.
  - **`opdf_dump.exe`**: Inspect bảng `.opdf` (bao gồm **`WeakRef` / `recWeakRef`**, `recUtf8Str`, dòng, hàm, kiểu) trên `.exe`, `.o`, file `.opdf` thô và cả thư viện tĩnh `.a` (`opdf_dump.exe lib-debug\libgui.a`).
- **Cờ biên dịch bổ sung trên `pascal.exe`**:
  - `-j N` / `--jobs N`: biên dịch song song các unit theo DAG (tối đa 8 luồng).
  - `--debug-pdb`: nhúng CodeView `RSDS` (PE DataDirectory #6) và xuất tệp `.pdb` chuẩn MSF 7.00 chứa các symbol `.text` còn sống.

---

## 3b. Công cụ phân tích chuyển đổi `bin\blaise-migrate.exe`

Công cụ chính chủ của Blaise v0.17.0 (đổi tên từ `cp-migrate`) dùng để quét mã nguồn Delphi / Free Pascal, **tự động viết lại** các cấu trúc tương đương ngữ nghĩa và xuất báo cáo hướng dẫn cho phần còn lại (**36 rule `MIG-*`**):

```powershell
bin\blaise-migrate.exe --rules                                      # Liệt kê 36 rule MIG-*
bin\blaise-migrate.exe src\                                         # Quét và in findings
bin\blaise-migrate.exe --fix src\                                   # Tự động áp dụng các bản sửa an toàn
bin\blaise-migrate.exe --report migration_report.md src\            # Xuất báo cáo Markdown kèm mục porting guide
bin\blaise-migrate.exe compile-fix --compiler bin\pascal.exe app.pas
```

> Lưu ý: kết hợp `blaise-migrate.exe` cùng **`bin\blaise-guard.exe`** (rule `BL-0000..BL-3002`, trong đó `BL-1007 DeclarationParentheses` là opt-in và tắt mặc định trong `blaise-guard.json`).

---

## 4. `pascal_ide.exe`: Giao diện Code-First, Project Options GUI & Live SDK API Browser

- **Hệ thống Menu & Toolbar Tabler HiDPI sắc nét**:
  - **8 menu có hệ thống**: `File`, `Edit`, `Search`, `View`, `Project`, `Debug`, `Tools`, `Help` (hỗ trợ song ngữ Việt/Anh; menu `Help` tích hợp lối tắt mở trực tiếp `index.html`, `errors.html`, `debug.html`, `delphi.html`).
  - **54 Vector Icon đa độ phân giải (`16/24/32/48px` @ Tabler Icons MIT)**: Khắc phục hoàn toàn hiện tượng rỗ icon trên màn hình HiDPI (`GetIdeIconSized` chọn khung độ phân giải phù hợp theo DPI). Trạng thái vô hiệu hóa (ví dụ Step Over/Into/Out/Stop khi không pause) được dựng bằng DIB grayscale kết hợp `AlphaBlend` alpha 37% mượt mà thay cho mặt nạ đơn sắc `DrawStateW`. Bộ nút `TIdeToolBar` (`20px` icon trên nút `30px`) dùng thống nhất cho thanh công cụ chính, thanh Debug và panel API SDK. Đã loại bỏ các panel Form Designer / Object Inspector thử nghiệm chưa hoàn thiện (`.frm` biên tập văn bản và biên dịch `*_ui.pas` qua **Tools -> Compile .frm -> .pas**).
- **Live SDK API Browser & Integrated HTML Docs Viewer (Panel phải)**: Tra cứu toàn bộ SDK qua **`libinfo --search-tsv`** (tách cột chuẩn xác, xử lý sạch tên unit, tự động trỏ `docs\html\unit_*.html` theo `blaise.cfg`). Thanh công cụ panel API dùng toàn bộ nút icon (`Search`, `Insert Symbol`, `+ uses`, `Docs Home`, `Docs Back`, `Open Browser`). Khung chi tiết phía dưới gồm 2 tab:
  - **Pascal Code (`TScintilla`)**: Hiển thị khai báo interface + doc comment (từ `lib-debug`) tô màu cú pháp Object Pascal, tự cuộn tới biểu tượng đang chọn.
  - **HTML Docs (`TRichEdit` + `ide.docviewer`)**: Chuyển đổi trực tiếp tài liệu Javadoc HTML (tiêu đề, bảng, UTF-8 tiếng Việt, khối code Pascal tô màu) sang RTF hiển thị ngay trong IDE theo đúng Light/Dark theme hiện tại, kèm điều hướng lịch sử Back/Home và nút mở trình duyệt đầy đủ.
- **Cấu hình Dự án Trực quan (`Project Options`)**: Mở từ menu **Project -> Cấu hình Dự án Trực quan** hoặc `pbuild gui [project.ini]` với 4 tab cấu hình `project.ini`.
- **Xuất tài liệu API trong IDE**: Menu **Tools -> Xuất tài liệu API SDK (.md / .txt)...** và **Xuất tài liệu Javadoc HTML Site (libinfo)...** gọi `libinfo.exe` và mở ngay tệp Markdown/Text hoặc trình duyệt xem `index.html`.

---

## 5. Tra cứu & Xuất tài liệu kèm BIF `DOCS` (`bin\libinfo.exe`)

Đọc trực tiếp section `.blaise.iface` nhúng sẵn bên trong `.a`/`.o`, **tự động phủ metadata tài liệu (`DOCS`) từ `..\lib-debug\`** (`--debug-lib-dir <dir>`) để chèn doc comment tiếng Anh/Việt và số dòng khai báo `{ line N }` vào kết quả dump, Markdown, Plain Text và HTML Javadoc mà không làm phình thư viện Release `lib\*.a`:

```powershell
# Liệt kê unit và xem doc comment + số dòng (tự đọc từ blaise.cfg / rtl-lib & debug-lib)
bin\libinfo.exe lib\libgui.a
bin\libinfo.exe --unit gui.forms lib\libgui.a
bin\libinfo.exe --unit gui.win32

# Chỉ định rõ thư mục lib-debug khi cần
bin\libinfo.exe --debug-lib-dir lib-debug --unit flat.controls lib\libflatui.a

# Tìm nhanh tên symbol (dạng text cho người dùng hoặc --search-tsv cho IDE)
bin\libinfo.exe --search TFlatButton
bin\libinfo.exe --search-tsv HWND

# Kết xuất tài liệu HTML Javadoc cho 1 unit ra stdout hoặc toàn bộ site offline
bin\libinfo.exe --doc-html gui.win32
bin\libinfo.exe --all --debug-lib-dir lib-debug --export-html docs\html
bin\pbuild.exe docs --html docs\html

# Xuất tài liệu Markdown trực quan (kèm doc comment, bảng thuộc tính/hàm & mẫu sử dụng)
bin\libinfo.exe --debug-lib-dir lib-debug --export-md libflatui_api.md lib\libflatui.a
bin\libinfo.exe --all --debug-lib-dir lib-debug --export-md sdk_all_api.md
```

---

## 6. `bin\rcc.exe` & `bin\frm2pas.exe v1.4.0`

- `rcc.exe [--icon-base N] input.rc output.res`: biên dịch `.rc` (`ICON`, `VERSIONINFO`, `STRINGTABLE`, `RCDATA`, `MANIFEST`, `#define`).
- **Lưu ý về `STRINGTABLE` khi tách nhiều `.rc`**: Theo chuẩn Win32 PE, `STRINGTABLE` lưu theo cụm **16 chuỗi một block** (`block = (ID div 16) + 1`). Khi dùng nhiều file `.rc` (hoặc `.rc` trong thư viện `.a` và `.rc` ở app), hãy chọn dải ID nằm ở các block 16-ID khác nhau (ví dụ file 1 dùng `100..115`, file 2 dùng `200..215`, thư viện dùng `700..715`) để không ghi đè cùng block.
- `frm2pas.exe form.frm [unit_ui.pas]`: chuyển cây đối tượng `.frm` sang Pascal kế thừa **`TForm`** hoặc **`TFrame`** (khi root là `object Name: TFrame`). Tự nhận diện các control của `gui.d2d` (`TD2D*`), `libcoreui.a` (`TUi*`, kể cả `ui.widgets`), `libflatui.a` (`TFlat*`, kể cả `flat.ribbon`) và `lib2dui.a` (`TLineChart`, `TBarChart`, `TPieChart`, `TGaugeControl`, `TSparkline`, `TCanvas2DScene`) để tự động sinh đủ các unit trong mục `uses`.
- **Hỗ trợ Layout khai báo & `TFrame` trong `.frm` (`v1.3.0`–`v1.4.0`)**:
  - `TUiDockLayout`: thuộc tính con `Dock = Top|Bottom|Left|Right|Center` (hoặc `DockSide`, kết hợp `Width`/`Height` làm kích thước cạnh) -> tự sinh `DockTop` / `DockBottom` / `DockLeft` / `DockRight` / `DockCenter`.
  - `TUiFlexLayout`: thuộc tính con `Flex = 1.0` hoặc `FixedSize = 120` -> tự sinh `AddFlex` / `AddFixed`; hỗ trợ node ảo `TUiSpacer` -> `AddSpacer(Size)`.
  - `TUiGridLayout`: thuộc tính container `ColumnSpecs = (1.2, 1.0, 1.0)` / `RowSpecs = (...)` -> `SetColumnSpecs`/`SetRowSpecs`; thuộc tính con `GridCol`, `GridRow`, `ColSpan`, `RowSpan` -> tự sinh `PlaceCell(...)`.
  - `TUiFormLayout`: thuộc tính con `FormLabel = 'Tên:'`, `RowHeight = 28` -> tự sinh `AddRow(...)`; `AutoHeight = True` trên container -> tự tính `Height := RequiredHeight() + 4`.
  - `TUiSplitLayout`: `Slot = Pane1|Pane2` (hoặc tự phân bổ 2 pane con đầu tiên theo thứ tự).
  - Container con bọc nội dung: `TUiScrollLayout` (gắn vào `.Content`), `TFlatExpander` (gắn vào `.Body`), `TCardPanel` (thuộc tính `CardTitle`), `TUiEdges` dùng `Padding = 12` -> `SetPadding(12)`.
  - Tiện ích bổ sung: `Items = (...)` tự sinh `AddItem` / `AddTab` / `AddStep` cho `TFlatNavBar`, `TFlatBreadcrumb`, `TFlatTabBar`, `TFlatStepper`, `TComboBoxEx`; và event chuẩn chữ ký cho `OnSelect`, `OnCommand`, `OnNodeClick`, `OnTabChange`, `OnDrawCell`, `OnSelectCell`, `OnDropFiles`, `OnIdle`, `OnException`, `OnHint`, `OnChange`, `OnClick`. Tự gọi `.Realign()` sau khi lắp xong cây layout.

---

## 7. Trình chuẩn hóa mã nguồn `gofmt`-style `bin\pasfmt.exe` (v2.1.0)

Phân tích dòng token Object Pascal kết hợp stack cấu trúc khối để định dạng tự động hoàn toàn như `gofmt`:
- **Tự động chuẩn hóa**: thụt lề 2 dấu cách (`uses`, `type`, `const`, `var`, `class`/`record` + `private`/`public`, `begin..end`, `try..finally/except`, `repeat..until`, `case..of`, xuống dòng tham số/biểu thức); khoảng cách chuẩn quanh toán tử hai ngôi/một ngôi, ngoặc nhọn generic `TList<Int32>`, con trỏ `^Int32`/`P^`, `;`/`,`/`:`/`..`; viết thường từ khóa Pascal; chuẩn hóa UTF-8 không BOM + LF; bảo toàn chuỗi `'...'#9'...'`, directive `{$...}`, comment nhiều dòng và khối `asm..end`.
- **Cờ lệnh hỗ trợ**:
  ```powershell
  bin\pasfmt.exe -w src\            # (-w / --write / --fix) Format và ghi đè tại chỗ
  bin\pasfmt.exe --check src\       # Kiểm tra (thoát mã 1 nếu có file chưa đúng chuẩn)
  bin\pasfmt.exe -d MyUnit.pas      # In diff từng dòng thay đổi (-d / --diff)
  bin\pasfmt.exe -l src\            # Liệt kê các đường dẫn cần format (-l / --list)
  bin\pasfmt.exe --stdout MyUnit.pas --indent=2
  bin\pasfmt.exe -w --no-indent MyUnit.pas   # Chỉ sửa khoảng trắng/toán tử/từ khóa, giữ nguyên thụt lề cũ
  Get-Content MyUnit.pas -Raw | bin\pasfmt.exe --stdin   # (hoặc dấu '-') đọc stdin, ghi mã đã format ra stdout
  bin\pasfmt.exe --no-verify -w src\          # Bỏ bước kiểm chứng token (không khuyến nghị)
  bin\pasfmt.exe --verify-pair a.pas b.pas   # So sánh luồng token của 2 file (exit 3 nếu khác)
  ```

### 7.1 Đảm bảo an toàn (pasfmt 2.1.0)
- **Không bao giờ làm hỏng mã nguồn**: trước khi ghi/xuất, `pasfmt` so sánh luồng token (định danh không phân biệt hoa/thường, mọi chuỗi/số/toán tử/comment giữ nguyên) giữa bản gốc và bản đã format. Nếu lệch dù 1 token thì **không ghi**, in `[pasfmt] ERROR ... input left unchanged` ra `StdErr` và thoát mã `3` (ở chế độ `--stdout`/`--stdin` trả lại nguyên văn bản gốc).
- **Ghi file nguyên tử**: ghi sang `<file>.pasfmt.tmp` rồi thay thế bằng `MoveFileExW(MOVEFILE_REPLACE_EXISTING)`; lỗi ghi (ví dụ file chỉ đọc) thoát mã `2`, file gốc giữ nguyên và tệp tạm được dọn.
- **Ký tự Tab trong chuỗi `'...'`** và khối `asm` được giữ nguyên từng byte; chỉ Tab ở đầu dòng và trong comment được đổi thành 2 dấu cách.
- **Vùng không format**: mọi dòng từ `// pasfmt:off` (hoặc `{ pasfmt:off }`, `(* pasfmt:off *)`) đến `// pasfmt:on` được sao chép nguyên văn (không `on` thì đến hết file) — dùng cho bảng hằng/ma trận căn cột thủ công.
- **Thụt lề cấu trúc đã sửa**: hàm/thủ tục lồng nhau (`begin` thẳng hàng với tiêu đề của chính nó), thân câu lệnh sau điều kiện nhiều dòng (`if .. and`/`.. then`), nối dòng sau `to`/`downto`, `else` thẳng hàng với `if` gần nhất chưa có `else`, và `TBox<T>=class` (không còn đọc nhầm `>=`).
- **Phần mở rộng**: `.pas`, `.pp`, `.inc`, `.dpr`, `.lpr`, `.dpk`.
- **Mã thoát**: `0` đạt | `1` cần format / cảnh báo `--strict` | `2` lỗi ghi | `3` kiểm chứng token thất bại.

### 7.2 Bộ kiểm thử hồi quy (golden)
```powershell
powershell -ExecutionPolicy Bypass -File tools\pasfmt\tests\run_pasfmt_tests.ps1            # chạy (36 kiểm tra)
powershell -ExecutionPolicy Bypass -File tools\pasfmt\tests\run_pasfmt_tests.ps1 -Update    # sinh lại *.golden.pas (xem diff trước khi commit)
```
Mỗi `cases\<tên>.in.pas` phải: (1) cho ra đúng byte `<tên>.golden.pas`, (2) idempotent (`--check` trên golden thoát `0`), (3) biên dịch được (`pascal.exe --check`). Ngoài ra kiểm thử `--stdin`, BOM/CRLF, ghi nguyên tử, file chỉ đọc (exit 2), Tab trong chuỗi, `pasfmt:off/on`, phần mở rộng `.dpr/.lpr/.dpk` và `--verify-pair`.
