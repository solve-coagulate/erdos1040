---
id: "A11-domain-identification"
package: "PT2"
kind: "source"
status: "source-required"
depends_on: ["A6-filled-hull-geometry", "A9-green-theory"]
source: "Saff Section 3, equations (3.14)--(3.16); PT1 filled-hull and Green-domain identities"
history: [{"status": "source-required", "date": "2026-07-15", "observation": "created by the A11 source decomposition"}]
---
<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/PT1/atoms/A6-filled-hull-geometry.md|A6-filled-hull-geometry]]
- [[dependency-proofs/PT1/atoms/A9-green-theory.md|A9-green-theory]]

<!-- atom-query:graph-dependencies:end -->



# A11 child: exterior-domain and boundary identification

## Statement

For compact `K` of positive capacity, let `H = filledHull(K)` and
`Ω = ℂ \ H`. Establish that `Ω` is the unbounded Greenian domain used by the
source balayage theorem, that `∂Ω = frontier(H)`, and that `Ωᶜ = H` in the
finite plane. Match the source Green normalization `g_Ω(a,∞)` to the PT1
function `g_K(a)`.

## Dependencies

- `A6-filled-hull-geometry` for the exterior component, complement, and
  frontier identities;
- `A9-green-theory` for the Green-function normalization.

## Source correspondence and acceptance test

Audit the hypotheses and notation in Saff Section 3, equations (3.14)--(3.16)
against the selected PT1 exterior domain. The child is complete only when the
source domain is the whole exterior of the filled hull, not merely an outer
boundary component.

## Status

`source-required`; no Lean interface is appropriate until the external domain
theorem and the PT1 geometry/Green interfaces are fixed.
