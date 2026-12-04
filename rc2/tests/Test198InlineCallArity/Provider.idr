module Test198InlineCallArity.Provider
import Test198InlineCallArity.Hidden
export %inline
use : (Int -> Int) -> Int
use f = privateUse f