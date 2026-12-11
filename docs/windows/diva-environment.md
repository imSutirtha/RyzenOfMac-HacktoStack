# Windows Environment — Diva

> **Status:** Current Hardware / Software Inventory Partially Unverified

`Diva` is a separate physical desktop running **Windows 11 Pro** on AMD Ryzen 5 7600X hardware (1 TB SSD). See [`docs/hardware/diva-windows-desktop.md`](../hardware/diva-windows-desktop.md) for the full hardware table.

## What Is Confirmed

- Operating System: **Windows 11 Pro**
- Role: Separate physical Windows desktop (not the `iMac20,1` macOS machine)
- Historical macOS / Hackintosh / VM setups from v1.0 are **not** assumed to be active or functional on `Diva`.

## Unverified Information (Verification Checklist)

Because this repository audit was performed from the macOS `iMac20,1` machine, the following `Diva` details are **unknown** until verified locally on Windows:

- Exact Windows 11 Pro version/build (`winver` or `[System.Environment]::OSVersion`)
- Installed Windows package managers (`winget`, `choco`, `scoop`)
- Installed IDEs, compilers, Git, Node.js, Python, or JDK versions on Windows
- Whether WSL2, Hyper-V, VMware, or QEMU remain installed

To gather this safely on `Diva`, run the read-only PowerShell audit script:

```powershell
.\scripts\audit\windows-system-audit.ps1
```
