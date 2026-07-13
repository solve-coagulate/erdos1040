# Four-Interface Conditional Capacity-One Draft

## Status

completed for the Lean implementation; the complete-construction file is in
the Lake import graph and compiles in the full repository build. The theorem
remains conditional on the four explicit external interfaces.

The compiled file contains the full local theorem chain through the
capacity-one conclusion. During the source-level audit, the root-stage
comparison was made explicit: the strong law samples the normalized positive
measure, so the Lp/area-transfer comparison uses the total-mass-scaled
empirical logarithm against the unnormalized target potential. This semantic
alignment is checked by the compiled `Lp`/integral identities.

## Objective

Produce a conditional Lean theorem whose only unformalized mathematical
inputs are the four externally sourced interfaces:

1. PT1: equilibrium measure and Green theory;
2. PT2: exterior harmonic-measure balayage;
3. PT3: polar sets have zero planar area;
4. ENT: the entire separator function.

The capacity-one proof itself must derive the separator certificate, the
finite exterior-circle realization, the positive-potential estimate, and the
finite-root conclusion from those four inputs plus locally proved elementary
analysis.

## Boundary rule

`CapacityOneStageImplementation` is not part of the final conditional theorem
boundary. It is a temporary compiler scaffold and must disappear from the
final theorem statement. Likewise, `CapacityGeometry` and
`PolynomialLevelBoundary.Theorems` may not remain as unexamined extra theorem
inputs. They must either be concrete definitions with local proofs or be
absorbed into the exact PT1 vocabulary where they are genuinely part of the
external potential-theory theorem.

The final dependency graph is intended to be:

```text
PT1 ───────────────┐
PT2 ───────────────┤
PT3 ───────────────┼─> local separator/circle/positivity/root proofs
ENT ───────────────┘                         │
                                             v
                                  strictLemniscateInfimum = 0
```

The existing `LogKernel`, `RootPolynomial`, `EmpiricalRoots`, and
`AreaTransfer` results remain local proved infrastructure, not external
assumptions.

## Draft proof chain

The intended source-level proof order is:

1. Define the filled hull and capacity convention used by the target. Prove
   the compact/hull facts needed by the argument and the outer-boundary root
   reduction.
2. From ENT and PT1, prove the universal separator lemma. The output is a
   polynomial `P` with zero constant coefficient and a positive threshold `t`
   whose centered real part has a small sublevel set on the filled hull.
3. From the coefficients of `P`, prove the finite Fourier identity on a circle
   exterior to the filled hull. Add a positive constant density, partition the
   circle, and obtain finitely many exterior poles and positive weights.
4. Apply PT2 at each pole. Use its q.e. identity and PT3 to prove that the
   finite balayage measure is supported on `K` and has a positive potential
   outside a set of arbitrarily small planar area.
5. Normalize and augment the positive measure using the equilibrium measure
   and the exterior buffer. Prove the finite-disk sublevel estimate.
6. Normalize the measure to a probability measure and apply the already
   compiled Banach-valued strong law to obtain a finite repeated-root family.
   Prove the `Lp`/scalar identifications needed for the root polynomial and
   the area-transfer estimate.
7. Use the zero-area polynomial level boundary theorem, proved locally, to
   convert the closed sublevel estimate to the strict lemniscate functional.
8. Apply the already proved nonnegative-infimum/arbitrary-smallness lemma.

## Proposed Lean-facing boundary

The final theorem should have the following shape after the refactor. The
names are draft names; the important point is that no stage certificate is an
argument to the theorem.

The PT1 interface carries the capacity normalization and filled-hull
vocabulary used to state the target; these are part of PT1 rather than a
separate `CapacityGeometry` input.

```lean
structure CapacityOneExternalInputs where
  pt3 : ExternalInputs.PT3
  pt1 : CapacityGreen.PT1 pt3.isPolar
  pt2 : GreenBalayage.PT2 pt3.isPolar
  ent : EntireSeparator.ENT

theorem capacityOne_conditional_four_interfaces
    (external : CapacityOneExternalInputs) :
    ∀ K : Set ℂ, IsCompact K →
      external.pt1.logCapacity K = 1 →
      strictLemniscateInfimum K = 0 := by
  intro K hK hcap
  obtain ⟨separator⟩ := separator_from_ENT_PT1 external K hK hcap
  obtain ⟨beta, hbeta⟩ := finite_circle_balayage_from_PT1_PT2
    external K hK hcap separator
  obtain ⟨nu, hnu⟩ := positive_potential_from_separator_and_balayage
    external.pt3 K separator beta hbeta
  obtain ⟨certificate⟩ := root_certificate_from_positive_measure
    external K hK hcap nu hnu
  exact infimum_of_root_certificate K certificate
```

