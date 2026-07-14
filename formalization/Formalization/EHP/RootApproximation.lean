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
open Filter
open scoped ENNReal Topology ProbabilityTheory Function

universe u v

namespace Formalization.EHP

/-- The planar logarithmic kernel on a fixed closed disk, packaged as an
`L¹` element. This is the form needed for the Banach-valued strong law. -/
noncomputable def logKernelLp (R : ℝ) (_hR : 0 ≤ R) (a : ℂ) := by
  haveI : Fact (1 ≤ (1 : ℝ≥0∞)) := ⟨by norm_num⟩
  exact (memLp_one_iff_integrable.mpr
    ((locallyIntegrable_log_norm_sub a).integrableOn_isCompact
      (isCompact_closedBall (0 : ℂ) R))).toLp (fun z : ℂ ↦ Real.log ‖z - a‖)

/-- The `Lp` target used by the fixed-disk kernel is given its Borel
measurable-space structure explicitly. Mathlib's `Lp` is an additive
subgroup type and does not install this instance automatically. -/
noncomputable instance logKernelLpMeasurableSpace (R : ℝ) :
    MeasurableSpace (Lp (α := ℂ) ℝ 1
      (volume.restrict (Metric.closedBall 0 R))) :=
  borel _

instance logKernelLpBorelSpace (R : ℝ) :
    BorelSpace (Lp (α := ℂ) ℝ 1
      (volume.restrict (Metric.closedBall 0 R))) :=
  ⟨rfl⟩

/-- The fixed-disk logarithmic kernel is `L¹`-integrable. -/
theorem memLp_logKernelLp (R : ℝ) (_hR : 0 ≤ R) (a : ℂ) :
    MemLp (fun z : ℂ ↦ Real.log ‖z - a‖) 1 (volume.restrict (Metric.closedBall 0 R)) := by
  exact memLp_one_iff_integrable.mpr
    ((locallyIntegrable_log_norm_sub a).integrableOn_isCompact
      (isCompact_closedBall (0 : ℂ) R))

/-- The fixed-disk logarithmic kernel varies continuously in `L¹` as the
center moves. -/
theorem tendsto_logKernelLp (R : ℝ) (hR : 0 ≤ R) (a : ℂ) :
    Filter.Tendsto (fun b : ℂ ↦
      (memLp_logKernelLp R hR b).toLp (fun z : ℂ ↦ Real.log ‖z - b‖))
      (𝓝 a) (𝓝 ((memLp_logKernelLp R hR a).toLp (fun z : ℂ ↦ Real.log ‖z - a‖))) := by
  have hT :
      Filter.Tendsto (fun b : ℂ ↦
        eLpNorm (fun z : ℂ ↦ Real.log ‖z - b‖ - Real.log ‖z - a‖) 1
          (volume.restrict (Metric.closedBall 0 R))) (𝓝 a) (𝓝 0) := by
    simpa using tendsto_eLpNorm_logKernel_restrict R hR a
  exact (Lp.tendsto_Lp_iff_tendsto_eLpNorm''
      (fi := 𝓝 a)
      (f := fun b : ℂ ↦ fun z : ℂ ↦ Real.log ‖z - b‖)
      (f_ℒp := fun b : ℂ ↦ memLp_logKernelLp R hR b)
      (f_lim := fun z : ℂ ↦ Real.log ‖z - a‖)
      (f_lim_ℒp := memLp_logKernelLp R hR a)).2 hT

/-- The fixed-disk logarithmic kernel is continuous as an `Lp`-valued map. -/
theorem continuous_logKernelLp (R : ℝ) (hR : 0 ≤ R) :
    Continuous (fun a : ℂ ↦
      (memLp_logKernelLp R hR a).toLp (fun z : ℂ ↦ Real.log ‖z - a‖)) := by
  rw [continuous_iff_continuousAt]
  intro a
  simpa [ContinuousAt] using tendsto_logKernelLp R hR a

/-- The fixed-disk logarithmic kernel is measurable as an `Lp`-valued map. -/
theorem measurable_logKernelLp (R : ℝ) (hR : 0 ≤ R) :
    Measurable (fun a : ℂ ↦
      (memLp_logKernelLp R hR a).toLp (fun z : ℂ ↦ Real.log ‖z - a‖)) :=
  (continuous_logKernelLp R hR).measurable

