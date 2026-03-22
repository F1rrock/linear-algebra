{-# LANGUAGE ConstraintKinds #-}
{-# LANGUAGE AllowAmbiguousTypes #-}
{-# LANGUAGE TypeFamilies #-}
module Algebra.Lawful (Lawful (ForAll, laws), obeys) where

import Data.Kind (Constraint)

import Syntax.Listing (Listing)

obeys :: a -> Listing (a -> b -> Bool) -> Listing (b -> Bool)
obeys subj = fmap ($ subj)

class Lawful (a :: Constraint) where
    type ForAll a

    laws :: Listing (Listing (ForAll a -> Bool))
