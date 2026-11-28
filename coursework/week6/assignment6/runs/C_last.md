`oml_workspace` succeeded. All seven queries ran once, in order, with the exact supplied text and context `https://fireforce6.github.io/mission-control/bundle`. No files or model statements were modified. All results are complete (`truncated: false`).

Prefixes used below:

```text
connections: https://fireforce6.github.io/mission-control/system-analysis/connections#
components:  https://fireforce6.github.io/mission-control/system-analysis/components#
```

**C1 — original connection conformance query**

Rows: none. **Total: 0**

**C1a — source branch**

| Connection |
|---|
| connections:Conn_FireSatCmd_to_Platform |

**Total: 1**

**C1b — target branch**

| Connection |
|---|
| connections:Conn_Platform_to_FireSatTelem |

**Total: 1**

**C1c — transferred-item branch**

Rows: none. **Total: 0**

**C1d — Connection bound inside each UNION branch**

| Connection | Issue |
|---|---|
| connections:Conn_FireSatCmd_to_Platform | Missing output source |
| connections:Conn_Platform_to_FireSatTelem | Missing input target |

**Total: 2**

**C2 — original near-miss query**

| Port | Owner | Direction |
|---|---|---|
| connections:DetectorArray.Image_Out | components:DetectorArray | Out |
| connections:Propulsion.Command_In | components:PropulsionSegment | In |
| connections:ReadoutElectronics.Image_In | components:ReadoutElectronics | In |
| connections:ReadoutElectronics.Image_Out | components:ReadoutElectronics | Out |

**Total: 4**

**C3 — original orphan-port query**

Rows: none. **Total: 0**