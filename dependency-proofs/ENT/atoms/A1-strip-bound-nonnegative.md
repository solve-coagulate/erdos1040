---
id: "A1-strip-bound-nonnegative"
package: "ENT"
kind: "lean"
status: "proven"
depends_on: []
history: [{"status": "proven", "date": "2026-07-15", "observation": "imported from existing Markdown status"}]
lean_file: "formalization/Formalization/EHP/Dependencies/A1StripBoundNonneg.lean"
---
# A1 atom: nonnegative strip-bound constant

## Status

`proven`

## Statement

If `‖E z‖ ≤ c₁` on the A1 region `Re z > 0` and `|Im z| ≥ π/2`, then
`0 ≤ c₁`.

## Human proof

Evaluate the strip estimate at `z = 1 + (π/2)i`. Its real part is positive and
the absolute value of its imaginary part is exactly `π/2`, so
`‖E z‖ ≤ c₁`. Since norms are nonnegative, `0 ≤ c₁` follows.

## Lean proof

[`A1StripBoundNonneg.lean`](../../../formalization/Formalization/EHP/Dependencies/A1StripBoundNonneg.lean)

The theorem is independent of the unresolved ENT construction, convergence,
strip-estimate source proof, and real-axis asymptotic-remainder leaves.

## Verification

Verified with the repository-local toolchain:

```sh
./scripts/check-lean-file.sh Formalization/EHP/Dependencies/A1StripBoundNonneg.lean
```

The command exited successfully (`0`).
