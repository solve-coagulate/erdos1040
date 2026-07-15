---
id: "A1-cauchy-kernel-continuity"
package: "ENT"
kind: "source"
status: "source-needed-for-decomposition"
depends_on: ["A1-cauchy-reciprocal-positive-continuity"]
history: [{"status": "source-needed-for-decomposition", "observed": "2026-07-15", "observation": "isolated continuity of the translated reciprocal kernel away from its pole"}]
---
<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/ENT/atoms/A1-cauchy-reciprocal-positive-continuity.md|A1-cauchy-reciprocal-positive-continuity]]

<!-- atom-query:graph-dependencies:end -->


























































# A1 source atom: continuity of the punctured Cauchy kernel

## Statement

For fixed `z∈ℂ`, the map `w ↦ 1/|w-z|` is continuous on
`{w : w ≠ z}`.

## Human proof

Translation `w ↦ w-z` and the norm are continuous, so `w ↦ |w-z|` is
continuous. On the open set where this value is positive, composition with
the continuous reciprocal map `r ↦ 1/r` gives the claim.

## Dependencies and smaller children

- continuity of complex translation and norm;
- continuity of reciprocal on `(0,∞)`;
- the implication `w≠z ⇒ 0<|w-z|`.

## Source correspondence and verification

This is the off-diagonal regularity step implicit in the local Cauchy-kernel
measurability argument after NPS (6.5), Section 6.1, p. 26. No Lean check is
appropriate: the selected ENT formalization does not package this planar
kernel or its area-measure interface.
