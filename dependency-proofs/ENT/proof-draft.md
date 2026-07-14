# ENT: complete adapter proof draft

## Status and scope

Status: `needs-check`.

This is a complete mathematical proof of the current Lean `ENT` record from
the exact separator contract used in Krishnapur--Lundberg--Ramachandran
(KLR), with the source theorem itself treated as an attributed external
result. KLR attributes the construction to Nazarov--Polterovich--Sodin,
*Sign and area in nodal geometry of Laplace eigenfunctions*, Section 6
(arXiv:math/0402412). It is not yet a Lean construction. The coefficient estimate appearing
in KLR is recorded for provenance but is not silently added to the current
boundary because the conditional theorem does not use it.

The cited NPS version is archived at
`raw/references/nazarov-polterovich-sodin-2005.pdf`; the archive records its
DOI and hash. This preserves the exact provenance used by the adapter without
turning the PDF into an unexamined formal import.
The archived KLR TeX source explicitly states the three active source clauses:
`E` is real on the real line, `|E(z)| ≤ c_1` on the right-half-plane strip,
and `E(x) \sim e^{e^x}` on the real axis. The source comparison is separated in
`raw/references/nps-section-6-audit.md`: NPS equations (6.3)--(6.4) establish
the construction provenance, while the exact real-axis and translated-strip
contract remains the KLR statement used as the adapter input.

## Source contract

Use the following statement, with the real axis embedded in `ℂ`:

There exist an entire function `E : ℂ → ℂ` and a constant `c_1 ≥ 0` such that:

1. `E` is real on `ℝ`, meaning `Im(E(x)) = 0` for every real `x`;
2. `‖E(z)‖ ≤ c_1` whenever `Re(z) > 0` and `|Im(z)| ≥ π/2`;
3. on the real axis,
   `E(x) / exp(exp(x)) → 1` as `x → +∞`.

The third item is the real-valued reading of KLR's `E(x) ~ e^{e^x}`. If the
source records the asymptotic as a complex ratio, first restrict it to real
arguments and then use item 1. The source also gives a Taylor coefficient
bound for `E(R+z)-E(R)`; that bound belongs to KLR's quantitative truncation
argument and is not required by the present `ENT` structure.

## Derivation of the Lean fields

Set `ent.E := E` and `ent.stripBound := c_1`.

### Entire regularity and reality

The source says that `E` is entire. By definition, an entire complex function
is complex differentiable at every point, so this is exactly
`Differentiable ℂ E`, the field `E_isEntire`.

The source's statement that `E` is real on the real axis is exactly
`∀ x : ℝ, Complex.im (E x) = 0`, the field `E_realOnReal`.

### Strip bound

For a complex number `z`, the source region is
`0 < Re(z) ∧ π/2 ≤ |Im(z)|`. With `stripBound = c_1`, item 2 is literally
the field

```text
∀ z, 0 < z.re → π / 2 ≤ |z.im| → ‖E z‖ ≤ stripBound.
```

No rotation, scaling, or change of strip is being hidden in this adapter.

### Positive real-part divergence

It remains to derive the field used by the proof,
`Tendsto (fun x : ℝ => (E x).re) atTop atTop`.

Define

```text
q(x) = (E(x)).re / exp(exp(x)).
```

By item 3, `q(x) → 1`. Let `C ∈ ℝ` be arbitrary. The neighborhood
`(1/2, ∞)` of `1` gives a threshold `X_1` such that, for `x ≥ X_1`,

```text
1/2 < q(x).
```

The function `x ↦ exp(exp(x))` tends to `+∞`. Therefore there is a threshold
`X_2` such that, for `x ≥ X_2`,

```text
2 C < exp(exp(x))
```

when `C > 0`; if `C ≤ 0`, replace `2 C` by `1`, which is enough because the
same lower bound gives a positive real part. For
`x ≥ max X_1 X_2`, the denominator is positive and

```text
(E(x)).re = q(x) * exp(exp(x))
         > (1/2) * exp(exp(x))
         > C.
```

Thus every upper ray is eventually mapped above `C`, which is precisely the
definition of the `atTop → atTop` limit. This proves `E_re_tendsToInfinity`.

The same argument with an additional eventual inequality `L < x` proves the
local helper used by the separator construction:

```text
∀ L C : ℝ, ∃ T, L < T ∧ C < (E T).re.
```

### Adapter theorem shape

The source-normalized adapter should have the following mathematical type:

```text
source_ENT_contract(E, c₁) → EntireSeparator.ENT
```

Its proof is the four paragraphs above. The only nontrivial library lemmas
needed by the Lean implementation are:

1. asymptotic convergence supplies an eventual lower bound `1/2 < q`;
2. `x ↦ exp(exp x)` tends to `atTop`;
3. eventual inequalities can be combined and converted to a `Tendsto` at
   `atTop`.

These are elementary order/filter lemmas, not additional mathematical input.

## Attribution boundary

The existence of `E` is attributed to the entire-function construction cited
by KLR (their discussion of the construction from Nazarov--Polterovich--Sodin,
Section 6). The adapter proves only the exact Lean consequences above. A
future implementation must either formalize that construction or import a
formally verified theorem with the attribution recorded in the module and
`index/source-bibliography.md`.

## Formalization hazards

- Do not replace positive-real divergence by `‖E(x)‖ → ∞`; the separator
  threshold uses a positive real part.
- Do not infer `E(x) > 0` from “real-valued” alone; positivity comes from the
  asymptotic ratio.
- Do not silently change `π/2`, the strict inequality on `Re(z)`, or the
  absolute value on `Im(z)`.
- The current `ENT` record is therefore an explicit external boundary, not a
  proof of the KLR/NPS existence theorem.
