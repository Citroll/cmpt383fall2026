# CMPT 383 Practice Final Exam: Python, Lisp, and Haskell

**Fall 2026 final exam preparation**

| | |
|---|---|
| **Duration** | 3 hours (180 minutes) |
| **Total** | 125 marks |
| **Aids allowed** | Pencil or pen, and eraser. No notes, no papers, no books, no computers, no calculators, no cheat sheets. |
| **Python questions** | Use complete and correct Python. |
| **Lisp questions** | Use **Tiny Lisp**. If you use any function that is not built into Tiny Lisp, you must write it yourself, unless the question says you may use it. There is no `if` in Tiny Lisp. |
| **Haskell questions** | Use complete and correct Haskell. Don't import anything except `Test.QuickCheck` where asked. Include a type signature for every top-level function. |

**Tiny Lisp built-ins:** `quote` `cond` `else` `let` `let*` `define` `lambda` `and` `or` `+` `-` `*` `/` `<` `>` `<=` `>=` `=` `sqrt` `sin` `cos` `not` `error` `equal?` `symbol?` `number?` `boolean?` `list?` `pair?` `even?` `odd?` `cons` `list` `first` `rest` `empty?`

**Lisp definitions you may assume in Parts 1 and 2:** `map`, `filter`, `foldr`, `length`, `second`, `third`, and the propositional-logic functions `is-not?`, `is-and?`, `is-or?`, `simplify`, and `to-nand`, all exactly as defined in the notes.

| Part | Topic | Marks | Suggested time |
|---|---|---|---|
| 1 | Multiple choice (all languages) | 15 | 15 min |
| 2 | Code reading (all languages) | 24 | 30 min |
| 3 | Haskell type signatures | 8 | 10 min |
| 4 | Short answer (concepts) | 12 | 20 min |
| 5 | Python code writing | 14 | 20 min |
| 6 | Tiny Lisp code writing | 18 | 30 min |
| 7 | Haskell code writing | 25 | 40 min |
| 8 | One problem, three languages | 9 | 15 min |
| | **Total** | **125** | **180 min** |

---

## Part 1: Multiple Choice (15 marks, 1 mark each)

Circle the **one** best answer.

**1.1 (Python)** What does `sum(x for x in range(5) if x % 2)` evaluate to?

- (a) `4`
- (b) `6`
- (c) `10`
- (d) An error is raised, because there are no square brackets.

**1.2 (Python)** What is printed when this code runs?

```python
def g():
    print('hi')
    yield 1

x = g()
```

- (a) `hi`
- (b) `1`
- (c) `hi` and then `1`
- (d) Nothing.

**1.3 (Python)** What does `[c * 2 for c in 'ab']` evaluate to?

- (a) `['a2', 'b2']`
- (b) `['aa', 'bb']`
- (c) `'aabb'`
- (d) An error is raised, because you can't multiply a string by a number.

**1.4 (Python)** When is `nonlocal` needed inside a nested function?

- (a) Whenever the nested function *reads* a variable from the enclosing function.
- (b) When the nested function *assigns* to a variable that belongs to the enclosing function.
- (c) When the nested function uses a global variable.
- (d) It is never needed; it only makes the code faster.

**1.5 (Lisp)** What does `(first '((a) b))` evaluate to?

- (a) `'a`
- (b) `'(a)`
- (c) `'((a))`
- (d) `'b`

**1.6 (Lisp)** What does `(equal? '(1 2) (cons 1 (cons 2 '())))` evaluate to?

- (a) `#t`
- (b) `#f`
- (c) `'(1 2)`
- (d) An error.

**1.7 (Lisp)** What is the difference between `let` and `let*`?

- (a) `let*` creates global variables, and `let` creates local ones.
- (b) In `let*`, each expression can use the variables bound before it; in `let`, it can't.
- (c) `let*` can only bind one variable.
- (d) There is no difference; `let*` is just an older name.

**1.8 (Lisp)** What does `(foldr (lambda (next acc) (+ 1 acc)) 0 '(a (b c) d))` evaluate to?

- (a) `3`
- (b) `4`
- (c) `0`
- (d) An error, because `(b c)` is not a number.

**1.9 (Lisp)** What does `(to-nand '(not p))` evaluate to?

