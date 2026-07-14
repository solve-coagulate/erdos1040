/-
PT2 one-pole balayage staging package.

The harmonic measure itself is supplied by PT2HarmonicMeasure.Source. This
module isolates the potential identity and its named q.e. witness.
-/

import Mathlib
import Formalization.EHP.Dependencies.PT2HarmonicMeasure
import Formalization.EHP.Dependencies.RefactoredKernel

namespace Formalization.EHP.Dependencies.PT2Balayage

open RefactoredBoundary

structure Source
    (pt3 : PT3)
    (kernel : PotentialKernel)
    (pt1 : PT1 pt3.isPolar kernel)
    (harmonic : PT2HarmonicMeasure.Source pt3 pt1) where
  balayagePotential :
    ∀ (K : Set ℂ), IsCompact K → pt1.capacity K = 1 →
      ∀ a : ℂ, a ∉ pt1.filledHull K →
        ExtendedQEPotentialWitness pt3.isPolar (harmonic.harmonicMeasure K a)
          (pt1.filledHull K)
          (kernel.extendedLogPotential (harmonic.harmonicMeasure K a))
          (fun z ↦
            ((Real.log ‖z - a‖ - pt1.greenFunction K a : ℝ) : EReal))

end Formalization.EHP.Dependencies.PT2Balayage
