# Haskell Functions Taught in Lecture Notes (Chapters 1-6)

A reference of the functions, operators, and syntax introduced in the notes, with how each is used.

---

## 1. Standard Prelude List Functions

| Function | Type | What it does | Example |
|---|---|---|---|
| `head lst` | `[a] -> a` | First element | `head [3,2,1]` -> `3` |
| `tail lst` | `[a] -> [a]` | List without its first element | `tail "person"` -> `"erson"` |
| `last lst` | `[a] -> a` | Last element (error on `[]`) | `last "apple"` -> `'e'` |
| `init lst` | `[a] -> [a]` | List without its last element | `init [1,2,3,4]` -> `[1,2,3]` |
| `length lst` | `[a] -> Int` | Number of elements | `length "road"` -> `4` |
| `lst !! n` | `[a] -> Int -> a` | Element at index `n` (0-based; error if too large) | `[8,3,5] !! 1` -> `3` |
| `take n lst` | `Int -> [a] -> [a]` | First `n` elements | `take 2 [9,3,2,1]` -> `[9,3]` |
| `drop n lst` | `Int -> [a] -> [a]` | Everything except the first `n` elements | `drop 3 "juggler"` -> `"gler"` |
| `sum lst` | `Num a => [a] -> a` | Sum of numbers (`sum [] = 0`) | `sum [2,10,-4]` -> `8` |
| `product lst` | `Num a => [a] -> a` | Product of numbers (`product [] = 1`) | `product [2,10,-4]` -> `-80` |
| `lst1 ++ lst2` | `[a] -> [a] -> [a]` | Append two lists (also joins strings) | `"red " ++ "popper"` -> `"red popper"` |
| `reverse lst` | `[a] -> [a]` | Reverse a list | `reverse "orchestra"` -> `"artsehcro"` |
| `[lo..hi]` | | Range of numbers from `lo` to `hi` | `[22..27]` -> `[22,23,24,25,26,27]` |
| `zip xs ys` | `[a] -> [b] -> [(a,b)]` | Pair up elements of two lists | `zip [1,2,3] ["cat","dog","bird"]` -> `[(1,"cat"),(2,"dog"),(3,"bird")]` |
| `x:xs` (cons) | `a -> [a] -> [a]` | Add `x` to the front of `xs` | `4:[2,6,1]` -> `[4,2,6,1]` |
| `concat xss` | `[[a]] -> [a]` | Flatten a list of lists | `concat [[1,2],[],[3,4,5],[6]]` -> `[1,2,3,4,5,6]` |
| `takeWhile p lst` | `(a -> Bool) -> [a] -> [a]` | Leading elements that satisfy `p` | `takeWhile (<10) [2,5,12,3]` -> `[2,5]` |
| `and lst` | `[Bool] -> Bool` | `True` if no element is `False` | `and [True,True]` -> `True` |
| `minimum lst` | `Ord a => [a] -> a` | Smallest element | `minimum [4,1,7]` -> `1` |
| `[0..]` | | Infinite list `[0,1,2,...]` (works thanks to lazy evaluation) | `take 3 [0..]` -> `[0,1,2]` |
| `['a'..'z']` | | Range of characters | |

## 2. Higher-Order Functions

| Function | What it does | Example |
|---|---|---|
| `filter f lst` | Keep elements for which `f` returns `True` | `filter even [1..100]` -> the even numbers 2..100 |
| `map f lst` | Apply `f` to every element | `map (2+) [1,2,3,4]` -> `[3,4,5,6]` |

A function is **higher-order** if it takes a function as input (or returns one).

## 3. Tuple Functions

| Function | Type | What it does | Example |
|---|---|---|---|
| `fst` | `(a, b) -> a` | First value of a pair | `fst (1,"x")` -> `1` |
| `snd` | `(a, b) -> b` | Second value of a pair | `snd (1,"x")` -> `"x"` |

## 4. Other Standard Functions

