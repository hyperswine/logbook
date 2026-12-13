# Logbook workflow guidelines

## Choose where a change belongs

| Change | Owner | How to check it |
| --- | --- | --- |
| Name, service kind, entry point, compiler version or host target | [fpr.toml](../fpr.toml) | Run `fpr --version`, `fpr check` and `fpr build` at the root |
| Runtime defaults, storage and command-line flags | [src/logbook.fpr](../src/logbook.fpr) | Start the binary in an empty working directory and check the selected store |
| Build setup, process supervision and compatibility commands | [project.sol](../project.sol) | Compare the two launch commands in the README |
| Temporary stores, HTTP requests, cleanup and reports | [tests/check.sol](../tests/check.sol) and [scripts/webtest.sol](../scripts/webtest.sol) | Run `fpr test -v` from a clean checkout |

## Keep the declarative path self-contained

- Change the service entry point or toolchain in the manifest once. Let
  `fpr build` choose the entry and output. If the project name changes,
  update the two consumers of `build/logbook` in the launcher and test.
- Keep the default startup usable without a previous Sol setup step.
  Test from a clean directory because an existing `data/` can hide bugs.
- Use `--` to separate application flags from `fpr run` options.
  Keep machine-specific paths, application data and runtime arguments
  out of the manifest.
- Treat a compiler upgrade as a separate compatibility change. Check the
  record syntax and view-cache imports when moving past 0.18.0. Run both
  workflows before changing the requested version.

## Keep the imperative path small

- Add Sol when a task needs ordering, branching, temporary resources,
  deadlines or a live child process. Delegate ordinary builds and tests
  to the project commands. Avoid a cycle where a test calls
  `project.sol test` and starts its own test suite again.
- The Sol build prepares directories and a project-local cache using
  `C.setup`. Its run command forwards the argument list to the built
  executable. Keep arguments separate so paths with spaces survive.
- Use bounded commands for finite work and propagate failures to the shell.
  The interactive server stays in the foreground until stopped.
- Keep the development reload command in the application. It builds a
  replacement executable at a separate path while the server is running.

## Add tests without running them twice

`fpr test` executes each top-level `.fpr` or `.sol` program in `tests/`
without application arguments. Put a standalone test there when it can
run on its own. Put helpers that require arguments in `tests/helpers/`.

The current suite discovers one Sol test. It builds Logbook, compiles
[the native checks](../tests/helpers/check.fpr), passes a scratch store,
then starts the service on loopback with a second scratch store. It checks
HTTP 200 and the page title, cancels the owned server and writes evidence.
Keep tests independent of a developer's running server and persistent data.
Do not point a test at the default journal.

For a release check, run `fpr check`, `fpr test -v` and `fpr build --release`.
Repeat `sol project.sol test` after changing the wrapper. Smoke-test both
launchers one at a time and confirm that flags reach the application.
