# Project History

## Phase 1 (v1.0): Windows-Hosted macOS & AMD Ryzen Hackintosh

Originally, `RyzenOfMac-HacktoStack` documented running macOS Sequoia on an AMD Ryzen 5 7600X desktop (`DIVA`), including:

- Windows-hosted virtualization experiments (VMware Workstation Pro, QEMU, OC4VM).
- OpenCore and OpenCore Legacy Patcher (OCLP) Hackintosh references.
- A Homebrew-based developer stack setup script (`post_install_tools.sh`) targeting React Native, Expo, Flutter, Firebase, Java 11/22/23, Android Studio, and VS Code.

All v1.0 artifacts are preserved verbatim in [`archive/previous-environment/`](../archive/previous-environment/README.md) and summarized in [`docs/hackintosh/historical-overview.md`](./hackintosh/historical-overview.md).

## Phase 2 (v2.0): Native Intel iMac + Separate Windows Desktop

The active setup has transitioned to two separate physical machines:

1. **Primary macOS Machine (`iMac20,1`):** Native Intel `x86_64` iMac running macOS 26.7.3 with Apple Command Line Tools and **MacPorts 2.12.7** (Homebrew was rejected by its installer on this Intel `x86_64` machine).
2. **Secondary Windows Desktop (`Diva`):** Dedicated Windows 11 Pro workstation on the AMD Ryzen 5 7600X hardware (1 TB SSD). Previous Hackintosh configurations on Diva are **not** assumed to be active or functional.

Recent maintenance on the iMac also removed duplicate app copies and an obsolete `Install macOS Tahoe.app` (~17 GB) to Trash, and completely uninstalled Android Studio and MacPorts Android platform tools.
