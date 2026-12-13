# Mục lục Tài liệu API Tự động (`libinfo 1.2.0`)

Các tài liệu dưới đây được sinh trực tiếp từ metadata `.blaise.iface` bên trong các thư viện tĩnh `.a` tại thư mục `lib\`, kèm cây kế thừa lớp, bảng thuộc tính/phương thức/hằng số và đoạn **Mẫu sử dụng (`Usage Template`)** Pascal minh họa cho từng class và hàm.

| Thư viện | Tệp tài liệu | Nội dung chính |
|---|---|---|
| `lib\librtl.a` | [`librtl.md`](librtl.md) | 23 unit runtime cốt lõi (bộ nhớ, chuỗi SSE2, ARC/`[Weak]`, ngoại lệ, toán học, Win32 syscall) |
| `lib\libstdlib.a` | [`libstdlib.md`](libstdlib.md) | 67 unit thư viện chuẩn (Collections, I/O, JSON/XML/TOML/CSV, SQLite, ThreadPool, Crypto, Net/TLS, Async) |
| `lib\libgui.a` | [`libgui.md`](libgui.md) | 19 unit GUI Win32 ComCtl6, HiDPI PerMonitorV2, Direct2D/DirectWrite (`gui.d2d`), `TCardPanel`, `TCollapsiblePanel`, `TToolTip`, `TBitmap`, `TListView`, `TValueListEditor`, Dialogs |
| `lib\libcoreui.a` | [`libcoreui.md`](libcoreui.md) | 3 unit nền tảng UI hiện đại (`ui.theme`, `ui.layout`, `ui.animate`) |
| `lib\libflatui.a` | [`libflatui.md`](libflatui.md) | 2 unit component phẳng hiện đại (`flat.controls`, `flat.nav`) |
| `lib\lib2dui.a` | [`lib2dui.md`](lib2dui.md) | 2 unit biểu đồ & Scene 2D Direct2D (`ui2d.charts`, `ui2d.scene`) |

---

## Tạo lại hoặc xuất riêng từng unit bằng CLI

```powershell
# Xuất toàn bộ tất cả thư viện ra một file Markdown duy nhất (hoặc dùng "pbuild docs")
bin\libinfo.exe --all --export-md all_api.md
bin\pbuild.exe docs

# Xuất riêng 1 thư viện hoặc 1 unit dưới dạng Markdown hoặc Plain Text
bin\libinfo.exe --export-md flatui.md lib\libflatui.a
bin\libinfo.exe --export-txt gui_dialogs.txt lib\libgui.a --unit gui.dialogs

# Tìm kiếm symbol tức thì trên toàn SDK
bin\libinfo.exe --search TLineChart
```
