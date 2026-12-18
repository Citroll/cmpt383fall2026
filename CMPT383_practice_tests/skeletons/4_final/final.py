"""
CMPT 383 Practice Final: Python code writing (Part 5, 14 marks, and Part 8a, 3 marks)

How to use:
  - Do the question on paper first, under exam conditions.
  - Then type your answer into the matching TODO below and run:

        python3 final.py

  - Each test prints "ok", "FAIL" (with what you got), or "TODO" (not done yet).
  - The tests check behaviour only. The style rules in each question
    ("single return", "use enumerate", ...) are up to you to follow.
  - Don't change anything below the TESTS line.
"""


# ---------------------------------------------------------------------------
# 5.1 (4 marks)
#
# zeros(grid): body is a SINGLE return statement, using a list comprehension
# and enumerate. grid is a list of lists of numbers. Return all (row, col)
# index pairs where the value is 0, in row-by-row order.
#
#   zeros([[1, 0, 2],
#          [0, 0, 3]])     # [(0, 1), (1, 0), (1, 1)]
#   zeros([])              # []
# ---------------------------------------------------------------------------

def zeros(grid):
    raise NotImplementedError  # TODO


# ---------------------------------------------------------------------------
# 5.2 (a) (3 marks)
#
# Using the ITERATOR PROTOCOL, a class Repeat(x, n) that yields x exactly
# n times.
#
#   list(Repeat('hi', 3))   # ['hi', 'hi', 'hi']
#   list(Repeat(7, 0))      # []
# ---------------------------------------------------------------------------

class Repeat:
    def __init__(self, x, n):
        pass  # TODO

    def __iter__(self):
        raise NotImplementedError  # TODO

    def __next__(self):
        raise NotImplementedError  # TODO


# ---------------------------------------------------------------------------
# 5.2 (b) (3 marks)
#
# A GENERATOR FUNCTION interleave_gen(a, b) that yields
# a[0], b[0], a[1], b[1], ...  Assume a and b have the same length.
#
#   list(interleave_gen([1, 2, 3], 'abc'))   # [1, 'a', 2, 'b', 3, 'c']
# ---------------------------------------------------------------------------

def interleave_gen(a, b):
    raise NotImplementedError  # TODO


# ---------------------------------------------------------------------------
# 5.3 (4 marks)
#
# make_stack() returns THREE closures push, pop, and size that all share the
# same stack. No classes or global variables.
#
#   push, pop, size = make_stack()
#   push(1); push(2); push(3)
#   print(pop(), size())   # 3 2
#   print(pop(), size())   # 2 1
# ---------------------------------------------------------------------------

def make_stack():
    raise NotImplementedError  # TODO


# ---------------------------------------------------------------------------
# 8 (a) (3 marks)
#
# above_average(lst): lst is a NON-EMPTY list of numbers. Return the elements
# strictly greater than the average of the list, in their original order.
#
#   above_average([1, 2, 3, 10])   # [10]   (the average is 4)
# ---------------------------------------------------------------------------

def above_average(lst):
    raise NotImplementedError  # TODO


##############################################################################
#
# TESTS: don't change anything below this line
#
##############################################################################

import inspect

_counts = {'ok': 0, 'FAIL': 0, 'TODO': 0}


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


def _stack_example():
    push, pop, size = make_stack()
    push(1)
    push(2)
    push(3)
    out = [(pop(), size())]
    out.append((pop(), size()))
    return out


def _two_stacks():
    push1, pop1, size1 = make_stack()
    push2, pop2, size2 = make_stack()
    push1('a')
    push1('b')
    push2('z')
    return (size1(), size2(), pop2(), size2(), pop1(), size1())


print('--- 5.1 ---')
check('zeros([[1, 0, 2], [0, 0, 3]])', lambda: zeros([[1, 0, 2], [0, 0, 3]]), [(0, 1), (1, 0), (1, 1)])
check('zeros([])', lambda: zeros([]), [])
check('zeros([[0]])', lambda: zeros([[0]]), [(0, 0)])
check('zeros([[1], [2]])', lambda: zeros([[1], [2]]), [])
check('zeros([[], [5, 0]])', lambda: zeros([[], [5, 0]]), [(1, 1)])

print('--- 5.2 (a) ---')
check("list(Repeat('hi', 3))", lambda: list(Repeat('hi', 3)), ['hi', 'hi', 'hi'])
check('list(Repeat(7, 0))', lambda: list(Repeat(7, 0)), [])
check('list(Repeat(None, 2))', lambda: list(Repeat(None, 2)), [None, None])
check('next(iter(Repeat(5, 1)))', lambda: next(iter(Repeat(5, 1))), 5)

print('--- 5.2 (b) ---')
check('interleave_gen is a generator function', lambda: _is_gen(interleave_gen, [], []), True)
check("list(interleave_gen([1, 2, 3], 'abc'))", lambda: list(interleave_gen([1, 2, 3], 'abc')), [1, 'a', 2, 'b', 3, 'c'])
check('list(interleave_gen([], []))', lambda: list(interleave_gen([], [])), [])

print('--- 5.3 ---')
check('push 1, 2, 3 then (pop, size) twice', _stack_example, [(3, 2), (2, 1)])
check('two stacks are independent', _two_stacks, (2, 1, 'z', 0, 'b', 1))

print('--- 8 (a) ---')
check('above_average([1, 2, 3, 10])', lambda: above_average([1, 2, 3, 10]), [10])
check('above_average([5])', lambda: above_average([5]), [])
check('above_average([2, 2, 2])', lambda: above_average([2, 2, 2]), [])
check('above_average([1, 2])', lambda: above_average([1, 2]), [2])
check('above_average([3, -1, 1])', lambda: above_average([3, -1, 1]), [3])

print()
print(f"{_counts['ok']} ok, {_counts['FAIL']} FAIL, {_counts['TODO']} TODO")
