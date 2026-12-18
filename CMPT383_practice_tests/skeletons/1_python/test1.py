"""
CMPT 383 Practice Test 1 (Python): Part D, Code Writing (30 marks)

How to use:
  - Do the question on paper first, under exam conditions.
  - Then type your answer into the matching TODO below and run:

        python3 test1.py

  - Each test prints "ok", "FAIL" (with what you got), or "TODO" (not done yet).
  - The tests check behaviour only. The style rules in each question
    ("single return", "must use zip", ...) are up to you to follow.
  - Don't change anything below the TESTS line.
"""


# ---------------------------------------------------------------------------
# D1 (4 marks)
#
# A SINGLE list comprehension that evaluates to a list of all tuples (x, y, z)
# of integers from 1 to 9 (inclusive) with x < y < z and x + y + z == 15.
# e.g. (1, 5, 9) and (4, 5, 6) are in the list. Order doesn't matter.
# ---------------------------------------------------------------------------

D1 = [(x,y,z) for x in range(1,10)
                    for y in range(1,10)
                    for z in range(1,10)
                    if ((x < y < z) and (x + y + z == 15))]


# TODO: replace None with your list comprehension


# ---------------------------------------------------------------------------
# D2 (4 marks)
#
# count_increases(lst) returns how many times an element of lst is strictly
# bigger than the element just before it. The body must be a SINGLE return
# statement, and it must use zip.
#
#   count_increases([1, 3, 2, 5, 5, 6])   # 3
#   count_increases([4, 3, 2])            # 0
#   count_increases([])                   # 0
# ---------------------------------------------------------------------------

def count_increases(lst):
    return sum([1 for x, y in zip(lst, lst[1:]) if x < y])

# ---------------------------------------------------------------------------
# D3 (5 marks)
#
# Using the ITERATOR PROTOCOL (__iter__ and __next__), write a class
# Skip(lst, k) that iterates over every k-th element of lst, starting at
# index 0. Assume k >= 1.
#
#   list(Skip(['a', 'b', 'c', 'd', 'e'], 2))   # ['a', 'c', 'e']
#   list(Skip([1, 2, 3, 4, 5, 6, 7], 3))       # [1, 4, 7]
#   list(Skip([], 2))                          # []
# ---------------------------------------------------------------------------

class Skip:
    def __init__(self, lst, k):
        self.lst = lst
        self.k = k
        self.index = 0

    def __iter__(self):
        return self
    
    def __next__(self):
        if (self.index >= len(self.lst)): #If index goes past length of list. StopIteration
            raise StopIteration
        
        x = self.lst[self.index] #Store current value at index
        self.index += self.k            #Increment by k to next index
        return x




# ---------------------------------------------------------------------------
# D4 (5 marks)
#
# A GENERATOR FUNCTION (using yield) chunks_gen(lst, n) that yields
# consecutive sub-lists of lst of length n. The last chunk is shorter if
# there aren't enough elements left. Assume n >= 1.
#
#   list(chunks_gen([1, 2, 3, 4, 5, 6, 7], 3))   # [[1, 2, 3], [4, 5, 6], [7]]
# ---------------------------------------------------------------------------

def chunks_gen(lst, n):
    for i in range(0, len(lst), n):
        yield lst[i:i+n]
        
        


# ---------------------------------------------------------------------------
# D5 (5 marks)
#
# A generator function collatz_gen(n) that yields the Collatz sequence
# starting at n, including n and the final 1. If n is even the next number
# is n // 2; if n is odd the next number is 3 * n + 1. Stop at 1.
# Assume n >= 1.
#
#   list(collatz_gen(6))   # [6, 3, 10, 5, 16, 8, 4, 2, 1]
#   list(collatz_gen(1))   # [1]
# ---------------------------------------------------------------------------

def collatz_gen(n):
    yield n
    while (n != 1):
        if (n % 2 == 0):
            n = n/2
        else:
            n = 3*n+1
        yield n
        

# ---------------------------------------------------------------------------
# D6 (4 marks)
#
# make_averager() returns a CLOSURE. Each time the closure is called with a
# number, it returns the average of all the numbers it has been called with
# so far. No global variables, lists, or classes.
#
#   avg = make_averager()
#   avg(10)   # 10.0
#   avg(20)   # 15.0
#   avg(0)    # 10.0
# ---------------------------------------------------------------------------

def make_averager():
    total = 0
    count = 0
    def average(x):
        nonlocal total, count
        total += x
        count += 1
        return total / count    
    return average


