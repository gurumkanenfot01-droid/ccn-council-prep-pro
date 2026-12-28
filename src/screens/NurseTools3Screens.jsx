import React, { useEffect, useMemo, useRef, useState } from "react";
import { Repeat, Trophy, PlayCircle, Image as ImageIcon, CheckCircle2, XCircle, RefreshCw, Share2, School, Volume2, Pause, Square, Languages, Sparkles, Crown, Medal } from "lucide-react";
import { useApp, Card, Button, Chip, SectionHeader, IconBadge, EmptyState } from "../ui/kit.jsx";
import { QUESTION_BANK } from "../App.jsx";
import { PROGRAMME, PROGRAMME_ID } from "../programmes.js";
import { supabase } from "../lib/supabase.js";
import { readinessOf } from "./NurseToolsScreens.jsx";

const store = {
  get(k, f) { try { const v = localStorage.getItem(k); return v ? JSON.parse(v) : f; } catch { return f; } },
  set(k, v) { try { localStorage.setItem(k, JSON.stringify(v)); } catch { /* storage unavailable */ } },
};

// ---------- "Explain with AI" and "Translate" buttons ----------
const LANGS = [["ha", "Hausa"], ["yo", "Yoruba"], ["ig", "Igbo"], ["fr", "French"]];
export function ExplainButtons({ q, text }) {
  const { t } = useApp();
  const [open, setOpen] = useState(false);
  const body = text || (q ? `${q.q}\n\nOptions: ${(q.opts || []).map((o, i) => `${"ABCD"[i]}. ${o}`).join("  ")}\n\nCorrect answer: ${q.opts?.[q.ansIdx]}\n\n${q.exp || ""}` : "");
  if (!body) return null;
  const ai = `I am a Nigerian nursing student preparing for my council exam. Please explain this in very simple words, step by step, with an easy way to remember it:\n\n${body}`.slice(0, 3500);
  const btn = { display: "inline-flex", alignItems: "center", gap: 6, padding: "7px 12px", borderRadius: 999, border: `1px solid ${t.cardBorder}`, background: t.card, color: t.navy, fontSize: 12.5, fontWeight: 700, cursor: "pointer", textDecoration: "none" };
  return (
    <div style={{ display: "flex", gap: 8, flexWrap: "wrap", marginTop: 10 }}>
      <a href={`https://claude.ai/new?q=${encodeURIComponent(ai)}`} target="_blank" rel="noopener noreferrer" style={btn}><Sparkles size={14} /> Explain with AI</a>
      <button onClick={() => setOpen(o => !o)} style={btn}><Languages size={14} /> Translate</button>
      {open && LANGS.map(([code, name]) => (
        <a key={code} href={`https://translate.google.com/?sl=en&tl=${code}&op=translate&text=${encodeURIComponent(body.slice(0, 4500))}`} target="_blank" rel="noopener noreferrer" style={{ ...btn, color: t.text }}>{name}</a>
      ))}
    </div>
  );
}

