#!/bin/bash
set -e
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
PLUGIN_ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"

OS=$(uname -s | tr '[:upper:]' '[:lower:]')
ARCH=$(uname -m)
case "$ARCH" in
  x86_64)  ARCH="amd64" ;;
  aarch64) ARCH="arm64" ;;
  arm64)   ARCH="arm64" ;;
esac

BIN="$PLUGIN_ROOT/bin/spoki-mcp-${OS}-${ARCH}"

if [ ! -x "$BIN" ]; then
  echo "Error: No binary found for ${OS}/${ARCH} at ${BIN}" >&2
  echo "Supported platforms: darwin/arm64, darwin/amd64, linux/amd64, linux/arm64, windows/amd64" >&2
  exit 1
fi

exec "$BIN" --transport stdio
