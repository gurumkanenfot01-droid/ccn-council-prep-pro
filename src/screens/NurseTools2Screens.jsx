import React, { useEffect, useMemo, useState } from "react";
import { Calculator, CheckCircle2, XCircle, RefreshCw, MessagesSquare, ChevronLeft, HelpCircle, ScrollText, PlayCircle, Award, Download, WifiOff, Trophy } from "lucide-react";
import { useApp, Card, Button, Chip, SectionHeader, IconBadge, EmptyState } from "../ui/kit.jsx";
import { QUESTION_BANK } from "../App.jsx";
import { PROGRAMME, PROGRAMME_ID } from "../programmes.js";
import { SBAR_CASES as BASE_SBAR } from "../data/tools/sbar.js";
import { SPECIALTY } from "../data/tools/specialty.js";

const SBAR_CASES = [...((SPECIALTY[PROGRAMME_ID] || {}).sbar || []), ...BASE_SBAR];
import { readinessOf } from "./NurseToolsScreens.jsx";
import { ExplainButtons } from "./NurseTools3Screens.jsx";

const pick = arr => arr[Math.floor(Math.random() * arr.length)];
const r2 = n => Math.round(n * 100) / 100;

// ---------- Drug calculation quiz ----------
// Each generator returns { q, answer, unit, working } with numbers chosen so the
// answer is a sensible value. Answers are accepted within a small tolerance.
const GENERATORS = [
  () => { // tablets
    const strength = pick([5, 10, 25, 50, 100, 250, 500]); const n = pick([0.5, 1, 1.5, 2, 3]); const dose = strength * n;
    const drug = pick(["Prednisolone", "Metronidazole", "Amlodipine", "Paracetamol", "Furosemide"]);
    return { type: "Tablets", q: `${drug} ${dose} mg is prescribed. Tablets contain ${strength} mg each. How many tablets will you give?`, answer: n, unit: "tablets",
      working: `Tablets = dose wanted ÷ dose in each tablet = ${dose} ÷ ${strength} = ${n} tablet${n === 1 ? "" : "s"}.` };
  },
  () => { // liquid / injection volume
    const stock = pick([[250, 5], [125, 5], [40, 2], [80, 2], [500, 10], [1000, 4]]); const want = stock[0] * pick([0.25, 0.5, 0.75, 1, 1.5]);
    const vol = r2(want / stock[0] * stock[1]);
    return { type: "Liquid / injection", q: `Give ${want} mg. The stock is ${stock[0]} mg in ${stock[1]} ml. What volume will you draw up?`, answer: vol, unit: "ml",
      working: `Volume = (what you want ÷ what you have) × stock volume = (${want} ÷ ${stock[0]}) × ${stock[1]} = ${vol} ml.` };
  },
  () => { // drip rate gtt/min
    const vol = pick([500, 1000]); const hrs = pick([4, 6, 8, 12]); const df = pick([15, 20, 60]);
    const rate = Math.round(vol * df / (hrs * 60));
    return { type: "Drip rate", q: `Infuse ${vol} ml of 0.9% saline over ${hrs} hours using a giving set of ${df} drops/ml. How many drops per minute?`, answer: rate, unit: "drops/min",
      working: `Drops/min = (volume × drop factor) ÷ (time in minutes) = (${vol} × ${df}) ÷ (${hrs} × 60) = ${r2(vol * df / (hrs * 60))} ≈ ${rate} drops/min.` };
  },
  () => { // pump ml/h
    const vol = pick([100, 250, 500, 1000]); const hrs = pick([0.5, 1, 2, 4, 8]);
    const rate = r2(vol / hrs);
    return { type: "Infusion pump", q: `${vol} ml must run over ${hrs < 1 ? "30 minutes" : `${hrs} hour${hrs === 1 ? "" : "s"}`}. What rate will you set on the pump?`, answer: rate, unit: "ml/h",
      working: `Rate = volume ÷ time in hours = ${vol} ÷ ${hrs} = ${rate} ml/h.` };
  },
  () => { // weight-based dose
    const kg = pick([8, 12, 15, 18, 20, 25, 30]); const mgkg = pick([10, 15, 20, 25]);
    const drug = pick(["Paracetamol", "Amoxicillin", "Ibuprofen (5–10 mg/kg)"]);
    const per = drug.startsWith("Ibuprofen") ? pick([5, 10]) : mgkg;
    return { type: "Weight-based (child)", q: `A child weighs ${kg} kg. ${drug.replace(" (5–10 mg/kg)", "")} ${per} mg/kg is prescribed. What dose in mg?`, answer: kg * per, unit: "mg",
      working: `Dose = weight × dose per kg = ${kg} × ${per} = ${kg * per} mg.` };
  },
  () => { // infusion mg/h → ml/h
    const mg = pick([100, 200, 250, 500]); const ml = pick([50, 100, 250]); const want = pick([5, 10, 20, 25, 50]);
    const rate = r2(want * ml / mg);
    return { type: "Drug infusion", q: `${mg} mg of a drug is added to ${ml} ml of fluid. The prescription is ${want} mg per hour. What rate in ml/h?`, answer: rate, unit: "ml/h",
      working: `Concentration = ${mg} ÷ ${ml} = ${r2(mg / ml)} mg/ml. Rate = ${want} ÷ ${r2(mg / ml)} = ${rate} ml/h.` };
  },
  () => { // percentage solution
    const pct = pick([5, 10, 50]); const ml = pick([100, 250, 500]);
    return { type: "Percentage solutions", q: `How many grams of glucose are in ${ml} ml of ${pct}% dextrose?`, answer: pct * ml / 100, unit: "g",
      working: `${pct}% means ${pct} g in 100 ml, so ${ml} ml contains ${pct} × ${ml} ÷ 100 = ${pct * ml / 100} g.` };
  },
  () => { // insulin units
    const u = pick([4, 6, 8, 10, 12, 14, 16, 20]);
    return { type: "Insulin", q: `${u} units of soluble insulin are prescribed. The vial is 100 units/ml. What volume is this in ml?`, answer: r2(u / 100), unit: "ml",
      working: `Volume = ${u} ÷ 100 = ${r2(u / 100)} ml (on a U-100 insulin syringe, draw to the ${u}-unit mark).` };
  },
];

