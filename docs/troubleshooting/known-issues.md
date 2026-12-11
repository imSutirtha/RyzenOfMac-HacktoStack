# Troubleshooting & Known Issues

> **Status:** Current (`iMac20,1`) & Repository-Specific Notes

## 1. Homebrew Unsupported on Intel `x86_64` (`iMac20,1`)
- **Symptom:** Official Homebrew installer rejects installation, reporting support only on Apple Silicon.
- **Resolution:** Use **MacPorts 2.12.7** (`/opt/local`). See [`docs/macos/macports-setup.md`](../macos/macports-setup.md).

## 2. `port` Command Not Found in Non-Interactive Shells
- **Symptom:** Running `port` in subshells or scripts with minimal `PATH` returns `port: command not found`.
- **Resolution:** Ensure `/opt/local/bin` and `/opt/local/sbin` are in `PATH`, or invoke `/opt/local/bin/port` directly. Audit scripts in `scripts/audit/` check `/opt/local/bin` explicitly.

## 3. Obsolete Installer Signature / Gatekeeper Error
- **Context:** `/System/Volumes/Data/Previous Content/Applications/Install macOS Tahoe.app` (~17 GB) failed `codesign` with an obsolete resource-envelope error and was rejected by Gatekeeper.
- **Resolution:** Moved to Trash (not executed). Empty Trash manually when ready to permanently reclaim disk space.

## 4. `java -version` Output Capturing in Scripts
- **Symptom:** `$(java -version)` in shell scripts evaluates to empty string.
- **Cause:** `java -version` prints to `stderr`, not `stdout`.
- **Resolution:** Redirect `stderr` to `stdout` (`java -version 2>&1`).
