module Solutions.Numbers.Natural where

import Prelude hiding (pred, even, odd, (<*>))

data Nat = Zero | Succ Nat

instance Show Nat where
    show Zero = "O"
    show (Succ n) = 'S' : show n

instance Eq Nat where
    Zero == Zero = True
    Succ m == Succ n = m == n
    _ == _ = False

instance Ord Nat where
    Zero <= _ = True
    Succ _ <= Zero = False
    Succ m <= Succ n = m <= n

isZero :: Nat -> Bool
isZero Zero = True
isZero (Succ _) = False

pred :: Nat -> Nat
pred Zero = Zero
pred (Succ n) = n

sg :: Nat -> Nat
sg Zero = Zero
sg (Succ _) = Succ Zero

even :: Nat -> Bool
even Zero = True
even (Succ n) = odd n

odd :: Nat -> Bool
odd Zero = False
odd (Succ n) = even n

(<+>) :: Nat -> Nat -> Nat
Zero <+> n = n
Succ m <+> n = Succ (m <+> n)

(<*>) :: Nat -> Nat -> Nat
Zero <*> _ = Zero
Succ m <*> n = n <+> (m <*> n)

(<^>) :: Nat -> Nat -> Nat
_ <^> Zero = Succ Zero
m <^> Succ n = m <*> (m <^> n)

(<^^>) :: Nat -> Nat -> Nat
_ <^^> Zero = Succ Zero
m <^^> Succ n = m <^> (m <^^> n)

factorial :: Nat -> Nat
factorial Zero = Succ Zero
factorial (Succ n) = Succ n <*> factorial n

(<->) :: Nat -> Nat -> Nat
m <-> Zero = m
Zero <-> Succ _ = Zero
Succ m <-> Succ n = m <-> n

(</>) :: Nat -> Nat -> Nat
m </> n
    | m < n = Zero
    | otherwise = Succ ((m <-> n) </> n)

(<%>) :: Nat -> Nat -> Nat
m <%> n
    | m < n = m
    | otherwise = (m <-> n) <%> n

(<|>) :: Nat -> Nat -> Bool
Zero <|> n = isZero n
m <|> n = isZero (n <%> m)

divides :: Nat -> Nat -> Bool
divides = (<|>)

(|-|) :: Nat -> Nat -> Nat
n |-| m = (n <-> m) <+> (m <-> n)

absDiff :: Nat -> Nat -> Nat
absDiff = (|-|)

toNat :: Integral a => a -> Nat
toNat n
    | n <= 0 = Zero
    | otherwise = Succ (toNat (n - 1))

fromNat :: Integral a => Nat -> a
fromNat Zero = 0
fromNat (Succ n) = 1 + fromNat n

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
