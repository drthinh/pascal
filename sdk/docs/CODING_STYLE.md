# Blaise Win64 SDK — Quy chuẩn Coding Style & Ownership Standard

Quy chuẩn lập trình Object Pascal chính thức cho toàn bộ dự án **Blaise Windows x64 SDK** (`libs/gui/`, `libs/db/`, `libs/delphi/`, `libs/ui2d/`, `libs/coreui/`, `libs/flatui/`, `libs/stdlib_ext/`, `tools/`, `tools/ide/pascal_ide/`, `sdk/examples/`, `sdk/tests/`).

Mục tiêu: duy trì tính nhất quán, an toàn bộ nhớ ARC/Win32/Direct2D, hiệu năng cao và dễ bảo trì khi phát triển nhiều phân hệ.

---

## 1. Mã hóa file & Định dạng trắng (Whitespace / Layout)

| Quy tắc | Chuẩn bắt buộc | Ghi chú |
|---|---|---|
| **Encoding** | UTF-8 **không BOM** | Hỗ trợ tiếng Việt trực tiếp trong string/comment |
| **Line ending** | **LF** (`\n`) | Không dùng CRLF (`\r\n`) hoặc CR đơn lẻ |
| **Thụt lề (Indent)** | **2 dấu cách (2 spaces)** mỗi cấp | Tuyệt đối **không dùng Tab (`\t`)** |
| **Khoảng trắng cuối dòng** | **Không có** | `pasfmt --fix` tự động cắt bỏ |
| **Dòng trống liên tiếp** | Tối đa **1 dòng trống** | Không để 2+ dòng trống liên tiếp |
| **Kết thúc file (EOF)** | Đúng **1 ký tự `\n`** | Tránh nhiễu `git diff` |
| **Độ dài dòng** | Khuyến nghị **<= 120 ký tự** | Dùng `pasfmt --strict` để siết khi review |

---

## 2. Chữ hoa / chữ thường & Quy ước đặt tên (Naming Conventions)

- **Từ khóa Pascal dành riêng viết thường toàn bộ (`lowercase`)**:
  `unit`, `program`, `library`, `interface`, `implementation`, `uses`, `type`, `var`, `const`, `resourcestring`, `threadvar`, `begin`, `end`, `if`, `then`, `else`, `for`, `to`, `downto`, `do`, `while`, `repeat`, `until`, `case`, `of`, `try`, `finally`, `except`, `on`, `raise`, `procedure`, `function`, `constructor`, `destructor`, `property`, `class`, `record`, `object`, `set`, `array`, `file`, `packed`, `inherited`, `and`, `or`, `xor`, `not`, `div`, `mod`, `shl`, `shr`, `in`, `is`, `as`, `nil`, `with`, `goto`, `label`, `inline`, `asm`.
- Không tự ý đổi casing bên trong `'...'`, comment `//`/`{}`/`(* *)`, directive `{$...}`, khối `asm ... end`, hoặc tên field sau dấu `.` / `&`.

| Thành phần | Quy ước | Ví dụ đúng |
|---|---|---|
| **Unit & Tên file** | `nhóm.tên_con` viết thường | `unit gui.controls;` (`gui.controls.pas`), `db.core`, `flat.base` |
| **Class / Record / Enum** | `T` + `PascalCase` | `TWinControl`, `TMemDataset`, `TFlatButton` |
| **Interface / Exception / Pointer** | `I` / `E` / `P` + `PascalCase` | `IVecMetric`, `ESqliteError`, `PNMHdr` |
| **Field (private/protected)** | `F` + `PascalCase` | `FCaption`, `FRadius`, `FDataSource` |
| **Tham số hàm/thủ tục** | `A` + `PascalCase` | `AOwner`, `AValue`, `AFieldIndex` |
| **Biến cục bộ / Method / Property** | `PascalCase` | `RowCount`, `RefreshData()`, `ClientWidth` |
| **Event type & Event property** | Type `T...Event`, property **`On...`** | `TNotifyEvent`, `OnChange`, `OnClick`, `OnValidationChanged` |
| **Hằng số (`const`)** | `UPPER_SNAKE_CASE` | `FLAT_VK_RETURN`, `FLAT_DEFAULT_RADIUS` |
| **Giá trị Enum** | Tiền tố 2–3 chữ thường theo nhóm + `PascalCase` | `alNone`, `fvPrimary`, `ftString`, `dsBrowse`, `nbFirst` |

