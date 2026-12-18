# CMPT 383 Practice Test 2: Lisp (Tiny Lisp), Answer Key

Every answer here was checked by running it in Racket 8.10 under
`#lang tiny-lisp` (the course's tiny-lisp package), with `map`, `filter`,
`foldr`, and the combinators defined as in the notes. Questions marked
**(harder)** are a step above the semester quizzes.

---

## Part A: Multiple Choice

| Q | Answer | Why |
|---|---|---|
| A1 | **(c)** `if` | Tiny Lisp has no `if`; use `cond`. |
| A2 | **(b)** `'((1 2) 3 4)` | `cons` puts its first argument, as a single element, onto the front of the list. |
| A3 | **(d)** error | `let` evaluates all its expressions *before* any of the variables are bound, so `x` is not defined inside `(* x 3)`. `let*` would give `6`. |
| A4 | **(c)** | `and` must keep going after `#t`, so `error` is evaluated. (a) and (b) short-circuit. |
| A5 | **(b)** | The nested list `(b)` is consed out too: `(cons 'b '())`. |
| A6 | **(b)** | This is a *right* fold: the brackets nest to the right, and `init` is at the far right. |
| A7 | **(b)** | `n` is not a parameter of the `lambda`, so it is free in the `lambda`. The value of `n` is stored with the function, and the two together form a closure. |
| A8 | **(a)** `'z` | `(((S K) K) 'z)` → `((K 'z) (K 'z))` → `'z`. Because `K` returns a constant function, the second `(K 'z)` is ignored. |

**Note on A8.** The notes write this as `((S K K) a)`. With `S` defined as the
curried `lambda` above, Racket only accepts one argument at a time, so the
form that actually runs is `(((S K) K) 'z)`.

---

## Part B: Code Reading

| # | Answer | Explanation |
|---|---|---|
| B1 | `'()` | The rest of a one-element list is empty. |
| B2 | `'(c d)` | |
| B3 | `'(a (b) (c))` | `(cons 'c '())` is `'(c)`. |
| B4 | `#f` **(harder)** | `(cons 1 2)` is the pair `'(1 . 2)`. It is a pair, but not a list, because a list must end in `'()`. (`(pair? (cons 1 2))` would be `#t`.) |
| B5 | `'((1 1) (2 2))` | |
| B6 | `'(a 3 c)` | `'(b)` and `'()` are both lists, so both are removed. The empty list is a list! |
| B7 | `14` | `0 + 3² + 2² + 1² = 14`. |
| B8 | `'(a b x)` | This is `(cons 'a (cons 'b '(x)))`, which is how `append` is defined as a fold. |
| B9 | `7` | `(- 10 (- 4 (- 1 0)))` = `10 - (4 - 1)` = `10 - 3`. |
| B10 | never returns **(harder)** | Lisp evaluates all arguments *before* calling a function. `(M M)` must be evaluated before `(K 3)`'s function can ignore it, and `(M M)` loops forever. |
| B11 | `'(a b)` | `((curry2 cons) 'a)` is `(lambda (y) (cons 'a y))`. |
| B12 | `2` | `(first (rest '(1 2 3)))`. |
| B13 | `81` | `(square (square 3))` = `9²`. |
| B14 | `'(6 3)` **(harder)** | `let*` binds the variables in order: `a = 2`, then `b = 3`, then a new `a = 2 * 3 = 6` that hides the old one. |
| B15 | `'(c)` | `rest` is applied twice. |

*Marking:* 1 mark each. A missing quote on a list is fine in the
`Evaluates to` column only if you are consistent; missing or extra brackets
get 0.

---

## Part C: Code Writing

**C1. (5 marks)**

```lisp
(define (count-if pred? L)
  (cond [(empty? L)
         0]
        [(pred? (first L))
         (+ 1 (count-if pred? (rest L)))]
        [else
         (count-if pred? (rest L))]))
```

*Marking:* 1 mark for the base case, 2 marks for the "matches" case, 1 mark for the "doesn't match" case, and 1 mark for correct Tiny Lisp syntax. Using `if` costs 1 mark.

**C2. (4 marks)**

The short solution swaps the two lists on each call:

```lisp
(define (interleave A B)
  (cond [(empty? A) B]
        [else (cons (first A)
                    (interleave B (rest A)))]))
```

A more direct solution, which also gets full marks:

```lisp
(define (interleave A B)
  (cond [(empty? A) B]
        [(empty? B) A]
        [else (cons (first A)
                    (cons (first B)
                          (interleave (rest A) (rest B))))]))
```

**C3. (5 marks)**

```lisp
(define (replace old new L)
  (foldr (lambda (next acc)
           (cond [(equal? next old) (cons new acc)]
                 [else              (cons next acc)]))
         '()
         L))
```

*Marking:* 2 marks for the folding function's two cases, 1 mark for using `next` and `acc` in the right order, 1 mark for `'()` as the initial value, and 1 mark for using `equal?` (not `=`, which only works on numbers).

**C4. (7 marks)**

(a) **(2 marks)**

```lisp
(define (flip f)
  (lambda (x y) (f y x)))
```

(b) **(1 mark)** `'(b a)`, because it is `(cons 'b '(a))`.

(c) **(4 marks)** This is a closure plus recursion:

```lisp
(define (n-times f n)
  (cond [(<= n 0) (lambda (x) x)]            ;; the identity function
        [else (compose f (n-times f (- n 1)))]))
```

An equivalent version without `compose`:

```lisp
(define (n-times f n)
  (cond [(<= n 0) (lambda (x) x)]
        [else (lambda (x) (f ((n-times f (- n 1)) x)))]))
```

*Marking:* 1 mark for returning the identity function for `n <= 0`, 2 marks for the recursive case, and 1 mark for returning a *function* in every case. A solution that takes the input `x` as a third parameter, such as `(n-times f n x)`, gets at most 2 marks.

**C5. (6 marks)**

```lisp
(define (deep-count x L)
  (cond [(empty? L)
         0]
        [(equal? x (first L))
         (+ 1 (deep-count x (rest L)))]
        [(list? (first L))
         (+ (deep-count x (first L))
            (deep-count x (rest L)))]
        [else
         (deep-count x (rest L))]))
```

**(harder)** The order of the two middle cases matters. Checking `equal?` before `list?` is what makes `(deep-count '(b) '(a (b) ((b))))` give `2`: when `x` is itself a list, a matching sub-list should be counted, not searched inside. If you check `list?` first, the answer is `0`. A solution that uses `flatten` and then a shallow count is fine for symbols and numbers, but gives the wrong answer here for the same reason (lose 1 mark if `flatten` is not defined).

**C6. (10 marks)**

(a) **(4 marks)**

```lisp
(define (count-ops e)
  (cond [(symbol? e) 0]
        [(is-not? e)
         (+ 1 (count-ops (second e)))]
        [(or (is-and? e) (is-or? e))
         (+ 1 (count-ops (first e)) (count-ops (third e)))]
        [else (error "count-ops: bad expression")]))
```

Remember that for a binary expression `(e1 op e2)`, the operands are `first` and `third`, and the operator is `second`.

(b) **(6 marks)** **(harder)** This has the same structure as `to-nand` in the notes:

```lisp
(define (no-or e)
  (cond [(symbol? e) e]
        [(is-not? e)
         (list 'not (no-or (second e)))]
        [(is-and? e)
         (list (no-or (first e)) 'and (no-or (third e)))]
        [(is-or? e)
         (list 'not
               (list (list 'not (no-or (first e)))
                     'and
                     (list 'not (no-or (third e)))))]
        [else (error "no-or: bad expression")]))
```

Check: `(no-or '((not p) or (q and (r or s))))` gives
`'(not ((not (not p)) and (not (q and (not ((not r) and (not s)))))))`.

*Marking:* 1 mark for the symbol case. 1 mark each for the `not` and `and` cases, which must recurse on their parts; a common mistake is returning `e` unchanged here, which misses any `or` nested inside. 2 marks for the `or` case, and 1 mark for building lists with `list` and quoted operator symbols (`'not`, `'and`).
