# Windows Display Toggle

A small AutoHotkey v2 script that toggles between:

- **Extended display mode**
- **Laptop screen only**

Press **Ctrl + F12** once to switch modes.

## Requirements

- Windows 10 or Windows 11
- [AutoHotkey v2](https://www.autohotkey.com/)

## Usage

1. Install AutoHotkey v2.
2. Double-click `DisplayToggle.ahk`.
3. Press **Ctrl + F12**.

The script checks the number of currently active displays:

- Two or more active displays → switches to laptop screen only.
- One active display → switches to extended mode.

## Start automatically with Windows

Double-click:

```text
install-startup.cmd
```

The installer copies the script to `%LOCALAPPDATA%\DisplayToggle` and creates a
startup shortcut that launches it explicitly with AutoHotkey v2.

To remove it from Windows startup, double-click:

```text
uninstall-startup.cmd
```

## Notes

- `Ctrl + F12` may conflict with an application that already uses that shortcut.
- AutoHotkey normally captures the shortcut globally while this script is running.
- The script uses Windows' built-in `DisplaySwitch.exe`; no administrator rights are normally required.

## License

MIT
