/- Staging refactored PT3 boundary; source mathematics remains external. -/

import Mathlib
import Formalization.EHP.Dependencies.RefactoredKernel

open MeasureTheory

namespace Formalization.EHP.Dependencies.RefactoredBoundary

structure PT3 where
  isPolar : Set ℂ → Prop
  polarSets_have_area_zero :
    ∀ S : Set ℂ, isPolar S → volume S = 0
  finitePolarUnion :
    ∀ (exceptionalSets : Finset (Set ℂ)),
      (∀ S : Set ℂ, S ∈ exceptionalSets → isPolar S) →
      isPolar (⋃ S ∈ exceptionalSets, S)

end Formalization.EHP.Dependencies.RefactoredBoundary
