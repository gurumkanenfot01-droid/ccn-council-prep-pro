import React, { useEffect, useMemo, useRef, useState } from "react";
import {
  Pill, FlaskConical, Search, ChevronDown, ChevronUp, Target, CalendarClock, PlayCircle, ClipboardPen, BookA, Trophy,
  NotebookPen, Timer, Repeat, Image as ImageIcon, Calculator, MessagesSquare, ScrollText, GraduationCap, WifiOff, Plus, Trash2, CheckCircle2, Circle, Pause, RotateCcw, Award, Lock, Share2,
} from "lucide-react";
import { useApp, Card, Button, Chip, SectionHeader, IconBadge, EmptyState } from "../ui/kit.jsx";
import { CATEGORY_LIST } from "../App.jsx";
import { PROGRAMME_ID } from "../programmes.js";
import { DRUG_GROUPS as BASE_DRUG_GROUPS } from "../data/tools/drugs.js";
import { SPECIALTY } from "../data/tools/specialty.js";
import { LAB_GROUPS } from "../data/tools/labs.js";
import { ABBREVIATIONS, TERMS } from "../data/tools/glossary.js";
import { CARE_PLAN_TEMPLATES } from "../data/tools/carePlans.js";
import { LOGBOOK as BASE_LOGBOOK } from "../data/tools/logbook.js";

// Each app's own specialty content comes first, then the shared general nursing content.
const SPEC = SPECIALTY[PROGRAMME_ID] || {};
const DRUG_GROUPS = SPEC.drugs ? [SPEC.drugs, ...BASE_DRUG_GROUPS] : BASE_DRUG_GROUPS;
const ALL_DRUGS = DRUG_GROUPS.flatMap(g => g.drugs.map(d => ({ ...d, group: g.id, groupLabel: g.label })));
const BASE_FOR_APP = BASE_LOGBOOK.filter(g => g.id !== "midwifery" || ["gen", "mid"].includes(PROGRAMME_ID));
const LOGBOOK = SPEC.logbook ? [SPEC.logbook, ...BASE_FOR_APP] : BASE_FOR_APP;

// Nurse's Toolkit: offline reference and study tools for the General Nursing app.
// Personal data (exam date, care plans, logbook, timer sessions) is kept on this
// device in localStorage, per programme and per user.

const key = (name, uid) => `tools:${PROGRAMME_ID}:${name}:${uid || "me"}`;
function load(name, uid, fallback) {
  try { const raw = localStorage.getItem(key(name, uid)); return raw ? JSON.parse(raw) : fallback; } catch { return fallback; }
}
function save(name, uid, value) {
  try { localStorage.setItem(key(name, uid), JSON.stringify(value)); } catch { /* storage unavailable */ }
}
function useStored(name, fallback) {
  const { userId } = useApp();
  const [v, setV] = useState(() => load(name, userId, fallback));
  const set = nv => { const val = typeof nv === "function" ? nv(v) : nv; setV(val); save(name, userId, val); };
  return [v, set];
}

const norm = s => String(s || "").toLowerCase();

function SearchBox({ value, onChange, placeholder }) {
  const { t } = useApp();
  return (
    <div style={{ display: "flex", alignItems: "center", gap: 8, padding: "11px 14px", borderRadius: 14, border: `1px solid ${t.cardBorder}`, background: t.card, marginBottom: 14 }}>
      <Search size={17} color={t.textFaint} />
      <input value={value} onChange={e => onChange(e.target.value)} placeholder={placeholder} aria-label={placeholder}
        style={{ flex: 1, minWidth: 0, border: "none", outline: "none", background: "transparent", color: t.text, fontSize: 15 }} />
    </div>
  );
}

function Tabs({ tabs, tab, setTab }) {
  return (
    <div style={{ display: "flex", gap: 8, flexWrap: "wrap", marginBottom: 14 }}>
      {tabs.map(([id, label]) => <Chip key={id} active={tab === id} onClick={() => setTab(id)}>{label}</Chip>)}
    </div>
  );
}

function Row({ label, children }) {
  const { t } = useApp();
  return (
    <div style={{ marginTop: 8 }}>
      <div style={{ fontSize: 11.5, fontWeight: 800, color: t.textFaint, textTransform: "uppercase", letterSpacing: 0.4 }}>{label}</div>
      <div style={{ fontSize: 14, color: t.text, lineHeight: 1.5 }}>{children}</div>
    </div>
  );
}

