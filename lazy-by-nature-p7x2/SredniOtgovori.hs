{-# OPTIONS_GHC -Wno-unused-imports #-}
module Main where

import Control.Exception
import Data.Char
import Data.List
import System.IO

-- ОТГОВОРИ на междинната част. Стартиране: runghc SredniOtgovori.hs

-- ============================================================
-- 1. Боб, тийнейджърът
-- ============================================================

-- Боб е мързелив тийнейджър и отговаря много ограничено. Напишете функция,
-- която по репликата към него връща отговора му: ако му крещите въпрос
-- (само главни букви и завършва с „?“), отговаря „Успокой се, знам какво
-- правя!“; ако само му крещите, „Успокой се!“; ако е обикновен въпрос,
-- „Разбира се.“; ако не сте казали нищо (празен низ или само интервали),
-- „Хайде де, кажи нещо!“; във всички останали случаи - „Както кажеш.“.
-- Крясък има само ако има поне една буква и всички букви са главни.

hey :: String -> String
hey s
  | all isSpace s       = "Хайде де, кажи нещо!"
  | shouting && question = "Успокой се, знам какво правя!"
  | shouting             = "Успокой се!"
  | question             = "Разбира се."
  | otherwise            = "Както кажеш."
  where
    trimmed  = dropWhileEnd isSpace s
    question = not (null trimmed) && last trimmed == '?'
    letters  = filter isAlpha s
    shouting = not (null letters) && all isUpper letters

-- ============================================================
-- 2. Колац: колко стъпки до 1
-- ============================================================

-- Вземете положително цяло число. Ако е четно, разделете го на 2; ако е
-- нечетно, умножете го по 3 и прибавете 1. Повтаряйте. За всяко число,
-- което сме пробвали, рано или късно се стига до 1 - никой не е доказал, че
-- винаги е така, но и никой не е намерил изключение. Напишете функция,
-- която брои стъпките до 1. За 1 стъпките са 0. За нула и отрицателни числа
-- върнете Nothing. За 27 отговорът е 111 - нелошо за толкова малко число.

collatzSteps :: Integer -> Maybe Int
collatzSteps n
  | n <= 0    = Nothing
  | otherwise = Just (go n)
  where
    go 1 = 0
    go m = 1 + go (if even m then m `div` 2 else 3 * m + 1)

-- ============================================================
-- 3. Зърната на шахматната дъска
-- ============================================================

-- Легендата разказва за мъдрец, който поискал от царя награда: едно зърно
-- пшеница на първото квадратче на шахматната дъска, две на второто, четири
-- на третото и така нататък, всяко следващо двойно на предишното. Царят се
-- съгласил, без да смята. Напишете две неща: grainsOn n - колко зърна има
-- на квадратче n (от 1 до 64, извън дъската Nothing), и totalGrains -
-- всички зърна на дъската общо. Внимавайте с типовете: отговорът не се
-- събира в Int.

grainsOn :: Int -> Maybe Integer
totalGrains :: Integer
grainsOn n
  | 1 <= n && n <= 64 = Just (2 ^ (n - 1))
  | otherwise         = Nothing

totalGrains = (2 :: Integer) ^ 64 - 1

-- ============================================================
-- 4. Картата истинска ли е
-- ============================================================

-- Номерата на банковите карти не са случайни: последната цифра е контролна
-- и се проверява по алгоритъма на Лун. Махнете интервалите. Отдясно наляво
-- удвоявайте всяка втора цифра; ако удвоената стане двуцифрена, извадете 9.
-- Съберете всичко - при истинска карта сборът се дели на 10. Напишете
-- функция, която проверява номер на карта. Нещо, което не е цифра или
-- интервал, прави номера невалиден, както и номер от една-единствена цифра.
-- Например „4539 3195 0343 6467“ е валиден, а „8273 1232 7352 0569“ не е.

validCard :: String -> Bool
validCard s =
  length cleaned > 1 && all isDigit cleaned && checksum `mod` 10 == 0
  where
    cleaned  = filter (/= ' ') s
    digits   = map digitToInt cleaned
    checksum = sum [ if odd i then doubled x else x
                   | (i, x) <- zip [0 ..] (reverse digits) ]
    doubled x = let d = 2 * x in if d > 9 then d - 9 else d

-- ============================================================
-- 5. Крипто квадрат
-- ============================================================

-- Старият шифър с квадрат работи така: от текста се оставят само буквите и
-- цифрите, всичко става с малки букви, после се нарежда на редове в
-- правоъгълник, чиято ширина е най-малкото цяло число, не по-малко от корен
-- квадратен от дължината. Шифърът се чете по колони, колоните се разделят с
-- интервал. Например „chill out“ става „clu hlt io“, а „Feed the dog“ става
-- „fto ehg ee dd“. Напишете функцията. За празен текст върнете празен низ.

cryptoSquare :: String -> String
cryptoSquare s
  | null clean = ""
  | otherwise  = unwords (transpose (chunks width clean))
  where
    clean = [toLower ch | ch <- s, isAlphaNum ch]
    width = ceiling (sqrt (fromIntegral (length clean) :: Double))
    chunks _ [] = []
    chunks n xs = take n xs : chunks n (drop n xs)

-- ============================================================
-- 6. Роботът
-- ============================================================

-- Робот се движи по безкрайна мрежа. Състоянието му е тройка (x, y,
-- посока). Командите са низ от букви: L - завърти се наляво, R - завърти се
-- надясно, A - една стъпка напред. Всичко друго роботът не разбира и го
-- пропуска. Напишете функция, която по начално състояние и команди връща
-- крайното състояние. Север е нагоре, тоест y расте. Например робот от (0,
-- 0, North) с команди „RAALAL“ свършва в (2, 1, West).

data Direction = North | East | South | West
  deriving (Eq, Show)

type Robot = (Int, Int, Direction)

robot :: Robot -> String -> Robot
robot = foldl step
  where
    step (x, y, d) 'L' = (x, y, turnLeft d)
    step (x, y, d) 'R' = (x, y, turnRight d)
    step (x, y, d) 'A' = move (x, y, d)
    step state     _   = state
    turnLeft North = West
    turnLeft West  = South
    turnLeft South = East
    turnLeft East  = North
    turnRight North = East
    turnRight East  = South
    turnRight South = West
    turnRight West  = North
    move (x, y, North) = (x, y + 1, North)
    move (x, y, South) = (x, y - 1, South)
    move (x, y, East)  = (x + 1, y, East)
    move (x, y, West)  = (x - 1, y, West)

-- ============================================================
-- 7. Осем царици
-- ============================================================

-- Класиката: поставете осем царици на шахматна дъска така, че никоя да не
-- бие друга. Напишете функция queens n, която връща всички решения за дъска
-- n на n. Всяко решение е списък, в който i-тият елемент е колоната (от 0)
-- на царицата на i-тия ред. За n = 8 решенията са 92, за n = 4 са само 2, а
-- за n = 1 - едно. Подсказка от Къри: слагайте цариците ред по ред и
-- отрязвайте клона веднага щом новата царица бие някоя от предишните - така
-- търсенето остава малко.

queens :: Int -> [[Int]]
queens n
  | n <= 0    = []
  | otherwise = go 0 []
  where
    go row cols
      | row == n  = [reverse cols]
      | otherwise = [ sol
                    | c <- [0 .. n - 1]
                    , safe c cols
                    , sol <- go (row + 1) (c : cols) ]
    safe c cols =
      and [ c /= q && abs (c - q) /= dist
          | (dist, q) <- zip [1 ..] cols ]

-- ============================================================
-- 8. Играта на живота
-- ============================================================

-- Играта на живота на Конуей: дъска от живи (True) и мъртви (False) клетки,
-- всяко поколение се ражда от предишното по три правила. Жива клетка с
-- двама или трима живи съседи оцелява. Мъртва клетка с точно трима живи
-- съседи оживява. Всички останали умират или остават мъртви. Съседи са
-- осемте клетки около нея; извън дъската всичко е мъртво. Напишете функция,
-- която по дъска връща следващото поколение, със същия размер. Дъската е
-- правоъгълна. Ако ви хареса, пуснете я няколко пъти подред и гледайте
-- какво става с „планера“ от проверката.

nextGen :: [[Bool]] -> [[Bool]]
nextGen board =
  [ [ alive r c | c <- [0 .. width - 1] ] | r <- [0 .. height - 1] ]
  where
    height = length board
    width  = if null board then 0 else length (head board)
    cell r c
      | r < 0 || r >= height || c < 0 || c >= width = False
      | otherwise = board !! r !! c
    neighbours r c =
      length [ ()
             | dr <- [-1 .. 1], dc <- [-1 .. 1]
             , (dr, dc) /= (0, 0)
             , cell (r + dr) (c + dc) ]
    alive r c =
      neighbours r c == 3 || (cell r c && neighbours r c == 2)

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

main = do
  hSetEncoding stdout utf8
  check "1" (map hey ["Как си?", "ВНИМАВАЙ!", "КАКВО?", "   ", "Добре."]
             == ["Разбира се.", "Успокой се!", "Успокой се, знам какво правя!", "Хайде де, кажи нещо!", "Както кажеш."])
  check "2" (collatzSteps 27 == Just 111 && collatzSteps 1 == Just 0
             && collatzSteps 0 == Nothing && collatzSteps (-5) == Nothing)
  check "3" (grainsOn 1 == Just 1 && grainsOn 64 == Just 9223372036854775808
             && grainsOn 65 == Nothing && totalGrains == 18446744073709551615)
  check "4" (validCard "4539 3195 0343 6467" && not (validCard "8273 1232 7352 0569")
             && not (validCard "0") && not (validCard "4539a"))
  check "5" (cryptoSquare "chill out" == "clu hlt io"
             && cryptoSquare "Feed the dog" == "fto ehg ee dd"
             && cryptoSquare "" == "")
  check "6" (robot (0, 0, North) "RAALAL" == (2, 1, West)
             && robot (7, 3, North) "RAALAL" == (9, 4, West)
             && robot (0, 0, North) "AXA" == (0, 2, North))
  check "7" (length (queens 8) == 92 && length (queens 4) == 2
             && queens 1 == [[0]] && [0, 4, 7, 5, 2, 6, 1, 3] `elem` queens 8)
  check "8" (nextGen [[False, True, False], [False, True, False], [False, True, False]]
             == [[False, False, False], [True, True, True], [False, False, False]]
             && nextGen [[True, True], [True, True]] == [[True, True], [True, True]]
             && nextGen [[True]] == [[False]])
