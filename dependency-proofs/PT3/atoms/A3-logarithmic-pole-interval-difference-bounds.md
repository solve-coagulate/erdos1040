---
id: "A3-logarithmic-pole-interval-difference-bounds"
package: "PT3"
kind: "lean"
status: "proven"
depends_on: ["A3-logarithmic-pole-parameter-cancellation"]
lean_file: "formalization/Formalization/EHP/Dependencies/PT3A3LogPoleIntervalDifference.lean"
source: "Half-open fundamental angular interval; elementary real arithmetic"
history: [{"status": "proven", "date": "2026-07-15", "observation": "recovered the strict difference bounds for two parameters in [0, 2p); canonical narrow check passed"}]
---
<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/PT3/atoms/A3-logarithmic-pole-parameter-cancellation.md|A3-logarithmic-pole-parameter-cancellation]]

<!-- atom-query:graph-dependencies:end -->















# A3 Lean atom: strict difference bounds on a fundamental interval

## Statement

If `a` and `b` lie in `[0, 2p)` with `p > 0`, then
`-2p < a - b < 2p`.

## Proof

Subtract the endpoint inequalities and close both strict bounds by linear
arithmetic. This isolates the interval part of the exponential-period
injectivity argument.

## Verification

`./scripts/check-lean-file.sh Formalization/EHP/Dependencies/PT3A3LogPoleIntervalDifference.lean`