// ---------- Drug guide + lab values ----------
export function DrugGuideScreen({ initialTab = "drugs" }) {
  const { t } = useApp();
  const [tab, setTab] = useState(initialTab);
  const [q, setQ] = useState("");
  const [group, setGroup] = useState("all");
  const [open, setOpen] = useState(null);
  const drugs = useMemo(() => ALL_DRUGS.filter(d => (group === "all" || d.group === group) &&
    (!q || [d.name, d.cls, d.uses].some(x => norm(x).includes(norm(q))))), [q, group]);
  const labs = useMemo(() => LAB_GROUPS.map(g => ({ ...g, rows: g.rows.filter(r => !q || norm(r[0] + r[2]).includes(norm(q))) })).filter(g => g.rows.length), [q]);
  return (
    <div className="fade-in">
      <SectionHeader icon={Pill} title="Drug Guide & Lab Values" />
      <Tabs tabs={[["drugs", `💊 Drugs (${ALL_DRUGS.length})`], ["labs", "🧪 Normal lab values"]]} tab={tab} setTab={v => { setTab(v); setQ(""); }} />
      <SearchBox value={q} onChange={setQ} placeholder={tab === "drugs" ? "Search a drug, class or use (e.g. malaria)" : "Search a test (e.g. potassium)"} />
      {tab === "drugs" && (
        <>
          <div style={{ display: "flex", gap: 8, overflowX: "auto", paddingBottom: 6, marginBottom: 8 }}>
            <Chip active={group === "all"} onClick={() => setGroup("all")}>All</Chip>
            {DRUG_GROUPS.map(g => <Chip key={g.id} active={group === g.id} onClick={() => setGroup(g.id)}>{g.icon} {g.label}</Chip>)}
          </div>
          <div style={{ display: "flex", flexDirection: "column", gap: 10 }}>
            {drugs.map(d => {
              const isOpen = open === d.group + d.name;
              return (
                <Card key={d.group + d.name} hover onClick={() => setOpen(isOpen ? null : d.group + d.name)} style={{ padding: "13px 15px" }}>
                  <div style={{ display: "flex", alignItems: "center", gap: 10 }}>
                    <div style={{ flex: 1, minWidth: 0 }}>
                      <div style={{ fontSize: 15.5, fontWeight: 800, color: t.text }}>{d.name}</div>
                      <div style={{ fontSize: 12.5, color: t.textMuted }}>{d.cls}</div>
                    </div>
                    {isOpen ? <ChevronUp size={18} color={t.textFaint} /> : <ChevronDown size={18} color={t.textFaint} />}
                  </div>
                  {isOpen && (
                    <div>
                      <Row label="Used for">{d.uses}</Row>
                      <Row label="Usual adult dose">{d.dose}</Row>
                      <Row label="Key side effects">{d.side}</Row>
                      <div style={{ marginTop: 10, padding: "10px 12px", borderRadius: 12, background: t.emeraldSoft }}>
                        <div style={{ fontSize: 11.5, fontWeight: 800, color: t.emerald, textTransform: "uppercase", letterSpacing: 0.4 }}>👩‍⚕️ Nursing care</div>
                        <div style={{ fontSize: 14, color: t.text, lineHeight: 1.5 }}>{d.care}</div>
                      </div>
                    </div>
                  )}
                </Card>
              );
            })}
            {drugs.length === 0 && <EmptyState icon={Pill} text="No drug found" sub="Try another name or class" />}
          </div>
        </>
      )}
      {tab === "labs" && labs.map(g => (
        <Card key={g.id} style={{ padding: "14px 16px", marginBottom: 12 }}>
          <div style={{ fontSize: 15, fontWeight: 800, color: t.text, marginBottom: 6 }}>{g.label}</div>
          {g.rows.map(([test, range, note], i) => (
            <div key={test} style={{ padding: "8px 0", borderTop: i ? `1px solid ${t.cardBorder}` : "none" }}>
              <div style={{ display: "flex", justifyContent: "space-between", gap: 10, alignItems: "baseline" }}>
                <div style={{ fontSize: 14, fontWeight: 700, color: t.text }}>{test}</div>
                <div className="f-mono" style={{ fontSize: 13, fontWeight: 700, color: t.navy, textAlign: "right" }}>{range}</div>
              </div>
              {note && <div style={{ fontSize: 12.5, color: t.textMuted, marginTop: 2 }}>{note}</div>}
            </div>
          ))}
        </Card>
      ))}
      <div style={{ fontSize: 12, color: t.textFaint, marginTop: 14, lineHeight: 1.5 }}>For revision only. Always follow the prescription, your hospital protocol and your local laboratory's reference ranges.</div>
    </div>
  );
}

// ---------- Exam readiness ----------
function categoryStats(history) {
  const acc = {};
  (history || []).forEach(h => Object.entries(h.bySource || {}).forEach(([cat, v]) => {
    if (!acc[cat]) acc[cat] = { correct: 0, total: 0 };
    acc[cat].correct += v.correct; acc[cat].total += v.total;
  }));
  return acc;
}
export function readinessOf(history) {
  const acc = categoryStats(history);
  const cats = (CATEGORY_LIST || []).filter(c => (c.count || 0) >= 20).map(c => c.name).filter(Boolean);
  const list = (cats.length ? cats : Object.keys(acc)).map(name => {
    const a = acc[name] || { correct: 0, total: 0 };
    const pct = a.total ? Math.round(a.correct / a.total * 100) : 0;
    const cover = Math.min(1, a.total / 20);
    return { name, pct, total: a.total, score: Math.round(pct * cover) };
  });
  const overall = list.length ? Math.round(list.reduce((s, c) => s + c.score, 0) / list.length) : 0;
  return { overall, list };
}
const daysUntil = d => { if (!d) return null; const [y, m, dd] = d.split("-").map(Number); return Math.round((new Date(y, m - 1, dd) - new Date(new Date().setHours(0, 0, 0, 0))) / 86400000); };
function plannerExamDate(uid) {
  try { const p = JSON.parse(localStorage.getItem(`planner:${PROGRAMME_ID}:${uid || "me"}`) || "null"); return p?.examDate || ""; } catch { return ""; }
}

