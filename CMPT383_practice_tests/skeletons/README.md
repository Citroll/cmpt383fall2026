# Practice test skeletons

Starter files for the **code-writing** questions in the practice tests
(`../practice_tests/`). Each file has the question text, a stub to fill in,
and tests that check your answer.

Do each question on paper first, timed, the way you will in the exam. Then type
your answer into the stub and run the tests.

| Test | Questions | Files | Run with |
|---|---|---|---|
| 1 Python | D1 to D7 | `1_python/test1.py` | `python3 test1.py` |
| 2 Tiny Lisp | C1 to C6 | `2_lisp/test2.rkt` | DrRacket, Run |
| 3 Haskell | D1 to D6 | `3_haskell/Test3.hs` | `runghc Test3.hs` |
| 3 Haskell | D7 (QuickCheck) | `3_haskell/Test3Props.hs` | `runghc Test3Props.hs` |
| 4 Final | 5.1 to 5.3, 8a | `4_final/final.py` | `python3 final.py` |
| 4 Final | 6.1 to 6.3, 8b | `4_final/final.rkt` | DrRacket, Run |
| 4 Final | 7.1 to 7.5, 8c | `4_final/Final.hs` | `runghc Final.hs` |
| 4 Final | 7.5 property | `4_final/FinalProps.hs` | `runghc FinalProps.hs` |

Run each command from the folder the file is in.

## Notes

- **The tests check behaviour, not the rules.** They can't tell whether you
  used "a single `return`", "a single call to `foldr`", "point-free", "no
  `if`", and so on. Check those yourself against the answer key.
- **Output.** Python and Haskell print `ok`, `FAIL` (with what you got), or
  `TODO`. Tiny Lisp prints `'(ok ...)` or `'(FAIL ... got ... expected ...)`,
  the same as `racket/tiny_lisp_practice.rkt`. In Tiny Lisp an error stops the
  run at that test.
- **Keyboard input.** Questions that read from the keyboard (Haskell D6
  `sumInputs`, final 7.4 `guessLoop`) aren't tested automatically. Try them in
  `ghci`.
- **Written parts** (Haskell D5(b), D7(b)) have space for your answer in a
  comment. Tiny Lisp C4(b) has a `c4b-prediction` you fill in; it's checked
  against the real result.
- **QuickCheck.** The `*Props.hs` files need QuickCheck:
  `cabal install --lib QuickCheck`. To check that your properties catch bugs,
  `Test3Props.hs` has some broken versions of reverse to try them against.
- **Tiny Lisp** needs the `tiny-lisp` package installed in DrRacket (see
  `racket/tiny-lisp/README.md`). The files already include `map`, `filter`,
  `foldr`, `second`, `third`, `is-not?` and the other definitions the questions
  say you may use.
