# PT3 source/construction split

## Status

in-progress

## Question

Can the PT3 boundary expose only the genuine planar subharmonic inputs while
proving polarity, area-nullness, and finite-union closure locally?

## Attempt

The source API was moved to `PT3SubharmonicSource.Source`. The concrete
extended-real `SubharmonicOn` predicate is now defined locally in
`PT3SubharmonicCore.lean`; the source record retains only local extended-real
integrability on compact subsets, closure under addition with an explicit
common finite point, and the logarithmic singleton witness.

`PT3Subharmonic.lean.draft` now aliases this source and contains the derived
finite-a.e., bottom-level null, singleton-polar, area-nullness, and finite-union
proofs. No polar predicate or area theorem is supplied as a source field.

## Checks

The materialized source module, its `.lean.draft` counterpart, and the
constructor draft passed monitored foreground Lean checks on 2026-07-14.
The only diagnostics are non-fatal linter warnings in the constructor draft.
No `axiom`, `sorry`, or `admit` was added.

## Remaining source obligations

The local integrability theorem, addition theorem, and logarithmic witness
still require a formal local development or
an attributed verified import. The source comparison is now anchored to
Ransford §§2.5--2.6 and §3.5; the accessible Khoruzhenko lecture notes are
recorded only as corroboration. Mathlib does not currently provide this exact
API in the project checkout. The disk-exhaustion and measure assembly are
local checked deductions once that source API exists.

## Mathlib feasibility check

The current Mathlib checkout does provide real/complex `circleAverage` and
circle-integrability infrastructure in `MeasureTheory/Integral/CircleAverage`.
That infrastructure is defined for complete normed targets and therefore does
not supply the required extended-real mean-value inequality or local
integrability theorem. No `Subharmonic`, `SubharmonicOn`, or equivalent
planar subharmonic API is present in the checked-out Mathlib sources. The
faithful next implementation step is consequently a new local extended-real
subharmonic development, not an alias to `circleAverage` or a real-valued
proxy. Its first declarations must fix the upper-semicontinuity convention,
the `+∞` exclusion, and the meaning of extended-real circle integration before
the Ransford local-integrability theorem can be stated.

## Core-definition refinement

The concrete vocabulary was then materialized as
`PT3SubharmonicCore.lean` (with the corresponding draft). The shared
`signedERealIntegral` was generalized over an arbitrary measurable space, so
the PT3 circle mean uses the same signed-EReal convention as the PT1/PT2
logarithmic potential. `SubharmonicOn` now requires an open domain, upper
semicontinuity, exclusion of `+∞`, and the closed-disk circular mean
inequality, with both positive and negative circle integrals finite before
taking their signed difference. The source record no longer accepts an arbitrary predicate named
`SubharmonicOn` or a duplicate no-`+∞` theorem; it asks only for the three
remaining source theorems.

The core definition, source contract, and constructor draft compile. A fresh
run of `scripts/audit-lean-dependencies.sh` also completed successfully across
the full refactored dependency graph and audit printer. The remaining PT3
obligation is exactly the three source theorems for this concrete definition;
the local polar, area-nullness, singleton, and finite-union deductions remain
compiler-checked consequences.

The core audit now also contains the checked theorem
`normalizedCircleMeasure_univ`, proving that the canonical circle measure has
total mass one. Its proof unfolds the local definition, uses the interval
volume formula, and verifies the `(2 * pi)⁻¹` scalar normalization explicitly.
This is a local measure-normalization fact, not one of the three external
subharmonic theorems.
The derived theorem `normalizedCircleMeasure_isProbabilityMeasure` exposes the
same fact through Mathlib's probability-measure interface.
The logarithmic witness was also centralized in the core as
`PT3SubharmonicCore.logNormE`; its exact `⊥`-locus, no-`⊤` property, and
nontrivial value at `a + 1` are compiler-checked locally. The source boundary
now imports only the remaining theorem that this canonical witness is
subharmonic.

The derived `isPolar` predicate was also audited for phantom parameters. It is
now a predicate on sets alone; the `Source` value appears only in the theorem
arguments that prove area-nullness and finite-union closure. This removes an
unused parameter from the mathematical boundary.

## Connected-domain correction

An audit of the source quantifiers found that global nontriviality alone was
too weak for a theorem asserting compact-local integrability on an arbitrary
open domain: on a disconnected domain, a subharmonic function may be finite on
one component and identically `-∞` on another. The source fields
`locally_eRealIntegrable_on_compact` and `subharmonic_add` now therefore take
`IsConnected Ω`. The local PT3 proof supplies `isConnected_univ` in every use,
so this narrows the source contract without changing the intended theorem.
Both materialized source files and the constructor draft pass after this
correction; the full dependency audit also passes with only existing linter
warnings.

## Promotion decision

Update the PT3 package README and module map with the split. The constructor
draft was rechecked after the clean rebuild and passes with linter warnings
only. Keep this investigation `in-progress` until the source subharmonic
theory is proved or formally imported with a convention-equivalence audit.