| Function | Type | What it does | Example |
|---|---|---|---|
| `id` | `a -> a` | Identity: returns its input unchanged | `id "pets"` -> `"pets"` |
| `not` | `Bool -> Bool` | Logical negation | `not True` -> `False` |
| `even n` | `Integral a => a -> Bool` | `True` if `n` is even | `even 4` -> `True` |
| `error msg` | `String -> a` | Stops with an error message (used for invalid input) | `error "list must have 2 or more elements"` |
| `x ^ n` | `(Num a, Integral b) => a -> b -> a` | Exponentiation; `(^2)` is a squaring section | `[x^2 \| x <- [1..5]]` -> `[1,4,9,16,25]` |
| `fromIntegral n` | `(Integral a, Num b) => a -> b` | Convert an integer to another numeric type | `fromIntegral 3 / 2` -> `1.5` |
| `ord c` / `chr n` | `Char -> Int` / `Int -> Char` | Character code conversions (from `Data.Char`) | `ord 'a'` -> `97` |
| `isLower c` | `Char -> Bool` | `True` for a lowercase letter (from `Data.Char`) | `isLower 'x'` -> `True` |

## 5. Numeric and Class-Based Functions

**`Num`** (`Int`, `Integer`, `Float`, `Double`, ...)

| Function | Description |
|---|---|
| `(+)`, `(-)`, `(*)` | Add, subtract, multiply (`a -> a -> a`) |
| `negate x` | Flip the sign |
| `abs x` | Absolute value |
| `signum x` | `-1`, `0`, or `1` depending on sign. Negatives need brackets: `signum (-3)` |

**`Integral`** (`Int`, `Integer`) - everything in `Num`, plus:

| Function | Example |
|---|---|
| `div` (integer division) | `div 8 3` or ``8 `div` 3`` -> `2` |
| `mod` (remainder) | `mod 10 3` or ``10 `mod` 3`` -> `1` |

**`Fractional`** (`Float`, `Double`) - everything in `Num`, plus:

| Function | Example |
|---|---|
| `(/)` division | `3 / 2` -> `1.5` |
| `recip x` reciprocal | `recip 10` -> `0.1` |

**`Eq`** - `(==)` and `(/=)` (`a -> a -> Bool`). Works on numbers, chars, strings, bools; lists are `Eq` if their elements are. Functions are generally not `Eq`.

**`Ord`** - `(<)`, `(<=)`, `(>)`, `(>=)` (`a -> a -> Bool`), plus `min` and `max` (`a -> a -> a`). Strings and lists compare **lexicographically**.

**`Show`** - `show :: a -> String` converts a value to a string. `show [1,2,3]` -> `"[1,2,3]"`

**`Read`** - `read :: String -> a` parses a string into a value. Often needs a type annotation: `read "5.22" :: Float` -> `5.22`

## 6. GHCi Commands

| Command | Purpose |
|---|---|
| `:type expr` or `:t expr` | Show the type of an expression, e.g. `:t mysum` |
| `:info Class` | Show a type class's functions and instances, e.g. `:info Num` |

---

## 7. Functions Defined in the Notes

### Chapter 1

```haskell
mysum :: Num a => [a] -> a
mysum []     = 0
mysum (n:ns) = n + mysum ns          -- recursive sum
```

```haskell
qsort :: Ord a => [a] -> [a]
qsort []     = []
qsort (n:ns) = qsort smalls ++ [n] ++ qsort bigs
             where smalls = [a | a <- ns, a <= n]
                   bigs   = [b | b <- ns, b > n]
```
Uses a **list comprehension** `[a | a <- ns, a <= n]` and `where`. Works on any `Ord` type, e.g. `qsort "SimonFraserUniversity"`.

### Chapter 2

