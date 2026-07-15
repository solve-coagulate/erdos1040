---
id: "A1-real-asymptotic-eventually-positive"
package: "ENT"
kind: "lean"
status: "proven"
depends_on: []
history: [{"status": "proven", "date": "2026-07-15", "observation": "imported from existing Markdown status"}]
lean_file: "formalization/Formalization/EHP/Dependencies/A1RealAsymptoticEventuallyPositive.lean"
---
# A1 atom: eventual positivity of the real asymptotic ratio

## Status

`proven`

## Statement

If

```text
re(E(x)) / exp(exp(x)) → 1
```

as `x → +∞`, then eventually

```text
1/2 < re(E(x)) / exp(exp(x)).
```

## Human proof

The interval `(1/2, ∞)` is a neighborhood of `1`. The definition of
convergence to `1` therefore gives an eventual membership of the ratio in that
interval, which is exactly the claimed inequality.

## Lean proof

[`A1RealAsymptoticEventuallyPositive.lean`](../../../formalization/Formalization/EHP/Dependencies/A1RealAsymptoticEventuallyPositive.lean)

## Verification

Verified with the repository-local toolchain:

```sh
./scripts/check-lean-file.sh Formalization/EHP/Dependencies/A1RealAsymptoticEventuallyPositive.lean
```

The command exited successfully (`0`).
