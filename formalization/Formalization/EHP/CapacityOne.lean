/-
Copyright (c) 2026 Erdős capacity-one workbench contributors. All rights reserved.
Authors: Erdős capacity-one workbench contributors
-/
import Formalization.EHP.CapacityGreen
import Formalization.EHP.EntireSeparator
import Formalization.EHP.ExternalInputs
import Formalization.EHP.GreenBalayage
import Formalization.EHP.PotentialTheory
import Formalization.EHP.RootApproximation
import Formalization.EHP.RootPolynomial
import Formalization.EHP.EmpiricalRoots
import Formalization.EHP.AreaTransfer
import Formalization.EHP.PolynomialLevelBoundary

open MeasureTheory
open Filter
open scoped ENNReal

set_option linter.style.header false

/-!
# Capacity-one theorem boundary

This file records the final theorem overlay for the external-circle proof
candidate. The four analytic stages are expressed as concrete propositions
below rather than as bare `Prop`-valued axioms. Their implementations still
belong in the capacity-theory dependency bundle, but the data they must
produce is now visible at the point where the final theorem is assembled.

The intended proof shape is:

1. separator;
2. exterior-circle realization;
3. positivity-to-roots conversion;
4. infimum conclusion.
-/

namespace Formalization.EHP

 /-- The explicit bundle of external inputs required by the capacity-one
theorem. Keeping the potential-theory bundle together makes the theorem
boundary easier to pass around once the inputs are proved or imported. -/
structure CapacityOneInputs where
  /-- The capacity and filled-hull objects used by the theorem. -/
  capacityGeometry : CapacityGreen.CapacityGeometry
  /-- The imported polynomial level-boundary facts. -/
  lemniscateBoundary : PolynomialLevelBoundary.Theorems
  /-- The bundle of potential-theory theorem wrappers. -/
  potentialTheory : PotentialTheory.PotentialTheoryInputs

/-- The theorem bundle extracted from the main input bundle. -/
theorem CapacityOneInputs.theorems (inputs : CapacityOneInputs) :
    PotentialTheory.PotentialTheoryTheorems :=
  inputs.potentialTheory.theorems

/-- The area of the strict unit lemniscate of a finite root family. -/
noncomputable def strictLemniscateArea {n : ℕ} (roots : Fin (n + 1) → ℂ) : ℝ :=
  (volume {z : ℂ | ‖(rootPolynomial roots).eval z‖ < 1}).toReal

/-- The strict lemniscate area is always nonnegative. -/
theorem strictLemniscateArea_nonneg {n : ℕ} (roots : Fin (n + 1) → ℂ) :
    0 ≤ strictLemniscateArea roots := by
  exact ENNReal.toReal_nonneg

/-- The strict lemniscate area agrees with the closed lemniscate area once
the zero-area level-boundary interface is imported. -/
theorem strictLemniscateArea_eq_closedLemniscateArea
    (boundary : PolynomialLevelBoundary.Theorems)
    {n : ℕ} (roots : Fin (n + 1) → ℂ) :
    strictLemniscateArea roots =
      (volume {z : ℂ | ‖(rootPolynomial roots).eval z‖ ≤ 1}).toReal := by
  simpa [strictLemniscateArea] using
    congrArg ENNReal.toReal
      (boundary.strictLemniscate_volume_eq_closedLemniscate_volume roots)

/-- The area of the closed unit lemniscate of a finite root family. -/
noncomputable def closedLemniscateArea {n : ℕ} (roots : Fin (n + 1) → ℂ) : ℝ :=
  (volume {z : ℂ | ‖(rootPolynomial roots).eval z‖ ≤ 1}).toReal

/-- The infimum of strict unit-lemniscate areas over finite root families with
all roots constrained to lie in `K`. This is the `mu(K)` quantity used in the
human proof notes. -/
noncomputable def strictLemniscateInfimum (K : Set ℂ) : ℝ :=
  sInf {a : ℝ | ∃ n : ℕ, ∃ roots : Fin (n + 1) → ℂ,
    (∀ i, roots i ∈ K) ∧ a = strictLemniscateArea roots}

