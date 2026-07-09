# Common-Core / Hull Confusion

## Status

failed

## What was claimed

The original proof skeleton attempted to deduce a common point in the ordinary planar polynomial hulls of all representing measures from an ideal-theoretic common-core theorem in `P(H)`.

## Why it fails

The relevant hull for a uniform algebra ideal is the algebraic `A`-hull, not automatically the ordinary planar polynomial hull of the support set. The two can differ.

The review note gives the disk-algebra test case: with `H` the closed unit disk, `A=P(H)` the disk algebra, and `E` a nontrivial boundary arc, every disk-algebra function vanishing on `E` vanishes identically. Thus the `A`-hull of `E` is all of `H`, while the ordinary planar polynomial hull of `E` is only `E`.

## Consequence

The corridor-deletion argument built on that common point is not justified as written.

## Next use

Treat this as a dead end unless a new theorem proves the needed geometric hull statement in the exact form required by the deletion argument.

## Source Record

- Long LaTeX note, Section 4
- Review note PDF, Sections 1--2
- Historical attempt: [`investigations/2026-07-10-common-core-corridor-attempt.md`](../investigations/2026-07-10-common-core-corridor-attempt.md)
