<div align="center">

<img src="assets/banners/hero-banner.png" alt="RyzenOfMac-HacktoStack Hi-Tech Telemetry Banner" width="100%" />

<br />

<!-- Hi-Tech Status Badge Strip -->
<p>
  <img src="https://img.shields.io/badge/RELEASE-v2.0.0-00f0ff?style=for-the-badge&logo=github&logoColor=white&labelColor=0b1120" alt="Release v2.0.0" />
  <img src="https://img.shields.io/badge/macOS-26.7.3_x86__64-0ea5e9?style=for-the-badge&logo=apple&logoColor=white&labelColor=0b1120" alt="macOS x86_64" />
  <img src="https://img.shields.io/badge/MacPorts-2.12.7-10b981?style=for-the-badge&logo=macports&logoColor=white&labelColor=0b1120" alt="MacPorts 2.12.7" />
  <img src="https://img.shields.io/badge/Windows_11_Pro-Ryzen_5_7600X-8b5cf6?style=for-the-badge&logo=windows11&logoColor=white&labelColor=0b1120" alt="Windows 11 Pro" />
  <img src="https://img.shields.io/badge/Audit_Scripts-Read--Only_Safe-f59e0b?style=for-the-badge&logo=gnubash&logoColor=white&labelColor=0b1120" alt="Read-Only Audit Scripts" />
  <img src="https://img.shields.io/badge/License-MIT-ec4899?style=for-the-badge&labelColor=0b1120" alt="MIT License" />
</p>

<h3>
  <a href="#-architecture--telemetry-dashboard">Telemetry Dashboard</a> ·
  <a href="#-dual-node-hardware-matrix">Hardware Matrix</a> ·
  <a href="#-toolchain--stack-analytics">Toolchain Analytics</a> ·
  <a href="#-generalized-installation-guide">Installation Guide</a> ·
  <a href="#-feature-screenshots--walkthrough">Screenshots</a> ·
  <a href="#-documentation-hub">Docs Hub</a>
</h3>

<p>
  <em>A generalized, multi-architecture workstation engineering dashboard, package-manager reference, and read-only system audit suite — evolved from early Windows-hosted macOS/Hackintosh experiments into a clean dual-node infrastructure blueprint.</em>
</p>

</div>

---

## ⚡ Project Showcase

<div align="center">
  <img src="assets/images/dual-workstation-showcase.jpg" alt="Dual-Workstation Engineering Ecosystem" width="94%" />
  <br />
  <sub><b>Dual-Node Engineering Architecture:</b> Primary Intel <code>x86_64</code> macOS Workstation (left) &amp; Secondary AMD Ryzen <code>x86_64</code> Windows 11 Pro Desktop (right)</sub>
</div>

<br />

> [!NOTE]
> **Generalized & Privacy-First:** All dashboards, diagrams, commands, and demonstration screenshots in this repository are strictly generalized—containing **zero** personal usernames, hostnames, private keys, or user-specific paths. Historical v1.0 Hackintosh/VM materials remain safely archived in [`archive/previous-environment/`](./archive/previous-environment/README.md).

---

## 📊 Architecture & Telemetry Dashboard

### 1. Repository Evolution & Audit Pipeline

<div align="center">
  <img src="assets/charts/architecture-pipeline.png" alt="Repository Evolution and Audit Pipeline" width="100%" />
</div>

### 2. Live Topology & Control Flow Graph

```mermaid
flowchart LR
    classDef macNode fill:#082f49,stroke:#38bdf8,stroke-width:2px,color:#e0f2fe
    classDef winNode fill:#064e3b,stroke:#34d399,stroke-width:2px,color:#d1fae5
    classDef pkgNode fill:#3b0764,stroke:#c084fc,stroke-width:2px,color:#f3e8ff
    classDef auditNode fill:#451a03,stroke:#fbbf24,stroke-width:2px,color:#fef3c7
    classDef archNode fill:#1e1b4b,stroke:#818cf8,stroke-width:2px,color:#e0e7ff

    A["🖥️ Node 01: Intel x86_64<br/>macOS 26.7.3 (25G342)"]:::macNode --> B["📦 MacPorts 2.12.7<br/>/opt/local + Local Ports Tree"]:::pkgNode
    B --> C["⚙️ Verified Stack<br/>JDK 21 · Node 26 · Py 3.14 · Git 2.50"]:::macNode
    C --> D["🔍 Read-Only Audit<br/>macos-system-audit.sh & verify-dev-env.sh"]:::auditNode

    E["🪟 Node 02: AMD Ryzen 5 7600X<br/>Windows 11 Pro · RX 6750 XT"]:::winNode --> F["🪟 PowerShell Audit<br/>windows-system-audit.ps1"]:::auditNode

    G["🗄️ Historical v1.0<br/>VMware · QEMU · OpenCore"]:::archNode -. "Archived (Read-Only)" .-> H["📁 archive/previous-environment/"]:::archNode
```

