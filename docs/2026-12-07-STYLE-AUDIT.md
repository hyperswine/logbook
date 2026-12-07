# Style and safety audit · 7 December 2026

Kind: catalogue only. No code was changed in the audit, and this pull request adds documentation only. It is the per-repo extract of a survey of the hyperswine fpr/Sol trees (ARI-53), measured against fprisc's own style docs.

Scanned from this repo's origin default branch at `f357e60ceed7` (`f357e60ceed7c7c4e4a968008cd118e69af42b33`), 6–7 December 2026, Australia/Sydney (AEDT, UTC+11).

## Summary

Logbook produced **3** findings. `src/logbook.fpr:36` still imports `std/viewcache`, an alias **removed in fprisc v0.17.0**, so the tree cannot build on the current toolchain without a replacement import. Like printer and inventory, it was extracted from fprisc `8a25e670` and the README still says it was tested with Homebrew FP-RISC **0.12.0**, with no toolchain lock. The same file also has 8 lines of bare HAL string names.

| severity | findings |
|---|---|
| high | 1 |
| med | 1 |
| low | 1 |
| **total** | **3** |

| category | high | med | low | total |
|---|---|---|---|---|
| `deprecated` | 1 | 0 | 0 | 1 |
| `stale-pin` | 0 | 1 | 0 | 1 |
| `hal-names` | 0 | 0 | 1 | 1 |

Scanner totals for this repo (line or file counts, not finding rows):

| measure | count |
|---|---|
| `.fpr` files | 2 |
| `.sol` files | 3 |
| `measure` lines | 1 |
| Precondition lines | 1 |
| `|>` pipeline lines | 1 |
| `error` calls | 4 |
| Bare HAL name lines | 8 |
| Headerless `.fpr` files | 1 |

## Style basis

The ideal style is taken from fprisc's own docs and from its best-written modules (`core/prelude.fpr`'s blessed list schemes, `std/list.fpr`'s measured range schemes). These pages live in [hyperswine/fprisc](https://github.com/hyperswine/fprisc):

