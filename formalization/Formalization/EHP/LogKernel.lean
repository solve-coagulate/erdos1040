/-
Copyright (c) 2026 Erdős capacity-one workbench contributors. All rights reserved.
Authors: Erdős capacity-one workbench contributors
-/
import Mathlib

set_option linter.style.header false

open MeasureTheory
open scoped ENNReal Topology

/-!
# Planar logarithmic kernel

Elementary estimates for the real-valued representative `Real.log ‖z-a‖`
used in the local `L1` part of root approximation.
-/

namespace Formalization.EHP

/-- A global bound reducing local integrability of the logarithmic kernel to
the integrability of `r⁻¹` and `r` in real dimension two. -/
theorem abs_log_le_inv_add_self (x : ℝ) (hx : 0 ≤ x) :
    |Real.log x| ≤ x⁻¹ + x := by
  rcases hx.eq_or_lt with rfl | hx
  · simp
  by_cases hsmall : x ≤ 1
  · have hmul : |Real.log x| * x < 1 := by
      simpa [abs_mul, abs_of_nonneg hx.le] using
        Real.abs_log_mul_self_lt x hx hsmall
    have hinv : |Real.log x| ≤ x⁻¹ := by
      rw [← one_div]
      exact (le_div_iff₀ hx).2 hmul.le
    exact hinv.trans (le_add_of_nonneg_right (by positivity))
  · have hlarge : 1 ≤ x := le_of_lt (lt_of_not_ge hsmall)
    rw [abs_of_nonneg (Real.log_nonneg hlarge)]
    exact (Real.log_le_self hx.le).trans (le_add_of_nonneg_left (by positivity))

/-- In real dimension two, the inverse norm is locally integrable. -/
theorem locallyIntegrable_norm_inv :
    LocallyIntegrable (fun z : ℂ ↦ ‖z‖⁻¹) volume := by
  refine locallyIntegrable_of_norm_le_rpow (μ := volume) (f := fun z : ℂ ↦ ‖z‖⁻¹)
    (C := 1) (α := 1) ?_ ?_ ?_ ?_
  · norm_num [Complex.finrank_real_complex]
  · norm_num [Complex.finrank_real_complex]
  · filter_upwards [] with z
    simp [Real.rpow_neg_one]
  · exact measurable_norm.inv.aestronglyMeasurable

/-- The norm itself is locally integrable, in the same `rpow` framework. -/
theorem locallyIntegrable_norm :
    LocallyIntegrable (fun z : ℂ ↦ ‖z‖) volume := by
  refine locallyIntegrable_of_norm_le_rpow (μ := volume) (f := fun z : ℂ ↦ ‖z‖)
    (C := 1) (α := -1) ?_ ?_ ?_ ?_
  · norm_num [Complex.finrank_real_complex]
  · norm_num [Complex.finrank_real_complex]
  · filter_upwards [] with z
    simp [Real.rpow_one]
  · exact measurable_norm.aestronglyMeasurable

/-- The real logarithm of the complex norm is locally integrable for planar
volume. This is the origin case of the log-kernel integrability theorem. -/
theorem locallyIntegrable_log_norm :
    LocallyIntegrable (fun z : ℂ ↦ Real.log ‖z‖) volume := by
  have hmajor := locallyIntegrable_norm_inv.add locallyIntegrable_norm
  refine hmajor.mono (Real.measurable_log.comp measurable_norm).aestronglyMeasurable ?_
  filter_upwards [] with z
  simpa [Pi.add_apply, Real.norm_eq_abs,
    abs_of_nonneg (add_nonneg (inv_nonneg.2 (norm_nonneg z)) (norm_nonneg z))] using
    abs_log_le_inv_add_self ‖z‖ (norm_nonneg z)

/-- The planar logarithmic kernel is locally integrable at every center. -/
theorem locallyIntegrable_log_norm_sub (a : ℂ) :
    LocallyIntegrable (fun z : ℂ ↦ Real.log ‖z - a‖) volume := by
  have hmap : Measure.map (⇑(Homeomorph.addRight (-a))) volume = volume := by
    simpa [Homeomorph.addRight] using (measurePreserving_add_right volume (-a)).map_eq
  have h := (locallyIntegrable_map_homeomorph (Homeomorph.addRight (-a))
    (f := fun z : ℂ ↦ Real.log ‖z‖) (μ := volume)).1
    (by
      rw [hmap]
      exact locallyIntegrable_log_norm)
  simpa [Function.comp_def, sub_eq_add_neg] using h

