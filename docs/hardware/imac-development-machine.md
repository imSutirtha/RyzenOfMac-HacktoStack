# Primary macOS Development Machine — iMac (`iMac20,1`)

> **Status:** Current (Active primary development machine)

## Hardware & OS Specifications

| Property | Verified Value |
|---|---|
| **Machine** | iMac |
| **Model Identifier** | `iMac20,1` |
| **Processor** | Intel Core i5, 8-core |
| **Architecture** | `x86_64` |
| **Memory (RAM)** | 16 GB |
| **Operating System** | macOS 26.7.3 |
| **macOS Build** | `25G342` |
| **Darwin Kernel** | `25.6.0` |
| **Default Shell** | `zsh` |
| **Command Line Tools** | Installed (Apple `clang` 21.0.0, Git 2.50.1) |
| **Active Package Manager** | MacPorts 2.12.7 (`/opt/local`) |

## Key Architectural Notes

- This is a genuine Apple Intel `x86_64` machine, **not** an AMD Hackintosh.
- Official Homebrew installation was attempted and rejected because the installer reported support only for Apple Silicon on this platform. **MacPorts 2.12.7** is the active package manager.
- Storage capacity and free space can be checked locally with `df -h /` or [`scripts/audit/macos-system-audit.sh`](../../scripts/audit/macos-system-audit.sh).
