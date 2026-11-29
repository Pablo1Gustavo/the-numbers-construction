module Solutions.Numbers.Rational where

import Prelude hiding (floor, truncate, round, (<*>))
import qualified Data.Ratio as Ratio
import Solutions.Numbers.Integer (Z(..), toZ, fromZ, divides)
import qualified Solutions.Numbers.Integer as Z ((</>), (<%>), (<^>))

data Q = Q Z Z
    deriving (Show)

instance Eq Q where
    Q a b == Q c d = a * d == c * b

instance Ord Q where
    Q a b <= Q c d = a * d <= c * b

zToQ :: Z -> Q
zToQ z = Q z 1

inverse :: Q -> Q
inverse (Q n d) = Q (signum n * d) (abs n)

normalize :: Q -> Q
normalize (Q n d) = Q (n Z.</> g) (d Z.</> g)
  where
    g = gcdZ n d
    gcdZ a 0 = abs a
    gcdZ a b = gcdZ b (a Z.<%> b)

isZero :: Q -> Bool
isZero (Q n _) = n == 0

sg :: Q -> Q
sg (Q n _) = zToQ (signum n)

abso :: Q -> Q
abso (Q n d) = Q (abs n) d

(<+>) :: Q -> Q -> Q
Q a b <+> Q c d = Q (a * d + c * b) (b * d)

(<->) :: Q -> Q -> Q
Q a b <-> Q c d = Q (a * d - c * b) (b * d)

(<*>) :: Q -> Q -> Q
Q a b <*> Q c d = Q (a * c) (b * d)

(</>) :: Q -> Q -> Q
x </> y = x <*> inverse y

(<^>) :: Q -> Z -> Q
Q n d <^> k
    | k < 0 = inverse power
    | otherwise = power
  where
    Z magnitude _ = abs k
    power = Q (n Z.<^> magnitude) (d Z.<^> magnitude)

floor :: Q -> Q
floor (Q n d) = zToQ (n Z.</> d)

ceil :: Q -> Q
ceil (Q n d) = (zToQ . negate . (Z.</> d) . negate) n

truncate :: Q -> Q
truncate q
    | q < 0 = ceil q
    | otherwise = floor q

round :: Q -> Q
round (Q n d)
    | 2 * r < d = zToQ q
    | 2 * r == d && 2 `divides` q = zToQ q
    | otherwise = zToQ (q + 1)
  where
    (q, r) = (n Z.</> d, n Z.<%> d)

toQ :: Real a => a -> Q
toQ x = Q (toZ n) (toZ d)
  where
    r = toRational x
    (n, d) = (Ratio.numerator r, Ratio.denominator r)

fromQ :: Fractional a => Q -> a
fromQ (Q n d) = fromRational (fromZ n Ratio.% fromZ d)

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
