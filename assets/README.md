# Visual Assets & Screenshots

All banners, charts, and configuration screenshots in this directory are generalized and contain no personal usernames, hostnames, serial numbers, or local user paths.

## Banners & Charts

- [`banners/hero-banner.png`](./banners/hero-banner.png) — Project header banner.
- [`charts/stack-architecture.png`](./charts/stack-architecture.png) — 4-layer stack diagram (Windows 11 Host -> Reims-Go / `reims-vgpu` -> macOS Guest -> MacPorts Dev Stack).
- [`charts/resource-allocation-chart.png`](./charts/resource-allocation-chart.png) — Host vs. guest RAM/storage/VRAM split and verified software counts.

## Upstream Reims-Go Screenshot

- [`reims-go/reims-go-ui.webp`](./reims-go/reims-go-ui.webp) — Official Reims-Go main window (VM page in light mode, Engine page in dark mode), sourced from [`Nwflower/Reims-Go`](https://github.com/Nwflower/Reims-Go) (Apache-2.0 License).

## System Config & Feature Screenshots

- [`screenshots/00-windows-host-config.png`](./screenshots/00-windows-host-config.png) — Generalized Windows 11 Pro host hardware & virtualization prerequisites (`AMD Ryzen 5 7600X`, `RX 6750 XT 12 GB`, `32 GB DDR5`, `WHPX`).
- [`screenshots/00-mac-system-config.png`](./screenshots/00-mac-system-config.png) — Anonymized macOS guest configuration (`sw_vers`, `system_profiler`, `Reims Display` @ 170 Hz, `Metal 3`, `128 GiB` APFS).
- [`screenshots/01-reims-go-setup.png`](./screenshots/01-reims-go-setup.png) — Reims-Go CLI setup (`doctor`, `runtime fetch`, `installer download`, `vm create`, `vm start`) & Guest Tools workflow.
- [`screenshots/02-macos-system-audit.png`](./screenshots/02-macos-system-audit.png) — Read-only `macos-system-audit.sh` output.
- [`screenshots/03-toolchain-verification.png`](./screenshots/03-toolchain-verification.png) — 15-tool `verify-dev-env.sh` verification pass (`exit 0`).
- [`screenshots/04-macports-workflow.png`](./screenshots/04-macports-workflow.png) — MacPorts `2.12.7` package queries and local `$HOME/macports-ports` indexing.
