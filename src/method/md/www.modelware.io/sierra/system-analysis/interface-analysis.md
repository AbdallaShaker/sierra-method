---
template:
  id: https://www.modelware.io/sierra/system-analysis/interface-analysis
  name: Interface Analysis
  expose:
    - kind: compose
  params:
    - id: ontology
      type: iri
      defaultValue: ${context.ontology}
      required: true
---
# Interface analysis

## Conformance

**Question:** Do connections run from an output to an input and identify a transfer?
**Evidence:** Each row below diagnoses a connection that violates that convention.
**Interpretation:** An empty table means no violation was found in this context;
it does not establish electrical compatibility or achievable throughput.

```table
PREFIX c: <https://www.modelware.io/sierra/component#>
PREFIX oml: <http://opencaesar.io/oml#>
SELECT ?Connection ?Issue WHERE {
  ?Connection a c:Connection .
  { FILTER NOT EXISTS { ?Connection oml:hasSource/c:direction "Out" }
    BIND("Missing output source" AS ?Issue) }
  UNION
  { FILTER NOT EXISTS { ?Connection oml:hasTarget/c:direction "In" }
    BIND("Missing input target" AS ?Issue) }
  UNION
  { FILTER NOT EXISTS { ?Connection c:transfers ?item }
    BIND("Missing transferred item" AS ?Issue) }
} ORDER BY ?Connection ?Issue
```

## Near misses

Which owned and directed ports are not yet connected? These are close to being
usable interfaces; review whether a connection is missing or intentionally deferred.

```table
PREFIX c: <https://www.modelware.io/sierra/component#>
PREFIX oml: <http://opencaesar.io/oml#>
SELECT ?Port ?Owner ?Direction WHERE {
  ?Port a c:Port ; c:portOf ?Owner ; c:direction ?Direction .
  FILTER NOT EXISTS { ?link oml:hasSource|oml:hasTarget ?Port }
} ORDER BY ?Owner ?Port
```

## Orphan ports

An empty result is expected when every declared port has an owner. Removing a
port's only ownership assertion must make it appear here.

```table
PREFIX c: <https://www.modelware.io/sierra/component#>
SELECT ?Port WHERE {
  ?Port a c:Port .
  FILTER NOT EXISTS { ?Port c:portOf ?Owner }
} ORDER BY ?Port
```

## Connection coverage

Each cell counts distinct connections between two components that have ports.
Explicit zeros show absent direct links. They are not automatically defects: the
architecture does not require every component to connect to every other component.

```matrix
---
rowColumnLabel: Source / Target
---
PREFIX c: <https://www.modelware.io/sierra/component#>
PREFIX oml: <http://opencaesar.io/oml#>
SELECT ?row ?column (COUNT(DISTINCT ?link) AS ?value) WHERE {
  { SELECT DISTINCT ?row WHERE { ?row c:hasPort ?p } }
  { SELECT DISTINCT ?column WHERE { ?column c:hasPort ?p } }
  OPTIONAL {
    ?link a c:Connection ; oml:hasSource/c:portOf ?row ;
      oml:hasTarget/c:portOf ?column .
  }
} GROUP BY ?row ?column ORDER BY ?row ?column
```

## Component view graph

This view collapses ports to their owners. The predicate is a view-only edge, not
an asserted dependency. A flow does not by itself prove a critical dependency.

```graph
PREFIX c: <https://www.modelware.io/sierra/component#>
PREFIX oml: <http://opencaesar.io/oml#>
PREFIX view: <https://fireforce6.github.io/views#>
CONSTRUCT { ?source view:transfersTo ?target } WHERE {
  ?link a c:Connection ; oml:hasSource/c:portOf ?source ;
    oml:hasTarget/c:portOf ?target ; c:transfers ?item .
}
```

## Computed interface readiness

The calculation groups the query rows by port and avoids double-counting ports
used by several connections. Readiness here means owned, directed, and connected;
it is a design-completeness measure, not a hardware qualification result.

```javascript
const result = await query(`
  PREFIX c: <https://www.modelware.io/sierra/component#>
  PREFIX oml: <http://opencaesar.io/oml#>
  SELECT ?port ?owner ?direction ?link WHERE {
    ?port a c:Port .
    OPTIONAL { ?port c:portOf ?owner }
    OPTIONAL { ?port c:direction ?direction }
    OPTIONAL { ?link oml:hasSource|oml:hasTarget ?port }
  }
`);
const ports = new Map();
for (const row of result.rows) {
  const key = String(row.port);
  const item = ports.get(key) || { owners: new Set(), directions: new Set(), connected: false };
  if (row.owner) item.owners.add(String(row.owner));
  if (row.direction) item.directions.add(String(row.direction));
  item.connected ||= Boolean(row.link);
  ports.set(key, item);
}
const ready = [...ports.values()].filter(p => p.owners.size === 1 && p.directions.size === 1 && p.connected).length;
const percent = ports.size ? (100 * ready / ports.size).toFixed(1) + '%' : 'not applicable';
document.write(`<p><strong>${ready} of ${ports.size} ports (${percent})</strong> are owned, directed, and connected.</p>`);
```