/-- Translation is an isometry for the `eLpNorm` with planar volume. -/
theorem eLpNorm_comp_add_right {E : Type*} [NormedAddCommGroup E]
    (f : ℂ → E) (p : ℝ≥0∞) (a : ℂ) (hf : AEStronglyMeasurable f volume) :
    eLpNorm (fun z ↦ f (z + a)) p volume = eLpNorm f p volume := by
  simpa [Function.comp_def] using
    eLpNorm_comp_measurePreserving (p := p) hf (measurePreserving_add_right volume a)

/-- Translation by a complex number, as a continuous self-map of the plane. -/
def translateRight (a : ℂ) : C(ℂ, ℂ) :=
  ⟨fun z ↦ z + a, continuous_id.add continuous_const⟩

/-- The family of right translations is continuous in the compact-open
topology on continuous maps. -/
theorem continuous_translateRight : Continuous (translateRight : ℂ → C(ℂ, ℂ)) := by
  apply ContinuousMap.continuous_of_continuous_uncurry
  change Continuous (fun p : ℂ × ℂ ↦ p.2 + p.1)
  fun_prop

/-- Translations act continuously on real-valued planar `L1` functions. -/
theorem continuous_lpTranslate (f : Lp ℝ 1 volume) :
    Continuous (fun a : ℂ ↦
      Lp.compMeasurePreserving (translateRight a)
        (measurePreserving_add_right volume a) f) := by
  exact continuous_const.compMeasurePreservingLp continuous_translateRight
    (fun a ↦ measurePreserving_add_right volume a) ENNReal.one_ne_top

/-- At zero displacement, the translated `L1` function converges back to the
original `L1` element. -/
theorem tendsto_lpTranslate_zero (f : Lp ℝ 1 volume) :
    Filter.Tendsto (fun a : ℂ ↦
      Lp.compMeasurePreserving (translateRight a)
        (measurePreserving_add_right volume a) f) (𝓝 0) (𝓝 f) := by
  have hzero : Lp.compMeasurePreserving (translateRight 0)
      (measurePreserving_add_right volume 0) f = f := by
    apply Lp.ext
    filter_upwards [Lp.coeFn_compMeasurePreserving f
      (measurePreserving_add_right volume 0)] with z hz
    simpa [translateRight] using hz
  simpa only [hzero] using (continuous_lpTranslate f).tendsto 0

