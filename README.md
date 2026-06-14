# VerPacker Community

Free, open-source resources for IT administrators working with
[Microsoft Intune](https://www.microsoft.com/en-us/security/business/microsoft-intune)
application deployment -- maintained by the team behind
[VerPacker](https://verpacker.app).

**Nothing in this repository requires a VerPacker account.** Everything
here is free to use, fork, and modify under the MIT license.

---

## What's in this repo

### Scripts -- PowerShell Templates

Ready-to-use templates for Intune Win32 app deployment:

- **[scripts/detection-rules/](scripts/detection-rules/)** -- Custom detection scripts
  (registry, file version, MSI product code)
- **[scripts/install-wrappers/](scripts/install-wrappers/)** -- Silent install/uninstall
  command wrappers with normalized exit codes
- **[scripts/requirement-rules/](scripts/requirement-rules/)** -- Architecture and
  OS version gating scripts

### CLI -- winget-intune-helper

A small standalone CLI tool that generates Intune detection rules directly
from a [Winget](https://github.com/microsoft/winget-pkgs) package ID:

```bash
npx winget-intune-helper detect Google.Chrome
```

Zero dependencies on VerPacker. MIT licensed. See [cli/winget-intune-helper/](cli/winget-intune-helper/).

### Documentation

- **[How Intune App Deployment Works](docs/how-intune-app-deployment-works.md)** --
  A conceptual walkthrough of the full Win32 app lifecycle, with diagrams
- **[VerPacker Architecture Overview](docs/architecture-overview.md)** --
  How VerPacker automates this lifecycle end-to-end
- **[Webhook Payload Formats](docs/webhook-payload-formats.md)** -- For
  building custom Teams/Slack/generic webhook integrations

---

## About VerPacker

[VerPacker](https://verpacker.app) automates the full lifecycle of
third-party application packaging and deployment through Microsoft Intune:
automatic version detection (via Winget and Homebrew), packaging, malware
scanning, Graph API upload, device group assignment, and supersedence --
so IT teams stop manually repackaging Chrome, Zoom, and dozens of other
apps every time a new version ships.

- Website: [verpacker.app](https://verpacker.app)
- Documentation: [docs.verpacker.app](https://docs.verpacker.app)
- YouTube: [youtube.com/@verpacker-msintune-app](https://youtube.com/@verpacker-msintune-app)

---

## Contributing

Found a bug in a script, or have a detection rule template for a common
app that others would benefit from? PRs welcome. Please:

1. Test your script against a real Intune deployment before submitting
2. Include a comment block explaining what it does and any variables to edit
3. Add an entry to the relevant folder's README

---

## License

MIT -- see [LICENSE](LICENSE). Use these scripts freely, with or without
attribution, in commercial or personal environments.
