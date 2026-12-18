# Quiz-style practice skeletons

Code-writing practice built from the real quizzes in `../../quizzes/`. Each
language has two practice tests:

- **A**: the code-writing questions from the real quiz, word for word, plus a
  few extra questions at the same level.
- **B**: a new question for each question in A. Each one has the same shape
  and difficulty but asks for a different function, so you can practise
  without remembering the answer.

Each file has the questions, stubs to fill in, and tests that check your
answers. Filled-in versions are in `solutions/`.

| Test | Based on | Questions | Run with (from the file's folder) |
|---|---|---|---|
| `python/quiz1a.py` | Quiz 1 (Python), Fall 2026 | comprehension, `zip`, iterator protocol, generator, closure, decorator | `python3 quiz1a.py` |
| `python/quiz1b.py` | new, same style | same topics | `python3 quiz1b.py` |
| `lisp/quiz2a.rkt` | Quiz 2 (Racket), Fall 2026, and the Summer 2026 Racket quiz | recursion, `foldr`, composition, currying, "what does it evaluate to" | DrRacket Run, or `racket quiz2a.rkt` |
| `lisp/quiz2b.rkt` | new, same style | same topics | DrRacket Run, or `racket quiz2b.rkt` |
| `haskell/Quiz3A.hs` | Quiz 3 (Haskell), Fall 2026 | type signatures, recursion, `Maybe`, `foldr`, `fmap` | `runghc Quiz3A.hs` |
| `haskell/Quiz3B.hs` | new, same style | same topics | `runghc Quiz3B.hs` |

## How to use

1. Do a test on paper first: 30 minutes, no notes, the way the quizzes are
   run.
2. Type your answers into the stubs and run the file.
3. Fix anything that fails, then compare your code with `solutions/` to check
   the rules the tests can't check.

## Notes

- **The tests check what your code returns, not the rules.** They can't tell
  whether you used "a single `return`", "a single call to `foldr`", "no
  `length`", "no pattern matching", and so on. Check those yourself.
- **Output.** Python and Haskell print `ok`, `FAIL` (with what you got), or
  `TODO`. Tiny Lisp prints `'(ok ...)`, `'(TODO ...)` or
  `'(FAIL ... got ... expected ...)`. In Tiny Lisp an error stops the run at
  that test; put `'todo` back to skip it.
- **Tiny Lisp "what does it evaluate to" (Q9).** Write each answer as a value,
  e.g. `(define q9b '((a) (b)))`. The tests compare it with the real result.
  The Summer 2026 questions used `if`, `fold-right`, `reverse`, and `apply`;
  they've been rewritten in Tiny Lisp, and two that couldn't be (`apply` and
  the curried `+c`) were left out.
- **Haskell type signatures.** Where a question asks for the most general
  signature, the tests use your function at several types (e.g. `insert` on
  `Int`, `Char` and `Double`). If your signature is too specific, the file
  won't compile, and GHC's error points at the test that needs the more
  general type.
- **Left out on purpose:** the written questions and the "most general type
  signature" table from Quiz 3. The practice tests in `../practice_tests/`
  have plenty of those.
- Every solution was run and passes all tests (Python 3.13, Racket 9.3 with
  `tiny-lisp`, GHC via `runghc`).
