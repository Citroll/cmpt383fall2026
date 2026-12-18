# CMPT 383 Practice Final Exam: Answer Key

Every answer here was run to check it: Python 3, Racket 8.10 under
`#lang tiny-lisp` (with the notes' definitions of `map`, `filter`, `foldr`,
`simplify`, `to-nand`, and so on), and GHC 9.4.7 with QuickCheck 2.14.
Questions marked **(harder)** are a step above the semester quizzes.

---

## Part 1: Multiple Choice

| Q | Answer | Why |
|---|---|---|
| 1.1 | **(a)** `4` | `x % 2` is truthy for 1 and 3. A generator expression passed straight to `sum` needs no square brackets. |
| 1.2 | **(d)** Nothing | Calling a generator function only creates the generator object. None of its body runs until `next` is called. |
| 1.3 | **(b)** | `'a' * 2` is `'aa'`. |
| 1.4 | **(b)** | Reading an enclosing variable works without `nonlocal`; *assigning* to it is what needs `nonlocal`. |
| 1.5 | **(b)** `'(a)` | |
| 1.6 | **(a)** `#t` | This is the consed-out form of `'(1 2)`. |
| 1.7 | **(b)** | |
| 1.8 | **(a)** `3` | This is `length` written as a fold. It counts top-level elements and never looks at their values. |
| 1.9 | **(a)** | The rule is that `(not p)` is the same as `(p nand p)`. |
| 1.10 | **(b)** `13` | `(*2)` is applied first: `5 * 2 + 3`. |
| 1.11 | **(d)** | The identity function returns its input, so the input and output types must be the same. |
| 1.12 | **(c)** `4` | `x` is 1 or 3 (2 choices), and `y` is `'a'` or `'b'` (2 choices), so there are 2 × 2 = 4 pairs. |
| 1.13 | **(b)** | |
| 1.14 | **(b)** | Filter first, then map. A list comprehension does both at once. |
| 1.15 | **(b)** | Both produce values only when asked for them. Option (a) is finite and computes everything up front. |

---

## Part 2: Code Reading

| # | Answer | Why |
|---|---|---|
| 2.1 | `['co', 'od', 'de']` | |
| 2.2 | `[10, 20, 30]` | Each call to `make` creates its own closure with its own `n`. |
| 2.3 | `[[1, 3, 5], [2, 4, 6]]`<br>`[(1, 2), (3, 4), (5, 6)]` **(harder)** | Transposing twice gives back the original rows, but as tuples, because `zip` produces tuples. |
| 2.4 | `7` | `inc` is now `wrapper`, which calls the original `inc` twice: `(5 + 1) + 1`. |
| 2.5 | `'(1 2 3)` | |
| 2.6 | `'(a b)` | Only the symbols are kept. `(c)` is a list, not a symbol. |
| 2.7 | `'(not p)` **(harder)** | The outer `(not (not ...))` is removed, leaving `(simplify '(not p))`. That is not a double negation, so `map simplify` is applied to `'(not p)`, which returns `'(not p)` unchanged. |
| 2.8 | `'(b a)` | A curried function written by hand. |
| 2.9 | `[3,1]` | When it reaches `-2`, the folding function throws away everything to its right, so this works like `takeWhile (> 0)`. |
| 2.10 | `[4,10,18]` | |
| 2.11 | `[Just 2,Nothing,Just 4]` | The outer `fmap` is over the list, and the inner `fmap` is over each `Maybe`. |
| 2.12 | `[('a','b'),('b','c')]` | The same adjacent-pairs trick as Python's `zip(s, s[1:])`. |

---

## Part 3: Haskell Type Signatures

| # | Answer |
|---|---|
| 3.1 | `[[a]] -> [a]` |
| 3.2 | `[(a, b)] -> [a]` |
| 3.3 | `(a -> a) -> a -> a` |
| 3.4 | `[a] -> [a]` |
| 3.5 | `(Functor f, Num b) => f b -> f b` |
| 3.6 | `(Ord a, Num a) => a -> a -> Bool` **(harder)** |
| 3.7 | `Show a => a -> IO ()` |
| 3.8 | `[Maybe a] -> [a]` **(harder)** |

Notes:

- 3.3: the input and output of `f` must have the same type, because `f`'s output is passed back into `f`.
- 3.6: `==` needs `Eq`, `>` needs `Ord`, and the literal `0` needs `Num`. `Ord` already includes `Eq`, so GHC writes just `(Ord a, Num a)`. `(Eq a, Ord a, Num a) => ...` is also accepted.
- 3.8: in a list comprehension, a pattern on the left of `<-` keeps only the elements that match it, so the `Nothing`s are skipped.

---

