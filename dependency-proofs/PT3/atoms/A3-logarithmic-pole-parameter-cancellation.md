---
id: "A3-logarithmic-pole-parameter-cancellation"
package: "PT3"
kind: "lean"
status: "proven"
depends_on: ["A3-logarithmic-witness-endpoints", "A3-logarithmic-pole-radius-nonzero"]
lean_file: "formalization/Formalization/EHP/Dependencies/PT3A3LogPoleParameterCancellation.lean"
source: "Ransford §§2.5–2.6; normalizedCircleMeasure parametrization"
history: [{"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "isolated cancellation of a positive circle radius before angular injectivity"}, {"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "decomposed cancellation into scalar nonzeroness and injectivity"}, {"status": "needs-check", "date": "2026-07-15", "observation": "translated the scalar-cancellation child into a standalone Lean atom; narrow verification pending"}, {"status": "proven", "date": "2026-07-15", "observation": "proved cancellation after coercing a positive real radius to a nonzero complex scalar; canonical narrow check passed"}]
---
<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/PT3/atoms/A3-logarithmic-witness-endpoints.md|A3-logarithmic-witness-endpoints]]
- [[dependency-proofs/PT3/atoms/A3-logarithmic-pole-radius-nonzero.md|A3-logarithmic-pole-radius-nonzero]]

<!-- atom-query:graph-dependencies:end -->



































# A3 source child: cancel the circle radius at a pole

## Statement

If `R > 0` and

```text
c + R • exp(i t₁) = a = c + R • exp(i t₂),
```

then `exp(i t₁) = exp(i t₂)`.

## Recovered proof

Subtract `c` from both equalities and use injectivity of scalar multiplication
by the nonzero real `R` on `ℂ`. Equivalently, multiply by `R⁻¹`; the identity
`R⁻¹ • (R • w) = w` is valid because `R ≠ 0`. This is the purely algebraic
part of the at-most-one-pole-parameter argument; no measure statement is
being imported here.

## Smaller children

- `A3-logarithmic-pole-radius-nonzero` for the scalar nonzeroness and
  injectivity interface;
- subtraction cancellation in `ℂ`;
- injectivity of nonzero scalar multiplication.

## Status and verification

`proven`: the standalone atom formalizes the real-coercion cancellation used by
the selected parametrization.

## Lean verification

`./scripts/check-lean-file.sh Formalization/EHP/Dependencies/PT3A3LogPoleParameterCancellation.lean`
