---
id: "A1-symmetric-cutoff-source"
package: "ENT"
kind: "source"
status: "source-needed-for-decomposition"
depends_on: ["A1-cutoff-product-symmetry"]
history: [{"status": "source-needed-for-decomposition", "observed": "2026-07-15"}]
---
<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/ENT/atoms/A1-cutoff-product-symmetry.md|A1-cutoff-product-symmetry]]

<!-- atom-query:graph-dependencies:end -->






























































# A1 source atom: symmetric strip cutoff

## Status

`source-needed-for-decomposition`

## Statement

For

```text
Π'  = {x + iy : x > 0, |y| ≤ 2π/3},
Π'' = {x + iy : x > −1, |y| ≤ 4π/3},
```

there is a smooth real-valued function `χ : ℂ → ℝ` such that `χ = 1` on
`Π'`, `χ = 0` outside `Π''`, `χ(conj z) = χ(z)`, and `∂̄χ` is bounded and
supported in `Π'' \ Π'`.

## Source recovery and decomposition

This is the cutoff used in NPS §6.1, pp. 25–26, in the construction quoted
by KLR before equation (7). A concrete route is to choose one-dimensional
smooth step functions `a(x)` and `b(|y|)` with plateaus at the four stated
boundaries, set `χ(x+iy) = a(x)b(|y|)`, and smooth the `|y|` description by
using an even smooth function of `y`. The derivative support is then the union
of the two transition strips, and conjugation symmetry is automatic.

## Dependencies and smaller children

- [`A1-cutoff-horizontal-step`](A1-cutoff-horizontal-step.md) for the
  horizontal plateau and derivative support;
- [`A1-cutoff-vertical-step`](A1-cutoff-vertical-step.md) for the even
  vertical plateau and derivative support;
- [`A1-cutoff-product-symmetry`](A1-cutoff-product-symmetry.md) for the
  product construction, conjugation symmetry, and layer support;
- the identity `∂̄χ = (∂xχ + i∂yχ)/2` and a finite derivative bound.

The atom is not yet a Lean target because the repository has no selected
smooth-cutoff or `∂̄` interface for `ℂ ≃ ℝ × ℝ`.

## Source correspondence

NPS §6.1, pp. 25–26; recursive audit in
`investigations/2026-07-15-source-proof-tree.md`, node 2a.

## Verification

No Lean check: source decomposition only; the required smooth-analysis
interfaces are not yet fixed.
