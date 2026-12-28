import { useEffect, useMemo, useState } from "react";
import { GraduationCap, ChevronLeft, ChevronRight, CheckCircle2, Circle, Clock, Search, Lock, Crown, Gift, Lightbulb, AlertTriangle, ChevronDown, ClipboardList } from "lucide-react";
import { Card, SectionHeader, EmptyState, useApp } from "../ui/kit.jsx";
import { LEARNING_MODULES as CCN_MODULES } from "../data/learning.js";
import { ANAES_LEARNING_MODULES } from "../data/programmes/anaesLearning.js";
import { PERIOP_LEARNING_MODULES } from "../data/programmes/periopLearning.js";
import { GEN_ALL_MODULES, MID_ALL_MODULES } from "../data/programmes/genMidLearning.js";
import { ONC_LEARNING_MODULES } from "../data/programmes/oncLessons.js";
import { PROGRAMME } from "../programmes.js";

// Each programme's Learning content. Only Critical Care has the big note library.
export const LEARNING_MODULES = { ccn: CCN_MODULES, anaes: ANAES_LEARNING_MODULES, periop: PERIOP_LEARNING_MODULES, gen: GEN_ALL_MODULES, mid: MID_ALL_MODULES, onc: ONC_LEARNING_MODULES }[PROGRAMME.id] || [];
import { FIGURES } from "../data/learningFigures.jsx";
import { ListenBar } from "./NurseTools3Screens.jsx";

// "Completed" ticks are kept on this device.
const DONE_KEY = "learning-done";
function readDone() { try { return JSON.parse(window.localStorage.getItem(DONE_KEY) || "{}") || {}; } catch { return {}; } }
function writeDone(v) { try { window.localStorage.setItem(DONE_KEY, JSON.stringify(v)); } catch { /* storage unavailable */ } }

// The bigger note library is loaded only when this screen opens.
let libraryCache = null;
function loadLibrary() {
  if (!PROGRAMME.isCcn) return Promise.resolve([]);
  if (!libraryCache) libraryCache = import("../data/learningLibrary.js").then(m => m.LIBRARY_MODULES).catch(e => { libraryCache = null; throw e; });
  return libraryCache;
}

// **bold** support inside lesson text.
function Bold({ text }) {
  const parts = String(text).split(/\*\*(.+?)\*\*/g);
  return parts.map((p, i) => (i % 2 ? <strong key={i}>{p}</strong> : p));
}

// Line breaks are kept; a line starting with 💡 is the "simple explanation" and is shown in green.
function Rich({ text }) {
  const { t } = useApp();
  const lines = String(text).split("\n");
  if (lines.length === 1) return <Bold text={text} />;
  return lines.map((ln, i) => {
    if (!ln.trim()) return <span key={i} style={{ display: "block", height: 8 }} />;
    const simple = ln.startsWith("💡");
    return (
      <span key={i} style={{ display: "block", ...(simple ? { color: t.emerald, fontSize: "0.93em", marginTop: 4 } : {}) }}>
        <Bold text={ln} />
      </span>
    );
  });
}

function lessonText(lesson) {
  const out = [lesson.title, lesson.summary || ""];
  for (const b of lesson.blocks) {
    if (b.text) out.push(b.text);
    if (b.items) out.push(...b.items.flat());
    if (b.head) out.push(...b.head);
    if (b.rows) out.push(...b.rows.flat());
    if (b.title) out.push(b.title);
    for (const k of ["line", "simple", "nurse", "caption"]) if (b[k]) out.push(b[k]);
  }
  return out.join(" ").replace(/\*\*/g, "").toLowerCase();
}