/-- The infimum of closed unit-lemniscate areas over finite root families with
all roots constrained to lie in `K`. -/
noncomputable def closedLemniscateInfimum (K : Set ℂ) : ℝ :=
  sInf {a : ℝ | ∃ n : ℕ, ∃ roots : Fin (n + 1) → ℂ,
    (∀ i, roots i ∈ K) ∧ a = closedLemniscateArea roots}

/-- The infimum is nonnegative because every strict lemniscate area is
nonnegative. -/
theorem strictLemniscateInfimum_nonneg (K : Set ℂ) :
    0 ≤ strictLemniscateInfimum K := by
  by_cases hne :
      ({a : ℝ | ∃ n : ℕ, ∃ roots : Fin (n + 1) → ℂ,
          (∀ i, roots i ∈ K) ∧ a = strictLemniscateArea roots}).Nonempty
  · refine le_csInf hne ?_
    intro a ha
    rcases ha with ⟨n, roots, hroots, rfl⟩
    exact strictLemniscateArea_nonneg roots
  · rw [strictLemniscateInfimum]
    have hempty :
        {a : ℝ | ∃ n : ℕ, ∃ roots : Fin (n + 1) → ℂ,
          (∀ i, roots i ∈ K) ∧ a = strictLemniscateArea roots} = ∅ :=
      Set.not_nonempty_iff_eq_empty.mp hne
    rw [hempty, Real.sInf_empty]

/-- If strict unit lemniscates with roots in `K` can be made arbitrarily
small, then the infimum is zero. -/
theorem strictLemniscateInfimum_eq_zero_of_forall_pos (K : Set ℂ)
    (h : ∀ ε > 0, ∃ n : ℕ, ∃ roots : Fin (n + 1) → ℂ, (∀ i, roots i ∈ K) ∧
      strictLemniscateArea roots < ε) :
    strictLemniscateInfimum K = 0 := by
  refine le_antisymm ?_ (strictLemniscateInfimum_nonneg K)
  have h_upper : ∀ ε > 0, strictLemniscateInfimum K ≤ ε := by
    intro ε hε
    rcases h ε hε with ⟨n, roots, hroots, hlt⟩
    have hmem :
        strictLemniscateArea roots ∈
          {a : ℝ | ∃ n : ℕ, ∃ roots : Fin (n + 1) → ℂ,
            (∀ i, roots i ∈ K) ∧ a = strictLemniscateArea roots} := by
      exact ⟨n, roots, hroots, rfl⟩
    have hbdd : BddBelow
        {a : ℝ | ∃ n : ℕ, ∃ roots : Fin (n + 1) → ℂ,
          (∀ i, roots i ∈ K) ∧ a = strictLemniscateArea roots} := by
      refine ⟨0, ?_⟩
      intro a ha
      rcases ha with ⟨n, roots, hroots, rfl⟩
      exact strictLemniscateArea_nonneg roots
    exact le_trans (csInf_le hbdd hmem) (le_of_lt hlt)
  exact le_of_forall_pos_le_add fun ε hε => by
    simpa [zero_add] using h_upper ε hε

/-- The strict and closed lemniscate infima agree. -/
theorem strictLemniscateInfimum_eq_closedLemniscateInfimum
    (boundary : PolynomialLevelBoundary.Theorems) (K : Set ℂ) :
    strictLemniscateInfimum K = closedLemniscateInfimum K := by
  have hset :
      {a : ℝ | ∃ n : ℕ, ∃ roots : Fin (n + 1) → ℂ,
        (∀ i, roots i ∈ K) ∧ a = strictLemniscateArea roots} =
      {a : ℝ | ∃ n : ℕ, ∃ roots : Fin (n + 1) → ℂ,
        (∀ i, roots i ∈ K) ∧ a = closedLemniscateArea roots} := by
    ext a
    constructor <;> intro ha
    · rcases ha with ⟨n, roots, hroots, rfl⟩
      exact ⟨n, roots, hroots,
        strictLemniscateArea_eq_closedLemniscateArea boundary roots⟩
    · rcases ha with ⟨n, roots, hroots, rfl⟩
      exact ⟨n, roots, hroots,
        (strictLemniscateArea_eq_closedLemniscateArea boundary roots).symm⟩
  rw [strictLemniscateInfimum, closedLemniscateInfimum, hset]

