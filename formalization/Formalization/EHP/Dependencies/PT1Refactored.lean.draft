/- Staging refactored PT1 boundary; source mathematics remains external. -/

import Mathlib
import Formalization.EHP.Dependencies.RefactoredKernel
import Formalization.EHP.Dependencies.PT3Refactored

open MeasureTheory

namespace Formalization.EHP.Dependencies.RefactoredBoundary

structure PT1 (isPolar : Set ℂ → Prop) (kernel : PotentialKernel) where
  capacity : Set ℂ → ℝ
  filledHull : Set ℂ → Set ℂ
  filledHull_isCompact :
    ∀ K : Set ℂ, IsCompact K → IsCompact (filledHull K)
  subset_filledHull :
    ∀ K : Set ℂ, K ⊆ filledHull K
  frontier_filledHull_subset :
    ∀ K : Set ℂ, IsCompact K → frontier (filledHull K) ⊆ K
  capacity_filledHull :
    ∀ K : Set ℂ, IsCompact K → capacity (filledHull K) = capacity K
  equilibriumMeasure : Set ℂ → Measure ℂ
  equilibriumMeasure_isProbability :
    ∀ K : Set ℂ, IsCompact K → capacity K = 1 →
      IsProbabilityMeasure (equilibriumMeasure K)
  equilibriumMeasure_supportedOnK :
    ∀ K : Set ℂ, IsCompact K → capacity K = 1 →
      equilibriumMeasure K Kᶜ = 0
  greenFunction : Set ℂ → ℂ → ℝ
  greenDomain : Set ℂ → Set ℂ
  greenDomain_eq_filledHull_compl :
    ∀ K : Set ℂ, greenDomain K = (filledHull K)ᶜ
  greenDomain_isOpen :
    ∀ K : Set ℂ, IsCompact K → IsOpen (greenDomain K)
  greenDomain_isConnected :
    ∀ K : Set ℂ, IsCompact K → IsConnected (greenDomain K)
  greenFunction_pos_on_compl :
    ∀ K : Set ℂ, IsCompact K → capacity K = 1 →
      ∀ z : ℂ, z ∉ filledHull K → 0 < greenFunction K z
  greenFunction_continuousOn_compl :
    ∀ K : Set ℂ, IsCompact K → capacity K = 1 →
      ContinuousOn (greenFunction K) (filledHull K)ᶜ
  equilibriumPotentialWitness :
    ∀ K : Set ℂ, IsCompact K → capacity K = 1 →
      ExtendedQEPotentialWitness isPolar (equilibriumMeasure K)
        (filledHull K)
        (kernel.extendedLogPotential (equilibriumMeasure K))
        (fun _ ↦ (0 : EReal))
  equilibriumExteriorIdentity :
    ∀ K : Set ℂ, IsCompact K → capacity K = 1 →
      ∀ z : ℂ, z ∈ (filledHull K)ᶜ →
        kernel.extendedLogPotential (equilibriumMeasure K) z =
          (greenFunction K z : EReal)

end Formalization.EHP.Dependencies.RefactoredBoundary
