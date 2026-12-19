# Example 35: Quy trình Debug hiệu quả trên Blaise Pascal Win64

Ví dụ này minh họa đầy đủ 5 bước debug thực chiến trên Windows x64:

1. **Build chế độ Debug (`pbuild debug project.ini`)**
   - Tự động liên kết toàn bộ thư viện trong `lib-debug\*.a` (`-O0 --debug`, giữ đầy đủ symbol OPDF, tên biến, tên hàm, vị trí file:dòng và thông tin ngữ cảnh trong `librtl`/`libdb`/`libgui`).
   - Định nghĩa symbol `-d DEBUG` từ `[profile.debug]` trong `project.ini`.

2. **Đặt Breakpoint & Kiểm tra biến trong `pascal_ide` hoặc `pdr.exe`**
   - Mở `project.ini` bằng `pascal_ide.exe`, đặt breakpoint (`F5`) tại dòng tính `DiscountAmt := ...` trong `ComputeInvoiceTotal`, bấm `F9` để chạy.
   - Khi dừng ở breakpoint, xem `Debug: Call Stack & Locals` để kiểm tra `AItems`, `SubTotal`, `DiscountAmt`, `NetTotal` và các field của `TInvoiceItem`.
   - Với CLI: chạy `pdr.exe bin\debug_workflow_showcase.exe`, sau đó `b ComputeInvoiceTotal`, `r`, `locals`, `bt`, `n`, `c`.

3. **Kiểm tra bảng OPDF bằng `opdf_dump.exe`**
   - Chạy `opdf_dump.exe bin\debug_workflow_showcase.exe` để xem danh sách symbol, record/class layout (`TInvoiceItem`, `TDebugNode`) và bảng ánh xạ dòng nguồn.

4. **Bắt lỗi có ngữ cảnh từ `lib-debug\libdb.a`**
   - Khi gọi `DS.FieldByName('non_existent')`, bản `lib-debug` cung cấp thông điệp lỗi chi tiết kèm trạng thái Dataset và hướng dẫn kiểm tra tên cột.

5. **Kiểm tra rò rỉ bộ nhớ ARC (`[Weak]`) & tra cứu `libinfo --explain`**
   - Cây `TDebugNode` dùng `[Weak] Parent: TDebugNode` nên giải phóng hoàn toàn với `0 leaks` khi chạy bằng `--debug`.
   - Tra nhanh mã lỗi/lint: `libinfo.exe --explain LINT-006` hoặc xem `docs\html\errors.html`.
