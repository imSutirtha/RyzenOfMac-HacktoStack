# macOS System Information

> **Status:** Current (`iMac20,1`)

## Verified System Profile

| Field | Value | Verification Command |
|---|---|---|
| **Product / Version** | macOS 26.7.3 | `sw_vers -productVersion` |
| **Build** | `25G342` | `sw_vers -buildVersion` |
| **Kernel** | Darwin `25.6.0` (`x86_64`) | `uname -r -m` |
| **Hardware Model** | `iMac20,1` | `sysctl -n hw.model` |
| **CPU** | Intel Core i5 (SMBIOS) / AMD Ryzen 5 7600X | `sysctl -n machdep.cpu.brand_string` |
| **Memory** | 16 GB | `sysctl -n hw.memsize` |
| **Graphics / Display** | AMD Radeon RX 6750 XT (`12 GB`, `Metal 3`) · `Reims Display` (`1600x900 @ 170Hz`) | `system_profiler SPDisplaysDataType` |
| **Root Volume** | `128 GiB` APFS (`/dev/disk2s4s1`) | `df -h /` |
| **Shell** | `zsh` | `echo "$SHELL"` |
| **Xcode CLT** | Installed | `xcode-select -p` |
| **Apple clang** | `21.0.0` | `clang --version` |
| **Git** | `2.50.1` (Apple CLT) | `git --version` |

Run [`scripts/audit/macos-system-audit.sh`](../../scripts/audit/macos-system-audit.sh) for a single-command read-only snapshot of these values plus disk space and installed tools.