export function ReadinessScreen({ startQuiz }) {
  const { t, history, userId } = useApp();
  const [examDate, setExamDate] = useStored("examDate", "");
  const date = examDate || plannerExamDate(userId);
  const left = daysUntil(date);
  const { overall, list } = useMemo(() => readinessOf(history), [history]);
  const weakest = [...list].sort((a, b) => a.score - b.score).slice(0, 3);
  const colour = p => (p >= 70 ? t.emerald : p >= 45 ? t.amber : t.red);
  const verdict = overall >= 70 ? "You are on track. Keep practising daily." : overall >= 45 ? "Getting there. Focus on your weakest subjects below." : "Early days. Practise every subject, starting with the weakest.";
  return (
    <div className="fade-in">
      <SectionHeader icon={Target} title="Exam Readiness" />
      <Card style={{ padding: 18, marginBottom: 14 }}>
        <div style={{ display: "flex", alignItems: "center", gap: 16 }}>
          <div style={{ width: 92, height: 92, borderRadius: "50%", flexShrink: 0, display: "flex", alignItems: "center", justifyContent: "center",
            background: `conic-gradient(${colour(overall)} ${overall * 3.6}deg, ${t.cardBorder} 0deg)` }}>
            <div style={{ width: 74, height: 74, borderRadius: "50%", background: t.card, display: "flex", flexDirection: "column", alignItems: "center", justifyContent: "center" }}>
              <div className="f-mono" style={{ fontSize: 22, fontWeight: 800, color: t.text }}>{overall}%</div>
              <div style={{ fontSize: 10.5, color: t.textMuted, fontWeight: 700 }}>READY</div>
            </div>
          </div>
          <div style={{ flex: 1, minWidth: 0 }}>
            <div style={{ fontSize: 15, fontWeight: 800, color: t.text }}>{verdict}</div>
            <div style={{ fontSize: 12.5, color: t.textMuted, marginTop: 4, lineHeight: 1.45 }}>Readiness = your score in each subject, counted fully once you have answered 20 questions in it.</div>
          </div>
        </div>
      </Card>
      <Card style={{ padding: 16, marginBottom: 14, display: "flex", alignItems: "center", gap: 12, flexWrap: "wrap" }}>
        <IconBadge icon={CalendarClock} color={t.navy} bg={t.navySoft} size={42} />
        <div style={{ flex: 1, minWidth: 140 }}>
          <div style={{ fontSize: 15, fontWeight: 800, color: t.text }}>{left == null ? "Set your exam date" : left > 0 ? `${left} day${left === 1 ? "" : "s"} to your exam` : left === 0 ? "Your exam is today. Good luck!" : "Exam date has passed"}</div>
          <div style={{ fontSize: 12.5, color: t.textMuted }}>Council / final exam date</div>
        </div>
        <input type="date" value={date} onChange={e => setExamDate(e.target.value)} aria-label="Exam date"
          style={{ padding: "9px 10px", borderRadius: 10, border: `1px solid ${t.cardBorder}`, background: t.card, color: t.text, fontSize: 14 }} />
      </Card>
      {weakest.length > 0 && (
        <Card style={{ padding: 16, marginBottom: 14 }}>
          <div style={{ fontSize: 13, fontWeight: 800, color: t.textMuted, textTransform: "uppercase", letterSpacing: 0.5, marginBottom: 10 }}>🎯 Weak-topic drill</div>
          {weakest.map(c => (
            <div key={c.name} style={{ display: "flex", alignItems: "center", gap: 10, padding: "8px 0" }}>
              <div style={{ flex: 1, minWidth: 0 }}>
                <div style={{ fontSize: 14, fontWeight: 700, color: t.text }}>{c.name}</div>
                <div style={{ fontSize: 12, color: t.textMuted }}>{c.total ? `${c.pct}% from ${c.total} questions` : "Not practised yet"}</div>
              </div>
              <Button size="sm" icon={PlayCircle} onClick={() => startQuiz({ count: 20, category: c.name })}>Drill 20</Button>
            </div>
          ))}
        </Card>
      )}
      <Card style={{ padding: 16 }}>
        <div style={{ fontSize: 13, fontWeight: 800, color: t.textMuted, textTransform: "uppercase", letterSpacing: 0.5, marginBottom: 10 }}>Every subject</div>
        {list.map(c => (
          <div key={c.name} style={{ marginBottom: 10 }}>
            <div style={{ display: "flex", justifyContent: "space-between", gap: 8, fontSize: 13, color: t.text }}>
              <span style={{ overflow: "hidden", textOverflow: "ellipsis", whiteSpace: "nowrap" }}>{c.name}</span>
              <span className="f-mono" style={{ color: t.textMuted, flexShrink: 0 }}>{c.score}%</span>
            </div>
            <div style={{ height: 7, background: t.cardBorder, borderRadius: 4, overflow: "hidden", marginTop: 4 }}>
              <div style={{ width: `${c.score}%`, height: "100%", background: colour(c.score) }} />
            </div>
          </div>
        ))}
        {list.length === 0 && <EmptyState icon={Target} text="No results yet" sub="Take a mock exam to see your readiness" />}
      </Card>
    </div>
  );
}

