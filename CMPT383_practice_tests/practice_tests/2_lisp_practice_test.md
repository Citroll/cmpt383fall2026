# CMPT 383 Practice Test 2: Lisp (Tiny Lisp)

**Fall 2026 final exam preparation**

| | |
|---|---|
| **Duration** | 80 minutes |
| **Total** | 60 marks |
| **Aids allowed** | Pencil or pen, and eraser. No notes, no papers, no books, no computers, no calculators, no cheat sheets. |
| **Coding questions** | Use **Tiny Lisp** as defined in lectures and the notes. If you use any function that is not built into Tiny Lisp, you must write it yourself, unless the question says you may use it. |
| **Scope** | Lisp lectures 1 to 7: Tiny Lisp basics, lists and recursion, accumulators, map/filter/foldr, deep functions, closures, composition, currying, combinators, and symbolic processing of propositional logic. |

**Reminder: what is built into Tiny Lisp**

| Category | Built in |
|---|---|
| special forms | `quote` `cond` `else` `let` `let*` `define` `lambda` `and` `or` |
| arithmetic and comparison | `+` `-` `*` `/` `<` `>` `<=` `>=` `=` |
| math | `sqrt` `sin` `cos` |
| logic and errors | `not` `error` |
| predicates | `equal?` `symbol?` `number?` `boolean?` `list?` `pair?` `even?` `odd?` |
| lists | `cons` `list` `first` `rest` `empty?` |

Everything else (`if`, `length`, `append`, `map`, `filter`, `foldr`, `reverse`, ...) is **not** built in.

**Definitions you may assume in Parts A and B** (these are exactly as in the notes):

```lisp
(define (map f L) ...)          ;; as in the notes
(define (filter pred? L) ...)   ;; as in the notes
(define (foldr op init L) ...)  ;; (op a (op b (op c init))) for L = '(a b c)

(define (compose f g) (lambda (x) (f (g x))))
(define (twice f) (compose f f))
(define (curry2 f) (lambda (x) (lambda (y) (f x y))))

(define (I x) x)
(define (M x) (x x))
(define (K x) (lambda (y) x))
(define S (lambda (x) (lambda (y) (lambda (z) ((x z) (y z))))))
```

| Part | Topic | Marks |
|---|---|---|
| A | Multiple choice | 8 |
| B | Code reading | 15 |
| C | Code writing | 37 |
| | **Total** | **60** |

---

## Part A: Multiple Choice (8 marks, 1 mark each)

Circle the **one** best answer.

**A1.** Which of these is **not** part of Tiny Lisp?

- (a) `cond`
- (b) `let*`
- (c) `if`
- (d) `lambda`

**A2.** What does `(cons '(1 2) '(3 4))` evaluate to?

- (a) `'(1 2 3 4)`
- (b) `'((1 2) 3 4)`
- (c) `'((1 2) (3 4))`
- (d) `'(1 2 (3 4))`

**A3.** Assume `x` and `y` have not been defined anywhere else. What does this evaluate to?

```lisp
(let [(x 2)
      (y (* x 3))]
  y)
```

- (a) `6`
- (b) `0`
- (c) `'(2 6)`
- (d) An error, because `x` is not yet defined when `(* x 3)` is evaluated.

**A4.** Which of these expressions raises an error?

- (a) `(and #f (error "oops"))`
- (b) `(or #t (error "oops"))`
- (c) `(and #t (error "oops"))`
- (d) None of them; `error` is never evaluated inside `and` or `or`.

**A5.** Which expression is the **consed-out** form of `'(a (b) c)`?

- (a) `(cons 'a (cons 'b (cons 'c '())))`
- (b) `(cons 'a (cons (cons 'b '()) (cons 'c '())))`
- (c) `(cons (cons 'a '(b)) 'c)`
- (d) `(cons 'a (cons '(b) 'c))`

**A6.** If `L` is `'(a b c)`, then `(foldr op init L)` is the same as:

- (a) `(op (op (op init a) b) c)`
- (b) `(op a (op b (op c init)))`
- (c) `(op c (op b (op a init)))`
- (d) `(op init (op a (op b c)))`

**A7.** In the definition below, what is `n` inside the `lambda` expression?

```lisp
(define (make-adder n)
  (lambda (x) (+ n x)))
```

- (a) A parameter of the `lambda` function.
- (b) A **free variable** of the `lambda` function, whose value is stored in the closure.
- (c) A symbol, like `'n`.
- (d) A global variable.

**A8.** Using the definitions above, what does `(((S K) K) 'z)` evaluate to?

- (a) `'z`
- (b) `K`
- (c) `'(K z)`
- (d) It never returns a value.

---

## Part B: Code Reading (15 marks, 1 mark each)

Write what each expression evaluates to. If it raises an error, write "error". If it never returns a value, write "never returns". Make sure all parentheses and quotes are correct. Use the definitions given on page 1.

