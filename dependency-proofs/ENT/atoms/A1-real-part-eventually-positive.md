---
id: "A1-real-part-eventually-positive"
package: "ENT"
kind: "lean"
status: "proven"
depends_on: []
history: [{"status": "proven", "date": "2026-07-15", "observation": "imported from existing Markdown status"}]
lean_file: "formalization/Formalization/EHP/Dependencies/A1RealPartEventuallyPositive.lean"
---
# A1 atom: eventual positivity of the real part

## Status

`proven`

## Statement

If the A1 real-axis ratio is eventually greater than `1/2`, then
`0 < Re(E(x))` eventually.

## Human proof

For each sufficiently large `x`, the denominator `exp(exp x)` is positive.
Multiplying
`1/2 < Re(E(x)) / exp(exp x)` by that positive denominator gives
`(1/2) exp(exp x) < Re(E(x))`. The left side is positive, so
`Re(E(x)) > 0` eventually.

## Lean proof

[`A1RealPartEventuallyPositive.lean`](../../../formalization/Formalization/EHP/Dependencies/A1RealPartEventuallyPositive.lean)

## Verification

Verified with the repository-local toolchain:

```sh
./scripts/check-lean-file.sh Formalization/EHP/Dependencies/A1RealPartEventuallyPositive.lean
```

The command exited successfully (`0`).
