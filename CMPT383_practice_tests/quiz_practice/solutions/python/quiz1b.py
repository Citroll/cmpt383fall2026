"""
CMPT 383 Quiz Practice 1B (Python): new questions in the style of Quiz 1
30 minutes on paper. Each question matches one from Quiz 1 (Fall 2026) in
shape and difficulty, but asks for something different. Questions 5 and 6
cover closures and decorators, which are on the final but weren't on the
quiz.

How to use:
  - Do the questions on paper first, timed (30 min), no notes.
  - Then type your answers into the TODOs below and run:

        python3 quiz1b.py

  - Each test prints "ok", "FAIL" (with what you got), or "TODO" (not done yet).
  - The tests only check what your code returns. They can't check the rules
    in a question ("single return", "must use zip", ...): check those yourself.
  - Don't change anything below the TESTS line.
"""


# ---------------------------------------------------------------------------
# Q1 (like Quiz 1, Q1)
#
# Write a SINGLE list comprehension that evaluates to a list of all
# 3-character strings made from the letters 'x', 'y' and 'z' in which no
# letter appears twice. There are 6 of them. Order doesn't matter.
#
#   ['xyz', 'xzy', 'yxz', ...]
# ---------------------------------------------------------------------------

Q1 = [a + b + c for a in 'xyz'
                for b in 'xyz'
                for c in 'xyz'
                if a != b and b != c and a != c]


# ---------------------------------------------------------------------------
# Q2 (like Quiz 1, Q2)
#
# Write column_sums(matrix) that uses zip and a list comprehension to return
# a list holding the sum of each column of matrix. Assume matrix is a
# non-empty list of lists, all the same length. The function body must be a
# SINGLE return statement.
#
#   column_sums([[1, 2, 3], [4, 5, 6]])   # [5, 7, 9]
#   column_sums([[1], [2], [3]])          # [6]
# ---------------------------------------------------------------------------

def column_sums(matrix):
    return [sum(col) for col in zip(*matrix)]


# ---------------------------------------------------------------------------
# Q3 (like Quiz 1, Q3)
#
# Using the ITERATOR PROTOCOL (__iter__ and __next__), write a class
# Cycle(lst, times) that iterates over the elements of lst, start to end,
# `times` times in a row. Assume times >= 0.
#
#   list(Cycle(['a', 'b'], 3))   # ['a', 'b', 'a', 'b', 'a', 'b']
#   list(Cycle([1, 2, 3], 1))    # [1, 2, 3]
#   list(Cycle([1, 2, 3], 0))    # []
#   list(Cycle([], 5))           # []
# ---------------------------------------------------------------------------

class Cycle:
    def __init__(self, lst, times):
        self.lst = lst
        self.total = len(lst) * times
        self.i = 0

    def __iter__(self):
        return self

    def __next__(self):
        if self.i >= self.total:
            raise StopIteration
        result = self.lst[self.i % len(self.lst)]
        self.i += 1
        return result


# ---------------------------------------------------------------------------
# Q4 (like Quiz 1, Q4)
#
# Write a GENERATOR rev_pairs(lst) that yields each pair of neighbouring
# elements of lst, starting from the END of the list. Each pair is a tuple
# (later element, earlier element). Lists with fewer than 2 elements yield
# nothing.
#
#   for p in rev_pairs(['a', 'b', 'c', 'd']):
#       print(p)
#
#   ('d', 'c')
#   ('c', 'b')
#   ('b', 'a')
# ---------------------------------------------------------------------------

def rev_pairs(lst):
    for i in range(len(lst) - 1, 0, -1):
        yield lst[i], lst[i - 1]


# ---------------------------------------------------------------------------
# Q5 (closures)
#
# make_running_max() returns a CLOSURE. Each time the closure is called with
# a number, it returns the largest number it has been called with so far.
# No global variables, lists, or classes.
#
#   m = make_running_max()
#   m(3)    # 3
#   m(1)    # 3
#   m(7)    # 7
#   m(-2)   # 7
# ---------------------------------------------------------------------------

def make_running_max():
    best = None

    def running_max(x):
        nonlocal best
        if best is None or x > best:
            best = x
        return best

    return running_max


# ---------------------------------------------------------------------------
# Q6 (decorators)
#
# Write a decorator clamp that works on ANY function returning a number, no
# matter what parameters it has. The decorated function returns the original
# result, but anything below 0 becomes 0 and anything above 100 becomes 100.
#
#   @clamp
#   def score(base, bonus=0):
#       return base + bonus
#
#   score(50, bonus=10)   # 60
#   score(95, 20)         # 100
#   score(-5)             # 0
# ---------------------------------------------------------------------------

