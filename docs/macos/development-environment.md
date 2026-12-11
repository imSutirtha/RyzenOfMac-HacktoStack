# macOS Development Environment

> **Status:** Current (`iMac20,1`, macOS 26.7.3, Intel `x86_64`)

All tools below are confirmed installed and working (Java, Maven, Gradle, Node.js, npm, Python, and Git were explicitly tested). Not every future project requires every installed tool.

---

## 1. Java Development

| Tool | Verified Version | Verification Command |
|---|---|---|
| **OpenJDK** | `21.0.13.1` | `java -version` / `javac -version` |
| **Maven** | `3.10.2` | `mvn -version` |
| **Gradle** | `9.9.3` | `gradle -version` |

### Environment Variables & Verification
Check active JDK path on macOS:
```bash
/usr/libexec/java_home -V
echo "$JAVA_HOME"
java -version
mvn -version
gradle -version
```
*(Note: OpenJDK 11, 22, and 23 from v1.0 are no longer part of the active environment.)*

---

## 2. JavaScript Development

| Tool | Verified Version | Verification Command |
|---|---|---|
| **Node.js** | `26.14.0` | `node -v` |
| **npm** | `11.21.3` | `npm -v` |
| **npx** | Bundled with npm | `npx -v` |

### Global Package Management
```bash
npm list -g --depth=0
```

---

## 3. Python Development

| Tool | Verified Version | Verification Command |
|---|---|---|
| **Python** | `3.14.10` | `python3 --version` |
| **pip** | Unknown (verify locally) | `python3 -m pip --version` |
| **Python IDLE** | `3.14.10` | GUI app |
| **Python Launcher** | `3.14.10` | GUI app |
| **Wish** | `8.5.9` | GUI/Tkinter utility |

### Virtual Environments
Always isolate project dependencies using `venv`:
```bash
python3 -m venv .venv
source .venv/bin/activate
python -m pip --version
```

---

## 4. Source Control

| Tool | Verified Version / Status | Verification Command |
|---|---|---|
| **Git** | `2.50.1` (Apple CLT) | `git --version` |
| **GitHub Desktop** | `4.0.0` | `/Applications/GitHub Desktop.app` |

---

## 5. Editors & IDEs

| Tool | Verified Version | Location |
|---|---|---|
| **Visual Studio Code** | `1.150.0` | `/Applications/Visual Studio Code.app` |
| **IntelliJ IDEA** | `2026.3.1` | `/Applications/IntelliJ IDEA.app` |

---

## 6. Database Tools

| Tool | Verified Version | Location |
|---|---|---|
| **DBeaver Community** | `26.3.0` | `/Applications/DBeaver.app` (verify exact bundle name locally) |

---

## 7. API Testing

| Tool | Verified Version | Location |
|---|---|---|
| **Bruno** | `4.4.0` | `/Applications/Bruno.app` |

---

## 8. Command-Line Utilities

| Tool | Verified Version | Verification Command |
|---|---|---|
| **Apple clang** | `21.0.0` | `clang --version` |
| **tree** | `2.3.2` | `tree --version` |
| **wget** | `1.25.0` | `wget --version` |
| **jq** | `1.8.2` | `jq --version` |
| **ripgrep** | `16.0.0` | `rg --version` |
| **fzf** | `0.75.0` | `fzf --version` |
| **htop** | `3.5.3` | `htop --version` |

---

## Explicitly Uninstalled Tooling

- **Android Studio** (including SDK, AVD, settings, caches, and logs) — **Uninstalled**
- **Android Platform Tools** (`adb`, `fastboot`) via MacPorts — **Uninstalled**
