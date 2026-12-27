#!/bin/sh
set -eu

install_cli() {
  installed=$("$1" --version 2>/dev/null | grep -oE '[0-9]+\.[0-9]+\.[0-9]+' | head -n 1) || true
  [ "$installed" = "$3" ] || npm install -g --no-audit --no-fund "$2@$3" || [ -n "$installed" ]
}

mkdir -p /tmp-volume/tmp
chmod 1777 /tmp-volume/tmp

install_cli claude @anthropic-ai/claude-code "$CLAUDE_CODE_VERSION"
install_cli codex @openai/codex "$CODEX_VERSION"

node /etc/paseo-bootstrap/claude-mcp.js /etc/paseo-bootstrap/mcp.json "$CLAUDE_CONFIG_DIR/.claude.json"
