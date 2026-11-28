$ErrorActionPreference = "Stop"

$SysCursors = Join-Path $env:SystemRoot "cursors"
$RegPath = "HKCU:\Control Panel\Cursors"

$Defaults = [ordered]@{
    "Arrow"       = Join-Path $SysCursors "aero_arrow.cur"
    "AppStarting" = Join-Path $SysCursors "aero_working.ani"
    "Hand"        = Join-Path $SysCursors "aero_link.cur"
    "IBeam"       = ""
    "SizeWE"      = Join-Path $SysCursors "aero_ew.cur"
    "SizeNS"      = Join-Path $SysCursors "aero_ns.cur"
    "SizeNWSE"    = Join-Path $SysCursors "aero_nwse.cur"
    "SizeNESW"    = Join-Path $SysCursors "aero_nesw.cur"
    "SizeAll"     = Join-Path $SysCursors "aero_move.cur"
}

foreach ($key in $Defaults.Keys) {
    Set-ItemProperty -Path $RegPath -Name $key -Value $Defaults[$key]
}

$Sig = @"
using System;
using System.Runtime.InteropServices;

public static class Win32CursorRestore {
    [DllImport("user32.dll", SetLastError = true)]
    public static extern bool SystemParametersInfo(uint uiAction, uint uiParam, IntPtr pvParam, uint fWinIni);
}
"@
Add-Type -TypeDefinition $Sig

$ok = [Win32CursorRestore]::SystemParametersInfo(0x0057, 0, [IntPtr]::Zero, 0x02)
if (-not $ok) {
    $err = [System.Runtime.InteropServices.Marshal]::GetLastWin32Error()
    throw "SystemParametersInfo failed with Win32 error $err"
}

Write-Host "Default Windows cursors restored!"