## Part 4: Short Answer

**4.1 (4 marks)** A **free variable** of a function is a variable that the function uses but that is not one of its parameters and is not defined inside it. A **closure** is a function together with an environment that stores the values of its free variables, so the function can still use them after the code that created them has finished.

```python
# Python
def make_adder(n):
    def adder(x):
        return x + n
    return adder
```

```lisp
;; Tiny Lisp
(define (make-adder n)
  (lambda (x) (+ n x)))
```

```haskell
-- Haskell
makeAdder :: Num a => a -> (a -> a)
makeAdder n = \x -> x + n      -- or: makeAdder n = (+ n), or just: makeAdder = (+)
```

In all three, `n` is free in the inner function, and its value is stored in the closure.

*Marking:* 1 mark for the explanation, and 1 mark for each language.

**4.2 (3 marks)** A Python generator only runs its body up to the next `yield` each time `next` is called, so it computes values one at a time, on demand. A Haskell list is **lazy**: elements are only computed when something needs them (for example, `take`). In both cases, only the elements that are actually used are ever computed.

```python
def evens_gen():
    n = 0
    while True:
        yield n
        n += 2
```

```haskell
evens :: [Int]
evens = [0, 2 ..]     -- or: [2 * n | n <- [0 ..]]
```

**4.3 (3 marks)** In **property-based testing**, you state a *property* that should be true for **all** inputs, such as `reverse (reverse xs) == xs`. QuickCheck then checks it on many *randomly generated* inputs (100 by default). Ordinary tests check a few hand-picked (input, output) pairs. When a property fails, QuickCheck **shrinks** the failing input: it tries to simplify it to a smaller input that still fails (such as `[3,3]` in the notes), which makes the bug easier to understand and trace.

**4.4 (2 marks)** Before calling an ordinary function, Lisp evaluates **all** of its arguments. `and` and `or` must **short-circuit**: they stop at the first `#f` (for `and`) or the first `#t` (for `or`), without evaluating the rest. For example, `(and #f (error "oops"))` returns `#f` without calling `error`. As an ordinary function, it would evaluate `(error "oops")` first and crash (or loop forever, if the argument never returns).

---

## Part 5: Python Code Writing

**5.1 (4 marks)**

```python
def zeros(grid):
    return [(r, c) for r, row in enumerate(grid)
                   for c, val in enumerate(row)
                   if val == 0]
```

**5.2 (6 marks)**

(a) **(3 marks)**

```python
class Repeat:
    def __init__(self, x, n):
        self.x = x
        self.n = n

    def __iter__(self):
        return self

    def __next__(self):
        if self.n <= 0:
            raise StopIteration
        self.n -= 1
        return self.x
```

(b) **(3 marks)**

```python
def interleave_gen(a, b):
    for x, y in zip(a, b):
        yield x
        yield y
```

**5.3 (4 marks)**

```python
def make_stack():
    items = []
    def push(x):
        items.append(x)
    def pop():
        return items.pop()
    def size():
        return len(items)
    return push, pop, size
```

**(harder)** No `nonlocal` is needed here, because no closure *assigns* to `items`: they only call methods on the shared list, which changes the list in place. If you stored the stack in a variable that gets reassigned (for example, `items = items + [x]`), you would need `nonlocal items` in that closure.

---

## Part 6: Tiny Lisp Code Writing

**6.1 (4 marks)**

```lisp
(define (range a b)
  (cond [(>= a b) '()]
        [else (cons a (range (+ a 1) b))]))
```

**6.2 (5 marks)**

```lisp
(define (group-pairs L)
  (cond [(empty? L) '()]
        [(empty? (rest L)) (list L)]       ;; one element left, e.g. '(e) -> '((e))
        [else (cons (list (first L) (second L))
                    (group-pairs (rest (rest L))))]))
```

*Marking:* 1 mark for each base case, 2 marks for the recursive case, and 1 mark for correct syntax. Returning `L` instead of `(list L)` for the one-element case gives `'((a b) (c d) e)`, which loses 1 mark.

**6.3 (9 marks)**

(a) **(2 marks)**

```lisp
(define (lookup x env)
  (cond [(empty? env) (error "lookup: unbound variable")]
        [(equal? x (first (first env))) (second (first env))]
        [else (lookup x (rest env))]))
```

(b) **(7 marks)** **(harder)** This combines `eval-prop-bool` from the notes with variable lookup:

```lisp
(define (eval-env e env)
  (cond [(equal? e 't) #t]
        [(equal? e 'f) #f]
        [(symbol? e) (equal? (lookup e env) 't)]          ;; a variable
        [(is-not? e) (not (eval-env (second e) env))]
        [(is-and? e) (and (eval-env (first e) env)
                          (eval-env (third e) env))]
        [(is-or? e)  (or (eval-env (first e) env)
                         (eval-env (third e) env))]
        [else (error "eval-env: bad expression")]))
```

