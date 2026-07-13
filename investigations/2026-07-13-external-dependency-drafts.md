# External dependency proof-package drafts

## Status

in-progress

## Date

2026-07-13

## Primary Question

Can PT1, PT2, PT3, and ENT be refactored into independently auditable proof
packages whose complete mathematical drafts expose every imported theorem and
every normalization conversion?

## Read First

- index/human-proof-audit.md
- atoms/external-circle-capacity-one-theorem.md
- index/lean-formalization-map.md
- index/lean-interface-correspondence.md
- dependency-proofs/README.md

## Assumptions and Conventions

The project uses the potential convention

    U^mu(z) = integral log |z-w| d mu(w).

The PT1 and PT2 source literature often uses the opposite
log(1/|z-w|) convention. Capacity-one identities are therefore specialized
from the general Frostman constant only after the sign conversion is written
out. Quasi-everywhere statements use one shared polar predicate supplied by
PT3.

## Attempt

1. Archived the freely available KLR, Saff, and Pritsker papers and the KLR TeX
   source under raw/references/, with URLs and hashes.
2. Extracted the exact KLR ENT statement from its TeX source. It provides
   reality on the real axis, the required strip bound, positive asymptotic
   growth, and a coefficient estimate used only by KLR's quantitative proof.
3. Drafted the ENT adapter: real asymptotic growth implies the Lean
   positive-real-part filter field.
4. Chose the classical extended-real subharmonic definition of polar set for
   PT3. Drafted the area-null proof through local integrability and a
   countable disk exhaustion.
5. Drafted PT1 and PT2 source-normalized proofs. PT1 supplies the hull,
   equilibrium, Frostman, and Green steps; PT2 supplies harmonic measure and
   the one-pole identity. The sign conversion and support transfer are written
   explicitly.

## Checks and Counterexamples

- The KLR source confirms that positive-real growth is stronger and safer than
  norm divergence for the ENT interface.
- The current mathlib checkout contains no ready-made planar
  logarithmic-potential Subharmonic API, so PT3 cannot yet be implemented
  honestly without building that infrastructure or importing an attributed
  theorem.
- Pritsker's equation (5.11) uses the opposite potential sign in its
  weighted-energy presentation; the adapter must not copy it verbatim.
- No conditional theorem module was changed in this attempt.
- No Lean compiler run has been used to validate the new drafts yet; the
  drafts are intentionally written before checking.

## Result

tentative argument

The four dependency packages now have source-normalized mathematical drafts.
ENT is the most direct candidate for a standalone implementation. PT3 has a
short complete mathematical proof but a substantial missing Lean subharmonic
API. PT1 and PT2 have complete proof routes conditional on standard published
potential-theory theorems, with exact source and sign/domain obligations
recorded.

## Promotion Decision

- Atom, failure record, strategy, or open question created/updated: the four
  dependency package drafts and the raw-source provenance records were created.
- Next useful test: implement the ENT asymptotic-to-filter adapter and decide
  whether PT3 is developed locally or imported through an explicitly attributed
  subharmonic theorem package.
