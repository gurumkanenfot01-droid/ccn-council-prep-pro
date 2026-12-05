# Code Academy

A website for learning **Python, coding and AI skills** by doing. Lessons have runnable examples, and each one ends with an exercise that checks itself or a quick quiz.
Python runs **in the browser** (Pyodide/WebAssembly, hosted by the site itself), so learners install nothing. It works on phones too.

## What's inside
6 tracks, 34 lessons:

| Track | Level | Lessons |
|---|---|---|
| Python Foundations | Beginner | print, variables, strings, numbers, functions, if/else, loops, lists |
| Python Power-ups | Intermediate | dictionaries, tuples & sets, comprehensions, errors, classes, standard library |
| Problem Solving & Algorithms | Intermediate | problem-solving method, binary search & Big O, hash maps (two-sum), recursion |
| Working with Data | Intermediate | CSV, statistics, sorting/filtering/grouping, JSON |
| AI & ML Fundamentals | Intermediate | what AI is, gradient descent, k-nearest neighbours, neurons, model evaluation, how LLMs work, embeddings |
| Building with AI | Advanced | prompt engineering, calling an AI API, RAG, agents & tools, responsible AI |

- **Learn**: each lesson has text, editable/runnable code examples, an exercise with automatic tests, hints and a solution, and a quiz.
- **Playground**: write any Python, with `input()` support and examples. Code is saved on the device.
- **Progress**: XP and levels, day streak, progress per track, badges. Saved in the browser (no account needed).
- Light and dark mode. Code that runs over 12 seconds (e.g. an endless loop) is stopped automatically.

## Run locally
```bash
cd code-academy
npm install
npm run dev        # http://localhost:5173
npm run build      # output in dist/
npm run check      # runs every lesson's examples and solutions through real Python
```

## Put it online (Vercel, free)
1. Open https://vercel.com/new and import the **ccn-council-prep-pro** repository.
2. **Project Name:** e.g. `code-academy`.
3. **Root Directory:** click **Edit** and choose **code-academy**. (Important, otherwise Vercel builds a different app.)
4. Leave the rest as is (Vite, `npm run build`, `dist`) and click **Deploy**.

## Adding or editing lessons
Lessons live in `src/data/tracks/*.js`, one file per track. A lesson looks like:
```js
{
  id: "loops", title: "Loops", minutes: 12,
  blocks: [ p("Text with **bold** and `code`"), code(py`print("hi")`), tip("..."), list("a", "b") ],
  exercise: { prompt, starter, hint, solution, tests: [ test("name", py`assert ...`) ] },  // optional
  quiz: [ q("Question?", ["A", "B", "C"], 1, "Why B is right") ],                         // optional
}
```
Tests are Python `assert`s that run after the learner's code; `__output__` holds what their code printed.
Run `npm run check` after editing, to confirm every solution passes and every starter fails.
