---
id: "A1-double-exponential-tail-comparison"
package: "ENT"
kind: "source"
status: "source-needed-for-decomposition"
depends_on: ["A1-exponential-tail-integrability"]
history: [{"status": "source-needed-for-decomposition", "observed": "2026-07-15", "observation": "isolated the post-substitution exponential comparison"}]
---
<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/ENT/atoms/A1-exponential-tail-integrability.md|A1-exponential-tail-integrability]]

<!-- atom-query:graph-dependencies:end -->


























































# A1 source atom: exponential comparison on the tail

## Statement

For every `t ≥ 1/2`,

```text
exp(-t) / t ≤ 2 exp(-t).
```

In particular, once the substitution `t=exp(x)/2` is made, the transformed
tail is dominated by an integrable exponential tail.

## Human proof

The hypothesis `t≥1/2` implies `0<1/t≤2`. Multiplication by the
nonnegative quantity `exp(-t)` preserves this inequality, yielding the
displayed comparison. The integral of `exp(-t)` over `[1/2,∞)` is finite by
the standard exponential-tail calculation.

## Dependencies and smaller children

- reciprocal order on positive reals;
- nonnegativity of the exponential;
- one-dimensional exponential-tail integrability.

## Source correspondence and verification

This is the explicit comparison suppressed in the double-exponential decay
estimate after NPS (6.5), Section 6.1, p. 26. No Lean check is appropriate
until the ENT package chooses its one-dimensional integral interface.
