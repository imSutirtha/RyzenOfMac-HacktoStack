# Archived Previous Environment (v1.0)

> **Status:** Historical / Deprecated — Do **not** execute these scripts on the current Intel `iMac20,1` or Windows 11 desktop (`Diva`).

This directory preserves the original v1.0 files from `RyzenOfMac-HacktoStack` when the repository documented an AMD Ryzen 5 7600X (`DIVA`) macOS Sequoia Hackintosh / Windows-hosted VM experiment.

## Why These Files Were Archived

1. **Broken Syntax:** The original `.sh` files in `scripts/` were wrapped inside Markdown triple-backtick fences (` ```bash `), causing `bash` syntax errors on line 1.
2. **Unsupported Package Manager:** `post_install_tools.sh` attempts to install Homebrew, which is unsupported on the current Intel `x86_64` `iMac20,1` (where **MacPorts 2.12.7** under `/opt/local` is used instead).
3. **Apple Silicon Path Assumptions:** `post_install_tools.sh` and `java_version_switch.sh` hardcode `/opt/homebrew/opt/openjdk@11` (Apple Silicon Homebrew prefix) instead of MacPorts (`/opt/local`) or `/usr/libexec/java_home`.
4. **Uninstalled / Deprecated Tooling:** References Android Studio, OpenJDK 11, Flutter, `expo-cli` (deprecated), and `msjsdiag.debugger-for-chrome` (deprecated), none of which are part of the current verified environment.
5. **Unsafe Script Patterns:** `post_install_tools.sh` uses `sudo ln -sfn` without prerequisite checks, `set -euo pipefail`, or idempotency.

## Preserved Files

- [`README.v1.md`](./README.v1.md) — Original repository `README.md` (v1.0).
- [`post_install_tools.sh`](./post_install_tools.sh) — Original macOS Sequoia Hackintosh setup script (verbatim).
- [`flutter_firebase_setup.sh`](./flutter_firebase_setup.sh) — Original Flutter + Firebase project helper (verbatim).
- [`java_version_switch.sh`](./java_version_switch.sh) — Original Java 11 `JAVA_HOME` helper (verbatim).
