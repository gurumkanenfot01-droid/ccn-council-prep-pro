import React, { useMemo, useState } from "react";
import { CalendarCheck, PlayCircle, CheckCircle2, Circle, RefreshCw, Trash2, Target, BookOpen, XCircle, ClipboardList, ChevronDown, ChevronUp, Flame } from "lucide-react";
import { useApp, Card, Button, Chip, SectionHeader, IconBadge, EmptyState } from "../ui/kit.jsx";
import { CATEGORY_LIST } from "../App.jsx";
import { PROGRAMME, PROGRAMME_ID } from "../programmes.js";

// A day-by-day study timetable. The student picks the courses they want,
// rates each Weak / Mid / Strong and sets an exam date; the plan gives weak
// courses more days, adds a weekly mock + wrong-answer review, and ends with
// two revision days. Stored per programme and per user in localStorage.

const LEVELS = [
  { id: "weak", label: "Weak", weight: 3 },
  { id: "mid", label: "Mid", weight: 2 },
  { id: "strong", label: "Strong", weight: 1 },
];
const SESSIONS = [
  { min: 30, q: 15 },
  { min: 60, q: 30 },
  { min: 90, q: 45 },
  { min: 120, q: 60 },
];
const WEEKDAYS = ["Sun", "Mon", "Tue", "Wed", "Thu", "Fri", "Sat"];
const MAX_DAYS = 120;

const storageKey = uid => `planner:${PROGRAMME_ID}:${uid || "me"}`;
function loadPlan(uid) {
  try { const raw = localStorage.getItem(storageKey(uid)); return raw ? JSON.parse(raw) : null; } catch { return null; }
}
function savePlan(uid, plan) {
  try { if (plan) localStorage.setItem(storageKey(uid), JSON.stringify(plan)); else localStorage.removeItem(storageKey(uid)); } catch { /* storage unavailable */ }
}

const dayKey = d => `${d.getFullYear()}-${String(d.getMonth() + 1).padStart(2, "0")}-${String(d.getDate()).padStart(2, "0")}`;
const parseDay = s => { const [y, m, d] = s.split("-").map(Number); return new Date(y, m - 1, d); };
const addDays = (d, n) => { const x = new Date(d); x.setDate(x.getDate() + n); return x; };
const prettyDay = s => parseDay(s).toLocaleDateString(undefined, { weekday: "short", day: "numeric", month: "short" });

// Accuracy per category from the student's exam history.
function categoryAccuracy(history) {
  const acc = {};
  (history || []).forEach(h => Object.entries(h.bySource || {}).forEach(([cat, v]) => {
    if (!acc[cat]) acc[cat] = { correct: 0, total: 0 };
    acc[cat].correct += v.correct; acc[cat].total += v.total;
  }));
  return acc;
}
const suggestLevel = a => (!a || a.total < 5) ? "mid" : (a.correct / a.total < 0.5 ? "weak" : a.correct / a.total < 0.7 ? "mid" : "strong");

