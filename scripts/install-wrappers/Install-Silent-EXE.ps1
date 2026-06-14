<#
.SYNOPSIS
    Generic silent-install wrapper for EXE installers, for use as the
    "Install command" in an Intune Win32 app.
.DESCRIPTION
    Many installers support a silent flag (/S, /silent, /quiet, /verysilent)
    but exit codes vary. This wrapper normalizes common "success" exit codes
    (0, 3010 = success-reboot-required) so Intune reports success correctly.
.NOTES
    Place this script alongside your installer in the .intunewin package,
    or reference the installer directly if its native silent flag is
    sufficient (most cases don't need this wrapper).
#>
# -- EDIT THESE VALUES ---------------------------------------------------
$InstallerName = "setup.exe"
$SilentArgs    = "/S /norestart"
# ------------------------------------------------------------------------
$installerPath = Join-Path $PSScriptRoot $InstallerName
$process = Start-Process -FilePath $installerPath -ArgumentList $SilentArgs `
    -Wait -PassThru -NoNewWindow

switch ($process.ExitCode) {
    0    { Write-Output "Install succeeded"; exit 0 }
    3010 { Write-Output "Install succeeded, reboot required"; exit 3010 }
    default {
        Write-Output "Install failed with exit code $($process.ExitCode)"
        exit $process.ExitCode
    }
}
