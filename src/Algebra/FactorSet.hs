{-# LANGUAGE TypeFamilies #-}
{-# LANGUAGE PatternSynonyms #-}
module Algebra.FactorSet (FactorSet ((~))) where

import Syntax.Listing (pattern Only, pattern With, pattern Also)

import Logic.ForAll (VarStream)

import Algebra.Relation (Relation, reflexivity, symmetry, transitivity)
import Algebra.Lawful (Lawful (ForAll, laws), obeys)

class FactorSet a where
    (~) :: Relation a

instance FactorSet a => Lawful (FactorSet a) where
    type ForAll (FactorSet a) = VarStream a

    laws = Only $ (~) `obeys` (reflexivity `With` symmetry `Also` transitivity)

instance FactorSet Int where
    (~) = (==)