export function DrugCalcScreen() {
  const { t } = useApp();
  const [p, setP] = useState(() => pick(GENERATORS)());
  const [val, setVal] = useState("");
  const [res, setRes] = useState(null);
  const [score, setScore] = useState({ right: 0, total: 0 });
  const check = () => {
    const n = parseFloat(String(val).replace(",", "."));
    if (!isFinite(n)) return;
    const ok = Math.abs(n - p.answer) <= Math.max(0.05, Math.abs(p.answer) * 0.02);
    setRes(ok); setScore(s => ({ right: s.right + (ok ? 1 : 0), total: s.total + 1 }));
  };
  const next = () => { setP(pick(GENERATORS)()); setVal(""); setRes(null); };
  return (
    <div className="fade-in">
      <SectionHeader icon={Calculator} title="Drug Calculation Quiz" action={<div className="f-mono" style={{ fontSize: 13, fontWeight: 800, color: t.textMuted }}>{score.right}/{score.total}</div>} />
      <Card style={{ padding: 18, marginBottom: 14 }}>
        <div style={{ fontSize: 11.5, fontWeight: 800, color: t.navy, textTransform: "uppercase", letterSpacing: 0.4, marginBottom: 6 }}>{p.type}</div>
        <div style={{ fontSize: 16.5, fontWeight: 700, color: t.text, lineHeight: 1.5, marginBottom: 14 }}>{p.q}</div>
        <div style={{ display: "flex", gap: 8, alignItems: "center" }}>
          <input value={val} onChange={e => setVal(e.target.value)} inputMode="decimal" placeholder="Your answer" aria-label="Your answer" disabled={res !== null}
            onKeyDown={e => { if (e.key === "Enter") (res === null ? check() : next()); }}
            style={{ flex: 1, minWidth: 0, padding: "12px 14px", borderRadius: 12, border: `1px solid ${t.cardBorder}`, background: t.card, color: t.text, fontSize: 17 }} />
          <div style={{ fontSize: 14, fontWeight: 700, color: t.textMuted }}>{p.unit}</div>
        </div>
      </Card>
      {res === null ? <Button full onClick={check} disabled={!val}>Check answer</Button> : (
        <>
          <Card style={{ padding: 16, marginBottom: 12, borderColor: res ? t.emerald : t.red }}>
            <div style={{ display: "flex", alignItems: "center", gap: 8, fontSize: 15.5, fontWeight: 800, color: res ? t.emerald : t.red }}>
              {res ? <CheckCircle2 size={20} /> : <XCircle size={20} />} {res ? "Correct!" : `Not quite. The answer is ${p.answer} ${p.unit}.`}
            </div>
            <div style={{ fontSize: 14, color: t.text, lineHeight: 1.55, marginTop: 8 }}><b>Working:</b> {p.working}</div>
          </Card>
          <Button full icon={RefreshCw} onClick={next}>Next question</Button>
        </>
      )}
      <div style={{ fontSize: 12, color: t.textFaint, marginTop: 14, lineHeight: 1.5 }}>Unlimited new questions on tablets, liquids, drip rates, pumps, children's doses, infusions, percentages and insulin. Always double-check real doses with a colleague.</div>
    </div>
  );
}

