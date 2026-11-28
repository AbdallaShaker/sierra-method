# Week 6 — Assignment 6

This folder contains the Week 6 Assignment 6 submission only. Project 4 is a
separate task and is not included here.

## Start here

1. [`ASSIGNMENT6_REPORT.md`](ASSIGNMENT6_REPORT.md): the full report, covering
   Tasks 1–4 and the reflection.
2. [`assignment6/screenshots/workspace.png`](assignment6/screenshots/workspace.png):
   screen capture of the successful `oml_workspace` call.
3. [`assignment6/COMPARISON.md`](assignment6/COMPARISON.md): the A/B/C answer
   comparison. Its sources:
   - [`UNAIDED_ANSWERS.md`](assignment6/UNAIDED_ANSWERS.md) (A)
   - [`runs/B.jsonl`](assignment6/runs/B.jsonl) (B)
   - [`QUERY_RESULTS.md`](assignment6/QUERY_RESULTS.md) (C)
4. [`assignment6/SKILL_OBSERVATIONS.md`](assignment6/SKILL_OBSERVATIONS.md):
   how well the agent followed the `oml-mcp` skill.
5. [`assignment6/runs/W.jsonl`](assignment6/runs/W.jsonl): the complete chat log
   of the read and write session. Its input is
   [`W_input.txt`](assignment6/runs/W_input.txt) and its final answer is
   [`W_last.md`](assignment6/runs/W_last.md).

## Supporting evidence

- `assignment6/runs/`: exact inputs, raw Codex event streams, and final answers
  for all three agent sessions (B, C, W). `run.cmd` is the launcher.
- `assignment6/workspace-roots.txt`: the returned workspace roots.
- `assignment6/evidence/final.diff`: the reviewed model change.
- `evidence/baseline/`, `evidence/final/`: lint, SHACL validation, and OWL
  reasoning outputs before and after the change.
- `environment.md`: tool versions and how the runs were executed.
- `PROMPT_SET.md`: the frozen questions and prompts, with hashes.
- `EVIDENCE_INDEX.md`, `DELIVERABLE_CHECKLIST.md`, `SUBMISSION.md`.

## Final model result

The accepted change adds two camera-status ports. The deliberately ownerless
test port was rejected by SHACL validation and removed. The final lint,
validation, and reasoning gates all pass.
