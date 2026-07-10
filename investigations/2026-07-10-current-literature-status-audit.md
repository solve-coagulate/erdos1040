# Current Literature Status Audit

## Status

inconclusive

## Date

2026-07-10

## Primary Question

Has a cited or newer primary source already resolved the arbitrary compact
capacity-one Erdős--Herzog--Piranian assertion?

## Read First

- [`atoms/known-context.md`](../atoms/known-context.md)
- [`atoms/smooth-capacity-one-theorem.md`](../atoms/smooth-capacity-one-theorem.md)
- [`atoms/strict-capacity-theorem.md`](../atoms/strict-capacity-theorem.md)

## Assumptions and Conventions

- `mu(K)` is the infimum of unit-lemniscate area over monic polynomials whose
  zeros lie in `K`.
- The target is the unrestricted compact assertion at `cap(K)=1`.

## Attempt

1. The current arXiv record for Krishnapur--Lundberg--Ramachandran,
   arXiv:2503.18270, was read. Its abstract says that the compact unit-capacity
   problem is settled.
2. The paper's actual Theorem 6 was checked in the PDF. It assumes that `K`
   is the closure of a bounded open set with `C^2`-smooth boundary. Its proof
   uses the corresponding regular equilibrium density and a smooth-boundary
   potential approximation lemma.
3. The same paper explicitly says immediately before Proposition 14 that
   Theorem 6 only proves the claim for smooth-enough compact sets.
4. The current arXiv paper Ghosh--Ramachandran, arXiv:2604.03036, proves the
   `cap(K)>1` theorem and explicitly states that the general capacity-one case
   remains open, while citing the `C^2` theorem as the known critical result.
5. A current search also found Pendyala, arXiv:2606.17097, which gives sharp
   disk/circle asymptotics; it does not claim the arbitrary compact theorem.

## Checks and Counterexamples

- The broad abstract sentence and the exact theorem statement conflict in
  scope. The theorem statement, proof hypotheses, and independent later
  citation are the authoritative evidence for what has actually been proved.
- No source found in this audit proves or disproves the arbitrary
  capacity-one assertion.

## Result

observation

The full target remains open in the available primary literature. The
existing `C^2` extraction is mathematically correct; its surrounding
literature-status wording needed an explicit warning about the abstract.

## Promotion Decision

- Atom created: [`atoms/literature-status-capacity-one.md`](../atoms/literature-status-capacity-one.md).
- Existing source records updated with the abstract/body discrepancy.
- Exact blocker remains the arbitrary non-smooth, nonempty-interior hull case.
