import { py, p, h, code, tip, warn, list, test, q } from "../helpers.js";

export default {
  id: "python-next",
  title: "Python Power-ups",
  level: "Intermediate",
  color: "blue",
  icon: "Zap",
  blurb: "Dictionaries, sets, comprehensions, error handling, classes and the standard library.",
  lessons: [
    {
      id: "dicts",
      title: "Dictionaries",
      minutes: 12,
      blocks: [
        p("A **dictionary** stores **key → value** pairs. Look things up by key instead of by position."),
        code(py`
person = {"name": "Grace", "language": "COBOL", "year": 1959}
print(person["name"])
person["year"] = 1960        # change a value
person["country"] = "USA"    # add a new key
print(person)
print(person.get("email", "no email"))  # safe lookup with a default
`),
        p("Loop through keys and values together with `.items()`:"),
        code(py`
stock = {"apples": 5, "pears": 0, "plums": 12}
for fruit, count in stock.items():
    if count == 0:
        print(fruit, "is sold out")
`),
        h("Counting with a dictionary"),
        p("A classic pattern: use a dictionary to count how often things appear."),
        code(py`
counts = {}
for ch in "banana":
    counts[ch] = counts.get(ch, 0) + 1
print(counts)
`),
        tip("Keys must be unique and unchangeable (strings, numbers, tuples). Values can be anything, even lists or other dictionaries."),
      ],
      exercise: {
        prompt: "Write `word_count(text)` that returns a dictionary of each word (lowercased) and how many times it appears. Split on spaces.",
        starter: py`
def word_count(text):
    counts = {}
    # your code here
    return counts

print(word_count("the cat and the hat"))
`,
        hint: "Loop over `text.lower().split()` and use `counts[w] = counts.get(w, 0) + 1`.",
        solution: py`
def word_count(text):
    counts = {}
    for w in text.lower().split():
        counts[w] = counts.get(w, 0) + 1
    return counts

print(word_count("the cat and the hat"))
`,
        tests: [
          test("Counts repeated words", py`assert word_count("the cat and the hat") == {"the": 2, "cat": 1, "and": 1, "hat": 1}, f"Got {word_count('the cat and the hat')}"`),
          test("Ignores capitals", py`assert word_count("Go go GO") == {"go": 3}, "Lowercase the words first"`),
          test("Empty text", py`assert word_count("") == {}`),
        ],
      },
    },
    {
      id: "tuples-sets",
      title: "Tuples and sets",
      minutes: 8,
      blocks: [
        p("A **tuple** is like a list that can't be changed. Use it for fixed groups of values, like coordinates."),
        code(py`
point = (3, 4)
x, y = point          # "unpacking"
print(x, y)

def min_max(nums):
    return min(nums), max(nums)   # returns a tuple

low, high = min_max([5, 1, 9])
print(low, high)
`),
        p("A **set** holds unique items with no order. It is perfect for removing duplicates and comparing groups."),
        code(py`
tags = {"python", "ai", "python", "data"}
print(tags)                 # duplicates are gone

a = {"python", "sql", "excel"}
b = {"python", "ai", "sql"}
print(a & b)   # in both: intersection
print(a | b)   # in either: union
print(a - b)   # in a but not b
`),
        tip("Checking `x in some_set` is very fast, even with millions of items. With a list, Python has to look at each item."),
      ],
      exercise: {
        prompt: "Write `common(a, b)` that returns a **sorted list** of the items found in both lists, with no duplicates.",
        starter: py`
def common(a, b):
    # your code here
    pass
`,
        hint: "Turn both into sets, use `&`, then wrap in `sorted(...)`.",
        solution: py`
def common(a, b):
    return sorted(set(a) & set(b))
`,
        tests: [
          test("Basic overlap", py`assert common([1, 2, 3, 4], [3, 4, 5]) == [3, 4], f"Got {common([1,2,3,4],[3,4,5])}"`),
          test("No duplicates", py`assert common(["a", "a", "b"], ["a", "c", "a"]) == ["a"]`),
          test("Returns a list", py`assert isinstance(common([1], [1]), list), "Return a list (use sorted)"`),
        ],
      },
    },
    {
      id: "comprehensions",
      title: "Comprehensions",
      minutes: 10,
      blocks: [
        p("A **list comprehension** builds a list in one line. It reads like English: *“n squared, for each n in this range”*."),
        code(py`
squares = [n * n for n in range(1, 6)]
print(squares)

# with a filter
evens = [n for n in range(10) if n % 2 == 0]
print(evens)

names = ["ada", "grace", "alan"]
print([name.title() for name in names])
`),
        p("The same idea works for dictionaries and sets:"),
        code(py`
words = ["python", "ai", "data"]
lengths = {w: len(w) for w in words}
print(lengths)

first_letters = {w[0] for w in words}
print(first_letters)
`),
        tip("If a comprehension gets hard to read, use a normal loop instead. Clear code beats clever code."),
      ],
      exercise: {
        prompt: "Using comprehensions, write `squares(n)` that returns `[1, 4, 9, ..., n*n]`, and `lengths(words)` that returns a dict of each word and its length.",
        starter: py`
def squares(n):
    return []

def lengths(words):
    return {}
`,
        hint: "[i * i for i in range(1, n + 1)] and {w: len(w) for w in words}",
        solution: py`
def squares(n):
    return [i * i for i in range(1, n + 1)]

def lengths(words):
    return {w: len(w) for w in words}
`,
        tests: [
          test("squares(4)", py`assert squares(4) == [1, 4, 9, 16], f"Got {squares(4)}"`),
          test("squares(0) is empty", py`assert squares(0) == []`),
          test("lengths", py`assert lengths(["hi", "code"]) == {"hi": 2, "code": 4}, f"Got {lengths(['hi','code'])}"`),
        ],
      },
    },
    {
      id: "errors",
      title: "Handling errors",
      minutes: 10,
      blocks: [
        p("When something goes wrong, Python raises an **exception**. Read the last line of the error first: it names the problem."),
        list("`NameError`: a name you used doesn't exist (often a typo)", "`TypeError`: wrong type, like `\"3\" + 4`", "`ValueError`: right type, bad value, like `int(\"hello\")`", "`ZeroDivisionError`, `KeyError`, `IndexError`"),
        p("Use `try` / `except` to handle errors you expect, instead of crashing:"),
        code(py`
for text in ["42", "hello", "7"]:
    try:
        number = int(text)
        print("Got", number)
    except ValueError:
        print(f"'{text}' is not a number")
`),
        h("Raising your own errors"),
        code(py`
def set_age(age):
    if age < 0:
        raise ValueError("Age can't be negative")
    return age

try:
    set_age(-5)
except ValueError as e:
    print("Problem:", e)
`),
        warn("Avoid a bare `except:` that catches everything. It hides real bugs. Catch the specific error you expect."),
      ],
      exercise: {
        prompt: "Write `safe_divide(a, b)` that returns `a / b`, or `None` if `b` is 0. Then write `to_int(text)` that returns the number, or `0` if the text isn't a number.",
        starter: py`
def safe_divide(a, b):
    pass

def to_int(text):
    pass
`,
        hint: "Use try: return int(text) / except ValueError: return 0. For divide, catch ZeroDivisionError (or check b == 0).",
        solution: py`
def safe_divide(a, b):
    try:
        return a / b
    except ZeroDivisionError:
        return None

def to_int(text):
    try:
        return int(text)
    except ValueError:
        return 0
`,
        tests: [
          test("10 / 2 = 5", py`assert safe_divide(10, 2) == 5`),
          test("Divide by zero gives None", py`assert safe_divide(1, 0) is None, "Return None when b is 0"`),
          test("to_int('12') is 12", py`assert to_int("12") == 12`),
          test("to_int('abc') is 0", py`assert to_int("abc") == 0, "Catch ValueError and return 0"`),
        ],
      },
    },
    {
      id: "classes",
      title: "Classes and objects",
      minutes: 15,
      blocks: [
        p("A **class** is a blueprint. It bundles data (**attributes**) and behaviour (**methods**) together. Each thing made from it is an **object**."),
        code(py`
class Dog:
    def __init__(self, name, tricks=None):
        self.name = name
        self.tricks = tricks or []

    def learn(self, trick):
        self.tricks.append(trick)

    def show_off(self):
        return f"{self.name} can: {', '.join(self.tricks)}"

rex = Dog("Rex")
rex.learn("sit")
rex.learn("roll over")
print(rex.show_off())
`),
        list("`__init__` runs when you create an object. It sets up the attributes.", "`self` means *this particular object*. Every method takes it first."),
        h("Inheritance"),
        p("A class can build on another one and change only what's different:"),
        code(py`
class Animal:
    def __init__(self, name):
        self.name = name
    def speak(self):
        return "..."

class Cat(Animal):
    def speak(self):
        return f"{self.name} says meow"

print(Cat("Tom").speak())
`),
      ],
      exercise: {
        prompt: "Create a `BankAccount` class. It starts with `balance = 0` (or a starting amount). `deposit(amount)` adds money. `withdraw(amount)` takes money out, but raises `ValueError` if there isn't enough.",
        starter: py`
class BankAccount:
    def __init__(self, balance=0):
        self.balance = balance

    def deposit(self, amount):
        pass

    def withdraw(self, amount):
        pass
`,
        hint: "In withdraw: if amount > self.balance: raise ValueError(\"Not enough money\"). Otherwise subtract.",
        solution: py`
class BankAccount:
    def __init__(self, balance=0):
        self.balance = balance

    def deposit(self, amount):
        self.balance += amount

    def withdraw(self, amount):
        if amount > self.balance:
            raise ValueError("Not enough money")
        self.balance -= amount
`,
        tests: [
          test("Starts at 0", py`assert BankAccount().balance == 0`),
          test("Deposit adds", py`
acc = BankAccount()
acc.deposit(50)
acc.deposit(25)
assert acc.balance == 75, f"Balance is {acc.balance}, expected 75"
`),
          test("Withdraw subtracts", py`
acc = BankAccount(100)
acc.withdraw(30)
assert acc.balance == 70, f"Balance is {acc.balance}, expected 70"
`),
          test("Overdraw raises ValueError", py`
acc = BankAccount(10)
try:
    acc.withdraw(50)
    assert False, "Withdrawing too much should raise ValueError"
except ValueError:
    pass
assert acc.balance == 10, "The balance should not change when withdraw fails"
`),
        ],
      },
    },
    {
      id: "stdlib",
      title: "The standard library",
      minutes: 10,
      blocks: [
        p("Python comes with *batteries included*: hundreds of ready-made modules. Bring one in with `import`."),
        code(py`
import math
import random
from datetime import date

print(math.sqrt(144), math.pi)
print(random.choice(["rock", "paper", "scissors"]))
print(date.today().year)
`),
        h("collections.Counter"),
        p("`Counter` counts things for you, and finds the most common ones:"),
        code(py`
from collections import Counter

votes = ["cat", "dog", "cat", "fish", "cat", "dog"]
c = Counter(votes)
print(c)
print(c.most_common(1))   # [('cat', 3)]
`),
        tip("Before writing something complicated, search *“python standard library <task>”*. It is often already there: `json`, `csv`, `re`, `itertools`, `statistics`, `pathlib`…"),
      ],
      exercise: {
        prompt: "Write `most_common_word(text)` that returns the most frequent word (lowercased) using `Counter`.",
        starter: py`
from collections import Counter

def most_common_word(text):
    pass
`,
        hint: "Counter(text.lower().split()).most_common(1) gives [(word, count)]. Return the word: [0][0].",
        solution: py`
from collections import Counter

def most_common_word(text):
    return Counter(text.lower().split()).most_common(1)[0][0]
`,
        tests: [
          test("Finds the winner", py`assert most_common_word("to be or not to be to") == "to", f"Got {most_common_word('to be or not to be to')!r}"`),
          test("Ignores capitals", py`assert most_common_word("AI ai Data") == "ai"`),
        ],
      },
      quiz: [
        q("Which data type would you use to look up a phone number by a person's name?", ["list", "tuple", "dictionary", "set"], 2, "A dictionary maps a key (the name) to a value (the number)."),
        q("What does `{1, 2, 2, 3}` become?", ["{1, 2, 2, 3}", "{1, 2, 3}", "[1, 2, 3]", "An error"], 1, "Sets keep only unique items."),
        q("`int(\"hello\")` raises which error?", ["TypeError", "NameError", "ValueError", "KeyError"], 2, "The type (string) is fine, but the value can't become a number: ValueError."),
      ],
    },
  ],
};
