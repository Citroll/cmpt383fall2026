# Cheat sheet: functions you can use on the exam

Based on the rules at the top of the practice tests and the course notes. The
exam is closed-book, so this is for studying, not for bringing in.

| Language | Rule from the practice tests |
|---|---|
| Python | "any built-in function covered in lectures (e.g. `zip`, `enumerate`, `sum`, `len`, `range`, `list`, `next`, `iter`, `all`)". No context managers, no `match`. |
| Tiny Lisp | Only the Tiny Lisp built-ins. Anything else you must write yourself, unless the question says you may use it. **No `if`.** |
| Haskell | Prelude only: **don't import anything** except `Test.QuickCheck` where asked. Type signatures on every top-level function. |

---

## Python

### Built-in functions

| Function | What it does |
|---|---|
| `len(x)` | Number of items |
| `sum(it)` | Sum of numbers |
| `min(it)`, `max(it)` | Smallest, largest (works on numbers or on strings) |
| `range(a, b)`, `range(a, b, step)` | Integers `a` up to but not including `b` |
| `zip(a, b, ...)` | Tuples of corresponding items; stops at the shortest |
| `enumerate(it)` | `(index, item)` pairs, starting at 0 |
| `reversed(seq)` | Iterator going backwards |
| `all(it)`, `any(it)` | `True` if all / at least one item is true |
| `list(it)`, `tuple(it)`, `set(it)` | Convert an iterable |
| `iter(it)`, `next(it)` | Get an iterator; get its next item (raises `StopIteration` at the end) |
| `isinstance(x, T)` | Is `x` of type `T` |
| `str(x)`, `print(...)`, `input()`, `open(f)` | Text and I/O |

### Syntax and tools

| Thing | Example |
|---|---|
| List comprehension | `[f(x) for x in xs if p(x)]`, with several `for`s for nesting |
| Conditional expression | `a if cond else b` |
| Generator expression | `sum(x for x in xs)` |
| Walrus `:=` | `[(w, n) for w in ws if (n := len(w)) > 3]` |
| Unpacking | `f(*args)`, `f(**kwargs)`, `a, b = pair`, `zip(*matrix)` |
| `yield` | Makes a generator function |
| Iterator protocol | A class with `__iter__` (returns `self`) and `__next__` (raises `StopIteration`) |
| Closures | Inner function using an outer variable; `nonlocal` to assign to it |
| Decorators | `@d` before `def g` means `g = d(g)`; use `*args, **kwargs` to wrap any function |

### String and list methods used in the notes

`s.upper()`, `s.lower()`, `s.split()`, `s.strip()`, `', '.join(items)`,
`lst.append(x)`, `lst[1:]` (slicing), `lst[::-1]`, `f'{x}'` (f-strings).

---

## Tiny Lisp

### Everything that is built in

| Category | Built in |
|---|---|
| Special forms | `quote` `cond` `else` `let` `let*` `define` `lambda` `and` `or` |
| Arithmetic and comparison | `+` `-` `*` `/` `<` `>` `<=` `>=` `=` |
| Math | `sqrt` `sin` `cos` |
| Logic and errors | `not` `error` |
| Predicates | `equal?` `symbol?` `number?` `boolean?` `list?` `pair?` `even?` `odd?` |
| Lists | `cons` `list` `first` `rest` `empty?` |

That is the whole language. `if`, `length`, `append`, `reverse`, `map`,
`filter`, `foldr`, `second`, `third`, `set!` and `eq?` are **not** built in.

### Functions the tests let you assume

These are "as in the notes". Parts of the practice tests say you may use them
without writing them. Don't use one unless the question says so.

```lisp
(define (map f L)
  (cond [(empty? L) '()]
        [else (cons (f (first L)) (map f (rest L)))]))

(define (filter pred? L)
  (cond [(empty? L) '()]
        [(pred? (first L)) (cons (first L) (filter pred? (rest L)))]
        [else (filter pred? (rest L))]))

(define (foldr op init L)          ; (op a (op b (op c init))) for '(a b c)
  (cond [(empty? L) init]
        [else (op (first L) (foldr op init (rest L)))]))

(define (length L)
  (cond [(empty? L) 0]
        [else (+ 1 (length (rest L)))]))

(define (second lst) (first (rest lst)))
(define (third lst) (first (rest (rest lst))))

(define (compose f g) (lambda (x) (f (g x))))
```

Symbolic-logic helpers (they check the **top level** of an expression only):
`(is-not? e)`, `(is-and? e)`, `(is-or? e)`.

### Patterns to remember

- Instead of `if`: `(cond [test result] [else other])`.
- Quote lists and symbols: `'(a b c)`, `'()`, `'x`.
- Recursion shape: `(cond [(empty? L) base] [else (... (first L) (f (rest L)))])`.
- Deep functions also test `(list? (first L))`.

---

## Haskell

Prelude only. These come from the notes and appear in the practice tests.

### Lists

