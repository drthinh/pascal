# Cẩm nang Chuyển đổi cho Người dùng Delphi 7 (Migration Guide)

Tài liệu này giúp lập trình viên quen thuộc **Delphi 7 / Object Pascal truyền thống** chuyển mã sang **Blaise / `pascal.exe` (Windows x64)** nhanh chóng mà không vướng các lỗi ngữ nghĩa thường gặp.

---

## 1. Bảng so sánh nhanh Delphi 7 vs Blaise

| Khía cạnh | Delphi 7 (Win32) | Blaise / `pascal.exe` (Win64) | Cách xử lý tương thích |
|---|---|---|---|
| Kiến trúc mục tiêu | Win32 (32-bit) | **Windows x64 (`windows-x86_64`)** | Thay `Int32`/`Pointer` cẩn thận khi tính offset con trỏ |
| Kiểu `Integer`, `Double`... | Tích hợp sẵn | Tên gốc là `Int32`, `Float64`, `Int` (64-bit) | Thêm **`uses ClassicPascalTypes;`** hoặc dùng `Int32`/`Float64` |
| Chỉ mục `string` | **1-based** (`S[1]`), `Copy(S,1,N)`, `Pos()=0` | **0-based** (`S[0]`), `Copy(S,0,N)`, `Pos()=-1` | Luôn rà soát lại mọi vòng lặp và `Pos`/`Copy`/`Delete`! |
| Kiểu `Char` | Kiểu 1 byte/2 byte riêng | **Không có kiểu `Char` riêng** (dùng `Byte` / `string`) | `for B in S` (với `B: Byte`), `#10` -> byte, không dùng `Char` |
| Quản lý bộ nhớ | Thủ công (`Create`/`Free`) | **ARC tự động** + `[Weak]` / `[Unretained]` | Giữ `Free` cho tài nguyên OS hoặc dùng ARC; vòng tham chiếu gắn `[Weak]` |
| Biến vòng lặp `for` | Sửa được nhẹ ở vài case | Cấm lồng 2 `for` dùng chung 1 biến đếm `I` | Đổi biến đếm khác nhau hoặc dùng `while` |
| Gọi hàm Win32 | `stdcall` | `cdecl` (ABI x64 thống nhất trên Win64) | Viết `cdecl; external 'kernel32' name '...';` |
| Nhúng Form & Resource | `{$R *.dfm}`, `{$R *.res}` | **`{$R *.frm}`**, **`{$R *.rc}`**, **`{$R *.res}`** | Có thể đặt trực tiếp `{$R}` trong `.pas` hoặc `form=` / `rc=` trong `project.ini` |
| Include & `{$IF}` | `{$I file.inc}`, `{$IF expr}` | **Không hỗ trợ** `{$I}` / `{$IF}` | Tách code thành `unit` (`uses`) và dùng `{$IFDEF SYM}` |
| Tìm file thư mục | `FindFirst` / `FindNext` / `FindClose` | **`io.files` (`ListDirectory`)** | Dùng `ListDirectory(Path)` trả về mảng `TDirEntry` |
| Unit kết thúc `begin` | Hỗ trợ `begin ... end.` ở unit | Dùng **`initialization ...`** và **`finalization ...`** | Đổi `begin` cuối unit thành `initialization` |
| Biểu diễn `True` với WinAPI | Tương tự `LongBool` | `Boolean` là 1 byte, API Win32 nhận `Int32` | Dùng `Int32` (`<> 0`) cho `BOOL` trả về từ DLL Win32 |

---

## 2. Năm cạm bẫy phổ biến nhất khi port từ Delphi 7

### Cạm bẫy 1: Chỉ mục chuỗi 0-based và `Pos` trả về `-1`
Trong Delphi 7:
```pascal
if Pos('abc', S) > 0 then
  Part := Copy(S, 1, 3);
First := S[1];
```
Trong **Blaise (BẮT BUỘC sửa)**:
```pascal
if Pos('abc', S) >= 0 then
  Part := Copy(S, 0, 3);
FirstByte := S[0]; { Trả về Byte, dùng Chr(FirstByte) nếu cần 1-char string }
```

### Cạm bẫy 2: `Double`, `Integer`, `Cardinal`, `Word` không có sẵn khi không dùng `ClassicPascalTypes`
Blaise chuẩn hóa kiểu nguyên/thực theo bit (`Int32`, `UInt32`, `Int64`, `Float64`). Nếu biên dịch báo:
`Semantic error: Unknown type 'Double' ...` -> Chỉ cần thêm:
```pascal
uses
  ClassicPascalTypes, SysUtils, Classes;
```
Lưu ý: khi dùng `gui.*` (Clean-Room GUI không phụ thuộc `libstdlib.a` để giữ `.exe` siêu nhẹ ~110 KB), hãy dùng **`Int32`**, **`UInt32`**, **`Float64`**, **`Int`**, **`UInt8`** trực tiếp để không kéo `ClassicPascalTypes`/`SysUtils` vào file EXE tối giản.

### Cạm bẫy 3: UTF-8 mặc định thay cho ANSI/WideString
- `string` trong Blaise là **UTF-8**.
- Khi gọi Win32 API (`*W`), luôn dùng bảng chuyển từ `gui.win32` (`Utf8ToWide`, `WideToUtf8`, `WidePtr(TWideBuf)`) hoặc `Encoding.Utf16` trong `libstdlib.a`.
- Không truyền trực tiếp `PChar(S)` cho hàm Win32 Unicode `*W`! Chỉ dùng `PChar(S)` cho hàm ANSI `*A` khi nội dung là ASCII/UTF-8.

