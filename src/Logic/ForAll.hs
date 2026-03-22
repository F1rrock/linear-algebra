{-# OPTIONS_GHC -Wno-redundant-constraints #-}
{-# LANGUAGE DataKinds #-}
{-# LANGUAGE AllowAmbiguousTypes #-}
{-# LANGUAGE ScopedTypeVariables #-}
{-# LANGUAGE TypeApplications #-}
{-# LANGUAGE TypeOperators #-}
{-# LANGUAGE PatternSynonyms #-}
module Logic.ForAll (VarStream ((:>>)), var, vars, forAll) where

import Prelude hiding (take)
import Data.Proxy (Proxy (..))
import GHC.TypeNats (KnownNat, natVal, type (<=))

import Syntax.Listing (Listing, pattern Only, pattern Also)

infixr 5 :>>
data VarStream a = a :>> VarStream a deriving Show

newtype VarCount = Of Int deriving Show

var :: VarCount
var = Of 1

vars :: forall n. (KnownNat n, 1 <= n) => VarCount
vars = Of (fromIntegral $ natVal (Proxy @n))

forAll :: VarCount -> (Listing a -> b) -> VarStream a -> b
forAll c f v = f (take c v)
    where
        take (Of 1) (x :>> _)  = Only x
        take (Of n) (x :>> xs) = take (Of (n - 1)) xs `Also` x
