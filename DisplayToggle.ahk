#Requires AutoHotkey v2.0
#SingleInstance Force

; Ctrl + F12:
; - If two or more displays are active, switch to the laptop screen only.
; - If only one display is active, switch to extended mode.
^F12::
{
    activeMonitorCount := MonitorGetCount()

    if (activeMonitorCount >= 2)
    {
        Run("DisplaySwitch.exe /internal")
        ShowModeNotification("Laptop screen only")
    }
    else
    {
        Run("DisplaySwitch.exe /extend")
        ShowModeNotification("Extended display")
    }
}

ShowModeNotification(message)
{
    ToolTip(message)
    SetTimer(() => ToolTip(), -1500)
}
