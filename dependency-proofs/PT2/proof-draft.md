# PT2: complete exterior-balayage proof draft

## Status and scope

Status: `needs-check`.

This document derives the PT2 interface from the classical one-pole
balayage/harmonic-measure theorem, with all sign, domain, support, and
exceptional-set conversions exposed. The source theorem is treated as an
attributed mathematical input until it is formally proved or imported.

## Setup

Let `K` be compact with `cap(K)=1`, let `H=filledHull(K)`, and let
`Ω = ℂ \ H`. For `a ∈ Ω`, let `ω_a` be harmonic measure on the outer
boundary of `H` with pole `a`, viewed as a measure on `ℂ`.

The project convention is

```text
U^μ(z) = ∫ log |z-w| dμ(w).
```

The desired one-pole identity is

```text
U^{ω_a}(z) = log |z-a| - g_K(a)
```

quasi-everywhere on `H`.

## Source theorem package

Use the following precise form of the classical balayage theorem.

**B1 (balayage measure / harmonic measure).** Apply Saff's theorem directly
to `D=Ω` and `μ=δ_a`, and define `ω_a := (δ_a)^b`. Mass preservation makes
`ω_a` a probability measure and the source support field puts it on
`frontier(H)`. Calling this measure harmonic measure is an identification,
not an additional independent source assumption.

**B2 (one-pole balayage on the complement of the exterior domain).** Apply the
unbounded-domain balayage theorem to the exterior domain `Ω` and the unit
point mass `δ_a` with `a∈Ω`. In Saff's notation, equations (3.14)--(3.16)
give a boundary measure `ω_a` and a polar exceptional set `N_a` such that

```text
U_source^{ω_a}(z) = U_source^{δ_a}(z) + c_a
```

for quasi-every `z∉Ω`, with `c_a = g_Ω(a,∞)`. Since `Ω` is the unbounded
component of `ℂ\H`, its complement in the finite plane is exactly `H`.
Thus the source identity already has the whole filled hull as its q.e.
domain; no componentwise continuation is needed. Since
`U_source^{δ_a}(z)=log(1/|z-a|)` and `g_Ω(a,∞)=g_K(a)`, changing signs gives

```text
U^{ω_a}(z) = log |z-a| - g_K(a).
```

**B3 (common exceptional-set kernel finiteness and integrability).** The displayed Saff equations
must be read as statements about the genuine extended-real logarithmic
potential. Since `ω_a` is a finite measure carried by the compact outer
frontier and the right-hand side is finite on `H \\ N_a`, the local
componentwise-finiteness lemma in
[`../potential-kernel-integrability.md`](../potential-kernel-integrability.md)
then gives, for the same `N_a`,

```text
∫ |log |z-w|| dω_a(w) < ∞
```

for every `z∈H\N_a`, in the exact integrability sense required by the Lean
potential definition. The adapter must still prove the source really has this
extended-real integral semantics and must supply the singleton-null condition
needed for the conversion. Thus B3 is a local consequence of the source
identity plus A10/A14, not an additional unexamined harmonic-measure axiom.

**B4 (outer-boundary identification).** `frontier(H) ⊆ K` for compact `K`.
This is inherited from PT1's filled-hull theorem, not an independent PT2
assumption.

These are the only source facts used in the adapter.

## Derivation of the one-pole PT2 fields

Define `harmonicMeasure K a := ω_a` for compact capacity-one inputs, with an
arbitrary total extension elsewhere. Let `pt1` be a PT1 implementation.

For `IsCompact K`, `pt1.capacity K=1`, and `a∉pt1.filledHull K`, B1 gives
that `ω_a` is a probability measure. Its support lies on the outer boundary
`frontier(pt1.greenDomain K)`. The PT1 domain identity and
`frontier(Hᶜ)=frontier(H)` rewrite this as support on
`frontier(pt1.filledHull K)`, and PT1's frontier inclusion gives

```text
frontier(pt1.filledHull K) ⊆ K.
```

Therefore `ω_a Kᶜ = 0`, proving the PT2 support field.

B2 supplies a polar `N_a` and the required identity on `filledHull K \ N_a`;
B3 supplies the integrability field for the same exceptional set. The sign
conversion is already included in the displayed formula, so no additional
minus sign may be inserted in Lean.

## Finite superpositions

Let `a_1,…,a_m` be exterior poles and let `c_j ≥ 0` be finite weights. Define

```text
ν = Σ_{j=1}^m c_j ω_{a_j}.
```

For each pole choose the B2 exceptional set `N_j`. PT3 finite-union closure
gives that `N = ⋃_{j=1}^m N_j` is polar. For `z∈H\N`, every one-pole
identity holds, and linearity of the integral gives

```text
U^ν(z)
 = Σ_j c_j (log |z-a_j| - g_K(a_j)).
```

The same finite sum is integrable at `z`, because each summand is integrable
and the coefficients are finite. This is the exact finite-circle input used
by the main proof. No countable superposition or interchange of an infinite
sum and an integral is needed.

## Probability, mass, and support checks

Because each `ω_{a_j}` is a probability measure,

```text
ν(ℂ) = Σ_j c_j.
```

If at least one coefficient is positive, `ν` is nonzero. Since each summand
is carried by `K`, `ν(Kᶜ)=0`. These elementary facts are proved locally in
the current Lean `GreenBalayage` module and are not extra external inputs.

## Source and domain audit

Saff's equations (3.14)--(3.16) are the primary domain source for the active
adapter: they state the unbounded-domain correction q.e. on the complement of
the exterior domain, which is `H`. The full hypothesis/application table is
in [`saff-balayage-audit.md`](saff-balayage-audit.md). Saff--Totik, Theorem
II.4.4, supplies a standard cross-reference for harmonic measure/balayage.
Pritsker's equation (5.11) remains a normalization cross-check, but neither
cross-reference replaces the explicit domain and common-integrability audit.

Before an adapter is accepted, an auditor must verify:

1. whether the source exterior domain is exactly the unbounded component of
   `ℂ\filledHull(K)`, so that the complement in the source balayage theorem is
   the whole filled hull. If a source version gives only outer-support data,
   it is not interchangeable with the active Saff-domain theorem;
2. whether the harmonic measure is carried by the exact `frontier(H)` used by
   PT1;
3. whether the exceptional set is polar in the same PT3 sense;
4. whether the source's integrability statement uses the same exceptional set;
5. whether the source Green function has the same normalization at infinity.

## Formalization blockers

The current project has no Lean development of harmonic measure, Green domains,
or balayage. Moreover, the real-valued `logPotential` definition must not be
treated as an extended-real potential at kernel singularities. A faithful
implementation therefore needs either an extended-real potential API or a
proved theorem showing that the selected exceptional sets and measures make
the real-valued representation equivalent for every use here.

The current `Classical.choose` integrability field has the same named-set
problem as PT1. A boundary refactor should package the q.e. identity and its
integrability witness together. Until that is done, this document is a source-
normalized proof draft, not a claim that PT2 has been formalized.
