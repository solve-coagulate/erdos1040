# Extension of the Smooth Capacity-One Construction

## Status

open

## Question

Which replacement for the `C^2` boundary hypotheses is sufficient to extend
the smooth capacity-one construction to every compact `K` with `cap(K)=1`?

More specifically, can one construct, for each `epsilon>0`, a finite positive
measure supported on `K` whose logarithmic potential is positive outside a
set of area less than `epsilon`, without assuming that the equilibrium measure
has a density bounded above and below relative to arclength?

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
