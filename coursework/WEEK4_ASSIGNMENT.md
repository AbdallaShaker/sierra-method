# Week 4 — Guided Interface-Port Authoring

## Authoring page

The reusable compose template is:

`src/method/md/www.modelware.io/sierra/system-analysis/interface-ports.md`

The Fire Force invocation is:

`src/model/md/Fire Force VI/Mission Control/System Analysis/Interface Ports.md`

The page guides a user from the `Component.Port_Name` pattern through a
table editor for `component:Port`. It exposes owner, direction, and purpose,
while a read-only connection table gives local architectural context.

## Shape and useful validation

The editor enforces three modeling rules:

1. Each port has exactly one direction (`In` or `Out`).
2. The `_In` or `_Out` suffix agrees with that direction.
3. Each port has exactly one owner, recognizing either direct `portOf` or the
   inverse `hasPort` modeling style already used by Sierra.

These checks validate model completeness and naming consistency only; they do
not claim electrical compatibility, bandwidth, or hardware verification.

## End-to-end authoring result

The CSV editor workflow created and accepted three instances:

- `DetectorArray.Image_Out`
- `ReadoutElectronics.Image_In`
- `ReadoutElectronics.Image_Out`

The table now contains 20 ports. The source representation is in
`connections.oml`; the reproducible import data is `coursework/interface-ports.csv`.
After correcting the CSV-generated description assertions to OML annotations,
the complete workspace passes lint and all 30 SHACL targets.
