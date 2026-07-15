import Mathlib

open scoped ENNReal

namespace PT3A3ERealFiniteBranchMeasurable

theorem measurable_ereal_toReal_abs_ofReal :
    Measurable (fun x : EReal => ENNReal.ofReal |x.toReal|) := by
  exact measurable_ereal_toReal.abs.ennreal_ofReal

end PT3A3ERealFiniteBranchMeasurable