// ---------- Care plan builder ----------
const blankPlan = () => ({ id: Date.now(), patient: "", diagnosis: "", relatedTo: "", evidence: "", goal: "", interventions: [["", ""]], evaluation: "", created: new Date().toISOString() });

function TextArea({ label, value, onChange, rows = 2, placeholder }) {
  const { t } = useApp();
  return (
    <label style={{ display: "block", marginBottom: 12 }}>
      <div style={{ fontSize: 12, fontWeight: 800, color: t.textMuted, textTransform: "uppercase", letterSpacing: 0.4, marginBottom: 5 }}>{label}</div>
      <textarea value={value} onChange={e => onChange(e.target.value)} rows={rows} placeholder={placeholder}
        style={{ width: "100%", boxSizing: "border-box", padding: "10px 12px", borderRadius: 12, border: `1px solid ${t.cardBorder}`, background: t.card, color: t.text, fontSize: 14.5, fontFamily: "inherit", resize: "vertical" }} />
    </label>
  );
}

export function CarePlanScreen() {
  const { t } = useApp();
  const [plans, setPlans] = useStored("carePlans", []);
  const [edit, setEdit] = useState(null);
  const [picking, setPicking] = useState(false);
  const start = tpl => {
    const p = blankPlan();
    if (tpl) Object.assign(p, { diagnosis: tpl.diagnosis, relatedTo: tpl.relatedTo, evidence: tpl.evidence, goal: tpl.goal, interventions: tpl.interventions.map(x => [...x]), evaluation: tpl.evaluation });
    setEdit(p); setPicking(false);
  };
  const upd = (k, v) => setEdit(e => ({ ...e, [k]: v }));
  const saveEdit = () => { setPlans(ps => [edit, ...ps.filter(p => p.id !== edit.id)]); setEdit(null); };
  const statement = p => `${p.diagnosis || "Nursing diagnosis"}${p.relatedTo ? ` related to ${p.relatedTo}` : ""}${p.evidence ? `, as evidenced by ${p.evidence}` : ""}.`;

  if (edit) return (
    <div className="fade-in">
      <SectionHeader icon={ClipboardPen} title="Care Plan" action={<Button size="sm" variant="ghost" onClick={() => setEdit(null)}>Cancel</Button>} />
      <Card style={{ padding: 16, marginBottom: 12 }}>
        <TextArea label="Patient (initials, age, bed)" value={edit.patient} onChange={v => upd("patient", v)} rows={1} placeholder="e.g. A.B., 45 yrs, Bed 6" />
        <div style={{ fontSize: 13, fontWeight: 800, color: t.navy, margin: "4px 0 8px" }}>1. Assessment and diagnosis</div>
        <TextArea label="Nursing diagnosis" value={edit.diagnosis} onChange={v => upd("diagnosis", v)} rows={1} placeholder="e.g. Acute pain" />
        <TextArea label="Related to (cause)" value={edit.relatedTo} onChange={v => upd("relatedTo", v)} rows={1} />
        <TextArea label="As evidenced by (signs and symptoms)" value={edit.evidence} onChange={v => upd("evidence", v)} />
        <div style={{ padding: "10px 12px", borderRadius: 12, background: t.navySoft, fontSize: 13.5, color: t.text, marginBottom: 14 }}><b>Diagnosis statement:</b> {statement(edit)}</div>
        <div style={{ fontSize: 13, fontWeight: 800, color: t.navy, margin: "4px 0 8px" }}>2. Planning</div>
        <TextArea label="Goal / expected outcome (SMART)" value={edit.goal} onChange={v => upd("goal", v)} />
        <div style={{ fontSize: 13, fontWeight: 800, color: t.navy, margin: "4px 0 8px" }}>3. Implementation</div>
        {edit.interventions.map(([a, r], i) => (
          <div key={i} style={{ padding: 10, borderRadius: 12, border: `1px dashed ${t.cardBorder}`, marginBottom: 10 }}>
            <TextArea label={`Intervention ${i + 1}`} value={a} onChange={v => upd("interventions", edit.interventions.map((x, j) => j === i ? [v, x[1]] : x))} />
            <TextArea label="Rationale" value={r} onChange={v => upd("interventions", edit.interventions.map((x, j) => j === i ? [x[0], v] : x))} rows={1} />
            {edit.interventions.length > 1 && <Button size="sm" variant="ghost" icon={Trash2} onClick={() => upd("interventions", edit.interventions.filter((_, j) => j !== i))}>Remove</Button>}
          </div>
        ))}
        <Button size="sm" variant="soft" icon={Plus} onClick={() => upd("interventions", [...edit.interventions, ["", ""]])}>Add intervention</Button>
        <div style={{ fontSize: 13, fontWeight: 800, color: t.navy, margin: "16px 0 8px" }}>4. Evaluation</div>
        <TextArea label="Evaluation (was the goal met?)" value={edit.evaluation} onChange={v => upd("evaluation", v)} />
      </Card>
      <Button full icon={CheckCircle2} onClick={saveEdit}>Save care plan</Button>
    </div>
  );

  return (
    <div className="fade-in">
      <SectionHeader icon={ClipboardPen} title="Care Plan Builder" />
      <Card style={{ padding: 16, marginBottom: 14 }}>
        <div style={{ fontSize: 14, color: t.text, lineHeight: 1.5, marginBottom: 12 }}>Write care plans step by step with the nursing process: <b>assessment → diagnosis → planning → implementation → evaluation</b>. Start from a ready-made template and edit it for your patient.</div>
        <div style={{ display: "flex", gap: 8, flexWrap: "wrap" }}>
          <Button icon={Plus} onClick={() => setPicking(p => !p)}>From a template</Button>
          <Button variant="ghost" onClick={() => start(null)}>Blank plan</Button>
        </div>
      </Card>
      {picking && (
        <div style={{ display: "grid", gridTemplateColumns: "repeat(auto-fill, minmax(160px, 1fr))", gap: 10, marginBottom: 16 }}>
          {CARE_PLAN_TEMPLATES.map(tp => (
            <Card key={tp.id} hover onClick={() => start(tp)} style={{ padding: "12px 14px" }}>
              <div style={{ fontSize: 14, fontWeight: 800, color: t.text }}>{tp.diagnosis}</div>
              <div style={{ fontSize: 12, color: t.textMuted, marginTop: 3 }}>related to {tp.relatedTo}</div>
            </Card>
          ))}
        </div>
      )}
      <div style={{ fontSize: 13, fontWeight: 800, color: t.textMuted, textTransform: "uppercase", letterSpacing: 0.5, margin: "6px 0 10px" }}>My care plans ({plans.length})</div>
      {plans.map(p => (
        <Card key={p.id} style={{ padding: 14, marginBottom: 10 }}>
          <div style={{ fontSize: 14.5, fontWeight: 800, color: t.text }}>{p.diagnosis || "Untitled plan"}{p.patient ? ` · ${p.patient}` : ""}</div>
          <div style={{ fontSize: 12.5, color: t.textMuted, margin: "3px 0 10px" }}>{statement(p)}</div>
          <div style={{ display: "flex", gap: 8, flexWrap: "wrap" }}>
            <Button size="sm" variant="soft" onClick={() => setEdit(p)}>Open</Button>
            <Button size="sm" variant="ghost" icon={Share2} onClick={() => {
              const txt = `NURSING CARE PLAN${p.patient ? ` — ${p.patient}` : ""}\n\nDiagnosis: ${statement(p)}\nGoal: ${p.goal}\n\nInterventions:\n${p.interventions.map(([a, r], i) => `${i + 1}. ${a}${r ? `\n   Rationale: ${r}` : ""}`).join("\n")}\n\nEvaluation: ${p.evaluation}`;
              if (navigator.share) navigator.share({ title: "Care plan", text: txt }).catch(() => {}); else if (navigator.clipboard) navigator.clipboard.writeText(txt);
            }}>Share</Button>
            <Button size="sm" variant="ghost" icon={Trash2} onClick={() => { if (window.confirm("Delete this care plan?")) setPlans(ps => ps.filter(x => x.id !== p.id)); }}>Delete</Button>
          </div>
        </Card>
      ))}
      {plans.length === 0 && <EmptyState icon={ClipboardPen} text="No care plans yet" sub="Start from a template above" />}
    </div>
  );
}

