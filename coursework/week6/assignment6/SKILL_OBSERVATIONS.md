# Assignment 6 — OML MCP Skill Observations

## Retrieval

- R1 followed `oml_search -> oml_about`. The first `oml_about` result already
  exposed direct containment, and one batched `oml_about` returned all three
  descriptions. Stopping there avoided unnecessary SPARQL.
- R2 followed the full `oml_search -> oml_about -> oml_members -> oml_sparql`
  sequence and returned four review ports.
- Independent members were inspected in batched `oml_about` calls rather than
  loops.
- Results were not repeated unless a model update could have changed them.

## Shape discovery and updates

- `oml_shapes(component:Port)` was called before creating Ports. It exposed the
  exact paths for owner, direction, and purpose plus two SPARQL rules.
- The protocol originally proposed Connection writes, but no Connection shape
  existed. The prompts were corrected before the first write rather than
  inventing source, target, or transfer predicates.
- W1 used one atomic update with `addAnnotation` for `dc:description` and
  succeeded without an annotation/assertion retry.
- W2 also used one atomic update without correction.
- W3 used one atomic update and deliberately omitted the shape-required owner.
  It passed lint, which allowed the experiment to test the semantic gates.

## Verification gates

- After every successful valid write, `oml_validate` and `oml_reason` were run
  with `only: true`; reasoning also used `explanation: false`.
- W3 produced the expected contrast: SHACL validation failed with one error,
  while OWL reasoning reported `consistent`.
- After cleanup, the same two gates were batched again and both passed.

## Repetition and batching

- Necessary repetition: cleanup used a preview and then an applied removal, and
  one final gate pair ran after removing the deliberately invalid Port.
- Avoided repetition: Port search, Port shape discovery, and PayloadProcessor
  inspection were not repeated for W3.
- Good batching: related member inspection and every independent validation /
  reasoning pair were batched.

## Findings about the skill and tools

1. The skill correctly prevented unsupported Connection writes when
   `oml_shapes` returned no Connection shape.
2. The skill's explicit annotation guidance was effective: both accepted writes
   used `addAnnotation` for `dc:description` on the first attempt.
3. `oml_validate` reported `errors: 1` for W3 but returned an empty `problems`
   array. The earlier shape result was therefore necessary to name the violated
   exactly-one-owner rule.
4. SHACL and OWL serve different purposes: the orphan Port violates the method's
   closed-world completeness rule without making the ontology logically
   inconsistent.
5. The MCP update responses reported 522 unresolved-reference lint diagnostics
   during this process. Independent final CLI lint passed after a server restart,
   so the discrepancy is preserved as a transient tool/server finding rather
   than silently discarded.

