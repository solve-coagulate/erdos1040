# A3 atom: local extended-real integrability of a nontrivial subharmonic function

## Status

`source-required`

The human reduction is explicit, but the classical subharmonic theorem has not
yet been proved locally or imported as a verified theorem.

The internal decomposition is recorded in the
[depth-first proof tree](A3-local-integrability-proof-tree.md).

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
