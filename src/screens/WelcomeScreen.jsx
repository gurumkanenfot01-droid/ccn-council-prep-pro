import { useEffect } from "react";
import { Compass, ClipboardList, Grid3x3, GraduationCap, BookOpen, BarChart3, Award, Layers, Stethoscope, Microscope, XCircle, Sparkles, Crown, Calculator, LifeBuoy, CheckCircle2, ArrowRight } from "lucide-react";
import { Card, SectionHeader, useApp } from "../ui/kit.jsx";
import { PROGRAMME, viewEnabled } from "../programmes.js";
import { PLANS } from "../lib/paystack.js";

// Shown once to new students (and always available from the menu as "Getting Started").
export const WELCOME_KEY = "welcome-seen";
export function welcomeSeen() { try { return window.localStorage.getItem(WELCOME_KEY) === "1"; } catch { return true; } }
export function markWelcomeSeen() { try { window.localStorage.setItem(WELCOME_KEY, "1"); } catch { /* storage unavailable */ } }

const SECTIONS = [
  { id: "setup", icon: ClipboardList, title: "Mock Exam", text: "Build your own timed test: pick a category, the number of questions and the time. Every answer comes with an explanation." },
  { id: "categories", icon: Grid3x3, title: "Categories", text: "Practise one subject (course) at a time when you want to focus." },
  { id: "learning", icon: GraduationCap, title: "Learning", text: "Full lessons for every topic: must-know tables, simple explanations, memory aids, nursing care plans and past questions with model answers." },
  { id: "notes", icon: BookOpen, title: "Study Notes", text: "Short bullet-point notes for a quick read before a test." },
  { id: "papers", icon: Award, title: "Mock Papers", text: "Full-length Paper 1 and Paper 2 practice exams, timed like the real council exam." },
  { id: "osce", icon: Stethoscope, title: "OSCE Prep", text: "Step-by-step procedure guides with the marking points examiners look for." },
  { id: "viva", icon: Microscope, title: "Viva / Instruments", text: `${({ ccn: "Labelled pictures of ICU equipment", anaes: "Anaesthetic machine, airway, monitoring and regional equipment", periop: "Surgical instruments", gen: "Nursing and midwifery equipment", mid: "Midwifery equipment" })[PROGRAMME.id] || "Equipment"} and the questions you are likely to be asked about them.` },
  { id: "flashcards", icon: Layers, title: "Flashcards", text: "Quick memory practice for key facts and numbers." },
  { id: "wrongreview", icon: XCircle, title: "Wrong Answers", text: "Every question you miss is saved here so you can retry it until you get it right." },
  { id: "performance", icon: BarChart3, title: "Performance", text: "Your scores by topic, so you can see your weak areas and work on them." },
  { id: "calculators", icon: Calculator, title: "Calculators", text: "Free clinical calculators: fluids, burns (Parkland), drip rates, drug doses, infusions, paediatric doses, GCS, ABG and more." },
  { id: "daily", icon: Sparkles, title: "Daily Challenge", text: "10 fresh questions every day. A small daily habit that adds up." },
];

const PLAN = [
  "**Week 1–2:** take one Mock Exam in Mixed Revision to see where you stand, then open Performance to find your weakest topics.",
  "**Every day:** read one Learning lesson on a weak topic, then answer questions on that category straight after.",
  "**Every day:** do the Daily Challenge and clear your Wrong Answers list.",
  "**Every weekend:** sit a full Mock Paper under exam time and review every explanation.",
  "**Last 2 weeks:** Quick Revision lessons, Study Notes, Flashcards, and OSCE / Viva practice.",
];

// Programmes without lessons or OSCE content yet get a plan built on questions only.
const PLAN_NEW = [
  "**Week 1–2:** take one Mock Exam in Mixed · All Categories to see where you stand, then open Performance to find your weakest topics.",
  "**Every day:** answer questions on your weakest category and read every explanation.",
  "**Every day:** do the Daily Challenge and clear your Wrong Answers list.",
  "**Every weekend:** sit a full Mock Paper under exam time and review every explanation.",
  "**Last 2 weeks:** Flashcards, Wrong Answers and one Mock Paper every few days.",
];

function Bold({ text }) {
  return String(text).split(/\*\*(.+?)\*\*/g).map((p, i) => (i % 2 ? <strong key={i}>{p}</strong> : p));
}

