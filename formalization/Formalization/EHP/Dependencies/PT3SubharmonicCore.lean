/-
Faithful PT3 subharmonic-definition staging module.

This file fixes the underlying mathematical vocabulary rather than replacing
subharmonicity by an arbitrary proposition. The source theorem package must
still prove local extended-real integrability, closure under addition, and the
logarithmic singleton theorem for this definition.
-/

import Mathlib
import Formalization.EHP.Dependencies.RefactoredKernel

open MeasureTheory

namespace Formalization.EHP.Dependencies.PT3SubharmonicCore

open RefactoredBoundary

noncomputable def normalizedCircleMeasure (c : ℂ) (R : ℝ) : Measure ℂ :=
  (ENNReal.ofReal ((2 * Real.pi)⁻¹)) •
    Measure.map (circleMap c R)
      (volume.restrict (Set.Ioc (0 : ℝ) (2 * Real.pi)))

theorem normalizedCircleMeasure_univ (c : ℂ) (R : ℝ) :
    normalizedCircleMeasure c R Set.univ = 1 := by
  simp only [normalizedCircleMeasure, Measure.smul_apply]
  rw [Measure.map_apply_of_aemeasurable
    (continuous_circleMap c R).measurable.aemeasurable MeasurableSet.univ]
  simp only [Set.preimage_univ, smul_eq_mul]
  rw [Measure.restrict_apply_univ]
  simp only [Real.volume_Ioc]
  simp only [sub_zero]
  rw [show (2 * Real.pi)⁻¹ = Real.pi⁻¹ * 2⁻¹ by
    field_simp [ne_of_gt Real.pi_pos]]
  calc
    ENNReal.ofReal (Real.pi⁻¹ * 2⁻¹) * ENNReal.ofReal (2 * Real.pi) =
        ENNReal.ofReal (Real.pi⁻¹ * 2⁻¹) * (2 * ENNReal.ofReal Real.pi) := by
          rw [ENNReal.ofReal_mul (by positivity)]
          norm_num
    _ = ENNReal.ofReal ((Real.pi⁻¹ * 2⁻¹) * (2 * Real.pi)) := by
          rw [show (2 : ENNReal) = ENNReal.ofReal 2 by norm_num]
          rw [← ENNReal.ofReal_mul (by positivity)]
          rw [← ENNReal.ofReal_mul (by positivity)]
    _ = 1 := by
          rw [show (Real.pi⁻¹ * 2⁻¹) * (2 * Real.pi) = 1 by
            field_simp [ne_of_gt Real.pi_pos]]
          simp

theorem normalizedCircleMeasure_isProbabilityMeasure (c : ℂ) (R : ℝ) :
    IsProbabilityMeasure (normalizedCircleMeasure c R) := by
  exact ⟨normalizedCircleMeasure_univ c R⟩

noncomputable def logNormE (a z : ℂ) : EReal :=
  if z = a then ⊥ else (Real.log ‖z - a‖ : EReal)

theorem logNormE_eq_bot_iff (a z : ℂ) :
    logNormE a z = (⊥ : EReal) ↔ z = a := by
  simp [logNormE]

theorem logNormE_ne_top (a z : ℂ) : logNormE a z ≠ (⊤ : EReal) := by
  by_cases h : z = a <;> simp [logNormE, h]

theorem logNormE_ne_bot_at_add_one (a : ℂ) :
    logNormE a (a + 1) ≠ (⊥ : EReal) := by
  simp [logNormE]

noncomputable def circleMeanEReal
    (u : ℂ → EReal) (c : ℂ) (R : ℝ) : EReal :=
  signedERealIntegral u (normalizedCircleMeasure c R)

def circleMeanFinite
    (u : ℂ → EReal) (c : ℂ) (R : ℝ) : Prop :=
  (∫⁻ z, (u z).toENNReal ∂(normalizedCircleMeasure c R)) ≠ ⊤ ∧
    (∫⁻ z, (-(u z)).toENNReal ∂(normalizedCircleMeasure c R)) ≠ ⊤

def SubharmonicOn (u : ℂ → EReal) (Ω : Set ℂ) : Prop :=
  IsOpen Ω ∧
    UpperSemicontinuousOn u Ω ∧
      (∀ z ∈ Ω, u z ≠ ⊤) ∧
      (∀ z ∈ Ω, ∀ R : ℝ, 0 < R →
        Metric.closedBall z R ⊆ Ω →
          circleMeanFinite u z R ∧ u z ≤ circleMeanEReal u z R)

theorem SubharmonicOn.noTop
    {u : ℂ → EReal} {Ω : Set ℂ}
    (h : SubharmonicOn u Ω) :
    ∀ z ∈ Ω, u z ≠ ⊤ := by
  exact h.2.2.1

theorem SubharmonicOn.mean_value
    {u : ℂ → EReal} {Ω : Set ℂ}
    (h : SubharmonicOn u Ω) {z : ℂ} (hz : z ∈ Ω)
    {R : ℝ} (hR : 0 < R)
    (hball : Metric.closedBall z R ⊆ Ω) :
    u z ≤ circleMeanEReal u z R := by
  exact (h.2.2.2 z hz R hR hball).2

theorem SubharmonicOn.mean_finite
    {u : ℂ → EReal} {Ω : Set ℂ}
    (h : SubharmonicOn u Ω) {z : ℂ} (hz : z ∈ Ω)
    {R : ℝ} (hR : 0 < R)
    (hball : Metric.closedBall z R ⊆ Ω) :
    circleMeanFinite u z R := by
  exact (h.2.2.2 z hz R hR hball).1

end Formalization.EHP.Dependencies.PT3SubharmonicCore
