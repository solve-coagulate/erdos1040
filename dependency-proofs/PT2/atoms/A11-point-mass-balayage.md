---
id: "A11-point-mass-balayage"
package: "PT2"
kind: "source"
status: "source-required"
depends_on: ["A11-domain-identification"]
source: "Saff Section 3, equations (3.14)--(3.16), applied to μ = δ_a"
history: [{"status": "source-required", "date": "2026-07-15", "observation": "created by the A11 source decomposition"}]
---
<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/PT2/atoms/A11-domain-identification.md|A11-domain-identification]]

<!-- atom-query:graph-dependencies:end -->



# A11 child: point-mass balayage and probability

## Statement

For `a ∈ Ω`, apply the unbounded-domain balayage theorem to the point mass
`δ_a`. Obtain a finite positive swept measure `ω_a` on the source outer
boundary, and prove `ω_a ℂ = 1` by mass preservation. Thus `ω_a` is a
probability measure.

## Dependencies

- `A11-domain-identification` for the source domain and admissibility of
  `δ_a`.

## Source correspondence and acceptance test

Recover from Saff Section 3, equations (3.14)--(3.16), the exact hypotheses
for a measure supported in the open domain and the output clauses for
positivity, boundary support, and total-mass preservation. Point-mass
admissibility and the mass clause must be explicit; naming the result
“harmonic measure” is not a substitute for existence.

## Status

`source-required`; the probability arithmetic is elementary after the source
measure and mass-preservation clauses are imported.
