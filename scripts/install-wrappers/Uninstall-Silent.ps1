<#
.SYNOPSIS
    Generic silent uninstall by reading the UninstallString from the
    registry, for use as the "Uninstall command" in an Intune Win32 app.
#>
# -- EDIT THIS VALUE -----------------------------------------------------
$DisplayNamePattern = "*YourAppName*"
# ------------------------------------------------------------------------
$uninstallKeys = @(
    "HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall\*",
    "HKLM:\SOFTWARE\WOW6432Node\Microsoft\Windows\CurrentVersion\Uninstall\*"
)

$app = Get-ItemProperty $uninstallKeys -ErrorAction SilentlyContinue |
    Where-Object { $_.DisplayName -like $DisplayNamePattern } |
    Select-Object -First 1

if (-not $app) {
    Write-Output "App not found -- already uninstalled?"
    exit 0
}

$uninstallString = $app.UninstallString

if ($uninstallString -match "msiexec") {
    $productCode = $app.PSChildName
    Start-Process msiexec.exe -ArgumentList "/x $productCode /qn /norestart" -Wait
} else {
    # Most EXE uninstallers support /S or /silent -- adjust as needed
    Start-Process -FilePath $uninstallString -ArgumentList "/S" -Wait
}

Write-Output "Uninstall command executed"
exit 0
