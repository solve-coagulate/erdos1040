---
id: "A1-layer-geometric-split"
package: "ENT"
kind: "source"
status: "source-needed-for-decomposition"
depends_on: ["A1-symmetric-cutoff-source"]
history: [{"status": "source-needed-for-decomposition", "observed": "2026-07-15", "observation": "made the bounded-horizontal/finite-width-vertical partition explicit"}]
---
<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/ENT/atoms/A1-symmetric-cutoff-source.md|A1-symmetric-cutoff-source]]

<!-- atom-query:graph-dependencies:end -->






























































# A1 source atom: transition-layer geometric partition

## Statement

For

```text
Π'  = {x + iy : x > 0, |y| ≤ 2π/3},
Π'' = {x + iy : x > -1, |y| ≤ 4π/3},
```

the support layer `Π'' \ Π'` is covered by:

1. a bounded horizontal rectangle `-1 < x ≤ 0`, `|y| ≤ 4π/3`; and
2. two vertical strips with `x > 0` and
   `2π/3 < |y| ≤ 4π/3`, each of finite `y`-width.

## Human proof

If a point in `Π''` is not in `Π'`, either `x ≤ 0`, yielding the first
rectangle, or `x > 0` and the failure of `|y| ≤ 2π/3` yields the second
condition. The bounds defining `Π''` give the stated finite vertical width.
The same partition applies to the support of `∂̄χ` when the cutoff is one on
`Π'` and zero outside `Π''`.

## Dependencies and smaller children

- the definitions of `Π'` and `Π''`;
- the cutoff support statement from `A1-symmetric-cutoff-source`;
- elementary case splitting on `x > 0` and `|y| ≤ 2π/3`.

## Source correspondence

This expands the layer decomposition used after NPS (6.5), Section 6.1,
p. 26, before applying the negative-cosine estimate.

## Verification

No Lean check: the selected package has no planar measurable-set or area
integral interface for these regions.
