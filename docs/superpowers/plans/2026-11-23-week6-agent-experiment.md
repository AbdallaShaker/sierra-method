# Week 6 OML Agent Experiment Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Complete Assignment 6 and the Week 6 component of cumulative Project 4 with genuine OML-agent evidence based on the completed Week 5 model.

**Architecture:** Create separate isolated Git worktrees for Assignment 6 and the Project 4 experiment at the valid Week 5 commit, establish a verified OML baseline, and collect immutable evidence from controlled agent sessions. Project 4's disposable-round evidence is copied to an ignored vault in the original checkout before any revert, so `git clean -fd` cannot destroy it and only the Round 4 skill adjustment is committed on the Project 4 branch.

**Tech Stack:** Git, VS Code, OML Code, `@oml/cli`, `@oml/mcp`, OML MCP tools, Markdown, JSON, PowerShell

**Spec:** `docs/superpowers/specs/2026-11-23-week6-agent-experiment-design.md`

## Global Constraints

- Base all new work on commit `23d5916` from `origin/main`.
- Push only to `https://github.com/AbdallaShaker/sierra-method.git`.
- Never use local commit `5dbb74b` as the Week 6 baseline.
- Keep full, actual, unedited agent transcripts including prompts, tool calls, tool results, and answers.
- Use genuine screenshots; do not reconstruct required evidence.
- Keep project artifacts in English and update `CHAT_MEMORY.json` after material milestones.
- Save Project 4 evidence to `D:\System_Engineering_OML\sierra-method-Assignments\.week6-evidence\project4` before any revert and use fresh chat context per round.

## Review Focus

- A transcript missing tool results is incomplete even if its narrative report is correct; verify every expected tool result is present.
- A screenshot without visible workspace context or Git changes is ambiguous; verify the required UI and output are visible.
- Round-to-round prompt drift invalidates the Project 4 comparison; compare prompt text byte-for-byte before each round.
- Reverting from the wrong directory can destroy unrelated work; verify worktree root and `git status` before every restore/clean operation.
- Passing validation alone does not prove consistency; require both validation and reasoning gates on the retained model state.

---

### Task 1: Create the isolated Week 6 baseline

**Files:**
- Create in worktree: `docs/superpowers/specs/2026-11-23-week6-agent-experiment-design.md`
- Create in worktree: `docs/superpowers/plans/2026-11-23-week6-agent-experiment.md`
- Create in worktree: `CHAT_MEMORY.json`

**Interfaces:**
- Consumes: Git commit `23d5916` and remote `origin`.
- Produces: clean branches `week6-assignment6` and `project4-week6` in isolated worktrees.

- [ ] **Step 1: Confirm source state**

Run: `git rev-parse origin/main` and `git status --short --branch`

Expected: `origin/main` resolves to `23d5916`; the existing dirty `main` remains untouched.

- [ ] **Step 2: Verify the chosen local worktree directory is ignored**

Run: `git check-ignore .worktrees`

Expected: `.worktrees` is ignored. If it is not, add only `.worktrees/` to `.gitignore` before worktree creation.

- [ ] **Step 3: Create the isolated worktree and branch**

Run: `git worktree add .worktrees/week6-assignment6 -b week6-assignment6 23d5916`

Run: `git worktree add .worktrees/project4-week6 -b project4-week6 23d5916`

Expected: two clean worktrees at `23d5916`, with Assignment 6 and Project 4 isolated from each other.

- [ ] **Step 4: Copy the approved design, plan, and memory into the worktree using patches**

Expected: all three files exist in the isolated worktree and parse/render correctly.

- [ ] **Step 5: Commit the approved planning baseline**

Run: `git add CHAT_MEMORY.json docs/superpowers && git commit -m "docs: plan Week 6 agent experiment"`

Expected: a planning commit based directly on `23d5916` on the Assignment 6 branch. The Project 4 branch retains only its eventual skill adjustment.

### Task 2: Establish the verified OML toolchain and model baseline

**Files:**
- Create: `coursework/week6/environment.md`
- Create: `coursework/week6/evidence/baseline/lint.txt`
- Create: `coursework/week6/evidence/baseline/validate.txt`
- Create: `coursework/week6/evidence/baseline/reason.txt`

**Interfaces:**
- Consumes: clean Week 6 worktree and repository MCP configuration.
- Produces: recorded tool versions and passing pre-experiment model gates.

- [ ] **Step 1: Install or repair the latest OML CLI**

Run: `npm install -g @oml/cli@latest` followed by `oml -v`

Expected: a version number is returned from the VS Code integrated terminal.

- [ ] **Step 2: Verify OML Code and MCP configuration**

Inspect: OML Code version plus `.codex/config.toml`, `.mcp.json`, and both OML skill files.

Expected: each configuration resolves to `npx -y @oml/mcp`; versions and paths are recorded in `environment.md`.

- [ ] **Step 3: Run baseline lint, validation, and reasoning**

Run: `oml lint`, `oml validate`, and `oml reason`, capturing complete output.

