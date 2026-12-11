# Generalized Installation & Setup Guide

> **Scope:** Platform-neutral, reproducible installation guide for setting up a modern dual-platform engineering workstation (macOS Intel `x86_64` via MacPorts and Windows 11 `x86_64` via `winget`). All paths use `$HOME` or standard system prefixes with zero personal identifiers.

---

## Architecture Decision Matrix

| Platform | CPU Architecture | Recommended Package Manager | Prefix / Root | Notes |
|---|---|---|---|---|
| **macOS** | Intel `x86_64` | **MacPorts** (`port`) | `/opt/local` | Official Homebrew installer rejects non-Apple-Silicon hosts on newer macOS releases |
| **macOS** | Apple Silicon `arm64` | Homebrew (`brew`) or MacPorts (`port`) | `/opt/homebrew` or `/opt/local` | Do not mix Homebrew and MacPorts `PATH` entries for the same toolchain |
| **Windows 11** | `x86_64` / `AMD64` | **winget** (Windows Package Manager) | System / `%LOCALAPPDATA%` | Execute via PowerShell 7 or Windows Terminal |

---

## Track A: macOS Setup (Intel `x86_64` + MacPorts)

### Step 1: Install Apple Command Line Tools
```bash
xcode-select --install
```
Verify installation:
```bash
xcode-select -p
clang --version
git --version
```

### Step 2: Install MacPorts
Download the official MacPorts `.pkg` matching your macOS major release from [macports.org/install.php](https://www.macports.org/install.php), then ensure `/opt/local/bin` and `/opt/local/sbin` are in your `~/.zshrc`:

```zsh
export PATH="/opt/local/bin:/opt/local/sbin:$PATH"
```

Reload your shell and verify:
```zsh
source ~/.zshrc
port version
```

### Step 3: Optional — Local Git Ports Repository
If maintaining a local clone of `macports-ports`:
```bash
git clone https://github.com/macports/macports-ports.git "$HOME/macports-ports"
```
> **Caution:** Back up `/opt/local/etc/macports/sources.conf` before editing it to point to `file://$HOME/macports-ports [default]`. Re-index after updates with `/opt/local/bin/portindex`.

### Step 4: Install Core Toolchains & CLI Utilities
```bash
# Sync port tree first
sudo port selfupdate

# Install CLI utilities
sudo port install tree wget jq ripgrep fzf htop

# Search available versions for runtimes
port search openjdk
port search maven
port search gradle
port search nodejs
port search python3
```
*(Install only the runtimes required by your projects, e.g. OpenJDK 21, Maven 3, Gradle, Node.js, Python 3.14.)*

### Step 5: Verify Read-Only with Repository Scripts
```bash
./scripts/audit/macos-system-audit.sh
./scripts/macos/verify-dev-env.sh
```

---

## Track B: Windows 11 Setup (AMD/Intel `x86_64` + PowerShell)

### Step 1: Verify `winget` & PowerShell
```powershell
$PSVersionTable.PSVersion
winget --version
```

### Step 2: Install Core Developer Tooling (Optional / Per Project)
```powershell
winget install --id Git.Git -e
winget install --id Microsoft.VisualStudioCode -e
winget install --id EclipseAdoptium.Temurin.21.JDK -e
winget install --id OpenJS.NodeJS.LTS -e
winget install --id Python.Python.3.14 -e
```

### Step 3: Run Read-Only Windows Audit
```powershell
.\scripts\audit\windows-system-audit.ps1
```

---

## Security & Hygiene Checklist
- Never run unverified third-party scripts with `sudo`.
- Verify code signatures and Gatekeeper status on downloaded macOS `.app` bundles (`codesign --verify --deep --strict` and `spctl --assess`).
- Use Python `venv` (`python3 -m venv .venv`) for project dependencies instead of installing global `pip` packages.
