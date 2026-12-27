import { supabase } from "./supabase";
import { PROGRAMME_ID } from "../programmes.js";

// ---- programme scoping ----
// Each site only reads and writes its own programme's rows. Critical Care rows
// are written without the column (the database default is 'ccn'), and its reads
// fall back to unscoped if supabase/schema_programmes.sql hasn't been run yet,
// so the original app keeps working before and after that script.
const IS_CCN = PROGRAMME_ID === "ccn";
export const PROGRAMME_FIELDS = IS_CCN ? {} : { programme: PROGRAMME_ID };
const keySuffix = IS_CCN ? "" : `:${PROGRAMME_ID}`;
function missingColumn(error) { return !!(error && (error.code === "42703" || /programme/.test(error.message || "") && /column/.test(error.message || ""))); }
// Runs build(scope) with the programme filter, retrying without it for
// Critical Care when the column doesn't exist yet.
export async function scopedQuery(build) {
  const res = await build(q => q.eq("programme", PROGRAMME_ID));
  if (IS_CCN && missingColumn(res.error)) return build(q => q);
  return res;
}

// Keeps the exact loadJSON(key, fallback, shared) / saveJSON(key, value, shared)
// call signatures the app already used against the old (broken) window.storage
// shim, so every existing call site in App.jsx needs zero changes. Under the
// hood each key now maps to real Supabase tables, scoped by RLS to the signed
// in user (see supabase/schema.sql).

let currentUserId = null;
export function setCurrentUserId(id) {
  currentUserId = id;
  unloadedKeys.clear();
  notifyOutbox();
  if (id) recordProgrammeVisit(id);
}

// ---- app membership ----
// All apps share one login system. programme_members records which app(s)
// each account uses, so every app's admin pages count only its own members.
// Missing table (supabase/schema_programme_members.sql not run yet) is ignored.
function recordProgrammeVisit(userId) {
  supabase.from("programme_members")
    .upsert({ user_id: userId, programme: PROGRAMME_ID, last_seen_at: new Date().toISOString() }, { onConflict: "user_id,programme" })
    .then(() => {}, () => {});
}

// Ids of this app's members, or null if membership isn't set up yet (the
// caller then shows everyone, as before).
export async function loadProgrammeMemberIds() {
  const ids = new Set();
  for (let from = 0; ; from += 1000) {
    const { data, error } = await supabase.from("programme_members").select("user_id")
      .eq("programme", PROGRAMME_ID).range(from, from + 999);
    if (error) return null;
    for (const r of data || []) ids.add(r.user_id);
    if (!data || data.length < 1000) break;
  }
  return ids;
}

function requireUserId() {
  if (!currentUserId) throw new Error("dataStore used before a user was signed in");
  return currentUserId;
}

// ---- weak-network helpers ----
// Supabase reports most failures as { error } instead of throwing. `must` turns
// them into exceptions so a failed save can be queued instead of silently lost.
function must(res) {
  if (res && res.error) throw res.error;
  return res;
}

// Resolves with `promise`, or rejects after `ms` so a slow connection falls back
// to the copy saved on this device instead of keeping the student waiting.
function timeLimit(promise, ms) {
  return new Promise((resolve, reject) => {
    const timer = setTimeout(() => reject(new Error("timed out")), ms);
    promise.then(v => { clearTimeout(timer); resolve(v); }, e => { clearTimeout(timer); reject(e); });
  });
}
const LOAD_TIME_LIMIT_MS = 8000;

function userCacheKey(key) { return `user-cache:${key}:${requireUserId()}${keySuffix}`; }
function readUserCache(key) {
  try { const raw = localStorage.getItem(userCacheKey(key)); return raw ? JSON.parse(raw) : undefined; } catch (e) { return undefined; }
}
function writeUserCache(key, value) {
  try { localStorage.setItem(userCacheKey(key), JSON.stringify(value)); } catch (e) { /* storage full/blocked */ }
}

// Keys whose server copy could not be loaded this session. Savers for these
// skip deletes, so an empty list loaded on a bad connection can never wipe
// the student's saved bookmarks or wrong answers on the server.
const unloadedKeys = new Set();