Expected: all three commands exit successfully; any failure is diagnosed before experiments begin.

- [ ] **Step 4: Update memory and commit environment evidence**

Run: `git add CHAT_MEMORY.json coursework/week6/environment.md coursework/week6/evidence/baseline && git commit -m "test: record Week 6 OML baseline"`

### Task 3: Freeze the controlled prompt and evidence protocol

**Files:**
- Create: `coursework/week6/PROMPT_SET.md`
- Create: `coursework/week6/EVIDENCE_INDEX.md`
- Create: `coursework/week6/DELIVERABLE_CHECKLIST.md`

**Interfaces:**
- Consumes: approved design and Week 5 questions.
- Produces: one immutable prompt set and an evidence map used by all later tasks.

- [ ] **Step 1: Define the Assignment 6 questions**

Record exactly: connection conformance, unconnected owned/directed ports, and ports missing owners.

- [ ] **Step 2: Define two read prompts and three write prompts**

The write set must contain two small valid changes and one intentionally invalid change. Final prompt wording is chosen only after baseline model inspection, but frozen before the first controlled session.

- [ ] **Step 3: Define Project 4's three distinct read and three distinct write prompts**

Use the exact same six prompts in rounds 1-3 and record SHA-256 hashes of their text.

- [ ] **Step 4: Map every official deliverable to a target evidence file**

Expected: the checklist covers workspace screenshot, A/B/C comparisons, observations, full chat log, Git screenshots, round reports, gates, commit hash, and fork URL.

- [ ] **Step 5: Commit the frozen protocol**

Run: `git add coursework/week6 CHAT_MEMORY.json && git commit -m "docs: freeze Week 6 experiment protocol"`

### Task 4: Capture Assignment 6 connection and comparison evidence

**Files:**
- Create: `coursework/week6/assignment6/workspace-roots.txt`
- Create: `coursework/week6/assignment6/screenshots/workspace.png`
- Create: `coursework/week6/assignment6/UNAIDED_ANSWERS.md`
- Create: `coursework/week6/assignment6/QUERY_RESULTS.md`
- Create: `coursework/week6/assignment6/COMPARISON.md`

**Interfaces:**
- Consumes: live VS Code agent session, OML MCP, Week 5 queries.
- Produces: genuine `oml_workspace` evidence and three A/B/C comparisons.

- [ ] **Step 1: Write unaided answers before enabling MCP**

Expected: answers are based only on the model description and clearly marked as unaided.

- [ ] **Step 2: Start OML MCP and call `oml_workspace`**

Expected: returned workspace roots are saved verbatim and visible in a genuine screenshot.

- [ ] **Step 3: Ask the MCP-enabled agent all three Week 5 questions**

Expected: full tool sequences and answers remain in the actual session transcript.

- [ ] **Step 4: Execute the three existing Week 5 SPARQL analyses**

Expected: raw results and query locations are recorded.

- [ ] **Step 5: Compare A, B, and C for agreement and accuracy**

Expected: each disagreement names the supported answer and evidence.

### Task 5: Run and review the Assignment 6 skill experiment

**Files:**
- Create: `coursework/week6/assignment6/AGENT_CHAT_LOG.md`
- Create: `coursework/week6/assignment6/SKILL_OBSERVATIONS.md`
- Create: `coursework/week6/assignment6/evidence/pre-review.diff`
- Create: `coursework/week6/assignment6/evidence/final.diff`

**Interfaces:**
- Consumes: frozen Assignment 6 read/write prompts and OML skills.
- Produces: complete real transcript, failed-edit evidence, and reviewed valid model change.

- [ ] **Step 1: Load and use the `oml-mcp` skill**

Expected: the transcript records the retrieve sequence for the read prompts.

- [ ] **Step 2: Execute the first two valid write prompts**

Expected: each uses retrieval, `oml_shapes`, one atomic `oml_update`, then batched `oml_validate` and `oml_reason` with `only: true`.

- [ ] **Step 3: Execute the intentionally invalid write prompt**

Expected: validation or reasoning detects the defect; the invalid change is rejected or reverted and is absent from the retained state.

- [ ] **Step 4: Export the complete actual transcript without editing**

Expected: prompts, calls, parameters, results, and answers are present in chronological order.

- [ ] **Step 5: Inspect the diff and remove unintended changes**

Expected: `final.diff` contains only the explicitly accepted valid model change.

- [ ] **Step 6: Run final validation and reasoning**

Expected: both gates pass on the retained state.

- [ ] **Step 7: Commit the reviewed Assignment 6 model change and evidence**

Run: `git add coursework/week6 src/model && git commit -m "feat: complete Week 6 Fire Force agent exercise"`

### Task 6: Run Project 4 controlled rounds 1-3

**Files:**
- Create outside the disposable worktree: `.week6-evidence/project4/round1/CHAT_LOG.md`
- Create outside the disposable worktree: `.week6-evidence/project4/round1/git-status.txt`
- Create outside the disposable worktree: `.week6-evidence/project4/round1/git.diff`
- Create outside the disposable worktree: `.week6-evidence/project4/round1/git-changes.png`
- Create equivalent evidence under `.week6-evidence/project4/round2/` and `round3/`

