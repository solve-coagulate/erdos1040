---
id: "A1-cauchy-singleton-null"
package: "ENT"
kind: "source"
status: "source-needed-for-decomposition"
depends_on: []
history: [{"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "isolated the null-set convention at the Cauchy-kernel diagonal"}]
---
# A1 source atom: the Cauchy diagonal is area-null

## Statement

For every `z ∈ ℂ`, the singleton `{z}` has zero two-dimensional Lebesgue
area. Assigning any finite value to `1/|w-z|` at `w=z` therefore does not
change its area integral.

## Human proof

Cover `{z}` by squares of side length `ε`; their areas tend to zero, so the
outer measure is zero. Equality of Lebesgue integrals under changes on a
null set gives the second assertion.

## Dependencies and smaller children

- the standard nullity theorem for points in `ℝ²`;
- the a.e.-congruence rule for Lebesgue integrals.

## Source correspondence and verification

This supplies the diagonal convention in the NPS Cauchy integral (6.5).
No Lean check is appropriate until complex area measure is selected for ENT.