// Builds the list of days from `start` up to the day before the exam.
export function buildPlan({ courses, examDate, minutes, restDay, startDate }) {
  const session = SESSIONS.find(s => s.min === minutes) || SESSIONS[1];
  const start = startDate || new Date();
  start.setHours(0, 0, 0, 0);
  const exam = parseDay(examDate);
  let total = Math.round((exam - start) / 86400000);
  total = Math.max(3, Math.min(MAX_DAYS, total));

  // Weighted rotation: weak ×3, mid ×2, strong ×1, no back-to-back repeats once there are 3+ courses.
  const credit = {};
  courses.forEach(c => { credit[c.name] = 0; });
  const weight = c => (LEVELS.find(l => l.id === c.level) || LEVELS[1]).weight;
  let last = null;
  const nextCourse = (avoid = []) => {
    courses.forEach(c => { credit[c.name] += weight(c); });
    const pool = courses.filter(c => (courses.length < 3 || c.name !== last) && !avoid.includes(c.name));
    const pick = (pool.length ? pool : courses).reduce((a, b) => (credit[b.name] > credit[a.name] ? b : a));
    credit[pick.name] -= courses.reduce((s, c) => s + weight(c), 0);
    return pick;
  };
  const weakOnes = courses.filter(c => c.level === "weak");
  let id = 0;
  const task = (t) => ({ id: `t${id++}`, done: false, ...t });

  const days = [];
  let studyIndex = 0;
  for (let i = 0; i < total; i++) {
    const date = addDays(start, i);
    const key = dayKey(date);
    const left = total - i;
    if (restDay !== null && restDay !== undefined && date.getDay() === restDay && left > 2) {
      days.push({ date: key, kind: "rest", tasks: [] });
      continue;
    }
    studyIndex++;
    const tasks = [];
    if (left <= 2) {
      // Final two days: full mock + light revision of the weakest course.
      tasks.push(task({ type: "mock", label: "Final mock exam (all courses)", count: Math.max(50, session.q) }));
      const w = weakOnes.length ? weakOnes[i % weakOnes.length] : courses[i % courses.length];
      tasks.push(task({ type: "quiz", category: w.name, count: 15, label: `Light revision: ${w.name}` }));
      tasks.push(task({ type: "wrong", label: "Go over your wrong answers" }));
      days.push({ date: key, kind: "final", tasks });
      continue;
    }
    if (studyIndex % 7 === 0) {
      tasks.push(task({ type: "mock", label: "Weekly mock exam (all courses)", count: 50 }));
      tasks.push(task({ type: "wrong", label: "Review this week's wrong answers" }));
      days.push({ date: key, kind: "mock", tasks });
      continue;
    }
    const main = nextCourse();
    last = main.name;
    if (PROGRAMME.features?.learning && main.level !== "strong") {
      tasks.push(task({ type: "learn", category: main.name, label: `Read up on ${main.name} (lessons / notes)` }));
    }
    const mainCount = minutes >= 90 && courses.length > 1 ? Math.round(session.q * 0.65) : session.q;
    tasks.push(task({ type: "quiz", category: main.name, count: mainCount, label: `${mainCount} questions: ${main.name}` }));
    if (minutes >= 90 && courses.length > 1) {
      const review = nextCourse([main.name]);
      const rc = session.q - mainCount;
      tasks.push(task({ type: "quiz", category: review.name, count: rc, label: `${rc} questions: ${review.name}` }));
    }
    days.push({ date: key, kind: "study", focus: main.name, level: main.level, tasks });
  }
  return days;
}

export default function StudyPlannerScreen({ go, startQuiz }) {
  const { t, history, userId } = useApp();
  const [plan, setPlanState] = useState(() => loadPlan(userId));
  const [editing, setEditing] = useState(!plan);
  const setPlan = p => { setPlanState(p); savePlan(userId, p); };

  if (editing || !plan) {
    return <PlannerSetup t={t} history={history} existing={plan}
      onCancel={plan ? () => setEditing(false) : null}
      onSave={p => { setPlan(p); setEditing(false); }} />;
  }
  return <PlanView t={t} plan={plan} setPlan={setPlan} history={history} go={go} startQuiz={startQuiz}
    onEdit={() => setEditing(true)} onDelete={() => { if (window.confirm("Delete this study plan?")) { setPlan(null); setEditing(true); } }} />;
}