// ---- profile ----
// A failed request used to fall back to an empty profile, so a student on a weak
// connection was sent to "complete your profile" and shown the Subscribe screen
// as if their account were new. Now it uses the last profile loaded on this
// device; only a student never seen here gets the blank one.
async function loadProfile(fallback) {
  const userId = requireUserId();
  const cacheKey = `profile:${userId}`;
  // One request: the Supabase client already retries network errors itself.
  for (let attempt = 0; attempt < 1; attempt++) {
    let data = null, error = null;
    try {
      ({ data, error } = await timeLimit(supabase
        .from("profiles")
        .select("name, email, hospital, school, level, photo_url, role, disabled, created_at, referral_code, referred_by, show_score_on_dashboard")
        .eq("id", userId)
        .maybeSingle(), LOAD_TIME_LIMIT_MS));
    } catch (e) { error = e; }
    if (!error && data) {
      const profile = profileFromRow(data);
      try { localStorage.setItem(cacheKey, JSON.stringify(profile)); } catch (e) { /* storage blocked */ }
      return profile;
    }
    if (!error && !data) return fallback; // no profile row yet: genuinely new account
  }
  try { return JSON.parse(localStorage.getItem(cacheKey) || "null") || fallback; } catch (e) { return fallback; }
}

function profileFromRow(data) {
  return {
    name: data.name || "",
    email: data.email || "",
    hospital: data.hospital || "",
    school: data.school || "",
    level: data.level || "",
    photo: data.photo_url || null,
    role: data.role || "user",
    disabled: !!data.disabled,
    createdAt: data.created_at || null,
    referralCode: data.referral_code || "",
    referredBy: data.referred_by || null,
    showScoreOnDashboard: data.show_score_on_dashboard !== false,
  };
}

// Applies a referral code captured at signup (stored in localStorage by
// AuthScreen from a ?ref=CODE URL param) to the now-logged-in user's profile.
// Best-effort and self-cleaning: the pending code is removed from
// localStorage whether or not it resolves to a real referrer, so it's only
// ever attempted once per link click.
export async function applyPendingReferralCode() {
  let code = null;
  try {
    code = window.localStorage.getItem("pending-referral-code");
    if (code) window.localStorage.removeItem("pending-referral-code");
  } catch (e) { return; }
  if (!code) return;
  try {
    const userId = requireUserId();
    const { data: referrer } = await supabase
      .from("profiles")
      .select("id")
      .eq("referral_code", code)
      .maybeSingle();
    if (referrer && referrer.id !== userId) {
      await supabase.from("profiles").update({ referred_by: referrer.id }).eq("id", userId).is("referred_by", null);
    }
  } catch (e) { /* best effort */ }
}

async function dataUrlToBlob(dataUrl) {
  const res = await fetch(dataUrl);
  return res.blob();
}

async function saveProfile(value) {
  const userId = requireUserId();
  let photoUrl = value.photo;
  if (typeof value.photo === "string" && value.photo.startsWith("data:")) {
    const blob = await dataUrlToBlob(value.photo);
    const ext = blob.type.split("/")[1] || "jpg";
    const path = `${userId}/profile.${ext}`;
    const { error: uploadError } = await supabase.storage
      .from("avatars")
      .upload(path, blob, { upsert: true, contentType: blob.type });
    if (!uploadError) {
      const { data: pub } = supabase.storage.from("avatars").getPublicUrl(path);
      photoUrl = pub.publicUrl;
    }
  }
  must(await supabase
    .from("profiles")
    .update({
      name: value.name,
      hospital: value.hospital,
      school: value.school,
      level: value.level,
      photo_url: photoUrl,
      show_score_on_dashboard: value.showScoreOnDashboard !== false,
      updated_at: new Date().toISOString(),
    })
    .eq("id", userId));
}

// ---- bookmarks (number[] of question ids) ----
async function loadBookmarks() {
  const userId = requireUserId();
  const { data, error } = await supabase.from("bookmarks").select("question_id").eq("user_id", userId);
  if (error || !data) throw error || new Error("bookmarks not loaded");
  return data.map(r => r.question_id);
}

