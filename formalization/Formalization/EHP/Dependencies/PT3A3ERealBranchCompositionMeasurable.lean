import Mathlib

open scoped ENNReal

namespace PT3A3ERealBranchCompositionMeasurable

theorem measurable_positive_negative_branches
    {α : Type*} [MeasurableSpace α] {u : α → EReal}
    (hu : Measurable u) :
    Measurable (fun x => ENNReal.ofReal (max (u x).toReal 0)) ∧
      Measurable (fun x => ENNReal.ofReal (max (-(u x).toReal) 0)) := by
  constructor
  · exact (measurable_ereal_toReal.comp hu).max measurable_const |>.ennreal_ofReal
  · exact (measurable_ereal_toReal.comp hu).neg.max measurable_const |>.ennreal_ofReal

end PT3A3ERealBranchCompositionMeasurable
