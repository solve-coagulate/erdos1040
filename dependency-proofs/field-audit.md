# Four-interface field audit matrix

This matrix maps the current Lean boundary to the independent package draft,
the intended source obligation, and the assumption register. A `needs-check`
entry is not a proof; it identifies exactly what remains to be verified.
The compact source-to-field ledger is in
[`source-theorem-ledger.md`](source-theorem-ledger.md).

## PT1 — `CapacityGreen.PT1`

| Lean field or group | Package proof | Source/derivation | Status |
| --- | --- | --- | --- |
| `capacity`, `filledHull` | [PT1 proof draft](PT1/proof-draft.md) and [geometry draft](PT1/geometry-proof-draft.md) | Capacity definition and filled-hull construction; A6 | `needs-check` |
| `filledHull_isCompact`, `subset_filledHull`, `frontier_filledHull_subset` | [PT1 geometry draft](PT1/geometry-proof-draft.md) | Compact hull geometry; A6 | `needs-check` |
| `capacity_filledHull` | [PT1 capacity invariance](PT1/capacity-invariance.md) | Locally derived from capacity reduction to `frontier (exterior E)` and exterior preservation under filling; A6 | `needs-check` |
| `equilibriumMeasure`, probability, outer-boundary support | [PT1 Saff audit](PT1/saff-equilibrium-audit.md), [PT1 proof draft](PT1/proof-draft.md) | Saff Definitions 1.8/1.9 discussion; source support on `frontier (exterior E)` and local transfer through the filled-hull frontier; A7 | `needs-check` |
| `equilibriumPotentialWitness` | [PT1 Saff audit](PT1/saff-equilibrium-audit.md), [PT1 proof draft](PT1/proof-draft.md) | One extended-real named witness for Frostman on `filledHull K`, including explicit finiteness; shared conversion supplies A10 integrability/representation | `needs-check` |
| `greenDomain`, `greenFunction` | [PT1 Saff audit](PT1/saff-equilibrium-audit.md), [PT1 proof draft](PT1/proof-draft.md) | Saff Definition 3.4 and (3.1); A9 | `needs-check` |
| `greenDomain_eq_filledHull_compl` | [PT1 geometry draft](PT1/geometry-proof-draft.md) | Exterior domain is the filled-hull complement; A6/A9 | `needs-check` |
| `greenDomain_subset_compl` | local consequence of `greenDomain_eq_filledHull_compl` and `subset_filledHull` | No longer a refactored external field | `removed from boundary` |
| Green positivity and continuity | [PT1 Saff audit](PT1/saff-equilibrium-audit.md), [PT1 source normalization](PT1/source-normalization-and-proof-draft.md) | Exterior Green theory; A9 | `needs-check` |
| `equilibriumExteriorIdentity` | [PT1 proof draft](PT1/proof-draft.md) | Exterior Green identity plus potential sign conversion; A7/A9/A10 | `open` |

## PT2 — `GreenBalayage.PT2`

| Lean field or group | Package proof | Source/derivation | Status |
| --- | --- | --- | --- |
| `harmonicMeasure` | [PT2 adapter contract](PT2/adapter-contract.md) | Harmonic measure indexed by PT1; A11 | `open` |
| probability and support | [Saff balayage audit](PT2/saff-balayage-audit.md), [PT2 proof draft](PT2/proof-draft.md) | Saff (3.14)--(3.16), source mass/support on `frontier (greenDomain K)`, plus PT1 domain/frontier transfer; A11 | `needs-check` |
| `balayagePotential` | [Saff balayage audit](PT2/saff-balayage-audit.md), [PT2 proof draft](PT2/proof-draft.md) | One extended-real named witness for Saff’s unbounded-domain identity on the filled hull, including explicit finiteness; shared conversion supplies A10; A12 | `needs-check` |
| filled-hull domain of the q.e. identity | [Saff balayage audit](PT2/saff-balayage-audit.md) | Saff (3.14)--(3.16), with `D` the unbounded exterior component, so `Dᶜ` is the whole filled hull; A12 | `needs-check` |
| matching witness integrability | [PT2 adapter contract](PT2/adapter-contract.md), [kernel integrability draft](potential-kernel-integrability.md) | Same named witness as the refactored q.e. identity; local componentwise-finiteness bridge; A13/A14 | `needs-check` |
| `finitePolarUnion` (legacy PT2 field; refactored into PT3) | [PT3 proof draft](PT3/proof-draft.md) | Finite sum of subharmonic witnesses; A3/A5 | `open` |

