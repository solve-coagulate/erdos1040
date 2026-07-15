---
id: "A12-saff-balayage-source-theorem"
package: "PT2"
kind: "source"
status: "source-required"
depends_on: []
source: "Saff Section 3, equations (3.14)--(3.16)"
history: [{"status": "source-required", "date": "2026-07-15", "observation": "isolated by the A12 source decomposition as the exact Saff leaf"}]
---
# A12 child: exact Saff balayage theorem

## Status

`source-required`

This leaf records the exact classical theorem needed by `A12-one-pole-balayage`.

## Statement

For an open set `D` with compact boundary of positive capacity and a measure
`μ` supported in `D`, the balayaged measure `μ^b` is supported on `∂D`,
preserves total mass, and satisfies

```text
U_source^(μ^b)(z) = U_source^μ(z) + c_D(μ),   q.e. on Dᶜ,
c_D(μ) = ∫ g_D(w,∞) dμ(w).
```

In the one-pole case `μ = δ_a`, the correction constant is `g_D(a,∞)`.

## Dependencies

none.

## Source correspondence and acceptance test

Recover Saff's equations (3.14)--(3.16) exactly, including the domain
hypotheses, q.e. domain, source potential convention, support, mass
preservation, and correction constant. This is the source leaf for the `A12`
project identity; sign translation and filled-hull rewriting happen in the
parent atom.