/-! ## Explicit stage contracts -/

/-- The centered real part of a polynomial with respect to the PT1
equilibrium measure. This is the quantity separated by the entire-function
argument in the human proof. -/
noncomputable def centeredPolynomialPotential (inputs : CapacityOneInputs)
    (K : Set ℂ) (P : Polynomial ℂ) (z : ℂ) : ℝ :=
  (P.eval z).re - ∫ w, (P.eval w).re
    ∂inputs.potentialTheory.pt1.equilibriumMeasure K

/-- A separator certificate contains the polynomial and threshold produced by
the entire-function argument, including its normalization and area estimate. -/
structure SeparatorCertificate (inputs : CapacityOneInputs)
    (K : Set ℂ) (ε : ℝ) where
  polynomial : Polynomial ℂ
  threshold : ℝ
  no_constant_term : polynomial.coeff 0 = 0
  threshold_pos : 0 < threshold
  sublevel_finite :
    volume {z : ℂ | z ∈ inputs.capacityGeometry.filledHull K ∧
      centeredPolynomialPotential inputs K polynomial z ≤ threshold} < ⊤
  small_sublevel_area :
    (volume.real {z : ℂ | z ∈ inputs.capacityGeometry.filledHull K ∧
      centeredPolynomialPotential inputs K polynomial z ≤ threshold}) < ε

/-- The concrete output required from the separator stage: arbitrarily small
area of a centered polynomial sublevel set on the filled hull. -/
def SeparatorStageConclusion (inputs : CapacityOneInputs) (K : Set ℂ) : Prop :=
  ∀ ε : ℝ, 0 < ε → Nonempty (SeparatorCertificate inputs K ε)

/-- A finite, nonzero measure supported on `K` whose nonpositive potential
set on the filled hull has a prescribed area bound. Finiteness and
nonzeroness are stated directly so this witness does not rely on an implicit
typeclass instance. -/
structure PositivePotentialWitness (inputs : CapacityOneInputs)
    (K : Set ℂ) (ε : ℝ) where
  measure : Measure ℂ
  finite_mass : measure Set.univ < ⊤
  nonzero_mass : measure Set.univ ≠ 0
  supportedOnK : measure Kᶜ = 0
  small_nonpositive_set :
    (volume.real {z : ℂ | z ∈ inputs.capacityGeometry.filledHull K ∧
      logPotential measure z ≤ 0}) < ε

/-- A finite family of polar sets has polar union. This is the finite-index
form used by the exterior-circle witness, derived from PT2's finite-union
interface rather than assumed again at the stage boundary. -/
theorem isPolar_iUnion_fin (pt2 : GreenBalayage.PT2)
    {m : ℕ} (exceptionalSets : Fin m → Set ℂ)
    (hpolar : ∀ i, IsPolar (exceptionalSets i)) :
    IsPolar (⋃ i : Fin m, exceptionalSets i) := by
  let s : Finset (Set ℂ) := Finset.univ.image exceptionalSets
  have hs : IsPolar (⋃ S ∈ s, S) := by
    apply pt2.finitePolarUnion s
    intro S hS
    rcases Finset.mem_image.mp hS with ⟨i, hi, rfl⟩
    exact hpolar i
  have heq : (⋃ i : Fin m, exceptionalSets i) = ⋃ S ∈ s, S := by
    ext z
    constructor
    · intro hz
      rcases Set.mem_iUnion.mp hz with ⟨i, hi⟩
      exact Set.mem_iUnion.mpr ⟨exceptionalSets i,
        Set.mem_iUnion.mpr ⟨Finset.mem_image.mpr
          ⟨i, Finset.mem_univ i, rfl⟩, hi⟩⟩
    · intro hz
      rcases Set.mem_iUnion.mp hz with ⟨S, hz⟩
      rcases Set.mem_iUnion.mp hz with ⟨hS, hzS⟩
      rcases Finset.mem_image.mp hS with ⟨i, hi, rfl⟩
      exact Set.mem_iUnion.mpr ⟨i, hzS⟩
  rw [heq]
  exact hs

