module Solutions.Numbers.Complex where

import Prelude hiding ((<*>))
import Solutions.Numbers.Real (R)
import qualified Solutions.Numbers.Real as R (sqrt)

data C = C R R

rToC :: R -> C
rToC r = C r 0

i :: C
i = C 0 1

realPart :: C -> R
realPart (C a _) = a

imagPart :: C -> R
imagPart (C _ b) = b

(<+>) :: C -> C -> C
C a b <+> C c d = C (a + c) (b + d)

(<->) :: C -> C -> C
C a b <-> C c d = C (a - c) (b - d)

(<*>) :: C -> C -> C
C a b <*> C c d = C (a * c - b * d) (a * d + b * c)

conjugate :: C -> C
conjugate (C a b) = C a (negate b)

rotate90 :: C -> C
rotate90 (C a b) = C (negate b) a

dot :: C -> C -> R
dot (C a b) (C c d) = a * c + b * d

det :: C -> C -> R
det (C a b) (C c d) = a * d - b * c

modulusSquared :: C -> R
modulusSquared z = dot z z

modulus :: C -> R
modulus = R.sqrt . modulusSquared

distance :: C -> C -> R
distance z w = modulus (z - w)

(</>) :: C -> C -> C
z </> w = C (dot z w / m) (det w z / m)
  where
    m = modulusSquared w

midpoint :: C -> C -> C
midpoint (C a b) (C c d) = C ((a + c) / 2) ((b + d) / 2)

normalize :: C -> C
normalize z@(C a b) = C (a / m) (b / m)
  where
    m = modulus z

instance Num C where
    (+) = (<+>)
    (*) = (<*>)
    (-) = (<->)
    negate (C a b) = C (negate a) (negate b)
    abs = rToC . modulus
    signum = normalize
    fromInteger = rToC . fromInteger

instance Fractional C where
    (/) = (</>)
    recip z = 1 </> z
    fromRational = rToC . fromRational

infixl 6 <+>, <->
infixl 7 <*>, </>
