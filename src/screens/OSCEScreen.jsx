import { useEffect, useState } from "react";
import { Stethoscope, ChevronLeft, PlayCircle, CheckCircle2, ChevronDown, Lightbulb } from "lucide-react";
import { Card, Button, SectionHeader, useApp } from "../ui/kit.jsx";
import { OSCE_PROCEDURES } from "../data/osceProcedures.js";
import { OsceDiagram } from "../data/osceDiagrams.jsx";
import { QUESTION_BANK } from "../App.jsx";
import { PROGRAMME } from "../programmes.js";

// Programmes with their own stations show them instead of the ICU ones.
const OWN_LOADERS = {
  // Anaesthesia: its own stations, then the shared ICU stations (BLS, central line...) with their diagrams.
  anaes: () => import("../data/programmes/anaesPractical.js").then(m => ({
    procedures: [...m.ANAES_OSCE, ...OSCE_PROCEDURES.filter(p => m.ANAES_SHARED_ICU_STATIONS.includes(p.slug)).map(p => ({ ...p, practiceCategory: m.ANAES_SHARED_PRACTICE }))],
    keyPoints: m.ANAES_OSCE_KEY_POINTS, tips: m.ANAES_OSCE_TIPS })),
  periop: () => import("../data/programmes/periopOsce.js").then(m => ({ procedures: m.PERIOP_OSCE_PROCEDURES, keyPoints: m.PERIOP_OSCE_KEY_POINTS, tips: m.PERIOP_OSCE_TIPS })),
  gen: () => import("../data/programmes/genMidPractical.js").then(m => ({ procedures: m.GEN_MID_OSCE, keyPoints: m.GEN_MID_KEY_POINTS, tips: m.GEN_MID_TIPS })),
  mid: () => import("../data/programmes/genMidPractical.js").then(m => ({ procedures: m.MID_OSCE, keyPoints: m.MID_KEY_POINTS, tips: m.MID_OSCE_TIPS })),
  onc: () => import("../data/programmes/oncPractical.js").then(m => ({ procedures: m.ONC_OSCE, keyPoints: m.ONC_OSCE_KEY_POINTS, tips: m.ONC_OSCE_TIPS })),
};
const OWN = OWN_LOADERS[PROGRAMME.id];
const IS_OWN = !!OWN;
const OWN_HEADING = PROGRAMME.id === "periop" ? "THEATRE CHECKLISTS WITH MARKS" : PROGRAMME.id === "anaes" ? "ANAESTHESIA CHECKLISTS WITH MARKS" : PROGRAMME.id === "onc" ? "ONCOLOGY CHECKLISTS WITH MARKS" : "PRACTICAL CHECKLISTS WITH MARKS";

// Maps procedure slug -> substring to match against question "topic" (e.g. "OSCE: BLS / CPR")
const TOPIC_MATCH = {
  "bls-cpr": "bls / cpr",
  "syringe-pump": "syringe pump",
  "et-intubation": "endotracheal intubation",
  "central-line": "central line",
  "ett-care": "ett suctioning",
  "tracheostomy-care": "tracheostomy care",
  "opa-suctioning": "opa & suctioning",
  "oxygen-therapy": "oxygen therapy",
  "pain-assessment": "pain assessment",
  "pefr": "pefr",
  "pressure-ulcer-prevention": "pressure ulcer prevention",
};

// Extra stations from the OSCE booklet load only when this screen opens.
let bookletCache = null;
function loadBooklet() {
  if (!bookletCache) bookletCache = (IS_OWN
    ? OWN().then(m => ({ procedures: m.procedures, OSCE_BOOKLET: [], OSCE_KEY_POINTS: m.keyPoints, tips: m.tips }))
    : import("../data/osceBooklet.js").then(m => ({ procedures: OSCE_PROCEDURES, OSCE_BOOKLET: m.OSCE_BOOKLET, OSCE_KEY_POINTS: m.OSCE_KEY_POINTS, tips: TIPS }))
  ).catch(e => { bookletCache = null; throw e; });
  return bookletCache;
}

