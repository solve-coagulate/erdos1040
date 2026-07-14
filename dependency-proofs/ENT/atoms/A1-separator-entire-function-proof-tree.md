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

### 2. Prove the series/function is entire

If the construction is given by a series or limit of entire functions:

1. Prove local uniform convergence on every compact subset of `ℂ`.
2. Apply the Weierstrass theorem to obtain an entire limit.
3. If the source uses products, prove nonvanishing/convergence conditions
   required by the product theorem instead.

Leaves/source obligation:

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

`source-required`.

The contract translation and A2 consequence are local bookkeeping. The
construction's convergence, strip estimate, and asymptotic remainder are the
unresolved source leaves. A source PDF or a compiled source record is not
acceptance evidence without these checks or a verified import.
