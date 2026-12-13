$ErrorActionPreference = 'Stop'
$pb = Join-Path $PSScriptRoot '..\bin\pbuild.exe'

foreach ($dir in @('01_hello', '02_generics_stdlib', '05_debug_demo')) {
  & $pb run (Join-Path $PSScriptRoot "$dir\project.ini")
  if ($LASTEXITCODE -ne 0) { throw "Run failed for $dir" }
}

foreach ($dir in @('03_gui_frm_demo', '04_gui_showcase', '06_multi_form_res', '09_canvas_and_editors', '10_task_manager', '11_d2d_demo', '12_flatui_dashboard', '13_charts_2dui_demo', '14_gui_layouts_and_libinfo', '15_win32_native_controls', '16_frm_declarative_layout', '17_delphi7_vcl_wave1')) {
  & $pb test (Join-Path $PSScriptRoot "$dir\project.ini")
  if ($LASTEXITCODE -ne 0) { throw "Test failed for $dir" }
}

# 07_lib_and_dll & 08_directives_and_desktop resolve deps= recursively in a single invocation
& $pb run (Join-Path $PSScriptRoot '07_lib_and_dll\app\project.ini')
if ($LASTEXITCODE -ne 0) { throw 'Run failed for 07_lib_and_dll\app' }

& $pb test (Join-Path $PSScriptRoot '08_directives_and_desktop\desktop_app\project.ini')
if ($LASTEXITCODE -ne 0) { throw 'Test failed for 08_directives_and_desktop\desktop_app' }

Write-Output '[build_all] All 17 examples built and tested successfully.'
