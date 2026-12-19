# Hướng dẫn Ngôn ngữ Blaise Object Pascal (Windows x64)

Blaise là trình biên dịch **Object Pascal hiện đại** tạo mã máy gốc Windows x86-64 (`windows-x86_64`) không phụ thuộc MinGW/MSVC/GCC. Tài liệu này tóm tắt đầy đủ ngữ pháp và đặc tính cốt lõi của ngôn ngữ.

---

## 1. Kiểu dữ liệu cơ bản

Blaise sử dụng tên kiểu tường minh về độ rộng bit:

| Kiểu gốc Blaise | Ý nghĩa | Độ rộng |
|---|---|---|
| `Int8` / `UInt8` / `Byte` | Số nguyên có dấu / không dấu 8-bit | 1 byte |
| `Int16` / `UInt16` | Số nguyên có dấu / không dấu 16-bit | 2 bytes |
| `Int32` / `UInt32` | Số nguyên có dấu / không dấu 32-bit | 4 bytes |
| `Int64` / `UInt64` | Số nguyên có dấu / không dấu 64-bit | 8 bytes |
| `Int` / `UInt` | Số nguyên theo kích thước con trỏ nền tảng (64-bit trên Win64) | 8 bytes |
| `Float32` / `Float64` | Số thực IEEE-754 đơn / kép | 4 / 8 bytes |
| `Boolean` | Giá trị logic `True` / `False` | 1 byte |
| `Pointer`, `PChar`, `PByte` | Con trỏ thô và con trỏ byte | 8 bytes |
| `string` | Chuỗi UTF-8 bất biến/đếm tham chiếu ARC, **chỉ mục 0-based** | Con trỏ dữ liệu |

> **Lưu ý**: Các tên kiểu cổ điển (`Integer`, `Cardinal`, `SmallInt`, `Word`, `Double`, `Single`, `LongInt`, `Extended`, `Real`...) nằm trong unit opt-in **`ClassicPascalTypes`** của `libstdlib.a` (`uses ClassicPascalTypes;`).

---

## 2. Chuỗi (`string`) và Duyệt ký tự

- Chuỗi là UTF-8, đếm độ dài và đếm tham chiếu (ARC), **đánh chỉ mục từ 0**:
  ```pascal
  var
    S: string;
    B: Byte;
  begin
    S := 'Pascal';
    { S[0] = Ord('P'), S[5] = Ord('l'), S[Length(S) - 1] = Ord('l') }
    WriteLn('First byte=', S[0], ' Sub=', Copy(S, 0, 3), ' Pos=', Pos('cal', S));
    for B in S do
      Write(Chr(B));
  end;
  ```
- Không có kiểu `Char` tách rời: `S[I]` và `#N` trả về giá trị byte; ký tự literal 1 byte (`'A'`) tự chuyển đổi thành chuỗi hoặc hằng byte tùy ngữ cảnh.
- Hỗ trợ chuỗi nhiều dòng với dấu ba nháy đơn `'''...'''` và `case` trên biểu thức `string`.

---

## 3. Quản lý bộ nhớ bằng ARC & `[Weak]` / `[Unretained]`

- `class`, `string`, `array of T`, `interface` và closure (`reference to`) được quản lý bằng **Automatic Reference Counting (ARC)** — trình biên dịch tự động tăng/giảm tham chiếu và giải phóng khi ra khỏi phạm vi.
- Để tránh vòng tham chiếu (ví dụ `Child.Parent` hoặc `Component.Owner`), dùng thuộc tính `[Weak]` hoặc `[Unretained]`:
  ```pascal
  type
    TChild = class
    private
      [Weak] FOwner: TObject;
    end;
  ```
- Gọi `.Free()` vẫn hợp lệ khi cần giải phóng tức thời theo ngữ nghĩa cổ điển, nhưng tránh lạm dụng nếu đã có ARC quản lý.

---

## 4. Lập trình hướng đối tượng, Record, Generics & Closures

- **Class, Inheritance, Interface, Properties**:
  ```pascal
  type
    TAnimal = class
    protected
      FName: string;
    public
      constructor Create(const AName: string); virtual;
      function Speak(): string; virtual; abstract;
      property Name: string read FName write FName;
    end;
  ```
- **Record có phương thức, property và `class operator`** (operator overloading: `Add`, `Subtract`, `Equal`, `Implicit`, `Explicit`...).
- **Generics** đầy đủ cho `class`, `record`, `interface`, hàm/phương thức và **suy luận kiểu tự động** (`diamond`):
  ```pascal
  var List: TList<Int32>;
  ```
