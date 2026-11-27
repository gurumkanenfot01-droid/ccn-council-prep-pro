import { py, p, h, code, tip, warn, list, test, q } from "../helpers.js";

export default {
  id: "python-basics",
  title: "Python Foundations",
  level: "Beginner",
  color: "violet",
  icon: "Sprout",
  blurb: "Start from zero. Print, variables, text, numbers, functions, decisions, loops and lists.",
  lessons: [
    {
      id: "hello",
      title: "Your first program",
      minutes: 5,
      blocks: [
        p("A **program** is a list of instructions for the computer. Python reads them from top to bottom, one line at a time."),
        p("The `print()` function shows something on the screen. Put text inside quotes. Press **Run** to try it:"),
        code(py`
print("Hello, World!")
print("Python is fun")
print(2 + 3)
`),
        p("Text in quotes is called a **string**. Numbers do not need quotes. Python works out `2 + 3` first, then prints `5`."),
        tip("Lines that start with `#` are **comments**. Python ignores them. Use them to leave notes for people reading your code."),
        code(py`
# This line is a comment, Python skips it
print("Comments help humans")  # comments can go at the end too
`),
      ],
      exercise: {
        prompt: "Print two lines: first `Hello, World!`, then `I am learning Python`.",
        starter: py`
# Write your code below
`,
        hint: "Use print() twice. Put each sentence inside quotes, exactly as written.",
        solution: py`
print("Hello, World!")
print("I am learning Python")
`,
        tests: [
          test("First line is Hello, World!", py`
lines = __output__.strip().split("\n")
assert lines[0].strip() == "Hello, World!", "The first line should be exactly: Hello, World!"
`),
          test("Second line is I am learning Python", py`
lines = __output__.strip().split("\n")
assert len(lines) >= 2 and lines[1].strip() == "I am learning Python", "The second line should be: I am learning Python"
`),
        ],
      },
    },
    {
      id: "variables",
      title: "Variables and types",
      minutes: 8,
      blocks: [
        p("A **variable** is a name that holds a value, like a labelled box. You make one with `=`."),
        code(py`
name = "Ada"
age = 36
height = 1.65
is_student = True

print(name)
print(age + 1)
print(type(height))
`),
        p("Every value has a **type**:"),
        list("`str`: text, like `\"Ada\"`", "`int`: whole numbers, like `36`", "`float`: decimals, like `1.65`", "`bool`: `True` or `False`"),
        h("f-strings"),
        p("Put an `f` before the quotes and you can drop variables into text with `{curly braces}`:"),
        code(py`
name = "Ada"
age = 36
print(f"{name} is {age} years old")
print(f"Next year she will be {age + 1}")
`),
        tip("Use clear names like `total_price`, not `tp`. Variable names can't have spaces and can't start with a number."),
      ],
      exercise: {
        prompt: "Make a variable `name` (a string) and `age` (a whole number). Then print exactly: `My name is <name> and I am <age> years old.` using an f-string.",
        starter: py`
name =
age =
`,
        hint: 'Example: name = "Sam" and age = 20. Then print(f"My name is {name} and I am {age} years old.")',
        solution: py`
name = "Sam"
age = 20
print(f"My name is {name} and I am {age} years old.")
`,
        tests: [
          test("name is a string", py`assert isinstance(name, str) and name, "name should be some text in quotes"`),
          test("age is a whole number", py`assert isinstance(age, int) and not isinstance(age, bool), "age should be a whole number without quotes, like 20"`),
          test("Prints the sentence", py`
want = f"My name is {name} and I am {age} years old."
assert want in __output__, f"Expected to see: {want}"
`),
        ],
      },
    },
    {
      id: "strings",
      title: "Working with text",
      minutes: 10,
      blocks: [
        p("Strings come with handy tools called **methods**. You call them with a dot:"),
        code(py`
word = "Python"
print(word.upper())
print(word.lower())
print(len(word))
print(word.replace("P", "J"))
print("  spaces  ".strip())
`),
        h("Indexing and slicing"),
        p("Each character has a position, starting at **0**. Use `[ ]` to get one, or `[start:end]` for a slice (the end is not included)."),
        code(py`
word = "Python"
print(word[0])     # P
print(word[-1])    # n  (negative counts from the end)
print(word[0:3])   # Pyt
print(word[2:])    # thon
`),
        p("You can join strings with `+` and repeat them with `*`:"),
        code(py`
print("ha" * 3)
print("data" + " " + "science")
print("py" in "python")   # True: is this text inside?
`),
        warn("Strings can't be changed in place. `word.upper()` gives you a **new** string; `word` stays the same unless you save it: `word = word.upper()`."),
      ],
      exercise: {
        prompt: "Given `word = \"python\"`, create `shout` with the word in capitals plus `!` (so `PYTHON!`), and `first3` with the first three letters.",
        starter: py`
word = "python"
shout =
first3 =
`,
        hint: "word.upper() + \"!\" and word[:3]",
        solution: py`
word = "python"
shout = word.upper() + "!"
first3 = word[:3]
`,
        tests: [
          test("shout is PYTHON!", py`assert shout == "PYTHON!", f"shout is {shout!r}, expected 'PYTHON!'"`),
          test("first3 is pyt", py`assert first3 == "pyt", f"first3 is {first3!r}, expected 'pyt'"`),
        ],
      },
    },
    {
      id: "numbers",
      title: "Numbers and maths",
      minutes: 8,
      blocks: [
        p("Python is a great calculator:"),
        code(py`
print(7 + 2)    # add
print(7 - 2)    # subtract
print(7 * 2)    # multiply
print(7 / 2)    # divide: always gives a float, 3.5
print(7 // 2)   # whole-number divide: 3
print(7 % 2)    # remainder: 1
print(7 ** 2)   # power: 49
`),
        p("`%` (remainder) is more useful than it looks. `n % 2 == 0` tells you if a number is even."),
        h("Converting types"),
        code(py`
print(int("42") + 1)       # text to number
print(str(42) + "!")       # number to text
print(round(3.14159, 2))   # 3.14
print(float("2.5") * 2)
`),
        tip("`input()` always gives you a string. Wrap it in `int()` when you need a number: `age = int(input())`."),
      ],
      exercise: {
        prompt: "A film lasts `minutes = 135`. Work out `hours` (whole hours) and `mins` (minutes left over) using `//` and `%`.",
        starter: py`
minutes = 135
hours =
mins =
print(f"{hours}h {mins}m")
`,
        hint: "There are 60 minutes in an hour. 135 // 60 gives whole hours; 135 % 60 gives what is left.",
        solution: py`
minutes = 135
hours = minutes // 60
mins = minutes % 60
print(f"{hours}h {mins}m")
`,
        tests: [
          test("hours is 2", py`assert hours == 2, f"hours is {hours}, expected 2"`),
          test("mins is 15", py`assert mins == 15, f"mins is {mins}, expected 15"`),
        ],
      },
    },
    {
      id: "functions",
      title: "Functions",
      minutes: 12,
      blocks: [
        p("A **function** is a named, reusable block of code. You define it with `def`, give it inputs (**parameters**) and send back a result with `return`."),
        code(py`
def greet(name):
    return f"Hello, {name}!"

print(greet("Ada"))
print(greet("Linus"))
`),
        p("The code inside a function is **indented** (4 spaces). That indentation is how Python knows what belongs to the function."),
        code(py`
def area(width, height):
    result = width * height
    return result

print(area(3, 4))
print(area(10, 2.5))
`),
        h("Default values"),
        code(py`
def power(base, exp=2):
    return base ** exp

print(power(5))      # uses exp=2 -> 25
print(power(2, 10))  # 1024
`),
        warn("`print` shows a value; `return` hands it back to whoever called the function. Most functions should **return**, so the result can be used again."),
      ],
      exercise: {
        prompt: "Write a function `celsius_to_fahrenheit(c)` that returns the temperature in Fahrenheit. The formula is `c * 9 / 5 + 32`.",
        starter: py`
def celsius_to_fahrenheit(c):
    # your code here
    pass

print(celsius_to_fahrenheit(100))
`,
        hint: "Replace `pass` with: return c * 9 / 5 + 32",
        solution: py`
def celsius_to_fahrenheit(c):
    return c * 9 / 5 + 32

print(celsius_to_fahrenheit(100))
`,
        tests: [
          test("0°C is 32°F", py`assert celsius_to_fahrenheit(0) == 32, f"Got {celsius_to_fahrenheit(0)} for 0"`),
          test("100°C is 212°F", py`assert celsius_to_fahrenheit(100) == 212, f"Got {celsius_to_fahrenheit(100)} for 100"`),
          test("-40°C is -40°F", py`assert celsius_to_fahrenheit(-40) == -40, "Did you return the value (not print it)?"`),
        ],
      },
    },
    {
      id: "conditions",
      title: "Making decisions",
      minutes: 10,
      blocks: [
        p("`if` runs code only when a condition is `True`. Add `elif` (else if) and `else` for other cases."),
        code(py`
temp = 31
if temp > 30:
    print("Hot day")
elif temp > 18:
    print("Nice day")
else:
    print("Bring a jacket")
`),
        p("Comparisons give `True` or `False`:"),
        list("`==` equal, `!=` not equal", "`<`, `>`, `<=`, `>=`", "`and`, `or`, `not` to combine them"),
        code(py`
age = 20
has_ticket = True
if age >= 18 and has_ticket:
    print("Welcome in")
print(5 == 5.0, "a" != "b", not True)
`),
        warn("`=` stores a value. `==` compares two values. Mixing them up is the most common beginner bug."),
      ],
      exercise: {
        prompt: "Write `grade(score)` that returns `\"A\"` for 90 and above, `\"B\"` for 80–89, `\"C\"` for 70–79 and `\"F\"` for anything lower.",
        starter: py`
def grade(score):
    # your code here
    pass
`,
        hint: "Check from the top down: if score >= 90 return \"A\", elif score >= 80 return \"B\", ...",
        solution: py`
def grade(score):
    if score >= 90:
        return "A"
    elif score >= 80:
        return "B"
    elif score >= 70:
        return "C"
    return "F"
`,
        tests: [
          test("95 is A", py`assert grade(95) == "A", f"grade(95) gave {grade(95)!r}"`),
          test("90 is A (edge)", py`assert grade(90) == "A", "Exactly 90 should be an A. Use >= not >"`),
          test("85 is B", py`assert grade(85) == "B", f"grade(85) gave {grade(85)!r}"`),
          test("70 is C", py`assert grade(70) == "C", f"grade(70) gave {grade(70)!r}"`),
          test("12 is F", py`assert grade(12) == "F", f"grade(12) gave {grade(12)!r}"`),
        ],
      },
    },
    {
      id: "loops",
      title: "Loops",
      minutes: 12,
      blocks: [
        p("Loops repeat work. A `for` loop goes through each item in a sequence:"),
        code(py`
for letter in "code":
    print(letter)

for i in range(1, 6):   # 1, 2, 3, 4, 5 (the end is not included)
    print(i * i)
`),
        p("A common pattern is the **accumulator**: start with a value, then update it in the loop."),
        code(py`
total = 0
for n in [4, 8, 15, 16, 23, 42]:
    total = total + n   # or: total += n
print(total)
`),
        h("while loops"),
        p("`while` repeats as long as a condition stays `True`:"),
        code(py`
count = 3
while count > 0:
    print(count)
    count -= 1
print("Lift off!")
`),
        tip("`break` leaves a loop early. `continue` skips to the next round."),
        warn("If the condition of a `while` loop never becomes `False`, it runs forever. Here, a loop that runs too long is stopped after 12 seconds."),
      ],
      exercise: {
        prompt: "Write `count_vowels(text)` that returns how many vowels (a, e, i, o, u) are in the text. Count capitals too.",
        starter: py`
def count_vowels(text):
    count = 0
    # loop over each letter here
    return count
`,
        hint: "Loop with `for ch in text.lower():` and add 1 when `ch in \"aeiou\"`.",
        solution: py`
def count_vowels(text):
    count = 0
    for ch in text.lower():
        if ch in "aeiou":
            count += 1
    return count
`,
        tests: [
          test("hello has 2", py`assert count_vowels("hello") == 2, f"Got {count_vowels('hello')}"`),
          test("Capitals count", py`assert count_vowels("AEIOU") == 5, "Capital vowels should count too. Try text.lower()"`),
          test("No vowels gives 0", py`assert count_vowels("rhythm") == 0`),
          test("A sentence", py`assert count_vowels("Python is Awesome") == 6, f"Got {count_vowels('Python is Awesome')}"`),
        ],
      },
    },
    {
      id: "lists",
      title: "Lists",
      minutes: 12,
      blocks: [
        p("A **list** holds many values in order, inside square brackets."),
        code(py`
fruits = ["apple", "banana", "cherry"]
print(fruits[0])
print(len(fruits))

fruits.append("mango")     # add to the end
fruits.remove("banana")    # remove by value
print(fruits)
print("apple" in fruits)
`),
        p("Lists can be sorted, sliced and looped over:"),
        code(py`
scores = [72, 95, 58, 88]
print(sorted(scores))                # new sorted list
print(max(scores), min(scores), sum(scores))
print(scores[:2])

for s in scores:
    if s >= 70:
        print(s, "pass")
`),
        p("Build a new list by starting empty and appending inside a loop:"),
        code(py`
doubled = []
for n in [1, 2, 3]:
    doubled.append(n * 2)
print(doubled)
`),
      ],
      exercise: {
        prompt: "Write `evens(nums)` that returns a new list with only the even numbers, in the same order.",
        starter: py`
def evens(nums):
    result = []
    # your code here
    return result
`,
        hint: "A number is even when `n % 2 == 0`. Append those to result.",
        solution: py`
def evens(nums):
    result = []
    for n in nums:
        if n % 2 == 0:
            result.append(n)
    return result
`,
        tests: [
          test("Mixed list", py`assert evens([1, 2, 3, 4, 5, 6]) == [2, 4, 6], f"Got {evens([1,2,3,4,5,6])}"`),
          test("No evens", py`assert evens([1, 3, 5]) == []`),
          test("Keeps order and negatives", py`assert evens([10, -4, 7, 0]) == [10, -4, 0], f"Got {evens([10,-4,7,0])}"`),
        ],
      },
      quiz: [
        q("What does `[10, 20, 30][1]` give?", ["10", "20", "30", "An error"], 1, "Positions start at 0, so position 1 is the second item: 20."),
        q("Which adds `\"kiwi\"` to the end of the list `fruits`?", ["fruits.add(\"kiwi\")", "fruits + \"kiwi\"", "fruits.append(\"kiwi\")", "fruits.push(\"kiwi\")"], 2, "Lists use `.append()`. (`push` is JavaScript.)"),
        q("What is `len([\"a\", \"b\", \"c\"])`?", ["2", "3", "4", "\"abc\""], 1, "`len` counts the items: 3."),
      ],
    },
  ],
};
