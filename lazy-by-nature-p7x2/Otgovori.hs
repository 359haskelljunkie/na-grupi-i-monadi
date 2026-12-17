{-# OPTIONS_GHC -Wno-unused-imports #-}
module Main where

import Control.Exception
import Control.Monad
import Data.Char
import Data.List
import qualified Data.Map as Map
import System.IO

-- ОТГОВОРИ

-- ============================================================
-- Глава 2: Първи стъпки
-- ============================================================

-- 2.1 Сборът от квадратите на нечетните числа в списъка.
sumOddSquares :: [Int] -> Int
sumOddSquares xs = sum [x * x | x <- xs, odd x]

-- 2.2 Палиндром ли е низът? Без интервали и без значение от главни букви.
isPalindrome :: String -> Bool
isPalindrome s = t == reverse t
  where t = [toLower c | c <- s, c /= ' ']

-- 2.3 Всички питагорови тройки (a,b,c), a <= b < c <= n.
triples :: Int -> [(Int, Int, Int)]
triples n = [(a, b, c) | c <- [1..n], b <- [1..c-1], a <- [1..b], a*a + b*b == c*c]

-- ============================================================
-- Глава 3: Типове и типови класове
-- ============================================================

-- 3.1 Средно аритметично на непразен списък (внимавайте с типовете).
average :: [Int] -> Double
average xs = fromIntegral (sum xs) / fromIntegral (length xs)

-- 3.2 Дали x е в затворения интервал [lo, hi]? (ред на аргументите: lo, hi, x)
between :: Ord a => a -> a -> a -> Bool
between lo hi x = lo <= x && x <= hi

-- 3.3 Прочетете две цели числа от низове и върнете сбора им като низ.
addStrings :: String -> String -> String
addStrings a b = show (read a + read b :: Integer)

-- ============================================================
-- Глава 4: Синтаксис във функциите
-- ============================================================

-- 4.1 С гардове: >=90 "отличен", >=50 "издържал", иначе "скъсан".
grade :: Int -> String
grade n
  | n >= 90 = "отличен"
  | n >= 50 = "издържал"
  | otherwise = "скъсан"

-- 4.2 С образци: "празен", "един", "два" или "много".
describe :: [a] -> String
describe []     = "празен"
describe [_]    = "един"
describe [_, _] = "два"
describe _      = "много"

-- 4.3 Пълна повърхнина на цилиндър (радиус, височина). Използвайте where.
cylinder :: Double -> Double -> Double
cylinder r h = side + 2 * base
  where side = 2 * pi * r * h
        base = pi * r * r

-- ============================================================
-- Глава 5: Рекурсия
-- ============================================================

-- 5.1 Премахнете поредните повторения: "aaabccaa" -> "abca".
compress :: Eq a => [a] -> [a]
compress (x:y:rest)
  | x == y    = compress (y:rest)
  | otherwise = x : compress (y:rest)
compress xs = xs

-- 5.2 Бързо степенуване (n >= 0) с логаритмичен брой умножения.
power :: Integer -> Int -> Integer
power _ 0 = 1
power x n
  | even n    = half * half
  | otherwise = x * half * half
  where half = power x (n `div` 2)

-- 5.3 Сортиране чрез сливане.
msort :: Ord a => [a] -> [a]
msort xs
  | length xs < 2 = xs
  | otherwise     = merge (msort l) (msort r)
  where
    (l, r) = splitAt (length xs `div` 2) xs
    merge [] bs = bs
    merge as [] = as
    merge (a:as) (b:bs)
      | a <= b    = a : merge as (b:bs)
      | otherwise = b : merge (a:as) bs

-- ============================================================
-- Глава 6: Функции от по-висок ред
-- ============================================================

-- 6.1 Реализирайте map чрез foldr.
myMap :: (a -> b) -> [a] -> [b]
myMap f = foldr (\x acc -> f x : acc) []

-- 6.2 Колко елемента изпълняват предиката? Използвайте сгъване.
countIf :: (a -> Bool) -> [a] -> Int
countIf p = foldl' (\n x -> if p x then n + 1 else n) 0

-- 6.3 Кое начално число под n дава най-дългата редица на Колац? (n > 1)
longestCollatz :: Int -> Int
longestCollatz n = snd (maximum [(len k, k) | k <- [1..n-1]])
  where len = length . takeWhile (/= 1) . iterate step
        step k = if even k then k `div` 2 else 3 * k + 1

-- ============================================================
-- Глава 7: Модули
-- ============================================================

-- 7.1 Колко пъти се среща всяка дума (без значение от главни букви)?
wordFreq :: String -> Map.Map String Int
wordFreq s = Map.fromListWith (+) [(w, 1) | w <- words (map toLower s)]

-- 7.2 Шифър на Цезар за латинските букви; другите знаци остават.
caesar :: Int -> String -> String
caesar n = map shift
  where shift c
          | isAsciiLower c = rot 'a' c
          | isAsciiUpper c = rot 'A' c
          | otherwise      = c
        rot b c = chr (ord b + (ord c - ord b + n) `mod` 26)

-- 7.3 Групирайте анаграмите (редът в резултата е по сортираните букви).
anagrams :: [String] -> [[String]]
anagrams ws = Map.elems (Map.fromListWith (flip (++)) [(sort w, [w]) | w <- ws])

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
area (Circle r) = pi * r * r
area (Rect a b) = a * b

-- 8.2 Следващият цвят; след Blue идва Red.
nextColor :: Color -> Color
nextColor c
  | c == maxBound = minBound
  | otherwise     = succ c

-- 8.3 Вмъкване в двоично дърво за търсене (без повторения) и обхождане.
insert' :: Ord a => a -> Tree a -> Tree a
insert' x Leaf = Node x Leaf Leaf
insert' x t@(Node y l r)
  | x < y     = Node y (insert' x l) r
  | x > y     = Node y l (insert' x r)
  | otherwise = t

toList' :: Tree a -> [a]
toList' Leaf = []
toList' (Node x l r) = toList' l ++ [x] ++ toList' r

fromList' :: Ord a => [a] -> Tree a
fromList' = foldl' (flip insert') Leaf

-- ============================================================
-- Глава 9: Вход и изход
-- ============================================================

-- 9.1 Номерирайте редовете: "a\nb\n" -> "1. a\n2. b\n".
numberLines :: String -> String
numberLines = unlines . zipWith fmt [1 :: Int ..] . lines
  where fmt n l = show n ++ ". " ++ l

-- 9.2 Команди "add X" и "remove N" (от 1) върху списък със задачи.
todo :: String -> [String] -> [String]
todo cmd ts = case words cmd of
  ("add" : rest@(_:_)) -> ts ++ [unwords rest]
  ["remove", n]
    | all isDigit n, (a, _ : b) <- splitAt (read n - 1) ts, read n > (0 :: Int) -> a ++ b
  _ -> ts

-- 9.3 Четете редове до празен ред и отпечатайте всеки наобратно.
-- Пробвайте в GHCi: echoReversed (без автоматична проверка)
echoReversed :: IO ()
echoReversed = do
  eof <- isEOF
  unless eof $ do
    line <- getLine
    unless (null line) $ do
      putStrLn (reverse line)
      echoReversed

-- ============================================================
-- Глава 10: Функционално решаване на задачи
-- ============================================================

-- 10.1 Обратен полски запис с + - *. При грешен вход върнете Nothing.
rpn :: String -> Maybe Integer
rpn = finish <=< foldM step [] . words
  where step (y:x:s) "+" = Just (x + y : s)
        step (y:x:s) "-" = Just (x - y : s)
        step (y:x:s) "*" = Just (x * y : s)
        step s w
          | not (null w), all isDigit w = Just (read w : s)
          | otherwise = Nothing
        finish [r] = Just r
        finish _ = Nothing

-- 10.2 Разделете списъка на групи по n (n > 0).
chunks :: Int -> [a] -> [[a]]
chunks n = takeWhile (not . null) . map (take n) . iterate (drop n)

-- 10.3 Най-малък сбор по път от върха до основата на числов триъгълник.
minPath :: [[Int]] -> Int
minPath = head . foldr1 step
  where step row below = zipWith (+) row (zipWith min below (tail below))

-- ============================================================
-- Глава 11: Функтори, апликативни функтори и моноиди
-- ============================================================

-- 11.1 Направете Tree функтор.
instance Functor Tree where
  fmap _ Leaf = Leaf
  fmap f (Node x l r) = Node (f x) (fmap f l) (fmap f r)

-- 11.2 Сборът на две стойности от низове; Nothing, ако някой не е число.
-- Използвайте <$> и <*>. Само цифри.
addMaybe :: String -> String -> Maybe Integer
addMaybe a b = (+) <$> num a <*> num b
  where num s
          | not (null s), all isDigit s = Just (read s)
          | otherwise = Nothing

newtype MinM = MinM (Maybe Int)
  deriving (Show, Eq)

-- 11.3 Моноид за минимум: MinM Nothing е неутралният елемент.
instance Semigroup MinM where
  MinM Nothing <> y = y
  x <> MinM Nothing = x
  MinM (Just a) <> MinM (Just b) = MinM (Just (min a b))

instance Monoid MinM where
  mempty = MinM Nothing

-- ============================================================
-- Глава 12: За шепа монади
-- ============================================================

-- 12.1 Разделете n последователно на всички числа; Nothing при деление на 0.
divAll :: Int -> [Int] -> Maybe Int
divAll = foldM step
  where step _ 0 = Nothing
        step a b = Just (a `div` b)

-- 12.2 Къде може да е конят след k хода по дъска 8x8? (без повторения, сортирано)
knight :: Int -> (Int, Int) -> [(Int, Int)]
knight k start = sort (nub (foldM (\p _ -> move p) start [1..k]))
  where move (c, r) = do
          (dc, dr) <- [(1,2),(2,1),(-1,2),(-2,1),(1,-2),(2,-1),(-1,-2),(-2,-1)]
          let c' = c + dc
              r' = r + dr
          guard (c' `elem` [1..8] && r' `elem` [1..8])
          return (c', r')

-- 12.3 Всички двойки (x,y) от 1..n с x < y и x+y == s. Използвайте do и guard.
pairs :: Int -> Int -> [(Int, Int)]
pairs n s = do
  x <- [1..n]
  y <- [x+1..n]
  guard (x + y == s)
  return (x, y)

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
gcdLog a b = do
  tell [(a, b)]
  if b == 0 then return a else gcdLog b (a `mod` b)

-- 13.2 Номерирайте възлите на дърво отляво надясно (от 0) чрез State.
label :: Tree a -> State Int (Tree (Int, a))
label Leaf = return Leaf
label (Node x l r) = do
  l' <- label l
  n <- get
  put (n + 1)
  r' <- label r
  return (Node (n, x) l' r')

-- 13.3 Всички подмножества с filterM.
powerset :: [a] -> [[a]]
powerset = filterM (const [True, False])

-- ============================================================
-- Глава 14: Ципове
-- ============================================================

type ListZipper a = ([a], [a])   -- (напред, изминато)

data Crumb a = L a (Tree a) | R a (Tree a)
type Zipper a = (Tree a, [Crumb a])

-- 14.1 Движение напред и назад в списък. В краищата останете на място.
fwd, back :: ListZipper a -> ListZipper a
fwd (x:xs, bs) = (xs, x:bs)
fwd z = z
back (xs, b:bs) = (b:xs, bs)
back z = z

-- 14.2 Движение в дърво. При невъзможен ход върнете Nothing.
goL, goR, up :: Zipper a -> Maybe (Zipper a)
goL (Node x l r, cs) = Just (l, L x r : cs)
goL _ = Nothing
goR (Node x l r, cs) = Just (r, R x l : cs)
goR _ = Nothing
up (t, L x r : cs) = Just (Node x t r, cs)
up (t, R x l : cs) = Just (Node x l t, cs)
up (_, []) = Nothing

-- 14.3 Върнете се до корена и дайте цялото дърво.
top :: Zipper a -> Tree a
top z@(t, _) = maybe t top (up z)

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
