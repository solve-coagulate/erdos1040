import Mathlib

namespace Formalization.EHP.Dependencies.PT3A3AdditionEndpointNullity

open MeasureTheory

theorem four_endpoint_loci_null
    {α : Type*} [MeasurableSpace α] {μ : Measure α}
    {s₁ s₂ s₃ s₄ : Set α}
    (h₁ : μ s₁ = 0) (h₂ : μ s₂ = 0)
    (h₃ : μ s₃ = 0) (h₄ : μ s₄ = 0) :
    μ (s₁ ∪ s₂ ∪ s₃ ∪ s₄) = 0 := by
  apply le_antisymm
  · calc
      μ (s₁ ∪ s₂ ∪ s₃ ∪ s₄) ≤ μ (s₁ ∪ s₂ ∪ s₃) + μ s₄ := measure_union_le _ _
      _ ≤ (μ (s₁ ∪ s₂) + μ s₃) + μ s₄ := by
        gcongr
        exact measure_union_le _ _
      _ ≤ ((μ s₁ + μ s₂) + μ s₃) + μ s₄ := by
        gcongr
        exact measure_union_le _ _
      _ = 0 := by simp [h₁, h₂, h₃, h₄]
  · exact bot_le

end Formalization.EHP.Dependencies.PT3A3AdditionEndpointNullity
