# 5 - Strings and Collections

Python has four powerful built-in collection types: **List**, **Tuple**, **Set**, and **Dictionary (Dict)**. Each has a unique purpose and behaviour. This guide covers all four with examples and a full comparison table.

---

## 1. List

A **list** is an **ordered**, **mutable** (changeable) collection that **allows duplicate** values.

```python
fruits = ["apple", "banana", "mango", "apple"]
print(fruits)         # ['apple', 'banana', 'mango', 'apple']
print(fruits[0])      # apple  (indexing starts at 0)
print(fruits[-1])     # apple  (negative index = from end)
```

### Common List Operations

```python
fruits = ["apple", "banana", "mango"]

# Add
fruits.append("grape")        # adds to end
fruits.insert(1, "kiwi")      # inserts at index 1

# Remove
fruits.remove("banana")       # removes by value
fruits.pop()                  # removes last item
fruits.pop(0)                 # removes by index

# Update
fruits[0] = "pear"            # change an element

# Useful methods
print(len(fruits))            # number of items
print(fruits.count("apple"))  # count occurrences
print(fruits.index("mango"))  # find index of value
fruits.sort()                 # sort in place
fruits.reverse()              # reverse in place
fruits2 = fruits.copy()       # copy the list
```

### List Slicing

```python
nums = [10, 20, 30, 40, 50]
print(nums[1:3])   # [20, 30]  (index 1 up to but not including 3)
print(nums[:3])    # [10, 20, 30]
print(nums[2:])    # [30, 40, 50]
print(nums[::2])   # [10, 30, 50] (every 2nd element)
```

### List Comprehension

```python
squares = [x**2 for x in range(1, 6)]
print(squares)   # [1, 4, 9, 16, 25]

evens = [x for x in range(10) if x % 2 == 0]
print(evens)     # [0, 2, 4, 6, 8]
```

---

## 2. Tuple

A **tuple** is an **ordered**, **immutable** (cannot be changed) collection that **allows duplicate** values.

```python
coordinates = (28.6, 77.2)
colors = ("red", "green", "blue", "red")

print(coordinates[0])   # 28.6
print(colors[1])        # green
```

> **Why use a tuple?** When your data should NOT change — like GPS coordinates, RGB values, days of the week, or database records.

### Common Tuple Operations

```python
t = (10, 20, 30, 20, 40)

print(len(t))          # 5
print(t.count(20))     # 2  (occurrences of 20)
print(t.index(30))     # 2  (index of 30)
print(t[1:4])          # (20, 30, 20)  slicing works!
print(20 in t)         # True
```

### Tuple Unpacking

```python
point = (3, 7)
x, y = point
print(x)   # 3
print(y)   # 7

# Swap variables using tuple unpacking
a, b = 5, 10
a, b = b, a
print(a, b)   # 10 5
```

### Single Element Tuple

```python
# A single-item tuple MUST have a trailing comma
single = (42,)
print(type(single))   # <class 'tuple'>

not_tuple = (42)
print(type(not_tuple))  # <class 'int'>  ← NOT a tuple!
```

---

## 3. Set

A **set** is an **unordered**, **mutable** collection that stores only **unique** values (no duplicates).

```python
subjects = {"Math", "Science", "English", "Math"}
print(subjects)   # {'Math', 'Science', 'English'}  — duplicate removed!
```

> **Note:** Because sets are unordered, you **cannot** access elements by index (`subjects[0]` will cause an error).

### Common Set Operations

```python
s = {1, 2, 3, 4, 5}

# Add / Remove
s.add(6)          # add one element
s.remove(3)       # remove (raises error if not found)
s.discard(10)     # remove safely (no error if missing)
s.pop()           # remove a random element

print(len(s))     # number of elements
print(3 in s)     # membership check → True / False
```

### Set Math Operations

```python
a = {1, 2, 3, 4}
b = {3, 4, 5, 6}

print(a | b)    # Union        → {1, 2, 3, 4, 5, 6}
print(a & b)    # Intersection → {3, 4}
print(a - b)    # Difference   → {1, 2}
print(a ^ b)    # Symmetric Difference → {1, 2, 5, 6}
```

### Real-World Use Case

```python
# Find unique visitors to a website
visitors_day1 = {"Alice", "Bob", "Charlie"}
visitors_day2 = {"Bob", "Charlie", "Diana"}

all_unique   = visitors_day1 | visitors_day2    # all visitors
both_days    = visitors_day1 & visitors_day2    # returned visitors
only_day1    = visitors_day1 - visitors_day2    # only visited day 1

print(all_unique)   # {'Alice', 'Bob', 'Charlie', 'Diana'}
print(both_days)    # {'Bob', 'Charlie'}
print(only_day1)    # {'Alice'}
```

---

## 4. Dictionary (Dict)

A **dictionary** stores data as **key-value pairs**. Keys are unique; values can repeat. Dicts are **ordered** (since Python 3.7+) and **mutable**.

```python
student = {
    "name": "Aarav",
    "age": 19,
    "city": "Bangalore",
    "cgpa": 8.7
}

print(student["name"])          # Aarav
print(student.get("age"))       # 19
print(student.get("score", 0))  # 0 (default if key missing)
```

### Common Dict Operations

