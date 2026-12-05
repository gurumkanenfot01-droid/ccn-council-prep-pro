import { py, p, h, code, tip, list, test } from "../helpers.js";

export default {
  id: "data",
  title: "Working with Data",
  level: "Intermediate",
  color: "teal",
  icon: "Table",
  blurb: "Read CSV and JSON, summarise numbers, sort, filter and group: the daily work of data and AI jobs.",
  lessons: [
    {
      id: "csv",
      title: "Reading CSV data",
      minutes: 12,
      blocks: [
        p("**CSV** (comma-separated values) is the most common data format. Each line is a row; commas split the columns. The first line is usually the header."),
        p("Python's `csv` module reads it for you. `DictReader` turns each row into a dictionary using the header names. (Here we read from a string with `io.StringIO`; with a real file you would use `open(\"sales.csv\")`.)"),
        code(py`
import csv, io

data = """name,city,sales
Amara,Lagos,120
Ben,Accra,95
Chen,Lagos,210
"""

rows = list(csv.DictReader(io.StringIO(data)))
for row in rows:
    print(row["name"], "sold", row["sales"])
print(rows[0])
`),
        tip("CSV values always come in as **strings**. Convert with `int()` or `float()` before doing maths."),
      ],
      exercise: {
        prompt: "Write `total_sales(csv_text)` that reads the CSV text and returns the sum of the `sales` column as a number.",
        starter: py`
import csv, io

def total_sales(csv_text):
    rows = csv.DictReader(io.StringIO(csv_text))
    # add up the sales
    pass

sample = """name,city,sales
Amara,Lagos,120
Ben,Accra,95
"""
print(total_sales(sample))
`,
        hint: "return sum(int(r[\"sales\"]) for r in rows) — or use a loop with a total.",
        solution: py`
import csv, io

def total_sales(csv_text):
    rows = csv.DictReader(io.StringIO(csv_text))
    return sum(int(r["sales"]) for r in rows)

sample = """name,city,sales
Amara,Lagos,120
Ben,Accra,95
"""
print(total_sales(sample))
`,
        tests: [
          test("Sample adds to 215", py`assert total_sales("name,city,sales\nA,X,120\nB,Y,95\n") == 215`),
          test("Returns a number", py`assert isinstance(total_sales("name,city,sales\nA,X,5\n"), (int, float)), "Convert the strings with int()"`),
          test("Header only gives 0", py`assert total_sales("name,city,sales\n") == 0`),
        ],
      },
    },
    {
      id: "stats",
      title: "Summary statistics",
      minutes: 10,
      blocks: [
        p("Before training any AI model, data scientists **look at the numbers**. The basics:"),
        list("**mean**: the average (sum ÷ count)", "**median**: the middle value when sorted. Not pulled around by extreme values.", "**min / max / range**", "**standard deviation**: how spread out the values are"),
        code(py`
import statistics as st

salaries = [32, 35, 38, 41, 45, 250]   # in thousands; one CEO!
print("mean:", round(st.mean(salaries), 1))
print("median:", st.median(salaries))
print("stdev:", round(st.stdev(salaries), 1))
`),
        p("See how one large value pulls the mean far up, but the median stays honest? That is why reports often use the median for incomes and house prices."),
      ],
      exercise: {
        prompt: "Write `summarize(nums)` that returns a dict with keys `min`, `max` and `mean` (mean rounded to 2 decimals). Don't use the statistics module this time.",
        starter: py`
def summarize(nums):
    return {"min": None, "max": None, "mean": None}
`,
        hint: "min(nums), max(nums), round(sum(nums) / len(nums), 2)",
        solution: py`
def summarize(nums):
    return {"min": min(nums), "max": max(nums), "mean": round(sum(nums) / len(nums), 2)}
`,
        tests: [
          test("Simple numbers", py`assert summarize([1, 2, 3, 4]) == {"min": 1, "max": 4, "mean": 2.5}, f"Got {summarize([1,2,3,4])}"`),
          test("Rounds the mean", py`assert summarize([1, 2, 2])["mean"] == 1.67, "Round the mean to 2 decimals"`),
        ],
      },
    },
    {
      id: "grouping",
      title: "Sorting, filtering, grouping",
      minutes: 12,
      blocks: [
        p("`sorted()` takes a `key`: a function that says *what to sort by*. A `lambda` is a tiny one-line function."),
        code(py`
people = [
    {"name": "Amara", "city": "Lagos", "score": 88},
    {"name": "Ben", "city": "Accra", "score": 72},
    {"name": "Chen", "city": "Lagos", "score": 95},
]
best_first = sorted(people, key=lambda p: p["score"], reverse=True)
print([p["name"] for p in best_first])

lagos = [p for p in people if p["city"] == "Lagos"]   # filter
print(len(lagos), "people in Lagos")
`),
        h("Grouping"),
        p("To get a number *per group* (like average score per city), collect values in a dictionary of lists:"),
        code(py`
people = [
    {"name": "Amara", "city": "Lagos", "score": 88},
    {"name": "Ben", "city": "Accra", "score": 72},
    {"name": "Chen", "city": "Lagos", "score": 95},
]
groups = {}
for p in people:
    groups.setdefault(p["city"], []).append(p["score"])
print(groups)
print({city: sum(s) / len(s) for city, s in groups.items()})
`),
        tip("This is exactly what `GROUP BY` does in SQL and `groupby` does in pandas. Learn it once here and you will recognise it everywhere."),
      ],
      exercise: {
        prompt: "Write `average_by(rows, group_key, value_key)` that returns a dict of each group and the average of its values, rounded to 1 decimal.",
        starter: py`
def average_by(rows, group_key, value_key):
    groups = {}
    # collect values per group, then average
    return {}
`,
        hint: "groups.setdefault(r[group_key], []).append(r[value_key]); then {k: round(sum(v)/len(v), 1) for k, v in groups.items()}",
        solution: py`
def average_by(rows, group_key, value_key):
    groups = {}
    for r in rows:
        groups.setdefault(r[group_key], []).append(r[value_key])
    return {k: round(sum(v) / len(v), 1) for k, v in groups.items()}
`,
        tests: [
          test("Average per city", py`
rows = [{"city": "Lagos", "score": 88}, {"city": "Accra", "score": 72}, {"city": "Lagos", "score": 95}]
assert average_by(rows, "city", "score") == {"Lagos": 91.5, "Accra": 72.0}, f"Got {average_by(rows, 'city', 'score')}"
`),
          test("Works with other keys", py`
rows = [{"t": "a", "v": 1}, {"t": "a", "v": 2}, {"t": "b", "v": 10}]
assert average_by(rows, "t", "v") == {"a": 1.5, "b": 10.0}
`),
        ],
      },
    },
    {
      id: "json",
      title: "JSON and APIs",
      minutes: 10,
      blocks: [
        p("**JSON** is how web services and AI APIs send data. It looks almost exactly like Python dictionaries and lists."),
        code(py`
import json

text = '{"user": "ada", "skills": ["python", "ai"], "active": true}'
data = json.loads(text)      # JSON text -> Python
print(data["skills"][1])

back = json.dumps(data, indent=2)   # Python -> JSON text
print(back)
`),
        list("JSON `true/false/null` become Python `True/False/None`", "`json.loads` reads a string; `json.load` reads a file", "When you call an API (including an AI model), you send JSON and get JSON back"),
      ],
      exercise: {
        prompt: "Write `active_names(json_text)`. The text is a JSON list of users like `{\"name\": \"Ada\", \"active\": true}`. Return a list of the names of active users, in order.",
        starter: py`
import json

def active_names(json_text):
    users = json.loads(json_text)
    return []
`,
        hint: "[u[\"name\"] for u in users if u[\"active\"]]",
        solution: py`
import json

def active_names(json_text):
    users = json.loads(json_text)
    return [u["name"] for u in users if u["active"]]
`,
        tests: [
          test("Filters active users", py`assert active_names('[{"name":"Ada","active":true},{"name":"Bob","active":false},{"name":"Cy","active":true}]') == ["Ada", "Cy"]`),
          test("Empty list", py`assert active_names("[]") == []`),
        ],
      },
    },
  ],
};