| # | Expression | Evaluates to |
|---|---|---|
| B1 | `(rest '(a))` | |
| B2 | `(first (rest '((a b) (c d) e)))` | |
| B3 | `(list 'a '(b) (cons 'c '()))` | |
| B4 | `(list? (cons 1 2))` | |
| B5 | `(map (lambda (x) (list x x)) '(1 2))` | |
| B6 | `(filter (lambda (x) (not (list? x))) '(a (b) 3 () c))` | |
| B7 | `(foldr (lambda (next acc) (+ acc (* next next))) 0 '(1 2 3))` | |
| B8 | `(foldr cons '(x) '(a b))` | |
| B9 | `(foldr - 0 '(10 4 1))` | |
| B10 | `((K 3) (M M))` | |
| B11 | `(((curry2 cons) 'a) '(b))` | |
| B12 | `((compose first rest) '(1 2 3))` | |
| B13 | `((twice (lambda (x) (* x x))) 3)` | |
| B14 | `(let* [(a 2) (b (+ a 1)) (a (* a b))] (list a b))` | |
| B15 | `((lambda (f) (f (f '(a b c)))) rest)` | |

---

## Part C: Code Writing (37 marks)

Use Tiny Lisp. Don't use `if`.

**C1. (5 marks)** Using **recursion** (no `filter` or `foldr`), write `(count-if pred? L)`, which returns how many top-level elements of the list `L` satisfy the predicate `pred?`.

| Expression | Evaluates to |
|---|---|
| `(count-if even? '(1 2 3 4 6))` | `3` |
| `(count-if symbol? '(a 1 (b) c))` | `2` |
| `(count-if even? '())` | `0` |

<!-- space: 6cm -->

**C2. (4 marks)** Using recursion, write `(interleave A B)`, which returns a list that takes elements from `A` and `B` in turn, starting with `A`. When one list runs out, the rest of the other list is added on the end.

| Expression | Evaluates to |
|---|---|
| `(interleave '(1 2 3) '(a b c))` | `'(1 a 2 b 3 c)` |
| `(interleave '(1 2 3 4) '(a))` | `'(1 a 2 3 4)` |
| `(interleave '() '(x y))` | `'(x y)` |

<!-- space: 6cm -->

**C3. (5 marks)** Write `(replace old new L)`, which returns a copy of `L` in which every top-level element equal to `old` is replaced by `new`. The body of your function must be a **single call to `foldr`** (you may assume `foldr` is defined as in the notes).

| Expression | Evaluates to |
|---|---|
| `(replace 'a 'z '(a b a (a) c))` | `'(z b z (a) c)` |
| `(replace 1 'one '())` | `'()` |

```lisp
(define (replace old new L)
  (foldr ______________________________

         ______________________________

         L))
```

<!-- space: 5cm -->

**C4. (7 marks)** Closures and higher-order functions.

(a) **(2 marks)** Write `(flip f)`, which takes a 2-argument function `f` and returns a new 2-argument function that calls `f` with its two arguments in the opposite order. For example, `((flip -) 10 3)` evaluates to `-7`.

<!-- space: 3cm -->

(b) **(1 mark)** What does `((flip cons) '(a) 'b)` evaluate to?

<!-- space: 1.5cm -->

(c) **(4 marks)** Write `(n-times f n)`, which returns a function that applies the 1-argument function `f` to its input `n` times. If `n` is 0 or less, the returned function returns its input unchanged. You may use `compose` from page 1.

| Expression | Evaluates to |
|---|---|
| `((n-times (lambda (x) (* 2 x)) 3) 1)` | `8` |
| `((n-times rest 2) '(a b c d))` | `'(c d)` |
| `((n-times rest 0) '(a b))` | `'(a b)` |

<!-- space: 6cm -->

**C5. (6 marks)** Write the **deep** function `(deep-count x L)`, which returns how many times `x` occurs in `L`, including inside nested sub-lists at any depth. Use `equal?` to compare. Don't use `flatten` unless you write it yourself.

| Expression | Evaluates to |
|---|---|
| `(deep-count 'a '(a (b a) ((a)) c))` | `3` |
| `(deep-count 1 '((1 (1 1)) 2 1))` | `4` |
| `(deep-count '(b) '(a (b) ((b))))` | `2` |
| `(deep-count 'z '())` | `0` |

<!-- space: 7cm -->

**C6. (10 marks)** Symbolic processing. A propositional expression is a symbol (`t`, `f`, or a variable such as `p`), or `(not e)`, or `(e1 and e2)`, or `(e1 or e2)`, where `e`, `e1`, and `e2` are propositional expressions.

You may use these helper functions from the notes without defining them: `(second lst)`, `(third lst)`, `(is-not? e)`, `(is-and? e)`, `(is-or? e)`. The last three only check the **top level** of `e`.

(a) **(4 marks)** Write `(count-ops e)`, which returns the total number of `not`, `and`, and `or` operators in the expression `e`.

| Expression | Evaluates to |
|---|---|
| `(count-ops 't)` | `0` |
| `(count-ops '((not t) and (f or t)))` | `3` |
| `(count-ops '(not (not (p and q))))` | `3` |

<!-- space: 7cm -->

(b) **(6 marks)** Every `or` can be removed using De Morgan's law: `(p or q)` is logically equivalent to `(not ((not p) and (not q)))`.

Write `(no-or e)`, which returns an expression that is logically equivalent to `e` but contains no `or` operators. The rewrite must be applied **recursively** to every part of `e`. Symbols are returned unchanged.

| Expression | Evaluates to |
|---|---|
| `(no-or 't)` | `'t` |
| `(no-or '(p or q))` | `'(not ((not p) and (not q)))` |
| `(no-or '((not p) and (q or r)))` | `'((not p) and (not ((not q) and (not r))))` |

<!-- space: 10cm -->

---

*End of Practice Test 2*
