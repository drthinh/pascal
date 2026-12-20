@echo off
setlocal
set PB=%~dp0..\bin\pbuild.exe

"%PB%" run "%~dp001_hello\project.ini"
if errorlevel 1 exit /b %errorlevel%

"%PB%" run "%~dp002_generics_stdlib\project.ini"
if errorlevel 1 exit /b %errorlevel%

"%PB%" test "%~dp003_gui_frm_demo\project.ini"
if errorlevel 1 exit /b %errorlevel%

"%PB%" test "%~dp004_gui_showcase\project.ini"
if errorlevel 1 exit /b %errorlevel%

"%PB%" run "%~dp005_debug_demo\project.ini"
if errorlevel 1 exit /b %errorlevel%

"%PB%" test "%~dp006_multi_form_res\project.ini"
if errorlevel 1 exit /b %errorlevel%

REM 07 & 08 resolve cross-project dependencies automatically via deps=
"%PB%" run "%~dp007_lib_and_dll\app\project.ini"
if errorlevel 1 exit /b %errorlevel%

"%PB%" test "%~dp008_directives_and_desktop\desktop_app\project.ini"
if errorlevel 1 exit /b %errorlevel%

"%PB%" test "%~dp009_canvas_and_editors\project.ini"
if errorlevel 1 exit /b %errorlevel%

"%PB%" test "%~dp010_task_manager\project.ini"
if errorlevel 1 exit /b %errorlevel%

"%PB%" test "%~dp011_d2d_demo\project.ini"
if errorlevel 1 exit /b %errorlevel%

"%PB%" test "%~dp012_flatui_dashboard\project.ini"
if errorlevel 1 exit /b %errorlevel%

"%PB%" test "%~dp013_charts_2dui_demo\project.ini"
if errorlevel 1 exit /b %errorlevel%

"%PB%" test "%~dp014_gui_layouts_and_libinfo\project.ini"
if errorlevel 1 exit /b %errorlevel%

"%PB%" test "%~dp015_win32_native_controls\project.ini"
if errorlevel 1 exit /b %errorlevel%

"%PB%" test "%~dp016_frm_declarative_layout\project.ini"
if errorlevel 1 exit /b %errorlevel%

"%PB%" test "%~dp017_delphi7_vcl_wave1\project.ini"
if errorlevel 1 exit /b %errorlevel%

"%PB%" test "%~dp018_libgui_full_gallery\project.ini"
if errorlevel 1 exit /b %errorlevel%

"%PB%" test "%~dp019_coreui_full_studio\project.ini"
if errorlevel 1 exit /b %errorlevel%

"%PB%" test "%~dp020_rich_notepad_editor\project.ini"
if errorlevel 1 exit /b %errorlevel%

"%PB%" test "%~dp021_paint_and_image_studio\project.ini"
if errorlevel 1 exit /b %errorlevel%

"%PB%" test "%~dp022_file_explorer_browser\project.ini"
if errorlevel 1 exit /b %errorlevel%

"%PB%" test "%~dp023_inventory_data_manager\project.ini"
if errorlevel 1 exit /b %errorlevel%

"%PB%" test "%~dp024_animation_easing_playground\project.ini"
if errorlevel 1 exit /b %errorlevel%

"%PB%" test "%~dp025_responsive_settings_wizard\project.ini"
if errorlevel 1 exit /b %errorlevel%

"%PB%" test "%~dp026_calendar_scheduler_app\project.ini"
if errorlevel 1 exit /b %errorlevel%

"%PB%" test "%~dp027_custom_dashboard_frm_frames\project.ini"
if errorlevel 1 exit /b %errorlevel%

"%PB%" test "%~dp028_flatui_wave2_studio\project.ini"
if errorlevel 1 exit /b %errorlevel%

"%PB%" test "%~dp029_flatui_data_studio\project.ini"
if errorlevel 1 exit /b %errorlevel%

"%PB%" test "%~dp030_libdb_contacts_manager\project.ini"
if errorlevel 1 exit /b %errorlevel%

"%PB%" test "%~dp031_stdlib_config_cli_log\project.ini"
if errorlevel 1 exit /b %errorlevel%

"%PB%" test "%~dp032_sync_async_concurrency\project.ini"
if errorlevel 1 exit /b %errorlevel%

"%PB%" test "%~dp033_gui_net_http_monitor\project.ini"
if errorlevel 1 exit /b %errorlevel%

"%PB%" test "%~dp034_gui_file_zip_sqlite_studio\project.ini"
if errorlevel 1 exit /b %errorlevel%

"%PB%" test "%~dp035_debug_workflow_showcase\project.ini"
if errorlevel 1 exit /b %errorlevel%

"%PB%" test "%~dp036_delphi_compat_app\project.ini"
if errorlevel 1 exit /b %errorlevel%

"%PB%" test "%~dp037_net_websocket_echo\project.ini"
if errorlevel 1 exit /b %errorlevel%

"%PB%" test "%~dp038_crypto_hashing\project.ini"
if errorlevel 1 exit /b %errorlevel%

"%PB%" test "%~dp039_toml_config\project.ini"
if errorlevel 1 exit /b %errorlevel%

"%PB%" test "%~dp040_xml_document\project.ini"
if errorlevel 1 exit /b %errorlevel%

"%PB%" test "%~dp041_text_regex\project.ini"
if errorlevel 1 exit /b %errorlevel%

"%PB%" test "%~dp042_data_csv\project.ini"
if errorlevel 1 exit /b %errorlevel%

"%PB%" test "%~dp043_io_channels_atomics\project.ini"
if errorlevel 1 exit /b %errorlevel%

"%PB%" test "%~dp044_security_gcm_kdf\project.ini"
if errorlevel 1 exit /b %errorlevel%

echo [build_all] All 44 examples built and tested successfully.
