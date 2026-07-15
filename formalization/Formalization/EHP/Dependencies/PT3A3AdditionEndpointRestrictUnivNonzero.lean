import Mathlib

namespace Formalization.EHP.Dependencies.PT3A3AdditionEndpointRestrictUnivNonzero

open MeasureTheory

theorem restrict_univ_ne_zero_iff
    {α : Type*} [MeasurableSpace α] (μ : Measure α) (s : Set α)
    (hs : MeasurableSet s) :
    (μ.restrict s) Set.univ ≠ 0 ↔ μ s ≠ 0 := by
  simp [Measure.restrict_apply_univ, hs]

end Formalization.EHP.Dependencies.PT3A3AdditionEndpointRestrictUnivNonzero
