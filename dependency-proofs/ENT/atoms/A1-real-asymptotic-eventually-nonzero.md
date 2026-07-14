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
ELAN_HOME="$PWD/../.elan" XDG_CACHE_HOME="$PWD/../.cache" PATH="$PWD/../.elan/bin:$PATH" ../.elan/bin/lake env lean Formalization/EHP/Dependencies/A1RealAsymptoticEventuallyNe.lean
```

The command exited successfully (`0`).
