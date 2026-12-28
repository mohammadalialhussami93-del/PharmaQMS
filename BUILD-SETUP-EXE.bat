@echo off
title PharmaQMS - One-Click Setup EXE Builder
echo ============================================================================
echo   PharmaQMS Enterprise GMP Suite — Building PharmaQMS-Setup-1.0.0-win-x64.exe
echo ============================================================================
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0installer\build-installer.ps1"
if %ERRORLEVEL% NEQ 0 (
    echo.
    echo [ERROR] Build failed. Ensure .NET 8 SDK and Inno Setup 6 are installed.
    pause
    exit /b 1
)
echo.
echo [DONE] Opening dist\installer folder...
explorer "%~dp0dist\installer"
pause
