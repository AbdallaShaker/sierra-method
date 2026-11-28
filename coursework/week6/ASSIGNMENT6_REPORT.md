# Week 6 Assignment 6 Report

## Submission identity

- Fork: https://github.com/AbdallaShaker/sierra-method
- Assignment branch: `week6-assignment6`
- Final Assignment 6 commit: supplied in `SUBMISSION.md` and the final handoff
  after the submission package is committed

This package contains Assignment 6 only. Project 4 is a separate later task and
is archived outside this submission.

## Environment and workspace

OML CLI and OML Code were both verified at version 0.26.8. The baseline model
passed lint over 41 OML files, SHACL validation over 30 targets, and OWL
reasoning over 36 ontology files. The exact environment record is in
[`environment.md`](environment.md).

A real `oml_workspace` call returned the Assignment 6 worktree and these roots:

- `http://opencaesar.io/diagram`
- `http://opencaesar.io/oml`
- `http://www.w3.org/2003/11/swrlb`
- `https://fireforce6.github.io/mission-control/bundle`
- `https://fireforce6.github.io/mission-control/codegen/configs`

Evidence: [workspace roots](assignment6/workspace-roots.txt) and
[genuine VS Code screenshot](assignment6/screenshots/workspace.png).

## Three Week 5 questions

### 1. Do all connections obey source/target direction conventions?

No. Two connections are nonconformant:

- `Conn_FireSatCmd_to_Platform` uses an `In` source port.
- `Conn_Platform_to_FireSatTelem` uses an `Out` target port.

The current draft and direct MCP endpoint query agree. The original Week 5
combined UNION/BIND query returns zero, but its separated source and target
branches each return one violation. This is a query defect, not a clean model.

### 2. Which owned, directed ports are not connection endpoints?

Four ports:

- `DetectorArray.Image_Out`
- `Propulsion.Command_In`
- `ReadoutElectronics.Image_In`
- `ReadoutElectronics.Image_Out`

The draft, MCP query, and Week 5 SPARQL result agree exactly.

### 3. Which ports have no owner?

None. The available methods agree. Ownership may be asserted through either
`portOf` or inverse `hasPort`.

The complete comparison and raw results are in
[`COMPARISON.md`](assignment6/COMPARISON.md),
[`UNAIDED_ANSWERS.md`](assignment6/UNAIDED_ANSWERS.md), and
[`QUERY_RESULTS.md`](assignment6/QUERY_RESULTS.md).

The source-grounded answers were captured in a separate fresh, read-only
process. Its exact input, raw event stream, and final answer are
[`COMPARISON_AGENT_INPUT.md`](assignment6/COMPARISON_AGENT_INPUT.md),
[`COMPARISON_AGENT_CHAT_LOG.jsonl`](assignment6/COMPARISON_AGENT_CHAT_LOG.jsonl),
and
[`COMPARISON_AGENT_LAST_MESSAGE.md`](assignment6/COMPARISON_AGENT_LAST_MESSAGE.md).

The student's genuinely unaided answers must be written or confirmed by the
student in `UNAIDED_ANSWERS.md`. This report does not claim that requirement is
complete until the student declaration is filled in.

## Agent exercise

The frozen exercise used two read prompts and three write prompts. The valid
writes added:

- `CameraDataInterface.Status_Out`: owner `CameraDataInterface`, direction
  `Out`, camera health/status purpose.
- `PayloadProcessor.CameraStatus_In`: owner `PayloadProcessor`, direction
  `In`, status-receive purpose.

The deliberate W3 test created `PayloadProcessor.Orphan_Test` without an
owner. The update completed and OWL reasoning remained consistent, but SHACL
validation failed the `InterfacePortShape` exactly-one-owner rule. The invalid port was
removed through MCP. Final validation and reasoning passed, and the final model
diff contains only the two accepted ports.

The exact input is [`ASSIGNMENT_AGENT_INPUT.md`](assignment6/ASSIGNMENT_AGENT_INPUT.md),
the authentic raw event stream is
[`AGENT_CHAT_LOG.jsonl`](assignment6/AGENT_CHAT_LOG.jsonl), and the process final
answer is [`AGENT_LAST_MESSAGE.md`](assignment6/AGENT_LAST_MESSAGE.md). The detailed assessment
of search order, batching, shape discovery, atomic updates, annotation handling,
and verification is in
[`SKILL_OBSERVATIONS.md`](assignment6/SKILL_OBSERVATIONS.md).

The fresh MCP process reported 522 transient unresolved-reference lint
diagnostics during its update calls. They are preserved rather than hidden.
They did not persist in the independent final CLI lint run, which passed all 41
files after the server was restarted.

## Reflection

The most important lesson is that a zero-row query is not automatically proof
that the model is correct. Small diagnostic queries exposed two real connection
violations hidden by the original combined query. The exercise also showed that
lint, SHACL, and OWL reasoning answer different questions: the ownerless port
was syntactically valid and logically consistent, yet incomplete under the
method's closed-world SHACL rule. Shape-first MCP updates made that distinction
repeatable and reduced the risk of unsupported model edits.

