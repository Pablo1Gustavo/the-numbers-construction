module Solutions.Numbers.Real where

import Prelude hiding (sequence, (!!), (<*>), sqrt, pi, log, exp, sin, cos, tan)
import Solutions.Numbers.Integer (Z)
import Solutions.Numbers.Natural (Nat(..))
import Solutions.Numbers.Rational (Q, fromQ, toQ)
import qualified Solutions.Numbers.Rational as Q ((<^>))

newtype R = R (Nat -> Q)

qToR :: Q -> R
qToR q = R (const q)

sequence :: R -> [Q]
sequence (R f) = map f (iterate Succ Zero)

sg :: R -> R
sg (R f) = R (signum . f)

abso :: R -> R
abso (R f) = R (abs . f)

(!!) :: R -> Nat -> Q
(R f) !! n = f n

limit :: Nat
limit = 5

approxEq :: Nat -> Q -> R -> R -> Bool
approxEq n tolerance (R f) (R g) = abs (f n - g n) <= tolerance

(=~) :: Q -> R -> R -> Bool
(=~) = approxEq limit

aproxL :: Nat -> Q -> R -> R -> Bool
aproxL n tolerance x y = aproxG n tolerance y x

(<~) :: Q -> R -> R -> Bool
(<~) = aproxL limit

aproxG :: Nat -> Q -> R -> R -> Bool
aproxG n tolerance (R f) (R g) = f n - g n > tolerance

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
combine op (R f) (R g) = R (\n -> op (f n) (g n))

(<+>) :: R -> R -> R
(<+>) = combine (+)

(<->) :: R -> R -> R
(<->) = combine (-)

(<*>) :: R -> R -> R
(<*>) = combine (*)

(</>) :: R -> R -> R
(</>) = combine (/)

inverse :: R -> R
inverse x = 1 </> x

(<^>) :: R -> Z -> R
R f <^> k = R ((Q.<^> k) . f)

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

sqrt :: R -> R
sqrt (R f) = R (\n -> sqrtQ (max 0 (f n)) !! n)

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

log :: R -> R -> R
log base x = ln x / ln base

exp :: R -> R
exp (R f) = R (\n -> series n (\k term -> term * f n / k) 1)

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

tan :: R -> R
tan x = sin x / cos x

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
