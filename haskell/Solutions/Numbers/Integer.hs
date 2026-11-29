module Solutions.Numbers.Integer where

import Prelude hiding ((<*>))
import Solutions.Numbers.Natural (Nat(..), toNat, fromNat)

data Z = Z Nat Nat
    deriving (Show)

instance Eq Z where
    Z a b == Z c d = a + d == c + b

instance Ord Z where
    Z a b <= Z c d = a + d <= c + b

natToZ :: Nat -> Z
natToZ n = Z n 0

negateZ :: Z -> Z
negateZ (Z a b) = Z b a

normalize :: Z -> Z
normalize (Z a b) = Z (a - b) (b - a)

isZero :: Z -> Bool
isZero (Z a b) = a == b

sg :: Z -> Z
sg (Z a b) = Z (signum (a - b)) (signum (b - a))

abso :: Z -> Z
abso (Z a b) = Z ((a - b) + (b - a)) 0

(<+>) :: Z -> Z -> Z
Z a b <+> Z c d = Z (a + c) (b + d)

(<*>) :: Z -> Z -> Z
Z a b <*> Z c d = Z (a * c + b * d) (a * d + b * c)

(<^>) :: Z -> Nat -> Z
_ <^> Zero = Z 1 0
a <^> Succ n = a <*> (a <^> n)

(<->) :: Z -> Z -> Z
x <-> y = x <+> negateZ y

(|-|) :: Z -> Z -> Nat
x |-| y = a + b
    where Z a b = normalize (x <-> y)

(</>) :: Z -> Z -> Z
x </> y = signum y * go x
  where
    d = abs y
    go n
        | n < 0     = go (n <+> d) - 1
        | n >= d    = go (n <-> d) + 1
        | otherwise = 0

(<%>) :: Z -> Z -> Z
x <%> y = x <-> (y * (x </> y))

(<|>) :: Z -> Z -> Bool
a <|> b
    | isZero a = isZero b
    | otherwise = isZero (b <%> a)

divides :: Z -> Z -> Bool
divides = (<|>)

absDiff :: Z -> Z -> Nat
absDiff = (|-|)

toZ :: Integral a => a -> Z
toZ n
    | n < 0 = Z 0 (toNat (-n))
    | otherwise = natToZ (toNat n)

fromZ :: Integral a => Z -> a
fromZ (Z a b) = fromNat a - fromNat b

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
