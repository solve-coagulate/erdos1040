import Mathlib

namespace Formalization.EHP.Dependencies.PT3A3AdditionEndpointInfiniteLevelRestriction

open MeasureTheory
open scoped ENNReal

theorem lintegral_mono_indicator_top
    {α : Type*} [MeasurableSpace α] {μ : Measure α}
    {g : α → ℝ≥0∞} {s : Set α}
    (hs : ∀ x, x ∈ s → g x = ⊤) :
    (∫⁻ x, s.indicator (fun _ ↦ (⊤ : ℝ≥0∞)) x ∂μ) ≤
      ∫⁻ x, g x ∂μ := by
  exact MeasureTheory.lintegral_mono (fun x ↦ by
    by_cases hx : x ∈ s
    · simp [Set.indicator_of_mem hx, hs x hx]
    · simp [Set.indicator, hx])

end Formalization.EHP.Dependencies.PT3A3AdditionEndpointInfiniteLevelRestriction
