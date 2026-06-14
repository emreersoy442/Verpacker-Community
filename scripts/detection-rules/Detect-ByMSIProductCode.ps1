<#
.SYNOPSIS
    Intune Win32 app detection rule: checks if an MSI-installed application
    is present via its Product Code GUID.
.DESCRIPTION
    Find the Product Code by running:
        Get-WmiObject Win32_Product | Where-Object { $_.Name -like "*YourApp*" } | Select Name, IdentifyingNumber
.EXAMPLE
    Edit ProductCode below, paste into Intune's custom detection script field.
#>
# -- EDIT THIS VALUE -----------------------------------------------------
$ProductCode = "{00000000-0000-0000-0000-000000000000}"
# ------------------------------------------------------------------------
$uninstallKey         = "HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall\$ProductCode"
$uninstallKeyWow6432  = "HKLM:\SOFTWARE\WOW6432Node\Microsoft\Windows\CurrentVersion\Uninstall\$ProductCode"
if ((Test-Path $uninstallKey) -or (Test-Path $uninstallKeyWow6432)) {
    Write-Output "Detected: MSI product code $ProductCode is installed"
    exit 0
} else {
    Write-Output "Not detected: MSI product code $ProductCode not found"
    exit 1
}
