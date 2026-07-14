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
ELAN_HOME="$PWD/../.elan" XDG_CACHE_HOME="$PWD/../.cache" PATH="$PWD/../.elan/bin:$PATH" ../.elan/bin/lake env lean Formalization/EHP/Dependencies/A1RealAsymptoticEventuallyPositive.lean
```

The command exited successfully (`0`).
