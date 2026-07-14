/- Staging refactored ENT boundary; source mathematics remains external. -/

import Mathlib

namespace Formalization.EHP.Dependencies.RefactoredBoundary

structure ENT where
  E : ℂ → ℂ
  E_isEntire : Differentiable ℂ E
  stripBound : ℝ
  E_boundedOnStrip :
    ∀ z : ℂ, 0 < z.re → Real.pi / 2 ≤ |z.im| → ‖E z‖ ≤ stripBound
  E_re_tendsToInfinity :
    Filter.Tendsto (fun x : ℝ ↦ (E x).re) Filter.atTop Filter.atTop

end Formalization.EHP.Dependencies.RefactoredBoundary
