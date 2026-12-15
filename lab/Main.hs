module Main where

firstSalute salute human =
    salute <> " " <> human

greetPerson = firstSalute "Hello"

detailedSalute salute =
    firstSalute (salute <> "!")

main = print "no greeting"
