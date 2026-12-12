-- @shouldFailWith MissingViaSuperclassInstance
module Main where

import Prelude

import Data.Ord.Down (Down(..))

newtype Rank a = Rank a
  derive (Ord) via (Down a)
