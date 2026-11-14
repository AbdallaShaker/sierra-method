---
template:
  id: https://www.modelware.io/sierra/system-analysis/interface-ports
  name: Interface Ports
  expose:
    - kind: compose
  params:
    - id: ontology
      type: iri
      defaultValue: ${context.ontology}
      required: true
---
# Interface ports

Define the boundary of a component before connecting it. Use `Component.Port_Name`
identifiers and describe the signal or energy that the interface carries.
Every port has one owner and exactly one direction. A port's name suffix must match
its direction. These are modeling constraints, not evidence that hardware has
been tested. Separate input and output ports represent a bidirectional interface.

```table-editor
---
columns: { this: { label: "Port" } }
---
@prefix sh: <http://www.w3.org/ns/shacl#> .
@prefix xsd: <http://www.w3.org/2001/XMLSchema#> .
@prefix dc: <http://purl.org/dc/elements/1.1/> .
@prefix component: <https://www.modelware.io/sierra/component#> .
@prefix oml: <http://opencaesar.io/oml#> .

component:InterfacePortShape a sh:NodeShape ;
    sh:targetClass component:Port ;
    sh:property [
        sh:path component:portOf ; sh:name "Direct owner" ;
        sh:class component:Component ; sh:maxCount 1 ;
    ] ;
    sh:property [
        sh:path component:direction ; sh:name "Direction" ;
        sh:in ("In" "Out") ; sh:minCount 1 ; sh:maxCount 1 ;
        sh:message "Choose exactly one port direction: In or Out." ;
    ] ;
    sh:property [
        sh:path dc:description ; sh:name "Purpose" ; sh:datatype xsd:string ;
        sh:maxCount 1 ;
    ] ;
    sh:sparql [
        sh:message "Port name and direction disagree: _In requires In and _Out requires Out." ;
        sh:select """
            PREFIX component: <https://www.modelware.io/sierra/component#>
            PREFIX oml: <http://opencaesar.io/oml#>
            SELECT DISTINCT $this WHERE {
                { $this component:direction ?direction .
                  FILTER(STRENDS(STR($this), "_Out") && ?direction != "Out") }
                UNION
                { $this component:direction ?direction .
                  FILTER(STRENDS(STR($this), "_In") && ?direction != "In") }
            }
        """ ;
    ] ;
    sh:sparql [
        sh:message "A port must belong to exactly one component, using portOf or its inverse hasPort." ;
        sh:select """
            PREFIX component: <https://www.modelware.io/sierra/component#>
            SELECT $this WHERE {
                OPTIONAL { $this (component:portOf|^component:hasPort) ?owner }
            } GROUP BY $this HAVING(COUNT(DISTINCT ?owner) != 1)
        """ ;
    ] .
```

## Connection context

Existing Sierra ports record ownership in the inverse `hasPort` direction; their
Direct owner cell is blank. New rows can use `portOf`. The owner check recognizes
both forms. This read-only table makes it possible to check why a port needs a particular
direction without leaving the authoring page. An unconnected port can be intentional
during interface design; it is a review item, not automatically an error.

```table
PREFIX component: <https://www.modelware.io/sierra/component#>
PREFIX oml: <http://opencaesar.io/oml#>
SELECT ?Connection ?Source ?Target ?Transfer WHERE {
    ?Connection a component:Connection ; oml:hasSource ?Source ;
        oml:hasTarget ?Target ; component:transfers ?Transfer .
} ORDER BY ?Connection
```