/-- The concrete output required from the finite exterior-circle realization.
It records the measure, its support and mass properties, and the finite-polar
exceptional set on which the one-pole potential calculation may fail. -/
structure ExteriorCircleRealizationWitness (inputs : CapacityOneInputs)
    (K : Set ℂ) (P : Polynomial ℂ) (η : ℝ) where
  measure : Measure ℂ
  poleCount : ℕ
  poles : Fin poleCount → ℂ
  weights : Fin poleCount → ℝ≥0∞
  circleRadius : ℝ
  circleRadius_pos : 0 < circleRadius
  poles_on_circle : ∀ i, ‖poles i‖ = circleRadius
  poles_exterior : ∀ i, poles i ∉ inputs.capacityGeometry.filledHull K
  weights_pos : ∀ i, 0 < weights i
  measure_eq_finite_balayage :
    measure = Measure.sum (fun i ↦
      weights i • inputs.potentialTheory.pt2.harmonicMeasure K (poles i))
  exceptional : Set ℂ
  poleExceptional : Fin poleCount → Set ℂ
  poleExceptional_isPolar : ∀ i, IsPolar (poleExceptional i)
  exceptional_eq_pole_union :
    exceptional = ⋃ i : Fin poleCount, poleExceptional i
  pole_potential_qe :
    ∀ i, ∀ z : ℂ, z ∈ K \ poleExceptional i →
      logPotential (inputs.potentialTheory.pt2.harmonicMeasure K (poles i)) z =
        Real.log ‖z - poles i‖ -
          inputs.potentialTheory.pt1.greenFunction K (poles i)
  finite_mass : measure Set.univ < ⊤
  nonzero_mass : measure Set.univ ≠ 0
  supportedOnK : measure Kᶜ = 0
  potential_approximation :
    ∀ z : ℂ, z ∈ inputs.capacityGeometry.filledHull K \ exceptional →
      |logPotential measure z - centeredPolynomialPotential inputs K P z| < η

/-- The exceptional set carried by an exterior-circle witness is polar by
PT2's finite-union theorem. -/
theorem ExteriorCircleRealizationWitness.exceptional_isPolar
    {inputs : CapacityOneInputs} {K : Set ℂ} {P : Polynomial ℂ} {η : ℝ}
    (witness : ExteriorCircleRealizationWitness inputs K P η) :
    IsPolar witness.exceptional := by
  rw [witness.exceptional_eq_pole_union]
  exact isPolar_iUnion_fin inputs.potentialTheory.pt2
    witness.poleExceptional witness.poleExceptional_isPolar

/-- The concrete output required from the exterior-circle stage: every
centered polynomial supplied by the separator can be realized, to any
positive tolerance, by one of the finite positive boundary measures above. -/
def ExteriorCircleStageConclusion (inputs : CapacityOneInputs)
    (K : Set ℂ) : Prop :=
  ∀ P : Polynomial ℂ, ∀ t : ℝ, P.coeff 0 = 0 → 0 < t →
    Nonempty (ExteriorCircleRealizationWitness inputs K P (t / 2))

/-- The positive-potential conclusion required before the root approximation
step. -/
def PositivePotentialStageConclusion (inputs : CapacityOneInputs)
    (K : Set ℂ) : Prop :=
  ∀ ε : ℝ, 0 < ε → Nonempty (PositivePotentialWitness inputs K ε)

/-- The concrete output of the positivity-to-roots stage. Repeated roots are
allowed, so the resulting polynomial remains monic and its roots stay in
`K`. This is exactly the form consumed by the strict-lemniscate infimum. -/
def RootApproximationStageConclusion (K : Set ℂ) : Prop :=
  ∀ ε : ℝ, 0 < ε →
    ∃ n : ℕ, ∃ roots : Fin (n + 1) → ℂ,
      (∀ i, roots i ∈ K) ∧ strictLemniscateArea roots < ε

