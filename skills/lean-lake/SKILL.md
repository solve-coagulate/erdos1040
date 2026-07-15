---
name: lean-lake
description: Run narrow Lean checks and project builds with this repository's pinned local Elan/Lake toolchain. Use whenever Lean code in formalization/ must be compiled, audited, or diagnosed without relying on global toolchains.
---

# Repository Lean/Lake

Use the repository-local toolchain and caches. Never invoke bare `lake` or
`elan`: the shell may otherwise try to create `~/.elan`, which is unavailable
in the managed workspace.

From the repository root, set:

```sh
export ELAN_HOME="$PWD/.elan"
export XDG_CACHE_HOME="$PWD/.cache"
export PATH="$ELAN_HOME/bin:$PATH"
```

For first setup on a fresh checkout, read and run
`./scripts/setup-lean-formalization.sh`. It installs the local toolchain,
fetches the cache, and runs a full build. Do not use it for a narrow proof
check when the toolchain is already installed: it always runs `lake build`.

For one file, run this canonical wrapper from the repository root:

```sh
./scripts/check-lean-file.sh Formalization/EHP/Dependencies/A1RealAsymptotic.lean
```

Replace the file path with the target module. The wrapper sets the environment,
enters `formalization/`, invokes the pinned `.elan/bin/lake`, and propagates
Lean's actual exit status. Do not reconstruct this command from memory or use
another working-directory variant. For the full project, use
`./scripts/build-lean-formalization.sh` from the root after reading it; it is
not a substitute for a single-file check.

The wrapper is the only approved narrow-check entry point for proof-loop work.
Read this skill before editing or checking a Lean atom, and record the exact
wrapper command in the atom's verification section. Existing atom records may
contain equivalent legacy command spellings; do not copy those spellings.

Do not claim a file is compiled or verified unless the command actually ran
and exited successfully. Preserve existing warnings unless the user asks for
cleanup. Do not change theorem code merely to silence unrelated warnings.

For dependency staging, remember that `.lean.draft` files are outside the
normal Lake import graph and must be checked explicitly with the command
appropriate to the requested file. Do not turn a staging contract into a
mathematical proof.
