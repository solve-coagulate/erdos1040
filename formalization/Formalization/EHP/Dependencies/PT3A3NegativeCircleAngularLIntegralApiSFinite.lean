import Mathlib

open MeasureTheory

namespace Formalization.EHP.Dependencies.PT3A3NegativeCircleAngularLIntegralApiSFinite

theorem sFinite_of_isFiniteMeasure {α : Type*} [MeasurableSpace α]
    (μ : Measure α) [IsFiniteMeasure μ] : SFinite μ := by
  infer_instance

end Formalization.EHP.Dependencies.PT3A3NegativeCircleAngularLIntegralApiSFinite