```python
student = {"name": "Aarav", "age": 19}

# Add / Update
student["email"] = "aarav@example.com"   # add new key
student["age"] = 20                       # update existing key

# Remove
del student["email"]              # delete a key
removed = student.pop("age")      # remove and return value

# Useful methods
print(student.keys())    # dict_keys(['name'])
print(student.values())  # dict_values(['Aarav'])
print(student.items())   # dict_items([('name', 'Aarav')])
print(len(student))      # number of key-value pairs
print("name" in student) # True — check if key exists
```

### Looping Through a Dictionary

```python
marks = {"Math": 90, "Science": 85, "English": 78}

for subject, score in marks.items():
    print(f"{subject}: {score}")
```

```
Math: 90
Science: 85
English: 78
```

### Nested Dictionary

```python
students = {
    "s1": {"name": "Priya", "cgpa": 9.1},
    "s2": {"name": "Rohan", "cgpa": 8.4},
}

print(students["s1"]["name"])   # Priya
print(students["s2"]["cgpa"])   # 8.4
```

### Dict Comprehension

```python
squares = {x: x**2 for x in range(1, 6)}
print(squares)   # {1: 1, 2: 4, 3: 9, 4: 16, 5: 25}
```

---

## 🔁 Comparison Table — List vs Tuple vs Set vs Dict

| Feature | List `[]` | Tuple `()` | Set `{}` | Dict `{k:v}` |
|---|---|---|---|---|
| **Ordered** | ✅ Yes | ✅ Yes | ❌ No | ✅ Yes (Python 3.7+) |
| **Mutable** (changeable) | ✅ Yes | ❌ No | ✅ Yes | ✅ Yes |
| **Allows Duplicates** | ✅ Yes | ✅ Yes | ❌ No | ❌ Keys unique; values can repeat |
| **Indexed Access** | ✅ Yes (`list[0]`) | ✅ Yes (`tuple[0]`) | ❌ No | ✅ By key (`dict["key"]`) |
| **Syntax** | `[1, 2, 3]` | `(1, 2, 3)` | `{1, 2, 3}` | `{"a": 1, "b": 2}` |
| **Can be Nested** | ✅ Yes | ✅ Yes | ❌ Not directly | ✅ Yes |
| **Can be used as dict key / in set** | ❌ No (unhashable) | ✅ Yes (hashable) | ❌ No | ❌ No |
| **Memory** | More | Less | Medium | More |
| **Speed (lookup)** | 🐢 O(n) | 🐢 O(n) | ⚡ O(1) | ⚡ O(1) |
| **Common Use Case** | Ordered collection of items | Fixed/constant data | Unique items, math ops | Key-value pairs, records |
| **Built-in Sort** | ✅ `.sort()` | ❌ (use `sorted()`) | ❌ (use `sorted()`) | ❌ (sort by key/value manually) |
| **Iteration** | ✅ `for x in list` | ✅ `for x in tuple` | ✅ `for x in set` | ✅ `for k, v in dict.items()` |
| **Conversion** | `list(t)` / `list(s)` | `tuple(l)` / `tuple(s)` | `set(l)` / `set(t)` | `dict(pairs)` |

---

## Quick Method Reference

### List Methods

| Method | Description |
|---|---|
| `.append(x)` | Add `x` to the end |
| `.insert(i, x)` | Insert `x` at index `i` |
| `.remove(x)` | Remove first occurrence of `x` |
| `.pop(i)` | Remove and return element at index `i` |
| `.sort()` | Sort in ascending order (in place) |
| `.reverse()` | Reverse in place |
| `.index(x)` | Return index of first `x` |
| `.count(x)` | Count occurrences of `x` |
| `.copy()` | Return a shallow copy |
| `.clear()` | Remove all elements |
| `.extend(iterable)` | Add all items from another iterable |

### Tuple Methods

| Method | Description |
|---|---|
| `.count(x)` | Count occurrences of `x` |
| `.index(x)` | Return index of first `x` |

### Set Methods

| Method | Description |
|---|---|
| `.add(x)` | Add element `x` |
| `.remove(x)` | Remove `x` (error if missing) |
| `.discard(x)` | Remove `x` (no error if missing) |
| `.pop()` | Remove and return a random element |
| `.union(s)` / `\|` | All elements from both sets |
| `.intersection(s)` / `&` | Common elements |
| `.difference(s)` / `-` | Elements in this set but not `s` |
| `.symmetric_difference(s)` / `^` | Elements in either, but not both |
| `.issubset(s)` | Check if all elements are in `s` |
| `.issuperset(s)` | Check if `s` elements are all here |
| `.copy()` | Return a shallow copy |
| `.clear()` | Remove all elements |

### Dict Methods

| Method | Description |
|---|---|
| `.get(k, default)` | Return value for key `k`, or default |
| `.keys()` | Return all keys |
| `.values()` | Return all values |
| `.items()` | Return all key-value pairs |
| `.update(d)` | Merge another dict into this one |
| `.pop(k)` | Remove key `k` and return its value |
| `.setdefault(k, v)` | Set key `k` to `v` if not already set |
| `.copy()` | Return a shallow copy |
| `.clear()` | Remove all key-value pairs |

---

## When to Use What?

```
Need ordered items that can change?       → List
Need data that should never change?       → Tuple
Need only unique values / set math?       → Set
Need to look up values by a named key?    → Dict
```

> **Remember:** You can convert between collection types using `list()`, `tuple()`, `set()`, and `dict()`.
