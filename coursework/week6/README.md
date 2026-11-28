# Week 6 — Assignment 6

This folder contains the final Week 6 Assignment 6 submission only. Project 4
is a separate task and is not included here.

## Start here

For presentation and review, open these files in order:

1. [`ASSIGNMENT6_REPORT.md`](ASSIGNMENT6_REPORT.md) — complete assignment story,
   results, model changes, and reflection.
2. [`assignment6/UNAIDED_ANSWERS.md`](assignment6/UNAIDED_ANSWERS.md) — the
   student's own answers to the three Week 5 questions. The declaration must be
   completed by the student.
3. [`assignment6/COMPARISON.md`](assignment6/COMPARISON.md) — comparison of the
   unaided, MCP-agent, and SPARQL-query answers.
4. [`assignment6/SKILL_OBSERVATIONS.md`](assignment6/SKILL_OBSERVATIONS.md) —
   evaluation of the agent's OML MCP workflow.
5. [`assignment6/screenshots/workspace.png`](assignment6/screenshots/workspace.png)
   — genuine evidence of the connected OML workspace.

## Supporting evidence

- `assignment6/AGENT_CHAT_LOG.jsonl` — authentic write-exercise process stream.
- `assignment6/COMPARISON_AGENT_CHAT_LOG.jsonl` — authentic read-only comparison
  process stream.
- `assignment6/QUERY_RESULTS.md` — Week 5 SPARQL results and query diagnosis.
- `assignment6/evidence/final.diff` — reviewed model change.
- `evidence/final/` — final lint, SHACL validation, OWL reasoning, and repository
  checks.
- `PROMPT_SET.md` — exact read and write prompts.
- `SUBMISSION.md` — course-platform submission information.

## Final model result

The accepted model adds two camera-status ports. The deliberately invalid
ownerless test port was rejected by SHACL validation and removed. Final lint,
validation, and reasoning all pass.
