import Mathlib

open scoped ENNReal

namespace PT3A3ERealBranchSumMeasurable

theorem measurable_positive_add_negative_branches
    {α : Type*} [MeasurableSpace α] {u : α → EReal}
    (hu : Measurable u) :
    Measurable (fun x =>
      ENNReal.ofReal (max (u x).toReal 0) +
        ENNReal.ofReal (max (-(u x).toReal) 0)) := by
  exact ((measurable_ereal_toReal.comp hu).max measurable_const |>.ennreal_ofReal).add
    ((measurable_ereal_toReal.comp hu).neg.max measurable_const |>.ennreal_ofReal)

end PT3A3ERealBranchSumMeasurable
