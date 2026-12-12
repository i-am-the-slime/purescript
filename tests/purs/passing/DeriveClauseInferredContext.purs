module Main where

import Prelude

import Data.Foldable (fold)
import Data.Monoid.Additive (Additive(..))
import Data.Tuple (Tuple(..))
import Effect (Effect)
import Effect.Console (log)
import Test.Assert (assert)

newtype Sum a = Sum a
  derive (Semigroup, Monoid) via (Additive a)
  derive newtype (Eq, Show)

newtype Wrap :: forall k. (k -> Type) -> k -> Type
newtype Wrap f a = Wrap (f a)
  derive newtype (Functor)

newtype Pair a b = Pair (Tuple a b)
  derive newtype (Eq, Show, Functor)

newtype Total a = Total (Sum a)
  derive (Monoid, Semigroup) via (Sum a)
  derive newtype (Eq)

newtype Outer a = Outer (Inner a)
  derive newtype (Show)

newtype Inner a = Inner a
  derive newtype (Show)

sumAll :: forall a. Semiring a => Array a -> a
sumAll xs = case fold (map Sum xs) of
  Sum total -> total

showAll :: forall a. Show a => Array a -> String
showAll xs = show (map Sum xs)

main :: Effect Unit
main = do
  assert $ Sum 1 <> Sum 2 == Sum 3
  assert $ Sum 1.5 <> Sum 2.0 == Sum 3.5
  assert $ (mempty :: Sum Int) == Sum 0
  assert $ sumAll [1, 2, 3] == 6
  assert $ sumAll [0.5, 0.25] == 0.75
  assert $ show (Sum "a") == "\"a\""
  assert $ showAll [1, 2] == "[1,2]"
  assert $ case map (_ + 1) (Wrap [1, 2]) of
    Wrap xs -> xs == [2, 3]
  assert $ Pair (Tuple 1 "a") == Pair (Tuple 1 "a")
  assert $ show (Pair (Tuple 1 "a")) == "(Tuple 1 \"a\")"
  assert $ case map show (Pair (Tuple 1 2)) of
    Pair (Tuple a b) -> a == 1 && b == "2"
  assert $ Total (Sum 1) <> Total (Sum 2) == Total (Sum 3)
  assert $ (mempty :: Total Int) == Total (Sum 0)
  assert $ show (Outer (Inner 1)) == "1"
  log "Done"