---

## 🖥️ Dual-Node Hardware Matrix

<div align="center">
  <img src="assets/charts/hardware-telemetry-chart.png" alt="Dual-Node Hardware Telemetry Comparison Chart" width="100%" />
</div>

<br />

| Telemetry Metric | Node 01 · Primary macOS Workstation | Node 02 · Secondary Windows Desktop |
| :--- | :--- | :--- |
| **Role** | Primary Development Machine | Separate Physical Windows Workstation |
| **Class / Platform** | `iMac20,1`-class (`x86_64`) | Custom Desktop (`AMD64` / `x86_64`) |
| **CPU** | Intel Core i5 (8-Core) | AMD Ryzen 5 7600X (6-Core / 12-Thread) |
| **Memory** | `16 GB` System RAM | `32 GB` DDR5 |
| **Graphics** | Integrated / Platform Graphics | AMD Radeon RX 6750 XT (`12 GB` VRAM) |
| **Storage / Board** | Verified locally via `df -h /` | `1 TB` SSD · MSI B650 Gaming Plus WiFi · `750W` PSU |
| **Operating System** | macOS `26.7.3` (Build `25G342` · Darwin `25.6.0`) | Windows 11 Pro *(build pending local audit)* |
| **Package Manager** | **MacPorts `2.12.7`** (`/opt/local`) | `winget` / PowerShell *(pending local audit)* |

> [!IMPORTANT]
> **Architecture Boundary:** Node 01 is native Apple Intel `x86_64` hardware—**not** a Hackintosh. Node 02 is a standalone Windows 11 Pro desktop; previous v1.0 Hackintosh/macOS VM setups are **not** assumed active or bootable on Node 02.

---

## 📈 Toolchain & Stack Analytics

<div align="center">
  <img src="assets/charts/toolchain-dashboard.png" alt="Verified macOS Development Stack Telemetry Dashboard" width="100%" />
</div>

### Compute & Toolchain Capacity Chart

```mermaid
xychart-beta
    title "Verified Toolchain & Hardware Metric Comparison"
    x-axis ["Node01 RAM (GB)", "Node02 RAM (GB)", "Node02 VRAM (GB)", "Node.js Major", "OpenJDK Major", "Clang Major", "ripgrep Major", "Python Minor*"]
    y-axis "Scale / Major Version" 0 --> 35
    bar [16, 32, 12, 26, 21, 21, 16, 14]
```

> *Note: `Python Minor*` represents the `3.14` minor branch (`3.14.10`). Exact runtime matrix below:*

<details>
<summary><b>Click to expand full verified CLI & GUI inventory table</b></summary>