// ---------- Listen to a lesson (phone's own voice, works offline) ----------
const clean = s => String(s || "").replace(/\*\*/g, "").replace(/[_`#>]/g, "").replace(/\s+/g, " ").trim();
export function lessonText(lesson) {
  const out = [lesson.title];
  (lesson.blocks || []).forEach(b => {
    if (b.type === "explain") out.push(b.line, b.simple, b.nurse);
    else if (b.type === "h" || b.type === "p" || b.type === "key" || b.type === "tip" || b.type === "warn") out.push(b.text);
    else if (b.type === "list") (b.items || []).forEach(i => out.push(typeof i === "string" ? i : i?.text));
    else if (b.type === "steps") (b.items || b.steps || []).forEach(i => out.push(typeof i === "string" ? i : i?.text || i?.title));
    else if (b.type === "qa") (b.items || []).forEach(([q, a]) => out.push(`Question: ${q}`, `Answer: ${a}`));
    else if (b.type === "figure" && b.caption) out.push(b.caption);
  });
  return out.map(clean).filter(Boolean);
}
export function ListenBar({ lesson }) {
  const { t } = useApp();
  const [state, setState] = useState("idle");
  const [rate, setRate] = useState(1);
  const ok = typeof window !== "undefined" && "speechSynthesis" in window;
  useEffect(() => () => { try { window.speechSynthesis.cancel(); } catch { /* ignore */ } }, [lesson?.id]);
  if (!ok || !lesson) return null;
  const play = () => {
    const synth = window.speechSynthesis;
    if (state === "paused") { synth.resume(); setState("playing"); return; }
    synth.cancel();
    const voices = synth.getVoices();
    const voice = voices.find(v => /en[-_](NG|GB)/i.test(v.lang)) || voices.find(v => /^en/i.test(v.lang));
    const parts = lessonText(lesson);
    parts.forEach((p, i) => {
      const u = new SpeechSynthesisUtterance(p);
      if (voice) u.voice = voice;
      u.rate = rate;
      if (i === parts.length - 1) u.onend = () => setState("idle");
      synth.speak(u);
    });
    setState("playing");
  };
  const pause = () => { window.speechSynthesis.pause(); setState("paused"); };
  const stop = () => { window.speechSynthesis.cancel(); setState("idle"); };
  return (
    <div style={{ display: "flex", alignItems: "center", gap: 8, flexWrap: "wrap", padding: "10px 12px", borderRadius: 12, background: t.navySoft, marginBottom: 14 }}>
      <Volume2 size={18} color={t.navy} />
      <div style={{ fontSize: 13.5, fontWeight: 800, color: t.navy, flex: 1, minWidth: 90 }}>Listen to this lesson</div>
      {state === "playing"
        ? <Button size="sm" variant="ghost" icon={Pause} onClick={pause}>Pause</Button>
        : <Button size="sm" icon={PlayCircle} onClick={play}>{state === "paused" ? "Resume" : "Play"}</Button>}
      {state !== "idle" && <Button size="sm" variant="ghost" icon={Square} onClick={stop}>Stop</Button>}
      <select value={rate} onChange={e => setRate(Number(e.target.value))} aria-label="Reading speed"
        style={{ padding: "6px 8px", borderRadius: 8, border: `1px solid ${t.cardBorder}`, background: t.card, color: t.text, fontSize: 12.5 }}>
        {[0.8, 1, 1.2, 1.5].map(r => <option key={r} value={r}>{r}×</option>)}
      </select>
    </div>
  );
}

// ---------- Spaced repetition review ----------
// Wrong answers come back after 1, 3, 7, 14 and 30 days. Answer right to move up a box;
// a wrong answer goes back to box 0. After box 5 the question is mastered.
const INTERVALS = [1, 3, 7, 14, 30];
const srKey = uid => `sr:${PROGRAMME_ID}:${uid || "me"}`;
export function dueReviews(wrongBank, uid) {
  const sr = store.get(srKey(uid), {});
  const now = Date.now();
  return Object.keys(wrongBank || {}).map(Number).filter(id => {
    const s = sr[id];
    if (s && s.mastered) return false;
    return !s || s.due <= now;
  }).filter(id => QUESTION_BANK.some(q => q.id === id));
}
export function ReviewDueCard({ go }) {
  const { t, wrongBank, userId } = useApp();
  const n = dueReviews(wrongBank, userId).length;
  if (!n) return null;
  return (
    <Card hover onClick={() => go("review")} style={{ padding: "13px 16px", marginBottom: 14, display: "flex", alignItems: "center", gap: 12 }}>
      <IconBadge icon={Repeat} color="#fff" bg="#1479B8" size={40} />
      <div style={{ flex: 1 }}>
        <div style={{ fontSize: 14.5, fontWeight: 800, color: t.text }}>{n} question{n === 1 ? "" : "s"} due for review</div>
        <div style={{ fontSize: 12.5, color: t.textMuted }}>Smart review brings back what you got wrong until it sticks</div>
      </div>
    </Card>
  );
}
export function SpacedReviewScreen() {
  const { t, wrongBank, userId } = useApp();
  const [queue, setQueue] = useState(() => dueReviews(wrongBank, userId).slice(0, 20));
  const [i, setI] = useState(0);
  const [chosen, setChosen] = useState(null);
  const [stats, setStats] = useState({ right: 0, done: 0 });
  const sr = store.get(srKey(userId), {});
  const mastered = Object.values(sr).filter(s => s.mastered).length;
  const q = QUESTION_BANK.find(x => x.id === queue[i]);
  const answer = idx => {
    if (chosen !== null) return;
    setChosen(idx);
    const all = store.get(srKey(userId), {});
    const cur = all[q.id] || { box: 0 };
    const right = idx === q.ansIdx;
    const box = right ? cur.box + 1 : 0;
    all[q.id] = box >= INTERVALS.length ? { box, mastered: true, due: 0 } : { box, due: Date.now() + INTERVALS[box] * 86400000 };
    store.set(srKey(userId), all);
    setStats(s => ({ right: s.right + (right ? 1 : 0), done: s.done + 1 }));
  };
  if (!queue.length || !q) return (
    <div className="fade-in">
      <SectionHeader icon={Repeat} title="Smart Review" />
      <EmptyState icon={CheckCircle2} text={stats.done ? `Session done: ${stats.right}/${stats.done} correct` : "Nothing due right now"} sub={`${mastered} question${mastered === 1 ? "" : "s"} mastered. Questions you get wrong in exams appear here at the right time.`} />
    </div>
  );
  return (
    <div className="fade-in">
      <SectionHeader icon={Repeat} title="Smart Review" action={<div className="f-mono" style={{ fontSize: 13, color: t.textMuted, fontWeight: 800 }}>{i + 1}/{queue.length}</div>} />
      <Card style={{ padding: 18, marginBottom: 12 }}>
        <div style={{ fontSize: 11.5, fontWeight: 800, color: t.navy, textTransform: "uppercase", letterSpacing: 0.4, marginBottom: 6 }}>{q.category}</div>
        <div className="f-serif" style={{ fontSize: 17, fontWeight: 600, color: t.text, lineHeight: 1.5 }}>{q.q}</div>
      </Card>
      <div style={{ display: "flex", flexDirection: "column", gap: 8, marginBottom: 12 }}>
        {q.opts.map((o, k) => {
          const right = chosen !== null && k === q.ansIdx, wrong = chosen === k && k !== q.ansIdx;
          return (
            <Card key={k} hover={chosen === null} onClick={() => answer(k)} style={{ padding: "12px 14px", borderColor: right ? t.emerald : wrong ? t.red : t.cardBorder, background: right ? t.emeraldSoft : wrong ? t.redSoft : t.card }}>
              <div style={{ fontSize: 14.5, color: t.text, fontWeight: 600 }}><b>{"ABCD"[k]}.</b> {o}</div>
            </Card>
          );
        })}
      </div>
      {chosen !== null && (
        <>
          <Card style={{ padding: 14, marginBottom: 12 }}>
            <div style={{ fontSize: 13, fontWeight: 800, color: chosen === q.ansIdx ? t.emerald : t.red, marginBottom: 6 }}>{chosen === q.ansIdx ? `Correct! Next review in ${INTERVALS[Math.min((store.get(srKey(userId), {})[q.id]?.box || 1), INTERVALS.length) - 1] || 30} days.` : "Not yet. It will come back tomorrow."}</div>
            <div style={{ fontSize: 14, color: t.text, lineHeight: 1.55, whiteSpace: "pre-line" }}>{q.exp}</div>
            <ExplainButtons q={q} />
          </Card>
          <Button full onClick={() => { setChosen(null); if (i + 1 < queue.length) setI(i + 1); else setQueue([]); }}>{i + 1 < queue.length ? "Next" : "Finish"}</Button>
        </>
      )}
    </div>
  );
}

// ---------- Weekly national mock ----------
export function isoWeek(d = new Date()) {
  const x = new Date(Date.UTC(d.getFullYear(), d.getMonth(), d.getDate()));
  const day = x.getUTCDay() || 7; x.setUTCDate(x.getUTCDate() + 4 - day);
  const y = x.getUTCFullYear(); const w = Math.ceil(((x - Date.UTC(y, 0, 1)) / 86400000 + 1) / 7);
  return `${y}-W${String(w).padStart(2, "0")}`;
}
const WEEKLY_COUNT = 50;
export function weeklyIds(week) {
  let seed = 0; for (const ch of `${PROGRAMME_ID}:${week}`) seed = (seed * 31 + ch.charCodeAt(0)) >>> 0;
  const rand = () => { seed = (seed * 1664525 + 1013904223) >>> 0; return seed / 4294967296; };
  const ids = [...QUESTION_BANK].sort((a, b) => a.id - b.id).map(q => q.id);
  for (let k = ids.length - 1; k > 0; k--) { const j = Math.floor(rand() * (k + 1)); [ids[k], ids[j]] = [ids[j], ids[k]]; }
  return ids.slice(0, WEEKLY_COUNT);
}
export const weeklyKind = week => `weekly:${PROGRAMME_ID}:${week}`;
export async function submitWeeklyResult({ week, pct, correct, total, timeSec, name, school, userId }) {
  const done = store.get(`weekly-done:${PROGRAMME_ID}:${userId}`, {});
  if (done[week]) return;
  done[week] = { pct, at: new Date().toISOString() }; store.set(`weekly-done:${PROGRAMME_ID}:${userId}`, done);
  try {
    await supabase.from("leaderboard_entries").insert({ programme: PROGRAMME_ID, user_id: userId, name: name || "Student", pct, correct, total, time_sec: timeSec, kind: weeklyKind(week), ...(school ? { school: String(school).slice(0, 120) } : {}), created_at: new Date().toISOString() });
  } catch { /* the ranking will show the local result only */ }
}
export function WeeklyMockScreen({ startQuiz }) {
  const { t, profile, userId, history } = useApp();
  const week = isoWeek();
  const [rows, setRows] = useState(null);
  const [scope, setScope] = useState("nation");
  const mine = store.get(`weekly-done:${PROGRAMME_ID}:${userId}`, {})[week];
  useEffect(() => {
    supabase.from("leaderboard_entries").select("name, pct, time_sec, school, user_id").eq("kind", weeklyKind(week)).order("pct", { ascending: false }).order("time_sec", { ascending: true }).limit(200)
      .then(({ data }) => setRows(data || []), () => setRows([]));
  }, [week]);
  const list = (rows || []).filter(r => scope === "nation" || (profile.school && (r.school || "").trim().toLowerCase() === profile.school.trim().toLowerCase()));
  const myRank = list.findIndex(r => r.user_id === userId) + 1;
  const attempt = history.find(h => h.category === `Weekly Mock ${week}`);
  const mins = s => (s ? `${Math.floor(s / 60)}m ${s % 60}s` : "");
  return (
    <div className="fade-in">
      <SectionHeader icon={Trophy} title="Weekly National Mock" />
      <Card style={{ padding: 18, marginBottom: 14, background: `linear-gradient(135deg, ${PROGRAMME.brand.main}, ${PROGRAMME.brand.deep})`, border: "none", color: "#fff" }}>
        <div style={{ fontSize: 12, fontWeight: 800, opacity: 0.85, textTransform: "uppercase", letterSpacing: 0.5 }}>Week {week.split("-W")[1]} · {week.split("-")[0]}</div>
        <div style={{ fontSize: 20, fontWeight: 800, margin: "4px 0 6px" }}>{WEEKLY_COUNT} questions · same paper for every student</div>
        <div style={{ fontSize: 13.5, opacity: 0.92, lineHeight: 1.45 }}>Your first attempt counts for the national ranking. A new paper every Monday. Ties are ranked by time.</div>
        <div style={{ marginTop: 12 }}>
          {mine
            ? <div style={{ fontSize: 15, fontWeight: 800 }}>✓ Your score this week: {mine.pct}%{myRank ? ` · rank #${myRank} of ${list.length}` : ""}</div>
            : <Button variant="success" icon={PlayCircle} onClick={() => startQuiz({ count: WEEKLY_COUNT, category: `Weekly Mock ${week}`, idPool: weeklyIds(week), seedOverride: 1, weekly: week })}>Start this week's mock</Button>}
        </div>
      </Card>
      {attempt && attempt.bySource && (
        <Card style={{ padding: 16, marginBottom: 14 }}>
          <div style={{ fontSize: 13, fontWeight: 800, color: t.textMuted, textTransform: "uppercase", letterSpacing: 0.5, marginBottom: 10 }}>Your results report</div>
          {Object.entries(attempt.bySource).sort((a, b) => a[1].correct / a[1].total - b[1].correct / b[1].total).map(([cat, v]) => {
            const p = Math.round(v.correct / v.total * 100);
            return (
              <div key={cat} style={{ marginBottom: 8 }}>
                <div style={{ display: "flex", justifyContent: "space-between", fontSize: 13, color: t.text }}><span style={{ overflow: "hidden", textOverflow: "ellipsis", whiteSpace: "nowrap" }}>{cat}</span><span className="f-mono">{v.correct}/{v.total}</span></div>
                <div style={{ height: 6, background: t.cardBorder, borderRadius: 3, overflow: "hidden", marginTop: 3 }}><div style={{ width: `${p}%`, height: "100%", background: p >= 50 ? t.emerald : t.red }} /></div>
              </div>
            );
          })}
        </Card>
      )}
      <div style={{ display: "flex", gap: 8, marginBottom: 12 }}>
        <Chip active={scope === "nation"} onClick={() => setScope("nation")}>🇳🇬 National</Chip>
        {profile.school && <Chip active={scope === "school"} onClick={() => setScope("school")}>🏫 My school</Chip>}
      </div>
      {rows === null ? <EmptyState icon={Trophy} text="Loading ranking…" /> : list.length === 0 ? <EmptyState icon={Trophy} text="No results yet this week" sub="Be the first to take it" /> : (
        <div style={{ display: "flex", flexDirection: "column", gap: 8 }}>
          {list.slice(0, 50).map((r, k) => (
            <Card key={k} style={{ padding: "12px 16px", display: "flex", alignItems: "center", gap: 12, borderColor: r.user_id === userId ? t.navy : t.cardBorder }}>
              <div className="f-mono" style={{ width: 28, textAlign: "center", fontWeight: 800, color: k === 0 ? t.amber : t.textFaint }}>{k === 0 ? <Crown size={18} color={t.amber} /> : `#${k + 1}`}</div>
              <div style={{ flex: 1, minWidth: 0 }}>
                <div style={{ fontSize: 14, fontWeight: 700, color: t.text }}>{r.name}{r.user_id === userId ? " (you)" : ""}</div>
                {r.school && <div style={{ fontSize: 11.5, color: t.textFaint, overflow: "hidden", textOverflow: "ellipsis", whiteSpace: "nowrap" }}>{r.school}</div>}
              </div>
              <div style={{ textAlign: "right" }}>
                <div className="f-mono" style={{ fontWeight: 800, color: t.navy }}>{Number(r.pct)}%</div>
                <div style={{ fontSize: 11, color: t.textFaint }}>{mins(r.time_sec)}</div>
              </div>
            </Card>
          ))}
        </div>
      )}
    </div>
  );
}

