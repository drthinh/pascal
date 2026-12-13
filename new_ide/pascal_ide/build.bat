@echo off
chcp 65001 >nul
if not exist "%~dp0bin" mkdir "%~dp0bin"
copy /Y "%~dp0..\wscite\Scintilla.dll" "%~dp0bin\Scintilla.dll" >nul
copy /Y "%~dp0..\wscite\Lexilla.dll" "%~dp0bin\Lexilla.dll" >nul
"%~dp0..\..\release\pascal-win64\bin\pbuild.exe" build "%~dp0project.ini"
if errorlevel 1 exit /b %errorlevel%
"%~dp0..\..\release\pascal-win64\bin\pbuild.exe" test "%~dp0project.ini"
