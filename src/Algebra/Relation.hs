{-# LANGUAGE TypeApplications #-}
{-# LANGUAGE PatternSynonyms #-}
{-# LANGUAGE DataKinds #-}
module Algebra.Relation (Relation, reflexivity, symmetry, transitivity) where

import Syntax.Listing (pattern Only, pattern With, pattern Also)

import Logic.Boolean ((==>))
import Logic.ForAll (VarStream, forAll, var, vars)

type Relation a = a -> a -> Bool

reflexivity :: Relation a -> VarStream a -> Bool
reflexivity rel = forAll var $ \(Only x) -> 
    x `rel` x

symmetry :: Relation a -> VarStream a -> Bool
symmetry rel = forAll (vars @2) $ \(x `With` y) -> 
    Only (x `rel` y) ==> y `rel` x

transitivity :: Relation a -> VarStream a -> Bool
transitivity rel = forAll (vars @3) $ \(x `With` y `Also` z) ->
    (x `rel` y) `With` (y `rel` z) ==> x `rel` z
