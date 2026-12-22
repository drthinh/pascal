# Cẩm nang Chuyển đổi cho Người dùng Delphi 7 / Delphi 2010 (Migration Guide)

| Mã tài liệu | Phiên bản | Ngày cập nhật | Trạng thái | Người phụ trách |
|---|---|---|---|---|
| **DOC-006** | `v1.7` | `2026-12-22` | Hoạt động | Nhóm SDK Blaise Win64 |

Tài liệu này giúp lập trình viên quen thuộc **Delphi 7 / Delphi 2010 / Object Pascal truyền thống** chuyển mã sang **Blaise / `pascal.exe` (Windows x64)** nhanh chóng mà không vướng các lỗi ngữ nghĩa thường gặp.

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
| Include & `{$IF}` | `{$I file.inc}`, `{$IF expr}` | Hỗ trợ **`{$I file}`** và **`{$IF}`** (từ v0.17.0) | Ưu tiên tách `unit` (`uses`) khi có thể |
| Quản lý `for` & `const` | Lỏng hơn ở vài case | Biến đếm `for` bất biến; cấm gán `const`; `implementation` phải lặp đúng tên tham số; bắt buộc bounds-check mọi mảng/chuỗi | Dùng biến đếm riêng, không gán/truyền `var`/`out` biến vòng `for` |
| Store-before-release (ARC) | — | Gán managed lưu giá trị mới trước rồi mới release giá trị cũ; vi phạm refcount khi kết thúc destructor dừng với **Runtime error 204** | Bảng đăng ký toàn cục (như `GHwndVals`, `GTimers`) tự unregister trong `Destroy` phải dùng mảng non-owning (`Pointer` hoặc `[Weak]`) |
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
| `SysUtils`, `StrUtils`, `Classes`, `Math`, `DateUtils`, `Contnrs` | Cùng tên unit trong **`libstdlib.a`** | Đã biên dịch sẵn 106 unit (gồm cả `Security.*`, `TLS 1.3`, `X.509`, `Sync.Atomics`, `IO.Channels` từ upstream) |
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

---

## 5. Đề xuất mở rộng & tổ chức thư viện theo chuẩn Delphi 2010 (Clean-Room)

> **Nguyên tắc bản quyền (Clean-Room)**: Chỉ giữ sự tương đồng về **tên unit, tên lớp, chữ ký hàm/biến công khai** theo tài liệu đặc tả công khai nhằm phục vụ khả năng tương thích mã nguồn; **tuyệt đối không sao chép mã nguồn** từ Delphi/Embarcadero. Toàn bộ mã trong `libs/delphi/src/` (`IOUtils`, `SyncObjs`, `Clipbrd`, `CheckLst`, `FileCtrl`, `ExtDlgs`, ...) đều được viết mới độc lập trên API Win32/Blaise. Việc dùng tên file/unit tương tự API công khai (như `SysUtils`, `Classes`, `Forms`, `IOUtils`, `SyncObjs` vốn cũng được FreePascal/Lazarus sử dụng) không vi phạm bản quyền mã nguồn, miễn không sao chép implementation hay thương hiệu gây nhầm lẫn.

### Độ phủ hiện tại
- **`libdelphi.a` (`libs/delphi/src/`, 68 unit)**: Đã phủ phần cốt lõi của Winapi/System/VCL/Data/Datasnap theo chuẩn Delphi 2010+ gồm 43 unit nền (`Windows`/`Winapi.Windows`, `Types`/`System.Types`, `UITypes`/`System.UITypes`, `IniFiles`/`System.IniFiles`, `Registry`/`System.Win.Registry`, `ShellAPI`/`Winapi.ShellAPI`, `Graphics`/`Vcl.Graphics`, `Controls`/`Vcl.Controls`, `StdCtrls`/`Vcl.StdCtrls`, `Buttons`/`Vcl.Buttons`, `Menus`/`Vcl.Menus`, `ActnList`/`Vcl.ActnList`, `Mask`/`Vcl.Mask`, `Printers`/`Vcl.Printers`, `ExtCtrls`/`Vcl.ExtCtrls`, `ComCtrls`/`Vcl.ComCtrls`, `Grids`/`Vcl.Grids`, `Forms`/`Vcl.Forms`, `Dialogs`/`Vcl.Dialogs`, `Data.DB`, `DBCtrls`/`Vcl.DBCtrls`, `DBGrids`/`Vcl.DBGrids`) **+ 25 unit bổ sung** (`IOUtils`/`System.IOUtils`, `SyncObjs`/`System.SyncObjs`, `Clipbrd`/`Vcl.Clipbrd`, `CheckLst`/`Vcl.CheckLst`, `FileCtrl`/`Vcl.FileCtrl`, `ExtDlgs`/`Vcl.ExtDlgs`, `ImgList`/`Vcl.ImgList`, `ValEdit`/`Vcl.ValEdit`, `DBClient`/`Datasnap.DBClient`, `System.Diagnostics`, `System.RegularExpressions`, `System.NetEncoding`, `System.Hash`, `System.JSON`, `System.Zip`, `System.Threading`).
- **`libstdlib.a` (108 unit)**: Đã có `SysUtils`, `Classes`, `StrUtils`, `DateUtils`, `Math`, `Contnrs`, `Generics.Collections`, `Generics.Defaults`, `Sync.Atomics`, `IO.Channels`, `IO.Process`, `IO.Watch`, `Uuid`, `Data.Uuid.V7`, `Xml.*`, `Data.Xlsx`, `Json.*`, `Text.Regex`, `Encoding.*`, `Compression.Zip`, `Numerics.Decimal`, `Security.*`, `Net.Tls.*`.
- **`libgui.a` (23 unit)**: Đã bổ sung **`gui.imaging`** (GDI+ PNG/JPEG/BMP/GIF/TIFF save/load/resize/crop/grayscale) và **`gui.tray`** (`TTrayIcon`, `Shell_NotifyIconW`).

