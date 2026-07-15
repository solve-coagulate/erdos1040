import Mathlib

namespace Formalization.EHP.Dependencies.PT3A3AdditionEndpointIntegralInfiniteLevel

open MeasureTheory
open scoped ENNReal

theorem lintegral_eq_top_of_top_on_positive_measure_set
    {α : Type*} [MeasurableSpace α] (μ : Measure α)
    (g : α → ℝ≥0∞) (s : Set α)
    (hs : MeasurableSet s) (hμs : μ s ≠ 0)
    (hg : ∀ x, x ∈ s → g x = ⊤) :
    (∫⁻ x, g x ∂μ) = ⊤ := by
  apply top_unique
  calc
    ⊤ = ∫⁻ x, s.indicator (fun _ : α ↦ (⊤ : ℝ≥0∞)) x ∂μ := by
      symm
      rw [MeasureTheory.lintegral_indicator hs]
      rw [MeasureTheory.lintegral_const]
      apply ENNReal.top_mul
      simpa [Measure.restrict_apply_univ, hs] using hμs
    _ ≤ ∫⁻ x, g x ∂μ := by
      apply MeasureTheory.lintegral_mono
      intro x
      by_cases hx : x ∈ s
      · simp [Set.indicator_of_mem hx, hg x hx]
      · simp [Set.indicator, hx]

end Formalization.EHP.Dependencies.PT3A3AdditionEndpointIntegralInfiniteLevel
