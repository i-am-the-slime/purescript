-- @shouldFailWith InvalidDeriveClauseKind
module Main where

import Prelude

newtype Score = Score Int
  derive newtype (Functor)
