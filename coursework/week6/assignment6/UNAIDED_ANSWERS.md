# Assignment 6 — Unaided Answers (Method A)

Written by the student from a manual reading of
`src/model/oml/fireforce6.github.io/mission-control/system-analysis/connections.oml`.
Line numbers refer to that file.

## Q1 – Connection Direction and Transferred Items

After reviewing the connections.oml file, I found two connections with incorrect port directions:

- Conn_FireSatCmd_to_Platform (line 85): The source is FireSat.Command_In (line 86). However, this port is defined as In on line 14, while the source port should be Out.
- Conn_Platform_to_FireSatTelem (line 109): The destination is FireSat.Telemetry_Out (line 111). This port is defined as Out on line 19, while the destination port should be In.

I also checked all nine connections and found that each connection includes a component:transfers statement. Therefore, there are no connections with missing transferred items.

## Q2 – Unconnected Ports

I identified four ports that are defined in the model but are not used in any of the nine connections.

| Port name | Definition lines | Port ownership | Direction |
| --- | --- | --- | --- |
| DetectorArray.Image_Out | 207–211 | portOf DetectorArray (210) | Out (211) |
| ReadoutElectronics.Image_Out | 221–225 | portOf ReadoutElectronics (224) | Out (225) |
| ReadoutElectronics.Image_In | 214–218 | portOf ReadoutElectronics (217) | In (218) |
| Propulsion.Command_In | 69–71 | Owned by PropulsionSegment using hasPort (65) | In (71) |

I searched for each of these four ports within the connection definitions. None of them appeared in a from or to statement. Therefore, these four ports are currently unconnected.

## Q3 – Port Ownership

I checked the ownership of all 20 ports and found that:

- 3 ports are associated with their components using portOf (lines 210, 217, and 224).
- 17 ports are associated with their components using hasPort.

Therefore, all 20 ports have an owner, and there are no ports without component ownership.

I excluded lines 228–238 from this analysis because they contain the two additional ports introduced in Assignment 6, which are outside the scope of Week 5.

## Student declaration

I had already seen the agent's results before preparing my answers. I then manually reviewed the connections.oml file to check the results. I also used an AI assistant to review my answers and identify some corrections, particularly the total number of connections (9 instead of 21) and the exclusion of the two ports added in Assignment 6. After that, I manually checked the relevant lines again.