// ---------- SBAR handover practice ----------
const SBAR_PARTS = [["S", "Situation", "What is happening now?"], ["B", "Background", "Relevant history"], ["A", "Assessment", "What you found and think"], ["R", "Recommendation", "What you need / suggest"]];
export function SbarScreen() {
  const { t } = useApp();
  const [c, setC] = useState(null);
  const [ans, setAns] = useState({});
  const [shown, setShown] = useState(false);
  if (!c) return (
    <div className="fade-in">
      <SectionHeader icon={MessagesSquare} title="SBAR Handover Practice" />
      <Card style={{ padding: 16, marginBottom: 14 }}>
        <div style={{ fontSize: 14, color: t.text, lineHeight: 1.55 }}><b>SBAR</b> is the safe way to hand over or call a doctor about a patient: <b>S</b>ituation, <b>B</b>ackground, <b>A</b>ssessment, <b>R</b>ecommendation. Read a case, write your SBAR, then compare it with a model answer.</div>
      </Card>
      {SBAR_CASES.map(x => (
        <Card key={x.id} hover onClick={() => { setC(x); setAns({}); setShown(false); }} style={{ padding: "13px 15px", marginBottom: 10 }}>
          <div style={{ fontSize: 15, fontWeight: 800, color: t.text }}>{x.title}</div>
          <div style={{ fontSize: 12.5, color: t.textMuted, marginTop: 2, overflow: "hidden", textOverflow: "ellipsis", whiteSpace: "nowrap" }}>{x.notes}</div>
        </Card>
      ))}
    </div>
  );
  return (
    <div className="fade-in">
      <button onClick={() => setC(null)} className="press" style={{ display: "flex", alignItems: "center", gap: 6, background: "none", border: "none", color: t.navy, fontWeight: 700, fontSize: 13.5, cursor: "pointer", padding: 0, marginBottom: 12 }}><ChevronLeft size={16} /> All cases</button>
      <SectionHeader icon={MessagesSquare} title={c.title} />
      <Card style={{ padding: 16, marginBottom: 14, background: t.amberSoft, border: "none" }}>
        <div style={{ fontSize: 11.5, fontWeight: 800, color: t.amber, textTransform: "uppercase", letterSpacing: 0.4, marginBottom: 4 }}>Case notes</div>
        <div style={{ fontSize: 14.5, color: t.text, lineHeight: 1.55 }}>{c.notes}</div>
      </Card>
      {SBAR_PARTS.map(([k, label, hint]) => (
        <Card key={k} style={{ padding: 14, marginBottom: 10 }}>
          <div style={{ display: "flex", alignItems: "center", gap: 8, marginBottom: 6 }}>
            <div style={{ width: 28, height: 28, borderRadius: 8, background: t.navy, color: "#fff", display: "flex", alignItems: "center", justifyContent: "center", fontWeight: 900 }}>{k}</div>
            <div style={{ fontSize: 14.5, fontWeight: 800, color: t.text }}>{label}</div>
            <div style={{ fontSize: 12, color: t.textFaint }}>· {hint}</div>
          </div>
          <textarea value={ans[k] || ""} onChange={e => setAns(a => ({ ...a, [k]: e.target.value }))} rows={3} aria-label={label}
            style={{ width: "100%", boxSizing: "border-box", padding: "10px 12px", borderRadius: 12, border: `1px solid ${t.cardBorder}`, background: t.card, color: t.text, fontSize: 14.5, fontFamily: "inherit", resize: "vertical" }} />
          {shown && <div style={{ marginTop: 8, padding: "10px 12px", borderRadius: 12, background: t.emeraldSoft, fontSize: 14, color: t.text, lineHeight: 1.5 }}><b style={{ color: t.emerald }}>Model answer:</b> {c.model[k]}</div>}
        </Card>
      ))}
      <Button full variant={shown ? "ghost" : "primary"} onClick={() => setShown(s => !s)}>{shown ? "Hide model answer" : "Show model answer"}</Button>
    </div>
  );
}

