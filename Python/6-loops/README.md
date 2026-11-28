# 6 - Loops

Loops let you **repeat a block of code** multiple times without writing it over and over. Python has two types of loops: `for` and `while`.

---

## `for` Loop

A `for` loop repeats for each item in a sequence (a list, string, or range of numbers).

### Loop through a range of numbers

```python
for number in range(1, 6):
    print(number)
```

### Expected Output

```
1
2
3
4
5
```

> `range(1, 6)` gives numbers from 1 up to (but **not including**) 6.

---

### Loop through a list

```python
for language in ["Python", "Java", "C"]:
    print(language)
```

### Expected Output

```
Python
Java
C
```

---

### Loop through a string

```python
for letter in "Hello":
    print(letter)
```

### Expected Output

```
H
e
l
l
o
```

---

## `while` Loop

A `while` loop keeps running **as long as a condition is True**. Always make sure the condition eventually becomes False, or your loop will run forever!

```python
count = 1

while count <= 5:
    print(count)
    count += 1
```

### Expected Output

```
1
2
3
4
5
```

---

## Loop Control Statements

You can control the flow of a loop using `break` and `continue`.

### `break` — Exit the loop immediately

```python
for number in range(1, 11):
    if number == 6:
        break
    print(number)
```

### Expected Output

```
1
2
3
4
5
```

The loop stops as soon as `number` reaches 6.

---

### `continue` — Skip the current step and move to the next

```python
for number in range(1, 11):
    if number == 5:
        continue
    if number == 9:
        break
    print(number)
```

### Expected Output

```
1
2
3
4
6
7
8
```

- `5` is skipped (because of `continue`).
- The loop stops before printing `9` (because of `break`).

---

## Practical Examples

### Sum of numbers from 1 to n

```python
n = int(input("Enter n: "))
total = 0

for i in range(1, n + 1):
    total += i

print(f"Sum from 1 to {n} is: {total}")
```

### Example Run

```
Enter n: 5
Sum from 1 to 5 is: 15
```

---

### Print all even numbers from 1 to 20

```python
for number in range(1, 21):
    if number % 2 == 0:
        print(number)
```

### Expected Output

```
2
4
6
8
10
12
14
16
18
20
```

---

> **Common mistake:** Forgetting to update the loop variable in a `while` loop causes an **infinite loop** (the program never stops). Always make sure the condition will eventually become False!