```haskell
double x     = x + x
quadruple x  = double (double x)
factorial n  = product [1..n]
average ns   = sum ns `div` length ns     -- integer average
ends1 lst    = [head lst, last lst]
ends2 lst    = [head lst] ++ [last lst]

mylast1 lst  = head (drop (length lst - 1) lst)   -- drop n-1 elements
mylast2 lst  = head (reverse lst)                 -- reverse then head

myinit1 lst  = take (length lst - 1) lst          -- take n-1 elements
myinit2 lst  = reverse (tail (reverse lst))       -- reverse, tail, reverse
```

### Chapter 3

```haskell
add :: (Int, Int) -> Int          -- takes a tuple
add (x, y) = x + y

range :: Int -> [Int]
range n = [0..n]

twice :: (Int -> Int) -> Int -> Int   -- takes a function
twice f x = f (f x)

add' :: Int -> (Int -> Int)       -- curried: add' 5 returns a function
add' x y = x + y

mult :: Int -> Int -> Int -> Int  -- curried, 3 inputs
mult x y z = x * y * z
```

### Chapter 4

```haskell
middle1 :: [a] -> [a]             -- drops first and last element
middle1 []     = []
middle1 [x]    = []
middle1 (_:xs) = reverse (tail (reverse xs))

pluralize1 :: String -> String    -- uses if-then-else
pluralize1 "" = ""
pluralize1 s  = s ++ (if last s == 's' then "" else "s")

sign1 n | n == 0    = "zero"      -- guarded equations
        | n < 0     = "negative"
        | otherwise = "positive"
-- inferred: sign1 :: (Num a, Ord a) => a -> [Char]

coin1 :: Int -> String            -- literal pattern matching
coin1 1  = "penny"
coin1 5  = "nickel"
coin1 10 = "dime"
coin1 25 = "quarter"
coin1 _  = "unknown"

nand :: Bool -> Bool -> Bool      -- wildcards
nand True True = False
nand _    _    = True

get_x :: (Double, Double) -> Double   -- tuple patterns
get_x (x, _) = x
get_y :: (Double, Double) -> Double
get_y (_, y) = y

is_expr :: [String] -> String     -- list patterns
is_expr [_, "+", _] = "addition"
is_expr [_, "-", _] = "subtraction"
is_expr ["-", _]    = "negation"
is_expr [_, op,  _] = "unknown operator " ++ op
is_expr _           = "unknown expression"

firsts1 :: [a] -> [b] -> (a, b)   -- cons patterns
firsts1 (x:xs) (y:ys) = (x, y)
firsts2 (x:_) (y:_)   = (x, y)    -- same, using _
firsts3 xs ys         = (head xs, head ys)

firsts_list1 :: [a] -> [a] -> [a] -- handle empty lists first
firsts_list1 []    _     = []
firsts_list1 _     []    = []
firsts_list1 (x:_) (y:_) = [x, y]

remove812 :: [Int] -> [Int]       -- match several items at the front
remove812 (8:1:2:xs) = xs
remove812 xs         = xs

inc1 :: Num a => a -> a           -- lambda in a definition
inc1 = \n -> n + 1
```

### Chapter 5 (list comprehensions)

Comprehension basics:

```haskell
[x^2 | x <- [1..5]]                       -- [1,4,9,16,25]   (x <- [1..5] is a generator)
[x^2 + 1 | x <- [1..5]]                   -- [2,5,10,17,26]
[(x,y) | x <- [1..4], y <- [1..3]]        -- Cartesian product (multiple generators)
[(a,b,c) | a<-[0,1], b<-[0,1], c<-[0,1]]  -- all 3-bit patterns
[n | n <- [1..100], n `mod` 2 == 0, n `mod` 3 == 0]   -- guards; all must hold
```

Library-style functions built with comprehensions:

