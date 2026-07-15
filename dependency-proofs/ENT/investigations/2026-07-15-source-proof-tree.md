# A1 ENT source-to-proof-tree audit

## 1. Executive conclusion

A1 is **reducible to a finite set of exact external leaves**, but is not
locally proved. KLR gives the exact normalized three-clause contract before
(7). NPS Section 6.1 gives the underlying construction and estimates, but its
bounded Cauchy-transform estimate and the distributional `∂̄` identity are
compressed into prose. The source correspondence is therefore resolved at
the mathematical statement level and remains open at the proof/import level.

The already closed local work is the asymptotic-to-positive-real-part package
and the nonnegativity of the strip constant. No external construction is
hidden in those atoms.

## 2. Source correspondence table

| Target clause | Source location | Correspondence and translation | Missing hypothesis/check |
| --- | --- | --- | --- |
| Entire `E : ℂ → ℂ` | NPS §6.1, pp. 25–26, (6.5) and the sentence after it | NPS defines `u(z) = π⁻¹∫ exp(exp ζ) ∂̄χ(ζ)/(z−ζ) dA(ζ)` and `E=χ exp(exp z)−u`; the claim is that `E` is entire | Need a formal Cauchy-transform/`∂̄` theorem, integrability, and justification of the chosen cutoff |
| Strip bound | NPS (6.3), p. 25 | NPS `Π₊={x>0, |y|≤π/2}` and `|E|≤c₄` on `ℂ\Π₊`. The target region `x>0, |y|≥π/2` is contained in that complement, including equality at `|y|=π/2`; take `c₁=c₄` | Need boundedness of `u`; target uses strict `Re z>0` and non-strict `|Im z|≥π/2`, which is compatible with the NPS complement |
| Real-axis symmetry | KLR paragraph before (7) | KLR explicitly says `E` is real on the real line, i.e. `Im E(x)=0` | NPS’s displayed cutoff conditions do not explicitly state `χ(\bar z)=\overline{χ(z)}`. Either recover KLR’s source construction as the imported source statement or choose a real-valued conjugation-symmetric cutoff and prove the integral symmetry |
| Real asymptotic | NPS (6.4), p. 25, plus `|u|` bounded on p. 26; KLR before (7) writes `E(x)∼e^{e^x}` | For real `x>0`, (6.4) gives `|E(x)−e^{e^x}|≤c₄`; divide by the positive denominator `e^{e^x}` and use its divergence. The KLR `∼` is the ratio limit 1 on real `x→+∞` | Need the bounded-error-to-ratio lemma and, if using NPS directly, the restriction from complex modulus to the real-axis real-part ratio using real symmetry |

NPS’s `R`-translation and Taylor truncation after p. 26 are not A1 clauses;
they belong to NPS’s polynomial application and KLR’s coefficient estimate.

## 3. Depth-first proof tree

1. **A1 target — source-needed-for-decomposition.** Construct `E` and
   `c₁≥0` with the three clauses above. Dependencies: the NPS construction,
   KLR normalization, and elementary order/complex analysis. First unresolved
   branch: node 2.

2. **NPS construction formula — source-needed-for-decomposition.** Let
   `Π'={x>0, |y|≤2π/3}`, `Π''={x>−1, |y|≤4π/3}` and choose smooth `χ=1` on
   `Π'`, `χ=0` outside `Π''`, with bounded `∂̄χ`. Define `u` by (6.5) and
   `E=χ exp(exp z)−u`. The source is exact, but the analytic estimates are
   not decomposed in the paper. First unresolved leaves: 2a–2d.

   2a. **Cutoff — source-needed-for-decomposition.** Existence of a smooth
   bounded-derivative cutoff with the stated strip support and
   `χ(\bar z)=\overline{χ(z)}`. The support geometry is elementary; a precise
   bump-function construction is still to be written.

   2b. **Layer integrability/decay — needs-check.** On
   `Π''\Π'`, `|exp(exp ζ)|=exp(e^{Re ζ} cos(Im ζ))` decays in the unbounded
   directions because `cos y` is uniformly negative in the horizontal
   transition layer. This must be converted into an integrable majorant,
   including the denominator singularity when `z` lies in the layer.

   2c. **Cauchy transform identity — source-needed-for-decomposition.** For
   the area integral in (6.5), prove `∂̄u=exp(exp z)∂̄χ` with the displayed
   `1/π` normalization. This needs the precise Cauchy–Pompeiu/
   fundamental-solution theorem and hypotheses.

   2d. **Bounded transform — source-needed-for-decomposition.** Prove
   `sup_z |u(z)|<∞` from the layer majorant. The unbounded layer and the
   near-diagonal `1/|z−ζ|` kernel must both be handled; the source’s phrase
   “readily follows” is not a proof atom.

