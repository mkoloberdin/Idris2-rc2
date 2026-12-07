module Test198InlineCallArity.Hidden
export %noinline
privateUse : (Int -> Int) -> Int
privateUse f = f 7