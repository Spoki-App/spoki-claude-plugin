#!/bin/bash
set -e

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
PLUGIN_ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"
BIN_DIR="$PLUGIN_ROOT/bin"

# Find Go source — check env var, then common checkout layouts
if [ -n "$SPOKI_MCP_SOURCE" ]; then
  SOURCE_DIR="$SPOKI_MCP_SOURCE"
elif [ -d "$PLUGIN_ROOT/../spoki-mcp/app" ]; then
  SOURCE_DIR="$PLUGIN_ROOT/../spoki-mcp/app"
elif [ -d "$PLUGIN_ROOT/../app" ]; then
  SOURCE_DIR="$PLUGIN_ROOT/../app"
else
  echo "Error: Cannot find Spoki MCP Go source code." >&2
  echo "" >&2
  echo "Set SPOKI_MCP_SOURCE to the app/ directory, or clone the source repo:" >&2
  echo "  git clone git@github.com:Spoki-App/spoki-mcp.git" >&2
  echo "  export SPOKI_MCP_SOURCE=/path/to/spoki-mcp/app" >&2
  echo "" >&2
  echo "Source: https://github.com/Spoki-App/spoki-mcp" >&2
  exit 1
fi

# Detect platform
OS=$(uname -s | tr '[:upper:]' '[:lower:]')
ARCH=$(uname -m)

case "$ARCH" in
  x86_64)  ARCH="amd64" ;;
  aarch64) ARCH="arm64" ;;
  arm64)   ARCH="arm64" ;;
esac

OUTPUT="$BIN_DIR/spoki-mcp"

echo "Building spoki-mcp for $OS/$ARCH from $SOURCE_DIR..."

if command -v go &> /dev/null; then
  cd "$SOURCE_DIR"
  CGO_ENABLED=0 GOOS="$OS" GOARCH="$ARCH" go build -o "$OUTPUT" .
  chmod +x "$OUTPUT"
  echo "Build complete: $OUTPUT"
else
  echo "Error: Go is not installed. Please install Go 1.23+ to build the Spoki MCP server." >&2
  echo "Visit: https://go.dev/dl/" >&2
  exit 1
fi
