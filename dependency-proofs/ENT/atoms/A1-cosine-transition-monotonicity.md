---
id: "A1-cosine-transition-monotonicity"
package: "ENT"
kind: "source"
status: "proven"
depends_on: ["A1-cosine-endpoint-evaluations"]
history: [{"status": "source-needed-for-decomposition", "observed": "2026-07-15", "observation": "recovered interval monotonicity step"}, {"status": "proven", "observed": "2026-07-15", "observation": "formalized left antitonicity and right monotonicity and passed the canonical narrow check"}]
lean_file: "formalization/Formalization/EHP/Dependencies/A1CosineTransitionMonotonicity.lean"
---
<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/ENT/atoms/A1-cosine-endpoint-evaluations.md|A1-cosine-endpoint-evaluations]]

<!-- atom-query:graph-dependencies:end -->






























































# A1 source atom: cosine transition monotonicity

## Status

`proven`

## Statement

Cosine is decreasing on `[2π/3, π]` and increasing on `[π,4π/3]`.
Consequently, using the endpoint-value atom, `cos y ≤ -1/2` for every
`y ∈ [2π/3,4π/3]`.

## Human proof

The derivative `-sin y` is nonpositive on `[0,π]` and nonnegative on
`[π,2π]`. The mean-value theorem gives the two monotonicity claims. Splitting
at `π`, each point in `[2π/3,4π/3]` is bounded above by the corresponding
endpoint value `-1/2`.

## Dependencies and smaller children

- `A1-cosine-endpoint-evaluations`;
- sign of sine on `[0,π]` and `[π,2π]`;
- one-variable derivative monotonicity theorem.

## Source correspondence

This is the exact real-variable step behind the NPS Section 6.1, p. 26,
vertical transition-layer decay estimate.

## Lean proof and verification

The two monotonicity inequalities are formalized in
[`A1CosineTransitionMonotonicity.lean`](../../../formalization/Formalization/EHP/Dependencies/A1CosineTransitionMonotonicity.lean).
The left interval uses Mathlib's antitonicity of cosine on `[0,π]`; the right
interval is reflected by `cos (2π-t)=cos t`.

Checked successfully with:

```sh
./scripts/check-lean-file.sh Formalization/EHP/Dependencies/A1CosineTransitionMonotonicity.lean
```
