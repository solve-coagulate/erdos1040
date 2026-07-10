# Human-Proof Completion Audit

## Scope

This audit concerns the requested human-readable, Lean-oriented proof of the
capacity-one theorem. It does **not** assert peer review, a compiled Lean
project, or priority over unpublished work.

## Requirements and Evidence

| Requirement | Evidence | Audit result |
| --- | --- | --- |
| Exact target and quantifiers | [`atoms/external-circle-capacity-one-theorem.md`](../atoms/external-circle-capacity-one-theorem.md), Statement and Detailed Proof | Arbitrary-`epsilon` construction stated. |
| Filled-hull/root support reduction | [`atoms/outer-boundary-root-reduction.md`](../atoms/outer-boundary-root-reduction.md) | Locally proved: `partial(bK) subset K` and capacity is preserved. |
| Equilibrium and Green conventions | Imported Fact 1 in the detailed proof | Precisely cited to Saff, arXiv:1010.3760, Theorem 1.12 and its Green-function discussion. |
| Entire separator | Detailed Proof §2 | Precisely cited to KLR, arXiv:2503.18270, preceding (7); averaging, strip, centering, and Taylor errors are written out. |
| Positive realization | Detailed Proof §3 and [`atoms/exterior-circle-harmonic-realization.md`](../atoms/exterior-circle-harmonic-realization.md) | Fourier signs, zero constant mode, positivity, and Fubini conditions explicit. |
| q.e. exceptional sets | Imported Fact 2 and [`atoms/finite-exterior-circle-realization.md`](../atoms/finite-exterior-circle-realization.md) | Only finitely many one-pole Saff--Totik/Pritsker identities are used, so their exceptional sets have a finite polar union. No measure-level q.e. interchange remains. |
| q.e.-to-area conversion | Imported Fact 4 and Detailed Proof preamble | Precisely cited to Ransford §3.5 and used before area estimates. |
| Positivity-to-roots conversion | Detailed Proof §4; [`atoms/exterior-buffer.md`](../atoms/exterior-buffer.md), [`atoms/root-counting-approximation.md`](../atoms/root-counting-approximation.md), [`atoms/area-transfer.md`](../atoms/area-transfer.md) | Margin, `L^1` convergence, and Chebyshev bound proved locally. |
| Strict lemniscate convention | [`atoms/polynomial-level-boundary-zero-area.md`](../atoms/polynomial-level-boundary-zero-area.md) | Locally proved by Fubini and real-polynomial fibers. |
| Lean decomposition | [`index/lean-formalization-map.md`](lean-formalization-map.md) | Exact interfaces, modules, and order specified. |

## Conclusion

The library now contains a complete human proof **relative to four precisely
identified classical inputs**: equilibrium/Green theory, one-pole Green
balayage, polar-nullness, and the entire separator. All other transitions are
proved within the library or expanded directly in the detailed theorem proof.

This meets the documentation standard of “proved or precisely cited” and
gives a concrete Lean implementation contract. It remains distinct from an
independently refereed proof or a compiled Lean formalization.