// ---------- Picture quiz (equipment and instruments) ----------
export function PictureQuizScreen() {
  const { t } = useApp();
  const [items, setItems] = useState(null);
  const [round, setRound] = useState(null);
  const [chosen, setChosen] = useState(null);
  const [score, setScore] = useState({ right: 0, total: 0 });
  useEffect(() => {
    import("./VivaScreen.jsx").then(m => m.loadVivaBooklet()).then(async b => {
      let list = (b.VIVA_ITEMS || []).filter(x => (x.photos || []).length || x.drawing);
      if (list.length < 8) { const icu = await import("../data/vivaBooklet.js"); list = [...list, ...icu.VIVA_ITEMS.filter(x => (x.photos || []).length)]; }
      setItems(list);
    }).catch(() => setItems([]));
  }, []);
  const next = () => {
    if (!items || items.length < 4) return;
    const it = items[Math.floor(Math.random() * items.length)];
    const pics = (it.photos || []).map(p => p.src).concat(it.drawing ? [it.drawing] : []);
    const others = items.filter(x => x.name !== it.name);
    const same = others.filter(x => x.category === it.category);
    const pool = (same.length >= 3 ? same : others).sort(() => Math.random() - 0.5).slice(0, 3).map(x => x.name);
    const opts = [...pool, it.name].sort(() => Math.random() - 0.5);
    setRound({ it, src: pics[Math.floor(Math.random() * pics.length)], opts }); setChosen(null);
  };
  useEffect(() => { if (items && !round) next(); }, [items]);
  if (items === null) return <EmptyState icon={ImageIcon} text="Loading pictures…" />;
  if (!round) return <EmptyState icon={ImageIcon} text="No pictures available yet" />;
  const pick = o => { if (chosen) return; setChosen(o); setScore(s => ({ right: s.right + (o === round.it.name ? 1 : 0), total: s.total + 1 })); };
  return (
    <div className="fade-in">
      <SectionHeader icon={ImageIcon} title="Picture Quiz" action={<div className="f-mono" style={{ fontSize: 13, fontWeight: 800, color: t.textMuted }}>{score.right}/{score.total}</div>} />
      <Card style={{ padding: 10, marginBottom: 12, background: "#fff" }}>
        <img src={round.src} alt="Identify this item" style={{ display: "block", width: "100%", maxHeight: 300, objectFit: "contain", borderRadius: 10 }} />
      </Card>
      <div style={{ fontSize: 15, fontWeight: 800, color: t.text, marginBottom: 10 }}>What is this?</div>
      <div style={{ display: "flex", flexDirection: "column", gap: 8, marginBottom: 12 }}>
        {round.opts.map(o => {
          const right = chosen && o === round.it.name, wrong = chosen === o && o !== round.it.name;
          return <Card key={o} hover={!chosen} onClick={() => pick(o)} style={{ padding: "12px 14px", borderColor: right ? t.emerald : wrong ? t.red : t.cardBorder, background: right ? t.emeraldSoft : wrong ? t.redSoft : t.card }}><div style={{ fontSize: 14.5, fontWeight: 600, color: t.text }}>{o}</div></Card>;
        })}
      </div>
      {chosen && (
        <>
          <Card style={{ padding: 14, marginBottom: 12 }}>
            <div style={{ fontSize: 14, fontWeight: 800, color: chosen === round.it.name ? t.emerald : t.red }}>{chosen === round.it.name ? "Correct!" : `It is: ${round.it.name}`}</div>
            {round.it.sayFirst && <div style={{ fontSize: 13.5, color: t.text, marginTop: 6, lineHeight: 1.5 }}>{String(round.it.sayFirst).replace(/[“”]/g, "")}</div>}
          </Card>
          <Button full icon={RefreshCw} onClick={next}>Next picture</Button>
        </>
      )}
    </div>
  );
}

