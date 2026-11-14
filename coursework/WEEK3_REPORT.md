# Week 3 — Reasoning Experiments

The experiments are repeatable with `./coursework/run-week3.ps1`. The script
saves the exact source bytes, applies one controlled ontology change at a time,
runs the reasoner, captures the command output and source diff, and restores the
model in a `finally` block.

| Experiment | Change | Observed result | Lesson |
|---|---|---|---|
| 01 baseline | No experimental change | Consistent | Establish a clean control before changing semantics. |
| 02 irreflexivity | Made containment irreflexive and asserted FireSat contains itself | Inconsistent | An irreflexive relation rejects self-containment. |
| 03a disjoint | Classified ElectricalPower as both Energy and Signal | Inconsistent | Bundle closure activates the disjointness axiom. |
| 03b without closure | Repeated 03a after excluding the component vocabulary from the bundle | Consistent | Axiom visibility depends on the reasoning closure. |
| 04 domain | Gave Payload a mass assertion | Consistent; Payload inferred as PhysicalPart | Property domains can classify individuals. |
| 05a functional, UNA | Assigned two mass values to one component | Inconsistent | With unique names/values, a functional property cannot have conflicting values. |
| 05b functional, no UNA | Repeated with `-u false` | Consistent | Reasoner assumptions change the consequence of identity/value collisions. |
| 06a compatible domains | Added compatible domains to priority | Consistent | Multiple compatible domains act as an intersection of classifications. |
| 06b disjoint domains | Set priority domains to Port and Component | Inconsistent | A subject is inferred into both disjoint concepts. |
| 07a specialization | Defined CriticalRequirement as a subclass with High priority | Consistent | Necessary conditions constrain members but do not classify every matching instance. |
| 07b definition | Changed the subclass to an equivalence definition | Consistent; matching requirements classified | Necessary-and-sufficient definitions enable reverse classification. |
| 08 rule | Added a power-dependency rule over connection endpoints and Energy | Consistent; dependent components inferred | Rules can derive view-useful relations from asserted architecture. |

Evidence for every run is under `coursework/evidence/week3/<experiment>/` as
`output.txt` and `source.diff`. Generated OWL is intentionally ignored because
the script recreates it deterministically.

Final-model checks after all experiments: 41 OML files linted, 30 SHACL targets
validated, and 36 ontology files reasoned successfully.
