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
- The current PT1/PT2 `Classical.choose` integrability fields do not visibly
  bind the same exceptional set as the q.e. identity. This is an interface
  mismatch to repair or explicitly strengthen before constructing an adapter.
- The current real-valued `logPotential` totalizes the kernel at zero, whereas
  classical logarithmic potentials are extended-real. This is a semantic
  conversion obligation, not a harmless implementation detail.
- PT2 currently stores `harmonicMeasure` independently of PT1 while its
  conclusions quantify over arbitrary PT1 geometries. A faithful adapter must
  tie PT2 to the selected PT1 or make the measure explicitly depend on PT1.
- `PotentialTheory.lean` is a duplicate legacy wrapper boundary, not an
  additional dependency; its unused PT3 argument and redundant ENT norm-growth
  field are recorded for removal from the final import graph.
- The active ENT boundary has now removed the redundant norm-growth field; the
  remaining source contract is entire regularity, real-axis reality, the strip
  bound, and positive real-part divergence.
- The shared real/extended logarithmic-potential conversion requires a
  null-singleton condition at each kernel singularity in addition to Bochner
  integrability. This is now recorded as A14 rather than being hidden inside
  the phrase “semantic conversion.”
- PT1 filled-hull geometry now has a separate draft: compactness, inclusion,
  and frontier inclusion are elementary consequences of the component
  definition. The capacity module now proves its hull-invariance equality
  chain from two named outer-boundary source facts, which remain classical.
- PT3 now has an explicit adapter contract exposing the direct finite-a.e.
  theorem needed for the `-∞` locus; `Integrable (u.toReal)` alone is not a
  valid substitute because `toReal` totalizes both infinities.

## Result

tentative argument

The four dependency packages now have source-normalized mathematical drafts.
ENT is the most direct candidate for a standalone implementation. PT3 has a
short complete mathematical proof but a substantial missing Lean subharmonic
API. PT1 and PT2 have complete proof routes conditional on standard published
potential-theory theorems, with exact source and sign/domain obligations
recorded.

The complete proof-draft files now also expose the shared exceptional-set and
extended-real-potential obligations rather than hiding them in a future Lean
adapter.
The uncompiled boundary signature draft now records the proposed PT2-to-PT1
dependency and the named q.e. witness. No imported theorem path has been
changed.
The shared kernel conversion is drafted in
[`dependency-proofs/potential-kernel-conversion.md`](../dependency-proofs/potential-kernel-conversion.md),
and the PT1 geometry and PT3 adapter contracts are separately indexed from
their source-dependent proof drafts.
Uncompiled Lean-shaped PT1 and PT2 adapters now expose the outer-boundary
support transfer and the selected-PT1 dependency explicitly; they remain
outside the Lake graph and have been checked only by the dedicated foreground
staging audit.
The refactored boundary now also assigns finite-polar-union closure to PT3,
and the legacy-versus-refactored distinction is recorded in
[`dependency-proofs/legacy-boundary-migration.md`](../dependency-proofs/legacy-boundary-migration.md).
The A14 atomlessness route is drafted separately in
[`dependency-proofs/atomlessness-proof-draft.md`](../dependency-proofs/atomlessness-proof-draft.md).
The complete source-to-field ledger is now maintained in
[`dependency-proofs/source-theorem-ledger.md`](../dependency-proofs/source-theorem-ledger.md),
with every unresolved row explicitly marked rather than inferred from a
general literature citation.
The newly isolated A15 draft records the equivalence between the shared
subharmonic polar predicate and the capacity-zero q.e. convention.
The field-usage audit now separates theorem-consumed fields from
adapter-only geometry/source fields and legacy-only surplus fields.
The PT3 package now also has a full proof-order Lean-shaped draft from an
abstract subharmonic API through area-nullness, finite-union closure, and the
refactored PT3 constructor. It remains uncompiled by design.
### Earlier fallback analysis

The filled-hull continuation audit was tightened: PT1 can retain its original
Frostman exceptional set, but PT2 cannot pass from outer-support data to inner
holes without an explicit q.e. boundary-coverage hypothesis.
The remaining assumptions are now enumerated in
[`dependency-proofs/assumption-register.md`](../dependency-proofs/assumption-register.md).
The PT1 G4b and PT2 B2b domain gaps have been reduced to the shared
q.e.-harmonic-continuation contract in
[`dependency-proofs/PT1/filled-hull-continuation.md`](../dependency-proofs/PT1/filled-hull-continuation.md).
The corresponding Lean-shaped contract is now isolated in
`formalization/Formalization/EHP/Dependencies/FilledHullContinuation.lean.draft`;
its PT1/PT2 application records carry the source instance explicitly. The
human draft now gives the complete componentwise argument conditional only on
the source-specific q.e. maximum principle and its stated boundary-limit
hypotheses.

The continuation audit also records the local/global exceptional-set
distinction: the global named polar set is restricted to each component
boundary when the q.e. maximum principle is applied. PT1 can retain the
original Frostman set because component interiors are proved exactly; PT2
still requires an explicit boundary-coverage theorem for every inner hole.

### Subsequent source re-audit

The preceding continuation conclusion is now superseded for the active source
route. PT1 can apply Frostman directly to `H=filledHull(K)`, using capacity
invariance to obtain `cap(H)=cap(K)` and using `frontier(H) ⊆ K` only for
support transfer. This removes the PT1 continuation assumption entirely.

For PT2, Saff's unbounded-domain balayage formulas (equations (3.14)--(3.16))
state the potential identity quasi-everywhere on the complement of the
exterior domain. Taking that domain to be the unbounded component of
`ℂ \ H` makes the q.e. domain the whole filled hull, and the correction
constant is `g_H(a,∞)`. The active PT2 draft now uses this direct source route;
the componentwise continuation package is retained only as a fallback if a
future source adapter chooses a weaker formulation. The remaining checks are
the exact source hypotheses, shared exceptional-set integrability, and the
extended-real/real-potential conversion.

The corresponding source audit is now isolated in
[`dependency-proofs/PT2/saff-balayage-audit.md`](../dependency-proofs/PT2/saff-balayage-audit.md).
It records that Saff’s equations provide the swept-measure mass and boundary
support together with the unbounded-domain q.e. identity, while the project
adapter must still prove the exterior-domain hypotheses, identify Saff’s Green
function with the project object, transfer outer-boundary support to `K`, and
carry one common polar exceptional set through the real-kernel conversion.
The Saff equations do not by themselves discharge that last integrability
obligation.

### ENT provenance refinement

The NPS paper is now archived locally and its Section 6.1 pages were checked
against the KLR attribution. NPS displays the entire-function construction and
the bounded-outside-strip/double-exponential estimates (6.3)--(6.4). KLR's
paragraph before equation (7) remains the exact normalized source contract
used by the ENT adapter, including real-axis reality and the translated strip.
The two roles are separated in `raw/references/nps-section-6-audit.md`; the
adapter does not treat NPS's displayed estimates as a literal proof of every
KLR field.

## Promotion Decision

- Atom, failure record, strategy, or open question created/updated: the four
  dependency package drafts and the raw-source provenance records were created.
- Next drafting task: complete the source-adapter theorem schemas for the
  shared witness, kernel conversion, PT1-direct-to-filled-hull route, and
  PT2-unbounded-domain route, then perform a no-compiler consistency audit
  before any Lean checking. Compiler checking remains intentionally deferred.
