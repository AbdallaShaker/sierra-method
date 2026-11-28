# Week 6 Evidence Index

Paths are relative to `coursework/week6/`.

## Environment and gates

| Evidence | Path |
| --- | --- |
| Tool versions, server restart, how agent runs were executed | `environment.md` |
| Baseline lint / validation / reasoning | `evidence/baseline/` |
| Final lint / validation / reasoning | `evidence/final/` |
| Final repository checks | `evidence/final/repository-checks.txt` |

## Assignment 6

| Task | Requirement | Evidence |
| --- | --- | --- |
| 1 | Successful `oml_workspace` call and returned roots | `assignment6/workspace-roots.txt`; `runs/W.jsonl` line 7 |
| 1 | Screen capture | `assignment6/screenshots/workspace.png` |
| 2 | A — unaided answers and declaration | `assignment6/UNAIDED_ANSWERS.md` |
| 2 | B — source-grounded agent | `assignment6/runs/B_input.txt`, `B.jsonl`, `B_last.md` |
| 2 | C — Week 5 queries, verbatim | `assignment6/runs/C_input.txt`, `C.jsonl`, `C_last.md`; `assignment6/QUERY_RESULTS.md` |
| 2 | A/B/C comparison | `assignment6/COMPARISON.md` |
| 3 | Read and write prompts (R1, R2, W1–W3) | `PROMPT_SET.md`; `assignment6/runs/W_input.txt` |
| 3 | Entire chat log of the session | `assignment6/runs/W.jsonl`, `W_last.md` |
| 3 | Observations on skill-following | `assignment6/SKILL_OBSERVATIONS.md` |
| 4 | Reviewed Git diff | `assignment6/evidence/final.diff` |
| 4 | Gates pass on final model | `evidence/final/lint.txt`, `validate.txt`, `reason.txt` |
| — | Report | `ASSIGNMENT6_REPORT.md` |
| — | Submission information | `SUBMISSION.md` |

## Scope

Project 4 material is not part of this package.

All agent sessions used for evidence ran in this repository, with the
repository's stock `oml-mcp` skill. Earlier logs that were captured in a
separate Project 4 worktree have been removed from the package.
