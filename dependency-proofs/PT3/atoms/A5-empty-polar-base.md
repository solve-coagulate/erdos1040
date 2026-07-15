---
id: "A5-empty-polar-base"
package: "PT3"
kind: "source"
status: "source-needed-for-decomposition"
depends_on: ["A3-logarithmic-singleton-witness"]
source: "dependency-proofs/PT3/adapter-contract.md, finitePolarUnion interface"
history: [{"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "isolated the empty-family base case from finite induction"}]
---
<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/PT3/atoms/A3-logarithmic-singleton-witness.md|A3-logarithmic-singleton-witness]]

<!-- atom-query:graph-dependencies:end -->















































# A5 child: empty finite family

## Statement

The empty union is polar: `isPolar (⋃ S ∈ ∅, S)`.

## Recovered proof

The indexed union is `∅`. Choose any nontrivial logarithmic singleton witness
from A3/A14. Since `∅` is contained in the witness's `-∞` locus, the same
witness establishes polarity of the empty set. This uses the nontrivial-witness
clause in the shared predicate and does not pretend that the empty function is
subharmonic or nontrivial.

## Source correspondence

This is the base case required by the displayed `finitePolarUnion` interface
in `dependency-proofs/PT3/adapter-contract.md`.

## Status

`source-needed-for-decomposition`: the set-theoretic step is immediate once
the repository's singleton witness is available.