The four named lemmas in this draft are not permitted to be axioms. Each is
being written as a theorem body in the local draft/modules:

```lean
separator_from_ENT_PT1
finite_circle_balayage_from_PT1_PT2
positive_potential_from_separator_and_balayage
root_certificate_from_positive_measure
```

Their internal order is deliberate. In particular, the PT2 q.e. identity is
used inside the finite-circle lemma, PT3 is used only when converting the
finite polar exceptional union to area zero, and the strong-law/root-counting
machinery is used inside the root-certificate lemma. Storing any of these
four conclusions as a field of a witness would recreate the old hidden-stage
boundary.

## Draft output types

The local lemmas should return the following concrete data, which is already
close to the existing certificate vocabulary but is constructed rather than
assumed.

```lean
structure SeparatorOutput (external : CapacityOneExternalInputs)
    (K : Set ℂ) (ε : ℝ) where
  P : Polynomial ℂ
  t : ℝ
  P_constant_zero : P.coeff 0 = 0
  t_pos : 0 < t
  small_sublevel :
    volume.real {z : ℂ |
      z ∈ external.pt1.filledHull K ∧
      centeredPolynomialPotential external K P z ≤ t} < ε

structure FiniteBalayageOutput (external : CapacityOneExternalInputs)
    (K : Set ℂ) (P : Polynomial ℂ) (t : ℝ) where
  β : Measure ℂ
  β_finite : β Set.univ < ⊤
  β_nonzero : β Set.univ ≠ 0
  β_supported : β Kᶜ = 0
  exceptional : Set ℂ
  exceptional_polar : IsPolar exceptional
  approximation : ∀ z ∈ external.pt1.filledHull K \\ exceptional,
    |logPotential β z - centeredPolynomialPotential external K P z| < t / 2

theorem separator_from_ENT_PT1 ... :
    ∀ ε > 0, Nonempty (SeparatorOutput external K ε)

theorem finite_circle_balayage_from_PT1_PT2 ...
    (separator : SeparatorOutput external K ε) :
    Nonempty (FiniteBalayageOutput external K separator.P separator.t)
```

The proof of `finite_circle_balayage_from_PT1_PT2` must expose the finite
poles and weights internally. It may use a local finite-sum lemma to avoid
making those implementation details part of the final theorem, but it must
prove support, finiteness, nonzeroness, and the approximation from the Fourier
calculation and PT2. The current `ExteriorCircleRealizationWitness` stores the
last item as a field and therefore is not yet an acceptable final output type.

Its Fourier portion is drafted as:

```lean
obtain ⟨R, hR, hHcircle⟩ := choose_exterior_circle
  (external.pt1.filledHull K) (external.pt1.filledHull_isCompact K hK)
let s (θ : ℝ) := -2 * ∑ n in P.support,
  (n : ℝ) * R ^ n * ((P.coeff n) * Complex.exp (n * θ * I)).re
obtain ⟨M, hM⟩ := exists_real_gt_norm s
let λ := circleDensityMeasure R (fun θ => M + s θ)
have hλpos : ∀ θ, 0 < M + s θ := positive_circle_density hM
have hFourier : ∀ z ∈ external.pt1.filledHull K,
    ∫ a, (Real.log ‖z - a‖ - external.pt1.greenFunction K a) ∂λ a =
      centeredPolynomialPotentialExternal external K P z :=
  finite_fourier_log_circle_identity P R external.pt1 hR hHcircle
obtain ⟨arcs, points, weights, hpartition, huniform⟩ :=
  finite_uniform_partition_of_compact_circle R hR hFourier η
let β := ∑ j, weights j • external.pt2.harmonicMeasure K (points j)
have hβsupport := finite_harmonic_measure_support external.pt2
  external.pt1 K points hpartition
have hβfinite := finite_weighted_probability_sum
  external.pt2 external.pt1 K weights points
have hβapprox := finite_partition_error huniform hFourier
have hβpolar := finite_pt2_exceptional_union_isPolar
  external.pt2 external.pt3 external.pt1 K points
exact ⟨{ measure := β, ... hβsupport, hβfinite, hβpolar, hβapprox }⟩
```

The `finite_fourier_log_circle_identity` proof is elementary Fourier algebra;
the only imported potential-theory step in this section is the PT2 identity
for each sampled pole. The `finite_pt2_exceptional_union_isPolar` theorem is
the finite-union consequence already proved from the PT2 interface, with PT3
used later for area rather than for the union itself.

The separator theorem draft expands into these local lemmas rather than
assuming a `SeparatorCertificate`:

