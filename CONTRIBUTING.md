# Contributing to RyzenOfMac-HacktoStack

This repository is a living technical record of a multi-machine development environment. Accuracy and safety take priority over completeness.

## Documentation Standards

1. **Label Status Clearly:** Distinguish between:
   - **Current** (verified on hardware/OS)
   - **Historical** (previous Hackintosh / Windows VM phases)
   - **Planned / Optional** (future or project-specific tools)
   - **Unverified / Unknown** (pending local verification)
2. **Never Invent Versions:** Only record software versions or hardware specs observed directly from system output. If unknown, mark as `Unknown` and provide a read-only verification command.
3. **Protect Privacy:** Do not commit credentials, tokens, serial numbers, or personal home directory paths. Use `$HOME` or generic placeholders in public examples.
4. **Preserve History:** Move superseded files to `archive/` rather than silently rewriting project history.

## Script Standards

- **Syntax & Permissions:** All `.sh` scripts must pass `bash -n <script>` and have executable permissions (`chmod +x`).
- **Safety:** Audit scripts must be strictly read-only, require no `sudo`, and never modify SIP, Gatekeeper, permissions, or system configuration.
- **Architecture Awareness:** Explicitly distinguish Intel `x86_64` (`/opt/local` MacPorts) from Apple Silicon `arm64` (`/opt/homebrew`).
- **Windows Scripts:** Use PowerShell (`.ps1`) for Windows-specific tooling on `Diva`.

## Pre-Commit Verification

Run static checks before committing changes:

```bash
bash -n scripts/audit/macos-system-audit.sh
bash -n scripts/macos/verify-dev-env.sh
```
