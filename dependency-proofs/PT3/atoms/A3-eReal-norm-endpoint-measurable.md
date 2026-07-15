---
id: "A3-eReal-norm-endpoint-measurable"
package: "PT3"
kind: "lean"
status: "proven"
depends_on: []
source: "formalization/Formalization/EHP/Dependencies/ERealFiniteAE.lean; Mathlib Borel EReal API"
lean_file: "formalization/Formalization/EHP/Dependencies/PT3A3ERealEndpointMeasurable.lean"
history: [{"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "isolated measurability of the endpoint predicate used by eRealNorm"}, {"status": "needs-check", "date": "2026-07-15", "observation": "initial narrow check found the measure-theory import for MeasurableSet was missing"}, {"status": "needs-check", "date": "2026-07-15", "observation": "the narrow check showed the guessed Measure.Basic module is not present in the pinned Mathlib build; switched to the repository umbrella import"}, {"status": "proven", "date": "2026-07-15", "observation": "focused check succeeded with ./scripts/check-lean-file.sh Formalization/EHP/Dependencies/PT3A3ERealEndpointMeasurable.lean"}, {"status": "needs-check", "date": "2026-07-15", "observation": "independent narrow check found unknown MeasurableSingletonClass theorem"}, {"status": "proven", "date": "2026-07-15", "observation": "repaired singleton-union elaboration with explicit EReal arguments; ./scripts/check-lean-file.sh Formalization/EHP/Dependencies/PT3A3ERealEndpointMeasurable.lean exited 0"}]
---
# A3 child: EReal endpoint predicate is measurable

## Statement

The predicate-valued map

```text
x ↦ (x = ⊥ ∨ x = ⊤)
```

is measurable on `EReal` with its Borel measurable structure. Equivalently,
the endpoint set `{⊥, ⊤}` is measurable, so a function defined by cases on
that set can use measurable piecewise composition.

## Recovered proof step

The two singleton endpoint sets are Borel in `EReal`; their union is therefore
measurable. The measurable indicator/case split is the part of the definition
of `eRealNorm` that assigns `⊤` at either endpoint.

## Smaller children

- measurable finite unions and measurable piecewise functions.

## Source correspondence

This is the endpoint branch in
`Formalization.EHP.Dependencies.ERealFiniteAE.eRealNorm`.

## Lean verification

The standalone theorem is in
`formalization/Formalization/EHP/Dependencies/PT3A3ERealEndpointMeasurable.lean`.
The standalone theorem passes its narrow verification with:

`./scripts/check-lean-file.sh Formalization/EHP/Dependencies/PT3A3ERealEndpointMeasurable.lean`

## Status

`proven`.