function PlannerSetup({ t, history, existing, onSave, onCancel }) {
  const acc = useMemo(() => categoryAccuracy(history), [history]);
  const defaultExam = dayKey(addDays(new Date(), 42));
  const [examDate, setExamDate] = useState(existing?.examDate || defaultExam);
  const [minutes, setMinutes] = useState(existing?.minutes || 60);
  const [restDay, setRestDay] = useState(existing?.restDay ?? null);
  const [picked, setPicked] = useState(() => {
    const m = {};
    (existing?.courses || []).forEach(c => { m[c.name] = c.level; });
    return m;
  });
  const cats = CATEGORY_LIST.filter(c => c.name !== "Pre-Council" || c.count > 0);
  const toggle = name => setPicked(p => {
    const n = { ...p };
    if (n[name]) delete n[name]; else n[name] = suggestLevel(acc[name]);
    return n;
  });
  const setLevel = (name, level) => setPicked(p => ({ ...p, [name]: level }));
  const pickedList = cats.filter(c => picked[c.name]).map(c => ({ name: c.name, level: picked[c.name] }));
  const daysLeft = Math.round((parseDay(examDate) - new Date(new Date().setHours(0, 0, 0, 0))) / 86400000);
  const weakSuggest = () => {
    const m = {};
    cats.forEach(c => { const a = acc[c.name]; if (a && a.total >= 5 && a.correct / a.total < 0.7) m[c.name] = suggestLevel(a); });
    setPicked(Object.keys(m).length ? m : picked);
  };

  function create() {
    const days = buildPlan({ courses: pickedList, examDate, minutes, restDay });
    onSave({ examDate, minutes, restDay, courses: pickedList, days, created: new Date().toISOString() });
  }

  const label = { fontSize: 13, fontWeight: 700, color: t.text, marginBottom: 8 };
  const hint = { fontSize: 12, color: t.textFaint, marginBottom: 10, lineHeight: 1.4 };

  return (
    <div className="fade-in">
      <SectionHeader icon={CalendarCheck} title={existing ? "Edit study plan" : "Create your study plan"} />
      <Card style={{ padding: 16, marginBottom: 14 }}>
        <div style={label}>1. When is your exam?</div>
        <input type="date" value={examDate} min={dayKey(addDays(new Date(), 3))} onChange={e => e.target.value && setExamDate(e.target.value)}
          style={{ width: "100%", boxSizing: "border-box", padding: "11px 12px", borderRadius: 12, border: `1px solid ${t.cardBorder}`, background: t.bgAlt, color: t.text, fontSize: 15 }} />
        <div style={{ ...hint, marginTop: 8, marginBottom: 0 }}>
          {daysLeft >= 3 ? `${daysLeft} days to go${daysLeft > MAX_DAYS ? ` (the plan covers the next ${MAX_DAYS} days; regenerate later)` : ""}.` : "Pick a date at least 3 days away."}
        </div>
      </Card>

      <Card style={{ padding: 16, marginBottom: 14 }}>
        <div style={label}>2. How long can you study each day?</div>
        <div style={{ display: "flex", flexWrap: "wrap", gap: 8 }}>
          {SESSIONS.map(s => (
            <Chip key={s.min} active={minutes === s.min} onClick={() => setMinutes(s.min)}>
              {s.min < 60 ? `${s.min} min` : `${s.min / 60} hr${s.min > 60 ? "s" : ""}`} · {s.q} Qs
            </Chip>
          ))}
        </div>
        <div style={{ ...label, marginTop: 16 }}>Rest day (optional)</div>
        <div style={{ display: "flex", flexWrap: "wrap", gap: 6 }}>
          <Chip active={restDay === null} onClick={() => setRestDay(null)}>None</Chip>
          {WEEKDAYS.map((w, i) => <Chip key={w} active={restDay === i} onClick={() => setRestDay(i)}>{w}</Chip>)}
        </div>
      </Card>

      <Card style={{ padding: 16, marginBottom: 14 }}>
        <div style={{ display: "flex", alignItems: "center", justifyContent: "space-between", gap: 8 }}>
          <div style={label}>3. Pick your courses and rate them</div>
          {Object.keys(acc).length > 0 && <Button size="sm" variant="soft" onClick={weakSuggest}>Use my weak areas</Button>}
        </div>
        <div style={hint}>Tap a course to add it. Weak courses get 3× the days, Mid 2×, Strong 1×. We pre-rate each course from your past scores when we have them.</div>
        {cats.length === 0 && <EmptyState icon={BookOpen} text="Questions are still loading…" />}
        <div style={{ display: "flex", flexDirection: "column", gap: 8 }}>
          {cats.map(c => {
            const on = !!picked[c.name];
            const a = acc[c.name];
            return (
              <div key={c.name} style={{ border: `1px solid ${on ? t.navy : t.cardBorder}`, borderRadius: 14, padding: "10px 12px", background: on ? t.navySoft : "transparent" }}>
                <div onClick={() => toggle(c.name)} style={{ display: "flex", alignItems: "center", gap: 10, cursor: "pointer" }}>
                  {on ? <CheckCircle2 size={20} color={t.navy} /> : <Circle size={20} color={t.textFaint} />}
                  <div style={{ flex: 1, minWidth: 0 }}>
                    <div style={{ fontSize: 14, fontWeight: 700, color: t.text }}>{typeof c.icon === "string" ? `${c.icon} ` : ""}{c.name}</div>
                    <div style={{ fontSize: 11.5, color: t.textFaint }}>{c.count} questions{a && a.total ? ` · your score ${Math.round(a.correct / a.total * 100)}%` : ""}</div>
                  </div>
                </div>
                {on && (
                  <div style={{ display: "flex", gap: 6, marginTop: 8, paddingLeft: 30 }}>
                    {LEVELS.map(l => (
                      <Chip key={l.id} active={picked[c.name] === l.id} onClick={() => setLevel(c.name, l.id)}>{l.label}</Chip>
                    ))}
                  </div>
                )}
              </div>
            );
          })}
        </div>
      </Card>

      <Button full size="lg" variant="accent" icon={CalendarCheck} disabled={!pickedList.length || daysLeft < 3} onClick={create}>
        {pickedList.length ? `Create my plan (${pickedList.length} course${pickedList.length > 1 ? "s" : ""})` : "Pick at least one course"}
      </Button>
      {onCancel && <div style={{ marginTop: 10 }}><Button full variant="ghost" onClick={onCancel}>Cancel</Button></div>}
    </div>
  );
}

