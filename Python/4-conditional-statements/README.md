# 4 - Conditional Statements

Conditional statements allow your program to **make decisions** — to do different things based on whether a condition is true or false.

---

## The `if` Statement

The simplest decision: do something only if a condition is true.

```python
age = 20

if age >= 18:
    print("You are eligible to vote.")
```

### Expected Output

```
You are eligible to vote.
```

---

## `if` / `else`

Do one thing if the condition is true, and something else if it's false:

```python
number = 7

if number % 2 == 0:
    print("Even number")
else:
    print("Odd number")
```

### Expected Output

```
Odd number
```

---

## `if` / `elif` / `else`

Check multiple conditions in order. Python stops checking as soon as one is true:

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

### Example Run

```
Enter marks: 82
Grade B
```

---

## Important: Indentation

Python uses **indentation** (spaces at the start of a line) to know what belongs inside a condition. Always indent with 4 spaces (or one Tab):

```python
# Correct
if True:
    print("This is inside the if block")

# Wrong — this will cause an error
if True:
print("Missing indentation!")
```

---

## Practice Examples

### Check if a number is positive, negative, or zero

```python
num = int(input("Enter a number: "))

if num > 0:
    print("Positive")
elif num < 0:
    print("Negative")
else:
    print("Zero")
```

### Expected Output (if user enters -5)

```
Enter a number: -5
Negative
```

---

### Find the larger of two numbers

```python
a = int(input("Enter first number: "))
b = int(input("Enter second number: "))

if a > b:
    print(f"{a} is larger")
elif b > a:
    print(f"{b} is larger")
else:
    print("Both are equal")
```

### Example Run

```
Enter first number: 15
Enter second number: 9
15 is larger
```

---

> **Remember:** `=` assigns a value, `==` checks if two values are equal. This is a very common mistake for beginners!