/-- A probability measure carried by a compact set integrates the
`L¹`-valued logarithmic-kernel map.  This removes the final local integrability
obligation from the empirical strong-law application; it does not use any of
the capacity-theory interfaces. -/
theorem integrable_logKernelLp_of_compact_support
    (R : ℝ) (hR : 0 ≤ R) (μ : Measure ℂ) [IsProbabilityMeasure μ]
    (K : Set ℂ) (hK : IsCompact K) (hKae : μ Kᶜ = 0) :
    Integrable (fun a : ℂ ↦
      (memLp_logKernelLp R hR a).toLp
        (fun z : ℂ ↦ Real.log ‖z - a‖)) μ := by
  let f : ℂ → Lp (α := ℂ) ℝ 1
      (volume.restrict (Metric.closedBall 0 R)) := fun a ↦
    (memLp_logKernelLp R hR a).toLp
      (fun z : ℂ ↦ Real.log ‖z - a‖)
  have hf_cont : Continuous f := by
    simpa [f] using continuous_logKernelLp R hR
  have hf_on : IntegrableOn f K μ :=
    hf_cont.continuousOn.integrableOn_compact hK
  have hK_mem : ∀ᵐ a ∂μ, a ∈ K := by
    rw [ae_iff]
    change μ Kᶜ = 0
    exact hKae
  change Integrable f (μ.restrict K) at hf_on
  rw [Measure.restrict_eq_self_of_ae_mem hK_mem] at hf_on
  simpa [f] using hf_on

/-- Draft strong-law bridge: once an i.i.d. sequence with the right law is
given, composing with an integrable Banach-valued observable gives almost sure
convergence of empirical averages to the mean.

