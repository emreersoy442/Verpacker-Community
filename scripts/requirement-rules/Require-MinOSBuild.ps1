<#
.SYNOPSIS
    Intune Win32 app requirement rule: only allows install on devices
    running at least a specified Windows build number.
.EXAMPLE
    Edit $MinBuild (e.g. 22631 for Windows 11 23H2), paste as a custom
    requirement script in Intune.
#>
# -- EDIT THIS VALUE -----------------------------------------------------
$MinBuild = 19041   # Windows 10 2004
# ------------------------------------------------------------------------
$currentBuild = [int](Get-ItemProperty "HKLM:\SOFTWARE\Microsoft\Windows NT\CurrentVersion").CurrentBuildNumber

if ($currentBuild -ge $MinBuild) {
    Write-Output "Compatible"
} else {
    Write-Output "Incompatible"
}
exit 0