const TIPS = [
  "Read the scenario twice. Marks are given only for steps the examiner sees or hears.",
  "Talk as you work: \"I am now checking the identity… because…\".",
  "Easy marks every time: greet, identify the patient, explain and get consent, hand hygiene, privacy, gather equipment; at the end make comfortable, dispose of waste, hand hygiene, document and report.",
  "Treat the manikin as a real patient: talk to it, reassure it, protect its dignity.",
  "Check equipment before use (suction pressure, laryngoscope light, BVM, pump self-test).",
  "Quote numbers: suction 80–120 mmHg for 10–15 s; cuff 20–30 cmH₂O; CPR 100–120/min, 5–6 cm, 30:2; CVP zero at 4th ICS mid-axillary.",
  "If you make a mistake, say so and correct it: \"I have contaminated my glove; I will change it.\"",
];

function Collapsible({ title, icon: Icon, children }) {
  const { t } = useApp();
  const [open, setOpen] = useState(false);
  return (
    <Card style={{ padding: 0, marginBottom: 14, overflow: "hidden" }}>
      <button onClick={() => setOpen(!open)} className="press" style={{ width: "100%", display: "flex", alignItems: "center", gap: 10, padding: "14px 16px", background: "none", border: "none", cursor: "pointer", textAlign: "left" }}>
        <Icon size={18} color={t.navy} />
        <span style={{ flex: 1, fontSize: 15, fontWeight: 800, color: t.text }}>{title}</span>
        <ChevronDown size={17} color={t.textFaint} style={{ transform: open ? "rotate(180deg)" : "none", transition: "transform .2s" }} />
      </button>
      {open && <div style={{ padding: "0 16px 16px" }}>{children}</div>}
    </Card>
  );
}

function ProcCard({ p, onSelect }) {
  const { t } = useApp();
  const stepCount = p.sections.reduce((n, s) => n + s.steps.length, 0);
  return (
    <Card hover onClick={() => onSelect(p)} style={{ padding: 18 }}>
      <div style={{ fontSize: 11, fontWeight: 700, color: t.navy, textTransform: "uppercase", letterSpacing: 0.5, marginBottom: 6 }}>{p.category}</div>
      <div style={{ fontSize: 15, fontWeight: 700, color: t.text, marginBottom: 8, lineHeight: 1.3 }}>{p.title}</div>
      <div style={{ fontSize: 12.5, color: t.textFaint }}>{stepCount} steps{p.totalMarks ? <> &middot; {p.totalMarks} marks</> : " · practice checklist"}{p.image ? " · diagram" : ""}</div>
    </Card>
  );
}

function ProcedureList({ onSelect, booklet, keyPoints, procedures, tips }) {
  const { t } = useApp();
  const official = [...procedures, ...booklet.filter(p => !p.checklistOnly)];
  const practice = booklet.filter(p => p.checklistOnly);
  return (
    <div className="fade-in">
      <SectionHeader icon={Stethoscope} title="OSCE Procedure Prep" />
      <Card style={{ padding: "14px 18px", marginBottom: 20, background: t.navySoft, border: `1px solid ${t.navy}22` }}>
        <div style={{ fontSize: 13, color: t.textMuted, lineHeight: 1.5 }}>
          {IS_OWN
            ? <>Step-by-step practical checklists for {official.length} OSCE stations — marks per step, why each step matters, and linked practice questions.</>
            : <>Step-by-step guides for {official.length + practice.length} OSCE stations, built from real checklists — with marks per step, why each step matters, diagrams, and linked practice questions.</>}
        </div>
      </Card>
      <Collapsible title="How to pass the OSCE" icon={Lightbulb}>
        <div style={{ display: "flex", flexDirection: "column", gap: 8 }}>
          {tips.map((x, i) => <div key={i} style={{ display: "flex", gap: 10, fontSize: 14.5, color: t.text, lineHeight: 1.55 }}><CheckCircle2 size={16} color={t.emerald} style={{ flexShrink: 0, marginTop: 3 }} />{x}</div>)}
        </div>
      </Collapsible>
      {keyPoints.length > 0 && (
        <Collapsible title="Other possible stations: must-say points" icon={Stethoscope}>
          {keyPoints.map(([a, b], i) => (
            <div key={i} style={{ padding: "10px 0", borderTop: i ? `1px solid ${t.cardBorder}` : "none" }}>
              <div style={{ fontSize: 14.5, fontWeight: 800, color: t.text, marginBottom: 3 }}>{a}</div>
              <div style={{ fontSize: 14, color: t.textMuted, lineHeight: 1.55 }}>{b}</div>
            </div>
          ))}
        </Collapsible>
      )}
      <div style={{ fontSize: 12.5, fontWeight: 800, color: t.textFaint, letterSpacing: 0.6, margin: "18px 2px 10px" }}>{IS_OWN ? OWN_HEADING : "OFFICIAL CHECKLISTS WITH MARKS"} · {official.length}</div>
      <div style={{ display: "grid", gridTemplateColumns: "repeat(auto-fill, minmax(220px, 1fr))", gap: 12 }}>
        {official.map(p => <ProcCard key={p.slug} p={p} onSelect={onSelect} />)}
      </div>
      {practice.length > 0 && <>
        <div style={{ fontSize: 12.5, fontWeight: 800, color: t.textFaint, letterSpacing: 0.6, margin: "22px 2px 10px" }}>MORE CURRICULUM STATIONS (PRACTICE CHECKLISTS) · {practice.length}</div>
        <div style={{ display: "grid", gridTemplateColumns: "repeat(auto-fill, minmax(220px, 1fr))", gap: 12 }}>
          {practice.map(p => <ProcCard key={p.slug} p={p} onSelect={onSelect} />)}
        </div>
      </>}
    </div>
  );
}