function QA({ q, a }) {
  const { t } = useApp();
  const [open, setOpen] = useState(false);
  return (
    <div style={{ border: `1px solid ${t.cardBorder}`, borderRadius: 12, marginBottom: 8, overflow: "hidden" }}>
      <button onClick={() => setOpen(!open)} className="press"
        style={{ width: "100%", display: "flex", alignItems: "center", gap: 10, padding: "12px 14px", background: t.bgAlt, border: "none", cursor: "pointer", textAlign: "left", color: t.text, fontSize: 15.5, fontWeight: 700, lineHeight: 1.5 }}>
        <span style={{ flex: 1, minWidth: 0 }}><Rich text={q} /></span>
        <ChevronDown size={16} color={t.textFaint} style={{ flexShrink: 0, transform: open ? "rotate(180deg)" : "none", transition: "transform .2s" }} />
      </button>
      {open && <div style={{ padding: "12px 14px 16px", fontSize: 15.5, lineHeight: 1.7, color: t.text, background: t.emeraldSoft }}><Rich text={a} /></div>}
    </div>
  );
}

function Block({ b }) {
  const { t } = useApp();
  const body = { fontSize: 16, lineHeight: 1.7, color: t.text };
  switch (b.type) {
    case "h":
      return <div className="f-serif" style={{ fontSize: 20, fontWeight: 700, color: t.navy, margin: "28px 0 10px", lineHeight: 1.3 }}><Rich text={b.text} /></div>;
    case "p":
      return <p style={{ ...body, margin: "0 0 12px" }}><Rich text={b.text} /></p>;
    case "list":
      return (
        <div style={{ display: "flex", flexDirection: "column", gap: 8, margin: "0 0 14px" }}>
          {b.items.map((it, i) => (
            <div key={i} style={{ display: "flex", gap: 10 }}>
              <div style={{ width: 6, height: 6, borderRadius: "50%", background: t.navy, marginTop: 9, flexShrink: 0 }} />
              <div style={{ ...body, minWidth: 0 }}><Rich text={it} /></div>
            </div>
          ))}
        </div>
      );
    case "steps":
      return (
        <div style={{ display: "flex", flexDirection: "column", gap: 10, margin: "0 0 14px" }}>
          {b.items.map((it, i) => (
            <div key={i} style={{ display: "flex", gap: 12 }}>
              <div style={{ width: 24, height: 24, borderRadius: "50%", background: t.navy, color: "#fff", fontSize: 12, fontWeight: 800, display: "flex", alignItems: "center", justifyContent: "center", flexShrink: 0, marginTop: 1 }}>{i + 1}</div>
              <div style={{ ...body, minWidth: 0 }}><Rich text={it} /></div>
            </div>
          ))}
        </div>
      );
    case "table":
      return (
        <div style={{ overflowX: "auto", margin: "0 0 16px", border: `1px solid ${t.cardBorder}`, borderRadius: 12 }}>
          <table style={{ width: "100%", borderCollapse: "collapse", fontSize: 15, minWidth: b.head.length > 4 ? 520 : 0 }}>
            <thead>
              <tr>{b.head.map((h, i) => <th key={i} style={{ background: t.navy, color: "#fff", textAlign: "left", padding: "9px 12px", fontWeight: 700 }}><Rich text={h} /></th>)}</tr>
            </thead>
            <tbody>
              {b.rows.map((r, i) => (
                <tr key={i} style={{ background: i % 2 ? t.bgAlt : t.card }}>
                  {r.map((c, j) => <td key={j} style={{ padding: "9px 12px", borderTop: `1px solid ${t.cardBorder}`, color: t.text, verticalAlign: "top", lineHeight: 1.5, fontWeight: j === 0 ? 600 : 400 }}><Rich text={c} /></td>)}
                </tr>
              ))}
            </tbody>
          </table>
        </div>
      );
    case "key":
      return (
        <div style={{ display: "grid", gridTemplateColumns: "repeat(auto-fill, minmax(150px, 1fr))", gap: 8, margin: "0 0 16px" }}>
          {b.items.map(([k, v], i) => (
            <div key={i} style={{ background: t.navySoft, border: `1px solid ${t.navy}22`, borderRadius: 12, padding: "10px 12px", minWidth: 0 }}>
              <div style={{ fontSize: 13, fontWeight: 700, color: t.textMuted }}>{k}</div>
              <div style={{ fontSize: 15.5, fontWeight: 700, color: t.navy, marginTop: 2, fontVariantNumeric: "tabular-nums" }}><Rich text={v} /></div>
            </div>
          ))}
        </div>
      );
    case "tip":
    case "warn": {
      const warn = b.type === "warn";
      const Icon = warn ? AlertTriangle : Lightbulb;
      const c = warn ? t.red : t.emerald;
      return (
        <div style={{ display: "flex", gap: 10, background: warn ? t.redSoft : t.emeraldSoft, borderLeft: `4px solid ${c}`, borderRadius: 10, padding: "12px 14px", margin: "0 0 14px" }}>
          <Icon size={17} color={c} style={{ flexShrink: 0, marginTop: 2 }} />
          <div style={{ ...body, minWidth: 0 }}><Rich text={b.text} /></div>
        </div>
      );
    }
    case "explain":
      return (
        <div style={{ border: `1px solid ${t.cardBorder}`, borderRadius: 14, overflow: "hidden", margin: "0 0 14px" }}>
          <div style={{ background: t.navySoft, padding: "12px 16px", borderLeft: `4px solid ${t.navy}` }}>
            <div style={{ fontSize: 11.5, fontWeight: 800, color: t.navy, letterSpacing: 0.6, marginBottom: 4 }}>{b.label || "📖 THE LECTURE SAYS"}</div>
            <div style={{ ...body, fontWeight: 700 }}><Rich text={b.line} /></div>
          </div>
          <div style={{ padding: "12px 16px", borderLeft: `4px solid ${t.emerald}` }}>
            <div style={{ fontSize: 11.5, fontWeight: 800, color: t.emerald, letterSpacing: 0.6, marginBottom: 4 }}>💡 IN SIMPLE WORDS</div>
            <div style={body}><Rich text={b.simple} /></div>
          </div>
          {b.nurse && (
            <div style={{ padding: "10px 16px 12px", borderLeft: `4px solid ${t.amber || t.navy}`, borderTop: `1px dashed ${t.cardBorder}` }}>
              <div style={{ fontSize: 11.5, fontWeight: 800, color: t.amber || t.navy, letterSpacing: 0.6, marginBottom: 4 }}>🩺 NURSE'S ROLE</div>
              <div style={{ ...body, fontSize: 15 }}><Rich text={b.nurse} /></div>
            </div>
          )}
        </div>
      );
    case "figure": {
      const Fig = FIGURES[b.name];
      if (!Fig) return null;
      return (
        <figure style={{ margin: "4px 0 18px", border: `1px solid ${t.cardBorder}`, borderRadius: 14, padding: "14px 12px 10px", background: t.bgAlt, color: t.text }}>
          <Fig />
          {b.caption && <figcaption style={{ fontSize: 14, color: t.textMuted, lineHeight: 1.55, marginTop: 8, textAlign: "center" }}><Rich text={b.caption} /></figcaption>}
        </figure>
      );
    }
    case "image":
      return (
        <figure style={{ margin: "4px 0 18px", border: `1px solid ${t.cardBorder}`, borderRadius: 14, padding: 10, background: "#fff" }}>
          <img src={b.src} alt={b.alt || b.caption || ""} loading="lazy" style={{ display: "block", width: "100%", maxWidth: 560, height: "auto", margin: "0 auto", borderRadius: 8 }} />
          {b.caption && <figcaption style={{ fontSize: 14, color: "#475569", lineHeight: 1.55, marginTop: 8, textAlign: "center" }}><Rich text={b.caption} /></figcaption>}
        </figure>
      );
    case "plan":
      return (
        <div style={{ border: `1px solid ${t.cardBorder}`, borderRadius: 12, overflow: "hidden", margin: "0 0 14px" }}>
          <div style={{ display: "flex", alignItems: "center", gap: 8, background: t.navySoft, padding: "10px 14px", fontSize: 14, fontWeight: 700, color: t.navy }}>
            <ClipboardList size={16} style={{ flexShrink: 0 }} /><span style={{ minWidth: 0 }}><Rich text={b.title} /></span>
          </div>
          {b.items.map(([k, v], i) => (
            <div key={i} style={{ padding: "9px 14px", borderTop: `1px solid ${t.cardBorder}` }}>
              <div style={{ fontSize: 12, fontWeight: 700, color: t.textMuted, marginBottom: 2 }}>{k}</div>
              <div style={{ ...body, fontSize: 14 }}><Rich text={v} /></div>
            </div>
          ))}
        </div>
      );
    case "qa":
      return (
        <div style={{ margin: "6px 0 14px" }}>
          <div style={{ fontSize: 12, fontWeight: 800, color: t.textMuted, textTransform: "uppercase", letterSpacing: 0.5, marginBottom: 8 }}>Test yourself</div>
          {b.items.map(([q, a], i) => <QA key={i} q={q} a={a} />)}
        </div>
      );
    default:
      return null;
  }
}

