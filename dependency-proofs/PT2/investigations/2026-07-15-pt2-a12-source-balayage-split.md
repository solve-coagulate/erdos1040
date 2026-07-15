# PT2 A12 source split

## Status

in-progress

## Date

2026-07-15

## Primary Question

What is the exact source leaf for `A12-one-pole-balayage`, and how should it
be separated from the project sign/domain translation?

## Read First

- `dependency-proofs/PT2/atoms/A12-one-pole-balayage.md`
- `dependency-proofs/PT2/atoms/A12-one-pole-balayage-proof-tree.md`
- `dependency-proofs/PT2/saff-balayage-audit.md`
- `dependency-proofs/PT2/atoms/A11-harmonic-measure.md`
- `dependency-proofs/shared/atoms/A15-polar-convention.md`
- `dependency-proofs/PT2/atoms/A13-shared-exceptional-witness.md`

## Assumptions and Conventions

- Source q.e. means the Saff outer-capacity convention.
- Project potentials are the negated source potentials.
- The filled-hull/exterior-domain translation comes from the PT1 geometry
  package, not from the source theorem itself.

## Attempt

1. The PT2 source audit records Saff Section 3, equations (3.14)--(3.16) as
   the active source for the balayage identity, with q.e. identity on `Dᶜ`
   and correction constant `c_D(μ)`.
2. The `A12` atom body already described the source identity, the project
   negation, and the Green correction, but its metadata had an empty
   dependency list.
3. The parent atom was updated to list the exact source leaf and the existing
   PT2/PT1/PT3 translation dependencies.
4. The exact source theorem was isolated into a new child atom so the parent
   can reference a concrete leaf rather than an implicit external citation.

## Checks and Counterexamples

- Confirmed that `A12` mentioned dependencies in the body while its front
  matter listed none.
- Confirmed that keeping `A12` dependent on `A13` would preserve a cycle,
  because `A13` already depends on the one-pole identity.
- Confirmed that the source audit separates the exact Saff theorem from the
  later shared-witness finiteness/atomlessness package.

## Result

Observation and tentative decomposition: the exact Saff theorem should live
in its own source leaf, and `A12` should depend on that leaf plus the PT1/PT3
translation atoms. The later `A13` packaging remains downstream.

## Promotion Decision

- Atom updated: `dependency-proofs/PT2/atoms/A12-one-pole-balayage.md`
- New atom created: `dependency-proofs/PT2/atoms/A12-saff-balayage-source-theorem.md`
- Next useful test: verify whether `A13` should depend directly on the new
  source leaf rather than on the parent identity atom.