/-- The final quantitative bridge used by the root-conversion stage. The
geometric fact that the strict polynomial sublevel set is controlled by the
chosen finite measure is stated as `hstrict`; the analytic approximation is
then discharged by the existing finite-measure area-transfer theorem. -/
theorem strictLemniscateArea_lt_of_areaTransfer
    {n : ℕ} (roots : Fin (n + 1) → ℂ)
    (μ : Measure ℂ) (hfinite : μ Set.univ < ⊤)
    (f g : ℂ → ℝ) (a η ε : ℝ) (hη : 0 < η)
    (hstrict : strictLemniscateArea roots ≤
      μ.real {z : ℂ | g z ≤ a})
    (hfg : Integrable (fun z : ℂ ↦ f z - g z) μ)
    (htarget : μ.real {z : ℂ | f z ≤ a + η} < ε / 2)
    (herror : (∫ z, |f z - g z| ∂μ) / η < ε / 2) :
    strictLemniscateArea roots < ε := by
  letI : IsFiniteMeasure μ := ⟨hfinite⟩
  calc
    strictLemniscateArea roots ≤ μ.real {z : ℂ | g z ≤ a} := hstrict
    _ ≤ μ.real {z : ℂ | f z ≤ a + η} +
        (∫ z, |f z - g z| ∂μ) / η :=
      measureReal_sublevel_le_add_integral_div μ f g a η hη hfg
    _ < ε := by linarith

/-- A certificate carrying all data needed for the root-conversion area
estimate. The fields deliberately expose the finite-measure hypothesis, the
polynomial-sublevel containment estimate, the `L¹` integrability, and the two
quantitative error budgets. -/
structure RootAreaTransferCertificate (K : Set ℂ) (ε : ℝ) where
  n : ℕ
  roots : Fin (n + 1) → ℂ
  roots_mem : ∀ i, roots i ∈ K
  measure : Measure ℂ
  finite_mass : measure Set.univ < ⊤
  target : ℂ → ℝ
  targetMeasure : Measure ℂ
  target_eq_logPotential :
    ∀ z, target z = logPotential targetMeasure z
  approximation : ℂ → ℝ
  approximation_eq_polynomialLog :
    ∀ z, approximation z = Real.log ‖(rootPolynomial roots).eval z‖
  margin : ℝ
  margin_pos : 0 < margin
  strict_sublevel_control :
    strictLemniscateArea roots ≤
      measure.real {z : ℂ | approximation z ≤ 0}
  integrable_difference :
    Integrable (fun z : ℂ ↦ target z - approximation z) measure
  target_sublevel_small :
    measure.real {z : ℂ | target z ≤ margin} < ε / 2
  deviation_small :
    (∫ z, |target z - approximation z| ∂measure) / margin < ε / 2

/-- The stage-3 output when written in the exact certificate form consumed by
the area-transfer theorem. -/
def RootAreaTransferStageConclusion (K : Set ℂ) : Prop :=
  ∀ ε : ℝ, 0 < ε → Nonempty (RootAreaTransferCertificate K ε)

/-- Every area-transfer certificate yields the direct root-family conclusion
used by the strict lemniscate infimum. -/
theorem rootApproximation_of_areaCertificates (K : Set ℂ)
    (hcert : RootAreaTransferStageConclusion K) :
    RootApproximationStageConclusion K := by
  intro ε hε
  rcases hcert ε hε with ⟨certificate⟩
  refine ⟨certificate.n, certificate.roots, certificate.roots_mem, ?_⟩
  exact strictLemniscateArea_lt_of_areaTransfer certificate.roots
    certificate.measure certificate.finite_mass certificate.target
    certificate.approximation 0 certificate.margin ε
    certificate.margin_pos certificate.strict_sublevel_control
    certificate.integrable_difference (by
      simpa only [zero_add] using certificate.target_sublevel_small)
    certificate.deviation_small

/-! ## Stage implementation bundle -/

/-!
The following bundle is the plug-in surface for the three analytic stages.
Each field is an ordinary theorem-shaped function. It is intentionally
separate from PT1--PT3 and ENT: a future local proof or an attributed import
can fill these fields without changing the final theorem or silently adding
an assumption to it.
-/
structure CapacityOneStageImplementation (inputs : CapacityOneInputs) where
  separator_stage :
    ∀ K : Set ℂ, IsCompact K → inputs.capacityGeometry.logCapacity K = 1 →
      SeparatorStageConclusion inputs K
  exteriorCircle_stage :
    ∀ K : Set ℂ, IsCompact K → inputs.capacityGeometry.logCapacity K = 1 →
      ExteriorCircleStageConclusion inputs K
  positivityToRoots_stage :
    ∀ K : Set ℂ, IsCompact K → inputs.capacityGeometry.logCapacity K = 1 →
      PositivePotentialStageConclusion inputs K →
        RootAreaTransferStageConclusion K

