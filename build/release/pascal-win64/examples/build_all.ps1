$ErrorActionPreference = 'Stop'
$pb = Join-Path $PSScriptRoot '..\bin\pbuild.exe'

foreach ($dir in @('01_hello', '02_generics_stdlib', '05_debug_demo', '31_stdlib_config_cli_log', '32_sync_async_concurrency', '35_debug_workflow_showcase', '37_net_websocket_echo', '38_crypto_hashing', '39_toml_config', '40_xml_document', '41_text_regex', '42_data_csv')) {
  & $pb run (Join-Path $PSScriptRoot "$dir\project.ini")
  if ($LASTEXITCODE -ne 0) { throw "Run failed for $dir" }
}

foreach ($dir in @('03_gui_frm_demo', '04_gui_showcase', '06_multi_form_res', '09_canvas_and_editors', '10_task_manager', '11_d2d_demo', '12_flatui_dashboard', '13_charts_2dui_demo', '14_gui_layouts_and_libinfo', '15_win32_native_controls', '16_frm_declarative_layout', '17_delphi7_vcl_wave1', '18_libgui_full_gallery', '19_coreui_full_studio', '20_rich_notepad_editor', '21_paint_and_image_studio', '22_file_explorer_browser', '23_inventory_data_manager', '24_animation_easing_playground', '25_responsive_settings_wizard', '26_calendar_scheduler_app', '27_custom_dashboard_frm_frames', '28_flatui_wave2_studio', '29_flatui_data_studio', '30_libdb_contacts_manager', '33_gui_net_http_monitor', '34_gui_file_zip_sqlite_studio', '36_delphi_compat_app')) {
  & $pb test (Join-Path $PSScriptRoot "$dir\project.ini")
  if ($LASTEXITCODE -ne 0) { throw "Test failed for $dir" }
}

# 07_lib_and_dll & 08_directives_and_desktop resolve deps= recursively in a single invocation
& $pb run (Join-Path $PSScriptRoot '07_lib_and_dll\app\project.ini')
if ($LASTEXITCODE -ne 0) { throw 'Run failed for 07_lib_and_dll\app' }

& $pb test (Join-Path $PSScriptRoot '08_directives_and_desktop\desktop_app\project.ini')
if ($LASTEXITCODE -ne 0) { throw 'Test failed for 08_directives_and_desktop\desktop_app' }

Write-Output '[build_all] All 42 examples built and tested successfully.'
