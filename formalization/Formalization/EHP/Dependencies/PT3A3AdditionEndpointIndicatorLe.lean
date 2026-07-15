import Mathlib

namespace Formalization.EHP.Dependencies.PT3A3AdditionEndpointIndicatorLe

open MeasureTheory
open scoped ENNReal

theorem indicator_top_le
    {α : Type*} {s : Set α} (g : α → ℝ≥0∞)
    (hs : ∀ x, x ∈ s → g x = ⊤) :
    s.indicator (fun _ ↦ ⊤) ≤ g := by
  intro x
  by_cases hx : x ∈ s
  · simp [Set.indicator_of_mem hx, hs x hx]
  · simp [Set.indicator, hx]

end Formalization.EHP.Dependencies.PT3A3AdditionEndpointIndicatorLe
