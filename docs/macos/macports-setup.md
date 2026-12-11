# MacPorts Setup & Operations

> **Status:** Current (`iMac20,1`, Intel `x86_64`)

## Why MacPorts Is Used

Official Homebrew installation was attempted on this `iMac20,1` and rejected because the installer reported that Homebrew is supported only on Apple Silicon. **MacPorts 2.12.7** is therefore the active, supported package manager for this Intel `x86_64` system.

Do not attempt to replace MacPorts with Homebrew unless a verified, supported installation path is established.

## Installation Paths & Local Ports Repository

| Component | Path | Notes |
|---|---|---|
| **MacPorts Prefix** | `/opt/local` | Binaries in `/opt/local/bin` and `/opt/local/sbin` |
| **Local Ports Tree** | `$HOME/macports-ports` | Local Git clone of the MacPorts ports repository |
| **Sources Config** | `/opt/local/etc/macports/sources.conf` | Configured to use the local repository source |

> **Warning on `sources.conf`:** Modifying `/opt/local/etc/macports/sources.conf` changes where `port` resolves port definitions and signatures. If you disable or reorder the default rsync/local entries improperly, `port selfupdate` or `port sync` may fail or pull unverified definitions. Always back up `/opt/local/etc/macports/sources.conf` before editing.

## Common MacPorts Commands

### Inspect Installed Packages
```bash
port version
port installed
port installed active
```

### Search for Packages
```bash
port search <name>
port info <portname>
```

### Install and Uninstall Packages
```bash
sudo port install <portname>
sudo port uninstall <portname>
# Remove inactive/obsolete dependencies carefully:
sudo port uninstall inactive
```

### Select Package Versions (Where Supported)
Some ports (e.g., Python, GCC, LLVM) support `port select`:
```bash
port select --summary
port select --list python
sudo port select --set python python314
```

### Update MacPorts and Installed Ports
If using a local Git ports tree at `$HOME/macports-ports`, update the local tree or sync as configured:
```bash
sudo port selfupdate
port outdated
sudo port upgrade outdated
```

### Troubleshooting Ports & Sources
```bash
# Re-index local ports tree if port definitions were modified:
cd "$HOME/macports-ports" && /opt/local/bin/portindex

# Verify PATH includes MacPorts before system shims where intended:
echo "$PATH"
which port
```