- (a) `'(p nand p)`
- (b) `'(not (p nand p))`
- (c) `'((p nand p) nand (p nand p))`
- (d) `'p`

**1.10 (Haskell)** What does `((+3) . (*2)) 5` evaluate to?

- (a) `16`
- (b) `13`
- (c) `10`
- (d) An error.

**1.11 (Haskell)** Which of these is **not** a valid type for `\x -> x`?

- (a) `a -> a`
- (b) `Int -> Int`
- (c) `[b] -> [b]`
- (d) `Int -> Bool`

**1.12 (Haskell)** What does `length [(x, y) | x <- [1..3], y <- "ab", odd x]` evaluate to?

- (a) `2`
- (b) `3`
- (c) `4`
- (d) `6`

**1.13 (Haskell)** A QuickCheck property uses `==>`. Why must its return type be `Property` and not `Bool`?

- (a) Because `==>` only works on `Int` values.
- (b) Because `==>` returns a `Property`, which lets QuickCheck discard test cases where the condition is false.
- (c) Because QuickCheck can't test functions that return `Bool`.
- (d) Because `Property` runs the test 1000 times instead of 100.

**1.14 (All)** Which Python expression gives the same result as the Haskell expression `map f (filter p xs)`?

- (a) `[p(x) for x in xs if f(x)]`
- (b) `[f(x) for x in xs if p(x)]`
- (c) `[f(x) for x in xs for y in xs if p(y)]`
- (d) `[x for x in xs if f(p(x))]`

**1.15 (All)** Which Python feature is the closest match to the Haskell infinite list `[1..]`?

- (a) `list(range(1, 1000000))`
- (b) A generator function with a `while True:` loop that yields numbers.
- (c) A list comprehension with no `if` clause.
- (d) A decorator.

---

## Part 2: Code Reading (24 marks, 2 marks each)

Write exactly what is printed (Python) or what the expression evaluates to (Lisp and Haskell). If there is an error, write "error". If it never returns a value, write "never returns".

### Python

**2.1**

```python
def pairs_gen(s):
    for i in range(len(s) - 1):
        yield s[i] + s[i + 1]

print(list(pairs_gen('code')))
```

<!-- space: 2cm -->

**2.2**

```python
def make(n):
    def f(x):
        return x * n
    return f

fs = [make(i) for i in range(1, 4)]
print([f(10) for f in fs])
```

<!-- space: 2cm -->

**2.3** (Two lines are printed.)

```python
m = [[1, 2], [3, 4], [5, 6]]
print([list(r) for r in zip(*m)])
print(list(zip(*zip(*m))))
```

<!-- space: 2.5cm -->

**2.4**

```python
def twice(f):
    def wrapper(x):
        return f(f(x))
    return wrapper

@twice
def inc(x):
    return x + 1

print(inc(5))
```

<!-- space: 2cm -->

### Lisp

| # | Expression | Evaluates to |
|---|---|---|
| 2.5 | `(map (lambda (p) (first (rest p))) '((a 1) (b 2) (c 3)))` | |
| 2.6 | `(foldr (lambda (next acc) (cond [(symbol? next) (cons next acc)] [else acc])) '() '(a 1 b (c) 2))` | |
| 2.7 | `(simplify '(not (not (not p))))` | |
| 2.8 | `(((lambda (x) (lambda (y) (list y x))) 'a) 'b)` | |

### Haskell

| # | Expression | Evaluates to |
|---|---|---|
| 2.9 | `foldr (\x acc -> if x > 0 then x : acc else []) [] [3,1,-2,5]` | |
| 2.10 | `map (\(a, b) -> a * b) (zip [1,2,3] [4,5,6])` | |
| 2.11 | `fmap (fmap (+1)) [Just 1, Nothing, Just 3]` | |
| 2.12 | `zip "abc" (tail "abc")` | |

---

## Part 3: Haskell Type Signatures (8 marks, 1 mark each)

Write the **most general** type signature of each expression. Use lists instead of `Foldable`.

