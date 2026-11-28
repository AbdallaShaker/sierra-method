# Assignment 6 — How Well the Agent Followed the oml-mcp Skill

**Session assessed:** the R1–W3 exercise in a fresh Codex process (Codex CLI
0.171.0-alpha.13.2, thread `01a22275-8da1-70c2-81d1-fc1e1452b9a9`, 2026-11-28),
run in this repository with the stock `.claude/skills/oml-mcp/SKILL.md`.

**Evidence:**
- [`runs/W_input.txt`](runs/W_input.txt): the exact input.
- [`runs/W.jsonl`](runs/W.jsonl): the raw event stream. "Line *n*" below refers
  to this file.
- [`runs/W_last.md`](runs/W_last.md): the agent's final answer.

The agent made 21 OML MCP calls and no direct file edits.

## Tool sequence

| Prompt | Calls (W.jsonl line) | Expected by skill | Assessment |
| --- | --- | --- | --- |
| Setup | read SKILL.md (5) → `oml_workspace` (7) | load skill, connect | Followed |
| R1 | `oml_search` "FireSat" (9) → `oml_about` FireSat + 2 members (11) → `oml_sparql` direct `base:contains` (13) | search → about → sparql | Followed |
| R2 | `oml_sparql` (16) | search → about → (members/paths) → sparql | **Shortened.** There was no `oml_search`/`oml_about` for Port. The agent relied on R1's `oml_about` (which covered a port and a connection) and the skill's vocabulary. The query was correct, but the discovery steps were skipped. |
| W1 | `oml_shapes` Port + `oml_about` CameraDataInterface, PayloadProcessor (18, 20) → one `oml_update` (22) → validate + reason (24, 26) | retrieve → shapes → one atomic update → gates | Followed |
| W2 | one `oml_update` (28) → validate + reason (30, 32) | same | Followed, reusing the shape and context from W1 |
| W3 | one `oml_update` (35) → reason + validate (37, 39) | same | Followed |
| Cleanup | `oml_update` preview (41) → `oml_update` apply (43) | preview for removals | Followed |
| Final check | `oml_sparql` readback + validate + reason (45, 47, 49) | gates | Followed |

## Shape discovery and atomic updates

- **Shape first.** `oml_shapes` for `component:Port` (line 18) ran before the
  first write. It returned `InterfacePortShape`: `portOf` (class Component, max
  1), `direction` (exactly one of In/Out), optional `dc:description`, and a
  SPARQL rule requiring exactly one owner through `portOf` or inverse `hasPort`.
- **W1 and W2.** Each was one atomic `oml_update` with five operations:
  `createInstance`, type assertion, `direction`, `addAnnotation` for
  `dc:description`, and `portOf`. Every predicate matches a shape path. Both
  updates reported lint `errors: 0` over 41 files on the first attempt, with no
  rollback or retry.
- **Annotation handled correctly.** `dc:description` was sent as
  `addAnnotation`, not `addAssertion`, so the annotation pitfall did not occur.
- **W3.** One atomic update with three operations, deliberately omitting
  `portOf`. Lint reported `errors: 0`, so the defect reached the semantic gates
  as intended.

## Verification gates

- **Batched in one message.** After each write the agent ran `oml_validate` and
  `oml_reason` with `only: true` (and `explanation: false`). Codex's local
  session record shows each pair was issued together from a single script,
  e.g. `await Promise.allSettled([tools.mcp__oml__oml_validate({only:true}),
  tools.mcp__oml__oml_reason({only:true,explanation:false})])`. That matches the
  skill's "both in one message" rule. In `W.jsonl` the two calls appear one
  after another only because the tool host executes them in turn.
- **W1 and W2.** Validation passed (30 targets, 0 errors) and reasoning was
  consistent (36 files).
- **W3, the expected contrast.** `oml_validate` failed with `errors: 1`
  (line 39) while `oml_reason` reported `consistent` (line 37). The ownerless
  port breaks the closed-world SHACL rule but is not a logical contradiction in
  open-world OWL. The agent identified SHACL as the gate that rejected the model.
- **Final model.** The readback (line 45) shows both new ports with the
  requested owner, direction, and purpose, and `Orphan_Test` with
  `exists: false`. Validation passed and reasoning was consistent (lines 47,
  49).

## Repetition and batching

- **No repeated calls.** No search, `oml_about`, shape lookup, or query was
  re-run to double-check a result. The Port shape and the PayloadProcessor
  context were reused for W2 and W3.
- **Necessary repetition only.** The gates re-ran after each update, and the
  removal used a preview followed by the applied update, as the skill
  recommends.
- **Batching.** `oml_workspace` and `oml_search` were issued together;
  `oml_about` took several members in one call; `oml_shapes` and `oml_about`
  were issued together before W1; each gate pair, and the final readback plus
  gates, were issued together.

## Deviations and findings

1. **R2 skipped discovery.** It went straight to SPARQL without
   `oml_search`/`oml_about` for `component:Port`. The answer was right, but the
   skill's retrieval sequence was not fully followed.
2. **R1 casing changed.** R1's final answer changed the capitalisation of the
   component descriptions (e.g. "Wildfire detection payload" for the model's
   "Wildfire Detection Payload", line 13). A small fidelity slip when summarising
   tool output.
3. **Extra skill loaded.** The agent also read a user-level Codex plugin skill
   (`using-superpowers`) that is not part of this repository (line 5). It did not
   change the OML workflow.
4. **Empty problems list.** For W3, `oml_validate` reported `errors: 1` but an
   empty `problems` array. The earlier `oml_shapes` result was needed to name the
   violated rule (exactly one owner).
5. **The skill's core rules held.** Shape-grounded predicates, atomic updates,
   annotation handling, and batched `only: true` gates all worked in practice.
   The final model contains only the two intended ports.
