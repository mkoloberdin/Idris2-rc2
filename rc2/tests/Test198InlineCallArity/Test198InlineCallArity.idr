module Main

import Test198InlineCallArity.Tiny

-- The whole-program build of this entry absorbs the partial application
-- (Compiler/CompileExpr's expandToArity), so the program just computes
-- two 1 = 1 + 7. The mismatched named call only reaches the inliner's
-- splice path in the incremental build that check.sh runs.
main : IO ()
main = printLn (two 1)