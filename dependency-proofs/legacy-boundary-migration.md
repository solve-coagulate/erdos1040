# Legacy versus refactored dependency boundary

## Purpose

The repository deliberately contains a compiled historical boundary and a
separately staged refactored boundary. They must not be read as two simultaneous
claims about the theorem. This page makes the migration explicit.

## Current compiled boundary

The imported conditional theorem currently uses:

```text
ExternalInputs.PT3
CapacityGreen.PT1 pt3.isPolar
GreenBalayage.PT2 pt3.isPolar
EntireSeparator.ENT
```

The legacy PT2 record carries finite-polar-union closure locally. PT1 and PT2
state q.e. identities with separate existential and integrability fields; the
integrability fields refer to `Classical.choose` values. The potential is the
real-valued Bochner expression in `LogPotential.lean`.

This boundary is preserved as the historical compiled conditional theorem. It
is not yet a faithful source adapter for classical extended-real potential
theory, and it must not be described as the final unconditional interface.

## Intended refactored boundary

The split staging modules in
`formalization/Formalization/EHP/Dependencies/RefactoredKernel.lean.draft`,
`PT3Refactored.lean.draft`, `PT1Refactored.lean.draft`,
`PT2Refactored.lean.draft`, `ENTRefactored.lean.draft`, and
`ExternalBundle.lean.draft` use:

```text
RefactoredBoundary.PT3
PotentialKernel
RefactoredBoundary.PT1 pt3.isPolar kernel
RefactoredBoundary.PT2 pt3 kernel pt1
EntireSeparator.ENT
```

The changes are semantic:

| Concern | Legacy compiled boundary | Refactored target |
| --- | --- | --- |
| Polar vocabulary | `isPolar` plus area-nullness in PT3 | PT3 owns `isPolar`, area-nullness, and finite-union closure |
| PT2 geometry | PT2 quantifies over arbitrary PT1 values | PT2 is indexed by one selected PT1 and PT3 |
| q.e. witnesses | identity and integrability are separate fields | one named `QEPotentialWitness` carries both |
| logarithmic potential | real Bochner `Real.log ‖z-w‖` totalized at zero | shared extended-real kernel plus proved conversion where valid |
| support transfer | asserted directly in the legacy interface | source support on outer frontier is transferred using PT1 geometry |
| ENT growth | active ENT uses positive real-part divergence and retains source reality field | refactored output keeps only the fields consumed by the theorem; source reality remains inside the KLR adapter |

`BoundaryRefactor.lean.draft` is now only the index for this split graph. The
refactored boundary is not imported by the current historical theorem, but its
staging modules and adapters pass the repository's foreground dependency audit.
That is compiler evidence for the local wiring only, not for the classical
source contracts; those remain the target of the source-dependent proof or
import work.

## Migration rule

Do not silently adapt a refactored source package into the legacy theorem. In
particular, a named q.e. witness cannot be converted to the legacy separate
`Classical.choose` fields without proving that the chosen exceptional set is
the same one. The migration must either:

1. replace the public boundary with the refactored records; or
2. prove an explicit compatibility theorem whose hypotheses include every
   required witness-identification and potential-conversion fact.

The first route is preferred. Until it is implemented and checked, the
conditional theorem remains the historical real-valued interface theorem.

## Status

Status: `needs-check`.

This page is a boundary map, not a claim that the refactored records or any
external dependency have been implemented.
