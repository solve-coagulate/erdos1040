# PT2 A13 shared exceptional witness

## Status

in-progress

## Date

2026-07-16

## Primary Question

What is the smallest explicit dependency package for the shared PT2
exceptional witness, and how should the atom graph record it?

## Read First

- `dependency-proofs/PT2/atoms/A13-shared-exceptional-witness.md`
- `dependency-proofs/PT2/atoms/A13-shared-exceptional-witness-proof-tree.md`
- `dependency-proofs/PT2/proof-draft.md`
- `dependency-proofs/PT2/saff-balayage-audit.md`
- `dependency-proofs/source-import-packets.md`
- `dependency-proofs/assumption-register.md`

## Assumptions and Conventions

- The witness must be one set used for identity, kernel finiteness, and
  atomlessness.
- PT3 finite unions are local once the witness sets are named.
- The source identity is routed through `A12-one-pole-balayage`, not repeated
  directly here.

## Attempt

1. The PT2 proof draft already separates the witness into a one-set polar
   exception, componentwise kernel finiteness, and the null-singleton route.
2. The atom body listed the required dependencies, but its front matter still
   had an empty `depends_on` list, so the atom remained a frontier leaf.
3. The smallest honest graph fix is to make the existing dependencies explicit
   rather than inventing another adapter layer.
4. The current graph now points at the source identity, PT3 polarity/finiteness
   closure, the local kernel conversion, atomlessness, and polarity
   convention.

## Checks and Counterexamples

- Confirmed that `A13` was structurally similar to the earlier `A12`
  metadata gap.
- Confirmed that the body already named the source-side blockers, so no new
  mathematical statement was needed to justify the dependency list.
- Confirmed that a new child atom would duplicate the existing witness split
  without adding a distinct proof obligation.

## Result

Observation: `A13` is a dependency packaging node, not a fresh theorem leaf.
Making its dependencies explicit is the right structural repair; the next
mathematical work remains in `A10`, `A14`, and the PT3 closure atoms.

## Promotion Decision

- Atom updated: `dependency-proofs/PT2/atoms/A13-shared-exceptional-witness.md`
- Next useful test: rerun the root frontier query and confirm `A13` is no
  longer a frontier leaf.
