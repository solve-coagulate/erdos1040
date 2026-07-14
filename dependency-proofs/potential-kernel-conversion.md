# Shared logarithmic-kernel conversion draft

## Purpose

PT1 and PT2 currently expose a real-valued Bochner potential, while the
classical logarithmic potential is extended-real at the singularity:

```text
logKernelE(z,w) = log |z-w|,       w ≠ z,
logKernelE(z,z) = -∞.
```

This file records the adapter needed to move between those two conventions.
It is shared infrastructure, not a fifth external theorem. The conversion
must be proved once and consumed by both dependency adapters.

## Definitions

For a measure `μ` on `ℂ`, define the classical extended-real kernel by

```text
logKernelE z w : EReal :=
  if w = z then -∞ else (Real.log ‖z - w‖ : EReal).
```

Define `extendedLogPotential μ z` using the signed extended-real integral of
`logKernelE z`. The current project’s real-valued potential is

```text
logPotential μ z = ∫ w, Real.log ‖z - w‖ ∂μ.
```

The two definitions intentionally differ at `w = z`; in Lean,
`Real.log 0` is a finite totalized value, whereas the classical kernel is
`-∞`.

The current local mathlib checkout does not provide a signed `EReal` measure
integral under this name. It provides the ingredients—`EReal.toReal`, Borel
measurability, Bochner integrals of real-valued functions, and nonnegative
`lintegral`s—but the signed construction must be built locally. The intended
construction decomposes a finite-a.e. `EReal` function into positive and
negative `ENNReal` parts, integrates those parts with `lintegral`, and takes
their `EReal` difference only after proving that both parts are finite. The
non-`⊤` and non-`⊥` a.e. hypotheses are therefore part of the local API; they
cannot be inferred from `EReal.toReal` alone.

More explicitly, the draft definition is

```text
signedERealIntegral(f, μ)
  = coe(∫⁻ (f w).toENNReal dμ)
      - coe(∫⁻ (-f w).toENNReal dμ).
```

The proof order is:

1. establish measurability of both `toENNReal` parts and use
   `lintegral_congr_ae` to prove invariance under a.e. equality;
2. for a real integrable `f`, identify the two parts with
   `ofReal(max(f,0))` and `ofReal(max(-f,0))`;
3. apply the Bochner/`lintegral` conversion to those two nonnegative
   integrable functions;
4. use finiteness of both parts to rewrite the EReal difference as the
   coercion of `∫ f dμ`.

The finite-part hypotheses are essential: without them the expression can
contain an illegitimate `+∞-+∞` cancellation.

## Conversion theorem

The exact shared theorem should have the following mathematical shape:

```text
extendedLogPotential_eq_coe_logPotential
  (h_atom : μ {z} = 0)
  (h_integrable : Integrable (fun w => Real.log ‖z - w‖) μ) :
  extendedLogPotential μ z = (logPotential μ z : EReal).
```

An equivalent source theorem stated directly for an extended-real integral may
discharge this obligation without using the real-valued representation.

## Proof draft

1. Let `f w = Real.log ‖z-w‖`. The exceptional set on which the extended
   kernel is not the coercion of `f` is contained in the singleton `{z}`.
2. By `h_atom`, that singleton is `μ`-null. Therefore

   ```text
   logKernelE z =ᵐ[μ] (fun w => (f w : EReal)).
   ```

3. By `h_integrable`, the positive and negative parts of `f` have finite
   integrals. The signed extended-real integral of the coercion of `f` is
   therefore finite and equals the coercion of the Bochner integral:

   ```text
   ∫⁻⁺ (f : EReal) dμ - ∫⁻⁻ (f : EReal) dμ
     = (∫ f dμ : EReal).
   ```

4. Integral congruence under almost-everywhere equality identifies the
   extended integral of `logKernelE z` with the previous expression. Unfolding
   `logPotential` gives the displayed conversion theorem.

## Lean-shaped positive/negative-part proof

The current draft now writes the local proof in the same order as the
mathematical argument. For an integrable real function `f`, set

```text
f⁺(w) = max (f(w)) 0,
f⁻(w) = max (-f(w)) 0.
```

The proof establishes, in order:

1. `f⁺` and `f⁻` are strongly measurable as maxima of measurable functions;
2. `‖f⁺‖ ≤ ‖f‖` and `‖f⁻‖ ≤ ‖f‖` pointwise, so `Integrable.mono'` gives
   integrability of both parts;
3. `ofReal_integral_eq_lintegral_ofReal` identifies the two nonnegative
   lintegrals with the coercions of their Bochner integrals;
4. `EReal.real_coe_toENNReal` and `ENNReal.ofReal_max` identify the two
   `toENNReal` kernels with those positive and negative parts; and
5. pointwise `f⁺ - f⁻ = f`, followed by `integral_sub`, identifies the EReal
   difference with the coercion of the original integral.

The staging file
`formalization/Formalization/EHP/Dependencies/PotentialKernelConversion.lean.draft`
now contains this entire proof body, together with the separate a.e.
congruence theorem. The only expected technical adjustments after the
draft-first phase are theorem-name/coercion rewrites; the mathematical
content is no longer represented by an abstract API field. In particular,
`SignedERealIntegralAPI` is now constructed from these two local theorems in
`signedERealIntegralAPI_draft`; it is not an external mathematical input.

The proof must remain guarded by ordinary `Integrable` hypotheses. The
positive and negative parts are separately finite, so the EReal subtraction
never relies on an undefined `⊤ - ⊤` cancellation.

The formal proof must use the library’s actual signed extended-real integral
API and its theorem connecting an integrable real function with the coercion
of its integral. The four steps above are the complete mathematical argument;
the theorem names are a technical implementation detail to be resolved after
the boundary draft is frozen.

## Source obligations for the singularity condition

The condition `μ {z} = 0` is not automatic from “finite positive measure.” It
must be supplied by the source adapter or avoided by using an extended-real
potential throughout. The PT1/PT2 source audit therefore needs one of:

1. a theorem that the relevant equilibrium and harmonic-measure measures are
   atomless at every point where the conversion is used;
2. a theorem that the selected exceptional set removes every atom-bearing
   singularity, together with the resulting null-singleton statement; or
3. a direct extended-real identity from the cited source, so no conversion is
   required for that field.

For the finite-circle part, the source conversion is only applied at points
where the corresponding kernel-integrability field is already available. No
argument may infer the extended-real identity merely from the fact that the
real-valued integral is defined.

## Local Lean work package

The staging draft (kept outside the Lake graph and directly checked)
`formalization/Formalization/EHP/Dependencies/PotentialKernelConversion.lean.draft`
names the two local bridge theorems that must be proved from that positive /
negative-part construction:

```text
signedERealIntegral_congr_ae
signedERealIntegral_coe_integral_of_integrable
```

They are technical implementation targets, not hidden mathematical inputs.
The source-dependent inputs remain only the singleton-nullness and
integrability hypotheses displayed in the conversion theorem.

## Audit status

Status: `open`.

The current compiled conditional theorem is internally a theorem about the
real-valued interface. This conversion package is required before its PT1/PT2
fields can be claimed to be faithful representations of classical
potential-theory statements. No `Real.log 0 = 0` shortcut is permitted.
