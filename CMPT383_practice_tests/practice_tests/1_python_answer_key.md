# CMPT 383 Practice Test 1: Python, Answer Key

Every code answer here was run with Python 3 to check it. Questions marked
**(harder)** are a step above the semester quizzes.

---

## Part A: Multiple Choice

| Q | Answer | Why |
|---|---|---|
| A1 | **(b)** `[10, 20, 20, 40]` | Two `for` clauses act like nested loops: `x=1` gives `10, 20`, then `x=2` gives `20, 40`. |
| A2 | **(c)** | Iterators have both methods. A list is *iterable*: `iter(lst)` gives you a separate iterator object. Infinite iterators (like `Primes`) are fine. |
| A3 | **(c)** | A finished generator raises `StopIteration`, just like any other exhausted iterator. |
| A4 | **(a)** `10` | `*vals` unpacks the list, so the call is `f(2, 3, 4)`, which is `2*3 + 4`. |
| A5 | **(b)** | `zip` stops when the shortest argument runs out. |
| A6 | **(b)** | For example, `if (score := get_score(n)) % 5 != 0` saves `score` so it can be used again without calling the function twice. |
| A7 | **(c)** `UnboundLocalError` **(harder)** | `total += x` *assigns* to `total`, so Python treats `total` as a local variable of `add`, and that local is read before it has a value. The fix is `nonlocal total` inside `add`. |
| A8 | **(a)** `g = d(g)` | A decorator is a function that takes a function and returns a (usually wrapped) function, and the result is stored under the same name. |

---

## Part B: Code Reading

**B1.** `['k']`
`'apple'` (length 5) and `'fig'` (length 3) are odd lengths, and `''` is removed by the first `if`. Only `'kiwi'` is left, and its first character is `'k'`.

**B2.** `[(3, 8), (1, 9)]`
`zip(nums, nums[1:])` gives the adjacent pairs `(3,8), (8,1), (1,9), (9,4)`, and only those with `a < b` are kept.

**B3.** `[5, 7, 9]`
`zip(*m)` is `zip([1,2,3], [4,5,6])`, which gives the columns `(1,4), (2,5), (3,6)`.

**B4.** **(harder)**

```
created
start
1
middle
2
end
done
```

Calling `gen()` runs **none** of the body, so `'created'` comes first. Each `next` runs to the next `yield`. The `for`-loop resumes after `yield 2`, prints `'end'`, then the body finishes and raises `StopIteration`, so the loop body never runs and `'loop'` is never printed.

**B5.**

```
[3, 2, 1]
[]
```

`c` is an *iterator*, and the first `list(c)` uses it up. `__iter__` returns `self` (it does not reset anything), so the second `list(c)` gets no values.

**B6.** `3 2 3 1`
Each call to `make_counter()` makes a *separate* `n`. Before the `print`, `inc1`'s `n` is 2 and `inc2`'s `n` is 1. The arguments are evaluated left to right: `inc1()` gives 3, `inc2()` gives 2, `reset1()` returns the old value 3 and sets `n` back to 0, and `inc1()` gives 1.

**B7.** `[('tree', 4), ('cloud', 5)]`
The walrus saves `len(w)` in `n`, so `n` can be used in the result expression.

**B8.** `['p', 't', 'o']`
These are the characters at indices 0, 2, and 4 of `'python'`.

*Marking:* 2 marks for an exact answer. 1 mark if the structure is right but there is one small slip (for example, a missing bracket or a wrong quote type).

---

## Part C: Short Answer

**C1. (3 marks)** Sample answer:

- An **iterable** is any object with an `__iter__` method. Calling it (or calling `iter(obj)`) returns an iterator.
- An **iterator** is an object that has `__iter__` (which usually returns `self`) **and** `__next__`. `__next__` returns the next value, and raises `StopIteration` when there are no more values.
- A string is **iterable but not an iterator**: it has `__iter__` but no `__next__`.
- A `for`-loop first calls `__iter__` on the object to get an iterator. It then calls `__next__` again and again, giving each value to the loop variable, and stops when `StopIteration` is raised.

