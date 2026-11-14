# Week 5 — Interface Analysis Dashboard

## Reusable analysis template

`src/method/md/www.modelware.io/sierra/system-analysis/interface-analysis.md`
defines one compose template and is invoked by both:

- `System Analysis/Interface Analysis.md` for the full system-analysis bundle.
- `System Analysis/Camera Review.md` for a camera-interface review context.

This satisfies the requirement to reuse the same template in two contexts.

## Five queries and three view types

1. **Conformance table** — flags a connection without an output source, input
   target, or transferred item. Current result: zero violations.
2. **Near-miss table** — lists owned, directed ports not yet connected. Current
   result: four review items: `DetectorArray.Image_Out`,
   `Propulsion.Command_In`, `ReadoutElectronics.Image_In`, and
   `ReadoutElectronics.Image_Out`.
3. **Orphan table** — lists ports without an owner. Current result: zero.
4. **Coverage matrix** — counts directed component-to-component connections and
   explicitly includes zero-valued cells. Current rendered matrix: 10 by 10.
5. **CONSTRUCT graph** — collapses ports into a view-only `transfersTo` edge
   between component owners. Current result: nine graph edges.

The dashboard therefore uses table, matrix, and graph views. Every section
states its Question, Evidence, and Interpretation, including caveats that empty
results and inferred flow edges are not physical verification.

## Scripted computation

The JavaScript block queries every port, groups rows by port to avoid duplicate
counting, and computes the number that are exactly-one-owned,
exactly-one-directed, and connected. From the rendered query data, 16 of 20
ports are ready by this design-completeness definition (80.0%).

## Verification

- `oml lint`: 41 files checked, no errors.
- `oml validate`: 30 SHACL targets scanned, no violations.
- `oml reason`: 36 ontology files reasoned successfully.
- `oml render`: 548 Markdown files rendered.
- All five generated dashboard block files report `status: ok`.

The rendered pages are under `build/web/Fire Force VI/Mission Control/System Analysis/`.
