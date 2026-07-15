---
id: "A9-green-theory"
package: "PT1"
kind: "source"
status: "source-required"
depends_on: ["A6-filled-hull-geometry", "A6-capacity-invariance", "A7-equilibrium-frostman"]
history: [{"status": "source-required", "date": "2026-07-15", "observation": "imported from existing Markdown status"}, {"status": "source-required", "date": "2026-07-16", "observation": "replaced generic A6/A7 dependency labels with the concrete filled-hull, capacity-invariance, and equilibrium/Frostman atoms"}]
---
<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/PT1/atoms/A6-filled-hull-geometry.md|A6-filled-hull-geometry]]
- [[dependency-proofs/PT1/atoms/A6-capacity-invariance.md|A6-capacity-invariance]]
- [[dependency-proofs/PT1/atoms/A7-equilibrium-frostman.md|A7-equilibrium-frostman]]

<!-- atom-query:graph-dependencies:end -->

# A9 atom: exterior Green function

## Status

`source-required`

The Green function is named in the current Lean boundary, but its planar
existence, positivity, continuity, and normalization remain external.

The recursive decomposition is recorded in the
[depth-first proof tree](A9-green-theory-proof-tree.md).

## Statement

For the unbounded component `Ω = ℂ \ H(K)` of a compact positive-capacity
filled hull, the Green function with pole at infinity exists and satisfies:

```text
g_Ω > 0 on Ω,
g_Ω is continuous on Ω,
g_Ω(z) - log|z| → 0 as z → ∞ when capacity(H(K)) = 1.
```

More generally, the equilibrium identity is
`U_project^(ω_E) = log(capacity(E)) + g_E` on the exterior.

## Human proof/normalization

Use the Green-function definition from the equilibrium potential and Robin
constant. The source uses the unbounded component of `ℂ \ E`; A6 identifies
that component with `ℂ \ H(K)`. Negate the source logarithmic potential and
retain `log(capacity(E))` until the capacity-one specialization. Standard
Green theory supplies strict positivity and continuity in the domain, while
the Robin constant supplies the asymptotic normalization.

## Dependencies

- A6-filled-hull-geometry and A6-capacity-invariance;
- A7-equilibrium-frostman;
- the source Green existence/regularity theorem;
- exact pole-at-infinity and sign normalization.

## Source obligation

The current audit identifies Saff Definition 3.4 and equation (3.1). Check
that the source's domain, positivity statement, continuity claim, and
asymptotic constant match the project Green function exactly.

## Acceptance test

The completed atom must provide a genuine Green function on the selected
exterior domain, with positivity, continuity, and normalization. A total Lean
function with these names but no source theorem is not evidence.