| Category | Component | Verified Version | Status |
| :--- | :--- | :--- | :--- |
| **Package Manager** | MacPorts | `2.12.7` (`/opt/local`) | ![Active](https://img.shields.io/badge/-Active-10b981?style=flat-square) |
| **Compiler / VCS** | Apple `clang` · Git | `21.0.0` · `2.50.1` (Apple CLT) | ![Active](https://img.shields.io/badge/-Active-10b981?style=flat-square) |
| **JVM Stack** | OpenJDK · Maven · Gradle | `21.0.13.1` · `3.10.2` · `9.9.3` | ![Tested](https://img.shields.io/badge/-Tested-0ea5e9?style=flat-square) |
| **JavaScript** | Node.js · npm | `26.14.0` · `11.21.3` | ![Tested](https://img.shields.io/badge/-Tested-0ea5e9?style=flat-square) |
| **Python** | Python · IDLE · Launcher · Wish | `3.14.10` · `3.14.10` · `3.14.10` · `8.5.9` | ![Tested](https://img.shields.io/badge/-Tested-0ea5e9?style=flat-square) |
| **CLI Utilities** | `tree` · `wget` · `jq` · `ripgrep` · `fzf` · `htop` | `2.3.2` · `1.25.0` · `1.8.2` · `16.0.0` · `0.75.0` · `3.5.3` | ![Installed](https://img.shields.io/badge/-Installed-8b5cf6?style=flat-square) |
| **IDEs & Editors** | Visual Studio Code · IntelliJ IDEA | `1.150.0` · `2026.3.1` | ![Installed](https://img.shields.io/badge/-Installed-ec4899?style=flat-square) |
| **DB / API / Git** | DBeaver Community · Bruno · GitHub Desktop | `26.3.0` · `4.4.0` · `4.0.0` | ![Installed](https://img.shields.io/badge/-Installed-ec4899?style=flat-square) |
| **Browsers & Apple** | Google Chrome · Apple Developer · TestFlight | `159.0.8154.59` · `11.1.2` · `4.4.0` | ![Installed](https://img.shields.io/badge/-Installed-ec4899?style=flat-square) |
| **Removed** | Android Studio, SDK, AVD, MacPorts Android tools | — | ![Uninstalled](https://img.shields.io/badge/-Uninstalled-ef4444?style=flat-square) |

</details>

---

## 🛠️ Generalized Installation Guide

This blueprint works cleanly on any Intel `x86_64` macOS workstation (via **MacPorts**) or `x86_64` Windows 11 workstation (via **`winget`**). For the full step-by-step handbook, see [`docs/guides/generalized-installation-guide.md`](./docs/guides/generalized-installation-guide.md).

<table>
<tr>
<td width="50%" valign="top">

### 🍎 Track A — macOS (`x86_64` + MacPorts)

1. **Install Xcode Command Line Tools:**
   ```bash
   xcode-select --install
   ```
2. **Install MacPorts** from [macports.org](https://www.macports.org/install.php) *(required on Intel `x86_64` where the official Homebrew installer reports Apple-Silicon-only support)*.
3. **Configure `zsh` PATH (`~/.zshrc`):**
   ```zsh
   export PATH="/opt/local/bin:/opt/local/sbin:$PATH"
   ```
4. **Sync & Install Core CLI Utilities:**
   ```bash
   sudo port selfupdate
   sudo port install tree wget jq ripgrep fzf htop
   ```
5. **Optional Local Ports Clone:**
   ```bash
   git clone https://github.com/macports/macports-ports.git "$HOME/macports-ports"
   ```
6. **Run Read-Only Verification:**
   ```bash
   ./scripts/audit/macos-system-audit.sh
   ./scripts/macos/verify-dev-env.sh
   ```

</td>
<td width="50%" valign="top">

### 🪟 Track B — Windows 11 (`x86_64` + PowerShell)

1. **Verify PowerShell & `winget`:**
   ```powershell
   $PSVersionTable.PSVersion
   winget --version
   ```
2. **Install Core Dev Stack (Per-Project Basis):**
   ```powershell
   winget install --id Git.Git -e
   winget install --id Microsoft.VisualStudioCode -e
   winget install --id EclipseAdoptium.Temurin.21.JDK -e
   winget install --id OpenJS.NodeJS.LTS -e
   winget install --id Python.Python.3.14 -e
   ```
3. **Run Read-Only Windows Audit:**
   ```powershell
   .\scripts\audit\windows-system-audit.ps1
   ```
4. **Security & Hygiene Rules:**
   - Never run unverified setup scripts with elevated privileges.
   - Use isolated Python virtual environments (`python -m venv .venv`).
   - Verify macOS app bundles with `codesign` & `spctl` before trusting.

</td>
</tr>
</table>

---

## 📸 Feature Screenshots & Walkthrough

> All screenshots below are anonymized, generalized demonstration captures showing each stage of the repository's read-only audit, toolchain verification, MacPorts workflow, Windows PowerShell audit, and static CI checks.

### Step 1 — Read-Only macOS System & Hardware Audit
Executes `./scripts/audit/macos-system-audit.sh` without `sudo` or system mutations to collect OS, kernel, CPU, memory, disk, CLT, MacPorts, toolchains, and GUI app status.
<div align="center">
  <img src="assets/screenshots/01-macos-system-audit.png" alt="macOS System Audit Terminal Screenshot" width="96%" />
</div>

### Step 2 — 15-Point Toolchain Health Verification
Executes `./scripts/macos/verify-dev-env.sh` to validate every expected CLI binary on `PATH` and return a deterministic exit code (`0` on full pass).
<div align="center">
  <img src="assets/screenshots/02-toolchain-verification.png" alt="Toolchain Verification Screenshot" width="96%" />
</div>

### Step 3 — MacPorts `2.12.7` & Local Ports Tree Workflow
Demonstrates verifying `/opt/local/bin/port`, inspecting active requested ports, checking `sources.conf`, and indexing a local ports clone under `$HOME/macports-ports`.
<div align="center">
  <img src="assets/screenshots/03-macports-workflow.png" alt="MacPorts Workflow Screenshot" width="96%" />
</div>

### Step 4 — Windows 11 Pro Read-Only PowerShell Audit
Demonstrates `.\scripts\audit\windows-system-audit.ps1` using read-only `Get-CimInstance` and `Get-Volume` queries for the secondary `AMD64` workstation.
<div align="center">
  <img src="assets/screenshots/04-windows-powershell-audit.png" alt="Windows PowerShell Audit Screenshot" width="96%" />
</div>

### Step 5 — Static Syntax, Link Integrity & Privacy Checks
Demonstrates `bash -n` shell syntax verification, directory hygiene, Markdown link checking, and zero-PII validation across the modernized repository.
<div align="center">
  <img src="assets/screenshots/05-repo-structure-validation.png" alt="Repository Validation Screenshot" width="96%" />
</div>

---

## 🧭 Documentation Hub

<div align="center">
  <img src="assets/images/systems-architecture-cover.jpg" alt="Systems Architecture Cover" width="96%" />
</div>

<br />

| Section | Description | Link |
| :--- | :--- | :--- |
| **Overview & History** | Lifecycle classification & evolution from v1.0 to v2.0 | [overview.md](./docs/overview.md) · [project-history.md](./docs/project-history.md) |
| **Generalized Setup** | Platform-neutral installation guide (macOS & Windows) | [generalized-installation-guide.md](./docs/guides/generalized-installation-guide.md) |
| **Hardware Profiles** | Primary `iMac20,1` & secondary `AMD64` workstation specs | [imac-development-machine.md](./docs/hardware/imac-development-machine.md) · [diva-windows-desktop.md](./docs/hardware/diva-windows-desktop.md) |
| **macOS Stack** | System info, MacPorts guide, toolchain, apps & cleanup | [macports-setup.md](./docs/macos/macports-setup.md) · [development-environment.md](./docs/macos/development-environment.md) · [installed-applications.md](./docs/macos/installed-applications.md) |
| **Maintenance & Fixes** | Duplicate/installer Trash audit & known troubleshooting tips | [maintenance.md](./docs/macos/maintenance.md) · [known-issues.md](./docs/troubleshooting/known-issues.md) |
| **Windows Node** | Windows 11 Pro environment & local verification checklist | [diva-environment.md](./docs/windows/diva-environment.md) |
| **Audit Scripts** | Read-only macOS/Windows audit & verification scripts | [scripts/README.md](./scripts/README.md) |
| **Historical Archive** | Preserved v1.0 Hackintosh/VM scripts, README & links | [archive/previous-environment/](./archive/previous-environment/README.md) · [links/](./links/README.md) |

---

## 🛡️ Maintenance, Safety & Known Limitations

- **Trash Cleanup Note:** Duplicate app bundles and an obsolete `~17 GB` macOS installer (`Install macOS Tahoe.app`, which failed signature/Gatekeeper checks) were moved to **Trash**—not confirmed permanently deleted, so disk space is not reported as permanently recovered until Trash is emptied.
- **Safety Guarantees:** Active scripts never modify SIP, Gatekeeper, file permissions, ownership, or installed packages.
- **Unverified Windows Software State:** Exact Windows 11 build number and installed Windows developer packages remain unverified until `windows-system-audit.ps1` is run locally on the Windows host.
- **Historical Links:** External URLs under [`links/`](./links/README.md) are preserved from v1.0 for historical context and have not been live-verified.

---

<div align="center">

**Maintained under [MIT License](./LICENSE) · See [CHANGELOG.md](./CHANGELOG.md) & [CONTRIBUTING.md](./CONTRIBUTING.md)**

</div>