/-! ## Named stage overlays -/

/-- Stage 1: the universal harmonic-polynomial separator. -/
def capacityOne_separator_stage (inputs : CapacityOneInputs)
    (K : Set ℂ) (_ : IsCompact K)
    (_ : inputs.capacityGeometry.logCapacity K = 1) : Prop :=
  SeparatorStageConclusion inputs K

/-- Stage 2: finite exterior-circle realization, followed by deletion of the
finite polar exceptional union. -/
def capacityOne_exteriorCircle_stage (inputs : CapacityOneInputs)
    (K : Set ℂ) (_ : IsCompact K)
    (_ : inputs.capacityGeometry.logCapacity K = 1) : Prop :=
  ExteriorCircleStageConclusion inputs K

/-- Stage 3: conversion of a positive-potential witness into equal-weight
finite root families. -/
def capacityOne_positivityToRoots_stage (inputs : CapacityOneInputs)
    (K : Set ℂ) (_ : IsCompact K)
    (_ : inputs.capacityGeometry.logCapacity K = 1)
    (_ : PositivePotentialStageConclusion inputs K) : Prop :=
  RootAreaTransferStageConclusion K

/-- The area-transfer part of stages 1 and 2. Outside the polar exceptional
set, a potential that is within `t/2` of a centered separator is positive
whenever the centered separator is larger than `t`. PT3 then removes the
exceptional set from the planar area estimate. -/
theorem positivePotential_of_separator_and_exterior
    (inputs : CapacityOneInputs) (K : Set ℂ)
    (hseparator : SeparatorStageConclusion inputs K)
    (hexterior : ExteriorCircleStageConclusion inputs K) :
    PositivePotentialStageConclusion inputs K := by
  intro ε hε
  rcases hseparator (ε / 2) (by linarith) with ⟨separator⟩
  rcases hexterior separator.polynomial separator.threshold
      separator.no_constant_term separator.threshold_pos with ⟨witness⟩
  refine ⟨⟨witness.measure, witness.finite_mass, witness.nonzero_mass,
    witness.supportedOnK, ?_⟩⟩
  let A : Set ℂ := {z : ℂ |
    z ∈ inputs.capacityGeometry.filledHull K ∧
      logPotential witness.measure z ≤ 0}
  let B : Set ℂ := {z : ℂ |
    z ∈ inputs.capacityGeometry.filledHull K ∧
      centeredPolynomialPotential inputs K separator.polynomial z ≤
        separator.threshold}
  have hsubset : A ⊆ B ∪ witness.exceptional := by
    intro z hz
    by_cases hcenter :
        centeredPolynomialPotential inputs K separator.polynomial z ≤
          separator.threshold
    · exact Or.inl ⟨hz.1, hcenter⟩
    · by_cases hexceptional : z ∈ witness.exceptional
      · exact Or.inr hexceptional
      · have happrox := witness.potential_approximation z
          ⟨hz.1, hexceptional⟩
        have hcenter' : separator.threshold <
            centeredPolynomialPotential inputs K separator.polynomial z :=
          lt_of_not_ge hcenter
        have hbounds := (abs_lt.mp happrox)
        have hpositive : 0 < logPotential witness.measure z := by
          linarith
        exact False.elim ((not_lt_of_ge hz.2) hpositive)
  have hexceptional_zero : volume witness.exceptional = 0 :=
    inputs.potentialTheory.pt3.polarSets_have_area_zero
      witness.exceptional witness.exceptional_isPolar
  have hexceptional_real : volume.real witness.exceptional = 0 := by
    simp only [Measure.real, hexceptional_zero, ENNReal.toReal_zero]
  have hBfinite : volume B < ⊤ := by
    simpa [B] using separator.sublevel_finite
  have hexceptional_finite : volume witness.exceptional < ⊤ := by
    rw [hexceptional_zero]
    simp
  have hunion_finite : volume (B ∪ witness.exceptional) < ⊤ :=
    measure_union_lt_top hBfinite hexceptional_finite
  change volume.real A < ε
  calc
    volume.real A ≤ volume.real (B ∪ witness.exceptional) :=
      measureReal_mono hsubset
    _ ≤ volume.real B + volume.real witness.exceptional :=
      measureReal_union_le _ _
    _ = volume.real B := by rw [hexceptional_real, add_zero]
    _ < ε / 2 := by simpa [B] using separator.small_sublevel_area
    _ < ε := by linarith

