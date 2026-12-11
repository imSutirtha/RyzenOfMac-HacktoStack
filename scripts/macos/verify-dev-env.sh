#!/usr/bin/env bash
# Read-only verification script for the active Intel iMac macOS dev toolchain.
# Safe and idempotent: performs checks only, makes no modifications.

set -u

if [ -d "/opt/local/bin" ]; then
  PATH="/opt/local/bin:/opt/local/sbin:$PATH"
fi

if [ "$(uname -s)" != "Darwin" ]; then
  echo "Error: macOS (Darwin) required." >&2
  exit 1
fi

ARCH="$(uname -m)"
echo "Architecture: $ARCH"
if [ "$ARCH" != "x86_64" ]; then
  echo "Note: Expected Intel x86_64 on iMac20,1; detected $ARCH."
fi

MISSING=0

check_tool() {
  local name="$1"
  shift
  if command -v "$1" >/dev/null 2>&1; then
    local ver
    ver=$("$@" 2>&1 | head -n 1 || true)
    printf "[OK]   %-14s %s\n" "$name" "$ver"
  else
    printf "[MISS] %-14s not found in PATH\n" "$name"
    MISSING=$((MISSING + 1))
  fi
}

check_tool "port" port version
check_tool "git" git --version
check_tool "clang" clang --version
check_tool "java" java -version
check_tool "mvn" mvn -version
check_tool "gradle" gradle -version
check_tool "node" node -v
check_tool "npm" npm -v
check_tool "python3" python3 --version
check_tool "tree" tree --version
check_tool "wget" wget --version
check_tool "jq" jq --version
check_tool "rg" rg --version
check_tool "fzf" fzf --version
check_tool "htop" htop --version

if [ "$MISSING" -gt 0 ]; then
  echo ""
  echo "Verification finished with $MISSING missing tool(s)."
  exit 2
fi

echo ""
echo "All expected toolchain commands are available."
exit 0
