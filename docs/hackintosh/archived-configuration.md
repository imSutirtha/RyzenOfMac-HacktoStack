# Archived Configuration Notes (v1.0)

> **Status:** Historical / Deprecated

This page indexes the preserved v1.0 configuration artifacts and notes known discrepancies found during the v2.0 repository audit.

## Preserved Artifacts

| Artifact | Location | Audit Notes |
|---|---|---|
| **Original README** | [`archive/previous-environment/README.v1.md`](../../archive/previous-environment/README.v1.md) | Lists 2 TB 5400 RPM HDD, Homebrew, Java 22/23, Android Studio, Flutter, React Native. |
| **Post-Install Script** | [`archive/previous-environment/post_install_tools.sh`](../../archive/previous-environment/post_install_tools.sh) | Wrapped in ` ```bash ` fences; installs Homebrew & `/opt/homebrew` paths. |
| **Flutter/Firebase Script** | [`archive/previous-environment/flutter_firebase_setup.sh`](../../archive/previous-environment/flutter_firebase_setup.sh) | Wrapped in ` ```bash ` fences; requires Flutter + FlutterFire CLI. |
| **Java Switch Script** | [`archive/previous-environment/java_version_switch.sh`](../../archive/previous-environment/java_version_switch.sh) | Wrapped in ` ```bash ` fences; hardcodes `/opt/homebrew/opt/openjdk@11`. |
| **VM & OpenCore Links** | [`links/`](../../links/README.md) | Cleaned up Markdown formatting; external URLs are unverified. |
