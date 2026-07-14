# Composite atom depth audit

## Purpose

The `atoms/` status label `proven` does not by itself mean that a claim is
ready for Lean. This inventory distinguishes genuinely elementary/local atoms
from composite human assemblies that still need a recursive proof tree.

## Current classification

| Atom | Depth evidence | Current honest treatment | Next action |
| --- | --- | --- | --- |
| `area-transfer.md` | Direct human inclusion/Chebyshev proof and checked Lean declaration | local proof | Keep as the reference format for a closed leaf |
| `normalization-issue.md` | Positive-scalar order equality | elementary local | Add direct arithmetic evidence; no large tree needed |
| `polynomial-level-boundary-zero-area.md` | [depth tree](polynomial-level-boundary-proof-tree.md) | conditional-human-assembly | Close polynomial/Fubini leaves |
| `root-counting-approximation.md` | [depth tree](root-counting-proof-tree.md) | conditional-human-assembly | Close logarithmic `L¹`, translation, partition, and empirical-weight leaves |
| `l1-cone-separation.md` | [depth tree](l1-cone-separation-proof-tree.md) | conditional-human-assembly | Match Hahn–Banach and finite-measure `L¹`/`L∞` duality |
| `exterior-buffer.md` | [depth tree](exterior-buffer-proof-tree.md) | conditional-human-assembly | Close A9 and local measure/integrability leaves |
| `obstruction-implies-representation.md` | [depth tree](obstruction-representation-proof-tree.md) | conditional-human-assembly | Close q.e. maximum principle, Cauchy, and Laurent leaves |
| `potential-positivity-implies-mu-zero.md` | [depth tree](positive-potential-zero-proof-tree.md) | conditional-human-assembly | Close its dependent trees and A4/A7 leaves |
| `balayage-potential-identity.md` | [depth tree](one-pole-balayage-proof-tree.md) | source-required composite | Match source balayage, Green normalization, q.e. identity, and support |
| `boundary-balayage-approximation.md` | [depth tree](boundary-balayage-approximation-proof-tree.md) | conditional-human-assembly | Close `C(B)` duality, rough-boundary uniqueness, sweep, and maximum principle |
| `empty-interior-hull-theorem.md` | [depth tree](empty-interior-hull-proof-tree.md) | conditional-human-assembly | Close Mergelyan, moment uniqueness, and deletion leaves |
| `equilibrium-density-approximation.md` | [depth tree](equilibrium-density-approximation-proof-tree.md) | conditional-human-assembly | Close atomic potential approximation, local `L¹`, full-support, and density leaves |
| `equilibrium-density-separator-implies-mu-zero.md` | [depth tree](equilibrium-density-separator-proof-tree.md) | conditional-human-assembly | Close centering, potential linearity, A4/A7 convention bridge, and positive-potential assembly |
| `exterior-circle-harmonic-realization.md` | shares [finite-circle tree](finite-exterior-circle-proof-tree.md); whole-measure alternative remains separate | source-dependent composite | Close Fourier, circle-measure, and selected sweep branch |
| `finite-energy-boundary-single-layer-uniqueness.md` | [depth tree](finite-energy-uniqueness-proof-tree.md) | conditional-human-assembly | Close finite-energy positivity, q.e. maximum principle, and non-thinness |
| `finite-exterior-circle-realization.md` | [depth tree](finite-exterior-circle-proof-tree.md) | conditional-human-assembly | Close finite partition, uniform continuity, one-pole sweep, and finite union |
| `green-level-root-sweeping-estimate.md` | shares [Green-level tree](green-level-capacity-proof-tree.md) | conditional-human-assembly | Close level-set geometry, root cases, and balayage inequality |
| `green-level-set-capacity.md` | [depth tree](green-level-capacity-proof-tree.md) | conditional-human-assembly | Close Green level topology, filledness, and capacity normalization |
| `obstruction-deletion-implies-mu-zero.md` | [depth tree](obstruction-deletion-proof-tree.md) | conditional-human-assembly | Close obstruction contradiction, cone bridge, buffer, roots, and transfer |
| `outer-boundary-root-reduction.md` | [depth tree](outer-boundary-root-reduction-proof-tree.md) | conditional-human-assembly | Close hull frontier, maximum modulus, capacity, and infimum monotonicity |
| `special-case-zero-area-hull.md` | [depth tree](zero-area-hull-proof-tree.md) | conditional-human-assembly | Close q.e. equilibrium zero, polar area-nullness, and positive-potential tree |
| `universal-harmonic-polynomial-separator.md` | [depth tree](universal-separator-proof-tree.md) | conditional-human-assembly | Close ENT source, strip geometry, averaging, Taylor approximation, and area |
| `whole-measure-exterior-balayage.md` | [depth tree](whole-measure-balayage-proof-tree.md) | source-required composite | Match one-pole theorem, measure superposition, fixed exceptional set, and sign |

## Rule

An atom in the second group is not to be formalized merely because its
composite human proof is persuasive. First add a depth-first tree and close
its leaves. The tree may reuse an already closed leaf or explicitly point to
an A1–A15 source atom, but it may not hide another composite claim under a
new interface.

The current proof trees are deliberately a queue, not a claim that the
remaining rows are formalization-ready.

The explicit untreed queue is now empty. The continuous
`exterior-circle-harmonic-realization.md` variant shares the finite-circle
tree but still has a whole-measure alternative. These remain source/leaf
closure tasks, not Lean implementation tasks.