async function saveBookmarks(ids) {
  const userId = requireUserId();
  const { data: existing } = must(await supabase.from("bookmarks").select("question_id").eq("user_id", userId));
  const existingIds = new Set((existing || []).map(r => r.question_id));
  const nextIds = new Set(ids);
  const toInsert = ids.filter(id => !existingIds.has(id)).map(question_id => ({ user_id: userId, question_id }));
  const toDelete = [...existingIds].filter(id => !nextIds.has(id));
  if (toInsert.length) must(await supabase.from("bookmarks").insert(toInsert));
  if (toDelete.length && !unloadedKeys.has("bookmarks")) must(await supabase.from("bookmarks").delete().eq("user_id", userId).in("question_id", toDelete));
}

// ---- wrong-bank ({ [questionId]: { count, date } }) ----
async function loadWrongBank() {
  const userId = requireUserId();
  const { data, error } = await supabase.from("wrong_bank").select("question_id, count, last_wrong_at").eq("user_id", userId);
  if (error || !data) throw error || new Error("wrong bank not loaded");
  const out = {};
  for (const row of data) out[row.question_id] = { count: row.count, date: row.last_wrong_at };
  return out;
}

async function saveWrongBank(value) {
  const userId = requireUserId();
  const ids = Object.keys(value).map(Number);
  const { data: existing } = must(await supabase.from("wrong_bank").select("question_id").eq("user_id", userId));
  const existingIds = new Set((existing || []).map(r => r.question_id));
  const toDelete = [...existingIds].filter(id => !ids.includes(id));
  if (toDelete.length && !unloadedKeys.has("wrong-bank")) must(await supabase.from("wrong_bank").delete().eq("user_id", userId).in("question_id", toDelete));
  if (ids.length) {
    const rows = ids.map(id => ({
      user_id: userId,
      question_id: id,
      count: value[id].count,
      last_wrong_at: value[id].date,
    }));
    must(await supabase.from("wrong_bank").upsert(rows, { onConflict: "user_id,question_id" }));
  }
}

// ---- exam-history (array, newest first, capped 100) ----
// The only write path (App.jsx submitExam) always prepends exactly one new
// attempt: newHistory = [attempt, ...history].slice(0,100). Attempts are
// append-only (no update/delete RLS policy for regular users), so on save we
// only need to insert that single newest entry — everything else is already
// persisted from a prior save.
async function loadHistory() {
  const userId = requireUserId();
  const { data, error } = await scopedQuery(scope => scope(supabase
    .from("attempts")
    .select("taken_at, total, correct, pct, time_sec, category, by_source")
    .eq("user_id", userId))
    .order("taken_at", { ascending: false })
    .limit(100));
  if (error || !data) throw error || new Error("history not loaded");
  return data.map(r => ({
    date: r.taken_at,
    total: r.total,
    correct: r.correct,
    pct: Number(r.pct),
    timeSec: r.time_sec,
    category: r.category,
    bySource: r.by_source || {},
  }));
}

async function saveHistory(newHistory, isRetry) {
  const userId = requireUserId();
  const attempt = newHistory[0];
  if (!attempt) return;
  if (isRetry) {
    // The first try may have reached the server even though the reply was lost.
    const { data } = must(await supabase.from("attempts").select("taken_at").eq("user_id", userId).eq("taken_at", attempt.date).limit(1));
    if (data && data.length) return;
  }
  must(await supabase.from("attempts").insert({
    ...PROGRAMME_FIELDS,
    user_id: userId,
    taken_at: attempt.date,
    total: attempt.total,
    correct: attempt.correct,
    pct: attempt.pct,
    time_sec: attempt.timeSec,
    category: attempt.category,
    by_source: attempt.bySource,
  }));
}

// ---- in-progress (single resumable snapshot per user, or null) ----
async function loadInProgress() {
  const userId = requireUserId();
  const { data, error } = await supabase.from("in_progress").select("snapshot").eq("user_id", userId).maybeSingle();
  if (error) throw error;
  if (!data) return null;
  return data.snapshot;
}

async function saveInProgress(snapshot) {
  const userId = requireUserId();
  if (snapshot === null) {
    must(await supabase.from("in_progress").delete().eq("user_id", userId));
    return;
  }
  must(await supabase
    .from("in_progress")
    .upsert({ user_id: userId, snapshot, updated_at: new Date().toISOString() }, { onConflict: "user_id" }));
}

