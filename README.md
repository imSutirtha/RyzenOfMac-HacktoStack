<div align="center">

<img src="assets/banners/hero-banner.png" alt="RyzenOfMac-HacktoStack Banner" width="100%" />

<p>
  <a href="https://github.com/Nwflower/Reims-Go"><img src="https://img.shields.io/badge/Powered_By-Reims--Go-7c3aed?style=for-the-badge&logo=github&logoColor=white" alt="Powered by Reims-Go" /></a>
  <img src="https://img.shields.io/badge/Windows_11_Pro-Ryzen_5_7600X-2563eb?style=for-the-badge&logo=windows11&logoColor=white" alt="Windows 11 Pro" />
  <img src="https://img.shields.io/badge/macOS-26.7.3_x86__64-0891b2?style=for-the-badge&logo=apple&logoColor=white" alt="macOS 26.7.3" />
  <img src="https://img.shields.io/badge/MacPorts-2.12.7-059669?style=for-the-badge&logo=macports&logoColor=white" alt="MacPorts 2.12.7" />
  <img src="https://img.shields.io/badge/License-MIT-334155?style=for-the-badge" alt="MIT License" />
</p>

<p>
  <a href="#1-architecture--resource-charts">Architecture &amp; Charts</a> ·
  <a href="#2-system-configurations-windows-host--macos-guest">System Configs</a> ·
  <a href="#3-primary-setup-tutorial-macos-on-windows-with-reims-go">Primary Setup (Reims-Go)</a> ·
  <a href="#4-post-install-setup-macos-developer-stack">macOS Dev Setup</a> ·
  <a href="#5-windows-host-setup--audit">Windows Setup</a> ·
  <a href="#6-documentation--scripts">Docs &amp; Scripts</a>
</p>

</div>

---

## Overview & Tool Credits

**RyzenOfMac-HacktoStack** documents how to set up and run a **GPU-accelerated macOS environment on an AMD Ryzen Windows 11 host** for the first time, followed by configuring a complete **MacPorts-based developer stack** and read-only **system audit scripts** on both machines.

### Core Tool Credit: Reims-Go & `reims-vgpu`

