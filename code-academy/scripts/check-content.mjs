// Checks every lesson: examples run, solutions pass all tests, starters don't.
import { loadPyodide } from "pyodide";
import { LESSONS } from "../src/data/curriculum.js";

const py = await loadPyodide();
let out = [];
py.setStdout({ batched: (s) => out.push(s) });
py.setStderr({ batched: (s) => out.push(s) });

async function run(code, tests) {
  out = [];
  const ns = py.globals.get("dict")();
  let error = null;
  try { await py.runPythonAsync(code, { globals: ns }); } catch (e) { error = String(e.message).trim().split("\n").pop(); }
  ns.set("__output__", out.join("\n"));
  const results = [];
  for (const t of tests || []) {
    if (error) { results.push(false); continue; }
    try { await py.runPythonAsync(t.code, { globals: ns }); results.push(true); } catch { results.push(false); }
  }
  ns.destroy();
  return { error, results };
}

let problems = 0;
for (const l of LESSONS) {
  for (const b of l.blocks.filter((b) => b.t === "code" && b.run !== false)) {
    const r = await run(b.x);
    if (r.error) { problems++; console.log(`✗ ${l.key} example: ${r.error}`); }
  }
  const ex = l.exercise;
  if (ex) {
    const s = await run(ex.solution, ex.tests);
    if (s.error || s.results.includes(false)) { problems++; console.log(`✗ ${l.key} solution fails`, s.error || s.results); }
    const st = await run(ex.starter, ex.tests);
    if (!st.results.includes(false)) { problems++; console.log(`✗ ${l.key} starter already passes`); }
  }
  for (const qq of l.quiz || []) if (!(qq.answer in qq.options)) { problems++; console.log(`✗ ${l.key} quiz answer out of range`); }
}
console.log(`${LESSONS.length} lessons checked, ${problems} problem(s)`);
process.exit(problems ? 1 : 0);
