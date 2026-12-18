-- CMPT 383 Practice Test 3 (Haskell): Part D, Code Writing (32 marks)
--
-- How to use:
--   - Do the question on paper first, under exam conditions.
--   - Then replace each `undefined` with your answer and run:
--
--         runghc Test3.hs
--
--     or load it in ghci (ghci Test3.hs) and type `main`.
--   - Each test prints "ok", "FAIL" (with what you got), or "TODO"
--     (still undefined, or it crashed).
--   - D6 reads from the keyboard, so it isn't in `main`: try it in ghci.
--   - D7 (QuickCheck) is in Test3Props.hs.
--   - Don't change anything below the TESTS line.
--
-- The exam says don't import anything. The only import here is for the
-- test code at the bottom; don't use it in your answers.

module Test3 where

import Control.Exception (SomeException, evaluate, try)


-------------------------------------------------------------------------------
-- D1 (4 marks)
--
-- Using recursion and pattern matching, write compress, which removes
-- ADJACENT duplicate elements from a list. Include the most general type
-- signature.
--
--   > compress "aaabccaa"
--   "abca"
--   > compress [1,1,1]
--   [1]
--   > compress []
--   []
-------------------------------------------------------------------------------

-- TODO: write the most general type signature here

compress = undefined


-------------------------------------------------------------------------------
-- D2 (4 marks)
--
-- Using a SINGLE call to foldr (no explicit recursion), write myUnzip,
-- which works the same as the standard unzip function.
--
--   > myUnzip [(1,'a'),(2,'b'),(3,'c')]
--   ([1,2,3],"abc")
-------------------------------------------------------------------------------

myUnzip :: [(a, b)] -> ([a], [b])
myUnzip = undefined


-------------------------------------------------------------------------------
-- D3 (3 marks)
--
-- A one-line POINT-FREE function that returns the number of upper-case
-- letters 'A' to 'Z' in a string. Use (.), no lambda, no imports.
--
--   > numUpper "Hello World ABC"
--   5
-------------------------------------------------------------------------------

numUpper :: String -> Int
numUpper = undefined


-------------------------------------------------------------------------------
-- D4 (6 marks)
--
-- eval returns Nothing if a division by 0 happens ANYWHERE in the
-- expression. Use `div` for division. You may write helper functions.
--
--   > eval (Add (Num 2) (Mul (Num 3) (Num 4)))
--   Just 14
--   > eval (Div (Num 10) (Add (Num 1) (Num (-1))))
--   Nothing
--   > eval (Div (Num 17) (Num 5))
--   Just 3
-------------------------------------------------------------------------------

data Expr = Num Int
          | Add Expr Expr
          | Mul Expr Expr
          | Div Expr Expr
          deriving Show

eval :: Expr -> Maybe Int
eval = undefined


-------------------------------------------------------------------------------
-- D5 (5 marks)
--
-- (a) (3 marks) Make Tree an instance of the Functor type class.
--
-- (`Eq` is derived only so the tests can compare trees.)
-------------------------------------------------------------------------------

data Tree a = Empty | Node (Tree a) a (Tree a)
  deriving (Show, Eq)

instance Functor Tree where
  fmap = undefined

-- (b) (2 marks) Using your instance, what does
--
--       fmap show (Node Empty 3 (Node Empty 4 Empty))
--
--     evaluate to? What is its type? Write your answer here, then check it
--     in ghci (evaluate it, and use :t).
--
--     Value:
--     Type:


-------------------------------------------------------------------------------
-- D6 (5 marks)
--
-- sumInputs n reads n lines from the user, each holding a single integer,
-- and returns their sum. If n is 0, no lines are read and the result is 0.
-- e.g. if the user types 4, 10, and -3, then sumInputs 3 returns 11.
--
-- Not tested automatically. Try it in ghci:
--
--   > sumInputs 3
--   4
--   10
--   -3
--   11
--   > sumInputs 0
--   0
-------------------------------------------------------------------------------

sumInputs :: Int -> IO Int
sumInputs = undefined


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
  putStrLn "--- D1 ---"
  check "compress \"aaabccaa\"" (compress "aaabccaa") "abca"
  check "compress [1,1,1]" (compress [1,1,1 :: Int]) ([1] :: [Int])
  check "compress []" (compress ([] :: [Int])) ([] :: [Int])
  check "compress [1,2,1,2]" (compress [1,2,1,2 :: Int]) ([1,2,1,2] :: [Int])
  check "compress \"aabb\"" (compress "aabb") "ab"

  putStrLn "--- D2 ---"
  check "myUnzip [(1,'a'),(2,'b'),(3,'c')]" (myUnzip [(1 :: Int,'a'),(2,'b'),(3,'c')]) ([1,2,3],"abc")
  check "myUnzip []" (myUnzip ([] :: [(Int, Char)])) ([], "")

  putStrLn "--- D3 ---"
  check "numUpper \"Hello World ABC\"" (numUpper "Hello World ABC") 5
  check "numUpper \"\"" (numUpper "") 0
  check "numUpper \"no caps 123!\"" (numUpper "no caps 123!") 0
  check "numUpper \"ZAz@[\"" (numUpper "ZAz@[") 2

  putStrLn "--- D4 ---"
  check "eval (Add (Num 2) (Mul (Num 3) (Num 4)))" (eval (Add (Num 2) (Mul (Num 3) (Num 4)))) (Just 14)
  check "eval (Div (Num 10) (Add (Num 1) (Num (-1))))" (eval (Div (Num 10) (Add (Num 1) (Num (-1))))) Nothing
  check "eval (Div (Num 17) (Num 5))" (eval (Div (Num 17) (Num 5))) (Just 3)
  check "eval (Num 7)" (eval (Num 7)) (Just 7)
  check "eval (Mul (Num 0) (Div (Num 1) (Num 0)))" (eval (Mul (Num 0) (Div (Num 1) (Num 0)))) Nothing
  check "eval (Add (Div (Num 8) (Num 2)) (Num 1))" (eval (Add (Div (Num 8) (Num 2)) (Num 1))) (Just 5)

  putStrLn "--- D5 (a) ---"
  check "fmap (+1) Empty" (fmap (+1) (Empty :: Tree Int)) Empty
  check "fmap (*10) (Node (Node Empty 1 Empty) 2 (Node Empty 3 Empty))"
        (fmap (*10) (Node (Node Empty 1 Empty) 2 (Node Empty 3 Empty) :: Tree Int))
        (Node (Node Empty 10 Empty) 20 (Node Empty 30 Empty))
  check "fmap even (Node Empty 3 (Node Empty 4 Empty))"
        (fmap even (Node Empty 3 (Node Empty 4 Empty) :: Tree Int))
        (Node Empty False (Node Empty True Empty))

  putStrLn ""
  putStrLn "D6: try sumInputs in ghci.  D7: see Test3Props.hs."