```haskell
concat :: [[a]] -> [a]
concat xss = [x | xs <- xss, x <- xs]     -- 2nd generator uses the 1st

len :: [a] -> Int
len xs = sum [1 | _ <- xs]                -- length trick using wildcard

factors :: Int -> [Int]
factors n = [d | d <- [1..n], n `mod` d == 0]

is_prime :: Int -> Bool
is_prime n = factors n == [1,n]

primes :: [Int]
primes = [n | n <- [2..], is_prime n]     -- infinite list; lazy evaluation

firstNprimes n   = take n primes
primesLessThan n = takeWhile (<n) primes

find :: Eq a => a -> [(a,b)] -> [b]       -- look-up table search
find key table = [v | (k, v) <- table, k == key]
```

Fizz Buzz:

```haskell
fb_rule :: Int -> String
fb_rule n | n `mod` 3 == 0 && n `mod` 5 == 0 = "FizzBuzz"
          | n `mod` 3 == 0                   = "Buzz"
          | n `mod` 5 == 0                   = "Fizz"
          | otherwise                        = show n

fizzbuzz :: Int -> [String]
fizzbuzz n = [fb_rule a | a <- [1..n]]
```

Using `zip`:

```haskell
pairs :: [a] -> [(a,a)]                   -- adjacent pairs
pairs xs = zip xs (tail xs)

is_sorted :: Ord a => [a] -> Bool
is_sorted xs = and [x <= y | (x,y) <- pairs xs]

positions :: Eq a => a -> [a] -> [Int]    -- indices of x in the list
positions x xs = [i | (x',i) <- zip xs [0..], x == x']
```

Caesar cipher (strings are lists of `Char`, so comprehensions work on them):

```haskell
lowers :: String -> Int                   -- count of lowercase letters
lowers xs = length [x | x <- xs, x >= 'a' && x <= 'z']

count :: Char -> String -> Int            -- occurrences of c in s
count c s = length [c' | c' <- s, c == c']

let2int :: Char -> Int                    -- 'a' -> 0 ... 'z' -> 25
let2int c = ord c - ord 'a'

int2let :: Int -> Char                    -- 0 -> 'a' ... 25 -> 'z'
int2let n = chr (ord 'a' + n)

shift :: Int -> Char -> Char              -- shift a letter, wrapping with mod 26
shift n c | isLower c = int2let ((let2int c + n) `mod` 26)
          | otherwise = c

encode :: Int -> String -> String
encode n cs = [shift n c | c <- cs]

percent :: Int -> Int -> Float            -- n as a percentage of m
percent n m = (fromIntegral n / fromIntegral m) * 100

freqs msg = [percent (count c msg) n | c <- ['a'..'z']]
            where n = lowers msg          -- letter frequency table

chisqr :: [Float] -> [Float] -> Float     -- smaller = more similar lists
chisqr as bs = sum [((a-b)^2)/b | (a,b) <- zip as bs]

rotate :: Int -> [a] -> [a]
rotate n xs = drop n xs ++ take n xs

crack :: String -> String                 -- guess the shift, then decode
crack s = encode (-factor) s
  where factor = head (positions (minimum chitab) chitab)
        chitab = [chisqr (rotate n table') table | n <- [0..25]]
        table' = freqs s
```

`table :: [Float]` is the table of standard English letter frequencies (a = 8.1%, ..., z = 0.1%).

### Chapter 6 (recursive functions)

A recursive function has a **base case** (no recursive call; says when to stop) and a **recursive case** (one or more calls to itself).

```haskell
fact1 :: Integer -> Integer          -- non-recursive
fact1 n = product [1..n]

fact2 :: Integer -> Integer          -- recursive
fact2 0 = 1                          -- base case
fact2 n = n * fact2 (n-1)            -- recursive case
```

Recursion on lists (the usual pattern: `[]` is the base case, `(x:xs)` the recursive case):

