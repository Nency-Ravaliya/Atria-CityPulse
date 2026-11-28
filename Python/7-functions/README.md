# 7 - Functions

A **function** is a reusable block of code that you define once and can call (use) as many times as you need. Functions help you organize your code and avoid repeating yourself.

---

## Why Use Functions?

Imagine you need to greet 10 different students — without a function, you'd write the same lines 10 times. With a function, you write it once and call it 10 times.

---

## Defining and Calling a Function

Use `def` to define a function, followed by the function name and parentheses:

```python
def greet():
    print("Hello, everyone!")

greet()   # Call the function
greet()   # Call it again
```

### Expected Output

```
Hello, everyone!
Hello, everyone!
```

---

## Functions with Parameters

**Parameters** let you pass information into a function so it can work with different values:

```python
def greet(name):
    print(f"Hello, {name}!")

greet("Atria Students")
greet("Priya")
greet("Rahul")
```

### Expected Output

```
Hello, Atria Students!
Hello, Priya!
Hello, Rahul!
```

---

## Functions with Return Values

A function can **return** a result that you can store in a variable and use later:

```python
def add_numbers(first, second):
    return first + second

total = add_numbers(10, 20)
print(total)

result = add_numbers(5, 7)
print(result)
```

### Expected Output

```
30
12
```

---

## `print()` vs `return`

| | `print()` | `return` |
|---|---|---|
| What it does | Shows output on screen | Sends a value back to the caller |
| Can you use the value later? | No | Yes |
| Example use | Displaying messages | Calculations, comparisons |

```python
def show_double(n):
    print(n * 2)      # Only displays — cannot save this

def get_double(n):
    return n * 2      # Returns the value — can save this

show_double(5)        # 10 printed, but cannot store it
value = get_double(5) # 10 returned and stored in `value`
print(value)          # 10
```

### Expected Output

```
10
10
```

---

## Function with Multiple Parameters

```python
def calculate_grade(name, marks):
    if marks >= 90:
        grade = "A"
    elif marks >= 75:
        grade = "B"
    elif marks >= 40:
        grade = "Pass"
    else:
        grade = "Fail"
    print(f"{name} scored {marks} marks — Grade: {grade}")

calculate_grade("Anjali", 88)
calculate_grade("Ravi", 45)
calculate_grade("Sneha", 95)
```

### Expected Output

```
Anjali scored 88 marks — Grade: B
Ravi scored 45 marks — Grade: Pass
Sneha scored 95 marks — Grade: A
```

---

## Putting It Together: A Simple Calculator

```python
def add(a, b):
    return a + b

def subtract(a, b):
    return a - b

def multiply(a, b):
    return a * b

def divide(a, b):
    return a / b

x = float(input("Enter first number: "))
y = float(input("Enter second number: "))
op = input("Enter operation (+, -, *, /): ")

if op == "+":
    print(add(x, y))
elif op == "-":
    print(subtract(x, y))
elif op == "*":
    print(multiply(x, y))
elif op == "/":
    print(divide(x, y))
else:
    print("Invalid operation")
```

### Example Run

```
Enter first number: 12
Enter second number: 4
Enter operation (+, -, *, /): *
48.0
```

---

> **Good naming tip:** Name your functions clearly so they describe what they do — `calculate_area()` is much better than `calc()` or `f1()`. Your future self (and other developers) will thank you!
