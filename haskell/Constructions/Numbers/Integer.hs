module Constructions.Numbers.Integer where

import Prelude hiding ((<*>))
import Constructions.Numbers.Natural (Nat)

-- Z a b represents a - b; different pairs may represent the same integer.
data Z = Z Nat Nat
    deriving (Show)

instance Eq Z where
    -- Z a b == Z c d exactly when a + d == c + b.
    (==) = undefined

instance Ord Z where
    (<=) = undefined

natToZ :: Nat -> Z
natToZ n = Z n 0

negateZ :: Z -> Z
negateZ = undefined

-- Normalize to a pair with at least one zero component.
normalize :: Z -> Z
normalize = undefined

isZero :: Z -> Bool
isZero = undefined

sg :: Z -> Z
sg = undefined

abso :: Z -> Z
abso = undefined

(<+>) :: Z -> Z -> Z
(<+>) = undefined

(<*>) :: Z -> Z -> Z
(<*>) = undefined

-- The exponent is natural; use x^0 = 1.
(<^>) :: Z -> Nat -> Z
(<^>) = undefined

(<->) :: Z -> Z -> Z
(<->) = undefined

(|-|) :: Z -> Z -> Nat
(|-|) = undefined

-- Euclidean quotient. The divisor must be nonzero.
(</>) :: Z -> Z -> Z
(</>) = undefined

-- Euclidean remainder: 0 <= a <%> b < abs b; a zero divisor is undefined.
(<%>) :: Z -> Z -> Z
(<%>) = undefined

-- Zero divides only zero.
(<|>) :: Z -> Z -> Bool
(<|>) = undefined

divides :: Z -> Z -> Bool
divides = (<|>)

absDiff :: Z -> Z -> Nat
absDiff = (|-|)

-- Do not use these conversions to implement the exercises above.
toZ :: Integral a => a -> Z
toZ = undefined

fromZ :: Integral a => Z -> a
fromZ = undefined

instance Num Z where
    (+) = (<+>)
    (*) = (<*>)
    (-) = (<->)

    abs = abso
    signum = sg
    fromInteger = toZ

infixl 6 <+>, <->, |-|, `absDiff`
infixl 7 <*>, </>, <%>
infixr 8 <^>
infix 4 <|>, `divides`
