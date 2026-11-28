# Assignment 6 Comparison Agent Input

This is the exact read-only input sent to a fresh Codex process on 2026-11-27.
The process used the clean Week 5 model baseline and the repository OML MCP
server. It was instructed not to modify files or the model.

```text
Use the repository OML MCP server to answer the following three questions from
the current model. Follow the OML MCP retrieval workflow, cite the relevant
model IRIs or compact IRIs, and do not modify any file or model statement.

Q1: Are any component:Connection instances nonconformant because they lack an
output source, an input target, or a transferred item?

Q2: Which ports have exactly one owner and one direction but are not used as
the source or target of any connection?

Q3: Are any component:Port instances missing an owner through
component:portOf?

Report the result for each question separately and briefly explain the model
evidence.
```
