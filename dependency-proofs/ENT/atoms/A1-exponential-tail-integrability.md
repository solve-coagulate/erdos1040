---
id: "A1-exponential-tail-integrability"
package: "ENT"
kind: "source"
status: "source-needed-for-decomposition"
depends_on: ["A1-finite-exponential-antiderivative", "A1-exponential-tail-measurable"]
history: [{"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "created as the missing child required by the exponential comparison"}, {"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "split the improper-tail claim into its finite antiderivative identity"}, {"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "added the continuity and measurability premise"}]
source: "NPS Section 6.1, p. 26, exponential decay estimate after (6.5)"
---
<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/ENT/atoms/A1-finite-exponential-antiderivative.md|A1-finite-exponential-antiderivative]]
- [[dependency-proofs/ENT/atoms/A1-exponential-tail-measurable.md|A1-exponential-tail-measurable]]

<!-- atom-query:graph-dependencies:end -->























































# A1 source atom: exponential tail integrability

## Statement

The function

```text
t ↦ exp(-t)
```

is integrable on `[1/2,∞)` with respect to one-dimensional Lebesgue
measure. Equivalently,

```text
∫_{1/2}^∞ exp(-t) dt = exp(-1/2) < ∞.
```

## Human proof

The antiderivative of `exp(-t)` is `-exp(-t)`. Therefore, for every `R ≥ 1/2`,

```text
∫_{1/2}^R exp(-t) dt = exp(-1/2) - exp(-R).
```

Since `exp(-R) → 0` as `R → ∞`, the improper integral equals
`exp(-1/2)` and is finite. The integrand is continuous and nonnegative on
the half-line.

## Dependencies and smaller children

None. This is the base one-dimensional exponential-tail estimate for the
substitution in `A1-layer-tail-change-variable`.

## Source correspondence and verification

This is the standard exponential-tail bound used in the decay argument
following NPS (6.5), Section 6.1, p. 26. No Lean file is recorded: the
current ENT staging package has not selected a one-dimensional improper
integral interface for this source estimate.