### Nguyên tắc tổ chức kiến trúc (Native-First + Thin-Delphi-Facade)
- **Triển khai gốc ở thư viện tương ứng trước**: mọi logic tái sử dụng (không đặc thù riêng Delphi) phải đặt ở thư viện native (`libs/stdlib_ext` → `libstdlib.a`, `libs/gui` → `libgui.a`, `libs/coreui` → `libcoreui.a`, `libs/flatui` → `libflatui.a`, `libs/ui2d` → `libui2d.a`, `libs/db` → `libdb.a`).
- **Lớp mỏng trên `libdelphi.a`**: `libs/delphi/src/` chỉ chứa facade/alias mỏng bọc các thư viện native (trừ các unit chỉ dành riêng cho tương thích Delphi như `FmtBcd`/`ClassicPascalTypes`), tránh kéo theo một loạt khai báo không mong muốn vào ứng dụng Blaise thuần.
- **Tổ chức tầng UI & 2D (từ `CHG-2026-012`)**:
  - `libcoreui.a` (**3 unit**): chỉ chứa lõi `ui.theme`, `ui.layout`, `ui.animate`.
  - `libflatui.a` (**8 unit**): chứa `flat.*` và `ui.widgets`.
  - `libui2d.a` (**5 unit**, đổi tên từ `lib2dui.a`): `ui2d.math`, `ui2d.canvas`, `ui2d.charts`, `ui2d.scene`, `ui2d.diagram`.
  - `libstdlib.a` (**121 unit**): đã gộp 8 unit từ `libnet_mail.a` cũ (`Net.Ftp*`, `Net.Imap`, `Net.Mail.Reply`, `Net.Nntp*`, `Net.Pop3`, `Net.Smtp`).
- Nhờ dead-code elimination ở bước link PE, gộp archive hoặc thêm thin alias **không làm phình file `.exe` cuối**.

### Lộ trình bổ sung đề xuất (3 đợt)

