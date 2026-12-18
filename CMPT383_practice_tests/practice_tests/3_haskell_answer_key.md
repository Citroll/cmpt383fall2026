# CMPT 383 Practice Test 3: Haskell, Answer Key

Every type and value here was checked in GHCi (GHC 9.4.7), and the QuickCheck
properties were run with QuickCheck 2.14. Questions marked **(harder)** are a
step above the semester quiz.

---

## Part A: Type Signatures

| # | Expression | Answer |
|---|---|---|
| A1 | `tail` | `[a] -> [a]` |
| A2 | `zip` | `[a] -> [b] -> [(a, b)]` |
| A3 | `foldl` | `(b -> a -> b) -> b -> [a] -> b` |
| A4 | `map (+1)` | `Num b => [b] -> [b]` |
| A5 | `\x -> (x, [x])` | `a -> (a, [a])` |
| A6 | `fmap` | `Functor f => (a -> b) -> f a -> f b` |
| A7 | `putStrLn` | `String -> IO ()` |
| A8 | `getLine` | `IO String` |
| A9 | `Just` | `a -> Maybe a` |
| A10 | `flip` | `(a -> b -> c) -> b -> a -> c` |
| A11 | `filter even` | `Integral a => [a] -> [a]` |
| A12 | `fmap length` **(harder)** | `Functor f => f [a] -> f Int` |

Notes:

- A3: compare this with `foldr :: (a -> b -> b) -> b -> [a] -> b`. In `foldl`, the accumulator is the **first** argument of the folding function.
- A4: any letter is fine, as long as you use it consistently (e.g. `Num a => [a] -> [a]`).
- A11: `even` needs `Integral`, not just `Num`.
- A12: `length` has type `[a] -> Int`, so `fmap length` turns a container of lists into a container of `Int`s. GHCi shows `(Functor f, Foldable t) => f (t a) -> f Int`, which is also accepted.

---

## Part B: Code Reading

| # | Answer | Why |
|---|---|---|
| B1 | `[2,6,10,14,18]` | The odd numbers from 1 to 9, doubled. |
| B2 | `"cba"` | Each `x` is added to the **end** of the accumulated list, so the list is reversed. |
| B3 | `"hello"` | |
| B4 | `Just 10` | |
| B5 | `[1,3,0]` | For lists, `fmap` is `map`. |
| B6 | `[1,3,5]` | `filter even` gives `[2,4,6]`, then `subtract 1` from each. Note that `(subtract 1)` is not the same as `(-1)`, which is just the number negative one. |
| B7 | `[(1,'a'),(2,'b'),(3,'c')]` | `zip` stops at the shorter list, so the infinite list `[1..]` is fine. |
| B8 | `121` **(harder)** | Lazy evaluation: only enough squares are made to find the first one over 100, which is `11^2`. |
| B9 | `4` | `((10 - 1) - 2) - 3`. A left fold nests the brackets to the left. |
| B10 | `Node (Leaf 2) (Leaf 3)` | `fmap` keeps the shape of the tree and changes only the values. |

---

## Part C: Short Answer

**C1. (2 marks)** Function application binds more tightly than `++`, so the last line is read as `(putStrLn "Your name has ") ++ show n ++ " letters"`. This tries to use `++` on an `IO ()` action, which is a type error. Fix it with brackets or `$`:

```haskell
  putStrLn ("Your name has " ++ show n ++ " letters")
  -- or
  putStrLn $ "Your name has " ++ show n ++ " letters"
```

**C2. (2 marks)** Use `x <- e` when `e` is an **action** (e.g. `IO String`): it runs the action and binds `x` to the result (a `String`). Use `let x = e` when `e` is an ordinary **pure** value with no IO.

```haskell
name <- getLine
let n = read name :: Int
```

(This is exactly the situation in `repeatName.hs`: `read` returns an `Int`, not an `IO Int`, so it needs `let`.)

**C3. (2 marks)**

```haskell
fmap id      = id                  -- mapping the identity function changes nothing
fmap (g . h) = fmap g . fmap h     -- fmap distributes over composition
```

---

## Part D: Code Writing

**D1. (4 marks)**

```haskell
compress :: Eq a => [a] -> [a]
compress []         = []
compress [x]        = [x]
compress (x:y:rest)
  | x == y    = compress (y:rest)
  | otherwise = x : compress (y:rest)
```

*Marking:* 1 mark for the type signature (the `Eq a` constraint is needed), 1 mark for the base cases, and 2 marks for the recursive case. A common bug is writing `| x == y = x : compress rest`, which skips an element: `"aab"` becomes `"ab"` by luck, but `"aaa"` becomes `"aa"`.

**D2. (4 marks)** **(harder)**

