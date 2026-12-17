#!/usr/bin/env sol

# Compatibility commands. Keep the entry point and compiler version in fpr.toml.
C = use "sol/lib/project".

build u =
  _ = C.setup Unit;
  print (C.command ["fpr", "build"]).

start arguments =
  _ = build Unit;
  C.live (["./build/logbook"] + arguments).

>! case args Unit of
    ["build"] -> build Unit
  | "run" :: arguments -> _ = start arguments; Unit
  | ["test"] -> print (C.command ["fpr", "test", "-v"])
  | other -> error "Usage: sol project.sol build | run [application flags] | test".
