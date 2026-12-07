module Main

import Test199InlineCallArity.Tiny

-- A call given fewer or more arguments than the function takes. Upstream fixes the arity of
-- every call for a whole program, so this build is plain; check.sh builds the same modules
-- with `--inc rc2`, where rc2 does it itself (rc2/doc/incremental-compile.md, "Calls of the
-- wrong arity").
main : IO ()
main = do
  printLn (two 1)
  printLn (three 3)
