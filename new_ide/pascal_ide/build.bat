@echo off
chcp 65001 >nul
"%~dp0..\..\release\pascal-win64\bin\pbuild.exe" build "%~dp0project.ini"
exit /b %errorlevel%