def clamp(f):
    def wrapper(*args, **kwargs):
        return min(max(f(*args, **kwargs), 0), 100)

    return wrapper


##############################################################################
#
# TESTS: don't change anything below this line
#
##############################################################################

import inspect

_counts = {'ok': 0, 'FAIL': 0, 'TODO': 0}


def _need(x):
    if x is None:
        raise NotImplementedError
    return x


def check(label, thunk, expected):
    try:
        actual = thunk()
    except NotImplementedError:
        status, msg = 'TODO', ''
    except Exception as e:
        status, msg = 'FAIL', f'raised {type(e).__name__}: {e}'
    else:
        if actual == expected:
            status, msg = 'ok', ''
        else:
            status, msg = 'FAIL', f'got {actual!r}, expected {expected!r}'
    _counts[status] += 1
    print(f'{status:<5} {label}' + (f'\n        {msg}' if msg else ''))


def _is_gen(f, *args):
    f(*args)  # a stub raises NotImplementedError here
    return inspect.isgeneratorfunction(f)


def _is_iterator(obj):
    return iter(obj) is obj and hasattr(obj, '__next__')


def _running(nums):
    m = make_running_max()
    return [m(x) for x in nums]


def _two_maxes():
    a, b = make_running_max(), make_running_max()
    a(10)
    b(1)
    return (a(5), b(2))


def _clamp_tests():
    @clamp
    def score(base, bonus=0):
        return base + bonus

    @clamp
    def fifty():
        return 50

    @clamp
    def scale(x, *, factor):
        return x * factor

    return [score(50, bonus=10), score(95, 20), score(-5), fifty(),
            scale(3, factor=40), scale(0.5, factor=3)]


print('--- Q1 ---')
check('Q1 is a list', lambda: type(_need(Q1)), list)
check('Q1 contents', lambda: sorted(_need(Q1)),
      ['xyz', 'xzy', 'yxz', 'yzx', 'zxy', 'zyx'])

print('--- Q2 ---')
check('column_sums([[1, 2, 3], [4, 5, 6]])',
      lambda: column_sums([[1, 2, 3], [4, 5, 6]]), [5, 7, 9])
check('column_sums([[1], [2], [3]])', lambda: column_sums([[1], [2], [3]]), [6])
check('column_sums([[1, -1], [2, -2], [0, 10]])',
      lambda: column_sums([[1, -1], [2, -2], [0, 10]]), [3, 7])

print('--- Q3 ---')
check('Cycle is an iterator', lambda: _is_iterator(Cycle([1], 1)), True)
check("list(Cycle(['a', 'b'], 3))", lambda: list(Cycle(['a', 'b'], 3)),
      ['a', 'b', 'a', 'b', 'a', 'b'])
check('list(Cycle([1, 2, 3], 1))', lambda: list(Cycle([1, 2, 3], 1)), [1, 2, 3])
check('list(Cycle([1, 2, 3], 0))', lambda: list(Cycle([1, 2, 3], 0)), [])
check('list(Cycle([], 5))', lambda: list(Cycle([], 5)), [])

print('--- Q4 ---')
check('rev_pairs is a generator function', lambda: _is_gen(rev_pairs, []), True)
check("list(rev_pairs(['a', 'b', 'c', 'd']))",
      lambda: list(rev_pairs(['a', 'b', 'c', 'd'])),
      [('d', 'c'), ('c', 'b'), ('b', 'a')])
check('list(rev_pairs([1, 2]))', lambda: list(rev_pairs([1, 2])), [(2, 1)])
check('list(rev_pairs([1]))', lambda: list(rev_pairs([1])), [])
check('list(rev_pairs([]))', lambda: list(rev_pairs([])), [])

print('--- Q5 ---')
check('m(3), m(1), m(7), m(-2)', lambda: _running([3, 1, 7, -2]), [3, 3, 7, 7])
check('all negative', lambda: _running([-5, -9, -1]), [-5, -5, -1])
check('two closures are independent', _two_maxes, (10, 2))

print('--- Q6 ---')
check('@clamp tests', _clamp_tests, [60, 100, 0, 50, 100, 1.5])

print()
print(f"{_counts['ok']} ok, {_counts['FAIL']} FAIL, {_counts['TODO']} TODO")
