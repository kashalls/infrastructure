#!/bin/sh
set -eu

mkdir -p /tmp-volume/tmp
chmod 1777 /tmp-volume/tmp

installed=$(claude --version 2>/dev/null | cut -d' ' -f1) || true
if [ "$installed" != "$CLAUDE_CODE_VERSION" ]; then
  npm install -g --no-audit --no-fund "@anthropic-ai/claude-code@$CLAUDE_CODE_VERSION" || [ -n "$installed" ]
fi

node /etc/paseo-bootstrap/claude-mcp.js /etc/paseo-bootstrap/mcp.json "$CLAUDE_CONFIG_DIR/.claude.json"
