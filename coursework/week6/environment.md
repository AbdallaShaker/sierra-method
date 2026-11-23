# Week 6 Environment

Recorded on 2026-11-23 in the isolated `week6-assignment6` worktree.

## Tool versions

- OML CLI: `0.26.8`
- OML Code: `0.26.8`
- Node.js: `v24.20.0`
- npm: `11.19.0`

The latest published `@oml/cli` version reported by npm was `0.26.8`.

## MCP configuration

The following repository configurations all launch the OML MCP server with
`npx -y @oml/mcp`:

- `.mcp.json`
- `.codex/config.toml`
- `.cursor/mcp.json`
- `.agents/mcp_config.json`

The required skill files are present:

- `.claude/skills/oml-mcp/SKILL.md`
- `.claude/skills/oml-text/SKILL.md`

## Baseline precondition finding

The first lint, validation, and reasoning attempts each returned:

```text
start server first (run 'oml start' in cli or load the extension in VS Code)
```

After starting the OML language server from this worktree, all three unchanged
commands passed. The recorded baseline outputs are under
`coursework/week6/evidence/baseline/`.

