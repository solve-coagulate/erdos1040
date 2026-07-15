import Formalization.EHP.Dependencies.ERealFiniteAE

namespace Formalization.EHP.Dependencies.PT3A4SingularLevelNullFromIntegrability

open MeasureTheory
open scoped ENNReal
open ERealFiniteAE

theorem singular_level_null_from_integrability
    {α : Type*} [MeasurableSpace α]
    {u : α → EReal} {μ : Measure α}
    (hu : ERealLIntegrable u μ) :
    μ {x | u x = (⊥ : EReal)} = 0 := by
  have hne : ∀ᵐ x ∂μ, u x ≠ (⊥ : EReal) := by
    filter_upwards [finite_ae_of_eRealLIntegrable hu] with x hx
    exact hx.1
  simpa [ae_iff] using hne

end Formalization.EHP.Dependencies.PT3A4SingularLevelNullFromIntegrability
