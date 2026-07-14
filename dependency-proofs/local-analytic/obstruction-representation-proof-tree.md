# Obstruction implies representation: depth-first proof tree

## Target composite claim

If a probability measure `λ` on the filled hull has logarithmic potential at
most zero q.e. on `K`, then `λ` and the equilibrium measure `ω` have the same
moments on polynomial functions.

## Recursive decomposition

```text
obstruction ⇒ polynomial representation
├─ define h = U^λ - U^ω on Ω = ℂ \ H
│  ├─ both potentials are finite/harmonic on Ω
│  ├─ equal total masses cancel the logarithmic term at infinity
│  ├─ h extends to the sphere point ∞ with h(∞)=0
│  └─ h is bounded above on Ω∪{∞}
├─ establish the q.e. boundary upper bound
│  ├─ source/PT3 converts the exceptional set to one polar set
│  ├─ U^λ ≤ 0 on K outside that set
│  ├─ U^ω = 0 q.e. on H at capacity one (A7)
│  └─ boundary limsup of h is ≤ 0 at the usable boundary points
├─ apply the q.e. maximum principle
│  ├─ exact domain and boundary hypotheses for Ω
│  ├─ bounded-above harmonic function hypothesis
│  └─ conclude h ≤ 0 on Ω∪{∞}
├─ use the strong maximum principle
│  ├─ h(∞)=0, so the upper bound is attained
│  ├─ the sphere-domain Ω∪{∞} is connected/open
│  └─ conclude h ≡ 0 on Ω
├─ differentiate exterior potentials
│  ├─ local uniform convergence/differentiation under the measure integral
│  ├─ derivative of log(z-w) is 1/(z-w)
│  └─ equality of Cauchy transforms on Ω
├─ extract moments at infinity
│  ├─ expand 1/(z-w) as Σ w^n/z^(n+1) outside a disk
│  ├─ justify uniform or dominated termwise integration
│  └─ identify equal Laurent coefficients with ∫w^n dλ = ∫w^n dω
└─ extend monomial equality to P(H)
   ├─ linearity gives equality for complex polynomials
   └─ if the target is a closure, match the required polynomial approximation
```

## Depth-first leaf order

1. Establish the exact harmonicity and finiteness hypotheses for logarithmic
   potentials off the support.
2. Match the source q.e. boundary maximum principle and the PT3 polarity
   convention; this is not supplied by the phrase “q.e.”
3. Prove the sphere-domain topology and strong maximum principle application.
4. Prove differentiation under the integral for exterior points.
5. Prove the Laurent expansion with a uniform remainder bound and interchange
   the finite/infinite sum with the measure integral.
6. Close the final polynomial linearity/approximation step.

The first major source leaves are the q.e. maximum principle and the capacity-
one equilibrium identity. The Cauchy/Laurent branch is separate elementary
complex analysis and must not be hidden inside the potential-theory citation.

## Status and evidence

The composite human argument is in
[`atoms/obstruction-implies-representation.md`](../../atoms/obstruction-implies-representation.md)
and its investigation trail is
[`2026-07-10-discretization-and-collar-tests.md`](../../investigations/2026-07-10-discretization-and-collar-tests.md).
It remains conditional-human-assembly until these leaves are closed.