/-- Stage 4 is the generic infimum argument. It is already a genuine Lean
theorem because the strict lemniscate functional and its nonnegativity have
been defined above. -/
theorem capacityOne_infimum_stage (K : Set ℂ)
    (hsmall : RootApproximationStageConclusion K) :
    strictLemniscateInfimum K = 0 := by
  apply strictLemniscateInfimum_eq_zero_of_forall_pos K
  intro ε hε
  exact hsmall ε hε

/- The first three stage implementations compose into the explicit
positive-potential-to-roots conclusion. -/
theorem capacityOne_rootApproximation_of_stages
    (inputs : CapacityOneInputs)
    (implementation : CapacityOneStageImplementation inputs)
    (K : Set ℂ) (hK : IsCompact K)
    (hcap : inputs.capacityGeometry.logCapacity K = 1) :
    RootApproximationStageConclusion K := by
  apply rootApproximation_of_areaCertificates K
  apply implementation.positivityToRoots_stage K hK hcap
  apply positivePotential_of_separator_and_exterior inputs K
  · exact implementation.separator_stage K hK hcap
  · exact implementation.exteriorCircle_stage K hK hcap

/-- The four proof sections compose to give the infimum conclusion once the
three analytic stage implementations have been supplied. -/
theorem capacityOne_fromStages (inputs : CapacityOneInputs)
    (implementation : CapacityOneStageImplementation inputs) (K : Set ℂ)
    (hK : IsCompact K) (hcap : inputs.capacityGeometry.logCapacity K = 1) :
    strictLemniscateInfimum K = 0 := by
  exact capacityOne_infimum_stage K
    (capacityOne_rootApproximation_of_stages inputs implementation K hK hcap)

/-- PT1 as exposed through the main theorem input bundle. -/
theorem capacityOne_pt1 (inputs : CapacityOneInputs)
    (K : Set ℂ) (z : ℂ) (hz : z ∈ inputs.potentialTheory.pt1.greenDomain K) :
    logPotential (inputs.potentialTheory.pt1.equilibriumMeasure K) z =
      inputs.potentialTheory.pt1.greenFunction K z :=
  inputs.theorems.pt1_equilibriumPotential_eq_green inputs.potentialTheory.pt1 K z hz

/-- PT1 q.e. access through the main theorem input bundle. -/
theorem capacityOne_pt1_qe (inputs : CapacityOneInputs) (K : Set ℂ) :
    ∃ N : Set ℂ, IsPolar N ∧
      ∀ z : ℂ, z ∈ K \ N →
        logPotential (inputs.potentialTheory.pt1.equilibriumMeasure K) z = 0 :=
  inputs.theorems.pt1_equilibriumPotential_qe inputs.potentialTheory.pt1 K

/-- PT2 q.e. access through the main theorem input bundle. -/
theorem capacityOne_pt2_qe (inputs : CapacityOneInputs)
    (K : Set ℂ) (a : ℂ) :
    ∃ N : Set ℂ, IsPolar N ∧
      ∀ z : ℂ, z ∈ K \ N →
        logPotential (inputs.potentialTheory.pt2.harmonicMeasure K a) z =
          Real.log ‖z - a‖ - inputs.potentialTheory.pt1.greenFunction K a :=
  inputs.theorems.pt2_balayagePotential_qe inputs.potentialTheory.pt2
    inputs.potentialTheory.pt1 K a

