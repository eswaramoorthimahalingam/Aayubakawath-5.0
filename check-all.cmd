@echo off
setlocal

REM Wrapper so you can run checks on systems where only PowerShell 7 (pwsh) is available.

set "SCRIPT_DIR=%~dp0"
set "SCRIPT=%SCRIPT_DIR%check-all.ps1"

where pwsh >nul 2>nul
if %ERRORLEVEL%==0 (
  pwsh -NoLogo -NoProfile -ExecutionPolicy Bypass -File "%SCRIPT%"
  exit /b %ERRORLEVEL%
)

where powershell >nul 2>nul
if %ERRORLEVEL%==0 (
  powershell -NoLogo -NoProfile -ExecutionPolicy Bypass -File "%SCRIPT%"
  exit /b %ERRORLEVEL%
)

echo Neither pwsh nor powershell was found in PATH.
exit /b 1

