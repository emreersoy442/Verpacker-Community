# How Intune Win32 App Deployment Works

A conceptual overview for IT admins who are new to packaging applications
for Microsoft Intune.

## The Lifecycle

```mermaid
flowchart LR
    A[Installer<br/>.exe / .msi] --> B[IntuneWinAppUtil<br/>.intunewin package]
    B --> C[Upload to Intune<br/>Win32 App object]
    C --> D[Assign to<br/>Azure AD Group]
    D --> E[Device checks in<br/>Intune Management Extension]
    E --> F{Requirement rules<br/>met?}
    F -->|No| G[Skip install]
    F -->|Yes| H{Detection rule<br/>already true?}
    H -->|Yes| I[Already installed --<br/>no action]
    H -->|No| J[Run install command]
    J --> K[Re-run detection rule]
    K -->|Pass| L[Reported: Installed]
    K -->|Fail| M[Reported: Failed]
```

## Key Concepts

### 1. The .intunewin format

Microsoft's [Win32 Content Prep Tool](https://github.com/microsoft/Microsoft-Win32-Content-Prep-Tool)
(`IntuneWinAppUtil.exe`) wraps your installer and any supporting files into
a single encrypted `.intunewin` archive. This is what you upload to Intune.

```powershell
IntuneWinAppUtil.exe -c <source folder> -s <setup file> -o <output folder>
```

### 2. Detection rules

Tell Intune **"is this app already installed, and at the right version?"**
Without an accurate detection rule, Intune will either:

- Re-install the app every sync cycle (wrong: detection too permissive), or
- Report "failed" forever even though the app is installed (wrong: detection too strict)

See [`scripts/detection-rules/`](../scripts/detection-rules/) for templates.

### 3. Requirement rules

Tell Intune **"should this device even attempt this install?"** Common
uses: architecture gating (x64 vs ARM64), minimum OS build, disk space,
existing app conflicts.

See [`scripts/requirement-rules/`](../scripts/requirement-rules/) for templates.

### 4. Install/uninstall commands

The literal command line Intune runs via the Intune Management Extension
agent, in SYSTEM context, with no user interaction. Must be fully silent.

See [`scripts/install-wrappers/`](../scripts/install-wrappers/) for templates.

### 5. Supersedence

A relationship between two Win32 app objects where installing the new one
triggers removal of the old one on devices that have it. Useful for
version upgrades where you don't want two versions side-by-side.

### 6. Assignment

Win32 apps are assigned to Azure AD groups as **Required** (install
automatically) or **Available** (shown in Company Portal for self-service).

## Where automation helps

Manually repeating this process for dozens of apps, across multiple
versions, across multiple tenants, is the core operational burden this
workflow creates. Tools like [VerPacker](https://verpacker.app) automate
steps 1-4 (packaging, upload, detection rule generation, assignment) and
keep apps updated automatically as new versions are released upstream.
