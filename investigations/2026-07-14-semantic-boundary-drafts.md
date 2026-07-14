# Shared semantic-boundary drafts

## Status

in-progress

## Date

2026-07-14

## Primary Question

Can the A10, A14, and A15 obligations be expressed as explicit, reusable
Lean-shaped adapter contracts without silently assuming a classical potential,
atomlessness, or polar-set convention?

## Read First

- `index/current-status.md`
- `dependency-proofs/assumption-register.md`
- `dependency-proofs/potential-kernel-conversion.md`
- `dependency-proofs/atomlessness-proof-draft.md`
- `dependency-proofs/PT3/polar-convention-equivalence.md`

## Assumptions and Conventions

- The project potential is `∫ log ‖z-w‖ dμ` when represented as a real
  Bochner integral.
- The classical kernel is `-∞` at `w=z`; `Real.log 0` is not that value.
- A source q.e. exceptional set must be shared by the identity and the
  integrability assertion.
- No source theorem is treated as proved merely because it is put in a
  structure field; source fields are explicit contracts pending attribution
  or local formal proof.

## Attempt

1. Added `PotentialKernelConversion.lean.draft`. It separates the elementary
   almost-everywhere kernel equality from the signed-EReal integral API and
   states the exact conversion theorem under singleton-nullness and Bochner
   integrability.
2. Added `Atomlessness.lean.draft`. It records the finite-energy route for
   equilibrium measures and the polar-invisibility route for exterior
   harmonic measures. Both produce the exact `∀ a, μ {a}=0` output required by
   the kernel conversion.
3. Added `PolarConvention.lean.draft`. It requires both directions between
   the source outer-capacity-zero predicate and the project subharmonic-polar
   predicate, then constructs the shared named q.e. witness without allowing
   identity and integrability to choose different exceptional sets.
4. Updated the package indexes and assumption register so these drafts are
   visible as implementation work rather than hidden prose obligations.
5. Added the PT3 singleton-polar theorem using the explicit extended-real
   witness `log ‖z-a‖`; A14's harmonic-measure route now requires only
   polar-set invisibility. The equilibrium route was sharpened with a
   below-truncated energy argument for a positive atom.
6. Inspected the local mathlib sources. They provide EReal conversion and
   nonnegative `lintegral` tools but no signed EReal measure integral. The
   kernel draft now defines the signed integral from positive/negative
   `toENNReal` parts and isolates the two local bridge theorems that remain.
7. Added `potential-kernel-integrability.md` and
   `PotentialKernelIntegrability.lean.draft`. These state the local compact-
   support lemma: a finite genuine extended-real logarithmic potential has an
   integrable real kernel because the positive part is bounded on compact
   support, and the finite potential excludes an infinite negative part. The
   source still has to provide genuine potential finiteness and singleton
   nullness on the same exceptional-set complement.
8. Added the PT1 Saff source audit. It matches the capacity-one normalization,
   applies Frostman directly to the filled hull, records outer-boundary support
   transfer to `K`, and separates the Green-domain facts from the shared
   extended-real/Bochner conversion.
9. Split the previously monolithic `BoundaryRefactor.lean.draft` into separate
   uncompiled Lean-shaped modules for the shared kernel, PT3, PT1, PT2, ENT,
   and the final external bundle. Adapter drafts now point at the corresponding
   package module, and the old file is only an index.
10. Ran monitored foreground checks for the split boundary, the four adapter
    drafts, `PT3Subharmonic.lean.draft`, the kernel conversion and integrability
    drafts, `Atomlessness.lean.draft`, and `PolarConvention.lean.draft`.
11. Refactored `PT3Subharmonic.Source` so its source-level field is the
    finite-a.e. theorem on compact sets. The null-measure statement used by
    the polar proof is now derived locally through `ae_iff` and
    `Measure.le_restrict_apply`.
12. Added `ERealFiniteAE.lean.draft`. Its generic theorem uses mathlib's
    `ae_lt_top` to derive `u z ≠ ⊥ ∧ u z ≠ ⊤` almost everywhere from finite
    `ENNReal` extended-real norm integral. PT3 now requests local
    `ERealLIntegrable` data and derives its finite-a.e. input through this
    theorem.