// ---- daily-<YYYYMMDD> ({ pct, date } | null) ----
function seedToDate(seed) {
  const s = String(seed);
  return `${s.slice(0, 4)}-${s.slice(4, 6)}-${s.slice(6, 8)}`;
}

async function loadDaily(seed) {
  const userId = requireUserId();
  const { data, error } = await supabase
    .from("daily_challenge_results")
    .select("pct, taken_at")
    .eq("user_id", userId)
    .eq("day", seedToDate(seed))
    .maybeSingle(); // no row yet today is normal — avoids a 406 error on every visit
  if (error || !data) return null;
  return { pct: Number(data.pct), date: data.taken_at };
}

async function saveDaily(seed, value) {
  const userId = requireUserId();
  must(await supabase
    .from("daily_challenge_results")
    .upsert(
      { user_id: userId, day: seedToDate(seed), pct: value.pct, taken_at: value.date },
      { onConflict: "user_id,day" }
    ));
}

// ---- note-bookmarks ({ [banner]: boolean }) ----
async function loadNoteBookmarks() {
  const userId = requireUserId();
  const { data, error } = await supabase.from("note_bookmarks").select("banner").eq("user_id", userId);
  if (error || !data) throw error || new Error("note bookmarks not loaded");
  const out = {};
  for (const row of data) out[row.banner] = true;
  return out;
}

async function saveNoteBookmarks(value) {
  const userId = requireUserId();
  const nextOn = Object.keys(value).filter(k => value[k]);
  const { data: existing } = must(await supabase.from("note_bookmarks").select("banner").eq("user_id", userId));
  const existingOn = new Set((existing || []).map(r => r.banner));
  const toInsert = nextOn.filter(b => !existingOn.has(b)).map(banner => ({ user_id: userId, banner }));
  const toDelete = [...existingOn].filter(b => !nextOn.includes(b));
  if (toInsert.length) must(await supabase.from("note_bookmarks").insert(toInsert));
  if (toDelete.length && !unloadedKeys.has("note-bookmarks")) must(await supabase.from("note_bookmarks").delete().eq("user_id", userId).in("banner", toDelete));
}

// ---- note-highlights ({ [banner::idx]: boolean }) ----
async function loadNoteHighlights() {
  const userId = requireUserId();
  const { data, error } = await supabase.from("note_highlights").select("note_key").eq("user_id", userId);
  if (error || !data) throw error || new Error("note highlights not loaded");
  const out = {};
  for (const row of data) out[row.note_key] = true;
  return out;
}

async function saveNoteHighlights(value) {
  const userId = requireUserId();
  const nextOn = Object.keys(value).filter(k => value[k]);
  const { data: existing } = must(await supabase.from("note_highlights").select("note_key").eq("user_id", userId));
  const existingOn = new Set((existing || []).map(r => r.note_key));
  const toInsert = nextOn.filter(k => !existingOn.has(k)).map(note_key => ({ user_id: userId, note_key }));
  const toDelete = [...existingOn].filter(k => !nextOn.includes(k));
  if (toInsert.length) must(await supabase.from("note_highlights").insert(toInsert));
  if (toDelete.length && !unloadedKeys.has("note-highlights")) must(await supabase.from("note_highlights").delete().eq("user_id", userId).in("note_key", toDelete));
}

// ---- leaderboard-entries (shared, array capped 500) ----
// Same append-only pattern as exam-history: App.jsx's submitToLeaderboard
// pushes one entry then saves the whole (capped) array back, so the newest
// entry is always the last element after the slice(-500).
async function loadLeaderboard() {
  const run = cols => scopedQuery(scope => scope(supabase
    .from("leaderboard_entries")
    .select(cols))
    .order("pct", { ascending: false })
    .limit(500));
  // The school column was added for study groups; fall back if it isn't there yet.
  let { data, error } = await run("name, pct, correct, total, created_at, school");
  if (error) ({ data, error } = await run("name, pct, correct, total, created_at"));
  if (error || !data) return [];
  return data.map(r => ({ name: r.name, pct: Number(r.pct), correct: r.correct, total: r.total, date: r.created_at, ...(r.school ? { school: r.school } : {}) }));
}

