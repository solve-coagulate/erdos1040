---
id: "zero-area-full-support-hull-theorem"
package: "core"
kind: "research"
status: "needs-check"
depends_on: []
history: [{"status": "needs-check", "date": "2026-07-15", "observation": "imported from existing Markdown status"}]
---
# Zero-Area Full-Support Filled-Hull Theorem

## Status

needs-check

## Evidence type

`conditional-human-assembly`: the stated special case depends on several
separate composite atoms and has no closed local proof.

## Statement

Let `K subset C` be compact with `cap(K)=1`, let `H=bK`, put
`B=partial H`, and let `omega` be the equilibrium measure. Assume:

1. `H=closure(interior(H))`;
2. `area(B)=0`;
3. `supp(omega)=B`.
4. `B` has the boundary single-layer uniqueness property in
   [`atoms/boundary-balayage-approximation.md`](boundary-balayage-approximation.md).

Then `mu(K)=0`.

## Source

- Conditional assembly using the universal harmonic separator in the proof of
  Krishnapur--Lundberg--Ramachandran (2025), together with the two proved
  boundary approximation atoms. Full argument:
  [`investigations/2026-07-10-zero-area-boundary-extension.md`](../investigations/2026-07-10-zero-area-boundary-extension.md).

## Dependencies

- the entire-function harmonic separator used in the proof of Theorem 6 of
  arXiv:2503.18270
- [`atoms/boundary-balayage-approximation.md`](boundary-balayage-approximation.md)
- [`atoms/equilibrium-density-approximation.md`](equilibrium-density-approximation.md)
- [`atoms/equilibrium-density-separator-implies-mu-zero.md`](equilibrium-density-separator-implies-mu-zero.md)

## Notes

The first source dependency produces, for every `epsilon>0`, a continuous
function `u` harmonic on `interior(H)`, with `integral u d omega=0`, and a
positive threshold `T` for which `{u<=T}` has area less than `epsilon` in
`H`. The boundary-balayage approximation gives a signed boundary measure
`theta` with `U^theta>T/2` away from that exceptional set. The density
approximation replaces `theta` in local potential-`L^1` by `s omega` with
`s` bounded. Chebyshev then gives

`area({U^(s omega)<=0} cap H)<epsilon`.

Adding a large constant to `s` makes `(M+s)omega` positive without changing
its potential on `H` almost everywhere. The bounded equilibrium-density
separator reduction completes the proof.

The status remains `needs-check` until the cited entire-function separator is
extracted with its exact normalization and the boundary single-layer uniqueness
property is established in the intended geometric class. It is a conditional
extension of the published `C^2` argument: neither an arclength density nor a
boundary collar estimate is used once those two inputs are available.