function ProcedureDetail({ proc, onBack, startQuiz }) {
  const { t } = useApp();
  const matchStr = TOPIC_MATCH[proc.slug] || proc.slug;
  const practiceQs = proc.practiceCategory
    ? QUESTION_BANK.filter(q => q.category === proc.practiceCategory)
    : QUESTION_BANK.filter(q => q.category === "OSCE Practice" && q.topic && q.topic.toLowerCase().includes(matchStr));

  function practiceThis() {
    const ids = practiceQs.length ? practiceQs.map(q => q.id) : QUESTION_BANK.filter(q => q.category === "OSCE Practice").map(q => q.id);
    if (!ids.length) return;
    startQuiz({ count: Math.min(15, ids.length), category: `OSCE: ${proc.title}`, idPool: ids });
  }

  return (
    <div className="fade-in">
      <button onClick={onBack} className="press" style={{ display: "flex", alignItems: "center", gap: 6, background: "none", border: "none", cursor: "pointer", color: t.navy, fontWeight: 700, fontSize: 13, marginBottom: 14, padding: 0 }}>
        <ChevronLeft size={16} /> All Procedures
      </button>

      <div style={{ fontSize: 11, fontWeight: 700, color: t.navy, textTransform: "uppercase", letterSpacing: 0.5, marginBottom: 4 }}>{proc.category}</div>
      <div className="f-serif" style={{ fontSize: 21, fontWeight: 700, color: t.text, marginBottom: 6 }}>{proc.title}</div>
      <div style={{ fontSize: 12.5, color: t.textFaint, marginBottom: 16 }}>{proc.totalMarks ? <>{proc.totalMarks} total marks &middot; </> : null}Source: {proc.source}</div>

      {proc.scenario && (
        <Card style={{ padding: 16, marginBottom: 18, background: t.navySoft, border: `1px solid ${t.navy}22` }}>
          <div style={{ fontSize: 11, fontWeight: 700, color: t.navy, textTransform: "uppercase", letterSpacing: 0.5, marginBottom: 6 }}>Example Exam Scenario</div>
          <div style={{ fontSize: 13, color: t.text, lineHeight: 1.5 }}>{proc.scenario}</div>
        </Card>
      )}

      {proc.image && (
        <a href={proc.image} target="_blank" rel="noreferrer" style={{ display: "block", marginBottom: 18, borderRadius: 14, overflow: "hidden", border: `1px solid ${t.cardBorder}`, background: "#fff" }}>
          <img src={proc.image} alt={`${proc.title} diagram`} loading="lazy" style={{ display: "block", width: "100%", height: "auto" }} />
        </a>
      )}

      {(proc.diagramIds || []).length > 0 && (
        <Card style={{ padding: 16, marginBottom: 18 }}>
          <div style={{ fontSize: 11, fontWeight: 700, color: t.textMuted, textTransform: "uppercase", letterSpacing: 0.5, marginBottom: 10 }}>Key Diagrams</div>
          <div style={{ display: "grid", gridTemplateColumns: "repeat(auto-fit, minmax(160px, 1fr))", gap: 16 }}>
            {proc.diagramIds.map(id => (
              <div key={id} style={{ background: t.bgAlt, borderRadius: 10, padding: 10, border: `1px solid ${t.cardBorder}` }}>
                <OsceDiagram id={id} theme={t} />
              </div>
            ))}
          </div>
        </Card>
      )}

      {proc.sections.map((section, si) => (
        <Card key={si} style={{ padding: 18, marginBottom: 14 }}>
          <div style={{ fontSize: 13.5, fontWeight: 700, color: t.navy, marginBottom: 12 }}>{section.label}</div>
          {section.steps.map((step, i) => (
            <div key={i} style={{ display: "flex", gap: 12, padding: "10px 0", borderTop: i > 0 ? `1px solid ${t.cardBorder}` : "none" }}>
              <div style={{ flexShrink: 0, width: 26, height: 26, borderRadius: "50%", background: t.navySoft, color: t.navy, fontSize: 11, fontWeight: 800, display: "flex", alignItems: "center", justifyContent: "center" }}>{step.no}</div>
              <div style={{ flex: 1 }}>
                <div style={{ display: "flex", justifyContent: "space-between", gap: 8, marginBottom: 4 }}>
                  <div style={{ fontSize: 15, fontWeight: 600, color: t.text, lineHeight: 1.45 }}>{step.activity}</div>
                  {step.marks != null && <div className="f-mono" style={{ flexShrink: 0, fontSize: 11.5, fontWeight: 700, color: t.emerald || t.navy, background: t.bgAlt, borderRadius: 6, padding: "2px 8px", height: "fit-content" }}>{step.marks}pt</div>}
                </div>
                <div style={{ fontSize: 14, color: t.textMuted, lineHeight: 1.55 }}>{step.explanation}</div>
                {step.diagramId && (
                  <div style={{ marginTop: 10, background: t.bgAlt, borderRadius: 10, padding: 10, border: `1px solid ${t.cardBorder}`, maxWidth: 320 }}>
                    <OsceDiagram id={step.diagramId} theme={t} />
                  </div>
                )}
              </div>
            </div>
          ))}
        </Card>
      ))}

      <Card style={{ padding: 18, marginTop: 6 }}>
        <div style={{ display: "flex", alignItems: "center", gap: 8, marginBottom: 10 }}>
          <CheckCircle2 size={16} color={t.navy} />
          <div style={{ fontSize: 13.5, fontWeight: 700, color: t.text }}>Practice Questions for this Procedure</div>
        </div>
        <div style={{ fontSize: 12.5, color: t.textFaint, marginBottom: 14 }}>
          {proc.practiceCategory ? `${practiceQs.length} questions from ${proc.practiceCategory.split(" · ")[0]}, the course for this station.` : practiceQs.length > 0 ? `${practiceQs.length} questions tied directly to this procedure.` : "No procedure-specific questions yet — practice from the full OSCE bank instead."}
        </div>
        <Button full variant="accent" icon={PlayCircle} onClick={practiceThis}>Practice Now</Button>
      </Card>
    </div>
  );
}

export default function OSCEScreen({ startQuiz }) {
  const [selected, setSelected] = useState(null);
  const [booklet, setBooklet] = useState({ stations: [], keyPoints: [], procedures: IS_OWN ? [] : OSCE_PROCEDURES, tips: IS_OWN ? [] : TIPS });
  useEffect(() => {
    let alive = true;
    loadBooklet().then(m => { if (alive) setBooklet({ stations: m.OSCE_BOOKLET, keyPoints: m.OSCE_KEY_POINTS, procedures: m.procedures, tips: m.tips }); }).catch(() => {});
    return () => { alive = false; };
  }, []);
  useEffect(() => { window.scrollTo?.(0, 0); }, [selected]);
  if (selected) return <ProcedureDetail proc={selected} onBack={() => setSelected(null)} startQuiz={startQuiz} />;
  return <ProcedureList onSelect={setSelected} booklet={booklet.stations} keyPoints={booklet.keyPoints} procedures={booklet.procedures} tips={booklet.tips} />;
}
