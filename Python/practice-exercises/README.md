# Python Bootcamp — Practice Exercises

Work through these exercises concept by concept. Try to solve each one on your own before looking for help. The more you type and run code yourself, the faster you will learn!

> **How to use this file:**
> - Create a new `.py` file for each exercise (e.g. `ex1.py`, `ex2.py`).
> - Run it from the terminal: `python ex1.py`
> - Read error messages carefully — they tell you exactly what went wrong.

---

## Concept 1 — Getting Started with Python

### Exercise 1.1 — Hello, You!
Write a program that prints your name and your college name on two separate lines.

**Expected Output** (replace with your own details):
```
My name is Priya.
I study at Atria University.
```

---

### Exercise 1.2 — Three Lines, Three Facts
Print exactly three lines about yourself: your name, your branch, and your year.

**Expected Output:**
```
Name   : Rahul
Branch : CSE
Year   : 2
```

---

### Exercise 1.3 — Comments Practice
Write a program with at least **three comments** explaining what each `print()` line does. The program should print a welcome message, a separator line of dashes, and a goodbye message.

**Expected Output:**
```
Welcome to Python Bootcamp!
------------------------------
See you at the next session!
```

---

## Concept 2 — Variables and Data Types

### Exercise 2.1 — Student Card
Create variables to store your name, age, branch, and attendance percentage. Print each one on its own line using f-strings.

**Expected Output:**
```
Name       : Anjali
Age        : 20
Branch     : IT
Attendance : 88.5%
```

---

### Exercise 2.2 — Type Detective
Create one variable of each type: `int`, `float`, `str`, `bool`, and `None`. Print the value and its type for each one.

**Expected Output:**
```
19 <class 'int'>
7.5 <class 'float'>
Python <class 'str'>
True <class 'bool'>
None <class 'NoneType'>
```

---

### Exercise 2.3 — Personal Introduction
Ask the user for their name and age using `input()`. Then print a sentence using an f-string.

**Example Run:**
```
Enter your name: Kiran
Enter your age: 21
Hi Kiran! You are 21 years old. Welcome to Python!
```

---

### Exercise 2.4 — Simple Bill Calculator
Ask the user to enter the price of an item and the quantity they want to buy. Calculate and print the total amount.

**Example Run:**
```
Enter item price: 150
Enter quantity: 4
Total bill: Rs. 600
```

---

## Concept 3 — Operators

### Exercise 3.1 — Marks Calculator
Ask the user to enter marks for 3 subjects. Calculate and print the total and the average.

**Example Run:**
```
Enter marks for subject 1: 78
Enter marks for subject 2: 85
Enter marks for subject 3: 90
Total   : 253
Average : 84.33
```

---

### Exercise 3.2 — Remainder Check
Ask the user to enter two numbers. Print the result of all 7 arithmetic operations (`+`, `-`, `*`, `/`, `//`, `%`, `**`) on them.

**Example Run:**
```
Enter first number: 10
Enter second number: 3
10 + 3  = 13
10 - 3  = 7
10 * 3  = 30
10 / 3  = 3.3333333333333335
10 // 3 = 3
10 % 3  = 1
10 ** 3 = 1000
```

---

### Exercise 3.3 — Eligibility Check
Ask the user for their age and whether they have a voter ID (`yes` or `no`). Use logical operators to check: age must be 18 or above **and** they must have a voter ID.

**Example Run:**
```
Enter your age: 19
Do you have a voter ID? (yes/no): yes
Eligible to vote: True
```

---

### Exercise 3.4 — Pocket Money Tracker
Start with a pocket money amount of `500`. Add `200` using `+=`, then subtract `150` using `-=`, then multiply by `2` using `*=`. Print the value after each step.

**Expected Output:**
```
After adding 200    : 700
After subtracting 150: 550
After multiplying by 2: 1100
```

---

## Concept 4 — Conditional Statements

### Exercise 4.1 — Even or Odd
Ask the user to enter a number. Print whether it is even or odd.

**Example Run:**
```
Enter a number: 7
7 is Odd
```

---

