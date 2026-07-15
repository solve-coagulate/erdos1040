/-
Copyright (c) 2026 Erdős capacity-one workbench contributors. All rights reserved.
Authors: Erdős capacity-one workbench contributors
-/
import Mathlib

namespace Formalization.EHP.Dependencies.A1StripRegionInclusion

/-- The project strip lies in the complement of the NPS central strip. -/
theorem target_region_mem_complement {z : ℂ}
    (hzre : 0 < z.re) (hzim : Real.pi / 2 ≤ |z.im|) :
    z.re ≤ 0 ∨ Real.pi / 2 ≤ |z.im| := by
  exact Or.inr hzim

end Formalization.EHP.Dependencies.A1StripRegionInclusion
