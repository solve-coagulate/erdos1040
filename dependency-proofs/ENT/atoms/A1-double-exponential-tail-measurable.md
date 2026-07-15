---
id: "A1-double-exponential-tail-measurable"
package: "ENT"
kind: "source"
status: "source-needed-for-decomposition"
depends_on: []
history: [{"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "isolated measurability and nonnegativity before the double-exponential change of variables"}]
source: "NPS Section 6.1, p. 26, exponential decay estimate after (6.5)"
---


# A1 source atom: double-exponential-tail regularity

## Statement

The function `x ↦ exp(-exp(x)/2)` is continuous, Borel measurable, and
nonnegative on `ℝ`, hence is an admissible nonnegative integrand on
`[0,∞)` for the vertical-layer tail estimate.

## Human proof

The maps `x ↦ exp x`, scalar multiplication by `1/2`, and negation are
continuous; composing with the real exponential gives the stated
continuity. Positivity of the exponential gives nonnegativity. Restriction
to `[0,∞)` preserves Borel measurability.

## Source correspondence and verification

This separates the regularity premise from the substitution and comparison
arguments in the NPS decay estimate. No Lean file is recorded because the
selected ENT source interface does not yet package the associated measure
and integral statement.