```lean
obtain ⟨A, hHdisk⟩ := exists_closedBall_contains_compact
  (external.pt1.filledHull K) (external.pt1.filledHull_isCompact K hK)
choose c hc using exists_pos_lt (2 * A) (by positivity)
obtain ⟨T, hTlarge⟩ :=
  external.ent.tendsToInfinity.eventually (eventually_gt_atTop _)

-- Circle averaging removes every positive Taylor mode.
have haverage :
    (1 / (2 * Real.pi)) * ∫ α in (0 : ℝ)..(2 * Real.pi),
      ∫ z, (external.ent.E (T + c * T * z * Complex.exp (α * I))).re
        ∂external.pt1.equilibriumMeasure K = external.ent.E T |>.re :=
  circle_average_entire_real_coefficients external.ent hK hTlarge

obtain ⟨α, hα⟩ := exists_angle_above_average haverage
let m := ∫ z, (external.ent.E (T + c * T * z * Complex.exp (α * I))).re
  ∂external.pt1.equilibriumMeasure K
let hTfun (z : ℂ) := m - (external.ent.E
  (T + c * T * z * Complex.exp (α * I))).re

have hstrip : volume.real {z : ℂ |
    z ∈ external.pt1.filledHull K ∧ hTfun z ≤ external.ent.E T / 4} < ε / 2 :=
  strip_area_estimate external.ent hHdisk hc hTlarge

obtain ⟨Q, hQapprox⟩ :=
  exists_uniform_taylor_approximation external.ent hHdisk hTlarge
let P := Q - Polynomial.C (Q.coeff 0)
refine ⟨⟨P, external.ent.E T / 8, ?_, by positivity, ?_, hstrip⟩⟩
· exact constant_coefficient_removed P
· exact centered_taylor_error_implies_sublevel_bound
    hQapprox external.pt1.equilibriumMeasure K
```

Every named item in this block is a local analytic lemma to be proved in the
separator module. The block makes the required uses of ENT and PT1 explicit:
ENT supplies differentiability, real-axis values, strip boundedness, and
growth; PT1 supplies the probability equilibrium measure and the centered
integral. No separator conclusion is supplied by the external interface.

The first of these local lemmas is now implemented in
`EntireSeparator.lean`: the mean-value theorem for an affine entire function
and its real part are proved using mathlib's `DiffContOnCl.circleAverage`,
and positive large real parameters are extracted from ENT's divergence field.
The remaining work in this stage is the parameter-growth, strip-area, and
uniform Taylor-error estimates.

`CapacityOne.lean` now also contains
`finiteBalayageOutput_of_finiteFourierApproximation`. Given finitely many
positive finite exterior weights and a local Fourier approximation estimate,
it constructs the full finite-balayage output. PT2 supplies the polar
exceptional sets and q.e. identities inside this theorem; the locally proved
PT2 superposition lemmas supply support, finite mass, and nonzeroness. Thus
the remaining finite-circle gap is the actual Fourier/density/partition
estimate, not the PT2 bookkeeping.

The later draft pass corrected the partition interface as well: its mesh
estimate is now a discrete circle-kernel estimate on the entire filled hull.
The PT2 harmonic-measure potential is substituted only afterward, outside the
finite union of PT2 polar exceptional sets. The earlier vacuous formulation
using `H \\ ⋃ i, Set.univ` has been removed from the draft chain.

On 2026-07-13, the complete source-level chain was written in
[`formalization/Formalization/EHP/CapacityOneFourInterfaceDraft.lean`](../formalization/Formalization/EHP/CapacityOneFourInterfaceDraft.lean).
It includes local separator, finite-circle, positive-potential, root, and
final four-interface theorem bodies in dependency order. It was then repaired
against the Lean APIs and added to the Lake import graph. The full repository
build now succeeds.

The positivity lemma should be a direct theorem, not a stage proposition:

```lean
theorem positive_potential_from_separator_and_balayage
    (hseparator : ∀ ε > 0, Nonempty (SeparatorOutput external K ε))
    (hbalayage : ∀ P t, P.coeff 0 = 0 → 0 < t →
      Nonempty (FiniteBalayageOutput external K P t)) :
    ∀ ε > 0, Nonempty (PositivePotentialWitness' external K ε)
```

Its proof is the existing pointwise sign calculation plus PT3, but the
exceptional set must come from the finite PT2 union rather than a supplied
polarity field.

Finally, the root lemma must start from a positive finite measure and return
the concrete root family. The strong-law route supplies repeated roots from a
finite prefix; it must also prove the disk restriction, target-potential
identification, polynomial log identity a.e., and both error budgets:

