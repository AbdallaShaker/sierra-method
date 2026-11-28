# Week 6 Assignment 6 Report — Put an Agent to Work on Fire Force

- **Fork:** https://github.com/AbdallaShaker/sierra-method
- **Branch:** `week6-assignment6`
- **Commit hash:** given in the course-platform submission. A commit cannot
  contain its own hash.

This package contains Assignment 6 only. Project 4 is a separate task and is
not included.

## Task 1 — Connect the agent

The OML MCP server was started from the repository configuration (`.mcp.json`,
`.codex/config.toml`), and `oml_workspace` returned successfully:

- **workspace:** `file:///d:/System_Engineering_OML/sierra-method-Assignments-New`
- **roots:**
  - `http://opencaesar.io/diagram`
  - `http://opencaesar.io/oml`
  - `http://www.w3.org/2003/11/swrlb`
  - `https://fireforce6.github.io/mission-control/bundle`
  - `https://fireforce6.github.io/mission-control/codegen/configs`

Evidence:
- [`workspace-roots.txt`](assignment6/workspace-roots.txt), with the raw result
  as it appears in all three Codex logs;
- the screen capture [`workspace.png`](assignment6/screenshots/workspace.png),
  which shows the live call and its returned roots in the agent panel of
  VS Code.

Tool versions: OML CLI and OML Code 0.26.8, Codex CLI 0.171.0-alpha.13.2. See
[`environment.md`](environment.md).

## Task 2 — Three ways of answering three Week 5 questions

The three methods were:

- **A:** the student's own reading of `connections.oml`;
- **B:** a fresh read-only Codex session with OML MCP and the `oml-mcp` skill;
- **C:** the student's Week 5 SPARQL queries run verbatim.

All three were applied to the Week 5 baseline model.

| Question | A: unaided | B: MCP agent | C: Week 5 query |
| --- | --- | --- | --- |
| Q1 — Connections lacking an output source, input target, or item | 2 direction violations | 2 direction violations | **0 (wrong)** |
| Q2 — Owned, directed ports not used by any connection | 4 | 4 | 4 |
| Q3 — Ports with no owner | none | none | none |

**Q1 violations:**
- `Conn_FireSatCmd_to_Platform` uses the `In` port `FireSat.Command_In` as its
  source.
- `Conn_Platform_to_FireSatTelem` uses the `Out` port `FireSat.Telemetry_Out` as
  its target.

The Week 5 query returned zero because each `FILTER NOT EXISTS` sits inside a
UNION branch where `?Connection` is not yet bound. Run on its own, each branch
finds its violation. Binding `?Connection` inside every branch returns exactly
the two violations.

**Q2 ports:** `DetectorArray.Image_Out`, `Propulsion.Command_In`,
`ReadoutElectronics.Image_In`, `ReadoutElectronics.Image_Out`.

Details:
- [`COMPARISON.md`](assignment6/COMPARISON.md)
- [`UNAIDED_ANSWERS.md`](assignment6/UNAIDED_ANSWERS.md), which includes the
  student's declaration of how the unaided answers were prepared
- [`QUERY_RESULTS.md`](assignment6/QUERY_RESULTS.md)
- raw logs [`runs/B.jsonl`](assignment6/runs/B.jsonl) and
  [`runs/C.jsonl`](assignment6/runs/C.jsonl)

## Task 3 — Study the skill: two read prompts and three write prompts

One fresh Codex session received the stock `oml-mcp` skill instructions and
five prompts:

- **R1:** FireSat's direct components;
- **R2:** unconnected owned/directed ports;
- **W1:** add `CameraDataInterface.Status_Out`;
- **W2:** add `PayloadProcessor.CameraStatus_In`;
- **W3:** add an ownerless `PayloadProcessor.Orphan_Test`, which should fail.

Results:

| Prompt | Outcome |
| --- | --- |
| R1 | Payload, Platform, PropulsionSegment, with descriptions |
| R2 | The four ports above, before any write |
| W1 | Port created in one atomic update (lint 0 errors). SHACL passed, OWL consistent. |
| W2 | Port created in one atomic update (lint 0 errors). SHACL passed, OWL consistent. |
| W3 | Update accepted (lint 0 errors). **SHACL validation failed with 1 error**; OWL stayed consistent. Removed through MCP (preview, then apply). |
| Final | Readback shows W1 and W2 present, W3 absent. SHACL passed, OWL consistent. |

The deliberate failure was caught by `oml_validate`, not `oml_reason`. A port
with no owner breaks the method's closed-world rule ("a port must belong to
exactly one component"), but it does not make the open-world OWL ontology
inconsistent.

The full assessment of tool order, repetition, batching, shape discovery,
atomic updates and gates is in
[`SKILL_OBSERVATIONS.md`](assignment6/SKILL_OBSERVATIONS.md). In short, the
agent:

- followed the update and verification workflow closely;
- ran shape discovery first and used `addAnnotation` correctly;
- issued each validate/reason pair in one batch;
- never repeated a call to double-check a result;
- shortened R2's discovery steps, and changed description capitalisation in
  R1's summary.

Complete chat log, unedited:
- [`runs/W_input.txt`](assignment6/runs/W_input.txt) (input)
- [`runs/W.jsonl`](assignment6/runs/W.jsonl) (Codex event stream)
- [`runs/W_last.md`](assignment6/runs/W_last.md) (final answer)

## Task 4 — Review and commit

- **Diff:** after the session, the repository diff contained only the two
  requested ports
  ([`assignment6/evidence/final.diff`](assignment6/evidence/final.diff)). There
  was no trace of `Orphan_Test` and no other model change.
- **Gates:** run independently with the OML CLI on the final model
  ([`evidence/final/`](evidence/final/)). Lint checked 41 files, SHACL
  validation scanned 30 targets, and OWL reasoning processed 36 ontology files,
  all with exit code 0.
- **Commit:** the reviewed change was committed on `week6-assignment6` and
  pushed to the fork.

## Reflection

The most useful lesson was that an empty query result is not proof of a correct
model. The Week 5 conformance query returned nothing. The agent's answer
disagreed with it, and small diagnostic queries showed the problem was SPARQL
scoping in the query, not the model.

The write exercise showed that lint, SHACL and OWL answer different questions.
The ownerless port was valid syntax and logically consistent, yet incomplete
under the method's rules. Only the shape-based SHACL check caught it.

Working through the skill also made the agent's edits reviewable. Every
predicate came from a discovered shape, every write was one atomic update, and
both gates ran after each change.