13. Drafted `signedERealIntegral_congr_ae` and the complete positive/
    negative-part proof body for
    `signedERealIntegral_coe_integral_of_integrable` in
    `PotentialKernelConversion.lean.draft`. The proof uses `Integrable.mono'`,
    `ofReal_integral_eq_lintegral_ofReal`, `ENNReal.ofReal_max`, and the
    pointwise identity `max f 0 - max (-f) 0 = f`; it does not identify
    `Real.log 0` with the classical singularity.
14. Added the standalone PT3 implementation proof draft. It separates the
    four source subharmonic facts from the locally constructed area-nullness,
    singleton-polar, and finite-union proof bodies.
15. Added standalone PT1 and PT2 implementation proof drafts. They record the
    exact construction order, sign conversion, filled-hull domain, common
    exceptional-set witness, and support-transfer steps used by the already
    drafted adapters.

## Checks and Counterexamples

- The monitored direct Lean checks passed for the staging modules above, with
  only linter warnings. The normal repository build also passed after the
  independent compact-support `Lp` empirical-root addition.
- The new `ERealFiniteAE.lean.draft` and the refactored PT3 draft also pass
  their monitored direct checks.
- The paper remains explicitly conditional and was not rebuilt.
- The drafts contain no actual `axiom`, `sorry`, or `admit` declaration;
  source/API contracts are fields of staging structures and are labelled as
  such.
- The conversion API now has a directly checked signed positive/negative-part
  proof body. This validates a local proof obligation, not an external
  mathematical assumption.
- The finite-energy diagonal argument still needs the product-measure and
  extended-energy implementation; finite total mass alone is insufficient.
- The polar convention still needs a source theorem or local proof of both
  directions; PT3 area-nullness alone is strictly too weak.
- A search of the current mathlib tree found no planar `SubharmonicOn`,
  logarithmic-capacity, Green-function, or balayage development. The external
  Lean Nevanlinna project has a harmonic-function and logarithmic-integrability
  API, but it does not provide the exact extended-real subharmonic/capacity
  interface required here, so it has not been imported as if it discharged
  PT3.
- The logarithmic-kernel integrability reduction is now a local proof draft:
  finite positive and negative canonical kernel integrals imply real Bochner
  integrability, and the logarithmic measurability argument is proved by
  continuity on the complement of the singular singleton plus measurable
  piecewise extension. Its latest draft has passed a direct foreground Lean
  check. The source still must provide those componentwise finiteness facts,
  atomlessness, and genuine extended-potential semantics.

## Result

tentative argument

The three semantic obligations now have explicit Lean-shaped boundaries and
reusable adapter outputs. PT3’s area-null proof depends on the more primitive
finite-a.e. subharmonic source theorem rather than assuming the final
null-measure field verbatim. The shared signed-EReal proof body and the PT1,
PT2, and PT3 implementation orders are drafted. The latest local drafts pass
direct checks, and a fresh clean build of the full formalization completed
successfully with warnings only; these checks do not discharge the source
mathematics for PT1--PT3 or ENT.

After the clean rebuild, the draft-only PT1, PT2, PT3, and ENT source/adapter
modules were rechecked by materializing only their staging dependencies into
the local Lean build cache. The PT3 constructor, PT1 adapter, PT2 adapter,
ENT adapter, and final refactored bundle all pass; diagnostics are limited to
non-fatal linter warnings. The repeatable foreground helper is
`scripts/audit-lean-dependencies.sh`. These are local wiring/proof checks, not
evidence that the cited potential-theory source results have been formalized.

The clean rebuild also rebuilt the local Mathlib dependency set because the
generated build artifacts had been removed. Its launch timestamp was not
captured, so no exact elapsed-time claim is recorded. Future checks should
preserve the Mathlib/package caches and rebuild only repository targets where
possible.

## Canonical-kernel correction