**Tránh**: `snake_case` cho tên class/method/biến, tên viết tắt tối nghĩa, tên biến 1 ký tự ngoài chỉ số vòng lặp ngắn (`I`, `J`, `K`, `R`, `C`).

---

## 3. Hệ kiểu Blaise (Type System)

Blaise dùng hệ kiểu riêng, **không dùng các kiểu Delphi/TP cũ làm kiểu chính**:

| Mục đích | Kiểu chuẩn Blaise | Kiểu cần tránh |
|---|---|---|
| Chỉ số mảng động / kích thước tự nhiên 64-bit | `Int` | `NativeInt`, `PtrInt` |
| Tọa độ GUI, số đếm, độ dài control | `Int32` | `Integer` |
| Kích thước file, giá trị nguyên 64-bit | `Int64` | `LongInt` |
| Giá trị không âm, DPI, Win32 flags/styles | `UInt32` / `UInt64` | `Cardinal`, `DWORD` |
| Số thực | `Float32` / `Float64` | `Real`, `Double`, `Single` |
| Logic | `Boolean` | `ByteBool`, `LongBool` |
| Chuỗi UTF-8 (0-based) | `string` | `AnsiString`, `ShortString`, `WideString` |

---

## 4. Cấu trúc Unit, Class & Property

### 4.1 Thứ tự thành phần trong một unit
1. Comment đầu file mô tả vai trò và các thành phần chính của unit.
2. Khai báo `unit ...;`.
3. `interface` → `uses` theo thứ tự tầng phụ thuộc (**không vòng lặp**):
   `SysUtils`/`Math`/`Classes`/`Streams`/`Data.*` → `gui.*` → `ui.*` → `flat.*`/`ui2d.*` → `db.*` → unit ứng dụng.
4. `const` (công khai) → `type` → hàm/thủ tục công khai → `implementation`.

### 4.2 Thứ tự thành viên trong `class`
1. `private`: các trường `F...`, helper methods nội bộ, getter/setter `Get*`/`Set*`.
2. `protected`: các phương thức `virtual` / `override`, các hook sự kiện (`Do*`, `Handle*`).
3. `public`: `constructor Create`, `destructor Destroy`, API công khai, `property` (mọi sự kiện đều có tiền tố `On*`).
- Không public field trực tiếp trên control/component; luôn bọc qua `property`.
- Không tạo god procedure xử lý tất cả nhánh dài hàng trăm dòng; tách helper gọn theo nhóm trách nhiệm.

### 4.3 Quy tắc viết Property Setter & Layout Batching
- Thuộc tính có side-effect (như `Radius`, `Padding`, `Gap`, `Variant`, `Text`) **phải** dùng setter `write Set...`: kiểm tra biên (clamp), so sánh thay đổi (`if FRadius <> AValue`), cập nhật trường rồi mới `Invalidate()` / `Realign()`.
- Các container bố cục (`TUiStackLayout`, `TUiFlexLayout`, `TUiGridLayout`, `TUiWrapLayout`, `TUiDockLayout`, `TUiFormLayout`, `TUiSplitLayout`) kế thừa `TUiLayoutContainer` (`TLayoutContainer`): dùng `BeginUpdate()` / `EndUpdate()` khi thay đổi nhiều thuộc tính liên tiếp để chỉ `Realign()` một lần.

---

## 5. Hợp đồng sở hữu ARC, `[Weak]` & Tài nguyên Win32/D2D

Trình biên dịch Blaise dùng **ARC (Automatic Reference Counting)** cho toàn bộ đối tượng `class`, mảng động và chuỗi. Vì ARC không thu gom được chu trình tham chiếu mạnh (strong reference cycle), mọi thư viện SDK phải tuân thủ hợp đồng sở hữu sau:

