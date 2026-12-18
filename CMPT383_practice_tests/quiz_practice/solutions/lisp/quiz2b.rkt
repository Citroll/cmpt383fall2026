#lang tiny-lisp

;;
;; CMPT 383 Quiz Practice 2B (Tiny Lisp): new questions in the style of the
;; Racket quizzes
;;
;; Each question is a twin of the same-numbered question in quiz2a.rkt: same
;; shape and difficulty, different function. Q1 to Q6 make a good 30-minute
;; quiz; Q7 to Q9 are extra.
;;
;; How to use:
;;
;; - Do the questions on paper first, timed, no notes.
;;
;; - Then replace each 'todo with your answer. Use only Tiny Lisp (no if,
;;   length, append, ...) plus the definitions given below, and follow the
;;   rules in each question (e.g. "recursion only", "a single call to foldr").
;;
;; - Click Run in DrRacket (or run `racket quiz2b.rkt`). Every test line at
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
;; Definitions from the notes. Q6 may use curry3, and Q9 uses the rest.
;; Don't use them in Q1 or Q2.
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

(define (curry3 f)
  (lambda (x) (lambda (y) (lambda (z) (f x y z)))))

(define (M x) (x x))   ;; the M combinator


;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;
;; Q1 (like snoc)
;;
;; Write (remove-last lst), which returns a new list that is the same as lst
;; but without its last element. If lst is empty, return '(). Use only basic
;; Tiny Lisp functions and recursion (no folding).
;;
;;   (remove-last '(a b c))     => '(a b)
;;   (remove-last '((1 2)))     => '()
;;   (remove-last '())          => '()
;;
(define (remove-last lst)
  (cond [(empty? lst) '()]
        [(empty? (rest lst)) '()]
        [else (cons (first lst) (remove-last (rest lst)))]))


;;
;; Q2 (like take)
;;
;; Using basic Tiny Lisp, write (drop n lst), which returns lst without its
;; first n elements. If n is 0 or less, return lst unchanged. If n is greater
;; than the length of lst, return '().
;;
;;   (drop 2 '(a b c d))   => '(c d)
;;   (drop 5 '(a b))       => '()
;;   (drop -1 '(x y))      => '(x y)
;;   (drop 0 '())          => '()
;;
(define (drop n lst)
  (cond [(or (<= n 0) (empty? lst)) lst]
        [else (drop (- n 1) (rest lst))]))


;;
;; Q3 (like filter with foldr)
;;
;; (map f L) returns a new list of f applied to each element of L. Implement
;; it with a SINGLE call to foldr:
;;
;;   (define (my-map f L)
;;     (foldr op init L))
;;
;;   (my-map (lambda (x) (* x x)) '(1 2 3))   => '(1 4 9)
;;
(define (my-map f L)
  (foldr (lambda (next acc) (cons (f next) acc))
         '()
         L))


;;
;; Q4 (like comp3)
;;
;; Write (pipe3 f g h), which returns a function that applies f first, then
;; g, then h. (The opposite order to comp3.) Assume f, g and h each take one
;; argument.
;;
;;   ((pipe3 rest rest first) '(a b c d))   => 'c
;;
(define (pipe3 f g h)
  (lambda (x) (h (g (f x)))))


;;
;; Q5 (like curry3)
;;
;; Write (uncurry3 f), the opposite of curry3. f is a curried function of
;; three arguments (it takes x and returns a function that takes y, and so
;; on). uncurry3 returns an ordinary function of three arguments.
;;
;;   (define c-list (lambda (x) (lambda (y) (lambda (z) (list x y z)))))
;;   ((uncurry3 c-list) 1 2 3)   => '(1 2 3)
;;
(define (uncurry3 f)
  (lambda (x y z) (((f x) y) z)))


;;
;; Q6 (like c-comp3)
;;
;; Define c-pipe3, a curried version of pipe3. Use curry3 (given at the top)
;; and pipe3 to make the definition as short and simple as possible.
;;
;;   ((((c-pipe3 rest) rest) first) '(a b c d))   => 'c
;;
(define c-pipe3 (curry3 pipe3))


;;
;; Q7 (like almost-last)
;;
;; Write (last-two lst), which returns a list of the last two top-level
;; elements of lst. If lst has fewer than 2 elements, return the symbol
;; 'none. Use basic Tiny Lisp and recursion: no higher-order functions, no
;; length.
;;
;;   (last-two '(a))           => 'none
;;   (last-two '(a b))         => '(a b)
;;   (last-two '(a b c d))     => '(c d)
;;
(define (last-two lst)
  (cond [(empty? lst) 'none]
        [(empty? (rest lst)) 'none]
        [(empty? (rest (rest lst))) lst]
        [else (last-two (rest lst))]))


;;
;; Q8 (like drop-if)
;;
;; Write (dup-if pred? lst), which returns lst with every top-level element
;; that satisfies pred? appearing twice in a row. The body must be a SINGLE
;; call to foldr.
;;
;;   (dup-if even? '(1 2 3 4))   => '(1 2 2 3 4 4)
;;
(define (dup-if pred? lst)
  (foldr (lambda (next acc)
           (cond [(pred? next) (cons next (cons next acc))]
                 [else (cons next acc)]))
         '()
         lst))


;;
;; Q9 (like the Summer 2026 quiz, Q3): what does each expression evaluate to?
;;
;; Work each one out on paper, then replace 'todo with your answer, written
;; as a value: a number, #t or #f, a quoted symbol like 'a, or a quoted list
;; like '(1 2). The tests compare your answer with the real result.
;;
;; map, filter, foldr, length and M are defined at the top.
;;
;; a. ((first (list rest first)) '(3 5 1 2))
;; b. (map (lambda (x) (cond [(symbol? x) (list x x)] [else x]))
;;         '(a 1 (b) c))
;; c. (map length '((a b) () (c (d e))))
;; d. (filter list? (list 1 '() 'a '(b c)))
;; e. (foldr cons '() '(1 2 3))
;; f. (foldr (lambda (x acc) (+ 1 acc)) 0 '(a (b c) d))
;; g. (foldr list 'end '(1 2))
;; h. ((lambda (f) (f (f 2))) (lambda (x) (* x x)))
;; i. (M (lambda (x) 5))
;;
(define q9a '(5 1 2))
(define q9b '((a a) 1 (b) (c c)))
(define q9c '(2 0 2))
(define q9d '(() (b c)))
(define q9e '(1 2 3))
(define q9f 3)
(define q9g '(1 (2 end)))   ;; (list 1 (list 2 'end))
(define q9h 16)             ;; (sq (sq 2))
(define q9i 5)              ;; ((lambda (x) 5) (lambda (x) 5))


;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;
;; TESTS: don't change anything below this line
;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

(define (check expr actual expected)
  (cond [(equal? actual 'todo) (list 'TODO expr)]
        [(equal? actual expected) (list 'ok expr)]
        [else (list 'FAIL expr 'got actual 'expected expected)]))

(define c-list (lambda (x) (lambda (y) (lambda (z) (list x y z)))))

;; Q1: remove-last
(check '(remove-last '(a b c))     (remove-last '(a b c))     '(a b))
(check '(remove-last '((1 2)))     (remove-last '((1 2)))     '())
(check '(remove-last '())          (remove-last '())          '())
(check '(remove-last '(a (b) c))   (remove-last '(a (b) c))   '(a (b)))

;; Q2: drop
(check '(drop 2 '(a b c d))        (drop 2 '(a b c d))        '(c d))
(check '(drop 5 '(a b))            (drop 5 '(a b))            '())
(check '(drop -1 '(x y))           (drop -1 '(x y))           '(x y))
(check '(drop 0 '())               (drop 0 '())               '())
(check '(drop 1 '((a b) c))        (drop 1 '((a b) c))        '(c))

;; Q3: my-map
(check '(my-map (lambda (x) (* x x)) '(1 2 3))   (my-map (lambda (x) (* x x)) '(1 2 3))   '(1 4 9))
(check '(my-map list '(a b))                     (my-map list '(a b))                     '((a) (b)))
(check '(my-map even? '())                       (my-map even? '())                       '())

;; Q4: pipe3
(cond [(equal? (pipe3 first first first) 'todo) (list 'TODO 'pipe3)]
      [else
       (list (check '((pipe3 rest rest first) '(a b c d))
                    ((pipe3 rest rest first) '(a b c d)) 'c)
             (check '((pipe3 list (lambda (x) (cons 0 x)) (lambda (x) (length x))) 4)
                    ((pipe3 list (lambda (x) (cons 0 x)) (lambda (x) (length x))) 4) 2))])

;; Q5: uncurry3
(cond [(equal? (uncurry3 c-list) 'todo) (list 'TODO 'uncurry3)]
      [else
       (list (check '((uncurry3 c-list) 1 2 3) ((uncurry3 c-list) 1 2 3) '(1 2 3))
             (check '((uncurry3 (curry3 -)) 10 2 3) ((uncurry3 (curry3 -)) 10 2 3) 5))])

;; Q6: c-pipe3
(cond [(equal? c-pipe3 'todo) (list 'TODO 'c-pipe3)]
      [else
       (check '((((c-pipe3 rest) rest) first) '(a b c d))
              ((((c-pipe3 rest) rest) first) '(a b c d)) 'c)])

;; Q7: last-two
(check '(last-two '())             (last-two '())             'none)
(check '(last-two '(a))            (last-two '(a))            'none)
(check '(last-two '(a b))          (last-two '(a b))          '(a b))
(check '(last-two '(a b c d))      (last-two '(a b c d))      '(c d))
(check '(last-two '(1 (2) (3 4)))  (last-two '(1 (2) (3 4)))  '((2) (3 4)))

;; Q8: dup-if
(check '(dup-if even? '(1 2 3 4))      (dup-if even? '(1 2 3 4))      '(1 2 2 3 4 4))
(check '(dup-if symbol? '(a (b) 1))    (dup-if symbol? '(a (b) 1))    '(a a (b) 1))
(check '(dup-if odd? '())              (dup-if odd? '())              '())

;; Q9: your predictions
(check 'q9a q9a ((first (list rest first)) '(3 5 1 2)))
(check 'q9b q9b (map (lambda (x) (cond [(symbol? x) (list x x)] [else x])) '(a 1 (b) c)))
(check 'q9c q9c (map length '((a b) () (c (d e)))))
(check 'q9d q9d (filter list? (list 1 '() 'a '(b c))))
(check 'q9e q9e (foldr cons '() '(1 2 3)))
(check 'q9f q9f (foldr (lambda (x acc) (+ 1 acc)) 0 '(a (b c) d)))
(check 'q9g q9g (foldr list 'end '(1 2)))
(check 'q9h q9h ((lambda (f) (f (f 2))) (lambda (x) (* x x))))
(check 'q9i q9i (M (lambda (x) 5)))