/-- PT3 as exposed through the main theorem input bundle. -/
theorem capacityOne_pt3 (inputs : CapacityOneInputs)
    (S : Set ℂ) (hS : IsPolar S) :
    volume S = 0 :=
  inputs.theorems.pt3_polarSets_have_area_zero inputs.potentialTheory.pt3 S hS

/-- ENT as exposed through the main theorem input bundle. -/
theorem capacityOne_ent_isEntire (inputs : CapacityOneInputs) :
    Differentiable ℂ inputs.potentialTheory.ent.E :=
  inputs.theorems.ent_isEntire inputs.potentialTheory.ent

theorem capacityOne_ent_realOnReal (inputs : CapacityOneInputs) (x : ℝ) :
    Complex.im (inputs.potentialTheory.ent.E x) = 0 :=
  inputs.theorems.ent_realOnReal inputs.potentialTheory.ent x

theorem capacityOne_ent_boundedOnStrip (inputs : CapacityOneInputs) (z : ℂ)
    (hre : 0 < z.re) (him : Real.pi / 2 ≤ |z.im|) :
    ‖inputs.potentialTheory.ent.E z‖ ≤ inputs.potentialTheory.ent.stripBound :=
  inputs.theorems.ent_boundedOnStrip inputs.potentialTheory.ent z hre him

theorem capacityOne_ent_tendsToInfinity (inputs : CapacityOneInputs) :
    Filter.Tendsto (fun x : ℝ ↦ ‖inputs.potentialTheory.ent.E x‖) Filter.atTop Filter.atTop :=
  inputs.theorems.ent_tendsToInfinity inputs.potentialTheory.ent

/-- Conditional capacity-one theorem boundary.

This is the theorem shape the eventual proof will inhabit. It takes the
explicit stage implementation bundle as an argument, so the dependency
contract stays visible: when the stage fields are later filled by local Lean
proofs or attributed imports, this statement becomes the fully verified
capacity-one theorem by ordinary application. -/
theorem capacityOne_conditional (inputs : CapacityOneInputs)
    (implementation : CapacityOneStageImplementation inputs) :
    ∀ K : Set ℂ, IsCompact K → inputs.capacityGeometry.logCapacity K = 1 →
      strictLemniscateInfimum K = 0 := by
  intro K hK hcap
  exact capacityOne_fromStages inputs implementation K hK hcap

/-- A complete proof-data package. Constructing this record is the remaining
formalization task; once it is populated with local proofs or attributed
verified imports, `capacityOne_full` is the ordinary unconditional theorem
entry point for the repository. -/
structure CapacityOneProofData where
  inputs : CapacityOneInputs
  stages : CapacityOneStageImplementation inputs

/-- The full capacity-one theorem over an explicitly populated proof-data
package. No dependency is implicit in this theorem's statement. -/
theorem capacityOne_full (data : CapacityOneProofData) :
    ∀ K : Set ℂ, IsCompact K →
      data.inputs.capacityGeometry.logCapacity K = 1 →
        strictLemniscateInfimum K = 0 := by
  intro K hK hcap
  exact capacityOne_conditional data.inputs data.stages K hK hcap

/-- The same conditional theorem, phrased for the closed lemniscate infimum.
This is the shape that matches the zero-area boundary theorem imported from
`PolynomialLevelBoundary`. -/
theorem capacityOne_conditional_closed :
    ∀ inputs : CapacityOneInputs,
    CapacityOneStageImplementation inputs →
    ∀ K : Set ℂ, IsCompact K → inputs.capacityGeometry.logCapacity K = 1 →
      closedLemniscateInfimum K = 0 := by
  intro inputs implementation K hK hcap
  have h := capacityOne_conditional inputs implementation K hK hcap
  simpa [strictLemniscateInfimum_eq_closedLemniscateInfimum
    inputs.lemniscateBoundary] using h

/-- Closed-lemniscate companion of `capacityOne_full`. -/
theorem capacityOne_full_closed (data : CapacityOneProofData) :
    ∀ K : Set ℂ, IsCompact K →
      data.inputs.capacityGeometry.logCapacity K = 1 →
        closedLemniscateInfimum K = 0 := by
  intro K hK hcap
  exact capacityOne_conditional_closed data.inputs data.stages K hK hcap

end Formalization.EHP
