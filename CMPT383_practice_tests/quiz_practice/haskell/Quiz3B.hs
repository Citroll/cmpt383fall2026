-- CMPT 383 Quiz Practice 3B (Haskell): new questions in the style of Quiz 3
--
-- Each question is a twin of the same-numbered question in Quiz3A.hs: same
-- shape and difficulty, different function. Together they make about a
-- 30-minute quiz.
--
-- How to use:
--   - Do the questions on paper first, timed, no notes.
--   - Then replace each `undefined` with your answer (and write the type
--     signatures where asked) and run:
--
--         runghc Quiz3B.hs
--
--     or load it in ghci (ghci Quiz3B.hs) and type `main`.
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
-- Q1 (like insert)
--
-- Write a function delete x lst that removes the FIRST occurrence of x from
-- lst. If x isn't in lst, lst is returned unchanged. Include its type
-- signature, and make it as general as possible. Don't import any code, and
-- don't use list comprehensions.
--
--   delete 3 [1,3,2,3]   evaluates to [1,2,3]
--   delete 9 [1,2]       evaluates to [1,2]
--   delete 'a' "banana"  evaluates to "bnana"
-------------------------------------------------------------------------------

-- TODO: write the most general type signature here
delete :: Eq a => a -> [a] -> [a]
delete _ [] = []
delete x (y:ys)
  | x == y  = ys
  | otherwise = y : delete x ys


-------------------------------------------------------------------------------
-- Q2 (like safeDiv)
--
-- Write safeLast lst, which returns the last element of lst wrapped in a
-- Just, or Nothing if lst is empty. Include the most general type signature.
--
--   safeLast [1,2,3]   returns Just 3
--   safeLast "hi"      returns Just 'i'
--   safeLast []        returns Nothing
-------------------------------------------------------------------------------

-- TODO: write the most general type signature here
safeLast :: [a] -> Maybe a
safeLast [] = Nothing
safeLast [x] = Just x
safeLast (x:xs) = safeLast xs


-------------------------------------------------------------------------------
-- Q3 (like isort)
--
-- Using recursion and pattern matching, write merge, which takes two lists
-- that are already sorted and returns one sorted list holding all the
-- elements of both. Include the most general type signature.
--
--   merge [1,4,6] [2,3,7]   evaluates to [1,2,3,4,6,7]
--   merge "ace" ""          evaluates to "ace"
-------------------------------------------------------------------------------

-- TODO: write the most general type signature here
merge :: Ord a => [a] -> [a] -> [a]
merge xs [] = xs
merge [] xs = xs
merge (x:xs) (y:ys)
  | x <= y  = x : merge xs (y:ys)
  | otherwise   = y : merge (x:xs) ys


-------------------------------------------------------------------------------
-- Q4 (like safeAverage)
--
-- Using a SINGLE call to foldr (no explicit recursion), write safeMaximum,
-- which returns the largest element of a list in a Just, or Nothing for the
-- empty list.
--
--   safeMaximum [3,9,2]   evaluates to Just 9
--   safeMaximum ""        evaluates to Nothing
-------------------------------------------------------------------------------

safeMaximum :: Ord a => [a] -> Maybe a
safeMaximum = undefined


-------------------------------------------------------------------------------
-- Q5 (like showDiv: Functor)
--
-- Using fmap and safeLast (no pattern matching, guards, case, or if), write
-- lastLength, which returns the length of the last string in a list, or
-- Nothing if the list is empty.
--
--   lastLength ["one", "three"]   evaluates to Just 5
--   lastLength []                 evaluates to Nothing
-------------------------------------------------------------------------------

lastLength :: [String] -> Maybe Int
lastLength = undefined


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
  check "delete 3 [1,3,2,3]" (delete 3 [1,3,2,3 :: Int]) [1,2,3]
  check "delete 9 [1,2]" (delete 9 [1,2 :: Int]) [1,2]
  check "delete 'a' \"banana\"" (delete 'a' "banana") "bnana"
  check "delete 1 []" (delete 1 ([] :: [Int])) ([] :: [Int])
  check "delete (Just 1) [Nothing, Just 1]" (delete (Just 1) [Nothing, Just (1 :: Int)]) [Nothing :: Maybe Int]

  putStrLn "--- Q2 ---"
  check "safeLast [1,2,3]" (safeLast [1,2,3 :: Int]) (Just 3)
  check "safeLast \"hi\"" (safeLast "hi") (Just 'i')
  check "safeLast []" (safeLast ([] :: [Int])) (Nothing :: Maybe Int)
  check "safeLast [id]  (any type works)" (fmap (\f -> f 'x') (safeLast [id])) (Just 'x')

  putStrLn "--- Q3 ---"
  check "merge [1,4,6] [2,3,7]" (merge [1,4,6] [2,3,7 :: Int]) [1,2,3,4,6,7]
  check "merge \"ace\" \"\"" (merge "ace" "") "ace"
  check "merge [] [1,2]" (merge [] [1,2 :: Int]) [1,2]
  check "merge [1,1,5] [1,2]" (merge [1,1,5] [1,2 :: Int]) [1,1,1,2,5]

  putStrLn "--- Q4 ---"
  check "safeMaximum [3,9,2]" (safeMaximum [3,9,2 :: Int]) (Just 9)
  check "safeMaximum \"\"" (safeMaximum "") Nothing
  check "safeMaximum \"hello\"" (safeMaximum "hello") (Just 'o')
  check "safeMaximum [-4,-2,-8]" (safeMaximum [-4,-2,-8 :: Int]) (Just (-2))

  putStrLn "--- Q5 ---"
  check "lastLength [\"one\", \"three\"]" (lastLength ["one", "three"]) (Just 5)
  check "lastLength []" (lastLength []) Nothing
  check "lastLength [\"abc\", \"\"]" (lastLength ["abc", ""]) (Just 0)
