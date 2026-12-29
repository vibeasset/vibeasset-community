#!/usr/bin/env bash
set -euo pipefail

if ! command -v vibeasset >/dev/null 2>&1; then
  echo "vibeasset CLI not found. Install via:"
  echo "  curl -fsSL https://vibeasset.dev/install.sh | sh"
  echo "  # or: brew install tanghui315/vibeasset/vibeasset"
  echo "  # or: npm install -g vibeasset"
  exit 1
fi

if command -v claude >/dev/null 2>&1; then
  claude mcp add vibeasset -- vibeasset mcp serve
else
  echo "Claude Code not detected. Run manually when installed:"
  echo "  claude mcp add vibeasset -- vibeasset mcp serve"
fi

if command -v codex >/dev/null 2>&1; then
  codex mcp add vibeasset -- vibeasset mcp serve
else
  echo "Codex CLI not detected. Run manually when installed:"
  echo "  codex mcp add vibeasset -- vibeasset mcp serve"
fi

echo "Done. Cursor (.cursor/mcp.json) and OpenCode (opencode.json) configs are already in this folder."
