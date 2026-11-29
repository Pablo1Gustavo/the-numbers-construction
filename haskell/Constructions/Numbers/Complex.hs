module Constructions.Numbers.Complex where

import Prelude hiding ((<*>))
import Constructions.Numbers.Real (R)

-- C a b represents a + bi.
-- Display approximate components. Complex numbers have no compatible total order.
data C = C R R

rToC :: R -> C
rToC r = C r 0

i :: C
i = C 0 1

realPart :: C -> R
realPart = undefined

imagPart :: C -> R
imagPart = undefined

(<+>) :: C -> C -> C
(<+>) = undefined

(<->) :: C -> C -> C
(<->) = undefined

(<*>) :: C -> C -> C
(<*>) = undefined

conjugate :: C -> C
conjugate = undefined

rotate90 :: C -> C
rotate90 = undefined

dot :: C -> C -> R
dot = undefined

-- Signed area spanned by the two vectors.
det :: C -> C -> R
det = undefined

modulusSquared :: C -> R
modulusSquared = undefined

modulus :: C -> R
modulus = undefined

distance :: C -> C -> R
distance = undefined

-- The divisor must be nonzero.
(</>) :: C -> C -> C
(</>) = undefined

midpoint :: C -> C -> C
midpoint = undefined

-- Scale a nonzero vector to length one.
normalize :: C -> C
normalize = undefined

instance Num C where
    (+) = (<+>)

    (*) = (<*>)

    (-) = (<->)

    negate = undefined

    abs = rToC . modulus

    signum = undefined

    fromInteger = rToC . fromInteger

instance Fractional C where
    (/) = (</>)

    recip = undefined

    fromRational = rToC . fromRational

infixl 6 <+>, <->
infixl 7 <*>, </>
