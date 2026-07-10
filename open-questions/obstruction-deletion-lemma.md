# Obstruction-Deletion Lemma

## Status

superseded

## Question

Can one always delete a set of arbitrarily small area from `H` so that no
absolutely continuous probability measure supported on the remainder
represents the equilibrium moment functional on `P(H)`?

Equivalently, can one choose compact `L subset H` with
`area(H\L)<epsilon` and no absolutely continuous probability measure
`lambda` supported on `L` satisfying `U^lambda<=0` quasi-everywhere on `K`?

## Source

- Source: review note PDF (see `index/source-bibliography.md`)

## Notes

The equivalence now uses the proved
[`atoms/obstruction-implies-representation.md`](../atoms/obstruction-implies-representation.md).
Together with the proved `L^1` bridge, exterior buffer, discretization, and
area transfer, this deletion statement would prove the full arbitrary-compact
capacity-one theorem. It is no longer needed: the external-circle construction
proves the positive-potential statement directly; see
[`atoms/external-circle-capacity-one-theorem.md`](../atoms/external-circle-capacity-one-theorem.md).
