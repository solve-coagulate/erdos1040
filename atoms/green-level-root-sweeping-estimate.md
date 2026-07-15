---
id: "green-level-root-sweeping-estimate"
package: "core"
kind: "research"
status: "proven"
depends_on: []
history: [{"status": "proven", "date": "2026-07-15", "observation": "imported from existing Markdown status"}]
---
# Green-Level Root-Sweeping Estimate

## Status

proven

## Evidence type

`conditional-human-assembly`: this estimate depends on the Green-level tree,
A12 one-pole balayage, A15 polarity, and a case split between exterior-level
and boundary roots. The threshold limitation is independently recorded in
[`failed-approaches/green-level-capacity-lift-alone.md`](../failed-approaches/green-level-capacity-lift-alone.md).

## Statement

Let `L_t=partial(H union {g<=t})` be the outer Green level boundary.  Suppose
`a_1,...,a_n in L_t` and put `P(z)=prod_j(z-a_j)`.  For a root in
`L_t cap Omega`, let `beta_(a_j)` be its harmonic-measure sweep onto
`partial H`; for a root in `L_t cap H subset K`, set `beta_(a_j)=delta_(a_j)`.
Let `beta=sum_j beta_(a_j)`.  Then, on `H` quasi-everywhere,

`U^beta(z)>=log|P(z)|-nt`.

## Source

- Source: review note PDF, Green-level route (see `index/source-bibliography.md`)

## Dependencies

- green-level set capacity scaling
- balayage potential identity

## Notes

Away from polar irregular boundary points, every root has `g(a_j)=t`, so the
balayage identity gives equality.  A root in the exceptional part is already
in `K`; leaving it fixed replaces `log|z-a_j|-t` by the larger
`log|z-a_j|`, proving the stated inequality.  The use of `L_t` is essential:
roots in the filled interior of `H_t` have no such exterior
harmonic-measure sweep to `K`.

The identity exposes a threshold loss: positivity of `U^beta` requires
control of `{|P|<=e^(nt)}`, not merely the unit lemniscate.  The latter gap is
real even for the disk; see
[`failed-approaches/green-level-capacity-lift-alone.md`](../failed-approaches/green-level-capacity-lift-alone.md).
