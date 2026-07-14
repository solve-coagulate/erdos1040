# Finite exterior-circle realization: depth-first proof tree

## Target composite claim

Approximate the centered harmonic polynomial `Re P - ∫Re P dω` on the filled
hull by the potential of a finite positive sum of one-pole exterior balayage
measures.

## Recursive decomposition

```text
finite exterior-circle realization
├─ choose an exterior circle
│  ├─ compact H is bounded
│  └─ choose R with H ⊂ D(0,R)
├─ compute the continuous circle target
│  ├─ define s(t) from the coefficients of P
│  ├─ prove s is continuous, bounded, and has the required mean
│  ├─ prove the Fourier expansion of log‖z-Re^{it}‖ for ‖z‖<R
│  ├─ integrate the finite Fourier sum term by term
│  └─ identify the centered target q(z)
├─ make a positive circle measure
│  ├─ choose M > ‖s‖∞
│  ├─ prove M+s(t)>0
│  └─ define λ=(M+s(t))dt/(2π) and compute its mass
├─ discretize λ by finitely many atoms
│  ├─ F(z,a)=log‖z-a‖-g(a) is continuous on H×C_R
│  │  ├─ H and C_R are compact
│  │  ├─ the sets are disjoint with positive distance
│  │  └─ Green continuity on the exterior circle (A9)
│  ├─ choose a finite arc partition with small uniform oscillation
│  ├─ set w_j=λ(I_j) and prove w_j>0
│  └─ bound the uniform discretization error by η
├─ sweep each finite atom
│  ├─ apply A11/A12 one-pole balayage to each a_j
│  ├─ obtain positive probability measures supported on ∂H⊂K
│  ├─ form β=Σ_j w_jω_{a_j}
│  └─ use finite linearity of potentials
├─ combine exceptional sets
│  ├─ each one-pole identity has a polar N_j
│  ├─ finite-union polarity is A5
│  └─ outside ⋃N_j the exact finite-sum identity holds
└─ combine errors
   ├─ uniform discretization error is <η
   └─ the q.e. finite-sum potential differs from the target by <η
```

## Depth-first leaf order

1. Close the finite Fourier/logarithm expansion, including its convergence
   domain and sign convention.
2. Close compact-product continuity and positive-distance estimates.
3. Close finite arc partition and positive-weight measure calculations.
4. Use the A11/A12 source atoms for each one-pole sweep.
5. Use the A5 finite-union atom and finite measure linearity.

The finite version is preferable to the whole-measure version for a future
formalization because it avoids an infinite superposition/interchange. It
still does not eliminate the one-pole source theorem or the Fourier leaf.

## Status and evidence

The composite human proof is in
[`atoms/finite-exterior-circle-realization.md`](../../atoms/finite-exterior-circle-realization.md),
with the continuous construction in
[`atoms/exterior-circle-harmonic-realization.md`](../../atoms/exterior-circle-harmonic-realization.md).
It remains conditional-human-assembly until the listed leaves are closed.
