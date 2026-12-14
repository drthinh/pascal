@echo off
"%~dp0..\..\bin\pbuild.exe" build "%~dp0project.ini"
if errorlevel 1 exit /b %errorlevel%
"%~dp0bin\libdb_contacts_manager.exe" --test
