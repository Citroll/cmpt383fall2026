-- CMPT 383 Practice Test 3 (Haskell): D7, QuickCheck (5 marks)
--
-- Needs QuickCheck. If `import Test.QuickCheck` fails, install it with:
--
--     cabal install --lib QuickCheck
--
-- Then run:
--
--     runghc Test3Props.hs
--
-- or load it in ghci (ghci Test3Props.hs) and type `main`.
--
-- D7. Here is a reverse function:

import Test.QuickCheck

myReverse :: [a] -> [a]
myReverse []     = []
myReverse (x:xs) = myReverse xs ++ [x]

-- (a) (4 marks) Write THREE DIFFERENT QuickCheck properties that a correct
--     myReverse should satisfy, with type signatures. At least one property
--     must only test NON-EMPTY lists (use either ==> or NonEmptyList). Use
--     Int as the element type.
--
--     Write your properties in terms of `rev` (below), not myReverse. Then,
--     to check that your properties actually catch bugs, change `rev` to
--     one of the broken versions and run again: a good set of properties
--     should fail for each of them.

rev :: [Int] -> [Int]
rev = myReverse
-- rev = brokenId
-- rev = brokenDropsLast
-- rev = brokenSorts

-- TODO: your three properties go here.



-- (b) (1 mark) If one of your properties uses ==>, what must its return
--     type be, and why?
--
--     Answer:


main :: IO ()
main = do
  -- TODO: add one line for each property, e.g.
  --   quickCheck prop_yourName
  putStrLn "Add your properties to main."


-------------------------------------------------------------------------------
-- Broken versions of reverse, for testing your properties.
-------------------------------------------------------------------------------

brokenId :: [Int] -> [Int]
brokenId xs = xs

brokenDropsLast :: [Int] -> [Int]
brokenDropsLast xs = drop 1 (myReverse xs)

brokenSorts :: [Int] -> [Int]
brokenSorts []     = []
brokenSorts (p:xs) = brokenSorts [x | x <- xs, x > p] ++ [p] ++ brokenSorts [x | x <- xs, x <= p]
