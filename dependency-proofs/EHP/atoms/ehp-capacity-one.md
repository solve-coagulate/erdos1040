---
id: "EHP-capacity-one"
package: "EHP"
kind: "root"
status: "assembly"
depends_on: ["PT1-interface", "PT2-interface", "PT3-interface", "ENT-interface"]
history: [{"status": "assembly", "date": "2026-07-15", "observation": "root atom added for minimum-depth breadth-first scheduling"}]
---
<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/EHP/atoms/PT1-interface.md|PT1-interface]]
- [[dependency-proofs/EHP/atoms/PT2-interface.md|PT2-interface]]
- [[dependency-proofs/EHP/atoms/PT3-interface.md|PT3-interface]]
- [[dependency-proofs/EHP/atoms/ENT-interface.md|ENT-interface]]

<!-- atom-query:graph-dependencies:end -->


# EHP capacity-one theorem root

## Status

`assembly`: this is the theorem-level scheduling root, not a claim that the
four dependency packages have already been proved.

## Statement

The capacity-one Erdős–Herzog–Piranian theorem follows from the four selected
dependency packages PT1, PT2, PT3, and ENT.

## Dependencies

The four package interfaces are the only immediate dependencies of this root.
Their descendants are discovered incrementally by the breadth-first atom
workflow; the root does not duplicate the entire dependency DAG.

## Scheduling

Use `python3 scripts/atom-query.py frontier --root EHP-capacity-one` to find
the lowest unresolved, undecomposed layer.
