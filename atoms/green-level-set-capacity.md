---
id: "green-level-set-capacity"
package: "core"
kind: "research"
status: "proven"
depends_on: []
history: [{"status": "proven", "date": "2026-07-15", "observation": "imported from existing Markdown status"}]
---
# Green-Level Set Capacity Scaling

## Status

proven

## Evidence type

`conditional-human-assembly`: the exponential normalization is elementary,
but the claim depends on Green regularity, a q.e. maximum-principle argument,
and outer-boundary capacity invariance. Its depth-first proof tree is
[`green-level-capacity-proof-tree.md`](../dependency-proofs/local-analytic/green-level-capacity-proof-tree.md).

## Statement

Let `H` be a filled compact set with `cap(H)=1`, let `Omega=C\H`, and let
`g` be the Green function of `Omega` with pole at infinity, normalized by
`g(z)-log|z| -> 0` at infinity.  For `t>0`, set

`H_t=H union {z in Omega:g(z)<=t}` and `L_t=partial H_t`.

Then `H_t` is filled, the filled hull of `L_t` is `H_t`, and

`cap(H_t)=cap(L_t)=e^t`.

## Source

- Source: review note PDF, Green-level route (see `index/source-bibliography.md`)

## Dependencies

- Green functions with pole at infinity
- maximum principle
- logarithmic-capacity normalization

## Notes

The complement of `H_t` is `{g>t}`.  It has no bounded component: on such a
component, `g` would have boundary value `t` quasi-everywhere, contrary to
the maximum principle; the irregular boundary set is polar.  Thus `H_t` is
filled.  Its Green function is `g-t`, whose asymptotic expansion is
`log|z|-t+o(1)`, proving `cap(H_t)=e^t`.  Its boundary has `H_t` as filled
hull, so it has the same capacity.

Outside the polar irregular-boundary set, `L_t` lies in `Omega` and equals
`{g=t}`.  Points in the remaining part of `L_t` lie in `partial H subset K`.
The root-compatible set is therefore `L_t`, not the full filled set `H_t`:
points of `H_t\K` cannot simply be treated as roots in `K` after a sweep. See
[`investigations/2026-07-10-green-level-threshold-audit.md`](../investigations/2026-07-10-green-level-threshold-audit.md).
