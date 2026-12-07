module Test199InlineCallArity.Tiny

import Test199InlineCallArity.Provider

export
two : Int -> Int
two x =
  let local : Int -> Int
      local = prim__add_Int x
   in use local

-- One parameter: the square is computed once, before the function it returns.
%noinline
pick : Int -> Int -> Int
pick x = let sq = prim__mul_Int x x in \z => prim__sub_Int sq z

export
three : Int -> Int
three y = pick y y
