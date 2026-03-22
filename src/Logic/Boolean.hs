module Logic.Boolean ((-->), (==>)) where

(-->) :: Bool -> Bool -> Bool
x --> y = not x || y

infix 1 ==>
(==>) :: Foldable f => f Bool -> Bool -> Bool
xs ==> y = and xs --> y
