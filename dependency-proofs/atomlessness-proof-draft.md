# Null-singleton and atomlessness proof draft

## Purpose

The real-valued Bochner potential can represent the classical extended-real
logarithmic potential only away from atoms at the singularity. This page
records how the A14 obligation can be discharged for the two source measures,
or how it can be bypassed when the source already gives an extended-real
identity.

## Equilibrium measure

Let `ω_K` be the equilibrium probability measure of a compact set with
positive capacity. Use the source theorem that its canonical logarithmic
energy is finite:

```text
I(ω_K) = ∬ log(1/|z-w|) dω_K(z)dω_K(w) < ∞.
```

Suppose `ω_K {a} = m > 0`. The product measure
`ω_K × ω_K` assigns mass `m²` to the singleton `{(a,a)}`. To make the
extended-real step explicit, truncate the source energy kernel from below:

```text
k_R(z,w) = max(log(1/|z-w|), -R).
```

On the diagonal, `k_R(a,a) ≥ R` (with the usual extended-real convention at
zero). Hence

```text
∫∫ k_R dω_K dω_K ≥ R m².
```

The Lean draft now fixes the energy kernel explicitly as
`log(1/|z-w|)`, with value `+∞` on the diagonal, and defines the iterated
signed EReal integral from that kernel. `FiniteLogEnergy` now explicitly
records finite inner negative parts, finite outer positive and negative
parts, and a finite total value; this prevents a totalized `∞ - ∞` from being
treated as a finite energy. The remaining source field is the actual
diagonal/product-measure theorem for this canonical energy, not an arbitrary
function named `logEnergy`. The finite-energy hypothesis supplies a finite
negative part, so monotone convergence of the positive truncations forces the
full energy to be `+∞` as `R → ∞`, contradicting finite energy.
Therefore

```text
∀ a : ℂ, ω_K {a} = 0.
```

This is the standard atomlessness proof. A formal implementation needs the
source finite-energy theorem, the product-measure singleton calculation, and
the truncated-kernel monotone-convergence lemma. None may be replaced by an
informal assertion that equilibrium measures “are usually nonatomic.”

## Exterior harmonic measure

Let `ω_a` be harmonic measure for the exterior domain with pole `a`. PT3
supplies the singleton-polar theorem using the nontrivial extended-real
witness `u(z)=log|z-a|` away from `a`, with `u(a)=-∞`, and its explicit finite
value at `a+1`. This local construction belongs to the PT3 subharmonic API;
it is not another harmonic-measure assumption. If the source harmonic-measure theorem
includes polar-set invisibility,

```text
N polar → ω_a N = 0,
```

then applying the PT3 singleton theorem to `{z}` gives

```text
ω_a {z} = 0
```

for every `z`. This is the exact condition needed at each logarithmic kernel
singularity. The source adapter must verify that its notion of polar set is
the same PT3 predicate and that the invisibility theorem applies to the
selected filled-hull/exterior domain. If the source gives only a q.e. identity
without polar-set invisibility, A14 remains open for that measure.

## Conversion consequence

For either `μ = ω_K` or `μ = ω_a`, fix `z` outside the named exceptional set.
If the source also supplies

```text
Integrable (fun w => Real.log ‖z-w‖) μ,
```

then the singleton-null result and the shared kernel-conversion draft imply

```text
extendedLogPotential μ z = (logPotential μ z : EReal).
```

The q.e. identity can then be converted to the real-valued interface used by
the current compiled theorem, with the same exceptional set.

## Direct extended-real alternative

If Saff--Totik or the selected balayage source already states the q.e.
potential identity using an extended-real logarithmic integral, the adapter
should retain that identity directly and use the real-valued conversion only
for those later steps that explicitly require a Bochner integral. In that
case, A14 is discharged by the source theorem rather than by proving
atomlessness.

## Status

Status: `needs-check`.

The deductions are complete conditional on finite equilibrium energy and
polar-set invisibility for harmonic measure. The exact source theorem and
Lean measure-theory implementation remain to be identified.
