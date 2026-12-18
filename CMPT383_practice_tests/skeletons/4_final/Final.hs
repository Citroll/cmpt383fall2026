-- CMPT 383 Practice Final: Haskell code writing (Part 7, 25 marks, and Part 8c, 3 marks)
--
-- How to use:
--   - Do the question on paper first, under exam conditions.
--   - Then replace each `undefined` with your answer and run:
--
--         runghc Final.hs
--
--     or load it in ghci (ghci Final.hs) and type `main`.
--   - Each test prints "ok", "FAIL" (with what you got), or "TODO"
--     (still undefined, or it crashed).
--   - 7.4 reads from the keyboard, so it isn't in `main`: try it in ghci.
--   - The QuickCheck property for 7.5 is in FinalProps.hs, which uses your
--     runLength and decode from this file.
--   - Don't change anything below the TESTS line.
--
-- The exam says don't import anything. The only import here is for the
-- test code at the bottom; don't use it in your answers.

module Final where

import Control.Exception (SomeException, evaluate, try)


-------------------------------------------------------------------------------
-- 7.1 (5 marks)
--
-- runLength does run-length encoding: each run of equal adjacent elements
-- becomes an (element, count) pair. Include the most general type
-- signature. You may use takeWhile and dropWhile.
--
--   > runLength "aaabcc"
--   [('a',3),('b',1),('c',2)]
--   > runLength [1,1,2,1]
--   [(1,2),(2,1),(1,1)]
--   > runLength []
--   []
-------------------------------------------------------------------------------

-- TODO: write the most general type signature here

runLength = undefined


-------------------------------------------------------------------------------
-- 7.2 (5 marks)
--
-- (a) (2 marks) safeIndex returns Just the element at index n (counting from
--     0), or Nothing if n is out of range (including negative values).
--     Don't use !!.
-------------------------------------------------------------------------------

safeIndex :: [a] -> Int -> Maybe a
safeIndex = undefined

-- (b) (3 marks) Using safeIndex, addAt adds the elements at two indices.
--     It returns Nothing if either index is invalid.
--
--   > addAt [10,20,30] 0 2
--   Just 40
--   > addAt [10,20,30] 0 5
--   Nothing

addAt :: [Int] -> Int -> Int -> Maybe Int
addAt = undefined


-------------------------------------------------------------------------------
-- 7.3 (6 marks)
--
-- A rose tree: each node holds a value and a list of any number of
-- children. e.g. Rose 1 [Rose 2 [], Rose 3 [Rose 4 []]] has 4 nodes.
--
-- (`Eq` is derived only so the tests can compare trees.)
-------------------------------------------------------------------------------

data Rose a = Rose a [Rose a]
  deriving (Show, Eq)

-- (a) (3 marks) Make Rose an instance of Functor.

instance Functor Rose where
  fmap = undefined

-- (b) (3 marks) size returns the number of nodes in a rose tree.

size :: Rose a -> Int
size = undefined


-------------------------------------------------------------------------------
-- 7.4 (5 marks)
--
-- guessLoop secret count plays a number-guessing game. It prints "Guess: ",
-- reads an integer from the user, and then:
--   - if the guess is too small, prints "Too low" and asks again;
--   - if the guess is too big, prints "Too high" and asks again;
--   - if the guess is correct, prints "Correct! You took N guesses"
--     (N is the number of guesses) and stops.
-- It is started as guessLoop secret 1.
--
-- Not tested automatically. Try it in ghci:
--
--   > guessLoop 42 1
--   Guess: 10
--   Too low
--   Guess: 50
--   Too high
--   Guess: 42
--   Correct! You took 3 guesses
-------------------------------------------------------------------------------

guessLoop :: Int -> Int -> IO ()
guessLoop = undefined


-------------------------------------------------------------------------------
-- 7.5 (4 marks)
--
-- decode undoes runLength from 7.1. You may use replicate.
--
--   > decode [('a',3),('b',1)]
--   "aaab"
--
-- The QuickCheck property for this question goes in FinalProps.hs.
-------------------------------------------------------------------------------

decode :: [(a, Int)] -> [a]
decode = undefined


-------------------------------------------------------------------------------
-- 8 (c) (3 marks)
--
-- aboveAverage takes a NON-EMPTY list and returns the elements strictly
-- greater than the average of the list, in their original order.
--
--   > aboveAverage [1,2,3,10]
--   [10.0]
-------------------------------------------------------------------------------

aboveAverage :: [Double] -> [Double]
aboveAverage = undefined


