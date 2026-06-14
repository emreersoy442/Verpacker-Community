# Intune Detection Rule Templates

These PowerShell scripts are ready-to-use **custom detection rules** for
Intune Win32 app deployments. Detection rules tell Intune whether an
application is already installed (and at what version) so it does not
re-deploy unnecessarily.

## How to use

1. Pick the script that matches your app's install method:
   - **Registry-based** (`Detect-ByRegistryVersion.ps1`) -- most MSI and
     many EXE installers write a `DisplayVersion` to the Windows uninstall
     registry key. Use this when possible -- it is the most reliable.
   - **File-based** (`Detect-ByFileVersion.ps1`) -- for portable apps or
     installers that don't register in the uninstall list.
   - **MSI Product Code** (`Detect-ByMSIProductCode.ps1`) -- for MSI
     packages where you know the GUID.

2. Edit the variables at the top of the script (marked with `EDIT THIS`).

3. In the Intune portal, when creating/editing a Win32 app:
   `Detection rules` -> `Manually configure detection rules` -> `Add` ->
   `Rule type: Use a custom detection script` -> paste the full script.

4. Save and assign. Intune runs this script on each device to determine
   compliance state.

## Finding the registry path

To find the uninstall registry key for an installed app:

```powershell
Get-ChildItem "HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall" |
  Get-ItemProperty | Where-Object { $_.DisplayName -like "*YourAppName*" } |
  Select-Object DisplayName, DisplayVersion, PSChildName
```

`PSChildName` is the GUID to use in `$RegistryPath`.