```haskell
myUnzip :: [(a, b)] -> ([a], [b])
myUnzip = foldr (\(x, y) (xs, ys) -> (x:xs, y:ys)) ([], [])
```

The accumulator is itself a pair of lists. The lambda uses **tuple patterns** for both of its arguments.

**D3. (3 marks)**

```haskell
numUpper :: String -> Int
numUpper = length . filter (`elem` ['A'..'Z'])
```

`` (`elem` ['A'..'Z']) `` is an operator section: it is the same as `\c -> elem c ['A'..'Z']`. Also accepted: `length . filter (\c -> c >= 'A' && c <= 'Z')`, which loses 1 mark because it uses a lambda.

**D4. (6 marks)** **(harder)** A solution using pattern matching and helper functions:

```haskell
eval :: Expr -> Maybe Int
eval (Num n)   = Just n
eval (Add a b) = combine (+) (eval a) (eval b)
eval (Mul a b) = combine (*) (eval a) (eval b)
eval (Div a b) = safeDiv (eval a) (eval b)

combine :: (Int -> Int -> Int) -> Maybe Int -> Maybe Int -> Maybe Int
combine f (Just x) (Just y) = Just (f x y)
combine _ _        _        = Nothing

safeDiv :: Maybe Int -> Maybe Int -> Maybe Int
safeDiv (Just x) (Just y) | y /= 0 = Just (div x y)
safeDiv _        _                 = Nothing
```

A solution using do-blocks with `Maybe` (as in `bind_examples.hs`), which also gets full marks:

```haskell
eval :: Expr -> Maybe Int
eval (Num n)   = Just n
eval (Add a b) = do x <- eval a
                    y <- eval b
                    Just (x + y)
eval (Mul a b) = do x <- eval a
                    y <- eval b
                    Just (x * y)
eval (Div a b) = do x <- eval a
                    y <- eval b
                    if y == 0 then Nothing else Just (div x y)
```

*Marking:* 1 mark for `Num`, 1 mark each for `Add` and `Mul`, 2 marks for `Div`, and 1 mark for passing `Nothing` up from any sub-expression. Writing `Just (eval a + eval b)` is a type error, because you can't add two `Maybe Int`s.

**D5. (5 marks)**

(a) **(3 marks)**

```haskell
instance Functor Tree where
  -- fmap :: (a -> b) -> Tree a -> Tree b
  fmap _ Empty        = Empty
  fmap f (Node l x r) = Node (fmap f l) (f x) (fmap f r)
```

(b) **(2 marks)** It evaluates to `Node Empty "3" (Node Empty "4" Empty)`, and its type is `Tree String`.

**D6. (5 marks)**

```haskell
sumInputs :: Int -> IO Int
sumInputs 0 = return 0
sumInputs n = do line <- getLine
                 let x = read line :: Int
                 rest <- sumInputs (n - 1)
                 return (x + rest)
```

*Marking:* 1 mark for the base case `return 0` (not just `0`, because the result must be an `IO Int`), 1 mark for `line <- getLine`, 1 mark for `let ... read`, 1 mark for `rest <- sumInputs (n - 1)`, and 1 mark for `return (x + rest)`. Writing `x + sumInputs (n - 1)` is a type error, because `sumInputs (n - 1)` is an `IO Int`, not an `Int`.

**D7. (5 marks)**

(a) **(4 marks)** Any three correct properties are accepted, for example:

```haskell
import Test.QuickCheck

-- reversing twice gives back the original list
prop_revrev :: [Int] -> Bool
prop_revrev xs = myReverse (myReverse xs) == xs

-- reversing doesn't change the length
prop_revlen :: [Int] -> Bool
prop_revlen xs = length (myReverse xs) == length xs

-- reversing a concatenation swaps the parts
prop_revapp :: [Int] -> [Int] -> Bool
prop_revapp xs ys = myReverse (xs ++ ys) == myReverse ys ++ myReverse xs

-- non-empty lists: the first item of the reverse is the last item of the original
prop_revhead :: NonEmptyList Int -> Bool
prop_revhead (NonEmpty xs) = head (myReverse xs) == last xs

-- the same property, using ==>
prop_revhead2 :: [Int] -> Property
prop_revhead2 xs = xs /= [] ==> head (myReverse xs) == last xs

runTests :: IO ()
runTests = do
  quickCheck prop_revrev
  quickCheck prop_revlen
  quickCheck prop_revapp
  quickCheck prop_revhead
```

A common mistake is `myReverse (xs ++ ys) == myReverse xs ++ myReverse ys`. QuickCheck shrinks it to the counterexample `[0]` and `[1]`.

(b) **(1 mark)** Its return type must be `Property`, not `Bool`, because `(==>)` returns a `Property`. Tests where the condition is false are thrown away ("discarded") rather than counted as passing.
