#lang tiny-lisp

;;
;; CMPT 383 Practice Test 2 (Tiny Lisp): Part C, Code Writing (37 marks)
;;
;; How to use:
;;
;; - Do the question on paper first, under exam conditions.
;;
;; - Then replace the 'todo in each function with your answer. Use only
;;   Tiny Lisp (no if, length, append, ...), and follow the rules in each
;;   question (e.g. "using recursion", "a single call to foldr").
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
;; They're already written for you.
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

(define (compose f g) (lambda (x) (f (g x))))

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
;; C1 (5 marks)
;;
;; Using RECURSION (no filter or foldr), (count-if pred? L) returns how many
;; top-level elements of L satisfy pred?.
;;
;;   (count-if even? '(1 2 3 4 6))     => 3
;;   (count-if symbol? '(a 1 (b) c))   => 2
;;   (count-if even? '())              => 0
;;
(define (count-if pred? L)
  (cond [(empty? L) 0]
        [(pred? (first L)) (+ 1 (count-if pred? (rest L)))]
        [else (count-if pred? (rest L))]
        )
  )
         


;;
;; C2 (4 marks)
;;
;; Using recursion, (interleave A B) takes elements from A and B in turn,
;; starting with A. When one list runs out, the rest of the other list is
;; added on the end.
;;
;;   (interleave '(1 2 3) '(a b c))   => '(1 a 2 b 3 c)
;;   (interleave '(1 2 3 4) '(a))     => '(1 a 2 3 4)
;;   (interleave '() '(x y))          => '(x y)
;;
(define (interleave A B)
  (cond [(empty? A) B]
        [(empty? B) A]
        [else (cons (first A) (interleave B (rest A)))]
        )
  )


;;
;; C3 (5 marks)
;;
;; (replace old new L) returns a copy of L in which every top-level element
;; equal to old is replaced by new. The body must be a SINGLE call to foldr:
;;
;;   (define (replace old new L)
;;     (foldr ______________________________
;;            ______________________________
;;            L))
;;
;;   (replace 'a 'z '(a b a (a) c))   => '(z b z (a) c)
;;   (replace 1 'one '())             => '()
;;
(define (replace old new L)
  (cond [(empty? L) '()]
        [(or (equal? (first L) old)) (cons new (replace old new (rest L)))]
        [else (cons (first L) (replace old new (rest L)))]
        )
  )


;;
;; C4 (7 marks) Closures and higher-order functions.
;;
;; (a) (2 marks) (flip f) takes a 2-argument function f and returns a new
;;     2-argument function that calls f with its two arguments in the
;;     opposite order.
;;
;;   ((flip -) 10 3)   => -7
;;
(define (flip f)
  (lambda (x y) (f y x)))   ;; replace the whole body with your answer

;;
;; (b) (1 mark) What does ((flip cons) '(a) 'b) evaluate to?
;;     Replace 'todo with your prediction (as a quoted value). Once your
;;     flip passes its tests, the test compares your prediction to what
;;     ((flip cons) '(a) 'b) really gives.
;;
(define c4b-prediction '(b a))

;;
;; (c) (4 marks) (n-times f n) returns a function that applies the
;;     1-argument function f to its input n times. If n is 0 or less, the
;;     returned function returns its input unchanged. You may use compose.
;;
;;   ((n-times (lambda (x) (* 2 x)) 3) 1)   => 8
;;   ((n-times rest 2) '(a b c d))          => '(c d)
;;   ((n-times rest 0) '(a b))              => '(a b)
;;
(define (n-times f n)
  (lambda (x)
    (cond [(<= n 0) x]
          [else (f ((n-times f (- n 1)) x))]
          )
    )
  )


;;
;; C5 (6 marks)
;;
;; The DEEP function (deep-count x L) returns how many times x occurs in L,
;; including inside nested sub-lists at any depth. Use equal? to compare.
;; Don't use flatten unless you write it yourself.
;;
;;   (deep-count 'a '(a (b a) ((a)) c))   => 3
;;   (deep-count 1 '((1 (1 1)) 2 1))      => 4
;;   (deep-count '(b) '(a (b) ((b))))     => 2
;;   (deep-count 'z '())                  => 0
;;
(define (deep-count x L)
  (cond [(empty? L) 0]
        [(equal? x (first L)) (+ 1 (deep-count x (rest L)))] ;; If it finds a match, + 1, then move onto the next object.
        ;;Not equal would mean that it is either a list, or not equal. Check.
        [(list? (first L)) (+ (deep-count x (first L)) (deep-count x (rest L)))] ;; If it is a list, then recurse down, add its return with the rest of the list.
        [else (+ 0 (deep-count x (rest L)))];; If it is not equal, or a list, then go to next object.
        )
  )


;;
;; C6 (10 marks) Symbolic processing.
;;
;; A propositional expression is a symbol (t, f, or a variable such as p),
;; or (not e), or (e1 and e2), or (e1 or e2).
;;
;; You may use second, third, is-not?, is-and?, is-or? (defined above).
;; The last three only check the TOP LEVEL of e.
;;
;; (a) (4 marks) (count-ops e) returns the total number of not, and, and or
;;     operators in e.
;;
;;   (count-ops 't)                           => 0
;;   (count-ops '((not t) and (f or t)))      => 3
;;   (count-ops '(not (not (p and q))))       => 3
;;
(define (count-ops e)
  'todo)

;;
;; (b) (6 marks) Every or can be removed using De Morgan's law:
;;     (p or q) is logically equivalent to (not ((not p) and (not q))).
;;
;;     (no-or e) returns an expression that is logically equivalent to e but
;;     has no or operators. The rewrite must be applied RECURSIVELY to every
;;     part of e. Symbols are returned unchanged.
;;
;;   (no-or 't)                     => 't
;;   (no-or '(p or q))              => '(not ((not p) and (not q)))
;;   (no-or '((not p) and (q or r)))
;;      => '((not p) and (not ((not q) and (not r))))
;;
(define (no-or e)
  'todo)


;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;
;; TESTS: don't change anything below this line
;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

(define (check expr actual expected)
  (cond [(equal? actual expected) (list 'ok expr)]
        [else (list 'FAIL expr 'got actual 'expected expected)]))

;; C1: count-if
(check '(count-if even? '(1 2 3 4 6))     (count-if even? '(1 2 3 4 6))     3)
(check '(count-if symbol? '(a 1 (b) c))   (count-if symbol? '(a 1 (b) c))   2)
(check '(count-if even? '())              (count-if even? '())              0)
(check '(count-if odd? '(1 3 5))          (count-if odd? '(1 3 5))          3)

;; C2: interleave
(check '(interleave '(1 2 3) '(a b c))    (interleave '(1 2 3) '(a b c))    '(1 a 2 b 3 c))
(check '(interleave '(1 2 3 4) '(a))      (interleave '(1 2 3 4) '(a))      '(1 a 2 3 4))
(check '(interleave '() '(x y))           (interleave '() '(x y))           '(x y))
(check '(interleave '(1) '())             (interleave '(1) '())             '(1))
(check '(interleave '() '())              (interleave '() '())              '())
(check '(interleave '(1) '(a b c))        (interleave '(1) '(a b c))        '(1 a b c))

;; C3: replace
(check '(replace 'a 'z '(a b a (a) c))    (replace 'a 'z '(a b a (a) c))    '(z b z (a) c))
(check '(replace 1 'one '())              (replace 1 'one '())              '())
(check '(replace '(a) 'x '(a (a) b))      (replace '(a) 'x '(a (a) b))      '(a x b))

;; C4 (a): flip
(check '((flip -) 10 3)                   ((flip -) 10 3)                   -7)
(check '((flip list) 1 2)                 ((flip list) 1 2)                 '(2 1))

;; C4 (b): your prediction
(cond [(equal? c4b-prediction 'todo) (list 'TODO 'c4b-prediction)]
      [else (check 'c4b-prediction c4b-prediction ((flip cons) '(a) 'b))])

;; C4 (c): n-times
(check '((n-times (lambda (x) (* 2 x)) 3) 1)  ((n-times (lambda (x) (* 2 x)) 3) 1)  8)
(check '((n-times rest 2) '(a b c d))         ((n-times rest 2) '(a b c d))         '(c d))
(check '((n-times rest 0) '(a b))             ((n-times rest 0) '(a b))             '(a b))
(check '((n-times rest -1) '(a b))            ((n-times rest -1) '(a b))            '(a b))
(check '((n-times (lambda (x) (+ x 1)) 5) 0)  ((n-times (lambda (x) (+ x 1)) 5) 0)  5)

;; C5: deep-count
(check '(deep-count 'a '(a (b a) ((a)) c))   (deep-count 'a '(a (b a) ((a)) c))   3)
(check '(deep-count 1 '((1 (1 1)) 2 1))      (deep-count 1 '((1 (1 1)) 2 1))      4)
(check '(deep-count '(b) '(a (b) ((b))))     (deep-count '(b) '(a (b) ((b))))     2)
(check '(deep-count 'z '())                  (deep-count 'z '())                  0)

;; C6 (a): count-ops
(check '(count-ops 't)                       (count-ops 't)                       0)
(check '(count-ops '((not t) and (f or t)))  (count-ops '((not t) and (f or t)))  3)
(check '(count-ops '(not (not (p and q))))   (count-ops '(not (not (p and q))))   3)
(check '(count-ops '(p or q))                (count-ops '(p or q))                1)

;; C6 (b): no-or
(check '(no-or 't)                           (no-or 't)                           't)
(check '(no-or '(p or q))                    (no-or '(p or q))                    '(not ((not p) and (not q))))
(check '(no-or '((not p) and (q or r)))      (no-or '((not p) and (q or r)))      '((not p) and (not ((not q) and (not r)))))
(check '(no-or '(not (p and q)))             (no-or '(not (p and q)))             '(not (p and q)))
(check '(no-or '((p or q) or r))             (no-or '((p or q) or r))             '(not ((not (not ((not p) and (not q)))) and (not r))))