| Function | Type | Notes |
|---|---|---|
| `head`, `tail`, `last`, `init` | `[a] -> a` or `[a] -> [a]` | Error on `[]` |
| `length` | `[a] -> Int` | |
| `xs !! n` | `[a] -> Int -> a` | Index from 0 |
| `take n`, `drop n` | `Int -> [a] -> [a]` | |
| `takeWhile p`, `dropWhile p` | `(a -> Bool) -> [a] -> [a]` | |
| `xs ++ ys`, `x : xs` | | Append, cons |
| `reverse`, `concat` | `[a] -> [a]`, `[[a]] -> [a]` | |
| `sum`, `product` | `Num a => [a] -> a` | |
| `minimum`, `maximum` | `Ord a => [a] -> a` | |
| `replicate n x` | `Int -> a -> [a]` | |
| `zip xs ys` | `[a] -> [b] -> [(a, b)]` | |
| `elem x xs` | `Eq a => a -> [a] -> Bool` | |
| `and`, `or` | `[Bool] -> Bool` | |
| `words`, `lines` | `String -> [String]` | |
| `[lo..hi]`, `[0..]` | | Ranges; infinite lists are fine (lazy) |

### Higher-order

| Function | Type |
|---|---|
| `map` | `(a -> b) -> [a] -> [b]` |
| `filter` | `(a -> Bool) -> [a] -> [a]` |
| `foldr` | `(a -> b -> b) -> b -> [a] -> b` |
| `foldl` | `(b -> a -> b) -> b -> [a] -> b` |
| `all`, `any` | `(a -> Bool) -> [a] -> Bool` |
| `zipWith` | `(a -> b -> c) -> [a] -> [b] -> [c]` |
| `(.)` | `(b -> c) -> (a -> b) -> a -> c` |
| `($)` | `(a -> b) -> a -> b` |
| `flip` | `(a -> b -> c) -> b -> a -> c` |
| `curry`, `uncurry` | Turn a function on a pair into a two-argument function, and back |
| `until` | `(a -> Bool) -> (a -> a) -> a -> a` |
| `id` | `a -> a` |

### Numbers, tuples, text

| Function | Notes |
|---|---|
| `+ - * /`, `negate`, `abs`, `signum` | `Num` |
| `div`, `mod`, `even`, `odd` | `Integral` |
| `^`, `sqrt`, `fromIntegral` | Power, square root, convert between number types |
| `== /=  < <= > >=`, `min`, `max` | `Eq`, `Ord` |
| `fst`, `snd` | First, second of a pair |
| `not`, `&&`, `\|\|` | `Bool` |
| `show`, `read` | To and from `String`; `read` often needs `:: Int` |
| `error msg` | Stops with a message |

### Maybe, Either, Functor

| Thing | Notes |
|---|---|
| `Just x`, `Nothing` | `Maybe a` |
| `maybe def f m` | Use `def` for `Nothing`, otherwise apply `f` |
| `Left e`, `Right x` | `Either a b` |
| `fmap f`, `f <$> x` | Apply `f` inside a `Functor` (list, `Maybe`, your own `Tree`) |
| `<*>` | Apply a function inside a context to a value inside a context |
| `>>=` | Bind for monads |
| laws | `fmap id = id`, and `fmap (f . g) = fmap f . fmap g` |

### IO and do-blocks

| Function | Type |
|---|---|
| `putStrLn`, `putStr` | `String -> IO ()` |
| `getLine` | `IO String` |
| `readLn` | `Read a => IO a` |
| `return x` | `a -> IO a` (wraps a value; it does **not** exit) |
| `mapM_ f xs` | Run an IO action for each item |
| `x <- action` | Run an action and name its result |
| `let x = expr` | Name a plain value (no `<-`, no `in`) |

### QuickCheck (`import Test.QuickCheck`)

| Thing | Notes |
|---|---|
| `quickCheck prop` | Run 100 random tests |
| `prop_x :: [Int] -> Bool` | A property is a function that returns `Bool` |
| `cond ==> prop` | Skip inputs where `cond` is false; the result type is `Property` |
| `NonEmptyList xs` | Pattern in the argument: `prop (NonEmpty xs)` |
| shrinking | QuickCheck tries to find a smaller failing case |

### Not allowed on the exam

Any `import` other than `Test.QuickCheck`. That rules out `Data.Char`
(`ord`, `chr`, `isUpper`, `toUpper`), `Data.List` (`sort`, `nub`, `group`) and
`Data.Maybe` (`fromMaybe`). This is why Test 3 D3 expects something like
`` `elem` ['A'..'Z'] `` instead of `isUpper`.

---

## Things I wasn't sure about

- The exam allows "built-in functions covered in lectures" for Python, which
  is not a fixed list. The Python table above is what the notes and practice
  tests use. If you're unsure whether you can use one, write it with a
  comprehension or recursion instead.
- Some Haskell functions (`zipWith`, `elem`, `mapM_`, `readLn`, `flip`) aren't
  in the notes and may not appear on the exam, but they are in the Prelude, so
  they're allowed by the "no imports" rule. Check with the instructor for
  anything borderline.
