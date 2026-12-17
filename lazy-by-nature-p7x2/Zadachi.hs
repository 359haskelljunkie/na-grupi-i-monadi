{-# OPTIONS_GHC -Wno-unused-imports #-}
module Main where

import Control.Exception
import Control.Monad
import Data.Char
import Data.List
import qualified Data.Map as Map
import System.IO

-- ЗАДАЧИ: заменете всяко undefined с ваше решение.
-- Стартиране: runghc Zadachi.hs

-- ============================================================
-- Глава 2: Първи стъпки
-- ============================================================

-- 2.1 Сборът от квадратите на нечетните числа в списъка.
sumOddSquares :: [Int] -> Int
sumOddSquares = undefined

-- 2.2 Палиндром ли е низът? Без интервали и без значение от главни букви.
isPalindrome :: String -> Bool
isPalindrome = undefined

-- 2.3 Всички питагорови тройки (a,b,c), a <= b < c <= n.
triples :: Int -> [(Int, Int, Int)]
triples = undefined

-- ============================================================
-- Глава 3: Типове и типови класове
-- ============================================================

-- 3.1 Средно аритметично на непразен списък (внимавайте с типовете).
average :: [Int] -> Double
average = undefined

-- 3.2 Дали x е в затворения интервал [lo, hi]? (ред на аргументите: lo, hi, x)
between :: Ord a => a -> a -> a -> Bool
between = undefined

-- 3.3 Прочетете две цели числа от низове и върнете сбора им като низ.
addStrings :: String -> String -> String
addStrings = undefined

-- ============================================================
-- Глава 4: Синтаксис във функциите
-- ============================================================

-- 4.1 С гардове: >=90 "отличен", >=50 "издържал", иначе "скъсан".
grade :: Int -> String
grade = undefined

-- 4.2 С образци: "празен", "един", "два" или "много".
describe :: [a] -> String
describe = undefined

-- 4.3 Пълна повърхнина на цилиндър (радиус, височина). Използвайте where.
cylinder :: Double -> Double -> Double
cylinder = undefined

-- ============================================================
-- Глава 5: Рекурсия
-- ============================================================

-- 5.1 Премахнете поредните повторения: "aaabccaa" -> "abca".
compress :: Eq a => [a] -> [a]
compress = undefined

-- 5.2 Бързо степенуване (n >= 0) с логаритмичен брой умножения.
power :: Integer -> Int -> Integer
power = undefined

-- 5.3 Сортиране чрез сливане.
msort :: Ord a => [a] -> [a]
msort = undefined

-- ============================================================
-- Глава 6: Функции от по-висок ред
-- ============================================================

-- 6.1 Реализирайте map чрез foldr.
myMap :: (a -> b) -> [a] -> [b]
myMap = undefined

-- 6.2 Колко елемента изпълняват предиката? Използвайте сгъване.
countIf :: (a -> Bool) -> [a] -> Int
countIf = undefined

-- 6.3 Кое начално число под n дава най-дългата редица на Колац? (n > 1)
longestCollatz :: Int -> Int
longestCollatz = undefined

-- ============================================================
-- Глава 7: Модули
-- ============================================================

-- 7.1 Колко пъти се среща всяка дума (без значение от главни букви)?
wordFreq :: String -> Map.Map String Int
wordFreq = undefined

-- 7.2 Шифър на Цезар за латинските букви; другите знаци остават.
caesar :: Int -> String -> String
caesar = undefined

-- 7.3 Групирайте анаграмите (редът в резултата е по сортираните букви).
anagrams :: [String] -> [[String]]
anagrams = undefined

-- ============================================================
-- Глава 8: Собствени типове и типови класове
-- ============================================================

data Shape = Circle Double | Rect Double Double

data Color = Red | Green | Blue
  deriving (Show, Eq, Enum, Bounded)

data Tree a = Leaf | Node a (Tree a) (Tree a)
  deriving (Show, Eq)

-- 8.1 Лице на фигура.
area :: Shape -> Double
area = undefined

-- 8.2 Следващият цвят; след Blue идва Red.
nextColor :: Color -> Color
nextColor = undefined

-- 8.3 Вмъкване в двоично дърво за търсене (без повторения) и обхождане.
insert' :: Ord a => a -> Tree a -> Tree a
insert' = undefined

toList' :: Tree a -> [a]
toList' = undefined

fromList' :: Ord a => [a] -> Tree a
fromList' = foldl' (flip insert') Leaf

-- ============================================================
-- Глава 9: Вход и изход
-- ============================================================

-- 9.1 Номерирайте редовете: "a\nb\n" -> "1. a\n2. b\n".
numberLines :: String -> String
numberLines = undefined

-- 9.2 Команди "add X" и "remove N" (от 1) върху списък със задачи.
todo :: String -> [String] -> [String]
todo = undefined

-- 9.3 Четете редове до празен ред и отпечатайте всеки наобратно.
-- Пробвайте в GHCi: echoReversed (без автоматична проверка)
echoReversed :: IO ()
echoReversed = undefined

-- ============================================================
-- Глава 10: Функционално решаване на задачи
-- ============================================================

-- 10.1 Обратен полски запис с + - *. При грешен вход върнете Nothing.
rpn :: String -> Maybe Integer
rpn = undefined

-- 10.2 Разделете списъка на групи по n (n > 0).
chunks :: Int -> [a] -> [[a]]
chunks = undefined

-- 10.3 Най-малък сбор по път от върха до основата на числов триъгълник.
minPath :: [[Int]] -> Int
minPath = undefined

-- ============================================================
-- Глава 11: Функтори, апликативни функтори и моноиди
-- ============================================================

-- 11.1 Направете Tree функтор.
instance Functor Tree where
  fmap = undefined

-- 11.2 Сборът на две стойности от низове; Nothing, ако някой не е число.
-- Използвайте <$> и <*>. Само цифри.
addMaybe :: String -> String -> Maybe Integer
addMaybe = undefined

newtype MinM = MinM (Maybe Int)
  deriving (Show, Eq)

-- 11.3 Моноид за минимум: MinM Nothing е неутралният елемент.
instance Semigroup MinM where
  (<>) = undefined

instance Monoid MinM where
  mempty = MinM Nothing

-- ============================================================
-- Глава 12: За шепа монади
-- ============================================================

-- 12.1 Разделете n последователно на всички числа; Nothing при деление на 0.
divAll :: Int -> [Int] -> Maybe Int
divAll = undefined

-- 12.2 Къде може да е конят след k хода по дъска 8x8? (без повторения, сортирано)
knight :: Int -> (Int, Int) -> [(Int, Int)]
knight = undefined

-- 12.3 Всички двойки (x,y) от 1..n с x < y и x+y == s. Използвайте do и guard.
pairs :: Int -> Int -> [(Int, Int)]
pairs = undefined

-- ============================================================
-- Глава 13: За няколко монади повече
-- ============================================================

-- Минимални Writer и State, за да не трябват допълнителни пакети.
newtype Writer w a = Writer { runWriter :: (a, w) }
instance Monoid w => Functor (Writer w) where fmap = liftM
instance Monoid w => Applicative (Writer w) where
  pure x = Writer (x, mempty)
  (<*>) = ap
instance Monoid w => Monad (Writer w) where
  Writer (x, v) >>= f = let Writer (y, v') = f x in Writer (y, v <> v')
tell :: w -> Writer w ()
tell w = Writer ((), w)

newtype State s a = State { runState :: s -> (a, s) }
instance Functor (State s) where fmap = liftM
instance Applicative (State s) where
  pure x = State $ \s -> (x, s)
  (<*>) = ap
instance Monad (State s) where
  m >>= f = State $ \s -> let (a, s') = runState m s in runState (f a) s'
get :: State s s
get = State $ \s -> (s, s)
put :: s -> State s ()
put s = State $ \_ -> ((), s)

-- 13.1 НОД, като записвате всяка двойка (a,b), през която минавате.
gcdLog :: Int -> Int -> Writer [(Int, Int)] Int
gcdLog = undefined

-- 13.2 Номерирайте възлите на дърво отляво надясно (от 0) чрез State.
label :: Tree a -> State Int (Tree (Int, a))
label = undefined

-- 13.3 Всички подмножества с filterM.
powerset :: [a] -> [[a]]
powerset = undefined

-- ============================================================
-- Глава 14: Ципове
-- ============================================================

type ListZipper a = ([a], [a])   -- (напред, изминато)

data Crumb a = L a (Tree a) | R a (Tree a)
type Zipper a = (Tree a, [Crumb a])

-- 14.1 Движение напред и назад в списък. В краищата останете на място.
fwd, back :: ListZipper a -> ListZipper a
fwd = undefined
back = undefined

-- 14.2 Движение в дърво. При невъзможен ход върнете Nothing.
goL, goR, up :: Zipper a -> Maybe (Zipper a)
goL = undefined
goR = undefined
up = undefined

-- 14.3 Върнете се до корена и дайте цялото дърво.
top :: Zipper a -> Tree a
top = undefined

-- ============================================================
-- Проверка
-- ============================================================
check :: String -> Bool -> IO ()
check name ok = do
  r <- try (evaluate ok)
  putStrLn $ name ++ ": " ++ case r of
    Right True  -> "OK"
    Right False -> "ГРЕШКА"
    Left e      -> let _ = (e :: SomeException) in "още не е решена"

main :: IO ()
main = do
  hSetEncoding stdout utf8
  check "2.1" (sumOddSquares [1..5] == 35)
  check "2.2" (isPalindrome "A nut for a jar of tuna" && not (isPalindrome "haskell"))
  check "2.3" (triples 10 == [(3,4,5),(6,8,10)])
  check "3.1" (average [1,2] == 1.5)
  check "3.2" (between 1 5 5 && not (between 'a' 'c' 'd'))
  check "3.3" (addStrings "40" "2" == "42")
  check "4.1" (map grade [95,50,10] == ["отличен","издържал","скъсан"])
  check "4.2" (map describe ["","a","ab","abc"] == ["празен","един","два","много"])
  check "4.3" (abs (cylinder 1 1 - 4 * pi) < 1e-9)
  check "5.1" (compress "aaabccaa" == "abca")
  check "5.2" (power 3 13 == 1594323)
  check "5.3" (msort [3,1,2,3,0 :: Int] == [0,1,2,3,3])
  check "6.1" (myMap (*2) [1,2,3] == [2,4,6])
  check "6.2" (countIf even [1..10] == 5)
  check "6.3" (longestCollatz 30 == 27)
  check "7.1" (Map.toList (wordFreq "a B a") == [("a",2),("b",1)])
  check "7.2" (caesar 3 "Abz!" == "Dec!" && caesar (-3) "Dec" == "Abz")
  check "7.3" (anagrams ["tea","tan","eat","nat"] == [["tea","eat"],["tan","nat"]])
  check "8.1" (area (Rect 2 3) == 6)
  check "8.2" (map nextColor [Red, Green, Blue] == [Green, Blue, Red])
  check "8.3" (toList' (fromList' [5,3,8,3,1 :: Int]) == [1,3,5,8])
  check "9.1" (numberLines "a\nb\n" == "1. a\n2. b\n")
  check "9.2" (todo "remove 1" (todo "add мляко и хляб" ["x"]) == ["мляко и хляб"] && todo "remove 0" ["x"] == ["x"])
  check "10.1" (rpn "10 4 3 + 2 * -" == Just (-4) && rpn "1 +" == Nothing)
  check "10.2" (chunks 3 [1..7] == [[1,2,3],[4,5,6],[7]])
  check "10.3" (minPath [[2],[3,4],[6,5,7],[4,1,8,3]] == 11)
  check "11.1" (fmap (+1) (Node 1 Leaf (Node 2 Leaf Leaf)) == Node 2 Leaf (Node 3 Leaf Leaf))
  check "11.2" (addMaybe "2" "3" == Just 5 && addMaybe "2" "x" == Nothing)
  check "11.3" (mconcat [MinM (Just 4), mempty, MinM (Just 2)] == MinM (Just 2))
  check "12.1" (divAll 100 [2,5] == Just 10 && divAll 1 [0] == Nothing)
  check "12.2" (knight 1 (1,1) == [(2,3),(3,2)])
  check "12.3" (pairs 5 6 == [(1,5),(2,4)])
  check "13.1" (runWriter (gcdLog 12 8) == (4, [(12,8),(8,4),(4,0)]))
  check "13.2" (fst (runState (label (Node 'b' (Node 'a' Leaf Leaf) Leaf)) 0) == Node (1,'b') (Node (0,'a') Leaf Leaf) Leaf)
  check "13.3" (powerset [1,2] == [[1,2],[1],[2],[]])
  check "14.1" (back (fwd (fwd ([1,2,3], []))) == ([2,3],[1]))
  check "14.2" (fmap top (goR (Node 2 (Node 1 Leaf Leaf) (Node 3 Leaf Leaf), []) >>= up) == Just (Node 2 (Node 1 Leaf Leaf) (Node (3 :: Int) Leaf Leaf)))
  check "14.3" (top (Leaf, [L 1 Leaf]) == Node (1 :: Int) Leaf Leaf)
