# Week 6 Deliverable Checklist — Assignment 6

Each item is marked PASS only when its listed evidence exists in this package.

## Task 1 — Connect the agent
- [x] PASS — Successful `oml_workspace` call; roots recorded
  (`assignment6/workspace-roots.txt`).
- [x] PASS — Screen capture of the live call (`assignment6/screenshots/workspace.png`).

## Task 2 — Compare three ways of answering
- [x] PASS — Three Week 5 questions chosen (`PROMPT_SET.md`).
- [x] PASS — A: unaided answers with the student's declaration (`assignment6/UNAIDED_ANSWERS.md`).
- [x] PASS — B: source-grounded agent answers with raw log (`assignment6/runs/B.*`).
- [x] PASS — C: Week 5 queries run verbatim, with raw log (`assignment6/runs/C.*`,
  `assignment6/QUERY_RESULTS.md`).
- [x] PASS — Agreement compared, and the disagreement on Q1 explained
  (`assignment6/COMPARISON.md`).

## Task 3 — Study the skill
- [x] PASS — Skill loaded: the agent read `.claude/skills/oml-mcp/SKILL.md`
  (`runs/W.jsonl` line 5).
- [x] PASS — Two read prompts and three write prompts sent (`assignment6/runs/W_input.txt`).
- [x] PASS — One write prompt failed a gate: W3 failed SHACL validation and was
  removed (`runs/W.jsonl` lines 39–43).
- [x] PASS — Observations on tools, sequence, repetition, and batching
  (`assignment6/SKILL_OBSERVATIONS.md`).
- [x] PASS — Entire chat log kept, unedited (`assignment6/runs/W.jsonl`). The
  encoding recovery is documented in `environment.md`.

## Task 4 — Review and commit
- [x] PASS — Final gates pass: lint 41 files, SHACL 30 targets, OWL 36 files
  (`evidence/final/`).
- [x] PASS — Diff inspected: it contains only the two requested ports
  (`assignment6/evidence/final.diff`).
- [x] PASS — Reviewed change committed on `week6-assignment6` and pushed to the fork.

## Submission
- [ ] TO DO — On the course platform, submit the fork URL, the commit hash, and
  this report (`SUBMISSION.md`).

## Scope
- [x] PASS — Project 4 material is excluded. All evidence sessions ran in this
  repository with the stock skill.