/-- Every integrable real-valued planar function is continuous under
translation in `L1`, expressed with an explicit `eLpNorm` of representatives. -/
theorem tendsto_eLpNorm_translate_sub (f : ℂ → ℝ) (hf : Integrable f volume) :
    Filter.Tendsto (fun a : ℂ ↦
      eLpNorm (fun z ↦ f (z + a) - f z) 1 volume) (𝓝 0) (𝓝 0) := by
  let hmem : MemLp f 1 volume := memLp_one_iff_integrable.mpr hf
  have h := tendsto_lpTranslate_zero (hmem.toLp f)
  rw [Lp.tendsto_Lp_iff_tendsto_eLpNorm
    (fun a : ℂ ↦ Lp.compMeasurePreserving (translateRight a)
      (measurePreserving_add_right volume a) (hmem.toLp f)) f hmem] at h
  refine (Filter.tendsto_congr' ?_).mpr h
  filter_upwards [] with a
  apply eLpNorm_congr_ae
  have htranslate : (fun z : ℂ ↦ (hmem.toLp f) (z + a)) =ᵐ[volume]
      fun z ↦ f (z + a) := by
    simpa only [Function.comp_def] using
      (measurePreserving_add_right volume a).quasiMeasurePreserving.ae_eq_comp
        hmem.coeFn_toLp
  filter_upwards [Lp.coeFn_compMeasurePreserving (hmem.toLp f)
    (measurePreserving_add_right volume a), htranslate] with z hz hz'
  exact congrArg (fun x : ℝ ↦ x - f z) (hz.trans hz').symm

/-- A continuous compactly supported cutoff turns the locally integrable log
kernel into a globally integrable function. -/
theorem integrable_cutoff_log_norm_sub (a : ℂ) (χ : ℂ → ℝ)
    (hχ : Continuous χ) (hχc : HasCompactSupport χ) :
    Integrable (fun z ↦ χ z * Real.log ‖z - a‖) volume := by
  simpa [smul_eq_mul] using
    (locallyIntegrable_log_norm_sub a).integrable_smul_left_of_hasCompactSupport hχ hχc

/-- A smooth cutoff centered at zero, equal to one on a ball slightly larger
than the requested nonnegative radius. -/
noncomputable def diskCutoff (R : ℝ) (hR : 0 ≤ R) : ContDiffBump (0 : ℂ) where
  rIn := R + 1
  rOut := R + 2
  rIn_pos := by linarith
  rIn_lt_rOut := by linarith

/-- The logarithmic kernel times the standard disk cutoff is globally
integrable. -/
theorem integrable_diskCutoff_log_norm_sub (R : ℝ) (hR : 0 ≤ R) (a : ℂ) :
    Integrable (fun z ↦ diskCutoff R hR z * Real.log ‖z - a‖) volume := by
  apply integrable_cutoff_log_norm_sub a (diskCutoff R hR)
  · exact (diskCutoff R hR).continuous
  · exact (diskCutoff R hR).hasCompactSupport

/-- The standard cutoff is one throughout the requested closed disk. -/
theorem diskCutoff_eq_one_of_mem_closedBall (R : ℝ) (hR : 0 ≤ R) {z : ℂ}
    (hz : z ∈ Metric.closedBall 0 R) : diskCutoff R hR z = 1 := by
  apply (diskCutoff R hR).one_of_mem_closedBall
  apply mem_closedBall_zero_iff.mpr
  have hz' : ‖z‖ ≤ R := mem_closedBall_zero_iff.mp hz
  change ‖z‖ ≤ R + 1
  linarith

/-- A displacement of norm at most one preserves the equality-to-one property
on the original radius-`R` disk. -/
theorem diskCutoff_add_eq_one_of_mem_closedBall (R : ℝ) (hR : 0 ≤ R)
    {z a : ℂ} (hz : z ∈ Metric.closedBall 0 R) (ha : ‖a‖ ≤ 1) :
    diskCutoff R hR (z + a) = 1 := by
  apply (diskCutoff R hR).one_of_mem_closedBall
  apply mem_closedBall_zero_iff.mpr
  have hz' : ‖z‖ ≤ R := mem_closedBall_zero_iff.mp hz
  change ‖z + a‖ ≤ R + 1
  exact (norm_add_le z a).trans (by linarith)

/-- A restricted `eLpNorm` is bounded by the global one whenever the two
functions agree almost everywhere on the restricting set. -/
theorem eLpNorm_restrict_le_of_ae_eq {α E : Type*} [MeasurableSpace α]
    [NormedAddCommGroup E] (μ : Measure α) (s : Set α) (p : ℝ≥0∞)
    {f g : α → E} (hfg : f =ᵐ[μ.restrict s] g) :
    eLpNorm f p (μ.restrict s) ≤ eLpNorm g p μ := by
  calc
    eLpNorm f p (μ.restrict s) = eLpNorm g p (μ.restrict s) := eLpNorm_congr_ae hfg
    _ ≤ eLpNorm g p μ := eLpNorm_restrict_le _ _ _ _

/-- On a fixed disk, the translated logarithmic-kernel difference is bounded
by the global difference of an integrable cutoff kernel. -/
theorem eLpNorm_logKernel_restrict_le_cutoff (R : ℝ) (hR : 0 ≤ R) (a : ℂ)
    (ha : ‖a‖ ≤ 1) :
    eLpNorm (fun z : ℂ ↦ Real.log ‖z + a‖ - Real.log ‖z‖) 1
        (volume.restrict (Metric.closedBall 0 R)) ≤
      eLpNorm (fun z ↦
        diskCutoff R hR (z + a) * Real.log ‖z + a‖ -
          diskCutoff R hR z * Real.log ‖z‖) 1 volume := by
  apply eLpNorm_restrict_le_of_ae_eq
  apply Set.EqOn.aeEq_restrict _ Metric.isClosed_closedBall.measurableSet
  intro z hz
  change Real.log ‖z + a‖ - Real.log ‖z‖ =
    diskCutoff R hR (z + a) * Real.log ‖z + a‖ -
      diskCutoff R hR z * Real.log ‖z‖
  rw [diskCutoff_add_eq_one_of_mem_closedBall R hR hz ha,
    diskCutoff_eq_one_of_mem_closedBall R hR hz]
  ring

/-- The logarithmic kernel is continuous under translation in `L1` on every
fixed closed disk. This uses only local integrability and translation
invariance of planar volume, not potential theory. -/
theorem tendsto_eLpNorm_logKernel_restrict_zero (R : ℝ) (hR : 0 ≤ R) :
    Filter.Tendsto (fun a : ℂ ↦
      eLpNorm (fun z : ℂ ↦ Real.log ‖z + a‖ - Real.log ‖z‖) 1
        (volume.restrict (Metric.closedBall 0 R))) (𝓝 0) (𝓝 0) := by
  let f : ℂ → ℝ := fun z ↦ diskCutoff R hR z * Real.log ‖z‖
  have hf : Integrable f volume := by
    simpa [f] using integrable_diskCutoff_log_norm_sub R hR 0
  have hglobal := tendsto_eLpNorm_translate_sub f hf
  apply tendsto_of_tendsto_of_tendsto_of_le_of_le' tendsto_const_nhds hglobal
  · exact Filter.Eventually.of_forall fun _ ↦ bot_le
  · have hsmall : ∀ᶠ a : ℂ in 𝓝 0, ‖a‖ ≤ 1 := by
      have hball : Metric.ball (0 : ℂ) 1 ∈ 𝓝 0 :=
        Metric.ball_mem_nhds 0 zero_lt_one
      filter_upwards [hball] with a ha
      have hnorm : ‖a‖ < 1 := by
        simpa [dist_zero_right] using (Metric.mem_ball.mp ha)
      exact hnorm.le
    filter_upwards [hsmall] with a ha
    simpa [f] using eLpNorm_logKernel_restrict_le_cutoff R hR a ha

/-- On a fixed closed disk, the logarithmic kernel depends continuously in
`L1` on its center. -/
theorem tendsto_eLpNorm_logKernel_restrict (R : ℝ) (hR : 0 ≤ R) (a : ℂ) :
    Filter.Tendsto (fun b : ℂ ↦
      eLpNorm (fun z : ℂ ↦ Real.log ‖z - b‖ - Real.log ‖z - a‖) 1
        (volume.restrict (Metric.closedBall 0 R))) (𝓝 a) (𝓝 0) := by
  let f : ℂ → ℝ := fun z ↦ diskCutoff R hR z * Real.log ‖z - a‖
  have hf : Integrable f volume := by
    simpa [f] using integrable_diskCutoff_log_norm_sub R hR a
  have hdisplacement : Filter.Tendsto (fun b : ℂ ↦ a - b) (𝓝 a) (𝓝 0) := by
    simpa using (continuous_const.sub continuous_id : Continuous (fun b : ℂ ↦ a - b)).tendsto a
  have hglobal := (tendsto_eLpNorm_translate_sub f hf).comp hdisplacement
  apply tendsto_of_tendsto_of_tendsto_of_le_of_le' tendsto_const_nhds hglobal
  · exact Filter.Eventually.of_forall fun _ ↦ bot_le
  · have hsmall_zero : ∀ᶠ d : ℂ in 𝓝 0, ‖d‖ ≤ 1 := by
      have hball : Metric.ball (0 : ℂ) 1 ∈ 𝓝 0 :=
        Metric.ball_mem_nhds 0 zero_lt_one
      filter_upwards [hball] with d hd
      have hnorm : ‖d‖ < 1 := by
        simpa [dist_zero_right] using (Metric.mem_ball.mp hd)
      exact hnorm.le
    have hsmall : ∀ᶠ b : ℂ in 𝓝 a, ‖a - b‖ ≤ 1 :=
      hdisplacement.eventually hsmall_zero
    filter_upwards [hsmall] with b hb
    apply eLpNorm_restrict_le_of_ae_eq
    apply Set.EqOn.aeEq_restrict _ Metric.isClosed_closedBall.measurableSet
    intro z hz
    dsimp [f]
    rw [diskCutoff_add_eq_one_of_mem_closedBall R hR hz hb,
      diskCutoff_eq_one_of_mem_closedBall R hR hz]
    have hshift : z + (a - b) - a = z - b := by ring
    rw [hshift]
    ring

end Formalization.EHP
