# Scripts Directory

All active scripts in this directory follow strict safety and idempotency guidelines:
- Read-only audit scripts never install, uninstall, delete, or modify system settings.
- Scripts do not require `sudo` unless explicitly documented.
- Historical v1.0 scripts have been moved to [`archive/previous-environment/`](../archive/previous-environment/README.md).

## Available Scripts

| Script | Platform | Purpose | Safe / Read-Only |
|---|---|---|---|
| [`audit/macos-system-audit.sh`](./audit/macos-system-audit.sh) | macOS (`x86_64` / `arm64`) | Reports OS, hardware, disk, shell, CLT, MacPorts, toolchains, and GUI apps | Yes |
| [`audit/windows-system-audit.ps1`](./audit/windows-system-audit.ps1) | Windows 11 (`Diva`) | Reports Windows OS, CPU, GPU, RAM, storage, and installed dev tools | Yes |
| [`macos/verify-dev-env.sh`](./macos/verify-dev-env.sh) | macOS (`iMac20,1`) | Verifies expected active toolchain commands and MacPorts paths | Yes |