The first refactored audit exposed a genuine semantic hazard: the initial
`PotentialKernel` draft was an arbitrary structure containing an
`extendedLogPotential` field. Such a field could have hidden a non-logarithmic
potential behind an apparently clean PT1/PT2 interface. The boundary was
repaired by defining `logKernelE`, `signedERealIntegral`, and
`extendedLogPotential` once in `RefactoredBoundary`, then making
`PotentialKernel` the data-free marker `PUnit`. Its namespace-qualified
potential operation always unfolds to the canonical shared definition. The
stale duplicate source copies under `Dependencies/staging/` were removed so
the audit has one source of truth.

The foreground dependency audit was rerun after this correction. It passed
through the kernel conversion, PT3, PT1, PT2, ENT, final bundle, and audit
printing stages. The remaining semantic work is unchanged: the local signed
EReal conversion is checked, while the source-level potential finiteness,
atomlessness, polar-convention equivalence, and the classical PT1/PT2/PT3/ENT
theorems still require proof or attributed formal import.

The A14 atomlessness and A15 polarity-convention drafts were then checked
directly and added to the repeatable foreground audit script. The expanded
audit passes all local staging modules and prints the refactored signatures.
The finite-energy product-measure implication and the source capacity/polar
equivalence remain explicit external obligations; neither was hidden behind a
Lean axiom or a degenerate predicate.

The subsequent geometry refinement added explicit openness and connectedness
of the exterior component to the PT1 source contract, together with the local
closed-ball-complement consequence needed for its unboundedness. The first
full audit after that change exposed an adapter normal-form mismatch: `simpa`
was reducing the complement identity through `IsClosed` instead of rewriting
the exterior explicitly. The adapter was repaired with an explicit equality
between the exterior and the complement of the filled hull. A fresh
foreground run of `scripts/audit-lean-dependencies.sh` then completed
successfully through the final audit printer. Its diagnostics are limited to
the existing unused-simp-argument, deprecated-`push_neg`, and unnecessary-
`simpa` warnings. This verifies the local staging and adapter wiring only;
the source-dependent PT1 geometry, capacity, equilibrium, PT2, PT3 source
API, ENT existence, atomlessness, and polar-convention obligations remain
open in the ledger.

## Signed-integral finiteness correction

A second audit found that the earlier witness field
`extendedPotential z ≠ ⊤ ∧ extendedPotential z ≠ ⊥` did not justify the
integrability adapter. The shared signed integral is a difference of positive
and negative `ENNReal` integrals, so a finite-looking totalized difference does
not rule out both components being infinite. The field was replaced by
`logKernelFinite`, requiring both canonical component integrals to be finite.
The PT1/PT2 source contracts now expose this stronger requirement directly,
and the local integrability adapter consumes it. This is a stricter and more
auditable source obligation, not a compiler workaround.

The field-usage pass also removed the redundant refactored PT1 field
`greenDomain_subset_compl`: it is a local consequence of the domain equality
and `K ⊆ filledHull K`, so it is no longer requested from an external source.
The standalone audit now prints the canonical kernel definitions, the
componentwise finiteness predicate, and the complete refactored package/source
signatures.

## A14 energy-boundary correction

The A14 draft was then audited for the same totalization hazard. A finite
total value of an iterated signed-EReal energy does not by itself expose the
componentwise facts needed for the diagonal atom argument. The canonical
`FiniteLogEnergy` record now records, for every candidate singularity, finite
inner negative part, finite outer positive and negative parts, and the finite
total value. The source theorem
`positiveAtom_forces_infiniteEnergy` is correspondingly restricted to a
measure carrying this record. The equilibrium atomlessness adapter consumes
the record's explicit `total_ne_top` field. This is a stronger and more
auditable contract; it does not infer atomlessness from finite mass or hide an
`∞ - ∞` calculation.

The revised `Atomlessness.lean.draft`, audit printer, and full foreground
dependency audit all pass. The product-measure/diagonal proof and the source
finite-energy theorem remain external A14 obligations.

## Promotion Decision

- Updated the shared dependency-proof indexes and assumption register.
- Keep this investigation `in-progress` until the signed-EReal API,
  atomlessness source theorems, and polar-convention equivalence are either
  proved or recorded as exact external blockers.
