---
id: "balayage-potential-identity"
package: "core"
kind: "research"
status: "proven"
depends_on: []
history: [{"status": "proven", "date": "2026-07-15", "observation": "imported from existing Markdown status"}]
---
# Balayage Potential Identity from a Green Level

## Status

proven

## Evidence type

`source-required composite`: the claim is a one-pole source theorem plus
domain, sign, exceptional-set, and support translations. Its depth-first proof
tree is [`one-pole-balayage-proof-tree.md`](../dependency-proofs/local-analytic/one-pole-balayage-proof-tree.md).

## Statement

Let `H` be filled with `cap(H)=1`, put `Omega=C\H`, and let `g` be its
exterior Green function normalized by `g(z)-log|z| -> 0`.  For `a in Omega`,
let `beta_a` be harmonic measure for `Omega` with pole `a`, regarded as a
probability measure on `partial H`.  Then, on `H` quasi-everywhere,

`U^beta_a(z) = log|z-a| - g(a)`.

If `H` is the polynomial hull of a compact `K`, then `partial H subset K`;
thus `beta_a` is supported on `K`.

## Source

- I. E. Pritsker, *Small polynomials with integer coefficients*,
  arXiv:math/0101166, equation (5.11), which cites Saff--Totik, Theorem
  II.4.4.  Pritsker writes potentials using `log(1/|z-a|)`; reversing that
  sign gives the displayed formula.

## Dependencies

- harmonic measure / logarithmic balayage
- exterior Dirichlet problem, quasi-everywhere formulation
- Green functions with pole at infinity

## Notes

For fixed `z in H`, the function of `a` on the right is harmonic on `Omega`,
has boundary values `log|xi-z|` quasi-everywhere, and tends to zero after
the boundary datum is removed at infinity.  Harmonic-measure representation
of that Dirichlet solution gives the displayed equality.  Irregular boundary
points are handled by the standard quasi-everywhere balayage convention.

The target is specifically `partial H`, not an unspecified copy of `H`; this
makes the swept measure root-compatible.  Full convention check is in
[`investigations/2026-07-10-green-level-threshold-audit.md`](../investigations/2026-07-10-green-level-threshold-audit.md).

For the inclusion `partial H subset K`, if a boundary point of `H` had
positive distance from the compact set `K`, a small disk around it would avoid
`K` and meet the unbounded complementary component, putting the point outside
the filled hull.  This is impossible.
