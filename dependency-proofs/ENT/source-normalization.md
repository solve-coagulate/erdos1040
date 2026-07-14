# ENT source normalization and draft proof

## Status

needs-check: the reduction from the cited separator statement to the Lean ENT
record is drafted below. The separator construction itself remains an
attributed external theorem from Nazarov--Polterovich--Sodin, reported and
used by Krishnapur--Lundberg--Ramachandran (KLR).

## Exact source contract

The archived KLR TeX source, immediately before its equation (7), states that
an entire function E is real on the real axis, is bounded by a constant c1
when Re z > 0 and |Im z| >= pi/2, and satisfies E(x) ~ exp(exp(x)) as real x
tends to plus infinity. It also records a Taylor coefficient estimate used
by KLR's quantitative construction.

The underlying NPS article cited by KLR is now archived locally as
`raw/references/nazarov-polterovich-sodin-2005.pdf`; its provenance, DOI, and
SHA-256 are recorded in `raw/references/README.md`. The local copy is an audit
resource, not a formal proof import.
The precise comparison is recorded in
`raw/references/nps-section-6-audit.md`: NPS supplies the construction and
estimates (6.3)--(6.4), while KLR supplies the exact normalized ENT statement.
The adapter does not silently identify those two source statements.

The current Lean interface uses the first two analytic properties and the
positive-real-part divergence derived from the third. The coefficient estimate
is not an additional field of the conditional theorem.

## Draft derivation of the Lean fields

Assume the source theorem gives an entire `E` with the properties above. Set
`stripBound` equal to `c₁`. Entire-ness gives complex differentiability
everywhere; reality on the real axis gives `im (E x) = 0`; and the strip
estimate is exactly `E_boundedOnStrip`.

It remains to derive positive-real-part divergence rather than merely norm
divergence. Since `E(x)` is real and

    re(E(x)) / exp(exp(x)) -> 1,

there is `X₀` such that
`re(E(x)) > (1/2) exp(exp(x))` for `x ≥ X₀`. Given `C`, choose `X ≥ X₀`
with `(1/2) exp(exp(X)) > C`. Then `C < re(E X)`, and the filter statement
`Tendsto (fun x => (E x).re) atTop atTop` follows.

## Draft theorem shape

The intended adapter theorem is:

~~~text
theorem ent_from_klr_source
    (E : ℂ → ℂ)
    (hEntire : Entire E)
    (hReal : ∀ x : ℝ, im (E x) = 0)
    (c₁ : ℝ) (hStrip : ...)
    (hAsymptotic :
      Tendsto (fun x : ℝ => (E x).re / Real.exp (Real.exp x))
        atTop (𝓝 1)) :
    EntireSeparator.ENT := ...
~~~

The proof body should establish differentiability, reality, strip bound, and
positive-real divergence in that order. No unused source field should be added
to the current interface.

## Remaining checks

- Confirm the exact meaning of the source asymptotic, including eventual
  positivity rather than only absolute-value growth.
- Attribute the original NPS Section 6 construction if the source theorem is
  imported rather than reproved.
- Formalize the asymptotic-to-filter lemma in a standalone module.
- Do not use Real.log 0 = 0 or norm divergence as a substitute for the
  positive-real argument.