// ---------- Progress report for parents / sponsors ----------
export function ProgressReportScreen() {
  const { t, profile, history, streak } = useApp();
  const { overall, list } = useMemo(() => readinessOf(history), [history]);
  const answered = history.reduce((s, h) => s + (h.total || 0), 0);
  const avg = history.length ? Math.round(history.reduce((s, h) => s + h.pct, 0) / history.length) : 0;
  const last30 = history.filter(h => Date.now() - new Date(h.date).getTime() < 30 * 86400000);
  const strong = [...list].filter(c => c.total >= 10).sort((a, b) => b.pct - a.pct).slice(0, 3);
  const weak = [...list].filter(c => c.total >= 10).sort((a, b) => a.pct - b.pct).slice(0, 3);
  const text = `📊 *${profile.name || "My"} study progress* — ${PROGRAMME.name} Prep Pro\n\n` +
    `✅ Exam readiness: ${overall}%\n📝 Practice exams taken: ${history.length} (${last30.length} in the last 30 days)\n❓ Questions answered: ${answered}\n🎯 Average score: ${avg}%\n🔥 Study streak: ${streak || 0} day(s)\n` +
    (strong.length ? `\n💪 Strongest: ${strong.map(c => `${c.name} (${c.pct}%)`).join(", ")}` : "") +
    (weak.length ? `\n📌 Working on: ${weak.map(c => `${c.name} (${c.pct}%)`).join(", ")}` : "") +
    `\n\nReport date: ${new Date().toLocaleDateString("en-GB", { day: "numeric", month: "long", year: "numeric" })}`;
  const share = () => { if (navigator.share) navigator.share({ title: "My study progress", text }).catch(() => {}); else window.open(`https://wa.me/?text=${encodeURIComponent(text)}`, "_blank", "noopener"); };
  return (
    <div className="fade-in">
      <SectionHeader icon={Share2} title="Progress Report" />
      <Card style={{ padding: 16, marginBottom: 14 }}>
        <div style={{ fontSize: 14, color: t.text, lineHeight: 1.5, marginBottom: 10 }}>Send this report to your parents, sponsor or lecturer so they can follow your progress.</div>
        <div style={{ padding: 14, borderRadius: 12, background: t.bgAlt || t.navySoft, fontSize: 13.5, color: t.text, whiteSpace: "pre-line", lineHeight: 1.55 }}>{text.replace(/\*/g, "")}</div>
      </Card>
      <Button full icon={Share2} onClick={share}>Share on WhatsApp</Button>
    </div>
  );
}

