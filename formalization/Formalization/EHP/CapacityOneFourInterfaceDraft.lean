/-
Copyright (c) 2026 Erdős capacity-one workbench contributors. All rights reserved.
Authors: Erdős capacity-one workbench contributors
-/

import Formalization.EHP.CapacityOne

/-!
# Compiled complete four-interface conditional theorem

This file contains the complete local construction chain and is imported by
the normal Lake target. It contains no axioms, `sorry`, or `admit`. Every local
analytic obligation is implemented as a theorem body. The final theorem below
accepts only PT1, PT2, PT3, and ENT. The root stage keeps the total mass of the
positive measure explicit: the sampled roots approximate its normalization,
while the area-transfer comparison uses the correspondingly mass-scaled
empirical logarithm. The theorem is conditional on the four named external
interfaces; those interfaces remain explicit imported/unformalized inputs.
-/

open MeasureTheory
open Filter
open scoped ENNReal BigOperators Topology
open scoped ComplexConjugate

-- The complete draft must not acquire hidden theorem parameters through
-- Lean's auto-implicit mechanism. Every mathematical variable below is
-- therefore bound explicitly; compiler diagnostics will check this after the
-- draft pass is complete.
set_option autoImplicit false

namespace Formalization.EHP.FourInterfaceDraft

/-! A few names used in the first draft were written with the namespace
conventions of the paper notes.  These local aliases keep the mathematical
statements unchanged while binding them to the actual mathlib definitions. -/
namespace Complex
noncomputable abbrev circleMap := _root_.circleMap
abbrev Circle := _root_.Circle
noncomputable abbrev rotation := _root_.rotation
theorem rotation_apply (a : _root_.Circle) (z : ℂ) :
    rotation a z = a * z := _root_.rotation_apply a z
end Complex

theorem abs_re_le_norm (z : ℂ) : |z.re| ≤ ‖z‖ := Complex.abs_re_le_norm z
theorem norm_exp (z : ℂ) : ‖Complex.exp z‖ = Real.exp z.re := Complex.norm_exp z

theorem finite_measure_compact (F : Set ℂ → Set ℂ) (K : Set ℂ)
    (hF : IsCompact (F K)) : volume (F K) < ⊤ := hF.measure_lt_top

/-! ## Elementary helper bodies used by the draft -/

theorem exists_positive_disk_contains_compact
    (S : Set ℂ) (hS : IsCompact S) :
    ∃ A : ℝ, 0 < A ∧ ∀ z, z ∈ S → ‖z‖ ≤ A := by
  obtain ⟨r, hr⟩ := hS.isBounded.subset_closedBall (0 : ℂ)
  have hmax : 0 ≤ max r 0 := le_max_right r 0
  refine ⟨max r 0 + 1, by linarith, ?_⟩
  intro z hz
  have hzle : dist z 0 ≤ r := Metric.mem_closedBall.mp (hr hz)
  have hzle' : ‖z‖ ≤ r := by simpa [dist_zero_right] using hzle
  linarith [hzle', le_max_left r 0]

theorem choose_separator_scale (A : ℝ) (hApos : 0 < A) :
    ∃ c : ℝ, 0 < c ∧ c * A < 1 / 2 := by
  refine ⟨1 / (4 * A), by positivity, ?_⟩
  field_simp
  nlinarith

theorem polar_area_zero_real
    (pt3 : ExternalInputs.PT3) (S : Set ℂ)
    (hS : pt3.isPolar S) : volume S = 0 :=
  pt3.polarSets_have_area_zero S hS

/-! The full pointwise sign calculation is written here rather than delegated
to the old stage theorem. -/
theorem positive_potential_sign_subset
    (external : CapacityOneExternalInputs) (K : Set ℂ)
    (ε : ℝ)
    (separator : SeparatorOutput external K ε)
    (balayage : FiniteBalayageOutput external K separator.polynomial
      separator.threshold) :
    {z : ℂ | z ∈ external.pt1.filledHull K ∧
        logPotential balayage.measure z ≤ 0} ⊆
      {z : ℂ | z ∈ external.pt1.filledHull K ∧
        centeredPolynomialPotentialExternal external K separator.polynomial z ≤
          separator.threshold} ∪ balayage.exceptional := by
  intro z hz
  by_cases hcenter :
      centeredPolynomialPotentialExternal external K separator.polynomial z ≤
        separator.threshold
  · exact Or.inl ⟨hz.1, hcenter⟩
  by_cases hexceptional : z ∈ balayage.exceptional
  · exact Or.inr hexceptional
  have happrox := balayage.potential_approximation z
    ⟨hz.1, hexceptional⟩
  have hcenter' : separator.threshold <
      centeredPolynomialPotentialExternal external K separator.polynomial z :=
    lt_of_not_ge hcenter
  have hbounds := abs_lt.mp happrox
  have hpositive : 0 < logPotential balayage.measure z := by
    linarith
  exact False.elim ((not_lt_of_ge hz.2) hpositive)

theorem positive_potential_area_bound
    (external : CapacityOneExternalInputs) (K : Set ℂ)
    (ν : Measure ℂ) (ε : ℝ) (hε : 0 < ε) (S N : Set ℂ)
    (hsign : {z : ℂ | z ∈ external.pt1.filledHull K ∧
        logPotential ν z ≤ 0} ⊆ S ∪ N)
    (hSsmall : volume.real S < ε / 2) (hSfinite : volume S < ⊤)
    (hNzero : volume N = 0) :
    volume.real {z : ℂ | z ∈ external.pt1.filledHull K ∧
      logPotential ν z ≤ 0} < ε := by
  have hUnion : volume (S ∪ N) < ⊤ := by
    exact measure_union_lt_top hSfinite (by simp [hNzero])
  calc
    volume.real {z : ℂ | z ∈ external.pt1.filledHull K ∧
      logPotential ν z ≤ 0} ≤ volume.real (S ∪ N) :=
      measureReal_mono hsign hUnion.ne
    _ ≤ volume.real S + volume.real N := measureReal_union_le _ _
    _ = volume.real S := by
      have hNreal : volume.real N = 0 := by
        simp [Measure.real, hNzero]
      rw [hNreal, add_zero]
    _ < ε / 2 := hSsmall
    _ < ε := by linarith

/-! The following lemmas are the expanded ENT/PT1 analytic part. Their
proofs are written in proof order: Fubini plus circle averaging, then the
strip containment, then Taylor truncation on the closed disk. -/

theorem separator_joint_integrable_pre
    (external : CapacityOneExternalInputs) (K : Set ℂ)
    (hK : IsCompact K) (hcap : external.pt1.capacity K = 1)
    (A c T : ℝ) (v : ℝ → ℂ → ℝ)
    (hvdef : ∀ α z, v α z =
      (external.ent.E (T + c * T * z * Complex.exp
        (α * Complex.I))).re) :
    Integrable (Function.uncurry v)
      ((volume.restrict (Set.uIoc (0 : ℝ) (2 * Real.pi))).prod
        (external.pt1.equilibriumMeasure K)) := by
  letI := external.pt1.equilibriumMeasure_isProbability K hK hcap
  let H : Set ℂ := external.pt1.filledHull K
  let f : ℝ → ℂ → ℝ := fun α z ↦
    (external.ent.E (T + c * T * z * Complex.exp
      (α * Complex.I))).re
  have hfcont : Continuous (Function.uncurry f) := by
    have hE : Continuous external.ent.E := external.ent.E_isEntire.continuous
    dsimp [f, Function.uncurry]
    fun_prop
  have hcompact : IsCompact
      (Set.uIcc (0 : ℝ) (2 * Real.pi) ×ˢ H) :=
    isCompact_uIcc.prod (external.pt1.filledHull_isCompact K hK)
  have hfinite : IntegrableOn (Function.uncurry f)
      (Set.uIcc (0 : ℝ) (2 * Real.pi) ×ˢ H)
      ((volume.restrict (Set.uIoc (0 : ℝ) (2 * Real.pi))).prod
        (external.pt1.equilibriumMeasure K)) := by
    exact hfcont.continuousOn.integrableOn_compact hcompact
  have hsupport : (external.pt1.equilibriumMeasure K).restrict H =
      external.pt1.equilibriumMeasure K := by
    apply Measure.restrict_eq_self_of_ae_mem
    rw [ae_iff]
    exact measure_mono_null
      (by
        intro z hzH hzK
        exact hzH (external.pt1.subset_filledHull K hzK))
      (external.pt1.equilibriumMeasure_supportedOnK K hK hcap)
  rw [IntegrableOn, ← Measure.prod_restrict] at hfinite
  rw [hsupport] at hfinite
  have hpi : (0 : ℝ) ≤ 2 * Real.pi := by positivity
  simp only [Set.uIcc_of_le hpi, Set.uIoc_of_le hpi] at hfinite
  rw [Measure.restrict_restrict measurableSet_Icc,
    Set.inter_eq_right.mpr Set.Ioc_subset_Icc_self] at hfinite
  rw [show Function.uncurry v = Function.uncurry f by
    funext p; exact hvdef p.1 p.2]
  simpa only [Set.uIoc_of_le hpi] using hfinite

theorem integral_swap_rectangle_finite_pre
    {v : ℝ → ℂ → ℝ} (ω : Measure ℂ) [SFinite ω]
    (h_int : Integrable (Function.uncurry v)
      ((volume.restrict (Set.uIoc (0 : ℝ) (2 * Real.pi))).prod ω)) :
    ∫ α : ℝ in (0 : ℝ)..(2 * Real.pi), ∫ z, v α z ∂ω =
      ∫ z, (∫ α : ℝ in (0 : ℝ)..(2 * Real.pi), v α z) ∂ω := by
  exact intervalIntegral_integral_swap h_int

theorem separator_angle_intervalIntegrable_pre
    (external : CapacityOneExternalInputs) (K : Set ℂ)
    (hK : IsCompact K) (hcap : external.pt1.capacity K = 1)
    (A c T : ℝ) (v : ℝ → ℂ → ℝ)
    (hvdef : ∀ α z, v α z =
      (external.ent.E (T + c * T * z * Complex.exp
        (α * Complex.I))).re) :
    IntervalIntegrable
      (fun α ↦ ∫ z, v α z ∂external.pt1.equilibriumMeasure K)
      volume (0 : ℝ) (2 * Real.pi) := by
  letI := external.pt1.equilibriumMeasure_isProbability K hK hcap
  let H : Set ℂ := external.pt1.filledHull K
  let f : ℝ → ℂ → ℝ := fun α z ↦
    (external.ent.E (T + c * T * z * Complex.exp
      (α * Complex.I))).re
  have hfcont : Continuous (Function.uncurry f) := by
    have hE : Continuous external.ent.E := external.ent.E_isEntire.continuous
    dsimp [f, Function.uncurry]
    fun_prop
  have hparam : Continuous (fun α ↦
      ∫ z in H, f α z ∂external.pt1.equilibriumMeasure K) := by
    exact continuous_parametric_integral_of_continuous hfcont
      (external.pt1.filledHull_isCompact K hK)
  have hsupport : (external.pt1.equilibriumMeasure K).restrict H =
      external.pt1.equilibriumMeasure K := by
    apply Measure.restrict_eq_self_of_ae_mem
    rw [ae_iff]
    exact measure_mono_null
      (by
        intro z hzH hzK
        exact hzH (external.pt1.subset_filledHull K hzK))
      (external.pt1.equilibriumMeasure_supportedOnK K hK hcap)
  have hwhole : Continuous (fun α ↦
      ∫ z, v α z ∂external.pt1.equilibriumMeasure K) := by
    rw [← hsupport]
    simpa [f, hvdef, H, IntegrableOn] using hparam
  exact hwhole.intervalIntegrable (μ := volume) 0 (2 * Real.pi)

theorem separator_circle_average_fubini_pre
    (external : CapacityOneExternalInputs) (K : Set ℂ)
    (hK : IsCompact K) (hcap : external.pt1.capacity K = 1)
    (A c T : ℝ) (hc : c * A < 1 / 2) (hT : 0 < T)
    (v : ℝ → ℂ → ℝ)
    (hvdef : ∀ α z, v α z =
      (external.ent.E (T + c * T * z * Complex.exp
        (α * Complex.I))).re)
    (h_int : Integrable (Function.uncurry v)
      ((volume.restrict (Set.uIoc (0 : ℝ) (2 * Real.pi))).prod
        (external.pt1.equilibriumMeasure K))) :
    (1 / (2 * Real.pi)) *
        ∫ α : ℝ in (0 : ℝ)..(2 * Real.pi),
          ∫ z, v α z ∂external.pt1.equilibriumMeasure K =
      (external.ent.E T).re := by
  letI := external.pt1.equilibriumMeasure_isProbability K hK hcap
  have hmean : ∀ z : ℂ,
      (⨍ α : ℝ in (0 : ℝ)..(2 * Real.pi),
        (external.ent.E (T + c * T * z * Complex.exp
          (α * Complex.I))).re) = (external.ent.E T).re := by
    intro z
    exact EntireSeparator.intervalAverage_re_affine_entire external.ent.E
      external.ent.E_isEntire T (c * T * z)
  have hswap := integral_swap_rectangle_finite_pre
    (external.pt1.equilibriumMeasure K) h_int
  calc
    (1 / (2 * Real.pi)) *
        ∫ α : ℝ in (0 : ℝ)..(2 * Real.pi),
          ∫ z, v α z ∂external.pt1.equilibriumMeasure K =
      ∫ z, ((1 / (2 * Real.pi)) *
        ∫ α : ℝ in (0 : ℝ)..(2 * Real.pi), v α z)
          ∂external.pt1.equilibriumMeasure K := by
      rw [hswap]
      rw [← integral_const_mul]
    _ = ∫ z, (external.ent.E T).re
          ∂external.pt1.equilibriumMeasure K := by
      apply integral_congr_ae
      filter_upwards [external.pt1.equilibriumMeasure_supportedOnK K hK hcap]
        with z hz
      have hzH : z ∈ external.pt1.filledHull K :=
        external.pt1.subset_filledHull K hz
      simpa [hvdef, interval_average_eq, smul_eq_mul] using
        hmean z
    _ = (external.ent.E T).re := by simp

theorem exists_integral_ge_average_pre
    {f : ℝ → ℝ} {C : ℝ}
    (havg : (1 / (2 * Real.pi)) *
      ∫ x : ℝ in (0 : ℝ)..(2 * Real.pi), f x = C)
    (hf : IntervalIntegrable f volume (0 : ℝ) (2 * Real.pi))
    (hpi : 0 < 2 * Real.pi) :
    ∃ x : ℝ, 0 ≤ x ∧ x ≤ 2 * Real.pi ∧ C ≤ f x := by
  by_contra hno
  push_neg at hno
  have hdiff : 0 < ∫ x : ℝ in (0 : ℝ)..(2 * Real.pi), C - f x := by
    apply intervalIntegral.intervalIntegral_pos_of_pos_on
      ((intervalIntegrable_const :
        IntervalIntegrable (fun _ : ℝ => C) volume 0 (2 * Real.pi)).sub hf)
      (fun x hx ↦ sub_pos.mpr (hno x (le_of_lt hx.1) (le_of_lt hx.2)))
      hpi
  rw [intervalIntegral.integral_sub intervalIntegrable_const hf] at hdiff
  have hconst : (∫ x : ℝ in (0 : ℝ)..(2 * Real.pi), C) =
      (2 * Real.pi) * C := by simp [hpi]
  have havg' : (∫ x : ℝ in (0 : ℝ)..(2 * Real.pi), f x) =
      (2 * Real.pi) * C := by
    have h := havg
    field_simp [ne_of_gt hpi] at h
    simpa [mul_comm] using h
  rw [hconst, havg'] at hdiff
  linarith

theorem choose_separator_angle
    (external : CapacityOneExternalInputs) (K : Set ℂ)
    (hK : IsCompact K) (hcap : external.pt1.capacity K = 1)
    (A c T : ℝ) (hc : c * A < 1 / 2) (hT : 0 < T)
    (hTlarge : 0 < (external.ent.E T).re) :
    ∃ α : ℝ, 0 ≤ α ∧ α ≤ 2 * Real.pi ∧
      (external.ent.E T).re ≤
        ∫ z, (external.ent.E
          (T + c * T * z * Complex.exp (α * Complex.I))).re
          ∂external.pt1.equilibriumMeasure K := by
  let v : ℝ → ℂ → ℝ := fun α z ↦
    (external.ent.E (T + c * T * z * Complex.exp
      (α * Complex.I))).re
  have hmean :
      (1 / (2 * Real.pi)) *
          ∫ α : ℝ in (0 : ℝ)..(2 * Real.pi),
            ∫ z, v α z ∂external.pt1.equilibriumMeasure K =
        (external.ent.E T).re := by
    have h_int := separator_joint_integrable_pre external K hK hcap A c T v
      (by intro α z; rfl)
    exact separator_circle_average_fubini_pre external K hK hcap A c T
      hc hT v (by intro α z; rfl) h_int
  obtain ⟨α, hαrange, hα⟩ :=
    exists_integral_ge_average_pre hmean
      (separator_angle_intervalIntegrable_pre external K hK hcap A c T v
        (by intro α z; rfl))
      (by positivity : 0 < 2 * Real.pi)
  exact ⟨α, hαrange, hα.1, hα.2⟩

/- The polynomial used below is the finite partial sum of the entire Taylor
   expansion.  The strict enlargement from `A` to `A + 1` is what permits the
   standard uniform-convergence theorem for power series to be applied to the
   closed disk itself. -/
theorem entire_affine_taylor_uniform
    (ent : EntireSeparator.ENT) (T c α A δ : ℝ)
    (hApos : 0 < A) (hδ : 0 < δ) :
    ∃ Q : Polynomial ℂ,
      ∀ z, ‖z‖ ≤ A →
        ‖Q.eval z + ent.E (T + c * T * z * Complex.exp (α * Complex.I))‖ < δ := by
  letI : NormedSpace ℂ ℂ := RCLike.innerProductSpace.toNormedSpace
  let f : ℂ → ℂ := fun z ↦
    -ent.E (T + c * T * z * Complex.exp (α * Complex.I))
  have hf : Differentiable ℂ f := by
    dsimp [f]
    apply Differentiable.neg
    exact ent.E_isEntire.comp (by fun_prop)
  let r₀ : NNReal := 1
  let p : FormalMultilinearSeries ℂ ℂ ℂ :=
    cauchyPowerSeries f 0 (r₀ : ℝ)
  have hp : HasFPowerSeriesOnBall f p 0 ∞ := by
    dsimp [p]
    exact Differentiable.hasFPowerSeriesOnBall (E := ℂ) hf (0 : ℂ)
      (R := r₀) (by dsimp [r₀]; exact zero_lt_one)
  have hr_nonneg : 0 ≤ A + 1 := by linarith [hApos]
  let r : NNReal := ⟨A + 1, hr_nonneg⟩
  have hr : (r : ℝ≥0∞) < ∞ := by simp
  have hu := hp.tendstoUniformlyOn' (r' := r) hr
  have hclosed : Metric.closedBall (0 : ℂ) A ⊆ Metric.ball 0 (r : ℝ) := by
    intro z hz
    rw [mem_closedBall_zero_iff] at hz
    have hrval : A < (r : ℝ) := by
      dsimp [r]
      change A < A + 1
      linarith
    exact mem_ball_zero_iff.mpr (lt_of_le_of_lt hz hrval)
  have hev : ∀ᶠ N : ℕ in atTop, ∀ z ∈ Metric.closedBall (0 : ℂ) A,
      dist (p.partialSum N z) (f z) < δ := by
    have huδ := (Metric.tendstoUniformlyOn_iff.mp hu) δ hδ
    filter_upwards [huδ] with N hN z hz
    simpa [dist_comm, sub_zero] using hN z (hclosed hz)
  obtain ⟨N, hN⟩ := (eventually_atTop.1 hev)
  let Q : Polynomial ℂ := ∑ n ∈ Finset.range N,
    Polynomial.monomial n (p n (fun _ : Fin n ↦ 1))
  have hQeval : ∀ z : ℂ, Q.eval z = p.partialSum N z := by
    intro z
    simp [Q, FormalMultilinearSeries.partialSum, Polynomial.eval_finset_sum,
      cauchyPowerSeries_apply, mul_comm]
  refine ⟨Q, ?_⟩
  intro z hz
  have hdist := hN N (le_rfl) z (mem_closedBall_zero_iff.mpr hz)
  rw [dist_eq_norm, ← hQeval] at hdist
  dsimp [f] at hdist
  simpa [norm_neg, add_comm] using hdist

theorem uniform_taylor_polynomial_on_closedBall
    (ent : EntireSeparator.ENT) (T c α A δ : ℝ)
    (hApos : 0 < A) (hδ : 0 < δ) :
    ∃ Q : Polynomial ℂ,
      ∀ z, ‖z‖ ≤ A →
        ‖Q.eval z + ent.E (T + c * T * z * Complex.exp (α * Complex.I))‖ < δ := by
  exact entire_affine_taylor_uniform ent T c α A δ hApos hδ

theorem separator_circle_average_fubini
    (external : CapacityOneExternalInputs) (K : Set ℂ)
    (hK : IsCompact K) (hcap : external.pt1.capacity K = 1)
    (A c T : ℝ) (hc : c * A < 1 / 2) (hT : 0 < T)
    (v : ℝ → ℂ → ℝ)
    (hvdef : ∀ α z, v α z =
      (external.ent.E (T + c * T * z * Complex.exp
        (α * Complex.I))).re) :
    (1 / (2 * Real.pi)) *
        ∫ α : ℝ in (0 : ℝ)..(2 * Real.pi),
          ∫ z, v α z ∂external.pt1.equilibriumMeasure K =
      (external.ent.E T).re := by
  let h_int := separator_joint_integrable_pre external K hK hcap A c T v hvdef
  exact separator_circle_average_fubini_pre external K hK hcap A c T hc hT v
    hvdef h_int

theorem exists_integral_ge_average
    {f : ℝ → ℝ} {C : ℝ}
    (havg : (1 / (2 * Real.pi)) *
      ∫ x : ℝ in (0 : ℝ)..(2 * Real.pi), f x = C)
    (hf : IntervalIntegrable f volume (0 : ℝ) (2 * Real.pi))
    (hpi : 0 < 2 * Real.pi) :
    ∃ x : ℝ, 0 ≤ x ∧ x ≤ 2 * Real.pi ∧ C ≤ f x := by
  exact exists_integral_ge_average_pre havg hf hpi

theorem separator_affine_real_part_pos
    (A T c α : ℝ) (z : ℂ) (hT : 0 < T) (hz : ‖z‖ ≤ A)
    (hc : c * A < 1 / 2) (hcpos : 0 < c) :
    0 < (T + c * T * z * Complex.exp (α * Complex.I)).re := by
  have hterm :
      |(z * Complex.exp (α * Complex.I)).re| ≤ ‖z‖ := by
    calc
      |(z * Complex.exp (α * Complex.I)).re| ≤
          ‖z * Complex.exp (α * Complex.I)‖ := abs_re_le_norm _
      _ = ‖z‖ := by simp [norm_exp]
  have hre :
      (T + c * T * z * Complex.exp (α * Complex.I)).re =
        T + c * T * (z * Complex.exp (α * Complex.I)).re := by
    norm_num [Complex.add_re, Complex.mul_re,
      Complex.exp_ofReal_mul_I_re, Complex.exp_ofReal_mul_I_im]
    ring
  have hneg : -|(z * Complex.exp (α * Complex.I)).re| ≤
      (z * Complex.exp (α * Complex.I)).re := neg_abs_le _
  have hct : 0 < c * T := mul_pos hcpos hT
  have hprod : c * T * |(z * Complex.exp (α * Complex.I)).re| ≤
      c * T * A := by
    exact mul_le_mul_of_nonneg_left (le_trans hterm hz) hct.le
  have hhalf : c * T * A < T / 2 := by
    calc
      c * T * A = T * (c * A) := by ring
      _ < T * (1 / 2) := mul_lt_mul_of_pos_left hc hT
      _ = T / 2 := by ring
  rw [hre]
  nlinarith [hprod, hhalf, hneg]

theorem separator_affine_imaginary_part
    (T c α : ℝ) (z : ℂ) (hT : 0 < T) (hcpos : 0 < c) :
    |(T + c * T * z * Complex.exp (α * Complex.I)).im| =
      c * T * |(z * Complex.exp (α * Complex.I)).im| := by
  have him :
      (T + c * T * z * Complex.exp (α * Complex.I)).im =
        c * T * (z * Complex.exp (α * Complex.I)).im := by
    norm_num [Complex.add_im, Complex.mul_im,
      Complex.exp_ofReal_mul_I_re, Complex.exp_ofReal_mul_I_im]
    ring
  rw [him, abs_mul, abs_of_pos (mul_pos (by positivity) (by positivity))]

theorem separator_sublevel_subset_scaled_strip
    (external : CapacityOneExternalInputs) (K : Set ℂ)
    (hK : IsCompact K) (A c T α : ℝ)
    (hHdisk : ∀ z, z ∈ external.pt1.filledHull K → ‖z‖ ≤ A)
    (v : ℂ → ℝ)
    (hvdef : ∀ z, v z = (external.ent.E
      (T + c * T * z * Complex.exp (α * Complex.I))).re) (m : ℝ)
    (hm : m = ∫ w, v w ∂external.pt1.equilibriumMeasure K)
    (hc : c * A < 1 / 2) (hcpos : 0 < c) (hT : 0 < T)
    (hTlarge : 0 < (external.ent.E T).re)
    (hTheight : 4 * external.ent.stripBound / 3 <
      (external.ent.E T).re)
    (hαaverage : (external.ent.E T).re ≤ m) :
    {z : ℂ | z ∈ external.pt1.filledHull K ∧
      m - v z ≤ (external.ent.E T).re / 4} ⊆
      Metric.closedBall (0 : ℂ) A ∩
        {z : ℂ | |(z * Complex.exp (α * Complex.I)).im| <
          Real.pi / (2 * c * T)} := by
  intro z hz
  have hzA : ‖z‖ ≤ A := hHdisk z hz.1
  have hv : 3 * (external.ent.E T).re / 4 ≤ v z := by
    linarith [hz.2, hαaverage]
  have hreal : 0 <
      (T + c * T * z * Complex.exp (α * Complex.I)).re := by
    have hzre : |z.re| ≤ ‖z‖ := abs_re_le_norm z
    have hTscaled : T * (1 - c * A) > 0 := by
      nlinarith
    exact separator_affine_real_part_pos A T c α z hT hzA hc hcpos
  have hnormlower : 3 * (external.ent.E T).re / 4 ≤
      ‖external.ent.E (T + c * T * z * Complex.exp
        (α * Complex.I))‖ := by
    exact le_trans hv (by rw [hvdef z]; exact Complex.re_le_norm _)
  have himag : |(T + c * T * z * Complex.exp
      (α * Complex.I)).im| < Real.pi / 2 := by
    by_contra himag
    have hbound := external.ent.E_boundedOnStrip _ hreal (le_of_not_gt himag)
    linarith [hnormlower, hTheight]
  have hscale := separator_affine_imaginary_part T c α z hT hcpos
  refine ⟨Metric.mem_closedBall.mpr ?_, ?_⟩
  · simpa [dist_zero_right] using hzA
  · change |(z * Complex.exp (α * Complex.I)).im| <
      Real.pi / (2 * c * T)
    have hscaled' : 2 * c * T * |(z * Complex.exp
        (α * Complex.I)).im| < Real.pi := by
      calc
        2 * c * T * |(z * Complex.exp (α * Complex.I)).im| =
            2 * |(T + c * T * z * Complex.exp
              (α * Complex.I)).im| := by rw [hscale]; ring
        _ < Real.pi := by linarith [himag, Real.pi_pos]
    apply (lt_div_iff₀ (by positivity : 0 < 2 * c * T)).2
    simpa [mul_assoc, mul_comm, mul_left_comm] using hscaled'

