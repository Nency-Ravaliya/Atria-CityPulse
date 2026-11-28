# 5 - Strings and Collections

Python has powerful built-in types for storing and working with groups of data. This section covers **Strings**, **Lists**, **Tuples**, and **Dictionaries**.

---

## Strings

A **string** is a sequence of characters enclosed in single or double quotes.

```python
course = "python bootcamp"

print(course.upper())      # PYTHON BOOTCAMP
print(course[0])           # p  (first character, index starts at 0)
print(course[-1])          # p  (last character)
print(len(course))         # 15 (total number of characters including spaces)
print(course[0:6])         # python (slicing)
```

### Expected Output

```
PYTHON BOOTCAMP
p
p
15
python
```

### Common String Methods

| Method | What it does | Example |
|---|---|---|
| `.upper()` | Converts to uppercase | `"hello".upper()` → `"HELLO"` |
| `.lower()` | Converts to lowercase | `"HELLO".lower()` → `"hello"` |
| `.strip()` | Removes leading/trailing spaces | `"  hi  ".strip()` → `"hi"` |
| `.replace(a, b)` | Replaces text | `"cat".replace("c","b")` → `"bat"` |
| `.split()` | Splits into a list | `"a b c".split()` → `["a","b","c"]` |

---

## Lists

A **list** is an ordered, changeable collection of items.

```python
languages = ["Python", "Java", "C"]

languages.append("JavaScript")   # Add to the end
languages[1] = "Java Basics"     # Update an item
languages.remove("C")            # Remove by value

print(languages)
print(len(languages))
print("Python" in languages)     # Check if item exists
```

### Expected Output

```
['Python', 'Java Basics', 'JavaScript']
3
True
```

### Common List Methods

| Method | What it does |
|---|---|
| `.append(item)` | Adds item to the end |
| `.remove(item)` | Removes the first matching item |
| `.pop()` | Removes and returns the last item |
| `len(list)` | Returns the number of items |

---

## Tuples

A **tuple** is like a list, but it **cannot be changed** after it's created. Use it when data should stay fixed.

```python
coordinates = (12.97, 77.59)   # Latitude, Longitude of Bangalore

print(coordinates[0])   # 12.97
print(coordinates[1])   # 77.59
print(type(coordinates))
```

### Expected Output

```
12.97
77.59
<class 'tuple'>
```

**Key difference from list:** You cannot do `coordinates[0] = 100` — it will raise an error.

---

## Dictionaries

A **dictionary** stores data as `key: value` pairs — like a real dictionary where a word (key) maps to its meaning (value).

```python
student = {
    "name": "Diya",
    "branch": "CSE",
    "year": 2
}

student["year"] = 3              # Update an existing value
student["marks"] = 88           # Add a new key-value pair

print(student["name"])          # Access by key
print(student.keys())           # All keys
print(student.values())         # All values
```

### Expected Output

```
Diya
dict_keys(['name', 'branch', 'year', 'marks'])
dict_values(['Diya', 'CSE', 3, 88])
```

---

## Quick Comparison

| Feature | List | Tuple | Dictionary |
|---|---|---|---|
| Ordered | Yes | Yes | Yes (Python 3.7+) |
| Changeable | Yes | **No** | Yes |
| Indexed by | Number (0, 1, 2…) | Number | Key (name, age…) |
| Example | `["a", "b"]` | `("a", "b")` | `{"key": "value"}` |

---

> **Tip:** Use a **list** when you have a collection of similar items (e.g. student names). Use a **dictionary** when each item has a label (e.g. student name, roll number, marks).
