"""
CMPT 383 Python Problem Set: practice skeleton

Each question from Python_problemset.md is written as a comment, followed by
a stub to fill in. Written-answer questions have a comment block for your
answer. Each question has a few example calls at the bottom of its section
(commented out) that you can uncomment to try your code.

Run with:  python3 problemset_practice.py
"""

import time


# =============================================================================
# Question 1
#
# In your own words, explain to a beginning CMPT 120 student what a LIST
# COMPREHENSION is in Python. How is it related to mathematical set notation?
#
# Your answer:
# List comprehension is a one line way of putting a set on values into a list. Its a faster way to compute
# than a for loop.
# =============================================================================


# =============================================================================
# Question 2
#
# Write list comprehensions to do the following.
# =============================================================================

# (a) A list of all the numbers from 1 to 100 that are multiples of 5,
#     e.g. [5, 10, 15, ...].
q2a = [x for x in range(1, 101) if x % 5 == 0]

# (b) Remove from a given list all the strings of even length.
def q2b(lst):
    return [x for x in lst if len(x) % 2 != 0]

# (c) Remove from a given list all the 0s, ADD 1 to all negative numbers, and
#     SUBTRACT 1 from all positive numbers.
#     e.g. [0, 2, -2, 0, -3] becomes [1, -1, -2].
def q2c(lst):
    return [x+1 if x < 0 else x-1 for x in lst if x != 0]

# (d) A list of all 4-bit tuples,
#     e.g. [(0,0,0,0), (0,0,0,1), (0,0,1,0), ...].
q2d = [(a,b,c,d) for a in [0,1] for b in [0,1] for c in [0,1] for d in [0,1]]

# (e) Given three lists, generate all 3-tuples (a, b, c) where a is from the
#     first list, b from the second, c from the third, and a, b, and c are
#     all different.
def q2e(L1, L2, L3):
    return [(a,b,c) for a in L1 for b in L2 for c in L3]

# (f) A list of all integer solutions to a^2 + b^2 = c^2, where a, b, c are
#     integers between 1 and 100 and a < b < c. Write each solution as a
#     tuple (a, b, c). The list starts and ends with:
#     [(3, 4, 5), (5, 12, 13), (6, 8, 10), ..., (60, 80, 100), (65, 72, 97)]
q2f = [(a,b,c) for a in range(1,101) for b in range(1,101) for c in range(1,101) if a < b < c if (a*a + b*b == c*c)]

'''
print(q2a[:3], len(q2a))                       # [5, 10, 15] 20
print(q2b(['a', 'bb', 'ccc', 'dddd']))         # ['a', 'ccc']
print(q2c([0, 2, -2, 0, -3]))                  # [1, -1, -2]
print(q2d[:3], len(q2d))                       # [(0,0,0,0), (0,0,0,1), (0,0,1,0)] 16
print(q2e([1, 2], [2, 3], [1, 3]))
print(q2f[:3], q2f[-2:])'''


# =============================================================================
# Question 3
#
# In Python, what is the WALRUS OPERATOR? What is it used for? Give an
# example.
#
# Your answer: The walrus operator stores the value from a function call during declaration.
# score := getscore(n) would store the result of getscore(n) into score
#
# =============================================================================


# =============================================================================
# Question 4
# =============================================================================

# (a) Write my_zip2(A, B) that takes two lists, A and B, of the same size. It
#     returns a list of tuples just like zip.
def my_zip2(A, B):
    return [(A[i], B[i]) for i in range(len(A))]

# (b) Using my_zip2 and sum, show how to calculate the DOT PRODUCT of two
#     lists of numbers. Assume the lists are non-empty, only contain numbers,
#     and have the same length.
#     e.g. the dot product of [1, 2, 3] and [4, 5, 6] is 1*4 + 2*5 + 3*6 = 32.
def dot_product(A, B):
    return sum([(a*b) for a, b in my_zip2(A,B)])

# (c) Write my_zip(L1, L2, ..., Ln) that takes n >= 2 lists (all the same
#     size) and returns a list of tuples just like zip. If n is less than 2,
#     raise a ValueError.
def my_zip(*lists):
    if len(lists[0]) < 2: raise ValueError
    
    return [tuple(x[i] for x in lists) for i in range(len(lists[0]))]

# (d) Using my_zip, write add_lists(L1, L2, ..., Ln) that adds lists L1 to Ln
#     element-wise. You can assume they are all the same size (and
#     non-empty), and all lists of numbers.
#     e.g. add_lists([1, 2, 3], [4, 5, 6], [1, 1, 1]) should return [6, 8, 10].
def add_lists(*lists):
    pass  # TODO

# Try:
print(my_zip2([1, 2, 3], 'abc'))               # [(1, 'a'), (2, 'b'), (3, 'c')]
print(dot_product([1, 2, 3], [4, 5, 6]))       # 32
print(my_zip([1, 2], [3, 4], [5, 6]))          # [(1, 3, 5), (2, 4, 6)]
# print(add_lists([1, 2, 3], [4, 5, 6], [1, 1, 1]))   # [6, 8, 10]


