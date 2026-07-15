---
id: "A1-separator-entire-function-proof-tree"
package: "ENT"
kind: "structural"
status: "unclassified"
depends_on: []
history: [{"status": "unclassified", "date": "2026-07-15", "observation": "imported from existing Markdown status"}]
---

# A1 separator entire function: depth-first proof tree

## Target

Construct an entire `E : ℂ -> ℂ` and `c₁ >= 0` satisfying the exact KLR
contract:

1. `Im(E(x)) = 0` for real `x`;
2. `||E(z)|| <= c₁` when `Re z > 0` and `|Im z| >= π/2`;
3. `E(x)/exp(exp x) -> 1` as real `x -> +infinity`.

The target is the KLR statement preceding equation (7), attributed there to
Nazarov--Polterovich--Sodin Section 6. This tree keeps source provenance and
the actual construction separate.

## Tree

### 1. Normalize the source statement

1. Locate the NPS construction formula and identify its variables and
   constants.
2. Locate KLR's statement and compare its strip, half-plane inequality,
   asymptotic notation, and real-axis convention with the NPS formula.
3. Translate any variable shift or scaling explicitly and prove that the
   translated function has the exact `π/2` strip used here.

Leaves/source obligation:

- exact NPS formula and convergence domain;
- exact KLR-to-project variable translation;
- proof that the translated constant is finite and nonnegative.

### 2. Recover and prove the NPS Cauchy-transform construction

NPS §6.1, pp. 25--26, defines `Π'`, `Π''`, a smooth cutoff `χ`,

```text
u(z) = (1/π) ∬_{Π''\Π'} exp(exp ζ) ∂̄χ(ζ)/(z−ζ) dA(ζ),
E(z) = χ(z) exp(exp z) − u(z).
```

The source states `∂̄u = exp(exp z)∂̄χ`, hence `E` is entire, and says that
`u` is bounded because `|exp(exp ζ)|=exp(e^x cos y)` decays rapidly in the
layer. This is a finite-area integral construction, not a power-series leaf.

Children:

1. construct a conjugation-symmetric cutoff with bounded `∂̄χ`
   ([source atom](A1-symmetric-cutoff-source.md)). The explicit product
   formula and derivative bound are recorded in
   [A1-cutoff-bump-derivative-bound](A1-cutoff-bump-derivative-bound.md);
2. prove a layer majorant and local integrability of the Cauchy kernel
   ([source atom](A1-layer-majorant-source.md)). The measure split is now
   recorded in [A1-layer-integrability-split](A1-layer-integrability-split.md),
   with the singular and far-field estimates isolated in
   [A1-cauchy-near-diagonal-polar-integrability](A1-cauchy-near-diagonal-polar-integrability.md)
   and [A1-cauchy-far-field-integrable-tail](A1-cauchy-far-field-integrable-tail.md);
3. prove the normalized Cauchy-transform `∂̄` identity
   ([source atom](A1-cauchy-transform-dbar-source.md)). Its sign and
   normalization obligations are isolated in
   [A1-cauchy-dbar-sign-normalization](A1-cauchy-dbar-sign-normalization.md);
4. prove uniform boundedness of `u`
   ([source atom](A1-cauchy-transform-bounded-source.md)).

The construction boundary is further split into the exact formula and domain
([A1-nps-cauchy-formula-domain](A1-nps-cauchy-formula-domain.md)), the
diagonal convention
([A1-nps-kernel-diagonal-interpretation](A1-nps-kernel-diagonal-interpretation.md)),
the entirety assembly
([A1-nps-entirety-assembly](A1-nps-entirety-assembly.md)), the real-axis
symmetry ([A1-nps-real-axis-symmetry](A1-nps-real-axis-symmetry.md)), and the
strip-bound translation
([A1-nps-strip-bound-translation](A1-nps-strip-bound-translation.md)).

Only after these children are closed can one apply the analytic regularity
theorem to obtain entirety. The exact recursive audit is in
[`2026-07-15-source-proof-tree.md`](../investigations/2026-07-15-source-proof-tree.md).
The assembly step is recorded separately in
[A1-entirety-and-source-estimates](A1-entirety-and-source-estimates.md).

The former series-oriented decomposition is retained only as a later,
separate leaf for NPS’s Taylor coefficient estimate, which is not part of A1.

If a construction is instead given by a series or limit of entire functions:

1. Prove local uniform convergence on every compact subset of `ℂ`.
2. Apply the Weierstrass theorem to obtain an entire limit.
3. If the source uses products, prove nonvanishing/convergence conditions
   required by the product theorem instead.

Leaves/source obligation for that separate quantitative route:

- coefficient or term bounds sufficient for compact-uniform convergence;
- the exact complex-analysis convergence theorem used;
- agreement of the resulting function with the source's notation.

This is the first likely substantial external construction leaf; it is not
represented by the word “entire” alone.

### 3. Prove real-axis symmetry

1. Show the coefficients or source construction are real-symmetric, e.g.
   `E(conj z) = conj(E z)`.
2. Restrict to real `x` and conclude `Im(E x)=0`.

Leaves:

- conjugation of the source series/product;
- uniqueness of locally uniform analytic limits, if needed;
- elementary complex conjugation arithmetic.

### 4. Prove the translated-strip bound

1. Rewrite the source estimate on the project region
   `Re z > 0` and `|Im z| >= π/2`.
2. Bound each construction term, or invoke the exact source estimate after
   checking the region translation.
3. Take a finite constant `c₁` independent of `z` in that region.

Leaves/source obligation:

- source estimate on the full unbounded strip, not only on compact subsets;
- strict-versus-nonstrict boundary convention;
- norm convention and any dependence of the bound on translated constants.

### 5. Prove the real asymptotic

1. Isolate the leading term on the real axis.
2. Bound the remainder relative to `exp(exp x)`.
3. Show the relative remainder tends to zero and conclude
   `E(x)/exp(exp x) -> 1`.
4. If the source gives only a real-valued asymptotic, record that explicitly;
   do not infer a complex ratio without proof.

Leaves/source obligation:

- leading-term estimate and remainder estimate from NPS/KLR;
- positivity of the real denominator;
- exact filter/asymptotic translation to the project statement.

### 6. Package A1

Combine steps 2–5 into the exact A1 record. A2 may then derive positive-real
growth from the ratio asymptotic by its independent elementary proof.

## Honest status

`source-needed-for-decomposition`.

The contract translation and A2 consequence are local bookkeeping. The
construction's Cauchy-transform identity, boundedness, symmetry, strip
estimate, and asymptotic remainder still require recursive proof atoms. The
curated source dossier is provenance and decomposition input, not acceptance
evidence or an opaque import.
