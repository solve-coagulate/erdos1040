import Mathlib

open scoped ENNReal

namespace PT3A3ERealPositiveBranchMeasurable

theorem measurable_ereal_positive_branch :
    Measurable (fun x : EReal => ENNReal.ofReal (max x.toReal 0)) := by
  exact measurable_ereal_toReal.max measurable_const |>.ennreal_ofReal

end PT3A3ERealPositiveBranchMeasurable
