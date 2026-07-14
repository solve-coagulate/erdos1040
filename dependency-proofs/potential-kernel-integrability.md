# Logarithmic-kernel integrability bridge

## Purpose

This is the local bridge for the PT1/PT2 integrability field. It
explains when a source theorem stated with the genuine extended-real
logarithmic potential supplies the real-valued Bochner integrability needed by
the current Lean boundary. It is not a replacement for the source balayage or
equilibrium theorem.

## Exact local statement

For a measure `μ` on `ℂ` and a fixed `z`, use the genuine signed
extended-real kernel

```text
k_z(w) = log |z-w|,
k_z(z) = -∞.
```

Assume both positive and negative canonical kernel integrals are finite:

```text
∫⁻ (k_z w).toENNReal dμ ≠ ∞
and
∫⁻ (-k_z w).toENNReal dμ ≠ ∞.
```

Then

```text
Integrable (fun w => Real.log ‖z-w‖) μ.
```

If additionally `μ {z} = 0`, the extended-real integral equals the coercion
of the real Bochner integral:

```text
extendedLogPotential μ z = (logPotential μ z : EReal).
```

The null-singleton condition is stated separately because it is what removes
the `-∞` value of the classical kernel on a μ-null set. It must come from
finite energy, polar-set invisibility, or a source theorem; it must not be
simulated with `Real.log 0 = 0`.

## Proof draft

The Lean draft proves this without a compact-support argument. Write the
positive and negative parts of the real kernel as

```text
∫⁻ (k_z w).toENNReal dμ - ∫⁻ (-k_z w).toENNReal dμ.
```

The two hypotheses are exactly the finiteness of the corresponding integrals
of these parts. Measurability is obtained by defining the logarithm
piecewise on the complement of the singular singleton, where it is
continuous. The positive and negative parts are then integrable separately,
and their difference is the real kernel. No compact-support or finite-mass
assumption is silently introduced at this step.

Finally, under `μ {z}=0`, change the kernel on the singleton `{z}` to the
classical extended-real value without changing either lower integral. The
standard positive/negative-part conversion for a real integrable function
then identifies the signed `EReal` difference with the coercion of its
Bochner integral.

## Application to PT2

For `K` compact capacity one and `a` exterior, Saff’s balayage source gives a
finite extended-real identity on `H \ N_{K,a}`. The target

```text
log |z-a| - g_K(a)
```

is finite there. If the source potential is the genuine integral of the
balayaged probability measure and that measure is carried by the compact
outer frontier, the local lemma above supplies real-kernel integrability on
the same `N_{K,a}`. The remaining source/application checks are:

1. the source's q.e. identity is indeed for the genuine extended potential;
2. the balayaged measure is finite and carried by the compact frontier;
3. `N_{K,a}` is polar in the selected PT3 convention; and
4. `μ {z}=0` for the conversion, either from polar-set invisibility or a
   direct source theorem.

Thus B3 is not silently assumed as an independent harmonic-measure field if
these four facts are proved. If the source only gives a formal potential
notation without componentwise finite canonical kernel integrals, B3 remains
a source obligation and this local lemma cannot be invoked.

## Application to PT1

The same bridge applies to the equilibrium measure on `H=filledHull(K)`.
Frostman’s identity gives a finite constant on the q.e. set; the adapter must
also expose the corresponding componentwise kernel finiteness. The equilibrium
measure’s singleton-null property is still separately justified by the finite
energy argument in [`atomlessness-proof-draft.md`](atomlessness-proof-draft.md).

## Lean-shaped contract

The shared draft proves the following local theorems, with the extended
potential and its signed-integral construction fixed by
`PotentialKernelConversion.lean.draft`:

```text
integrable_of_finite_pos_neg :
  AEStronglyMeasurable f μ →
  (∫⁻ w, ENNReal.ofReal (f w) ∂μ) ≠ ∞ →
  (∫⁻ w, ENNReal.ofReal (-f w) ∂μ) ≠ ∞ →
  Integrable f μ

log_kernel_integrable_of_finite :
  μ {z} = 0 → logKernelFinite μ z →
  Integrable (fun w => Real.log ‖z - w‖) μ

extendedLogPotential_eq_coe_logPotential_of_integrable :
  ∀ μ z,
    μ {z} = 0 →
    Integrable (fun w => Real.log ‖z - w‖) μ →
    extendedLogPotential μ z = (logPotential μ z : EReal)
```

These local theorems are not axioms imported from PT1 or PT2. The conversion
theorem is also tracked in the shared kernel package. The remaining
source-level task is to supply `logKernelFinite` and the null-singleton
theorem from genuine potential theory.

The source-witness record is indexed by the shared project predicate
`isPolar : Set ℂ → Prop`; it does not carry a private polarity predicate. This
matches the PT3-indexed `QEPotentialWitness` and prevents the integrability
bridge from silently accepting an exceptional set that PT3 would not regard
as polar.

## Drafted shared constructor

The Lean draft now includes `extendedWitness_to_realWitness`. It takes an
`ExtendedQEPotentialWitness` whose atomlessness field is attached to the same
named exceptional-set complement as its identity and componentwise
finiteness. It constructs the stronger `QEPotentialWitness` by applying the
local kernel theorem and shared conversion theorem. This keeps the source
obligations explicit without reintroducing a theorem-shaped integrability API.

## Status

`needs-check`: the local positive/negative-part and kernel measurability proofs
are directly checked. The source-level component-finiteness, atomlessness, and
genuine extended-potential semantics remain `needs-check`.