| Đợt | Unit đề xuất (chuẩn Delphi 2010 / RTL hiện đại) | Lớp / API chính | Trạng thái |
|---|---|---|---|
| **Đợt 1** (Cốt lõi RTL & GUI) | `IOUtils` (`System.IOUtils`) | `TPath`, `TFile`, `TDirectory` | ✅ Đã triển khai clean-room |
| | `SyncObjs` (`System.SyncObjs`) | `TCriticalSection`, `TEvent`, `TCountdownEvent`, `TSemaphore` | ✅ Đã triển khai clean-room |
| | `Clipbrd` (`Vcl.Clipbrd`) | `TClipboard`, `Clipboard` | ✅ Đã triển khai clean-room |
| | `ImgList` (`Vcl.ImgList`) | `TCustomImageList`, `TImageList` | ✅ Đã đóng gói |
| | `ValEdit` (`Vcl.ValEdit`) | `TValueListEditor` | ✅ Đã đóng gói |
| | `CheckLst` (`Vcl.CheckLst`) | `TCheckListBox` | ✅ Đã triển khai clean-room |
| **Đợt 2** (Thin Aliases lên `libstdlib.a` / `libdb.a`) | `System.Diagnostics` | `TStopwatch` | ✅ Đã đóng gói |
| | `System.RegularExpressions` | `TRegEx`, `TMatch` | ✅ Đã đóng gói |
| | `System.NetEncoding` | `TNetEncoding` (Base64/URL/HTML) | ✅ Đã đóng gói |
| | `System.Hash` | `THashSHA1`, `THashSHA2`, `THashMD5` (kèm HMAC) | ✅ Đã đóng gói |
| | `System.JSON` | `TJSONObject`, `TJSONArray`, `TJSONValue`, `ParseJSONValue` | ✅ Đã đóng gói |
| | `System.Zip` | `TZipFile`, `TZipReader`, `TZipWriter` | ✅ Đã đóng gói |
| | `DBClient` (`Datasnap.DBClient`) | `TClientDataSet` | ✅ Đã đóng gói |
| **Đợt 3** (Nâng cao VCL/RTL) | `FileCtrl` (`Vcl.FileCtrl`) | `DirectoryExists`, `ForceDirectories`, `SelectDirectory`, `MinimizeName` | ✅ Đã triển khai clean-room |
| | `ExtDlgs` (`Vcl.ExtDlgs`) | `TOpenPictureDialog`, `TSavePictureDialog` | ✅ Đã triển khai clean-room |
| | `TypInfo` (`System.TypInfo`) | Thin facade lên `sys.rtti` (`TRttiRegistry`, `RegisterEnum`, `GetEnumName`/`Value`, `RegisterProp`, `ListProps`) | ✅ Đã triển khai clean-room (`CHG-2026-012`) |
| | `System.Messaging` | Thin facade lên `sys.messaging` (`TMessageBus`, `TTextMessage`, `TIntMessage`, `Subscribe`/`Publish`) | ✅ Đã triển khai clean-room (`CHG-2026-012`) |
| | `ComObj` (`System.Win.ComObj`) | Thin facade lên `win32.com` (`CoInitializeEx`, `CreateClassID`, `ProgIDToClassID`, `ProgIdExists`, `TComSession`) | ✅ Đã triển khai clean-room (`CHG-2026-012`) |
| | `System.Net.HttpClient` | Thin facade lên upstream `Net.Http.Client` (`THttpClient`, `THttpClientResponse`) | ✅ Đã đóng gói (`CHG-2026-012`) |
| | `REST.Client` | Thin facade lên native `Net.Rest` (`TRestClient`, `TRestResponse`) | ✅ Đã đóng gói (`CHG-2026-012`) |
| | `Vcl.Edge` (WebView2) | Phụ thuộc runtime/DLL ngoài `WebView2Loader.dll` | ⏳ Tạm hoãn |
| | `FmtBcd` (`Data.FmtBcd`) | `TBcd` thập phân chính xác bọc `Numerics.Decimal` (`StrToBcd`, `BcdAdd`/`Sub`/`Mul`/`Div`/`RoundTo`) | ✅ Đã triển khai clean-room (`CHG-2026-011`) |
| | `Variants` (`System.Variants`) | Kiểu biến thể động | ⏳ Kế hoạch tiếp theo |
| **Đợt B & C** (Mở rộng `libdb.a` / `libstdlib.a`) | `db.odbc` (`libdb.a`) | `TOdbcConnection`, `TOdbcDataset` trên `odbc32.dll` | ✅ Đã triển khai clean-room (`CHG-2026-011`) |
| | `Report.Pdf` (`libstdlib.a`) | Pure-Pascal PDF 1.4 writer (`TPdfDocument`, `TPdfPage`, Base-14 fonts, bảng) | ✅ Đã triển khai clean-room (`CHG-2026-011`) |
| | `Net.Rest` (`libstdlib.a`) | `TRestClient`, `TRestResponse` trên `Net.Http.Client` + `Json.Parser` | ✅ Đã triển khai clean-room (`CHG-2026-011`) |

---

## 6. Xử lý lỗi `try..except` và lỗi phần cứng Win64 (`0xC0000005`)

### Vì sao chương trình crash ngay lập tức dù đã bọc `try..except`?
Trong các bản sửa trước (ví dụ lỗi gọi con trỏ hàm `nil` trong tab Network của `10_task_manager`), việc bọc `try..except` không ngăn được crash `0xC0000005` do **4 nguyên nhân kiến trúc**:

1. **`try..except` của Blaise chỉ bắt ngoại lệ phần mềm (Pascal Exception)**: chỉ các lỗi phát sinh từ lệnh `raise` (đi qua hàm runtime `_Raise`) mới kích hoạt unwind sang khối `except`.
2. **Startup mặc định (`runtime.start.windows.pas`) kết thúc tiến trình trực tiếp trong VEH**: handler đăng ký qua `AddVectoredExceptionHandler(1, @FaultHandler)` bắt các mã lỗi CPU (`$C0000005` Access Violation, `$C0000094` Integer Divide by Zero, `$C00000FD` Stack Overflow, ...), ghi `Runtime error: access violation (0xC0000005)` ra stderr rồi gọi thẳng `TerminateProcess()`, **không chuyển đổi** thành `EAccessViolation`.
3. **Startup tối giản (`mode=minimal`, `runtime.start.minimal.windows.pas`) không đăng ký VEH**: nên Windows kết thúc process ngay khi CPU ném lỗi phần cứng.
4. **Ranh giới callback Win32 `WndProc`**: các sự kiện UI được gọi từ `user32.dll!DispatchMessageW`. Một ngoại lệ Pascal không được bắt bên trong `WndProc` không thể unwind an toàn xuyên qua stack frame C/OS của Windows.

