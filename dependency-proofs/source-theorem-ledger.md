# External source-theorem ledger

## Purpose

This ledger is the compact audit surface for the four dependency packages. A
row is complete only when the cited theorem has been checked against the exact
Lean target, including sign, domain, exceptional set, and finiteness
hypotheses. A citation in this table is provenance, not proof evidence. The
separate archived-source text comparison is in
[`investigations/2026-07-14-source-text-audit.md`](../investigations/2026-07-14-source-text-audit.md).
The source-import/formalization handoff map is in
[`source-import-packets.md`](source-import-packets.md).
The A-item to atom/source/status crosswalk is in
[`atom-source-status-audit.md`](atom-source-status-audit.md).

| ID | Package | Required fact | Source or local derivation | Current status |
| --- | --- | --- | --- | --- |
| A1 | ENT | Existence of an entire `E` real on `ℝ`, bounded on the specified strip, with `E(x) ~ exp(exp x)` | KLR, paragraph before (7), attributing the construction to Nazarov--Polterovich--Sodin, *Sign and area in nodal geometry of Laplace eigenfunctions*, Section 6 (arXiv:math/0402412); source contract isolated in `ENTSource.lean.draft` | `source-text confirmed; formal existence proof/import pending` |
| A2 | ENT | Real asymptotic implies `re(E x) → +∞` | Elementary ratio/filter proof in `ENT/proof-draft.md` and `ENTAdapter.lean.draft` | `local adapter checked; source asymptotic remains A1` |
| A3 | PT3 | Faithful extended-real planar subharmonic API and local extended-real integrability | Ransford, §§2.5--2.6 for the subharmonic definition, logarithmic example, addition, and local integrability, and §3.5 for the minus-infinity/polar convention; canonical vocabulary and `logNormE` in `PT3SubharmonicCore.lean`, source theorem contract in `PT3SubharmonicSource.lean.draft`, and API notes in `PT3/lean-api-draft.md` | `open`; core vocabulary and local value lemmas compile, source integrability/addition/subharmonicity theorems remain external |
| A4 | PT3 | Polar sets have zero planar area | Local disk-exhaustion proof from A3 in `PT3/proof-draft.md` | `needs-check`; assembly directly checked from local `ERealLIntegrable` contract |
| A5 | PT3 | Finite unions of polar sets are polar | Local finite-sum witness proof from A3 in `PT3/proof-draft.md` | `needs-check`; assembly directly checked from local subharmonic-addition contract |
| A6 | PT1 | Filled-hull compactness, inclusion, frontier, and capacity invariance | `PT1/geometry-proof-draft.md`, dedicated [`PT1/source-import-packet.md`](PT1/source-import-packet.md), and `PT1/capacity-invariance.md`; compactness, inclusion, and frontier are directly checked in `PT1Geometry.lean.draft`, while `PT1Capacity.lean` derives hull invariance from capacity reduction to `frontier (exterior E)` plus preservation of the selected exterior component | `needs-check`; local geometry, capacity equality chain, and adapter wiring checked, source topology/capacity facts remain |
| A7 | PT1 | Positive-capacity equilibrium measure of `H=filledHull(K)`, outer-boundary support, general Frostman `log(capacity)` identity, and exterior Green identity | Dedicated [`PT1/source-import-packet.md`](PT1/source-import-packet.md), [PT1 Saff audit](PT1/saff-equilibrium-audit.md); Saff Definitions 1.8/1.9 discussion and Theorem 1.12 applied to `H`, after sign conversion and then specialized at capacity one | `source-text confirmed; local adapter checked; source equilibrium implementation and shared witness remain pending` |
| A8 | PT1/PT2 fallback | Componentwise continuation of a boundary identity when a source theorem is stated only on a weaker domain | Shared q.e. maximum-principle contract in `PT1/filled-hull-continuation.md` | `fallback`; not used by the active PT1/PT2 source route |
| A9 | PT1 | Exterior Green domain, positivity, continuity, and normalization | Dedicated [`PT1/source-import-packet.md`](PT1/source-import-packet.md), [PT1 Saff audit](PT1/saff-equilibrium-audit.md); Saff Definition 3.4 and (3.1), plus domain identification | `source-text confirmed; local adapter checked; exact source domain/normalization remains pending` |
| A10 | PT1/PT2 | Extended-real potential equals the real Bochner potential where used | `potential-kernel-conversion.md`, `potential-kernel-integrability.md`, and the two corresponding `.lean.draft` files | `needs-check`; local signed-integral, measurability, and positive/negative-part proofs are checked; source component-finiteness, genuine-potential semantics, and atomlessness remain external |
| A11 | PT2 | Exterior harmonic measure is a probability supported on `frontier (greenDomain K)`, the outer boundary of the selected exterior domain | Saff, Section 3 “Balayage,” equations (3.14)--(3.16), applied to `D = ext(ℂ \\ filledHull K)` and `μ = δ_a`; Saff–Totik II.4.4 and Pritsker (5.11) are cross-checks | `source-text confirmed; local adapter checked; exact source domain/outer-boundary correspondence remains pending` |
| A12 | PT2 | One-pole balayage identity on the required whole filled hull | Saff, Section 3, equations (3.14)--(3.16), applied to the unbounded exterior component; the q.e. domain is `Dᶜ = filledHull K`, with sign conversion and Green normalization | `source-text confirmed; local adapter checked; exact source hypotheses and project Green identification remain pending` |
| A13 | PT2 | One named exceptional set carries identity, componentwise kernel finiteness, and atomlessness | Source-specific witness contract in `PT2/proof-draft.md`; local `log_kernel_integrable_of_finite` bridge in `potential-kernel-integrability.md` | `needs-check`; local witness bridge is checked, but the source must provide the canonical component integrals and null-singleton fact on the same q.e. set |
| A14 | PT1/PT2 | Null mass at the kernel singularity, or a direct extended-real identity | `atomlessness-proof-draft.md` and `Atomlessness.lean.draft`: canonical finite energy with explicit inner/outer component finiteness for equilibrium measures, polar invisibility for harmonic measure | `needs-check`; local adapter is checked, exact source theorem and product-energy API remain pending |
| A15 | PT1/PT2/PT3 | Project `isPolar` agrees with the source notion of polar/q.e. exceptional set | `PT3/polar-convention-equivalence.md` and `PolarConvention.lean.draft` | `open`; local adapter is checked, both convention directions still require proof or attributed import |