// ---------- Glossary ----------
export function GlossaryScreen() {
  const { t } = useApp();
  const [tab, setTab] = useState("abbr");
  const [q, setQ] = useState("");
  const src = tab === "abbr" ? ABBREVIATIONS : TERMS;
  const list = src.filter(([a, b]) => !q || norm(a + " " + b).includes(norm(q)));
  return (
    <div className="fade-in">
      <SectionHeader icon={BookA} title="Medical Dictionary" />
      <Tabs tabs={[["abbr", `Abbreviations (${ABBREVIATIONS.length})`], ["terms", `Medical terms (${TERMS.length})`]]} tab={tab} setTab={v => { setTab(v); setQ(""); }} />
      <SearchBox value={q} onChange={setQ} placeholder={tab === "abbr" ? "Search e.g. PPH, NBM, TDS" : "Search e.g. oliguria, lochia"} />
      <Card style={{ padding: "4px 16px" }}>
        {list.map(([a, b], i) => (
          <div key={a} style={{ display: "flex", gap: 12, padding: "10px 0", borderTop: i ? `1px solid ${t.cardBorder}` : "none" }}>
            <div className={tab === "abbr" ? "f-mono" : ""} style={{ width: tab === "abbr" ? 92 : 130, flexShrink: 0, fontSize: 14, fontWeight: 800, color: t.navy }}>{a}</div>
            <div style={{ flex: 1, fontSize: 14, color: t.text, lineHeight: 1.45 }}>{b}</div>
          </div>
        ))}
        {list.length === 0 && <EmptyState icon={BookA} text="Nothing found" />}
      </Card>
    </div>
  );
}

