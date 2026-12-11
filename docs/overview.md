# Environment Overview

`RyzenOfMac-HacktoStack` documents a two-machine personal development environment alongside the preserved history of earlier virtualization and Hackintosh experiments.

## Current Active Machines

| Role | Machine | Architecture | Operating System | Primary Package Manager |
|---|---|---|---|---|
| **Primary macOS Development** | `iMac20,1` (iMac) | Intel `x86_64` (8-core Core i5) | macOS 26.7.3 (Build `25G342`) | MacPorts 2.12.7 (`/opt/local`) |
| **Secondary Windows Desktop** | `Diva` | AMD `x86_64` (Ryzen 5 7600X) | Windows 11 Pro | Unverified (`winget` / manual) |

## Lifecycle Classification

Throughout this repository, every configuration and tool is classified into one of four states:

1. **Current:** Verified on the active `iMac20,1` or `Diva` hardware.
2. **Historical:** From the earlier Windows-hosted macOS VM and AMD Ryzen Hackintosh phase (preserved under [`archive/`](../archive/previous-environment/README.md) and [`docs/hackintosh/`](./hackintosh/historical-overview.md)).
3. **Optional / Future:** Tools or workflows that may be added per project (not assumed installed).
4. **Deprecated / Uninstalled:** Tools explicitly removed from the current machine (such as Android Studio, Android SDK, and MacPorts Android platform tools) or broken v1.0 scripts.
