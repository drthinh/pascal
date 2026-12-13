# Mục lục Tài liệu API Tự động (`libinfo 1.3.0`)

Các tài liệu dưới đây được sinh trực tiếp từ metadata `.blaise.iface` bên trong các thư viện tĩnh `.a` tại thư mục `lib\`, kèm cây kế thừa lớp, bảng thuộc tính/phương thức/hằng số và đoạn **Mẫu sử dụng (`Usage Template`)** Pascal minh họa cho từng class và hàm.

> **Website Javadoc HTML offline (có đồ họa SVG cây kế thừa, biểu đồ phụ thuộc chéo thư viện & tìm kiếm tức thì)**: mở [`docs/html/index.html`](../html/index.html).

| Thư viện | Tệp tài liệu | Nội dung chính |
|---|---|---|
| `lib\librtl.a` | [`librtl.md`](librtl.md) | 23 unit runtime cốt lõi (bộ nhớ, chuỗi SSE2, ARC/`[Weak]`, ngoại lệ, toán học, Win32 syscall) |
| `lib\libstdlib.a` | [`libstdlib.md`](libstdlib.md) | 67 unit thư viện chuẩn (Collections, I/O, JSON/XML/TOML/CSV, SQLite, ThreadPool, Crypto, Net/TLS, Async) |
| `lib\libgui.a` | [`libgui.md`](libgui.md) | 19 unit GUI Win32 ComCtl6 (`TSplitButton`, `TCommandLink`, `TIPAddressEdit`, `TComboBoxEx`, `TReBar`, `TPager`, `TPrintDialog`/`TPageSetupDialog`, Direct2D `gui.d2d`, `TCardPanel`, `TCollapsiblePanel`, `TToolTip`, `TBitmap`, `TListView`, `TValueListEditor`) |
| `lib\libcoreui.a` | [`libcoreui.md`](libcoreui.md) | 4 unit nền tảng UI & Layout đáp ứng (`ui.theme`, `ui.layout`, `ui.animate`, `ui.widgets`) |
| `lib\libflatui.a` | [`libflatui.md`](libflatui.md) | 3 unit component Direct2D phong cách Office 2019 (`flat.controls`, `flat.nav`, `flat.ribbon`) |
| `lib\lib2dui.a` | [`lib2dui.md`](lib2dui.md) | 2 unit biểu đồ & Scene 2D Direct2D (`ui2d.charts`, `ui2d.scene`) |

---

## Tạo lại hoặc xuất HTML / Markdown / Text bằng CLI

```powershell
# Xuất toàn bộ website Javadoc HTML offline (SVG cây đối tượng + liên kết chéo thư viện + search)
bin\libinfo.exe --all --export-html docs\html
bin\pbuild.exe docs --html docs\html

# Xuất toàn bộ tất cả thư viện ra một file Markdown duy nhất (hoặc dùng "pbuild docs")
bin\libinfo.exe --all --export-md all_api.md
bin\pbuild.exe docs

# Xuất riêng 1 thư viện hoặc 1 unit dưới dạng Markdown hoặc Plain Text
bin\libinfo.exe --export-md flatui.md lib\libflatui.a
bin\libinfo.exe --export-txt gui_dialogs.txt lib\libgui.a --unit gui.dialogs

# Tìm kiếm symbol tức thì trên toàn SDK
bin\libinfo.exe --search TLineChart
```