```lean
theorem root_certificate_from_positive_measure
    (ν : Measure ℂ) (hνfinite : ν Set.univ < ⊤)
    (hνnonzero : ν Set.univ ≠ 0) (hνsupported : ν Kᶜ = 0)
    (hνsublevel : volume.real {z : ℂ |
      z ∈ external.pt1.filledHull K ∧ logPotential ν z ≤ 0} < ε) :
    Nonempty (RootAreaTransferCertificate K ε)
```

This theorem is the largest remaining local formalization task. It is not
allowed to take `RootAreaTransferCertificate` itself, or its quantitative
fields, as an argument.

## Final assembly draft

After the four local construction theorems are proved, the final body should
contain no stage record and no imported level-boundary record:

```lean
theorem capacityOne_conditional_four_interfaces
    (external : CapacityOneExternalInputs) :
    capacityOneFourInterfaceStatement external := by
  intro K hK hcap
  have hseparator : SeparatorOutputConclusion external K := by
    exact separator_from_ENT_PT1 external K hK hcap
  have hbalayage : FiniteBalayageOutputConclusion external K := by
    exact finite_circle_balayage_from_PT1_PT2 external K hK hcap hseparator
  have hpositive : PositivePotentialOutputConclusion external K :=
    positivePotential_of_separator_and_finiteBalayage external K
      hseparator hbalayage
  have hroot : RootApproximationStageConclusion K := by
    exact root_approximation_from_positive_output external K hK hcap hpositive
  exact capacityOne_infimum_stage K hroot
```

The area-transfer layer now has a strict-sublevel variant, so the final draft
does not require a separate imported strict/closed boundary theorem. The
finite root set is handled by the already local a.e. root-polynomial identity.
The four external records are the only objects supplied by the caller.

The root proof draft is ordered as follows:

```lean
-- ν is first augmented by the equilibrium measure to obtain an exterior
-- buffer with a strictly positive target potential.
obtain ⟨τ, hτfinite, hτnonzero, hτsupported, hτsublevel⟩ :=
  augment_with_equilibrium_and_exterior_buffer external K hK hν

-- Normalize τ to a probability measure and choose a disk containing the
-- filled hull, all roots, and the finite-disk sublevel set.
let μ : Measure ℂ := (τ Set.univ)⁻¹ • τ
have hμprob : IsProbabilityMeasure μ := normalize_probability hτfinite hτnonzero

obtain ⟨Ω, mΩ, P, X, hXmeas, hXlaw, hXindep, hP, hstrong⟩ :=
  exists_empiricalRootApproximation R hR μ hkernel_integrable
obtain ⟨ω, hω⟩ := choose_sample_path hP hstrong
obtain ⟨n, hnpos, hnclose⟩ :=
  exists_positive_logKernel_empirical_prefix_of_path R hR μ X ω δ hδ

let roots : Fin n → ℂ := fun i => X i ω
have hroots_mem : ∀ i, roots i ∈ K :=
  sample_path_is_supported_on_K hμsupported hXlaw hω hnpos

-- Convert the Lp distance of the empirical average into the scalar L1
-- deviation used by AreaTransfer, using the root-polynomial a.e. identity.
have htarget_eq : ∀ z, target z = logPotential τ z :=
  normalized_potential_eq_target hτfinite hτnonzero
have happrox_eq : ∀ z,
    approximation z = Real.log ‖(rootPolynomial roots).eval z‖ :=
  empirical_root_polynomial_log_eq roots hnpos
have hint : Integrable (fun z => target z - approximation z)
    (volume.restrict (closedBall 0 R)) :=
  empirical_difference_integrable ...
have hsublevel : ... := finite_disk_sublevel_bound ...
have hdeviation : ... := lp_distance_to_scalar_deviation hnclose ...

exact ⟨{ n := n, roots := roots, roots_mem := hroots_mem, ... }⟩
```

The named lemmas in this block are local proof obligations, not additional
external inputs. In particular, `choose_sample_path` is a measure-theoretic
selection lemma, `sample_path_is_supported_on_K` follows from the law and the
support hypothesis, and `lp_distance_to_scalar_deviation` is an identity for
the already constructed `Lp` kernel map. The draft must not leave these as
fields in a stage implementation.

`RootApproximation.lean` now also proves the positive-index extraction from
the almost-everywhere strong law itself, so the remaining root-stage gap is
the scalar `L¹` identification, support-on-`K` path selection, normalization,
and the finite-disk/sublevel estimates—not the existence of a finite prefix.
It now also proves the countable full-measure support-path selection lemma;
support-on-`K` is no longer a structural assumption on the final empirical
root output.

