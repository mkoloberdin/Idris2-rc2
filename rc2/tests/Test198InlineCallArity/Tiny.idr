module Test198InlineCallArity.Tiny
import Test198InlineCallArity.Provider
export
two : Int -> Int
two x =
  let local : Int -> Int
      local = prim__add_Int x
   in use local