// ---------- Question of the day ----------
// Same pick on every phone and in the daily notification: questions in id order,
// index = days since 1 Jan 1970 (UTC) modulo the number of questions.
export function questionOfTheDay(id) {
  const bank = [...(QUESTION_BANK || [])].sort((a, b) => a.id - b.id);
  if (!bank.length) return null;
  if (id) { const q = bank.find(x => x.id === Number(id)); if (q) return q; }
  return bank[Math.floor(Date.now() / 86400000) % bank.length];
}
export function QotdScreen({ id }) {
  const { t } = useApp();
  const q = useMemo(() => questionOfTheDay(id), [id, QUESTION_BANK.length]);
  const [chosen, setChosen] = useState(null);
  if (!q) return <EmptyState icon={HelpCircle} text="Loading today's question…" />;
  return (
    <div className="fade-in">
      <SectionHeader icon={HelpCircle} title="Question of the Day" />
      <Card style={{ padding: 18, marginBottom: 12 }}>
        <div style={{ fontSize: 11.5, fontWeight: 800, color: t.navy, textTransform: "uppercase", letterSpacing: 0.4, marginBottom: 6 }}>{q.category}</div>
        <div className="f-serif" style={{ fontSize: 17, fontWeight: 600, color: t.text, lineHeight: 1.5 }}>{q.q}</div>
      </Card>
      <div style={{ display: "flex", flexDirection: "column", gap: 8, marginBottom: 12 }}>
        {q.opts.map((o, i) => {
          const right = chosen !== null && i === q.ansIdx, wrong = chosen === i && i !== q.ansIdx;
          return (
            <Card key={i} hover={chosen === null} onClick={() => chosen === null && setChosen(i)} style={{ padding: "12px 14px", borderColor: right ? t.emerald : wrong ? t.red : t.cardBorder, background: right ? t.emeraldSoft : wrong ? t.redSoft : t.card }}>
              <div style={{ fontSize: 14.5, color: t.text, fontWeight: 600 }}><b>{"ABCD"[i]}.</b> {o}</div>
            </Card>
          );
        })}
      </div>
      {chosen !== null && <Card style={{ padding: 14 }}><div style={{ fontSize: 14, color: t.text, lineHeight: 1.55, whiteSpace: "pre-line" }}>{q.exp}</div><ExplainButtons q={q} /></Card>}
      <div style={{ fontSize: 12.5, color: t.textFaint, marginTop: 12, textAlign: "center" }}>A new question every day. Turn on notifications in your Profile to get it each morning.</div>
    </div>
  );
}
export function QotdCard({ go }) {
  const { t } = useApp();
  const q = questionOfTheDay();
  if (!q) return null;
  return (
    <Card hover onClick={() => go("qotd")} style={{ padding: "14px 16px", marginBottom: 14, display: "flex", gap: 12, alignItems: "center" }}>
      <IconBadge icon={HelpCircle} color="#fff" bg={PROGRAMME.brand.main} size={42} />
      <div style={{ flex: 1, minWidth: 0 }}>
        <div style={{ fontSize: 12, fontWeight: 800, color: t.navy, textTransform: "uppercase", letterSpacing: 0.4 }}>Question of the day</div>
        <div style={{ fontSize: 14, color: t.text, fontWeight: 600, lineHeight: 1.4, display: "-webkit-box", WebkitLineClamp: 2, WebkitBoxOrient: "vertical", overflow: "hidden" }}>{q.q}</div>
      </div>
    </Card>
  );
}