This is the proof skeleton the later endgame will instantiate; the theorem is
stated in full now so the surrounding overlay can be translated before the
remaining technical details are polished. -/
theorem strongLaw_comp {α E Ω : Type*} [MeasurableSpace α] [MeasurableSpace E]
    [MeasurableSpace Ω] [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
    [BorelSpace E] {μ : Measure α} [IsProbabilityMeasure μ] {P : Measure Ω}
    [IsProbabilityMeasure P] {X : ℕ → Ω → α}
    (hXmeas : ∀ i, Measurable (X i)) (hXlaw : ∀ i, ProbabilityTheory.HasLaw (X i) μ P)
    (hXindep : ProbabilityTheory.iIndepFun X P) (f : α → E) (hf : Integrable f μ) :
    ∀ᵐ ω ∂P,
      Tendsto (fun n : ℕ ↦ (n : ℝ)⁻¹ •
          (∑ i ∈ Finset.range n, f (X i ω)))
        atTop (𝓝 (∫ x, f x ∂μ)) := by
  let Y : ℕ → Ω → E := fun n ω ↦ f (X n ω)
  have hYlaw : ∀ i, ProbabilityTheory.HasLaw (Y i) (Measure.map f μ) P := by
    intro i
    have hflat : ProbabilityTheory.HasLaw f (Measure.map f μ) μ := ⟨hf.1.aemeasurable, rfl⟩
    exact hflat.comp (hXlaw i)
  have hYint : Integrable (Y 0) P := by
    have hmp : MeasurePreserving (X 0) P μ := (hXlaw 0).measurePreserving (hXmeas 0)
    exact hmp.integrable_comp_of_integrable hf
  have hYindep : ProbabilityTheory.iIndepFun Y P := by
    refine hXindep.comp₀ (fun _ ↦ f) (fun i ↦ (hXmeas i).aemeasurable) ?_
    intro i
    simpa [Y, (hXlaw i).map_eq] using hf.1.aemeasurable
  have hYpair : Pairwise ((· ⟂ᵢ[P] ·) on Y) := fun i j hij => hYindep.indepFun hij
  have hYident : ∀ i, ProbabilityTheory.IdentDistrib (Y i) (Y 0) P P := by
    intro i
    exact ProbabilityTheory.HasLaw.identDistrib (hYlaw i) (hYlaw 0)
  have hsl :
      ∀ᵐ ω ∂P,
        Tendsto (fun n : ℕ ↦ (n : ℝ)⁻¹ •
            (∑ i ∈ Finset.range n, Y i ω))
          atTop (𝓝 (P[Y 0])) :=
    ProbabilityTheory.strong_law_ae Y hYint hYpair hYident
  have hmean : P[Y 0] = ∫ x, f x ∂μ := by
    simpa [Y] using (hXlaw 0).integral_comp hf.1
  filter_upwards [hsl] with ω hω
  simpa [Y, hmean] using hω

/-- An existence version of the Banach-valued strong law: every integrable
observable on a probability space admits an i.i.d. sampling space on which the
empirical averages converge almost surely to its mean.

This is the exact wrapper needed for the empirical-root approximation step. -/
theorem exists_strongLaw_comp {α : Type u} {E : Type v} [MeasurableSpace α]
    [MeasurableSpace E]
    [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E] [BorelSpace E]
    (μ : Measure α) [IsProbabilityMeasure μ] (f : α → E) (hf : Integrable f μ) :
    ∃ Ω : Type u,
      ∃ _ : MeasurableSpace Ω, ∃ P : Measure Ω, ∃ X : ℕ → Ω → α,
        (∀ i, Measurable (X i)) ∧ (∀ i, ProbabilityTheory.HasLaw (X i) μ P) ∧
          ProbabilityTheory.iIndepFun X P ∧ IsProbabilityMeasure P ∧
          ∀ᵐ ω ∂P,
            Tendsto (fun n : ℕ ↦ (n : ℝ)⁻¹ •
                (∑ i ∈ Finset.range n, f (X i ω)))
              atTop (𝓝 (∫ x, f x ∂μ)) := by
  rcases ProbabilityTheory.exists_iid (ι := ℕ) μ with
    ⟨Ω, mΩ, P, X, hXmeas, hXlaw, hXindep, hP⟩
  refine ⟨Ω, mΩ, P, X, hXmeas, hXlaw, hXindep, hP, ?_⟩
  exact strongLaw_comp (μ := μ) hXmeas hXlaw hXindep f hf

/-- The fixed-disk logarithmic kernel admits an empirical strong-law
realization in `L¹`. This is the concrete specialization needed for the root
approximation route. -/
theorem exists_strongLaw_logKernelLp (R : ℝ) (hR : 0 ≤ R)
    (μ : Measure ℂ) [IsProbabilityMeasure μ]
    (hf : Integrable (fun a : ℂ ↦
      (memLp_logKernelLp R hR a).toLp
        (fun z : ℂ ↦ Real.log ‖z - a‖)) μ) :
    ∃ Ω : Type,
      ∃ _ : MeasurableSpace Ω, ∃ P : Measure Ω, ∃ X : ℕ → Ω → ℂ,
        (∀ i, Measurable (X i)) ∧ (∀ i, ProbabilityTheory.HasLaw (X i) μ P) ∧
          ProbabilityTheory.iIndepFun X P ∧ IsProbabilityMeasure P ∧
          ∀ᵐ ω ∂P,
            Tendsto (fun n : ℕ ↦ (n : ℝ)⁻¹ •
                (∑ i ∈ Finset.range n,
                  (memLp_logKernelLp R hR (X i ω)).toLp
                    (fun z : ℂ ↦ Real.log ‖z - X i ω‖)))
              atTop
              (𝓝 (∫ a, (memLp_logKernelLp R hR a).toLp
                (fun z : ℂ ↦ Real.log ‖z - a‖) ∂μ)) := by
  rcases exists_strongLaw_comp (μ := μ)
      (f := fun a : ℂ ↦ (memLp_logKernelLp R hR a).toLp
        (fun z : ℂ ↦ Real.log ‖z - a‖))
      (hf := hf) with
    ⟨Ω, mΩ, P, X, hXmeas, hXlaw, hXindep, hP, hsl⟩
  refine ⟨Ω, mΩ, P, X, hXmeas, hXlaw, hXindep, hP, ?_⟩
  simpa using hsl

/-- The empirical-root approximation step in its final, application-facing
form: fixed-disk logarithmic kernels admit equal-weight strong-law
approximations by i.i.d. samples from any probability measure on `ℂ`. -/
theorem exists_empiricalRootApproximation (R : ℝ) (hR : 0 ≤ R)
    (μ : Measure ℂ) [IsProbabilityMeasure μ]
    (hf : Integrable (fun a : ℂ ↦
      (memLp_logKernelLp R hR a).toLp
        (fun z : ℂ ↦ Real.log ‖z - a‖)) μ) :
    ∃ Ω : Type,
      ∃ _ : MeasurableSpace Ω, ∃ P : Measure Ω, ∃ X : ℕ → Ω → ℂ,
        (∀ i, Measurable (X i)) ∧ (∀ i, ProbabilityTheory.HasLaw (X i) μ P) ∧
          ProbabilityTheory.iIndepFun X P ∧ IsProbabilityMeasure P ∧
          ∀ᵐ ω ∂P,
            Tendsto (fun n : ℕ ↦ (n : ℝ)⁻¹ •
                (∑ i ∈ Finset.range n,
                  (memLp_logKernelLp R hR (X i ω)).toLp
                    (fun z : ℂ ↦ Real.log ‖z - X i ω‖)))
              atTop
              (𝓝 (∫ a, (memLp_logKernelLp R hR a).toLp
                (fun z : ℂ ↦ Real.log ‖z - a‖) ∂μ)) := by
  simpa using exists_strongLaw_logKernelLp (R := R) hR μ hf

/- The compact-support specialization supplies the integrability hypothesis
from the preceding local theorem, leaving only the probability and support
conditions needed by the empirical-root application. -/
theorem exists_empiricalRootApproximation_of_compact_support
    (R : ℝ) (hR : 0 ≤ R) (μ : Measure ℂ) [IsProbabilityMeasure μ]
    (K : Set ℂ) (hK : IsCompact K) (hKae : μ Kᶜ = 0) :
    ∃ Ω : Type,
      ∃ _ : MeasurableSpace Ω, ∃ P : Measure Ω, ∃ X : ℕ → Ω → ℂ,
        (∀ i, Measurable (X i)) ∧ (∀ i, ProbabilityTheory.HasLaw (X i) μ P) ∧
          ProbabilityTheory.iIndepFun X P ∧ IsProbabilityMeasure P ∧
          ∀ᵐ ω ∂P,
            Tendsto (fun n : ℕ ↦ (n : ℝ)⁻¹ •
                (∑ i ∈ Finset.range n,
                  (memLp_logKernelLp R hR (X i ω)).toLp
                    (fun z : ℂ ↦ Real.log ‖z - X i ω‖)))
              atTop
              (𝓝 (∫ a, (memLp_logKernelLp R hR a).toLp
                (fun z : ℂ ↦ Real.log ‖z - a‖) ∂μ)) := by
  exact exists_empiricalRootApproximation R hR μ
    (integrable_logKernelLp_of_compact_support R hR μ K hK hKae)

/-! ## Deterministic finite-prefix extraction -/

/-- A convergent sequence has a finite prefix element within every positive
tolerance of its limit. This is the deterministic extraction used after the
almost-sure strong law: it does not add a rate assumption or a heartbeat
bound. -/
theorem exists_prefix_within_of_tendsto {E : Type*} [PseudoMetricSpace E]
    {f : ℕ → E} {y : E} (h : Filter.Tendsto f Filter.atTop (𝓝 y))
    (δ : ℝ) (hδ : 0 < δ) :
    ∃ n : ℕ, dist (f n) y < δ := by
  have hev : ∀ᶠ n : ℕ in Filter.atTop, dist (f n) y < δ := by
    rw [Metric.tendsto_nhds] at h
    exact h δ hδ
  exact Filter.Eventually.exists hev

/-- A convergent sequence has a positive-index prefix within every positive
tolerance. The positivity condition is needed because the empirical average
uses `(n : ℝ)⁻¹`; the zero-index prefix is not a valid root family. -/
theorem exists_positive_prefix_within_of_tendsto
    {E : Type*} [PseudoMetricSpace E]
    {f : ℕ → E} {y : E} (h : Filter.Tendsto f Filter.atTop (𝓝 y))
    (δ : ℝ) (hδ : 0 < δ) :
    ∃ n : ℕ, 0 < n ∧ dist (f n) y < δ := by
  have hdist : ∀ᶠ n : ℕ in Filter.atTop, dist (f n) y < δ := by
    rw [Metric.tendsto_nhds] at h
    exact h δ hδ
  have hpos : ∀ᶠ n : ℕ in Filter.atTop, 0 < n := by
    exact eventually_atTop.2 ⟨1, fun n hn => hn⟩
  rcases (hdist.and hpos).exists with ⟨n, hn_dist, hn_pos⟩
  exact ⟨n, hn_pos, hn_dist⟩

/-- A concrete finite empirical prefix exists along any strong-law sample path
at any requested `L¹` tolerance. The prefix indices are the repeated roots
that will form the finite root family in the next endgame layer. -/
theorem exists_logKernel_empirical_prefix_of_path
    {Ω : Type u} [MeasurableSpace Ω]
    (R : ℝ) (hR : 0 ≤ R) (μ : Measure ℂ)
    [IsProbabilityMeasure μ] (X : ℕ → Ω → ℂ) (ω : Ω)
    (hω : Filter.Tendsto
      (fun n : ℕ ↦ (n : ℝ)⁻¹ •
        (∑ i ∈ Finset.range n,
          (memLp_logKernelLp R hR (X i ω)).toLp
            (fun z : ℂ ↦ Real.log ‖z - X i ω‖)))
      Filter.atTop
      (𝓝 (∫ a, (memLp_logKernelLp R hR a).toLp
        (fun z : ℂ ↦ Real.log ‖z - a‖) ∂μ)))
    (δ : ℝ) (hδ : 0 < δ) :
    ∃ n : ℕ,
      dist ((n : ℝ)⁻¹ •
        (∑ i ∈ Finset.range n,
          (memLp_logKernelLp R hR (X i ω)).toLp
            (fun z : ℂ ↦ Real.log ‖z - X i ω‖)))
        (∫ a, (memLp_logKernelLp R hR a).toLp
          (fun z : ℂ ↦ Real.log ‖z - a‖) ∂μ) < δ := by
  exact exists_prefix_within_of_tendsto hω δ hδ

/-- The positive-index form of the empirical-prefix extraction theorem. -/
theorem exists_positive_logKernel_empirical_prefix_of_path
    {Ω : Type u} [MeasurableSpace Ω]
    (R : ℝ) (hR : 0 ≤ R) (μ : Measure ℂ)
    [IsProbabilityMeasure μ] (X : ℕ → Ω → ℂ) (ω : Ω)
    (hω : Filter.Tendsto
      (fun n : ℕ ↦ (n : ℝ)⁻¹ •
        (∑ i ∈ Finset.range n,
          (memLp_logKernelLp R hR (X i ω)).toLp
            (fun z : ℂ ↦ Real.log ‖z - X i ω‖)))
      Filter.atTop
      (𝓝 (∫ a, (memLp_logKernelLp R hR a).toLp
        (fun z : ℂ ↦ Real.log ‖z - a‖) ∂μ)))
    (δ : ℝ) (hδ : 0 < δ) :
    ∃ n : ℕ, 0 < n ∧
      dist ((n : ℝ)⁻¹ •
        (∑ i ∈ Finset.range n,
          (memLp_logKernelLp R hR (X i ω)).toLp
            (fun z : ℂ ↦ Real.log ‖z - X i ω‖)))
        (∫ a, (memLp_logKernelLp R hR a).toLp
          (fun z : ℂ ↦ Real.log ‖z - a‖) ∂μ) < δ := by
  exact exists_positive_prefix_within_of_tendsto hω δ hδ

/-- The strong-law specialization yields an actual positive finite empirical
prefix, not merely an almost-everywhere convergence statement. -/
theorem exists_positive_empirical_logKernel_prefix
    (R : ℝ) (hR : 0 ≤ R) (μ : Measure ℂ)
    [IsProbabilityMeasure μ]
    (hf : Integrable (fun a : ℂ ↦
      (memLp_logKernelLp R hR a).toLp
        (fun z : ℂ ↦ Real.log ‖z - a‖)) μ)
    (δ : ℝ) (hδ : 0 < δ) :
    ∃ Ω : Type, ∃ _ : MeasurableSpace Ω, ∃ P : Measure Ω,
      ∃ X : ℕ → Ω → ℂ, ∃ ω : Ω, ∃ n : ℕ,
        0 < n ∧
        dist ((n : ℝ)⁻¹ •
          (∑ i ∈ Finset.range n,
            (memLp_logKernelLp R hR (X i ω)).toLp
              (fun z : ℂ ↦ Real.log ‖z - X i ω‖)))
          (∫ a, (memLp_logKernelLp R hR a).toLp
            (fun z : ℂ ↦ Real.log ‖z - a‖) ∂μ) < δ := by
  rcases exists_empiricalRootApproximation R hR μ hf with
    ⟨Ω, mΩ, P, X, hXmeas, hXlaw, hXindep, hP, hstrong⟩
  obtain ⟨ω, hω⟩ := hstrong.frequently.exists
  rcases exists_positive_logKernel_empirical_prefix_of_path
      R hR μ X ω hω δ hδ with ⟨n, hn, hdist⟩
  exact ⟨Ω, mΩ, P, X, ω, n, hn, hdist⟩

/-- An i.i.d. sampling path can be chosen with every sample in a full-measure
support set. This is the support-on-`K` step needed before turning a positive
empirical prefix into a root family. -/
theorem exists_sample_path_all_mem_of_measure_zero_compl
    {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω)
    [IsProbabilityMeasure P] (μ : Measure ℂ)
    (X : ℕ → Ω → ℂ) (hXmeas : ∀ i, Measurable (X i))
    (hXlaw : ∀ i, ProbabilityTheory.HasLaw (X i) μ P)
    (K : Set ℂ) (hK : μ Kᶜ = 0) :
    ∃ ω : Ω, ∀ i, X i ω ∈ K := by
  have hKae : ∀ᵐ z ∂μ, z ∈ K := by
    apply ae_iff.2
    change μ Kᶜ = 0
    exact hK
  have hi : ∀ i, ∀ᵐ ω ∂P, X i ω ∈ K := by
    intro i
    exact (hXlaw i).measurePreserving (hXmeas i) |>.quasiMeasurePreserving.tendsto_ae hKae
  have hall : ∀ᵐ ω ∂P, ∀ i, X i ω ∈ K := ae_all_iff.2 hi
  obtain ⟨ω, hω⟩ := hall.frequently.exists
  exact ⟨ω, hω⟩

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

/-- The finite root-log sum is an `L¹` representative on every closed disk.
This is the concrete `MemLp` instance needed when the empirical `Lp` average
is compared with the polynomial logarithm. -/
theorem memLp_rootLogSum_restrict (R : ℝ) {n : ℕ} (roots : Fin n → ℂ) :
    MemLp (rootLogSum roots) 1
      (volume.restrict (Metric.closedBall 0 R)) := by
  exact memLp_one_iff_integrable.mpr (integrable_rootLogSum_restrict R roots)

/-- Scalar `L¹` distance is exactly the metric distance between the associated
`Lp` classes. This is the conversion needed after extracting an empirical
prefix from the Banach-valued strong law. -/
theorem integral_abs_sub_eq_dist_toLp
    {α : Type*} [MeasurableSpace α] (μ : Measure α)
    (f g : α → ℝ)
    (hf : MemLp f 1 μ) (hg : MemLp g 1 μ)
    (hfg : Integrable (fun x ↦ f x - g x) μ) :
    (∫ x, |f x - g x| ∂μ) =
      dist (hf.toLp f) (hg.toLp g) := by
  letI : Fact (1 ≤ (1 : ℝ≥0∞)) := ⟨by norm_num⟩
  rw [Lp.dist_def]
  have hnorm :
      eLpNorm (⇑(hf.toLp f) - ⇑(hg.toLp g)) 1 μ =
        eLpNorm (fun x ↦ f x - g x) 1 μ := by
    apply eLpNorm_congr_ae
    filter_upwards [hf.coeFn_toLp, hg.coeFn_toLp] with x hfx hgx
    simp [hfx, hgx]
  rw [hnorm, eLpNorm_one_eq_lintegral_enorm]
  rw [← ofReal_integral_norm_eq_lintegral_enorm hfg]
  simp only [Real.norm_eq_abs]
  rw [ENNReal.toReal_ofReal]
  exact integral_nonneg_of_ae (Filter.Eventually.of_forall fun x => abs_nonneg _)

/-- Specialization of the `Lp`/scalar distance identity to a finite root-log
sum. The target representative is kept abstract so this lemma can be used
for either a normalized logarithmic potential or an empirical average. -/
theorem integral_abs_sub_rootLogSum_eq_dist_toLp
    (R : ℝ) {n : ℕ} (roots : Fin n → ℂ) (f : ℂ → ℝ)
    (hf : MemLp f 1 (volume.restrict (Metric.closedBall 0 R)))
    (hfg : Integrable (fun z ↦ f z - rootLogSum roots z)
      (volume.restrict (Metric.closedBall 0 R))) :
    (∫ z, |f z - rootLogSum roots z|
      ∂(volume.restrict (Metric.closedBall 0 R))) =
      dist (hf.toLp f)
        ((memLp_rootLogSum_restrict R roots).toLp (rootLogSum roots)) := by
  exact integral_abs_sub_eq_dist_toLp
    (volume.restrict (Metric.closedBall 0 R)) f (rootLogSum roots) hf
    (memLp_rootLogSum_restrict R roots) hfg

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
