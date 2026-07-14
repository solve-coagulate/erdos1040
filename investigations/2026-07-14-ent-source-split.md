# ENT source/adapter split

## Status

in-progress

## Question

Can the entire-separator dependency expose the KLR/NPS construction as one
auditable source contract while proving its elementary growth conversion
locally?

## Attempt

`ENTSource.KLRSource` now contains exactly the source data: the entire function,
real-axis reality, strip bound, and real-axis asymptotic. `ENTAdapter` retains
the filter proof that the asymptotic implies
`re(E x) → +∞`, then constructs both the legacy and refactored ENT records.
The source-only reality field is consumed by the source-normalized adapter and
is not retained in the refactored theorem-facing output.

## Checks

The materialized source module, its `.lean.draft` counterpart, and
`ENTAdapter.lean.draft` passed monitored foreground Lean checks on 2026-07-14.
No `axiom`, `sorry`, or `admit` was added.

## Remaining source obligation

The existence of an `E` with the exact strip and asymptotic contract remains an
attributed KLR/NPS mathematical input. The local asymptotic conversion is
checked; it does not prove the KLR/NPS construction.

## Promotion decision

Update the ENT module map and source ledger with the split. Keep this
investigation `in-progress` until the KLR/NPS construction is formally proved
or imported and its normalization is audited.
