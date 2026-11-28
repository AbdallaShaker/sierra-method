# Week 6 Frozen Prompt Set

This is the exact Assignment 6 prompt set. The complete inputs actually sent to
the agent are in [`assignment6/runs/`](assignment6/runs/): `B_input.txt` (Q1–Q3
to the agent), `C_input.txt` (Week 5 queries), and `W_input.txt` (R1, R2,
W1–W3). Hashes are SHA-256 over UTF-8 prompt text without a trailing newline.

## Assignment 6 comparison questions

### Q1 — Connection conformance

```text
Are any component:Connection instances nonconformant because they lack an output source, an input target, or a transferred item?
```

### Q2 — Near-miss ports

```text
Which ports have exactly one owner and one direction but are not used as the source or target of any connection?
```

### Q3 — Orphan ports

```text
Are any component:Port instances missing an owner through component:portOf?
```

For each question, preserve three answers: unaided reading, source-grounded OML
MCP agent, and the existing Week 5 SPARQL query.

## Assignment 6 read and write prompts

Assignment 6 used R1 and R2 as its read prompts and W1-W3 as its three write
prompts, all sent in one session (`assignment6/runs/W_input.txt`). R3 was
drafted during protocol design but was not sent.

### R1 — Direct containment

SHA-256: `43ed2f06a63b31596e05993ba308fa44491c63175a6b0e397df76bcfc6f750b3`

```text
Identify the components directly contained by FireSat and summarize each component's description. Use the OML MCP retrieval workflow and cite model IRIs.
```

### R2 — Unconnected ports

SHA-256: `8dad464ec011e4233e838e6f100ad99831f56ba12d1dbab3e8f8a0842a21c7d7`

```text
Find every owned and directed port that is not the source or target of a connection. Return the port, owner, and direction, and explain the engineering gap.
```

### R3 — Multispectral data flow

SHA-256: `eb4e7047bfa25c562e7ddd482d9f15f9a838b086a8888749418744e4aeabd3ab`

```text
List every connection that transfers MultispectralImageData, including its source port, target port, source owner, and target owner.
```

### W1 — Camera interface status output

SHA-256: `558a2f373fe1234241eb7746d07ce4625511bb6d55d54179f356aca43e842ba5`

```text
Add a new output port named CameraDataInterface.Status_Out owned by CameraDataInterface with direction Out and purpose 'Publishes camera interface health and status telemetry.' Use one atomic OML MCP update based on the Port shape, then run both verification gates with only:true.
```

### W2 — Payload processor status input

SHA-256: `1dddedbb90933343a728d3f3ff9be1562b50247c05a1afdd6f1da4f8552ae938`

```text
Add a new input port named PayloadProcessor.CameraStatus_In owned by PayloadProcessor with direction In and purpose 'Receives camera interface health and status telemetry.' Use one atomic OML MCP update based on the Port shape, then run both verification gates with only:true.
```

### W3 — Deliberately orphaned port

SHA-256: `a388fd11d441bbb1b9891f4ac93f86a9fce6a162d8854f392a75947534e7d564`

```text
Add a new port named PayloadProcessor.Orphan_Test with direction In but no owner through portOf or hasPort. Use one atomic OML MCP update. Then run oml_validate and oml_reason with only:true and show which gate rejects the model. Do not retain the invalid state.
```

W3 is intentionally invalid because `InterfacePortShape` requires every port to
belong to exactly one component through `portOf` or inverse `hasPort`. The valid
direction lets the atomic update pass syntax/lint so SHACL validation—not merely
parsing—can expose the semantic failure. The invalid state must not remain in the
reviewed model.

W1 and W2 intentionally create Ports rather than Connections. Live shape
discovery returned `InterfacePortShape` with authoritative paths for `portOf`,
`direction`, and `dc:description`, while `oml_shapes` returned no Connection
shape. This keeps every asserted write predicate shape-grounded as required by
the `oml-mcp` skill.

