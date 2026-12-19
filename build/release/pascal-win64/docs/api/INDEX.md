# Mục lục Tài liệu API Tự động (`libinfo`)

Các tài liệu dưới đây được sinh trực tiếp từ metadata `.blaise.iface` (kèm thông tin debug từ `lib-debug\*.a`) tại thư mục `lib-debug\` / `lib\`, gồm cây kế thừa lớp, bảng thuộc tính/phương thức/hằng số, bảng chẩn đoán lỗi/lint/exception và đoạn **Mẫu sử dụng (`Usage Template`)** Pascal minh họa cho từng class và hàm.

> **Website Javadoc HTML offline (SVG cây kế thừa, liên kết chéo thư viện, trang `errors.html` + `debug.html` + `delphi.html`, so sánh dung lượng Release vs `lib-debug`, tìm kiếm tức thì)**: mở [`docs/html/index.html`](../html/index.html).

| Thư viện / Tài liệu | Tệp tài liệu | Nội dung chính |
|---|---|---|
| `lib-debug\librtl.a` | [`librtl.md`](librtl.md) | 23 unit runtime cốt lõi (bộ nhớ, chuỗi SSE2, ARC/`[Weak]`, ngoại lệ, toán học, Win32 syscall) |
| `lib-debug\libstdlib.a` | [`libstdlib.md`](libstdlib.md) | 75 unit thư viện chuẩn (Collections, I/O, JSON/XML/TOML/CSV, SQLite, ThreadPool, Crypto, HTTP/HTTPS, Async) |
| `lib-debug\libnet_mail.a` | [`libnet_mail.md`](libnet_mail.md) | 8 unit mạng & email (`Net.Http.*`, `Net.Mail.*`, SMTP/POP3/IMAP, WebSocket) |
| `lib-debug\libgui.a` | [`libgui.md`](libgui.md) | 21 unit GUI Win32 ComCtl6 (`TForm`, `TSplitButton`, `TCommandLink`, `TIPAddressEdit`, `TComboBoxEx`, `TReBar`, `TPager`, `TColorBox`, `TValueListEditor`, `TPrintDialog`, Direct2D `gui.d2d`, `TCardPanel`, `TListView`) |
| `lib-debug\libcoreui.a` | [`libcoreui.md`](libcoreui.md) | 4 unit nền tảng UI & Layout đáp ứng (`ui.theme`, `ui.layout`, `ui.animate`, `ui.widgets`) |
| `lib-debug\libflatui.a` | [`libflatui.md`](libflatui.md) | 7 unit component Direct2D phong cách Office 2019 (`flat.controls`, `flat.inputs`, `flat.nav`, `flat.ribbon`, ...) |
| `lib-debug\lib2dui.a` | [`lib2dui.md`](lib2dui.md) | 2 unit biểu đồ & Scene 2D Direct2D (`ui2d.charts`, `ui2d.scene`) |
| `lib-debug\libdb.a` | [`libdb.md`](libdb.md) | 5 unit dữ liệu & data-aware controls (`db.core`, `db.mem`, `db.sqlite`, `db.controls`, `db`) |
| `lib-debug\libdelphi.a` | [`libdelphi.md`](libdelphi.md) | 43 unit facade tương thích Delphi 7 / Delphi 2010–XE (`Forms`, `Controls`, `StdCtrls`, `Vcl.*`, `Winapi.*`, `Data.DB`, `IniFiles`, `Registry`, `ShellAPI`) |
| Danh mục chẩn đoán SDK | [`ERROR_CATALOG.md`](ERROR_CATALOG.md) | Toàn bộ mã lỗi biên dịch, `LINT-001..013`, runtime/ARC/OPDF và hướng dẫn khắc phục (`libinfo --explain`) |

---

## Tạo lại hoặc xuất HTML / Markdown / Text bằng CLI

```powershell
# Xuất toàn bộ website Javadoc HTML offline (kèm so sánh Release vs lib-debug, errors.html, debug.html, delphi.html)
bin\libinfo.exe --export-html docs\html --debug-lib-dir lib-debug lib-debug\*.a
bin\pbuild.exe docs --html docs\html

# Xuất danh mục lỗi & lint ra Markdown hoặc tra cứu giải thích chi tiết
bin\libinfo.exe --export-errors docs\api\ERROR_CATALOG.md
bin\libinfo.exe --list-errors
bin\libinfo.exe --explain LINT-006

# Xuất riêng 1 thư viện hoặc 1 unit dưới dạng Markdown hoặc Plain Text
bin\libinfo.exe --export-md libdelphi.md lib-debug\libdelphi.a
bin\libinfo.exe --export-txt gui_dialogs.txt lib-debug\libgui.a --unit gui.dialogs

# Tìm kiếm symbol tức thì trên toàn SDK
bin\libinfo.exe --search TPageControl
```
