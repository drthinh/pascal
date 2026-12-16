@echo off
chcp 65001 >nul
"%~dp0..\..\bin\pbuild.exe" build "%~dp0desktop_app\project.ini"
exit /b %errorlevel%
