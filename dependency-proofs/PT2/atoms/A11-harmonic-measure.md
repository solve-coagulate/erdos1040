---
id: "A11-harmonic-measure"
package: "PT2"
kind: "source"
status: "source-needed-for-decomposition"
depends_on: ["A11-domain-identification", "A11-point-mass-balayage", "A11-support-transfer"]
history: [{"status": "source-required", "date": "2026-07-15", "observation": "imported from existing Markdown status"}, {"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "decomposed into exact domain matching, point-mass balayage/mass, and PT1 support transfer; primary source is Saff Section 3, equations (3.14)--(3.16)"}]
---
<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/PT2/atoms/A11-domain-identification.md|A11-domain-identification]]
- [[dependency-proofs/PT2/atoms/A11-point-mass-balayage.md|A11-point-mass-balayage]]
- [[dependency-proofs/PT2/atoms/A11-support-transfer.md|A11-support-transfer]]

<!-- atom-query:graph-dependencies:end -->

# A11 atom: exterior harmonic measure

## Status

`source-needed-for-decomposition`

The measure-theoretic probability and support consequences are elementary
once the balayage theorem is available, but harmonic-measure/balayage
existence is not locally proved or formally imported.

The recursive decomposition is recorded in the
[depth-first proof tree](A11-harmonic-measure-proof-tree.md).

The unresolved source obligations are now represented by the three child
atoms `A11-domain-identification`, `A11-point-mass-balayage`, and
`A11-support-transfer`.



## Statement

Let `K` be compact with positive capacity, `H = filledHull(K)`,
`Ω = ℂ \ H`, and `a ∈ Ω`. There is a measure `ω_a` on the outer boundary
`frontier(H)` such that `ω_a` is a probability measure and is the balayage of
`δ_a` from `Ω` to `∂Ω`. The support transfers to `K` through
`frontier(H) ⊆ K`.

## Human proof/translation

Apply the unbounded-domain balayage theorem to the point mass `δ_a`. Mass
preservation gives probability. The theorem's support is on `∂Ω`; A6
identifies this with the frontier of the filled hull, and PT1 transfers that
frontier into `K`. Calling the resulting measure “harmonic measure” is a
definition/identification, not a second independent theorem.

## Dependencies

- A6 filled-hull geometry and exterior-domain identification;
- existence and mass preservation of balayage on an unbounded Greenian
  domain;
- source outer-boundary/support theorem;
- source/project boundary convention.

## Source obligation

Check Saff Section 3, equations (3.14)–(3.16), including the hypotheses on
the domain and source measure. Match its `∂D` and `Dᶜ` notation to the
project's `frontier(H)` and whole filled hull. Saff–Totik II.4.4 and
Pritsker (5.11) are cross-checks, not substitutes for this domain audit.

## Acceptance test

The completed atom must supply probability and exact support for the selected
PT1 exterior domain. A total function named `harmonicMeasure` is not evidence.
