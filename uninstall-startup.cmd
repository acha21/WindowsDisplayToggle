@echo off
setlocal

set "SHORTCUT=%APPDATA%\Microsoft\Windows\Start Menu\Programs\Startup\DisplayToggle.lnk"
set "INSTALL_DIR=%LocalAppData%\DisplayToggle"
set "SCRIPT=%INSTALL_DIR%\DisplayToggle.ahk"

if exist "%SHORTCUT%" (
    del "%SHORTCUT%"
    echo Startup shortcut removed.
) else (
    echo No startup shortcut was found.
)

if exist "%SCRIPT%" (
    del "%SCRIPT%"
    echo Installed script removed.
)

if exist "%INSTALL_DIR%" rd "%INSTALL_DIR%" 2>nul

pause
