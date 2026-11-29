module Constructions.Numbers.Natural where

import Prelude hiding (pred, even, odd, (<*>))

data Nat = Zero | Succ Nat

instance Show Nat where
    -- Show Zero as O and Succ (Succ (Succ Zero)) as SSSO.
    show = undefined

instance Eq Nat where
    (==) = undefined

instance Ord Nat where
    (<=) = undefined

isZero :: Nat -> Bool
isZero = undefined

-- The predecessor of Zero is Zero.
pred :: Nat -> Nat
pred = undefined

sg :: Nat -> Nat
sg = undefined

even :: Nat -> Bool
even = undefined

odd :: Nat -> Bool
odd = undefined

(<+>) :: Nat -> Nat -> Nat
(<+>) = undefined

(<*>) :: Nat -> Nat -> Nat
(<*>) = undefined

(<^>) :: Nat -> Nat -> Nat
(<^>) = undefined

-- Tetration: a <^^> b = a ^ (a ^ (a ^ ...)) with b copies of a.
(<^^>) :: Nat -> Nat -> Nat
(<^^>) = undefined

factorial :: Nat -> Nat
factorial = undefined

-- Monus: clamp negative results to Zero.
(<->) :: Nat -> Nat -> Nat
(<->) = undefined

-- Quotient rounded down. The divisor must be nonzero.
(</>) :: Nat -> Nat -> Nat
(</>) = undefined

-- For b > 0, the remainder is in [0, b).
(<%>) :: Nat -> Nat -> Nat
(<%>) = undefined

-- Zero divides only Zero.
(<|>) :: Nat -> Nat -> Bool
(<|>) = undefined

divides :: Nat -> Nat -> Bool
divides = (<|>)

(|-|) :: Nat -> Nat -> Nat
(|-|) = undefined

absDiff :: Nat -> Nat -> Nat
absDiff = (|-|)

-- Do not use these conversions to implement the exercises above.
toNat :: Integral a => a -> Nat
toNat = undefined

fromNat :: Integral a => Nat -> a
fromNat = undefined

instance Num Nat where
    (+) = (<+>)
    (*) = (<*>)
    (-) = (<->)

    abs n = n
    signum = sg
    fromInteger = toNat

infixr 8 <^>, <^^>
infixl 7 <*>, </>, <%>
infixl 6 <+>, <->, |-|, `absDiff`
infix 4 <|>, `divides`
