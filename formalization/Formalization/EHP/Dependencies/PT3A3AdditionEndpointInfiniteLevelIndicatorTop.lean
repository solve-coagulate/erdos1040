import Mathlib

namespace Formalization.EHP.Dependencies.PT3A3AdditionEndpointInfiniteLevelIndicatorTop

open MeasureTheory
open scoped ENNReal

theorem indicator_top_lintegral_eq_top
    {α : Type*} [MeasurableSpace α] (μ : Measure α) (s : Set α)
    (hs : MeasurableSet s) (hμs : μ s ≠ 0) :
    (∫⁻ x, s.indicator (fun _ : α ↦ (⊤ : ℝ≥0∞)) x ∂μ) = ⊤ := by
  rw [MeasureTheory.lintegral_indicator hs]
  rw [MeasureTheory.lintegral_const]
  apply ENNReal.top_mul
  simpa [Measure.restrict_apply_univ, hs] using hμs

end Formalization.EHP.Dependencies.PT3A3AdditionEndpointInfiniteLevelIndicatorTop
