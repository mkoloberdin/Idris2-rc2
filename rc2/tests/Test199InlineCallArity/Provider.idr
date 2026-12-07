module Test199InlineCallArity.Provider

import Test199InlineCallArity.Hidden

export %inline
use : (Int -> Int) -> Int
use f = privateUse f
