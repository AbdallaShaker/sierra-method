# Assignment 6 — Three-Way Answer Comparison

## Summary

| Question | A: unaided | B: source-grounded MCP agent | C: original Week 5 query | Finding |
| --- | --- | --- | --- | --- |
| Connection conformance | Two direction violations | Two direction violations | Zero violations | A and B agree; C is incorrect because the combined query masks two branch results. |
| Unconnected owned/directed ports | Four ports | Four ports | Four ports | All three agree exactly. |
| Ports missing owners | None | None | None | All three agree. |

## Q1 — Connection conformance

The unaided answer and the MCP-grounded endpoint query agree that two connections
are nonconformant:

- `Conn_FireSatCmd_to_Platform` uses an `In` port as its source.
- `Conn_Platform_to_FireSatTelem` uses an `Out` port as its target.

The original Week 5 conformance query returns zero rows. That answer is not
supported by the endpoint data. Each of its three branches was executed
separately: the source and target branches each return one violation, while the
missing-item branch correctly returns none. The combined query therefore needs a
Module 5 analysis fix. The correct engineering answer is two violations.

## Q2 — Near-miss ports

All three methods return the same four ports:

1. `DetectorArray.Image_Out`
2. `Propulsion.Command_In`
3. `ReadoutElectronics.Image_In`
4. `ReadoutElectronics.Image_Out`

The exact agreement supports both the manual reading and the Week 5 near-miss
query.

## Q3 — Orphan ports

All three methods find no port without an owner. The MCP inspection also confirms
that `hasPort` reverses to `portOf`, so ownership asserted from a component is
visible to the orphan query.

## Accuracy conclusion

The source-grounded MCP route was most useful where methods disagreed: it exposed
the actual endpoint directions and enabled smaller diagnostic queries. The
exercise also demonstrates why an empty dashboard result must be tested rather
than automatically interpreted as a clean model.

