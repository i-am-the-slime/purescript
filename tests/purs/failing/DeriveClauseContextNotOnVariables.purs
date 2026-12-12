-- @shouldFailWith CannotInferDerivedContext
module Main where

import Prelude

newtype App f a = App (f a)
  derive (Show) via (f a)