# =============================================================================
# Question 5
#
# Write make_numbered_list(lst) that takes a list of strings and returns a
# string formatted as a numbered list:
#
#     result = make_numbered_list(['apple', 'banana', 'cherry'])
#     print(result)
#
# should print:
#
#     1. apple
#     2. banana
#     3. cherry
#
# Make a few variations, at least:
#   - one that uses a loop (and enumerate);
#   - one that uses list comprehensions (and enumerate);
#   - one whose body is as short as possible (a single return statement).
# =============================================================================

def make_numbered_list_loop(lst):
    pass  # TODO

def make_numbered_list_comp(lst):
    pass  # TODO

def make_numbered_list_short(lst):
    pass  # TODO

# Try:
# for f in (make_numbered_list_loop, make_numbered_list_comp, make_numbered_list_short):
#     print(f(['apple', 'banana', 'cherry']))


# =============================================================================
# Question 6
#
# Write get_max(lst) that uses enumerate to return the largest value in the
# list. Assume the list is non-empty and is either all numbers or all strings.
#
#   get_max([4, 8, 4, 1])            # 8
#   get_max(['soap', 'cat', 'dog'])  # 'soap'
# =============================================================================

def get_max(lst):
    pass  # TODO

# Try:
# print(get_max([4, 8, 4, 1]), get_max(['soap', 'cat', 'dog']))


# =============================================================================
# Question 7
#
# In your own words, explain Python's ITERATOR PROTOCOL. What are the methods
# required? What happens when there is no more data to iterate over?
#
# Your answer:
#
#
# =============================================================================


# =============================================================================
# Question 8
#
# Using the ITERATOR PROTOCOL, write an iterator class that iterates over the
# letters of a given string in REVERSE order.
#
#   for c in My_reversed('cat'):
#       print(c)
#
# should output:  t, a, c  (each on its own line)
# =============================================================================

class My_reversed:
    def __init__(self, s):
        pass  # TODO

    def __iter__(self):
        pass  # TODO

    def __next__(self):
        pass  # TODO

# Try:
# for c in My_reversed('cat'):
#     print(c)


# =============================================================================
# Question 9
#
# In your own words, explain to another programmer what it means that Python
# strings are ITERABLE but not ITERATORS.
#
# Your answer:
#
#
# =============================================================================


# =============================================================================
# Question 10
#
# Using the ITERATOR PROTOCOL, write your own class version of enumerate
# called My_enumerate that works with lists.
#
#   for i, v in My_enumerate(['a', 'b', 'c']):
#       print(i, v)
#
# should output:
#   0 a
#   1 b
#   2 c
# =============================================================================

class My_enumerate:
    def __init__(self, lst):
        pass  # TODO

    def __iter__(self):
        pass  # TODO

    def __next__(self):
        pass  # TODO

# Try:
# for i, v in My_enumerate(['a', 'b', 'c']):
#     print(i, v)


# =============================================================================
# Question 11
#
# Write GENERATOR FUNCTIONS (using yield) that are your own versions of
# these built-in functions:
#
#   my_range_gen(a, b)  works the same as range(a, b): it generates
#                       a, a + 1, a + 2, ..., b - 1.
#
#   my_zip2_gen(A, B)   works the same as zip(A, B): it generates the pairs
#                       of elements from A and B. You can assume A and B are
#                       lists of the same length, and there are only two lists.
# =============================================================================

def my_range_gen(a, b):
    pass  # TODO

def my_zip2_gen(A, B):
    pass  # TODO

# Try:
# print(list(my_range_gen(2, 6)))                # [2, 3, 4, 5]
# print(list(my_zip2_gen([1, 2, 3], 'abc')))     # [(1, 'a'), (2, 'b'), (3, 'c')]


# =============================================================================
# Question 12
#
# Write a generator function (using yield) longer_than_gen(n, lst) that
# generates all the strings in lst that are longer than n.
#
#   pets = ['cat', 'hamster', 'dog', 'bird']
#   for s in longer_than_gen(3, pets):
#       print(s)
#
# should print:
#   hamster
#   bird
# =============================================================================

def longer_than_gen(n, lst):
    pass  # TODO

# Try:
# for s in longer_than_gen(3, ['cat', 'hamster', 'dog', 'bird']):
#     print(s)


# =============================================================================
# Question 13
#
# Write a generator function (using yield) lines_of_file_gen(filename) that
# generates the line number and the line of a text file one at a time.
#
# Suppose the file joke.txt contains:
#
#   Who's there?
#   A broken pencil.
#   A broken pencil who?
#   Never mind. It's pointless.
#
# Then:
#
#   for i, line in lines_of_file_gen('joke.txt'):
#       print(f'{i + 1}: {line}')
#
# should print:
#   1: Who's there?
#   2: A broken pencil.
#   3: A broken pencil who?
#   4: Never mind. It's pointless.
#
# (To try it, create joke.txt next to this file with the text above.)
# =============================================================================

def lines_of_file_gen(filename):
    pass  # TODO