1. **`Owner` (`TComponent.FComponents`) vs `Parent` (`TWinControl.FControls`)**:
   - `FOwner` (`Create(AOwner)`) gắn `[Weak]`; mảng `FComponents` của owner giữ strong reference và giải phóng ngược trong `TComponent.Destroy`.
   - `FParent` gắn `[Weak]`; mảng `FControls` của parent chỉ giữ danh sách con trực quan/layout/Z-order (`SetLength(FControls, 0)` khi hủy), **không** gọi `.Free()` trên `FControls` để tránh double-free khi `Owner <> Parent`.
   - Khi tạo control động: luôn dùng `Ctrl := TX.Create(Form); Ctrl.Parent := Panel;` để `Form.Free()` dọn sạch toàn bộ cây.
2. **Tham chiếu ngược (Back-reference), Observer & DataLink**:
   - Mọi class phụ trợ tham chiếu ngược về owner/control (`TFlatInnerEdit.FOwnerBox`, `TUiSplitBar.FOwnerSplit`, `TDBEditLink.FControl`, `TDBGridLink.FGrid`, `TDBNavLink.FNav`, `TDataLink.FDataSource`, `TField.FDataSet`, `TDataSource.FDataSet`) **bắt buộc** gắn `[Weak]`.
   - Danh sách observer (`TUiThemeManager.FSubs`, `TDataSet.FDataSources`, `TDataSource.FLinks`) dùng wrapper box chứa trường `[Weak]` và dọn phần tử đã về `nil`.
3. **Dọn dẹp trong `destructor Destroy`**:
   - Luôn gán `nil` cho mọi event delegate (`FOnClick := nil`, `FOnChange := nil`, `Before*/After* := nil`) để cắt chu trình `Control -> Closure(Form) -> Control`.
   - Gán `nil` cho trường `[Weak]` của đối tượng con trỏ ngược về `Self` trước khi `inherited Destroy()`.
   - Mọi control đăng ký `UiThemeManager().SubscribeControl(Self)` phải gọi `UiThemeManager().UnsubscribeControl(Self)` trong `Destroy`; mọi tween phải gọi `FTween.Stop()` và `FTween.OnStep := nil`.
4. **COM, Win32 Handle & Direct2D**:
   - Giao diện COM (`ID2D1*`, `IDWrite*`) phải gọi `SafeReleaseCom()` trong `ReleaseResources()` và `Destroy()`.
   - Offscreen bitmap (`CreateOffscreen`) do caller quản lý và phải gọi `.Free()`.
   - Mẫu `DoPaint` Direct2D **bắt buộc** kiểm tra `BeginPaint()` **trước** `try` và chỉ đặt `D.EndPaint()` trong `finally`:
     ```pascal
     if (D = nil) or (not D.BeginPaint(Handle, EffectiveDpi(), PW, PH)) then
     begin
       inherited DoPaint();
       Exit;
     end;
     try
       { vẽ Direct2D }
     finally
       D.EndPaint();
     end;
     ```

---

## 6. Hiệu năng, Bảo mật & Kiểm thử

### 6.1 Hiệu năng (Performance)
- Không gọi `SetLength()` tăng từng phần tử một bên trong vòng lặp paint/load lớn; cấp phát trước theo kích thước hoặc gấp đôi dung lượng (`Cap := Cap * 2`).
- Virtualize hoặc cắt viewport cho danh sách/bảng lớn (`TListView` với `LVS_OWNERDATA`, `TFlatDataGrid`, `TFlatListBox`, `TFlatTreeView`).
- Chuỗi Blaise là **0-based**: duyệt `0 to Length(S) - 1`, dùng `Copy(S, Start0, Count)`.

