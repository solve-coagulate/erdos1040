# A1 atom: divergence of the real asymptotic denominator

## Status

`proven`

## Statement

Along the real axis,

```text
x ↦ exp (exp x) → +∞
```

in the filter sense `Tendsto (fun x : ℝ => exp (exp x)) atTop atTop`.

## Human proof

The inner map `x ↦ exp x` tends to `+∞` as `x` tends to `+∞`. Composing
with the same real exponential limit gives the stated divergence.

## Dependencies

- Mathlib's real-exponential `atTop` limit theorem;
- composition of filter limits.

## Lean file

[`A1RealAsymptoticGrowth.lean`](../../../formalization/Formalization/EHP/Dependencies/A1RealAsymptoticGrowth.lean)

## Verification

Formally checked with the repository-local Lean toolchain; the command exited
successfully:

```text
ELAN_HOME="$(pwd)/../.elan" \
XDG_CACHE_HOME="$(pwd)/../.cache" \
PATH="$(pwd)/../.elan/bin:$PATH" \
../.elan/bin/lake env lean \
  Formalization/EHP/Dependencies/A1RealAsymptoticGrowth.lean
```

The proof is the composition of Mathlib's two real-exponential `atTop`
limit theorems and introduces no project-defined axiom, `sorry`, or `admit`.
