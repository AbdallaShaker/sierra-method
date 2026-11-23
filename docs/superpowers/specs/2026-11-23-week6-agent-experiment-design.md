# Week 6 OML Agent Experiment Design

## Intent

Complete the official SIE-502 Week 6 work using Abdalla Shaker's `sierra-method`
fork while preserving the completed Weeks 1-5 baseline and producing genuine,
auditable agent evidence.

## Goals

- Complete Assignment 6 over the Fire Force model.
- Begin the Week 6 component of cumulative Project 4 (Weeks 6-8).
- Preserve complete, unedited transcripts and genuine screenshots.
- Validate, reason over, review, and commit only intended model changes.
- Keep the work in English and maintain `CHAT_MEMORY.json`.

## Non-goals

- Do not reuse the rejected Week 6 reports or reconstructed transcript.
- Do not push local commit `5dbb74b`.
- Do not fabricate MCP calls, screenshots, validation, reasoning, or chat logs.
- Do not submit Project 4 separately in Week 6; retain its evidence for Week 8.

## Constraints

- Start from the valid Week 5 baseline `23d5916` on `origin/main`.
- `origin` is `https://github.com/AbdallaShaker/sierra-method.git`.
- Use fresh chat context for every controlled Project 4 round.
- Use the same three read and three write prompts in Project 4 rounds 1-3.
- Save evidence before reverting a controlled round.
- The OML CLI is not currently callable from PowerShell and must be installed or
  repaired before the experiment. OML Code `0.26.8` is installed; update it if
  VS Code offers a newer version.

## Approaches Considered

1. **Isolated Week 6 worktrees from `23d5916` (selected).** Separate Assignment
   6 and Project 4 branches protect the dirty local `main`, preserve the rejected
   commit for reference, give every experiment a known baseline, and allow the
   Project 4 branch to commit only its Round 4 skill adjustment.
2. **Repair the current local `main`.** Fewer directories, but risks mixing the
   rejected commit and its remaining model edits into the new submission.
3. **Clone the fork again.** Clean, but duplicates the repository and loses the
   useful local history without improving traceability over a worktree.

## Assignment 6 Design

1. Establish the isolated branch and verify its baseline.
2. Repair/update the OML CLI and verify OML Code.
3. Start the OML MCP server and capture a successful `oml_workspace` result and
   screenshot.
4. Compare three methods for these Week 5 questions:
   - Are any connections nonconformant?
   - Which owned, directed ports are unconnected?
   - Are any ports missing an owner?
5. Preserve the unaided answer, MCP-grounded answer, Week 5 SPARQL result, and
   an accuracy comparison for each question.
6. Run at least two read prompts and three write prompts. Two writes will be
   legitimate, small model changes selected after retrieval and shape discovery;
   one write will deliberately violate a discovered constraint and must not be
   retained.
7. Evaluate whether the agent followed the required retrieve, update, and verify
   sequences. Preserve the entire real transcript.
8. Run final validation and reasoning gates, inspect the diff, commit the reviewed
   valid change, and prepare the course-platform submission information.

## Project 4 Week 6 Design

Use one controlled prompt set across three fresh sessions:

- Round 1: no MCP and no OML skills.
- Round 2: OML MCP only.
- Round 3: OML MCP plus `oml-mcp` and `oml-text` skills.

For every round, preserve the full transcript, `git status`, diff evidence, and a
genuine screenshot before reverting. In Round 4, compare the logs to the skill,
adjust only `oml-mcp` if the evidence supports a change, rerun the affected case,
and retain the report and transcript for cumulative Project 4.

## Evidence Structure

Assignment 6 evidence will live under `coursework/week6/assignment6/`. Disposable
Project 4 evidence will live in the ignored vault `.week6-evidence/project4/` in
the original checkout, outside the worktree cleaned between rounds. A Week 6
report and checklist will link evidence rather than replace unedited transcripts.

## Completion Criteria

- Every official Assignment 6 item has direct evidence.
- Project 4 rounds are isolated, use identical prompts, and retain evidence.
- No transcript is reconstructed or edited.
- Final OML validation and reasoning pass for the retained model state.
- Git diff contains only reviewed work based on `23d5916`.
- The pushed commit is reachable from the AbdallaShaker fork and its hash is
  recorded in the submission document.


