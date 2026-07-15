---
id: "A1-layer-cosine-interval-bound"
package: "ENT"
kind: "source"
status: "proven"
depends_on: ["A1-cosine-transition-monotonicity"]
history: [{"status": "source-needed-for-decomposition", "observed": "2026-07-15"}, {"status": "source-needed-for-decomposition", "observed": "2026-07-15", "observation": "split endpoint evaluation and interval monotonicity"}, {"status": "proven", "observed": "2026-07-15", "observation": "formalized the positive and negative transition intervals and passed the canonical narrow check"}]
lean_file: "formalization/Formalization/EHP/Dependencies/A1CosineIntervalBound.lean"
---
<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/ENT/atoms/A1-cosine-transition-monotonicity.md|A1-cosine-transition-monotonicity]]

<!-- atom-query:graph-dependencies:end -->






























































# A1 source atom: cosine bound on the vertical transition intervals

## Status

`proven`

## Statement

For every real `y`,

```text
2π/3 ≤ y ≤ 4π/3  or  -4π/3 ≤ y ≤ -2π/3
```

implies `cos y ≤ -1/2`.

## Human proof

On `[2π/3, π]`, cosine is decreasing, so `cos y ≤ cos(2π/3) = -1/2`.
On `[π, 4π/3]`, cosine is increasing, so `cos y ≤ cos(4π/3) = -1/2`.
The negative interval follows from the evenness identity `cos(-y)=cos y`
and the positive-interval result after replacing `y` by `-y`.

## Dependencies and smaller children

- `A1-cosine-transition-monotonicity`;
- cosine evenness.

This child is strictly prior to the exponential modulus estimate: it contains
no complex exponential or measure-theoretic assertion.

## Source correspondence

It is the trigonometric substep behind the decay sentence after NPS (6.5),
§6.1, p. 26, on the vertical transition region
`2π/3 < |Im ζ| ≤ 4π/3`.

## Lean proof and verification

The interval estimate is formalized in
[`A1CosineIntervalBound.lean`](../../../formalization/Formalization/EHP/Dependencies/A1CosineIntervalBound.lean).
It uses cosine antitonicity on the two positive subintervals and cosine
evenness for the negative interval.

Checked successfully with:

```sh
./scripts/check-lean-file.sh Formalization/EHP/Dependencies/A1CosineIntervalBound.lean
```

## Batch observation (2026-07-15)

The endpoint evaluations and derivative-monotonicity argument were separated
into `A1-cosine-endpoint-evaluations` and
`A1-cosine-transition-monotonicity`.