## PT3 — `ExternalInputs.PT3`

| Lean field | Package proof | Source/derivation | Status |
| --- | --- | --- | --- |
| `isPolar` | [PT3 proof draft](PT3/proof-draft.md) and [API draft](PT3/lean-api-draft.md) | Extended-real subharmonic witness definition; A3 | `open` |
| `polarSets_have_area_zero` | [PT3 proof draft](PT3/proof-draft.md) | Local integrability plus disk exhaustion; A4 | `needs-check` |

## ENT — `EntireSeparator.ENT`

| Lean field | Package proof | Source/derivation | Status |
| --- | --- | --- | --- |
| `E`, `E_isEntire`, `E_realOnReal` | [ENT proof draft](ENT/proof-draft.md) | KLR/NPS entire separator contract; A1 | `needs-check` |
| `stripBound`, `E_boundedOnStrip` | [ENT source normalization](ENT/source-normalization.md) | KLR paragraph before (7); A1 | `needs-check` |
| `E_re_tendsToInfinity` | [ENT proof draft](ENT/proof-draft.md) | Ratio asymptotic to positive real divergence; A2 | `needs-check` |

## Shared semantic infrastructure

| Item | Package | Status |
| --- | --- | --- |
| One shared q.e. exceptional-set witness, including atomlessness for the same complement | [boundary refactor](boundary-refactor.md) | `needs-check; local record and consumers compile; source supply remains open` |
| One shared extended-real logarithmic kernel | [boundary refactor](boundary-refactor.md) | `needs-check; canonical local definition and consumers compile; classical semantics remain source-facing` |
| Extended-real/Bochner conversion and null-singleton condition | [kernel conversion draft](potential-kernel-conversion.md), [kernel integrability draft](potential-kernel-integrability.md), `PotentialKernelConversion.lean.draft` | `needs-check; canonical kernel and local signed-integral/measurability proofs directly checked; source component-finiteness and semantics remain` |
| Equilibrium/harmonic-measure atomlessness route | [atomlessness draft](atomlessness-proof-draft.md), `Atomlessness.lean.draft` | `needs-check; local adapter compiled` |
| Source/project polarity convention equivalence | [polar convention draft](PT3/polar-convention-equivalence.md), `PolarConvention.lean.draft` | `open; local adapter compiled` |
| PT2 indexed by selected PT1 | [boundary refactor](boundary-refactor.md) | `local boundary and adapter compile; source instantiation open` |
| Removal of duplicate `PotentialTheory.lean` wrapper boundary | [Lean package index](../formalization/Formalization/EHP/Dependencies/README.md) | `pending migration` |

The matrix describes the current boundary and does not claim that any `open`
or `needs-check` item is already a Lean theorem.

## Monitored Lean-check status

The following staging drafts passed direct foreground Lean checks, with
only linter warnings where noted:

- split refactored boundary modules: `RefactoredKernel`, `PT3Refactored`,
  `PT1Refactored`, `PT2Refactored`, `ENTRefactored`, and `ExternalBundle`;
- source-to-boundary adapters: `ENTAdapter`, `PT1Adapter`, `PT2Adapter`, and
  `PT3Adapter`;
- local consequence and semantic-boundary drafts: `ERealFiniteAE`,
  `PT1Geometry`,
  `PT1Equilibrium`,
  `PT3Subharmonic`,
  `PotentialKernelConversion`, `PotentialKernelIntegrability`, `Atomlessness`,
  and `PolarConvention`.

The latest draft-first proof-body edits have now been checked directly, and a
fresh clean project build has also completed successfully. These checks are
not proofs of the four external inputs. In particular,
`PT3Subharmonic.Source` (now requiring local extended-real integrability),
`SignedERealIntegralAPI`,
`FiniteEnergySource`, the harmonic-polar
source contract, and the source-capacity equivalence still contain explicit
theorem-shaped obligations. The statuses above therefore remain
`needs-check` or `open` at the literature/source level even when their local
Lean adapters compile.

The dependency audit materializes the four local adapters and prints
`#print axioms` for their constructors and selected PT1/PT3/ENT consequences.
They report only the standard foundational dependencies `propext`,
`Classical.choice`, and `Quot.sound`; this audits local proof terms but does
not establish that the source contracts themselves have inhabitants.
