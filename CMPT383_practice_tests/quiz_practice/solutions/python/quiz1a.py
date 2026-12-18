"""
CMPT 383 Quiz Practice 1A (Python): questions from Quiz 1, Fall 2026
30 minutes on paper. Questions 1, 2 and 4 are taken word for word from the
real quiz. Question 3 was a written question on the quiz; here you write the
code for it. Questions 5 and 6 are extra closure and decorator questions at
the same level.

How to use:
  - Do the questions on paper first, timed (30 min), no notes.
  - Then type your answers into the TODOs below and run:

        python3 quiz1a.py

  - Each test prints "ok", "FAIL" (with what you got), or "TODO" (not done yet).
  - The tests only check what your code returns. They can't check the rules
    in a question ("single return", "must use zip", ...): check those yourself.
  - Don't change anything below the TESTS line.
"""


# ---------------------------------------------------------------------------
# Q1 (Quiz 1, Q1)
#
# Write a list comprehension that evaluates to a list of all bit-sequences of
# length 4. It should contain just the 16 different 4-bit sequences as tuples
# of ints. The order of the tuples in the list doesn't matter.
#
#   [(0, 0, 0, 0), (0, 0, 0, 1), ...]
# ---------------------------------------------------------------------------

Q1 = [(a, b, c, d) for a in [0, 1]
                   for b in [0, 1]
                   for c in [0, 1]
                   for d in [0, 1]]


# ---------------------------------------------------------------------------
# Q2 (Quiz 1, Q2)
#
# Write transpose(matrix) that uses zip and a list comprehension to return
# the transpose of the given matrix. Assume the matrix is a list of lists and
# each inner list is the same length. The function body must be a SINGLE
# return statement.
#
#   table = [[1, 2, 3], [4, 5, 6]]
#   transpose(table)   # [[1, 4], [2, 5], [3, 6]]
# ---------------------------------------------------------------------------

def transpose(matrix):
    return [list(row) for row in zip(*matrix)]


# ---------------------------------------------------------------------------
# Q3 (Quiz 1, Q3, as code)
#
# The quiz asked: "What is Python's iterator protocol?" Answer it here in
# code. Write a class EnumerateRev(lst) that follows the iterator protocol
# (__iter__ and __next__, raising StopIteration at the end). It iterates over
# the elements of lst in reverse order, each paired with its index:
#
#   for value in EnumerateRev(["cup", "bar", "hat", "bag"]):
#       print(value)
#
#   ('bag', 3)
#   ('hat', 2)
#   ('bar', 1)
#   ('cup', 0)
#
# Written answer (fill this in too): an object is an iterator when ...
#
#   TODO
# ---------------------------------------------------------------------------

class EnumerateRev:
    # An object is an iterator if it has __iter__ (returning itself) and
    # __next__ (returning the next value), and __next__ raises StopIteration
    # when there are no more values.
    def __init__(self, lst):
        self.lst = lst
        self.i = len(lst) - 1

    def __iter__(self):
        return self

    def __next__(self):
        if self.i < 0:
            raise StopIteration
        result = (self.lst[self.i], self.i)
        self.i -= 1
        return result


# ---------------------------------------------------------------------------
# Q4 (Quiz 1, Q4)
#
# Write a GENERATOR enumerate_rev(lst) that takes a list lst and returns an
# iterator over the elements of lst in reverse order, as shown. Get the
# index values exactly right: being off by 1 or more loses marks.
#
#   lst = ["cup", "bar", "hat", "bag"]
#   for value in enumerate_rev(lst):
#       print(value)
#
#   ('bag', 3)
#   ('hat', 2)
#   ('bar', 1)
#   ('cup', 0)
# ---------------------------------------------------------------------------

def enumerate_rev(lst):
    n = len(lst)
    for i in range(n):
        yield lst[n - i - 1], n - i - 1


# ---------------------------------------------------------------------------
# Q5 (extra: closures)
#
# make_counter(start, step) returns a CLOSURE. The first call returns start,
# and each call after that returns step more than the call before. No global
# variables, lists, or classes. Two counters must not share state.
#
#   c = make_counter(10, 5)
#   c()   # 10
#   c()   # 15
#   c()   # 20
# ---------------------------------------------------------------------------