// ---------- Clinical logbook ----------
export function LogbookScreen() {
  const { t } = useApp();
  const [log, setLog] = useStored("logbook", {});
  const all = LOGBOOK.flatMap(g => g.items);
  const done = all.filter(i => log[i]).length;
  const toggle = item => setLog(l => { const n = { ...l }; if (n[item]) delete n[item]; else n[item] = { date: new Date().toISOString().slice(0, 10), count: 1 }; return n; });
  const plusOne = item => setLog(l => ({ ...l, [item]: { ...l[item], count: (l[item]?.count || 1) + 1, date: new Date().toISOString().slice(0, 10) } }));
  return (
    <div className="fade-in">
      <SectionHeader icon={NotebookPen} title="Clinical Logbook" />
      <Card style={{ padding: 16, marginBottom: 14 }}>
        <div style={{ display: "flex", justifyContent: "space-between", fontSize: 14, fontWeight: 800, color: t.text }}><span>Procedures done</span><span className="f-mono">{done} / {all.length}</span></div>
        <div style={{ height: 8, background: t.cardBorder, borderRadius: 4, overflow: "hidden", marginTop: 8 }}><div style={{ width: `${Math.round(done / all.length * 100)}%`, height: "100%", background: t.emerald }} /></div>
        <div style={{ fontSize: 12.5, color: t.textMuted, marginTop: 8 }}>Tick each procedure when you perform it on posting. Tap +1 each time you do it again.</div>
      </Card>
      {LOGBOOK.map(g => (
        <Card key={g.id} style={{ padding: "8px 14px", marginBottom: 12 }}>
          <div style={{ fontSize: 14.5, fontWeight: 800, color: t.text, padding: "6px 0" }}>{g.label} <span style={{ color: t.textFaint, fontWeight: 600 }}>· {g.items.filter(i => log[i]).length}/{g.items.length}</span></div>
          {g.items.map(item => {
            const e = log[item];
            return (
              <div key={item} style={{ display: "flex", alignItems: "center", gap: 10, padding: "8px 0", borderTop: `1px solid ${t.cardBorder}` }}>
                <button onClick={() => toggle(item)} aria-label={`${e ? "Untick" : "Tick"} ${item}`} style={{ background: "none", border: "none", padding: 0, cursor: "pointer", display: "flex" }}>
                  {e ? <CheckCircle2 size={22} color={t.emerald} /> : <Circle size={22} color={t.textFaint} />}
                </button>
                <div style={{ flex: 1, minWidth: 0 }}>
                  <div style={{ fontSize: 14, color: t.text, fontWeight: e ? 700 : 500 }}>{item}</div>
                  {e && <div style={{ fontSize: 11.5, color: t.textMuted }}>Done {e.count}× · last {new Date(e.date).toLocaleDateString("en-GB", { day: "numeric", month: "short" })}</div>}
                </div>
                {e && <Button size="sm" variant="soft" onClick={() => plusOne(item)}>+1</Button>}
              </div>
            );
          })}
        </Card>
      ))}
    </div>
  );
}

