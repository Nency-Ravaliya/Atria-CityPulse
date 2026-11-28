# Python for Beginners Bootcamp

**Audience:** Atria University — Second-Year Students  
**Level:** Complete beginners / students familiar with only basic programming ideas  
**Format:** Hands-on bootcamp  
**Date & time:** Tomorrow, 9:00 a.m.–3:30 p.m.  

## Learning outcomes

By the end of the bootcamp, students will be able to:

- Check their Python and `pip` installation.
- Create and run a Python file.
- Write simple programs using variables, input/output, operators, conditions, loops, and collections.
- Organize repeated logic with basic functions.
- Solve small beginner-level programming problems.

## Session plan at a glance

| Time | Topic | Focus |
| --- | --- | --- |
| 9:00–9:20 | Setup and first program | Python version, `pip`, editor/terminal, Hello World |
| 9:20–10:15 | Python foundations | Syntax, variables, data types, input/output, operators |
| 10:15–11:15 | Decisions and collections | `if` / `elif` / `else`, strings, lists, tuples, dictionaries |
| 11:15–12:30 | Loops | `for`, `while`, `range()`, `break`, `continue`, practice |
| 12:30–1:00 | Lunch break | — |
| 1:00–2:00 | Functions | Defining, calling, parameters, return values |
| 2:00–3:00 | Guided coding practice | Small beginner scripts using all core concepts |
| 3:00–3:30 | Quiz and wrap-up | Interactive quiz, recap, questions |

> If the afternoon coding session runs until 3:30, move the quiz to the final 20–30 minutes or begin it at 3:00 as planned.

---

## Morning session: Python fundamentals (9:00 a.m.–12:30 p.m.)

### 1. Getting started with Python

#### Topics

- What Python is and where it is used.
- Running Python in the terminal versus running a `.py` file.
- Creating a file such as `hello.py`.
- Running a Python program.

#### Commands to demonstrate

```bash
python --version
# or, on some systems
python3 --version

pip --version
# or
pip3 --version

python hello.py
```

#### First program

```python
print("Hello, Atria University!")
```

#### Subtopics

- Python file extension: `.py`
- `print()` function
- Basic Python syntax and indentation
- Comments using `#`

---

### 2. Variables and basic data types

#### Topics

- Variables: storing values in a name.
- Naming variables clearly.
- Dynamically typed nature of Python.

#### Data types to cover

- `int` — whole numbers, e.g. `25`
- `float` — decimal numbers, e.g. `7.5`
- `str` — text, e.g. `"Python"`
- `bool` — `True` or `False`
- `None` — absence of a value

#### Example

```python
name = "Aarav"
age = 19
attendance = 92.5
is_present = True

print(name)
print(type(age))
```

#### Input and output

- Taking input with `input()`.
- Converting input using `int()` and `float()`.
- Displaying output with `print()`.
- Using f-strings for readable output.

```python
name = input("Enter your name: ")
age = int(input("Enter your age: "))
print(f"Hi {name}, you are {age} years old.")
```

---

### 3. Operators

#### Arithmetic operators

- `+` addition
- `-` subtraction
- `*` multiplication
- `/` division
- `//` floor division
- `%` modulus / remainder
- `**` exponent / power

#### Comparison operators

- `==` equal to
- `!=` not equal to
- `>` greater than
- `<` less than
- `>=` greater than or equal to
- `<=` less than or equal to

#### Logical operators

- `and`
- `or`
- `not`

#### Assignment operators

- `=`
- `+=`
- `-=`
- `*=`

#### Example

```python
marks = 78
is_passed = marks >= 40
has_good_score = marks >= 75

print(is_passed and has_good_score)
```

---

### 4. Conditional statements

#### Topics

- Using conditions to make decisions.
- `if`, `elif`, and `else`.
- Indentation as part of Python syntax.
- Nested conditions only as a small example.

```python
marks = int(input("Enter marks: "))

if marks >= 90:
    print("Grade A")
elif marks >= 75:
    print("Grade B")
elif marks >= 40:
    print("Pass")
else:
    print("Try again")
```

#### Practice ideas

- Check whether a number is positive, negative, or zero.
- Check whether a student is eligible to vote.
- Find the larger of two numbers.
- Check whether a number is even or odd.

---

### 5. Strings and collections

#### Strings

- Creating strings using single or double quotes.
- Indexing: first and last character.
- Slicing: extracting a part of a string.
- Common methods: `.upper()`, `.lower()`, `.strip()`, `.replace()`, `.split()`.
- Length using `len()`.

```python
course = "python bootcamp"
print(course.upper())
print(course[0])
print(len(course))
```

#### Lists

- Ordered, changeable collection.
- Creating lists and accessing items by index.
- Adding and removing items: `append()`, `remove()`, `pop()`.
- Updating an item.
- `len()` and membership with `in`.

```python
languages = ["Python", "Java", "C"]
languages.append("JavaScript")
languages[1] = "Java Basics"
print(languages)
```

#### Tuples

- Ordered collection that cannot be changed after creation.
- When to use a tuple versus a list.

