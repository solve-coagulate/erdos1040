# External-dependency assumption register

## Purpose

This register is the audit surface for everything the eventual unconditional
Lean development still has to prove or import. “External” means a mathematical
result not currently proved in this repository; it does not mean a hidden Lean
axiom. The current compiled theorem remains conditional on the explicit
four-interface bundle.

| ID | Package | Remaining item | Current treatment | Completion evidence |
| --- | --- | --- | --- | --- |
| A1 | ENT | Existence of the separator entire function with the KLR strip contract and real asymptotic | Attributed to KLR’s statement preceding (7), referring to the NPS construction; source contract is isolated in `ENTSource.lean.draft` and adapter derivation is drafted | A formally proved/imported KLR/NPS construction plus `ENTAdapter` proof |
| A2 | ENT | Asymptotic implies positive real-part divergence | Complete elementary filter proof; staging adapter directly checked | A compiled theorem equivalent to `re_tendsToInfinity_of_klrSource`, plus a formally proved/imported source asymptotic |
| A3 | PT3 | Extended-real planar subharmonic theorem API and local integrability | The concrete `SubharmonicOn` vocabulary, normalized circle mean, and no-`+∞` property are now local in `PT3SubharmonicCore.lean`; the source theorem contract is in `PT3SubharmonicSource.lean.draft`. Ransford §§2.5--2.6 and §3.5 remain the classical anchors; the generic finite-a.e. measure lemma and PT3 constructor are directly checked | Proved/imported local integrability, subharmonic finite-sum theorem, and logarithmic singleton witness for the concrete definition |
| A4 | PT3 | Polar sets have zero planar area | Complete countable-disk proof assembled and directly checked from A3’s source contract | Compiled `polar_area_zero` theorem using the shared predicate plus a proved/imported A3 source |
| A5 | PT3 | Finite unions of polar sets are polar | Complete witness-sum proof assembled and directly checked from A3’s source contract | Compiled finite-union theorem used by PT2 plus a proved/imported A3 source |
| A6 | PT1 | Compact filled-hull geometry and capacity invariance | Compactness, inclusion, and frontier inclusion are derived in `PT1Geometry.lean.draft`; `PT1Capacity.lean` derives hull invariance from capacity reduction to `frontier (exterior E)` and the geometry fact that filling preserves the selected exterior component; those classical facts and the exterior-component topology remain external | Compiled geometry/capacity adapters plus proved/imported exterior-component and capacity-normalization source facts |
| A7 | PT1 | Positive-capacity equilibrium measure, outer-boundary support, general Frostman `log(capacity)` identity, and exterior Green identity | Apply Saff anchors (Definitions 1.8/3.4, Theorems 1.9/1.12) directly to `H`; the adapter specializes at capacity one; formal proof/import absent | Compiled equilibrium/Frostman adapter with sign conversion, capacity-one specialization, and support transfer to `K` |
| A8 | fallback only | Shared q.e. harmonic continuation across bounded complementary components | Isolated as one reusable fallback contract; the active route applies Frostman to the filled hull and uses Saff’s unbounded-domain balayage identity directly | No active theorem dependency; retain only if a chosen source formulation is weaker |
| A9 | PT1 | Exterior Green positivity/continuity and normalization | Source-normalized; formal API absent | Compiled Green-domain adapter with exact normalization |
| A10 | PT1/PT2 | Extended-real potential versus current real Bochner potential | The shared kernel is canonical and local: `PotentialKernel` is only a `PUnit` marker, while `logKernelE`, `signedERealIntegral`, and `extendedLogPotential` are fixed definitions. The named q.e. witness now requires both positive and negative canonical kernel integrals to be finite (`logKernelFinite`); a merely non-top/non-bottom signed difference was rejected as too weak because it can hide an `∞ - ∞` totalization. The positive/negative-part integrability proof, singularity measurability argument, and signed-integral conversion are directly checked; `Real.log 0 = 0` is not accepted as an extended-real conversion. | A proved local signed-integral API plus source facts giving componentwise finiteness and non-atomicity on the named exceptional-set complement |
| A11 | PT2 | Exterior harmonic measure and support on the selected PT1 outer boundary | Attributed to Saff--Totik/Pritsker; PT2-to-PT1 dependency now specified | Compiled `PT2 pt1` adapter |
| A12 | PT2 | One-pole balayage identity on the whole filled hull | Saff equations (3.14)--(3.16) applied to the exterior component; Pritsker (5.11) remains a normalization cross-check | Exact source hypotheses, domain notation, and common exceptional-set integrability |
| A13 | PT2 | One named polar exceptional set carrying identity, kernel integrability, and atomlessness | Explicit witness contract; the local `log_kernel_integrable_of_finite` theorem derives real integrability from componentwise finite canonical kernel integrals and null singleton mass on the same set | Compiled `QEPotentialWitness` construction plus genuine source extended-potential semantics |
| A14 | PT1/PT2 | Null mass at logarithmic singularities, or a direct extended-real source identity | PT3 now drafts the singleton-polar witness from `log ‖z-a‖`; `Atomlessness.lean.draft` uses the canonical energy and an explicit finite-energy record containing inner/outer component finiteness, while the polar-invisibility route remains direct; direct EReal identity remains an alternative | Proved/imported atomlessness for each relevant source measure, or an extended-real adapter that bypasses conversion |
| A15 | PT1/PT2/PT3 | Equivalence between the shared PT3 `isPolar` predicate and the source q.e./polar exceptional-set notion | Capacity-zero/project-polar equivalence and named-witness adapter directly checked in `PolarConvention.lean.draft`; same field name is not evidence | A proved convention-equivalence theorem for every imported q.e. result |

## Resolved within the local proof

The following are not remaining external assumptions once the package APIs are
available:

- ENT real-axis positivity from the ratio asymptotic;
- ENT circle-average identities for entire functions;
- PT3 countable exhaustion by closed disks;
- PT3 finite-union closure from addition of nontrivial subharmonic witnesses;
- PT1 support transfer from the outer boundary to `K` once the hull frontier
  theorem is available;
- PT2 finite positive superposition, mass, and support calculations;
- the sign conversions are explicitly derived in the PT1/PT2 drafts; their
  formal use remains part of the PT1/PT2 adapter evidence above.
- the real/extended logarithmic-potential conversion and its null-singleton
  hypothesis are tracked separately in
  [`potential-kernel-conversion.md`](potential-kernel-conversion.md).
- the atomlessness/null-singleton routes are drafted in
  [`atomlessness-proof-draft.md`](atomlessness-proof-draft.md).

## Prohibited shortcuts

The following would invalidate the audit and are not used:

- declaring any A1--A15 item with `axiom`, `sorry`, or `admit`;
- replacing the polar predicate by an empty or degenerate predicate;
- replacing positive real-part growth by norm growth;
- treating `Real.log 0` as the classical extended-real value `-∞`;
- inferring null mass at a logarithmic singularity from finite total mass;
- importing a theorem without recording its source, normalization, domain, and
  attribution.

The register is complete for the current four-interface boundary as of the
draft-first pass. It must be updated whenever a Lean field or source theorem
changes.