```haskell
myproduct :: Num a => [a] -> a
myproduct []     = 1
myproduct (x:xs) = x * myproduct xs

len :: [a] -> Int                    -- recursive length
len []     = 0
len (_:xs) = 1 + len xs

rev :: [a] -> [a]                    -- recursive reverse
rev []     = []
rev (x:xs) = rev xs ++ [x]

append :: [a] -> [a] -> [a]          -- recursive (++)
append [] ys     = ys
append (x:xs) ys = x : (append xs ys)

insert :: Ord a => a -> [a] -> [a]   -- insert into an already-sorted list
insert a [] = [a]
insert a (x:xs) | a <= x    = a:x:xs
                | otherwise = x : (insert a xs)

isort :: Ord a => [a] -> [a]         -- insertion sort
isort []     = []
isort (x:xs) = insert x (isort xs)

ssort :: Ord a => [a] -> [a]         -- selection sort (remove, mymin are your challenge)
ssort [] = []
ssort xs = [m] ++ ssort (remove m xs)
           where m = mymin xs
```

Pattern to remember: solve the problem for the empty list, then express the answer for `x:xs` in terms of the answer for `xs`.

---

## 8. Syntax and Concepts Cheat Sheet

| Concept | Syntax / Example | Notes |
|---|---|---|
| Function application | `f a b c` | Left associative: `((f a) b) c`. `g (g x)` needs brackets. |
| Type signature | `f :: Int -> Int -> Int` | `->` is right associative; `::` means "has type" |
| Class constraint | `Num a => a -> a` | `a` must be an instance of `Num` |
| Naming | `e`, `xs`, `f'` | Functions/variables start lowercase; types start uppercase |
| Comments | `-- line` and `{- block -}` | |
| Layout rule | Indentation groups equations | Use spaces, not tabs |
| Equations | `f [] = ...` / `f (x:xs) = ...` | Matched top to bottom |
| Guards | `f n \| n < 0 = ...` / `\| otherwise = ...` | `otherwise` is the catch-all |
| Conditional | `if cond then a else b` | `a` and `b` must have the same type |
| Wildcard | `_` | Matches anything, no name bound |
| Cons pattern | `(x:xs)`, `(8:1:2:xs)` | Does not match `[]` |
| Lambda | `\x -> x*x` | Anonymous function |
| Closure | `(\x -> (\y -> x * y)) 3 4` | Inner function remembers `x` |
| Operator section | `(2+)`, `(/2)`, `(2/)` | Position matters: `(/2)` divides by 2, `(2/)` divides 2 |
| Prefix vs infix | `div 8 3` vs ``8 `div` 3``; `(+) 2 5` vs `2 + 5` | Backticks make a function infix |
| `where` | `f = b + c where b = 1; c = 2` | Local definitions |
| List comprehension | `[a \| a <- ns, a <= n]` | Builds a list by filtering/transforming |
| Currying | `add' 5` returns a function | Every function takes one input and may return a function |
| Type annotation | `read "5" :: Int` | Forces a particular type |
| List comprehension | `[expr \| x <- xs, guard]` | `\|` = "such that", `<-` = "is drawn from" |
| Generator | `x <- [1..5]` | Later generators can use earlier variables |
| Comprehension guard | `[n \| n <- [1..10], even n]` | Comma-separated guards must all be `True` |
| Tuple in a generator | `(k, v) <- table` | Pattern-match each element as it is drawn |
| Infinite lists / laziness | `[0..]`, `primes` | Only the part that is needed is evaluated (`take`, `takeWhile`, `zip`) |
| `where` | `freqs msg = [...] where n = lowers msg` | Name a value used in the body |
| Recursive function | `f 0 = 1` / `f n = n * f (n-1)` | Needs a base case or it never stops |
| Recursion on lists | `f [] = ...` / `f (x:xs) = ... f xs` | Base case for `[]`, recursive case for `x:xs` |
| Building a list recursively | `x : (append xs ys)` | `:` adds one element to the front |
| `map` vs comprehension | `map (^2) xs` = `[x^2 \| x <- xs]` | Comprehension is often clearer for compound expressions |

---

## 9. Unsolved Practice Challenges Mentioned in the Notes