3. **Entirety — source-needed-for-decomposition.** From 2c and the product
   rule, `∂̄(χ exp(exp z)−u)=0`; Weyl/Morera regularity then gives an entire
   function. Dependencies: 2a–2c and a precise `∂̄` regularity theorem.

4. **NPS exterior estimate — source-needed-for-decomposition.** From 2d,
   prove (6.3) outside `Π₊`; inside `Π₊`, prove (6.4). Dependencies: 2d,
   `χ=0` outside `Π''`, `χ=1` on `Π'`, and boundedness of `χ`. First unresolved
   leaf: 2d.

5. **Real symmetry — needs-check.** With the symmetric cutoff, conjugate the
   integral in (6.5), prove `E(\bar z)=\overline{E(z)}`, and specialize to
   real `x`. Without that cutoff condition this does not follow from the
   NPS displayed hypotheses alone.

6. **Strip clause — local once node 4 is closed.** The target region is a
   subset of `ℂ\Π₊`; set `c₁=c₄`. Its nonnegativity is the closed local atom
   `A1StripBoundNonneg`.

7. **Asymptotic clause — local once node 4 is closed.** On real `x>0`, use
   (6.4), divide by `exp(exp x)>0`, and use
   `exp(exp x)→+∞` to obtain the ratio limit. The current elementary Lean
   atoms close positivity and growth; the bounded-error lemma itself remains
   to be packaged if NPS is used directly.

8. **Positive real-part growth — closed-local.** The existing adapter proves
   the ratio-to-`atTop` implication from the source-normalized real asymptotic.

## 4. Local proof atoms

The following are genuinely local and already have standalone Lean files:

* `0 < exp (exp x)` — `A1RealAsymptotic.lean`; proof: `Real.exp_pos`.
* `exp(exp x) → +∞` — `A1RealAsymptoticGrowth.lean`; proof: composition of
  `Real.tendsto_exp_atTop`.
* Ratio limit 1 gives eventual ratio `>1/2` —
  `A1RealAsymptoticEventuallyPositive.lean`; proof: neighborhood `Ioi 1/2`.
* Eventual ratio `>1/2` gives eventual positive real part —
  `A1RealPartEventuallyPositive.lean`; proof: `lt_div_iff₀` and positivity.
* Eventual positive real part gives eventual nonzero and positive norm —
  `A1RealAsymptoticEventuallyNe.lean` and
  `A1RealAsymptoticEventuallyNormPos.lean`.
* The ratio/asymptotic package gives real-part divergence and selectable
  thresholds — `ENTAdapter.lean.draft`, theorems
  `re_tendsToInfinity_of_klrSource` and
  `exists_real_re_gt_after_klrSource`.
* A nonempty strip estimate forces `0≤c₁` — `A1StripBoundNonneg.lean`; test
  point `1+(π/2)i`.

Each leaf imports `Mathlib` only, except the adapter, which imports
`Mathlib`, `EntireSeparator`, `ENTRefactored`, and `ENTSource`. The repository
records successful narrow checks for the standalone leaf files and reports no
project-defined axioms, `sorryAx`, or `admit`. The staging audit’s
`#print axioms` convention reports only foundational Lean/Mathlib axioms
(`propext`, `Classical.choice`, and `Quot.sound`) for the adapter/local
consequences; it does not turn `ENTSource.KLRSource` into an existence proof.

## 5. Leaf decision table