*Marking:* 1 mark for the literal cases, 2 marks for variables (the variable case must come **after** `t` and `f`, and must turn the symbol `'t` into `#t`), 1 mark each for the `not`, `and`, and `or` cases, and 1 mark for passing `env` down in every recursive call.

---

## Part 7: Haskell Code Writing

**7.1 (5 marks)**

```haskell
runLength :: Eq a => [a] -> [(a, Int)]
runLength []     = []
runLength (x:xs) = (x, 1 + length same) : runLength others
  where same   = takeWhile (== x) xs
        others = dropWhile (== x) xs
```

**7.2 (5 marks)**

(a) **(2 marks)**

```haskell
safeIndex :: [a] -> Int -> Maybe a
safeIndex []     _ = Nothing
safeIndex (x:xs) n
  | n < 0     = Nothing
  | n == 0    = Just x
  | otherwise = safeIndex xs (n - 1)
```

(b) **(3 marks)** Using a do-block with `Maybe`:

```haskell
addAt :: [Int] -> Int -> Int -> Maybe Int
addAt xs i j = do a <- safeIndex xs i
                  b <- safeIndex xs j
                  Just (a + b)
```

Or using pattern matching:

```haskell
addAt :: [Int] -> Int -> Int -> Maybe Int
addAt xs i j = add (safeIndex xs i) (safeIndex xs j)
  where add (Just a) (Just b) = Just (a + b)
        add _        _        = Nothing
```

**7.3 (6 marks)** **(harder)**

(a) **(3 marks)**

```haskell
instance Functor Rose where
  -- fmap :: (a -> b) -> Rose a -> Rose b
  fmap f (Rose x kids) = Rose (f x) (map (fmap f) kids)
```

The children are a *list* of rose trees, so we `map` the tree-level `fmap f` over that list. The `map` is the list functor, and the `fmap` is the `Rose` functor (which is recursive).

(b) **(3 marks)**

```haskell
size :: Rose a -> Int
size (Rose _ kids) = 1 + sum (map size kids)
```

For the example tree, `size` returns `4`. A leaf is just `Rose x []`, so it needs no separate base case: `sum []` is 0.

**7.4 (5 marks)**

```haskell
guessLoop :: Int -> Int -> IO ()
guessLoop secret count = do
  putStr "Guess: "
  line <- getLine
  let g = read line :: Int
  if g < secret then do putStrLn "Too low"
                        guessLoop secret (count + 1)
  else if g > secret then do putStrLn "Too high"
                             guessLoop secret (count + 1)
  else putStrLn ("Correct! You took " ++ show count ++ " guesses")
```

*Marking:* 1 mark for reading and converting the guess, 1 mark for each of the three branches, and 1 mark for passing `count + 1` in the recursive calls. Each `then` branch does two actions, so it needs its own nested `do`.

**7.5 (4 marks)**

```haskell
decode :: [(a, Int)] -> [a]
decode []          = []
decode ((x, n):ps) = replicate n x ++ decode ps

-- or: decode ps = concat [replicate n x | (x, n) <- ps]

prop_decode :: [Int] -> Bool
prop_decode xs = decode (runLength xs) == xs
```

Running `quickCheck prop_decode` passes 100 tests. Another good property, though it does not answer the question on its own, is `sum (map snd (runLength xs)) == length xs`.

---

## Part 8: One Problem, Three Languages

**(a) Python (3 marks)**

```python
def above_average(lst):
    avg = sum(lst) / len(lst)
    return [x for x in lst if x > avg]
```

**(b) Tiny Lisp (3 marks)** `sum` is not built in, so it must be written:

```lisp
(define (sum L)
  (cond [(empty? L) 0]
        [else (+ (first L) (sum (rest L)))]))

(define (above-average L)
  (let [(avg (/ (sum L) (length L)))]
    (filter (lambda (x) (> x avg)) L)))
```

`(/ 3 2)` is the rational number `3/2`, so there is no rounding problem.

*Marking:* using `sum` without defining it loses 1 mark.

**(c) Haskell (3 marks)** **(harder)**

```haskell
aboveAverage :: [Double] -> [Double]
aboveAverage xs = filter (> avg) xs
  where avg = sum xs / fromIntegral (length xs)
```

`length` returns an `Int`, and Haskell won't divide a `Double` by an `Int`, so `fromIntegral` converts it. This is the same bug as `average xs = sum xs / length xs` from the problem set. Leaving out `fromIntegral` loses 1 mark.
