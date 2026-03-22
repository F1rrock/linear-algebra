{-# LANGUAGE TypeApplications #-}
module Main (main) where

import Logic.ForAll (VarStream ((:>>)))

import Algebra.FactorSet (FactorSet)
import Algebra.Lawful (Lawful (laws))

testables :: VarStream Int
testables = 1 :>> 2 :>> 3 :>> testables

main :: IO ()
main = print . all (all ($ testables)) $ laws @(FactorSet Int)
