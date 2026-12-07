module IncMain

-- No prelude: an incremental build links only modules built with `--inc rc2`.
import Builtin
import PrimIO
import Test199InlineCallArity.Tiny

fromString : String -> String
fromString s = s

%foreign "C:putchar,libc 6"
prim__putchar : Int -> PrimIO Int

putDigit : Int -> IO ()
putDigit d = io_bind (fromPrim (prim__putchar (prim__add_Int 48 d))) (\_ => io_pure ())

main : IO ()
main = io_bind (putDigit (two 1)) (\_ => putDigit (three 3))
