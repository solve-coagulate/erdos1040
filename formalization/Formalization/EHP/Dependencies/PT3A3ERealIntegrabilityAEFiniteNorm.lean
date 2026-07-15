import Formalization.EHP.Dependencies.ERealFiniteAE

namespace Formalization.EHP.Dependencies.PT3A3ERealIntegrabilityAEFiniteNorm

open MeasureTheory
open scoped ENNReal
open ERealFiniteAE

theorem finite_norm_ae_of_eRealLIntegrable
    {α : Type*} [MeasurableSpace α]
    {u : α → EReal} {μ : Measure α}
    (hu : ERealLIntegrable u μ) :
    ∀ᵐ x ∂μ, eRealNorm (u x) < (⊤ : ℝ≥0∞) := by
  exact ae_lt_top hu.measurable hu.finite

end Formalization.EHP.Dependencies.PT3A3ERealIntegrabilityAEFiniteNorm
