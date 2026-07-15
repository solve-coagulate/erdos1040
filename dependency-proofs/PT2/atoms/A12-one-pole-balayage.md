---
id: "A12-one-pole-balayage"
package: "PT2"
kind: "source"
status: "source-required"
depends_on: []
history: [{"status": "source-required", "date": "2026-07-15", "observation": "imported from existing Markdown status"}]
---
# A12 atom: one-pole exterior balayage identity

## Status

`source-required`

The sign and domain translation are written explicitly, but the classical
balayage identity remains an external theorem.

The recursive decomposition is recorded in the
[depth-first proof tree](A12-one-pole-balayage-proof-tree.md).

## Statement

For `a ∈ Ω = ℂ \ filledHull(K)`, the measure `ω_a` from A11 satisfies, for
quasi-every `z ∈ filledHull(K)`,

```text
U_project^(ω_a)(z) = log‖z-a‖ - g_K(a).
```

The exceptional set is polar in the shared PT3 convention.

## Human proof/translation

Saff's unbounded-domain formula gives, in the source convention,

```text
U_source^(ω_a)(z) = U_source^(δ_a)(z) + g_Ω(a,∞)
```

q.e. on `Ωᶜ`. Since `U_source^(δ_a)=log(1/‖z-a‖)`, negating both potentials
gives the displayed project identity. A6 identifies `Ω` as the unbounded
component and `Ωᶜ` as the whole filled hull, so no componentwise continuation
is needed. A9 identifies `g_Ω(a,∞)` with the PT1 Green function.

## Dependencies

- A6 exterior-domain identification;
- A9 Green normalization;
- A11 balayage measure;
- A15 source/project polarity equivalence;
- A13 shared exceptional-set semantics.

## Source obligation

Verify Saff equations (3.14)–(3.16) for the exact unbounded-domain case,
including the correction constant, q.e. domain, and source potential
convention. Pritsker (5.11) may cross-check the sign but cannot replace this
matching exercise.

## Acceptance test

The completed atom must expose one named polar exceptional set and the exact
project identity on the whole filled hull. It must retain the Green constant
until A9/capacity normalization has been applied.
