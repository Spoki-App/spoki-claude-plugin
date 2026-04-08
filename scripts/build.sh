#!/bin/bash
set -e

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
PLUGIN_ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"
BIN_DIR="$PLUGIN_ROOT/bin"
SOURCE_DIR="$PLUGIN_ROOT/../app"

# Detect platform
OS=$(uname -s | tr '[:upper:]' '[:lower:]')
ARCH=$(uname -m)

case "$ARCH" in
  x86_64)  ARCH="amd64" ;;
  aarch64) ARCH="arm64" ;;
  arm64)   ARCH="arm64" ;;
esac

OUTPUT="$BIN_DIR/spoki-mcp"

echo "Building spoki-mcp for $OS/$ARCH..."

if command -v go &> /dev/null; then
  cd "$SOURCE_DIR"
  CGO_ENABLED=0 GOOS="$OS" GOARCH="$ARCH" go build -o "$OUTPUT" .
  chmod +x "$OUTPUT"
  echo "Build complete: $OUTPUT"
else
  echo "Error: Go is not installed. Please install Go 1.23+ to build the Spoki MCP server."
  echo "Visit: https://go.dev/dl/"
  exit 1
fi