function BackButton({ onClick, label }) {
  const { t } = useApp();
  return (
    <button onClick={onClick} className="press" style={{ display: "flex", alignItems: "center", gap: 6, background: "none", border: "none", color: t.navy, fontWeight: 700, fontSize: 13.5, cursor: "pointer", padding: 0, marginBottom: 16 }}>
      <ChevronLeft size={16} /> {label}
    </button>
  );
}

// Without a subscription, the first FREE_PER_MODULE lessons of every section
// are open so students can try Learning before paying.
const FREE_PER_MODULE = 2;

function LessonRow({ lesson, done, onClick, subtitle, locked }) {
  const { t } = useApp();
  return (
    <Card hover onClick={onClick} style={{ padding: "14px 16px", marginBottom: 10, display: "flex", alignItems: "center", gap: 12 }}>
      {locked ? <Lock size={18} color={t.textFaint} style={{ flexShrink: 0 }} /> : done ? <CheckCircle2 size={20} color={t.emerald} style={{ flexShrink: 0 }} /> : <Circle size={20} color={t.textFaint} style={{ flexShrink: 0 }} />}
      <div style={{ flex: 1, minWidth: 0 }}>
        <div style={{ fontSize: 14.5, fontWeight: 700, color: locked ? t.textMuted : t.text }}>{lesson.title}</div>
        {locked === false && <span style={{ display: "inline-block", marginTop: 4, fontSize: 10.5, fontWeight: 800, letterSpacing: 0.4, color: t.emerald, background: t.emeraldSoft, borderRadius: 5, padding: "2px 6px" }}>FREE</span>}
        <div style={{ fontSize: 12.5, color: t.textFaint, marginTop: 2, lineHeight: 1.45 }}>{subtitle || lesson.summary}</div>
      </div>
      {lesson.minutes ? <div style={{ display: "flex", alignItems: "center", gap: 4, fontSize: 12, color: t.textFaint, flexShrink: 0 }}><Clock size={13} />{lesson.minutes} min</div> : null}
      <ChevronRight size={16} color={t.textFaint} style={{ flexShrink: 0 }} />
    </Card>
  );
}

