# 2 - Variables and Data Types

A **variable** is a name that holds a value. Think of it like a labeled box where you store information so you can use it later in your program.

---

## Creating Variables

In Python, you don't need to declare a type — just assign a value:

```python
name = "Aarav"
age = 19
attendance = 92.5
is_present = True
```

Python figures out the type automatically. This is called **dynamic typing**.

---

## Common Data Types

| Type | Example | Description |
|---|---|---|
| `int` | `25` | Whole numbers |
| `float` | `7.5` | Decimal numbers |
| `str` | `"Python"` | Text (string) |
| `bool` | `True` / `False` | True or False values |
| `None` | `None` | Represents "no value" |

---

## Checking the Type of a Variable

Use the built-in `type()` function to see what type a variable is:

```python
name = "Aarav"
age = 19
attendance = 92.5
is_present = True

print(name)
print(type(age))
print(type(attendance))
print(type(is_present))
```

### Expected Output

```
Aarav
<class 'int'>
<class 'float'>
<class 'bool'>
```

---

## Taking Input from the User

Use `input()` to ask the user for information. It always returns a **string**, so convert it when needed:

```python
name = input("Enter your name: ")
age = int(input("Enter your age: "))
print(f"Hi {name}, you are {age} years old.")
```

### Example Run

```
Enter your name: Priya
Enter your age: 20
Hi Priya, you are 20 years old.
```

---

## f-Strings (Formatted Strings)

f-strings let you embed variables directly inside a string — just put `f` before the quote and use `{}`:

```python
city = "Bangalore"
temp = 28.5
print(f"The temperature in {city} today is {temp}°C.") #with f-string

```

### Expected Output

```
The temperature in Bangalore today is 28.5°C.
```

---

## Type Conversion

| Function | What it does |
|---|---|
| `int("5")` | Converts string `"5"` to integer `5` |
| `float("3.14")` | Converts string to float |
| `str(100)` | Converts number to string |

---

> **Remember:** `input()` always gives you a string. If you need a number from the user, wrap it: `int(input(...))` or `float(input(...))`.