async function saveLeaderboard(entries) {
  const userId = requireUserId();
  const entry = entries[entries.length - 1];
  if (!entry) return;
  const row = {
    ...PROGRAMME_FIELDS,
    user_id: userId,
    name: entry.name,
    pct: entry.pct,
    correct: entry.correct,
    total: entry.total,
    created_at: entry.date,
  };
  if (entry.school) {
    const { error } = await supabase.from("leaderboard_entries").insert({ ...row, school: String(entry.school).slice(0, 120) });
    if (!error) return;
  }
  must(await supabase.from("leaderboard_entries").insert(row));
}

// Per-user data that is saved on the device after each successful load, so a
// slow or dropped connection shows the student's last known data instead of
// empty lists.
const USER_LOADERS = {
  "bookmarks": loadBookmarks,
  "wrong-bank": loadWrongBank,
  "exam-history": loadHistory,
  "in-progress": loadInProgress,
  "note-bookmarks": loadNoteBookmarks,
  "note-highlights": loadNoteHighlights,
};

export async function loadJSON(key, fallback, shared) {
  try {
    if (key === "theme-pref") {
      const v = window.localStorage.getItem("theme-pref");
      return v || fallback;
    }
    if (key === "profile") return withPending("profile", await loadProfile(fallback));
    if (key === "leaderboard-entries") return await timeLimit(loadLeaderboard(), LOAD_TIME_LIMIT_MS);
    const loader = key.startsWith("daily-") ? () => loadDaily(key.slice(6)) : USER_LOADERS[key];
    if (!loader) return fallback;
    let value;
    try {
      value = await timeLimit(loader(), LOAD_TIME_LIMIT_MS);
      unloadedKeys.delete(key);
      writeUserCache(key, value);
    } catch (e) {
      unloadedKeys.add(key);
      const cached = readUserCache(key);
      value = cached === undefined ? fallback : cached;
    }
    return withPending(key, value);
  } catch (e) {
    return fallback;
  }
}

// Changes not yet confirmed by the server are newer than anything loaded, so
// show them on top of the loaded data.
function withPending(key, value) {
  const box = readOutbox();
  if (key === "exam-history") {
    const unsynced = Object.keys(box).filter(k => k.startsWith("exam-history@")).map(k => box[k][0]).filter(Boolean);
    const seen = new Set((value || []).map(a => a.date));
    const extra = unsynced.filter(a => !seen.has(a.date));
    return extra.length ? [...extra, ...(value || [])].sort((x, y) => new Date(y.date) - new Date(x.date)).slice(0, 100) : value;
  }
  return key in box ? box[key] : value;
}

const SAVERS = {
  "profile": saveProfile,
  "bookmarks": saveBookmarks,
  "wrong-bank": saveWrongBank,
  "exam-history": saveHistory,
  "in-progress": saveInProgress,
  "note-bookmarks": saveNoteBookmarks,
  "note-highlights": saveNoteHighlights,
  "leaderboard-entries": saveLeaderboard,
};

function saverFor(key) {
  const base = key.split("@")[0];
  if (base.startsWith("daily-")) return v => saveDaily(base.slice(6), v);
  return SAVERS[base];
}

// ---- outbox: saves that failed on a weak connection ----
// Kept on the device and retried when the connection comes back, so exam
// results, bookmarks and wrong answers are never silently lost. Most keys keep
// only their newest value; each exam result and leaderboard entry is kept
// separately because each one is a new row.
function outboxKey() { return `outbox:${requireUserId()}${keySuffix}`; }
function readOutbox() {
  try { return JSON.parse(localStorage.getItem(outboxKey()) || "{}") || {}; } catch (e) { return {}; }
}
function writeOutbox(box) {
  try {
    if (Object.keys(box).length) localStorage.setItem(outboxKey(), JSON.stringify(box));
    else localStorage.removeItem(outboxKey());
  } catch (e) { /* storage full/blocked */ }
  notifyOutbox();
}
function queueSave(key, value) { const box = readOutbox(); box[key] = value; writeOutbox(box); }
function clearSave(key) { const box = readOutbox(); if (key in box) { delete box[key]; writeOutbox(box); } }