This setup uses **[Reims-Go](https://github.com/Nwflower/Reims-Go)** (Apache-2.0 License), an open-source Windows desktop application built by **[Nwflower](https://github.com/Nwflower)** around **[steelbrain/reims-vgpu](https://github.com/steelbrain/reims-vgpu)**.

- **What it solves:** Instead of running unaccelerated VMs or maintaining fragile bare-metal Hackintosh EFI folders on a Windows PC, Reims-Go bridges macOS **Metal 3** graphics calls to **Vulkan** on your Windows discrete GPU over **QEMU + WHPX**.
- **Official links:** [Nwflower/Reims-Go GitHub](https://github.com/Nwflower/Reims-Go) · [Latest Releases](https://github.com/Nwflower/Reims-Go/releases/latest) · [Official Docs (reims.dev)](https://reims.dev/en/docs/quick-start) · [steelbrain/reims-vgpu](https://github.com/steelbrain/reims-vgpu)

> *Privacy note: All system specs, commands, and screenshots in this repository are generalized—no personal usernames, hostnames, serial numbers, or local user paths are exposed.*

---

## 1. Architecture & Resource Charts

### Stack Layer Diagram

<div align="center">
  <img src="assets/charts/stack-architecture.png" alt="4-Layer Architecture: Windows Host, Reims-Go, macOS Guest, Dev Stack" width="100%" />
</div>

### Host vs. Guest Allocation & Toolchain Summary

<div align="center">
  <img src="assets/charts/resource-allocation-chart.png" alt="Host vs Guest Resource Allocation and Verified Software Counts" width="100%" />
</div>

### Setup Journey (First Boot to Verified Dev Environment)

```mermaid
flowchart LR
    classDef win fill:#0f172a,stroke:#38bdf8,stroke-width:2px,color:#f8fafc
    classDef reims fill:#3b0764,stroke:#c084fc,stroke-width:2px,color:#f3e8ff
    classDef mac fill:#082f49,stroke:#38bdf8,stroke-width:2px,color:#e0f2fe
    classDef dev fill:#064e3b,stroke:#34d399,stroke-width:2px,color:#d1fae5

    S1["1. Prepare Windows Host<br/>Enable AMD-V / VT-x + WHPX"]:::win --> S2["2. Run Reims-Go<br/>doctor · runtime fetch · download macOS"]:::reims
    S2 --> S3["3. Install macOS Guest<br/>Format APFS · Install · Guest Tools"]:::mac
    S3 --> S4["4. Configure MacPorts<br/>Xcode CLT · MacPorts 2.12.7 (/opt/local)"]:::dev
    S4 --> S5["5. Install & Verify Stack<br/>JDK 21 · Node 26 · Py 3.14 · Audit Scripts"]:::dev
```

---

## 2. System Configurations (Windows Host & macOS Guest)

| Layer | Component | Generalized Specification |
| :--- | :--- | :--- |
| **Windows Host** | OS & Architecture | Windows 11 Pro (64-bit `AMD64`) |
| **Windows Host** | CPU & Motherboard | AMD Ryzen 5 7600X (6C/12T, AMD-V enabled) · MSI B650 Gaming Plus WiFi |
| **Windows Host** | Memory & Storage | `32 GB` DDR5 · `1 TB` SSD |
| **Windows Host** | Discrete GPU & Cooling | AMD Radeon RX 6750 XT (`12 GB` VRAM, Vulkan) · Deepcool LE520 · Corsair CX750M |
| **macOS Guest** | OS & Build | macOS `26.7.3` (Build `25G342` · Darwin `25.6.0` · `x86_64`) |
| **macOS Guest** | SMBIOS & Allocation | `iMac20,1` · `8` cores · `16 GB` RAM · `128 GiB` APFS virtual volume |
| **macOS Guest** | Display & Graphics | `Reims Display` (`1600 x 900 @ 170.00Hz`) · `AMD Radeon RX 6750 XT 12 GB` · **`Metal 3`** |
| **macOS Guest** | Package Manager | **MacPorts `2.12.7`** (`/opt/local` + local ports clone at `$HOME/macports-ports`) |

### System Configuration Screenshots

<table>
<tr>
<td width="50%" valign="top">
<b>Windows 11 Host Config</b><br />
<sub>Hardware, CPU virtualization, WHPX &amp; Vulkan GPU readiness</sub>
<img src="assets/screenshots/00-windows-host-config.png" alt="Windows 11 Host System Configuration" width="100%" />
</td>
<td width="50%" valign="top">
<b>macOS Guest Config (<code>sw_vers</code> &amp; <code>system_profiler</code>)</b><br />
<sub>Verified <code>Metal 3</code>, <code>Reims Display</code>, <code>16 GB</code> RAM &amp; <code>128 GiB</code> APFS</sub>
<img src="assets/screenshots/00-mac-system-config.png" alt="macOS Guest System Configuration" width="100%" />
</td>
</tr>
</table>

---

## 3. Primary Setup Tutorial: macOS on Windows with Reims-Go

This is the primary first-time setup path used to get macOS running on the Windows host. Full detailed guide: [`docs/guides/reims-go-macos-on-windows.md`](./docs/guides/reims-go-macos-on-windows.md).

### Reims-Go Application Interface

<div align="center">
  <img src="assets/reims-go/reims-go-ui.webp" alt="Reims-Go main window showing the VM page in light mode and the Engine page in dark mode" width="96%" />
  <br />
  <sub><b>Official Reims-Go UI</b> — VM Management page (light mode) &amp; Engine/Runtime page (dark mode). Screenshot credit: <a href="https://github.com/Nwflower/Reims-Go">Nwflower/Reims-Go</a> (Apache-2.0).</sub>
</div>

### Prerequisites (Windows Host)

- **OS:** 64-bit Windows 10 or Windows 11
- **BIOS / UEFI:** Hardware virtualization enabled (**AMD-V / SVM** on Ryzen, or **Intel VT-x**)
- **GPU:** Vulkan-capable discrete GPU (NVIDIA RTX recommended upstream; AMD Radeon Vulkan GPUs supported in community setups)
- **RAM & Disk:** At least `16 GB` RAM (`32 GB` recommended if allocating `16 GB` to macOS) and at least `150 GB` free disk space outside the system drive (SSD recommended)

### Step-by-Step Installation (GUI Walkthrough)

1. **Download Reims-Go:** Grab the latest Windows x64 executable from **[Nwflower/Reims-Go Releases](https://github.com/Nwflower/Reims-Go/releases/latest)** and double-click it.
2. **Initial Check & Runtime Install:** Pick a data folder, run the compatibility check, and install the runtime on first launch. If Windows virtualization (`WHPX`) is disabled, turn it on in one click when prompted and restart Windows.
3. **Create a VM & Fetch Installer:** Click **`+`** in the sidebar and choose **Offline installer** as the source. Reims-Go downloads vanilla macOS installers directly from Apple's servers.
4. **Install macOS in Recovery:** Start the VM, click the **keyboard icon** in Recovery Terminal to automate installation setup, and click **Exit recovery mode** once macOS Setup Assistant appears.
5. **Install Guest Tools:** Once booted to the macOS desktop, click **Install…** on the **Guest Tools** row of your VM page in Reims-Go, then run the displayed command inside **macOS Terminal**. This enables clipboard sync, shared folders, drag-and-drop file transfer, display scaling (`Reims Display`), and SSH / VS Code Remote-SSH.

### Alternative: PowerShell CLI Quick Start

```powershell
reims-go doctor | Out-Host                    # Check PC (BIOS virtualization, WHPX, Vulkan GPU)
reims-go runtime fetch | Out-Host             # Install QEMU / reims-vgpu runtime
reims-go installer download tahoe | Out-Host  # Download official macOS installer from Apple
reims-go vm create macos-tahoe | Out-Host     # Create VM
reims-go vm start macos-tahoe | Out-Host      # Start VM
```

<div align="center">
  <img src="assets/screenshots/01-reims-go-setup.png" alt="Reims-Go CLI and Guest Tools Setup Screenshot" width="94%" />
</div>

### Verify Acceleration Inside macOS

```bash
sw_vers
system_profiler SPHardwareDataType SPDisplaysDataType | grep -viE "Serial|UUID|UDID"
```
Confirm **`Metal Support: Metal 3`** and **`Reims Display`** appear under Graphics/Displays.

---

## 4. Post-Install Setup: macOS Developer Stack

Once macOS is running, set up the development environment inside the guest. Full generalized guide: [`docs/guides/generalized-installation-guide.md`](./docs/guides/generalized-installation-guide.md).

### Step 1: Apple Command Line Tools & MacPorts
Official Homebrew installation rejects Intel `x86_64` on this macOS version (reporting Apple Silicon only), so **MacPorts** (`/opt/local`) is the active package manager:

```bash
# 1. Install Apple Command Line Tools (provides clang 21.0.0 and git 2.50.1)
xcode-select --install

# 2. Install MacPorts 2.12.7 (.pkg from macports.org/install.php) and add to ~/.zshrc:
export PATH="/opt/local/bin:/opt/local/sbin:$PATH"

# 3. Sync ports and install core CLI utilities
sudo port selfupdate
sudo port install tree wget jq ripgrep fzf htop
```

*Optional local ports tree:* Clone `macports-ports` to `$HOME/macports-ports`, configure `/opt/local/etc/macports/sources.conf` (back it up first), and index with `/opt/local/bin/portindex`.

### Step 2: Verified Toolchain & GUI Inventory

| Category | Tools & Verified Versions |
| :--- | :--- |
| **Java & Build** | OpenJDK `21.0.13.1`, Maven `3.10.2`, Gradle `9.9.3` |
| **JavaScript** | Node.js `26.14.0`, npm `11.21.3` (`npx` bundled) |
| **Python** | Python `3.14.10` (plus IDLE `3.14.10`, Python Launcher `3.14.10`, Wish `8.5.9`) |
| **Compilers & VCS** | Apple `clang` `21.0.0`, Git `2.50.1`, GitHub Desktop `4.0.0` |
| **CLI Utilities** | `tree` `2.3.2`, `wget` `1.25.0`, `jq` `1.8.2`, `ripgrep` `16.0.0`, `fzf` `0.75.0`, `htop` `3.5.3` |
| **GUI Applications** | VS Code `1.150.0`, IntelliJ IDEA `2026.3.1`, DBeaver Community `26.3.0`, Bruno `4.4.0`, Google Chrome `159.0.8154.59`, Apple Developer `11.1.2`, TestFlight `4.4.0` |
| **Removed** | Android Studio (SDK/AVD/caches) & MacPorts Android platform tools (completely uninstalled) |

### Step 3: Run Read-Only Audits & Verification

```bash
./scripts/audit/macos-system-audit.sh   # Read-only hardware, display, MacPorts, toolchain & app audit
./scripts/macos/verify-dev-env.sh       # 15-tool PATH & version check (exits 0 when all pass)
```

<table>
<tr>
<td width="50%" valign="top">
<b>System Audit (<code>macos-system-audit.sh</code>)</b>
<img src="assets/screenshots/02-macos-system-audit.png" alt="macOS System Audit Output" width="100%" />
</td>
<td width="50%" valign="top">
<b>Toolchain Verification (<code>verify-dev-env.sh</code>)</b>
<img src="assets/screenshots/03-toolchain-verification.png" alt="Toolchain Verification Output" width="100%" />
</td>
</tr>
</table>

<div align="center">
  <img src="assets/screenshots/04-macports-workflow.png" alt="MacPorts 2.12.7 Local Ports Tree Workflow" width="94%" />
  <br />
  <sub><b>MacPorts <code>2.12.7</code> Workflow:</b> Inspecting active ports, verifying <code>sources.conf</code>, and indexing <code>$HOME/macports-ports</code>.</sub>
</div>

---

## 5. Windows Host Setup & Audit

On the Windows 11 host, manage host-side developer packages independently with `winget` and run the read-only PowerShell audit script:

```powershell
# Optional Windows host developer packages
winget install --id Git.Git -e
winget install --id Microsoft.VisualStudioCode -e

# Read-only Windows hardware, storage & tool audit
.\scripts\audit\windows-system-audit.ps1
```

See [`docs/windows/diva-environment.md`](./docs/windows/diva-environment.md) for the Windows verification checklist.

---

## 6. Documentation & Scripts

| Area | Contents | Link |
| :--- | :--- | :--- |
| **Primary Setup Guide** | Full Reims-Go (`reims-vgpu`) macOS-on-Windows tutorial | [`docs/guides/reims-go-macos-on-windows.md`](./docs/guides/reims-go-macos-on-windows.md) |
| **Generalized Dev Guide** | Cross-platform MacPorts & `winget` setup handbook | [`docs/guides/generalized-installation-guide.md`](./docs/guides/generalized-installation-guide.md) |
| **macOS Docs** | System specs, MacPorts guide, dev stack, GUI apps & cleanup log | [`docs/macos/macports-setup.md`](./docs/macos/macports-setup.md) · [`docs/macos/maintenance.md`](./docs/macos/maintenance.md) |
| **Audit & Verify Scripts** | Read-only macOS (`sh`) & Windows (`ps1`) audit scripts | [`scripts/README.md`](./scripts/README.md) |
| **Troubleshooting** | Homebrew Intel rejection, non-interactive `PATH`, Gatekeeper notes | [`docs/troubleshooting/known-issues.md`](./docs/troubleshooting/known-issues.md) |
| **Historical v1.0 Archive** | Earlier OpenCore, VMware & QEMU notes + archived scripts | [`archive/previous-environment/`](./archive/previous-environment/README.md) · [`links/README.md`](./links/README.md) |

---

## Maintenance, Safety & License

- **Trash Cleanup Note:** Duplicate app copies and an obsolete `~17 GB` `Install macOS Tahoe.app` (rejected by Gatekeeper) were moved to **Trash**—not confirmed permanently deleted, so disk space is not counted as permanently reclaimed until Trash is emptied.
- **Read-Only Safety:** Audit scripts never run `sudo`, modify SIP/Gatekeeper, or alter system files.
- **License:** Repository documentation and scripts are licensed under [MIT](./LICENSE). Upstream virtualization tools ([Reims-Go](https://github.com/Nwflower/Reims-Go) / [reims-vgpu](https://github.com/steelbrain/reims-vgpu)) remain under their respective upstream licenses.

<div align="center">
  <b>Made by Sutirtha with ❤️‍🔥</b>
</div>
