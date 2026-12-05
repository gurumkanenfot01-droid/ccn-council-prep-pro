// Progress lives in localStorage, so the site works with no account.
import { useSyncExternalStore } from "react";

const KEY = "code-academy-v1";
const empty = { done: {}, quiz: {}, xp: 0, days: [], code: {}, last: null };
let state = load();
const subs = new Set();

function load() {
  try { return { ...empty, ...JSON.parse(localStorage.getItem(KEY) || "{}") }; } catch { return { ...empty }; }
}
function save() {
  try { localStorage.setItem(KEY, JSON.stringify(state)); } catch { /* private mode */ }
  subs.forEach((f) => f());
}
const today = () => new Date().toISOString().slice(0, 10);

function touchDay() {
  const d = today();
  if (!state.days.includes(d)) state = { ...state, days: [...state.days, d].slice(-400) };
}

export function useProgress() {
  return useSyncExternalStore((f) => { subs.add(f); return () => subs.delete(f); }, () => state);
}

export function completeLesson(id, xp = 50) {
  if (state.done[id]) return false;
  state = { ...state, done: { ...state.done, [id]: Date.now() }, xp: state.xp + xp };
  touchDay();
  save();
  return true;
}
export function saveQuiz(id, score, total) {
  const best = Math.max(score, state.quiz[id]?.score || 0);
  state = { ...state, quiz: { ...state.quiz, [id]: { score: best, total } } };
  touchDay();
  save();
}
export function saveCode(id, code) { state = { ...state, code: { ...state.code, [id]: code } }; save(); }
export function setLast(id) { if (state.last !== id) { state = { ...state, last: id }; save(); } }
export function resetAll() { state = { ...empty }; save(); }

export function streak(days) {
  const set = new Set(days);
  let n = 0;
  const d = new Date();
  if (!set.has(today())) d.setDate(d.getDate() - 1);
  while (set.has(d.toISOString().slice(0, 10))) { n++; d.setDate(d.getDate() - 1); }
  return n;
}

export const LEVELS = [
  [0, "Beginner"], [200, "Script Writer"], [500, "Bug Hunter"], [900, "Pythonista"],
  [1400, "Data Wrangler"], [2000, "ML Explorer"], [2700, "AI Builder"], [3500, "AI Engineer"],
];
export function levelFor(xp) {
  let i = 0;
  while (i + 1 < LEVELS.length && xp >= LEVELS[i + 1][0]) i++;
  const next = LEVELS[i + 1];
  return { name: LEVELS[i][1], index: i + 1, next: next ? next[0] : null, base: LEVELS[i][0] };
}