// ---------- Badges and levels ----------
const LEVELS = [["Student Nurse", 0], ["Junior Nurse", 200], ["Staff Nurse", 600], ["Senior Nurse", 1500], ["Nursing Officer", 3000], ["Chief Nursing Officer", 6000]];
function badgeStats(history, streak, bookmarks, userId) {
  const answered = history.reduce((s, h) => s + (h.total || 0), 0);
  const best = history.reduce((m, h) => Math.max(m, h.pct || 0), 0);
  const cats = Object.keys(categoryStats(history)).length;
  const log = load("logbook", userId, {});
  const plans = load("carePlans", userId, []);
  const focus = load("focus", userId, { total: 0 });
  return { exams: history.length, answered, best, cats, streak: streak || 0, saved: bookmarks.length, logged: Object.keys(log).length, plans: plans.length, focus: focus.total || 0 };
}
const BADGES = [
  ["🩺", "First Shift", "Finish your first mock exam", s => s.exams >= 1],
  ["📚", "Bookworm", "Answer 500 questions", s => s.answered >= 500],
  ["🧠", "Brainbox", "Answer 2,000 questions", s => s.answered >= 2000],
  ["🏆", "Top Scorer", "Score 80% or more in an exam", s => s.best >= 80],
  ["💯", "Perfect Paper", "Score 100% in an exam", s => s.best >= 100],
  ["🔥", "On Fire", "Study 7 days in a row", s => s.streak >= 7],
  ["⚡", "Unstoppable", "Study 30 days in a row", s => s.streak >= 30],
  ["🗺️", "All-Rounder", "Practise 10 different subjects", s => s.cats >= 10],
  ["🔖", "Collector", "Bookmark 20 questions", s => s.saved >= 20],
  ["🧾", "Care Planner", "Save 3 care plans", s => s.plans >= 3],
  ["🧤", "Hands-On", "Log 20 procedures", s => s.logged >= 20],
  ["⏱️", "Deep Focus", "Complete 10 focus sessions", s => s.focus >= 10],
];
export function AchievementsScreen() {
  const { t, history, streak, bookmarks, userId } = useApp();
  const s = badgeStats(history, streak, bookmarks, userId);
  const xp = s.answered + s.exams * 10 + s.logged * 5 + s.plans * 20 + s.focus * 10;
  const li = LEVELS.reduce((a, l, i) => (xp >= l[1] ? i : a), 0);
  const next = LEVELS[li + 1];
  const pct = next ? Math.round((xp - LEVELS[li][1]) / (next[1] - LEVELS[li][1]) * 100) : 100;
  const earned = BADGES.filter(b => b[3](s)).length;
  return (
    <div className="fade-in">
      <SectionHeader icon={Trophy} title="Badges & Level" />
      <Card style={{ padding: 18, marginBottom: 14 }}>
        <div style={{ fontSize: 12, fontWeight: 800, color: t.textMuted, textTransform: "uppercase", letterSpacing: 0.5 }}>Your level</div>
        <div style={{ fontSize: 22, fontWeight: 800, color: t.text, margin: "4px 0" }}>{LEVELS[li][0]}</div>
        <div style={{ height: 9, background: t.cardBorder, borderRadius: 5, overflow: "hidden" }}><div style={{ width: `${pct}%`, height: "100%", background: t.amber }} /></div>
        <div style={{ fontSize: 12.5, color: t.textMuted, marginTop: 6 }}>{xp} XP{next ? ` · ${next[1] - xp} XP to ${next[0]}` : " · highest level reached!"}</div>
        <div style={{ fontSize: 12, color: t.textFaint, marginTop: 6 }}>Earn XP: 1 per question, 10 per exam, 5 per logged procedure, 20 per care plan, 10 per focus session.</div>
      </Card>
      <div style={{ fontSize: 13, fontWeight: 800, color: t.textMuted, textTransform: "uppercase", letterSpacing: 0.5, margin: "6px 0 10px" }}>Badges · {earned}/{BADGES.length}</div>
      <div style={{ display: "grid", gridTemplateColumns: "repeat(auto-fill, minmax(140px, 1fr))", gap: 10 }}>
        {BADGES.map(([icon, name, how, test]) => {
          const got = test(s);
          return (
            <Card key={name} style={{ padding: "14px 12px", textAlign: "center", opacity: got ? 1 : 0.55 }}>
              <div style={{ fontSize: 32, filter: got ? "none" : "grayscale(1)" }}>{icon}</div>
              <div style={{ fontSize: 13.5, fontWeight: 800, color: t.text, marginTop: 4 }}>{name}</div>
              <div style={{ fontSize: 11.5, color: t.textMuted, marginTop: 2, lineHeight: 1.35 }}>{how}</div>
              {!got && <Lock size={13} color={t.textFaint} style={{ marginTop: 6 }} />}
            </Card>
          );
        })}
      </div>
    </div>
  );
}

