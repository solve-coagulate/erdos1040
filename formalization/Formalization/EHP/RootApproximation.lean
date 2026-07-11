/-
Copyright (c) 2026 Erdős capacity-one workbench contributors. All rights reserved.
Authors: Erdős capacity-one workbench contributors
-/
import Formalization.EHP.LogKernel

set_option linter.style.header false

/-!
# Finite root-potential approximation

The finite-dimensional part of the root approximation argument. Rational
discretization of an arbitrary measure is deliberately a later step.
-/

open MeasureTheory
open scoped ENNReal Topology

namespace Formalization.EHP

/-- The finite logarithmic potential associated with a root family. -/
noncomputable def rootLogSum {n : ℕ} (roots : Fin n → ℂ) : ℂ → ℝ :=
  fun z ↦ ∑ i, Real.log ‖z - roots i‖

/-- A finite root-log sum is integrable on every closed disk. -/
theorem integrable_rootLogSum_restrict (R : ℝ) {n : ℕ} (roots : Fin n → ℂ) :
    Integrable (rootLogSum roots) (volume.restrict (Metric.closedBall 0 R)) := by
  apply integrable_finsetSum
  intro i _
  exact (locallyIntegrable_log_norm_sub (roots i)).integrableOn_isCompact
    (isCompact_closedBall (0 : ℂ) R)

/-- The `L1` distance between two finite root-log sums is bounded by the sum
of the distances of the individual logarithmic kernels. -/
theorem eLpNorm_rootLogSum_sub_le_sum (R : ℝ) {n : ℕ} (roots roots' : Fin n → ℂ) :
    eLpNorm (fun z ↦ rootLogSum roots' z - rootLogSum roots z) 1
        (volume.restrict (Metric.closedBall 0 R)) ≤
      ∑ i, eLpNorm (fun z ↦ Real.log ‖z - roots' i‖ - Real.log ‖z - roots i‖) 1
        (volume.restrict (Metric.closedBall 0 R)) := by
  rw [show (fun z ↦ rootLogSum roots' z - rootLogSum roots z) =
      ∑ i, fun z ↦ Real.log ‖z - roots' i‖ - Real.log ‖z - roots i‖ by
    funext z
    simp only [rootLogSum]
    rw [show (∑ i, fun z ↦ Real.log ‖z - roots' i‖ - Real.log ‖z - roots i‖) z =
      ∑ i, (Real.log ‖z - roots' i‖ - Real.log ‖z - roots i‖) by simp]
    rw [← Finset.sum_sub_distrib]]
  refine eLpNorm_sum_le ?_ (by norm_num)
  intro i _
  exact ((locallyIntegrable_log_norm_sub (roots' i)).integrableOn_isCompact
    (isCompact_closedBall (0 : ℂ) R)).sub
    ((locallyIntegrable_log_norm_sub (roots i)).integrableOn_isCompact
      (isCompact_closedBall (0 : ℂ) R)) |>.aestronglyMeasurable

/-- Moving finitely many roots continuously moves their finite logarithmic
potential continuously in `L1` on every closed disk. -/
theorem tendsto_eLpNorm_rootLogSum (R : ℝ) (hR : 0 ≤ R) {n : ℕ}
    (roots : Fin n → ℂ) :
    Filter.Tendsto (fun roots' : Fin n → ℂ ↦
      eLpNorm (fun z ↦ rootLogSum roots' z - rootLogSum roots z) 1
        (volume.restrict (Metric.closedBall 0 R))) (𝓝 roots) (𝓝 0) := by
  have hterm (i : Fin n) : Filter.Tendsto (fun roots' : Fin n → ℂ ↦
      eLpNorm (fun z ↦ Real.log ‖z - roots' i‖ - Real.log ‖z - roots i‖) 1
        (volume.restrict (Metric.closedBall 0 R))) (𝓝 roots) (𝓝 0) := by
    have heval : Filter.Tendsto (fun roots' : Fin n → ℂ ↦ roots' i)
        (𝓝 roots) (𝓝 (roots i)) := (continuous_apply i).continuousAt
    exact (tendsto_eLpNorm_logKernel_restrict R hR (roots i)).comp heval
  have hsum : Filter.Tendsto (fun roots' : Fin n → ℂ ↦
      ∑ i, eLpNorm (fun z ↦ Real.log ‖z - roots' i‖ - Real.log ‖z - roots i‖) 1
        (volume.restrict (Metric.closedBall 0 R))) (𝓝 roots) (𝓝 0) := by
    simpa using tendsto_finsetSum (s := Finset.univ) (fun i _ ↦ hterm i)
  apply tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds hsum
  · exact fun _ ↦ bot_le
  · intro roots'
    exact eLpNorm_rootLogSum_sub_le_sum R roots roots'

end Formalization.EHP
