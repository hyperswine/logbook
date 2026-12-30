# Logbook

A standalone digital observation log with tags, search, editing, browser sessions and durable sharded storage.

## Quick start

Logbook is an FP-RISC service. Install FP-RISC with Sol and a native C
toolchain (Xcode Command Line Tools on macOS). The project requests FP-RISC
0.24.0 in [fpr.toml](fpr.toml) for the unified MVU driver. Check the selected version from the repository
root, especially if you have several toolchains installed.

```sh
git clone https://github.com/hyperswine/logbook.git
cd logbook
fpr --version
fpr check
fpr run -- --port=6700
```

Open http://127.0.0.1:6700/. The server creates `data/` on first use of
the default store. Keep `data/logbook.kvlog` and its sibling `.store`
directory together. To try an isolated log, supply `--store=PATH` with an
existing parent directory. Other options include `--address=ADDRESS`,
`--dev` and `--replay`.

## Two ways to work

Run these commands from the repository root. Use the project commands
for everyday builds and the Sol commands when you want the scripted setup
and launcher. Both use the same manifest and integration test.

| Task | Manifest-driven | Sol |
| --- | --- | --- |
| Build `build/logbook` | `fpr build` | `sol project.sol build` |
| Start the service | `fpr run -- --port=6700` | `sol project.sol run --port=6700` |
| Run tests with output | `fpr test -v` | `sol project.sol test` |

Use `fpr build --release` for `build/release/logbook`. The built executable
runs directly without Sol. For development reloads, keep `fpr` on PATH
and run from the checkout so the watcher can find `src/logbook.fpr`.

## Tests

`fpr test` builds the application and runs the native checks and a loopback
HTTP smoke test. The tests use temporary stores and an ephemeral port.
A cold build can take several minutes. The runner writes
`evidence/native-checks.log` and refreshes the tracked `evidence/results.json`.

See [Workflow guidelines](docs/WORKFLOWS.md) for where to add a project
setting, a scripted step or a new test.

## Scripting

Scripts around this project (build, test, release and other tooling) are written in [Sol](https://github.com/hyperswine/fprisc), the scripting language of the FP-RISC toolchain, and run with `sol script.sol`. Write new scripts in Sol only: no new Bash or Python scripts.

## Source and license

Extracted from [hyperswine/fprisc](https://github.com/hyperswine/fprisc/tree/8a25e670b5a7edf52f1286d294b0d14d053d98dc) at `8a25e670b5a7edf52f1286d294b0d14d053d98dc`. See [ORIGIN.md](ORIGIN.md) for the source map and local changes, and [LICENSE](LICENSE) for the upstream MIT license. No existing application data, private credentials, deployed host configuration or original source checkout is required.
