-- @shouldFailWith CannotInferDerivedContext
module Main where

import Prelude

data Box a = Box a

newtype Boxed a = Boxed (Box a)
  derive newtype (Show)
