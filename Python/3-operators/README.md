# 3 - Operators

Operators are symbols that perform operations on values or variables. Python has several types of operators.

---

## Arithmetic Operators

Used to do basic math:

| Operator | Name | Example | Result |
|---|---|---|---|
| `+` | Addition | `10 + 3` | `13` |
| `-` | Subtraction | `10 - 3` | `7` |
| `*` | Multiplication | `10 * 3` | `30` |
| `/` | Division | `10 / 3` | `3.333...` |
| `//` | Floor Division | `10 // 3` | `3` |
| `%` | Modulus (remainder) | `10 % 3` | `1` |
| `**` | Exponent (power) | `2 ** 4` | `16` |

```python
a = 10
b = 3

print(a + b)   # 13
print(a - b)   # 7
print(a * b)   # 30
print(a / b)   # 3.3333333333333335
print(a // b)  # 3
print(a % b)   # 1
print(a ** b)  # 1000
```

### Expected Output

```
13
7
30
3.3333333333333335
3
1
1000
```

---

## Comparison Operators

These compare two values and return `True` or `False`:

| Operator | Meaning | Example | Result |
|---|---|---|---|
| `==` | Equal to | `5 == 5` | `True` |
| `!=` | Not equal to | `5 != 3` | `True` |
| `>` | Greater than | `7 > 4` | `True` |
| `<` | Less than | `3 < 1` | `False` |
| `>=` | Greater than or equal | `5 >= 5` | `True` |
| `<=` | Less than or equal | `4 <= 3` | `False` |

---

## Logical Operators

Used to combine multiple conditions:

| Operator | Meaning | Example |
|---|---|---|
| `and` | Both must be True | `age > 18 and has_id` |
| `or` | At least one must be True | `is_admin or is_teacher` |
| `not` | Reverses the result | `not is_banned` |

---

## Assignment Operators

Shorthand ways to update a variable:

| Operator | Same as | Example |
|---|---|---|
| `=` | Assign | `x = 5` |
| `+=` | `x = x + n` | `x += 3` |
| `-=` | `x = x - n` | `x -= 2` |
| `*=` | `x = x * n` | `x *= 4` |

---

## Putting It All Together

```python
marks = 78
is_passed = marks >= 40
has_good_score = marks >= 75

print(is_passed)                      # True
print(has_good_score)                 # True
print(is_passed and has_good_score)   # True

bonus = 5
marks += bonus
print(f"Marks after bonus: {marks}")  # 83
```

### Expected Output

```
True
True
True
Marks after bonus: 83
```

---

> **Quick tip:** Use `%` (modulus) to check if a number is even or odd: `number % 2 == 0` means even!
