@echo off
chcp 65001 >nul
"%~dp0..\..\bin\pbuild.exe" build "%~dp0project.ini"
if errorlevel 1 exit /b %errorlevel%
"%~dp0..\..\bin\pbuild.exe" test "%~dp0project.ini"
