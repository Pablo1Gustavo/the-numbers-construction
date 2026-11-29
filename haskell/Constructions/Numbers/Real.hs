module Constructions.Numbers.Real where

import Prelude hiding (sequence, (!!), (<*>), sqrt, pi, log, exp, sin, cos, tan)
import Constructions.Numbers.Integer (Z)
import Constructions.Numbers.Natural (Nat(..))
import Constructions.Numbers.Rational (Q, fromQ, toQ)

-- A real is represented by a Cauchy sequence. Exact Eq and Ord are unavailable.
-- Inspect individual terms to display approximations.
newtype R = R (Nat -> Q)

qToR :: Q -> R
qToR q = R (const q)

sequence :: R -> [Q]
sequence (R f) = map f (iterate Succ Zero)

-- Termwise sign may fail to converge when the limit is zero.
sg :: R -> R
sg = undefined

abso :: R -> R
abso = undefined

(!!) :: R -> Nat -> Q
(R f) !! n = f n

-- Default term index. It does not guarantee a given accuracy.
limit :: Nat
limit = 5

-- Compare the terms at index n with a nonnegative tolerance.
approxEq :: Nat -> Q -> R -> R -> Bool
approxEq = undefined

(=~) :: Q -> R -> R -> Bool
(=~) = approxEq limit

aproxL :: Nat -> Q -> R -> R -> Bool
aproxL = undefined

(<~) :: Q -> R -> R -> Bool
(<~) = aproxL limit

aproxG :: Nat -> Q -> R -> R -> Bool
aproxG = undefined

(>~) :: Q -> R -> R -> Bool
(>~) = aproxG limit

aproxLeq :: Nat -> Q -> R -> R -> Bool
aproxLeq n tolerance x y = not (aproxG n tolerance x y)

(<=~) :: Q -> R -> R -> Bool
(<=~) = aproxLeq limit

aproxGeq :: Nat -> Q -> R -> R -> Bool
aproxGeq n tolerance x y = not (aproxL n tolerance x y)

(>=~) :: Q -> R -> R -> Bool
(>=~) = aproxGeq limit

combine :: (Q -> Q -> Q) -> R -> R -> R
combine = undefined

(<+>) :: R -> R -> R
(<+>) = undefined

(<->) :: R -> R -> R
(<->) = undefined

(<*>) :: R -> R -> R
(<*>) = undefined

-- The divisor needs a nonzero limit and nonzero terms.
(</>) :: R -> R -> R
(</>) = undefined

inverse :: R -> R
inverse = undefined

-- Negative powers require a nonzero limit and nonzero base terms.
(<^>) :: R -> Z -> R
(<^>) = undefined

-- Bisect the interval [0, max 1 q] for q >= 0.
sqrtQ :: Q -> R
sqrtQ q = R (\n -> bisect n 0 (max 1 q))
  where
    bisect n lo hi = case n of
        Zero -> mid
        Succ k
            | mid * mid <= q -> bisect k mid hi
            | otherwise      -> bisect k lo mid
      where
        mid = (lo + hi) / 2

-- The limit must be nonnegative even if some terms are negative.
sqrt :: R -> R
sqrt (R f) = R (\n -> sqrtQ (max 0 (f n)) !! n)

-- Sum the first term plus n more, with indices starting at one.
series :: Nat -> (Q -> Q -> Q) -> Q -> Q
series n next = go n 1
  where
    go Zero _ term = term
    go (Succ remaining) k term =
        term + go remaining (k + 1) (next k term)

e :: R
e = R (\n -> series n (flip (/)) 1)

phi :: R
phi = R ratio
  where
    ratio Zero = 1
    ratio (Succ n) = 1 + 1 / ratio n

pi :: R
pi = R (\n ->
    4 * series n (\k term -> negate term * (2*k - 1) / (2*k + 1)) 1)

-- The limit must be positive.
ln :: R -> R
ln (R f) = R termAt
  where
    termAt n
        | q <= 0 = 0
        | otherwise = 2 * series n next t
      where
        q = f n
        t = (q - 1) / (q + 1)
        tSquared = t * t
        next k term = term * tSquared * (2 * k - 1) / (2 * k + 1)

-- The base must be positive and different from one.
log :: R -> R -> R
log = undefined

exp :: R -> R
exp (R f) = R (\n -> series n (\k term -> term * f n / k) 1)

-- Angles are in radians.
sin :: R -> R
sin (R f) = R (\n ->
    let x = f n
        xSquared = x * x
        step k term = negate term * xSquared / ((2 * k) * (2 * k + 1))
    in series n step x)

cos :: R -> R
cos (R f) = R (\n ->
    let x = f n
        xSquared = x * x
        step k term = negate term * xSquared / ((2 * k - 1) * (2 * k))
    in series n step 1)

-- Requires nonzero cosine terms.
tan :: R -> R
tan = undefined

toR :: Real a => a -> R
toR = qToR . toQ

fromR :: Fractional a => R -> a
fromR (R f) = fromQ (f limit)

instance Num R where
    (+) = (<+>)
    (*) = (<*>)
    (-) = (<->)

    abs = abso
    signum = sg
    fromInteger = toR

instance Fractional R where
    (/) = (</>)

    recip = inverse
    fromRational = qToR . fromRational

infixl 6 <+>, <->
infixl 7 <*>, </>
infixr 8 <^>