- **Anonymous methods & Closures (`reference to function/procedure`)**:
  ```pascal
  type
    TIntFunc = reference to function(X: Int32): Int32;
  ```

---

## 5. Toán tử và Biểu thức đáng chú ý

- Phép chia thực `/` luôn trả về `Float64`; phép chia nguyên dùng `div`; `sar` là dịch phải có dấu (arithmetic right shift).
- Toán tử `mod` hỗ trợ cả số nguyên lẫn số thực.
- `case` hỗ trợ cả kiểu đếm được (`Int`, `enum`, `Char`) và `string`.
- Khối mã trong `unit`: chỉ sử dụng `initialization ...` và `finalization ...` (không hỗ trợ `begin ... end.` trần cuối unit).

---

## 6. Chỉ thị tiền xử lý & Nhúng tài nguyên trong mã nguồn

| Chỉ thị | Nguồn gốc | Chức năng |
|---|---|---|
| `{$DEFINE SYM}` / `{$UNDEF SYM}` | Blaise gốc | Định nghĩa / hủy biểu tượng điều kiện |
| `{$IFDEF SYM}` / `{$IFNDEF SYM}` / `{$ELSE}` / `{$ENDIF}` | Blaise gốc | Biên dịch có điều kiện |
| `{$EMBED 'asset.bin'}` | Blaise gốc | Nhúng file nhị phân thành mảng hằng `array of Byte` lúc biên dịch |
| `{$EMBEDSTR 'text.txt'}` | Blaise gốc | Nhúng nội dung file thành hằng `string` lúc biên dịch |
| `{$APPTYPE GUI\|CONSOLE}` | **SDK mở rộng** | Tự động bật PE GUI (`--gui`) hoặc Console mà không cần nhớ cờ dòng lệnh |
| `{$R file.rc}` / `{$R file.res}` | **SDK mở rộng** | Tự động biên dịch (`.rc` qua `rcc.exe`) và nhúng vào `.exe`, `.dll`, `.o`, hoặc `.a` |
| `{$R *.frm}` / `{$R form.frm}` | **SDK mở rộng** | Tự động chạy `frm2pas.exe` sinh `*_ui.pas` trước khi phân tích `uses` |
| `{$R app.ico}` | **SDK mở rộng** | Nhúng icon `.ico` trực tiếp cho ứng dụng |

> **Ghi chú về `.frm` và chỉ thị chuẩn `{$R ...}`**:
> - SDK sử dụng chuẩn duy nhất **`{$R ...}`** (phân biệt theo phần mở rộng `.frm`, `.rc`, `.res`, `.ico`) cùng **`{$APPTYPE GUI|CONSOLE}`** — các bí danh dư thừa trước đây (`{$FRM}`, `{$FORM}`, `{$RESOURCE}`) đã được gỡ bỏ để code gọn, đồng bộ với Object Pascal truyền thống.
> - Đuôi **`.frm`** được giữ cố ý thay cho `.dfm` vì dùng biên dịch tĩnh lúc compile (`frm2pas.exe` sinh lớp `T<Name>Base` có kiểm tra kiểu chặt, không mang gánh nặng RTTI/streamer lúc chạy) và tránh nhầm lẫn định dạng với bộ file công cụ thương mại khác.
> - Chú ý cú pháp comment Pascal chuẩn: `{ ... }` **không lồng nhau**, nên không viết `{$R ...}` bên trong block comment `{ ... }` (hãy dùng `(* ... *)` hoặc `//`).
>
> **Biểu tượng định nghĩa sẵn trên Windows x64**: `BLAISE`, `WINDOWS`, `CPUX86_64`, `CPUAMD64` (`WIN64_ONLY` khi build `pascal.exe`).

---

## 7. Gọi thư viện ngoài (FFI) & Xuất DLL

- Khai báo hàm Win32 / thư viện C ngoài (trên Win64 x86-64 dùng `cdecl` và `external`):
  ```pascal
  function MessageBoxW(AHwnd, AText, ACaption: Pointer; AType: UInt32): Int32; cdecl;
    external 'user32' name 'MessageBoxW';
  ```
- Export hàm từ DLL (biên dịch với `--shared` hoặc `type=dll` trong `project.ini`):
  Đánh dấu từ khóa `export` ở cài đặt hàm hoặc xem ví dụ [07_lib_and_dll](file:///d:/Projects/blaise/release/pascal-win64/examples/07_lib_and_dll).
