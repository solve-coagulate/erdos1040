# Equilibrium-density separator: depth-first proof tree

## Target

Let `K` be compact with `cap(K)=1`, let `H=bK`, and let `omega` be its
equilibrium measure. If, for every `epsilon>0`, a bounded real density `s`
with respect to `omega` satisfies

`area({z in H : U^(s omega)(z) <= 0}) < epsilon`,

then the target measure `mu` has `mu(K)=0`.

This is a conditional reduction. It does not prove that the bounded-density
separators exist.

## Tree

### 1. Choose and center a bounded density

1. Fix the target error `epsilon>0`.
2. Obtain a real `s in L-infinity(omega)` from the separator hypothesis.
3. Choose a finite constant `M` strictly larger than the essential bound of
   `s`; verify `M+s >= 0` `omega`-almost everywhere.
4. Define the finite positive measure `nu=(M+s)omega` and verify that it is
   supported on `K`.

Required leaves:

- essential-supremum/order arithmetic for a bounded real measurable
  representative;
- multiplication of a finite measure by a bounded nonnegative measurable
  density;
- support transfer from `omega` to `nu`.

These are ordinary measure-theoretic leaves, but their exact measurable-space
and representative conventions must be written down before Lean work starts.

### 2. Expand the potential

Use linearity for the finite signed measure `s omega`:

`U^nu = M U^omega + U^(s omega)`

where the equality is asserted only on the points where both potentials are
defined in the selected convention.

Required leaves:

- construction of the signed measure `s omega`;
- linearity of the logarithmic potential for a bounded density;
- finiteness/measurability conditions needed for the equality.

No pointwise `Real.log 0 = 0` convention may be used as a substitute for the
extended-real potential at a source point.

### 3. Remove the equilibrium term almost everywhere on `H`

1. Use the equilibrium/Frostman statement `U^omega=0` quasi-everywhere on
   `H`.
2. Use polar sets having zero planar area to conclude that the exceptional
   subset of `H` is area-null.
3. Therefore `U^nu=U^(s omega)` for planar-almost-every point of `H`.
4. Transfer the strict area bound for the nonpositive set from `U^(s omega)`
   to `U^nu`, accounting explicitly for the null exceptional set.

Required source atoms:

- A7 equilibrium potential zero q.e. on the outer boundary;
- A4 polar sets are planar-area null;
- the convention bridge identifying the boundary set and the potential
  representative used in the positive-potential theorem.

### 4. Apply the positive-potential endgame

For every `epsilon`, the positive finite measure `nu` now satisfies the
nonpositive-potential area hypothesis required by
[`positive-potential-zero-proof-tree.md`](positive-potential-zero-proof-tree.md).
Close the target by recursively closing that tree, including its root count,
area transfer, exterior buffer, and the A4/A7 leaves.

## Honest status

`conditional-human-assembly`.

The reduction is short, but it is not a closed local atom: it depends on the
unresolved A4/A7 source atoms, potential-convention bridges, and the entire
positive-potential tree. It is ready for Lean only after those leaves have
either local proofs or precisely verified imported theorems.
