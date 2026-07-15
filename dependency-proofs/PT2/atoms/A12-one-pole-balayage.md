---
id: "A12-one-pole-balayage"
package: "PT2"
kind: "source"
status: "source-needed-for-decomposition"
depends_on: ["A12-saff-balayage-source-theorem", "A11-harmonic-measure", "A9-green-theory", "A15-polar-convention"]
history: [{"status": "source-required", "date": "2026-07-15", "observation": "imported from existing Markdown status"}, {"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "added the exact Saff source leaf to the metadata and replaced the empty dependency set"}]
---
# A12 atom: one-pole exterior balayage identity

## Status

`source-needed-for-decomposition`

The sign and domain translation are written explicitly, but the classical
balayage identity still needs its exact source leaf in the atom graph.

The recursive decomposition is recorded in the
[depth-first proof tree](A12-one-pole-balayage-proof-tree.md).

The exact source theorem is isolated as
[`A12-saff-balayage-source-theorem`](A12-saff-balayage-source-theorem.md).

<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/PT2/atoms/A12-saff-balayage-source-theorem.md|A12-saff-balayage-source-theorem]]
- [[dependency-proofs/PT2/atoms/A11-harmonic-measure.md|A11-harmonic-measure]]
- [[dependency-proofs/PT1/atoms/A9-green-theory.md|A9-green-theory]]
- [[dependency-proofs/shared/atoms/A15-polar-convention.md|A15-polar-convention]]

<!-- atom-query:graph-dependencies:end -->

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
gives the displayed project identity. `A11-harmonic-measure` packages the
exterior domain and the measure `ω_a`; `A9-green-theory` identifies
`g_Ω(a,∞)` with the PT1 Green function; and `A15-polar-convention` records
the q.e. convention switch. The later `A13-shared-exceptional-witness`
package handles the common witness finiteness and atomlessness bookkeeping,
but it is not a prerequisite for this identity statement.

## Dependencies

- A12 exact Saff source theorem;
- A11 harmonic measure and exterior-domain packaging;
- A9 Green normalization;
- A15 source/project polarity equivalence.

## Source obligation

Verify the exact Saff equations (3.14)–(3.16) in the dedicated source leaf,
including the correction constant, q.e. domain, source potential convention,
and one-pole specialization. Pritsker (5.11) may cross-check the sign but
cannot replace this matching exercise.

## Acceptance test

The completed atom must expose one named polar exceptional set and the exact
project identity on the whole filled hull. It must retain the Green constant
until `A9-green-theory` and the source/project sign translation have been
applied.
