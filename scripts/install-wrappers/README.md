# Intune Install/Uninstall Wrapper Scripts

Templates for the "Install command" and "Uninstall command" fields when
packaging a Win32 app for Intune via the Microsoft Win32 Content Prep Tool
(`IntuneWinAppUtil.exe`).

## Why wrappers?

Most installers already support a silent flag and can be used directly as
the install command (e.g. `setup.exe /S`). Use these wrappers when you need:

- Normalized exit codes (3010 = success, reboot required)
- Logging for troubleshooting failed deployments
- Generic uninstall logic when you don't have the original uninstaller

## Usage

1. Place the relevant `.ps1` file in the same source folder as your
   installer before running `IntuneWinAppUtil.exe`.
2. Edit the variables at the top of the script.
3. Set the Intune app's install command to:
   ```
   powershell.exe -ExecutionPolicy Bypass -File Install-Silent-EXE.ps1
   ```
4. Set the uninstall command similarly, pointing to the uninstall script.

## Common silent install flags by installer type

| Installer type | Silent flag |
|---|---|
| MSI | `/qn /norestart` |
| Inno Setup | `/VERYSILENT /NORESTART` |
| NSIS | `/S` |
| InstallShield | `/s /v"/qn"` |
| Squirrel (Electron) | `--silent` |
