---
id: "A1-bounded-error-ratio"
package: "ENT"
kind: "lean"
status: "proven"
depends_on: ["A1-exp-exp-bounded-error-ratio"]
history: [{"status": "proven", "observed": "2026-07-15"}, {"status": "needs-check", "observed": "2026-07-15", "observation": "streaming audit found Lean errors"}, {"status": "proven", "observed": "2026-07-15", "observation": "narrow Lean check passed with the canonical wrapper"}]
lean_file: "formalization/Formalization/EHP/Dependencies/A1BoundedErrorRatio.lean"
---
<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/ENT/atoms/A1-exp-exp-bounded-error-ratio.md|A1-exp-exp-bounded-error-ratio]]

<!-- atom-query:graph-dependencies:end -->






























































# A1 atom: bounded error gives the normalized asymptotic

## Status

`proven`

## Statement

If `d(x) → +∞` and `|f(x)-d(x)|` is eventually bounded, then
`f(x)/d(x) → 1`.

## Role in A1

This is the local conversion of NPS's bounded-error estimate (6.4) to the
ratio asymptotic used by the KLR/ENT contract. It does not prove the NPS
construction or its uniform bound.

## Lean proof and verification

[`A1BoundedErrorRatio.lean`](../../../formalization/Formalization/EHP/Dependencies/A1BoundedErrorRatio.lean)

The canonical narrow check passed on 2026-07-15:

```sh
./scripts/check-lean-file.sh Formalization/EHP/Dependencies/A1BoundedErrorRatio.lean
```
