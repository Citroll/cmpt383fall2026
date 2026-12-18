# CMPT 383 Fall 2026: Final Exam Practice Tests

Four practice tests, each with a separate answer key. They are based on the
course notes, problem sets, and the three Fall 2026 quizzes, and they follow
the final exam topic list:

- **Python:** everything up to and including generators, plus closures and the basic idea of decorators. No context managers or `match`.
- **Lisp:** lectures 1 to 7, up to and including symbolic processing and propositional logic. All code writing is in Tiny Lisp.
- **Haskell:** everything up to and including functors, plus do-blocks and QuickCheck. Type signatures appear throughout.

| # | Test | Time | Marks | Answer key |
|---|---|---|---|---|
| 1 | [Python](1_python_practice_test.md) | 80 min | 60 | [key](1_python_answer_key.md) |
| 2 | [Lisp (Tiny Lisp)](2_lisp_practice_test.md) | 80 min | 60 | [key](2_lisp_answer_key.md) |
| 3 | [Haskell](3_haskell_practice_test.md) | 80 min | 60 | [key](3_haskell_answer_key.md) |
| 4 | [Combined practice final](4_combined_final_practice_exam.md) | 3 hours | 125 | [key](4_combined_final_answer_key.md) |

The `pdf/` folder has a printable copy of each file, with blank space under
each question for writing answers (for example, on an iPad).

## How to use these

1. Do tests 1 to 3 first, one language at a time, under exam conditions (no notes, no computer, timed).
2. Mark your work with the answer key. Each key explains *why* the answer is right and lists common mistakes.
3. Re-read the notes for anything you missed, then sit test 4 as a full 3-hour mock final.

## About the questions

- The question styles match the quizzes: multiple choice, "what does this evaluate to" tables, "most general type signature" tables, and code writing.
- Most questions are at quiz difficulty. Some are a bit harder; the answer keys mark these **(harder)**.
- The combined final uses all new questions (none are repeated from tests 1 to 3). It also includes cross-language questions, such as closures in all three languages, and one problem solved three ways.
- Every answer in the keys was checked by running it: Python 3, Racket 8.10 with the course's `#lang tiny-lisp` package, and GHC 9.4.7 with QuickCheck.

These are unofficial practice materials, not the actual exam.
