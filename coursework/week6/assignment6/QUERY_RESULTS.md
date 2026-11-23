# Assignment 6 — Week 5 Query Results

All queries were executed through the live `@oml/mcp` `oml_sparql` tool with
context `https://fireforce6.github.io/mission-control/bundle`.

## Q1 — Original Week 5 conformance query

Source: `src/method/md/www.modelware.io/sierra/system-analysis/interface-analysis.md`

The original query combines three `FILTER NOT EXISTS` branches with `UNION` and
uses `BIND` to label the issue.

```json
{"kind":"select","prefixes":{},"items":[],"total":0,"truncated":false}
```

### Diagnostic queries

A direct endpoint query returned two direction violations:

```json
{
  "items": [
    {
      "Connection": "connections:Conn_FireSatCmd_to_Platform",
      "SourceDirection": "In",
      "TargetDirection": "In",
      "Item": "connections:CommandSignal"
    },
    {
      "Connection": "connections:Conn_Platform_to_FireSatTelem",
      "SourceDirection": "Out",
      "TargetDirection": "Out",
      "Item": "connections:TelemetrySignal"
    }
  ],
  "total": 2,
  "truncated": false
}
```

Running the original branches separately confirmed:

- Missing output source: `Conn_FireSatCmd_to_Platform` (`total: 1`)
- Missing input target: `Conn_Platform_to_FireSatTelem` (`total: 1`)
- Missing transferred item: no results (`total: 0`)

This proves that the zero-row original result is a defect in the combined Week 5
query formulation or its evaluation, not evidence that all connections conform.

## Q2 — Original Week 5 near-miss query

```json
{
  "items": [
    {
      "Port": "connections:DetectorArray.Image_Out",
      "Owner": "components:DetectorArray",
      "Direction": "Out"
    },
    {
      "Port": "connections:Propulsion.Command_In",
      "Owner": "components:PropulsionSegment",
      "Direction": "In"
    },
    {
      "Port": "connections:ReadoutElectronics.Image_In",
      "Owner": "components:ReadoutElectronics",
      "Direction": "In"
    },
    {
      "Port": "connections:ReadoutElectronics.Image_Out",
      "Owner": "components:ReadoutElectronics",
      "Direction": "Out"
    }
  ],
  "total": 4,
  "truncated": false
}
```

## Q3 — Original Week 5 orphan query

```json
{"kind":"select","prefixes":{},"items":[],"total":0,"truncated":false}
```

The empty result means every port has an owner through `component:portOf`,
including ownership inferred from the inverse `component:hasPort` relation.

