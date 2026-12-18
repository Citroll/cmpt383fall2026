# CMPT 383 Practice Test 3: Haskell

**Fall 2026 final exam preparation**

| | |
|---|---|
| **Duration** | 80 minutes |
| **Total** | 60 marks |
| **Aids allowed** | Pencil or pen, and eraser. No notes, no papers, no books, no computers, no calculators, no cheat sheets. |
| **Coding questions** | Use complete and correct Haskell. Don't import any modules, except `Test.QuickCheck` where a question asks for it. Include a type signature for every top-level function you write. |
| **Scope** | Everything up to and including functors (chapters 1 to 8, do-blocks and IO, and chapter 12 up to functors), plus QuickCheck as covered in the lecture and notes. |

| Part | Topic | Marks |
|---|---|---|
| A | Type signatures | 12 |
| B | Code reading | 10 |
| C | Short answer | 6 |
| D | Code writing | 32 |
| | **Total** | **60** |

---

## Part A: Type Signatures (12 marks, 1 mark each)

For each expression, write the **most general** type signature. You don't need to write `::`. Don't worry about the `Foldable` type class: use lists instead.

| # | Expression | Most general type signature |
|---|---|---|
| A1 | `tail` | |
| A2 | `zip` | |
| A3 | `foldl` (for lists) | |
| A4 | `map (+1)` | |
| A5 | `\x -> (x, [x])` | |
| A6 | `fmap` | |
| A7 | `putStrLn` | |
| A8 | `getLine` | |
| A9 | `Just` | |
| A10 | `flip` | |
| A11 | `filter even` | |
| A12 | `fmap length` | |

---

## Part B: Code Reading (10 marks, 1 mark each)

Write what each expression evaluates to. If it causes an error or never returns a value, write "error".

For B10, assume this definition (with a `Functor` instance as in the notes):

```haskell
data Tree a = Leaf a | Node (Tree a) (Tree a)
  deriving Show

instance Functor Tree where
  fmap f (Leaf x)   = Leaf (f x)
  fmap f (Node l r) = Node (fmap f l) (fmap f r)
```

| # | Expression | Evaluates to |
|---|---|---|
| B1 | `[x * 2 \| x <- [1..10], odd x]` | |
| B2 | `foldr (\x acc -> acc ++ [x]) [] "abc"` | |
| B3 | `takeWhile (/= ' ') "hello world"` | |
| B4 | `fmap (*2) (Just 5)` | |
| B5 | `fmap length ["a", "bcd", ""]` | |
| B6 | `(map (subtract 1) . filter even) [1..6]` | |
| B7 | `zip [1..] "abc"` | |
| B8 | `head (filter (> 100) [x^2 \| x <- [1..]])` | |
| B9 | `foldl (-) 10 [1,2,3]` | |
| B10 | `fmap (+1) (Node (Leaf 1) (Leaf 2))` | |

---

## Part C: Short Answer (6 marks)

**C1. (2 marks)** Explain the bug in this code, and show how to fix it.

```haskell
greet :: IO ()
greet = do
  name <- getLine
  let n = length name
  putStrLn "Your name has " ++ show n ++ " letters"
```

<!-- space: 4cm -->

**C2. (2 marks)** Inside a do-block, when do you use `x <- e` and when do you use `let x = e`? Give a one-line example of each.

<!-- space: 4cm -->

**C3. (2 marks)** State the two **functor laws**.

<!-- space: 3cm -->

---

## Part D: Code Writing (32 marks)

**D1. (4 marks)** Using recursion and pattern matching, write `compress`, which removes **adjacent** duplicate elements from a list. Include the most general type signature.

```haskell
> compress "aaabccaa"
"abca"
> compress [1,1,1]
[1]
> compress []
[]
```

<!-- space: 6cm -->

**D2. (4 marks)** Using a **single call to `foldr`** (no explicit recursion), write `myUnzip :: [(a, b)] -> ([a], [b])`, which works the same as the standard `unzip` function.

```haskell
> myUnzip [(1,'a'),(2,'b'),(3,'c')]
([1,2,3],"abc")
```

<!-- space: 4cm -->

**D3. (3 marks)** Write a one-line **point-free** function `numUpper :: String -> Int` that returns the number of upper-case letters `'A'` to `'Z'` in a string. Use function composition `(.)`, and don't use a lambda or import anything.

```haskell
> numUpper "Hello World ABC"
5
```

<!-- space: 3cm -->

**D4. (6 marks)** Here is a data type for simple integer expressions:

```haskell
data Expr = Num Int
          | Add Expr Expr
          | Mul Expr Expr
          | Div Expr Expr
          deriving Show
```

Write `eval :: Expr -> Maybe Int`, which evaluates an expression. It returns `Nothing` if a division by 0 happens *anywhere* in the expression. Use `div` for division. You may write helper functions.

```haskell
> eval (Add (Num 2) (Mul (Num 3) (Num 4)))
Just 14
> eval (Div (Num 10) (Add (Num 1) (Num (-1))))
Nothing
> eval (Div (Num 17) (Num 5))
Just 3
```

<!-- space: 9cm -->

**D5. (5 marks)** Here is a binary tree where every `Node` holds a value:

```haskell
data Tree a = Empty | Node (Tree a) a (Tree a)
  deriving Show
```

(a) **(3 marks)** Make `Tree` an instance of the `Functor` type class.

<!-- space: 5cm -->

(b) **(2 marks)** Using your instance, what does `fmap show (Node Empty 3 (Node Empty 4 Empty))` evaluate to? What is its type?

<!-- space: 3cm -->

**D6. (5 marks)** Write `sumInputs :: Int -> IO Int`. When called with `n`, it reads `n` lines from the user, each holding a single integer, and returns their sum. You can assume the user always types valid integers. If `n` is 0, no lines are read and the result is 0.

For example, if the user types `4`, `10`, and `-3` (each on its own line), then `sumInputs 3` returns `11`.

<!-- space: 7cm -->

**D7. (5 marks)** Here is a reverse function:

```haskell
myReverse :: [a] -> [a]
myReverse []     = []
myReverse (x:xs) = myReverse xs ++ [x]
```

(a) **(4 marks)** Write **three different** QuickCheck properties that a correct `myReverse` should satisfy, with type signatures. At least one property must only test **non-empty** lists (use either `==>` or `NonEmptyList`). Use `Int` as the element type.

<!-- space: 8cm -->

(b) **(1 mark)** If one of your properties uses `==>`, what must its return type be, and why?

<!-- space: 2cm -->

---

*End of Practice Test 3*
