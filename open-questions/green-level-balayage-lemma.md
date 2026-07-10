# Green-Level Balayage Lemma

## Status

open

## Question

Let `H` be the filled hull of a compact `K` with `cap(K)=1`, let `g` be the
exterior Green function, and let `L_t=partial(H union {g<=t})`.  For every
`epsilon>0`, can one choose `t>0` and points `a_1,...,a_n in L_t` such that,
for `P=product_j(z-a_j)`,

`area({z in H:|P(z)|<=e^(nt)})<epsilon`?

Their harmonic-measure/identity sweep `beta=sum_j beta_(a_j)` is supported
on `K` and obeys `U^beta>=log|P|-nt` quasi-everywhere on `H`.  Can it satisfy

`area({z in H : U^beta(z) <= 0}) < epsilon`?

The support, sweep target, and normalization are now fixed by the proved
Green-level atoms, including the harmless polar irregular-boundary
qualification.  The open content is the large threshold `e^(nt)`.

## Source

- Source: review note PDF (see `index/source-bibliography.md`)

## Notes

This is the sharpened Green-level regularization problem.  A proof would feed
directly into `atoms/potential-positivity-implies-mu-zero.md`.  The
strict-capacity theorem alone gives only the unit threshold and cannot supply
this assertion; see
[`failed-approaches/green-level-capacity-lift-alone.md`](../failed-approaches/green-level-capacity-lift-alone.md).