### 6.2 Bảo mật & Độ tin cậy
- Trình sinh mã (`frm2pas`): luôn escape chuỗi/ký tự đặc biệt (`'` → `''`) trước khi nội suy vào mã Pascal.
- File & Clipboard/DragDrop (`HDROP`): kiểm tra tồn tại và chuẩn hóa đường dẫn trước khi đọc/ghi.
- Registry: `TRegistry` mở với quyền tối thiểu cần thiết (`KEY_READ` / `KEY_WRITE`), tránh `KEY_ALL_ACCESS` khi chỉ đọc.
- Script build (`rebuild-sdk-win64.ps1`, `build-release.ps1`): không hardcode đường dẫn máy cá nhân; xác thực `pascal.exe` đầu vào trước khi đóng gói.

### 6.3 Kiểm thử & Quy trình tích hợp
- Test mới đặt trong `sdk/tests/` (console hoặc `{$APPTYPE GUI}` tự đóng, thoát mã `0`).
- Bắt buộc vượt qua kiểm tra rò rỉ bộ nhớ với `-d BLAISE_MEM_DEBUG` / `--debug` (exit code `0`, output không có `leak`).
- Chạy `pascal.exe --check` kiểm tra cú pháp/ngữ nghĩa mọi unit đã sửa; chạy `sdk\tests\run_tests.ps1` (bao gồm regression test `frm2pas`) khi sửa `runtime`/`gui`/`tools`.
- Khi thay đổi thư viện, chạy `scripts\win64\rebuild-sdk-win64.ps1` (và tuyệt đối không chạy PE optimizer lên `pascal.exe` sau khi đã build `lib/*.a`).
- Commit trên nhánh `master` theo quy ước Conventional Commits: `feat(gui): ...`, `fix(flatui): ...`, `refactor(coreui): ...`.

---

## 7. Kiểm soát tuân thủ 3 lớp (`pasfmt.exe`, `pbuild.exe`, `pascal.exe --lint`, `pascal_ide.exe`, Git hook)

Dự án áp dụng **mô hình 3 lớp** trực tiếp vào công cụ phát triển và quy trình biên dịch:

### Lớp 1 — Hình thức, Căn lề & Định dạng tự động (`pasfmt.exe v2.1.0` + `pascal_ide` + `pbuild fmt`)
```powershell
# Kiểm tra / tự động format toàn bộ mã nguồn tương tự gofmt (thụt lề 2 dấu cách + khoảng cách toán tử + lowercase từ khóa)
pasfmt.exe --check libs/gui libs/db libs/delphi libs/ui2d libs/coreui libs/flatui libs/stdlib_ext tools tools/ide/pascal_ide sdk\examples sdk\tests
pasfmt.exe -w      libs/gui libs/db libs/delphi libs/ui2d libs/coreui libs/flatui libs/stdlib_ext tools tools/ide/pascal_ide sdk\examples sdk\tests

# Xem diff không ghi file / liệt kê file sai / xuất stdout / đổi cỡ thụt lề
pasfmt.exe -d      MyUnit.pas
pasfmt.exe -l      src\
pasfmt.exe --stdout --indent=2 MyUnit.pas

# Đọc stdin (dùng cho IDE/editor), bảo vệ vùng không format, và an toàn ghi file
Get-Content MyUnit.pas -Raw | pasfmt.exe --stdin
#   // pasfmt:off ... // pasfmt:on   -> sao chép nguyên văn (bảng căn cột thủ công)
#   -w luôn kiểm chứng token + ghi nguyên tử; lỗi => exit 3 (verify) / 2 (ghi), file gốc không đổi

# Qua pbuild (hoặc bật fmt=check / fmt=fix trong project.ini)
pbuild.exe fmt --check
pbuild.exe fmt
```
- `pasfmt v2.1.0` phân tích dòng token Pascal và tự động chuẩn hóa: thụt lề khối lệnh (`uses`/`type`/`const`/`var`/`class`/`record`/`begin..end`/`try`/`repeat`/`case`), khoảng cách chuẩn quanh toán tử 2 ngôi/1 ngôi (`:=`, `=`, `+`, `-`, `*`, `/`, `<`, `>`), generic `TList<Int32>`, con trỏ `^T`/`P^`, dấu `,`/`;`/`:`/`..`, ép thường từ khóa Pascal, bỏ BOM/CRLF/khoảng trắng dư, đồng thời giữ nguyên tuyệt đối chuỗi Unicode, directive `{$...}`, comment nhiều dòng và khối `asm..end`.
- Trong `pascal_ide`: mở từ menu **Edit → Chuẩn hóa định dạng mã nguồn (`pasfmt`)** để format tab hiện tại, tự nạp lại nội dung giữ nguyên con trỏ và chạy kiểm tra lại ngay.

