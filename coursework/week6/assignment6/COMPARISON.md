# Assignment 6 — Three-Way Answer Comparison

Three Week 5 questions were answered three ways, all against the Week 5 baseline
model (before the Assignment 6 writes):

- **A — unaided:** the student's manual reading of `connections.oml`
  ([`UNAIDED_ANSWERS.md`](UNAIDED_ANSWERS.md), including the student's
  declaration of how the answers were prepared).
- **B — source-grounded agent:** a fresh read-only Codex session with the OML
  MCP server and the `oml-mcp` skill
  ([input](runs/B_input.txt), [raw log](runs/B.jsonl), [answer](runs/B_last.md)).
- **C — the student's Week 5 SPARQL queries**, run verbatim
  ([`QUERY_RESULTS.md`](QUERY_RESULTS.md), [raw log](runs/C.jsonl)).

## Summary

| Question | A: unaided | B: MCP agent | C: Week 5 query | Agreement |
| --- | --- | --- | --- | --- |
| Q1 — Connections lacking an output source, input target, or transferred item | 2 direction violations, no missing items | 2 direction violations, no missing items | **0 rows** | A = B. C is wrong. |
| Q2 — Owned, directed ports not used by any connection | 4 ports | 4 ports | 4 ports | All agree. |
| Q3 — Ports with no owner | None (3 `portOf` + 17 `hasPort` = 20 ports) | None (20 ports, each with one owner) | 0 rows | All agree. |

## Q1 — Connection conformance

- **A** found `Conn_FireSatCmd_to_Platform`, whose source `FireSat.Command_In` is
  declared `"In"`, and `Conn_Platform_to_FireSatTelem`, whose target
  `FireSat.Telemetry_Out` is declared `"Out"`. All nine connections have a
  `component:transfers` item.
- **B** returned the same two connections with the same port directions and
  confirmed that all nine connections have a source, a target, and a
  transferred item (`runs/B.jsonl`, SPARQL results on lines 16–18).
- **C** returned zero rows.

**Which is right:** A and B. The Week 5 query is defective. When its branches
are run on their own, or when `?Connection` is bound inside each UNION branch,
it returns exactly the same two violations (C1a, C1b, C1d in
[`QUERY_RESULTS.md`](QUERY_RESULTS.md)). The zero result came from SPARQL
evaluating each UNION branch before `?Connection` was bound. It was not a clean
model.

## Q2 — Unconnected owned and directed ports

All three methods return the same four ports:

| Port | Owner | Direction |
| --- | --- | --- |
| `DetectorArray.Image_Out` | `DetectorArray` | Out |
| `Propulsion.Command_In` | `PropulsionSegment` | In |
| `ReadoutElectronics.Image_In` | `ReadoutElectronics` | In |
| `ReadoutElectronics.Image_Out` | `ReadoutElectronics` | Out |

B additionally checked that each port has exactly one distinct owner and one
direction, which the Week 5 query does not test. The answer did not change.

## Q3 — Ports without an owner

All three methods find none. A counted 3 ports owned through `portOf` and 17
through the inverse `hasPort`, covering all 20 ports. B and C query only
`component:portOf`. They still see ports declared through `hasPort` because the
vocabulary defines `hasPort` as `owl:inverseOf` `portOf`, so the inverse
ownership is inferred.

## Accuracy conclusion

- The manual reading and the agent agreed on all three questions.
- The Week 5 query was wrong on Q1, and wrong in the most misleading way: an
  empty result that looks like a clean model.
- B was most useful exactly there. It returned each connection's actual endpoint
  directions instead of a yes/no filter, which made the disagreement visible.
- Small diagnostic queries (C1a–C1d) then located the defect in the query rather
  than in the model.
- Lesson: an empty analysis result should be tested before it is trusted.
