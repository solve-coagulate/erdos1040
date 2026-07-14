# PT2 source implementation: proof-body draft

## Status

`in-progress`. The adapter wiring and staged source contracts compile; the
remaining work is the formal or attributed implementation of harmonic measure
and one-pole balayage.

## Construction order

Fix compact capacity-one `K`, set `H := filledHull K`, and let
`Ω := Hᶜ`. For `a ∈ Ω`, let `ω_a` be harmonic measure on the outer boundary
of `H` with pole `a`.

1. The harmonic-measure source gives that `ω_a` is a probability.
2. Its source outer-boundary support implies the Lean contract
   `ω_a (frontier H)ᶜ = 0`.
3. PT1 gives `frontier H ⊆ K`; monotonicity transfers support to `K`.
4. The exterior-domain balayage theorem gives one named polar set `N_a` and
   an extended-real identity on `H \ N_a`.
5. The source finiteness statement, together with the shared local
   conversion, supplies the real-kernel integrability and Bochner identity on
   the same `H \ N_a`.

The active route applies the unbounded-domain theorem with `Ω` itself. Its
complement is the whole filled hull, so the q.e. identity does not require an
unproved continuation across individual bounded components.

## Sign calculation

The source uses `log(1/|z-w|)`. For the point mass at `a`, its potential is
`log(1/|z-a|)`. Balayage gives the source correction by the Green value
`g_K(a)`. Negating the source identity gives the project identity

```text
U_project^(ω_a)(z) = log |z-a| - g_K(a)
```

on `H \ N_a`. The minus sign in front of `g_K(a)` is forced by this
conversion and must not be changed when assembling finite superpositions.

## Named witness and finite superposition

The source field is represented by

```lean
ExtendedQEPotentialWitness pt3.isPolar (harmonicMeasure K a) H
  (kernel.extendedLogPotential (harmonicMeasure K a)) target
```

The witness also carries componentwise kernel finiteness and atomlessness on
the same named exceptional-set complement. This keeps the q.e. identity and
the real-potential conversion on one auditable source boundary.

where `target z` is the EReal coercion of
`Real.log ‖z-a‖ - pt1.greenFunction K a`. For finitely many poles, take the
finite union of the named exceptional sets using PT3 closure. On the
complement, sum the finitely many identities and use finite-sum linearity;
no infinite interchange is present.

The measure calculation is elementary: probability gives the mass of each
summand, finite nonnegative weights preserve positivity, and support on `K`
is preserved by finite addition. These facts are local Lean proofs, not extra
balayage inputs.

## Remaining source proofs

The source audit must still establish the exact exterior domain, outer-boundary
support, common exceptional-set integrability, the shared polar convention,
and the source Green normalization. The cited Saff equations and the
Saff--Totik cross-reference are recorded in `saff-balayage-audit.md`; they are
not treated as Lean proofs merely by naming them.