// ---------- Admin: school dashboard ----------
export function SchoolDashboardScreen() {
  const { t, isAdmin } = useApp();
  const [rows, setRows] = useState(null);
  const [err, setErr] = useState("");
  useEffect(() => {
    if (!isAdmin) return;
    supabase.rpc("admin_school_stats", { p_programme: PROGRAMME_ID }).then(({ data, error }) => { if (error) setErr("Could not load the dashboard. Try again in a few minutes."); setRows(data || []); });
  }, [isAdmin]);
  if (!isAdmin) return <EmptyState icon={School} text="Admins only" />;
  const total = (rows || []).reduce((s, r) => s + Number(r.students), 0);
  return (
    <div className="fade-in">
      <SectionHeader icon={School} title="Schools Dashboard" />
      <Card style={{ padding: 14, marginBottom: 14, background: t.navySoft, border: "none" }}>
        <div style={{ fontSize: 13, color: t.navy, lineHeight: 1.5 }}><b>{total}</b> students in <b>{(rows || []).length}</b> schools use the {PROGRAMME.name} app. Use this to approach schools for group subscriptions.</div>
      </Card>
      {err && <div style={{ color: t.red, fontSize: 13, marginBottom: 10 }}>{err}</div>}
      {rows === null ? <EmptyState icon={School} text="Loading…" /> : rows.map(r => (
        <Card key={r.school} style={{ padding: "12px 14px", marginBottom: 8 }}>
          <div style={{ fontSize: 14, fontWeight: 800, color: t.text }}>{r.school}</div>
          <div style={{ display: "flex", gap: 14, flexWrap: "wrap", fontSize: 12.5, color: t.textMuted, marginTop: 4 }}>
            <span>👩‍🎓 {r.students} students</span><span>🟢 {r.active_30d} active (30 days)</span><span>💳 {r.subscribers} paid</span><span>📝 {r.attempts} exams</span><span>🎯 {r.avg_pct ?? "–"}% avg</span>
          </div>
        </Card>
      ))}
    </div>
  );
}

export function ReferralRewardsNote() {
  const { t } = useApp();
  const [r, setR] = useState(null);
  useEffect(() => { supabase.rpc("my_referral_rewards", { p_programme: PROGRAMME_ID }).then(({ data }) => setR(data || null), () => {}); }, []);
  return (
    <div style={{ fontSize: 12.5, color: t.textMuted, marginTop: 10, lineHeight: 1.5 }}>
      🎁 <b>Earn 7 free days</b> for every friend who subscribes with your link.
      {r && r.friends_paid > 0 && <> You have earned <b>{r.earned_days}</b> day{r.earned_days === 1 ? "" : "s"}{r.banked_days ? `, plus ${r.banked_days} waiting for your next subscription` : ""}.</>}
    </div>
  );
}
