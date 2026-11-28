$ErrorActionPreference = "Stop"

$SourceDir = Join-Path $PSScriptRoot "cursors"
$DestDir = Join-Path $env:LOCALAPPDATA "AntigravityCursor"

if (-not (Test-Path $SourceDir)) {
    throw "Cursors folder not found at $SourceDir"
}

New-Item -ItemType Directory -Path $DestDir -Force | Out-Null

$CursorMap = [ordered]@{
    "Arrow"       = "antigravity_arrow.cur"
    "AppStarting" = "antigravity_working.ani"
    "Hand"        = "antigravity_hand.cur"
    "IBeam"       = "antigravity_ibeam.cur"
    "SizeWE"      = "antigravity_ew.cur"
    "SizeNS"      = "antigravity_ns.cur"
    "SizeNWSE"    = "antigravity_nwse.cur"
    "SizeNESW"    = "antigravity_nesw.cur"
    "SizeAll"     = "antigravity_move.cur"
}

$RegPath = "HKCU:\Control Panel\Cursors"

foreach ($key in $CursorMap.Keys) {
    $fileName = $CursorMap[$key]
    $srcFile = Join-Path $SourceDir $fileName
    if (-not (Test-Path $srcFile)) {
        throw "Missing cursor file: $srcFile"
    }
    $dstFile = Join-Path $DestDir $fileName
    Copy-Item -Path $srcFile -Destination $dstFile -Force
    Set-ItemProperty -Path $RegPath -Name $key -Value $dstFile
}

$Sig = @"
using System;
using System.Runtime.InteropServices;

public static class Win32CursorRefresh {
    [DllImport("user32.dll", SetLastError = true)]
    public static extern bool SystemParametersInfo(uint uiAction, uint uiParam, IntPtr pvParam, uint fWinIni);
}
"@
Add-Type -TypeDefinition $Sig

$ok = [Win32CursorRefresh]::SystemParametersInfo(0x0057, 0, [IntPtr]::Zero, 0x02)
if (-not $ok) {
    $err = [System.Runtime.InteropServices.Marshal]::GetLastWin32Error()
    throw "SystemParametersInfo failed with Win32 error $err"
}

Write-Host "Antigravity Windows Cursors installed and activated!"
Write-Host "Installed location: $DestDir"