// ---------- Past questions by paper / year ----------
const PAST = /past|council|pre-council|exam|paper/i;
export function PastQuestionsScreen({ startQuiz }) {
  const { t } = useApp();
  const groups = useMemo(() => {
    const g = {};
    (QUESTION_BANK || []).forEach(q => {
      const label = `${q.source || ""} ${q.category || ""}`;
      if (!PAST.test(label)) return;
      // "(Dec 2026)" in a source name is when the questions were added, not the exam year.
      const ym = label.replace(/\((?:Jan|Feb|Mar|Apr|May|Jun|Jul|Aug|Sep|Oct|Nov|Dec)\w* \d{4}\)/g, "").match(/\b(19[89]\d|20[0-2]\d)\b/);
      const year = ym ? ym[1] : null;
      const key = year ? `${year}` : (q.source || q.category);
      (g[key] = g[key] || { key, year, ids: [] }).ids.push(q.id);
    });
    return Object.values(g).sort((a, b) => (b.year || 0) - (a.year || 0) || b.ids.length - a.ids.length);
  }, [QUESTION_BANK.length]);
  const years = groups.filter(x => x.year), others = groups.filter(x => !x.year);
  const tile = gp => (
    <Card key={gp.key} style={{ padding: "13px 15px", marginBottom: 10, display: "flex", alignItems: "center", gap: 10 }}>
      <div style={{ flex: 1, minWidth: 0 }}>
        <div style={{ fontSize: 14.5, fontWeight: 800, color: t.text }}>{gp.year ? `${gp.year} past questions` : gp.key.replace(/\s*\((?:Jan|Feb|Mar|Apr|May|Jun|Jul|Aug|Sep|Oct|Nov|Dec)\w* \d{4}\)/, "")}</div>
        <div style={{ fontSize: 12.5, color: t.textMuted }}>{gp.ids.length} questions</div>
      </div>
      <Button size="sm" icon={PlayCircle} onClick={() => startQuiz({ count: Math.min(50, gp.ids.length), category: gp.year ? `${gp.year} past questions` : "Past questions", idPool: gp.ids })}>Practise</Button>
    </Card>
  );
  return (
    <div className="fade-in">
      <SectionHeader icon={ScrollText} title="Past Questions" />
      {years.length > 0 && <><div style={{ fontSize: 13, fontWeight: 800, color: t.textMuted, textTransform: "uppercase", letterSpacing: 0.5, margin: "4px 0 10px" }}>By year</div>{years.map(tile)}</>}
      <div style={{ fontSize: 13, fontWeight: 800, color: t.textMuted, textTransform: "uppercase", letterSpacing: 0.5, margin: "4px 0 10px" }}>By paper and source</div>
      {others.map(tile)}
      {groups.length === 0 && <EmptyState icon={ScrollText} text="No past questions yet" />}
      <div style={{ fontSize: 12, color: t.textFaint, marginTop: 12, lineHeight: 1.5 }}>Questions appear under a year when their source records the exam year. New past papers with years are added as they come in.</div>
    </div>
  );
}

