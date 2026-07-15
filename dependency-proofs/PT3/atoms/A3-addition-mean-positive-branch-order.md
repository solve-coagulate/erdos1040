---
id: "A3-addition-mean-positive-branch-order"
package: "PT3"
kind: "lean"
status: "proven"
depends_on: []
lean_file: "formalization/Formalization/EHP/Dependencies/PT3A3PositiveBranchOrder.lean"
source: "Mathlib EReal order API; Ransford §§2.5–2.6 addition theorem"
history: [{"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "isolated the finite-value pointwise order step for positive-part integrands"}, {"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "fixed the child interface as the monotonicity of max (toReal ·) 0 under finite EReal order; endpoint conventions remain outside this child"}, {"status": "proven", "date": "2026-07-15", "observation": "formalized finite EReal order transfer through max with zero; canonical narrow check passed"}]
---






# A3 source child: finite positive-branch order

## Statement

For finite `a b : EReal` with `a ≤ b`, define
`posBranch x := max x.toReal 0`. The selected nonnegative positive-part
representatives satisfy `posBranch a ≤ posBranch b`; the circle-mean
packaging may compose this branch with its angular parametrization.

## Recovered step

Split according to the signs of the finite values. Monotonicity of `max · 0`
on `ℝ`, together with the finite `EReal` coercion/toReal representation,
gives the order. Endpoint values are deliberately excluded; their nullity is
handled by the parent atom.

## Smaller children

- finite `EReal` values coerce from `toReal`;
- monotonicity of real `max` with zero;
- identification of the selected branch with that real maximum (the parent
  packaging obligation, not part of this numerical child).

## Exact proof boundary

The standalone numerical theorem should take four endpoint exclusions for each
of `a` and `b`, plus `a ≤ b`, and conclude
`max a.toReal 0 ≤ max b.toReal 0`. First use the finite EReal order theorem to
obtain `a.toReal ≤ b.toReal`, then apply `max_le_max` with the common bound
`0 ≤ 0`. This leaves only the branch-composition equality for the parent atom.

## Status and verification

`proven`: the standalone numerical branch is formalized with explicit finite
endpoint hypotheses. The parent remains responsible for identifying its
circle-mean integrand with this branch.

Lean verification (canonical narrow check):

`./scripts/check-lean-file.sh Formalization/EHP/Dependencies/PT3A3PositiveBranchOrder.lean`