### Exercise 4.2 — Grade Checker
Ask the user to enter their marks (out of 100). Print the grade based on these rules:

| Marks | Grade |
|---|---|
| 90 and above | A |
| 75 – 89 | B |
| 60 – 74 | C |
| 40 – 59 | Pass |
| Below 40 | Fail |

**Example Run:**
```
Enter your marks: 73
Your grade is: C
```

---

### Exercise 4.3 — Positive, Negative, or Zero
Ask the user to enter any number. Print whether it is positive, negative, or zero.

**Example Run:**
```
Enter a number: -8
-8 is a Negative number
```

---

### Exercise 4.4 — Largest of Three Numbers
Ask the user to enter three numbers. Print the largest one.

**Example Run:**
```
Enter number 1: 45
Enter number 2: 92
Enter number 3: 67
The largest number is: 92
```

---

### Exercise 4.5 — Voting Eligibility
Ask the user for their age. If they are 18 or above, print that they can vote. Otherwise, tell them how many years are left until they can vote.

**Example Run (under 18):**
```
Enter your age: 15
You cannot vote yet. 3 more years to go!
```

**Example Run (18 or above):**
```
Enter your age: 20
You are eligible to vote!
```

---

## Concept 5 — Strings and Collections

### Exercise 5.1 — String Explorer
Ask the user to enter any word. Print:
- The word in uppercase
- The word in lowercase
- The length of the word
- The first character
- The last character

**Example Run:**
```
Enter a word: Python
Uppercase  : PYTHON
Lowercase  : python
Length     : 6
First char : P
Last char  : n
```

---

### Exercise 5.2 — Favourite Subjects List
Create a list with the names of 4 subjects. Then:
1. Print the full list.
2. Add a new subject using `append()`.
3. Remove the second subject using `remove()`.
4. Print the updated list and its length.

**Expected Output:**
```
Original list : ['Maths', 'Physics', 'Chemistry', 'Python']
Updated list  : ['Maths', 'Chemistry', 'Python', 'English']
Total subjects: 4
```

---

### Exercise 5.3 — Tuple for City Info
Create a tuple that stores a city's name, population (in lakhs), and state. Print each value with a label. Try to change one value and observe the error.

**Expected Output:**
```
City       : Bangalore
Population : 130 lakhs
State      : Karnataka
```

---

### Exercise 5.4 — Student Profile Dictionary
Create a dictionary to store a student's details: name, USN, branch, year, and marks. Print a formatted profile. Then update the marks and print the updated profile.

**Expected Output:**
```
--- Student Profile ---
Name   : Diya Sharma
USN    : AU2024CS042
Branch : CSE
Year   : 2
Marks  : 78

Marks updated!
Marks  : 85
```

---

### Exercise 5.5 — Dictionary Keys and Values
Using the student dictionary from Exercise 5.4, print all the keys on one line and all the values on the next line.

**Expected Output:**
```
Keys   : dict_keys(['name', 'usn', 'branch', 'year', 'marks'])
Values : dict_values(['Diya Sharma', 'AU2024CS042', 'CSE', 2, 85])
```

---

## Concept 6 — Loops

### Exercise 6.1 — Count from 1 to 10
Use a `for` loop with `range()` to print numbers from 1 to 10.

**Expected Output:**
```
1
2
3
4
5
6
7
8
9
10
```

---

### Exercise 6.2 — Even Numbers Only
Print all even numbers from 1 to 20 using a `for` loop and an `if` condition.

**Expected Output:**
```
2  4  6  8  10  12  14  16  18  20
```

---

### Exercise 6.3 — Sum of Numbers
Ask the user to enter a number `n`. Use a loop to calculate the sum of all numbers from 1 to `n` and print the result.

**Example Run:**
```
Enter n: 10
Sum from 1 to 10 is: 55
```

---

### Exercise 6.4 — Multiplication Table
Ask the user to enter a number. Print its multiplication table from 1 to 10.

