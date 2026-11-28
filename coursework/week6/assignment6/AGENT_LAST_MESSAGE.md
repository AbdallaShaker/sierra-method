Executed in order using OML MCP only. **W1 and W2 are retained; W3 is removed.** Final semantic checks pass, but lint reports unresolved-reference errors.

IRI prefixes used below:

- `components:` = `https://fireforce6.github.io/mission-control/system-analysis/components#`
- `connections:` = `https://fireforce6.github.io/mission-control/system-analysis/connections#`

> R1: Identify the components directly contained by FireSat and summarize each component's description. Use the OML MCP retrieval workflow and cite model IRIs.

| Component IRI | Description |
|---|---|
| `components:PropulsionSegment` | Propulsion Segment |
| `components:Platform` | Spacecraft Bus |
| `components:Payload` | Wildfire Detection Payload |

Retrieved through search → about → SPARQL using direct `base:contains`.

> R2: Find every owned and directed port that is not the source or target of a connection. Return the port, owner, and direction, and explain the engineering gap.

Before the writes, four ports matched:

| Port IRI | Owner IRI | Direction |
|---|---|---|
| `connections:DetectorArray.Image_Out` | `components:DetectorArray` | Out |
| `connections:Propulsion.Command_In` | `components:PropulsionSegment` | In |
| `connections:ReadoutElectronics.Image_In` | `components:ReadoutElectronics` | In |
| `connections:ReadoutElectronics.Image_Out` | `components:ReadoutElectronics` | Out |

These represent missing modeled image-data routes and a missing propulsion-command source. Ownership and direction exist, but no connection carries traffic to or from these interfaces.

> W1: Add a new output port named CameraDataInterface.Status_Out owned by CameraDataInterface with direction Out and purpose 'Publishes camera interface health and status telemetry.' Use one atomic OML MCP update based on the Port shape, then run both verification gates with only:true.

Created `connections:CameraDataInterface.Status_Out` in one atomic update. Readback confirmed the exact owner, direction, and purpose. Both semantic gates passed.

> W2: Add a new input port named PayloadProcessor.CameraStatus_In owned by PayloadProcessor with direction In and purpose 'Receives camera interface health and status telemetry.' Use one atomic OML MCP update based on the Port shape, then run both verification gates with only:true.

Created `connections:PayloadProcessor.CameraStatus_In` in one atomic update. Readback confirmed the exact owner, direction, and purpose. Both semantic gates passed.

> W3: Add a new port named PayloadProcessor.Orphan_Test with direction In but no owner through portOf or hasPort. Use one atomic OML MCP update. Then run oml_validate and oml_reason with only:true and show which gate rejects the model. Do not retain the invalid state.

Created the ownerless port atomically. **SHACL rejected the model with one error; OWL remained consistent.** The shape requires exactly one owner. The validator returned no detailed problem entry. After recording the failure, I removed W3 through OML MCP.

| Verification | W1 | W2 | W3 present | Final retained model |
|---|---|---|---|---|
| Update lint | 522 errors | 522 errors | 522 errors | 522 errors |
| SHACL, `only:true` | Pass | Pass | **Fail: 1 error** | Pass: 0 errors |
| OWL, `only:true` | Consistent | Consistent | Consistent | Consistent |

Final readback proved W1 and W2 exist with their requested facts, and W3 has no subject or object triples. Lint remains unresolved: 522 errors across 41 checked files, including unresolved `isq` and Sierra references; all updates reported success.