export default function WelcomeScreen({ go }) {
  const { t } = useApp();
  useEffect(() => { markWelcomeSeen(); }, []);
  function open(id) { go(id); }

  return (
    <div className="fade-in" style={{ maxWidth: 760 }}>
      <SectionHeader icon={Compass} title="Getting Started" />

      <Card style={{ padding: "22px 20px", marginBottom: 16, background: t.navySoft, border: `1px solid ${t.navy}22` }}>
        <div className="f-serif" style={{ fontSize: 21, fontWeight: 700, color: t.navy, marginBottom: 8 }}>Welcome to {PROGRAMME.fullName.replace(" Pro", "")} 👋</div>
        <div style={{ fontSize: 14.5, color: t.text, lineHeight: 1.65 }}>
          This app helps {PROGRAMME.name} students prepare for the council exam and school exams.
          You get a large bank of exam-style questions with explanations, full lessons on every topic, mock papers and practical guides, all in one place on your phone.
        </div>
      </Card>

      <div style={{ fontSize: 16, fontWeight: 700, color: t.text, margin: "20px 0 10px" }}>What you will find</div>
      <div style={{ display: "grid", gridTemplateColumns: "repeat(auto-fill, minmax(260px, 1fr))", gap: 10 }}>
        {SECTIONS.filter(x => viewEnabled(x.id)).map(s => (
          <Card key={s.id} hover onClick={() => open(s.id)} style={{ padding: "14px 16px", display: "flex", gap: 12, alignItems: "flex-start" }}>
            <div style={{ width: 36, height: 36, borderRadius: 11, background: t.navySoft, display: "flex", alignItems: "center", justifyContent: "center", flexShrink: 0 }}>
              <s.icon size={18} color={t.navy} />
            </div>
            <div style={{ minWidth: 0 }}>
              <div style={{ fontSize: 14.5, fontWeight: 700, color: t.text }}>{s.title}</div>
              <div style={{ fontSize: 13, color: t.textMuted, lineHeight: 1.5, marginTop: 2 }}>{s.text}</div>
            </div>
          </Card>
        ))}
      </div>

      <div style={{ fontSize: 16, fontWeight: 700, color: t.text, margin: "24px 0 10px" }}>Free trial and subscription</div>
      <Card style={{ padding: "16px 18px" }}>
        <div style={{ fontSize: 14, color: t.text, lineHeight: 1.65 }}>
          <div style={{ marginBottom: 8 }}><strong>Free trial:</strong> answer up to 200 questions free in any topic (including Mock Papers and the Daily Challenge), read the Study Notes, and open the first 2 lessons in every Learning section.</div>
          <div style={{ marginBottom: 8 }}><strong>Subscription</strong> unlocks {PROGRAMME.features.osce ? "every category, Learning, Mock Papers, OSCE Prep, Viva / Instruments and new questions as they are added" : "every category, Mock Papers and new questions as they are added"}:</div>
          <div style={{ display: "flex", gap: 10, flexWrap: "wrap", margin: "4px 0 10px" }}>
            <div style={{ flex: "1 1 140px", border: `1px solid ${t.cardBorder}`, borderRadius: 12, padding: "10px 12px" }}>
              <div style={{ fontSize: 12, color: t.textMuted, fontWeight: 700 }}>6 months</div>
              <div style={{ fontSize: 20, fontWeight: 800, color: t.navy }}>₦{PLANS["6month"].amountNaira.toLocaleString()}</div>
            </div>
            <div style={{ flex: "1 1 140px", border: `1px solid ${t.emerald}`, borderRadius: 12, padding: "10px 12px", background: t.emeraldSoft }}>
              <div style={{ fontSize: 12, color: t.textMuted, fontWeight: 700 }}>1 year · best value</div>
              <div style={{ fontSize: 20, fontWeight: 800, color: t.emerald }}>₦{PLANS["1year"].amountNaira.toLocaleString()}</div>
            </div>
          </div>
          <div style={{ fontSize: 13, color: t.textMuted }}>Payment is made securely through Paystack. Your access starts as soon as the payment is confirmed.</div>
        </div>
        <button onClick={() => open("subscribe")} className="press"
          style={{ marginTop: 12, display: "flex", alignItems: "center", gap: 8, padding: "11px 16px", borderRadius: 12, border: "none", background: t.navy, color: "#fff", fontWeight: 700, fontSize: 14, cursor: "pointer" }}>
          <Crown size={16} /> See plans
        </button>
      </Card>

      <div style={{ fontSize: 16, fontWeight: 700, color: t.text, margin: "24px 0 10px" }}>A simple study plan</div>
      <Card style={{ padding: "16px 18px" }}>
        {(PROGRAMME.features.learning && PROGRAMME.features.osce ? PLAN : PLAN_NEW).map((p, i) => (
          <div key={i} style={{ display: "flex", gap: 10, marginBottom: i < PLAN.length - 1 ? 10 : 0 }}>
            <CheckCircle2 size={17} color={t.emerald} style={{ flexShrink: 0, marginTop: 3 }} />
            <div style={{ fontSize: 14, color: t.text, lineHeight: 1.6 }}><Bold text={p} /></div>
          </div>
        ))}
      </Card>

      <div style={{ fontSize: 16, fontWeight: 700, color: t.text, margin: "24px 0 10px" }}>Good to know</div>
      <Card style={{ padding: "16px 18px", fontSize: 14, color: t.text, lineHeight: 1.65 }}>
        <div style={{ marginBottom: 6 }}>• Read the explanation after every question, including the ones you got right. That is where most of the learning happens.</div>
        <div style={{ marginBottom: 6 }}>• Tap the bookmark icon on any question to save it for later.</div>
        <div style={{ marginBottom: 6 }}>• Use one account on your own phone. Your progress is saved to your account.</div>
        <div>• On a phone, the bottom bar has the main sections. Tap the <strong>menu</strong> button (☰) at the top for everything else, including this guide.</div>
      </Card>

      <Card hover onClick={() => open("support")} style={{ padding: "14px 16px", marginTop: 16, display: "flex", alignItems: "center", gap: 12 }}>
        <LifeBuoy size={20} color={t.navy} style={{ flexShrink: 0 }} />
        <div style={{ flex: 1, minWidth: 0 }}>
          <div style={{ fontSize: 14.5, fontWeight: 700, color: t.text }}>Need help?</div>
          <div style={{ fontSize: 13, color: t.textMuted }}>Customer Care can help with payments, your account or anything in the app.</div>
        </div>
        <ArrowRight size={16} color={t.textFaint} />
      </Card>

      <button onClick={() => open("home")} className="press"
        style={{ width: "100%", marginTop: 18, padding: "14px 16px", borderRadius: 14, border: "none", background: t.emerald, color: "#fff", fontWeight: 800, fontSize: 15, cursor: "pointer", display: "flex", alignItems: "center", justifyContent: "center", gap: 8 }}>
        Start studying <ArrowRight size={17} />
      </button>
    </div>
  );
}
