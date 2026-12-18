# CMPT 383 Practice Test 1: Python

**Fall 2026 final exam preparation**

| | |
|---|---|
| **Duration** | 80 minutes |
| **Total** | 60 marks |
| **Aids allowed** | Pencil or pen, and eraser. No notes, no papers, no books, no computers, no calculators, no cheat sheets. |
| **Coding questions** | Use complete and correct Python. Unless a question says otherwise, you may use any built-in function covered in lectures (e.g. `zip`, `enumerate`, `sum`, `len`, `range`, `list`, `next`, `iter`, `all`). |
| **Scope** | Everything in the Python notes up to and including generators, plus closures and the basic idea of decorators. No context managers, no `match`. |

| Part | Topic | Marks |
|---|---|---|
| A | Multiple choice | 8 |
| B | Code reading | 16 |
| C | Short answer | 6 |
| D | Code writing | 30 |
| | **Total** | **60** |

---

## Part A: Multiple Choice (8 marks, 1 mark each)

Circle the **one** best answer.

**A1.** What does this expression evaluate to?

```python
[x * y for x in [1, 2] for y in [10, 20]]
```

- (a) `[10, 40]`
- (b) `[10, 20, 20, 40]`
- (c) `[10, 20, 40]`
- (d) `[[10, 20], [20, 40]]`

**A2.** Which statement about Python iterables and iterators is true?

- (a) Every iterable is an iterator.
- (b) A list is an iterator, because you can use it in a `for`-loop.
- (c) An iterator has both `__iter__` and `__next__`; a list has `__iter__` but not `__next__`.
- (d) An iterator must eventually raise `StopIteration`, so infinite iterators are not allowed.

**A3.** What happens when `next` is called on a generator object whose function body has already finished running?

- (a) It returns `None`.
- (b) It starts again from the top of the generator function.
- (c) It raises `StopIteration`.
- (d) It returns the last value that was yielded.

**A4.** Given the code below, what is printed?

```python
def f(a, b, c):
    return a * b + c

vals = [2, 3, 4]
print(f(*vals))
```

- (a) `10`
- (b) `14`
- (c) `24`
- (d) An error is raised, because `f` is passed one argument instead of three.

**A5.** What does `list(zip('abc', [1, 2]))` evaluate to?

- (a) An error is raised, because the arguments have different lengths.
- (b) `[('a', 1), ('b', 2)]`
- (c) `[('a', 1), ('b', 2), ('c', None)]`
- (d) `[('a', 'b', 'c'), (1, 2)]`

**A6.** Which is the best description of the walrus operator `:=`?

- (a) It tests whether two values are equal and the same type.
- (b) It assigns a value to a variable *inside* an expression, and the expression evaluates to that value.
- (c) It declares a variable that cannot be changed later.
- (d) It is a shorter way of writing `nonlocal`.

**A7.** What happens when this code runs?

```python
def make_acc():
    total = 0
    def add(x):
        total += x
        return total
    return add

acc = make_acc()
print(acc(5))
```

- (a) `5` is printed.
- (b) `0` is printed.
- (c) An `UnboundLocalError` is raised.
- (d) `None` is printed.

**A8.** Writing `@d` on the line before `def g(): ...` is equivalent to which statement after `g` is defined?

- (a) `g = d(g)`
- (b) `d = g(d)`
- (c) `g = d()`
- (d) `g(d)`

---

## Part B: Code Reading (16 marks, 2 marks each)

For each piece of code, write **exactly** what is printed. If an error is raised, write "error" and the name of the error.

**B1.**

```python
print([s[0] for s in ['apple', '', 'kiwi', 'fig'] if s != '' if len(s) % 2 == 0])
```

<!-- space: 2cm -->

**B2.**

```python
nums = [3, 8, 1, 9, 4]
print([(a, b) for a, b in zip(nums, nums[1:]) if a < b])
```

<!-- space: 2cm -->

**B3.**

```python
m = [[1, 2, 3], [4, 5, 6]]
print([sum(col) for col in zip(*m)])
```

<!-- space: 2cm -->

**B4.** Write each printed line on its own line.

```python
def gen():
    print('start')
    yield 1
    print('middle')
    yield 2
    print('end')

g = gen()
print('created')
print(next(g))
print(next(g))
for x in g:
    print('loop', x)
print('done')
```

<!-- space: 5cm -->

**B5.**

```python
class Countdown:
    def __init__(self, n):
        self.n = n

    def __iter__(self):
        return self

    def __next__(self):
        if self.n <= 0:
            raise StopIteration
        self.n -= 1
        return self.n + 1

c = Countdown(3)
print(list(c))
print(list(c))
```

<!-- space: 3cm -->

**B6.**

