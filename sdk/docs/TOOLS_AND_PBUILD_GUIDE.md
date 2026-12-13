# Hướng dẫn Công cụ & Xây dựng Dự án (`pascal.exe`, `pbuild.exe`, Debugger, `libinfo.exe`)

---

## 1. Trình biên dịch `bin\pascal.exe`

`pascal.exe` là bản biên dịch tối ưu hóa chuyên biệt cho **Windows x64 (`windows-x86_64`)** do **Nguyễn Đức Thịnh** (`dr.nguyenducthinh@gmail.com`) phát triển mở rộng từ Blaise compiler (kèm linker PE nội bộ, `bin\blaise.cfg` tự trỏ `..\lib` và **bộ icon mặc định theo ngữ cảnh** trong `bin\assets\`: `app_gui.ico` cho ứng dụng GUI và `app_console.ico` cho ứng dụng Console).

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
- Toàn bộ 8 công cụ trong `bin\` đều có icon đa độ phân giải (16/32/48/256px) và `VERSIONINFO` riêng (`pascal.exe`, `pbuild.exe`, `rcc.exe`, `frm2pas.exe`, `libinfo.exe`, `pdr.exe`, `pdr-dap.exe`, `opdf_dump.exe`).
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

## 2. Trình quản lý dự án `bin\pbuild.exe` (v2.2.0)

### Lệnh hỗ trợ
- `pbuild build   [mode] [--force] [dir|project.ini]` — Build tăng dần (incremental) + tự động build chuỗi phụ thuộc **`deps=`**
- `pbuild rebuild [mode] [dir|project.ini]` — Xóa `.pbuild-cache` của mode hiện tại và build lại từ đầu
- `pbuild run     [mode] [dir|project.ini]` — Build (tăng dần) và chạy file `.exe`
- `pbuild test    [mode] [dir|project.ini]` — Build và chạy kèm tham số trong `test-args=` (ví dụ `--test`)
- `pbuild debug   [dir|project.ini]` — Build debug (`-O0 --debug --debug-opdf`) và chạy kịch bản `debug.pdr` qua `pdr.exe` nếu có (hoặc in lệnh mở `pdr.exe`)
- `pbuild graph   [dir|project.ini]` — In cây phụ thuộc liên dự án (DAG) từ `deps=`
- `pbuild clean   [--all] [dir|project.ini]` — Xóa nhị phân đầu ra, `.pbuild-cache`, `*_ui.pas` (thêm `--all` để dọn cả các dự án trong `deps=`)
- `pbuild inspect <libinfo args...>` — Gọi nhanh `libinfo.exe`
- `pbuild docs    [--html [dir] | libinfo]` — Xuất tài liệu API Markdown/Text hoặc Website Javadoc HTML (`--html docs\html`) qua `libinfo.exe`
- `pbuild gui     [dir|project.ini]` — Mở hộp thoại **Cấu hình Dự án Trực quan (`pascal_ide --project-options`)**
- `pbuild init-gui <dir>` / `pbuild init-console <dir>` — Tạo khung dự án mới theo chuẩn `{$APPTYPE}` + `{$R}` + `--debug`

### Build liên dự án (`deps=`) & Build tăng dần (Incremental Build)
- Khai báo **`deps=..\calc_obj; ..\math_lib; ..\greeter_dll`** trong `project.ini`: `pbuild` duyệt đệ quy (kèm kiểm tra chu trình) để build từng dự án con trước, sau đó tự động nối:
  - Dự án con `type=obj` (`.o`) -> thêm thư mục đầu ra vào `--unit-path`
  - Dự án con `type=lib` (`.a`) -> thêm file `.a` vào `--lib`
  - Dự án con `type=dll` (`.dll`) -> tự động copy `.dll` cạnh `.exe` đầu ra
- **Incremental build**: `pbuild` lưu cache per-unit `.o` riêng theo từng mode tại `.pbuild-cache\<mode>\` kèm `build.stamp`. Lần build sau kiểm tra timestamp của mã nguồn (`.pas`, `.inc`, `.frm`, `.rc`, `.res`, `.ico`, `.xml`, `project.ini`), đầu ra của `deps=` và `.a`; nếu không đổi sẽ bỏ qua biên dịch với thông báo `[pbuild] Up-to-date: ...`! Dùng `pbuild rebuild` hoặc `--force` khi cần ép biên dịch lại.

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

## 3. Bộ công cụ Gỡ lỗi OPDF (`pdr.exe`, `pdr-dap.exe`, `opdf_dump.exe`)

- **Gỡ lỗi OPDF có thực sự cần thiết?** Có hai nhu cầu khác nhau:
  1. Kiểm tra rò rỉ bộ nhớ ARC hàng ngày: dùng **`pascal.exe --debug`** (hoặc `pbuild test --debug`) là đủ, gọn và cho báo cáo leak trực tiếp.
  2. Gỡ lỗi tương tác Win64 (đặt breakpoint theo dòng `.pas`, xem biến local, stack trace): cần section debug `.opdf` sinh bởi **`--debug-opdf`** (nếu không cần breakpoint cấp source, hoàn toàn có thể build `-Os` không kèm `.opdf` để file nhỏ nhất).
- **Phân biệt 3 công cụ** (nếu chạy không tham số sẽ chỉ chờ hoặc cần `<binary>` + flag nên dễ tưởng "không xuất kết quả"):
  - **`pdr.exe`**: trình gỡ lỗi dòng lệnh tương tác (REPL) cho người dùng cuối, hoặc chạy kịch bản tự động qua `pdr --batch --source debug.pdr <app.exe>`.
  - **`pdr-dap.exe`**: máy chủ giao thức **DAP (Debug Adapter Protocol)** nói JSON-RPC `Content-Length` qua `stdin/stdout` để IDE (VS Code / Hexagram) kết nối, không phải công cụ chạy tay.
  - **`opdf_dump.exe`**: công cụ đọc/kiểm tra bảng dòng, hàm, biến trong binary có section `.opdf` (`opdf_dump.exe <app_dbg.exe>`).
- **Cờ biên dịch bổ sung trên `pascal.exe`**:
  - `-j N` / `--jobs N`: biên dịch song song các unit theo DAG (tối đa 8 luồng).
  - `--debug-pdb`: nhúng CodeView `RSDS` (PE DataDirectory #6) và xuất tệp `.pdb` chuẩn MSF 7.00 chứa các symbol `.text` còn sống.

---

## 4. `pascal_ide.exe`: Project Options GUI, API Docs & Form Designer (.frm)

- **Cấu hình Dự án Trực quan (`Project Options`)**: Mở từ menu **Biên dịch -> Cấu hình Dự án Trực quan** hoặc từ dòng lệnh bằng `pbuild gui [project.ini]` / `pascal_ide.exe --project-options <project.ini>`. Hộp thoại gồm 4 tab trực quan:
  1. **Chung & Trình biên dịch**: Chọn tên dự án, `type` (`gui`/`console`/`dll`/`lib`/`obj`), tệp `main`, tệp `output`, `mode` & `optimize`, `-d defines`, `test-args`.
  2. **Form (.frm), Icon & Tài nguyên**: Chọn `.ico`, `.xml` manifest, danh sách `.frm` (có nút `^`/`v` sắp thứ tự), `.rc`, `.res`.
  3. **Thư mục, Thư viện & Thứ tự phụ thuộc**: Quản lý `unit-path`, `lib` (`.a`/`.o`), và sắp xếp thứ tự biên dịch liên dự án **`deps=`**.
  4. **Xem trước `project.ini`**: Kiểm tra chính xác nội dung tệp cấu hình trước khi lưu.
- **Xuất tài liệu API trong IDE**: Menu **Điều hướng -> Xuất tài liệu API SDK (.md / .txt)...** và **Xuất tài liệu Javadoc HTML Site (libinfo)...** gọi `libinfo.exe` và mở ngay tệp Markdown/Text hoặc trình duyệt xem `index.html`.
- **Interactive Visual Form Designer**: Khi mở tệp `.frm` trong `bin\pascal_ide.exe`, khung bên phải tự bật Form Designer (`TFrmPreviewBox`) song song với mã nguồn Scintilla (bảng công cụ `+Btn/+Lbl/+Edit/+Chk/+Pnl/+List`, tay cầm kéo thả 8px grid, xem trước tự động cây layout `TUiDockLayout`/`TUiFlexLayout`/`TUiGridLayout`/`TUiFormLayout`/`TUiSplitLayout`, nút `Sinh mã .pas (frm2pas)`).

---

## 5. Tra cứu & Xuất tài liệu thư viện không cần mã nguồn (`bin\libinfo.exe v1.3.0`)

Đọc trực tiếp section `.blaise.iface` nhúng sẵn bên trong `.a` và `.o`:

```powershell
# Liệt kê toàn bộ unit trong thư viện
bin\libinfo.exe lib\libgui.a
bin\libinfo.exe lib\libflatui.a

# Xem toàn bộ interface Pascal (const, type, class, method, property, function)
bin\libinfo.exe lib\libflatui.a flat.controls

# Tìm nhanh tên symbol trên tất cả thư viện lib\*.a
bin\libinfo.exe --search TLineChart

# Xuất Website Javadoc HTML offline (có đồ thị SVG phụ thuộc chéo thư viện, cây kế thừa class SVG, link loại dữ liệu & search A-Z)
bin\libinfo.exe --all --export-html docs\html
bin\pbuild.exe docs --html docs\html

# Xuất tài liệu Markdown trực quan (kèm cây kế thừa class, bảng thuộc tính/hàm & mẫu sử dụng)
bin\libinfo.exe --export-md libflatui_api.md lib\libflatui.a
bin\libinfo.exe --all --export-md sdk_all_api.md
bin\libinfo.exe --export-md - lib\libgui.a --unit gui.dialogs

# Xuất dạng văn bản thuần (Plain Text) có cấu trúc
bin\libinfo.exe --export-txt lib2dui_api.txt lib\lib2dui.a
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
