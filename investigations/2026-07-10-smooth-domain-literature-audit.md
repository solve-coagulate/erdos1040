# Smooth Capacity-One Literature Audit

## Status

inconclusive

## Date

2026-07-10

## Primary Question

Which literature results cited by the raw note need theorem-level extraction,
and does the capacity-one smooth-domain result extend to arbitrary compact
sets?

## Read First

- [`index/research-agenda.md`](../index/research-agenda.md)
- [`atoms/proposed-capacity-one-theorem.md`](../atoms/proposed-capacity-one-theorem.md)
- [`atoms/potential-positivity-implies-mu-zero.md`](../atoms/potential-positivity-implies-mu-zero.md)
- Krishnapur--Lundberg--Ramachandran, arXiv:2503.18270, Theorem 6 and Lemma 12

## Assumptions and Conventions

- `mu(K)` is the infimum of unit-lemniscate area over monic polynomials with
  all zeros in `K`.
- Logarithmic potentials use `U^sigma(z)=integral log|z-a| d sigma(a)`.

## Attempt

1. The raw long note was searched for its two current-literature assertions.
   It cites Ghosh--Ramachandran for the compact `cap(K)>1` theorem and
   Krishnapur--Lundberg--Ramachandran for the capacity-one smooth-domain
   theorem, while saying arbitrary capacity-one compacta remain open.
2. The raw-retirement audit was checked.  It promoted this material only to
   broad background and bibliography records, not to a theorem atom.
3. The cited 2026 preprint was checked directly.  Its abstract proves the
   compact `cap(K)>1` result.
4. The cited 2025 preprint was checked directly.  Its Theorem 6 proves `mu(K)=0`
   when `K` is the closure of a bounded open set with `C^2` boundary and
   `cap(K)=1`.
5. Its proof uses a zero-equilibrium-mean harmonic separator, a boundary
   potential approximation lemma, positivity obtained by adding equilibrium
   measure, equal-weight discretization, and exterior convergence to the
   equilibrium potential.
6. The proof explicitly depends on smooth-boundary density and collar-control
   properties and therefore does not establish the arbitrary-compact target.

## Checks and Counterexamples

- The source abstract can sound broader than its theorem statement.  Theorem
  6 itself has the `C^2` hypothesis, and the paper subsequently says that it
  proves the conclusion only for smooth enough capacity-one compacta.
- The raw note's statement that smooth-domain situations are covered is thus
  correct but insufficiently extracted for active use.

## Result

observation

The two external results named by the raw note now have theorem-level records.
The smooth-domain result does not solve the goal for arbitrary compact sets;
the exact remaining issue is extending or replacing its three smooth-boundary
inputs.

## Promotion Decision

- Atom created: [`atoms/smooth-capacity-one-theorem.md`](../atoms/smooth-capacity-one-theorem.md)
- Atom created: [`atoms/strict-capacity-theorem.md`](../atoms/strict-capacity-theorem.md)
- Open question created: [`open-questions/smooth-to-arbitrary-extension.md`](../open-questions/smooth-to-arbitrary-extension.md)
- Exact blocker: no argument presently transfers the signed-potential
  approximation, positive domination, and small-collar estimates to an
  arbitrary capacity-one compact.
