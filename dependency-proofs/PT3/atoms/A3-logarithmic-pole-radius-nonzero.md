---
id: "A3-logarithmic-pole-radius-nonzero"
package: "PT3"
kind: "lean"
status: "proven"
depends_on: ["A3-logarithmic-witness-endpoints"]
lean_file: "formalization/Formalization/EHP/Dependencies/PT3A3LogPoleRadiusNonzero.lean"
source: "Ransford §§2.5–2.6; normalizedCircleMeasure parametrization"
history: [{"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "isolated positivity-to-nonzero conversion for the circle-radius cancellation step"}, {"status": "proven", "date": "2026-07-15", "observation": "proved positive real radius has nonzero complex coercion and hence injective multiplication; narrow check passed"}]
---
<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/PT3/atoms/A3-logarithmic-witness-endpoints.md|A3-logarithmic-witness-endpoints]]

<!-- atom-query:graph-dependencies:end -->
































# A3 source child: positive radius is nonzero

## Statement

For `R > 0`, the complex coercion `(R : ℂ)` is nonzero. Therefore
multiplication by that radius is injective on `ℂ`.

## Proof

The real coercion preserves nonzeroness, and cancellation by a nonzero complex
factor gives the injectivity statement.

## Status

`proven`: this isolates the scalar-cancellation step used when comparing two
points on a positive-radius parametrized circle.

## Lean verification

`./scripts/check-lean-file.sh Formalization/EHP/Dependencies/PT3A3LogPoleRadiusNonzero.lean`
