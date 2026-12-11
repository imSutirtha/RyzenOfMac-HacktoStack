# Changelog

All notable changes to `RyzenOfMac-HacktoStack` are documented in this file.

## [2.0.0] - 2026-12-11

### Changed
- **Repository Scope:** Evolved from a v1.0 AMD Ryzen Hackintosh / Windows-hosted macOS VM guide into a documented multi-machine development environment covering the primary Intel `iMac20,1` (macOS 26.7.3) and secondary `Diva` Windows 11 Pro desktop.
- **Package Manager Documentation:** Replaced unsupported Homebrew instructions with **MacPorts 2.12.7** (`/opt/local`) documentation, including local ports repository (`$HOME/macports-ports`) and `/opt/local/etc/macports/sources.conf` notes.
- **Toolchain & Applications:** Updated verified CLI tools (OpenJDK 21.0.13.1, Maven 3.10.2, Gradle 9.9.3, Node.js 26.14.0, npm 11.21.3, Python 3.14.10, Apple clang 21.0.0, Git 2.50.1, and CLI utilities) and GUI application inventory. Removed uninstalled Android Studio, Android SDK, and MacPorts Android platform tools from active docs.
- **Links Formatting:** Fixed Markdown code-fence wrapping in `links/*.md` and added historical status notices.

### Added
- Structured documentation under `docs/` (`overview.md`, `project-history.md`, `hardware/`, `macos/`, `windows/`, `hackintosh/`, `troubleshooting/`).
- Read-only system audit scripts: `scripts/audit/macos-system-audit.sh` and `scripts/audit/windows-system-audit.ps1`.
- Safe macOS toolchain verification script: `scripts/macos/verify-dev-env.sh`.
- `CHANGELOG.md`, `CONTRIBUTING.md`, `LICENSE`, `scripts/README.md`, and `links/README.md`.
- `archive/previous-environment/` to preserve v1.0 `README.v1.md` and historical shell scripts.

### Archived
- Moved `scripts/post_install_tools.sh`, `scripts/flutter_firebase_setup.sh`, and `scripts/java_version_switch.sh` to `archive/previous-environment/` due to broken Markdown-fence wrapping, Apple Silicon `/opt/homebrew` paths, and deprecated/uninstalled tooling.

## [1.0.0] - Historical

### Added
- Initial `README.md`, `links/`, and `scripts/` documenting an AMD Ryzen 5 7600X (`DIVA`) macOS Sequoia Hackintosh / Windows-hosted VM setup and Homebrew developer stack. Preserved in `archive/previous-environment/`.