// ---------- Focus timer (Pomodoro) ----------
const MODES = [["focus", "Focus", 25], ["short", "Short break", 5], ["long", "Long break", 15]];
export function FocusTimerScreen() {
  const { t } = useApp();
  const [mode, setMode] = useState("focus");
  const mins = MODES.find(m => m[0] === mode)[2];
  const [left, setLeft] = useState(mins * 60);
  const [running, setRunning] = useState(false);
  const [stats, setStats] = useStored("focus", { total: 0, day: "", today: 0 });
  const tick = useRef(null);
  useEffect(() => { setLeft(mins * 60); setRunning(false); }, [mode]);
  useEffect(() => {
    if (!running) return undefined;
    const end = Date.now() + left * 1000;
    tick.current = setInterval(() => {
      const s = Math.max(0, Math.round((end - Date.now()) / 1000));
      setLeft(s);
      if (s === 0) {
        clearInterval(tick.current); setRunning(false);
        try { navigator.vibrate && navigator.vibrate([300, 150, 300]); } catch { /* ignore */ }
        if (mode === "focus") {
          const today = new Date().toISOString().slice(0, 10);
          setStats(st => ({ total: (st.total || 0) + 1, day: today, today: st.day === today ? (st.today || 0) + 1 : 1 }));
          setMode("short");
        } else setMode("focus");
      }
    }, 500);
    return () => clearInterval(tick.current);
  }, [running]);
  const mm = String(Math.floor(left / 60)).padStart(2, "0"), ss = String(left % 60).padStart(2, "0");
  const today = new Date().toISOString().slice(0, 10);
  const pct = 1 - left / (mins * 60);
  return (
    <div className="fade-in">
      <SectionHeader icon={Timer} title="Focus Timer" />
      <div style={{ display: "flex", gap: 8, flexWrap: "wrap", justifyContent: "center", marginBottom: 18 }}>
        {MODES.map(([id, label]) => <Chip key={id} active={mode === id} onClick={() => setMode(id)}>{label}</Chip>)}
      </div>
      <div style={{ display: "flex", justifyContent: "center", marginBottom: 18 }}>
        <div style={{ width: 230, height: 230, borderRadius: "50%", display: "flex", alignItems: "center", justifyContent: "center",
          background: `conic-gradient(${mode === "focus" ? t.red : t.emerald} ${pct * 360}deg, ${t.cardBorder} 0deg)` }}>
          <div style={{ width: 200, height: 200, borderRadius: "50%", background: t.card, display: "flex", flexDirection: "column", alignItems: "center", justifyContent: "center" }}>
            <div className="f-mono" style={{ fontSize: 46, fontWeight: 800, color: t.text }}>{mm}:{ss}</div>
            <div style={{ fontSize: 13, color: t.textMuted, fontWeight: 700 }}>{mode === "focus" ? "Study time" : "Break"}</div>
          </div>
        </div>
      </div>
      <div style={{ display: "flex", gap: 10, justifyContent: "center", marginBottom: 18 }}>
        <Button icon={running ? Pause : PlayCircle} onClick={() => setRunning(r => !r)}>{running ? "Pause" : "Start"}</Button>
        <Button variant="ghost" icon={RotateCcw} onClick={() => { setRunning(false); setLeft(mins * 60); }}>Reset</Button>
      </div>
      <Card style={{ padding: 16, display: "flex", justifyContent: "space-around", textAlign: "center" }}>
        <div><div className="f-mono" style={{ fontSize: 22, fontWeight: 800, color: t.text }}>{stats.day === today ? stats.today : 0}</div><div style={{ fontSize: 12, color: t.textMuted }}>Sessions today</div></div>
        <div><div className="f-mono" style={{ fontSize: 22, fontWeight: 800, color: t.text }}>{stats.total || 0}</div><div style={{ fontSize: 12, color: t.textMuted }}>All-time sessions</div></div>
      </Card>
      <div style={{ fontSize: 12.5, color: t.textFaint, marginTop: 12, lineHeight: 1.5, textAlign: "center" }}>Study for 25 minutes, rest for 5. After 4 sessions, take a 15-minute break. Keep the app open while the timer runs.</div>
    </div>
  );
}

// ---------- Home section ----------
export function NurseToolkit({ go }) {
  const { t, history } = useApp();
  const { overall } = useMemo(() => readinessOf(history), [history]);
  const tools = [
    ["readiness", Target, "Readiness", `${overall}% exam-ready`, "#1479B8"],
    ["drugs", Pill, "Drug Guide", "Doses & nursing care", "#1FA866"],
    ["labs", FlaskConical, "Lab Values", "Normal ranges", "#7E5BD0"],
    ["careplan", ClipboardPen, "Care Plans", "Nursing process", "#D0455A"],
    ["glossary", BookA, "Dictionary", "Terms & abbreviations", "#E07B39"],
    ["logbook", NotebookPen, "Logbook", "Clinical procedures", "#1C93A8"],
    ["badges", Award, "Badges", "Levels & rewards", "#D9A21B"],
    ["focus", Timer, "Focus Timer", "25-min study sessions", "#9B3B8E"],
    ["drugcalc", Calculator, "Drug Calc Quiz", "Doses & drip rates", "#C0392B"],
    ["sbar", MessagesSquare, "SBAR Practice", "Handover cases", "#2F7D4F"],
    ["past", ScrollText, "Past Questions", "By paper and year", "#5A6FD0"],
    ["certificate", GraduationCap, "Certificate", "Unlock at 70% ready", "#B8660B"],
    ["offline", WifiOff, "Use Offline", "Study without data", "#475569"],
    ["review", Repeat, "Smart Review", "Wrong answers, spaced", "#1479B8"],
    ["weekly", Trophy, "Weekly Mock", "National ranking", "#D0455A"],
    ["picquiz", ImageIcon, "Picture Quiz", "Name the equipment", "#2F7D4F"],
    ["report", Share2, "Progress Report", "Share with parents", "#7E5BD0"],
  ];
  return (
    <div style={{ marginBottom: 24 }}>
      <SectionHeader icon={Award} title="Nurse's Toolkit" />
      <div style={{ display: "grid", gridTemplateColumns: "repeat(2, minmax(0, 1fr))", gap: 10 }}>
        {tools.map(([id, Icon, title, sub, c]) => (
          <Card key={id} hover onClick={() => go(id)} style={{ padding: "12px 12px", display: "flex", alignItems: "center", gap: 10 }}>
            <div style={{ width: 38, height: 38, borderRadius: 11, background: c, display: "flex", alignItems: "center", justifyContent: "center", flexShrink: 0 }}><Icon size={19} color="#fff" /></div>
            <div style={{ minWidth: 0 }}>
              <div style={{ fontSize: 13.5, fontWeight: 800, color: t.text, lineHeight: 1.25 }}>{title}</div>
              <div style={{ fontSize: 11.5, color: t.textMuted, lineHeight: 1.3, marginTop: 1 }}>{sub}</div>
            </div>
          </Card>
        ))}
      </div>
    </div>
  );
}
