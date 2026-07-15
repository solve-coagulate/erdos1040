---
id: "A6-capacity-invariance"
package: "PT1"
kind: "source"
status: "source-required"
depends_on: ["A6-exterior-domain-filling", "A6-capacity-outer-boundary", "A6-capacity-normalization"]
history: [{"status": "source-required", "date": "2026-07-15", "observation": "imported from existing Markdown status"}, {"status": "source-required", "date": "2026-07-15", "observation": "decomposed into exterior-domain, outer-boundary-capacity, and source/project-normalization leaves; selected outer-boundary route"}]
---
<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/PT1/atoms/A6-exterior-domain-filling.md|A6-exterior-domain-filling]]
- [[dependency-proofs/PT1/atoms/A6-capacity-outer-boundary.md|A6-capacity-outer-boundary]]
- [[dependency-proofs/PT1/atoms/A6-capacity-normalization.md|A6-capacity-normalization]]

<!-- atom-query:graph-dependencies:end -->

# A6 atom: capacity is invariant under filling

## Status

`source-required`

This is a genuine capacity theorem; it does not follow from compactness or
from the Lean equality chain currently present in the staging adapter.

The recursive decomposition is recorded in the
[depth-first proof tree](A6-capacity-invariance-proof-tree.md).

The current source decomposition is:

- `A6-exterior-domain-filling`: identify the selected unbounded component for
  `K` and `H(K)`, and transfer equality to their outer boundaries;
- `A6-capacity-outer-boundary`: recover the exact theorem that capacity of a
  compact set equals capacity of its outer boundary;
- `A6-capacity-normalization`: translate Saff's `log(1/|z-w|)` Robin-constant
  convention to the project `log|z-w|` convention without assuming capacity
  one.

## Statement

For compact `K`, with `H(K)` its filled hull,

```text
capacity(H(K)) = capacity(K).
```

The result is general and must not assume `capacity(K) = 1`.

## Human proof routes

There are two acceptable routes. First, prove that `K` and `H(K)` have the
same unbounded Green domain, hence the same Green function at infinity and
the same Robin constant; the definition of capacity then gives equality.
Alternatively, invoke the theorem that logarithmic capacity is invariant
under polynomial filling/hull and translate its conventions.

The outer-boundary route is also possible if the source proves capacity is
unchanged on passage to the outer boundary and the A6 geometry atom proves
that the relevant outer boundaries agree.

## Dependencies

- A6 filled-hull geometry;
- one exact capacity-invariance/outer-boundary theorem;
- the project/source sign and capacity normalization.

## Source obligation

The Saff source audit points to the discussion after Theorem 1.9 for
outer-boundary support/capacity. Record the exact statement used there and
separately prove the outer-boundary identity; do not infer topology from the
capacity citation.

## Library check

Before choosing the source path, the installed Mathlib checkout was searched
under `formalization/.lake/packages/mathlib/Mathlib` (and the compatible
package tree) for logarithmic capacity, Robin constants, filled hulls,
polynomial hulls, and outer-boundary capacity. No usable planar capacity or
Green-function theorem was found; no library theorem/import is used by this
source decomposition.

## Acceptance test

Produce a general capacity equality with all compactness hypotheses and show
that specializing it to capacity one is a consequence, not an assumption.

This decomposition does not promote the parent. It becomes eligible only
after all three child leaves have exact source statements, hypotheses, and a
convention check that can be assembled into the general equality above.
