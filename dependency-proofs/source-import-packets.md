# Source-import and formalization packets

## Purpose

This page is the handoff map for the remaining classical inputs. It does not
turn a published theorem into a Lean theorem. Each packet has two boundaries:

1. a source theorem or formally verified import that must be identified and
   attributed; and
2. a local adapter whose sign, domain, exceptional-set, and finiteness
   conversions must compile without `axiom`, `sorry`, or `admit`.

The current refactored dependency audit checks the second boundary where its
source contract is available. It does not establish the first boundary.

## Packet map

| ID | Mathematical input | Source/import packet | Local Lean packet | Remaining evidence |
| --- | --- | --- | --- | --- |
| A1 | KLR/NPS separator entire function | KLR paragraph before (7), attributed to Nazarov--Polterovich--Sodin, Section 6; archived source text and provenance in [`ENT/proof-draft.md`](ENT/proof-draft.md) and [`investigations/2026-07-14-source-text-audit.md`](../investigations/2026-07-14-source-text-audit.md) | `ENTSource.KLRSource` plus `ENTAdapter.re_tendsToInfinity_of_klrSource` and `toRefactoredENT` | Formal construction/import of `E`, with the exact real-axis asymptotic and translated-strip bound; source attribution must be retained in the module |
| A3 | Extended-real planar subharmonic API | Ransford §§2.5--2.6 and §3.5; exact conventions are recorded in [`PT3/lean-api-draft.md`](PT3/lean-api-draft.md) | `PT3SubharmonicCore.lean` fixes open-domain upper semicontinuity, no-`+∞`, finite circle means, and the mean inequality; `PT3SubharmonicSource.Source` asks only for local `ERealLIntegrable`, addition, and the logarithmic singleton witness | A faithful proof/import of those three source theorems for the concrete definition; no current Mathlib implementation was found |
| A6 | Filled-hull geometry and capacity invariance | Dedicated [`PT1/source-import-packet.md`](PT1/source-import-packet.md), Saff outer-boundary/capacity results, and the detailed [`PT1/capacity-invariance.md`](PT1/capacity-invariance.md) / [`PT1/geometry-proof-draft.md`](PT1/geometry-proof-draft.md) records | `PT1Geometry` derives compactness, inclusion, frontier transfer, and exterior unboundedness from its source geometry; `PT1Capacity` isolates capacity invariance | Formal filled-hull definition, exterior openness/connectedness, frontier theorem, and `capacity (filledHull K) = capacity K` under the exact compactness hypotheses |
| A7 | Equilibrium measure, support, and Frostman identity | Dedicated [`PT1/source-import-packet.md`](PT1/source-import-packet.md), Saff Definitions 1.8/1.9 and Theorem 1.12, applied to `H = filledHull K`; sign/normalization audit in [`PT1/saff-equilibrium-audit.md`](PT1/saff-equilibrium-audit.md) | `PT1Equilibrium.Source` and `PT1Adapter.toPT1`; support is transferred from `frontier (exterior H)` through `frontier H` to `K` locally | Formal/imported equilibrium-measure existence, probability, outer-boundary support, q.e. identity on all of `H`, and a shared exceptional set for finiteness |
| A8 | Weaker-domain q.e. continuation fallback | Classical maximum-principle route in [`PT1/filled-hull-continuation.md`](PT1/filled-hull-continuation.md) | No active dependency; the current route applies Frostman directly to `H` | Only needed if the selected source theorem cannot be applied directly to the filled hull |
| A9 | Exterior Green domain and normalization | Dedicated [`PT1/source-import-packet.md`](PT1/source-import-packet.md), Saff Definition 3.4 and equation (3.1), plus outer-domain identification; see [`PT1/saff-equilibrium-audit.md`](PT1/saff-equilibrium-audit.md) | `PT1Equilibrium.Source` supplies positivity/continuity and `PT1Adapter` exposes the project domain | Formal/imported Green function with the exact unbounded component, positivity, continuity, and `U = log(cap K) + g_K` normalization |
| A10 | Extended-real potential to real Bochner potential | Classical source potential plus canonical kernel semantics; local conversion is in [`potential-kernel-conversion.md`](potential-kernel-conversion.md) and [`potential-kernel-integrability.md`](potential-kernel-integrability.md) | `RefactoredKernel`, `PotentialKernelConversion`, and `PotentialKernelIntegrability` prove the signed-integral conversion from componentwise finiteness | Source must provide finite positive/negative canonical kernel integrals on the named q.e. complement; `Real.log 0 = 0` is not an acceptable conversion |
| A11 | Exterior harmonic measure and outer-boundary support | Saff Section 3, equations (3.14)--(3.16), applied to the exterior component and `δ_a`; cross-checks are recorded in [`PT2/saff-balayage-audit.md`](PT2/saff-balayage-audit.md) | `PT2HarmonicMeasure.Source` remains to be tightened to the same `frontier (exterior K)` support notion; the adapter will transfer it to `K` using PT1 | Formal/imported mass preservation, probability, source outer-boundary support with its inclusion in the ordinary frontier, domain identification, and polar-set invisibility if needed for atomlessness |
| A12 | One-pole balayage identity on the whole filled hull | Saff Section 3, equations (3.14)--(3.16), with the unbounded correction and sign conversion documented in [`PT2/proof-draft.md`](PT2/proof-draft.md) | `PT2Balayage.Source` and `PT2Adapter` consume a named extended-real q.e. witness | Exact source hypotheses for the unbounded exterior domain, q.e. identity on all `H`, Green normalization, and the project/source polar convention |
| A13 | One exceptional set carrying identity, kernel finiteness, and atomlessness | Source-specific witness requirement in [`PT2/proof-draft.md`](PT2/proof-draft.md) | `PolarConvention.SourceExtendedQEWitness` carries identity, canonical component finiteness, and atomlessness over one set | A formally proved/imported source theorem with the same named exceptional set, or a bundled source witness that supplies it directly |

## Import requirements

An imported Lean theorem is acceptable only if the import packet records:

- the repository, module, declaration name, and version or commit;
- the original mathematical source and attribution;
- the definitions of capacity, polarity, Green function, potential, and q.e.;
- the exact hypotheses and conclusion after translating notation;
- the sign and normalization conversion used by the project; and
- the `#print axioms` result for the imported declaration and its adapter.

A paper citation alone is not an import. Conversely, a local reimplementation
of a cited theorem must retain the citation as provenance and must not be
described as a formally verified import until its Lean proof is complete.

## Current boundary

The local source-facing adapters are now compiler-checked by
`scripts/audit-lean-dependencies.sh`. The remaining work is source
mathematics, not packaging:

- A1 and A3 require either a new formal development or an attributed verified
  import;
- A6--A9 and A11--A12 require formal capacity/Green/balayage developments or
  verified imports matching the displayed domains;
- A10 and A13 require the source extended-real potential and common-set
  finiteness facts; and
- A14--A15 remain cross-cutting prerequisites for the PT1/PT2 conversions.

Until those packets are discharged, the public theorem remains correctly
labelled as a Lean-verified conditional reduction.
