---
id: "A1-horizontal-bump-source"
package: "ENT"
kind: "source"
status: "source-needed-for-decomposition"
depends_on: ["A1-horizontal-bump-normalization-integral"]
history: [{"status": "source-needed-for-decomposition", "observed": "2026-07-15", "observation": "recovered normalized flat-bump construction"}, {"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "split normalization into positivity and finite-mass child"}]
---
<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/ENT/atoms/A1-horizontal-bump-normalization-integral.md|A1-horizontal-bump-normalization-integral]]

<!-- atom-query:graph-dependencies:end -->






























































# A1 source atom: normalized horizontal bump

## Status

`source-needed-for-decomposition`

## Statement

There is a nonnegative `C∞` function `ρ : ℝ → ℝ`, supported in `(-1,0)`,
with integral one. Its cumulative function
\[
a(x)=\int_{-1}^{x}\rho(t)\,dt
\]
extended by `0` to the left and `1` to the right is smooth, takes values in
`[0,1]`, and has `a'=ρ` on `(-1,0)` and zero derivative off `[-1,0]`.

## Human proof

Take the standard flat bump `exp(-1/(1-t²))` on `(-1,1)`, translate and
rescale it to `(-1,0)`, and divide by its positive finite integral. The bump
is flat at both endpoints, so the integral extension matches all derivatives
with the constant plateaus. Nonnegativity and total mass one give the range
and the plateau values.

## Dependencies and smaller children

- existence and smoothness of the standard flat bump;
- positivity and finiteness of its integral;
- the fundamental theorem of calculus;
- flatness at the support boundary.

## Source correspondence

This recovers the horizontal factor used in NPS Section 6.1, pp. 25–26, for
the cutoff with plateaus at `x=-1` and `x=0`.

## Verification

No Lean check: there is no selected smooth-function-on-`ℝ` cutoff interface in
the ENT package.
