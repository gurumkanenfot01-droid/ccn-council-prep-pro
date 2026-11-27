import { useEffect, useState } from "react";
import { Play, Loader2, Trash2 } from "lucide-react";
import Editor from "../components/Editor.jsx";
import Output from "../components/Output.jsx";
import { runPython } from "../lib/python.js";
import { usePythonStatus } from "./Lesson.jsx";

const EXAMPLES = {
  "Hello": `name = input("What's your name? ")
print(f"Hello, {name}! Welcome to Python.")`,
  "Guess the number": `import random

secret = random.randint(1, 10)
guesses = [3, 7, 5, 9, 1, 2, 4, 6, 8, 10]   # pretend player
for tries, g in enumerate(guesses, start=1):
    if g == secret:
        print(f"Got it! {secret} in {tries} tries")
        break
    print(g, "is too", "low" if g < secret else "high")`,
  "Text stats": `from collections import Counter

text = """Python is easy to learn. Python is used for AI,
data science, the web and automation. Learn Python!"""

words = [w.strip(".,!").lower() for w in text.split()]
print("words:", len(words))
print("unique:", len(set(words)))
print("top 3:", Counter(words).most_common(3))`,
  "Mini neural net": `import math, random
random.seed(1)

# Learn OR from examples with a single neuron
data = [([0, 0], 0), ([0, 1], 1), ([1, 0], 1), ([1, 1], 1)]
w = [random.uniform(-1, 1) for _ in range(2)]
b = 0.0
sig = lambda z: 1 / (1 + math.exp(-z))

for epoch in range(2000):
    for x, y in data:
        out = sig(w[0]*x[0] + w[1]*x[1] + b)
        grad = (out - y) * out * (1 - out)
        w = [wi - 0.5 * grad * xi for wi, xi in zip(w, x)]
        b -= 0.5 * grad

for x, y in data:
    print(x, "->", round(sig(w[0]*x[0] + w[1]*x[1] + b), 3), "(want", y, ")")`,
  "Draw a chart": `sales = {"Mon": 12, "Tue": 18, "Wed": 7, "Thu": 22, "Fri": 15}
top = max(sales.values())
for day, n in sales.items():
    bar = "█" * round(n / top * 30)
    print(f"{day} {bar} {n}")`,
};
const KEY = "ca-playground";

export default function Playground() {
  const ready = usePythonStatus();
  const [src, setSrc] = useState(() => { try { return localStorage.getItem(KEY) || EXAMPLES["Draw a chart"]; } catch { return EXAMPLES["Draw a chart"]; } });
  const [stdin, setStdin] = useState("Ada");
  const [result, setResult] = useState(null);
  const [busy, setBusy] = useState(false);

  useEffect(() => { try { localStorage.setItem(KEY, src); } catch { /* ignore */ } }, [src]);

  const run = async () => { setBusy(true); setResult(await runPython(src, { stdin })); setBusy(false); };

  return (
    <div style={{ marginTop: 32 }}>
      <div className="row wrap">
        <div className="grow">
          <div className="eyebrow">Playground</div>
          <h1 style={{ fontSize: "2.2rem", marginTop: 6 }}>Write any Python</h1>
          <p className="muted" style={{ margin: "6px 0 0" }}>A free space to experiment. Your code is saved on this device.</p>
        </div>
        {!ready && <span className="chip"><Loader2 size={13} className="spin" /> Starting Python…</span>}
      </div>
      <div className="ex-list" style={{ marginTop: 18 }}>
        <span className="faint" style={{ alignSelf: "center", fontSize: ".85rem" }}>Load an example:</span>
        {Object.keys(EXAMPLES).map((k) => <button key={k} className="btn sm" onClick={() => { setSrc(EXAMPLES[k]); setResult(null); }}>{k}</button>)}
      </div>
      <div className="play">
        <div>
          <Editor value={src} onChange={setSrc} onRun={run} minLines={18} />
          <div className="runner-bar">
            <button className="btn primary" onClick={run} disabled={busy}><Play size={16} /> Run</button>
            <button className="btn ghost" onClick={() => { setSrc(""); setResult(null); }}><Trash2 size={15} /> Clear</button>
            <span className="faint" style={{ fontSize: ".8rem" }}>Ctrl+Enter to run</span>
          </div>
        </div>
        <div>
          <label className="faint" style={{ fontSize: ".85rem", fontWeight: 600 }} htmlFor="stdin">Input for <code className="inline-code">input()</code>, one answer per line</label>
          <textarea id="stdin" className="input-box" value={stdin} onChange={(e) => setStdin(e.target.value)} style={{ marginTop: 6 }} />
          <Output result={result} running={busy} />
          {!result && !busy && <div className="output faint">Press Run to see the output here.</div>}
          <p className="faint" style={{ fontSize: ".82rem" }}>Runs real Python 3 (Pyodide) in your browser, with the full standard library. Code that runs longer than 12 seconds is stopped.</p>
        </div>
      </div>
    </div>
  );
}
