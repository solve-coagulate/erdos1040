import Formalization.EHP.Dependencies.ERealFiniteAE

open MeasureTheory

namespace Formalization.EHP.Dependencies.PT3A3CommonFiniteSum

open ERealFiniteAE

theorem exists_common_finite_sum_ne_bot
    {α : Type*} [MeasurableSpace α] (μ : Measure α) {s : Set α}
    (hs : μ s ≠ 0) {u v : α → EReal}
    (hu : ERealLIntegrable u (μ.restrict s))
    (hv : ERealLIntegrable v (μ.restrict s)) :
    ∃ x, x ∈ s ∧ u x ≠ ⊥ ∧ u x ≠ ⊤ ∧ v x ≠ ⊥ ∧ v x ≠ ⊤ ∧
      u x + v x ≠ (⊥ : EReal) := by
  obtain ⟨x, hxs, ⟨hu_bot, hu_top⟩, ⟨hv_bot, hv_top⟩⟩ :=
    Measure.exists_mem_of_measure_ne_zero_of_ae hs
      ((finite_ae_of_eRealLIntegrable hu).and
        (finite_ae_of_eRealLIntegrable hv))
  refine ⟨x, hxs, hu_bot, hu_top, hv_bot, hv_top, ?_⟩
  simp [hu_bot, hu_top, hv_bot, hv_top]

end Formalization.EHP.Dependencies.PT3A3CommonFiniteSum