// A quiz task counts as done when today's history has an attempt in that course.
function autoDone(task, dayDate, history) {
  if (task.done) return true;
  if (task.type !== "quiz" && task.type !== "mock") return false;
  const want = task.type === "mock" ? "All" : task.category;
  return (history || []).some(h => h.category === want && dayKey(new Date(h.date)) === dayDate);
}

function PlanView({ t, plan, setPlan, history, go, startQuiz, onEdit, onDelete }) {
  const today = dayKey(new Date());
  const [showAll, setShowAll] = useState(false);
  const days = plan.days.map(d => ({ ...d, tasks: d.tasks.map(tk => ({ ...tk, done: autoDone(tk, d.date, history) })) }));
  const allTasks = days.flatMap(d => d.tasks);
  const doneCount = allTasks.filter(x => x.done).length;
  const pct = allTasks.length ? Math.round(doneCount / allTasks.length * 100) : 0;
  const todayDay = days.find(d => d.date === today);
  const missed = days.filter(d => d.date < today && d.tasks.some(x => !x.done));
  const upcoming = days.filter(d => d.date > today);
  const examIn = Math.round((parseDay(plan.examDate) - parseDay(today)) / 86400000);
  // Streak of fully completed study days ending yesterday/today.
  let streak = 0;
  for (let i = days.length - 1; i >= 0; i--) {
    const d = days[i];
    if (d.date > today || d.kind === "rest") continue;
    if (d.tasks.every(x => x.done)) streak++; else if (d.date < today) break;
  }

  const toggle = (date, taskId) => {
    setPlan({ ...plan, days: plan.days.map(d => d.date !== date ? d : { ...d, tasks: d.tasks.map(x => x.id === taskId ? { ...x, done: !autoDone(x, d.date, history) } : x) }) });
  };
  const reschedule = () => {
    const kept = plan.days.filter(d => d.date < today);
    const fresh = buildPlan({ courses: plan.courses, examDate: plan.examDate, minutes: plan.minutes, restDay: plan.restDay });
    setPlan({ ...plan, days: [...kept, ...fresh] });
  };
  const run = tk => {
    if (tk.type === "quiz") startQuiz({ count: tk.count, category: tk.category });
    else if (tk.type === "mock") startQuiz({ count: tk.count, category: "All" });
    else if (tk.type === "wrong") go("wrongreview");
    else if (tk.type === "learn") go("learning");
  };
  const icon = { quiz: Target, mock: ClipboardList, wrong: XCircle, learn: BookOpen };

  const DayCard = ({ d, highlight }) => (
    <Card style={{ padding: 16, marginBottom: 10, border: highlight ? `2px solid ${t.navy}` : undefined }}>
      <div style={{ display: "flex", alignItems: "center", justifyContent: "space-between", marginBottom: d.tasks.length ? 10 : 0 }}>
        <div>
          <div style={{ fontSize: 14.5, fontWeight: 800, color: t.text }}>{highlight ? "Today · " : ""}{prettyDay(d.date)}</div>
          <div style={{ fontSize: 12, color: t.textFaint }}>
            {d.kind === "rest" ? "Rest day: recharge" : d.kind === "mock" ? "Mock + review day" : d.kind === "final" ? "Final revision" : `Focus: ${d.focus}`}
            {d.level ? ` · ${d.level}` : ""}
          </div>
        </div>
        {d.tasks.length > 0 && d.tasks.every(x => x.done) && <CheckCircle2 size={22} color={t.emerald} />}
      </div>
      {d.tasks.map(tk => {
        const I = icon[tk.type] || Target;
        return (
          <div key={tk.id} style={{ display: "flex", alignItems: "center", gap: 10, padding: "8px 0", borderTop: `1px solid ${t.cardBorder}` }}>
            <button onClick={() => toggle(d.date, tk.id)} aria-label={tk.done ? "Mark not done" : "Mark done"}
              style={{ background: "none", border: "none", padding: 0, cursor: "pointer", display: "flex" }}>
              {tk.done ? <CheckCircle2 size={22} color={t.emerald} /> : <Circle size={22} color={t.textFaint} />}
            </button>
            <I size={16} color={t.textMuted} style={{ flexShrink: 0 }} />
            <div style={{ flex: 1, minWidth: 0, fontSize: 13.5, color: tk.done ? t.textFaint : t.text, textDecoration: tk.done ? "line-through" : "none", lineHeight: 1.35 }}>{tk.label}</div>
            {!tk.done && d.date <= today && <Button size="sm" variant="soft" icon={PlayCircle} onClick={() => run(tk)}>Start</Button>}
          </div>
        );
      })}
    </Card>
  );

  return (
    <div className="fade-in">
      <SectionHeader icon={CalendarCheck} title="My Study Plan" action={<Button size="sm" variant="ghost" onClick={onEdit}>Edit</Button>} />
      <Card style={{ padding: 16, marginBottom: 14 }}>
        <div style={{ display: "flex", gap: 12, alignItems: "center" }}>
          <IconBadge icon={Flame} color={t.amber} bg={t.amberSoft} />
          <div style={{ flex: 1 }}>
            <div style={{ fontSize: 15, fontWeight: 800, color: t.text }}>
              {examIn > 0 ? `${examIn} day${examIn > 1 ? "s" : ""} to your exam` : examIn === 0 ? "Exam day: you've got this!" : "Exam date has passed"}
            </div>
            <div style={{ fontSize: 12, color: t.textFaint }}>{doneCount}/{allTasks.length} tasks done · {streak} day streak</div>
          </div>
          <div style={{ fontSize: 22, fontWeight: 800, color: t.navy }}>{pct}%</div>
        </div>
        <div style={{ height: 8, background: t.bgAlt, borderRadius: 8, marginTop: 12, overflow: "hidden" }}>
          <div style={{ width: `${pct}%`, height: "100%", background: t.emerald, borderRadius: 8 }} />
        </div>
      </Card>

      {missed.length > 0 && (
        <Card style={{ padding: 16, marginBottom: 14, background: t.amberSoft }}>
          <div style={{ fontSize: 13.5, fontWeight: 700, color: t.text, marginBottom: 4 }}>You have unfinished tasks on {missed.length} past day{missed.length > 1 ? "s" : ""}.</div>
          <div style={{ fontSize: 12, color: t.textMuted, marginBottom: 10 }}>No stress: rebuild the plan from today so the remaining days still cover everything.</div>
          <Button size="sm" variant="primary" icon={RefreshCw} onClick={reschedule}>Reschedule from today</Button>
        </Card>
      )}

      {todayDay ? <DayCard d={todayDay} highlight /> : (
        <Card style={{ padding: 16, marginBottom: 14 }}><div style={{ fontSize: 13.5, color: t.textMuted }}>{examIn <= 0 ? "Your plan is complete. Edit it to set a new exam date." : "Nothing scheduled today."}</div></Card>
      )}

      {upcoming.length > 0 && (
        <>
          <div style={{ fontSize: 13, fontWeight: 800, color: t.textMuted, margin: "18px 0 8px" }}>Coming up</div>
          {(showAll ? upcoming : upcoming.slice(0, 6)).map(d => <DayCard key={d.date} d={d} />)}
          {upcoming.length > 6 && (
            <Button full variant="ghost" icon={showAll ? ChevronUp : ChevronDown} onClick={() => setShowAll(s => !s)}>
              {showAll ? "Show less" : `Show all ${upcoming.length} days`}
            </Button>
          )}
        </>
      )}

      <div style={{ display: "flex", gap: 8, marginTop: 18 }}>
        <Button variant="soft" icon={RefreshCw} onClick={reschedule}>Rebuild from today</Button>
        <Button variant="ghost" icon={Trash2} onClick={onDelete}>Delete plan</Button>
      </div>
    </div>
  );
}

