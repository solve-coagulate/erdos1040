---
id: "A1-real-asymptotic-eventually-norm-positive"
package: "ENT"
kind: "lean"
status: "proven"
depends_on: []
history: [{"status": "proven", "date": "2026-07-15", "observation": "imported from existing Markdown status"}]
lean_file: "formalization/Formalization/EHP/Dependencies/A1RealAsymptoticEventuallyNormPos.lean"
---
# A1 atom: eventual positivity of the norm

## Status

`proven`

## Statement

If `E(x) ≠ 0` eventually on the real axis, then `0 < ‖E(x)‖` eventually.

## Human proof

For every sufficiently large `x`, the norm is positive exactly when its
argument is nonzero. Apply the norm characterization pointwise to the
eventual nonvanishing hypothesis.

## Lean proof

[`A1RealAsymptoticEventuallyNormPos.lean`](../../../formalization/Formalization/EHP/Dependencies/A1RealAsymptoticEventuallyNormPos.lean)

## Verification

Verified with the repository-local toolchain:

```sh
./scripts/check-lean-file.sh Formalization/EHP/Dependencies/A1RealAsymptoticEventuallyNormPos.lean
```

The command exited successfully (`0`).