## Interpretation rules

The four external packages are:

1. PT3, including the shared polar predicate, area-nullness, and finite-union
   closure in the refactored boundary;
2. PT1, including capacity, filled-hull, equilibrium, and Green data;
3. PT2, indexed by the selected PT3/PT1 geometry and carrying the one-pole
   balayage witnesses;
4. ENT, carrying the separator function and the positive-real growth contract.

A1, A3, A6–A15 are not silently promoted to axioms by this ledger. They must
become local Lean proofs or explicitly attributed verified imports before the
conditional theorem can be migrated to the refactored boundary.

## Status

Status: `needs-check`.

The ledger is complete for the current draft boundary. It should be revised
whenever a source field, normalization, or domain changes.

## Refactored Lean-contract coverage

The following map checks the separate staging contracts against the register.
Fields listed as local are constructor consequences; every other field has an
explicit assumption ID above.

| Staging module | Contract fields or construction | Coverage |
| --- | --- | --- |
| `RefactoredKernel` | `logKernelE`, `signedERealIntegral`, `extendedLogPotential`, `logKernelFinite` | Local definitions; signed-integral conversion and source component-finiteness are A10 |
| `PT3SubharmonicCore` | normalized circle measure, canonical signed-EReal circle mean, and concrete `SubharmonicOn` definition | Local vocabulary; source theorem obligations remain A3 |
| `PT3SubharmonicSource` | local extended-real integrability, subharmonic addition, logarithmic singleton witness | A3 |
| `PT3Subharmonic` | `isPolar`, `polarSets_have_area_zero`, `finitePolarUnion` | Local consequences of A3; respectively A4 and A5 |
| `PT1Geometry` | exterior/filled-hull identities, checked complement identity, exterior openness/connectedness, closedness, boundedness, and `filledHull_sdiff_subset_interior` | A6 source geometry; compactness, inclusion, frontier, and exterior unboundedness are local consequences |
| `PT1Capacity` | `capacity`, exterior-frontier capacity reduction, locally derived `capacity_filledHull`, and checked capacity-one transport corollary | A6; the equality chain is local once the selected exterior and capacity source facts are supplied |
| `PT1Equilibrium` | probability, outer-boundary support, Green positivity/continuity, equilibrium witness, exterior identity | A7, A9, A10, A14, and A15 as applicable |
| `PT1Adapter` | support transfer and capacity-one specialization | Local adapter consequences of the PT1 source contracts |
| `PT2HarmonicMeasure` | harmonic-measure probability and outer-boundary support, indexed by PT1 (kernel only inherited through that index) | A11, with A14/A15 for singularity and polarity conventions |
| `PT2Balayage` | one-pole named witness on the filled hull | A12, A13, A10, A14, and A15 |
| `PT2Adapter` | support transfer to `K` | Local consequence of PT1 frontier inclusion |
| `ENTSource.KLRSource` | entire function, real-axis condition, strip bound, real asymptotic | A1; A2 is the local asymptotic-to-growth deduction |
| `ENTAdapter` | positive-real-part divergence and theorem-facing ENT record | Local consequence of A1/A2 |
| `PotentialKernelConversion` | a.e. congruence and real-coercion conversion | Local proof body; source applicability remains A10/A14 |
| `PotentialKernelIntegrability` | positive/negative-part and logarithmic-kernel integrability bridge | Local proof body; source component finiteness and atomlessness remain A10/A14 |
| `Atomlessness` | canonical `log(1/|z-w|)` energy, finite-energy and polar-invisibility routes | A14; diagonal/product-energy theorem remains source-dependent |
| `PolarConvention` | source-capacity/project-polar equivalence and witness conversion | A15 |

This is a coverage audit, not a claim that the A1--A15 source mathematics has
been formalized. The refactored package audit prints the same contracts
directly from Lean via `scripts/audit-lean-dependencies.sh`.
