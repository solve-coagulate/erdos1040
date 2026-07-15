---
id: "A1-horizontal-bump-normalization-integral"
package: "ENT"
kind: "source"
status: "source-needed-for-decomposition"
depends_on: ["A1-horizontal-bump-boundary-flatness"]
history: [{"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "isolated positivity and finite normalization of the flat bump integral"}]
---
<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/ENT/atoms/A1-horizontal-bump-boundary-flatness.md|A1-horizontal-bump-boundary-flatness]]

<!-- atom-query:graph-dependencies:end -->






























































# A1 source atom: flat-bump normalization

## Statement

For the standard flat bump `q(t)=exp(-1/(1-t^2))` on `|t|<1` and zero
elsewhere, its integral `I=∫_(-1)^1 q(t) dt` is finite and strictly positive.
Consequently `rho=q/I` is nonnegative, smooth, supported in `[-1,1]`, and has
total mass one.

## Human proof

The function is continuous on the compact interval after its flat endpoint
extension, hence bounded and integrable. It is strictly positive on `(-1,1)`,
so its integral is positive. Division by `I` preserves smoothness, support,
and nonnegativity, while linearity of the integral gives `∫rho=1`.

## Dependencies and smaller children

- `A1-horizontal-bump-boundary-flatness`;
- compact-interval boundedness and integrability;
- positivity of the integral of a continuous function positive on a nonempty
  open subinterval.

## Source correspondence and verification

This is the normalization step implicit in the cutoff construction used in
NPS Section 6.1, pp. 25–26. No Lean check is appropriate: ENT has no selected
smooth-bump or real-integral interface for this construction.