const outboxListeners = new Set();
function notifyOutbox() {
  let n = 0;
  try { n = currentUserId ? Object.keys(readOutbox()).length : 0; } catch (e) { /* ignore */ }
  outboxListeners.forEach(fn => { try { fn(n); } catch (e) { /* ignore */ } });
}
// Calls fn(numberOfUnsyncedChanges) now and whenever it changes. Returns an unsubscribe function.
export function watchOutbox(fn) {
  outboxListeners.add(fn);
  notifyOutbox();
  return () => outboxListeners.delete(fn);
}

// Turns a save into its outbox entry: exam results and leaderboard entries are
// stored one row at a time under their own key.
function outboxEntry(key, value) {
  if (key === "exam-history") return value && value[0] ? [`exam-history@${value[0].date}`, [value[0]]] : null;
  if (key === "leaderboard-entries") {
    const last = value && value[value.length - 1];
    return last ? [`leaderboard-entries@${last.date}`, [last]] : null;
  }
  return [key, value];
}

// A refusal from the database itself (a PostgreSQL or PostgREST error code)
// will not change on retry, so it must not block the rest of the queue.
function isPermanentError(e) {
  return !!(e && typeof e.code === "string" && /^(PGRST\w+|[0-9A-Z]{5})$/.test(e.code));
}

let flushing = null;
// Retries every queued save. Safe to call often; returns the number still waiting.
export function flushOutbox() {
  if (!currentUserId) return Promise.resolve(0);
  if (flushing) return flushing;
  notifyOutbox();
  flushing = (async () => {
    const box = readOutbox();
    for (const key of Object.keys(box)) {
      const saver = saverFor(key);
      if (!saver) { clearSave(key); continue; }
      try {
        await timeLimit(saver(box[key], true), 30000);
        // Only clear if nothing newer was queued for this key meanwhile.
        const now = readOutbox();
        if (JSON.stringify(now[key]) === JSON.stringify(box[key])) clearSave(key);
      } catch (e) {
        if (isPermanentError(e)) { clearSave(key); continue; }
        break; // still no connection: try again later
      }
    }
    return Object.keys(readOutbox()).length;
  })().finally(() => { flushing = null; });
  return flushing;
}

export async function saveJSON(key, value, shared) {
  try {
    if (key === "theme-pref") {
      window.localStorage.setItem("theme-pref", value);
      return;
    }
    const saver = saverFor(key);
    if (!saver) return;
    const entry = outboxEntry(key, value);
    if (!entry) return;
    const [qKey, qValue] = entry;
    // Keep the device copy current so a reload on a bad connection shows it.
    if (USER_LOADERS[key]) writeUserCache(key, value);
    try {
      await saver(qValue);
      clearSave(qKey);
    } catch (e) {
      if (isPermanentError(e)) clearSave(qKey);
      else queueSave(qKey, qValue);
    }
  } catch (e) {
    /* best effort */
  }
}

// ---- bulk read: question bank + study notes (used once at boot) ----
// PostgREST caps each response at the project's "Max Rows" setting (1000 by
// default), so a single .select() silently truncates a 1797-row table. Page
// through with .range() instead of depending on that dashboard setting.
async function fetchAllRows(table, columns, orderBy) {
  const pageSize = 1000;
  let from = 0;
  let all = [];
  while (true) {
    const { data, error } = await scopedQuery(scope => {
      let query = scope(supabase.from(table).select(columns)).range(from, from + pageSize - 1);
      query = query.order(orderBy || "id"); // stable order so pages never overlap or skip rows
      if (table === "questions") query = query.eq("is_active", true);
      return query;
    });
    // Throw rather than return a partial list: a truncated bank would otherwise be
    // saved to the offline cache and reused until the content next changes.
    if (error || !data) throw error || new Error(`failed to load ${table}`);
    all = all.concat(data);
    if (data.length < pageSize) break;
    from += pageSize;
  }
  return all;
}

