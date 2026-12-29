# Godot 4 + VibeAsset MCP Starter

Minimal Godot 4.3+ starter configured for **zero-secret** VibeAsset stdio MCP usage with Claude Code, Codex CLI, Cursor, and OpenCode.

- Docs: [MCP 3D Asset Server](https://vibeasset.dev/mcp-3d-assets) · [Godot 4 3D Assets](https://vibeasset.dev/godot-3d-assets) · [Setup Guide](https://vibeasset.dev/guide)
- Registry: [`dev.vibeasset/vibeasset`](https://registry.modelcontextprotocol.io/v0.1/servers/dev.vibeasset%2Fvibeasset/versions/latest)

## Files

- `project.godot` — Minimal Godot 4.3+ project config (`config_version=5`, Forward Plus).
- `.cursor/mcp.json` — Zero-secret stdio MCP config for Cursor / Claude Desktop.
- `opencode.json` — Zero-secret local MCP config for OpenCode.
- `setup-agents.sh` — Registers `vibeasset mcp serve` in Claude Code and Codex CLI.
- `.gitignore` — Excludes `.godot/`, `.vibeasset/`, and generated import metadata.

## Quickstart

```bash
# 1. Install VibeAsset CLI (macOS / Linux)
curl -fsSL https://vibeasset.dev/install.sh | sh
# Or: brew install tanghui315/vibeasset/vibeasset
# Or: npm install -g vibeasset

# 2. Authenticate (token stays in your OS Keychain) & bind this project
vibeasset auth login
vibeasset project init --path . --project-id prj_YOUR_PROJECT_ID
vibeasset doctor --project .

# 3. Register MCP server for Claude Code / Codex CLI (Cursor & OpenCode are pre-configured)
./setup-agents.sh
```

## Sample Agent Prompt

> "Use VibeAsset to request a free `procedural_quote` for a stylized medieval wooden chest with iron bands. Show me the credit cost first. After I approve, generate it, run `plan_godot_import` and `apply_godot_import` into `res://assets/generated/`, then verify the imported `.tscn`."

## Transactional Godot 4 Import Layout

After `apply_godot_import` (or `vibeasset godot apply`), assets land under:

```text
res://assets/generated/<asset_name>/
  model.glb            # glTF 2.0, grounded bottom-center [0, 0, 0], +Y OpenGL normals
  <asset_name>.tscn    # StaticBody3D + MeshInstance3D + BoxShape3D wrapper
```

If you need to undo an import cleanly:

```bash
vibeasset godot rollback --tx <TX_ID> --project .
```

## Never Commit Secrets

Never place API keys inside `.cursor/mcp.json`, `opencode.json`, or `project.godot`. `vibeasset auth login` stores tokens securely inside your OS Keychain scoped to `https://api.vibeasset.dev`.