| # | Expression | Most general type signature |
|---|---|---|
| 3.1 | `concat` | |
| 3.2 | `map fst` | |
| 3.3 | `\f x -> f (f x)` | |
| 3.4 | `foldr (:) []` | |
| 3.5 | `fmap (*2)` | |
| 3.6 | `\x y -> x == y && x > 0` | |
| 3.7 | `putStr . show` | |
| 3.8 | `\xs -> [x \| Just x <- xs]` | |

---

## Part 4: Short Answer (12 marks)

**4.1 (4 marks)** In your own words, what is a **closure**, and what is a **free variable**? Then write a `make_adder` function (which takes `n` and returns a function that adds `n` to its input) in each of **Python**, **Tiny Lisp**, and **Haskell**.

<!-- space: 9cm -->

**4.2 (3 marks)** Both Python generators and Haskell lists can represent **infinite sequences**. Briefly explain how each one makes this possible (what stops the program from trying to compute every element?). Give a short example in each language of an infinite sequence of the even numbers `0, 2, 4, ...`.

<!-- space: 7cm -->

**4.3 (3 marks)** What is **property-based testing**, as done by QuickCheck? How is it different from writing ordinary tests that check specific (input, output) pairs? What does QuickCheck mean by **shrinking**?

<!-- space: 6cm -->

**4.4 (2 marks)** In Tiny Lisp, `and` and `or` are **special forms**, not ordinary functions. Explain why they couldn't be written as ordinary functions while still working the same way.

<!-- space: 4cm -->

---

## Part 5: Python Code Writing (14 marks)

**5.1 (4 marks)** Write a function `zeros(grid)` whose body is a **single `return` statement**, using a list comprehension and `enumerate`. `grid` is a list of lists of numbers. It returns a list of all `(row, col)` index pairs where the value is 0, in row-by-row order.

```python
zeros([[1, 0, 2],
       [0, 0, 3]])     # [(0, 1), (1, 0), (1, 1)]
zeros([])              # []
```

<!-- space: 5cm -->

**5.2 (6 marks)**

(a) **(3 marks)** Using the **iterator protocol**, write a class `Repeat(x, n)` that yields the value `x` exactly `n` times.

```python
print(list(Repeat('hi', 3)))   # ['hi', 'hi', 'hi']
print(list(Repeat(7, 0)))      # []
```

<!-- space: 6cm -->

(b) **(3 marks)** Write a **generator function** `interleave_gen(a, b)` that yields `a[0], b[0], a[1], b[1], ...`. Assume `a` and `b` have the same length.

```python
print(list(interleave_gen([1, 2, 3], 'abc')))   # [1, 'a', 2, 'b', 3, 'c']
```

<!-- space: 4cm -->

**5.3 (4 marks)** Write `make_stack()`, which returns **three closures** `push`, `pop`, and `size` that all share the same stack. Don't use classes or global variables.

```python
push, pop, size = make_stack()
push(1)
push(2)
push(3)
print(pop(), size())   # 3 2
print(pop(), size())   # 2 1
```

<!-- space: 6cm -->

---

## Part 6: Tiny Lisp Code Writing (18 marks)

**6.1 (4 marks)** Using recursion, write `(range a b)`, which returns the list of integers from `a` up to, but not including, `b`. If `a >= b`, it returns the empty list.

| Expression | Evaluates to |
|---|---|
| `(range 2 6)` | `'(2 3 4 5)` |
| `(range -2 1)` | `'(-2 -1 0)` |
| `(range 5 5)` | `'()` |

<!-- space: 5cm -->

**6.2 (5 marks)** Using recursion, write `(group-pairs L)`, which groups the elements of `L` into 2-element lists. If `L` has an odd number of elements, the last group has just one element. You may use `second`.

| Expression | Evaluates to |
|---|---|
| `(group-pairs '(a b c d e))` | `'((a b) (c d) (e))` |
| `(group-pairs '(1 2 3 4))` | `'((1 2) (3 4))` |
| `(group-pairs '())` | `'()` |

<!-- space: 6cm -->

**6.3 (9 marks)** Symbolic processing with variables. An **environment** is a list of `(variable value)` pairs, where each value is the symbol `t` or `f`, e.g. `'((p t) (q f))`.

A propositional expression is `t`, `f`, a variable symbol, `(not e)`, `(e1 and e2)`, or `(e1 or e2)`. You may use `second`, `third`, `is-not?`, `is-and?`, and `is-or?` from the notes.

