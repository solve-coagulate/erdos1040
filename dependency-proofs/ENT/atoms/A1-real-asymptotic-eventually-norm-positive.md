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
ELAN_HOME="$PWD/../.elan" XDG_CACHE_HOME="$PWD/../.cache" PATH="$PWD/../.elan/bin:$PATH" ../.elan/bin/lake env lean Formalization/EHP/Dependencies/A1RealAsymptoticEventuallyNormPos.lean
```

The command exited successfully (`0`).