### Lớp 2 — Cổng kiểm tra trước Commit & Runtime (`pre-commit` + `run_tests.ps1`)
- Cài hook Git một lần: `powershell -ExecutionPolicy Bypass -File scripts\install-git-hooks.ps1`.
- Mỗi lần `git commit`, hook `.git/hooks/pre-commit` tự chạy `pasfmt.exe --check` và `pascal.exe --check --lint` trên các file `.pas`/`.pp`/`.inc` đang stage (đặt `PAS_LINT_STRICT=1` để chặn commit khi còn cảnh báo lint).
- Bộ test tự động `sdk\tests\run_tests.ps1` chạy kiểm thử `--debug` / `-d BLAISE_MEM_DEBUG` bắt buộc đạt **0 memory leak** trên `test_suite`, `gui_stress`, `test_gui_wave1_ext`, `test_db` và regression test `frm2pas` + `pascal --lint`.

### Lớp 3 — Phân tích tĩnh AST/Semantic tích hợp thẳng trong `pascal.exe`
Trình biên dịch `pascal.exe` kiểm tra **15 quy tắc ngữ nghĩa/kiến trúc (`LINT-001`..`LINT-015`)**:
- `LINT-001`..`008`: Kiểu Delphi cũ, đảo tầng `uses`, quy ước đặt tên `T/E/I/F/On*`, public field trên control, thiếu `[Weak]` ở back-reference, `Destroy` thiếu `inherited Destroy` hoặc quên `FOn* := nil`, property hình ảnh ghi thẳng vào field thay vì `Set*`, routine quá `180` dòng (`--lint-max-lines <N>`).
- `LINT-009`..`015`: Chi tiết tên (`P*` pointer, `A*` tham số, `UPPER_SNAKE_CASE` hằng), `DoPaint` đặt `BeginPaint` sai chỗ hoặc thiếu `EndPaint` trong `finally`, lớp `SubscribeControl`/`FTween` thiếu dọn ở `Destroy`, `SetLength(..., Length+1)` trong vòng lặp, vòng lặp chuỗi 0-based `1 to Length(S)`, `.Create()` cục bộ thiếu `try..finally`, đảo thứ tự visibility / trùng `uses`.
- Bỏ qua cục bộ ngay trong mã nguồn bằng pragma `{$LINT OFF LINT-004}` ... `{$LINT ON LINT-004}` hoặc `// lint-disable-next-line LINT-004`.
- Xem giải thích tiếng Việt kèm nguyên nhân + code mẫu sai/đúng cho mọi mã lỗi/lint: `libinfo.exe --explain LINT-006` hoặc `libinfo.exe --list-errors`.
- Thư viện debug tùy chọn (step-into RTL/SDK bằng `pdr`/`pascal_ide`): `powershell -ExecutionPolicy Bypass -File scripts\win64\rebuild-sdk-win64.ps1 -WithDebugLibs` sinh `build\release\pascal-win64\lib-debug\*.a`, được `pbuild debug` tự động ưu tiên khi tồn tại.
```powershell
# 1. Xuất cảnh báo ra console (StdErr) kèm biên dịch hoặc kiểm tra cú pháp
pascal.exe --check --lint --source MyUnit.pas
pascal.exe --lint --source App.pas --output bin\App.exe

# 2. Chế độ nghiêm ngặt & tùy biến rule (thoát mã 1 nếu có cảnh báo lint)
pascal.exe --check --lint-strict --lint-disable LINT-004 --lint-max-lines 200 --source MyUnit.pas

# 3. Xuất đồng thời ra file báo cáo (.txt dễ đọc hoặc .json lines)
pascal.exe --check --lint --lint-out lint_report.txt --source MyUnit.pas
pascal.exe --check --lint --diagnostics=json --lint-out lint_report.json --source MyUnit.pas

# 4. Tích hợp qua pbuild / project.ini ([metadata], [hooks], [profile.*], cache .rc/.frm/.res)
pbuild.exe lint
pbuild.exe lint --strict --lint-out lint_report.txt
pbuild.exe lint --full project.ini
pbuild.exe build --fmt-check --lint-strict project.ini
```