# ---------------------------------------------------------------------------
# D7 (3 marks)
#
# A decorator shout that works on ANY function returning a string, no matter
# what parameters it has. The decorated function returns the original result
# in upper case with a '!' on the end.
#
#   @shout
#   def greet(name):
#       return 'hello ' + name
#
#   @shout
#   def combine(a, b, sep=' '):
#       return a + sep + b
#
#   greet('bob')                        # 'HELLO BOB!'
#   combine('good', 'night', sep='-')   # 'GOOD-NIGHT!'
# ---------------------------------------------------------------------------

def shout(f):
    raise NotImplementedError  # TODO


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


def _averages(nums):
    avg = make_averager()
    return [avg(x) for x in nums]


def _two_averagers():
    a, b = make_averager(), make_averager()
    a(10)
    b(1)
    a(30)
    return (a(20), b(3))


def _shout_tests():
    @shout
    def greet(name):
        return 'hello ' + name

    @shout
    def combine(a, b, sep=' '):
        return a + sep + b

    @shout
    def nothing():
        return 'quiet'

    return [greet('bob'), combine('good', 'night', sep='-'),
            combine('a', 'b'), nothing()]


print('--- D1 ---')
check('D1 is a list', lambda: type(_need(D1)), list)
check('D1 contents', lambda: sorted(_need(D1)),
      [(1, 5, 9), (1, 6, 8), (2, 4, 9), (2, 5, 8),
       (2, 6, 7), (3, 4, 8), (3, 5, 7), (4, 5, 6)])

print('--- D2 ---')
check('count_increases([1, 3, 2, 5, 5, 6])', lambda: count_increases([1, 3, 2, 5, 5, 6]), 3)
check('count_increases([4, 3, 2])', lambda: count_increases([4, 3, 2]), 0)
check('count_increases([])', lambda: count_increases([]), 0)
check('count_increases([7])', lambda: count_increases([7]), 0)
check('count_increases([1, 2, 3, 4])', lambda: count_increases([1, 2, 3, 4]), 3)

print('--- D3 ---')
check("list(Skip(['a','b','c','d','e'], 2))", lambda: list(Skip(['a', 'b', 'c', 'd', 'e'], 2)), ['a', 'c', 'e'])
check('list(Skip([1..7], 3))', lambda: list(Skip([1, 2, 3, 4, 5, 6, 7], 3)), [1, 4, 7])
check('list(Skip([], 2))', lambda: list(Skip([], 2)), [])
check('list(Skip([1, 2, 3], 1))', lambda: list(Skip([1, 2, 3], 1)), [1, 2, 3])
check('list(Skip([1, 2, 3], 5))', lambda: list(Skip([1, 2, 3], 5)), [1])
check('next(iter(Skip([9, 8], 1)))', lambda: next(iter(Skip([9, 8], 1))), 9)

print('--- D4 ---')
check('chunks_gen is a generator function', lambda: _is_gen(chunks_gen, [1], 1), True)
check('list(chunks_gen([1..7], 3))', lambda: list(chunks_gen([1, 2, 3, 4, 5, 6, 7], 3)), [[1, 2, 3], [4, 5, 6], [7]])
check('list(chunks_gen([1, 2, 3, 4], 2))', lambda: list(chunks_gen([1, 2, 3, 4], 2)), [[1, 2], [3, 4]])
check('list(chunks_gen([], 3))', lambda: list(chunks_gen([], 3)), [])
check('list(chunks_gen([1, 2], 5))', lambda: list(chunks_gen([1, 2], 5)), [[1, 2]])

print('--- D5 ---')
check('collatz_gen is a generator function', lambda: _is_gen(collatz_gen, 1), True)
check('list(collatz_gen(6))', lambda: list(collatz_gen(6)), [6, 3, 10, 5, 16, 8, 4, 2, 1])
check('list(collatz_gen(1))', lambda: list(collatz_gen(1)), [1])
check('list(collatz_gen(7))', lambda: list(collatz_gen(7)),
      [7, 22, 11, 34, 17, 52, 26, 13, 40, 20, 10, 5, 16, 8, 4, 2, 1])

print('--- D6 ---')
check('avg(10), avg(20), avg(0)', lambda: _averages([10, 20, 0]), [10.0, 15.0, 10.0])
check('two averagers are independent', _two_averagers, (20.0, 2.0))

print('--- D7 ---')
check('@shout tests', _shout_tests, ['HELLO BOB!', 'GOOD-NIGHT!', 'A B!', 'QUIET!'])

print()
print(f"{_counts['ok']} ok, {_counts['FAIL']} FAIL, {_counts['TODO']} TODO")