The current draft audit also requires the strong-law event and the support
event to be intersected before choosing `ω`; selecting them independently is
not sufficient. The positive prefix is then reindexed to a family of type
`Fin (n + 1)`, matching the strict-lemniscate functional. Finally, the
finite-disk buffer is split into an interior filled-hull sublevel and an
exterior Green/tail sublevel; the PT1 filled-hull q.e. equilibrium-potential
interface is what controls the first part.

The 2026-07-13 draft pass corrected the mass normalization in this chain:
the strong-law `Lp` mean is first taken for the normalized probability measure,
then multiplied by `(τ Set.univ).toReal` before it is compared with the
finite-measure potential `U^τ`. The scaling is now represented explicitly in
the draft rather than using an `ENNReal` scalar on a real `Lp` space.

## Required interface corrections before code assembly

The current overlay has several temporary abstractions that must be corrected
in the draft:

- `logPotential` must not use `Real.log 0 = 0` as a pointwise replacement for
  the extended-real logarithmic potential. The local `L1` kernel may remain
  real-valued, but the PT1/PT2 interface must state the correct a.e./q.e.
  interpretation and the conversion lemmas must be explicit.
- PT1 must expose the exact capacity-one normalization, filled-hull relation,
  exterior Green domain, equilibrium-potential identities, and support of the
  equilibrium measure on `K` used by the proof. These are not independent
  global oracles.
- PT2 must expose the exterior-pole hypotheses, probability/support facts,
  and q.e. identity in the same normalization used by the Fourier identity.
  The Lean boundary now explicitly requires compactness of `K` and
  `a ∉ filledHull K` for these claims.
- PT3 must own the polar predicate vocabulary or use a concrete local
  definition; a standalone untracked `IsPolar` axiom is not acceptable as a
  fifth hidden dependency.
- ENT must be used to construct the separator rather than merely appearing as
  a field beside a preconstructed `SeparatorCertificate`.
  The interface now records `(E x).re → +∞` explicitly; norm divergence alone
  would not establish the positive threshold used by the separator argument.
- The exterior-circle stage must derive its potential approximation from the
  Fourier calculation and PT2, rather than storing that approximation as a
  witness field.
- The root stage must derive its certificate from the strong-law/root-counting
  results and the positive-potential measure, rather than taking the whole
  `RootAreaTransferCertificate` as an input.

## Compiler policy for this pass

The complete initial boundary draft and the current interface corrections are
being written before compiler testing, as requested. The repository-local
build must remain paused until the entire source-level construction chain is
assembled and logically audited. The eventual compiler pass is only for
elaboration repairs; it must not turn any remaining construction theorem into
an axiom or stage-record field of the final theorem.

The current local-obligation ledger is now concentrated in four groups:
entire-function Taylor/uniform-integrability estimates for the separator;
planar strip-area and circle/Fourier identities; tagged-circle partition and
finite Riemann-sum estimates; and the normalized `Lp` representative,
sublevel, and scalar-error bridges in the root stage. Each is named in the
draft source and must be proved there or in a repository-local imported
module; none is part of the PT1--PT3/ENT caller boundary.

The separator pass now explicitly includes the quantitative height/strip cutoff
and the local centered-polynomial sublevel transfer: the latter combines the
uniform Taylor error with the equilibrium probability normalization before
using the strip-area estimate.

The finite-circle pass now exposes the single local logarithmic Fourier
coefficient identity and the finite-support summation that turns it into the
polynomial profile. The Green contribution is handled separately through the
PT1 exterior identity and the circle Fubini/mean-value contracts.

## 2026-07-13 whole-draft binder and boundary audit

Before compiler testing, the untracked complete draft was given
`set_option autoImplicit false`. A source-level pass then made the parameters
of the separator, circle-area, sublevel-margin, normalized-measure,
strong-law, and root-prefix theorems explicit. This is a draft integrity
check, not a Lean compilation result.

The draft contains theorem bodies for the previously named local obligations:
separator Taylor approximation, rotated-strip area, the logarithmic Fourier
coefficient, circle Fubini, compact-circle kernel uniform continuity, tagged
circle quadrature, and the target `Lp` integral representation. A static scan
found no `axiom`, `sorry`, or `admit` declaration in the source. The final
draft theorem still receives only `CapacityOneExternalInputs`, whose four
fields are PT1, PT2, PT3, and ENT; local construction lemmas are not fields of
that input.

The compiler pass is complete. The remaining action is mathematical review of
the four external interface statements and their literature attribution; the
compiler diagnostics remaining in the tree are non-fatal linter warnings.
