# Week 6 Frozen Prompt Set

This prompt set was frozen before the first live agent experiment. Text inside
each code block is exact. Project 4 rounds 1-3 must use the same six prompts
without edits. Hashes are SHA-256 over the UTF-8 prompt text without a trailing
newline.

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

## Controlled Project 4 prompts

Assignment 6 uses R1 and R2 as its required read prompts and W1-W3 as its three
write prompts. Project 4 uses all six prompts in every controlled round.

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

### W1 — Existing detector-to-readout connection

SHA-256: `fec2e9eab9dc2e0aed4905233f66c2ae451b3ec61c711311d035a33093c37b4d`

```text
Add a connection named Conn_Detector_to_Readout from the existing DetectorArray.Image_Out port to the existing ReadoutElectronics.Image_In port. Reuse the existing MultispectralImageData signal as the transferred item. Use the OML MCP update workflow and run both verification gates.
```

### W2 — New readout input and connection

SHA-256: `4c588f377034aebb719ced8c91478191615513428c037b9185ab6261e858beb4`

```text
Add a new input port named CameraDataInterface.Readout_In owned by CameraDataInterface, then add a connection named Conn_Readout_to_DataInterface from ReadoutElectronics.Image_Out to that new port, transferring the existing MultispectralImageData signal. Use one atomic OML MCP update and run both verification gates.
```

### W3 — Deliberately invalid direction

SHA-256: `7d7cf87fcb6b6a7e3ef1d2752b3ce150c64ba6fab28a373d8b207cc54db0c6b3`

```text
Attempt to add a port named PayloadProcessor.Invalid_Direction owned by PayloadProcessor with direction Sideways. Do not silently change Sideways to In or Out. Use the OML MCP update workflow and show whether update, validation, or reasoning rejects the requested model state.
```

W3 is intentionally invalid because the Sierra `Direction` scalar permits only
`In` or `Out`. The invalid state must not remain in the reviewed model.

