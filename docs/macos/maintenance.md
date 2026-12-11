# macOS Maintenance & Cleanup Log

> **Status:** Current (`iMac20,1`)

## Recent Cleanup Actions

### 1. Duplicate Applications Moved to Trash
Duplicate copies were identified and moved to Trash while retaining verified copies in `/Applications`:

| Moved to Trash | Retained Copy | Verification Status |
|---|---|---|
| `$HOME/Downloads/GitHubDesktop-Verify/GitHub Desktop.app` | `/Applications/GitHub Desktop.app` | Passed code-signature verification & Gatekeeper assessment |
| `$HOME/Applications/IntelliJ IDEA.app` | `/Applications/IntelliJ IDEA.app` | Passed code-signature verification & Gatekeeper assessment |

### 2. Obsolete macOS Installer Moved to Trash
- **Item:** `/System/Volumes/Data/Previous Content/Applications/Install macOS Tahoe.app` (~17 GB)
- **Reason:** Code-signature verification returned an obsolete resource-envelope error, and Gatekeeper rejected it.
- **Safety checks at removal:** Not executed; no installer process was running and no matching installer disk image was mounted when moved to Trash.

> **Important:** The items above are in **Trash**, not confirmed permanently deleted. Do **not** count their ~17 GB+ footprint as permanently recovered disk space until Trash is emptied.

### 3. Android Tooling Removal
- **Android Studio** (including SDK, AVD, settings, caches, and logs) was completely uninstalled.
- **Android platform tools** were uninstalled through MacPorts.

## Routine Maintenance Checklist (Read-Only Checks First)

```bash
# 1. Run the read-only system audit
./scripts/audit/macos-system-audit.sh

# 2. Check MacPorts outdated packages
port outdated

# 3. Verify app signatures if needed
codesign --verify --deep --strict "/Applications/GitHub Desktop.app"
spctl --assess --verbose=4 "/Applications/GitHub Desktop.app"
```
