---
id: "A1-real-asymptotic-eventually-nonzero"
package: "ENT"
kind: "lean"
status: "proven"
depends_on: []
history: [{"status": "proven", "date": "2026-07-15", "observation": "imported from existing Markdown status"}]
lean_file: "formalization/Formalization/EHP/Dependencies/A1RealAsymptoticEventuallyNe.lean"
---
# A1 atom: eventual nonvanishing on the real axis

## Status

`proven`

## Statement

If `Re(E(x)) > 0` eventually on the real axis, then `E(x) ≠ 0` eventually.

## Human proof

At any sufficiently large `x`, if `E(x) = 0`, then `Re(E(x)) = 0`, contrary
to the eventual strict positivity of the real part.

## Lean proof

[`A1RealAsymptoticEventuallyNe.lean`](../../../formalization/Formalization/EHP/Dependencies/A1RealAsymptoticEventuallyNe.lean)

## Verification

Verified with the repository-local toolchain:

```sh
./scripts/check-lean-file.sh Formalization/EHP/Dependencies/A1RealAsymptoticEventuallyNe.lean
```

The command exited successfully (`0`).
