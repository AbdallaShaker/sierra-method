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

## Final agent runs (2026-11-28)

The final Assignment 6 evidence was produced in this repository folder
(`D:\System_Engineering_OML\sierra-method-Assignments-New`), with the stock
`.claude/skills/oml-mcp/SKILL.md`.

- **Server state.** The OML server was restarted (VS Code window reload)
  because the previous server instance reported hundreds of spurious
  "Could not resolve reference" lint errors on an unchanged model. After the
  restart, the Week 5 baseline passed lint (41 files), SHACL validation
  (30 targets), and OWL reasoning (36 ontology files) with zero errors.
- **Agent.** Codex CLI `0.171.0-alpha.13.2` (bundled with the VS Code ChatGPT
  extension), running non-interactively:
  `codex exec --json --approve-for-me -o <name>_last.md -` with the input file
  on stdin. `--approve-for-me` sends tool-approval requests to Codex's
  automatic reviewer. The project was marked trusted in the user's Codex
  configuration.
- **B and C.** These read-only runs used `assignment6/runs/run.cmd`, so
  `cmd.exe` saved Codex's stdout byte for byte.
- **W.** This run was launched from Windows PowerShell 5.1, whose `1>`
  redirection re-encoded Codex's UTF-8 output as UTF-16 and mis-decoded
  non-ASCII characters through code page 437. The committed `W.jsonl` restores
  the original bytes by reversing exactly that conversion (UTF-16 → CP437).
  No content was edited. The recovered file is valid JSONL (51 events), and all
  four agent messages match Codex's own UTF-8 session record word for word.
- **Model state.** B and C ran on the Week 5 baseline model. W started from the
  same baseline and produced the two retained ports.

Earlier attempts that same afternoon were discarded and are not used as
evidence:

- two read-only runs blocked before any model call by Codex's approval policy;
- one W run interrupted during R1, before any write;
- a pair of B and C runs that executed on a model already containing the two
  new ports.

