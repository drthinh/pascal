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
    if AKey = 'tb_doc_home_h' then Exit('Mở trang chủ tài liệu SDK (index.html)');
    if AKey = 'tb_doc_back' then Exit('Quay lại Docs');
    if AKey = 'tb_doc_back_h' then Exit('Quay lại trang tài liệu trước');
    if AKey = 'tb_doc_ext' then Exit('Mở trình duyệt');
    if AKey = 'tb_doc_ext_h' then Exit('Mở tài liệu Javadoc HTML đầy đủ trong trình duyệt web');
    if AKey = 'tab_api_code' then Exit('Mã Pascal');
    if AKey = 'tab_api_html' then Exit('Tài liệu HTML');
    if AKey = 'mi_docs_home' then Exit('Tài liệu SDK HTML (index.html)');
    if AKey = 'mi_docs_errors' then Exit('Danh mục lỗi & LINT HTML (errors.html)');
    if AKey = 'mi_docs_debug' then Exit('Hướng dẫn Gỡ lỗi & lib-debug HTML (debug.html)');
    if AKey = 'mi_docs_delphi' then Exit('Chuyển đổi Delphi 7/2010 HTML (delphi.html)');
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
  if AKey = 'tb_doc_home_h' then Exit('Open SDK Javadoc overview (index.html)');
  if AKey = 'tb_doc_back' then Exit('Docs Back');
  if AKey = 'tb_doc_back_h' then Exit('Navigate back to previous documentation page');
  if AKey = 'tb_doc_ext' then Exit('Open Browser');
  if AKey = 'tb_doc_ext_h' then Exit('Open full Javadoc HTML documentation in web browser');
  if AKey = 'tab_api_code' then Exit('Pascal Code');
  if AKey = 'tab_api_html' then Exit('HTML Docs');
  if AKey = 'mi_docs_home' then Exit('SDK HTML Docs Overview (index.html)');
  if AKey = 'mi_docs_errors' then Exit('Error & LINT HTML Catalog (errors.html)');
  if AKey = 'mi_docs_debug' then Exit('Debugging & lib-debug HTML Guide (debug.html)');
  if AKey = 'mi_docs_delphi' then Exit('Delphi 7/2010 Migration HTML Guide (delphi.html)');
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
