module Constructions.Base.Bool where

import Prelude hiding (not, (&&), (||))

data B = T | F

instance Show B where
    show = undefined

instance Eq B where
    (==) = undefined

instance Ord B where
    (<=) = undefined

-- NOT
not :: B -> B
not = undefined

-- IF / THEN / ELSE
ifThenElse :: B -> a -> a -> a
ifThenElse = undefined

-- AND
(&&) :: B -> B -> B
(&&) = undefined

-- OR
(||) :: B -> B -> B
(||) = undefined

-- NAND
(/|\) :: B -> B -> B
(/|\) = undefined

-- NOR
(\|/) :: B -> B -> B
(\|/) = undefined

-- XOR
(<=/>) :: B -> B -> B
(<=/>) = undefined

-- Implication
(==>) :: B -> B -> B
(==>) = undefined

-- Reverse implication
(<==) :: B -> B -> B
(<==) = undefined

-- Equivalence
(<=>) :: B -> B -> B
(<=>) = undefined

infixr 3 &&
infixr 2 ||, /|\, \|/, <=/>
infixr 1 ==>, <=>
infixl 1 <==
