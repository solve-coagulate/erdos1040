# Discretization Proof and Green-Collar Tests

## Status

inconclusive

## Date

2026-07-10

## Primary Question

Which parts of the proposed Green-level and measure-to-roots routes can be
validated directly, and which elementary shortcuts fail?

## Read First

- [`atoms/root-counting-approximation.md`](../atoms/root-counting-approximation.md)
- [`strategies/green-level-strategy.md`](../strategies/green-level-strategy.md)
- [`atoms/balayage-potential-identity.md`](../atoms/balayage-potential-identity.md)

## Assumptions and Conventions

- `U^sigma(z)=integral log|z-a| d sigma(a)`.
- `D_R` denotes a fixed closed disk of finite planar area.
- In the collar test, `H=closed(D)`, `K=boundary(D)`, and the exterior Green
  function is `g(z)=log|z|`.

## Attempt

1. **Root-counting approximation.** For compact `K`, define
   `F(a)=log|.-a|` as an element of `L^1(D_R)`. This map is continuous: if
   `K` is in `D_A`, truncate `log|z|` outside `D_(R+A+2)` and use continuity
   of translations in `L^1(C)`.
2. If `mu=tau/tau(K)`, compactness and uniform continuity of `F` give finite
   partitions of `K` on which `F` oscillates by at most any prescribed error.
   Approximate the finitely many cell masses by rational numbers with a common
   denominator `n`, and replace each cell by its chosen representative,
   repeated according to its numerator. The resulting equal-weight empirical
   measures `mu_n` satisfy `U^(mu_n)->U^mu` in `L^1(D_R)`.
3. For `P_n=product_j(z-a_(n,j))` and `M_n=n/tau(K)`, one has exactly
   `M_n^(-1) log|P_n|=tau(K) U^(mu_n)->U^tau` in `L^1(D_R)`.
4. **Exterior buffer.** On `Omega=C\H`, put `g=U^omega`; it is continuous and
   strictly positive. The sets `{g<2alpha} cap D_R` decrease to the empty set
   as `alpha` decreases to zero. Since `U^nu` is locally `L^1`, the sets
   `{U^nu<-T} cap D_R` have area tending to zero as `T` tends to infinity.
   After choosing `alpha` and then `B`, off the union of these two open sets
   one has `B g+U^nu>=B alpha>0`. This proves the exterior-buffer lemma with
   no boundary regularity assumption.
5. **`L^1` cone bridge.** If `1` lies outside `closure(C+N)`, separate it from
   that closed convex cone by `g in L^infinity(L)`. Cone scaling yields
   `integral g>0` and `integral gq<=0` on `C+N`. Testing against all
   nonpositive functions gives `g>=0`; testing the point-source potentials
   gives `U^(g dA)(a)<=0` for every `a in K`. After normalization this is the
   forbidden absolutely continuous obstruction. The contradiction proves the
   closure statement, and the area conclusion follows by Chebyshev.
6. **Obstruction implies representation.** Let
   `h=U^lambda-U^omega` on `Omega=C\H`. It is harmonic, bounded above, and
   tends to zero at infinity because both measures have mass one. At regular
   boundary points outside the polar exceptional set, upper semicontinuity and
   the hypothesis give `limsup h<=0`. The quasi-everywhere boundary maximum
   principle gives `h<=0`; because `h(infinity)=0`, the strong maximum
   principle gives `h=0`. Equality of exterior Cauchy transforms and their
   Laurent coefficients proves equality of all polynomial moments.
7. **Conditional assembly.** Given a measure positive on all but small area of
   `H`, scale it so that its `1/m` sublevel set is nearly the zero sublevel
   set. The exterior-buffer argument supplies a strictly positive margin on
   the exterior. Root counting and area transfer then give monic polynomials
   with arbitrarily small unit lemniscates. If `area(H)=0`, take
   `nu=omega` to meet the conditional hypothesis.
8. **Obstruction-deletion assembly.** If a compact `L` of almost full area
   carries no absolutely continuous equilibrium representative, the proved
   obstruction lemma converts this to the hypothesis of the `L^1` bridge.
   Its positive measure, the exterior buffer, and root approximation prove
   `mu(K)=0` with no further unproved analytic step.
9. **Diameter shortcut.** A pair of roots separated by two does not by itself
   yield a shrinking construction: on `K=boundary(D)`, the polynomials
   `(z^2-1)^m` all have the same unit sublevel set `{|z^2-1|<1}`.
10. **Green-collar sweep.** For `R=e^t>1`, sweep each point mass on `|a|=R`
   to `boundary(D)`. The swept potential on `closed(D)` is
   `log|z-a|-log R`. Averaging the point masses uniformly on `|a|=R` gives
   the zero potential identically on `closed(D)`.
11. **Electrostatic skeleton reduction.** A zero-area positive measure with
    the same exterior potential as equilibrium would provide a natural core
    for corridor deletion. The literature shows that electrostatic skeletons
    do not exist for all Jordan regions, so this is not a universal route.

## Checks and Counterexamples

- The discretization proof uses only compactness, finite-dimensional rational
  approximation, Tonelli/Fubini for an integrable logarithmic kernel, and
  `L^1` translation continuity. It does not need boundary regularity.
- The collar computation has the correct sign: on `|z|<=1`, the average of
  `log|z-a|` over `|a|=R` equals `log R`.

## Result

observation

The positive-potential conditional theorem, its zero-area-hull corollary,
obstruction-to-representation, root-counting approximation, exterior-buffer,
and conditional `L^1` cone-separation lemmas are proved in the required
generality. The two elementary Green-level shortcuts do not prove the missing
positive-potential lemma; the equilibrium collar sweep gives zero potential.

## Promotion Decision

- Atom upgraded: [`atoms/root-counting-approximation.md`](../atoms/root-counting-approximation.md)
- Atom upgraded: [`atoms/exterior-buffer.md`](../atoms/exterior-buffer.md)
- Atom upgraded: [`atoms/l1-cone-separation.md`](../atoms/l1-cone-separation.md)
- Atom upgraded: [`atoms/obstruction-implies-representation.md`](../atoms/obstruction-implies-representation.md)
- Atom upgraded: [`atoms/potential-positivity-implies-mu-zero.md`](../atoms/potential-positivity-implies-mu-zero.md)
- Atom upgraded: [`atoms/special-case-zero-area-hull.md`](../atoms/special-case-zero-area-hull.md)
- Atom created: [`atoms/obstruction-deletion-implies-mu-zero.md`](../atoms/obstruction-deletion-implies-mu-zero.md)
- Open question superseded: [`open-questions/l1-cone-bridge.md`](../open-questions/l1-cone-bridge.md)
- Open question superseded: [`open-questions/obstruction-lemma.md`](../open-questions/obstruction-lemma.md)
- Failure record created: [`failed-approaches/equilibrium-collar-sweep.md`](../failed-approaches/equilibrium-collar-sweep.md)
- Failure record created: [`failed-approaches/electrostatic-skeleton-reduction.md`](../failed-approaches/electrostatic-skeleton-reduction.md)
- Exact blocker: produce a non-equilibrium collar measure with a quantitative
  positive-potential area estimate, or find a different source of positivity.
