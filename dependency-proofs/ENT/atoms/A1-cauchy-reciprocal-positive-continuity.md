---
id: "A1-cauchy-reciprocal-positive-continuity"
package: "ENT"
kind: "lean"
status: "proven"
depends_on: []
lean_file: "formalization/Formalization/EHP/Dependencies/A1CauchyReciprocalPositiveContinuity.lean"
history: [{"status": "source-needed-for-decomposition", "observed": "2026-07-15", "observation": "recovered continuity of positive reciprocal away from zero"}, {"status": "needs-check", "observed": "2026-07-15", "observation": "Lean draft exists but its latest adjustment has not been checked"}, {"status": "proven", "observed": "2026-07-15", "observation": "narrow Lean check passed"}]
---


# A1 source atom: positive reciprocal continuity

## Statement

The map `r↦1/r` is continuous on `(0,∞)`. Consequently, if `g` is
continuous and `g(x)>0`, then `x↦1/g(x)` is continuous at `x` (and on every
set where `g` is positive).

## Human proof

The reciprocal function is a rational function with denominator nonzero on
`(0,∞)`, hence continuous there. Compose it with the continuous map `g` and
restrict to the positive locus. In the Cauchy application,
`g(w)=|w-z|`, and `w≠z` implies `g(w)>0`.

## Dependencies and smaller children

- continuity of the norm;
- `w≠z ⇒ 0<|w-z|`;
- continuity of division by a nonzero real number.

## Source correspondence and verification

This is the scalar regularity step implicit in the off-diagonal Cauchy-kernel
argument after NPS (6.5), Section 6.1, p. 26. The local scalar statement is
formally checked independently of the source-only planar kernel interface.