(a) **(2 marks)** Write `(lookup x env)`, which returns the value of variable `x` in `env`. If `x` is not in `env`, call `error`.

| Expression | Evaluates to |
|---|---|
| `(lookup 'q '((p t) (q f)))` | `'f` |

<!-- space: 4cm -->

(b) **(7 marks)** Write `(eval-env e env)`, which returns the Tiny Lisp boolean (`#t` or `#f`) value of expression `e`, where variables get their values from `env`.

| Expression | Evaluates to |
|---|---|
| `(eval-env '(p and (not q)) '((p t) (q f)))` | `#t` |
| `(eval-env '((not p) or q) '((p t) (q f)))` | `#f` |
| `(eval-env '(t and r) '((r t)))` | `#t` |
| `(eval-env 'f '())` | `#f` |

<!-- space: 9cm -->

---

## Part 7: Haskell Code Writing (25 marks)

**7.1 (5 marks)** Write `runLength`, which does run-length encoding: each run of equal adjacent elements becomes an `(element, count)` pair. Include the most general type signature. You may use `takeWhile` and `dropWhile`.

```haskell
> runLength "aaabcc"
[('a',3),('b',1),('c',2)]
> runLength [1,1,2,1]
[(1,2),(2,1),(1,1)]
> runLength []
[]
```

<!-- space: 6cm -->

**7.2 (5 marks)**

(a) **(2 marks)** Write `safeIndex :: [a] -> Int -> Maybe a`, which returns `Just` the element at index `n` (counting from 0), or `Nothing` if `n` is out of range (including negative values). Don't use `!!`.

<!-- space: 4cm -->

(b) **(3 marks)** Using `safeIndex`, write `addAt :: [Int] -> Int -> Int -> Maybe Int`, which adds the elements at two indices. It returns `Nothing` if either index is invalid. For example, `addAt [10,20,30] 0 2` is `Just 40`, and `addAt [10,20,30] 0 5` is `Nothing`.

<!-- space: 4cm -->

**7.3 (6 marks)** A **rose tree** is a tree where each node holds a value and a list of any number of children:

```haskell
data Rose a = Rose a [Rose a]
  deriving Show
```

For example, `Rose 1 [Rose 2 [], Rose 3 [Rose 4 []]]` has 4 nodes.

(a) **(3 marks)** Make `Rose` an instance of `Functor`.

<!-- space: 4cm -->

(b) **(3 marks)** Write `size :: Rose a -> Int`, which returns the number of nodes in a rose tree.

<!-- space: 4cm -->

**7.4 (5 marks)** Write `guessLoop :: Int -> Int -> IO ()`. `guessLoop secret count` plays a number-guessing game. It prints `Guess: `, reads an integer from the user, and then:

- if the guess is too small, prints `Too low` and asks again;
- if the guess is too big, prints `Too high` and asks again;
- if the guess is correct, prints `Correct! You took N guesses` (where N is the number of guesses) and stops.

It should be started as `guessLoop secret 1`. Sample run of `guessLoop 42 1`:

```
Guess: 10
Too low
Guess: 50
Too high
Guess: 42
Correct! You took 3 guesses
```

<!-- space: 8cm -->

**7.5 (4 marks)** Write `decode :: [(a, Int)] -> [a]`, which undoes `runLength` from 7.1 (e.g. `decode [('a',3),('b',1)]` is `"aaab"`). You may use `replicate`. Then write **one** QuickCheck property, with its type signature, that checks that `decode` really undoes `runLength`.

<!-- space: 6cm -->

---

## Part 8: One Problem, Three Languages (9 marks, 3 marks each)

Write a function that takes a **non-empty** list of numbers and returns a list of the elements that are **strictly greater than the average** of the list, in their original order. For example, for the list `1, 2, 3, 10` the average is 4, so the result is just `10`.

(a) **Python:** `above_average(lst)`

<!-- space: 4cm -->

(b) **Tiny Lisp:** `(above-average L)`. You may use `filter` and `length` from the notes, but you must write any other helper functions yourself.

<!-- space: 6cm -->

(c) **Haskell:** `aboveAverage :: [Double] -> [Double]`

<!-- space: 4cm -->

---

*End of Practice Final Exam*