**Example Run:**
```
Enter a number: 5
5 x 1  = 5
5 x 2  = 10
5 x 3  = 15
5 x 4  = 20
5 x 5  = 25
5 x 6  = 30
5 x 7  = 35
5 x 8  = 40
5 x 9  = 45
5 x 10 = 50
```

---

### Exercise 6.5 — Count Vowels in a Word
Ask the user to enter a word. Use a `for` loop to count how many vowels (a, e, i, o, u) are in the word. Print the count.

**Example Run:**
```
Enter a word: university
Number of vowels: 5
```

---

### Exercise 6.6 — Number Guessing Game
Keep a secret number (e.g. `42`). Use a `while` loop to give the user **5 attempts** to guess it. Print a hint after each wrong guess (`Too high` or `Too low`). Use `break` when they guess correctly.

**Example Run:**
```
Guess the number (5 attempts): 10
Too low!
Guess the number (4 attempts): 60
Too high!
Guess the number (3 attempts): 42
Correct! Well done!
```

---

### Exercise 6.7 — Skip Multiples of 3
Print numbers from 1 to 20, but **skip** any number that is a multiple of 3. Use `continue`.

**Expected Output:**
```
1  2  4  5  7  8  10  11  13  14  16  17  19  20
```

---

## Concept 7 — Functions

### Exercise 7.1 — Greet a Student
Write a function called `greet_student` that takes a name as a parameter and prints a welcome message. Call it with three different names.

**Expected Output:**
```
Welcome, Aarav!
Welcome, Sneha!
Welcome, Ravi!
```

---

### Exercise 7.2 — Square of a Number
Write a function called `square` that takes a number and **returns** its square. Call it and print the result.

**Example:**
```python
print(square(5))   # 25
print(square(9))   # 81
```

---

### Exercise 7.3 — Check Even or Odd (using a function)
Write a function called `check_even_odd` that takes a number and returns `"Even"` or `"Odd"`. Call it and print the result.

**Expected Output:**
```
4 is Even
7 is Odd
```

---

### Exercise 7.4 — Grade Function
Write a function called `get_grade` that takes marks as a parameter and returns the grade (A, B, C, Pass, or Fail) based on the same rules as Exercise 4.2. Call it for three different mark values and print the results.

**Expected Output:**
```
Marks 92 → Grade A
Marks 74 → Grade C
Marks 35 → Grade Fail
```

---

### Exercise 7.5 — Simple Calculator Functions
Write four functions: `add`, `subtract`, `multiply`, and `divide`. Each takes two numbers and returns the result. Ask the user for two numbers and an operation, then call the right function and print the result.

**Example Run:**
```
Enter first number: 20
Enter second number: 4
Choose operation (+, -, *, /): /
Result: 5.0
```

---

### Exercise 7.6 — Student Report Card
Write a function called `print_report` that takes three parameters: `name`, `marks`, and `attendance`. The function should:
- Print a formatted report card.
- Print the grade (use your `get_grade` function from 7.4).
- Print `"Attendance OK"` if attendance is 75 or above, otherwise print `"Low Attendance"`.

**Example:**
```python
print_report("Anjali", 85, 80)
```

**Expected Output:**
```
======= Report Card =======
Name       : Anjali
Marks      : 85
Grade      : B
Attendance : 80% — Attendance OK
===========================
```

---

## Bonus Challenge — Combine Everything!

### Build a Mini Student Management System

Write a program that:
1. Stores student data in a **dictionary** (name, branch, marks).
2. Puts 3–4 students in a **list of dictionaries**.
3. Uses a **`for` loop** to go through each student.
4. Calls a **function** `get_grade(marks)` to find the grade.
5. Prints a formatted report for every student.

**Expected Output:**
```
--- Student Report ---
Name   : Priya    | Branch: CSE | Marks: 88 | Grade: B
Name   : Arjun    | Branch: ECE | Marks: 45 | Grade: Pass
Name   : Meera    | Branch: IT  | Marks: 95 | Grade: A
Name   : Karan    | Branch: ME  | Marks: 35 | Grade: Fail
```

---

> **All the best!** Remember — errors are not failures, they are clues. Read them carefully, fix one thing at a time, and keep going. 🚀