// ---- offline cache: last-known-good copy of read-mostly data (question bank,
// study notes). It serves two jobs:
//   1. Offline use — the app still works for browsing/practicing with no network.
//      Per-user writes (exam results, bookmarks) still need a connection.
//   2. Saving egress — on each open we ask the server for a tiny content
//      fingerprint (content_version(), see supabase/schema_content_version.sql)
//      and reuse the saved copy when it still matches, instead of re-downloading
//      the whole bank every time. That full download was nearly all of the
//      project's Supabase egress.
// Stored in IndexedDB because the bank is several MB, close to localStorage's
// ~5MB limit; falls back to localStorage if IndexedDB is unavailable.
const IDB_NAME = "ccn-offline-cache";
const IDB_STORE = "kv";
let idbPromise = null;
// Some Safari/iPadOS versions occasionally never fire success or error on
// indexedDB.open() or a request. Without a timeout that hung the boot screen
// forever, so give up after a few seconds and use localStorage for the rest of
// the session instead.
const IDB_TIMEOUT_MS = 4000;
let idbBroken = false;

function withTimeout(promise, ms) {
  return new Promise((resolve, reject) => {
    const timer = setTimeout(() => { idbBroken = true; reject(new Error("indexedDB timed out")); }, ms);
    promise.then(v => { clearTimeout(timer); resolve(v); }, e => { clearTimeout(timer); reject(e); });
  });
}

function openIdb() {
  if (idbBroken) return Promise.reject(new Error("indexedDB unavailable"));
  if (!idbPromise) {
    idbPromise = new Promise((resolve, reject) => {
      if (typeof indexedDB === "undefined") return reject(new Error("no indexedDB"));
      const req = indexedDB.open(IDB_NAME, 1);
      req.onupgradeneeded = () => req.result.createObjectStore(IDB_STORE);
      req.onsuccess = () => resolve(req.result);
      req.onerror = () => reject(req.error);
    }).catch(e => { idbPromise = null; throw e; });
  }
  return idbPromise;
}

function idbRequest(mode, fn) {
  return withTimeout(openIdb().then(db => new Promise((resolve, reject) => {
    const req = fn(db.transaction(IDB_STORE, mode).objectStore(IDB_STORE));
    req.onsuccess = () => resolve(req.result);
    req.onerror = () => reject(req.error);
  })), IDB_TIMEOUT_MS);
}

async function saveOfflineCache(key, data, version) {
  const entry = { data, version: version || null, savedAt: Date.now() };
  try {
    await idbRequest("readwrite", store => store.put(entry, key));
    // Drop any pre-IndexedDB copy so it stops eating the localStorage quota.
    try { localStorage.removeItem(`offline-cache:${key}`); } catch (e) { /* ignore */ }
  } catch (e) {
    try { localStorage.setItem(`offline-cache:${key}`, JSON.stringify(entry)); } catch (e2) { /* storage full/unavailable — skip caching */ }
  }
}

async function loadOfflineCache(key) {
  try {
    const entry = await idbRequest("readonly", store => store.get(key));
    if (entry) return entry;
  } catch (e) { /* fall through to localStorage */ }
  try {
    const raw = localStorage.getItem(`offline-cache:${key}`);
    return raw ? JSON.parse(raw) : null;
  } catch (e) {
    return null;
  }
}

// One content_version() call shared by fetchQuestionBank and fetchStudyNotes,
// which boot calls in parallel. Resolves to null when the function isn't
// installed yet or the network fails — callers then just download as before.
let contentVersionPromise = null;
function fetchContentVersion() {
  if (!contentVersionPromise) {
    contentVersionPromise = supabase.rpc("content_version", { p_programme: PROGRAMME_ID })
      .then(async ({ data, error }) => {
        // Before schema_programmes.sql only the no-argument version exists.
        if (error && IS_CCN) ({ data, error } = await supabase.rpc("content_version"));
        return error || !data ? null : data;
      }, () => null)
      .finally(() => { contentVersionPromise = null; });
  }
  return contentVersionPromise;
}

