# Assignment 6 — Method C: Week 5 SPARQL Query Results

All queries were executed on 2026-11-28 against the Week 5 baseline model
(before the Assignment 6 writes) by a read-only Codex session that was told to
run each query **verbatim**, once, through the OML MCP `oml_sparql` tool with
context `https://fireforce6.github.io/mission-control/bundle`.

- Exact input: [`runs/C_input.txt`](runs/C_input.txt)
- Raw event stream: [`runs/C.jsonl`](runs/C.jsonl) (query calls on lines 14–26)
- Session's final answer: [`runs/C_last.md`](runs/C_last.md)

Each query string in the log was checked against the input file and matches it
exactly. Every result reported `truncated: false`.

Queries C1, C2, and C3 are the original Week 5 queries from
[`interface-analysis.md`](../../../src/method/md/www.modelware.io/sierra/system-analysis/interface-analysis.md).
C1a–C1d are diagnostic queries added in Week 6 to explain C1.

| Query | Purpose | Total | Rows |
| --- | --- | --- | --- |
| C1 | Original Week 5 conformance query (UNION + BIND) | **0** | — |
| C1a | Source branch on its own | 1 | `Conn_FireSatCmd_to_Platform` |
| C1b | Target branch on its own | 1 | `Conn_Platform_to_FireSatTelem` |
| C1c | Transferred-item branch on its own | 0 | — |
| C1d | C1 with `?Connection` bound inside each branch | **2** | `Conn_FireSatCmd_to_Platform` — Missing output source; `Conn_Platform_to_FireSatTelem` — Missing input target |
| C2 | Original Week 5 near-miss query | 4 | see below |
| C3 | Original Week 5 orphan-port query | 0 | — |

C2 rows:

| Port | Owner | Direction |
| --- | --- | --- |
| `connections:DetectorArray.Image_Out` | `components:DetectorArray` | Out |
| `connections:Propulsion.Command_In` | `components:PropulsionSegment` | In |
| `connections:ReadoutElectronics.Image_In` | `components:ReadoutElectronics` | In |
| `connections:ReadoutElectronics.Image_Out` | `components:ReadoutElectronics` | Out |

## Why the original conformance query returns zero

The Week 5 query binds `?Connection` in the outer group and then places each
`FILTER NOT EXISTS` inside its own UNION sub-group:

```sparql
?Connection a c:Connection .
{ FILTER NOT EXISTS { ?Connection oml:hasSource/c:direction "Out" }
  BIND("Missing output source" AS ?Issue) }
UNION ...
```

SPARQL evaluates each `{ … }` sub-group on its own before joining it with the
outer pattern. Inside a branch, `?Connection` is not bound yet, so
`FILTER NOT EXISTS { ?Connection oml:hasSource/c:direction "Out" }` asks
whether *any* connection has an `Out` source. Some do, so the filter is false
and every branch is empty; the join with the outer pattern then yields zero
rows.

The evidence for this explanation is in the log:

- each branch returns its violation when run as a complete query with
  `?Connection` bound (C1a, C1b);
- moving `?Connection a c:Connection` inside every branch (C1d), with no other
  change, returns exactly the two violations.

The zero from C1 is therefore a query defect, not evidence of a clean model. C1d
is the corrected form of the Week 5 query.
