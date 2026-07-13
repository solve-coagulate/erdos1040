/-
Copyright (c) 2026 Erdős capacity-one workbench contributors. All rights reserved.
Authors: Erdős capacity-one workbench contributors
-/
import Mathlib
import Formalization.EHP.CapacityGreen
import Formalization.EHP.ExternalInputs
import Formalization.EHP.LogPotential

set_option linter.style.header false

open MeasureTheory
open scoped ENNReal

/-!
# Green balayage boundary

This file names the balayage inputs required by the capacity-one proof. It is
an explicit boundary module, not a proof of the balayage theorem itself.
-/

namespace Formalization.EHP.GreenBalayage

/-- PT2: one-pole exterior balayage boundary input. -/
structure PT2 (isPolar : Set ℂ → Prop) where
  /-- Harmonic measure for the exterior domain of a filled compact. -/
  harmonicMeasure : Set ℂ → ℂ → Measure ℂ
  /-- The harmonic measure is a probability measure at each exterior pole. -/
  harmonicMeasure_isProbability :
    ∀ (_pt1 : CapacityGreen.PT1 isPolar) (K : Set ℂ)
      (_hK : IsCompact K) (_hcap : _pt1.capacity K = 1) (a : ℂ)
      (_ha : a ∉ _pt1.filledHull K),
      IsProbabilityMeasure (harmonicMeasure K a)
  /-- The swept measure is supported on the compact boundary set. -/
  harmonicMeasure_supportedOnK :
    ∀ (_pt1 : CapacityGreen.PT1 isPolar) (K : Set ℂ)
      (_hK : IsCompact K) (_hcap : _pt1.capacity K = 1) (a : ℂ)
      (_ha : a ∉ _pt1.filledHull K),
      harmonicMeasure K a Kᶜ = 0
  /-- The balayage potential identity holds q.e. on the compact. -/
  balayagePotential_qe :
    ∀ (pt1 : CapacityGreen.PT1 isPolar) (K : Set ℂ)
      (_hK : IsCompact K) (_hcap : pt1.capacity K = 1) (a : ℂ)
      (_ha : a ∉ pt1.filledHull K),
      ∃ N : Set ℂ, isPolar N ∧
        ∀ z : ℂ, z ∈ pt1.filledHull K \ N →
          logPotential (harmonicMeasure K a) z =
            Real.log ‖z - a‖ - pt1.greenFunction K a
  /-- The same q.e. set also carries the Bochner integrability needed when
      finitely many balayage measures are superposed. This is part of the
      PT2 boundary because it is not a consequence of mere finiteness of a
      measure and the displayed potential identity alone. -/
  balayagePotential_qe_integrable :
    ∀ (pt1 : CapacityGreen.PT1 isPolar) (K : Set ℂ)
      (_hK : IsCompact K) (_hcap : pt1.capacity K = 1) (a : ℂ)
      (_ha : a ∉ pt1.filledHull K),
      ∀ z : ℂ, z ∈ pt1.filledHull K \
        (Classical.choose (balayagePotential_qe pt1 K _hK _hcap a _ha)) →
        Integrable (fun w : ℂ ↦ Real.log ‖z - w‖) (harmonicMeasure K a)
  /-- Finite polar unions remain polar in the proof boundary vocabulary. -/
  finitePolarUnion :
    ∀ (exceptionalSets : Finset (Set ℂ)),
      (∀ S : Set ℂ, S ∈ exceptionalSets → isPolar S) →
      isPolar (⋃ S ∈ exceptionalSets, S)

/-- A finite positive superposition of the one-pole balayage measures remains
supported on the compact set. This is an elementary consequence of the PT2
support field and is kept local so the finite-circle stage does not need to
restate it as an assumption. -/
theorem finite_balayage_supportedOnK
    {isPolar : Set ℂ → Prop} (pt2 : PT2 isPolar)
    (pt1 : CapacityGreen.PT1 isPolar) (K : Set ℂ) (hK : IsCompact K)
    (hcap : pt1.capacity K = 1)
    {m : ℕ} (poles : Fin m → ℂ) (weights : Fin m → ℝ≥0∞) :
    (hpoles : ∀ i, poles i ∉ pt1.filledHull K) →
    (Measure.sum (fun i ↦ weights i • pt2.harmonicMeasure K (poles i))) Kᶜ = 0 := by
  intro hpoles
  rw [Measure.sum_apply_eq_zero]
  intro i
  rw [Measure.smul_apply]
  simp [pt2.harmonicMeasure_supportedOnK pt1 K hK hcap (poles i) (hpoles i)]

/-- The same finite superposition has finite total mass when its coefficients
are finite nonnegative weights and the one-pole measures are probabilities. -/
theorem finite_balayage_finite_mass
    {isPolar : Set ℂ → Prop} (pt2 : PT2 isPolar)
    (pt1 : CapacityGreen.PT1 isPolar) (K : Set ℂ) (hK : IsCompact K)
    (hcap : pt1.capacity K = 1)
    {m : ℕ} (poles : Fin m → ℂ) (weights : Fin m → ℝ≥0∞)
    (hpoles : ∀ i, poles i ∉ pt1.filledHull K)
    (hweights : ∀ i, weights i ≠ ⊤) :
    Measure.sum (fun i ↦ weights i • pt2.harmonicMeasure K (poles i)) Set.univ < ⊤ := by
  letI (i : Fin m) : IsProbabilityMeasure (pt2.harmonicMeasure K (poles i)) :=
    pt2.harmonicMeasure_isProbability pt1 K hK hcap (poles i) (hpoles i)
  rw [Measure.sum_apply _ MeasurableSet.univ]
  simp only [Measure.smul_apply, measure_univ]
  rw [tsum_fintype]
  rw [ENNReal.sum_lt_top]
  exact fun i _ ↦ by simpa using lt_top_iff_ne_top.mpr (hweights i)

/-- A finite superposition with at least one strictly positive coefficient is
nonzero. -/
theorem finite_balayage_nonzero
    {isPolar : Set ℂ → Prop} (pt2 : PT2 isPolar)
    (pt1 : CapacityGreen.PT1 isPolar) (K : Set ℂ) (hK : IsCompact K)
    (hcap : pt1.capacity K = 1)
    {m : ℕ} (hm : 0 < m) (poles : Fin m → ℂ) (weights : Fin m → ℝ≥0∞)
    (hpoles : ∀ i, poles i ∉ pt1.filledHull K)
    (hweights : ∀ i, 0 < weights i) :
    (Measure.sum (fun i ↦ weights i • pt2.harmonicMeasure K (poles i))) Set.univ ≠ 0 := by
  letI (i : Fin m) : IsProbabilityMeasure (pt2.harmonicMeasure K (poles i)) :=
    pt2.harmonicMeasure_isProbability pt1 K hK hcap (poles i) (hpoles i)
  rw [Measure.sum_apply _ MeasurableSet.univ, tsum_fintype]
  simp only [Measure.smul_apply, measure_univ, smul_eq_mul, mul_one]
  have hi : Fin m := ⟨0, hm⟩
  intro hzero
  have hi_zero : weights hi = 0 :=
    (Finset.sum_eq_zero_iff_of_nonneg (fun _ _ ↦ bot_le)).mp hzero hi
      (Finset.mem_univ hi)
  exact (ne_of_gt (hweights hi)) hi_zero

end Formalization.EHP.GreenBalayage
