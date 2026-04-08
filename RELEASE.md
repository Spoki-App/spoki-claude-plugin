# Release Process

How to release a new version of the Spoki Claude Plugin when the Go MCP server code changes.

## Prerequisites

- Go 1.23+ installed
- Write access to both repos:
  - [Spoki-App/spoki-mcp](https://github.com/Spoki-App/spoki-mcp) (Go source)
  - [Spoki-App/spoki-claude-plugin](https://github.com/Spoki-App/spoki-claude-plugin) (this repo)

## When to Release

- Go code changes in `spoki-mcp` (new tools, bug fixes, API changes) → **rebuild binaries**
- Skills/agents changes only → **no rebuild needed**, just edit files and push

## Step-by-Step: Full Release (Code Changes)

### 1. Make changes in spoki-mcp

```bash
cd spoki-mcp/app

# Make your code changes...

# Run tests
go test -v -count=1 ./...
# All 14 tests must pass
```

### 2. Cross-compile binaries

```bash
cd spoki-mcp/app

CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go build -o /tmp/spoki-bins/spoki-mcp-darwin-arm64 .
CGO_ENABLED=0 GOOS=darwin GOARCH=amd64 go build -o /tmp/spoki-bins/spoki-mcp-darwin-amd64 .
CGO_ENABLED=0 GOOS=linux  GOARCH=amd64 go build -o /tmp/spoki-bins/spoki-mcp-linux-amd64 .
CGO_ENABLED=0 GOOS=linux  GOARCH=arm64 go build -o /tmp/spoki-bins/spoki-mcp-linux-arm64 .
CGO_ENABLED=0 GOOS=windows GOARCH=amd64 go build -o /tmp/spoki-bins/spoki-mcp-windows-amd64.exe .

chmod +x /tmp/spoki-bins/spoki-mcp-*
```

### 3. Copy binaries to plugin repo

```bash
cd spoki-claude-plugin

cp /tmp/spoki-bins/spoki-mcp-* bin/
chmod +x bin/spoki-mcp-*
```

### 4. Bump version

Edit `.claude-plugin/plugin.json` and increment the version:

```json
"version": "1.1.0"
```

### 5. Commit and push

```bash
git add bin/ .claude-plugin/plugin.json
git commit -m "release: v1.1.0 - description of changes"
git push
```

### 6. (Optional) Create GitHub release

```bash
gh release create v1.1.0 \
  --title "v1.1.0" \
  --notes "Description of changes" \
  bin/spoki-mcp-*
```

## Quick Release Script

Copy-paste this to rebuild and release everything at once:

```bash
#!/bin/bash
set -e

VERSION="${1:?Usage: ./release.sh 1.2.0}"
SOURCE_DIR="${SPOKI_MCP_SOURCE:-../spoki-mcp/app}"
PLUGIN_DIR="$(cd "$(dirname "$0")" && pwd)"

echo "Building v${VERSION} from ${SOURCE_DIR}..."
cd "$SOURCE_DIR"
go test -v -count=1 ./...

echo "Cross-compiling..."
for target in "darwin arm64" "darwin amd64" "linux amd64" "linux arm64" "windows amd64"; do
  os=$(echo $target | cut -d' ' -f1)
  arch=$(echo $target | cut -d' ' -f2)
  ext=""; [ "$os" = "windows" ] && ext=".exe"
  echo "  → ${os}/${arch}"
  CGO_ENABLED=0 GOOS=$os GOARCH=$arch go build -o "${PLUGIN_DIR}/bin/spoki-mcp-${os}-${arch}${ext}" .
done
chmod +x "${PLUGIN_DIR}"/bin/spoki-mcp-*

cd "$PLUGIN_DIR"
sed -i '' "s/\"version\": \".*\"/\"version\": \"${VERSION}\"/" .claude-plugin/plugin.json

git add bin/ .claude-plugin/plugin.json
git commit -m "release: v${VERSION}"
git push
echo "Done! v${VERSION} released."
```

## Skills/Agents Only (No Rebuild)

If you're only updating skills or agents (no Go code changes):

```bash
cd spoki-claude-plugin

# Edit skills/agents files...

# Bump patch version in .claude-plugin/plugin.json
git add skills/ agents/ .claude-plugin/plugin.json
git commit -m "docs: update skills descriptions"
git push
```

## Repo Architecture

```
spoki-mcp (private)              spoki-claude-plugin (public)
├── app/                         ├── .claude-plugin/plugin.json
│   ├── main.go (59 tools)       ├── bin/ (5 platform binaries)
│   ├── main_test.go             ├── scripts/ (run.sh, build.sh)
│   └── <domain packages>        ├── skills/ (5 skills)
├── Dockerfile                   ├── agents/ (2 agents)
├── docker-compose.yml           ├── hooks/ (hooks.json)
├── deploy.sh                    ├── README.md
└── README.md                    └── RELEASE.md ← you are here
         │                                ▲
         │  go build → binaries           │
         └────────────────────────────────┘
```
