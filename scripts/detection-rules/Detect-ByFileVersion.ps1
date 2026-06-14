<#
.SYNOPSIS
    Intune Win32 app detection rule: checks a file's version metadata
    directly (useful for portable apps with no registry uninstall key).
.EXAMPLE
    Edit FilePath and MinVersion, paste into Intune's custom detection script field.
#>
# -- EDIT THESE TWO VALUES -----------------------------------------------
$FilePath   = "C:\Program Files\YourApp\YourApp.exe"
$MinVersion = "1.0.0.0"
# ------------------------------------------------------------------------
try {
    if (-not (Test-Path $FilePath)) {
        Write-Output "Not detected: file not found at $FilePath"
        exit 1
    }
    $fileVersion = (Get-Item $FilePath).VersionInfo.FileVersion
    $installedVersion = [version]($fileVersion -replace '[^\d\.]', '')
    $requiredVersion  = [version]$MinVersion
    if ($installedVersion -ge $requiredVersion) {
        Write-Output "Detected: file version $installedVersion (>= $MinVersion)"
        exit 0
    } else {
        Write-Output "Not detected: file version $installedVersion is below required $MinVersion"
        exit 1
    }
} catch {
    Write-Output "Not detected: $($_.Exception.Message)"
    exit 1
}