```python
def make_counter():
    n = 0
    def inc():
        nonlocal n
        n += 1
        return n
    def reset():
        nonlocal n
        old = n
        n = 0
        return old
    return inc, reset

inc1, reset1 = make_counter()
inc2, reset2 = make_counter()
inc1()
inc1()
inc2()
print(inc1(), inc2(), reset1(), inc1())
```

<!-- space: 2cm -->

**B7.**

```python
words = ['tree', 'a', 'cloud', 'sky']
print([(w, n) for w in words if (n := len(w)) > 3])
```

<!-- space: 2cm -->

**B8.**

```python
def evens_gen(lst):
    for i, x in enumerate(lst):
        if i % 2 == 0:
            yield x

print(list(evens_gen('python')))
```

<!-- space: 2cm -->

---

## Part C: Short Answer (6 marks)

**C1. (3 marks)** Explain the difference between an **iterable** and an **iterator** in Python. Is a Python string an iterable, an iterator, or both? Explain what a `for`-loop does with the object it loops over.

<!-- space: 6cm -->

**C2. (3 marks)** In your own words, what is a **decorator**, and why might you want to use one? Suppose `log_calls` is a decorator. Rewrite the code below **without** using the `@` syntax.

```python
@log_calls
def area(w, h):
    return w * h
```

<!-- space: 6cm -->

---

## Part D: Code Writing (30 marks)

**D1. (4 marks)** Write a **single list comprehension** that evaluates to a list of all tuples `(x, y, z)` of integers from 1 to 9 (inclusive) such that `x < y < z` and `x + y + z == 15`. For example, `(1, 5, 9)` and `(4, 5, 6)` should be in the list. The order of the tuples doesn't matter.

<!-- space: 5cm -->

**D2. (4 marks)** Write a function `count_increases(lst)` that returns how many times an element of `lst` is **strictly bigger** than the element just before it. The body of the function must be a **single `return` statement**, and it must use `zip`.

```python
count_increases([1, 3, 2, 5, 5, 6])   # 3 (1->3, 2->5, 5->6)
count_increases([4, 3, 2])            # 0
count_increases([])                   # 0
```

<!-- space: 5cm -->

**D3. (5 marks)** Using the **iterator protocol** (i.e. a class with `__iter__` and `__next__`), write a class `Skip(lst, k)` that iterates over every `k`-th element of the list `lst`, starting with the element at index 0. Assume `k >= 1`.

```python
for x in Skip(['a', 'b', 'c', 'd', 'e'], 2):
    print(x)        # prints a, then c, then e

print(list(Skip([1, 2, 3, 4, 5, 6, 7], 3)))   # [1, 4, 7]
print(list(Skip([], 2)))                      # []
```

<!-- space: 9cm -->

**D4. (5 marks)** Write a **generator function** (using `yield`) called `chunks_gen(lst, n)` that yields consecutive sub-lists of `lst` of length `n`. The last chunk is shorter if there aren't enough elements left. Assume `n >= 1`.

```python
for chunk in chunks_gen([1, 2, 3, 4, 5, 6, 7], 3):
    print(chunk)
# [1, 2, 3]
# [4, 5, 6]
# [7]
```

<!-- space: 7cm -->

**D5. (5 marks)** The **Collatz sequence** starting at a positive integer `n` is made like this: if `n` is even the next number is `n // 2`; if `n` is odd the next number is `3 * n + 1`. The sequence stops when it reaches 1.

Write a generator function `collatz_gen(n)` that yields the numbers of the Collatz sequence starting at `n`, *including* `n` and the final `1`. Assume `n >= 1`.

```python
print(list(collatz_gen(6)))   # [6, 3, 10, 5, 16, 8, 4, 2, 1]
print(list(collatz_gen(1)))   # [1]
```

<!-- space: 7cm -->

**D6. (4 marks)** Write a function `make_averager()` that returns a **closure**. Each time the closure is called with a number, it returns the average of *all* the numbers it has been called with so far. Don't use any global variables, lists, or classes.

```python
avg = make_averager()
print(avg(10))   # 10.0
print(avg(20))   # 15.0
print(avg(0))    # 10.0
```

<!-- space: 7cm -->

**D7. (3 marks)** Write a decorator called `shout` that can be used on **any** function that returns a string, no matter what parameters the function has. The decorated function should return the original result in upper case with a `'!'` on the end. (Recall that `s.upper()` returns an upper-case copy of the string `s`.)

```python
@shout
def greet(name):
    return 'hello ' + name

@shout
def combine(a, b, sep=' '):
    return a + sep + b

print(greet('bob'))                         # HELLO BOB!
print(combine('good', 'night', sep='-'))    # GOOD-NIGHT!
```

<!-- space: 6cm -->

---

*End of Practice Test 1*
