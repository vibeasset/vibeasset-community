# VibeAsset Community & Godot 4 / MCP Starter Kit

Welcome to the official public community hub and starter repository for **[VibeAsset](https://vibeasset.dev)** — an agent-first 3D game asset platform delivering validated `.glb` props, editable parametric 3D designs, humanoid auto-rigging with 12 built-in game motions, watertight 3D print STL meshes, and free 5-engine export packs (Godot 4, Unity, Unreal Engine 5, Blender, WebGL).

欢迎来到 **[VibeAsset（脉模）](https://vibeasset.dev)** 官方公开社区与 Godot 4 / MCP 启动模板仓库！面向 Coding Agent（Claude Code、Codex CLI、OpenCode、Cursor）与游戏引擎开发者：免费报价先行、6 道自动质检、失败 0 积分扣费。

## Official Links & Discovery / 官方入口

- **Website / 官网**: https://vibeasset.dev
- **Developer Console / 工作台**: https://vibeasset.dev/console
- **Official MCP Registry**: [`dev.vibeasset/vibeasset`](https://registry.modelcontextprotocol.io/v0.1/servers/dev.vibeasset%2Fvibeasset/versions/latest) (`v0.1.5`)
- **npm Package**: [`vibeasset`](https://www.npmjs.com/package/vibeasset) (`npx -y vibeasset mcp serve`)
- **Homebrew Tap**: [`tanghui315/homebrew-vibeasset`](https://github.com/tanghui315/homebrew-vibeasset)
- **CLI Downloads / 客户端下载**: https://vibeasset.dev/downloads/cli
- **Agent Protocol (`SKILL.md`)**: https://vibeasset.dev/SKILL.md
- **Full Technical & Pricing Reference (`llms-full.txt`)**: https://vibeasset.dev/llms-full.txt
- **Discussions / 社区讨论与作品展示**: https://github.com/tanghui315/vibeasset-community/discussions
- **Issues / Bug 反馈与功能建议**: https://github.com/tanghui315/vibeasset-community/issues
- **Support Email / 支持邮箱**: support@vibeasset.dev

## Guides & Technical Comparisons / 专题指南

| Topic | Guide | What It Covers |
| --- | --- | --- |
| MCP 3D Asset Server | [vibeasset.dev/mcp-3d-assets](https://vibeasset.dev/mcp-3d-assets) | Zero-secret Claude Code, Cursor, Codex CLI & OpenCode setup, 23-tool MCP reference, quote-first guardrails |
| Godot 4 3D Assets | [vibeasset.dev/godot-3d-assets](https://vibeasset.dev/godot-3d-assets) | Grounded `[0,0,0]` `.glb` + `BoxShape3D` `.tscn` wrappers, static 3-LOD ZIPs, Auto-Rig & 12 motions, atomic import |
| Unity & UE5 3D Assets | [vibeasset.dev/unity-unreal-3d-assets](https://vibeasset.dev/unity-unreal-3d-assets) | Free URP/HDRP MaskMap, DirectX `-Y` normals, ORM packing, importer scripts & static 3-LOD ZIPs |
| Editable Parametric 3D & STL | [vibeasset.dev/editable-parametric-3d](https://vibeasset.dev/editable-parametric-3d) | Live parameter variants (1 CR), part-level edits (2 CR), rollback (1 CR), watertight Z-up mm 3D print STL |
| Tool Comparison | [vibeasset.dev/compare/meshy-tripo-rodin](https://vibeasset.dev/compare/meshy-tripo-rodin) | Engineering matrix vs Meshy, Tripo, and Rodin: QA refunds, editable parametric 3D, MCP tooling & credit expiry |

## Quickstart: Install & Connect Coding Agents (Zero Secrets in Git)

```bash
# Install the verified native CLI (SHA-256 pinned)
curl -fsSL https://vibeasset.dev/install.sh | sh
# Or Homebrew: brew install tanghui315/vibeasset/vibeasset
# Or npm:      npm install -g vibeasset

# Authenticate locally (token is stored in your OS Keychain, never in mcp.json)
vibeasset auth login
vibeasset project init --path ./my-game --project-id prj_YOUR_PROJECT_ID
vibeasset doctor --project ./my-game
```

Connect your agent:

- **Claude Code**: `claude mcp add vibeasset -- vibeasset mcp serve`
- **Codex CLI**: `codex mcp add vibeasset -- vibeasset mcp serve`
- **Cursor / Claude Desktop**: see [`starters/godot4-mcp/.cursor/mcp.json`](starters/godot4-mcp/.cursor/mcp.json)
- **OpenCode**: see [`starters/godot4-mcp/opencode.json`](starters/godot4-mcp/opencode.json)

## Godot 4 + MCP Starter Kit

See [`starters/godot4-mcp/`](starters/godot4-mcp/) for a minimal Godot 4.3+ project template pre-wired with zero-secret stdio MCP configs, agent setup helper, and a complete `plan → apply → verify → rollback` import walkthrough.

## Key Engineering Guarantees

- **0-credit immutable quote first**: every paid job locks its credit cost for 10 minutes before holding funds.
- **6-gate automated QA**: failed geometry, grounding, PBR, or engine compatibility checks release 100% of held credits automatically.
- **Free 5-engine export packs & static 3-LOD ZIPs**: Godot 4, Unity, UE5, Blender, and WebGL packs included at 0 extra credits.
- **OS Keychain auth**: zero live API tokens committed into `.cursor/mcp.json`, `opencode.json`, or project repos.

## Privacy / 隐私提示

Please do **not** post API keys, tokens, billing receipts, or private account information in public Issues or Discussions. For billing, refunds, or account-specific questions, email **support@vibeasset.dev** or use the in-app **Feedback & Support** button inside the workbench.

请**不要**在公开 Issue 或讨论区粘贴 API 密钥、令牌、账单凭据或个人账号隐私信息。账单、退款或账号专属问题请发邮件至 **support@vibeasset.dev**，或直接点击工作台右下角的「反馈 / 支持」提交。