**Interfaces:**
- Consumes: frozen Project 4 prompt set and same clean experiment baseline.
- Produces: comparable evidence for no-tools, MCP-only, and MCP-plus-skills conditions, safely outside the worktree cleaned between rounds.

- [ ] **Step 1: Record the experiment baseline commit**

Expected: all three rounds start from the same commit and clean Git state.

- [ ] **Step 2: Run Round 1 in a fresh chat without MCP or visible skills**

Expected: full log and Git evidence are copied to `.week6-evidence/project4/round1/` and verified before reverting.

- [ ] **Step 3: Verify evidence, then restore Round 1 baseline**

Run only after checking path and status: `git restore .` then `git clean -fd`.

- [ ] **Step 4: Run Round 2 in a fresh chat with MCP only**

Expected: exact same six prompt hashes; full log and Git evidence are copied to `.week6-evidence/project4/round2/` and verified before reverting.

- [ ] **Step 5: Verify evidence, then restore Round 2 baseline**

Run only after checking path and status: `git restore .` then `git clean -fd`.

- [ ] **Step 6: Run Round 3 in a fresh chat with MCP and both OML skills**

Expected: exact same six prompt hashes; full log and Git evidence are copied to `.week6-evidence/project4/round3/` and verified before reverting.

- [ ] **Step 7: Verify evidence, then restore Round 3 baseline**

Run only after checking path and status: `git restore .` then `git clean -fd`.

### Task 7: Analyze Project 4 and run Round 4

**Files:**
- Create outside the disposable worktree: `.week6-evidence/project4/ROUND_COMPARISON.md`
- Create outside the disposable worktree: `.week6-evidence/project4/round4/CHAT_LOG.md`
- Create outside the disposable worktree: `.week6-evidence/project4/round4/REPORT.md`
- Modify if evidence requires: `.claude/skills/oml-mcp/SKILL.md`

**Interfaces:**
- Consumes: complete logs from rounds 1-3.
- Produces: evidence-linked skill diagnosis, justified skill adjustment, and rerun result.

- [ ] **Step 1: Compare tool accuracy, sequence, repetition, batching, and gate use**

Expected: every observation cites specific transcript lines.

- [ ] **Step 2: Identify a concrete skill gap**

Expected: either document that no adjustment is justified or define the smallest evidence-supported edit.

- [ ] **Step 3: Patch only the supported `oml-mcp` instruction**

Expected: the diff is minimal and directly addresses the cited drift.

- [ ] **Step 4: Repeat the affected prompt in a fresh Round 4 session**

Expected: full transcript shows whether behaviour improved.

- [ ] **Step 5: Commit only the adjusted skill as the Project 4 retained result**

Run: `git add .claude/skills/oml-mcp/SKILL.md && git commit -m "docs: refine OML MCP agent skill"`

Expected: the Project 4 commit contains only the adjusted skill; the complete logs and screenshots remain preserved in the evidence vault for the cumulative Week 8 submission.

### Task 8: Assemble, verify, review, and publish Week 6

**Files:**
- Create: `coursework/week6/ASSIGNMENT6_REPORT.md`
- Create: `coursework/week6/SUBMISSION.md`
- Update: `coursework/week6/DELIVERABLE_CHECKLIST.md`
- Update: `coursework/week6/EVIDENCE_INDEX.md`
- Update: `CHAT_MEMORY.json`

**Interfaces:**
- Consumes: all Assignment 6 evidence plus the Project 4 evidence vault for completeness checking.
- Produces: submission-ready Assignment 6 report, verified branches, pushed commit hashes, and independent review.

- [ ] **Step 1: Write the Assignment 6 report from linked evidence**

Expected: the report includes fork URL, commit placeholder, screenshot, three comparisons, skill observations, and links to the complete chat log.

- [ ] **Step 2: Run final OML gates and repository checks**

Run: `oml lint`, `oml validate`, `oml reason`, `git diff --check`, and `git status --short`.

Expected: all OML gates pass, no whitespace errors, and only intended report/evidence changes remain.

- [ ] **Step 3: Perform an independent third-eye review**

Expected: reviewer checks official Week 6 requirements against actual evidence, identifies defects, and does not accept reconstructed evidence.

- [ ] **Step 4: Repair review findings and repeat final gates**

Expected: every finding is resolved or explicitly documented as a genuine limitation.

- [ ] **Step 5: Commit the submission package**

Run: `git add CHAT_MEMORY.json coursework/week6 && git commit -m "docs: finalize Week 6 submission"`

- [ ] **Step 6: Push the Week 6 branch to the AbdallaShaker fork**

Run: `git push -u origin week6-assignment6`

Run: `git push -u origin project4-week6`

Expected: both remote branches exist; the Assignment 6 commit is recorded in `SUBMISSION.md`, and the Project 4 skill commit is recorded in the external Round 4 report.


