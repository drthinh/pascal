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

echo [build_all] All 17 examples built and tested successfully.