-------------------------------------------------------------------------------
-------------------------------------------------------------------------------
--
-- TESTS: don't change anything below this line
--
-------------------------------------------------------------------------------
-------------------------------------------------------------------------------

check :: (Eq a, Show a) => String -> a -> a -> IO ()
check label actual expected = do
  r <- try (evaluate (actual == expected)) :: IO (Either SomeException Bool)
  case r of
    Right True  -> putStrLn ("ok    " ++ label)
    Right False -> do
      got <- safeShow actual
      putStrLn ("FAIL  " ++ label
                ++ "\n        got:      " ++ got
                ++ "\n        expected: " ++ show expected)
    Left e -> putStrLn ("TODO  " ++ label ++ "  (" ++ firstLine (show e) ++ ")")
  where
    firstLine = takeWhile (/= '\n')

safeShow :: Show a => a -> IO String
safeShow x = do
  r <- try (evaluate (forceString (show x))) :: IO (Either SomeException String)
  return (either (const "<crashed while printing>") id r)
  where
    forceString s = length s `seq` s

exampleRose :: Rose Int
exampleRose = Rose 1 [Rose 2 [], Rose 3 [Rose 4 []]]

main :: IO ()
main = do
  putStrLn "--- 7.1 ---"
  check "runLength \"aaabcc\"" (runLength "aaabcc") ([('a',3),('b',1),('c',2)] :: [(Char, Int)])
  check "runLength [1,1,2,1]" (runLength [1,1,2,1 :: Int]) ([(1,2),(2,1),(1,1)] :: [(Int, Int)])
  check "runLength []" (runLength ([] :: [Int])) ([] :: [(Int, Int)])
  check "runLength \"x\"" (runLength "x") ([('x',1)] :: [(Char, Int)])

  putStrLn "--- 7.2 (a) ---"
  check "safeIndex [10,20,30] 0" (safeIndex [10,20,30 :: Int] 0) (Just 10)
  check "safeIndex [10,20,30] 2" (safeIndex [10,20,30 :: Int] 2) (Just 30)
  check "safeIndex [10,20,30] 3" (safeIndex [10,20,30 :: Int] 3) Nothing
  check "safeIndex [10,20,30] (-1)" (safeIndex [10,20,30 :: Int] (-1)) Nothing
  check "safeIndex [] 0" (safeIndex ([] :: [Int]) 0) Nothing

  putStrLn "--- 7.2 (b) ---"
  check "addAt [10,20,30] 0 2" (addAt [10,20,30] 0 2) (Just 40)
  check "addAt [10,20,30] 0 5" (addAt [10,20,30] 0 5) Nothing
  check "addAt [10,20,30] (-1) 0" (addAt [10,20,30] (-1) 0) Nothing
  check "addAt [10,20,30] 1 1" (addAt [10,20,30] 1 1) (Just 40)

  putStrLn "--- 7.3 (a) ---"
  check "fmap (*2) (Rose 1 [Rose 2 [], Rose 3 [Rose 4 []]])"
        (fmap (*2) exampleRose)
        (Rose 2 [Rose 4 [], Rose 6 [Rose 8 []]])
  check "fmap show (Rose 5 [])" (fmap show (Rose (5 :: Int) [])) (Rose "5" [])

  putStrLn "--- 7.3 (b) ---"
  check "size (Rose 1 [Rose 2 [], Rose 3 [Rose 4 []]])" (size exampleRose) 4
  check "size (Rose 'x' [])" (size (Rose 'x' [])) 1
  check "size (Rose 0 [Rose 1 [], Rose 2 [], Rose 3 []])" (size (Rose (0 :: Int) [Rose 1 [], Rose 2 [], Rose 3 []])) 4

  putStrLn "--- 7.5 ---"
  check "decode [('a',3),('b',1)]" (decode [('a',3),('b',1)]) "aaab"
  check "decode []" (decode ([] :: [(Char, Int)])) ""
  check "decode [(7,2),(8,1)]" (decode [(7 :: Int,2),(8,1)]) [7,7,8]

  putStrLn "--- 8 (c) ---"
  check "aboveAverage [1,2,3,10]" (aboveAverage [1,2,3,10]) [10]
  check "aboveAverage [5]" (aboveAverage [5]) []
  check "aboveAverage [2,2,2]" (aboveAverage [2,2,2]) []
  check "aboveAverage [3,-1,1]" (aboveAverage [3,-1,1]) [3]

  putStrLn ""
  putStrLn "7.4: try guessLoop in ghci.  7.5 property: see FinalProps.hs."