These are prompts in the notes without solutions given:

- `outside` - returns `(first, last)` of a list; use `error` if fewer than 2 elements
- `middle2` - `middle1` without `reverse`
- `middle_test m1 m2 x` - compares two middle functions on a list (needs `Eq a`)
- `pluralize2`, `pluralize3`, `pluralize_test` - alternate/better pluralization and a tester
- `sign2` - `sign1` rewritten with `if ... then ... else`
- `heron_area a b c` - triangle area via Heron's formula; `error` on non-positive sides
- `coin2` - like `coin1` but the fallback includes the coin's value
- `short_length` - returns 0-3 by pattern matching, `-1` otherwise
- Consed-out form of `"apple"`
- Reciprocals using `map` and a section
- `h n` - sum of fourth powers using an operator section
- Bit patterns of length 4 (a comprehension producing all 16)
- `patterns4 s t` - all 16 4-tuples built from `s` and `t` (give the general type)
- "Some sums 1" and "some sums 2" - comprehensions over pairs from 1 to 10 (sums, then `(x, y, x+y)` triples)
- `sums_to n` - pairs `(a,b)` with `a <= b`, `a+b == n`, neither a multiple of 5
- `numPrimesUpto n` - count of primes up to `n`
- `keys table` and `values table` - extract keys / values from a look-up table
- `twinPrimesUpto n` - twin prime pairs up to `n`, using `zip`
- `sqr_sum n` - recursive sum `1^2 + 2^2 + ... + n^2` (n > 0)
- `odd_fact n` - recursive product of the odd numbers up to `n` (`Integer`, n > 0)
- `count a lst` - recursive count of occurrences of `a` in `lst` (needs `Eq a`)
- `remove m xs` - recursively remove the *first* occurrence of `m` from `xs`
- `mymin xs` - recursive minimum of a list
- `is_unique s` - `True` if no two adjacent characters are equal
- `uniquify s` - collapse each run of identical characters to one character
- Chapter 6 practice file `chp6.hs` covers `odd_fact`, `count`, `remove`/`mymin` (selection sort) and `is_unique`/`uniquify`; no modules may be imported, and every function needs its most general type signature

### "Explain the bug" exercises

- `middle_bug1`
- `sign_bug1`
- `coin_bug1`
- `same_bug1`
- `diff_heads_bug1`

---

## Notes and Caveats

- `average ns = sum ns `div` length ns` only works for integer types, since `div` needs `Integral` and `length` returns `Int`.
- `head []`, `last []`, and `!!` with an index that is too large all raise runtime exceptions. Haskell functions are not required to be **total**.
- `init` appears in the Chapter 2 practice question but is not given its own entry there; its behavior is shown by the `myinit` exercise.
- Chapter 5 `fb_rule` has "Fizz" and "Buzz" swapped relative to the puzzle statement: the notes return `"Buzz"` for multiples of 3 and `"Fizz"` for multiples of 5. The puzzle says multiples of 3 should give "Fizz".
- Chapter 5 `primes` calls `isPrime`, but the function is defined as `is_prime`. Use one name consistently. The twin-primes challenge also mentions `primesUpto`, which is not defined in the notes (`primesLessThan` or `takeWhile (<= n) primes` can stand in).
- Chapter 6 says to comment out the base case of `fact1` to see what happens, but `fact1` has no base case; it means `fact2`.
- Chapter 6 redefines `len`, `insert`, `count`-style helpers and `rev` under names that may clash with Prelude/`Data.List` functions or with earlier chapters (`len` is also defined in Chapter 5 with a comprehension). Keep only one version per file.
- `insert` assumes its list is already sorted, and `isort` relies on that.
- `ord`, `chr` and `isLower` need `import Data.Char` in a source file.
- The notes show `concat` and `find` defined as if they were new; `concat` already exists in the Prelude, so redefining it can cause a name clash in a real file (rename it, e.g. `myconcat`).
