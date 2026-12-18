-- CMPT 383 Quiz Practice 3A (Haskell): questions from Quiz 3, Fall 2026
--
-- Q1 and Q2 are the code-writing questions from Quiz 3 (Haskell), Fall 2026,
-- word for word. Q3 to Q5 are extra questions at the same level that build on
-- them (folds and Functor/fmap). Together they make about a 30-minute quiz.
--
-- How to use:
--   - Do the questions on paper first, timed, no notes.
--   - Then replace each `undefined` with your answer (and write the type
--     signatures where asked) and run:
--
--         runghc Quiz3A.hs
--
--     or load it in ghci (ghci Quiz3A.hs) and type `main`.
--   - Each test prints "ok", "FAIL" (with what you got), or "TODO" (still
--     undefined, or it crashed).
--   - If a type signature you write is wrong or too specific, the whole file
--     won't compile, and GHC's error tells you which test is using it at a
--     type your signature doesn't allow. That's part of the check.
--   - Don't change anything below the TESTS line.
--
-- The quiz says don't import anything. The only import here is for the test
-- code at the bottom; don't use it in your answers.

module Main where

import Control.Exception (SomeException, evaluate, try)


-------------------------------------------------------------------------------
-- Q1 (Quiz 3, Q3)
--
-- Write a function insert x lst that inserts the item x into the correct
-- location of the already-sorted list lst. Include its type signature, and
-- make the type signature as general as possible. Don't import any code, and
-- don't use list comprehensions.
--
--   insert 3 [1,2,4,5]   evaluates to [1,2,3,4,5]
--   insert 9 []          evaluates to [9]
--   insert 'z' "bdwy"    evaluates to "bdwyz"
-------------------------------------------------------------------------------

-- TODO: write the most general type signature here
insert :: (Ord a) => a -> [a] -> [a]
insert x [] = [x]
insert x (y:ys) = if x <= y then x:y:ys
                  else y : insert x ys


-------------------------------------------------------------------------------
-- Q2 (Quiz 3, Q4)
--
-- Write safeDiv x y, which calculates div x y, where x and y are both Ints.
-- It returns the result as a value of type Maybe Int, but if y is 0 it
-- returns Nothing. Include the type signature.
--
--   safeDiv 12 3   returns Just 4
--   safeDiv 12 0   returns Nothing
-------------------------------------------------------------------------------

-- TODO: write the type signature here
safeDiv :: Int -> Int -> Maybe Int
safeDiv _ 0 = Nothing
safeDiv x y = Just (div x y)


-------------------------------------------------------------------------------
-- Q3 (extra)
--
-- Using your insert from Q1 and a SINGLE call to foldr (no explicit
-- recursion), write isort, which sorts a list using insertion sort. Include
-- the most general type signature.
--
--   isort [3,1,2]     evaluates to [1,2,3]
--   isort "banana"    evaluates to "aaabnn"
-------------------------------------------------------------------------------

-- TODO: write the most general type signature here
isort :: Ord a => [a] -> [a]
isort = foldr insert []


-------------------------------------------------------------------------------
-- Q4 (extra)
--
-- Using safeDiv from Q2 (no pattern matching, guards, or if), write
-- safeAverage, which returns the average (using div) of a list of Ints, or
-- Nothing for the empty list.
--
--   safeAverage [1,2,3,6]   evaluates to Just 3
--   safeAverage []          evaluates to Nothing
-------------------------------------------------------------------------------

safeAverage :: [Int] -> Maybe Int
safeAverage [] = Nothing
safeAverage xs = safeDiv (sum xs) (length xs)


-------------------------------------------------------------------------------
-- Q5 (extra: Functor)
--
-- Using fmap and safeDiv (no pattern matching, guards, case, or if), write
-- showDiv x y, which returns the result of safeDiv x y as a String inside a
-- Just, or Nothing if y is 0.
--
--   showDiv 12 3   evaluates to Just "4"
--   showDiv 1 0    evaluates to Nothing
-------------------------------------------------------------------------------

showDiv :: Int -> Int -> Maybe String
showDiv _ 0 = Nothing
showDiv x y = fmap show (safeDiv x y)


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

main :: IO ()
main = do
  putStrLn "--- Q1 ---"
  check "insert 3 [1,2,4,5]" (insert 3 [1,2,4,5 :: Int]) [1,2,3,4,5]
  check "insert 9 []" (insert 9 ([] :: [Int])) ([9] :: [Int])
  check "insert 'z' \"bdwy\"" (insert 'z' "bdwy") "bdwyz"
  check "insert 0 [1,2]" (insert 0 [1,2 :: Int]) [0,1,2]
  check "insert 2 [1,2,3]" (insert 2 [1,2,3 :: Int]) [1,2,2,3]
  check "insert 1.5 [1.0,2.0]" (insert 1.5 [1.0,2.0 :: Double]) [1.0,1.5,2.0]

  putStrLn "--- Q2 ---"
  check "safeDiv 12 3" (safeDiv 12 3) (Just 4 :: Maybe Int)
  check "safeDiv 12 0" (safeDiv 12 0) (Nothing :: Maybe Int)
  check "safeDiv 7 2" (safeDiv 7 2) (Just 3 :: Maybe Int)
  check "safeDiv 0 5" (safeDiv 0 5) (Just 0 :: Maybe Int)

  putStrLn "--- Q3 ---"
  check "isort [3,1,2]" (isort [3,1,2 :: Int]) [1,2,3]
  check "isort \"banana\"" (isort "banana") "aaabnn"
  check "isort []" (isort ([] :: [Int])) ([] :: [Int])
  check "isort [5,4,3,2,1,1]" (isort [5,4,3,2,1,1 :: Int]) [1,1,2,3,4,5]

  putStrLn "--- Q4 ---"
  check "safeAverage [1,2,3,6]" (safeAverage [1,2,3,6]) (Just 3)
  check "safeAverage []" (safeAverage []) Nothing
  check "safeAverage [7]" (safeAverage [7]) (Just 7)

  putStrLn "--- Q5 ---"
  check "showDiv 12 3" (showDiv 12 3) (Just "4")
  check "showDiv 1 0" (showDiv 1 0) Nothing
  check "showDiv (-9) 2" (showDiv (-9) 2) (Just "-5")
