<#
.SYNOPSIS
    Silent MSI install wrapper with logging, for use as the
    "Install command" in an Intune Win32 app.
#>
# -- EDIT THIS VALUE -----------------------------------------------------
$MsiName = "package.msi"
# ------------------------------------------------------------------------
$msiPath  = Join-Path $PSScriptRoot $MsiName
$logPath  = Join-Path $env:TEMP "$(Split-Path $MsiName -LeafBase)_install.log"
$arguments = "/i `"$msiPath`" /qn /norestart /l*v `"$logPath`""

$process = Start-Process msiexec.exe -ArgumentList $arguments -Wait -PassThru

switch ($process.ExitCode) {
    0    { Write-Output "MSI install succeeded"; exit 0 }
    3010 { Write-Output "MSI install succeeded, reboot required"; exit 3010 }
    default {
        Write-Output "MSI install failed with exit code $($process.ExitCode). See log: $logPath"
        exit $process.ExitCode
    }
}
