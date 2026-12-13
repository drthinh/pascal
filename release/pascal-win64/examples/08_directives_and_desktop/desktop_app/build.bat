@echo off
REM deps= inside project.ini automatically builds res_unit before linking desktop_app
"%~dp0..\..\..\bin\pbuild.exe" test "%~dp0project.ini"
