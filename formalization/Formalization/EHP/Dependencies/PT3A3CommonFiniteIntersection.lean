import Mathlib

open MeasureTheory

namespace Formalization.EHP.Dependencies.PT3A3CommonFiniteIntersection

theorem exists_mem_of_restrict_ae_and_measure_ne_zero
    {α : Type*} [MeasurableSpace α] (μ : Measure α) {s : Set α}
    (hs : μ s ≠ 0) {p q : α → Prop}
    (hp : ∀ᵐ x ∂μ.restrict s, p x)
    (hq : ∀ᵐ x ∂μ.restrict s, q x) :
    ∃ x, x ∈ s ∧ p x ∧ q x := by
  exact Measure.exists_mem_of_measure_ne_zero_of_ae hs (hp.and hq)

end Formalization.EHP.Dependencies.PT3A3CommonFiniteIntersection