```python
coordinates = (12.97, 77.59)
print(coordinates[0])
```

#### Dictionaries

- Store data as `key: value` pairs.
- Accessing and updating values.
- Adding a new key-value pair.
- Useful methods: `.keys()`, `.values()`, `.items()`.

```python
student = {
    "name": "Diya",
    "branch": "CSE",
    "year": 2
}

student["year"] = 3
print(student["name"])
```

#### Optional quick mention

- Sets: unique values, created with `{}` or `set()`.
- Keep this to a brief demonstration only if time permits.

---

### 6. Loops and loop control

#### `for` loop

- Iterating through a list.
- Iterating through a string.
- Using `range()`.

```python
for number in range(1, 6):
    print(number)

for language in ["Python", "Java", "C"]:
    print(language)
```

#### `while` loop

- Repeating while a condition remains true.
- Updating the loop variable to avoid an infinite loop.

```python
count = 1
while count <= 5:
    print(count)
    count += 1
```

#### Loop-control statements

- `break` — exits a loop immediately.
- `continue` — skips the current iteration.
- Briefly mention `pass` as a placeholder, if useful.

```python
for number in range(1, 11):
    if number == 5:
        continue
    if number == 9:
        break
    print(number)
```

#### Morning practice problems

- Print numbers from 1 to 10.
- Print all even numbers from 1 to 20.
- Calculate the sum of numbers from 1 to `n`.
- Count vowels in a word.
- Find the largest value in a list.
- Create a simple marks dictionary and print each student with their mark.

---

## Afternoon session: Functions and guided practice (1:00 p.m.–3:00 p.m.)

### 7. Functions

#### Topics

- Why functions are useful: reuse and organization.
- Defining a function with `def`.
- Calling a function.
- Parameters and arguments.
- Returning a result with `return`.
- Difference between `print()` and `return`.

```python
def greet(name):
    print(f"Hello, {name}!")

greet("Atria Students")
```

```python
def add_numbers(first, second):
    return first + second

total = add_numbers(10, 20)
print(total)
```

#### Keep the scope beginner-friendly

- Use only simple functions with one or two parameters.
- Avoid decorators, recursion, lambda functions, `*args`, `**kwargs`, modules, classes, and exception handling in this bootcamp.

---

### 8. Guided coding scripts

Students can build these one at a time, combining the concepts learned.

1. **Even or odd checker**
   - Input a number.
   - Use `%` and `if/else`.

2. **Simple calculator**
   - Input two numbers and an operation.
   - Use operators and conditions.
   - Optional: place the calculation in a function.

3. **Student grade checker**
   - Input marks.
   - Print a grade using `if/elif/else`.

4. **Number guessing game**
   - Keep a fixed secret number.
   - Use a `while` loop to give a few attempts.
   - Use `break` when the student guesses correctly.

5. **To-do list (list-based)**
   - Start with an empty list.
   - Add tasks with `append()`.
   - Display the tasks using a `for` loop.

6. **Student profile (dictionary-based)**
   - Store name, USN/roll number, branch, and marks in a dictionary.
   - Print a formatted student profile.

7. **Reusable calculator functions**
   - Create `add()`, `subtract()`, `multiply()`, and `divide()` functions.
   - Call the selected function using a simple `if/elif` menu.

---

## Quiz and wrap-up (3:00 p.m.–3:30 p.m.)

### Suggested quiz coverage

- Python file extension and commands to check Python / `pip` versions.
- Variables and data types.
- Output of simple arithmetic expressions.
- Difference between `=` and `==`.
- `if/elif/else` conditions.
- List, tuple, and dictionary differences.
- Output of a small `for` or `while` loop.
- Purpose of `break` and `continue`.
- Function definition, parameters, and `return`.

### Sample quiz questions

1. Which command prints the Python version installed on a computer?
2. What is the output of `print(10 % 3)`?
3. Which operator checks whether two values are equal?
4. Which collection is immutable: list or tuple?
5. What does `continue` do inside a loop?
6. What is the purpose of `return` in a function?
7. Write a condition to check whether `age` is at least 18.
8. What will `len([10, 20, 30])` return?

---

## Recommended teaching approach

- Demonstrate each concept first, then let students type it themselves.
- Use short examples with relatable student data: marks, attendance, names, expenses, and tasks.
- Pause after each major topic for one small exercise.
- Encourage students to read errors carefully and fix indentation or spelling mistakes.
- Prioritize practice over covering extra topics.

## Topics intentionally out of scope

To keep the bootcamp focused and comfortable for beginners, do not cover these unless there is extra time:

- Object-oriented programming and classes
- File handling
- Exception handling
- Modules and packages beyond checking `pip`
- Virtual environments
- List comprehensions
- Recursion
- Libraries such as NumPy, Pandas, or Flask
- Advanced function features

## Final recap

Students should leave knowing this learning path:

`Setup → Variables & Data Types → Operators → Conditions → Lists/Tuples/Dictionaries → Loops → Functions → Small Programs`