# Try:
# for i, line in lines_of_file_gen('joke.txt'):
#     print(f'{i + 1}: {line}')


# =============================================================================
# Question 14
#
# Write make_bounds_checker(min, max) that returns a CLOSURE that checks if a
# given value is >= min and <= max.
#
#   good_score = make_bounds_checker(0, 100)
#   print(good_score(50))    # True
#   print(good_score(101))   # False
#
#   is_teen = make_bounds_checker(13, 19)
#   print(is_teen(15))       # True
#   print(is_teen(12))       # False
#   print(is_teen(20))       # False
# =============================================================================

def make_bounds_checker(min, max):
    pass  # TODO

# Try:
# good_score = make_bounds_checker(0, 100)
# print(good_score(50), good_score(101))
# is_teen = make_bounds_checker(13, 19)
# print(is_teen(15), is_teen(12), is_teen(20))


# =============================================================================
# Question 15
#
# In your own words, explain to another programmer what a Python DECORATOR
# is. Give an example of how to use one.
#
# Your answer:
#
#
# =============================================================================


# =============================================================================
# Question 16
#
# Write a decorator always_return_str that ensures a function always returns
# its result as a string.
#
#   @always_return_str
#   def f(n):
#       if n == 1:
#           return 'one'
#       elif n == 2:
#           return 2
#       elif n == 3:
#           return [1, 2, 3]
#       else:
#           return ''
#
#   print(f(1), isinstance(f(1), str))
#   print(f(2), isinstance(f(2), str))
#   print(f(3), isinstance(f(3), str))
#   print(f(4), isinstance(f(4), str))
#
# prints:
#   one True
#   2 True
#   [1, 2, 3] True
#    True
# =============================================================================

def always_return_str(fn):
    pass  # TODO

# Try:
# @always_return_str
# def f(n):
#     if n == 1:
#         return 'one'
#     elif n == 2:
#         return 2
#     elif n == 3:
#         return [1, 2, 3]
#     else:
#         return ''
#
# for n in (1, 2, 3, 4):
#     print(f(n), isinstance(f(n), str))


# =============================================================================
# Question 17   (context managers: beyond the final exam scope, but fun)
#
# Write a context manager called LoggedTimer that measures the time taken to
# run a block of code and logs the results in a file:
#
#   with LoggedTimer('timer.log') as t:
#       t.log("Starting sleep ...   ")
#       time.sleep(1)
#       t.log("Done sleeping!")
#
#   print('Done!')
#
# When run, this is printed on the console:
#   Logged to timer.log
#   Done!
#
# The file timer.log contains:
#   Started at 3817326.148478291
#   Starting sleep ...
#   Done sleeping!
#   Stopped at 3817327.1535275
#   Elapsed: 1.005 seconds
#
# In the context manager, use the __init__ method to store the filename.
# =============================================================================

class LoggedTimer:
    def __init__(self, filename):
        pass  # TODO

    def __enter__(self):
        pass  # TODO

    def __exit__(self, exc_type, exc_value, traceback):
        pass  # TODO

    def log(self, message):
        pass  # TODO

# Try:
# with LoggedTimer('timer.log') as t:
#     t.log("Starting sleep ...   ")
#     time.sleep(1)
#     t.log("Done sleeping!")
# print('Done!')


# =============================================================================
# Question 18   (uses match: beyond the final exam scope)
#
# Write classify_grade(score) that uses the match statement to return a
# string grade for the given score. Assume score is an integer from 0 to 100.
#
#   A for scores 90 or higher
#   B for scores 80 to 89
#   C for scores 70 to 79
#   D for scores 50 to 69
#   F for scores 0 to 49
#
#   print(classify_grade(95))   # A
#   print(classify_grade(80))   # B
#   print(classify_grade(79))   # C
#   print(classify_grade(62))   # D
#   print(classify_grade(48))   # F
# =============================================================================

def classify_grade(score):
    pass  # TODO

# Try:
# for s in (95, 80, 79, 62, 48):
#     print(classify_grade(s))


# =============================================================================
# Question 19   (uses match: beyond the final exam scope)
#
# Write calculate_area(shape) that uses match to calculate and RETURN (not
# print!) the area of a given shape. shape is a tuple whose first element is
# the shape type and the remaining elements are the shape's parameters:
#
#   circle with radius r
#   rectangle with width w and height h
#   triangle with base b and height h
#   square with side length s
#
#   print(calculate_area(("circle", 5)))        # 78.539...
#   print(calculate_area(("rectangle", 4, 6)))  # 24
#   print(calculate_area(("triangle", 3, 8)))   # 12.0
#   print(calculate_area(("square", 7)))        # 49
#   print(calculate_area(("hexagon", 4)))       # Unknown shape
# =============================================================================

def calculate_area(shape):
    pass  # TODO

# Try:
# for sh in (("circle", 5), ("rectangle", 4, 6), ("triangle", 3, 8),
#            ("square", 7), ("hexagon", 4)):
#     print(calculate_area(sh))


if __name__ == '__main__':
    print('Uncomment the "Try" lines under each question to test your code.')
