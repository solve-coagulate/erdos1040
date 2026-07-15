---
id: "A1-exponential-tail-measurable"
package: "ENT"
kind: "source"
status: "source-needed-for-decomposition"
depends_on: []
history: [{"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "isolated continuity and nonnegativity of the one-dimensional exponential-tail integrand"}]
source: "NPS Section 6.1, p. 26, exponential decay estimate after (6.5)"
---


# A1 source atom: exponential-tail regularity

## Statement

The function `t ↦ exp(-t)` is continuous, Borel measurable, and nonnegative
on `ℝ`; its restriction to `[1/2,∞)` is therefore a valid nonnegative
measurable integrand for the exponential-tail comparison.

## Human proof

The real exponential is continuous and strictly positive. Composition with
the continuous negation map gives continuity of `exp(-t)`, and continuity
implies Borel measurability. Restriction to the half-line preserves
measurability and nonnegativity.

## Source correspondence and verification

This is the regularity premise suppressed in the improper-integral estimate
following NPS (6.5). It is a source decomposition only: the ENT package has
not selected a one-dimensional measure/integral interface, so no `lean_file`
is recorded.
