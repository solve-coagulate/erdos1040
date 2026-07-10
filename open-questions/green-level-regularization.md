# Green-Level Regularization

## Status

open

## Question

Can one build a Green-function or balayage-based regularization lemma that
produces a positive potential on almost all of `H` and survives discretization
into roots in `K`?

With the conventions now fixed, it is enough to construct roots
`a_1,...,a_n` on an outer level boundary `L_t` for which

`area({z in H:|product_j(z-a_j)|<=e^(nt)})`

is arbitrarily small.  The corresponding sweep then has positive potential
outside that area exceptional set.

## Source

- Source: review note PDF (see `index/source-bibliography.md`)

## Notes

This is the main surviving alternative route in the review note.  The
strict-capacity theorem alone controls only the unit threshold, which is
insufficient after sweeping; see
[`failed-approaches/green-level-capacity-lift-alone.md`](../failed-approaches/green-level-capacity-lift-alone.md).
