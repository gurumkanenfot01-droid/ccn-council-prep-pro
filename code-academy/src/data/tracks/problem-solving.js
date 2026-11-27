import { py, p, h, code, tip, list, test, q } from "../helpers.js";

export default {
  id: "problem-solving",
  title: "Problem Solving & Algorithms",
  level: "Intermediate",
  color: "orange",
  icon: "Puzzle",
  blurb: "Think like a programmer: break problems down, search, use the right data structure, and recursion.",
  lessons: [
    {
      id: "think",
      title: "How to solve any coding problem",
      minutes: 10,
      blocks: [
        p("Good programmers don't type code straight away. They follow steps:"),
        list(
          "**Understand**: say the problem in your own words. What goes in? What comes out?",
          "**Examples**: write 2–3 small inputs and the answers you expect, including an edge case (empty, zero, one item).",
          "**Plan**: describe the steps in plain words (pseudocode).",
          "**Code**: turn each step into Python.",
          "**Test**: run your examples. Fix, then simplify.",
        ),
        p("Example: *is a word a palindrome* (the same backwards, like “level”)?"),
        code(py`
# Plan: clean the text (lowercase, no spaces), then compare it to its reverse.
def is_palindrome(text):
    clean = text.lower().replace(" ", "")
    return clean == clean[::-1]   # [::-1] reverses a string

print(is_palindrome("Level"))
print(is_palindrome("Never odd or even"))
print(is_palindrome("Python"))
`),
        tip("Stuck? Print your variables at each step. Seeing the values usually shows you the bug."),
      ],
      exercise: {
        prompt: "Write `fizzbuzz(n)` that returns a list for 1 to n: multiples of 3 become `\"Fizz\"`, multiples of 5 become `\"Buzz\"`, multiples of both become `\"FizzBuzz\"`, and every other number stays as the number.",
        starter: py`
def fizzbuzz(n):
    result = []
    for i in range(1, n + 1):
        pass
    return result

print(fizzbuzz(15))
`,
        hint: "Check `i % 15 == 0` (both) first, then 3, then 5, else append i.",
        solution: py`
def fizzbuzz(n):
    result = []
    for i in range(1, n + 1):
        if i % 15 == 0:
            result.append("FizzBuzz")
        elif i % 3 == 0:
            result.append("Fizz")
        elif i % 5 == 0:
            result.append("Buzz")
        else:
            result.append(i)
    return result

print(fizzbuzz(15))
`,
        tests: [
          test("First five", py`assert fizzbuzz(5) == [1, 2, "Fizz", 4, "Buzz"], f"Got {fizzbuzz(5)}"`),
          test("15 is FizzBuzz", py`assert fizzbuzz(15)[-1] == "FizzBuzz", "Check for both 3 and 5 first"`),
          test("Length is n", py`assert len(fizzbuzz(30)) == 30`),
        ],
      },
    },
    {
      id: "searching",
      title: "Searching and Big O",
      minutes: 14,
      blocks: [
        p("**Linear search** checks every item one by one. With 1,000,000 items, that can be 1,000,000 checks. We say it is **O(n)**: the work grows with the size of the input."),
        code(py`
def linear_search(items, target):
    for i, item in enumerate(items):
        if item == target:
            return i
    return -1

print(linear_search([4, 8, 15, 16, 23, 42], 23))
`),
        h("Binary search"),
        p("If the list is **sorted**, you can do far better. Look at the middle: if the target is bigger, throw away the left half; if smaller, the right half. Repeat. That is **O(log n)**: 1,000,000 items need only about 20 checks."),
        code(py`
nums = list(range(0, 1_000_000, 3))
steps = 0
low, high, target = 0, len(nums) - 1, 299_997
while low <= high:
    steps += 1
    mid = (low + high) // 2
    if nums[mid] == target:
        break
    elif nums[mid] < target:
        low = mid + 1
    else:
        high = mid - 1
print("Found in", steps, "steps out of", len(nums), "items")
`),
        list("**O(1)**: constant, like a dictionary lookup", "**O(log n)**: halving each step, like binary search", "**O(n)**: one pass through the data", "**O(n²)**: a loop inside a loop. It gets slow fast."),
      ],
      exercise: {
        prompt: "Write `binary_search(nums, target)` for a sorted list. Return the index of `target`, or `-1` if it is not there.",
        starter: py`
def binary_search(nums, target):
    low, high = 0, len(nums) - 1
    # while low <= high:
    #     find the middle, compare nums[mid] with target,
    #     then move low or high to throw away half
    return -1
`,
        hint: "If nums[mid] == target return mid. If nums[mid] < target set low = mid + 1, else high = mid - 1.",
        solution: py`
def binary_search(nums, target):
    low, high = 0, len(nums) - 1
    while low <= high:
        mid = (low + high) // 2
        if nums[mid] == target:
            return mid
        elif nums[mid] < target:
            low = mid + 1
        else:
            high = mid - 1
    return -1
`,
        tests: [
          test("Finds a middle item", py`assert binary_search([1, 3, 5, 7, 9, 11], 7) == 3`),
          test("Finds first and last", py`assert binary_search([1, 3, 5], 1) == 0 and binary_search([1, 3, 5], 5) == 2`),
          test("Missing gives -1", py`assert binary_search([2, 4, 6], 5) == -1`),
          test("Empty list", py`assert binary_search([], 1) == -1`),
          test("Fast on big lists", py`
big = list(range(2_000_000))
assert binary_search(big, 1_999_999) == 1_999_999
`),
        ],
      },
    },
    {
      id: "hashmaps",
      title: "The right data structure",
      minutes: 12,
      blocks: [
        p("Many problems become easy with a dictionary. Classic interview question, **two sum**: find two numbers in a list that add up to a target."),
        p("The slow way checks every pair (a loop in a loop, O(n²)):"),
        code(py`
def two_sum_slow(nums, target):
    for i in range(len(nums)):
        for j in range(i + 1, len(nums)):
            if nums[i] + nums[j] == target:
                return (i, j)
`),
        p("The fast way: as you walk through the list, remember each number's position in a dictionary. For each new number, ask: *have I already seen the number that would complete the pair?* That is one pass: O(n)."),
        tip("When you catch yourself writing a loop inside a loop to *find* something, ask: “Could a dictionary or set remember it for me?”"),
      ],
      exercise: {
        prompt: "Write `two_sum(nums, target)` that returns a tuple `(i, j)` of the two positions (i < j) whose numbers add up to target. Use a dictionary for one pass. Return `None` if there is no pair.",
        starter: py`
def two_sum(nums, target):
    seen = {}   # number -> index
    for i, n in enumerate(nums):
        pass
    return None
`,
        hint: "need = target - n. If need in seen: return (seen[need], i). Then store seen[n] = i.",
        solution: py`
def two_sum(nums, target):
    seen = {}
    for i, n in enumerate(nums):
        need = target - n
        if need in seen:
            return (seen[need], i)
        seen[n] = i
    return None
`,
        tests: [
          test("Basic", py`assert two_sum([2, 7, 11, 15], 9) == (0, 1), f"Got {two_sum([2,7,11,15], 9)}"`),
          test("Later pair", py`assert two_sum([3, 2, 4], 6) == (1, 2), f"Got {two_sum([3,2,4], 6)}"`),
          test("No pair gives None", py`assert two_sum([1, 2], 10) is None`),
          test("Fast on big input", py`
nums = list(range(300_000))
assert two_sum(nums, 599_997) == (299_998, 299_999)
`),
        ],
      },
    },
    {
      id: "recursion",
      title: "Recursion",
      minutes: 12,
      blocks: [
        p("A **recursive** function calls itself on a smaller version of the problem. It needs a **base case** that stops it."),
        code(py`
def factorial(n):
    if n <= 1:          # base case
        return 1
    return n * factorial(n - 1)   # smaller problem

print(factorial(5))   # 5 * 4 * 3 * 2 * 1 = 120
`),
        p("Recursion shines for things that are nested, like folders inside folders, or lists inside lists:"),
        code(py`
def total(nested):
    s = 0
    for item in nested:
        if isinstance(item, list):
            s += total(item)    # go deeper
        else:
            s += item
    return s

print(total([1, [2, 3], [4, [5, 6]]]))
`),
        tip("No base case means the function calls itself forever, and Python stops it with a `RecursionError`."),
      ],
      exercise: {
        prompt: "Write `flatten(nested)` that turns a list with lists inside it (at any depth) into one flat list, keeping the order.",
        starter: py`
def flatten(nested):
    result = []
    # your code here
    return result
`,
        hint: "For each item: if it is a list, `result.extend(flatten(item))`; else `result.append(item)`.",
        solution: py`
def flatten(nested):
    result = []
    for item in nested:
        if isinstance(item, list):
            result.extend(flatten(item))
        else:
            result.append(item)
    return result
`,
        tests: [
          test("One level", py`assert flatten([1, [2, 3], 4]) == [1, 2, 3, 4], f"Got {flatten([1,[2,3],4])}"`),
          test("Deep", py`assert flatten([1, [2, [3, [4, [5]]]]]) == [1, 2, 3, 4, 5]`),
          test("Already flat", py`assert flatten([1, 2]) == [1, 2]`),
          test("Empty lists", py`assert flatten([[], [[]], 7]) == [7]`),
        ],
      },
      quiz: [
        q("Binary search only works when the list is…", ["short", "sorted", "made of strings", "unique"], 1, "It throws away half each step, which only makes sense if the items are in order."),
        q("A loop inside a loop over the same list is usually…", ["O(1)", "O(log n)", "O(n)", "O(n²)"], 3, "For each of n items you do n more steps: n × n."),
        q("What must every recursive function have?", ["A loop", "A base case", "A class", "Two parameters"], 1, "The base case stops the calls; without it, it never ends."),
      ],
    },
  ],
};