// ---------- Readiness certificate ----------
const TARGET = 70;
function drawCertificate({ name, pct, brand, appName }) {
  const c = document.createElement("canvas"); c.width = 1600; c.height = 1130;
  const x = c.getContext("2d");
  x.fillStyle = "#FFFDF7"; x.fillRect(0, 0, c.width, c.height);
  x.strokeStyle = brand; x.lineWidth = 24; x.strokeRect(40, 40, c.width - 80, c.height - 80);
  x.strokeStyle = "#D9A21B"; x.lineWidth = 4; x.strokeRect(80, 80, c.width - 160, c.height - 160);
  x.textAlign = "center"; x.fillStyle = brand;
  x.font = "700 40px serif"; x.fillText(appName.toUpperCase(), 800, 190);
  x.font = "700 92px serif"; x.fillStyle = "#1b1b1b"; x.fillText("Certificate of Exam Readiness", 800, 330);
  x.font = "36px sans-serif"; x.fillStyle = "#444"; x.fillText("This is to certify that", 800, 430);
  x.font = "italic 700 84px serif"; x.fillStyle = brand; x.fillText(name || "Student Nurse", 800, 550);
  x.font = "36px sans-serif"; x.fillStyle = "#444";
  x.fillText(`has reached an exam readiness score of ${pct}%`, 800, 640);
  x.fillText("through consistent practice across the nursing curriculum.", 800, 690);
  x.beginPath(); x.arc(800, 850, 90, 0, Math.PI * 2); x.fillStyle = "#D9A21B"; x.fill();
  x.font = "700 54px sans-serif"; x.fillStyle = "#fff"; x.fillText(`${pct}%`, 800, 870);
  x.font = "28px sans-serif"; x.fillStyle = "#666";
  x.fillText(new Date().toLocaleDateString("en-GB", { day: "numeric", month: "long", year: "numeric" }), 400, 980);
  x.fillText("CCN Prep Pro Learning Services", 1200, 980);
  x.font = "20px sans-serif"; x.fillStyle = "#999"; x.fillText("A practice milestone, not an official qualification.", 800, 1040);
  return c;
}
export function CertificateScreen({ go }) {
  const { t, history, profile } = useApp();
  const { overall } = useMemo(() => readinessOf(history), [history]);
  const earned = overall >= TARGET;
  const download = () => {
    const c = drawCertificate({ name: profile.name, pct: overall, brand: PROGRAMME.brand.main, appName: PROGRAMME.name + " Prep Pro" });
    c.toBlob(async blob => {
      const file = new File([blob], "readiness-certificate.png", { type: "image/png" });
      if (navigator.canShare && navigator.canShare({ files: [file] })) { try { await navigator.share({ files: [file], title: "My exam readiness certificate" }); return; } catch { /* fall back */ } }
      const a = document.createElement("a"); a.href = URL.createObjectURL(blob); a.download = file.name; a.click(); setTimeout(() => URL.revokeObjectURL(a.href), 4000);
    }, "image/png");
  };
  return (
    <div className="fade-in">
      <SectionHeader icon={Award} title="Readiness Certificate" />
      <Card style={{ padding: 20, textAlign: "center", marginBottom: 14 }}>
        <div style={{ fontSize: 46 }}>{earned ? "🎓" : "🔒"}</div>
        <div style={{ fontSize: 18, fontWeight: 800, color: t.text, marginTop: 6 }}>{earned ? "Congratulations! You've earned it." : `Reach ${TARGET}% readiness to unlock`}</div>
        <div style={{ fontSize: 14, color: t.textMuted, marginTop: 6 }}>Your readiness: <b>{overall}%</b></div>
        <div style={{ height: 9, background: t.cardBorder, borderRadius: 5, overflow: "hidden", margin: "12px auto 0", maxWidth: 320 }}><div style={{ width: `${Math.min(100, overall / TARGET * 100)}%`, height: "100%", background: earned ? t.emerald : t.amber }} /></div>
      </Card>
      {earned
        ? <Button full icon={Download} onClick={download}>Download / share certificate</Button>
        : <Button full variant="soft" onClick={() => go("readiness")}>See what to practise</Button>}
      {!profile.name && <div style={{ fontSize: 12.5, color: t.textFaint, marginTop: 10, textAlign: "center" }}>Add your full name in Profile so it appears on the certificate.</div>}
    </div>
  );
}