### Quy tắc bổ sung sau đợt đồng bộ upstream #1 (`graemeg/blaise` → `3624e9d8`)
- **Trùng tên tham số (`f098bdef`)**: phần `implementation` bắt buộc lặp lại đúng tên tham số đã khai báo ở `interface`.
- **`[Weak]` / `[Unretained]`**: không truyền slot `[Weak]`/`[Unretained]` vào tham số `var` hoặc `out`; gán `nil` hoặc kiểm tra trước khi dùng để tránh race.
- **Bảo mật / Crypto**: ưu tiên dùng unit chính chủ `Security.Random`, `Security.Kdf`, `Security.Gcm` (và `Security.Crypto.THmac`) thay vì tự viết lại thuật toán crypto.
- **Phân tích tĩnh mở rộng**: chạy `pbuild lint --full [project.ini]` để kết hợp `pascal.exe --lint` (`LINT-001..015`) với `blaise-guard.exe` (`BL-0000..3002`, cấu hình tại `blaise-guard.json`).
- Trong `pascal_ide`: `CheckFileDiagnostics` gọi `pascal.exe --check --lint --diagnostics=json` nên mọi cảnh báo `[LINT-xxx]` hiện trực tiếp ở bảng **Problems** và gạch dưới ngay trong trình soạn thảo Scintilla.

---

## 8. Mẫu Control Chuẩn Tuân Thủ CODING_STYLE.md

```pascal
{
  My Custom Control - ví dụ chuẩn CODING_STYLE.md
}
unit my.custom.control;

interface

uses
  gui.win32,
  gui.classes,
  gui.graphics,
  gui.controls,
  gui.d2d,
  ui.theme;

type
  TMyCustomControl = class(TD2DPaintBox)
  private
    FValue: Int32;
    FRadius: Int32;
    procedure SetValue(AValue: Int32);
    procedure SetRadius(AValue: Int32);
  protected
    procedure DoPaint; override;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    property Value: Int32 read FValue write SetValue;
    property Radius: Int32 read FRadius write SetRadius;
  end;

implementation

constructor TMyCustomControl.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  Width := 200;
  Height := 100;
  FValue := 0;
  FRadius := 6;
  UiThemeManager().SubscribeControl(Self);
end;

destructor TMyCustomControl.Destroy;
begin
  UiThemeManager().UnsubscribeControl(Self);
  inherited Destroy();
end;

procedure TMyCustomControl.SetValue(AValue: Int32);
begin
  if FValue <> AValue then
  begin
    FValue := AValue;
    Invalidate();
  end;
end;

procedure TMyCustomControl.SetRadius(AValue: Int32);
begin
  if AValue < 0 then AValue := 0;
  if FRadius <> AValue then
  begin
    FRadius := AValue;
    Invalidate();
  end;
end;

procedure TMyCustomControl.DoPaint;
var
  D: TD2DCanvas;
  RC: TRect;
  PW, PH: UInt32;
begin
  if Handle = nil then Exit;
  GetClientRect(Handle, @RC);
  if RC.Right > RC.Left then PW := UInt32(RC.Right - RC.Left) else PW := 1;
  if RC.Bottom > RC.Top then PH := UInt32(RC.Bottom - RC.Top) else PH := 1;

  D := D2D;
  if (D = nil) or (not D.BeginPaint(Handle, EffectiveDpi(), PW, PH)) then
  begin
    inherited DoPaint();
    Exit;
  end;
  try
    D.Clear(UiColorToD2D(UiCurrentTheme().Surface, 255));
    { vẽ nội dung Direct2D }
  finally
    D.EndPaint();
  end;
end;

end.
```
