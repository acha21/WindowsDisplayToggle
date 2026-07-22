@echo off
setlocal

set "SOURCE_SCRIPT=%~dp0DisplayToggle.ahk"
set "INSTALL_DIR=%LocalAppData%\DisplayToggle"
set "SCRIPT=%INSTALL_DIR%\DisplayToggle.ahk"
set "STARTUP=%APPDATA%\Microsoft\Windows\Start Menu\Programs\Startup"
set "SHORTCUT=%STARTUP%\DisplayToggle.lnk"
set "AUTOHOTKEY="

if not exist "%SOURCE_SCRIPT%" (
    echo DisplayToggle.ahk was not found.
    pause
    exit /b 1
)

rem Find an AutoHotkey v2 installation (system-wide or per-user).
if exist "%ProgramFiles%\AutoHotkey\v2\AutoHotkey.exe" set "AUTOHOTKEY=%ProgramFiles%\AutoHotkey\v2\AutoHotkey.exe"
if not defined AUTOHOTKEY if exist "%ProgramFiles%\AutoHotkey\v2\AutoHotkey64.exe" set "AUTOHOTKEY=%ProgramFiles%\AutoHotkey\v2\AutoHotkey64.exe"
if not defined AUTOHOTKEY if exist "%LocalAppData%\Programs\AutoHotkey\v2\AutoHotkey.exe" set "AUTOHOTKEY=%LocalAppData%\Programs\AutoHotkey\v2\AutoHotkey.exe"
if not defined AUTOHOTKEY if exist "%LocalAppData%\Programs\AutoHotkey\v2\AutoHotkey64.exe" set "AUTOHOTKEY=%LocalAppData%\Programs\AutoHotkey\v2\AutoHotkey64.exe"

if not defined AUTOHOTKEY (
    echo AutoHotkey v2 was not found.
    echo Install AutoHotkey v2, then run this file again.
    pause
    exit /b 1
)

if not exist "%INSTALL_DIR%" mkdir "%INSTALL_DIR%"
if errorlevel 1 (
    echo Failed to create the installation folder:
    echo %INSTALL_DIR%
    pause
    exit /b 1
)

copy /Y "%SOURCE_SCRIPT%" "%SCRIPT%" >nul
if errorlevel 1 (
    echo Failed to copy DisplayToggle.ahk to:
    echo %SCRIPT%
    pause
    exit /b 1
)

set "DT_SCRIPT=%SCRIPT%"
set "DT_SHORTCUT=%SHORTCUT%"
set "DT_WORKDIR=%INSTALL_DIR%"
set "DT_AUTOHOTKEY=%AUTOHOTKEY%"

powershell -NoProfile -ExecutionPolicy Bypass -Command ^
  "$ws = New-Object -ComObject WScript.Shell; " ^
  "$s = $ws.CreateShortcut($env:DT_SHORTCUT); " ^
  "$s.TargetPath = $env:DT_AUTOHOTKEY; " ^
  "$s.Arguments = [char]34 + $env:DT_SCRIPT + [char]34; " ^
  "$s.WorkingDirectory = $env:DT_WORKDIR; " ^
  "$s.IconLocation = $env:DT_AUTOHOTKEY + ',0'; " ^
  "$s.Save()"

if errorlevel 1 (
    echo Failed to create the startup shortcut.
    pause
    exit /b 1
)

echo Startup shortcut created:
echo %SHORTCUT%
echo Installed script:
echo %SCRIPT%
echo AutoHotkey v2:
echo %AUTOHOTKEY%
echo.
echo Sign out and sign back in to start DisplayToggle automatically.
pause