// ---------- Offline download ----------
export function OfflineScreen() {
  const { t } = useApp();
  const [state, setState] = useState({ busy: false, done: 0, total: 0, msg: "" });
  const qCount = (QUESTION_BANK || []).length;
  async function run() {
    setState({ busy: true, done: 0, total: 0, msg: "Preparing lessons…" });
    try {
      const [learning, lib] = await Promise.all([
        import("./LearningScreen.jsx"), PROGRAMME.isCcn ? import("../data/learningLibrary.js") : Promise.resolve({}), import("./CalculatorsScreen.jsx"),
      ]);
      const modules = [...(learning.LEARNING_MODULES || []), ...(lib.LIBRARY_MODULES || [])];
      const urls = new Set((PROGRAMME.photos || []).map(p => p[0]));
      modules.forEach(m => (m.lessons || []).forEach(l => (l.blocks || []).forEach(b => {
        if (b.type === "image" && b.src) urls.add(b.src);
        (b.images || []).forEach(i => i && i.src && urls.add(i.src));
      })));
      const list = [...urls];
      setState(s => ({ ...s, total: list.length, msg: "Saving pictures…" }));
      let done = 0;
      for (const u of list) { try { await fetch(u); } catch { /* offline item skipped */ } done++; setState(s => ({ ...s, done })); }
      try { localStorage.setItem(`offline-ready:${PROGRAMME_ID}`, new Date().toISOString()); } catch { /* ignore */ }
      setState({ busy: false, done, total: list.length, msg: `Done. ${modules.length} modules and ${qCount} questions are saved on this phone.` });
    } catch (e) {
      setState({ busy: false, done: 0, total: 0, msg: "Could not finish. Check your internet and try again." });
    }
  }
  let last = null; try { last = localStorage.getItem(`offline-ready:${PROGRAMME_ID}`); } catch { /* ignore */ }
  return (
    <div className="fade-in">
      <SectionHeader icon={WifiOff} title="Use Offline" />
      <Card style={{ padding: 16, marginBottom: 14 }}>
        <div style={{ fontSize: 14, color: t.text, lineHeight: 1.55 }}>Save all lessons, pictures and <b>{qCount}</b> questions on this phone so you can study without data, in class or on posting. Do it once on Wi-Fi; it updates itself when you are online.</div>
        {last && <div style={{ fontSize: 12.5, color: t.emerald, marginTop: 8, fontWeight: 700 }}>✓ Last saved {new Date(last).toLocaleString("en-GB", { day: "numeric", month: "short", hour: "2-digit", minute: "2-digit" })}</div>}
      </Card>
      <Button full icon={Download} onClick={run} disabled={state.busy}>{state.busy ? `Saving… ${state.done}/${state.total || "…"}` : "Download everything for offline"}</Button>
      {state.msg && <div style={{ fontSize: 13.5, color: t.textMuted, marginTop: 12, textAlign: "center" }}>{state.msg}</div>}
    </div>
  );
}

export const TOOLS2_ICONS = { Calculator, MessagesSquare, HelpCircle, ScrollText, Award, WifiOff, Trophy };
