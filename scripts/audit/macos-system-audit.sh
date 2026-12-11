#!/usr/bin/env bash
# Read-only macOS system and development environment audit script.
# Does not install, uninstall, delete, or modify any files or system settings.

set -u

# Ensure MacPorts paths are searchable even in non-interactive shells.
if [ -d "/opt/local/bin" ]; then
  PATH="/opt/local/bin:/opt/local/sbin:$PATH"
fi

if [ "$(uname -s)" != "Darwin" ]; then
  echo "Error: This script is intended for macOS (Darwin) only." >&2
  exit 1
fi

section() {
  printf "\n=== %s ===\n" "$1"
}

report_cmd() {
  local label="$1"
  shift
  if command -v "$1" >/dev/null 2>&1; then
    local out
    out=$("$@" 2>&1 | head -n 1 || true)
    printf "%-24s %s\n" "${label}:" "${out:-available}"
  else
    printf "%-24s %s\n" "${label}:" "not found"
  fi
}

report_app() {
  local name="$1"
  local app_path="$2"
  if [ -d "$app_path" ]; then
    local ver
    ver=$(/usr/libexec/PlistBuddy -c "Print :CFBundleShortVersionString" "$app_path/Contents/Info.plist" 2>/dev/null || echo "unknown")
    printf "%-24s %s (%s)\n" "${name}:" "$ver" "$app_path"
  else
    printf "%-24s %s\n" "${name}:" "not installed"
  fi
}

section "System & Hardware"
printf "%-24s %s %s\n" "macOS Version:" "$(sw_vers -productVersion 2>/dev/null || echo unknown)" "(Build $(sw_vers -buildVersion 2>/dev/null || echo unknown))"
printf "%-24s %s\n" "Kernel:" "$(uname -r)"
printf "%-24s %s\n" "Hardware Model:" "$(sysctl -n hw.model 2>/dev/null || echo unknown)"
printf "%-24s %s\n" "CPU Architecture:" "$(uname -m)"
printf "%-24s %s\n" "CPU:" "$(sysctl -n machdep.cpu.brand_string 2>/dev/null || echo unknown)"
mem_bytes=$(sysctl -n hw.memsize 2>/dev/null || echo 0)
if [ "$mem_bytes" -gt 0 ] 2>/dev/null; then
  printf "%-24s %d GB\n" "Memory:" "$((mem_bytes / 1024 / 1024 / 1024))"
else
  printf "%-24s %s\n" "Memory:" "unknown"
fi
printf "%-24s %s\n" "Shell:" "${SHELL:-unknown}"

section "Disk Capacity (/)"
df -h / | awk 'NR==1 || NR==2 {print}'

section "Graphics & Display (Non-Personal)"
system_profiler SPDisplaysDataType 2>/dev/null | grep -E "Chipset Model|VRAM|Metal Support|Reims Display|Resolution|UI Looks like" || echo "Unable to query display profile"

section "Command Line Tools & Git"
if xcode_path=$(xcode-select -p 2>/dev/null); then
  printf "%-24s %s\n" "Command Line Tools:" "$xcode_path"
else
  printf "%-24s %s\n" "Command Line Tools:" "not installed"
fi
report_cmd "Apple clang" clang --version
report_cmd "Git" git --version

section "MacPorts"
if command -v port >/dev/null 2>&1; then
  printf "%-24s %s\n" "MacPorts:" "$(port version 2>/dev/null || echo unknown)"
  printf "%-24s %s\n" "MacPorts Prefix:" "$(dirname "$(dirname "$(command -v port)")")"
  echo "Installed MacPorts packages (requested/active):"
  port installed requested 2>/dev/null | head -n 60 || echo "  (unable to query port installed)"
else
  printf "%-24s %s\n" "MacPorts:" "not found"
fi

section "Development Toolchains"
report_cmd "Java" java -version
report_cmd "javac" javac -version
report_cmd "Maven" mvn -version
report_cmd "Gradle" gradle -version
report_cmd "Node.js" node -v
report_cmd "npm" npm -v
report_cmd "npx" npx -v
report_cmd "Python 3" python3 --version
if command -v python3 >/dev/null 2>&1; then
  pip_out=$(python3 -m pip --version 2>&1 | head -n 1 || true)
  printf "%-24s %s\n" "pip (python3 -m pip):" "${pip_out:-not available}"
fi

section "CLI Utilities"
for tool in tree wget jq rg fzf htop; do
  report_cmd "$tool" "$tool" --version
done

section "Selected GUI Applications"
report_app "Visual Studio Code" "/Applications/Visual Studio Code.app"
report_app "IntelliJ IDEA" "/Applications/IntelliJ IDEA.app"
report_app "DBeaver Community" "/Applications/DBeaver.app"
report_app "Bruno" "/Applications/Bruno.app"
report_app "GitHub Desktop" "/Applications/GitHub Desktop.app"
report_app "Google Chrome" "/Applications/Google Chrome.app"
report_app "Apple Developer" "/Applications/Apple Developer.app"
report_app "TestFlight" "/Applications/TestFlight.app"
