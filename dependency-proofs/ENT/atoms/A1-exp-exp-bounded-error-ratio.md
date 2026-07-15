---
id: "A1-exp-exp-bounded-error-ratio"
package: "ENT"
kind: "lean"
status: "proven"
depends_on: ["A1-real-asymptotic-denominator", "A1-real-asymptotic-growth"]
history: [{"status": "proven", "observed": "2026-07-15"}]
lean_file: "formalization/Formalization/EHP/Dependencies/A1ExpExpBoundedErrorRatio.lean"
---
<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/ENT/atoms/A1-real-asymptotic-denominator.md|A1-real-asymptotic-denominator]]
- [[dependency-proofs/ENT/atoms/A1-real-asymptotic-growth.md|A1-real-asymptotic-growth]]

<!-- atom-query:graph-dependencies:end -->






























































# A1 atom: NPS bounded error to the ENT ratio

## Status

`proven`

## Statement

If `|f(x) - exp(exp x)|` is eventually bounded, then
`f(x) / exp(exp x) → 1` as `x → +∞`.

## Role in A1

This is the direct specialization of the bounded-error conversion to the
NPS/KLR denominator. It isolates the only source-specific estimate needed for
the normalized asymptotic once the NPS construction and bounded transform are
available.

## Lean proof and verification

[`A1ExpExpBoundedErrorRatio.lean`](../../../formalization/Formalization/EHP/Dependencies/A1ExpExpBoundedErrorRatio.lean)

Checked successfully with:

```sh
./scripts/check-lean-file.sh Formalization/EHP/Dependencies/A1ExpExpBoundedErrorRatio.lean
```
