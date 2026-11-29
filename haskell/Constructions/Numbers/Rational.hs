module Constructions.Numbers.Rational where

import Prelude hiding (floor, truncate, round, (<*>))
import Constructions.Numbers.Integer (Z, natToZ)
import Constructions.Numbers.Natural (Nat)

-- Q a b represents a / b; b is positive and a carries the sign.
data Q = Q Z Z
    deriving (Show)

instance Eq Q where
    (==) = undefined

instance Ord Q where
    (<=) = undefined

zToQ :: Z -> Q
zToQ z = Q z 1

natToQ :: Nat -> Q
natToQ = zToQ . natToZ

-- Requires a nonzero numerator.
inverse :: Q -> Q
inverse = undefined

-- Reduce to lowest terms.
normalize :: Q -> Q
normalize = undefined

isZero :: Q -> Bool
isZero = undefined

sg :: Q -> Q
sg = undefined

abso :: Q -> Q
abso = undefined

(<+>) :: Q -> Q -> Q
(<+>) = undefined

(<->) :: Q -> Q -> Q
(<->) = undefined

(<*>) :: Q -> Q -> Q
(<*>) = undefined

-- The divisor must be nonzero.
(</>) :: Q -> Q -> Q
(</>) = undefined

-- Negative exponents require a nonzero base; use x^0 = 1.
(<^>) :: Q -> Z -> Q
(<^>) = undefined

-- All four rounding functions return a rational with denominator 1.
floor :: Q -> Q
floor = undefined

ceil :: Q -> Q
ceil = undefined

-- Round toward zero.
truncate :: Q -> Q
truncate = undefined

-- Round halfway cases to even.
round :: Q -> Q
round = undefined

toQ :: Real a => a -> Q
toQ = undefined

fromQ :: Fractional a => Q -> a
fromQ = undefined

instance Num Q where
    (+) = (<+>)
    (*) = (<*>)
    (-) = (<->)

    abs = abso
    signum = sg
    fromInteger = toQ

instance Fractional Q where
    (/) = (</>)

    recip = inverse
    fromRational = toQ

infixl 6 <+>, <->
infixl 7 <*>, </>
infixr 8 <^>
