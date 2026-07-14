/-
ENT classical source contract.

This package records the entire-function data attributed to the KLR/NPS
construction. The elementary filter argument converting the real asymptotic
to positive real-part divergence lives in ENTAdapter.
-/

import Mathlib

namespace Formalization.EHP.Dependencies.ENTSource

structure KLRSource where
  E : ℂ → ℂ
  E_isEntire : Differentiable ℂ E
  E_realOnReal : ∀ x : ℝ, Complex.im (E x) = 0
  stripBound : ℝ
  E_boundedOnStrip :
    ∀ z : ℂ, 0 < z.re → Real.pi / 2 ≤ |z.im| → ‖E z‖ ≤ stripBound
  realAsymptotic :
    Filter.Tendsto
      (fun x : ℝ ↦ (E x).re / Real.exp (Real.exp x))
      Filter.atTop (nhds 1)

end Formalization.EHP.Dependencies.ENTSource