*Marking:* 1 mark for each correct definition, and 1 mark for the string plus `for`-loop part.

**C2. (3 marks)** Sample answer:

A decorator is a function that takes a function as input and returns a new function (usually a closure) that "wraps" the original one with extra behaviour, such as timing it, logging calls, or checking arguments. Decorators let you reuse that extra behaviour on many functions without changing the code of each one.

```python
def area(w, h):
    return w * h

area = log_calls(area)
```

*Marking:* 1 mark for what a decorator is, 1 mark for why you would use one, and 1 mark for `area = log_calls(area)`. (`area = log_calls(area)` must reuse the same name.)

---

## Part D: Code Writing

**D1. (4 marks)**

```python
[(x, y, z) for x in range(1, 10)
           for y in range(1, 10)
           for z in range(1, 10)
           if x < y < z and x + y + z == 15]
```

It evaluates to 8 tuples: `(1,5,9), (1,6,8), (2,4,9), (2,5,8), (2,6,7), (3,4,8), (3,5,7), (4,5,6)`.

A more efficient version, which also gets full marks, starts each loop past the one before it: `for y in range(x + 1, 10) for z in range(y + 1, 10)`.

*Marking:* 2 marks for the three `for` clauses with the correct ranges (`range(1, 10)`, not `range(1, 9)`), and 2 marks for the conditions.

**D2. (4 marks)**

```python
def count_increases(lst):
    return sum(1 for a, b in zip(lst, lst[1:]) if b > a)
```

Also correct: `return len([b for a, b in zip(lst, lst[1:]) if b > a])`. Note that `zip` handles the empty list and the one-element list correctly with no special cases.

**D3. (5 marks)**

```python
class Skip:
    def __init__(self, lst, k):
        self.lst = lst
        self.k = k
        self.index = 0

    def __iter__(self):
        return self

    def __next__(self):
        if self.index < len(self.lst):
            value = self.lst[self.index]
            self.index += self.k
            return value
        else:
            raise StopIteration
```

*Marking:* 1 mark for `__init__` storing the state, 1 mark for `__iter__` returning `self`, 2 marks for `__next__` returning the correct values, and 1 mark for raising `StopIteration` at the right time. A common mistake is to check the index *after* moving it forward, which returns the wrong element or causes an `IndexError`.

**D4. (5 marks)**

```python
def chunks_gen(lst, n):
    i = 0
    while i < len(lst):
        yield lst[i:i + n]
        i += n
```

Or, using `range` with a step:

```python
def chunks_gen(lst, n):
    for i in range(0, len(lst), n):
        yield lst[i:i + n]
```

Slicing past the end of a list is safe in Python, which is why the last chunk is shorter and needs no special case.

**D5. (5 marks)**

```python
def collatz_gen(n):
    while n != 1:
        yield n
        if n % 2 == 0:
            n = n // 2
        else:
            n = 3 * n + 1
    yield 1
```

*Marking:* deduct 1 mark if the final `1` is missing, and 1 mark if `/` is used instead of `//` (which gives floats such as `3.0`).

**D6. (4 marks)**

```python
def make_averager():
    total = 0
    count = 0
    def averager(x):
        nonlocal total, count
        total += x
        count += 1
        return total / count
    return averager
```

*Marking:* forgetting `nonlocal` costs 2 marks, because it causes the `UnboundLocalError` from question A7.

**D7. (3 marks)**

```python
def shout(f):
    def wrapper(*args, **kwargs):
        return f(*args, **kwargs).upper() + '!'
    return wrapper
```

*Marking:* 1 mark for returning a wrapper function, 1 mark for `*args, **kwargs` (which is needed because `combine` takes a keyword argument), and 1 mark for the correct return value.
