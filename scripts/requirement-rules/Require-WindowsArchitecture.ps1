<#
.SYNOPSIS
    Intune Win32 app requirement rule: only allows install on a specific
    Windows architecture (x64 or ARM64).
.DESCRIPTION
    Use as a "Use a custom requirement script" -- returns "x64" or "ARM64"
    or "x86" via stdout. Configure the requirement rule in Intune to match
    the expected output string.
#>
$arch = $env:PROCESSOR_ARCHITECTURE

switch ($arch) {
    "AMD64" { Write-Output "x64" }
    "ARM64" { Write-Output "ARM64" }
    "x86"   { Write-Output "x86" }
    default { Write-Output "Unknown" }
}
exit 0