def make_counter(start, step):
    current = start - step

    def counter():
        nonlocal current
        current += step
        return current

    return counter


# ---------------------------------------------------------------------------
# Q6 (extra: decorators)
#
# Write a decorator count_calls that works on ANY function, whatever
# parameters it has. The decorated function returns the same result as the
# original, and also keeps a count of how many times it has been called in an
# attribute named calls.
#
#   @count_calls
#   def add(a, b=0):
#       return a + b
#
#   add(1, 2)     # 3
#   add(5, b=1)   # 6
#   add.calls     # 2
# ---------------------------------------------------------------------------

def count_calls(f):
    def wrapper(*args, **kwargs):
        wrapper.calls += 1
        return f(*args, **kwargs)

    wrapper.calls = 0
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


def _counter_calls(start, step, n):
    c = make_counter(start, step)
    return [c() for _ in range(n)]


def _two_counters():
    a, b = make_counter(0, 1), make_counter(100, -10)
    a()
    b()
    a()
    return (a(), b())


def _count_calls_tests():
    @count_calls
    def add(a, b=0):
        return a + b

    @count_calls
    def hello():
        return 'hi'

    results = [add(1, 2), add(5, b=1), add(a=3)]
    hello()
    return (results, add.calls, hello.calls)


_BITS = sorted((a, b, c, d) for a in (0, 1) for b in (0, 1)
               for c in (0, 1) for d in (0, 1))
_WORDS = ["cup", "bar", "hat", "bag"]
_WORDS_REV = [('bag', 3), ('hat', 2), ('bar', 1), ('cup', 0)]

print('--- Q1 ---')
check('Q1 is a list', lambda: type(_need(Q1)), list)
check('Q1 has 16 items', lambda: len(_need(Q1)), 16)
check('Q1 contents', lambda: sorted(_need(Q1)), _BITS)

print('--- Q2 ---')
check('transpose([[1, 2, 3], [4, 5, 6]])',
      lambda: transpose([[1, 2, 3], [4, 5, 6]]), [[1, 4], [2, 5], [3, 6]])
check('transpose([[1, 2], [3, 4], [5, 6]])',
      lambda: transpose([[1, 2], [3, 4], [5, 6]]), [[1, 3, 5], [2, 4, 6]])
check('transpose([[7]])', lambda: transpose([[7]]), [[7]])
check('transpose([[1, 2, 3]])', lambda: transpose([[1, 2, 3]]), [[1], [2], [3]])

print('--- Q3 ---')
check('EnumerateRev is an iterator', lambda: _is_iterator(EnumerateRev([1])), True)
check('list(EnumerateRev(words))', lambda: list(EnumerateRev(_WORDS)), _WORDS_REV)
check('list(EnumerateRev([]))', lambda: list(EnumerateRev([])), [])
check('list(EnumerateRev(["x"]))', lambda: list(EnumerateRev(["x"])), [('x', 0)])

print('--- Q4 ---')
check('enumerate_rev is a generator function', lambda: _is_gen(enumerate_rev, []), True)
check('list(enumerate_rev(words))', lambda: list(enumerate_rev(_WORDS)), _WORDS_REV)
check('list(enumerate_rev([]))', lambda: list(enumerate_rev([])), [])
check('list(enumerate_rev([7, 8]))', lambda: list(enumerate_rev([7, 8])), [(8, 1), (7, 0)])

print('--- Q5 ---')
check('make_counter(10, 5) called 3 times', lambda: _counter_calls(10, 5, 3), [10, 15, 20])
check('make_counter(0, -2) called 4 times', lambda: _counter_calls(0, -2, 4), [0, -2, -4, -6])
check('two counters are independent', _two_counters, (2, 90))

print('--- Q6 ---')
check('@count_calls results and counts', _count_calls_tests, ([3, 6, 3], 3, 1))

print()
print(f"{_counts['ok']} ok, {_counts['FAIL']} FAIL, {_counts['TODO']} TODO")
