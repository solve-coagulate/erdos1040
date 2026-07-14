# ENT source implementation: proof-body draft

## Status

`in-progress`. The elementary adapter proof is already written in
`ENTAdapter.lean.draft`; this page fixes its source boundary and the exact
growth argument that must be formalized after the source construction is
available.

## Source data

Use the KLR/NPS construction with

```text
E : ℂ → ℂ,
Differentiable ℂ E,
im(E x) = 0 for x : ℝ,
‖E z‖ ≤ c₁ when 0 < re z and π/2 ≤ |im z|,
re(E x) / exp(exp x) → 1.
```

The entire-function existence is the source theorem. The adapter must not
reprove it by declaring a value of `E`; it must either formalize the NPS
construction or import an attributed verified result. The coefficient estimate
in KLR is not part of the current ENT interface because the conditional main
proof does not use it.

## Elementary growth proof

Given `C : ℝ`, the asymptotic gives an eventual inequality

```text
1/2 < re(E x) / exp(exp x).
```

The denominator is positive. Independently,
`exp(exp x) → +∞`, so eventually `2C < exp(exp x)`. On the intersection,

```text
(1/2) exp(exp x) < re(E x),
```

and the second inequality yields `C < re(E x)`. The intersection of these
eventual sets is exactly the `tendsto_atTop` proof of
`E_re_tendsToInfinity`. Reality on the real axis is used to ensure that the
source asymptotic controls the real part; norm divergence alone is not enough.

For later separator thresholds, combine this with
`eventually_gt_atTop L` to obtain

```text
∃ T, L < T ∧ C < re(E T).
```

This is already the body of `exists_real_re_gt_after_klrSource`.

## Boundary construction

Copy `E`, its differentiability, reality, strip constant, and strip estimate
from the source. Insert the proved positive-real divergence as the final
field. `toENT` retains the source reality field for the historical boundary;
`toRefactoredENT` drops it after the adapter has used it. No norm-divergence
field is added.

## Remaining source proof

Only the KLR/NPS entire-function construction remains on the ENT side. Its
normalization, attribution, strip region, and asymptotic are recorded in
`source-normalization.md` and `proof-draft.md`; they are not hidden in the
elementary adapter.
