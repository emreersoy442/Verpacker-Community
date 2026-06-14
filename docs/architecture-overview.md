# VerPacker -- Conceptual Architecture Overview

This is a high-level, conceptual overview of how VerPacker automates Intune
app deployment. It describes the workflow concepts, not implementation details.

```mermaid
flowchart TB
    subgraph Sources["Update Sources"]
        Winget[Winget Package Registry]
        Brew[Homebrew Cask]
    end

    subgraph VerPacker["VerPacker Platform"]
        Poll[Scheduled Version Check]
        Package[Packaging Pipeline]
        Scan[Malware Scan]
    end

    subgraph Microsoft["Microsoft Cloud"]
        Graph[Microsoft Graph API]
        Intune[Intune / Endpoint Manager]
        AAD[Azure AD Device Groups]
    end

    Winget --> Poll
    Brew --> Poll
    Poll -->|New version found| Package
    Package --> Scan
    Scan -->|Clean| Graph
    Graph --> Intune
    Intune --> AAD
    AAD -->|Policy sync| Devices[Managed Devices]
```

## What VerPacker automates

| Manual step | VerPacker equivalent |
|---|---|
| Check vendor site for new version | Scheduled version polling (Winget / Homebrew) |
| Download installer | Automatic download with checksum verification |
| Run IntuneWinAppUtil | Automatic .intunewin packaging |
| Scan for malware before upload | Integrated ClamAV scan |
| Create detection rule | Auto-generated from package metadata |
| Upload to Intune via portal | Microsoft Graph API upload |
| Assign to device groups | Configurable per-app assignment |
| Set up supersedence for updates | Automatic supersedence relationship |
| Repeat for next version | Continuous monitoring |

## Multi-tenant model

VerPacker supports multiple Microsoft 365 / Intune tenants from a single
account -- useful for MSPs managing several client environments. Each
tenant's Azure AD app registration credentials are isolated and encrypted
at rest.

## Security model

- VerPacker requires an Azure AD App Registration with
  `DeviceManagementApps.ReadWrite.All` and related Graph permissions --
  scoped to application management only.
- VerPacker never requires Global Administrator access.
- Installers are scanned with ClamAV before upload.
- All data is encrypted at rest and in transit (TLS).

For setup instructions, see the [Getting Started guide](https://docs.verpacker.app/#/getting-started).
