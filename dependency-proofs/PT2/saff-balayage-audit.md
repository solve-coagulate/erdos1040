# PT2 Saff balayage source audit

## Source anchor

E. B. Saff, *Logarithmic Potential Theory with Applications to Approximation
Theory*, Surveys in Approximation Theory 5 (2010), Section 3, “Balayage,”
PDF pp. 188–189, equations (3.14)–(3.16); archived as
`raw/references/saff-2010-logarithmic-potential-theory.pdf` and available at
[arXiv:1010.3760](https://arxiv.org/abs/1010.3760).

## Exact source hypotheses and outputs

Saff formulates the balayage theorem for an open set `D` with compact boundary
of positive capacity and a measure `μ` supported in `D`. The swept measure
`μ^b` is supported on `∂D` and preserves total mass. For the unbounded case,
the source identity is q.e. on the planar complement of `D` and has one
constant correction:

```text
U_source^(μ^b)(z) = U_source^μ(z) + c_D(μ),   q.e. on Dᶜ,
c_D(μ) = ∫ g_D(w,∞) dμ(w).
```

The source also notes that connected regular domains upgrade the q.e. identity
to every point of the complement, but the PT2 target only needs the q.e.
version and must not add regularity assumptions.

## Application to the EHP geometry

For compact capacity-one `K`, let `H = filledHull(K)` and
`Ω = ℂ \ H`. The application must prove, rather than assume:

1. `Ω` is the unbounded component of `ℂ \ H` and is open and connected;
2. `∂Ω = frontier(H)` is compact and has positive capacity;
3. for `a ∈ Ω`, `δ_a` is supported in `Ω`;
4. the PT1 `greenFunction K` is exactly `g_Ω(a,∞)`.

Define the project harmonic measure by

```text
ω_{K,a} := (δ_a)^b.
```

Saff’s mass and source outer-boundary support fields give that `ω_{K,a}` is a
probability measure supported on the source outer boundary. The Lean source
contract represents that boundary as `frontier(pt1.greenDomain K)`; PT1’s
domain identity rewrites it as `frontier(H)`, and PT1’s frontier theorem then
transfers this support to `K`.

Since `Ωᶜ = H` in the finite plane, Saff’s q.e. identity has the whole filled
hull as its domain. For the unit point mass, `c_D(δ_a)=g_Ω(a,∞)`. With the
project convention `U_project=-U_source`, the identity becomes

```text
U_project^(ω_{K,a})(z) = log |z-a| - g_K(a)
```

q.e. on `H`.

## What this source does not discharge

The source formulas use the classical extended-real logarithmic potential.
The refactored PT2 witness therefore records, on the same named exceptional
set, finiteness of both positive and negative canonical kernel integrals. The
source formulas do not, in the displayed theorem, bind the project’s real
Bochner integrability field to that set. The PT2 adapter still needs one of:

1. a source theorem giving a single polar set `N_{K,a}` on which both the q.e.
   identity and real-kernel integrability hold;
2. a local proof of that integrability outside the same exceptional set; or
3. an extended-real PT2 boundary, postponing conversion until a later theorem
   supplies the required null-singleton and integrability facts.

This is A13/A14, not a consequence of merely naming the Saff balayage measure.
The source/project polar convention is separately tracked as A15.

## Status

`source-text confirmed; local adapter checked`: the domain, mass/support
clauses, and sign translation are explicit and source-anchored; the exact
project domain identification, common exceptional-set integrability, and its
EReal/Bochner conversion remain unresolved at the source boundary.
