---
id: "A1-cutoff-bump-derivative-bound"
package: "ENT"
kind: "source"
status: "source-needed-for-decomposition"
depends_on: []
history: [{"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "imported from existing Markdown status"}]
---
# A1 source atom: explicit smooth cutoff derivative bound

## Status

`source-needed-for-decomposition`

## Statement

There is a real-valued (C^1) cutoff χ on ℂ, invariant under conjugation,
equal to one on

```text
{x > 0, |y| ≤ 2π/3}
```

and zero outside

```text
{x > -1, |y| ≤ 4π/3},
```

with a finite uniform bound on ∂̄χ.

## Recovered construction

Choose (a\in C^1(\mathbb R,[0,1])) with (a=0) on
((-∞,-1]), (a=1) on ([0,∞)), and bounded derivative. Choose an
even (b\in C^1(\mathbb R,[0,1])) with (b=1) on
([-2\pi/3,2\pi/3]), (b=0) outside ([-4\pi/3,4\pi/3]), and bounded
derivative. Set χ(x+iy)=a(x)b(y). Then χ is conjugation invariant,
and

```text
∂̄χ = (a'(x)b(y) + i a(x)b'(y))/2.
```

Thus ∥∂̄χ∥ is bounded by
`(∥a'∥∞+∥b'∥∞)/2`, and its support is contained in the
horizontal or vertical transition layers.

## Dependencies and smaller children

- existence of one-dimensional (C^1) plateau functions;
- product rule under the identification ℂ≃ℝ²;
- the separate horizontal and vertical support atoms;
- the convention ∂̄=(∂x+i∂y)/2.

## Source correspondence and verification

This makes explicit the cutoff compressed in NPS §6.1, pp. 25–26, before
(6.5). No Lean check is appropriate: the repository has no smooth cutoff or
∂̄ interface for planar coordinates.
