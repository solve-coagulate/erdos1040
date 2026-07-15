import Mathlib

namespace Formalization.EHP.Dependencies.PT3A3AdditionAEComplementNull

open MeasureTheory

theorem ae_not_mem_of_measure_zero
    {α : Type*} [MeasurableSpace α] {μ : Measure α} {s : Set α}
    (hs : μ s = 0) : ∀ᵐ x ∂μ, x ∉ s := by
  simpa [ae_iff, hs]

end Formalization.EHP.Dependencies.PT3A3AdditionAEComplementNull
