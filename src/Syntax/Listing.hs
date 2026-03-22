{-# LANGUAGE PatternSynonyms #-}
{-# LANGUAGE ViewPatterns #-}
module Syntax.Listing (Listing, pattern Only, pattern With, pattern Also) where

import Data.Bifunctor (first)

data Listing a = One a | Of a (Listing a) deriving Show

pattern Only :: a -> Listing a
pattern Only x = One x

infix 5 `With`
pattern With :: a -> a -> Listing a
pattern x `With` y = Of x (Only y)

after :: Listing a -> a -> Listing a
after (Only x)  = Of x . Only
after (Of x xs) = Of x . after xs

splitr :: Listing a -> Maybe (Listing a, a)
splitr (Only _) = Nothing
splitr (Of x (Only y)) = Just (Only x, y)
splitr (Of x xs) = fmap (first (Of x)) (splitr xs)

infixl 4 `Also`
pattern Also :: Listing a -> a -> Listing a
pattern xs `Also` y <- (splitr -> Just (xs, y)) 
    where
        xs `Also` y = xs `after` y

{-# COMPLETE Only, With, Also #-}

instance Functor Listing where
    fmap f (Only x)  = Only (f x)
    fmap f (Of x xs) = Of (f x) (fmap f xs)

instance Foldable Listing where
    foldr f x0 (Only x)  = f x x0
    foldr f x0 (Of x xs) = f x (foldr f x0 xs)

instance Traversable Listing where
    traverse f (Only x)  = Only <$> f x
    traverse f (Of x xs) = Of <$> f x <*> traverse f xs
