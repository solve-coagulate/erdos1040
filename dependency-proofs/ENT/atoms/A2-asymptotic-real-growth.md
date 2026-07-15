---
id: "A2-asymptotic-real-growth"
package: "ENT"
kind: "lean"
status: "proven"
depends_on: ["A1-exp-exp-bounded-error-ratio"]
history: [{"status": "proven", "observed": "2026-07-15"}]
lean_file: "formalization/Formalization/EHP/Dependencies/A2AsymptoticRealGrowth.lean"
---
<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/ENT/atoms/A1-exp-exp-bounded-error-ratio.md|A1-exp-exp-bounded-error-ratio]]

<!-- atom-query:graph-dependencies:end -->






























































# A2 atom: real asymptotic implies positive-real growth

## Status

`proven`

This is independent of the ENT construction once A1 supplies its asymptotic
clause. The source asymptotic itself remains A1 and is not being relabelled as
local.

## Statement

Suppose `E : ℂ → ℂ` is real-valued on `ℝ` and

```text
re(E(x)) / exp(exp(x)) → 1
```

as `x → +∞`. Then

```text
Tendsto (fun x : ℝ => re(E x)) atTop atTop.
```

## Human proof atom

For an arbitrary real threshold `C`, convergence of the ratio to `1` gives
an eventual lower bound

```text
1/2 < re(E(x)) / exp(exp(x)).
```

The denominator `exp(exp(x))` tends to `+∞` and is positive. Choose a later
threshold where half the denominator exceeds `C`; multiplying the two
inequalities gives `C < re(E(x))`. For `C ≤ 0`, positivity of the same lower
bound already suffices. Combining these eventual bounds is exactly the
definition of convergence to `atTop`.

The auxiliary existence statement `∀ L C, ∃ T, L < T ∧ C < re(E T)` follows
by choosing `T` beyond both thresholds.

## Dependencies

- A1 real-axis asymptotic and reality clause;
- positivity and divergence of `exp(exp(x))`;
- elementary filter/order lemmas.

## Acceptance test

Prove the ratio-to-`atTop` theorem for the exact real/complex coercions used by
the project. The proof must use real-part growth, not merely
`‖E(x)‖ → ∞`, and must compile without an A1 source-contract parameter once
its hypotheses are passed as ordinary theorem assumptions.

## Lean proof

[`A2AsymptoticRealGrowth.lean`](../../../formalization/Formalization/EHP/Dependencies/A2AsymptoticRealGrowth.lean)

The theorem was checked narrowly with the repository-local pinned toolchain;
the command exited successfully (`0`):

```sh
./scripts/check-lean-file.sh Formalization/EHP/Dependencies/A2AsymptoticRealGrowth.lean
```