// Returns the saved copy if its fingerprint matches the server's, otherwise
// downloads fresh data via `download()` and saves it with the new fingerprint.
// On any download failure, falls back to whatever copy is saved (offline mode).
// On a slow connection with a saved copy, the saved copy is used after a few
// seconds and the fresh download carries on in the background for next time.
const SLOW_NETWORK_MS = 6000;
async function cachedFetch(key, versionKey, download) {
  const cached = await loadOfflineCache(key);
  const hasCopy = Array.isArray(cached?.data) && cached.data.length > 0;
  const refresh = (async () => {
    const versions = await fetchContentVersion();
    const version = versions?.[versionKey] || null;
    if (version && hasCopy && cached.version === version) return cached.data;
    const fresh = await download();
    // An empty list is only trusted for a programme still being set up;
    // for Critical Care it means something went wrong, so keep the saved copy.
    if (!fresh.length && (IS_CCN || hasCopy)) throw new Error("empty response");
    await saveOfflineCache(key, fresh, version);
    return fresh;
  })();
  if (!hasCopy) {
    try { return await refresh; } catch (e) { return []; }
  }
  refresh.catch(() => { /* keep using the saved copy */ });
  try {
    return await timeLimit(refresh, SLOW_NETWORK_MS);
  } catch (e) {
    return cached.data;
  }
}

export async function fetchQuestionBank() {
  return cachedFetch(`question-bank${keySuffix}`, "questions", async () => {
    const data = await fetchAllRows("questions", "id, topic, source, q, opts, ans_idx, exp, category, category_icon, is_legacy");
    // A malformed row (opts not exactly 4 options, or ans_idx out of range) used to
    // crash the whole quiz screen the moment it was drawn — and since progress
    // autosaves, resuming dropped the user right back on the same broken question
    // every time, making the exam permanently unfinishable. Drop bad rows here,
    // at the one place all question data enters the app, so every screen that
    // reads QUESTION_BANK only ever sees well-formed questions.
    return data
      .filter(r => Array.isArray(r.opts) && r.opts.length === 4 && Number.isInteger(r.ans_idx) && r.ans_idx >= 0 && r.ans_idx <= 3)
      .map(r => ({
        id: r.id,
        topic: r.topic,
        source: r.source,
        q: r.q,
        opts: r.opts,
        ansIdx: r.ans_idx,
        exp: r.exp,
        category: r.category,
        categoryIcon: r.category_icon,
        isLegacy: !!r.is_legacy,
      }));
  });
}

export async function fetchStudyNotes() {
  return cachedFetch(`study-notes${keySuffix}`, "notes", async () => {
    const data = await fetchAllRows("study_notes", "banner, bullets", "sort_order");
    return data.map(r => ({ banner: r.banner, bullets: r.bullets }));
  });
}

// ---- subscription (latest active row, or null) ----
// A failed request used to look exactly like "no subscription", so a paying
// student on a weak connection was shown the Subscribe screen as if their plan
// had expired. Now: retry once, and if the server still can't be reached, use
// the last subscription confirmed on this device (its expiry date still applies).
export async function fetchSubscription() {
  const userId = requireUserId();
  const cacheKey = `subscription:${userId}${keySuffix}`;
  for (let attempt = 0; attempt < 2; attempt++) {
    let data = null, error = null;
    try {
      ({ data, error } = await timeLimit(scopedQuery(scope => scope(supabase
        .from("subscriptions")
        .select("plan, status, expires_at, starts_at")
        .eq("user_id", userId)
        .eq("status", "active"))
        .order("expires_at", { ascending: false })
        .limit(1)
        .maybeSingle()), LOAD_TIME_LIMIT_MS));
    } catch (e) { error = e; }
    // A slow connection already used up the time limit: use the saved copy now
    // rather than making the student wait through a second try.
    if (error && error.message === "timed out") break;
    if (!error) {
      const sub = data ? { plan: data.plan, status: data.status, expiresAt: data.expires_at, startsAt: data.starts_at } : null;
      try { localStorage.setItem(cacheKey, JSON.stringify(sub)); } catch (e) { /* storage blocked */ }
      return sub;
    }
    if (attempt === 0) await new Promise(r => setTimeout(r, 1500));
  }
  try { return JSON.parse(localStorage.getItem(cacheKey) || "null"); } catch (e) { return null; }
}