| Leaf | Decision |
| --- | --- |
| Denominator positivity | `closed-local` |
| Denominator divergence | `closed-local` |
| Eventual ratio lower bound | `closed-local` |
| Eventual positive real part | `closed-local` |
| Eventual nonzero/norm positive | `closed-local` |
| Strip constant nonnegative | `closed-local` |
| Ratio-to-real-part `atTop` adapter | `closed-local` in staging; source parameter remains explicit |
| Exact NPS cutoff with symmetry | `source-needed-for-decomposition` |
| Layer majorant and integrability | `needs-check` |
| Cauchy-transform `∂̄` identity | `source-needed-for-decomposition` |
| Uniform boundedness of `u` | `source-needed-for-decomposition` |
| Entirety and NPS estimates | `decompose-further` into the preceding leaves |
| KLR existence of the real-symmetric normalized `E` | `source-needed-for-decomposition` |

## 6. Source dossier and recursive decomposition

NPS §6.1 first defines `Π₊={x>0, |y|≤π/2}` and states that an entire `E`
satisfies (6.3) `|E|≤c₄` off `Π₊` and (6.4)
`|E−exp(exp z)|≤c₄` on `Π₊`. It then defines `Π'`, `Π''`, the cutoff, the
integral (6.5), and `E=χ exp(exp z)−u`. The source asserts the `∂̄` identity,
entirety, and boundedness of `u`; only the last is justified by the decay
formula for `|exp(exp z)|`.

KLR’s source TeX, lines 650–662 of `main.tex`, states the exact project
contract and separately records the coefficient estimate
`|a_k(R)|≤(c/log k)^k`. That estimate is not an A1 dependency. KLR’s lines
679–690 use the strip clause, confirming the strict/non-strict translation.

## 7. Counterchecks

* The NPS complement is `x≤0` or `|y|≥π/2`; the target requires only the
  intersection `x>0` and `|y|≥π/2`, so no translation or scaling is needed.
* Equality `|Im z|=π/2` is included in both the target and NPS complement.
  The inequality `Re z>0` remains strict.
* The strip estimate is a norm estimate; it does not imply real-axis
  positivity or real symmetry.
* `E(x)∼e^{e^x}` means a ratio limit, not merely norm divergence. The
  denominator is positive for every real `x` and tends to infinity.
* NPS initially assumes a real-positive maximum for a later translated
  function `G`; that assumption is not itself the A1 real-symmetry proof.
* The finite transition layer in `y` does not make the integral trivially
  bounded: the `1/(z−ζ)` singularity and the unbounded `x` direction still
  require estimates.

## 8. Handoff patch plan

1. Keep the existing ENT interface and add no adapter fields.
2. Retain this dossier and update the A1 proof tree with nodes 2a–2d.
3. Add one atom per cutoff, layer-majorant, Cauchy-transform, and boundedness
   lemma, promoting each to a narrow Lean file only after its human proof is
   complete.
4. Update the source ledger from “source-text confirmed” to “construction
   recovered; proof/import pending,” without changing A1 to proven.
5. Do not write Lean for nodes 2b–2d until the exact analytic hypotheses are
   fixed.

## 9. Proof-loop batch on ENT/A1 (2026-07-15)

Five source-decomposition advancements were completed without changing the
ENT interface: the cosine interval bound, one-dimensional double-exponential
tail integrability, finite-width tail lift, bounded horizontal-transition
mass, and far-field Cauchy-kernel domination. Each is recorded as a separate
atom under `atoms/`, with its source correspondence, dependencies, and exact
remaining measure/smooth-analysis interface. None is marked `proven`; no Lean
check was run because these children are not currently expressible in the
selected ENT formalization.

## 13. Proof-loop batch: five source decompositions (2026-07-15)

This batch made five separate source-path advancements under ENT/A1. The
elementary candidates already present in the tree were not duplicated;
instead, their parent obligations were refined with the following durable
children:

1. `A1-horizontal-transition-rectangle-cover` isolates the bounded rectangle
   containing the negative-horizontal part of the transition layer.
2. `A1-vertical-transition-finite-width` records the exact finite width of
   each vertical transition band.
3. `A1-tail-substitution-image` records the endpoint and image interval for
   `t = exp(x)/2` in the double-exponential tail substitution.
4. `A1-cauchy-near-diagonal-constant-comparison` isolates the uniform
   `2π M₀` comparison after translating the unit-disk singularity.
5. `A1-cauchy-far-field-total-mass-reduction` isolates the reduction of the
   far-field integral to total layer mass using `1/|z-w| ≤ 1`.

