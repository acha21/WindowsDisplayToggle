@echo off
setlocal

set "SHORTCUT=%APPDATA%\Microsoft\Windows\Start Menu\Programs\Startup\DisplayToggle.lnk"

if exist "%SHORTCUT%" (
    del "%SHORTCUT%"
    echo Startup shortcut removed.
) else (
    echo No startup shortcut was found.
)

pause
