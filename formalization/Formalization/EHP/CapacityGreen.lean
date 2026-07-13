/-
Copyright (c) 2026 Erdős capacity-one workbench contributors. All rights reserved.
Authors: Erdős capacity-one workbench contributors
-/
import Mathlib
import Formalization.EHP.ExternalInputs
import Formalization.EHP.LogPotential

set_option linter.style.header false

open MeasureTheory

/-!
# Capacity and Green-theory boundary

This file names the capacity-theory objects needed by the full capacity-one
formalization. It is a dependency boundary, not a proof of the analytic
claims. The eventual implementation should replace these declarations with
actual Lean definitions/theorems or verified imports.
-/

namespace Formalization.EHP.CapacityGreen

/-- The two geometric objects supplied by a capacity-theory implementation.
Keeping them in an explicit record prevents the final theorem from silently
using a global capacity or hull oracle. -/
structure CapacityGeometry where
  /-- The capacity of a compact set, in the target theorem's normalization. -/
  capacity : Set ℂ → ℝ
  /-- The filled polynomial hull of a planar set. -/
  filledHull : Set ℂ → Set ℂ

/-- PT1: equilibrium/Green theory boundary input. -/
structure PT1 (isPolar : Set ℂ → Prop) where
  /-- Capacity in the normalization used by the target theorem. -/
  capacity : Set ℂ → ℝ
  /-- Filled polynomial hull of a planar set. -/
  filledHull : Set ℂ → Set ℂ
  /-- The filled hull of a compact set is compact. -/
  filledHull_isCompact : ∀ K : Set ℂ, IsCompact K → IsCompact (filledHull K)
  /-- The compact set is contained in its filled hull. -/
  subset_filledHull : ∀ K : Set ℂ, K ⊆ filledHull K
  /-- The outer boundary of the filled hull lies in the original compact. -/
  frontier_filledHull_subset : ∀ (K : Set ℂ), IsCompact K →
    frontier (filledHull K) ⊆ K
  /-- Filling does not change capacity. -/
  capacity_filledHull : ∀ (K : Set ℂ), IsCompact K →
    capacity (filledHull K) = capacity K
  /-- The equilibrium measure for the compact input. -/
  equilibriumMeasure : Set ℂ → Measure ℂ
  /-- The equilibrium measure is a probability measure for each compact input. -/
  equilibriumMeasure_isProbability : ∀ (K : Set ℂ), IsCompact K → capacity K = 1 →
    IsProbabilityMeasure (equilibriumMeasure K)
  /-- The equilibrium measure is carried by the compact input. -/
  equilibriumMeasure_supportedOnK : ∀ (K : Set ℂ), IsCompact K → capacity K = 1 →
    equilibriumMeasure K Kᶜ = 0
  /-- The Green function at infinity for the filled compact. -/
  greenFunction : Set ℂ → ℂ → ℝ
  /-- The domain on which the equilibrium-potential/Green identity is used. -/
  greenDomain : Set ℂ → Set ℂ
  /-- For the filled hull, the Green domain is exactly the exterior. -/
  greenDomain_eq_filledHull_compl :
    ∀ K : Set ℂ, greenDomain K = (filledHull K)ᶜ
  /-- The Green domain lies outside the compact input. -/
  greenDomain_subset_compl : ∀ K : Set ℂ, greenDomain K ⊆ Kᶜ
  /-- The Green function is strictly positive in the exterior. -/
  greenFunction_pos_on_compl :
    ∀ (K : Set ℂ), IsCompact K → capacity K = 1 →
      ∀ z : ℂ, z ∉ filledHull K → 0 < greenFunction K z
  /-- The Green function is continuous throughout the exterior. -/
  greenFunction_continuousOn_compl :
    ∀ (K : Set ℂ), IsCompact K → capacity K = 1 →
      ContinuousOn (greenFunction K) (filledHull K)ᶜ
  /-- The equilibrium potential vanishes q.e. on the compact. -/
  equilibriumPotential_qe :
    ∀ (K : Set ℂ), IsCompact K → capacity K = 1 →
      ∃ N : Set ℂ, isPolar N ∧
        ∀ z : ℂ, z ∈ K \ N → logPotential (equilibriumMeasure K) z = 0
  /-- The equilibrium potential also vanishes q.e. on the filled hull. -/
  equilibriumPotential_filledHull_qe :
    ∀ (K : Set ℂ), IsCompact K → capacity K = 1 →
      ∃ N : Set ℂ, isPolar N ∧
        ∀ z : ℂ, z ∈ filledHull K \ N →
          logPotential (equilibriumMeasure K) z = 0
  /-- The same filled-hull q.e. set carries the Bochner integrability of the
      equilibrium logarithmic kernel used in finite-measure buffers. -/
  equilibriumPotential_filledHull_qe_integrable :
    ∀ (K : Set ℂ) (hK : IsCompact K) (hcap : capacity K = 1),
      ∀ z : ℂ, z ∈ filledHull K \
        (Classical.choose (equilibriumPotential_filledHull_qe K hK hcap)) →
        Integrable (fun w : ℂ ↦ Real.log ‖z - w‖) (equilibriumMeasure K)
  /-- The equilibrium potential identity against the Green function. -/
  equilibriumPotential_eq_green :
    ∀ (K : Set ℂ), IsCompact K → capacity K = 1 →
      ∀ z : ℂ, z ∈ greenDomain K →
      logPotential (equilibriumMeasure K) z = greenFunction K z

end Formalization.EHP.CapacityGreen
