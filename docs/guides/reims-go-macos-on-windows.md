# Primary Setup Guide: Running macOS on a Windows Host with Reims-Go

This guide walks through setting up a GPU-accelerated macOS environment on an `x86_64` Windows 10/11 PC from scratch using **[Reims-Go](https://github.com/Nwflower/Reims-Go)** (powered by **[reims-vgpu](https://github.com/steelbrain/reims-vgpu)**), followed by macOS post-install and developer stack setup.

<p align="center">
  <img src="../../assets/reims-go/reims-go-ui.webp" alt="Reims-Go main window showing the VM page in light mode and Engine page in dark mode (Credit: Nwflower/Reims-Go)" width="100%" />
</p>

> **Tool Credit:** Virtualization, installer fetching, and Metal-to-Vulkan GPU acceleration rely on **[Nwflower/Reims-Go](https://github.com/Nwflower/Reims-Go)** (Apache-2.0 License) and **[steelbrain/reims-vgpu](https://github.com/steelbrain/reims-vgpu)**. Official docs are also hosted at [reims.dev](https://reims.dev/en/docs/quick-start).

---

## How Reims-Go Works

Traditional macOS VMs on Windows (VMware/QEMU without vGPU acceleration) fall back to slow software rendering, while bare-metal Hackintosh setups require strict kext/SMBIOS/GPU hardware matching.

**Reims-Go** is an open-source, single-window Windows desktop application for **`reims-vgpu`** (built on QEMU + Windows Hypervisor Platform `WHPX`). It intercepts macOS Metal graphics calls in the guest and translates them to **Vulkan** on your Windows discrete GPU (`Metal 3` via `Reims Display`), delivering hardware-accelerated desktop rendering without needing bare-metal OpenCore booting on your Windows drive.

---

## Prerequisites (Windows Host)

| Requirement | Official Minimum (`Nwflower/Reims-Go`) | Reference Host Profile |
|---|---|---|
| **Operating System** | 64-bit Windows 10 or Windows 11 | Windows 11 Pro (`AMD64`) |
| **CPU Virtualization** | Enabled in BIOS/UEFI (AMD-V / Intel VT-x) | AMD Ryzen 5 7600X (SVM / AMD-V enabled) |
| **Hypervisor** | Windows Hypervisor Platform (`WHPX`) | Enabled (one-click prompt or Windows Features) |
| **GPU & Driver** | Vulkan-capable discrete GPU (NVIDIA RTX recommended; AMD Vulkan GPUs supported in community testing) | Radeon RX 6750 XT (`12 GB` VRAM) |
| **System Memory** | At least `16 GB` RAM | `32 GB` DDR5 (`16 GB` allocated to macOS) |
| **Free Disk Space** | At least `150 GB` free outside the system drive (SSD recommended) | `1 TB` SSD (`128 GiB` virtual volume) |

---

## Method 1: GUI Quick Start (`Reims-Go` Desktop App)

1. **Download & Launch:** Grab the latest Windows x64 executable from **[Nwflower/Reims-Go Releases](https://github.com/Nwflower/Reims-Go/releases/latest)** and double-click it.
2. **First-Launch Setup & Virtualization Check:** Pick a data folder, run the PC compatibility check, and install the runtime when prompted. If Windows virtualization (`WHPX`) is off, enable it in one click and restart Windows.
3. **Create VM & Select Installer:** Click **`+`** in the sidebar and choose **Offline installer** as the source (installers download directly from Apple's servers).
4. **Install macOS in Recovery:** Start the VM, click the **keyboard icon** in Recovery Terminal to begin installation automatically, and click **Exit recovery mode** once the macOS Setup Assistant appears.
5. **Install Guest Tools:** After reaching the macOS desktop, click **Install…** on the **Guest Tools** row of the VM page in Reims-Go, then run the displayed command inside **macOS Terminal**.
   - Enables **clipboard sharing**, **shared folders**, **drag-and-drop file transfer**, **Windows IMEs**, **display scaling (`Reims Display`)**, and **SSH / VS Code Remote-SSH**.

---

## Method 2: CLI Quick Start (`reims-go` in PowerShell)

For scriptable or terminal-driven provisioning on Windows:

```powershell
reims-go doctor | Out-Host                    # Check your PC (BIOS virt, WHPX, Vulkan GPU)
reims-go runtime fetch | Out-Host             # Install the QEMU / reims-vgpu runtime
reims-go installer download tahoe | Out-Host  # Download an official macOS installer
reims-go vm create macos-tahoe | Out-Host     # Create a VM
reims-go vm start macos-tahoe | Out-Host      # Start the VM
```

*(Piping to `Out-Host` in PowerShell—or `| more` in `cmd`—keeps the terminal waiting until each subcommand finishes. Run `reims-go help` for all commands.)*

---

## Verify Hardware & Graphics Inside macOS

Once booted into macOS, run these read-only commands in Terminal to confirm OS build, memory, and `Metal 3` acceleration:

```bash
sw_vers
system_profiler SPHardwareDataType SPDisplaysDataType | grep -viE "Serial|UUID|UDID"
```

Expected indicators of a healthy accelerated setup:
- `Metal Support: Metal 3` under **Graphics/Displays**
- `Reims Display` active with high-refresh scaling (e.g., `1600 x 900 @ 170.00Hz`)

---

## Next Step: macOS Developer Stack Setup

After macOS is running, proceed to [`generalized-installation-guide.md`](./generalized-installation-guide.md) to install Apple Command Line Tools, **MacPorts** (`/opt/local`, required on Intel `x86_64` macOS where the official Homebrew installer rejects non-Apple-Silicon hosts), Java/Node/Python runtimes, and run the read-only audit scripts.

---

## Credits & Upstream Projects

- **Reims-Go:** [github.com/Nwflower/Reims-Go](https://github.com/Nwflower/Reims-Go) (Apache-2.0) — Windows desktop app, VM manager, installer downloader, and Guest Tools integration.
- **reims-vgpu:** [github.com/steelbrain/reims-vgpu](https://github.com/steelbrain/reims-vgpu) — Core Metal-to-Vulkan virtual GPU translation stack.
