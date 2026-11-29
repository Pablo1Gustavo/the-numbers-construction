module Solutions.Base.Bool where

import Prelude hiding (not, (&&), (||))

data B = T | F

instance Show B where
    show T = "true"
    show F = "false"

instance Eq B where
    T == T = True
    F == F = True
    _ == _ = False

instance Ord B where
    T <= F = False
    _ <= _ = True

not :: B -> B
not T = F
not F = T

ifThenElse :: B -> a -> a -> a
ifThenElse T x _ = x
ifThenElse F _ y = y

(&&) :: B -> B -> B
F && _ = F
T && q = q

(||) :: B -> B -> B
T || _ = T
F || q = q

(/|\) :: B -> B -> B
p /|\ q = not (p && q)

(\|/) :: B -> B -> B
p \|/ q = not (p || q)

(<=/>) :: B -> B -> B
F <=/> q = q
T <=/> q = not q

(==>) :: B -> B -> B
p ==> q = not p || q

(<==) :: B -> B -> B
p <== q = q ==> p

(<=>) :: B -> B -> B
p <=> q = (p <== q) && (p ==> q)

infixr 3 &&
infixr 2 ||, /|\, \|/, <=/>
infixr 1 ==>, <=>
infixl 1 <==
