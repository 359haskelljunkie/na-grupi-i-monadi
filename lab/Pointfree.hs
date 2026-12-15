module Pointfree where

firstSalute salute human = salute <> " " <> human

firstPart = (<> " ")

firstSalute' = (<>) . (<> " ")
