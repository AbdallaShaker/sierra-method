# Assignment 6 — Unaided Answer Worksheet

**Student completion required.** The text below was prepared as a draft during
the assignment workflow; it must not be represented as the student's unaided
work. The student must replace or independently confirm each answer and add the
declaration at the end in their own words.

## Q1 — Connection conformance

I expect two nonconformant connections:

1. `Conn_FireSatCmd_to_Platform` starts at `FireSat.Command_In`, whose direction
   is `In`, so it does not have an output source.
2. `Conn_Platform_to_FireSatTelem` ends at `FireSat.Telemetry_Out`, whose
   direction is `Out`, so it does not have an input target.

Every connection appears to declare a transferred item, so I do not expect a
missing-item violation.

## Q2 — Near-miss ports

I expect four owned and directed ports to be unconnected:

- `DetectorArray.Image_Out` — owner `DetectorArray`, direction `Out`
- `Propulsion.Command_In` — owner `PropulsionSegment`, direction `In`
- `ReadoutElectronics.Image_In` — owner `ReadoutElectronics`, direction `In`
- `ReadoutElectronics.Image_Out` — owner `ReadoutElectronics`, direction `Out`

## Q3 — Orphan ports

I expect no orphan ports. Ports are owned either through the component's
`hasPort` relation, whose reverse is `portOf`, or through an explicit `portOf`
statement.

## Confidence and limitation

The port-gap and orphan answers are high confidence because the relevant list
is small. The conformance answer is a deliberate manual interpretation of the
declared directions; inference or query scoping could cause the executable
analysis to differ, which is exactly what the Assignment 6 comparison tests.

## Student declaration

Replace this line with your own declaration after answering independently:

`PENDING — I independently answered Q1-Q3 before consulting the MCP and SPARQL results.`

