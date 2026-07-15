import Mathlib

namespace Formalization.EHP.Dependencies.PT3A3AdditionEndpointLIntegralMonotonicity

open MeasureTheory
open scoped ENNReal

theorem lintegral_mono_pointwise
    {α : Type*} [MeasurableSpace α] {μ : Measure α} {f g : α → ℝ≥0∞}
    (hfg : ∀ x, f x ≤ g x) :
    ∫⁻ x, f x ∂μ ≤ ∫⁻ x, g x ∂μ := by
  exact MeasureTheory.lintegral_mono hfg

end Formalization.EHP.Dependencies.PT3A3AdditionEndpointLIntegralMonotonicity