Each child has explicit dependency edges, source correspondence, and an
honest explanation that the current ENT package lacks the planar
measure/integration interface needed for a narrow Lean check. The affected
parents were updated with the new child edges. None is marked `proven` and no
`lean_file` is recorded.

## Not established

* Existence of the symmetric cutoff with all required quantitative bounds in
  the exact formal setting.
* Absolute/local integrability and uniform boundedness of the NPS integral.
* The normalized Cauchy-transform `∂̄` identity and the resulting entirety.
* A formally checked proof of NPS (6.3)–(6.4), KLR’s real symmetry, and the
  complete A1 existence theorem.

## 10. Proof-loop batch: five source decompositions (2026-07-15)

This batch made five separate source-path advancements under ENT/A1. No child
was locally expressible in the current Lean interface, so no narrow Lean
command was appropriate for these records:

1. `A1-horizontal-bump-normalization-integral` isolates positivity and finite
   normalization of the standard flat bump; it depends on endpoint flatness.
2. `A1-flat-bump-exponential-domination` records the polynomial-times-
   exponential endpoint limit used to prove flatness.
3. `A1-vertical-profile-derivative-support` isolates the support and boundedness
   of the derivative of the even vertical cutoff.
4. `A1-cutoff-dbar-product-calculation` records the coordinate product-rule
   computation for the convention `dbar=(partial_x+i partial_y)/2`.
5. `A1-cauchy-far-field-reciprocal-inequality` isolates the pointwise
   `1/|z-w|≤1` comparison and its nonnegative-integral consequence.

Each record has YAML dependency edges, a dated status-history observation, a
source correspondence, and an explicit reason that Lean checking is pending
the missing smooth-planar or area-measure interface.

## 11. Proof-loop batch: five source decompositions (2026-07-15)

This batch further split the Cauchy-transform obligation without changing the
ENT interface: measurable restriction of the punctured kernel, local polar
reduction, source-layer measurability, the exact local/far-field integral
split, and the cutoff-derived source contract. They are recorded in
`atoms/A1-cauchy-kernel-borel-on-complement.md`,
`atoms/A1-cauchy-local-polar-reduction.md`,
`atoms/A1-layer-source-measurability.md`,
`atoms/A1-cauchy-integral-split-interface.md`, and
`atoms/A1-cutoff-dbar-source-interface.md`. All remain
`source-needed-for-decomposition`: the repository does not yet provide the
planar smooth-analysis and area-integral interfaces needed for an honest
narrow Lean check.

## 12. Proof-loop batch: exact audit children (2026-07-15)

The next five exact missing child IDs from the live ENT audit were recovered
as separate source atoms:

1. `A1-cauchy-circle-normal-tangent-convention` records the quarter-turn
   relation between a circle's normal and positive tangent.
2. `A1-cauchy-clockwise-circle-derivative` computes the derivative and
   reciprocal cancellation for the clockwise inner-circle parameterization.
3. `A1-cauchy-complex-translation-measure` records preservation of planar
   Lebesgue measure by complex translation.
4. `A1-cauchy-reciprocal-positive-continuity` isolates continuity of the
   reciprocal on the positive half-line.
5. `A1-cauchy-translation-norm-identity` records the norm identity under
   `u=w-z`.

These exact children resolve their corresponding missing graph IDs. They
remain `source-needed-for-decomposition`; the current ENT interface has no
planar boundary or area-measure representation, so no Lean file or narrow
Lean check is claimed. The remaining audit blocker is the separate
`A1-exponential-tail-integrability` child.

## 14. Proof-loop batch: five source decompositions (2026-07-15)

This batch made five separate source-path advancements under ENT/A1. The
one-dimensional exponential tail was split into continuity/measurability;
the double-exponential tail received its corresponding regularity premise;
the vertical Tonelli step received its measurable finite-width product-region
child; the geometric layer split received its bounded-overlap/subadditivity
child; and the unit-disk polar evaluation received the radial
singularity/Jacobian cancellation child. Each record has explicit graph
dependencies, source correspondence, and an honest explanation that the
current package lacks the relevant measure/integral interface. No Lean file
or `lean_file` metadata was added.
