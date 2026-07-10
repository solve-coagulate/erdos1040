# Extension of the Smooth Capacity-One Construction

## Status

superseded

## Question

Which replacement for the `C^2` boundary hypotheses is sufficient to extend
the smooth capacity-one construction to every compact `K` with `cap(K)=1`?

More specifically, can one construct, for each `epsilon>0`, a finite positive
measure supported on `K` whose logarithmic potential is positive outside a
set of area less than `epsilon`, without assuming that the equilibrium measure
has a density bounded above and below relative to arclength?

An exact sufficient formulation is: can one find a real
`s in L^infinity(omega_K)` such that `U^(s omega_K)>0` outside a set of area
less than `epsilon` in the filled hull? By
[`atoms/equilibrium-density-separator-implies-mu-zero.md`](../atoms/equilibrium-density-separator-implies-mu-zero.md),
this would prove the target.

## Source

- The gap is isolated by comparing Theorem 6 and Lemma 12 of Krishnapur,
  Lundberg, and Ramachandran (2025) with the arbitrary-compact target; see
  [`index/bibliography.md`](../index/bibliography.md).

## Dependencies

- [`atoms/smooth-capacity-one-theorem.md`](../atoms/smooth-capacity-one-theorem.md)
- [`atoms/potential-positivity-implies-mu-zero.md`](../atoms/potential-positivity-implies-mu-zero.md)
- [`open-questions/potential-positivity-lemma.md`](potential-positivity-lemma.md)

## Notes

The smooth proof relies on three linked inputs: approximation of zero-mean
harmonic functions by boundary logarithmic potentials, domination of a signed
approximant by a positive equilibrium-density term, and small area of a
boundary collar.  Any general proof must replace all three or bypass them.
The sharp disk/circle construction supplies the same bounded-density
separator by Fourier/Faber methods, but those methods currently depend on an
analytic circle parametrization; see
[`investigations/2026-07-10-faber-separator-transfer-audit.md`](../investigations/2026-07-10-faber-separator-transfer-audit.md).
The balayage replacement isolates a second exact issue for rough boundaries:
[`open-questions/boundary-single-layer-uniqueness.md`](boundary-single-layer-uniqueness.md).

This extension question is no longer needed for the target theorem: the
external-circle construction bypasses boundary approximation entirely; see
[`atoms/external-circle-capacity-one-theorem.md`](../atoms/external-circle-capacity-one-theorem.md).