export default function LearningScreen({ go, initialModule }) {
  const { t, hasGrandfatheredAccess, isAdmin } = useApp();
  const fullAccess = !!(isAdmin || hasGrandfatheredAccess);
  // locked === undefined for subscribers (no badges), true/false on the free trial.
  const lockState = (m, l) => (fullAccess ? undefined : m.lessons.indexOf(l) >= FREE_PER_MODULE);
  const [done, setDone] = useState(readDone);
  const [moduleId, setModuleId] = useState(initialModule || null);
  const [lessonId, setLessonId] = useState(null);
  const [query, setQuery] = useState("");

  useEffect(() => { window.scrollTo?.(0, 0); }, [moduleId, lessonId]);

  const [library, setLibrary] = useState(null);
  const [libError, setLibError] = useState(false);
  useEffect(() => {
    if (libError) return undefined;
    let alive = true;
    loadLibrary().then(l => { if (alive) setLibrary(l); }).catch(() => { if (alive) setLibError(true); });
    return () => { alive = false; };
  }, [libError]);
  const modules = useMemo(() => {
    const all = [...LEARNING_MODULES, ...(library || [])];
    return [...all.filter(m => m.featured), ...(library || []), ...LEARNING_MODULES.filter(m => !m.featured)];
  }, [library]);

  const index = useMemo(() => modules.flatMap(m => m.lessons.map(l => ({ m, l, text: lessonText(l) }))), [modules]);
  const mod = modules.find(m => m.id === moduleId);
  const lesson = mod?.lessons.find(l => l.id === lessonId);

  function toggleDone(id) {
    const next = { ...done, [id]: !done[id] };
    setDone(next);
    writeDone(next);
  }
  function open(m, l) { setModuleId(m.id); setLessonId(l ? l.id : null); setQuery(""); }

  // ----- Lesson reader -----
  if (mod && lesson) {
    const i = mod.lessons.indexOf(lesson);
    const prev = mod.lessons[i - 1], next = mod.lessons[i + 1];
    const isDone = !!done[lesson.id];
    return (
      <div className="fade-in" style={{ maxWidth: 760 }}>
        <BackButton onClick={() => setLessonId(null)} label={mod.title} />
        <Card style={{ padding: "22px 20px" }}>
          <div style={{ fontSize: 12, fontWeight: 700, color: t.navy, textTransform: "uppercase", letterSpacing: 0.5, marginBottom: 6 }}>
            {mod.icon} {mod.title} · Lesson {i + 1} of {mod.lessons.length}
          </div>
          <div className="f-serif" style={{ fontSize: 22, fontWeight: 700, color: t.text, lineHeight: 1.3, marginBottom: 6 }}>{lesson.title}</div>
          {lesson.summary && <div style={{ fontSize: 14, color: t.textMuted, lineHeight: 1.55, marginBottom: 18 }}>{lesson.summary}</div>}
          {lockState(mod, lesson) ? (
            <>
              <div style={{ position: "relative", maxHeight: 260, overflow: "hidden" }}>
                {lesson.blocks.slice(0, 3).map((b, k) => <Block key={k} b={b} />)}
                <div style={{ position: "absolute", left: 0, right: 0, bottom: 0, height: 140, background: `linear-gradient(to bottom, transparent, ${t.card})` }} />
              </div>
              <div style={{ textAlign: "center", padding: "18px 8px 4px" }}>
                <div style={{ width: 48, height: 48, borderRadius: 14, background: t.navy, display: "flex", alignItems: "center", justifyContent: "center", margin: "0 auto 12px" }}><Lock size={22} color="#fff" /></div>
                <div style={{ fontSize: 16, fontWeight: 800, color: t.text, marginBottom: 6 }}>Unlock the rest of this lesson</div>
                <div style={{ fontSize: 13.5, color: t.textMuted, lineHeight: 1.5, marginBottom: 16 }}>The first {FREE_PER_MODULE} lessons in every section are free. Subscribe to open all {index.length} lessons, with tables, diagrams and exam questions.</div>
                <button onClick={() => go && go("subscribe")} className="press" style={{ display: "inline-flex", alignItems: "center", gap: 8, background: t.navy, color: "#fff", border: "none", borderRadius: 12, padding: "12px 22px", fontSize: 14.5, fontWeight: 700, cursor: "pointer" }}>
                  <Crown size={16} /> Unlock all lessons
                </button>
              </div>
            </>
          ) : (<>
          <ListenBar lesson={lesson} />
          {lesson.blocks.map((b, k) => <Block key={k} b={b} />)}
          <button onClick={() => toggleDone(lesson.id)} className="press"
            style={{ width: "100%", marginTop: 10, display: "flex", alignItems: "center", justifyContent: "center", gap: 8, padding: "12px 14px", borderRadius: 12, cursor: "pointer", fontSize: 14, fontWeight: 700,
              border: `1px solid ${isDone ? t.emerald : t.cardBorder}`, background: isDone ? t.emeraldSoft : t.bgAlt, color: isDone ? t.emerald : t.text }}>
            {isDone ? <CheckCircle2 size={17} /> : <Circle size={17} />} {isDone ? "Completed" : "Mark as completed"}
          </button>
          </>)}
        </Card>
        <div style={{ display: "flex", gap: 10, marginTop: 14, flexWrap: "wrap" }}>
          {prev && <Card hover onClick={() => setLessonId(prev.id)} style={{ flex: "1 1 200px", padding: "12px 14px", minWidth: 0 }}>
            <div style={{ fontSize: 11.5, color: t.textFaint, display: "flex", alignItems: "center", gap: 4 }}><ChevronLeft size={13} />Previous</div>
            <div style={{ fontSize: 13.5, fontWeight: 700, color: t.text, marginTop: 2 }}>{prev.title}</div>
          </Card>}
          {next && <Card hover onClick={() => setLessonId(next.id)} style={{ flex: "1 1 200px", padding: "12px 14px", minWidth: 0, textAlign: "right" }}>
            <div style={{ fontSize: 11.5, color: t.textFaint, display: "flex", alignItems: "center", gap: 4, justifyContent: "flex-end" }}>Next<ChevronRight size={13} /></div>
            <div style={{ fontSize: 13.5, fontWeight: 700, color: t.text, marginTop: 2 }}>{next.title}</div>
          </Card>}
        </div>
      </div>
    );
  }

  // ----- Lessons in one module -----
  if (mod) {
    const n = mod.lessons.filter(l => done[l.id]).length;
    return (
      <div className="fade-in" style={{ maxWidth: 760 }}>
        <BackButton onClick={() => setModuleId(null)} label="All modules" />
        <div style={{ display: "flex", alignItems: "center", gap: 12, marginBottom: 6 }}>
          <div style={{ fontSize: 30 }}>{mod.icon}</div>
          <div className="f-serif" style={{ fontSize: 21, fontWeight: 700, color: t.text }}>{mod.title}</div>
        </div>
        <div style={{ fontSize: 13.5, color: t.textMuted, marginBottom: 6 }}>{mod.description}</div>
        <div style={{ fontSize: 12.5, color: t.textFaint, marginBottom: 16 }}>{n} of {mod.lessons.length} lessons completed</div>
        {!fullAccess && mod.lessons.length > FREE_PER_MODULE && (
          <div style={{ fontSize: 12.5, color: t.textMuted, marginBottom: 12 }}>🎁 The first {FREE_PER_MODULE} lessons are free. 🔒 lessons open with a subscription.</div>
        )}
        {mod.lessons.map(l => <LessonRow key={l.id} lesson={l} done={done[l.id]} locked={lockState(mod, l)} onClick={() => setLessonId(l.id)} />)}
      </div>
    );
  }

  // ----- Module list + search -----
  const q = query.trim().toLowerCase();
  const results = q.length >= 2 ? index.filter(x => x.text.includes(q)) : [];
  const total = index.length, completed = index.filter(x => done[x.l.id]).length;
  return (
    <div className="fade-in">
      <SectionHeader icon={GraduationCap} title="Learning" />
      <Card style={{ padding: "14px 18px", marginBottom: 16, background: t.navySoft, border: `1px solid ${t.navy}22` }}>
        <div style={{ fontSize: 13.5, color: t.textMuted, lineHeight: 1.55 }}>
          Short lessons that explain the topics step by step, with key numbers, tables, exam tips and quick self-tests. New lessons are added regularly.
        </div>
        <div style={{ height: 6, borderRadius: 4, background: t.cardBorder, overflow: "hidden", marginTop: 12 }}>
          <div style={{ height: "100%", width: `${total ? (100 * completed) / total : 0}%`, background: t.emerald, borderRadius: 4 }} />
        </div>
        <div style={{ fontSize: 12, color: t.textFaint, marginTop: 6 }}>{completed} of {total} lessons completed</div>
      </Card>

      {!fullAccess && (
        <Card style={{ padding: "14px 16px", marginBottom: 16, background: t.emeraldSoft, border: `1px solid ${t.emerald}` }}>
          <div style={{ display: "flex", alignItems: "center", gap: 10 }}>
            <Gift size={20} color={t.emerald} style={{ flexShrink: 0 }} />
            <div style={{ flex: 1, fontSize: 13.5, color: t.text, lineHeight: 1.45 }}><strong>Try Learning free:</strong> the first {FREE_PER_MODULE} lessons in every section are open. Subscribe to unlock all {total} lessons.</div>
          </div>
          <button onClick={() => go && go("subscribe")} className="press" style={{ marginTop: 10, background: t.navy, color: "#fff", border: "none", borderRadius: 10, padding: "9px 14px", fontSize: 13, fontWeight: 700, cursor: "pointer", display: "inline-flex", alignItems: "center", gap: 6 }}><Crown size={14} /> See plans</button>
        </Card>
      )}

      <div style={{ position: "relative", marginBottom: 16 }}>
        <Search size={16} color={t.textFaint} style={{ position: "absolute", left: 14, top: "50%", transform: "translateY(-50%)" }} />
        <input id="learning-search" value={query} onChange={e => setQuery(e.target.value)} placeholder="Search lessons"
          style={{ width: "100%", boxSizing: "border-box", padding: "12px 14px 12px 40px", borderRadius: 12, border: `1px solid ${t.cardBorder}`, background: t.card, color: t.text, fontSize: 14, outline: "none" }} />
      </div>

      {q.length >= 2 ? (
        results.length ? results.map(({ m, l }) => <LessonRow key={l.id} lesson={l} done={done[l.id]} locked={lockState(m, l)} onClick={() => open(m, l)} subtitle={`${m.icon} ${m.title}`} />)
          : <EmptyState icon={Search} text="No lessons match your search" />
      ) : (
        <div style={{ display: "grid", gridTemplateColumns: "repeat(auto-fill, minmax(230px, 1fr))", gap: 14 }}>
          {modules.map(m => {
            const n = m.lessons.filter(l => done[l.id]).length;
            return (
              <Card key={m.id} hover onClick={() => open(m)} style={{ padding: 20, ...(m.featured ? { gridColumn: "1 / -1", background: t.emeraldSoft, border: `1px solid ${t.emerald}55` } : {}) }}>
                {m.featured && <div style={{ display: "inline-block", fontSize: 11, fontWeight: 800, letterSpacing: 0.6, color: "#fff", background: t.emerald, borderRadius: 6, padding: "3px 8px", marginBottom: 8 }}>NEW · WITH DIAGRAMS</div>}
                <div style={{ fontSize: 28, marginBottom: 8 }}>{m.icon}</div>
                <div style={{ fontSize: 15.5, fontWeight: 700, color: t.text, marginBottom: 4 }}>{m.title}</div>
                <div style={{ fontSize: 12.5, color: t.textMuted, lineHeight: 1.45, marginBottom: 10 }}>{m.description}</div>
                <div style={{ fontSize: 12, color: t.textFaint }}>{m.lessons.length} lesson{m.lessons.length === 1 ? "" : "s"} · {fullAccess ? `${n} done` : `${Math.min(FREE_PER_MODULE, m.lessons.length)} free`}</div>
              </Card>
            );
          })}
          {!library && (
            <Card style={{ padding: 20, display: "flex", alignItems: "center", justifyContent: "center", textAlign: "center", fontSize: 13.5, color: t.textMuted }}>
              {libError ? <span>Could not load the notes. <button onClick={() => setLibError(false)} style={{ background: "none", border: "none", color: t.navy, fontWeight: 700, cursor: "pointer", padding: 0, fontSize: 13.5 }}>Try again</button></span> : "Loading notes…"}
            </Card>
          )}
        </div>
      )}
    </div>
  );
}
