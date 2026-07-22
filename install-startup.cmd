@echo off
setlocal

set "SCRIPT=%~dp0DisplayToggle.ahk"
set "STARTUP=%APPDATA%\Microsoft\Windows\Start Menu\Programs\Startup"
set "SHORTCUT=%STARTUP%\DisplayToggle.lnk"

if not exist "%SCRIPT%" (
    echo DisplayToggle.ahk was not found.
    pause
    exit /b 1
)

powershell -NoProfile -ExecutionPolicy Bypass -Command ^
  "$ws = New-Object -ComObject WScript.Shell; " ^
  "$s = $ws.CreateShortcut('%SHORTCUT%'); " ^
  "$s.TargetPath = '%SCRIPT%'; " ^
  "$s.WorkingDirectory = '%~dp0'; " ^
  "$s.Save()"

if errorlevel 1 (
    echo Failed to create the startup shortcut.
    pause
    exit /b 1
)

echo Startup shortcut created:
echo %SHORTCUT%
echo.
echo Run DisplayToggle.ahk once now, or sign out and sign back in.
pause
