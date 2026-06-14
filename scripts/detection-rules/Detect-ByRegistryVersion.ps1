<#
.SYNOPSIS
    Intune Win32 app detection rule: checks if an application is installed
    and meets a minimum version, based on a registry value.
.DESCRIPTION
    Use this as a "Use a custom detection script" rule in Intune when
    deploying Win32 (.intunewin) apps. Returns exit code 0 + "Detected"
    if the app is present and version >= MinVersion, otherwise exits 1.
.PARAMETER RegistryPath
    Full registry path to check, e.g.
    "HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall\{GUID}"
.PARAMETER ValueName
    Name of the registry value containing the version string (commonly
    "DisplayVersion").
.PARAMETER MinVersion
    Minimum acceptable version, e.g. "124.0.6367.78"
.EXAMPLE
    Edit the variables below, then paste this entire script into Intune's
    "Custom detection script" field for your Win32 app.
#>
# -- EDIT THESE THREE VALUES ---------------------------------------------
$RegistryPath = "HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall\{YOUR-APP-GUID}"
$ValueName    = "DisplayVersion"
$MinVersion   = "1.0.0.0"
# ------------------------------------------------------------------------
try {
    if (-not (Test-Path $RegistryPath)) {
        Write-Output "Not detected: registry key not found"
        exit 1
    }
    $installed = (Get-ItemProperty -Path $RegistryPath -Name $ValueName -ErrorAction Stop).$ValueName
    $installedVersion = [version]($installed -replace '[^\d\.]', '')
    $requiredVersion  = [version]$MinVersion
    if ($installedVersion -ge $requiredVersion) {
        Write-Output "Detected: version $installedVersion (>= $MinVersion)"
        exit 0
    } else {
        Write-Output "Not detected: installed version $installedVersion is below required $MinVersion"
        exit 1
    }
} catch {
    Write-Output "Not detected: $($_.Exception.Message)"
    exit 1
}
