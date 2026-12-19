{
  Bilingual Localization (Tiếng Việt / English) & Friendly Compiler Diagnostic Mapper
  Zero module-level mutable globals (clean ARC & --debug-opdf).
}
unit ide.i18n;

interface

uses
  SysUtils,
  ide.proc;

type
  TIdeLang = (langVi, langEn);

function Tr(ALang: TIdeLang; const AKey: string): string;
function FormatFriendlyCompilerMsg(ALang: TIdeLang;
  const ASeverity, AKind, ARawMsg: string): string;

implementation

function Tr(ALang: TIdeLang; const AKey: string): string;
begin
  if ALang = langVi then
  begin
    if AKey = 'app_title' then Exit('Blaise Pascal IDE (Windows x64)');
    if AKey = 'menu_file' then Exit('&Tệp');
    if AKey = 'menu_edit' then Exit('&Sửa');
    if AKey = 'menu_search' then Exit('Tìm &kiếm');
    if AKey = 'menu_view' then Exit('&Hiển thị');
    if AKey = 'menu_build' then Exit('&Dự án');
    if AKey = 'menu_debug' then Exit('&Gỡ lỗi');
    if AKey = 'menu_tools' then Exit('&Công cụ');
    if AKey = 'menu_help' then Exit('T&rợ giúp');

    if AKey = 'mi_new_proj' then Exit('Tạo dự án mới (Wizard)...'#9'Ctrl+Shift+N');
    if AKey = 'mi_new_file' then Exit('Tệp mới'#9'Ctrl+N');
    if AKey = 'mi_open_proj' then Exit('Mở dự án (project.ini)...');
    if AKey = 'mi_open_folder' then Exit('Mở thư mục / Workspace...');
    if AKey = 'mi_recent_proj' then Exit('Dự án gần đây');
    if AKey = 'mi_no_recent' then Exit('(Chưa có dự án nào)');
    if AKey = 'mi_open_file' then Exit('Mở tệp...'#9'Ctrl+O');
    if AKey = 'mi_save' then Exit('Lưu'#9'Ctrl+S');
    if AKey = 'mi_save_all' then Exit('Lưu tất cả');
    if AKey = 'mi_close_tab' then Exit('Đóng thẻ'#9'Ctrl+W');
    if AKey = 'mi_exit' then Exit('T&hoát');

    if AKey = 'mi_undo' then Exit('Hoàn tác'#9'Ctrl+Z');
    if AKey = 'mi_redo' then Exit('Làm lại'#9'Ctrl+Y');
    if AKey = 'mi_cut' then Exit('Cắt');
    if AKey = 'mi_copy' then Exit('Sao chép');
    if AKey = 'mi_paste' then Exit('Dán');
    if AKey = 'mi_select_all' then Exit('Chọn tất cả');
    if AKey = 'mi_find' then Exit('Tìm kiếm...'#9'Ctrl+F');
    if AKey = 'mi_replace' then Exit('Thay thế...'#9'Ctrl+H');
    if AKey = 'mi_find_files' then Exit('Tìm trong thư mục...');
    if AKey = 'mi_goto_line' then Exit('Đến dòng...'#9'Ctrl+G');

    if AKey = 'mi_goto_def' then Exit('Đi tới định nghĩa'#9'F12');
    if AKey = 'mi_find_usages' then Exit('Tìm nơi sử dụng'#9'Shift+F12');
    if AKey = 'mi_autocomplete' then Exit('Gợi ý code'#9'Ctrl+Space');
    if AKey = 'mi_search_api' then Exit('Tra cứu API SDK (libinfo)');
    if AKey = 'mi_export_api' then Exit('Xuất tài liệu API SDK (.md / .txt)...');
    if AKey = 'mi_export_api_html' then Exit('Xuất tài liệu Javadoc HTML Site (libinfo)...');

    if AKey = 'mi_check' then Exit('Kiểm tra cú pháp & Style (--check --lint)'#9'F7');
    if AKey = 'mi_format' then Exit('Chuẩn hóa định dạng mã nguồn (pasfmt)');
    if AKey = 'mi_build' then Exit('Biên dịch dự án'#9'Ctrl+F9');
    if AKey = 'mi_build_all_modes' then Exit('Biên dịch mọi chế độ (--all-modes)');
    if AKey = 'mi_emit_manifest' then Exit('Xuất JSON Compile Database (pbuild manifest)');
    if AKey = 'mi_run' then Exit('Chạy chương trình'#9'F9');
    if AKey = 'mi_test' then Exit('Chạy kiểm thử (pbuild test)');
    if AKey = 'mi_frm2pas' then Exit('Sinh mã .frm -> .pas (frm2pas)');
    if AKey = 'mi_create_ini' then Exit('Tạo project.ini cho thư mục hiện tại');
    if AKey = 'mi_proj_opts' then Exit('Cấu hình Dự án Trực quan (Project Options / pbuild)...');
    if AKey = 'mi_dbg_arc' then Exit('Kiểm tra ARC / Heap (@arc)');
    if AKey = 'mi_toggle_api' then Exit('Mở SDK API Browser');

    if AKey = 'mi_dbg_start' then Exit('Bắt đầu / Tiếp tục gỡ lỗi'#9'F5');
    if AKey = 'mi_dbg_pause' then Exit('Tạm dừng'#9'F6');
    if AKey = 'mi_dbg_stop' then Exit('Dừng gỡ lỗi'#9'Shift+F5');
    if AKey = 'mi_dbg_over' then Exit('Bước qua (Step Over)'#9'F10');
    if AKey = 'mi_dbg_into' then Exit('Bước vào (Step Into)'#9'F11');
    if AKey = 'mi_dbg_out' then Exit('Bước ra (Step Out)'#9'Shift+F11');
    if AKey = 'mi_dbg_bp' then Exit('Đặt / Bỏ Breakpoint'#9'F8');
    if AKey = 'mi_dbg_eval' then Exit('Tính giá trị biểu thức...');
    if AKey = 'mi_dbg_guide' then Exit('Hướng dẫn gỡ lỗi (F5/F8/F10/F11)...');
    if AKey = 'mi_watch' then Exit('Theo dõi biểu thức...');
    if AKey = 'dbg_cond_bp' then Exit('Breakpoint có điều kiện...');
    if AKey = 'dbg_exception_bp' then Exit('Breakpoint ngoại lệ...');
    if AKey = 'lbl_watch_expr' then Exit('Biểu thức:');
    if AKey = 'btn_watch_add' then Exit('Thêm');
    if AKey = 'btn_watch_remove' then Exit('Xóa');
    if AKey = 'col_watch_expr' then Exit('Biểu thức');
    if AKey = 'col_watch_value' then Exit('Giá trị');

    if AKey = 'mi_settings' then Exit('Cài đặt giao diện & Trình soạn thảo...');
    if AKey = 'mi_lang_vi' then Exit('Ngôn ngữ: Tiếng Việt');
    if AKey = 'mi_lang_en' then Exit('Ngôn ngữ: English');
    if AKey = 'mi_theme_light' then Exit('Màu nền: Sáng (Mặc định)');
    if AKey = 'mi_theme_dark' then Exit('Màu nền: Tối (Slate Dark)');
    if AKey = 'mi_theme_blue' then Exit('Màu nền: Cổ điển (Pascal Xanh)');
    if AKey = 'mi_theme_solar' then Exit('Màu nền: Solarized Light');
    if AKey = 'mi_about' then Exit('Giới thiệu Blaise Pascal IDE...');

    { Toolbar captions & hints }
    if AKey = 'tb_new_proj' then Exit('Tạo DA');
    if AKey = 'tb_new_proj_h' then Exit('Tạo dự án mới (Wizard - Ctrl+Shift+N)');
    if AKey = 'tb_open_proj' then Exit('Mở DA');
    if AKey = 'tb_open_proj_h' then Exit('Mở dự án (project.ini) hoặc thư mục');
    if AKey = 'tb_open_file' then Exit('Mở tệp');
    if AKey = 'tb_open_file_h' then Exit('Mở tệp mã nguồn / cấu hình (Ctrl+O)');
    if AKey = 'tb_save' then Exit('Lưu');
    if AKey = 'tb_save_h' then Exit('Lưu tệp hiện tại (Ctrl+S)');
    if AKey = 'tb_check' then Exit('Kiểm lỗi');
    if AKey = 'tb_check_h' then Exit('Kiểm tra cú pháp & ngữ nghĩa (--check, F7)');
    if AKey = 'tb_build' then Exit('Biên dịch');
    if AKey = 'tb_build_h' then Exit('Biên dịch dự án hoặc tệp hiện tại (Ctrl+F9)');
    if AKey = 'tb_run' then Exit('Chạy');
    if AKey = 'tb_run_h' then Exit('Biên dịch và chạy chương trình (F9)');
    if AKey = 'tb_test' then Exit('Test');
    if AKey = 'tb_test_h' then Exit('Chạy bài kiểm thử tự động (pbuild test)');
    if AKey = 'tb_dbg_start' then Exit('Gỡ lỗi');
    if AKey = 'tb_dbg_start_h' then Exit('Bắt đầu gỡ lỗi ở mode debug hoặc Tiếp tục (F5)');
    if AKey = 'tb_dbg_cont' then Exit('Tiếp tục');
    if AKey = 'tb_dbg_cont_h' then Exit('Tiếp tục chạy đến breakpoint tiếp theo (F5)');
    if AKey = 'tb_dbg_pause' then Exit('Tạm dừng');
    if AKey = 'tb_dbg_pause_h' then Exit('Tạm dừng chương trình đang gỡ lỗi (F6)');
    if AKey = 'tb_dbg_over' then Exit('Bước qua');
    if AKey = 'tb_dbg_over_h' then Exit('Chạy qua dòng hiện tại (Step Over - F10)');
    if AKey = 'tb_dbg_into' then Exit('Bước vào');
    if AKey = 'tb_dbg_into_h' then Exit('Đi vào bên trong hàm/thủ tục (Step Into - F11)');
    if AKey = 'tb_dbg_out' then Exit('Bước ra');
    if AKey = 'tb_dbg_out_h' then Exit('Thoát khỏi hàm hiện tại (Step Out - Shift+F11)');
    if AKey = 'tb_dbg_stop' then Exit('Dừng');
    if AKey = 'tb_dbg_stop_h' then Exit('Ngắt phiên gỡ lỗi (Shift+F5)');
    if AKey = 'tb_godef' then Exit('Định nghĩa');
    if AKey = 'tb_godef_h' then Exit('Nhảy tới nơi khai báo định danh (F12)');
    if AKey = 'tb_usages' then Exit('Tham chiếu');
    if AKey = 'tb_usages_h' then Exit('Tìm mọi vị trí sử dụng (Shift+F12)');
    if AKey = 'tb_settings' then Exit('Cài đặt');
    if AKey = 'tb_settings_h' then Exit('Đổi màu nền, font chữ, tab và ngôn ngữ (Anh/Việt)');

    { Tabs & Panels }
    if AKey = 'tab_output' then Exit('Kết quả biên dịch');
    if AKey = 'tab_problems' then Exit('Vấn đề');
    if AKey = 'tab_search' then Exit('Tìm kiếm / Tham chiếu');
    if AKey = 'tab_project' then Exit('Dự án');
    if AKey = 'tab_api' then Exit('API SDK');
    if AKey = 'tab_debugger' then Exit('Debug: Ngăn xếp & Biến');
    if AKey = 'tab_breakpoints' then Exit('Debug: Breakpoints');
    if AKey = 'tab_form' then Exit('Object Inspector');
    if AKey = 'tab_structure' then Exit('Cấu trúc (Structure)');
    if AKey = 'tab_palette' then Exit('Bảng thành phần (Tool Palette)');
    if AKey = 'tab_props' then Exit('Thuộc tính (Properties)');
    if AKey = 'tab_events' then Exit('Sự kiện (Events)');
    if AKey = 'btn_explain' then Exit('Giải thích (F1)');
    if AKey = 'mi_toggle_form_unit' then Exit('Chuyển Form / Unit'#9'F12');
    if AKey = 'mi_view_units' then Exit('Danh sách Unit...'#9'Ctrl+F12');
    if AKey = 'mi_view_forms' then Exit('Danh sách Form...'#9'Shift+F12');
    if AKey = 'mi_explain_err' then Exit('Giải thích mã lỗi (libinfo --explain)'#9'F1');
    if AKey = 'mi_layout_def' then Exit('Bố cục: Mặc định (Default)');
    if AKey = 'mi_layout_dbg' then Exit('Bố cục: Gỡ lỗi (Debug)');
    if AKey = 'mi_layout_api' then Exit('Bố cục: API & Tài liệu (API & Docs)');

    if AKey = 'col_severity' then Exit('Mức độ');
    if AKey = 'col_file' then Exit('Tệp');
    if AKey = 'col_line' then Exit('Dòng');
    if AKey = 'col_message' then Exit('Chi tiết thông báo');
    if AKey = 'col_match' then Exit('Nội dung');
    if AKey = 'col_func' then Exit('Hàm / Thủ tục');
    if AKey = 'col_loc' then Exit('Vị trí');
    if AKey = 'col_var' then Exit('Biến / Theo dõi');
    if AKey = 'col_val' then Exit('Giá trị');
    if AKey = 'col_comp' then Exit('Thành phần');
    if AKey = 'col_prop' then Exit('Lớp / Kích thước');

    if AKey = 'btn_find_files' then Exit('Tìm');
    if AKey = 'btn_query' then Exit('Tra cứu');
    if AKey = 'btn_insert_sym' then Exit('Chèn biểu tượng');
    if AKey = 'tb_insert_sym_h' then Exit('Chèn định danh đang chọn vào vị trí con trỏ');
    if AKey = 'btn_add_uses' then Exit('Thêm + uses');
    if AKey = 'tb_add_uses_h' then Exit('Thêm unit đang chọn vào mệnh đề uses của tệp hiện tại');
    if AKey = 'tb_doc_home' then Exit('Trang chủ Docs');
    if AKey = 'tb_doc_home_h' then Exit('Mở trang chủ tài liệu SDK');
    if AKey = 'tb_doc_back' then Exit('Quay lại Docs');
    if AKey = 'tb_doc_back_h' then Exit('Quay lại trang tài liệu trước');
    if AKey = 'tb_doc_ext' then Exit('Mở trình duyệt');
    if AKey = 'tb_doc_ext_h' then Exit('Mở tài liệu Javadoc HTML đầy đủ trong trình duyệt web');
    if AKey = 'tab_api_code' then Exit('Mã Pascal');
    if AKey = 'tab_api_html' then Exit('Tài liệu HTML');
    if AKey = 'mi_docs_home' then Exit('Tài liệu API SDK');
    if AKey = 'mi_docs_errors' then Exit('Danh mục lỗi & cảnh báo LINT');
    if AKey = 'mi_docs_debug' then Exit('Hướng dẫn Gỡ lỗi & lib-debug');
    if AKey = 'mi_docs_delphi' then Exit('Hướng dẫn chuyển đổi Delphi 7/2010');
    if AKey = 'api_search_hint' then Exit('Nhập tên lớp, hàm, hằng SDK...');
    if AKey = 'tb_api_search_h' then Exit('Tra cứu biểu tượng API trong thư viện SDK (Enter)');
    if AKey = 'tb_proj_opts_h' then Exit('Mở hộp thoại cấu hình dự án (project.ini)');
    if AKey = 'cmb_layout_h' then Exit('Chuyển bố cục cửa sổ IDE (Default / Debug / API & Docs)');
    if AKey = 'cmb_mode_h' then Exit('Chọn chế độ biên dịch pbuild (minimal / debug / fast / release / tiny / all)');
    if AKey = 'edt_quick_find_h' then Exit('Nhập từ khóa để tìm nhanh trong toàn bộ tệp dự án');
    if AKey = 'btn_find_files_h' then Exit('Tìm từ khóa trong tất cả tệp của dự án (Ctrl+Shift+F)');
    if AKey = 'mi_find_in_files_replace' then Exit('Tìm / Thay thế trong nhiều tệp...');
    if AKey = 'dlg_find_files_title' then Exit('Tìm / Thay thế trong các tệp');
    if AKey = 'dlg_find_files_find' then Exit('Tìm gì:');
    if AKey = 'dlg_find_files_replace' then Exit('Thay bằng:');
    if AKey = 'dlg_find_files_case' then Exit('Phân biệt hoa thường');
    if AKey = 'dlg_find_files_regex' then Exit('Regex');
    if AKey = 'dlg_find_files_filter' then Exit('Lọc tệp:');
    if AKey = 'btn_find_files_find' then Exit('Tìm');
    if AKey = 'btn_find_files_replace_one' then Exit('Thay thế một');
    if AKey = 'btn_find_files_replace_all' then Exit('Thay thế tất cả');
    if AKey = 'msg_find_files_replaced' then Exit('Đã thay thế %d tệp / %d lần');
    if AKey = 'msg_find_files_not_found' then Exit('Không tìm thấy');
    if AKey = 'btn_explain_h' then Exit('Giải thích chi tiết mã lỗi hoặc cảnh báo đang chọn (F1)');
    if AKey = 'edt_eval_h' then Exit('Nhập tên biến hoặc biểu thức để tính khi đang tạm dừng gỡ lỗi');
    if AKey = 'btn_eval_h' then Exit('Tính giá trị biểu thức đang nhập trong phiên gỡ lỗi');
    if AKey = 'tb_dbg_arc_h' then Exit('Kiểm tra bộ đếm tham chiếu ARC của biến hiện tại');
    if AKey = 'btn_bp_clear_h' then Exit('Xóa toàn bộ điểm dừng (breakpoints) trong dự án');
    if AKey = 'api_detail_empty' then Exit('(Chọn một mục API ở trên để xem khai báo đầy đủ & doc comment từ lib-debug)');
    if AKey = 'btn_eval' then Exit('Tính');
    if AKey = 'tb_dbg_arc' then Exit('@arc');
    if AKey = 'btn_guide' then Exit('?');
    if AKey = 'btn_frm2pas' then Exit('Sinh mã .pas (frm2pas)');
    if AKey = 'lbl_ready' then Exit('Sẵn sàng');
    if AKey = 'lbl_mode' then Exit('Chế độ');

    if AKey = 'dbg_idle_hint' then
      Exit('Trạng thái: Chưa gỡ lỗi. Nhấn lề trái hoặc F8 đặt Breakpoint, nhấn F5 để build debug & chạy.');
    if AKey = 'dbg_running_hint' then
      Exit('Đang chạy mục tiêu... Nhấn F6 (Tạm dừng) hoặc Shift+F5 (Dừng).');
    if AKey = 'dbg_paused_hint' then
      Exit('Đang tạm dừng tại breakpoint/dòng thực thi. Dùng F10 / F11 / F5 hoặc gõ biến vào ô Eval.');

    { Phase 6: View menu }
    if AKey = 'mi_view_git' then Exit('Bảng Git');
    if AKey = 'mi_view_terminal' then Exit('Bảng Terminal');
    if AKey = 'mi_view_keybindings' then Exit('Biên soạn Phím tắt');

    { Phase 6: Tools menu }
    if AKey = 'mi_keybindings' then Exit('Biên soạn Phím tắt...');

    { Phase 6: Git panel }
    if AKey = 'tab_git' then Exit('Git');
    if AKey = 'col_git_status' then Exit('Trạng thái');
    if AKey = 'col_git_file' then Exit('Tệp');
    if AKey = 'col_git_staged' then Exit('Đã staging');
    if AKey = 'btn_git_refresh' then Exit('Làm mới');
    if AKey = 'btn_git_stage' then Exit('Thêm');
    if AKey = 'btn_git_unstage' then Exit('Bỏ thêm');
    if AKey = 'btn_git_commit' then Exit('Lưu mã (Commit)');
    if AKey = 'lbl_git_commit_msg' then Exit('Thông điệp lưu mã:');
    if AKey = 'lbl_git_branch' then Exit('Nhánh:');
    if AKey = 'btn_git_branch_new' then Exit('Tạo nhánh mới');
    if AKey = 'btn_git_branch_switch' then Exit('Chuyển nhánh');
    if AKey = 'btn_git_push' then Exit('Đẩy (Push)');
    if AKey = 'btn_git_pull' then Exit('Kéo (Pull)');
    if AKey = 'git_no_repo' then Exit('(Thư mục không phải kho Git)');
    if AKey = 'git_not_installed' then Exit('(Không tìm thấy git.exe)');

    { Phase 6: Terminal panel }
    if AKey = 'tab_terminal' then Exit('Terminal');
    if AKey = 'btn_terminal_clear' then Exit('Xóa màn hình');
    if AKey = 'terminal_cwd' then Exit('Thư mục làm việc:');

    { Phase 6: Keybinding editor }
    if AKey = 'kb_title' then Exit('Biên soạn Phím tắt');
    if AKey = 'kb_col_command' then Exit('Lệnh');
    if AKey = 'kb_col_name' then Exit('Tên');
    if AKey = 'kb_col_category' then Exit('Danh mục');
    if AKey = 'kb_col_shortcut' then Exit('Phím tắt');
    if AKey = 'kb_btn_record' then Exit('Ghi phím tắt');
    if AKey = 'kb_btn_clear' then Exit('Xóa phím tắt');
    if AKey = 'kb_btn_reset' then Exit('Đặt lại mặc định');
    if AKey = 'kb_btn_ok' then Exit('Đồng ý');
    if AKey = 'kb_btn_cancel' then Exit('Hủy');
    if AKey = 'kb_conflict' then Exit('Phím tắt này đã được dùng bởi lệnh "%s". Ghi đè?');
    if AKey = 'kb_saved' then Exit('Phím tắt đã lưu.');

    { Phase 5: Polish & Extensibility }
    if AKey = 'mi_theme_custom' then Exit('Tùy chỉnh theme...');
    if AKey = 'dlg_theme_title' then Exit('Tùy chỉnh màu và font Editor');
    if AKey = 'lbl_theme_bg' then Exit('Màu nền:');
    if AKey = 'lbl_theme_fg' then Exit('Màu chữ:');
    if AKey = 'lbl_theme_sel' then Exit('Màu chọn:');
    if AKey = 'lbl_theme_font' then Exit('Phông chữ:');
    if AKey = 'btn_theme_apply' then Exit('Áp dụng');

    if AKey = 'mi_breadcrumbs' then Exit('Breadcrumbs (Vị trí symbol)');

    if AKey = 'mi_plugin_mgr' then Exit('Quản lý Plugin...');
    if AKey = 'dlg_plugin_title' then Exit('Quản lý Plugin');
    if AKey = 'col_plugin_name' then Exit('Tên plugin');
    if AKey = 'col_plugin_status' then Exit('Trạng thái');
    if AKey = 'btn_plugin_load' then Exit('Tải');
    if AKey = 'btn_plugin_unload' then Exit('Bỏ tải');
    if AKey = 'msg_plugin_loaded' then Exit('Đã tải plugin: %s');
    if AKey = 'msg_plugin_none' then Exit('Không có plugin nào được tải');
    if AKey = 'msg_plugin_failed' then Exit('Không tải được plugin: %s');

    if AKey = 'mi_frm_designer' then Exit('Thiết kế Form (.frm)...');
    if AKey = 'dlg_frm_designer_title' then Exit('Thiết kế Form (.frm)');
    if AKey = 'lbl_frm_objinspector' then Exit('Object Inspector');
    if AKey = 'col_prop_name' then Exit('Thuộc tính');
    if AKey = 'col_prop_value' then Exit('Giá trị');
    if AKey = 'btn_frm_add_component' then Exit('Thêm component');
    if AKey = 'btn_frm_generate_pas' then Exit('Sinh mã .pas');
    if AKey = 'msg_frm_generated' then Exit('Đã sinh mã .pas: %s');
    if AKey = 'msg_frm_failed' then Exit('Sinh mã .pas thất bại: %s');

    Exit(AKey);
  end;

  { English translations }
  if AKey = 'app_title' then Exit('Blaise Pascal IDE (Windows x64)');
  if AKey = 'menu_file' then Exit('&File');
  if AKey = 'menu_edit' then Exit('&Edit');
  if AKey = 'menu_search' then Exit('&Search');
  if AKey = 'menu_view' then Exit('&View');
  if AKey = 'menu_build' then Exit('&Project');
  if AKey = 'menu_debug' then Exit('&Debug');
  if AKey = 'menu_tools' then Exit('&Tools');
  if AKey = 'menu_help' then Exit('&Help');

  if AKey = 'mi_new_proj' then Exit('New Project (Wizard)...'#9'Ctrl+Shift+N');
  if AKey = 'mi_new_file' then Exit('New Blank File'#9'Ctrl+N');
  if AKey = 'mi_open_proj' then Exit('Open Project (project.ini)...');
  if AKey = 'mi_open_folder' then Exit('Open Folder / Workspace...');
  if AKey = 'mi_recent_proj' then Exit('Recent Projects');
  if AKey = 'mi_no_recent' then Exit('(No recent projects)');
  if AKey = 'mi_open_file' then Exit('Open File...'#9'Ctrl+O');
  if AKey = 'mi_save' then Exit('Save'#9'Ctrl+S');
  if AKey = 'mi_save_all' then Exit('Save All');
  if AKey = 'mi_close_tab' then Exit('Close Tab'#9'Ctrl+W');
  if AKey = 'mi_exit' then Exit('E&xit');

  if AKey = 'mi_undo' then Exit('Undo'#9'Ctrl+Z');
  if AKey = 'mi_redo' then Exit('Redo'#9'Ctrl+Y');
  if AKey = 'mi_cut' then Exit('Cut');
  if AKey = 'mi_copy' then Exit('Copy');
  if AKey = 'mi_paste' then Exit('Paste');
  if AKey = 'mi_select_all' then Exit('Select All');
  if AKey = 'mi_find' then Exit('Find...'#9'Ctrl+F');
  if AKey = 'mi_replace' then Exit('Replace...'#9'Ctrl+H');
  if AKey = 'mi_find_files' then Exit('Find in Workspace...');
  if AKey = 'mi_goto_line' then Exit('Go to Line...'#9'Ctrl+G');

  if AKey = 'mi_goto_def' then Exit('Go to Definition'#9'F12');
  if AKey = 'mi_find_usages' then Exit('Find Usages'#9'Shift+F12');
  if AKey = 'mi_autocomplete' then Exit('Autocomplete'#9'Ctrl+Space');
  if AKey = 'mi_search_api' then Exit('Search SDK API (libinfo)');
  if AKey = 'mi_export_api' then Exit('Export SDK API Docs (.md / .txt)...');
  if AKey = 'mi_export_api_html' then Exit('Export Javadoc HTML Docs Site (libinfo)...');

  if AKey = 'mi_check' then Exit('Check Syntax & Style (--check --lint)'#9'F7');
  if AKey = 'mi_format' then Exit('Format Source Code (pasfmt)');
  if AKey = 'mi_build' then Exit('Build Project'#9'Ctrl+F9');
  if AKey = 'mi_build_all_modes' then Exit('Build All Modes (--all-modes)');
  if AKey = 'mi_emit_manifest' then Exit('Emit JSON Compile Database (pbuild manifest)');
  if AKey = 'mi_run' then Exit('Run Program'#9'F9');
  if AKey = 'mi_test' then Exit('Run Tests (pbuild test)');
  if AKey = 'mi_frm2pas' then Exit('Compile .frm -> .pas (frm2pas)');
  if AKey = 'mi_create_ini' then Exit('Create project.ini in Current Folder');
  if AKey = 'mi_proj_opts' then Exit('Project Options (Visual pbuild GUI)...');
  if AKey = 'mi_dbg_arc' then Exit('Inspect ARC / Heap (@arc)');
  if AKey = 'mi_toggle_api' then Exit('Show SDK API Browser');

  if AKey = 'mi_dbg_start' then Exit('Start / Continue Debugging'#9'F5');
  if AKey = 'mi_dbg_pause' then Exit('Pause Target'#9'F6');
  if AKey = 'mi_dbg_stop' then Exit('Stop Debugging'#9'Shift+F5');
  if AKey = 'mi_dbg_over' then Exit('Step Over'#9'F10');
  if AKey = 'mi_dbg_into' then Exit('Step Into'#9'F11');
  if AKey = 'mi_dbg_out' then Exit('Step Out'#9'Shift+F11');
  if AKey = 'mi_dbg_bp' then Exit('Toggle Breakpoint'#9'F8');
  if AKey = 'mi_dbg_eval' then Exit('Evaluate Expression...');
  if AKey = 'mi_dbg_guide' then Exit('Debugger Quick Guide (F5/F8/F10/F11)...');
  if AKey = 'mi_watch' then Exit('Watch Expression...');
  if AKey = 'dbg_cond_bp' then Exit('Conditional Breakpoint...');
  if AKey = 'dbg_exception_bp' then Exit('Exception Breakpoint...');
  if AKey = 'lbl_watch_expr' then Exit('Expression:');
  if AKey = 'btn_watch_add' then Exit('Add');
  if AKey = 'btn_watch_remove' then Exit('Remove');
  if AKey = 'col_watch_expr' then Exit('Expression');
  if AKey = 'col_watch_value' then Exit('Value');

  if AKey = 'mi_settings' then Exit('Preferences & Editor Settings...');
  if AKey = 'mi_lang_vi' then Exit('Language: Tiếng Việt');
  if AKey = 'mi_lang_en' then Exit('Language: English');
  if AKey = 'mi_theme_light' then Exit('Theme: Light (Default)');
  if AKey = 'mi_theme_dark' then Exit('Theme: Dark (Slate)');
  if AKey = 'mi_theme_blue' then Exit('Theme: Classic Pascal Blue');
  if AKey = 'mi_theme_solar' then Exit('Theme: Solarized Light');
  if AKey = 'mi_about' then Exit('About Blaise Pascal IDE...');

  if AKey = 'tb_new_proj' then Exit('NewProj');
  if AKey = 'tb_new_proj_h' then Exit('New Project Wizard (Ctrl+Shift+N)');
  if AKey = 'tb_open_proj' then Exit('OpenProj');
  if AKey = 'tb_open_proj_h' then Exit('Open Project (project.ini) or Folder');
  if AKey = 'tb_open_file' then Exit('Open');
  if AKey = 'tb_open_file_h' then Exit('Open Source / Config File (Ctrl+O)');
  if AKey = 'tb_save' then Exit('Save');
  if AKey = 'tb_save_h' then Exit('Save Current Tab (Ctrl+S)');
  if AKey = 'tb_check' then Exit('Check');
  if AKey = 'tb_check_h' then Exit('Check Syntax & Semantics (--check, F7)');
  if AKey = 'tb_build' then Exit('Build');
  if AKey = 'tb_build_h' then Exit('Build Project or Single File (Ctrl+F9)');
  if AKey = 'tb_run' then Exit('Run');
  if AKey = 'tb_run_h' then Exit('Build and Run Executable (F9)');
  if AKey = 'tb_test' then Exit('Test');
  if AKey = 'tb_test_h' then Exit('Run Automated Tests (pbuild test)');
  if AKey = 'tb_dbg_start' then Exit('Debug');
  if AKey = 'tb_dbg_start_h' then Exit('Build Debug & Start Debugger (F5)');
  if AKey = 'tb_dbg_cont' then Exit('Continue');
  if AKey = 'tb_dbg_cont_h' then Exit('Resume Execution until Next Breakpoint (F5)');
  if AKey = 'tb_dbg_pause' then Exit('Pause');
  if AKey = 'tb_dbg_pause_h' then Exit('Pause Running Target (F6)');
  if AKey = 'tb_dbg_over' then Exit('Over');
  if AKey = 'tb_dbg_over_h' then Exit('Step Over Current Line (F10)');
  if AKey = 'tb_dbg_into' then Exit('Into');
  if AKey = 'tb_dbg_into_h' then Exit('Step Into Function (F11)');
  if AKey = 'tb_dbg_out' then Exit('Out');
  if AKey = 'tb_dbg_out_h' then Exit('Step Out of Function (Shift+F11)');
  if AKey = 'tb_dbg_stop' then Exit('Stop');
  if AKey = 'tb_dbg_stop_h' then Exit('Terminate Debug Session (Shift+F5)');
  if AKey = 'tb_godef' then Exit('GoDef');
  if AKey = 'tb_godef_h' then Exit('Go to Definition (F12)');
  if AKey = 'tb_usages' then Exit('Usages');
  if AKey = 'tb_usages_h' then Exit('Find All Usages (Shift+F12)');
  if AKey = 'tb_settings' then Exit('Settings');
  if AKey = 'tb_settings_h' then Exit('Editor Colors, Font, Tab Width & Language (EN/VI)');

  if AKey = 'tab_output' then Exit('Build Output');
  if AKey = 'tab_problems' then Exit('Problems');
  if AKey = 'tab_search' then Exit('Usages / Search');
  if AKey = 'tab_project' then Exit('Project');
  if AKey = 'tab_api' then Exit('SDK API');
  if AKey = 'tab_debugger' then Exit('Debug: Call Stack & Locals');
  if AKey = 'tab_breakpoints' then Exit('Debug: Breakpoints');
  if AKey = 'tab_form' then Exit('Object Inspector');
  if AKey = 'tab_structure' then Exit('Structure');
  if AKey = 'tab_palette' then Exit('Tool Palette');
  if AKey = 'tab_props' then Exit('Properties');
  if AKey = 'tab_events' then Exit('Events');
  if AKey = 'btn_explain' then Exit('Explain (F1)');
  if AKey = 'mi_toggle_form_unit' then Exit('Toggle Form / Unit'#9'F12');
  if AKey = 'mi_view_units' then Exit('View Units...'#9'Ctrl+F12');
  if AKey = 'mi_view_forms' then Exit('View Forms...'#9'Shift+F12');
  if AKey = 'mi_explain_err' then Exit('Explain Selected Error (libinfo)'#9'F1');
  if AKey = 'mi_layout_def' then Exit('Desktop: Default');
  if AKey = 'mi_layout_dbg' then Exit('Desktop: Debug');
  if AKey = 'mi_layout_api' then Exit('Desktop: API & Docs');

  if AKey = 'col_severity' then Exit('Severity');
  if AKey = 'col_file' then Exit('File');
  if AKey = 'col_line' then Exit('Line');
  if AKey = 'col_message' then Exit('Message');
  if AKey = 'col_match' then Exit('Match');
  if AKey = 'col_func' then Exit('Function');
  if AKey = 'col_loc' then Exit('Location');
  if AKey = 'col_var' then Exit('Variable / Watch');
  if AKey = 'col_val' then Exit('Value');
  if AKey = 'col_comp' then Exit('Component');
  if AKey = 'col_prop' then Exit('Class / Bounds');

  if AKey = 'btn_find_files' then Exit('Find');
  if AKey = 'btn_query' then Exit('Search');
  if AKey = 'btn_insert_sym' then Exit('Insert Symbol');
  if AKey = 'tb_insert_sym_h' then Exit('Insert selected symbol at editor caret');
  if AKey = 'btn_add_uses' then Exit('+ uses');
  if AKey = 'tb_add_uses_h' then Exit('Add selected unit to current Pascal uses clause');
  if AKey = 'tb_doc_home' then Exit('Docs Home');
  if AKey = 'tb_doc_home_h' then Exit('Open SDK documentation overview');
  if AKey = 'tb_doc_back' then Exit('Docs Back');
  if AKey = 'tb_doc_back_h' then Exit('Navigate back to previous documentation page');
  if AKey = 'tb_doc_ext' then Exit('Open Browser');
  if AKey = 'tb_doc_ext_h' then Exit('Open full Javadoc HTML documentation in web browser');
  if AKey = 'tab_api_code' then Exit('Pascal Code');
  if AKey = 'tab_api_html' then Exit('HTML Docs');
  if AKey = 'mi_docs_home' then Exit('SDK API Documentation');
  if AKey = 'mi_docs_errors' then Exit('Error & LINT Diagnostic Catalog');
  if AKey = 'mi_docs_debug' then Exit('Debugging & lib-debug Guide');
  if AKey = 'mi_docs_delphi' then Exit('Delphi 7/2010 Migration Guide');
  if AKey = 'api_search_hint' then Exit('Search SDK classes, routines, constants...');
  if AKey = 'tb_api_search_h' then Exit('Search API symbols across SDK libraries (Enter)');
  if AKey = 'tb_proj_opts_h' then Exit('Open project options dialog (project.ini)');
  if AKey = 'cmb_layout_h' then Exit('Switch IDE desktop layout (Default / Debug / API & Docs)');
  if AKey = 'cmb_mode_h' then Exit('Select pbuild build mode (minimal / debug / fast / release / tiny / all)');
  if AKey = 'edt_quick_find_h' then Exit('Enter text to search across all project files');
  if AKey = 'btn_find_files_h' then Exit('Find text across all project files (Ctrl+Shift+F)');
  if AKey = 'btn_explain_h' then Exit('Explain selected error or LINT warning via libinfo (F1)');
  if AKey = 'edt_eval_h' then Exit('Enter variable or expression to evaluate while paused');
  if AKey = 'btn_eval_h' then Exit('Evaluate expression in current debug frame');
  if AKey = 'tb_dbg_arc_h' then Exit('Inspect ARC reference count of current variable');
  if AKey = 'btn_bp_clear_h' then Exit('Clear all breakpoints in the workspace');
  if AKey = 'api_detail_empty' then Exit('(Select an API entry above to inspect declarations & lib-debug doc comments)');
  if AKey = 'btn_eval' then Exit('Eval');
  if AKey = 'tb_dbg_arc' then Exit('@arc');
  if AKey = 'btn_guide' then Exit('?');
  if AKey = 'btn_frm2pas' then Exit('Generate .pas (frm2pas)');
  if AKey = 'lbl_ready' then Exit('Ready');
  if AKey = 'lbl_mode' then Exit('Mode');

  if AKey = 'dbg_idle_hint' then
    Exit('Idle: Click left gutter or press F8 to toggle Breakpoint, then F5 to build debug & attach.');
  if AKey = 'dbg_running_hint' then
    Exit('Target running... Press F6 (Pause) or Shift+F5 (Stop).');
  if AKey = 'dbg_paused_hint' then
    Exit('Paused at breakpoint/line. Use F10 Step Over, F11 Step Into, F5 Continue, or Eval.');

  { Phase 6: View menu }
  if AKey = 'mi_view_git' then Exit('Git Panel');
  if AKey = 'mi_view_terminal' then Exit('Terminal Panel');
  if AKey = 'mi_view_keybindings' then Exit('Keybindings Editor');

  { Phase 6: Tools menu }
  if AKey = 'mi_keybindings' then Exit('Keybindings Editor...');

  { Phase 6: Git panel }
  if AKey = 'tab_git' then Exit('Git');
  if AKey = 'col_git_status' then Exit('Status');
  if AKey = 'col_git_file' then Exit('File');
  if AKey = 'col_git_staged' then Exit('Staged');
  if AKey = 'btn_git_refresh' then Exit('Refresh');
  if AKey = 'btn_git_stage' then Exit('Stage');
  if AKey = 'btn_git_unstage' then Exit('Unstage');
  if AKey = 'btn_git_commit' then Exit('Commit');
  if AKey = 'lbl_git_commit_msg' then Exit('Commit message:');
  if AKey = 'lbl_git_branch' then Exit('Branch:');
  if AKey = 'btn_git_branch_new' then Exit('New Branch');
  if AKey = 'btn_git_branch_switch' then Exit('Switch Branch');
  if AKey = 'btn_git_push' then Exit('Push');
  if AKey = 'btn_git_pull' then Exit('Pull');
  if AKey = 'git_no_repo' then Exit('(Not a Git repository)');
  if AKey = 'git_not_installed' then Exit('(git.exe not found)');

  { Phase 6: Terminal panel }
  if AKey = 'tab_terminal' then Exit('Terminal');
  if AKey = 'btn_terminal_clear' then Exit('Clear');
  if AKey = 'terminal_cwd' then Exit('Working directory:');

  { Phase 6: Keybinding editor }
  if AKey = 'kb_title' then Exit('Keybindings Editor');
  if AKey = 'kb_col_command' then Exit('Command');
  if AKey = 'kb_col_name' then Exit('Name');
  if AKey = 'kb_col_category' then Exit('Category');
  if AKey = 'kb_col_shortcut' then Exit('Shortcut');
  if AKey = 'kb_btn_record' then Exit('Record Shortcut');
  if AKey = 'kb_btn_clear' then Exit('Clear Shortcut');
  if AKey = 'kb_btn_reset' then Exit('Reset to Defaults');
  if AKey = 'kb_btn_ok' then Exit('OK');
  if AKey = 'kb_btn_cancel' then Exit('Cancel');
  if AKey = 'kb_conflict' then Exit('Shortcut "%s" is already used by command "%s". Override?');
  if AKey = 'kb_saved' then Exit('Shortcut saved.');

  { Phase 5: Polish & Extensibility }
  if AKey = 'mi_theme_custom' then Exit('Customize Theme...');
  if AKey = 'dlg_theme_title' then Exit('Customize Editor Colors & Font');
  if AKey = 'lbl_theme_bg' then Exit('Background:');
  if AKey = 'lbl_theme_fg' then Exit('Foreground:');
  if AKey = 'lbl_theme_sel' then Exit('Selection:');
  if AKey = 'lbl_theme_font' then Exit('Font:');
  if AKey = 'btn_theme_apply' then Exit('Apply');

  if AKey = 'mi_breadcrumbs' then Exit('Breadcrumbs (Symbol Location)');

  if AKey = 'mi_plugin_mgr' then Exit('Plugin Manager...');
  if AKey = 'dlg_plugin_title' then Exit('Plugin Manager');
  if AKey = 'col_plugin_name' then Exit('Plugin Name');
  if AKey = 'col_plugin_status' then Exit('Status');
  if AKey = 'btn_plugin_load' then Exit('Load');
  if AKey = 'btn_plugin_unload' then Exit('Unload');
  if AKey = 'msg_plugin_loaded' then Exit('Plugin loaded: %s');
  if AKey = 'msg_plugin_none' then Exit('No plugin loaded');
  if AKey = 'msg_plugin_failed' then Exit('Failed to load plugin: %s');

  if AKey = 'mi_frm_designer' then Exit('Form Designer (.frm)...');
  if AKey = 'dlg_frm_designer_title' then Exit('Form Designer (.frm)');
  if AKey = 'lbl_frm_objinspector' then Exit('Object Inspector');
  if AKey = 'col_prop_name' then Exit('Property');
  if AKey = 'col_prop_value' then Exit('Value');
  if AKey = 'btn_frm_add_component' then Exit('Add Component');
  if AKey = 'btn_frm_generate_pas' then Exit('Generate .pas');
  if AKey = 'msg_frm_generated' then Exit('Generated .pas: %s');
  if AKey = 'msg_frm_failed' then Exit('Generate .pas failed: %s');

  Result := AKey;
end;

function FormatFriendlyCompilerMsg(ALang: TIdeLang;
  const ASeverity, AKind, ARawMsg: string): string;
var
  LowM, Hint: string;
begin
  Result := Trim(ARawMsg);
  if Result = '' then Exit;
  LowM := LowerAsciiStr(Result);
  Hint := '';

  if ALang = langVi then
  begin
    if Pos('undeclared', LowM) >= 0 then
      Hint := 'Gợi ý: Kiểm tra chính tả định danh hoặc bổ sung unit tương ứng vào mục "uses".'
    else if Pos('type mismatch', LowM) >= 0 then
      Hint := 'Gợi ý: Kiểu dữ liệu truyền vào không khớp với khai báo tham số/biến.'
    else if Pos('expected', LowM) >= 0 then
      Hint := 'Gợi ý: Thiếu dấu câu Pascal (";" hoặc "end") hoặc sai thứ tự từ khóa.'
    else if Pos('bare reference', LowM) >= 0 then
      Hint := 'Gợi ý: Trong Blaise Pascal, lời gọi hàm 0 tham số cần dấu "()", lấy con trỏ hàm cần "@".'
    else if Pos('undefined symbol', LowM) >= 0 then
      Hint := 'Gợi ý: Thiếu unit nguồn trong unit-path hoặc chưa liên kết thư viện .a / external DLL.'
    else if Pos('no opdf debug', LowM) >= 0 then
      Hint := 'Gợi ý: Hãy build lại ở chế độ "debug" (--debug-opdf) trước khi gỡ lỗi.'
    else if Pos('cannot open file', LowM) >= 0 then
      Hint := 'Gợi ý: Kiểm tra lại đường dẫn tệp hoặc thư mục trong project.ini.'
    else if Pos('unit not found', LowM) >= 0 then
      Hint := 'Gợi ý: Thêm thư mục chứa unit vào unit-path trong project.ini.'
    else if Pos('narrowing', LowM) >= 0 then
      Hint := 'Lưu ý: Ép kiểu từ số nguyên lớn sang nhỏ hơn có thể cắt bớt bit cao.';
  end
  else
  begin
    if Pos('undeclared', LowM) >= 0 then
      Hint := 'Hint: Check identifier spelling or add the providing unit to "uses".'
    else if Pos('type mismatch', LowM) >= 0 then
      Hint := 'Hint: Argument or expression type does not match target declaration.'
    else if Pos('expected', LowM) >= 0 then
      Hint := 'Hint: Check missing ";" / "end" or syntax token order.'
    else if Pos('bare reference', LowM) >= 0 then
      Hint := 'Hint: Add "()" for zero-arg call or "@" for procedure/method pointer.'
    else if Pos('undefined symbol', LowM) >= 0 then
      Hint := 'Hint: Missing unit in unit-path or external .a / DLL linkage.'
    else if Pos('no opdf debug', LowM) >= 0 then
      Hint := 'Hint: Rebuild in "debug" mode (--debug-opdf) before debugging.';
  end;

  if Hint <> '' then
    Result := Result + ' — ' + Hint;
end;

end.