| Source | Rule |
|---|---|
| [`docs/archive/2026-09-02-DESIGN_PATTERNS.md`](https://github.com/hyperswine/fprisc/blob/main/docs/archive/2026-09-02-DESIGN_PATTERNS.md) §5 | Recursion schemes and `\|>` wherever possible. Explicit recursion is the exception and should be justifiable on the spot. Prefer builtin composition; do not spam helpers. |
| DESIGN_PATTERNS §2–§4, §6 | Data-last argument order so values pipe; one config record with `Module.defaults`; MVU, with effects as data returned from `update`; `Str.*` over bare HAL names (D1, proposed); one spelling per operation (D2). |
| [`docs/2026-11-29-STYLE-SWEEP.md`](https://github.com/hyperswine/fprisc/blob/main/docs/2026-11-29-STYLE-SWEEP.md) | Receive loops belong on `Sys.loop`; two-arm Bool `case` becomes `if`; drop blanket `unsafe module.` headers; replace prelude aliases with std. |
| [`docs/2026-09-19-PROFILES.md`](https://github.com/hyperswine/fprisc/blob/main/docs/2026-09-19-PROFILES.md) | `unsafe base.` is the blanket marker; `profile base, effects.` turns on effects and coeffects; a file with no header is Base. |
| [`docs/2026-11-29-PRECONDITIONS-SWEEP.md`](https://github.com/hyperswine/fprisc/blob/main/docs/2026-11-29-PRECONDITIONS-SWEEP.md) | Turn argument-validation `Err` into preconditions; replace `unsafe` structural walks with `measure`. |
| [`docs/2026-12-02-SURFACE-ERGONOMICS-IMPACT-ANALYSIS.md`](https://github.com/hyperswine/fprisc/blob/main/docs/2026-12-02-SURFACE-ERGONOMICS-IMPACT-ANALYSIS.md) | Prefer measured `List.foldRange` / `mapRange` / `buildRange` (and the planned `Int.foldRange` / `Int.times`) over hand loops. |
| [`docs/2026-11-25-STDLIB-DEPRECATIONS.md`](https://github.com/hyperswine/fprisc/blob/main/docs/2026-11-25-STDLIB-DEPRECATIONS.md), `compiler/Infer/Builtins.hs:86` | Deprecated std module aliases were removed in v0.17.0. `intMax` / `intMin` are refused in new commits (Int is arbitrary-precision in v1.0). |

## Findings

Findings are grouped by category, then by severity. A category with 40 or fewer rows is shown in full; larger ones give the count and the highest-severity examples. Every count below was taken from the audit tables; nothing was invented.

### `deprecated` (1: 1 high)

Constructs `fpr commit` refuses, or std aliases removed in v0.17.0 (see fprisc `docs/2026-11-25-STDLIB-DEPRECATIONS.md`).

Default suggested fix: Import the replacement named in STDLIB-DEPRECATIONS

| file:line | severity | what's wrong | suggested fix | effort |
|---|---|---|---|---|
| `src/logbook.fpr:36` | high | imports deprecated `std/viewcache` (alias removed in v0.17.0) | Import the replacement named in STDLIB-DEPRECATIONS | S |

### `stale-pin` (1: 1 med)

A pin or toolchain version older than the one the repo (or versions.db) already knows about.

Default suggested fix: Repin to the newest version with tools/fpr-lock.sol (cascade)

| file:line | severity | what's wrong | suggested fix | effort |
|---|---|---|---|---|
| `README.md:7` | med | Extracted from fprisc 8a25e670 and "Tested with Homebrew FP-RISC 0.12.0"; no lock/toolchain pin | Add a toolchain pin (fpr.toml like qrepo) and re-test on 0.18 | S |

### `hal-names` (1: 1 low)

Bare HAL string names (`strlen`, `charAt`, `substr`, `chr`, `strcat`) instead of `Str.*` (DESIGN_PATTERNS §6 D1, proposed).

Default suggested fix: Use `Str.*` (DESIGN_PATTERNS §6 D1, proposed)

| file:line | severity | what's wrong | suggested fix | effort |
|---|---|---|---|---|
| `src/logbook.fpr` | low | 8 lines use bare HAL string names (strlen/charAt/substr/chr/strcat) | Use `Str.*` (DESIGN_PATTERNS §6 D1, proposed) | S |

## Cross-repo items that affect this repo

- **`std/viewcache` was removed in fprisc v0.17.0.** The replacement is named in fprisc `docs/2026-11-25-STDLIB-DEPRECATIONS.md`. Printer has the same class of break, at much larger scale (25 aliases).
- **Shared extraction with printer and inventory**: fprisc `8a25e670`, README still names Homebrew FP-RISC 0.12.0, no toolchain lock.

## Suggested pre-v1 fix order

This is a suggested order only. Nothing in this pull request implements it.

1. **Replace `std/viewcache` (S).** This is a build break on fprisc ≥ 0.17. Use the replacement in fprisc `docs/2026-11-25-STDLIB-DEPRECATIONS.md`.
2. **Pin the toolchain and re-test on 0.18 (S).** Add an `fpr.toml` and drop the README's 0.12.0 claim once it has been re-tested. Coordinate with printer and inventory.
3. **Cosmetics (S).** 8 bare HAL lines in `src/logbook.fpr`.

## What was not checked

This catalogue is a mechanical scan plus a sampled fpr 0.18.0 (`84102710`) `--editor-json` pass, and a read of the sites that scan highlighted. It is not a proof, and it is not a runtime test.

**Out of scope for every repo in the survey**

- Mac-only code paths and macOS launchers.
- Native, QEMU and hardware runtime behaviour.
- The Playground archive (652 files, counted only, not catalogued).
- Haskell sources (the fprisc compiler, neomusic, NeoProlog, simple-risc) and other non-fpr/Sol languages.
- Docs snapshots and generated store blobs under `.fpr/`.

**Limits of the scan itself**

- `duplicate-helper` counts any name defined in three or more non-test files, so sibling modules that share an API name (`open`, `stop`, `build`) inflate the total. Treat it as an upper bound.
- List-walk and counting-loop checks match code patterns (a self-recursive definition with `Nil`/`::`, or `+ 1` against a bound). They do not understand when a function is the scheme layer itself (prelude primitives are marked as such where they appeared).
- Dead-code sampling looked only at qos `programs/mods` + `std/` and terra-ii `src/`. A name used from another repo would show up as unreferenced here.
- Compiler type errors from the audit harness were discarded as unreliable (`fpr --stdcheck` still passes those std modules). Only SafetyError results from a root check of fprisc `std/` are reported, and only 53 of 86 std modules returned results in that pass.

- A build on fprisc 0.18 was not attempted in this pass; `std/viewcache` is confirmed absent from current fprisc `std/`.

---

Effort key used in the tables: **S** = minutes to an hour, **M** = a focused session, **L** = a multi-PR change. Severity is scaled by file role (library and app code higher; tests, benches and examples lower).