theorem rotated_strip_intersection_area_bound
    (A c T α m d ε : ℝ) (hA : 0 ≤ A) (H : Set ℂ) (v : ℂ → ℝ)
    (hstrip : {z : ℂ | z ∈ H ∧ m - v z ≤ d} ⊆
      Metric.closedBall (0 : ℂ) A ∩
        {z : ℂ | |(z * Complex.exp (α * Complex.I)).im| <
          Real.pi / (2 * c * T)})
    (hc : c * A < 1 / 2) (hcpos : 0 < c) (hT : 0 < T)
    (hTarea : 2 * Real.pi * A / (c * T) < ε) (hε : 0 < ε) :
    volume.real {z : ℂ | z ∈ H ∧ m - v z ≤ d} < ε := by
  have hbpos : 0 < Real.pi / (2 * c * T) := by positivity
  let b : ℝ := Real.pi / (2 * c * T)
  let u : Complex.Circle :=
    ⟨Complex.exp (α * Complex.I), by
      simp [Submonoid.unitSphere, Complex.norm_exp]⟩
  let rot : ℂ → ℂ := Complex.rotation u
  let e : ℂ ≃ᵐ (ℝ × ℝ) := Complex.measurableEquivRealProd
  let box : Set (ℝ × ℝ) := Set.Icc (-A) A ×ˢ Set.Icc (-b) b
  have hboxmeas : MeasurableSet box := by
    exact measurableSet_Icc.prod measurableSet_Icc
  have hrotpres : MeasurePreserving rot volume volume := by
    exact LinearIsometryEquiv.measurePreserving (Complex.rotation u)
  have hepres : MeasurePreserving e volume (volume.prod volume) :=
    Complex.volume_preserving_equiv_real_prod
  have hpres : MeasurePreserving (e ∘ rot) volume (volume.prod volume) :=
    hepres.comp hrotpres
  let S : Set ℂ := {z : ℂ | z ∈ H ∧ m - v z ≤ d}
  have hsubset : S ⊆ (e ∘ rot) ⁻¹' box := by
    intro z hz
    have hzstrip := hstrip hz
    have hzball : ‖rot z‖ ≤ A := by
      simpa [rot, Complex.rotation_apply, u, norm_exp] using
        (mem_closedBall_zero_iff.mp hzstrip.1)
    have hzre : |(rot z).re| ≤ A :=
      (abs_re_le_norm (rot z)).trans hzball
    have hzim : |(rot z).im| < b := by
      simpa [rot, Complex.rotation_apply, u, b, add_comm, mul_comm] using
        hzstrip.2
    have hre : (e (rot z)).1 ∈ Set.Icc (-A) A := by
      simpa [e] using (abs_le.mp hzre)
    have him : (e (rot z)).2 ∈ Set.Icc (-b) b := by
      simpa [e] using ⟨le_of_lt (abs_lt.mp hzim).1,
        le_of_lt (abs_lt.mp hzim).2⟩
    exact ⟨hre, him⟩
  have hmeasure : volume S ≤ (volume.prod volume) box := by
    calc
      volume S ≤ volume ((e ∘ rot) ⁻¹' box) := measure_mono hsubset
      _ = (volume.prod volume) box :=
        hpres.measure_preimage hboxmeas.nullMeasurableSet
  have hboxvalue : ((volume.prod volume) box).toReal =
      2 * Real.pi * A / (c * T) := by
    change ((volume.prod volume)
      (Set.Icc (-A) A ×ˢ Set.Icc (-b) b)).toReal = _
    rw [Measure.prod_prod]
    simp [Real.volume_Icc, ENNReal.toReal_mul, ENNReal.toReal_ofReal,
      b, hA, hbpos.le, hcpos.le, hT.le]
    field_simp
    ring_nf
  have hboxfinite : (volume.prod volume) box < ⊤ := by
    change (volume.prod volume)
      (Set.Icc (-A) A ×ˢ Set.Icc (-b) b) < ⊤
    rw [Measure.prod_prod]
    rw [Real.volume_Icc, Real.volume_Icc]
    exact ENNReal.mul_lt_top (by finiteness) (by finiteness)
  have hSfinite : volume S < ⊤ := by
    exact lt_of_le_of_lt hmeasure hboxfinite
  have hreal : volume.real S ≤ ((volume.prod volume) box).toReal := by
    exact ENNReal.toReal_mono hboxfinite.ne hmeasure
  rw [hboxvalue] at hreal
  exact lt_of_le_of_lt hreal hTarea

theorem measureReal_scaled_strip_ball_bound
    (external : CapacityOneExternalInputs) (H : Set ℂ) (v : ℂ → ℝ)
    (A c T α m : ℝ)
    (hA : 0 ≤ A)
    (hstrip : {z : ℂ | z ∈ H ∧
      m - v z ≤ (external.ent.E T).re / 4} ⊆
      Metric.closedBall (0 : ℂ) A ∩
        {z : ℂ | |(z * Complex.exp (α * Complex.I)).im| <
          Real.pi / (2 * c * T)})
    (hc : c * A < 1 / 2) (hcpos : 0 < c) (hT : 0 < T)
    (ε : ℝ) (hε : 0 < ε)
    (hTarea : 2 * Real.pi * A / (c * T) < ε) :
    volume.real {z : ℂ | z ∈ H ∧
      m - v z ≤ (external.ent.E T).re / 4} < ε := by
  exact rotated_strip_intersection_area_bound A c T α m
    ((external.ent.E T).re / 4) ε hA H v hstrip hc hcpos hT hTarea hε

theorem scaled_strip_ball_area_lt
    (external : CapacityOneExternalInputs) (K : Set ℂ)
    (A c T α : ℝ) (v : ℂ → ℝ) (m : ℝ) (hA : 0 ≤ A)
    (hstrip : {z : ℂ | z ∈ external.pt1.filledHull K ∧
      m - v z ≤ (external.ent.E T).re / 4} ⊆
      Metric.closedBall (0 : ℂ) A ∩
        {z : ℂ | |(z * Complex.exp (α * Complex.I)).im| <
          Real.pi / (2 * c * T)})
    (hc : c * A < 1 / 2) (hcpos : 0 < c) (hT : 0 < T)
    (ε : ℝ) (hε : 0 < ε)
    (hTarea : 2 * Real.pi * A / (c * T) < ε) :
    volume.real {z : ℂ | z ∈ external.pt1.filledHull K ∧
      m - v z ≤ (external.ent.E T).re / 4} < ε := by
  exact measureReal_scaled_strip_ball_bound external
    (external.pt1.filledHull K) v A c T α m hA hstrip hc hcpos hT ε hε hTarea

theorem separator_strip_area_bound
    (external : CapacityOneExternalInputs) (K : Set ℂ)
    (hK : IsCompact K) (A c T α : ℝ)
    (hA : 0 ≤ A)
    (hHdisk : ∀ z, z ∈ external.pt1.filledHull K → ‖z‖ ≤ A)
    (v : ℂ → ℝ)
    (hvdef : ∀ z, v z = (external.ent.E
    (T + c * T * z * Complex.exp (α * Complex.I))).re) (m : ℝ)
    (hm : m = ∫ w, v w ∂external.pt1.equilibriumMeasure K)
    (hc : c * A < 1 / 2) (hcpos : 0 < c) (hT : 0 < T)
    (hTlarge : 0 < (external.ent.E T).re)
    (hTheight : 4 * external.ent.stripBound / 3 <
      (external.ent.E T).re)
    (hαaverage : (external.ent.E T).re ≤ m)
    (ε : ℝ) (hε : 0 < ε)
    (hTarea : 2 * Real.pi * A / (c * T) < ε) :
    volume.real {z : ℂ |
      z ∈ external.pt1.filledHull K ∧
      m - v z ≤ (external.ent.E T).re / 4} < ε := by
  have hstrip : {z : ℂ |
      z ∈ external.pt1.filledHull K ∧
      m - v z ≤ (external.ent.E T).re / 4} ⊆
      Metric.closedBall (0 : ℂ) A ∩
        {z : ℂ | |(z * Complex.exp (α * Complex.I)).im| <
          Real.pi / (2 * c * T)} := by
    exact separator_sublevel_subset_scaled_strip external K hK A c T α
      hHdisk v hvdef m hm hc hcpos hT hTlarge hTheight hαaverage
  exact scaled_strip_ball_area_lt external K A c T α v m hA hstrip
    hc hcpos hT ε hε hTarea

theorem separator_sublevel_finite
    (external : CapacityOneExternalInputs) (K : Set ℂ)
    (P : Polynomial ℂ) (t : ℝ) (hK : IsCompact K) :
    volume {z : ℂ | z ∈ external.pt1.filledHull K ∧
      centeredPolynomialPotentialExternal external K P z ≤ t} < ⊤ := by
  exact lt_of_le_of_lt
    (measure_mono (by intro z hz; exact hz.1))
    (finite_measure_compact external.pt1.filledHull K
      (external.pt1.filledHull_isCompact K hK))

theorem separator_threshold_pos
    (ent : EntireSeparator.ENT) (T : ℝ) (hT : 0 < T)
    (hTlarge : 0 < (ent.E T).re) : 0 < (ent.E T).re / 8 := by
  linarith

theorem constant_coefficient_removed (Q : Polynomial ℂ) :
    (Q - Polynomial.C (Q.coeff 0)).coeff 0 = 0 := by
  simp [Polynomial.coeff_sub, Polynomial.coeff_C]

theorem centered_polynomial_constant_removal
    (external : CapacityOneExternalInputs) (K : Set ℂ)
    (Q : Polynomial ℂ) (z : ℂ) (hK : IsCompact K)
    (hcap : external.pt1.capacity K = 1) :
    centeredPolynomialPotentialExternal external K
        (Q - Polynomial.C (Q.coeff 0)) z =
        (Q.eval z).re - ∫ w, (Q.eval w).re
        ∂external.pt1.equilibriumMeasure K := by
  letI := external.pt1.equilibriumMeasure_isProbability K hK hcap
  unfold centeredPolynomialPotentialExternal
  rw [Polynomial.eval_sub, Polynomial.eval_C]
  simp only [map_sub, Complex.sub_re, Complex.ofReal_re]
  have hcont : Continuous (fun w : ℂ ↦ (Q.eval w).re) := by fun_prop
  have hKae : ∀ᵐ w ∂external.pt1.equilibriumMeasure K, w ∈ K := by
    exact ae_iff.2 (external.pt1.equilibriumMeasure_supportedOnK K hK hcap)
  have hrestrict :
      (external.pt1.equilibriumMeasure K).restrict K =
        external.pt1.equilibriumMeasure K :=
    Measure.restrict_eq_self_of_ae_mem hKae
  have hqint : Integrable (fun w : ℂ ↦ (Q.eval w).re)
      (external.pt1.equilibriumMeasure K) := by
    rw [← hrestrict]
    exact hcont.continuousOn.integrableOn_compact hK
  have hintegral :
      (∫ w, (Polynomial.eval w (Q - Polynomial.C (Q.coeff 0))).re
        ∂external.pt1.equilibriumMeasure K) =
      ∫ w, ((Q.eval w).re - (Q.coeff 0).re)
        ∂external.pt1.equilibriumMeasure K := by
    apply integral_congr_ae
    filter_upwards [] with w
    simp [Polynomial.eval_sub, Polynomial.eval_C]
  rw [hintegral]
  rw [integral_sub hqint (integrable_const _)]
  simp [integral_const, Measure.real]

theorem separator_strip_area_threshold
    (A c T ε : ℝ) (hA : 0 < A) (hc : 0 < c)
    (hT : 0 < T) (hε : 0 < ε)
    (hcut : 2 * Real.pi * A / (c * ε) < T) :
    2 * Real.pi * A / (c * T) < ε := by
  have hce : 0 < c * ε := mul_pos hc hε
  have hct : 0 < c * T := mul_pos hc hT
  apply (div_lt_iff₀ hct).2
  calc
    2 * Real.pi * A < T * (c * ε) :=
      (div_lt_iff₀ hce).mp hcut
    _ = ε * (c * T) := by ring

theorem separator_sublevel_area_from_strip
    (external : CapacityOneExternalInputs) (K : Set ℂ)
    (P : Polynomial ℂ) (hK : IsCompact K)
    (hcap : external.pt1.capacity K = 1) (A c T α : ℝ) (v : ℂ → ℝ)
    (hvdef : ∀ z, v z = (external.ent.E
      (T + c * T * z * Complex.exp (α * Complex.I))).re) (m : ℝ)
    (hm : m = ∫ w, v w ∂external.pt1.equilibriumMeasure K)
    (Q : Polynomial ℂ)
    (hQapprox : ∀ z, ‖z‖ ≤ A →
      ‖Q.eval z + external.ent.E
        (T + c * T * z * Complex.exp (α * Complex.I))‖ <
          (external.ent.E T).re / 16)
    (hcenter : ∀ z, centeredPolynomialPotentialExternal external K P z =
      (Q.eval z).re - ∫ w, (Q.eval w).re
        ∂external.pt1.equilibriumMeasure K)
    (hHdisk : ∀ z, z ∈ external.pt1.filledHull K → ‖z‖ ≤ A)
    (ε : ℝ)
    (hstrip : volume.real {z : ℂ |
      z ∈ external.pt1.filledHull K ∧
      m - v z ≤ (external.ent.E T).re / 4} < ε)
    (hε : 0 < ε) :
    volume.real {z : ℂ | z ∈ external.pt1.filledHull K ∧
      centeredPolynomialPotentialExternal external K P z ≤
        (external.ent.E T).re / 8} < ε := by
  letI := external.pt1.equilibriumMeasure_isProbability K hK hcap
  have hcenter_subset :
      {z : ℂ | z ∈ external.pt1.filledHull K ∧
        centeredPolynomialPotentialExternal external K P z ≤
          (external.ent.E T).re / 8} ⊆
      {z : ℂ | z ∈ external.pt1.filledHull K ∧
        m - v z ≤ (external.ent.E T).re / 4} := by
    intro z hz
    have hzA : ‖z‖ ≤ A := hHdisk z hz.1
    have hq : |(Q.eval z).re + v z| <
        (external.ent.E T).re / 16 := by
      have := hQapprox z hzA
      rw [hvdef z]
      have hnorm := Complex.abs_re_le_norm
        (Polynomial.eval z Q + external.ent.E
          (T + c * T * z * Complex.exp (α * Complex.I)))
      simpa [Complex.add_re] using lt_of_le_of_lt hnorm this
    have hq_ae : ∀ᵐ w ∂external.pt1.equilibriumMeasure K,
        |(Q.eval w).re + v w| < (external.ent.E T).re / 16 := by
      have hKae : ∀ᵐ w ∂external.pt1.equilibriumMeasure K, w ∈ K := by
        apply ae_iff.2
        exact external.pt1.equilibriumMeasure_supportedOnK K hK hcap
      filter_upwards [hKae] with w hw
      have hwH : w ∈ external.pt1.filledHull K :=
        external.pt1.subset_filledHull K hw
      have hwA : ‖w‖ ≤ A := hHdisk w hwH
      have hwQ := hQapprox w hwA
      rw [hvdef w]
      have hnorm := Complex.abs_re_le_norm
        (Polynomial.eval w Q + external.ent.E
          (T + c * T * w * Complex.exp (α * Complex.I)))
      simpa [Complex.add_re] using lt_of_le_of_lt hnorm hwQ
    have hQint : Integrable (fun w : ℂ ↦ (Q.eval w).re)
        (external.pt1.equilibriumMeasure K) := by
      have hrestrict :
          (external.pt1.equilibriumMeasure K).restrict K =
            external.pt1.equilibriumMeasure K := by
        apply Measure.restrict_eq_self_of_ae_mem
        exact ae_iff.2 (external.pt1.equilibriumMeasure_supportedOnK K hK hcap)
      rw [← hrestrict]
      have hQcont : Continuous (fun w : ℂ ↦ (Q.eval w).re) := by fun_prop
      exact hQcont.continuousOn.integrableOn_compact hK
    have hvint : Integrable v (external.pt1.equilibriumMeasure K) := by
      have hrestrict :
          (external.pt1.equilibriumMeasure K).restrict K =
            external.pt1.equilibriumMeasure K := by
        apply Measure.restrict_eq_self_of_ae_mem
        exact ae_iff.2 (external.pt1.equilibriumMeasure_supportedOnK K hK hcap)
      rw [← hrestrict]
      have hvcont : Continuous v := by
        rw [show v = (fun w : ℂ ↦
          (external.ent.E (T + c * T * w * Complex.exp
            (α * Complex.I))).re) by
          funext w; exact hvdef w]
        have hE : Continuous external.ent.E := external.ent.E_isEntire.continuous
        fun_prop
      exact hvcont.continuousOn.integrableOn_compact hK
    have hint : |(∫ w, (Q.eval w).re
          ∂external.pt1.equilibriumMeasure K) + m| ≤
        (external.ent.E T).re / 16 := by
      rw [hm]
      calc
        _ = |∫ w, ((Q.eval w).re + v w)
            ∂external.pt1.equilibriumMeasure K| := by
          rw [integral_add hQint hvint]
        _ ≤ ∫ w, |(Q.eval w).re + v w|
            ∂external.pt1.equilibriumMeasure K := by
          simpa only [Real.norm_eq_abs] using
            (norm_integral_le_integral_norm
              (fun w : ℂ ↦ (Q.eval w).re + v w))
        _ ≤ (external.ent.E T).re / 16 := by
          have hsumint : Integrable
              (fun w : ℂ ↦ (Q.eval w).re + v w)
              (external.pt1.equilibriumMeasure K) := hQint.add hvint
          have hmono := integral_mono_ae hsumint.norm (integrable_const _)
            (hq_ae.mono (fun w hw ↦ le_of_lt hw))
          simpa [integral_const] using hmono
    refine ⟨hz.1, ?_⟩
    have hzcenter := hz.2
    rw [hcenter z] at hzcenter
    have hqlo := (abs_lt.mp hq).1
    have hintup := (abs_le.mp hint).2
    linarith [hzcenter, hintup, hqlo]
  have htargetfinite : volume {z : ℂ |
      z ∈ external.pt1.filledHull K ∧
        m - v z ≤ (external.ent.E T).re / 4} < ⊤ := by
    exact lt_of_le_of_lt (measure_mono (by intro z hz; exact hz.1))
      (finite_measure_compact external.pt1.filledHull K
        (external.pt1.filledHull_isCompact K hK))
  exact lt_of_le_of_lt (measureReal_mono hcenter_subset htargetfinite.ne) hstrip

/-! ## Local separator construction -/

theorem separator_from_ENT_PT1_draft
    (external : CapacityOneExternalInputs) (K : Set ℂ)
    (hK : IsCompact K) (hcap : external.pt1.capacity K = 1) :
    SeparatorOutputConclusion external K := by
  intro ε hε
  obtain ⟨A, hApos, hHdisk⟩ :=
    exists_positive_disk_contains_compact
      (external.pt1.filledHull K)
      (external.pt1.filledHull_isCompact K hK)
  obtain ⟨c, hcpos, hcsmall⟩ :=
    choose_separator_scale A hApos
  let L : ℝ := max 1 (2 * Real.pi * A / (c * ε) + 1)
  obtain ⟨T, hLT, hTlarge⟩ :=
    EntireSeparator.exists_real_re_gt_after external.ent L
      (max (4 * external.ent.stripBound / 3) (8 / ε))
  have hLpos : 0 < L := by
    dsimp [L]
    exact lt_of_lt_of_le zero_lt_one (le_max_left _ _)
  have hTpos : 0 < T := lt_trans hLpos hLT
  have hTpositive : 0 < (external.ent.E T).re := by
    have hC : 0 ≤ max (4 * external.ent.stripBound / 3) (8 / ε) := by
      positivity
    linarith
  obtain ⟨α, hαrange, hαaverage⟩ :=
    choose_separator_angle external K hK hcap A c T
      hcsmall hTpos hTpositive
  let v : ℂ → ℝ := fun z ↦
    (external.ent.E (T + c * T * z * Complex.exp (α * Complex.I))).re
  let m : ℝ := ∫ z, v z ∂external.pt1.equilibriumMeasure K
  have hvdef : ∀ z, v z = (external.ent.E
      (T + c * T * z * Complex.exp (α * Complex.I))).re := by
    intro z
    rfl
  let h : ℂ → ℝ := fun z ↦ m - v z
  have hstrip :=
    separator_strip_area_bound external K hK A c T α hApos.le hHdisk v hvdef m
      (by rfl) hcsmall hcpos hTpos hTpositive (by
        exact lt_of_le_of_lt (le_max_left _ _) hTlarge) hαaverage.2 ε hε (by
        apply separator_strip_area_threshold A c T ε hApos hcpos hTpos hε
        have hcut : 2 * Real.pi * A / (c * ε) < L := by
          dsimp [L]
          have hplus : 2 * Real.pi * A / (c * ε) <
              2 * Real.pi * A / (c * ε) + 1 := by linarith
          exact lt_of_lt_of_le hplus (le_max_right _ _)
        exact lt_trans hcut hLT)
  obtain ⟨Q, hQapprox⟩ :=
    uniform_taylor_polynomial_on_closedBall external.ent T c α A
      ((external.ent.E T).re / 16) hApos
      (by linarith)
  let P : Polynomial ℂ := Q - Polynomial.C (Q.coeff 0)
  have hPzero : P.coeff 0 = 0 := by
    simpa [P] using constant_coefficient_removed Q
  have hcenter : ∀ z : ℂ,
      centeredPolynomialPotentialExternal external K P z =
        (Q.eval z).re - ∫ w, (Q.eval w).re
          ∂external.pt1.equilibriumMeasure K := by
    intro z
    exact centered_polynomial_constant_removal external K Q z hK hcap
  refine ⟨⟨P, (external.ent.E T).re / 8, hPzero, ?_, ?_, ?_⟩⟩
  · exact separator_threshold_pos external.ent T hTpos hTpositive
  · exact separator_sublevel_finite external K P
      ((external.ent.E T).re / 8) hK
  · exact separator_sublevel_area_from_strip external K P hK hcap A c T α v hvdef m
      (by rfl) Q hQapprox hcenter hHdisk ε hstrip hε

/-! ## Local finite-circle/Fourier construction -/

noncomputable def circle_density_potential
    (external : CapacityOneExternalInputs) (K : Set ℂ)
    (R M : ℝ) (s : ℝ → ℝ) (z : ℂ) : ℝ :=
  (2 * Real.pi)⁻¹ *
    ∫ θ : ℝ in (0 : ℝ)..(2 * Real.pi),
      (M + s θ) *
        (Real.log ‖z - Complex.circleMap 0 R θ‖ -
          external.pt1.greenFunction K (Complex.circleMap 0 R θ))

noncomputable def circle_density_integrand
    (external : CapacityOneExternalInputs) (K : Set ℂ)
    (R M : ℝ) (s : ℝ → ℝ) (θ : ℝ) (z : ℂ) : ℝ :=
  (M + s θ) *
    (Real.log ‖z - Complex.circleMap 0 R θ‖ -
      external.pt1.greenFunction K (Complex.circleMap 0 R θ))

theorem exists_real_gt_norm (s : ℝ → ℝ)
    (hsbounded : ∃ C : ℝ, ∀ θ, |s θ| ≤ C) :
    ∃ M : ℝ, ∀ θ, |s θ| < M := by
  obtain ⟨C, hC⟩ := hsbounded
  refine ⟨C + 1, ?_⟩
  intro θ
  linarith [hC θ]

theorem finite_fourier_profile_bound
    (P : Polynomial ℂ) (R : ℝ) (s : ℝ → ℝ)
    (hs : ∀ θ, s θ = -2 * ∑ n ∈ P.support,
      (n : ℝ) * R ^ n *
        ((P.coeff n) * Complex.exp ((n : ℂ) * θ * Complex.I)).re) :
    ∃ C : ℝ, ∀ θ, |s θ| ≤ C := by
  let C : ℝ := 2 * ∑ n ∈ P.support,
    |(n : ℝ) * R ^ n| * ‖P.coeff n‖
  refine ⟨C, ?_⟩
  intro θ
  rw [hs θ]
  calc
    |-2 * ∑ n ∈ P.support,
        (n : ℝ) * R ^ n *
          ((P.coeff n) * Complex.exp ((n : ℂ) * θ * Complex.I)).re| ≤
        2 * ∑ n ∈ P.support,
          |((n : ℝ) * R ^ n *
            ((P.coeff n) * Complex.exp ((n : ℂ) * θ * Complex.I)).re)| := by
      rw [abs_mul]
      simpa using (mul_le_mul_of_nonneg_left
        (Finset.abs_sum_le_sum_abs
          (fun n : ℕ ↦ (n : ℝ) * R ^ n *
            ((P.coeff n) * Complex.exp ((n : ℂ) * θ * Complex.I)).re)
          P.support) (by norm_num : (0 : ℝ) ≤ 2))
    _ ≤ C := by
      dsimp [C]
      apply mul_le_mul_of_nonneg_left
      · apply Finset.sum_le_sum
        intro n hn
        have hexp : ‖Complex.exp ((n : ℂ) * θ * Complex.I)‖ = 1 := by
          simp [norm_exp]
        have hre : |((P.coeff n) * Complex.exp
            ((n : ℂ) * θ * Complex.I)).re| ≤ ‖P.coeff n‖ := by
          calc
            _ ≤ ‖(P.coeff n) * Complex.exp
                ((n : ℂ) * θ * Complex.I)‖ := abs_re_le_norm _
            _ = ‖P.coeff n‖ := by simp [hexp]
        rw [abs_mul]
        gcongr
      · positivity

theorem positive_circle_density {s : ℝ → ℝ} {M : ℝ}
    (hM : ∀ θ, |s θ| < M) : ∀ θ, 0 < M + s θ := by
  intro θ
  have hsabs : 0 ≤ |s θ| := abs_nonneg _
  have hsle : -|s θ| ≤ s θ := neg_abs_le _
  linarith [hM θ, hsabs, hsle]

/- The logarithmic coefficient is obtained from the convergent Taylor series
   for `-log (1 - w)`.  The strict interior hypothesis is intentional: every
   application is on the filled hull, which lies strictly inside the chosen
   circle, and it avoids treating the boundary singularity as a pointwise
   identity. -/
theorem logarithmic_kernel_fourier_coefficient
    (z : ℂ) (R : ℝ) (hR : 0 < R) (hzR : ‖z‖ < R) :
    ∀ n : ℕ, 0 < n → ∀ a : ℂ,
      (2 * Real.pi)⁻¹ *
        ∫ θ : ℝ in (0 : ℝ)..(2 * Real.pi),
          (-2 : ℝ) * (n : ℝ) * R ^ n *
            (a * Complex.exp ((n : ℂ) * θ * Complex.I)).re *
              Real.log ‖z - Complex.circleMap 0 R θ‖ =
        (a * z ^ n).re := by
  intro n hn a
  let q : ℂ := z / (R : ℂ)
  have hq : ‖q‖ < 1 := by
    dsimp [q]
    rw [norm_div, Complex.norm_real, Real.norm_eq_abs, abs_of_pos hR]
    exact (div_lt_iff₀ hR).2 (by simpa using hzR)
  have hexp (k : ℤ) (hk : k ≠ 0) :
      ∫ θ : ℝ in (0 : ℝ)..(2 * Real.pi),
        Complex.exp ((k : ℂ) * θ * Complex.I) = 0 := by
    have hkC : (k : ℂ) * Complex.I ≠ 0 := by
      exact mul_ne_zero (by exact_mod_cast hk) Complex.I_ne_zero
    have hrewrite :
        (∫ θ : ℝ in (0 : ℝ)..(2 * Real.pi),
          Complex.exp ((k : ℂ) * θ * Complex.I)) =
        ∫ θ : ℝ in (0 : ℝ)..(2 * Real.pi),
          Complex.exp (((k : ℂ) * Complex.I) * θ) := by
      congr 1
      funext θ
      congr 1
      ring
    rw [hrewrite, integral_exp_mul_complex hkC]
    have hperiod : Complex.exp (((k : ℂ) * Complex.I) *
        (2 * Real.pi)) = 1 := by
      convert Complex.exp_int_mul_two_pi_mul_I k using 1 <;> ring
    simp [hperiod, hkC]
  have hprod_re (u v : ℂ) :
      u.re * v.re = ((u * v).re + (u * conj v).re) / 2 := by
    simp [Complex.mul_re, Complex.conj_re, Complex.conj_im]
  have hzero_real (j : ℂ) (hj : j ≠ 0)
      (hperiod : Complex.exp (j * (2 * Real.pi)) = 1) (b : ℂ) :
      ∫ θ : ℝ in (0 : ℝ)..(2 * Real.pi),
        (b * Complex.exp (j * θ)).re = 0 := by
    have hcont : Continuous (fun θ : ℝ ↦ b * Complex.exp (j * θ)) := by
      fun_prop
    have hset :
        ∫ θ : ℝ in (0 : ℝ)..(2 * Real.pi), Complex.exp (j * θ) = 0 := by
      rw [integral_exp_mul_complex hj]
      simp [hperiod, hj]
    rw [intervalIntegral.integral_of_le (by positivity)]
    change (∫ x, RCLike.re (b * Complex.exp (j * x))
      ∂(volume.restrict (Set.Ioc (0 : ℝ) (2 * Real.pi)))) = 0
    have hrec := integral_re (μ := volume.restrict (Set.Ioc (0 : ℝ) (2 * Real.pi)))
      (f := fun x : ℝ ↦ b * Complex.exp (j * x))
      (hcont.integrableOn_Ioc)
    rw [hrec]
    rw [integral_const_mul]
    rw [show (∫ x : ℝ in Set.Ioc 0 (2 * Real.pi),
        Complex.exp (j * x)) = 0 by
      rw [← intervalIntegral.integral_of_le (by positivity)]
      exact hset]
    simp
  have hpoint (k : ℕ) (θ : ℝ) :
      (a * Complex.exp ((n : ℂ) * θ * Complex.I)).re *
          (q ^ k * Complex.exp (-(k : ℂ) * θ * Complex.I)).re =
        ((a * q ^ k * Complex.exp
            (((n : ℂ) - (k : ℂ)) * θ * Complex.I)).re +
          (a * conj (q ^ k) * Complex.exp
            (((n : ℂ) + (k : ℂ)) * θ * Complex.I)).re) / 2 := by
    have hminus :
        ((a * Complex.exp ((n : ℂ) * θ * Complex.I)) *
            (q ^ k * Complex.exp (-(k : ℂ) * θ * Complex.I))).re =
          (a * q ^ k * Complex.exp
            (((n : ℂ) - (k : ℂ)) * θ * Complex.I)).re := by
      calc
        ((a * Complex.exp ((n : ℂ) * θ * Complex.I)) *
            (q ^ k * Complex.exp (-(k : ℂ) * θ * Complex.I))).re =
            (a * q ^ k *
              (Complex.exp ((n : ℂ) * θ * Complex.I) *
                Complex.exp (-(k : ℂ) * θ * Complex.I))).re := by
          congr 1
          ring
        _ = (a * q ^ k * Complex.exp
            (((n : ℂ) - (k : ℂ)) * θ * Complex.I)).re := by
          rw [← Complex.exp_add]
          congr 3
          ring
    have hconj : conj (q ^ k * Complex.exp
        (-(k : ℂ) * θ * Complex.I)) =
        conj (q ^ k) * Complex.exp ((k : ℂ) * θ * Complex.I) := by
      calc
        conj (q ^ k * Complex.exp (-(k : ℂ) * θ * Complex.I)) =
            conj (q ^ k) * conj (Complex.exp (-(k : ℂ) * θ * Complex.I)) := by
              rw [map_mul]
        _ = conj (q ^ k) * Complex.exp
              (conj (-(k : ℂ) * θ * Complex.I)) := by
              rw [Complex.exp_conj]
        _ = conj (q ^ k) * Complex.exp ((k : ℂ) * θ * Complex.I) := by
              congr 2
              simp
    have hplus :
        ((a * Complex.exp ((n : ℂ) * θ * Complex.I)) *
            conj (q ^ k * Complex.exp (-(k : ℂ) * θ * Complex.I))).re =
          (a * conj (q ^ k) * Complex.exp
            (((n : ℂ) + (k : ℂ)) * θ * Complex.I)).re := by
      rw [hconj]
      calc
        (a * Complex.exp ((n : ℂ) * θ * Complex.I) *
            (conj (q ^ k) * Complex.exp ((k : ℂ) * θ * Complex.I))).re =
            (a * conj (q ^ k) *
              (Complex.exp ((n : ℂ) * θ * Complex.I) *
                Complex.exp ((k : ℂ) * θ * Complex.I))).re := by
          congr 1
          ring
        _ = (a * conj (q ^ k) * Complex.exp
            (((n : ℂ) + (k : ℂ)) * θ * Complex.I)).re := by
          rw [← Complex.exp_add]
          congr 3
          ring
    rw [hprod_re, hminus, hplus]
  have horth (k : ℕ) :
      (2 * Real.pi)⁻¹ *
        ∫ θ : ℝ in (0 : ℝ)..(2 * Real.pi),
          (a * Complex.exp ((n : ℂ) * θ * Complex.I)).re *
            (q ^ k * Complex.exp (-(k : ℂ) * θ * Complex.I)).re =
        if k = n then (a * q ^ n).re / 2 else 0 := by
    by_cases hkn : k = n
    · subst k
      simp only [if_pos rfl]
      rw [show (fun θ : ℝ ↦
          (a * Complex.exp ((n : ℂ) * θ * Complex.I)).re *
            (q ^ n * Complex.exp (-(n : ℂ) * θ * Complex.I)).re) =
          (fun θ : ℝ ↦
            ((a * q ^ n).re +
              (a * conj (q ^ n) * Complex.exp
                (((n : ℂ) + (n : ℂ)) * θ * Complex.I)).re) / 2) by
            funext θ
            simpa [sub_self] using hpoint n θ]
      have hper : Complex.exp (((n : ℂ) + (n : ℂ)) *
          Complex.I * (2 * Real.pi)) = 1 := by
        convert Complex.exp_int_mul_two_pi_mul_I (2 * (n : ℤ)) using 1 <;>
          push_cast <;> ring
      have hne : ((n : ℂ) + (n : ℂ)) * Complex.I ≠ 0 := by
        apply mul_ne_zero
        · intro h
          have hre := congrArg Complex.re h
          norm_num at hre
          have hnreal : (0 : ℝ) < (n : ℝ) := by exact_mod_cast hn
          linarith
        · exact Complex.I_ne_zero
      have hzero := hzero_real (((n : ℂ) + (n : ℂ)) * Complex.I)
        hne hper (a * conj (q ^ n))
      have hzero' : ∫ θ : ℝ in (0 : ℝ)..(2 * Real.pi),
          (a * conj (q ^ n) * Complex.exp
            (((n : ℂ) + (n : ℂ)) * Complex.I * θ)).re = 0 := by
        simpa [mul_assoc, mul_left_comm, mul_comm] using hzero
      have hzero'' : ∫ θ : ℝ in (0 : ℝ)..(2 * Real.pi),
          (a * conj (q ^ n) * Complex.exp
            (((n : ℂ) + (n : ℂ)) * θ * Complex.I)).re = 0 := by
        simpa [mul_assoc, mul_left_comm, mul_comm] using hzero'
      have hconst_int : IntervalIntegrable (fun _ : ℝ => (a * q ^ n).re)
          volume 0 (2 * Real.pi) := continuous_const.intervalIntegrable _ _
      have hexp_int : IntervalIntegrable (fun x : ℝ ↦
          (a * conj (q ^ n) * Complex.exp
            (((n : ℂ) + (n : ℂ)) * x * Complex.I)).re)
          volume 0 (2 * Real.pi) := by
        apply ContinuousOn.intervalIntegrable
        fun_prop
      rw [show (fun x : ℝ ↦
          ((a * q ^ n).re +
            (a * conj (q ^ n) * Complex.exp
              (((n : ℂ) + (n : ℂ)) * x * Complex.I)).re) / 2) =
          (fun x : ℝ ↦ (a * q ^ n).re / 2 +
            (a * conj (q ^ n) * Complex.exp
              (((n : ℂ) + (n : ℂ)) * x * Complex.I)).re / 2) by
            funext x; ring]
      rw [intervalIntegral.integral_add (hconst_int.div_const 2)
        (hexp_int.div_const 2), intervalIntegral.integral_div,
        intervalIntegral.integral_div, hzero'']
      rw [intervalIntegral.integral_const]
      simp [Real.two_pi_pos.ne']
      field_simp [Real.pi_ne_zero]
    · simp only [if_neg hkn]
      have hminus_ne : ((n : ℂ) - (k : ℂ)) * Complex.I ≠ 0 := by
        have hnk : n ≠ k := Ne.symm hkn
        have hdiff : (n : ℤ) - (k : ℤ) ≠ 0 := by
          exact sub_ne_zero.mpr (by exact_mod_cast hnk)
        exact mul_ne_zero (by exact_mod_cast hdiff)
          Complex.I_ne_zero
      have hplus_ne : ((n : ℂ) + (k : ℂ)) * Complex.I ≠ 0 := by
        apply mul_ne_zero
        · intro h
          have hre := congrArg Complex.re h
          norm_num at hre
          have hnkpos : (0 : ℝ) < (n : ℝ) + (k : ℝ) := by positivity
          linarith
        · exact Complex.I_ne_zero
      have hminus_per : Complex.exp (((n : ℂ) - (k : ℂ)) *
          Complex.I * (2 * Real.pi)) = 1 := by
        convert Complex.exp_int_mul_two_pi_mul_I ((n : ℤ) - (k : ℤ)) using 1 <;>
          push_cast <;> ring
      have hplus_per : Complex.exp (((n : ℂ) + (k : ℂ)) *
          Complex.I * (2 * Real.pi)) = 1 := by
        convert Complex.exp_int_mul_two_pi_mul_I ((n : ℤ) + (k : ℤ)) using 1 <;>
          push_cast <;> ring
      have hminus := hzero_real (((n : ℂ) - (k : ℂ)) * Complex.I)
        hminus_ne hminus_per (a * q ^ k)
      have hplus := hzero_real (((n : ℂ) + (k : ℂ)) * Complex.I)
        hplus_ne hplus_per (a * conj (q ^ k))
      rw [show (fun θ : ℝ ↦
          (a * Complex.exp ((n : ℂ) * θ * Complex.I)).re *
            (q ^ k * Complex.exp (-(k : ℂ) * θ * Complex.I)).re) =
          (fun θ : ℝ ↦
            ((a * q ^ k * Complex.exp
                (((n : ℂ) - (k : ℂ)) * θ * Complex.I)).re +
              (a * conj (q ^ k) * Complex.exp
                (((n : ℂ) + (k : ℂ)) * θ * Complex.I)).re) / 2) by
            funext θ
            exact hpoint k θ]
      have hminus' : ∫ θ : ℝ in (0 : ℝ)..(2 * Real.pi),
          (a * q ^ k * Complex.exp
            (((n : ℂ) - (k : ℂ)) * θ * Complex.I)).re = 0 := by
        simpa [mul_assoc, mul_left_comm, mul_comm] using hminus
      have hplus' : ∫ θ : ℝ in (0 : ℝ)..(2 * Real.pi),
          (a * conj (q ^ k) * Complex.exp
            (((n : ℂ) + (k : ℂ)) * θ * Complex.I)).re = 0 := by
        simpa [mul_assoc, mul_left_comm, mul_comm] using hplus
      have hminus_int : IntervalIntegrable (fun x : ℝ ↦
          (a * q ^ k * Complex.exp
            (((n : ℂ) - (k : ℂ)) * x * Complex.I)).re)
          volume 0 (2 * Real.pi) := by
        apply ContinuousOn.intervalIntegrable
        fun_prop
      have hplus_int : IntervalIntegrable (fun x : ℝ ↦
          (a * conj (q ^ k) * Complex.exp
            (((n : ℂ) + (k : ℂ)) * x * Complex.I)).re)
          volume 0 (2 * Real.pi) := by
        apply ContinuousOn.intervalIntegrable
        fun_prop
      rw [show (fun x : ℝ ↦
          ((a * q ^ k * Complex.exp
              (((n : ℂ) - (k : ℂ)) * x * Complex.I)).re +
            (a * conj (q ^ k) * Complex.exp
              (((n : ℂ) + (k : ℂ)) * x * Complex.I)).re) / 2) =
          (fun x : ℝ ↦ (a * q ^ k * Complex.exp
              (((n : ℂ) - (k : ℂ)) * x * Complex.I)).re / 2 +
            (a * conj (q ^ k) * Complex.exp
              (((n : ℂ) + (k : ℂ)) * x * Complex.I)).re / 2) by
            funext x; ring]
      rw [intervalIntegral.integral_add (hminus_int.div_const 2)
        (hplus_int.div_const 2), intervalIntegral.integral_div,
        intervalIntegral.integral_div, hminus', hplus']
      simp
  have hlog_factor : ∀ θ : ℝ,
      Real.log ‖z - Complex.circleMap 0 R θ‖ =
        Real.log R + (Complex.log
          (1 - q * Complex.exp (-(θ : ℂ) * Complex.I))).re := by
    intro θ
    have hnonzero : 1 - q * Complex.exp (-(θ : ℂ) * Complex.I) ≠ 0 := by
      intro hzero
      have hqe : q * Complex.exp (-(θ : ℂ) * Complex.I) = 1 :=
        (sub_eq_zero.mp hzero).symm
      have hexpnorm : ‖Complex.exp (-(θ : ℂ) * Complex.I)‖ = 1 := by
        simp [Complex.norm_exp]
      have : ‖q‖ = 1 := by
        calc
          ‖q‖ = ‖q * Complex.exp (-(θ : ℂ) * Complex.I)‖ := by
            rw [norm_mul, hexpnorm, mul_one]
          _ = 1 := by rw [hqe]; simp
      linarith
    rw [Complex.log_re]
    have hfactor : z - Complex.circleMap 0 R θ =
        (-((R : ℂ) * Complex.exp (θ * Complex.I))) *
          (1 - q * Complex.exp (-(θ : ℂ) * Complex.I)) := by
      dsimp [q]
      simp [Complex.circleMap, div_eq_mul_inv]
      field_simp [ne_of_gt hR]
      have hexpcancel : Complex.exp (θ * Complex.I) *
          Complex.exp (-(θ * Complex.I)) = 1 := by
        rw [← Complex.exp_add]
        simp
      have hez : Complex.exp (θ * Complex.I) *
          (z * Complex.exp (-(θ * Complex.I))) = z := by
        rw [← mul_assoc, mul_comm (Complex.exp (θ * Complex.I)) z,
          mul_assoc, hexpcancel, mul_one]
      rw [mul_sub, show Complex.exp (θ * Complex.I) *
          (z * Complex.exp (-(θ * Complex.I))) = z by exact hez,
        circleMap_zero]
      ring
    rw [hfactor]
    simp [norm_neg, norm_mul, Complex.norm_real, abs_of_pos hR, norm_exp]
    have hnonzero' : 1 - q * Complex.exp (-(θ * Complex.I)) ≠ 0 := by
      simpa [mul_assoc] using hnonzero
    exact Real.log_mul hR.ne' (norm_pos_iff.mpr hnonzero').ne'
  have hseries : ∀ θ : ℝ,
      HasSum (fun k : ℕ ↦
        (-(q * Complex.exp (-(θ : ℂ) * Complex.I)) ^ k / k).re)
        (Complex.log (1 - q * Complex.exp (-(θ : ℂ) * Complex.I))).re := by
    intro θ
    have hu : ‖q * Complex.exp (-(θ : ℂ) * Complex.I)‖ < 1 := by
      simpa [norm_mul, norm_exp] using hq
    have hs := Complex.hasSum_taylorSeries_neg_log hu
    have hs' := Complex.hasSum_re hs.neg
    convert hs' using 1
    · funext k
      simp [Complex.div_re, Complex.normSq]
      ring
    · simp
  have hsum_integral :
      (2 * Real.pi)⁻¹ *
        ∫ θ : ℝ in (0 : ℝ)..(2 * Real.pi),
          (a * Complex.exp ((n : ℂ) * θ * Complex.I)).re *
            (Complex.log (1 - q * Complex.exp (-(θ : ℂ) * Complex.I))).re =
      -((a * q ^ n).re / (2 * n)) := by
    -- The Taylor terms are uniformly dominated by a geometric series on the
    -- compact angle interval, so interval Fubini applies.  The orthogonality
    -- calculation above leaves exactly the `k = n` term.
    have hdom : Summable (fun k : ℕ ↦
        ‖a‖ * ‖q‖ ^ k / (k : ℝ)) := by
      have hgeom : Summable (fun k : ℕ ↦ ‖a‖ * ‖q‖ ^ k) :=
        Summable.mul_left ‖a‖
          (summable_geometric_of_lt_one (norm_nonneg q) hq)
      apply Summable.of_nonneg_of_le (fun k ↦ by positivity)
        (fun k ↦ by
          by_cases hk0 : k = 0
          · simp [hk0]
          · have hkpos : 0 < (k : ℝ) := by exact_mod_cast Nat.pos_of_ne_zero hk0
            have hkone : 1 ≤ (k : ℝ) := by exact_mod_cast Nat.one_le_iff_ne_zero.mpr hk0
            apply (div_le_iff₀ hkpos).2
            nlinarith [mul_nonneg (norm_nonneg a) (pow_nonneg (norm_nonneg q) k)])
        hgeom
    let G : ℕ → ℝ → ℝ := fun k θ ↦
      (a * Complex.exp ((n : ℂ) * θ * Complex.I)).re *
        (-(q * Complex.exp (-(θ : ℂ) * Complex.I)) ^ k / k).re
    have hbound : ∀ k θ, ‖G k θ‖ ≤ ‖a‖ * ‖q‖ ^ k / (k : ℝ) := by
      intro k θ
      by_cases hk0 : k = 0
      · simp [G, hk0]
      · have hkpos : 0 < (k : ℝ) := by exact_mod_cast Nat.pos_of_ne_zero hk0
        have h1 : ‖(a * Complex.exp ((n : ℂ) * θ * Complex.I)).re‖ ≤
            ‖a * Complex.exp ((n : ℂ) * θ * Complex.I)‖ := by
          simpa only [Real.norm_eq_abs] using
            (abs_re_le_norm (a * Complex.exp ((n : ℂ) * θ * Complex.I)))
        have h2 : ‖((q * Complex.exp (-(θ : ℂ) * Complex.I)) ^ k / k).re‖ ≤
            ‖(q * Complex.exp (-(θ : ℂ) * Complex.I)) ^ k / k‖ := by
          simpa only [Real.norm_eq_abs] using
            (abs_re_le_norm ((q * Complex.exp (-(θ : ℂ) * Complex.I)) ^ k / k))
        have h2neg : ‖(-(q * Complex.exp (-(θ : ℂ) * Complex.I)) ^ k / k).re‖ ≤
            ‖(q * Complex.exp (-(θ : ℂ) * Complex.I)) ^ k / k‖ := by
          simpa [Real.norm_eq_abs] using h2
        calc
          ‖G k θ‖ ≤ ‖a * Complex.exp ((n : ℂ) * θ * Complex.I)‖ *
              ‖(q * Complex.exp (-(θ : ℂ) * Complex.I)) ^ k / k‖ := by
                dsimp [G]
                have hmul := mul_le_mul h1 h2neg
                  (norm_nonneg _) (norm_nonneg _)
                simpa [Real.norm_eq_abs, abs_mul, abs_neg, abs_div,
                  abs_of_pos hkpos] using hmul
          _ = ‖a‖ * ‖q‖ ^ k / (k : ℝ) := by
                simp [norm_mul, norm_exp, norm_div, hkpos.ne', abs_of_pos hkpos]
                ring
    have hsumG : HasSum (fun k : ℕ ↦ ∫ θ : ℝ in (0 : ℝ)..(2 * Real.pi), G k θ)
        (∫ θ : ℝ in (0 : ℝ)..(2 * Real.pi),
          (a * Complex.exp ((n : ℂ) * θ * Complex.I)).re *
            (Complex.log (1 - q * Complex.exp (-(θ : ℂ) * Complex.I))).re) := by
      apply intervalIntegral.hasSum_integral_of_dominated_convergence
        (ι := ℕ) (F := G)
        (f := fun θ : ℝ ↦
          (a * Complex.exp ((n : ℂ) * θ * Complex.I)).re *
            (Complex.log (1 - q * Complex.exp (-(θ : ℂ) * Complex.I))).re)
        (bound := fun k _ ↦ ‖a‖ * ‖q‖ ^ k / (k : ℝ))
      · intro k
        fun_prop
      · intro n
        exact Filter.Eventually.of_forall (fun θ hmem => hbound n θ)
      · exact Filter.Eventually.of_forall (fun θ hmem => hdom)
      · exact continuous_const.intervalIntegrable _ _
      · exact Filter.Eventually.of_forall (fun θ hmem => by
          simpa [G] using (hseries θ).mul_left
            (a * Complex.exp ((n : ℂ) * θ * Complex.I)).re)
    have hswap := hsumG.tsum_eq
    calc
      (2 * Real.pi)⁻¹ *
          ∫ θ : ℝ in (0 : ℝ)..(2 * Real.pi),
            (a * Complex.exp ((n : ℂ) * θ * Complex.I)).re *
              (Complex.log (1 - q * Complex.exp (-(θ : ℂ) * Complex.I))).re =
          (2 * Real.pi)⁻¹ * (∑' k : ℕ, ∫ θ : ℝ in (0 : ℝ)..(2 * Real.pi), G k θ) := by
            rw [hswap]
      _ = ∑' k : ℕ, (2 * Real.pi)⁻¹ *
          ∫ θ : ℝ in (0 : ℝ)..(2 * Real.pi), G k θ := by
            rw [tsum_mul_left]
      _ = ∑' k : ℕ, ∫ θ : ℝ in (0 : ℝ)..(2 * Real.pi),
          (2 * Real.pi)⁻¹ * G k θ := by
            simp_rw [intervalIntegral.integral_const_mul]
      _ = ∑' k : ℕ, if k = n then -((a * q ^ n).re / (2 * n)) else 0 := by
        congr 1
        funext k
        by_cases hk0 : k = 0
        · have hG0 : G 0 = 0 := by
            funext θ
            simp [G]
          subst k
          rw [hG0]
          have h0n : (0 : ℕ) ≠ n := Nat.ne_of_lt hn
          simp [h0n]
        · have hkpos : 0 < (k : ℝ) := by
            exact_mod_cast Nat.pos_of_ne_zero hk0
          have hterm : ∀ θ : ℝ, G k θ =
              -(k : ℝ)⁻¹ *
                ((a * Complex.exp ((n : ℂ) * θ * Complex.I)).re *
                  (q ^ k * Complex.exp (-(k : ℂ) * θ * Complex.I)).re) := by
            intro θ
            dsimp [G]
            rw [mul_pow]
            have hexp_pow : Complex.exp (-(θ : ℂ) * Complex.I) ^ k =
                Complex.exp (-(k : ℂ) * θ * Complex.I) := by
              rw [← Complex.exp_nat_mul]
              congr 1
              ring
            rw [hexp_pow]
            simp [Complex.div_re, Complex.normSq]
            field_simp [hkpos.ne']
            ring
          rw [show (fun θ : ℝ ↦
              (2 * Real.pi)⁻¹ * G k θ) =
              (fun θ : ℝ ↦ (2 * Real.pi)⁻¹ *
                (-(k : ℝ)⁻¹ *
                  ((a * Complex.exp ((n : ℂ) * θ * Complex.I)).re *
                    (q ^ k * Complex.exp (-(k : ℂ) * θ * Complex.I)).re))) by
                funext θ; rw [hterm]]
          calc
            ∫ θ : ℝ in (0 : ℝ)..(2 * Real.pi),
                (2 * Real.pi)⁻¹ *
                  (-(k : ℝ)⁻¹ *
                    ((a * Complex.exp ((n : ℂ) * θ * Complex.I)).re *
                      (q ^ k * Complex.exp (-(k : ℂ) * θ * Complex.I)).re)) =
              -(k : ℝ)⁻¹ * ((2 * Real.pi)⁻¹ *
                ∫ θ : ℝ in (0 : ℝ)..(2 * Real.pi),
                  (a * Complex.exp ((n : ℂ) * θ * Complex.I)).re *
                    (q ^ k * Complex.exp (-(k : ℂ) * θ * Complex.I)).re) := by
                      rw [intervalIntegral.integral_const_mul,
                        intervalIntegral.integral_const_mul]
                      simp [mul_assoc, mul_comm, mul_left_comm]
            _ = -(k : ℝ)⁻¹ * (if k = n then (a * q ^ n).re / 2 else 0) := by
              rw [horth k]
            _ = if k = n then -((a * q ^ n).re / (2 * n)) else 0 := by
              by_cases hkn : k = n
              · subst k
                simp [if_pos rfl]
                field_simp [show (n : ℝ) ≠ 0 by exact_mod_cast hn.ne']
              · simp [hkn]
      _ = -((a * q ^ n).re / (2 * n)) := by
        simp [hn.ne']
  have hconst :
      (2 * Real.pi)⁻¹ *
        ∫ θ : ℝ in (0 : ℝ)..(2 * Real.pi),
          (a * Complex.exp ((n : ℂ) * θ * Complex.I)).re * Real.log R = 0 := by
    have hzero_complex : ∫ θ : ℝ in (0 : ℝ)..(2 * Real.pi),
        a * Complex.exp ((n : ℂ) * θ * Complex.I) = 0 := by
      rw [intervalIntegral.integral_const_mul]
      have hexpn : ∫ θ : ℝ in (0 : ℝ)..(2 * Real.pi),
          Complex.exp ((n : ℂ) * θ * Complex.I) = 0 := by
        simpa using hexp (n : ℤ) (by exact_mod_cast hn.ne')
      rw [hexpn]
      simp
    have hzero_real : ∫ θ : ℝ in (0 : ℝ)..(2 * Real.pi),
        (a * Complex.exp ((n : ℂ) * θ * Complex.I)).re = 0 := by
      rw [intervalIntegral.integral_of_le (by positivity)] at hzero_complex ⊢
      change (∫ x, RCLike.re (a * Complex.exp ((n : ℂ) * x * Complex.I))
        ∂(volume.restrict (Set.Ioc (0 : ℝ) (2 * Real.pi)))) = 0
      have hcont : Continuous (fun x : ℝ ↦
          a * Complex.exp ((n : ℂ) * x * Complex.I)) := by fun_prop
      have hrec := integral_re (μ := volume.restrict (Set.Ioc (0 : ℝ) (2 * Real.pi)))
        (f := fun x : ℝ ↦ a * Complex.exp ((n : ℂ) * x * Complex.I))
        hcont.integrableOn_Ioc
      rw [hrec]
      exact congrArg Complex.re hzero_complex
    rw [show (fun θ : ℝ ↦
        (a * Complex.exp ((n : ℂ) * θ * Complex.I)).re * Real.log R) =
        (fun θ : ℝ ↦ Real.log R *
          (a * Complex.exp ((n : ℂ) * θ * Complex.I)).re) by
          funext θ; ring]
    rw [intervalIntegral.integral_const_mul]
    rw [hzero_real]
    simp
  rw [show (fun θ : ℝ ↦
      (-2 : ℝ) * (n : ℝ) * R ^ n *
        (a * Complex.exp ((n : ℂ) * θ * Complex.I)).re *
          Real.log ‖z - Complex.circleMap 0 R θ‖) =
      (fun θ : ℝ ↦ (-2 : ℝ) * (n : ℝ) * R ^ n *
        ((a * Complex.exp ((n : ℂ) * θ * Complex.I)).re * Real.log R +
          (a * Complex.exp ((n : ℂ) * θ * Complex.I)).re *
            (Complex.log (1 - q * Complex.exp (-(θ : ℂ) * Complex.I))).re)) by
        funext θ; rw [hlog_factor]; ring]
  have hi₁ : IntervalIntegrable (fun x : ℝ ↦
      (a * Complex.exp ((n : ℂ) * x * Complex.I)).re * Real.log R)
      volume 0 (2 * Real.pi) := by
    apply ContinuousOn.intervalIntegrable
    fun_prop
  have hi₂ : IntervalIntegrable (fun x : ℝ ↦
      (a * Complex.exp ((n : ℂ) * x * Complex.I)).re *
        (Complex.log (1 - q * Complex.exp (-(x : ℂ) * Complex.I))).re)
      volume 0 (2 * Real.pi) := by
    let U : Set ℝ := Set.uIcc 0 (2 * Real.pi)
    have hnonzeroU : ∀ x ∈ U, 1 - q * Complex.exp (-(x : ℂ) * Complex.I) ≠ 0 := by
      intro x hx hz
      have hqe : q * Complex.exp (-(x : ℂ) * Complex.I) = 1 :=
        (sub_eq_zero.mp hz).symm
      have hqone : ‖q‖ = 1 := by
        have he : ‖Complex.exp (-(x : ℂ) * Complex.I)‖ = 1 := by
          simp [Complex.norm_exp]
        calc
          ‖q‖ = ‖q * Complex.exp (-(x : ℂ) * Complex.I)‖ := by
            rw [norm_mul, he, mul_one]
          _ = 1 := by rw [hqe]; simp
      linarith
    have hlogcont : ContinuousOn (fun x : ℝ ↦
        (Complex.log (1 - q * Complex.exp (-(x : ℂ) * Complex.I))).re) U := by
      rw [show (fun x : ℝ ↦
          (Complex.log (1 - q * Complex.exp (-(x : ℂ) * Complex.I))).re) =
          (fun x : ℝ ↦ Real.log ‖1 - q * Complex.exp (-(x : ℂ) * Complex.I)‖) by
            funext x; rw [Complex.log_re]]
      apply ContinuousOn.log
      · fun_prop
      · intro x hx
        exact (norm_pos_iff.mpr (hnonzeroU x hx)).ne'
    have hprodcont : ContinuousOn (fun x : ℝ ↦
        (a * Complex.exp ((n : ℂ) * x * Complex.I)).re *
          (Complex.log (1 - q * Complex.exp (-(x : ℂ) * Complex.I))).re) U := by
      apply ContinuousOn.mul
      · fun_prop
      · exact hlogcont
    apply ContinuousOn.intervalIntegrable
    simpa [U] using hprodcont
  rw [intervalIntegral.integral_const_mul,
    intervalIntegral.integral_add hi₁ hi₂]
  let I₁ : ℝ := ∫ x : ℝ in (0 : ℝ)..(2 * Real.pi),
    (a * Complex.exp ((n : ℂ) * x * Complex.I)).re * Real.log R
  let I₂ : ℝ := ∫ x : ℝ in (0 : ℝ)..(2 * Real.pi),
    (a * Complex.exp ((n : ℂ) * x * Complex.I)).re *
      (Complex.log (1 - q * Complex.exp (-(x : ℂ) * Complex.I))).re
  change (2 * Real.pi)⁻¹ * ((-2 : ℝ) * (n : ℝ) * R ^ n * (I₁ + I₂)) =
    (a * z ^ n).re
  have hI₁ : (2 * Real.pi)⁻¹ * I₁ = 0 := by
    simpa [I₁] using hconst
  have hI₂ : (2 * Real.pi)⁻¹ * I₂ = -((a * q ^ n).re / (2 * n)) := by
    simpa [I₂] using hsum_integral
  rw [show (2 * Real.pi)⁻¹ *
      ((-2 : ℝ) * (n : ℝ) * R ^ n * (I₁ + I₂)) =
      (-2 : ℝ) * (n : ℝ) * R ^ n *
        ((2 * Real.pi)⁻¹ * I₁ + (2 * Real.pi)⁻¹ * I₂) by ring]
  rw [hI₁, hI₂]
  have hqpow : (R : ℂ) ^ n * q ^ n = z ^ n := by
    rw [show q = z / (R : ℂ) by rfl, div_pow]
    field_simp [ne_of_gt hR]
  have hcomplex : (R : ℂ) ^ n * (a * q ^ n) = a * z ^ n := by
    calc
      (R : ℂ) ^ n * (a * q ^ n) = a * ((R : ℂ) ^ n * q ^ n) := by ring
      _ = a * z ^ n := by rw [hqpow]
  calc
    (-2 : ℝ) * (n : ℝ) * R ^ n *
          (0 + -((a * q ^ n).re / (2 * n))) =
        ((R : ℂ) ^ n * (a * q ^ n)).re := by
          have hreal : ((R : ℂ) ^ n * (a * q ^ n)).re =
              R ^ n * (a * q ^ n).re := by
            rw [Complex.mul_re]
            have hre : ∀ k : ℕ, ((R : ℂ) ^ k).re = R ^ k := by
              intro k
              induction k with
              | zero => simp
              | succ k ih =>
                  rw [pow_succ, Complex.mul_re]
                  simpa [pow_succ, ih, mul_comm]
            have him : ∀ k : ℕ, ((R : ℂ) ^ k).im = 0 := by
              intro k
              induction k with
              | zero => simp
              | succ k ih =>
                  rw [pow_succ, Complex.mul_im]
                  simp [ih]
            rw [hre n, him n]
            ring
          rw [hreal]
          field_simp [ne_of_gt hn]
          ring
    _ = (a * z ^ n).re := congrArg Complex.re hcomplex

theorem logarithmic_circle_fourier_coefficients
    (z : ℂ) (R : ℝ) (hR : 0 < R) (hzR : ‖z‖ < R) :
    ∀ n : ℕ, 0 < n → ∀ a : ℂ,
      (2 * Real.pi)⁻¹ *
        ∫ θ : ℝ in (0 : ℝ)..(2 * Real.pi),
          (-2 : ℝ) * (n : ℝ) * R ^ n *
            (a * Complex.exp ((n : ℂ) * θ * Complex.I)).re *
              Real.log ‖z - Complex.circleMap 0 R θ‖ =
        (a * z ^ n).re := by
  exact logarithmic_kernel_fourier_coefficient z R hR hzR

theorem finite_fourier_sum_algebra
    (P : Polynomial ℂ) (hPzero : P.coeff 0 = 0)
    (R : ℝ) (hR : 0 < R) (z : ℂ) (hzR : ‖z‖ < R)
    (hkernel : ∀ n : ℕ, 0 < n → ∀ a : ℂ,
      (2 * Real.pi)⁻¹ *
        ∫ θ : ℝ in (0 : ℝ)..(2 * Real.pi),
          (-2 : ℝ) * (n : ℝ) * R ^ n *
            (a * Complex.exp ((n : ℂ) * θ * Complex.I)).re *
              Real.log ‖z - Complex.circleMap 0 R θ‖ =
        (a * z ^ n).re) :
    (2 * Real.pi)⁻¹ *
      ∫ θ : ℝ in (0 : ℝ)..(2 * Real.pi),
        (-2 * ∑ n ∈ P.support,
          (n : ℝ) * R ^ n *
            ((P.coeff n) * Complex.exp ((n : ℂ) * θ * Complex.I)).re) *
          Real.log ‖z - Complex.circleMap 0 R θ‖ =
      (P.eval z).re := by
  rw [show (fun θ : ℝ ↦
      (-2 * ∑ n ∈ P.support,
        (n : ℝ) * R ^ n *
          ((P.coeff n) * Complex.exp ((n : ℂ) * θ * Complex.I)).re) *
        Real.log ‖z - Complex.circleMap 0 R θ‖) =
      (fun θ : ℝ ↦ ∑ n ∈ P.support,
        (-2 : ℝ) * (n : ℝ) * R ^ n *
          ((P.coeff n) * Complex.exp ((n : ℂ) * θ * Complex.I)).re *
            Real.log ‖z - Complex.circleMap 0 R θ‖) by
        funext θ
        simp only [Finset.mul_sum, Finset.sum_mul]
        apply Finset.sum_congr rfl
        intro n hn
        ring]
  have hlogcont : Continuous (fun θ : ℝ ↦
      Real.log ‖z - Complex.circleMap 0 R θ‖) := by
    apply Continuous.log
    · fun_prop
    · intro θ hzero
      have hcircle : ‖Complex.circleMap 0 R θ‖ = R := by
        simp [norm_circleMap_zero, abs_of_pos hR]
      have hz_eq : ‖z‖ = R := by
        rw [sub_eq_zero.mp (norm_eq_zero.mp hzero)]
        exact hcircle
      linarith
  have hInt : ∀ n ∈ P.support, IntervalIntegrable
      (fun θ : ℝ ↦
        (-2 : ℝ) * (n : ℝ) * R ^ n *
          ((P.coeff n) * Complex.exp ((n : ℂ) * θ * Complex.I)).re *
            Real.log ‖z - Complex.circleMap 0 R θ‖)
      volume (0 : ℝ) (2 * Real.pi) := by
    intro n hn
    apply Continuous.intervalIntegrable
    exact (by fun_prop : Continuous (fun θ : ℝ ↦
      (-2 : ℝ) * (n : ℝ) * R ^ n *
        ((P.coeff n) * Complex.exp ((n : ℂ) * θ * Complex.I)).re)).mul hlogcont
  rw [intervalIntegral.integral_finsetSum hInt]
  calc
    _ = ∑ n ∈ P.support, ((P.coeff n) * z ^ n).re := by
      rw [Finset.mul_sum]
      apply Finset.sum_congr rfl
      intro n hn
      by_cases hn0 : n = 0
      · subst n
        simp [hPzero]
      · simpa [mul_assoc, mul_left_comm, mul_comm] using
          hkernel n (Nat.pos_of_ne_zero hn0) (P.coeff n)
    _ = (P.eval z).re := by
      rw [Polynomial.eval_eq_sum]
      simp [Polynomial.sum, hPzero]


theorem polynomial_log_circle_fourier_identity
    (P : Polynomial ℂ) (hPzero : P.coeff 0 = 0)
    (R : ℝ) (hR : 0 < R) (z : ℂ) (hzR : ‖z‖ < R)
    (s : ℝ → ℝ) (hs : ∀ θ, s θ = -2 * ∑ n ∈ P.support,
      (n : ℝ) * R ^ n *
        ((P.coeff n) * Complex.exp ((n : ℂ) * θ * Complex.I)).re) :
    (2 * Real.pi)⁻¹ *
      ∫ θ : ℝ in (0 : ℝ)..(2 * Real.pi),
        s θ * Real.log ‖z - Complex.circleMap 0 R θ‖ =
      (P.eval z).re := by
  rw [show (fun θ : ℝ ↦ s θ * Real.log ‖z - Complex.circleMap 0 R θ‖) =
      (fun θ : ℝ ↦ (-2 * ∑ n ∈ P.support,
        (n : ℝ) * R ^ n *
          ((P.coeff n) * Complex.exp ((n : ℂ) * θ * Complex.I)).re) *
        Real.log ‖z - Complex.circleMap 0 R θ‖) by
    funext θ; rw [hs θ]]
  have hkernel := logarithmic_circle_fourier_coefficients z R hR hzR
  exact finite_fourier_sum_algebra P hPzero R hR z hzR hkernel

theorem circle_log_kernel_product_integrable
    (external : CapacityOneExternalInputs) (K : Set ℂ) (hK : IsCompact K)
    (hcap : external.pt1.capacity K = 1) (R : ℝ)
    (s : ℝ → ℝ) (hHcompact : IsCompact (external.pt1.filledHull K))
    (hR : 0 < R)
    (hcircle : ∀ z, z ∈ external.pt1.filledHull K → ‖z‖ < R)
    (hscont : Continuous s) :
    Integrable
      (Function.uncurry (fun θ w ↦
        s θ * Real.log ‖Complex.circleMap 0 R θ - w‖))
      ((volume.restrict (Set.uIoc (0 : ℝ) (2 * Real.pi))).prod
        (external.pt1.equilibriumMeasure K)) := by
  let H : Set ℂ := external.pt1.filledHull K
  let f : ℝ → ℂ → ℝ := fun θ w ↦
    s θ * Real.log ‖Complex.circleMap 0 R θ - w‖
  letI := external.pt1.equilibriumMeasure_isProbability K hK hcap
  have hfcont : ContinuousOn (Function.uncurry f)
      (Set.uIcc (0 : ℝ) (2 * Real.pi) ×ˢ H) := by
    intro p hp
    have hpole : Complex.circleMap 0 R p.1 - p.2 ≠ 0 := by
      intro hzero
      have heq : ‖Complex.circleMap 0 R p.1‖ = R := by
        simp [norm_circleMap_zero, abs_of_pos hR]
      have hw : ‖p.2‖ < R := hcircle p.2 hp.2
      have hcircle' : ‖p.2‖ = R := by
        rw [← sub_eq_zero.mp hzero]
        exact heq
      rw [hcircle'] at hw
      linarith
    apply ContinuousAt.continuousWithinAt
    change ContinuousAt (fun q : ℝ × ℂ ↦
      s q.1 * Real.log ‖Complex.circleMap 0 R q.1 - q.2‖) p
    apply ContinuousAt.mul
    · fun_prop
    · apply ContinuousAt.log
      · fun_prop
      · exact (norm_pos_iff.mpr hpole).ne'
  have hcompact : IsCompact
      (Set.uIcc (0 : ℝ) (2 * Real.pi) ×ˢ H) :=
    isCompact_uIcc.prod hHcompact
  have hfinite : IntegrableOn (Function.uncurry f)
      (Set.uIcc (0 : ℝ) (2 * Real.pi) ×ˢ H)
      ((volume.restrict (Set.uIoc (0 : ℝ) (2 * Real.pi))).prod
        (external.pt1.equilibriumMeasure K)) := by
    exact hfcont.integrableOn_compact hcompact
  have hsupport : (external.pt1.equilibriumMeasure K).restrict H =
      external.pt1.equilibriumMeasure K := by
    apply Measure.restrict_eq_self_of_ae_mem
    have hKae : ∀ᵐ w ∂external.pt1.equilibriumMeasure K, w ∈ K :=
      ae_iff.2 (external.pt1.equilibriumMeasure_supportedOnK K hK hcap)
    exact hKae.mono (fun w hw => external.pt1.subset_filledHull K hw)
  rw [show Function.uncurry (fun θ w ↦
      s θ * Real.log ‖Complex.circleMap 0 R θ - w‖) =
      Function.uncurry f by rfl]
  rw [← hsupport]
  have hprod :
      (volume.restrict (Set.uIoc (0 : ℝ) (2 * Real.pi))).prod
          (external.pt1.equilibriumMeasure K) =
        (volume.prod (external.pt1.equilibriumMeasure K)).restrict
          (Set.uIoc (0 : ℝ) (2 * Real.pi) ×ˢ Set.univ) := by
    simpa only [Measure.restrict_univ, Set.prod_univ] using
      (Measure.prod_restrict (μ := volume)
        (ν := external.pt1.equilibriumMeasure K)
        (Set.uIoc (0 : ℝ) (2 * Real.pi)) Set.univ)
  have hset :
      (Set.uIcc (0 : ℝ) (2 * Real.pi) ×ˢ H) ∩
          (Set.uIoc (0 : ℝ) (2 * Real.pi) ×ˢ Set.univ) =
        Set.uIoc (0 : ℝ) (2 * Real.pi) ×ˢ H := by
    ext p
    constructor
    · intro hp
      exact ⟨hp.2.1, hp.1.2⟩
    · intro hp
      exact ⟨⟨Set.uIoc_subset_uIcc hp.1, hp.2⟩, ⟨hp.1, Set.mem_univ _⟩⟩
  have hmeasure :
      (((volume.restrict (Set.uIoc (0 : ℝ) (2 * Real.pi))).prod
          (external.pt1.equilibriumMeasure K)).restrict
        (Set.uIcc (0 : ℝ) (2 * Real.pi) ×ˢ H)) =
        (volume.prod (external.pt1.equilibriumMeasure K)).restrict
          (Set.uIoc (0 : ℝ) (2 * Real.pi) ×ˢ H) := by
    have hmeas : MeasurableSet
        (Set.uIcc (0 : ℝ) (2 * Real.pi) ×ˢ H) :=
      measurableSet_uIcc.prod
        hHcompact.measurableSet
    rw [hprod, Measure.restrict_restrict hmeas, hset]
  have hfinite' := hfinite
  rw [IntegrableOn, hmeasure] at hfinite'
  simpa only [Measure.prod_restrict] using hfinite'

theorem circle_density_integrand_continuousOn
    (external : CapacityOneExternalInputs) (K H : Set ℂ)
    (hK : IsCompact K) (hcap : external.pt1.capacity K = 1)
    (R M : ℝ) (s : ℝ → ℝ) (hR : 0 < R)
    (hHcircle : ∀ z, z ∈ H → ‖z‖ < R)
    (hHullcircle : ∀ z, z ∈ external.pt1.filledHull K → ‖z‖ < R)
    (hscont : Continuous s) {z : ℂ} (hz : z ∈ H) :
    ContinuousOn
      (fun θ ↦ circle_density_integrand external K R M s θ z)
      (Set.uIcc (0 : ℝ) (2 * Real.pi)) := by
  have hpole : ∀ θ ∈ Set.uIcc (0 : ℝ) (2 * Real.pi),
      Complex.circleMap 0 R θ - z ≠ 0 := by
    intro θ hθ hzero
    have heq : ‖Complex.circleMap 0 R θ‖ = R := by
      simp [norm_circleMap_zero, abs_of_pos hR]
    have hzR : ‖z‖ < R := hHcircle z hz
    have hcircle' : ‖z‖ = R := by
      rw [← sub_eq_zero.mp hzero]
      exact heq
    rw [hcircle'] at hzR
    linarith
  have hgreen : ContinuousOn
      (fun θ : ℝ ↦ external.pt1.greenFunction K
        (Complex.circleMap 0 R θ)) (Set.uIcc 0 (2 * Real.pi)) := by
    apply (external.pt1.greenFunction_continuousOn_compl K hK hcap).comp
    · fun_prop
    · intro θ hθ
      intro hmem
      have heq : ‖Complex.circleMap 0 R θ‖ = R := by
        simp [norm_circleMap_zero, abs_of_pos hR]
      have hlt := hHullcircle _ hmem
      rw [heq] at hlt
      linarith
  have hlog : ContinuousOn
      (fun θ : ℝ ↦ Real.log ‖z - Complex.circleMap 0 R θ‖)
      (Set.uIcc 0 (2 * Real.pi)) := by
    apply ContinuousOn.log
    · fun_prop
    · intro θ hθ
      have hne : z - Complex.circleMap 0 R θ ≠ 0 := by
        intro hzero
        apply hpole θ hθ
        exact sub_eq_zero.mpr (sub_eq_zero.mp hzero).symm
      exact (norm_pos_iff.mpr hne).ne'
  dsimp [circle_density_integrand]
  exact ((continuous_const.add hscont).continuousOn.mul (hlog.sub hgreen))

theorem circle_kernel_uniform_continuity
    (external : CapacityOneExternalInputs) (K H : Set ℂ)
    (hK : IsCompact K) (hcap : external.pt1.capacity K = 1)
    (R M : ℝ) (s : ℝ → ℝ) (hR : 0 < R)
    (hHcompact : IsCompact H) (η : ℝ) (hη : 0 < η)
    (hspos : ∀ θ, 0 < M + s θ) (hscont : Continuous s)
    (hHcircle : ∀ z, z ∈ H → ‖z‖ < R)
    (hHullcircle : ∀ z, z ∈ external.pt1.filledHull K → ‖z‖ < R) :
    ∃ δ : ℝ, 0 < δ ∧
      ∀ z, z ∈ H → ∀ θ θ', θ ∈ Set.uIcc (0 : ℝ) (2 * Real.pi) →
        θ' ∈ Set.uIcc (0 : ℝ) (2 * Real.pi) → |θ - θ'| < δ →
        |circle_density_integrand external K R M s θ z -
          circle_density_integrand external K R M s θ' z| < η := by
  let C : Set (ℝ × ℂ) := Set.uIcc (0 : ℝ) (2 * Real.pi) ×ˢ H
  let f : ℝ × ℂ → ℝ := fun p ↦
    circle_density_integrand external K R M s p.1 p.2
  have hfcont : ContinuousOn f C := by
    intro p hp
    have hpole : ∀ θ ∈ Set.uIcc (0 : ℝ) (2 * Real.pi),
        Complex.circleMap 0 R θ - p.2 ≠ 0 := by
      intro θ hθ hzero
      have heq : ‖Complex.circleMap 0 R θ‖ = R := by
        simp [norm_circleMap_zero, abs_of_pos hR]
      have hw : ‖p.2‖ < R := hHcircle p.2 hp.2
      have hcircle' : ‖p.2‖ = R := by
        rw [← sub_eq_zero.mp hzero]
        exact heq
      rw [hcircle'] at hw
      linarith
    have hgreen : ContinuousWithinAt
        (fun θ : ℝ ↦ external.pt1.greenFunction K
          (Complex.circleMap 0 R θ)) (Set.uIcc 0 (2 * Real.pi)) p.1 := by
      have hgreenOn : ContinuousOn
          (fun θ : ℝ ↦ external.pt1.greenFunction K
            (Complex.circleMap 0 R θ)) (Set.uIcc 0 (2 * Real.pi)) := by
        apply (external.pt1.greenFunction_continuousOn_compl K hK hcap).comp
        · fun_prop
        · intro θ hθ hmem
          have heq : ‖Complex.circleMap 0 R θ‖ = R := by
            simp [norm_circleMap_zero, abs_of_pos hR]
          have hlt := hHullcircle _ hmem
          rw [heq] at hlt
          linarith
      exact hgreenOn.continuousWithinAt hp.1
    have hlog : ContinuousWithinAt
        (fun θ : ℝ ↦ Real.log ‖p.2 - Complex.circleMap 0 R θ‖)
        (Set.uIcc 0 (2 * Real.pi)) p.1 := by
      apply ContinuousWithinAt.log
      · fun_prop
      · have hne : p.2 - Complex.circleMap 0 R p.1 ≠ 0 :=
          sub_ne_zero.mpr (Ne.symm (sub_ne_zero.mp (hpole p.1 hp.1)))
        exact (norm_pos_iff.mpr hne).ne'
    dsimp [f, circle_density_integrand]
    change ContinuousWithinAt (fun q : ℝ × ℂ ↦
      (M + s q.1) *
        (Real.log ‖q.2 - Complex.circleMap 0 R q.1‖ -
          external.pt1.greenFunction K (Complex.circleMap 0 R q.1))) C p
    have hne : p.2 - Complex.circleMap 0 R p.1 ≠ 0 := by
      intro hzero
      apply hpole p.1 hp.1
      exact sub_eq_zero.mpr (sub_eq_zero.mp hzero).symm
    have hlogpair : ContinuousWithinAt
        (fun q : ℝ × ℂ ↦
          Real.log ‖q.2 - Complex.circleMap 0 R q.1‖) C p := by
      apply ContinuousWithinAt.log
      · fun_prop
      · exact (norm_pos_iff.mpr hne).ne'
    have hgreenpair : ContinuousWithinAt
        (fun q : ℝ × ℂ ↦ external.pt1.greenFunction K
          (Complex.circleMap 0 R q.1)) C p := by
      have hfst : ContinuousWithinAt Prod.fst C p := by fun_prop
      have hmap : Set.MapsTo Prod.fst C (Set.uIcc 0 (2 * Real.pi)) := by
        intro q hq
        exact hq.1
      simpa [Function.comp_def] using hgreen.comp hfst hmap
    exact (by fun_prop : ContinuousWithinAt (fun q : ℝ × ℂ ↦ M + s q.1) C p).mul
      (hlogpair.sub hgreenpair)
  have hcompact : IsCompact C :=
    isCompact_uIcc.prod hHcompact
  have hUC : UniformContinuousOn f C :=
    hcompact.uniformContinuousOn_of_continuous hfcont
  obtain ⟨δ, hδ, hδf⟩ :=
    Metric.uniformContinuousOn_iff.mp hUC η hη
  refine ⟨δ, hδ, ?_⟩
  intro z hz θ θ' hθmem hθ'mem hθ
  have hdist : dist (θ, z) (θ', z) < δ := by
    simpa [Prod.dist_eq, Real.dist_eq, abs_sub_comm] using hθ
  exact hδf (θ, z) ⟨hθmem, hz⟩ (θ', z) ⟨hθ'mem, hz⟩ hdist

theorem circle_equilibrium_fubini
    (external : CapacityOneExternalInputs) (K : Set ℂ) (hK : IsCompact K)
    (hcap : external.pt1.capacity K = 1) (R : ℝ)
    (s : ℝ → ℝ)
    (hHcompact : IsCompact (external.pt1.filledHull K)) (hR : 0 < R)
    (hcircle : ∀ z, z ∈ external.pt1.filledHull K → ‖z‖ < R)
    (hscont : Continuous s) :
    (2 * Real.pi)⁻¹ *
        ∫ θ : ℝ in (0 : ℝ)..(2 * Real.pi),
          s θ * logPotential (external.pt1.equilibriumMeasure K)
            (Complex.circleMap 0 R θ) =
      ∫ w, (2 * Real.pi)⁻¹ *
        (∫ θ : ℝ in (0 : ℝ)..(2 * Real.pi),
          s θ * Real.log ‖Complex.circleMap 0 R θ - w‖)
        ∂external.pt1.equilibriumMeasure K := by
  letI := external.pt1.equilibriumMeasure_isProbability K hK hcap
  have h_int := circle_log_kernel_product_integrable external K hK hcap R s
    hHcompact hR hcircle hscont
  have hswap := intervalIntegral_integral_swap h_int
  have hpoint : ∀ θ : ℝ,
      (∫ w, s θ * Real.log ‖Complex.circleMap 0 R θ - w‖
        ∂external.pt1.equilibriumMeasure K) =
        s θ * logPotential (external.pt1.equilibriumMeasure K)
          (Complex.circleMap 0 R θ) := by
    intro θ
    simp [logPotential, norm_sub_rev, MeasureTheory.integral_const_mul]
  calc
    (2 * Real.pi)⁻¹ *
        ∫ θ : ℝ in (0 : ℝ)..(2 * Real.pi),
          s θ * logPotential (external.pt1.equilibriumMeasure K)
            (Complex.circleMap 0 R θ) =
      (2 * Real.pi)⁻¹ *
        ∫ θ : ℝ in (0 : ℝ)..(2 * Real.pi),
          ∫ w, s θ * Real.log ‖Complex.circleMap 0 R θ - w‖
            ∂external.pt1.equilibriumMeasure K := by
      apply congrArg (fun x : ℝ ↦ (2 * Real.pi)⁻¹ * x)
      apply intervalIntegral.integral_congr
      intro θ hθ
      change s θ * logPotential (external.pt1.equilibriumMeasure K)
          (Complex.circleMap 0 R θ) =
        ∫ w, s θ * Real.log ‖Complex.circleMap 0 R θ - w‖
          ∂external.pt1.equilibriumMeasure K
      exact (hpoint θ).symm
    _ = ∫ w, (2 * Real.pi)⁻¹ *
        (∫ θ : ℝ in (0 : ℝ)..(2 * Real.pi),
          s θ * Real.log ‖Complex.circleMap 0 R θ - w‖)
        ∂external.pt1.equilibriumMeasure K := by
      rw [hswap]
      simp [MeasureTheory.integral_const_mul]

theorem integral_swap_circle_equilibrium
    (external : CapacityOneExternalInputs) (K : Set ℂ) (hK : IsCompact K)
    (hcap : external.pt1.capacity K = 1) (R : ℝ)
    (s : ℝ → ℝ)
    (hHcompact : IsCompact (external.pt1.filledHull K)) (hR : 0 < R)
    (hcircle : ∀ z, z ∈ external.pt1.filledHull K → ‖z‖ < R)
    (hscont : Continuous s) :
    (2 * Real.pi)⁻¹ *
        ∫ θ : ℝ in (0 : ℝ)..(2 * Real.pi),
          s θ * logPotential (external.pt1.equilibriumMeasure K)
            (Complex.circleMap 0 R θ) =
      ∫ w, (2 * Real.pi)⁻¹ *
        (∫ θ : ℝ in (0 : ℝ)..(2 * Real.pi),
          s θ * Real.log ‖Complex.circleMap 0 R θ - w‖)
        ∂external.pt1.equilibriumMeasure K := by
  exact circle_equilibrium_fubini external K hK hcap R s hHcompact hR hcircle hscont

theorem equilibrium_green_circle_identity
    (external : CapacityOneExternalInputs) (K : Set ℂ) (R : ℝ)
    (hK : IsCompact K) (hHcompact : IsCompact (external.pt1.filledHull K))
    (hcap : external.pt1.capacity K = 1) (hR : 0 < R)
    (hcircle : ∀ z, z ∈ external.pt1.filledHull K → ‖z‖ < R) (P : Polynomial ℂ)
    (hPzero : P.coeff 0 = 0)
    (s : ℝ → ℝ) (hs : ∀ θ, s θ = -2 * ∑ n ∈ P.support,
      (n : ℝ) * R ^ n *
        ((P.coeff n) * Complex.exp ((n : ℂ) * θ * Complex.I)).re) :
    (2 * Real.pi)⁻¹ *
      ∫ θ : ℝ in (0 : ℝ)..(2 * Real.pi),
        s θ * external.pt1.greenFunction K (Complex.circleMap 0 R θ) =
      ∫ w, (P.eval w).re ∂external.pt1.equilibriumMeasure K := by
  have hcircle_exterior : ∀ θ : ℝ,
      Complex.circleMap 0 R θ ∉ external.pt1.filledHull K := by
    intro θ hθ
    have hlt := hcircle (Complex.circleMap 0 R θ) hθ
    have heq : ‖Complex.circleMap 0 R θ‖ = R := by
      simp [norm_circleMap_zero, abs_of_pos hR]
    linarith
  have hgreen : ∀ θ : ℝ,
      logPotential (external.pt1.equilibriumMeasure K)
          (Complex.circleMap 0 R θ) =
        external.pt1.greenFunction K (Complex.circleMap 0 R θ) := by
    intro θ
    exact external.pt1.equilibriumPotential_eq_green K hK hcap
      (Complex.circleMap 0 R θ)
      (by rw [external.pt1.greenDomain_eq_filledHull_compl]
          exact hcircle_exterior θ)
  have hscont : Continuous s := by
    have htrig : Continuous (fun θ : ℝ ↦ -2 * ∑ n ∈ P.support,
        (n : ℝ) * R ^ n *
          ((P.coeff n) * Complex.exp ((n : ℂ) * θ * Complex.I)).re) := by
      apply Continuous.const_mul
      apply continuous_finsetSum
      intro n hn
      fun_prop
    apply Continuous.congr htrig
    intro θ
    exact (hs θ).symm
  have hFubini := integral_swap_circle_equilibrium
    external K hK hcap R s hHcompact hR hcircle hscont
  have hgreenEq :
      (2 * Real.pi)⁻¹ *
          ∫ θ : ℝ in (0 : ℝ)..(2 * Real.pi),
            s θ * external.pt1.greenFunction K
              (Complex.circleMap 0 R θ) =
        ∫ w, (2 * Real.pi)⁻¹ *
          (∫ θ : ℝ in (0 : ℝ)..(2 * Real.pi),
            s θ * Real.log ‖Complex.circleMap 0 R θ - w‖)
          ∂external.pt1.equilibriumMeasure K := by
    simpa [hgreen] using hFubini
  have hpoly_ae : ∀ᵐ w ∂external.pt1.equilibriumMeasure K,
      (2 * Real.pi)⁻¹ *
          ∫ θ : ℝ in (0 : ℝ)..(2 * Real.pi),
            s θ * Real.log ‖Complex.circleMap 0 R θ - w‖ =
        (P.eval w).re := by
    have hKae : ∀ᵐ w ∂external.pt1.equilibriumMeasure K, w ∈ K := by
      apply ae_iff.2
      exact external.pt1.equilibriumMeasure_supportedOnK K hK hcap
    filter_upwards [hKae] with w hw
    have hwR : ‖w‖ < R := hcircle w
      (external.pt1.subset_filledHull K hw)
    simpa [norm_sub_rev] using
      (polynomial_log_circle_fourier_identity P hPzero R hR w hwR s hs)
  apply hgreenEq.trans
  exact integral_congr_ae hpoly_ae

theorem circle_average_green_eq_log_radius
    (external : CapacityOneExternalInputs) (K : Set ℂ) (R : ℝ)
    (hK : IsCompact K) (hHcompact : IsCompact (external.pt1.filledHull K))
    (hcap : external.pt1.capacity K = 1) (hR : 0 < R)
    (hcircle : ∀ z, z ∈ external.pt1.filledHull K → ‖z‖ < R) :
    (2 * Real.pi)⁻¹ *
        ∫ θ : ℝ in (0 : ℝ)..(2 * Real.pi),
          external.pt1.greenFunction K (Complex.circleMap 0 R θ) =
      Real.log R := by
  letI := external.pt1.equilibriumMeasure_isProbability K hK hcap
  have hcircle_exterior : ∀ θ : ℝ,
      Complex.circleMap 0 R θ ∉ external.pt1.filledHull K := by
    intro θ hθ
    have hlt := hcircle _ hθ
    have heq : ‖Complex.circleMap 0 R θ‖ = R := by
      simp [norm_circleMap_zero, abs_of_pos hR]
    linarith
  have hswap := integral_swap_circle_equilibrium external K hK hcap R
    (fun _ ↦ (1 : ℝ)) hHcompact hR hcircle (by fun_prop)
  have hgreen : ∀ θ : ℝ,
      logPotential (external.pt1.equilibriumMeasure K)
          (Complex.circleMap 0 R θ) =
        external.pt1.greenFunction K (Complex.circleMap 0 R θ) := by
    intro θ
    exact external.pt1.equilibriumPotential_eq_green K hK hcap _
      (by rw [external.pt1.greenDomain_eq_filledHull_compl]
          exact hcircle_exterior θ)
  calc
    (2 * Real.pi)⁻¹ *
        ∫ θ : ℝ in (0 : ℝ)..(2 * Real.pi),
          external.pt1.greenFunction K (Complex.circleMap 0 R θ) =
      ∫ w, (2 * Real.pi)⁻¹ *
        (∫ θ : ℝ in (0 : ℝ)..(2 * Real.pi),
          Real.log ‖Complex.circleMap 0 R θ - w‖)
        ∂external.pt1.equilibriumMeasure K := by
      simpa [hgreen] using hswap
    _ = ∫ w, Real.log R ∂external.pt1.equilibriumMeasure K := by
      have hKae : ∀ᵐ w ∂external.pt1.equilibriumMeasure K, w ∈ K := by
        apply ae_iff.2
        exact external.pt1.equilibriumMeasure_supportedOnK K hK hcap
      apply integral_congr_ae
      filter_upwards [hKae] with w hwK
      exact circleAverage_log_norm_sub_of_mem_closedBall (by
        have hwH : w ∈ external.pt1.filledHull K :=
          external.pt1.subset_filledHull K hwK
        have hw : ‖w‖ < R := hcircle w hwH
        simpa [Metric.mem_closedBall, dist_eq_norm', abs_of_pos hR] using
          (le_of_lt hw))
    _ = Real.log R := by
      simp

theorem equilibrium_green_circle_mean_identity
    (external : CapacityOneExternalInputs) (K : Set ℂ) (R : ℝ)
    (hK : IsCompact K) (hHcompact : IsCompact (external.pt1.filledHull K))
    (hcap : external.pt1.capacity K = 1) (hR : 0 < R)
    (hcircle : ∀ z, z ∈ external.pt1.filledHull K → ‖z‖ < R) :
    (2 * Real.pi)⁻¹ *
        ∫ θ : ℝ in (0 : ℝ)..(2 * Real.pi),
          external.pt1.greenFunction K (Complex.circleMap 0 R θ) =
      Real.log R := by
  exact circle_average_green_eq_log_radius external K R hK hHcompact hcap hR hcircle

theorem centered_fourier_calc
    (P : Polynomial ℂ) (R : ℝ) (external : CapacityOneExternalInputs)
    (K : Set ℂ) (z : ℂ) (s : ℝ → ℝ) (M : ℝ)
    (hlogmean :
      Real.circleAverage (fun a : ℂ ↦ Real.log ‖a - z‖) 0 R = Real.log R)
    (hgreenmean :
      (2 * Real.pi)⁻¹ *
        ∫ θ : ℝ in (0 : ℝ)..(2 * Real.pi),
          external.pt1.greenFunction K (Complex.circleMap 0 R θ) =
        Real.log R)
    (hpolyFourier :
      (2 * Real.pi)⁻¹ *
        ∫ θ : ℝ in (0 : ℝ)..(2 * Real.pi),
          s θ * Real.log ‖z - Complex.circleMap 0 R θ‖ =
        (P.eval z).re)
    (hgreenFourier :
      (2 * Real.pi)⁻¹ *
        ∫ θ : ℝ in (0 : ℝ)..(2 * Real.pi),
          s θ * external.pt1.greenFunction K
            (Complex.circleMap 0 R θ) =
        ∫ w, (P.eval w).re ∂external.pt1.equilibriumMeasure K)
    (hlogint : IntervalIntegrable
      (fun θ : ℝ ↦ Real.log ‖z - Complex.circleMap 0 R θ‖)
      volume 0 (2 * Real.pi))
    (hgreenint : IntervalIntegrable
      (fun θ : ℝ ↦ external.pt1.greenFunction K
        (Complex.circleMap 0 R θ)) volume 0 (2 * Real.pi))
    (hscont : Continuous s)
    (hspos : ∀ θ, 0 < M + s θ) :
    circle_density_potential external K R M s z =
      centeredPolynomialPotentialExternal external K P z := by
  unfold circle_density_potential centeredPolynomialPotentialExternal
  have hlogmean' :
      (2 * Real.pi)⁻¹ *
        ∫ θ : ℝ in (0 : ℝ)..(2 * Real.pi),
          Real.log ‖z - Complex.circleMap 0 R θ‖ = Real.log R := by
    rw [Real.circleAverage_def] at hlogmean
    have hmean' : (2 * Real.pi)⁻¹ *
        ∫ θ : ℝ in (0 : ℝ)..(2 * Real.pi),
          Real.log ‖Complex.circleMap 0 R θ - z‖ = Real.log R := by
      simpa [smul_eq_mul] using hlogmean
    convert hmean' using 1
    congr 1
    apply intervalIntegral.integral_congr
    intro θ hθ
    change Real.log ‖z - Complex.circleMap 0 R θ‖ =
      Real.log ‖Complex.circleMap 0 R θ - z‖
    congr 1
    rw [show z - Complex.circleMap 0 R θ =
        -(Complex.circleMap 0 R θ - z) by ring, norm_neg]
  have hconst :
      (2 * Real.pi)⁻¹ *
        ∫ θ : ℝ in (0 : ℝ)..(2 * Real.pi),
          M * (Real.log ‖z - Complex.circleMap 0 R θ‖ -
            external.pt1.greenFunction K (Complex.circleMap 0 R θ)) = 0 := by
    rw [show (fun θ : ℝ ↦ M *
        (Real.log ‖z - Complex.circleMap 0 R θ‖ -
          external.pt1.greenFunction K (Complex.circleMap 0 R θ))) =
      (fun θ ↦ M * Real.log ‖z - Complex.circleMap 0 R θ‖ -
        M * external.pt1.greenFunction K (Complex.circleMap 0 R θ)) by
      funext θ; ring]
    rw [intervalIntegral.integral_sub (hlogint.const_mul M)
      (hgreenint.const_mul M)]
    simp_rw [intervalIntegral.integral_const_mul]
    rw [show (2 * Real.pi)⁻¹ *
        (M * (∫ θ : ℝ in (0 : ℝ)..(2 * Real.pi),
          Real.log ‖z - Complex.circleMap 0 R θ‖) -
          M * (∫ θ : ℝ in (0 : ℝ)..(2 * Real.pi),
            external.pt1.greenFunction K (Complex.circleMap 0 R θ))) =
        M * ((2 * Real.pi)⁻¹ *
          ∫ θ : ℝ in (0 : ℝ)..(2 * Real.pi),
            Real.log ‖z - Complex.circleMap 0 R θ‖) -
          M * ((2 * Real.pi)⁻¹ *
            ∫ θ : ℝ in (0 : ℝ)..(2 * Real.pi),
              external.pt1.greenFunction K (Complex.circleMap 0 R θ)) by ring]
    rw [hlogmean', hgreenmean]
    ring
  have hweighted :
      (2 * Real.pi)⁻¹ *
        ∫ θ : ℝ in (0 : ℝ)..(2 * Real.pi),
          s θ * (Real.log ‖z - Complex.circleMap 0 R θ‖ -
            external.pt1.greenFunction K (Complex.circleMap 0 R θ)) =
        (P.eval z).re -
          ∫ w, (P.eval w).re ∂external.pt1.equilibriumMeasure K := by
    have hslog := hlogint.continuousOn_mul hscont.continuousOn
    have hsgreen := hgreenint.continuousOn_mul hscont.continuousOn
    rw [show (fun θ : ℝ ↦ s θ *
        (Real.log ‖z - Complex.circleMap 0 R θ‖ -
          external.pt1.greenFunction K (Complex.circleMap 0 R θ))) =
      (fun θ ↦ s θ * Real.log ‖z - Complex.circleMap 0 R θ‖ -
        s θ * external.pt1.greenFunction K (Complex.circleMap 0 R θ)) by
      funext θ; ring]
    rw [intervalIntegral.integral_sub hslog hsgreen]
    calc
      (2 * Real.pi)⁻¹ *
          ((∫ θ : ℝ in (0 : ℝ)..(2 * Real.pi),
            s θ * Real.log ‖z - Complex.circleMap 0 R θ‖) -
            ∫ θ : ℝ in (0 : ℝ)..(2 * Real.pi),
              s θ * external.pt1.greenFunction K
                (Complex.circleMap 0 R θ)) =
        (2 * Real.pi)⁻¹ *
            (∫ θ : ℝ in (0 : ℝ)..(2 * Real.pi),
              s θ * Real.log ‖z - Complex.circleMap 0 R θ‖) -
          (2 * Real.pi)⁻¹ *
            (∫ θ : ℝ in (0 : ℝ)..(2 * Real.pi),
              s θ * external.pt1.greenFunction K
                (Complex.circleMap 0 R θ)) := by ring
      _ = (P.eval z).re -
          ∫ w, (P.eval w).re ∂external.pt1.equilibriumMeasure K := by
        rw [hpolyFourier, hgreenFourier]
  have hdiff := hlogint.sub hgreenint
  have hMdiff := hdiff.const_mul M
  have hsDiff := hdiff.continuousOn_mul hscont.continuousOn
  have hconst' : (2 * Real.pi)⁻¹ *
      ∫ θ : ℝ in (0 : ℝ)..(2 * Real.pi),
        (M * Real.log ‖z - Complex.circleMap 0 R θ‖ -
          M * external.pt1.greenFunction K (Complex.circleMap 0 R θ)) = 0 := by
    simpa [mul_sub] using hconst
  have hweighted' : (2 * Real.pi)⁻¹ *
      ∫ θ : ℝ in (0 : ℝ)..(2 * Real.pi),
        (s θ * Real.log ‖z - Complex.circleMap 0 R θ‖ -
          s θ * external.pt1.greenFunction K (Complex.circleMap 0 R θ)) =
      (P.eval z).re - ∫ w, (P.eval w).re ∂external.pt1.equilibriumMeasure K := by
    simpa [mul_sub] using hweighted
  have hsplitint : (2 * Real.pi)⁻¹ *
      ∫ θ : ℝ in (0 : ℝ)..(2 * Real.pi),
        (M + s θ) *
          (Real.log ‖z - Complex.circleMap 0 R θ‖ -
            external.pt1.greenFunction K (Complex.circleMap 0 R θ)) =
      (2 * Real.pi)⁻¹ *
          (∫ θ : ℝ in (0 : ℝ)..(2 * Real.pi),
            (M * Real.log ‖z - Complex.circleMap 0 R θ‖ -
              M * external.pt1.greenFunction K (Complex.circleMap 0 R θ))) +
        (2 * Real.pi)⁻¹ *
          (∫ θ : ℝ in (0 : ℝ)..(2 * Real.pi),
            (s θ * Real.log ‖z - Complex.circleMap 0 R θ‖ -
              s θ * external.pt1.greenFunction K (Complex.circleMap 0 R θ))) := by
    rw [show (fun θ : ℝ ↦ (M + s θ) *
        (Real.log ‖z - Complex.circleMap 0 R θ‖ -
          external.pt1.greenFunction K (Complex.circleMap 0 R θ))) =
      (fun θ ↦ (M * Real.log ‖z - Complex.circleMap 0 R θ‖ -
        M * external.pt1.greenFunction K (Complex.circleMap 0 R θ)) +
      (s θ * Real.log ‖z - Complex.circleMap 0 R θ‖ -
          s θ * external.pt1.greenFunction K (Complex.circleMap 0 R θ))) by
      funext θ; ring]
    rw [show (fun θ : ℝ ↦
        (M * Real.log ‖z - Complex.circleMap 0 R θ‖ -
          M * external.pt1.greenFunction K (Complex.circleMap 0 R θ)) +
        (s θ * Real.log ‖z - Complex.circleMap 0 R θ‖ -
          s θ * external.pt1.greenFunction K (Complex.circleMap 0 R θ))) =
      (fun θ ↦ M * (Real.log ‖z - Complex.circleMap 0 R θ‖ -
          external.pt1.greenFunction K (Complex.circleMap 0 R θ)) +
        s θ * (Real.log ‖z - Complex.circleMap 0 R θ‖ -
          external.pt1.greenFunction K (Complex.circleMap 0 R θ))) by
      funext θ; ring]
    rw [intervalIntegral.integral_add hMdiff hsDiff]
    ring
  exact hsplitint.trans (by rw [hconst', hweighted']; ring)

theorem finite_fourier_algebra
    (P : Polynomial ℂ) (R : ℝ) (external : CapacityOneExternalInputs)
    (K : Set ℂ) (z : ℂ) (hz : z ∈ external.pt1.filledHull K)
    (s : ℝ → ℝ)
    (hR : 0 < R) (hlogmean :
      Real.circleAverage (fun a : ℂ ↦ Real.log ‖a - z‖) 0 R = Real.log R)
    (hgreenmean :
      (2 * Real.pi)⁻¹ *
        ∫ θ : ℝ in (0 : ℝ)..(2 * Real.pi),
          external.pt1.greenFunction K (Complex.circleMap 0 R θ) =
        Real.log R)
    (hpolyFourier :
      (2 * Real.pi)⁻¹ *
        ∫ θ : ℝ in (0 : ℝ)..(2 * Real.pi),
          s θ * Real.log ‖z - Complex.circleMap 0 R θ‖ =
        (P.eval z).re)
    (hgreenFourier :
      (2 * Real.pi)⁻¹ *
        ∫ θ : ℝ in (0 : ℝ)..(2 * Real.pi),
          s θ * external.pt1.greenFunction K
            (Complex.circleMap 0 R θ) =
        ∫ w, (P.eval w).re ∂external.pt1.equilibriumMeasure K)
    (hlogint : IntervalIntegrable
      (fun θ : ℝ ↦ Real.log ‖z - Complex.circleMap 0 R θ‖)
      volume 0 (2 * Real.pi))
    (hgreenint : IntervalIntegrable
      (fun θ : ℝ ↦ external.pt1.greenFunction K
        (Complex.circleMap 0 R θ)) volume 0 (2 * Real.pi))
    (hscont : Continuous s)
    (M : ℝ) (hspos : ∀ θ, 0 < M + s θ) :
    circle_density_potential external K R M s z =
      centeredPolynomialPotentialExternal external K P z := by
  unfold circle_density_potential
  exact centered_fourier_calc P R external K z s M hlogmean hgreenmean
    hpolyFourier hgreenFourier hlogint hgreenint hscont hspos

theorem finite_fourier_log_circle_identity
    (P : Polynomial ℂ) (hPzero : P.coeff 0 = 0)
    (R : ℝ) (external : CapacityOneExternalInputs)
    (K : Set ℂ)
    (hK : IsCompact K) (hcap : external.pt1.capacity K = 1)
    (hR : 0 < R)
    (hHcircle : ∀ z, z ∈ external.pt1.filledHull K → ‖z‖ < R)
    (z : ℂ) (hz : z ∈ external.pt1.filledHull K)
    (s : ℝ → ℝ)
    (hs : ∀ θ, s θ = -2 * ∑ n ∈ P.support,
      (n : ℝ) * R ^ n *
        ((P.coeff n) * Complex.exp ((n : ℂ) * θ * Complex.I)).re)
    (M : ℝ) (hspos : ∀ θ, 0 < M + s θ) :
    circle_density_potential external K R M s z =
      centeredPolynomialPotentialExternal external K P z := by
  have hzR : ‖z‖ < R := hHcircle z hz
  have hlogmean :
      Real.circleAverage (fun a : ℂ ↦ Real.log ‖a - z‖) 0 R =
        Real.log R := by
    exact circleAverage_log_norm_sub_of_mem_closedBall
      (by simpa [Metric.mem_closedBall, dist_eq_norm', abs_of_pos hR] using hzR.le)
  have hpolyFourier := polynomial_log_circle_fourier_identity P hPzero R hR z
    hzR s hs
  have hgreenFourier := equilibrium_green_circle_identity external K R
    hK (external.pt1.filledHull_isCompact K hK) hcap hR hHcircle P hPzero s hs
  have hgreenmean := equilibrium_green_circle_mean_identity external K R
    hK (external.pt1.filledHull_isCompact K hK) hcap hR hHcircle
  have hscont : Continuous s := by
    have htrig : Continuous (fun θ : ℝ ↦ -2 * ∑ n ∈ P.support,
        (n : ℝ) * R ^ n *
          ((P.coeff n) * Complex.exp ((n : ℂ) * θ * Complex.I)).re) := by
      apply Continuous.const_mul
      apply continuous_finsetSum
      intro n hn
      fun_prop
    apply Continuous.congr htrig
    intro θ
    exact (hs θ).symm
  have hlogint : IntervalIntegrable
      (fun θ : ℝ ↦ Real.log ‖z - Complex.circleMap 0 R θ‖)
      volume 0 (2 * Real.pi) := by
    change CircleIntegrable (fun w : ℂ ↦ Real.log ‖z - w‖) 0 R
    exact MeromorphicOn.circleIntegrable_log_norm
      (f := fun w : ℂ ↦ z - w) (by intro w; fun_prop)
  have hgreencont : ContinuousOn
      (fun θ : ℝ ↦ external.pt1.greenFunction K
        (Complex.circleMap 0 R θ)) (Set.uIcc 0 (2 * Real.pi)) := by
    apply (external.pt1.greenFunction_continuousOn_compl K hK hcap).comp
    · fun_prop
    · intro θ hθ hmem
      have heq : ‖Complex.circleMap 0 R θ‖ = R := by
        simp [norm_circleMap_zero, abs_of_pos hR]
      have hlt := hHcircle _ hmem
      rw [heq] at hlt
      linarith
  have hgreenint : IntervalIntegrable
      (fun θ : ℝ ↦ external.pt1.greenFunction K
        (Complex.circleMap 0 R θ)) volume 0 (2 * Real.pi) :=
    hgreencont.intervalIntegrable
  calc
    circle_density_potential external K R M s z =
        (2 * Real.pi)⁻¹ *
          ∫ θ : ℝ in (0 : ℝ)..(2 * Real.pi),
            (M + s θ) *
              (Real.log ‖z - Complex.circleMap 0 R θ‖ -
                external.pt1.greenFunction K
                  (Complex.circleMap 0 R θ)) := rfl
    _ = centeredPolynomialPotentialExternal external K P z := by
      exact finite_fourier_algebra P R external K z hz s hR hlogmean
        hgreenmean hpolyFourier hgreenFourier hlogint hgreenint hscont M hspos

noncomputable def discrete_circle_potential
    (external : CapacityOneExternalInputs) (K : Set ℂ) (R : ℝ)
    {m : ℕ} (poles : Fin m → ℂ) (weights : Fin m → ℝ≥0∞)
    (z : ℂ) : ℝ :=
  ∑ i, (weights i).toReal *
    (Real.log ‖z - poles i‖ -
      external.pt1.greenFunction K (poles i))

structure CirclePartitionData
    (external : CapacityOneExternalInputs) (K H : Set ℂ)
    (P : Polynomial ℂ) (R M : ℝ) (s : ℝ → ℝ) (η : ℝ)
    {m : ℕ} (poles : Fin m → ℂ) (weights : Fin m → ℝ≥0∞) where
  card_pos : 0 < m
  pole_on_circle : ∀ i, ‖poles i‖ = R
  pole_exterior : ∀ i, poles i ∉ H
  weights_positive : ∀ i, 0 < weights i
  weights_finite : ∀ i, weights i ≠ ⊤
  weights_sum_finite : (∑ i, weights i) < ⊤
  mesh_error : ∀ z, z ∈ H →
    |discrete_circle_potential external K R poles weights z -
      centeredPolynomialPotentialExternal external K P z| < η

/- A tagged partition is a local finite Riemann construction. Its weights are
   defined by the positive density on the partition arcs; the fields below
   are consequences of that construction, not inputs to the capacity theorem. -/
structure CirclePartition (R : ℝ) (H : Set ℂ) where
  card : ℕ
  card_pos : 0 < card
  points : Fin card → ℂ
  pole_on_circle : ∀ i, ‖points i‖ = R
  pole_exterior : ∀ i, points i ∉ H
  arcWeights : ℝ → (ℝ → ℝ) → Fin card → ℝ≥0∞
  arcWeights_positive : ∀ M s, (∀ θ, 0 < M + s θ) →
    ∀ i, 0 < arcWeights M s i
  arcWeights_finite : ∀ M s, ∀ i, arcWeights M s i ≠ ⊤
  arcWeights_sum_finite : ∀ M s,
    (∑ i, arcWeights M s i) < ⊤

structure PositiveFiniteWeightData
    {R : ℝ} {H : Set ℂ} (partition : CirclePartition R H)
    (M : ℝ) (s : ℝ → ℝ) where
  positive : ∀ i, 0 < partition.arcWeights M s i
  finite : ∀ i, partition.arcWeights M s i ≠ ⊤
  sum_finite : (∑ i, partition.arcWeights M s i) < ⊤

theorem positive_finite_partition_weights
    {R : ℝ} {H : Set ℂ} (partition : CirclePartition R H)
    (M : ℝ) (s : ℝ → ℝ) (hspos : ∀ θ, 0 < M + s θ) :
    PositiveFiniteWeightData partition M s := by
  exact ⟨partition.arcWeights_positive M s hspos,
    partition.arcWeights_finite M s, partition.arcWeights_sum_finite M s⟩

theorem uniform_continuity_on_compact_circle_kernel
    (external : CapacityOneExternalInputs) (K H : Set ℂ)
    (hK : IsCompact K) (hcap : external.pt1.capacity K = 1)
    (R M : ℝ) (s : ℝ → ℝ) (hR : 0 < R)
    (hHcompact : IsCompact H) (η : ℝ) (hη : 0 < η)
    (hspos : ∀ θ, 0 < M + s θ)
    (hscont : Continuous s)
    (hHcircle : ∀ z, z ∈ H → ‖z‖ < R)
    (hHullcircle : ∀ z, z ∈ external.pt1.filledHull K → ‖z‖ < R) :
    ∃ δ : ℝ, 0 < δ ∧
      ∀ z, z ∈ H → ∀ θ θ', θ ∈ Set.uIcc (0 : ℝ) (2 * Real.pi) →
        θ' ∈ Set.uIcc (0 : ℝ) (2 * Real.pi) → |θ - θ'| < δ →
        |circle_density_integrand external K R M s θ z -
          circle_density_integrand external K R M s θ' z| < η := by
  exact circle_kernel_uniform_continuity external K H hK hcap R M s hR hHcompact η
    hη hspos hscont hHcircle hHullcircle

theorem tagged_circle_partition_uniform_error
    (external : CapacityOneExternalInputs) (K H : Set ℂ)
    (hK : IsCompact K) (hcap : external.pt1.capacity K = 1)
    (R : ℝ) (hR : 0 < R) (M : ℝ) (s : ℝ → ℝ) (η δ : ℝ)
    (hδ : ∀ z, z ∈ H → ∀ θ θ',
      θ ∈ Set.uIcc (0 : ℝ) (2 * Real.pi) →
      θ' ∈ Set.uIcc (0 : ℝ) (2 * Real.pi) → |θ - θ'| < δ →
      |circle_density_integrand external K R M s θ z -
        circle_density_integrand external K R M s θ' z| < η)
    (hδpos : 0 < δ) (hspos : ∀ θ, 0 < M + s θ)
    (hHcompact : IsCompact H)
    (hscont : Continuous s)
    (hHcircle : ∀ z, z ∈ H → ‖z‖ < R)
    (hHullcircle : ∀ z, z ∈ external.pt1.filledHull K → ‖z‖ < R) :
    ∃ partition : CirclePartition R H,
      ∀ z, z ∈ H →
        |discrete_circle_potential external K R partition.points
            (partition.arcWeights M s) z -
          circle_density_potential external K R M s z| < η := by
  let L : ℝ := 2 * Real.pi / δ
  obtain ⟨N, hN⟩ := exists_nat_gt L
  have hNpos : 0 < N := by
    have hL : 0 < L := by dsimp [L]; positivity
    have hNr : 0 < (N : ℝ) := lt_trans hL hN
    exact_mod_cast hNr
  let left : Fin N → ℝ := fun i ↦
    2 * Real.pi * (i : ℝ) / (N : ℝ)
  let right : Fin N → ℝ := fun i ↦
    2 * Real.pi * ((i : ℝ) + 1) / (N : ℝ)
  let tag : Fin N → ℝ := fun i ↦ (left i + right i) / 2
  let points : Fin N → ℂ := fun i ↦ Complex.circleMap 0 R (tag i)
  let weights : ℝ → (ℝ → ℝ) → Fin N → ℝ≥0∞ := fun M s i ↦
    ENNReal.ofReal ((M + s (tag i)) / (N : ℝ))
  have hNreal : 0 < (N : ℝ) := by exact_mod_cast hNpos
  have hmesh : 2 * Real.pi / (N : ℝ) < δ := by
    apply (div_lt_iff₀ hNreal).2
    have := hN
    dsimp [L] at this
    have hmul : 2 * Real.pi < δ * (N : ℝ) := by
      simpa [mul_comm] using (div_lt_iff₀ hδpos).mp this
    nlinarith
  have hleftmem : ∀ i : Fin N, left i ∈ Set.uIcc (0 : ℝ) (2 * Real.pi) := by
    intro i
    rw [Set.uIcc_of_le Real.two_pi_pos.le]
    have hi_nat : i.1 < N := i.isLt
    have hi : (i : ℝ) < N := by exact_mod_cast hi_nat
    dsimp [left]
    constructor
    · positivity
    · apply (div_le_iff₀ hNreal).2
      nlinarith [Real.pi_pos]
  have hrightmem : ∀ i : Fin N, right i ∈ Set.uIcc (0 : ℝ) (2 * Real.pi) := by
    intro i
    rw [Set.uIcc_of_le Real.two_pi_pos.le]
    have hi_nat : i.1 + 1 ≤ N := Nat.succ_le_iff.2 i.isLt
    have hi : (i : ℝ) + 1 ≤ N := by exact_mod_cast hi_nat
    dsimp [right]
    constructor
    · positivity
    · apply (div_le_iff₀ hNreal).2
      nlinarith [Real.pi_pos]
  have htagmem : ∀ i : Fin N, tag i ∈ Set.uIcc (0 : ℝ) (2 * Real.pi) := by
    intro i
    rw [Set.uIcc_of_le Real.two_pi_pos.le]
    dsimp [tag]
    have hl : left i ∈ Set.Icc (0 : ℝ) (2 * Real.pi) := by
      simpa [Set.uIcc_of_le Real.two_pi_pos.le] using hleftmem i
    have hr : right i ∈ Set.Icc (0 : ℝ) (2 * Real.pi) := by
      simpa [Set.uIcc_of_le Real.two_pi_pos.le] using hrightmem i
    exact ⟨by positivity, by linarith [hl.2, hr.2]⟩
  have htagdist : ∀ i : Fin N, ∀ θ ∈ Set.uIcc (0 : ℝ) (2 * Real.pi),
      left i ≤ θ → θ ≤ right i → |θ - tag i| < δ := by
    intro i θ hθ hleftθ hθright
    have hlen : right i - left i = 2 * Real.pi / (N : ℝ) := by
      dsimp [left, right]
      field_simp
      ring
    have htagleft : left i ≤ tag i := by dsimp [tag]; linarith
    have htagright : tag i ≤ right i := by dsimp [tag]; linarith
    rw [abs_lt]
    constructor <;> linarith [hlen, hmesh]
  let partition : CirclePartition R H :=
    { card := N
      card_pos := hNpos
      points := points
      pole_on_circle := by
        intro i
        simp [points, norm_circleMap_zero, abs_of_pos hR]
      pole_exterior := by
        intro i hi
        have hnorm := hHcircle (points i) hi
        have heq : ‖points i‖ = R := by
          simp [points, norm_circleMap_zero, abs_of_pos hR]
        linarith
      arcWeights := weights
      arcWeights_positive := by
        intro M s hs i
        have hi : 0 < M + s (tag i) := hs _
        apply ENNReal.ofReal_pos.2
        exact div_pos hi hNreal
      arcWeights_finite := by
        intro M s i
        exact ENNReal.ofReal_ne_top
      arcWeights_sum_finite := by
        intro M s
        change (∑ i : Fin N, weights M s i) < ⊤
        exact (ENNReal.sum_lt_top).2 (by
          intro i hi
          exact ENNReal.ofReal_lt_top) }
  refine ⟨partition, ?_⟩
  intro z hz
  let f : ℝ → ℝ := fun θ ↦
    circle_density_integrand external K R M s θ z
  have hfcont : ContinuousOn f (Set.uIcc (0 : ℝ) (2 * Real.pi)) := by
    simpa [f] using circle_density_integrand_continuousOn external K H hK hcap R M s
      hR hHcircle hHullcircle hscont hz
  have hfint : IntervalIntegrable f volume 0 (2 * Real.pi) := by
    exact hfcont.intervalIntegrable
  have hsumint :
      ∑ i : Fin N, (∫ θ in left i..right i, f θ) =
        ∫ θ in (0 : ℝ)..(2 * Real.pi), f θ := by
    let endpoint : ℕ → ℝ := fun k ↦ 2 * Real.pi * (k : ℝ) / (N : ℝ)
    have hsum := intervalIntegral.sum_integral_adjacent_intervals
      (f := f) (μ := volume) (a := endpoint) (n := N) (by
        intro k hk
        have hk0 : 0 ≤ k := Nat.zero_le k
        have hkN : k + 1 ≤ N := by exact Nat.succ_le_of_lt hk
        have hkreal : (k : ℝ) < (N : ℝ) := by exact_mod_cast hk
        have hkNreal : (k : ℝ) + 1 ≤ (N : ℝ) := by exact_mod_cast hkN
        have hleft : endpoint k ∈ Set.uIcc (0 : ℝ) (2 * Real.pi) := by
          dsimp [endpoint]
          apply Set.mem_uIcc_of_le
          · positivity
          · apply (div_le_iff₀ hNreal).2
            nlinarith [Real.pi_pos, hkreal]
        have hright : endpoint (k + 1) ∈ Set.uIcc (0 : ℝ) (2 * Real.pi) := by
          dsimp [endpoint]
          apply Set.mem_uIcc_of_le
          · positivity
          · apply (div_le_iff₀ hNreal).2
            have hk1real : ((k + 1 : ℕ) : ℝ) ≤ (N : ℝ) := by exact_mod_cast hkN
            norm_num at hk1real ⊢
            nlinarith [Real.pi_pos, hk1real]
        apply hfint.mono_set
        intro x hx
        exact Set.uIcc_subset_uIcc hleft hright hx
      )
    have hlast : endpoint N = 2 * Real.pi := by
      dsimp [endpoint]
      field_simp [hNreal.ne']
    rw [hlast] at hsum
    have hsum' :
        ∑ i : Fin N, (∫ θ in endpoint (i : ℕ)..endpoint ((i : ℕ) + 1), f θ) =
          ∫ θ in endpoint 0..endpoint N, f θ := by
      rw [Fin.sum_univ_eq_sum_range
        (fun k : ℕ ↦ ∫ θ in endpoint k..endpoint (k + 1), f θ)]
      rw [hlast]
      exact hsum
    rw [hlast] at hsum'
    simpa [left, right, endpoint] using hsum'
  have hquad :
      discrete_circle_potential external K R points (weights M s) z =
        (2 * Real.pi)⁻¹ *
          (∑ i : Fin N, (∫ θ in left i..right i, f θ)) +
            ∑ i : Fin N, (2 * Real.pi)⁻¹ *
              (∫ θ in left i..right i, (f (tag i) - f θ)) := by
    have hrect : discrete_circle_potential external K R points (weights M s) z =
        ∑ i : Fin N, (2 * Real.pi)⁻¹ *
          (∫ θ in left i..right i, f (tag i)) := by
      dsimp [discrete_circle_potential, points]
      apply Finset.sum_congr rfl
      intro i hi
      dsimp [weights, f, tag, left, right]
      rw [intervalIntegral.integral_const]
      simp [ENNReal.toReal_ofReal, div_nonneg (le_of_lt (hspos _)) hNreal.le]
      field_simp [hNreal.ne']
      ring_nf
      unfold circle_density_integrand
      ring
    rw [hrect]
    rw [hsumint]
    have hsub (i : Fin N) :
        (∫ θ in left i..right i, (f (tag i) - f θ)) =
          (∫ θ in left i..right i, f (tag i)) -
            (∫ θ in left i..right i, f θ) := by
      apply intervalIntegral.integral_sub
      · exact intervalIntegrable_const
      · exact hfint.mono_set
          (Set.uIcc_subset_uIcc (hleftmem i) (hrightmem i))
    simp_rw [hsub]
    rw [← hsumint]
    simp_rw [mul_sub]
    rw [Finset.mul_sum]
    rw [← Finset.sum_add_distrib]
    ring
  have hpot : circle_density_potential external K R M s z =
      (2 * Real.pi)⁻¹ * (∫ θ in (0 : ℝ)..(2 * Real.pi), f θ) := by
    rw [circle_density_potential]
    rfl
  rw [hpot, hquad, ← hsumint]
  have herr : |∑ i : Fin N, (2 * Real.pi)⁻¹ *
      ∫ θ in left i..right i, (f (tag i) - f θ)| < η := by
    have heta : ∑ i : Fin N, (2 * Real.pi)⁻¹ *
        (∫ θ in left i..right i, η) = η := by
      have hlen : ∀ i : Fin N, right i - left i = 2 * Real.pi / (N : ℝ) := by
        intro i
        dsimp [left, right]
        field_simp [hNreal.ne']
        ring
      simp_rw [intervalIntegral.integral_const, hlen]
      simp [hNreal.ne']
      field_simp [hNreal.ne', Real.pi_pos.ne']
    have hstrict : ∀ i : Fin N,
        |∫ θ in left i..right i, (f (tag i) - f θ)| <
          ∫ θ in left i..right i, η := by
      intro i
      have hleftle : left i ≤ right i := by
        dsimp [left, right]
        apply (div_le_div_iff_of_pos_right hNreal).2
        nlinarith [Real.pi_pos]
      have hleftlt : left i < right i := by
        dsimp [left, right]
        apply (div_lt_div_iff_of_pos_right hNreal).2
        nlinarith [Real.pi_pos]
      have hIccsub : Set.Icc (left i) (right i) ⊆
          Set.uIcc (0 : ℝ) (2 * Real.pi) :=
        (Set.Icc_subset_uIcc).trans
          (Set.uIcc_subset_uIcc (hleftmem i) (hrightmem i))
      have hdiffcont : ContinuousOn
          (fun u ↦ |f (tag i) - f u|)
          (Set.Icc (left i) (right i)) :=
        (continuousOn_const.sub (hfcont.mono hIccsub)).abs
      have hdiffcontU : ContinuousOn
          (fun u ↦ |f (tag i) - f u|)
          (Set.uIcc (left i) (right i)) := by
        rw [Set.uIcc_of_le hleftle]
        exact hdiffcont
      calc
        |∫ θ in left i..right i, (f (tag i) - f θ)| ≤
            ∫ θ in left i..right i, |f (tag i) - f θ| :=
          intervalIntegral.abs_integral_le_integral_abs hleftle
        _ < ∫ θ in left i..right i, η := by
          refine intervalIntegral.integral_lt_integral_of_continuousOn_of_le_of_exists_lt
            (f := fun u ↦ |f (tag i) - f u|) (g := fun _ ↦ η)
            hleftlt hdiffcont continuousOn_const ?_ ?_
          · intro θ hθ
            have hglobal := Set.uIcc_subset_uIcc (hleftmem i) (hrightmem i)
              (Set.Icc_subset_uIcc ⟨hθ.1.le, hθ.2⟩)
            have hdist : |tag i - θ| < δ := by
              simpa [abs_sub_comm] using htagdist i θ hglobal hθ.1.le hθ.2
            exact le_of_lt (hδ z hz (tag i) θ (htagmem i) hglobal hdist)
          · refine ⟨left i, ⟨le_rfl, hleftle⟩, ?_⟩
            have hleftmem' : left i ∈ Set.uIcc (0 : ℝ) (2 * Real.pi) := hleftmem i
            have hdist : |tag i - left i| < δ := by
              simpa [abs_sub_comm] using
                htagdist i (left i) hleftmem' le_rfl hleftle
            exact hδ z hz (tag i) (left i) (htagmem i) hleftmem' hdist
    have hsumstrict :
        (∑ i : Fin N, (2 * Real.pi)⁻¹ *
          |∫ θ in left i..right i, (f (tag i) - f θ)|) <
        ∑ i : Fin N, (2 * Real.pi)⁻¹ *
          (∫ θ in left i..right i, η) := by
      apply Finset.sum_lt_sum
      · intro i hi
        exact le_of_lt (mul_lt_mul_of_pos_left (hstrict i)
          (by positivity))
      · let i₀ : Fin N := ⟨0, hNpos⟩
        exact ⟨i₀, Finset.mem_univ _, by
          exact mul_lt_mul_of_pos_left (hstrict i₀) (by positivity)⟩
    calc
      _ ≤ ∑ i : Fin N, (2 * Real.pi)⁻¹ *
          |∫ θ in left i..right i, (f (tag i) - f θ)| := by
        simpa [abs_mul, abs_of_pos (by positivity : 0 < (2 * Real.pi)⁻¹),
          abs_of_pos Real.pi_pos] using
          (Finset.abs_sum_le_sum_abs (s := (Finset.univ : Finset (Fin N)))
            (f := fun i : Fin N ↦ (2 * Real.pi)⁻¹ *
              ∫ θ in left i..right i, (f (tag i) - f θ)))
      _ < ∑ i : Fin N, (2 * Real.pi)⁻¹ *
          (∫ θ in left i..right i, η) := hsumstrict
      _ = η := heta
  convert herr using 1 <;> ring

theorem finite_uniform_partition_of_circle
    (external : CapacityOneExternalInputs) (K H : Set ℂ)
    (hK : IsCompact K) (hcap : external.pt1.capacity K = 1)
    (R : ℝ) (hR : 0 < R) (M : ℝ) (s : ℝ → ℝ) (η : ℝ)
    (δ : ℝ) (hδpos : 0 < δ) (hspos : ∀ θ, 0 < M + s θ)
    (hδ : ∀ z, z ∈ H → ∀ θ θ',
      θ ∈ Set.uIcc (0 : ℝ) (2 * Real.pi) →
      θ' ∈ Set.uIcc (0 : ℝ) (2 * Real.pi) → |θ - θ'| < δ →
      |circle_density_integrand external K R M s θ z -
        circle_density_integrand external K R M s θ' z| < η)
    (hHcompact : IsCompact H) (hscont : Continuous s)
    (hHcircle : ∀ z, z ∈ H → ‖z‖ < R)
    (hHullcircle : ∀ z, z ∈ external.pt1.filledHull K → ‖z‖ < R) :
    ∃ partition : CirclePartition R H,
      ∀ z, z ∈ H →
        |discrete_circle_potential external K R partition.points
            (partition.arcWeights M s) z -
          circle_density_potential external K R M s z| < η := by
  exact tagged_circle_partition_uniform_error external K H hK hcap R hR M s η δ
    hδ hδpos hspos hHcompact hscont hHcircle hHullcircle

theorem finite_partition_error
    {external : CapacityOneExternalInputs} {K H : Set ℂ}
    {P : Polynomial ℂ} {R M η : ℝ} {s : ℝ → ℝ}
    {partition : CirclePartition R H}
    (hmesh : ∀ z, z ∈ H →
      |discrete_circle_potential external K R partition.points
          (partition.arcWeights M s) z -
        circle_density_potential external K R M s z| < η)
    (hFourier : ∀ z, z ∈ H →
      circle_density_potential external K R M s z =
        centeredPolynomialPotentialExternal external K P z) :
    ∀ z, z ∈ H →
      |discrete_circle_potential external K R partition.points
          (partition.arcWeights M s) z -
        centeredPolynomialPotentialExternal external K P z| < η := by
  intro z hz
  simpa [hFourier z hz] using hmesh z hz

theorem finite_balayage_approximation_from_partition
    (external : CapacityOneExternalInputs) (K : Set ℂ)
    (P : Polynomial ℂ) (η R M : ℝ) (s : ℝ → ℝ) (hK : IsCompact K)
    (hcap : external.pt1.capacity K = 1)
    {m : ℕ} (poles : Fin m → ℂ) (weights : Fin m → ℝ≥0∞)
    (hpartition : CirclePartitionData external K
      (external.pt1.filledHull K) P R M s η poles weights) :
    ∀ z, z ∈ external.pt1.filledHull K \ (⋃ i : Fin m,
      Classical.choose (external.pt2.balayagePotential_qe external.pt1 K hK hcap
        (poles i) (hpartition.pole_exterior i))) →
      |logPotential
          (Measure.sum (fun i ↦ weights i •
            external.pt2.harmonicMeasure K (poles i))) z -
        centeredPolynomialPotentialExternal external K P z| < η := by
  intro z hz
  have hsum : logPotential
        (Measure.sum (fun i ↦ weights i •
          external.pt2.harmonicMeasure K (poles i))) z =
      discrete_circle_potential external K R poles weights z := by
    have hq : ∀ i, logPotential
        (external.pt2.harmonicMeasure K (poles i)) z =
          Real.log ‖z - poles i‖ - external.pt1.greenFunction K (poles i) := by
      intro i
      exact (Classical.choose_spec
        (external.pt2.balayagePotential_qe external.pt1 K hK hcap (poles i)
          (hpartition.pole_exterior i))).2 z (by
            refine ⟨hz.1, ?_⟩
            intro hzi
            exact hz.2 (Set.mem_iUnion.mpr ⟨i, hzi⟩))
    let f : ℂ → ℝ := fun w ↦ Real.log ‖z - w‖
    have hi : ∀ i : Fin m, Integrable f
        (weights i • external.pt2.harmonicMeasure K (poles i)) := by
      intro i
      exact (integrable_smul_measure (hpartition.weights_positive i).ne'
        (hpartition.weights_finite i)).2
        (external.pt2.balayagePotential_qe_integrable external.pt1 K hK hcap
          (poles i) (hpartition.pole_exterior i) z (by
            refine ⟨hz.1, ?_⟩
            intro hzi
            exact hz.2 (Set.mem_iUnion.mpr ⟨i, hzi⟩)))
    have hsumint : Integrable f
        (Measure.sum (fun i ↦ weights i •
          external.pt2.harmonicMeasure K (poles i))) := by
      rw [Measure.sum_fintype]
      exact integrable_finsetSum_measure.2 (fun i _ ↦ hi i)
    rw [logPotential_eq_integral, Measure.sum_fintype]
    rw [integral_finsetSum_measure (fun i _ ↦ hi i)]
    simp_rw [integral_smul_measure]
    have hqi : ∀ i, ∫ w, f w ∂external.pt2.harmonicMeasure K (poles i) =
        Real.log ‖z - poles i‖ - external.pt1.greenFunction K (poles i) := by
      intro i
      simpa [f, logPotential_eq_integral] using hq i
    simp_rw [hqi]
    change (∑ i, (weights i).toReal *
        (Real.log ‖z - poles i‖ - external.pt1.greenFunction K (poles i))) =
      discrete_circle_potential external K R poles weights z
    rfl
  have hmesh := hpartition.mesh_error z hz.1
  rw [hsum]
  exact hmesh

theorem finite_pt2_potential_sum_eq_discrete
    (external : CapacityOneExternalInputs) (K : Set ℂ)
    (P : Polynomial ℂ) (R : ℝ) {m : ℕ}
    (poles : Fin m → ℂ) (weights : Fin m → ℝ≥0∞)
    (hK : IsCompact K) (hcap : external.pt1.capacity K = 1)
    (hpoles : ∀ i, poles i ∉ external.pt1.filledHull K)
    (hweights : ∀ i, weights i ≠ ⊤)
    (z : ℂ)
    (hz : z ∈ external.pt1.filledHull K \ (⋃ i : Fin m, Classical.choose
      (external.pt2.balayagePotential_qe external.pt1 K hK hcap (poles i)
        (hpoles i)))) :
    logPotential
        (Measure.sum (fun i ↦ weights i •
          external.pt2.harmonicMeasure K (poles i))) z =
      discrete_circle_potential external K R poles weights z := by
  have hq : ∀ i, logPotential
      (external.pt2.harmonicMeasure K (poles i)) z =
        Real.log ‖z - poles i‖ - external.pt1.greenFunction K (poles i) := by
    intro i
    exact (Classical.choose_spec
      (external.pt2.balayagePotential_qe external.pt1 K hK hcap (poles i)
        (hpoles i))).2 z (by
          refine ⟨hz.1, ?_⟩
          intro hzi
          exact hz.2 (Set.mem_iUnion.mpr ⟨i, hzi⟩))
  let f : ℂ → ℝ := fun w ↦ Real.log ‖z - w‖
  have hi : ∀ i : Fin m, Integrable f
      (weights i • external.pt2.harmonicMeasure K (poles i)) := by
    intro i
    by_cases hi0 : weights i = 0
    · simp [hi0]
    · exact (integrable_smul_measure hi0 (hweights i)).2
        (external.pt2.balayagePotential_qe_integrable external.pt1 K hK hcap
          (poles i) (hpoles i) z (by
            refine ⟨hz.1, ?_⟩
            intro hzi
            exact hz.2 (Set.mem_iUnion.mpr ⟨i, hzi⟩)))
  have hsumint : Integrable f
      (Measure.sum (fun i ↦ weights i •
        external.pt2.harmonicMeasure K (poles i))) := by
    rw [Measure.sum_fintype]
    exact integrable_finsetSum_measure.2 (fun i _ ↦ hi i)
  rw [logPotential_eq_integral, Measure.sum_fintype]
  rw [integral_finsetSum_measure (fun i _ ↦ hi i)]
  simp_rw [integral_smul_measure]
  have hqi : ∀ i, ∫ w, f w ∂external.pt2.harmonicMeasure K (poles i) =
      Real.log ‖z - poles i‖ - external.pt1.greenFunction K (poles i) := by
    intro i
    simpa [f, logPotential_eq_integral] using hq i
  simp_rw [hqi]
  change (∑ i, (weights i).toReal *
      (Real.log ‖z - poles i‖ - external.pt1.greenFunction K (poles i))) =
    discrete_circle_potential external K R poles weights z
  rfl

theorem finite_uniform_circle_partition
    (external : CapacityOneExternalInputs) (K H : Set ℂ)
    (hK : IsCompact K) (hcap : external.pt1.capacity K = 1)
    (P : Polynomial ℂ) (R : ℝ) (hR : 0 < R) (M : ℝ) (s : ℝ → ℝ)
    (hspos : ∀ θ, 0 < M + s θ)
    (hscont : Continuous s)
    (hFourier : ∀ z, z ∈ H →
      circle_density_potential external K R M s z =
        centeredPolynomialPotentialExternal external K P z)
    (hHcompact : IsCompact H)
    (hHcircle : ∀ z, z ∈ H → ‖z‖ < R)
    (hHullcircle : ∀ z, z ∈ external.pt1.filledHull K → ‖z‖ < R)
    (η : ℝ) (hη : 0 < η) :
    ∃ m : ℕ, 0 < m ∧ ∃ poles : Fin m → ℂ,
      ∃ weights : Fin m → ℝ≥0∞,
        CirclePartitionData external K H P R M s η poles weights ∧
        ∀ z, z ∈ H →
          |discrete_circle_potential external K R poles weights z -
            centeredPolynomialPotentialExternal external K P z| < η := by
  obtain ⟨δ, hδpos, hδ⟩ := uniform_continuity_on_compact_circle_kernel
    external K H hK hcap R M s hR hHcompact η hη hspos hscont
      (by intro z hz; exact hHcircle z hz) hHullcircle
  obtain ⟨partition, hmesh⟩ :=
    finite_uniform_partition_of_circle external K H hK hcap R hR M s η δ hδpos hspos hδ
      hHcompact hscont hHcircle hHullcircle
  let poles := partition.points
  let weights := partition.arcWeights M s
  have hweights := positive_finite_partition_weights partition M s hspos
  have happrox := finite_partition_error (partition := partition) hmesh hFourier
  refine ⟨partition.card, partition.card_pos, poles, weights,
    { card_pos := partition.card_pos
      pole_on_circle := partition.pole_on_circle
      pole_exterior := partition.pole_exterior
      weights_positive := hweights.positive
      weights_finite := hweights.finite
      weights_sum_finite := hweights.sum_finite
      mesh_error := happrox }, ?_⟩
  exact by simpa using happrox

/-! ## Root-stage helper bodies -/

noncomputable def target_potential (μ : Measure ℂ) (z : ℂ) : ℝ :=
  logPotential μ z

noncomputable def empirical_root_log {n : ℕ} (roots : Fin n → ℂ)
    (z : ℂ) : ℝ :=
  (n : ℝ)⁻¹ * rootLogSum roots z

noncomputable def empirical_root_lp_average
    (R : ℝ) {n : ℕ} (roots : Fin n → ℂ) :=
  (n : ℝ)⁻¹ •
    (memLp_rootLogSum_restrict R roots).toLp (rootLogSum roots)

noncomputable def target_lp_average
    (R : ℝ) (hR : 0 ≤ R) (τ μ : Measure ℂ) :=
  (τ Set.univ).toReal •
    ∫ a, (memLp_logKernelLp R hR a).toLp
      (fun z ↦ Real.log ‖z - a‖) ∂μ

noncomputable def scaled_empirical_root_lp_average
    (τ : Measure ℂ) (R : ℝ) {n : ℕ} (roots : Fin n → ℂ) :=
  (τ Set.univ).toReal • empirical_root_lp_average R roots

theorem scale_empirical_prefix_error
    (τ : Measure ℂ) (hτfinite : τ Set.univ < ⊤)
    (hτnonzero : τ Set.univ ≠ 0) (R : ℝ) (hR : 0 ≤ R) (μ : Measure ℂ)
    {n : ℕ} (roots : Fin n → ℂ) (δ : ℝ) (hδ : 0 < δ)
    (hprefix : dist (empirical_root_lp_average R roots)
      (∫ a, (memLp_logKernelLp R hR a).toLp
        (fun z ↦ Real.log ‖z - a‖) ∂μ) <
      δ / (τ Set.univ).toReal) :
    dist (scaled_empirical_root_lp_average τ R roots)
      (target_lp_average R hR τ μ) < δ := by
  have hmasspos : 0 < (τ Set.univ).toReal :=
    ENNReal.toReal_pos hτnonzero hτfinite.ne
  have hscaled : (τ Set.univ).toReal *
      dist (empirical_root_lp_average R roots)
        (∫ a, (memLp_logKernelLp R hR a).toLp
          (fun z ↦ Real.log ‖z - a‖) ∂μ) < δ := by
    simpa [mul_comm] using (lt_div_iff₀ hmasspos).mp hprefix
  rw [scaled_empirical_root_lp_average, target_lp_average]
  have hdist := dist_smul_le (τ Set.univ).toReal
    (empirical_root_lp_average R roots)
    (∫ a, (memLp_logKernelLp R hR a).toLp
      (fun z ↦ Real.log ‖z - a‖) ∂μ)
  exact lt_of_le_of_lt (by
    simpa [Real.norm_eq_abs, abs_of_pos hmasspos, mul_comm] using hdist) hscaled

theorem measurable_logPotential_of_finite_measure
    (ν : Measure ℂ) (hνfinite : ν Set.univ < ⊤) :
    Measurable (logPotential ν) := by
  letI : IsFiniteMeasure ν := ⟨hνfinite⟩
  have hkernel : Measurable (fun p : ℂ × ℂ ↦
      Real.log ‖p.1 - p.2‖) := by
    exact Real.measurable_log.comp
      (measurable_norm.comp (measurable_fst.sub measurable_snd))
  have hstrong : StronglyMeasurable (fun p : ℂ × ℂ ↦
      Real.log ‖p.1 - p.2‖) := hkernel.stronglyMeasurable
  have hint : StronglyMeasurable (fun z : ℂ ↦
      ∫ w, Real.log ‖z - w‖ ∂ν) := by
    simpa [Function.uncurry] using hstrong.integral_prod_right
  change Measurable (fun z : ℂ ↦ ∫ w, Real.log ‖z - w‖ ∂ν)
  exact hint.measurable

theorem exists_measureReal_iInter_lt_of_measure_lt_top
    (S : ℕ → Set ℂ) (hSmeas : ∀ m, MeasurableSet (S m))
    (hSanti : Antitone S) (hSfinite : volume (S 0) < ⊤)
    (ρ : ℝ) (hρ : 0 < ρ)
    (hinter : volume.real (⋂ m, S m) < ρ) :
    ∃ m : ℕ, volume.real (S m) < ρ := by
  have hlim : Filter.Tendsto (fun m ↦ volume (S m)) Filter.atTop
      (𝓝 (volume (⋂ m, S m))) :=
    tendsto_measure_iInter_atTop
      (fun m ↦ (hSmeas m).nullMeasurableSet) hSanti
      ⟨0, ne_of_lt hSfinite⟩
  have hIfinite : volume (⋂ m, S m) < ⊤ :=
    lt_of_le_of_lt (measure_mono (Set.iInter_subset S 0)) hSfinite
  have hIlt : volume (⋂ m, S m) < ENNReal.ofReal ρ := by
    rw [ENNReal.lt_ofReal_iff_toReal_lt hIfinite.ne]
    exact hinter
  obtain ⟨m, hm⟩ := (hlim.eventually (Iio_mem_nhds hIlt)).exists
  refine ⟨m, ?_⟩
  have hSmfinite : volume (S m) < ⊤ :=
    lt_of_le_of_lt (measure_mono (hSanti (Nat.zero_le m))) hSfinite
  apply (ENNReal.lt_ofReal_iff_toReal_lt ?_).1 hm
  exact hSmfinite.ne

theorem exists_integer_sublevel_index
    (H : Set ℂ) (U : ℂ → ℝ) (E : Set ℂ)
    (ρ : ℝ)
    (hE : E = {z : ℂ | z ∈ H ∧ U z ≤ 0})
    (hHmeas : MeasurableSet H) (hUmeas : Measurable U)
    (hHfinite : volume H < ⊤) (hEarea : volume.real E < ρ)
    (hρ : 0 < ρ) :
    ∃ m : ℕ, 0 < m ∧ volume.real {z : ℂ |
      z ∈ H ∧ (m : ℝ) * U z ≤ 1} < ρ := by
  let S : ℕ → Set ℂ := fun m ↦
    {z : ℂ | z ∈ H ∧ (m : ℝ) * U z ≤ 1}
  have hmono : Antitone S := by
    intro m n hmn z hz
    refine ⟨hz.1, ?_⟩
    have hmnonneg : 0 ≤ (m : ℝ) := Nat.cast_nonneg m
    have hU : U z ≤ 0 ∨ 0 < U z := le_or_gt (U z) 0
    rcases hU with hU | hU
    · nlinarith [hz.2]
    · have hcast : (m : ℝ) ≤ (n : ℝ) := by exact_mod_cast hmn
      nlinarith [hz.2, hU]
  have hinter : (⋂ m : ℕ, S m) ⊆ E := by
    intro z hz
    rw [hE]
    refine ⟨(Set.mem_iInter.mp hz 1).1, ?_⟩
    by_contra hnot
    have hUpos : 0 < U z := lt_of_not_ge hnot
    obtain ⟨m, hm⟩ := exists_nat_gt (U z)⁻¹
    have hmul := mul_lt_mul_of_pos_right hm hUpos
    have hbad : 1 < (m : ℝ) * U z := by
      simpa [inv_mul_cancel₀ hUpos.ne'] using hmul
    exact (not_lt_of_ge (Set.mem_iInter.mp hz m).2) hbad
  have hinterarea : volume.real (⋂ m : ℕ, S m) < ρ :=
    have hEsub : E ⊆ H := by
      rw [hE]
      intro z hz
      exact hz.1
    have hEfinite : volume E < ⊤ :=
      lt_of_le_of_lt (measure_mono hEsub) hHfinite
    lt_of_le_of_lt (measureReal_mono hinter hEfinite.ne) hEarea
  have hSmeas : ∀ m, MeasurableSet (S m) := by
    intro m
    exact hHmeas.inter (measurableSet_le
      (measurable_const.mul hUmeas) measurable_const)
  have hS0finite : volume (S 0) < ⊤ := by
    apply lt_of_le_of_lt (measure_mono ?_) hHfinite
    intro z hz
    exact hz.1
  obtain ⟨m, hm⟩ := exists_measureReal_iInter_lt_of_measure_lt_top
    S hSmeas hmono hS0finite ρ hρ hinterarea
  refine ⟨max m 1, by positivity, ?_⟩
  have hSmfinite : volume (S m) < ⊤ := by
    apply lt_of_le_of_lt (measure_mono ?_) hHfinite
    intro z hz
    exact hz.1
  exact lt_of_le_of_lt
    (measureReal_mono (hmono (le_max_left m 1)) hSmfinite.ne) hm

theorem choose_positive_sublevel_margin
    (external : CapacityOneExternalInputs) (K : Set ℂ)
    (hK : IsCompact K) (ε : ℝ)
    (positive : PositivePotentialWitnessExternal external K ε)
    (hε : 0 < ε) :
    ∃ m : ℕ, 0 < m ∧
      volume.real {z : ℂ | z ∈ external.pt1.filledHull K ∧
        (m : ℝ) * logPotential positive.measure z ≤ 1} < 2 * ε := by
  let E : Set ℂ := {z : ℂ | z ∈ external.pt1.filledHull K ∧
    logPotential positive.measure z ≤ 0}
  have hE : volume.real E < ε := positive.small_nonpositive_set
  have hfinite : volume (external.pt1.filledHull K) < ⊤ :=
    finite_measure_compact external.pt1.filledHull K
      (external.pt1.filledHull_isCompact K hK)
  obtain ⟨m, hmpos, hmarea⟩ :=
    exists_integer_sublevel_index (external.pt1.filledHull K)
      (fun z ↦ logPotential positive.measure z) E (2 * ε) rfl
      (external.pt1.filledHull_isCompact K hK).measurableSet
      (measurable_logPotential_of_finite_measure positive.measure
        positive.finite_mass)
      hfinite (lt_trans hE (by linarith)) (by linarith)
  exact ⟨m, hmpos, by simpa [E] using hmarea⟩

theorem equilibrium_buffer_sublevel_control
    (external : CapacityOneExternalInputs) (K : Set ℂ) (ν : Measure ℂ)
    (hK : IsCompact K) (hcap : external.pt1.capacity K = 1)
    (m : ℕ) (hmpos : 0 < m) (B : ℝ) (hB : 0 < B)
    (ρ : ℝ) (hρ : 0 < ρ)
    (Nν : Set ℂ) (hNνzero : volume Nν = 0)
    (hνintegrable : ∀ z, z ∈ external.pt1.filledHull K \ Nν →
      Integrable (fun w : ℂ ↦ Real.log ‖z - w‖) ν)
    (hmargin : volume.real {z : ℂ |
      z ∈ external.pt1.filledHull K ∧
        (m : ℝ) * logPotential ν z ≤ 1} < ρ) :
    volume.real {z : ℂ |
      z ∈ external.pt1.filledHull K ∧
        logPotential ((m : ℝ≥0∞) • ν + ENNReal.ofReal B •
          external.pt1.equilibriumMeasure K) z ≤ 1} < ρ := by
  let N₀ : Set ℂ := Classical.choose
    (external.pt1.equilibriumPotential_filledHull_qe K hK hcap)
  have hNpolar : external.pt3.isPolar N₀ :=
    (Classical.choose_spec
      (external.pt1.equilibriumPotential_filledHull_qe K hK hcap)).1
  have hNpot : ∀ z, z ∈ external.pt1.filledHull K \ N₀ →
      logPotential (external.pt1.equilibriumMeasure K) z = 0 :=
    (Classical.choose_spec
      (external.pt1.equilibriumPotential_filledHull_qe K hK hcap)).2
  let N : Set ℂ := N₀ ∪ Nν
  have hN₀zero : volume N₀ = 0 :=
    polar_area_zero_real external.pt3 N₀ hNpolar
  have hNzero : volume N = 0 := by
    exact measure_union_null hN₀zero hNνzero
  have hNreal : volume.real N = 0 := by
    simp [measureReal_def, hNzero]
  have hpointwise : ∀ z, z ∈ external.pt1.filledHull K \ N →
      logPotential ((m : ℝ≥0∞) • ν + ENNReal.ofReal B •
        external.pt1.equilibriumMeasure K) z =
        (m : ℝ) * logPotential ν z := by
    intro z hz
    have hz₀ : z ∉ N₀ := by
      intro h
      exact hz.2 (Or.inl h)
    have hzν : z ∉ Nν := by
      intro h
      exact hz.2 (Or.inr h)
    rw [logPotential_eq_integral]
    have hνint := hνintegrable z ⟨hz.1, hzν⟩
    have hωint := external.pt1.equilibriumPotential_filledHull_qe_integrable
      K hK hcap z ⟨hz.1, hz₀⟩
    rw [integral_add_measure (hνint.smul_measure (by simp))
      (hωint.smul_measure ENNReal.ofReal_ne_top),
      integral_smul_measure, integral_smul_measure]
    change (m : ℝ) * logPotential ν z +
      (ENNReal.ofReal B).toReal *
        logPotential (external.pt1.equilibriumMeasure K) z =
      (m : ℝ) * logPotential ν z
    rw [hNpot z ⟨hz.1, hz₀⟩]
    simp [hB]
  have hsubset :
      {z : ℂ | z ∈ external.pt1.filledHull K ∧
        logPotential ((m : ℝ≥0∞) • ν + ENNReal.ofReal B •
          external.pt1.equilibriumMeasure K) z ≤ 1} ⊆
      {z : ℂ | z ∈ external.pt1.filledHull K ∧
        (m : ℝ) * logPotential ν z ≤ 1} ∪ N := by
    intro z hz
    by_cases hzN : z ∈ N
    · exact Or.inr hzN
    left
    refine ⟨hz.1, ?_⟩
    rw [← hpointwise z ⟨hz.1, hzN⟩]
    exact hz.2
  calc
    volume.real {z : ℂ | z ∈ external.pt1.filledHull K ∧
        logPotential ((m : ℝ≥0∞) • ν + ENNReal.ofReal B •
          external.pt1.equilibriumMeasure K) z ≤ 1} ≤
      volume.real ({z : ℂ | z ∈ external.pt1.filledHull K ∧
        (m : ℝ) * logPotential ν z ≤ 1} ∪ N) :=
      measureReal_mono hsubset (by
        have hHfinite := finite_measure_compact external.pt1.filledHull K
          (external.pt1.filledHull_isCompact K hK)
        have hNfinite : volume N < ⊤ := by simp [hNzero]
        have hAfinite : volume {z : ℂ |
            z ∈ external.pt1.filledHull K ∧
              (m : ℝ) * logPotential ν z ≤ 1} < ⊤ :=
          lt_of_le_of_lt (measure_mono (by
            intro z hz
            exact hz.1)) hHfinite
        have hunion : volume ({z : ℂ |
            z ∈ external.pt1.filledHull K ∧
              (m : ℝ) * logPotential ν z ≤ 1} ∪ N) < ⊤ := by
          exact lt_of_le_of_lt (measure_union_le _ _)
            (by simpa [hNzero] using hAfinite)
        exact hunion.ne)
    _ ≤ volume.real {z : ℂ | z ∈ external.pt1.filledHull K ∧
        (m : ℝ) * logPotential ν z ≤ 1} + volume.real N :=
      measureReal_union_le _ _
    _ = volume.real {z : ℂ | z ∈ external.pt1.filledHull K ∧
        (m : ℝ) * logPotential ν z ≤ 1} := by rw [hNreal, add_zero]
    _ < ρ := hmargin

theorem integrable_logKernel_of_compact_support_at_exterior
    (ν : Measure ℂ) (K : Set ℂ) (hK : IsCompact K)
    (hνfinite : ν Set.univ < ⊤) (hνsupported : ν Kᶜ = 0)
    (z : ℂ) (hz : z ∉ K) :
    Integrable (fun w : ℂ ↦ Real.log ‖z - w‖) ν := by
  letI : IsFiniteMeasure ν := ⟨hνfinite⟩
  have hcont : ContinuousOn (fun w : ℂ ↦ Real.log ‖z - w‖) K := by
    apply ContinuousOn.log
      ((continuous_const.sub continuous_id).norm.continuousOn)
    intro w hw
    exact norm_ne_zero_iff.mpr (sub_ne_zero.mpr (by
      intro hzw
      exact hz (hzw ▸ hw)))
  have hKint : IntegrableOn (fun w : ℂ ↦ Real.log ‖z - w‖) K ν :=
    hcont.integrableOn_compact hK
  have hKae : ∀ᵐ w ∂ν, w ∈ K := by
    apply ae_iff.2
    exact hνsupported
  have hrestrict : ν.restrict K = ν :=
    Measure.restrict_eq_self_of_ae_mem hKae
  rw [← hrestrict]
  exact hKint

theorem logPotential_add_smul_on_exterior
    (external : CapacityOneExternalInputs) (K : Set ℂ) (ν : Measure ℂ)
    (z : ℂ) (hz : z ∉ external.pt1.filledHull K)
    (hK : IsCompact K) (hcap : external.pt1.capacity K = 1)
    (hνfinite : ν Set.univ < ⊤)
    (hνnonzero : ν Set.univ ≠ 0) (hνsupported : ν Kᶜ = 0)
    {m : ℕ} {B : ℝ} (hB : 0 ≤ B) :
    logPotential ((m : ℝ≥0∞) • ν + ENNReal.ofReal B •
      external.pt1.equilibriumMeasure K) z =
      (m : ℝ) * logPotential ν z + B * external.pt1.greenFunction K z := by
  have hzdomain : z ∈ external.pt1.greenDomain K := by
    rw [external.pt1.greenDomain_eq_filledHull_compl]
    exact hz
  have hνint := integrable_logKernel_of_compact_support_at_exterior ν K hK
    hνfinite hνsupported z (by
      exact fun hzK ↦ hz (external.pt1.subset_filledHull K hzK))
  have hωint := integrable_logKernel_of_compact_support_at_exterior
    (external.pt1.equilibriumMeasure K) K hK (by
      rw [(external.pt1.equilibriumMeasure_isProbability K hK hcap).measure_univ]
      simp)
      (external.pt1.equilibriumMeasure_supportedOnK K hK hcap) z
      (by exact fun hzK ↦ hz (external.pt1.subset_filledHull K hzK))
  rw [logPotential_eq_integral,
    integral_add_measure (hνint.smul_measure (by simp))
      (hωint.smul_measure ENNReal.ofReal_ne_top),
    integral_smul_measure, integral_smul_measure]
  change (m : ℝ) * logPotential ν z +
      (ENNReal.ofReal B).toReal *
        logPotential (external.pt1.equilibriumMeasure K) z = _
  rw [external.pt1.equilibriumPotential_eq_green K hK hcap z hzdomain]
  simp [ENNReal.toReal_natCast, ENNReal.toReal_ofReal, hB]

theorem measureReal_union_lt_from_bounds
    (a b ε : ℝ) (ha : a < ε / 2) (hb : b < ε / 2) :
    a + b < ε := by
  linarith

theorem choose_buffer_mass
    (α T : ℝ) (hαpos : 0 < α) (hTpos : 0 < T)
    (m : ℕ) (hmpos : 0 < m) :
    ∃ B : ℝ, 0 < B ∧ T < B * α ∧ 1 < B * α := by
  let B : ℝ := max (T / α) (1 / α) + 1
  have hBpos : 0 < B := by
    dsimp [B]
    have : 0 ≤ max (T / α) (1 / α) := by positivity
    linarith
  have hBα : T < B * α := by
    dsimp [B]
    have hmax : T / α ≤ max (T / α) (1 / α) := le_max_left _ _
    have hαinv : 0 < α := hαpos
    have hmul : T ≤ max (T / α) (1 / α) * α := by
      exact (div_le_iff₀ hαpos).mp (by simpa [mul_comm] using hmax)
    nlinarith
  have hone : 1 < B * α := by
    dsimp [B]
    have hmax : 1 / α ≤ max (T / α) (1 / α) := le_max_right _ _
    have hmul : 1 ≤ max (T / α) (1 / α) * α := by
      exact (div_le_iff₀ hαpos).mp (by simpa [mul_comm] using hmax)
    nlinarith
  exact ⟨B, hBpos, hBα, hone⟩

theorem exists_small_positive_complement_sublevel
    (H : Set ℂ) (u : ℂ → ℝ) (R δ : ℝ)
    (hHmeas : MeasurableSet H) (humeas : Measurable u)
    (hupos : ∀ z, z ∉ H → 0 < u z)
    (hR : 0 < R) (hδ : 0 < δ) :
    ∃ α : ℝ, 0 < α ∧
      volume.real {z : ℂ | z ∈ Metric.closedBall 0 R \ H ∧
        u z < 2 * α} < δ := by
  classical
  let S : ℕ → Set ℂ := fun n ↦
    {z : ℂ | z ∈ Metric.closedBall 0 R \ H ∧
      u z < 2 / (n + 1 : ℝ)}
  have hSmeas : ∀ n, MeasurableSet (S n) := by
    intro n
    exact ((Metric.isClosed_closedBall : IsClosed (Metric.closedBall (0 : ℂ) R)).measurableSet.diff hHmeas).inter
      (measurableSet_lt humeas measurable_const)
  have hSanti : Antitone S := by
    intro m n hmn z hz
    refine ⟨hz.1, ?_⟩
    have hcast : (m : ℝ) + 1 ≤ (n : ℝ) + 1 := by
      exact_mod_cast Nat.add_le_add_right hmn 1
    have hdenm : 0 < (m : ℝ) + 1 := by positivity
    have hdenn : 0 < (n : ℝ) + 1 := by positivity
    have hfrac : 2 / ((n : ℝ) + 1) ≤ 2 / ((m : ℝ) + 1) := by
      apply (div_le_div_iff₀ hdenn hdenm).2
      nlinarith
    exact lt_of_lt_of_le hz.2 hfrac
  have hSempty : (⋂ n, S n) = ∅ := by
    ext z
    constructor
    · intro hz
      have hznotH : z ∉ H := (Set.mem_iInter.mp hz 0).1.2
      have huz : 0 < u z := hupos z hznotH
      obtain ⟨n, hn⟩ := exists_nat_gt (2 / u z)
      have hdenn : 0 < (n : ℝ) + 1 := by positivity
      have htwo : 2 < ((n : ℝ) + 1) * u z := by
        have hn' : 2 < (n : ℝ) * u z :=
          (div_lt_iff₀ huz).mp (by exact_mod_cast hn)
        nlinarith
      have hlt : 2 / ((n : ℝ) + 1) < u z :=
        (div_lt_iff₀ hdenn).2 (by simpa [mul_comm] using htwo)
      exact (not_lt_of_ge (le_of_lt (Set.mem_iInter.mp hz n).2)) hlt
    · simp
  have hSfinite : volume (S 0) < ⊤ := by
    apply lt_of_le_of_lt (measure_mono (by
      intro z hz
      exact hz.1.1))
    exact measure_closedBall_lt_top
  have hSarea : volume.real (⋂ n, S n) < δ := by
    simpa [hSempty] using hδ
  obtain ⟨n, hn⟩ := exists_measureReal_iInter_lt_of_measure_lt_top
    S hSmeas hSanti hSfinite δ hδ hSarea
  refine ⟨1 / (n + 1 : ℝ), by positivity, ?_⟩
  simpa [S, div_eq_mul_inv] using hn

theorem green_exterior_small_sublevel
    (external : CapacityOneExternalInputs) (K : Set ℂ)
    (hK : IsCompact K) (hcap : external.pt1.capacity K = 1)
    (R : ℝ) (hR : 0 < R)
    (δ : ℝ) (hδ : 0 < δ) :
    ∃ α : ℝ, 0 < α ∧
      volume.real {z : ℂ | z ∈ Metric.closedBall 0 R \
        external.pt1.filledHull K ∧
        external.pt1.greenFunction K z < 2 * α} < δ := by
  classical
  let H : Set ℂ := external.pt1.filledHull K
  let g : ℂ → ℝ := Hᶜ.piecewise (external.pt1.greenFunction K) 0
  have hHmeas : MeasurableSet H :=
    (external.pt1.filledHull_isCompact K hK).measurableSet
  have hgmeas : Measurable g := by
    exact (external.pt1.greenFunction_continuousOn_compl K hK hcap).measurable_piecewise
      continuous_zero.continuousOn hHmeas.compl
  have hgpos : ∀ z, z ∉ H → 0 < g z := by
    intro z hz
    simp [g, hz, external.pt1.greenFunction_pos_on_compl K hK hcap z hz]
  obtain ⟨α, hα, hαarea⟩ := exists_small_positive_complement_sublevel H g R δ
    hHmeas hgmeas hgpos hR hδ
  refine ⟨α, hα, ?_⟩
  have hset : {z : ℂ | z ∈ Metric.closedBall 0 R \ H ∧ g z < 2 * α} =
      {z : ℂ | z ∈ Metric.closedBall 0 R \ H ∧
        external.pt1.greenFunction K z < 2 * α} := by
    ext z
    by_cases hzH : z ∈ H <;> simp [g, H, hzH]
  rw [← hset]
  exact hαarea

theorem continuous_logKernelL1Norm_restrict_pre
    (R : ℝ) (hR : 0 ≤ R) :
    Continuous (fun a : ℂ ↦
      ∫ z, |Real.log ‖z - a‖|
        ∂(volume.restrict (Metric.closedBall (0 : ℂ) R))) := by
  have hnorm_eq : ∀ a : ℂ,
      (∫ z, |Real.log ‖z - a‖|
        ∂(volume.restrict (Metric.closedBall (0 : ℂ) R))) =
      ‖(memLp_logKernelLp R hR a).toLp
        (fun z : ℂ ↦ Real.log ‖z - a‖)‖ := by
    intro a
    rw [Lp.norm_toLp, eLpNorm_one_eq_lintegral_enorm]
    rw [← ofReal_integral_norm_eq_lintegral_enorm]
    · have hnonneg : 0 ≤ ∫ z in Metric.closedBall (0 : ℂ) R,
          |Real.log ‖z - a‖| := integral_nonneg fun _ ↦ abs_nonneg _
      exact (ENNReal.toReal_ofReal hnonneg).symm
    · exact (locallyIntegrable_log_norm_sub a).integrableOn_isCompact
        (isCompact_closedBall (0 : ℂ) R)
  rw [continuous_iff_continuousAt]
  intro a
  have hcont : ContinuousAt (fun a : ℂ ↦
      (memLp_logKernelLp R hR a).toLp
        (fun z ↦ Real.log ‖z - a‖)) a :=
    (continuous_logKernelLp R hR).continuousAt
  have hnorm := hcont.norm
  have heq : (fun x : ℂ ↦ ∫ z in Metric.closedBall (0 : ℂ) R,
      |Real.log ‖z - x‖|) =
      (fun x : ℂ ↦ ‖(memLp_logKernelLp R hR x).toLp
        (fun z ↦ Real.log ‖z - x‖)‖) := funext hnorm_eq
  rw [heq]
  exact hnorm

theorem integrable_logPotential_on_closedBall_of_compact_support
    (ν : Measure ℂ) (K : Set ℂ) (hK : IsCompact K)
    (hνfinite : ν Set.univ < ⊤) (hνsupported : ν Kᶜ = 0)
    (R : ℝ) (hR : 0 ≤ R) :
    Integrable (logPotential ν)
      (volume.restrict (Metric.closedBall (0 : ℂ) R)) := by
  letI : IsFiniteMeasure ν := ⟨hνfinite⟩
  let lam : Measure ℂ := volume.restrict (Metric.closedBall (0 : ℂ) R)
  letI : IsFiniteMeasure lam := ⟨by
    dsimp [lam]
    simp only [Measure.restrict_apply_univ, MeasurableSet.univ, Set.inter_univ]
    exact measure_closedBall_lt_top⟩
  let F : ℂ × ℂ → ℝ := fun p ↦ Real.log ‖p.1 - p.2‖
  have hFmeas : StronglyMeasurable F := by
    exact (Real.measurable_log.comp
      (measurable_norm.comp (measurable_fst.sub measurable_snd))).stronglyMeasurable
  have hleft : ∀ᵐ w ∂ν, Integrable (fun z : ℂ ↦ F (z, w)) lam := by
    filter_upwards [] with w
    exact (locallyIntegrable_log_norm_sub w).integrableOn_isCompact
      (isCompact_closedBall (0 : ℂ) R)
  have hnorm_cont : Continuous (fun w : ℂ ↦
      ∫ z, ‖F (z, w)‖ ∂lam) := by
    exact continuous_logKernelL1Norm_restrict_pre R (by positivity)
  have hnormK : IntegrableOn (fun w : ℂ ↦
      ∫ z, ‖F (z, w)‖ ∂lam) K ν :=
    hnorm_cont.continuousOn.integrableOn_compact hK
  have hνK : ∀ᵐ w ∂ν, w ∈ K := by
    apply ae_iff.2
    exact hνsupported
  have hnorm : Integrable (fun w : ℂ ↦
      ∫ z, ‖F (z, w)‖ ∂lam) ν := by
    have hrestrict : ν.restrict K = ν :=
      Measure.restrict_eq_self_of_ae_mem hνK
    rw [← hrestrict]
    exact hnormK
  have hFint : Integrable F (lam.prod ν) := by
    exact (integrable_prod_iff' hFmeas.aestronglyMeasurable).2
      ⟨hleft, hnorm⟩
  have hinner := hFint.integral_prod_left
  change Integrable (fun x : ℂ ↦ ∫ y, Real.log ‖x - y‖ ∂ν)
    (volume.restrict (Metric.closedBall (0 : ℂ) R))
  exact hinner

theorem continuous_logKernelL1Norm_restrict
    (R : ℝ) (hR : 0 ≤ R) :
    Continuous (fun a : ℂ ↦
      ∫ z, |Real.log ‖z - a‖|
        ∂(volume.restrict (Metric.closedBall (0 : ℂ) R))) :=
  continuous_logKernelL1Norm_restrict_pre R hR

theorem logarithmic_potential_lower_tail_small
    (external : CapacityOneExternalInputs) (K : Set ℂ) (ν : Measure ℂ)
    (hK : IsCompact K) (hνfinite : ν Set.univ < ⊤)
    (hνnonzero : ν Set.univ ≠ 0) (hνsupported : ν Kᶜ = 0)
    (m : ℕ) (hmpos : 0 < m) (R : ℝ) (hR : 0 < R)
    (α δ : ℝ) (hα : 0 < α) (hδ : 0 < δ) :
    ∃ T : ℝ, 0 < T ∧ volume.real {z : ℂ |
      z ∈ Metric.closedBall 0 R \ external.pt1.filledHull K ∧
      logPotential ((m : ℝ≥0∞) • ν) z < -T} < δ := by
  have hpot := integrable_logPotential_on_closedBall_of_compact_support ν K hK
    hνfinite hνsupported R (by positivity)
  let lam : Measure ℂ := volume.restrict (Metric.closedBall (0 : ℂ) R)
  letI : IsFiniteMeasure lam := ⟨by
    dsimp [lam]
    simp only [Measure.restrict_apply_univ, MeasurableSet.univ, Set.inter_univ]
    exact measure_closedBall_lt_top⟩
  have hpotm : Integrable (logPotential ((m : ℝ≥0∞) • ν)) lam := by
    have hpoint : ∀ z : ℂ,
        logPotential ((m : ℝ≥0∞) • ν) z =
          (m : ℝ) * logPotential ν z := by
      intro z
      rw [logPotential_eq_integral, integral_smul_measure]
      change (m : ℝ) * logPotential ν z =
        (m : ℝ) * logPotential ν z
      rfl
    rw [show (logPotential ((m : ℝ≥0∞) • ν)) =
        (fun z ↦ (m : ℝ) * logPotential ν z) by
          funext z; exact hpoint z]
    exact hpot.const_mul _
  let I : ℝ := ∫ z, |logPotential ((m : ℝ≥0∞) • ν) z| ∂lam
  let T : ℝ := max 1 (I / δ) + 1
  have hTpos : 0 < T := by
    dsimp [T]
    have : 0 ≤ max 1 (I / δ) := by positivity
    linarith
  have hTarea : I / T < δ := by
    dsimp [T]
    have hmax : I / δ ≤ max 1 (I / δ) := le_max_right _ _
    have hδpos : 0 < δ := hδ
    have hTlarge : I / δ < T := by linarith
    have hmul := (div_lt_iff₀ hδ).mp hTlarge
    exact (div_lt_iff₀ hTpos).2 (by nlinarith [hmul])
  have hmarkov : lam.real {z : ℂ |
      T ≤ |logPotential ((m : ℝ≥0∞) • ν) z|} ≤ I / T := by
    have hzero : Integrable (fun _ : ℂ => (0 : ℝ)) lam := by
      exact integrable_const (μ := lam) 0
    simpa [I] using measureReal_deviation_le_integral_div lam
      (logPotential ((m : ℝ≥0∞) • ν))
      (fun _ ↦ 0) T hTpos (hpotm.sub hzero)
  have hsub : {z : ℂ | z ∈ Metric.closedBall 0 R \
      external.pt1.filledHull K ∧
        logPotential ((m : ℝ≥0∞) • ν) z < -T} ⊆
      {z : ℂ | T ≤ |logPotential ((m : ℝ≥0∞) • ν) z|} := by
    intro z hz
    have hneg : T < -logPotential ((m : ℝ≥0∞) • ν) z := by
      linarith [hz.2]
    exact le_trans (le_of_lt hneg) (neg_le_abs _)
  have hscaledfinite : ((m : ℝ≥0∞) • ν) Set.univ < ⊤ := by
    exact ENNReal.mul_lt_top (by simp) hνfinite
  have hlogmeas : Measurable (logPotential ((m : ℝ≥0∞) • ν)) :=
    measurable_logPotential_of_finite_measure ((m : ℝ≥0∞) • ν)
      hscaledfinite
  have hleftmeas : MeasurableSet {z : ℂ | z ∈ Metric.closedBall 0 R \
      external.pt1.filledHull K ∧
        logPotential ((m : ℝ≥0∞) • ν) z < -T} := by
    exact ((Metric.isClosed_closedBall : IsClosed
      (Metric.closedBall (0 : ℂ) R)).measurableSet.diff
        (external.pt1.filledHull_isCompact K hK).measurableSet).inter
      (measurableSet_lt hlogmeas measurable_const)
  have hrestrict_left : lam.real {z : ℂ | z ∈ Metric.closedBall 0 R \
      external.pt1.filledHull K ∧
        logPotential ((m : ℝ≥0∞) • ν) z < -T} =
      volume.real {z : ℂ | z ∈ Metric.closedBall 0 R \
        external.pt1.filledHull K ∧
          logPotential ((m : ℝ≥0∞) • ν) z < -T} := by
    rw [show lam = volume.restrict (Metric.closedBall (0 : ℂ) R) by rfl,
      measureReal_restrict_apply hleftmeas]
    congr 1
    apply Set.inter_eq_left.2
    intro z hz
    exact hz.1.1
  refine ⟨T, hTpos, ?_⟩
  calc
    volume.real {z : ℂ | z ∈ Metric.closedBall 0 R \
        external.pt1.filledHull K ∧
          logPotential ((m : ℝ≥0∞) • ν) z < -T} ≤
      lam.real {z : ℂ |
        T ≤ |logPotential ((m : ℝ≥0∞) • ν) z|} := by
      rw [← hrestrict_left]
      exact measureReal_mono hsub (by
        have hfin : lam {z : ℂ |
            T ≤ |logPotential ((m : ℝ≥0∞) • ν) z|} < ⊤ :=
          (measure_mono (Set.subset_univ _)).trans_lt
            IsFiniteMeasure.measure_univ_lt_top
        exact hfin.ne)
    _ ≤ I / T := hmarkov
    _ < δ := hTarea

theorem exterior_buffer_for_positive_measure
    (external : CapacityOneExternalInputs) (K : Set ℂ)
    (hK : IsCompact K) (hcap : external.pt1.capacity K = 1)
    (ν : Measure ℂ) (hνfinite : ν Set.univ < ⊤)
    (hνnonzero : ν Set.univ ≠ 0) (hνsupported : ν Kᶜ = 0)
    (m : ℕ) (hmpos : 0 < m) (R : ℝ) (hR : 0 < R)
    (ε : ℝ) (hε : 0 < ε)
    (hinside : ∀ B : ℝ, 0 < B →
      volume.real {z : ℂ | z ∈ external.pt1.filledHull K ∧
        logPotential ((m : ℝ≥0∞) • ν + ENNReal.ofReal B •
          external.pt1.equilibriumMeasure K) z ≤ 1} < ε / 2) :
    ∃ B : ℝ, 0 < B ∧
      volume.real {z : ℂ | z ∈ Metric.closedBall 0 R ∧
        logPotential ((m : ℝ≥0∞) • ν + ENNReal.ofReal B •
          external.pt1.equilibriumMeasure K) z ≤ 1} < ε := by
  obtain ⟨α, hαpos, hαarea⟩ :=
    green_exterior_small_sublevel external K hK hcap R hR (ε / 4) (by linarith)
  obtain ⟨T, hTpos, hTarea⟩ :=
    logarithmic_potential_lower_tail_small external K ν hK hνfinite
      hνnonzero hνsupported m hmpos R hR α (ε / 4) hαpos (by linarith)
  obtain ⟨B, hBpos, hBα, hBone⟩ :=
    choose_buffer_mass α T hαpos hTpos m hmpos
  let Egreen : Set ℂ := {z : ℂ |
    z ∈ Metric.closedBall 0 R \ external.pt1.filledHull K ∧
      external.pt1.greenFunction K z < 2 * α}
  let Eν : Set ℂ := {z : ℂ |
    z ∈ Metric.closedBall 0 R \ external.pt1.filledHull K ∧
      logPotential ((m : ℝ≥0∞) • ν) z < -B * α}
  have hEνarea : volume.real Eν < ε / 4 := by
    have hEνsubset : Eν ⊆ {z : ℂ |
        z ∈ Metric.closedBall 0 R \ external.pt1.filledHull K ∧
        logPotential ((m : ℝ≥0∞) • ν) z < -T} := by
      intro z hz
      refine ⟨hz.1, ?_⟩
      linarith [hz.2, hBα]
    have hfinite : volume {z : ℂ |
        z ∈ Metric.closedBall 0 R \ external.pt1.filledHull K ∧
        logPotential ((m : ℝ≥0∞) • ν) z < -T} < ⊤ :=
      lt_of_le_of_lt (measure_mono (by
        intro z hz
        exact hz.1.1)) measure_closedBall_lt_top
    exact lt_of_le_of_lt (measureReal_mono hEνsubset hfinite.ne) hTarea
  have hEarea : volume.real (Egreen ∪ Eν) < ε / 2 := by
    calc
      volume.real (Egreen ∪ Eν) ≤ volume.real Egreen + volume.real Eν :=
        measureReal_union_le _ _
      _ < ε / 2 := by linarith
  have houtside : ∀ z, z ∈ Metric.closedBall 0 R \
      external.pt1.filledHull K → z ∉ Egreen ∪ Eν →
      1 < logPotential ((m : ℝ≥0∞) • ν + ENNReal.ofReal B •
        external.pt1.equilibriumMeasure K) z := by
    intro z hz hbad
    have hg : 0 < external.pt1.greenFunction K z :=
      external.pt1.greenFunction_pos_on_compl K hK hcap z hz.2
    have hg2 : 2 * α ≤ external.pt1.greenFunction K z :=
      le_of_not_gt (by
        intro hglow
        exact hbad (Or.inl ⟨⟨hz.1, hz.2⟩, hglow⟩))
    have hν : -B * α ≤ logPotential ((m : ℝ≥0∞) • ν) z :=
      le_of_not_gt (by
        intro hνlt
        exact hbad (Or.inr ⟨⟨hz.1, hz.2⟩, hνlt⟩))
    have hsum := logPotential_add_smul_on_exterior (m := m) (B := B)
      external K ν z
      hz.2 hK hcap hνfinite hνnonzero hνsupported (by positivity)
    have hscale : logPotential ((m : ℝ≥0∞) • ν) z =
        (m : ℝ) * logPotential ν z := by
      rw [logPotential_eq_integral, integral_smul_measure]
      rfl
    rw [← hscale] at hsum
    nlinarith [hBone, hg2, hν, hsum, hmpos]
  have hsubset :
      {z : ℂ | z ∈ Metric.closedBall 0 R ∧
        logPotential ((m : ℝ≥0∞) • ν + ENNReal.ofReal B •
          external.pt1.equilibriumMeasure K) z ≤ 1} ⊆
        {z : ℂ | z ∈ external.pt1.filledHull K ∧
          logPotential ((m : ℝ≥0∞) • ν + ENNReal.ofReal B •
            external.pt1.equilibriumMeasure K) z ≤ 1} ∪
        Egreen ∪ Eν := by
    intro z hz
    by_cases hzH : z ∈ external.pt1.filledHull K
    · exact Or.inl (Or.inl ⟨hzH, hz.2⟩)
    by_cases hEg : z ∈ Egreen
    · exact Or.inl (Or.inr hEg)
    by_cases hEn : z ∈ Eν
    · exact Or.inr hEn
    exact False.elim ((not_lt_of_ge hz.2) (houtside z
      ⟨hz.1, hzH⟩ (by simpa [hEg, hEn])))
  have hinsideB := hinside B hBpos
  have hreal : volume.real ({z : ℂ | z ∈ external.pt1.filledHull K ∧
      logPotential ((m : ℝ≥0∞) • ν + ENNReal.ofReal B •
        external.pt1.equilibriumMeasure K) z ≤ 1} ∪ Egreen ∪ Eν) < ε := by
    calc
      _ ≤ volume.real ({z : ℂ | z ∈ external.pt1.filledHull K ∧
          logPotential ((m : ℝ≥0∞) • ν + ENNReal.ofReal B •
            external.pt1.equilibriumMeasure K) z ≤ 1} ∪ Egreen) +
          volume.real Eν := measureReal_union_le _ _
      _ ≤ (volume.real {z : ℂ | z ∈ external.pt1.filledHull K ∧
          logPotential ((m : ℝ≥0∞) • ν + ENNReal.ofReal B •
            external.pt1.equilibriumMeasure K) z ≤ 1} +
          volume.real Egreen) + volume.real Eν := by
        gcongr
        exact measureReal_union_le _ _
      _ < ε := by linarith
  have htargetfinite : volume ({z : ℂ | z ∈ external.pt1.filledHull K ∧
      logPotential ((m : ℝ≥0∞) • ν + ENNReal.ofReal B •
        external.pt1.equilibriumMeasure K) z ≤ 1} ∪ Egreen ∪ Eν) < ⊤ := by
    have hAfinite : volume {z : ℂ | z ∈ external.pt1.filledHull K ∧
        logPotential ((m : ℝ≥0∞) • ν + ENNReal.ofReal B •
          external.pt1.equilibriumMeasure K) z ≤ 1} < ⊤ :=
      lt_of_le_of_lt (measure_mono (by
        intro z hz
        exact hz.1))
        (finite_measure_compact external.pt1.filledHull K
          (external.pt1.filledHull_isCompact K hK))
    have hEgreenfinite : volume Egreen < ⊤ := by
      apply lt_of_le_of_lt (measure_mono (by
        intro z hz
        exact hz.1.1))
      exact measure_closedBall_lt_top
    have hEνfinite : volume Eν < ⊤ := by
      apply lt_of_le_of_lt (measure_mono (by
        intro z hz
        exact hz.1.1))
      exact measure_closedBall_lt_top
    exact lt_of_le_of_lt (measure_union_le _ _)
      ((ENNReal.add_lt_top).2 ⟨
        (measure_union_le _ _).trans_lt
          ((ENNReal.add_lt_top).2 ⟨hAfinite, hEgreenfinite⟩),
        hEνfinite⟩)
  exact ⟨B, hBpos,
    lt_of_le_of_lt (measureReal_mono hsubset htargetfinite.ne) hreal⟩

theorem finite_measure_add_smul
    (external : CapacityOneExternalInputs) (K : Set ℂ)
    (m : ℕ) (B ε : ℝ)
    (positive : PositivePotentialWitnessExternal external K ε)
    (heq : IsProbabilityMeasure (external.pt1.equilibriumMeasure K))
    (hBpos : 0 < B) :
    ((m : ℝ≥0∞) • positive.measure + ENNReal.ofReal B •
      external.pt1.equilibriumMeasure K) Set.univ < ⊤ := by
  rw [Measure.add_apply,
    Measure.smul_apply, Measure.smul_apply]
  have hprob : external.pt1.equilibriumMeasure K Set.univ = 1 :=
    heq.measure_univ
  rw [hprob]
  exact (ENNReal.add_lt_top).2 ⟨
    ENNReal.mul_lt_top (by simp) positive.finite_mass, by simp⟩

theorem nonzero_measure_add_smul
    (external : CapacityOneExternalInputs) (K : Set ℂ)
    (hK : IsCompact K) (hcap : external.pt1.capacity K = 1)
    (m : ℕ) (B ε : ℝ)
    (positive : PositivePotentialWitnessExternal external K ε)
    (hBpos : 0 < B) :
    ((m : ℝ≥0∞) • positive.measure + ENNReal.ofReal B •
      external.pt1.equilibriumMeasure K) Set.univ ≠ 0 := by
  rw [Measure.add_apply,
    Measure.smul_apply, Measure.smul_apply]
  have hprob : external.pt1.equilibriumMeasure K Set.univ = 1 :=
    (external.pt1.equilibriumMeasure_isProbability K hK hcap).measure_univ
  rw [hprob]
  simp [hBpos]

theorem supported_measure_add_equilibrium
    (external : CapacityOneExternalInputs) (K : Set ℂ)
    (m : ℕ) (B ε : ℝ)
    (positive : PositivePotentialWitnessExternal external K ε)
    (hK : IsCompact K) (hcap : external.pt1.capacity K = 1) :
    ((m : ℝ≥0∞) • positive.measure + ENNReal.ofReal B •
      external.pt1.equilibriumMeasure K) Kᶜ = 0 := by
  rw [Measure.add_apply,
    Measure.smul_apply, Measure.smul_apply]
  simp [positive.supportedOnK,
    external.pt1.equilibriumMeasure_supportedOnK K hK hcap]

theorem normalized_measure_isProbability
    (τ : Measure ℂ) (hτfinite : τ Set.univ < ⊤)
    (hτnonzero : τ Set.univ ≠ 0) :
    IsProbabilityMeasure ((τ Set.univ)⁻¹ • τ) := by
  refine ⟨?_⟩
  rw [Measure.smul_apply]
  exact ENNReal.inv_mul_cancel hτnonzero hτfinite.ne

theorem normalized_support_compl_zero
    (τ : Measure ℂ) (K : Set ℂ) (hτsupported : τ Kᶜ = 0)
    (hτfinite : τ Set.univ < ⊤) (hτnonzero : τ Set.univ ≠ 0) :
    ((τ Set.univ)⁻¹ • τ) Kᶜ = 0 := by
  simp [hτsupported, hτfinite.ne, hτnonzero]

theorem choose_root_disk
    (external : CapacityOneExternalInputs) (K : Set ℂ)
    (hK : IsCompact K) :
    ∃ R : ℝ, 0 < R ∧ ∀ z, z ∈ external.pt1.filledHull K → ‖z‖ < R := by
  exact exists_exterior_circle_of_isCompact
    (external.pt1.filledHull_isCompact K hK)

/- The support event and the strong-law event must be intersected before a
   sample path is selected. Choosing them independently would not justify
   that the path used for the empirical approximation has all roots in K. -/
theorem exists_supported_strong_law_path
    {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω)
    [IsProbabilityMeasure P] (μ : Measure ℂ)
    (X : ℕ → Ω → ℂ) (hXmeas : ∀ i, Measurable (X i))
    (hXlaw : ∀ i, ProbabilityTheory.HasLaw (X i) μ P)
    (K : Set ℂ) (hKμ : μ Kᶜ = 0)
    (R : ℝ) (hR : 0 ≤ R)
    (hstrong : ∀ᵐ ω ∂P, Filter.Tendsto
      (fun n : ℕ ↦ (n : ℝ)⁻¹ •
        (∑ i ∈ Finset.range n,
          (memLp_logKernelLp R hR (X i ω)).toLp
            (fun z ↦ Real.log ‖z - X i ω‖)))
      Filter.atTop
      (𝓝 (∫ a, (memLp_logKernelLp R hR a).toLp
        (fun z ↦ Real.log ‖z - a‖) ∂μ))) :
    ∃ ω : Ω, (∀ i, X i ω ∈ K) ∧
      Filter.Tendsto
        (fun n : ℕ ↦ (n : ℝ)⁻¹ •
          (∑ i ∈ Finset.range n,
            (memLp_logKernelLp R hR (X i ω)).toLp
              (fun z ↦ Real.log ‖z - X i ω‖)))
        Filter.atTop
        (𝓝 (∫ a, (memLp_logKernelLp R hR a).toLp
          (fun z ↦ Real.log ‖z - a‖) ∂μ)) := by
  have hKae : ∀ᵐ z ∂μ, z ∈ K := by
    apply ae_iff.2
    exact hKμ
  have hi : ∀ i, ∀ᵐ ω ∂P, X i ω ∈ K := by
    intro i
    exact (hXlaw i).measurePreserving (hXmeas i) |>.quasiMeasurePreserving.tendsto_ae hKae
  have hall : ∀ᵐ ω ∂P, ∀ i, X i ω ∈ K := ae_all_iff.2 hi
  have hboth : ∀ᵐ ω ∂P,
      (∀ i, X i ω ∈ K) ∧
        Filter.Tendsto
          (fun n : ℕ ↦ (n : ℝ)⁻¹ •
            (∑ i ∈ Finset.range n,
              (memLp_logKernelLp R hR (X i ω)).toLp
                (fun z ↦ Real.log ‖z - X i ω‖)))
          Filter.atTop
          (𝓝 (∫ a, (memLp_logKernelLp R hR a).toLp
            (fun z ↦ Real.log ‖z - a‖) ∂μ)) := hall.and hstrong
  obtain ⟨ω, hω⟩ := hboth.frequently.exists
  exact ⟨ω, hω.1, hω.2⟩

theorem empirical_root_lp_average_eq_prefix
    {Ω : Type*} (R : ℝ) (hR : 0 ≤ R) {q : ℕ} (hq : 0 < q)
    (X : ℕ → Ω → ℂ) (ω : Ω) :
    empirical_root_lp_average R (fun i : Fin q ↦ X i ω) =
      (q : ℝ)⁻¹ •
        (∑ i ∈ Finset.range q,
            (memLp_logKernelLp R hR (X i ω)).toLp
            (fun z ↦ Real.log ‖z - X i ω‖)) := by
  unfold empirical_root_lp_average
  rw [← Fin.sum_univ_eq_sum_range]
  apply congrArg (fun v => (q : ℝ)⁻¹ • v)
  apply Lp.ext_iff.2
  let G : Fin q → Lp ℝ 1 (volume.restrict (Metric.closedBall (0 : ℂ) R)) :=
    fun i ↦ (memLp_logKernelLp R hR (X i ω)).toLp
      (fun w : ℂ ↦ Real.log ‖w - X i ω‖)
  have hall' : ∀ᵐ z ∂(volume.restrict (Metric.closedBall (0 : ℂ) R)),
      ∀ i : Fin q, G i z = Real.log ‖z - X i ω‖ := by
    exact ae_all_iff.2 (fun i ↦ MemLp.coeFn_toLp
      (memLp_logKernelLp R hR (X i ω)))
  filter_upwards [MemLp.coeFn_toLp (memLp_rootLogSum_restrict R
      (fun i : Fin q ↦ X i ω)), hall', Lp.coeFn_finsetSum Finset.univ G]
      with z hz hroot hsum
  rw [hz]
  calc
    rootLogSum (fun i : Fin q ↦ X i ω) z =
        ∑ i : Fin q, Real.log ‖z - X i ω‖ := rfl
    _ = ∑ i : Fin q, G i z := by
      exact Finset.sum_congr rfl (fun i hi ↦ (hroot i).symm)
    _ = (∑ i : Fin q, G i) z := by simpa using hsum.symm

theorem empirical_root_lp_average_eq_prefix_of_cast
    {Ω : Type*} (R : ℝ) (hR : 0 ≤ R) {n q : ℕ} (hq : 0 < q) (hnq : n + 1 = q)
    (X : ℕ → Ω → ℂ) (ω : Ω) :
    empirical_root_lp_average R
        (fun i : Fin (n + 1) ↦ X (Fin.cast hnq i) ω) =
      (q : ℝ)⁻¹ •
        (∑ i ∈ Finset.range q,
          (memLp_logKernelLp R hR (X i ω)).toLp
            (fun z ↦ Real.log ‖z - X i ω‖)) := by
  subst q
  simpa using empirical_root_lp_average_eq_prefix R hR hq X ω

theorem finite_circle_balayage_from_PT1_PT2_draft
    (external : CapacityOneExternalInputs) (K : Set ℂ)
    (hK : IsCompact K) (hcap : external.pt1.capacity K = 1) :
    FiniteBalayageOutputConclusion external K := by
  intro P η hPzero hη
  obtain ⟨R, hR, hHcircle⟩ :=
    exists_exterior_circle_of_isCompact
      (external.pt1.filledHull_isCompact K hK)
  let s : ℝ → ℝ := fun θ ↦ -2 * ∑ n ∈ P.support,
    (n : ℝ) * R ^ n *
      ((P.coeff n) * Complex.exp ((n : ℂ) * θ * Complex.I)).re
  obtain ⟨C, hC⟩ := finite_fourier_profile_bound P R s (by
    intro θ
    rfl)
  obtain ⟨M, hM⟩ := exists_real_gt_norm s ⟨C, hC⟩
  have hspos : ∀ θ, 0 < M + s θ := by
    exact positive_circle_density hM
  have hFourier : ∀ z : ℂ, z ∈ external.pt1.filledHull K →
      circle_density_potential external K R M s z =
        centeredPolynomialPotentialExternal external K P z := by
    intro z hz
    exact finite_fourier_log_circle_identity P hPzero R external K hK hcap
      hR hHcircle z hz s (by
        intro θ
        rfl) M hspos
  have hscont : Continuous s := by
    have htrig : Continuous (fun θ : ℝ ↦ -2 * ∑ n ∈ P.support,
        (n : ℝ) * R ^ n *
          ((P.coeff n) * Complex.exp ((n : ℂ) * θ * Complex.I)).re) := by
      apply Continuous.const_mul
      apply continuous_finsetSum
      intro n hn
      fun_prop
    simpa [s] using htrig
  obtain ⟨m, hmpos, poles, weights, hpartition, happrox⟩ :=
    finite_uniform_circle_partition external K (external.pt1.filledHull K)
      hK hcap P R hR M s hspos hscont hFourier
      (external.pt1.filledHull_isCompact K hK) hHcircle hHcircle η hη
  have happrox_balayage :=
    finite_balayage_approximation_from_partition external K P η R M s hK hcap
      poles weights hpartition
  exact finiteBalayageOutput_of_finiteFourierApproximation external K P η hK hcap
    hmpos poles weights R hR
    (fun i ↦ hpartition.pole_on_circle i)
    (fun i ↦ hpartition.pole_exterior i)
    (fun i ↦ hpartition.weights_positive i)
    (fun i ↦ hpartition.weights_finite i)
    happrox_balayage

/-! ## Positive-potential construction -/

theorem positive_potential_from_separator_and_balayage_draft
    (external : CapacityOneExternalInputs) (K : Set ℂ)
    (hseparator : SeparatorOutputConclusion external K)
    (hbalayage : FiniteBalayageOutputConclusion external K) :
    PositivePotentialOutputConclusion external K := by
  intro ε hε
  rcases hseparator (ε / 2) (by linarith) with ⟨separator⟩
  rcases hbalayage separator.polynomial separator.threshold
      separator.no_constant_term separator.threshold_pos with ⟨balayage⟩
  refine ⟨⟨balayage.measure, balayage.finite_mass, balayage.nonzero_mass,
    balayage.supportedOnK, balayage.exceptional,
    balayage.exceptional_isPolar, balayage.potential_integrable_qe, ?_⟩⟩
  let S : Set ℂ := {z : ℂ |
    z ∈ external.pt1.filledHull K ∧
      centeredPolynomialPotentialExternal external K separator.polynomial z ≤
        separator.threshold}
  let N : Set ℂ := balayage.exceptional
  have hNpolar : external.pt3.isPolar N := by
    exact balayage.exceptional_isPolar
  have hNmeasure : volume N = 0 :=
    polar_area_zero_real external.pt3 N hNpolar
  have hNzero : volume.real N = 0 := by
    simp [measureReal_def, hNmeasure]
  have hsign : {z : ℂ |
      z ∈ external.pt1.filledHull K ∧ logPotential balayage.measure z ≤ 0} ⊆
      S ∪ N := by
    exact positive_potential_sign_subset external K (ε / 2) separator balayage
  have hSsmall : volume.real S < ε / 2 := by
    simpa [S] using separator.small_sublevel_area
  have hSfinite : volume S < ⊤ := by
    simpa [S] using separator.sublevel_finite
  exact positive_potential_area_bound external K balayage.measure ε hε S N hsign
    hSsmall hSfinite hNmeasure

/-! ## Positive measure to equal-weight roots -/

theorem integrable_logKernel_under_finite_compact_support
    (external : CapacityOneExternalInputs) (K : Set ℂ)
    (τ μ : Measure ℂ) (hK : IsCompact K)
    (hτfinite : τ Set.univ < ⊤)
    (hτnonzero : τ Set.univ ≠ 0)
    (hτsupported : τ Kᶜ = 0)
    (hμ : μ = (τ Set.univ)⁻¹ • τ)
    (R : ℝ) (hR : 0 ≤ R) :
    Integrable (fun a : ℂ ↦
      (memLp_logKernelLp R hR a).toLp
        (fun z ↦ Real.log ‖z - a‖)) μ := by
  letI : IsFiniteMeasure τ := ⟨hτfinite⟩
  letI : IsFiniteMeasure μ := by
    refine ⟨?_⟩
    rw [hμ]
    have hfinite : IsFiniteMeasure ((τ Set.univ)⁻¹ • τ) :=
      Measure.smul_finite τ (ENNReal.inv_ne_top.mpr hτnonzero)
    exact hfinite.measure_univ_lt_top
  let f : ℂ → Lp ℝ 1 (volume.restrict (Metric.closedBall (0 : ℂ) R)) :=
    fun a ↦ (memLp_logKernelLp R hR a).toLp
      (fun z : ℂ ↦ Real.log ‖z - a‖)
  have hfcont : Continuous f := by
    dsimp [f]
    exact continuous_logKernelLp R hR
  have hfK : IntegrableOn f K μ := by
    simpa [f] using hfcont.continuousOn.integrableOn_compact hK
  have hμK : ∀ᵐ a ∂μ, a ∈ K := by
    apply ae_iff.2
    have hμcompl : μ Kᶜ = 0 := by
      rw [hμ]
      simp [hτsupported, hτfinite.ne, hτnonzero]
    exact hμcompl
  have hrestrict : μ.restrict K = μ :=
    Measure.restrict_eq_self_of_ae_mem hμK
  rw [← hrestrict]
  change Integrable (fun a : ℂ ↦ (memLp_logKernelLp R hR a).toLp
      (fun z : ℂ ↦ Real.log ‖z - a‖)) (μ.restrict K)
  exact hfK

theorem integrable_normalized_logKernel
    (external : CapacityOneExternalInputs) (K : Set ℂ)
    (τ μ : Measure ℂ) (hK : IsCompact K)
    (hτfinite : τ Set.univ < ⊤)
    (hτnonzero : τ Set.univ ≠ 0)
    (hτsupported : τ Kᶜ = 0)
    (hμ : μ = (τ Set.univ)⁻¹ • τ)
    (R : ℝ) (hR : 0 ≤ R)
    (hHcircle : ∀ z, z ∈ K → ‖z‖ < R) :
    Integrable (fun a : ℂ ↦
      (memLp_logKernelLp R hR a).toLp
        (fun z ↦ Real.log ‖z - a‖)) μ := by
  exact integrable_logKernel_under_finite_compact_support external K τ μ hK
    hτfinite hτnonzero hτsupported hμ R hR

theorem strict_sublevel_control_from_root_polynomial
    {n : ℕ} (roots : Fin (n + 1) → ℂ) (R : ℝ)
    (hrootmargin : ∀ i, ‖roots i‖ ≤ R - 1)
    (hpolylog : ∀ᵐ z ∂volume, empirical_root_log roots z =
      (n + 1 : ℝ)⁻¹ * Real.log ‖(rootPolynomial roots).eval z‖) :
    strictLemniscateArea roots ≤
      volume.real {z : ℂ | z ∈ Metric.closedBall 0 R ∧
        empirical_root_log roots z < 0} := by
  let A : Set ℂ := {z : ℂ |
    ‖(rootPolynomial roots).eval z‖ < 1}
  have houtside : A ⊆ Metric.closedBall (0 : ℂ) R := by
    intro z hz
    by_contra hzR
    have hzR' : R < ‖z‖ := by
      exact lt_of_not_ge (by simpa [Metric.mem_closedBall, dist_eq_norm'] using hzR)
    have hfactor : ∀ i, 1 < ‖z - roots i‖ := by
      intro i
      have htriangle : ‖z‖ ≤ ‖z - roots i‖ + ‖roots i‖ := by
        simpa [sub_add_cancel] using norm_add_le (z - roots i) (roots i)
      nlinarith [hrootmargin i]
    have hprod : 1 < ‖(rootPolynomial roots).eval z‖ := by
      rw [eval_rootPolynomial, norm_prod]
      simpa using (Finset.prod_lt_prod_of_nonempty
        (s := Finset.univ) (f := fun _ : Fin (n + 1) ↦ (1 : ℝ))
        (g := fun i ↦ ‖z - roots i‖)
        (fun _ _ ↦ zero_lt_one) (fun i _ ↦ hfactor i)
        Finset.univ_nonempty)
    exact (not_lt_of_ge (le_of_lt hprod)) hz
  have hae : A =ᵐ[volume] {z : ℂ |
      z ∈ Metric.closedBall 0 R ∧ empirical_root_log roots z < 0} := by
    filter_upwards [ae_unit_sublevel_iff_log_sublevel roots, hpolylog]
      with z hzunit hzpoly
    have hzunit' : (‖(rootPolynomial roots).eval z‖ < 1) =
        (Real.log ‖(rootPolynomial roots).eval z‖ < 0) := by
      change (fun w : ℂ ↦ ‖(rootPolynomial roots).eval w‖ < 1) z =
        (fun w : ℂ ↦ Real.log ‖(rootPolynomial roots).eval w‖ < 0) z at hzunit
      exact hzunit
    apply propext
    constructor
    · intro hzA
      have hzlog : Real.log ‖(rootPolynomial roots).eval z‖ < 0 := by
        rw [← hzunit']
        exact hzA
      exact ⟨houtside hzA, by
        rw [hzpoly]
        exact mul_neg_of_pos_of_neg (by positivity) hzlog⟩
    · intro hzdisc
      change z ∈ Metric.closedBall 0 R ∧ empirical_root_log roots z < 0 at hzdisc
      have hzlog : Real.log ‖(rootPolynomial roots).eval z‖ < 0 := by
        have hnpos : 0 < (n + 1 : ℝ)⁻¹ := by positivity
        rw [hzpoly] at hzdisc
        by_contra hnot
        have hnonneg : 0 ≤ Real.log ‖(rootPolynomial roots).eval z‖ :=
          le_of_not_gt hnot
        have hprod : 0 ≤ (n + 1 : ℝ)⁻¹ *
            Real.log ‖(rootPolynomial roots).eval z‖ :=
          mul_nonneg (le_of_lt hnpos) hnonneg
        exact (not_lt_of_ge hprod) hzdisc.2
      change ‖(rootPolynomial roots).eval z‖ < 1
      rw [hzunit']
      exact hzlog
  rw [strictLemniscateArea]
  exact le_of_eq (congrArg ENNReal.toReal
    (measure_congr hae))

theorem empirical_root_polynomial_log_ae
    {n : ℕ} (roots : Fin n → ℂ) :
    ∀ᵐ z ∂volume, empirical_root_log roots z =
      (n : ℝ)⁻¹ * Real.log ‖(rootPolynomial roots).eval z‖ := by
  have hlog := ae_log_norm_eval_rootPolynomial roots
  filter_upwards [hlog] with z hz
  by_cases hn : n = 0
  · simp [hn, empirical_root_log]
  · simpa [empirical_root_log, rootLogSum, hn] using
      congrArg (fun x : ℝ ↦ (n : ℝ)⁻¹ * x) hz.symm

theorem normalized_target_sublevel_bound
    (external : CapacityOneExternalInputs) (K : Set ℂ)
    (τ μ : Measure ℂ) (R : ℝ) (hK : IsCompact K)
    (hcap : external.pt1.capacity K = 1)
    (hτfinite : τ Set.univ < ⊤) (hτnonzero : τ Set.univ ≠ 0)
    (hτsupported : τ Kᶜ = 0)
    (ε : ℝ) (hε : 0 < ε)
    (hmarea : volume.real {z : ℂ | z ∈ external.pt1.filledHull K ∧
      target_potential τ z < 1} < ε / 4)
    (hbuffer : volume.real {z : ℂ | z ∈ Metric.closedBall 0 R ∧
      target_potential τ z < 1} < ε / 4) :
    volume.real {z : ℂ | z ∈ Metric.closedBall 0 R ∧
      target_potential τ z < 1} < ε / 2 := by
  exact lt_of_lt_of_le hbuffer (by linarith)

theorem normalized_target_potential_memLp
    (external : CapacityOneExternalInputs) (K : Set ℂ)
    (τ : Measure ℂ) (hK : IsCompact K)
    (hτfinite : τ Set.univ < ⊤)
    (hτsupported : τ Kᶜ = 0) (R : ℝ) (hR : 0 ≤ R) :
    MemLp (target_potential τ) 1
      (volume.restrict (Metric.closedBall 0 R)) := by
  exact memLp_one_iff_integrable.mpr
    (integrable_logPotential_on_closedBall_of_compact_support τ K hK
      hτfinite hτsupported R hR)

theorem normalized_target_memLp
    (external : CapacityOneExternalInputs) (K : Set ℂ)
    (τ μ : Measure ℂ) {n : ℕ} (roots : Fin (n + 1) → ℂ) (R : ℝ)
    (hK : IsCompact K)
    (hR : 0 ≤ R)
    (hτfinite : τ Set.univ < ⊤) (hτnonzero : τ Set.univ ≠ 0)
    (hτsupported : τ Kᶜ = 0)
    (hμ : μ = (τ Set.univ)⁻¹ • τ)
    (hrootmargin : ∀ i, ‖roots i‖ ≤ R - 1) :
    MemLp (target_potential τ) 1
      (volume.restrict (Metric.closedBall 0 R)) := by
  exact normalized_target_potential_memLp external K τ hK hτfinite
    hτsupported R hR

theorem normalized_empirical_difference_integrable
    {n : ℕ} (external : CapacityOneExternalInputs) (K : Set ℂ)
    (τ μ : Measure ℂ)
    (roots : Fin (n + 1) → ℂ) (R : ℝ)
    (hK : IsCompact K)
    (hR : 0 ≤ R)
    (hτfinite : τ Set.univ < ⊤) (hτnonzero : τ Set.univ ≠ 0)
    (hτsupported : τ Kᶜ = 0)
    (hμ : μ = (τ Set.univ)⁻¹ • τ)
    (hrootmargin : ∀ i, ‖roots i‖ ≤ R - 1) :
    Integrable (fun z ↦ target_potential τ z -
      (τ Set.univ).toReal * empirical_root_log roots z)
      (volume.restrict (Metric.closedBall 0 R)) := by
  let lam : Measure ℂ := volume.restrict (Metric.closedBall (0 : ℂ) R)
  have htarget : Integrable (target_potential τ) lam := by
    exact memLp_one_iff_integrable.mp
      (normalized_target_memLp external K τ μ roots R hK hR hτfinite
        hτnonzero hτsupported hμ hrootmargin)
  have hemp : Integrable (empirical_root_log roots) lam := by
    have hroot := integrable_rootLogSum_restrict R roots
    rw [show empirical_root_log roots =
        (fun z ↦ (n + 1 : ℝ)⁻¹ * rootLogSum roots z) by
          funext z
          simp [empirical_root_log]]
    simpa [lam] using hroot.const_mul _
  have hmasspos : 0 < (τ Set.univ).toReal :=
    ENNReal.toReal_pos hτnonzero hτfinite.ne
  have hempscaled : Integrable
      (fun z ↦ (τ Set.univ).toReal * empirical_root_log roots z) lam := by
    simpa only [smul_eq_mul] using hemp.const_mul (τ Set.univ).toReal
  exact htarget.sub hempscaled

/- This is the Bochner/Fubini identification at the root stage.  The
   `Lp.ae_eq_of_forall_setIntegral_eq'` proof is deliberately kept local: it
   identifies the Lp-valued integral by testing against every finite
   measurable disk subset, so the potential is not introduced by definition
   or by an unrecorded interchange of integrals. -/
theorem target_lp_integral_toLp_representation
    (external : CapacityOneExternalInputs) (K : Set ℂ)
    (τ μ : Measure ℂ) {n : ℕ} (roots : Fin (n + 1) → ℂ) (R : ℝ)
    (hK : IsCompact K) (hR : 0 ≤ R)
    (hτfinite : τ Set.univ < ⊤) (hτnonzero : τ Set.univ ≠ 0)
    (hτsupported : τ Kᶜ = 0)
    (hμ : μ = (τ Set.univ)⁻¹ • τ)
    (hrootmargin : ∀ i, ‖roots i‖ ≤ R - 1) :
    target_lp_average R (by positivity) τ μ =
      (normalized_target_memLp external K τ μ roots R hK hR hτfinite
        hτnonzero hτsupported hμ hrootmargin).toLp
        (target_potential τ) := by
  let lam : Measure ℂ := volume.restrict (Metric.closedBall (0 : ℂ) R)
  let F : ℂ → Lp ℝ 1 lam := fun a ↦
    (memLp_logKernelLp R hR a).toLp
      (fun z : ℂ ↦ Real.log ‖z - a‖)
  have hFτ : Integrable F τ := by
    letI : IsFiniteMeasure τ := ⟨hτfinite⟩
    have hcont : Continuous F := by
      dsimp [F]
      exact continuous_logKernelLp R hR
    have hKint : IntegrableOn F K τ :=
      hcont.continuousOn.integrableOn_compact hK
    have hτae : ∀ᵐ a ∂τ, a ∈ K := by
      apply ae_iff.2
      exact hτsupported
    rw [← Measure.restrict_eq_self_of_ae_mem hτae]
    exact hKint
  have hFμ : Integrable F μ := by
    rw [hμ]
    simpa [F, lam] using hFτ.smul_measure
      (ENNReal.inv_ne_top.mpr hτnonzero)
  have hFmeas : AEStronglyMeasurable F τ := hFτ.aestronglyMeasurable
  have hτmem := normalized_target_memLp external K τ μ roots R hK hR
    hτfinite hτnonzero hτsupported hμ hrootmargin
  letI : IsFiniteMeasure τ := ⟨hτfinite⟩
  let H : Lp ℝ 1 lam := ∫ a, F a ∂τ
  letI : IsFiniteMeasure lam := ⟨by
    dsimp [lam]
    simp only [Measure.restrict_apply_univ]
    exact measure_closedBall_lt_top⟩
  have hFubini :
      H =ᵐ[lam] hτmem.toLp (target_potential τ) := by
    refine Lp.ae_eq_of_forall_setIntegral_eq' ℝ le_rfl H
      (hτmem.toLp (target_potential τ))
      one_ne_zero ENNReal.one_ne_top ?_ ?_ ?_ ?_ ?_
    · intro s hs hsfinite
      exact ((Lp.memLp H).integrable le_rfl).integrableOn
    · intro s hs hsfinite
      exact (integrable_congr (ae_restrict_of_ae hτmem.coeFn_toLp)).2
        ((hτmem.integrable le_rfl).integrableOn)
    · intro s hs hsfinite
      let k : ℂ × ℂ → ℝ := fun p ↦ Real.log ‖p.1 - p.2‖
      have hkmeas : StronglyMeasurable k := by
        exact (Real.measurable_log.comp
          (measurable_norm.comp (measurable_fst.sub measurable_snd))).stronglyMeasurable
      have hleft : ∀ᵐ a ∂τ, Integrable (fun z : ℂ ↦ k (z, a)) lam := by
        filter_upwards [] with a
        exact (locallyIntegrable_log_norm_sub a).integrableOn_isCompact
          (isCompact_closedBall (0 : ℂ) R)
      have hnorm_cont : Continuous (fun a : ℂ ↦
          ∫ z, ‖k (z, a)‖ ∂lam) := by
        dsimp [k, lam]
        exact continuous_logKernelL1Norm_restrict_pre R (by positivity)
      have hnormK : IntegrableOn (fun a : ℂ ↦
          ∫ z, ‖k (z, a)‖ ∂lam) K τ :=
        hnorm_cont.continuousOn.integrableOn_compact hK
      have hτK : ∀ᵐ a ∂τ, a ∈ K := by
        apply ae_iff.2
        exact hτsupported
      have hnorm : Integrable (fun a : ℂ ↦
          ∫ z, ‖k (z, a)‖ ∂lam) τ := by
        rw [← Measure.restrict_eq_self_of_ae_mem hτK]
        exact hnormK
      have hkprod : Integrable k (lam.prod τ) := by
        exact (integrable_prod_iff' hkmeas.aestronglyMeasurable).2
          ⟨hleft, hnorm⟩
      have hkrestrict : Integrable k ((lam.restrict s).prod τ) := by
        rw [Measure.restrict_prod_eq_prod_univ]
        exact hkprod.integrableOn
      let Ls : Lp ℝ 1 lam →L[ℝ] ℝ :=
        (L1.integralCLM (α := ℂ) (E := ℝ) (μ := lam.restrict s)).comp
          (LpToLpRestrictCLM ℂ ℝ ℝ lam 1 s)
      have hLs (f : Lp ℝ 1 lam) :
          Ls f = ∫ z in s, f z ∂lam := by
        dsimp [Ls]
        rw [← L1.integral_eq]
        rw [L1.integral_eq_integral]
        exact integral_congr_ae (LpToLpRestrictCLM_coeFn ℝ s f)
      have hLsF (a : ℂ) :
          Ls (F a) = ∫ z in s, Real.log ‖z - a‖ ∂lam := by
        rw [hLs]
        exact integral_congr_ae
          (ae_restrict_of_ae (MemLp.coeFn_toLp
            (memLp_logKernelLp R hR a)))
      calc
        (∫ z in s, H z ∂lam) = Ls H := (hLs H).symm
        _ = ∫ a, Ls (F a) ∂τ :=
          (ContinuousLinearMap.integral_comp_comm Ls hFτ).symm
        _ = ∫ a, ∫ z in s, Real.log ‖z - a‖ ∂lam ∂τ := by
          apply integral_congr_ae
          exact Filter.Eventually.of_forall hLsF
        _ = ∫ z in s, ∫ a, Real.log ‖z - a‖ ∂τ ∂lam :=
          (integral_integral_swap hkrestrict).symm
        _ = ∫ z in s, target_potential τ z ∂lam := by
          apply integral_congr_ae
          filter_upwards [] with z
          simp [target_potential, logPotential]
        _ = ∫ z in s, (hτmem.toLp (target_potential τ)) z ∂lam := by
          have hcoe : (fun z : ℂ ↦ (hτmem.toLp (target_potential τ)) z) =ᵐ[
              lam.restrict s] target_potential τ :=
            ae_restrict_of_ae hτmem.coeFn_toLp
          exact integral_congr_ae hcoe.symm
    · exact (Lp.memLp H).1
    · exact hτmem.aestronglyMeasurable.congr hτmem.coeFn_toLp.symm
  unfold target_lp_average
  change (τ Set.univ).toReal • (∫ a, F a ∂μ) =
    hτmem.toLp (target_potential τ)
  have hμint : (∫ a, F a ∂μ) =
      ((τ Set.univ).toReal)⁻¹ • (∫ a, F a ∂τ) := by
    rw [hμ, integral_smul_measure]
    simp [ENNReal.toReal_inv, hτfinite.ne, hτnonzero]
  have hFubiniEq : (∫ a, F a ∂τ) =
      hτmem.toLp (target_potential τ) := Lp.ext_iff.2 hFubini
  have hmasspos : 0 < (τ Set.univ).toReal :=
    ENNReal.toReal_pos hτnonzero hτfinite.ne
  rw [hμint, hFubiniEq]
  simp [ENNReal.smul_def, hτfinite.ne, hτnonzero, hmasspos.ne',
    smul_smul, inv_mul_cancel₀ hmasspos.ne', one_smul]

theorem target_lp_average_representation
    (external : CapacityOneExternalInputs) (K : Set ℂ)
    (τ μ : Measure ℂ) {n : ℕ} (roots : Fin (n + 1) → ℂ) (R : ℝ)
    (hK : IsCompact K)
    (hR : 0 ≤ R)
    (hτfinite : τ Set.univ < ⊤) (hτnonzero : τ Set.univ ≠ 0)
    (hτsupported : τ Kᶜ = 0)
    (hμ : μ = (τ Set.univ)⁻¹ • τ)
    (hrootmargin : ∀ i, ‖roots i‖ ≤ R - 1) :
    target_lp_average R (by positivity) τ μ =
      (normalized_target_memLp external K τ μ roots R hK hR hτfinite
        hτnonzero hτsupported hμ hrootmargin).toLp
        (target_potential τ) := by
  exact target_lp_integral_toLp_representation external K τ μ roots R
    hK hR hτfinite hτnonzero hτsupported hμ hrootmargin

theorem integral_abs_sub_empirical_root_log_eq_dist_toLp
    {n : ℕ} (external : CapacityOneExternalInputs) (K : Set ℂ)
    (τ μ : Measure ℂ) (roots : Fin (n + 1) → ℂ) (R : ℝ)
    (hK : IsCompact K) (hR : 0 ≤ R)
    (hτfinite : τ Set.univ < ⊤) (hτnonzero : τ Set.univ ≠ 0)
    (hτsupported : τ Kᶜ = 0)
    (hμ : μ = (τ Set.univ)⁻¹ • τ)
    (hrootmargin : ∀ i, ‖roots i‖ ≤ R - 1)
    (hintegrable : Integrable
      (fun z ↦ target_potential τ z -
        (τ Set.univ).toReal * empirical_root_log roots z)
      (volume.restrict (Metric.closedBall 0 R))) :
    (∫ z, |target_potential τ z -
        (τ Set.univ).toReal * empirical_root_log roots z|
      ∂(volume.restrict (Metric.closedBall 0 R))) =
      dist
        ((normalized_target_memLp external K τ μ roots R hK hR hτfinite
          hτnonzero hτsupported hμ hrootmargin).toLp (target_potential τ))
        (scaled_empirical_root_lp_average τ R roots) := by
  let lam : Measure ℂ := volume.restrict (Metric.closedBall 0 R)
  have htarget := normalized_target_memLp external K τ μ roots R hK hR
    hτfinite hτnonzero hτsupported hμ hrootmargin
  have hemp0 : MemLp (empirical_root_log roots) 1 lam := by
    have hroot := memLp_rootLogSum_restrict R roots
    let c : ℝ := ((n + 1 : ℕ) : ℝ)⁻¹
    have hfun : empirical_root_log roots = c • rootLogSum roots := by
      funext z
      simp [c, empirical_root_log, smul_eq_mul, Nat.cast_add, Nat.cast_one]
    have hsmul : MemLp (c • rootLogSum roots) 1 lam := hroot.const_smul c
    exact hsmul.ae_eq (Filter.Eventually.of_forall (fun z ↦
      (congrFun hfun z).symm))
  have hemp : MemLp
      (fun z ↦ (τ Set.univ).toReal * empirical_root_log roots z) 1 lam := by
    have hsmul : MemLp
        ((τ Set.univ).toReal • empirical_root_log roots) 1 lam :=
      hemp0.const_smul (τ Set.univ).toReal
    have hfun : (fun z ↦ (τ Set.univ).toReal * empirical_root_log roots z) =
        (τ Set.univ).toReal • empirical_root_log roots := by
      funext z
      rfl
    exact hsmul.ae_eq (Filter.Eventually.of_forall (fun z ↦
      (congrFun hfun z).symm))
  have hdist := integral_abs_sub_eq_dist_toLp lam
    (target_potential τ)
    (fun z ↦ (τ Set.univ).toReal * empirical_root_log roots z)
    htarget hemp hintegrable
  have hempavg : hemp0.toLp (empirical_root_log roots) =
      empirical_root_lp_average R roots := by
    have hroot := memLp_rootLogSum_restrict R roots
    let c : ℝ := ((n + 1 : ℕ) : ℝ)⁻¹
    have hfun : empirical_root_log roots = c • rootLogSum roots := by
      funext z
      simp [c, empirical_root_log, smul_eq_mul, Nat.cast_add, Nat.cast_one]
    have hsmul : MemLp (c • rootLogSum roots) 1 lam := hroot.const_smul c
    calc
      hemp0.toLp (empirical_root_log roots) = hsmul.toLp (c • rootLogSum roots) :=
        MemLp.toLp_congr hemp0 hsmul
          (Filter.Eventually.of_forall (fun z ↦ congrFun hfun z))
      _ = c • hroot.toLp (rootLogSum roots) := MemLp.toLp_const_smul c hroot
      _ = empirical_root_lp_average R roots := by
        simp [c, empirical_root_lp_average, Nat.cast_add, Nat.cast_one]
  have hemp_scaled_toLp : hemp.toLp
      (fun z ↦ (τ Set.univ).toReal * empirical_root_log roots z) =
      scaled_empirical_root_lp_average τ R roots := by
    have hsmul : MemLp
        ((τ Set.univ).toReal • empirical_root_log roots) 1 lam :=
      hemp0.const_smul (τ Set.univ).toReal
    have hfun : (fun z ↦ (τ Set.univ).toReal * empirical_root_log roots z) =
        (τ Set.univ).toReal • empirical_root_log roots := by
      funext z
      rfl
    calc
      hemp.toLp (fun z ↦ (τ Set.univ).toReal * empirical_root_log roots z) =
          hsmul.toLp ((τ Set.univ).toReal • empirical_root_log roots) :=
        MemLp.toLp_congr hemp hsmul
          (Filter.Eventually.of_forall (fun z ↦ congrFun hfun z))
      _ = (τ Set.univ).toReal • hemp0.toLp (empirical_root_log roots) :=
        MemLp.toLp_const_smul (τ Set.univ).toReal hemp0
      _ = scaled_empirical_root_lp_average τ R roots := by
        simp [scaled_empirical_root_lp_average, hempavg]
  rw [hemp_scaled_toLp] at hdist
  simpa [lam, dist_comm] using hdist

theorem scalar_error_from_scaled_lp_distance
    (external : CapacityOneExternalInputs) (K : Set ℂ)
    (τ μ : Measure ℂ) {n : ℕ} (roots : Fin (n + 1) → ℂ) (R δ ε : ℝ)
    (hK : IsCompact K)
    (hR : 0 ≤ R)
    (hτfinite : τ Set.univ < ⊤) (hτnonzero : τ Set.univ ≠ 0)
    (hτsupported : τ Kᶜ = 0)
    (hμ : μ = (τ Set.univ)⁻¹ • τ)
    (hrootmargin : ∀ i, ‖roots i‖ ≤ R - 1)
    (hδ : 0 < δ) (hε : 0 < ε)
    (hδsmall : δ < ε / 2)
    (hnclose : dist (scaled_empirical_root_lp_average τ R roots)
      (target_lp_average R (by positivity) τ μ) < δ)
    (hlp : (∫ z, |target_potential τ z -
        (τ Set.univ).toReal * empirical_root_log roots z|
      ∂(volume.restrict (Metric.closedBall 0 R))) =
      dist ((normalized_target_memLp external K τ μ roots R hK hR hτfinite
        hτnonzero hτsupported hμ hrootmargin).toLp (target_potential τ))
        (scaled_empirical_root_lp_average τ R roots))
    : (∫ z, |target_potential τ z -
        (τ Set.univ).toReal * empirical_root_log roots z|
      ∂(volume.restrict (Metric.closedBall 0 R))) / 1 < ε / 2 := by
  have hrep := target_lp_average_representation external K τ μ roots R hK hR
    hτfinite hτnonzero hτsupported hμ hrootmargin
  have hdist :
      dist ((normalized_target_memLp external K τ μ roots R hK hR hτfinite
        hτnonzero hτsupported hμ hrootmargin).toLp (target_potential τ))
        (scaled_empirical_root_lp_average τ R roots) < δ := by
    rw [← hrep]
    simpa [dist_comm] using hnclose
  rw [hlp]
  simpa using lt_trans hdist hδsmall

theorem root_prefix_area_data
    (external : CapacityOneExternalInputs) (K : Set ℂ)
    (τ μ : Measure ℂ) {n : ℕ} (ε δ : ℝ)
    (roots : Fin (n + 1) → ℂ) (R : ℝ)
    (hK : IsCompact K) (hR : 0 ≤ R)
    (hcap : external.pt1.capacity K = 1)
    (hτfinite : τ Set.univ < ⊤) (hτnonzero : τ Set.univ ≠ 0)
    (hτsupported : τ Kᶜ = 0)
    (hμ : μ = (τ Set.univ)⁻¹ • τ)
    (hrootsK : ∀ i, roots i ∈ K)
    (hrootmargin : ∀ i, ‖roots i‖ ≤ R - 1)
    (hmarea : volume.real {z : ℂ | z ∈ external.pt1.filledHull K ∧
      target_potential τ z < 1} < ε / 4)
    (hbuffer : volume.real {z : ℂ | z ∈ Metric.closedBall 0 R ∧
      target_potential τ z < 1} < ε / 4)
    (hnclose : dist (scaled_empirical_root_lp_average τ R roots)
      (target_lp_average R (by positivity) τ μ) < δ)
    (hδ : 0 < δ) (hε : 0 < ε)
    (hδsmall : δ < ε / 2) :
    ∃ hpolylog : ∀ᵐ z ∂volume, empirical_root_log roots z =
        (n + 1 : ℝ)⁻¹ * Real.log ‖(rootPolynomial roots).eval z‖,
      ∃ htarget : volume.real {z : ℂ | z ∈ Metric.closedBall 0 R ∧
        target_potential τ z < 1} < ε / 2,
      ∃ hintegrable : Integrable (fun z ↦
        target_potential τ z -
          (τ Set.univ).toReal * empirical_root_log roots z)
          (volume.restrict (Metric.closedBall 0 R)),
      ∃ hsublevel : strictLemniscateArea roots ≤
        volume.real {z : ℂ | z ∈ Metric.closedBall 0 R ∧
          empirical_root_log roots z < 0},
      (∫ z, |target_potential τ z -
          (τ Set.univ).toReal * empirical_root_log roots z|
        ∂(volume.restrict (Metric.closedBall 0 R))) / 1 < ε / 2 := by
  have hpolylog : ∀ᵐ z ∂volume, empirical_root_log roots z =
      (n + 1 : ℝ)⁻¹ * Real.log ‖(rootPolynomial roots).eval z‖ := by
    simpa [Nat.cast_add, Nat.cast_one] using empirical_root_polynomial_log_ae roots
  have htarget : volume.real {z : ℂ | z ∈ Metric.closedBall 0 R ∧
      target_potential τ z < 1} < ε / 2 := by
    exact normalized_target_sublevel_bound external K τ μ R hK hcap
      hτfinite hτnonzero hτsupported (ε) hε hmarea hbuffer
  have hintegrable : Integrable (fun z ↦
      target_potential τ z -
        (τ Set.univ).toReal * empirical_root_log roots z)
        (volume.restrict (Metric.closedBall 0 R)) := by
      exact normalized_empirical_difference_integrable external K τ μ roots R hK hR
        hτfinite hτnonzero hτsupported hμ hrootmargin
  have hsublevel : strictLemniscateArea roots ≤
      volume.real {z : ℂ | z ∈ Metric.closedBall 0 R ∧
        empirical_root_log roots z < 0} := by
    exact strict_sublevel_control_from_root_polynomial roots R hrootmargin
      hpolylog
  have herror : (∫ z, |target_potential τ z -
      (τ Set.univ).toReal * empirical_root_log roots z|
      ∂(volume.restrict (Metric.closedBall 0 R))) / 1 < ε / 2 := by
    have hlp := integral_abs_sub_empirical_root_log_eq_dist_toLp external K τ μ
      roots R hK hR hτfinite hτnonzero hτsupported hμ hrootmargin hintegrable
    exact scalar_error_from_scaled_lp_distance external K τ μ roots R δ ε
      hK hR hτfinite hτnonzero hτsupported hμ hrootmargin hδ hε hδsmall
      hnclose hlp
  exact ⟨hpolylog, htarget, hintegrable, hsublevel, herror⟩

theorem root_prefix_strict_area_bound
    (external : CapacityOneExternalInputs) (K : Set ℂ)
    {n : ℕ} (ε : ℝ) (roots : Fin (n + 1) → ℂ) (τ μ : Measure ℂ) (R : ℝ)
    (hpolylog : ∀ᵐ z ∂volume, empirical_root_log roots z =
      (n + 1 : ℝ)⁻¹ * Real.log ‖(rootPolynomial roots).eval z‖)
    (htarget : volume.real {z : ℂ | z ∈ Metric.closedBall 0 R ∧
      target_potential τ z < 1} < ε / 2)
    (hintegrable : Integrable (fun z ↦
      target_potential τ z -
        (τ Set.univ).toReal * empirical_root_log roots z)
        (volume.restrict (Metric.closedBall 0 R)))
    (hsublevel : strictLemniscateArea roots ≤
      volume.real {z : ℂ | z ∈ Metric.closedBall 0 R ∧
        empirical_root_log roots z < 0})
    (herror : (∫ z, |target_potential τ z -
        (τ Set.univ).toReal * empirical_root_log roots z|
      ∂(volume.restrict (Metric.closedBall 0 R))) / 1 < ε / 2)
    (hτfinite : τ Set.univ < ⊤)
    (hτmass : 0 < (τ Set.univ).toReal)
    (hε : 0 < ε) :
    strictLemniscateArea roots < ε := by
  let lam : Measure ℂ := volume.restrict (Metric.closedBall (0 : ℂ) R)
  letI : IsFiniteMeasure lam := by
    dsimp [lam]
    exact ⟨by
      simp only [Measure.restrict_apply_univ]
      exact measure_closedBall_lt_top⟩
  have htargetmeas : Measurable (target_potential τ) :=
    measurable_logPotential_of_finite_measure τ
      (by exact hτfinite)
  have htargetsetmeas : MeasurableSet {z : ℂ | target_potential τ z < 1} :=
    measurableSet_lt htargetmeas measurable_const
  have hrootmeas : Measurable (rootLogSum roots) := by
    change Measurable (fun z : ℂ ↦
      ∑ i : Fin (n + 1), Real.log ‖z - roots i‖)
    exact Finset.measurable_fun_sum (Finset.univ : Finset (Fin (n + 1)))
      (fun i _ ↦ Real.measurable_log.comp
        (measurable_norm.comp (measurable_id.sub measurable_const)))
  have hempmeas : Measurable (empirical_root_log roots) := by
    change Measurable (fun z : ℂ ↦
      ((n + 1 : ℕ) : ℝ)⁻¹ * rootLogSum roots z)
    exact measurable_const.mul hrootmeas
  have hempsetmeas : MeasurableSet {z : ℂ | empirical_root_log roots z < 0} :=
    measurableSet_lt hempmeas measurable_const
  have htarget_lam : lam.real {z : ℂ | target_potential τ z < 1} < ε / 2 := by
    rw [show lam = volume.restrict (Metric.closedBall (0 : ℂ) R) by rfl,
      measureReal_restrict_apply htargetsetmeas]
    have hset : ({z : ℂ | target_potential τ z < 1} ∩
        Metric.closedBall (0 : ℂ) R) =
        {z : ℂ | z ∈ Metric.closedBall 0 R ∧ target_potential τ z < 1} := by
      ext z
      simp [and_comm]
    rw [hset]
    exact htarget
  have hsublevel_lam : strictLemniscateArea roots ≤
      lam.real {z : ℂ | empirical_root_log roots z < 0} := by
    apply le_trans hsublevel
    rw [show lam = volume.restrict (Metric.closedBall (0 : ℂ) R) by rfl,
      measureReal_restrict_apply hempsetmeas]
    apply measureReal_mono
    · intro z hz
      exact ⟨hz.2, hz.1⟩
    · have hfinite : volume
          ({z : ℂ | empirical_root_log roots z < 0} ∩
            Metric.closedBall (0 : ℂ) R) < ⊤ :=
        lt_of_le_of_lt (measure_mono (by intro z hz; exact hz.2))
          measure_closedBall_lt_top
      exact hfinite.ne
  have hscaled_sublevel : strictLemniscateArea roots ≤
      lam.real {z : ℂ |
        (τ Set.univ).toReal * empirical_root_log roots z < 0} := by
    apply le_trans hsublevel_lam
    apply measureReal_mono
    · intro z hz
      change empirical_root_log roots z < 0 at hz
      exact mul_neg_of_pos_of_neg hτmass hz
    · exact (measure_mono (Set.subset_univ _)).trans_lt
        IsFiniteMeasure.measure_univ_lt_top |>.ne
  exact strictLemniscateArea_lt_of_areaTransfer roots lam
    (IsFiniteMeasure.measure_univ_lt_top (μ := lam)) (target_potential τ)
    (fun z ↦ (τ Set.univ).toReal * empirical_root_log roots z)
    0 1 ε one_pos hscaled_sublevel hintegrable
    (by simpa using htarget_lam) herror

theorem root_approximation_from_positive_output_draft
    (external : CapacityOneExternalInputs) (K : Set ℂ)
    (hK : IsCompact K) (hcap : external.pt1.capacity K = 1)
    (hpositive : PositivePotentialOutputConclusion external K) :
    RootApproximationStageConclusion K := by
  intro ε hε
  rcases hpositive (ε / 128) (by linarith) with ⟨positive⟩
  obtain ⟨m, hmpos, hmarea⟩ :=
    choose_positive_sublevel_margin external K hK (ε / 128) positive
      (by linarith)
  obtain ⟨R₀, hR₀, hHdisk₀⟩ :=
    choose_root_disk external K hK
  let R : ℝ := R₀ + 2
  have hR : 0 < R := by dsimp [R]; linarith
  have hHdisk : ∀ z, z ∈ external.pt1.filledHull K → ‖z‖ < R := by
    intro z hz
    exact lt_of_lt_of_le (hHdisk₀ z hz) (by dsimp [R]; linarith)
  obtain ⟨B, hBpos, hbuffer⟩ :=
    exterior_buffer_for_positive_measure external K hK hcap positive.measure
      positive.finite_mass positive.nonzero_mass positive.supportedOnK
      m hmpos R hR (ε / 32) (by linarith)
      (by
        intro B hB
        -- This is the local PT1 filled-hull q.e. transfer: adding a
        -- positive multiple of the equilibrium measure does not change the
        -- hull sublevel except on the PT1/PT3 null exceptional set.
        have hmarea64 : volume.real {z : ℂ |
            z ∈ external.pt1.filledHull K ∧
              (m : ℝ) * logPotential positive.measure z ≤ 1} < ε / 64 := by
          convert hmarea using 1 <;> ring
        have hbuffer64 := equilibrium_buffer_sublevel_control external K positive.measure
          hK hcap m hmpos B hB (ε / 64) (by linarith) positive.exceptional
          (polar_area_zero_real external.pt3 positive.exceptional
            positive.exceptional_isPolar)
          positive.potential_integrable_qe
          (by simpa [div_eq_mul_inv] using hmarea64)
        convert hbuffer64 using 1 <;> ring)
  let τ : Measure ℂ := (m : ℝ≥0∞) • positive.measure +
    ENNReal.ofReal B • external.pt1.equilibriumMeasure K
  have hmareaτ : volume.real {z : ℂ |
      z ∈ external.pt1.filledHull K ∧ target_potential τ z ≤ 1} < ε / 64 := by
    have hmarea64 : volume.real {z : ℂ |
        z ∈ external.pt1.filledHull K ∧
          (m : ℝ) * logPotential positive.measure z ≤ 1} < ε / 64 := by
      convert hmarea using 1 <;> ring
    simpa [target_potential, τ] using
      (equilibrium_buffer_sublevel_control external K positive.measure hK hcap m hmpos B
        hBpos (ε / 64) (by linarith) positive.exceptional
        (polar_area_zero_real external.pt3 positive.exceptional
          positive.exceptional_isPolar)
        positive.potential_integrable_qe
        (by simpa [div_eq_mul_inv] using hmarea64))
  have hmareaτlt : volume.real {z : ℂ |
      z ∈ external.pt1.filledHull K ∧ target_potential τ z < 1} < ε / 64 := by
    have hfinite : volume {z : ℂ |
        z ∈ external.pt1.filledHull K ∧ target_potential τ z ≤ 1} < ⊤ :=
      lt_of_le_of_lt (measure_mono (by intro z hz; exact hz.1))
        (finite_measure_compact external.pt1.filledHull K
          (external.pt1.filledHull_isCompact K hK))
    exact lt_of_le_of_lt
      (measureReal_mono (by
        intro z hz
        exact ⟨hz.1, le_of_lt hz.2⟩) hfinite.ne) hmareaτ
  have hbufferlt : volume.real {z : ℂ |
      z ∈ Metric.closedBall 0 R ∧ target_potential τ z < 1} < ε / 32 := by
    have hfinite : volume {z : ℂ |
        z ∈ Metric.closedBall 0 R ∧ target_potential τ z ≤ 1} < ⊤ :=
      lt_of_le_of_lt (measure_mono (by intro z hz; exact hz.1))
        measure_closedBall_lt_top
    exact lt_of_le_of_lt (measureReal_mono (by
      intro z hz
      exact ⟨hz.1, le_of_lt hz.2⟩) hfinite.ne) (by
        simpa [target_potential, τ] using hbuffer)
  have hτfinite : τ Set.univ < ⊤ := by
    exact finite_measure_add_smul external K m B (ε / 128) positive
      (external.pt1.equilibriumMeasure_isProbability K hK hcap) hBpos
  have hτnonzero : τ Set.univ ≠ 0 := by
    exact nonzero_measure_add_smul external K hK hcap m B (ε / 128) positive hBpos
  have hτsupported : τ Kᶜ = 0 := by
    exact supported_measure_add_equilibrium external K m B (ε / 128) positive hK hcap
  let μ : Measure ℂ := (τ Set.univ)⁻¹ • τ
  letI : IsProbabilityMeasure μ :=
    normalized_measure_isProbability τ hτfinite hτnonzero
  have hmasspos : 0 < (τ Set.univ).toReal :=
    ENNReal.toReal_pos hτnonzero hτfinite.ne
  obtain ⟨Ω, mΩ, Prob, X, hXmeas, hXlaw, hXindep, hProb,
      hstrong⟩ :=
    exists_empiricalRootApproximation R (le_of_lt hR) μ
    (integrable_normalized_logKernel external K τ μ hK hτfinite hτnonzero
      hτsupported (by rfl) R (by positivity) (fun z hz ↦ hHdisk z
          (external.pt1.subset_filledHull K hz)))
  obtain ⟨ω, hωsupport, hωstrong⟩ :=
    exists_supported_strong_law_path Prob μ X hXmeas hXlaw K
      (by simpa [μ] using
        normalized_support_compl_zero τ K hτsupported hτfinite hτnonzero)
      R (by positivity)
      hstrong
  let δ : ℝ := ε / 8
  let δemp : ℝ := δ / (τ Set.univ).toReal
  have hδpos : 0 < δ := by positivity
  have hδemppos : 0 < δemp := by positivity
  obtain ⟨q, hqpos, hqclose⟩ :=
    exists_positive_logKernel_empirical_prefix_of_path R (le_of_lt hR) μ X ω hωstrong
      δemp hδemppos
  let n : ℕ := q - 1
  have hnq : n + 1 = q := by omega
  let roots : Fin (n + 1) → ℂ := fun i ↦ X (Fin.cast hnq i) ω
  have hnclose0 : dist (empirical_root_lp_average R roots)
      (∫ a, (memLp_logKernelLp R (by positivity) a).toLp
        (fun z ↦ Real.log ‖z - a‖) ∂μ) <
      δ / (τ Set.univ).toReal := by
    rw [empirical_root_lp_average_eq_prefix_of_cast R (le_of_lt hR)
      hqpos hnq X ω]
    simpa [δemp] using hqclose
  have hnclose := scale_empirical_prefix_error τ hτfinite hτnonzero R (by positivity) μ
    roots δ hδpos hnclose0
  have hrootsK : ∀ i, roots i ∈ K := by
    intro i
    exact hωsupport _
  have hrootmargin : ∀ i, ‖roots i‖ ≤ R - 1 := by
    intro i
    have hiH : roots i ∈ external.pt1.filledHull K :=
      external.pt1.subset_filledHull K (hrootsK i)
    have hiR₀ : ‖roots i‖ < R₀ := hHdisk₀ _ hiH
    dsimp [R]
    linarith
  obtain ⟨hpolylog, htarget, hintegrable, hsublevel, herror⟩ :=
    root_prefix_area_data external K τ μ ε δ roots R hK (le_of_lt hR) hcap
      hτfinite hτnonzero hτsupported (by rfl) hrootsK hrootmargin
      (by exact lt_of_lt_of_le hmareaτlt (by linarith))
    (by exact lt_of_lt_of_le hbufferlt (by linarith)) hnclose hδpos hε
      (by dsimp [δ]; linarith)
  refine ⟨n, roots, hrootsK, ?_⟩
  exact root_prefix_strict_area_bound external K ε roots τ μ R
    hpolylog htarget hintegrable hsublevel herror
    hτfinite (ENNReal.toReal_pos hτnonzero hτfinite.ne) hε

/-! ## Final theorem: only the four external interfaces remain -/

theorem capacityOne_conditional_four_interfaces_draft
    (external : CapacityOneExternalInputs) :
    capacityOneFourInterfaceStatement external := by
  intro K hK hcap
  have hseparator : SeparatorOutputConclusion external K :=
    separator_from_ENT_PT1_draft external K hK hcap
  have hbalayage : FiniteBalayageOutputConclusion external K :=
    finite_circle_balayage_from_PT1_PT2_draft external K hK hcap
  have hpositive : PositivePotentialOutputConclusion external K :=
    positive_potential_from_separator_and_balayage_draft external K
      hseparator hbalayage
  exact capacityOne_infimum_stage K
    (root_approximation_from_positive_output_draft external K hK hcap
      hpositive)

end Formalization.EHP.FourInterfaceDraft
