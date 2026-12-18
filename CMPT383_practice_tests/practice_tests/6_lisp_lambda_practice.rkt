#lang tiny-lisp

;; ===========================================================================
;; CMPT 383 Extra Practice: Lambdas in Tiny Lisp (runnable starter file)
;;
;; This file has Parts C and D of the lambda drill as stubs, with tests.
;; Replace each 'todo with your answer, then run:
;;
;;     racket 6_lisp_lambda_practice.rkt
;;
;; Each test prints '(PASS ...) or '(FAIL ... got ... expected ...).
;; Every test starts as FAIL (the D6 tests start commented out; see D6).
;; Work from top to bottom.
;; ===========================================================================


;; ===========================================================================
;; REFERENCE: HOW LAMBDA WORKS
;; ===========================================================================
;;
;; 1. SYNTAX
;;
;;      (lambda (param1 param2 ...) body)
;;
;;    lambda makes a function with no name. Writing a lambda on its own
;;    doesn't run anything; it just makes a function, like 5 makes a number.
;;
;;      (lambda (x) (* x x))      ; 1 argument
;;      (lambda (x y) (+ x y))    ; 2 arguments
;;      (lambda () 42)            ; 0 arguments
;;
;; 2. CALLING A LAMBDA: put it first inside brackets, then the arguments.
;;
;;      ((lambda (x) (* x x)) 5)       ; => 25
;;      ((lambda (x y) (+ x y)) 2 3)   ; => 5
;;      ((lambda () 42))               ; => 42
;;
;;    The inner brackets MAKE the function; the outer brackets CALL it.
;;
;; 3. DEFINE IS A SHORTCUT FOR LAMBDA. These two are exactly the same:
;;
;;      (define (square x) (* x x))
;;      (define square (lambda (x) (* x x)))
;;
;; 4. PASSING A LAMBDA TO ANOTHER FUNCTION
;;
;;      (map (lambda (x) (* 2 x)) '(1 2 3))                   ; => '(2 4 6)
;;      (filter (lambda (x) (> x 2)) '(1 5 2 8))              ; => '(5 8)
;;      (foldr (lambda (next acc) (+ next acc)) 0 '(1 2 3))   ; => 6
;;
;;    map and filter call the lambda with 1 argument (an element).
;;    foldr calls it with 2: the element (next), and the folded rest (acc).
;;
;; 5. RETURNING A LAMBDA (CLOSURES)
;;
;;      (define (make-adder n)
;;        (lambda (x) (+ x n)))
;;
;;      ((make-adder 5) 10)    ; => 15
;;
;;    x is the lambda's parameter. n is a FREE VARIABLE: it comes from
;;    outside the lambda. Its value is stored with the lambda when
;;    make-adder returns. The function plus its stored values is a CLOSURE.
;;
;; 6. CURRYING: one argument at a time, one pair of brackets per argument.
;;
;;      (define c-add (lambda (x) (lambda (y) (+ x y))))
;;      ((c-add 2) 3)          ; => 5
;;
;; 7. LET IS A LAMBDA IN DISGUISE. These two are exactly the same:
;;
;;      (let [(a 2) (b 3)] (+ a b))
;;      ((lambda (a b) (+ a b)) 2 3)
;;
;; 8. COMMON MISTAKES
;;
;;    ((+ 1 2))                  error: tries to call 3 as a function
;;    ((lambda (x y) x) 1)       error: arity mismatch (needs 2 arguments)
;;    (foldr (lambda (x) ...))   foldr needs a 2-parameter lambda
;;    (lambda x (* x x))         always write (lambda (x) ...) with brackets
;;
;; Tiny Lisp has no if: use cond.
;; ===========================================================================


;; ---------------------------------------------------------------------------
;; Helpers (as in the notes). Don't change these.
;; ---------------------------------------------------------------------------

(define (check label actual expected)
  (cond [(equal? actual expected) (list 'PASS label)]
        [else (list 'FAIL label 'got actual 'expected expected)]))

(define (map f L)
  (cond [(empty? L) '()]
        [else (cons (f (first L)) (map f (rest L)))]))

(define (filter pred? L)
  (cond [(empty? L) '()]
        [(pred? (first L)) (cons (first L) (filter pred? (rest L)))]
        [else (filter pred? (rest L))]))

(define (foldr op init L)
  (cond [(empty? L) init]
        [else (op (first L) (foldr op init (rest L)))]))


;; ===========================================================================
;; PART C: Fill in the lambda
;;
;; Replace each (lambda ... 'todo) with a lambda that makes the test pass.
;; Keep the number of parameters: 1 for map and filter, 2 for foldr.
;; ===========================================================================

;; C1: square each number
(check 'C1 (map (lambda (x) 'todo) '(1 2 3))
       '(1 4 9))

;; C2: keep only the numbers
(check 'C2 (filter (lambda (x) (equal? x 'todo)) '(a 1 (b) c 2))
       '(1 2))

;; C3: swap each 2-element list
(check 'C3 (map (lambda (p) 'todo) '((a 1) (b 2)))
       '((1 a) (2 b)))

;; C4: count the elements
(check 'C4 (foldr (lambda (next acc) 'todo) 0 '(3 4 5))
       3)

;; C5: keep the even numbers
(check 'C5 (foldr (lambda (next acc) 'todo) '() '(1 2 3 4))
       '(2 4))

;; C6: remove the empty lists
(check 'C6 (filter (lambda (x) (equal? x 'todo)) '((a) () (b c) ()))
       '((a) (b c)))

;; C7: make each element into a pair of itself
(check 'C7 (map (lambda (x) 'todo) '(1 2 3))
       '((1 1) (2 2) (3 3)))

;; C8: find the largest (all numbers are positive)
(check 'C8 (foldr (lambda (next acc) 'todo) 0 '(3 9 2))
       9)


;; ===========================================================================
;; PART D: Functions that return functions
;;
;; Replace each 'todo body with your answer.
;; ===========================================================================

;; D1: (make-adder n) returns a function that adds n to its input.
(define (make-adder n)
  (lambda (x) 'todo))

(check 'D1a ((make-adder 5) 10)          15)
(check 'D1b (map (make-adder 1) '(1 2 3)) '(2 3 4))

;; D2: (make-tagger tag) returns a function that makes the list (tag x).
(define (make-tagger tag)
  (lambda (x) 'todo))

(check 'D2a ((make-tagger 'num) 5)         '(num 5))
(check 'D2b (map (make-tagger 'x) '(1 2))  '((x 1) (x 2)))

;; D3: (make-between lo hi) returns a predicate that is true when
;;     lo <= x <= hi.
(define (make-between lo hi)
  (lambda (x) (equal? x 'todo)))

(check 'D3 (filter (make-between 2 5) '(1 2 3 6 5)) '(2 3 5))

;; D4: (negate pred?) returns a predicate with the opposite answer.
(define (negate pred?)
  (lambda (x) 'todo))

(check 'D4a (filter (negate even?) '(1 2 3)) '(1 3))
(check 'D4b ((negate symbol?) 'a)            #f)

;; D5: (both p? q?) returns a predicate that is true only when both
;;     p? and q? are true.
(define (both p? q?)
  (lambda (x) (equal? x 'todo)))

(check 'D5 (filter (both number? even?) '(1 a 2 b 4)) '(2 4))

;; D6: (curry3 f) returns the curried version of a 3-argument function.
;;     The two D6 tests start commented out, because with the 'todo body
;;     they would crash the file (they try to call 'todo as a function).
;;     When you've written curry3, remove the ;; from both check lines.
(define (curry3 f)
  'todo)

;; (check 'D6a ((((curry3 list) 'a) 'b) 'c) '(a b c))
;; (check 'D6b ((((curry3 +) 1) 2) 3)       6)

;; D7: (uncurry2 f) turns a curried 2-argument function into a normal one.
(define (uncurry2 f)
  (lambda (x y) 'todo))

(check 'D7 ((uncurry2 (lambda (x) (lambda (y) (- x y)))) 10 3) 7)

;; D8: (apply-all fns x) calls each function in fns on x.
;;     Use map and a lambda.
(define (apply-all fns x)
  'todo)

(check 'D8a (apply-all (list first rest) '(a b c)) '(a (b c)))
(check 'D8b (apply-all '() 5)                      '())

;; D9: (make-replacer old new) returns a function that takes a list and
;;     replaces every top-level old with new. Use map.
(define (make-replacer old new)
  (lambda (L) 'todo))

(check 'D9a ((make-replacer 'a 'z) '(a b a))           '(z b z))
(check 'D9b (map (make-replacer 1 0) '((1 2) (3 1)))   '((0 2) (3 0)))

;; D10: (compose-all fns) returns one function that applies all the
;;      functions in fns, last one first. If fns is empty, it returns the
;;      identity function. The body must be a single call to foldr.
(define (compose-all fns)
  (lambda (x) 'todo))

(check 'D10a ((compose-all (list first rest rest)) '(a b c d)) 'c)
(check 'D10b ((compose-all (list (lambda (x) (* x 2))
                                 (lambda (x) (+ x 1))))
              5)
             12)
(check 'D10c ((compose-all '()) 'same) 'same)
