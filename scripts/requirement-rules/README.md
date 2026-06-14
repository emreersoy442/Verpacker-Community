# Intune Requirement Rule Templates

Requirement rules run BEFORE detection rules and determine whether Intune
should even attempt the install on a given device -- useful for
architecture-specific or OS-version-specific packages.

## Usage

1. Paste the script as a "Use a custom requirement script" in the Intune
   Win32 app's Requirements tab.
2. Set "Output data type" to **String**.
3. Set the operator and value to match the expected output
   (e.g. `Equals` -> `x64`, or `Equals` -> `Compatible`).

## Common scenarios

- **Architecture-specific packages**: use `Require-WindowsArchitecture.ps1`
  when you have separate x64 and ARM64 installers.
- **Minimum Windows version**: use `Require-MinOSBuild.ps1` when an app
  requires a specific Windows 10/11 feature update.