### Chiến lược phòng vệ và khắc phục 3 tầng *(ĐÃ TRIỂN KHAI & MỞ RỘNG — `CHG-2026-009`)*

1. **Tầng ứng dụng**: kiểm tra `nil` cho mọi con trỏ lấy từ `GetProcAddress` / `LoadLibraryW` và kiểm tra biên buffer Win32 API (áp dụng trong `task_winapi.pas`, bao gồm `FindFileLocks` sửa đúng `RmRegisterResources`, `UInt32` handle, `TRmProcessInfo` 668 byte và `ERROR_MORE_DATA = 234`).
2. **Tầng GUI (`gui.controls.pas` / `gui.forms.pas`)**: bọc toàn bộ dispatch sự kiện trong `WinControlWndProc` bằng `try..except`, chuyển tiếp về `SetAppExceptionHook` → `Application.HandleException` (fallback `MessageBoxW`), đồng thời ghi log có dấu thời gian ra **`%TEMP%\blaise_gui_errors.log`** (`AppendGuiErrorLog`, không bao giờ ném lỗi thứ cấp).
3. **Tầng Runtime (`runtime.exc.pas` / `sysutils.pas` / `runtime.start.windows.pas`)**:
   - Thêm chốt chống đệ quy `threadvar g_in_hw_fault` (`_TryEnterHwFault` / `_LeaveHwFault`, reset trong `_Raise` trước `_blaise_longjmp`).
   - Mở rộng ánh xạ mã lỗi CPU trong `FaultHandler` → `_HardwareFaultTrampoline` → `RaiseAccessViolation`:
     - `$C0000005` → `EAccessViolation` (đã kiểm chứng cả dereference con trỏ `nil` lẫn gọi con trỏ hàm `nil`).
     - `$C0000094` → `EDivByZero`.
     - `$C0000095` → `EIntOverflow`.
     - `$C000008C` → `ERangeError`.
     - `$C000008D..$C0000093` → `EMathError`.
     - `$C000001D` → `EExternalException`.
   - Lưu ý: dùng `mode=release` (không dùng `mode=minimal`) cho ứng dụng cần cơ chế VEH này. Riêng `$C00000FD` (Stack Overflow) vẫn để handler ghi stderr và thoát an toàn vì không còn đủ stack để unwind.

---

## 7. Chuyển đổi tự động với `blaise-migrate.exe` & Lưu ý v0.17.0 (`Runtime error 204`)

1. **Quét & chuyển đổi tự động bằng `bin\blaise-migrate.exe`** (36 rule `MIG-*`, đóng gói từ Blaise v0.17.0):
   ```powershell
   bin\blaise-migrate.exe --rules
   bin\blaise-migrate.exe --fix --report migration_report.md src\
   ```
   Tự động sửa các cấu trúc tương đương ngữ nghĩa (`MIG-CALLCONV`, `MIG-GENERICKW`, `MIG-UNIT`, `MIG-RENAME`, `MIG-FREEANDNIL`, `MIG-PARENS`, ...) và xuất báo cáo Markdown chỉ rõ mục cần đọc cho các đoạn phải thiết kế lại (như `Variant`, 0-based strings, `FindFirst`).
2. **Store-before-release & `Runtime error 204`**:
   - Khi gán vào đích managed, Blaise `v0.17.0` **lưu giá trị mới trước rồi mới release giá trị cũ** để destructor đọc biến đó luôn thấy giá trị mới/`nil`.
   - Khi destructor kết thúc mà refcount khác `CLASS_DYING` (có tham chiếu giữ lại thoát khỏi destructor hoặc bị over-release bởi tham chiếu không sở hữu), chương trình dừng với **`Runtime error 204`** (ở chế độ `--debug`, thông báo nêu rõ tên class).
   - **Quy tắc cho bảng registry toàn cục**: không lưu `Self` bằng strong reference trong mảng toàn cục nếu `Destroy` tự xóa `Self` khỏi mảng đó (trong `libs/gui`, `GHwndVals` và `GTimers` đã được chuyển sang mảng `Pointer` non-owning).