### Cạm bẫy 4: `stdcall` và cấu trúc bản ghi trên 64-bit
- Windows 64-bit sử dụng một quy ước gọi hàm thống nhất (Win64 ABI); trong Blaise viết **`cdecl`**.
- Mọi con trỏ (`Pointer`, `HWND`, `HDC`, `HICON`, `HANDLE`) có kích thước **8 byte**. Khi khai báo `record` truyền vào Win32 API (`TOpenFileNameW`, `TNotifyIconDataW`, `THdItemW`), cần chèn padding `UInt32` chuẩn theo căn chỉnh 8-byte của Win64!

### Cạm bẫy 5: Vòng tham chiếu trong mô hình ARC
- Trong GUI clean-room (`gui.classes`), `TComponent.FOwner` và `TControl.FParent` đều được đánh dấu **`[Weak]`**.
- Khi bạn tự thiết kế lớp cha-con có trỏ ngược về nhau, hãy gắn `[Weak]` ở con trỏ trỏ ngược lên cha để giải phóng bộ nhớ tự động sạch sẽ (kiểm tra nhanh bằng `pascal.exe --debug`).

---

## 3. Ánh xạ các thư viện quen thuộc sang SDK

| Thành phần quen thuộc (Delphi 7) | Unit tương ứng trong SDK | Ghi chú |
|---|---|---|
| `Windows` | `gui.win32` (cho GUI) hoặc `external 'kernel32'/'user32'` | Tự chứa mọi hằng số & Win32 API chính |
| `SysUtils`, `StrUtils`, `Classes`, `Math`, `DateUtils`, `Contnrs` | Cùng tên unit trong **`libstdlib.a`** | Đã biên dịch sẵn 64 unit |
| `Generics.Collections`, `Generics.Defaults` | Cùng tên unit trong **`libstdlib.a`** | Hỗ trợ `TList<T>`, `TDictionary<K,V>`, `TStack<T>`... |
| `Forms`, `Controls`, `StdCtrls`, `Buttons`, `ExtCtrls`, `Menus`, `ComCtrls`, `Dialogs`, `Grids`, `ActnList`, `Graphics` | **`libdelphi.a`** (`Forms`, `Vcl.Forms`, `Controls`, `Vcl.Controls`, ...) hoặc `gui.*` | Dùng trực tiếp tên unit Delphi 7 / 2010 qua `libdelphi.a` (đã link sẵn trong `blaise.cfg`) hoặc `gui.*` clean-room |
| `IniFiles`, `Registry`, `ShellAPI`, `Mask`, `Printers` | **`IniFiles`/`System.IniFiles`**, `Registry`/`System.Win.Registry`, `ShellAPI`, `Mask`, `Printers` | Hoặc gọi trực tiếp `gui.inifiles`, `gui.registry`, `gui.shell`, `gui.mask`, `gui.printers` |
| `DB`, `Data.DB`, `DBCtrls`, `DBGrids` | **`Data.DB`**, **`DBCtrls`/`Vcl.DBCtrls`**, **`DBGrids`/`Vcl.DBGrids`** | Ánh xạ lên `libdb.a` (`db.core`, `db.mem`, `db.sqlite`, `db.controls`) kèm `EDatabaseError` |
| `TFormBorderStyle` / `TBorderStyle`, `TPosition`, `TWindowState` | Có cả trong `gui.forms` và `Forms`/`Vcl.Forms` | Hỗ trợ `poScreenCenter`, `bsSizeable`, `bsDialog`, `wsNormal`..`wsMaximized` |
| `InputQuery` / `InputBox` | `Dialogs` / `Vcl.Dialogs` / `gui.forms` | Chuẩn hóa Unicode Win32 |
| `FreeAndNil(Obj)` | `Obj.Free(); Obj := nil;` | Giải phóng tường minh kết hợp ARC trong Blaise (dùng `var := nil;` khi cần drop ref) |
| `.dfm` form | `.frm` + **`frm2pas.exe`** (hoặc **`{$R *.frm}`**) | Sinh class `T<Name>Base = class(TForm)` |
| `brcc32.exe` + `.rc` | **`rcc.exe`** (hoặc **`{$R *.rc}`**) | Tự động sinh `.rsrc` PE vào `.exe`/`.dll`/`.o`/`.a` |

---

## 4. Quy trình khuyến nghị khi port một ứng dụng mới

1. Dùng `bin\pbuild.exe init-gui TenApp` (hoặc tham khảo **`examples\36_delphi_compat_app`** nếu port thẳng mã nguồn VCL/Data.DB dùng `libdelphi.a`).
2. Tra cứu nhanh chữ ký hàm/class chính xác trong `libstdlib.a`, `libgui.a`, `libdb.a`, `libdelphi.a` bằng **`bin\libinfo.exe`** (hoặc mở `docs\html\delphi.html` / `pascal_ide.exe`):
   ```cmd
   bin\libinfo.exe --search ReadString lib\libgui.a
   bin\libinfo.exe lib\libdelphi.a Forms
   bin\libinfo.exe --explain EDatabaseError
   ```
3. Kiểm tra rò rỉ bộ nhớ ARC bằng **`pbuild debug`** / **`pbuild test --debug`** (tự động dùng `lib-debug\*.a` đầy đủ ngữ cảnh & symbol OPDF) trước khi phát hành ở **`pbuild build --minimal`** (`-Os`) hoặc **`--release`** (`-O2`). Lưu ý xóa event handler trên Form (`Btn.OnClick := nil;`) và set `Form := nil` trước khi thoát để đạt `0 leaks`.
