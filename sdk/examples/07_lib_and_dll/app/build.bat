@echo off
REM deps= inside project.ini automatically builds calc_obj, math_lib, greeter_dll and copies greeter.dll
"%~dp0..\..\..\bin\pbuild.exe" run "%~dp0project.ini"
