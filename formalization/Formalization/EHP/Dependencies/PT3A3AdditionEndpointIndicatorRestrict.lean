import Mathlib

namespace Formalization.EHP.Dependencies.PT3A3AdditionEndpointIndicatorRestrict

open MeasureTheory
open scoped ENNReal

theorem indicator_top_lintegral_eq_restrict
    {α : Type*} [MeasurableSpace α] (μ : Measure α) (s : Set α)
    (hs : MeasurableSet s) :
    (∫⁻ x, s.indicator (fun _ : α ↦ (⊤ : ℝ≥0∞)) x ∂μ) =
      (∫⁻ _ : α, (⊤ : ℝ≥0∞) ∂(μ.restrict s)) := by
  rw [MeasureTheory.lintegral_indicator hs]

end Formalization.EHP.Dependencies.PT3A3AdditionEndpointIndicatorRestrict