// Small home-screen card: today's first unfinished task.
export function TodayPlanCard({ go }) {
  const { t, history, userId } = useApp();
  const plan = loadPlan(userId);
  const today = dayKey(new Date());
  const d = plan?.days?.find(x => x.date === today);
  const left = d ? d.tasks.filter(tk => !autoDone(tk, d.date, history)) : [];
  return (
    <Card hover onClick={() => go("planner")} style={{ marginBottom: 18, display: "flex", alignItems: "center", gap: 12 }}>
      <IconBadge icon={CalendarCheck} color={t.navy} bg={t.navySoft} />
      <div style={{ flex: 1, minWidth: 0 }}>
        <div style={{ fontSize: 15, fontWeight: 800, color: t.text }}>{plan ? "Today's study plan" : "Make a study timetable"}</div>
        <div style={{ fontSize: 12.5, color: t.textMuted, lineHeight: 1.35 }}>
          {!plan ? "Pick your courses, mark them weak/mid/strong, and get a day-by-day plan to your exam."
            : !d ? "No tasks today. Open your plan."
            : d.kind === "rest" ? "Rest day. Recharge for tomorrow."
            : left.length ? `${left.length} task${left.length > 1 ? "s" : ""} left: ${left[0].label}` : "All done for today. Well done!"}
        </div>
      </div>
    </Card>
  );
}
