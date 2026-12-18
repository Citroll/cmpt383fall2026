#lang tiny-lisp

;;
;; CMPT 383 Quiz Practice 2A (Tiny Lisp): questions from the real quizzes
;;
;; Q1 to Q6 are Quiz 2 (Racket), Fall 2026, word for word. Q7 to Q9 are from
;; the Summer 2026 Racket quiz, rewritten for Tiny Lisp (for example,
;; fold-right is foldr, and there's no if or length in your answers).
;; Q1 to Q6 make a good 30-minute quiz; Q7 to Q9 are extra.
;;
;; How to use:
;;
;; - Do the questions on paper first, timed, no notes.
;;
;; - Then replace each 'todo with your answer. Use only Tiny Lisp (no if,
;;   length, append, ...) plus the definitions given below, and follow the
;;   rules in each question (e.g. "recursion only", "a single call to foldr").
;;
;; - Click Run in DrRacket (or run `racket quiz2a.rkt`). Every test line at
;;   the bottom prints one of
;;
;;      '(ok <expression>)
;;      '(TODO <question>)
;;      '(FAIL <expression> got <your answer> expected <correct answer>)
;;
;;   If your code raises an error, Racket stops at that test. Fix it (or put
;;   'todo back) to see the rest.
;;
;; - Don't change anything below the "TESTS" line.
;;


;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;
;; Definitions from the notes. Q9 uses them. Don't use them in Q1 or Q2.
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

(define (snoc-helper x L)
  (cond [(empty? L) (list x)]
        [else (cons (first L) (snoc-helper x (rest L)))]))

(define (reverse L)
  (foldr snoc-helper '() L))

(define (M x) (x x))   ;; the M combinator


;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;
;; Q1 (Quiz 2, Q1)
;;
;; Write (snoc x lst), which returns a new list that is the same as lst, but
;; its last element is x. Assume lst is a list of 0 or more elements. Use only
;; basic Tiny Lisp functions and recursion (e.g. no folding).
;;
;;   (snoc 5 '())             => '(5)
;;   (snoc 'x '(a b))         => '(a b x)
;;   (snoc '(1 2) '(a b c))   => '(a b c (1 2))
;;   (snoc '(t) '(t))         => '(t (t))
;;
(define (snoc x lst)
  (cond [(empty? lst) (list x)]
        [else (cons (first lst) (snoc x (rest lst)))]))


;;
;; Q2 (Quiz 2, Q2)
;;
;; Using basic Tiny Lisp, write (take n lst), which returns a new list with
;; the first n elements of lst. If n is 0 or less, it returns the empty list.
;; If n is greater than the length of lst, all elements of lst are returned.
;;
;;   (take 3 '(a b c d))   => '(a b c)
;;   (take 3 '(a))         => '(a)
;;   (take -2 '(x y z))    => '()
;;   (take 0 '(x y))       => '()
;;
(define (take n lst)
  (cond [(or (<= n 0) (empty? lst)) '()]
        [else (cons (first lst) (take (- n 1) (rest lst)))]))


;;
;; Q3 (Quiz 2, Q3)
;;
;; (filter pred? L) returns a new list of the elements of L that satisfy
;; pred?. Implement it using foldr by filling in op and init:
;;
;;   (define (my-filter pred? L)
;;     (foldr op init L))
;;
;; (It's called my-filter here so it doesn't clash with the filter above.)
;;
;;   (my-filter even? '(1 2 3 4 6))   => '(2 4 6)
;;
(define (my-filter pred? L)
  (foldr (lambda (next acc)
           (cond [(pred? next) (cons next acc)]
                 [else acc]))
         '()
         L))


;;
;; Q4 (Quiz 2, Q4)
;;
;; Write (comp3 f g h), which returns the composition of f, g and h: h is
;; applied first, then g, then f. Assume f, g and h each take one argument.
;;
;;   ((comp3 first rest rest) '(a b c d))   => 'c
;;
(define (comp3 f g h)
  (lambda (x) (f (g (h x)))))


;;
;; Q5 (Quiz 2, Q5)
;;
;; Write (curry3 f), which returns the curried version of f. Assume f is a
;; non-curried function that takes three arguments.
;;
;;   (((curry3 list) 1) 2) 3)   => '(1 2 3)
;;
(define (curry3 f)
  (lambda (x)
    (lambda (y)
      (lambda (z)
        (f x y z)))))


;;
;; Q6 (Quiz 2, Q6)
;;
;; Define c-comp3, a curried version of comp3. Use curry3 and comp3 from
;; above to make the definition as short and simple as possible.
;;
;;   ((((c-comp3 first) rest) rest) '(a b c d))   => 'c
;;
(define c-comp3 (curry3 comp3))


;;
;; Q7 (Summer 2026 quiz, Q1)
;;
;; Write (almost-last lst), which returns the second-to-last top-level
;; element of lst. If lst has fewer than 2 elements, return the symbol 'none.
;; Use basic Tiny Lisp and recursion: no higher-order functions, no length.
;;
;;   (almost-last '())          => 'none
;;   (almost-last '(a))         => 'none
;;   (almost-last '(a b))       => 'a
;;   (almost-last '(a b c d))   => 'c
;;
(define (almost-last lst)
  (cond [(empty? lst) 'none]
        [(empty? (rest lst)) 'none]
        [(empty? (rest (rest lst))) (first lst)]
        [else (almost-last (rest lst))]))


;;
;; Q8 (Summer 2026 quiz, Q2)
;;
;; Write (drop-if pred? lst), which returns lst with every top-level element
;; that satisfies pred? removed. The body must be a SINGLE call to foldr.
;; Don't use filter.
;;
;;   (drop-if even? '(1 2 3 4 5))   => '(1 3 5)
;;
(define (drop-if pred? lst)
  (foldr (lambda (next acc)
           (cond [(pred? next) acc]
                 [else (cons next acc)]))
         '()
         lst))


;;
;; Q9 (Summer 2026 quiz, Q3): what does each expression evaluate to?
;;
;; Work each one out on paper, then replace 'todo with your answer, written
;; as a value: a number, #t or #f, a quoted symbol like 'a, or a quoted list
;; like '(1 2). The tests compare your answer with the real result.
;;
;; map, filter, foldr, length, reverse and M are defined at the top.
;;
;; a. ((first (rest (list rest first))) '(3 5 1 2))
;; b. (map (lambda (x) (cond [(list? x) x] [else (list x)]))
;;         '(a (b) c (d e)))
;; c. (map (lambda (x) (cons (length x) x))
;;         (map list '(a b c)))
;; d. (filter (lambda (x) (or (symbol? x) (number? x)))
;;            (list 1 2 'three 'four '(2 3)))
;; e. (reverse (map (lambda (x) (cons x (list x)))
;;                  (reverse '(a b c))))
;; f. (foldr (lambda (x y) y) 0 '(1 2 3 4))
;; g. (foldr equal? 3 '(3 3 3))
;; h. (M symbol?)
;; i. ((lambda (b) ((lambda (a) (- b a)) 5)) 1)
;;
(define q9a 3)
(define q9b '((a) (b) (c) (d e)))
(define q9c '((1 a) (1 b) (1 c)))
(define q9d '(1 2 three four))
(define q9e '((a a) (b b) (c c)))
(define q9f 0)
(define q9g #f)   ;; 3 == (3 == (3 == 3)) => 3 == (3 == #t) => 3 == #f => #f
(define q9h #f)   ;; (symbol? symbol?): symbol? is a function, not a symbol
(define q9i -4)


;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;
;; TESTS: don't change anything below this line
;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

(define (check expr actual expected)
  (cond [(equal? actual 'todo) (list 'TODO expr)]
        [(equal? actual expected) (list 'ok expr)]
        [else (list 'FAIL expr 'got actual 'expected expected)]))

;; Q1: snoc
(check '(snoc 5 '())               (snoc 5 '())               '(5))
(check '(snoc 'x '(a b))           (snoc 'x '(a b))           '(a b x))
(check '(snoc '(1 2) '(a b c))     (snoc '(1 2) '(a b c))     '(a b c (1 2)))
(check '(snoc '(t) '(t))           (snoc '(t) '(t))           '(t (t)))

;; Q2: take
(check '(take 3 '(a b c d))        (take 3 '(a b c d))        '(a b c))
(check '(take 3 '(a))              (take 3 '(a))              '(a))
(check '(take -2 '(x y z))         (take -2 '(x y z))         '())
(check '(take 0 '(x y))            (take 0 '(x y))            '())
(check '(take 2 '())               (take 2 '())               '())

;; Q3: my-filter
(check '(my-filter even? '(1 2 3 4 6))     (my-filter even? '(1 2 3 4 6))     '(2 4 6))
(check '(my-filter symbol? '(a 1 (b) c))   (my-filter symbol? '(a 1 (b) c))   '(a c))
(check '(my-filter odd? '())               (my-filter odd? '())               '())

;; Q4: comp3
(cond [(equal? (comp3 first first first) 'todo) (list 'TODO 'comp3)]
      [else
       (list (check '((comp3 first rest rest) '(a b c d))
                    ((comp3 first rest rest) '(a b c d)) 'c)
             (check '((comp3 list (lambda (x) (* 2 x)) (lambda (x) (+ x 1))) 4)
                    ((comp3 list (lambda (x) (* 2 x)) (lambda (x) (+ x 1))) 4) '(10)))])

;; Q5: curry3
(cond [(equal? (curry3 list) 'todo) (list 'TODO 'curry3)]
      [else
       (list (check '((((curry3 list) 1) 2) 3) ((((curry3 list) 1) 2) 3) '(1 2 3))
             (check '((((curry3 (lambda (a b c) (- a (* b c)))) 10) 2) 3)
                    ((((curry3 (lambda (a b c) (- a (* b c)))) 10) 2) 3) 4))])

;; Q6: c-comp3
(cond [(equal? c-comp3 'todo) (list 'TODO 'c-comp3)]
      [else
       (check '((((c-comp3 first) rest) rest) '(a b c d))
              ((((c-comp3 first) rest) rest) '(a b c d)) 'c)])

;; Q7: almost-last
(check '(almost-last '())          (almost-last '())          'none)
(check '(almost-last '(a))         (almost-last '(a))         'none)
(check '(almost-last '(a b))       (almost-last '(a b))       'a)
(check '(almost-last '(a b c))     (almost-last '(a b c))     'b)
(check '(almost-last '(a b c d))   (almost-last '(a b c d))   'c)
(check '(almost-last '((1) (2)))   (almost-last '((1) (2)))   '(1))

;; Q8: drop-if
(check '(drop-if even? '(1 2 3 4 5))       (drop-if even? '(1 2 3 4 5))       '(1 3 5))
(check '(drop-if symbol? '(a 1 (b) c 2))   (drop-if symbol? '(a 1 (b) c 2))   '(1 (b) 2))
(check '(drop-if odd? '())                 (drop-if odd? '())                 '())

;; Q9: your predictions
(check 'q9a q9a ((first (rest (list rest first))) '(3 5 1 2)))
(check 'q9b q9b (map (lambda (x) (cond [(list? x) x] [else (list x)])) '(a (b) c (d e))))
(check 'q9c q9c (map (lambda (x) (cons (length x) x)) (map list '(a b c))))
(check 'q9d q9d (filter (lambda (x) (or (symbol? x) (number? x))) (list 1 2 'three 'four '(2 3))))
(check 'q9e q9e (reverse (map (lambda (x) (cons x (list x))) (reverse '(a b c)))))
(check 'q9f q9f (foldr (lambda (x y) y) 0 '(1 2 3 4)))
(check 'q9g q9g (foldr equal? 3 '(3 3 3)))
(check 'q9h q9h (M symbol?))
(check 'q9i q9i ((lambda (b) ((lambda (a) (- b a)) 5)) 1))
