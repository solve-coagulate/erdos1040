---
id: "A3-local-eReal-integrability"
package: "PT3"
kind: "source"
status: "source-required"
depends_on: ["A3-local-positive-part-on-disk", "A3-eReal-integrability-packaging", "A3-negative-part-disk-source"]
history: [{"status": "source-required", "date": "2026-07-15", "observation": "imported from existing Markdown status"}, {"status": "source-required", "date": "2026-07-15", "observation": "added positive-part and EReal packaging child obligations; negative-part local theorem remains external"}, {"status": "source-required", "date": "2026-07-15", "observation": "linked the precise negative-part disk estimate as the remaining classical leaf"}]
---
<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/PT3/atoms/A3-local-positive-part-on-disk.md|A3-local-positive-part-on-disk]]
- [[dependency-proofs/PT3/atoms/A3-eReal-integrability-packaging.md|A3-eReal-integrability-packaging]]
- [[dependency-proofs/PT3/atoms/A3-negative-part-disk-source.md|A3-negative-part-disk-source]]

<!-- atom-query:graph-dependencies:end -->






























































# A3 atom: local extended-real integrability of a nontrivial subharmonic function

## Status

`source-required`

The human reduction is explicit, but the classical subharmonic theorem has not
yet been proved locally or imported as a verified theorem.

The internal decomposition is recorded in the
[depth-first proof tree](A3-local-integrability-proof-tree.md).

The current child decomposition is [positive-part control on a disk](A3-local-positive-part-on-disk.md),
[negative-part control on a disk](A3-negative-part-disk-source.md), and
[extended-real predicate packaging](A3-eReal-integrability-packaging.md).

## Statement

Let `u : ℂ → EReal` be subharmonic on a connected open set `Ω`, never equal
to `+∞`, and not identically `-∞`. If `C` is compact and `C ⊆ Ω`, then the
extended norm of `u` is integrable on `C`:

```text
ERealLIntegrable u (volume.restrict C).
```

The exact connectedness hypothesis matters. On a disconnected domain, a
function can be finite on one component and identically `-∞` on another.

## Human proof atom

Use the standard local-integrability theorem for a nontrivial subharmonic
function. The theorem gives integrability of the extended-real magnitude on
each compact subset of the connected domain. The repository's
`ERealLIntegrable` packages measurability of that magnitude together with
finiteness of its nonnegative integral; it must not be replaced by
integrability of `u.toReal`, since `toReal` erases both infinite endpoints.

## Dependencies

- the exact extended-real definition of `SubharmonicOn` in
  `PT3SubharmonicCore`;
- the local-integrability theorem from the source development;
- the repository `ERealLIntegrable` definition.

## Source obligation

Check Ransford §§2.5–2.6 for the precise theorem, domain hypotheses, and
whether the source states local integrability directly or through a finite
almost-everywhere/value theorem. Record the exact theorem number and
normalization before treating this atom as imported.

## Acceptance test

The atom is complete only when a local proof or verified import constructs
`ERealLIntegrable` for the exact `SubharmonicOn` definition and its proof has
no `axiom`, `sorryAx`, or source-contract parameter.
