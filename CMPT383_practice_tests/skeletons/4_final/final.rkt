#lang tiny-lisp

;;
;; CMPT 383 Practice Final: Tiny Lisp code writing (Part 6, 18 marks, and
;; Part 8b, 3 marks)
;;
;; How to use:
;;
;; - Do the question on paper first, under exam conditions.
;;
;; - Then replace the 'todo in each function with your answer. Use only
;;   Tiny Lisp (no if, append, ...), and follow the rules in each question
;;   (e.g. "using recursion").
;;
;; - Click Run in DrRacket. Every test line at the bottom prints either
;;
;;      '(ok <expression>)
;;
;;   or
;;
;;      '(FAIL <expression> got <your answer> expected <correct answer>)
;;
;;   If your code raises an error, Racket stops at that test. Fix it (or put
;;   'todo back) to see the rest.
;;
;; - Don't change anything below the "TESTS" line.
;;


;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;
;; Definitions from the notes that the questions say you may use.
;; They're already written for you. (8b only allows filter and length.)
;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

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

(define (length L)
  (cond [(empty? L) 0]
        [else (+ 1 (length (rest L)))]))

(define (second lst) (first (rest lst)))
(define (third lst) (first (rest (rest lst))))

(define (nlist? n lst)
  (and (list? lst)
       (= n (length lst))))

(define (is-not? e)
  (and (nlist? 2 e)
       (equal? 'not (first e))))

(define (is-bin-op? e op)
  (and (nlist? 3 e)
       (equal? op (second e))))

(define (is-and? e) (is-bin-op? e 'and))
(define (is-or? e) (is-bin-op? e 'or))


;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;
;; 6.1 (4 marks)
;;
;; Using recursion, (range a b) returns the list of integers from a up to,
;; but not including, b. If a >= b, it returns the empty list.
;;
;;   (range 2 6)    => '(2 3 4 5)
;;   (range -2 1)   => '(-2 -1 0)
;;   (range 5 5)    => '()
;;
(define (range a b)
  'todo)


;;
;; 6.2 (5 marks)
;;
;; Using recursion, (group-pairs L) groups the elements of L into 2-element
;; lists. If L has an odd number of elements, the last group has just one
;; element. You may use second.
;;
;;   (group-pairs '(a b c d e))   => '((a b) (c d) (e))
;;   (group-pairs '(1 2 3 4))     => '((1 2) (3 4))
;;   (group-pairs '())            => '()
;;
(define (group-pairs L)
  'todo)


;;
;; 6.3 (9 marks) Symbolic processing with variables.
;;
;; An ENVIRONMENT is a list of (variable value) pairs, where each value is
;; the symbol t or f, e.g. '((p t) (q f)).
;;
;; A propositional expression is t, f, a variable symbol, (not e),
;; (e1 and e2), or (e1 or e2). You may use second, third, is-not?, is-and?,
;; and is-or? (defined above).
;;
;; (a) (2 marks) (lookup x env) returns the value of variable x in env. If
;;     x is not in env, call error.
;;
;;   (lookup 'q '((p t) (q f)))   => 'f
;;
;;   Also try (lookup 'z '((p t))) in the interactions window: it should
;;   raise an error.
;;
(define (lookup x env)
  'todo)

;;
;; (b) (7 marks) (eval-env e env) returns the Tiny Lisp boolean (#t or #f)
;;     value of e, where variables get their values from env.
;;
;;   (eval-env '(p and (not q)) '((p t) (q f)))   => #t
;;   (eval-env '((not p) or q) '((p t) (q f)))    => #f
;;   (eval-env '(t and r) '((r t)))               => #t
;;   (eval-env 'f '())                            => #f
;;
(define (eval-env e env)
  'todo)


;;
;; 8 (b) (3 marks)
;;
;; (above-average L) takes a NON-EMPTY list of numbers and returns the
;; elements strictly greater than the average of the list, in their original
;; order. You may use filter and length, but you must write any other helper
;; functions yourself.
;;
;;   (above-average '(1 2 3 10))   => '(10)
;;
(define (above-average L)
  'todo)


;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;
;; TESTS: don't change anything below this line
;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

(define (check expr actual expected)
  (cond [(equal? actual expected) (list 'ok expr)]
        [else (list 'FAIL expr 'got actual 'expected expected)]))

;; 6.1: range
(check '(range 2 6)                    (range 2 6)                    '(2 3 4 5))
(check '(range -2 1)                   (range -2 1)                   '(-2 -1 0))
(check '(range 5 5)                    (range 5 5)                    '())
(check '(range 6 2)                    (range 6 2)                    '())
(check '(range 0 1)                    (range 0 1)                    '(0))

;; 6.2: group-pairs
(check '(group-pairs '(a b c d e))     (group-pairs '(a b c d e))     '((a b) (c d) (e)))
(check '(group-pairs '(1 2 3 4))       (group-pairs '(1 2 3 4))       '((1 2) (3 4)))
(check '(group-pairs '())              (group-pairs '())              '())
(check '(group-pairs '(a))             (group-pairs '(a))             '((a)))
(check '(group-pairs '((x) (y) z))     (group-pairs '((x) (y) z))     '(((x) (y)) (z)))

;; 6.3 (a): lookup
(check '(lookup 'q '((p t) (q f)))     (lookup 'q '((p t) (q f)))     'f)
(check '(lookup 'p '((p t) (q f)))     (lookup 'p '((p t) (q f)))     't)

;; 6.3 (b): eval-env
(check '(eval-env '(p and (not q)) '((p t) (q f)))  (eval-env '(p and (not q)) '((p t) (q f)))  #t)
(check '(eval-env '((not p) or q) '((p t) (q f)))   (eval-env '((not p) or q) '((p t) (q f)))   #f)
(check '(eval-env '(t and r) '((r t)))              (eval-env '(t and r) '((r t)))              #t)
(check '(eval-env 'f '())                           (eval-env 'f '())                           #f)
(check '(eval-env 't '())                           (eval-env 't '())                           #t)
(check '(eval-env '(not (p or q)) '((p f) (q f)))   (eval-env '(not (p or q)) '((p f) (q f)))   #t)
(check '(eval-env '(p or (q and r)) '((p f) (q t) (r f)))
       (eval-env '(p or (q and r)) '((p f) (q t) (r f)))
       #f)

;; 8 (b): above-average
(check '(above-average '(1 2 3 10))    (above-average '(1 2 3 10))    '(10))
(check '(above-average '(5))           (above-average '(5))           '())
(check '(above-average '(2 2 2))       (above-average '(2 2 2))       '())
(check '(above-average '(1 2))         (above-average '(1 2))         '(2))
(check '(above-average '(3 -1 1))      (above-average '(3 -1 1))      '(3))
