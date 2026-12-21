import { useState } from "react";
import { Mail, MessageCircle, Send, ShieldCheck, MapPin, BadgeCheck, ClipboardList, Grid3x3, GraduationCap, Stethoscope, Microscope, Layers, ClipboardCheck, Heart, Info } from "lucide-react";
import { Card, SectionHeader, useApp } from "../ui/kit.jsx";
import { PROGRAMME } from "../programmes.js";
import { CATEGORY_LIST, QUESTION_BANK } from "../App.jsx";
import { LegalFooter } from "./AuthScreen.jsx";
import { TELEGRAM_URL } from "./SupportScreen.jsx";

const APP_VERSION = "1.0.0";
const BUSINESS_NAME = `${PROGRAMME.appName} Learning Services`;
const DEVELOPER_NAME = "Nenfot Gurumka";
// Critical Care keeps the founder's ICU wording; the other apps use wording
// that fits every specialty.
const DEVELOPER_ROLE = PROGRAMME.isCcn ? "Founder · Critical Care Nurse · Health-tech builder" : "Founder · Registered Nurse · Health-tech builder";
const BEDSIDE = PROGRAMME.isCcn ? "ICU bedside experience" : "real bedside clinical experience";
const VIVA_TEXT = { ccn: "Labelled ICU instruments", anaes: "Anaesthetic machine, airway and monitoring equipment", periop: "Surgical instruments", gen: "Nursing and midwifery equipment", mid: "Midwifery equipment" }[PROGRAMME.id] || "Equipment and instruments";
// Shown as badges under the founder's name.
const CREDENTIALS = [
  { short: "BNSc", long: "Bachelor of Nursing Science" },
  { short: "RN", long: "Registered Nurse" },
  { short: "RCCN", long: "Registered Critical Care Nurse" },
  { short: "AI", long: "Certified in Artificial Intelligence (several certificates)" },
];
const DEVELOPER_PLACE = "Kanke, Plateau State · Jos";
const CONTACT_EMAIL = "gurumkanenfot01@gmail.com";
const WHATSAPP = "2347073813109";

// Same mark as the logo: graduation cap over a heartbeat line.
function LogoMark({ size = 72 }) {
  return (
    <svg width={size} height={size} viewBox="0 0 512 512" aria-hidden="true">
      <defs><linearGradient id="about-g" x1="0" y1="0" x2="1" y2="1"><stop offset="0" stopColor={PROGRAMME.brand.bright} /><stop offset="1" stopColor={PROGRAMME.brand.dark} /></linearGradient></defs>
      <rect width="512" height="512" rx="116" fill="url(#about-g)" />
      <polygon points="256,88 452,164 256,240 60,164" fill="#fff" />
      <path d="M142 198 L256 242 L370 198 L370 258 Q256 304 142 258 Z" fill="#fff" />
      <line x1="432" y1="172" x2="432" y2="262" stroke="#fff" strokeWidth="10" strokeLinecap="round" />
      <circle cx="432" cy="270" r="15" fill="#fff" />
      <polyline points="62,380 190,380 216,338 244,430 276,300 302,380 450,380" fill="none" stroke="#34C77B" strokeWidth="24" strokeLinecap="round" strokeLinejoin="round" />
    </svg>
  );
}

const FOUNDER_PHOTO = "/founder/nenfot-gurumka.jpg";

// Founder's photo in a ring; falls back to initials if the image cannot load.
function FounderPhoto({ initials }) {
  const [ok, setOk] = useState(true);
  return (
    <div style={{ width: 84, height: 84, borderRadius: "50%", flexShrink: 0, padding: 3, background: "linear-gradient(135deg, #34C77B 0%, #1479B8 100%)", boxShadow: "0 6px 18px rgba(20,121,184,0.35)" }}>
      {ok ? (
        <img src={FOUNDER_PHOTO} alt="Nenfot Gurumka" onError={() => setOk(false)} width={78} height={78}
          style={{ width: 78, height: 78, borderRadius: "50%", objectFit: "cover", display: "block", border: "2px solid #0B1F33" }} />
      ) : (
        <div style={{ width: 78, height: 78, borderRadius: "50%", display: "flex", alignItems: "center", justifyContent: "center", color: "#fff", fontSize: 26, fontWeight: 800 }}>{initials}</div>
      )}
    </div>
  );
}

function Stat({ value, label }) {
  return (
    <div style={{ flex: "1 1 0", minWidth: 0, padding: "12px 6px", borderRadius: 14, background: "rgba(255,255,255,0.1)", border: "1px solid rgba(255,255,255,0.16)", textAlign: "center" }}>
      <div style={{ fontSize: 20, fontWeight: 800, color: "#fff", lineHeight: 1.1 }}>{value}</div>
      <div style={{ fontSize: 11.5, color: "rgba(255,255,255,0.75)", marginTop: 4, fontWeight: 600 }}>{label}</div>
    </div>
  );
}

const FEATURES = [
  { icon: ClipboardList, title: "Mock exams", text: "Paper 1 and Paper 2 style, timed" },
  { icon: Grid3x3, title: "Categories", text: "Practise one subject at a time" },
  { icon: GraduationCap, title: "Learning", text: "Lectures explained in simple words" },
  { icon: Stethoscope, title: "OSCE prep", text: "Step-by-step procedures and marks" },
  { icon: Microscope, title: "Viva", text: VIVA_TEXT },
  { icon: ClipboardCheck, title: "Exam Room", text: "Supervised full-length papers" },
  { icon: Layers, title: "Revision tools", text: "Flashcards, notes, wrong answers" },
  { icon: BadgeCheck, title: "Explanations", text: "Every answer explained" },
];

export default function AboutScreen() {
  const { t } = useApp();
  const qCount = QUESTION_BANK.length >= 1000 ? `${Math.floor(QUESTION_BANK.length / 100) * 100}+` : QUESTION_BANK.length;
  const initials = DEVELOPER_NAME.split(" ").map(w => w[0]).join("");

  return (
    <div className="fade-in" style={{ maxWidth: 760 }}>
      <SectionHeader icon={Info} title="About" />

      {/* Hero */}
      <Card style={{ padding: "26px 20px 20px", marginBottom: 16, textAlign: "center", border: "none", color: "#fff", overflow: "hidden", position: "relative",
        background: `radial-gradient(circle at 85% 0%, ${PROGRAMME.brand.bright} 0%, ${PROGRAMME.brand.main} 45%, ${PROGRAMME.brand.deep} 100%)` }}>
        <div style={{ display: "flex", justifyContent: "center", marginBottom: 12 }}><LogoMark size={76} /></div>
        <div style={{ fontSize: 24, fontWeight: 800, letterSpacing: -0.5 }}>{PROGRAMME.appName}</div>
        <div style={{ fontSize: 11.5, fontWeight: 800, letterSpacing: 3, color: "#34C77B", marginTop: 4 }}>LEARNING SERVICES</div>
        <div style={{ fontSize: 14.5, lineHeight: 1.6, opacity: 0.9, maxWidth: 460, margin: "12px auto 18px" }}>
          The study app for {PROGRAMME.name} students in Nigeria. Practise, learn and pass your council exam with confidence.
        </div>
        <div style={{ display: "flex", gap: 8, flexWrap: "wrap" }}>
          <Stat value={qCount} label="Questions" />
          <Stat value={CATEGORY_LIST.length} label="Categories" />
          <Stat value={`v${APP_VERSION}`} label="Version" />
        </div>
      </Card>

      {/* Developer */}
      <Card style={{ padding: 20, marginBottom: 16 }}>
        <div style={{ fontSize: 12, fontWeight: 800, letterSpacing: 0.8, color: t.textFaint, marginBottom: 14 }}>MEET THE FOUNDER</div>
        <div style={{ display: "flex", alignItems: "center", gap: 14, marginBottom: 14 }}>
          <FounderPhoto initials={initials} />
          <div style={{ minWidth: 0 }}>
            <div style={{ fontSize: 18, fontWeight: 800, color: t.text, display: "flex", alignItems: "center", gap: 6 }}>
              {DEVELOPER_NAME} <BadgeCheck size={18} color={t.emerald} aria-label="Verified founder" />
            </div>
            <div style={{ fontSize: 13, color: t.textMuted, lineHeight: 1.45, marginTop: 2 }}>{DEVELOPER_ROLE}</div>
            <div style={{ fontSize: 12.5, color: t.textFaint, marginTop: 4, display: "flex", alignItems: "center", gap: 4 }}><MapPin size={13} /> {DEVELOPER_PLACE}</div>
          </div>
        </div>
        <div style={{ display: "flex", flexWrap: "wrap", gap: 8, marginBottom: 14 }}>
          {CREDENTIALS.map(c => (
            <div key={c.short} title={c.long} style={{ display: "flex", alignItems: "center", gap: 6, padding: "6px 10px", borderRadius: 999, background: c.short === "AI" ? "linear-gradient(135deg, #7C3AED 0%, #1479B8 100%)" : t.navySoft, border: c.short === "AI" ? "none" : `1px solid ${t.navy}33` }}>
              <span style={{ fontSize: 12.5, fontWeight: 800, color: c.short === "AI" ? "#fff" : t.navy }}>{c.short}</span>
              <span style={{ fontSize: 12, fontWeight: 600, color: c.short === "AI" ? "rgba(255,255,255,0.9)" : t.textMuted }}>{c.long.replace(" (several certificates)", "")}</span>
            </div>
          ))}
        </div>
        <div style={{ fontSize: 14.5, color: t.text, lineHeight: 1.65, marginBottom: 16 }}>
          I am a registered {PROGRAMME.isCcn ? "critical care nurse" : "nurse (critical care)"} with a Bachelor of Nursing Science and several certifications in artificial intelligence.
          I built this app as a nurse, for nurses: it brings {BEDSIDE} and modern AI tools together{PROGRAMME.isCcn ? "" : ` for ${PROGRAMME.name} students`}, so every question,
          lesson and checklist helps you understand, not just memorise.
        </div>
        <div style={{ display: "flex", gap: 10, flexWrap: "wrap" }}>
          <a href={`https://wa.me/${WHATSAPP}`} target="_blank" rel="noreferrer" className="press" style={{ flex: "1 1 140px", display: "flex", alignItems: "center", justifyContent: "center", gap: 8, padding: "12px 14px", borderRadius: 12, background: "#1FA855", color: "#fff", fontWeight: 700, fontSize: 14, textDecoration: "none" }}>
            <MessageCircle size={17} /> WhatsApp
          </a>
          <a href={TELEGRAM_URL} target="_blank" rel="noreferrer" className="press" style={{ flex: "1 1 140px", display: "flex", alignItems: "center", justifyContent: "center", gap: 8, padding: "12px 14px", borderRadius: 12, background: "#229ED9", color: "#fff", fontWeight: 700, fontSize: 14, textDecoration: "none" }}>
            <Send size={17} /> Telegram
          </a>
          <a href={`mailto:${CONTACT_EMAIL}`} className="press" style={{ flex: "1 1 140px", display: "flex", alignItems: "center", justifyContent: "center", gap: 8, padding: "12px 14px", borderRadius: 12, border: `1px solid ${t.cardBorder}`, background: t.bgAlt, color: t.text, fontWeight: 700, fontSize: 14, textDecoration: "none" }}>
            <Mail size={17} /> Email
          </a>
        </div>
        <div style={{ fontSize: 12.5, color: t.textFaint, marginTop: 12, textAlign: "center" }}>Found a wrong answer or have an idea? Message me. This app improves from your feedback.</div>
      </Card>

      {/* What's inside */}
      <div style={{ fontSize: 12, fontWeight: 800, letterSpacing: 0.8, color: t.textFaint, margin: "4px 2px 10px" }}>WHAT'S INSIDE</div>
      <div style={{ display: "grid", gridTemplateColumns: "repeat(2, minmax(0, 1fr))", gap: 10, marginBottom: 16 }}>
        {FEATURES.map(({ icon: Icon, title, text }) => (
          <Card key={title} style={{ padding: "14px 14px" }}>
            <div style={{ width: 36, height: 36, borderRadius: 11, background: t.navySoft, display: "flex", alignItems: "center", justifyContent: "center", marginBottom: 10 }}>
              <Icon size={18} color={t.navy} />
            </div>
            <div style={{ fontSize: 14, fontWeight: 800, color: t.text }}>{title}</div>
            <div style={{ fontSize: 12.5, color: t.textMuted, lineHeight: 1.45, marginTop: 2 }}>{text}</div>
          </Card>
        ))}
      </div>

      {/* Content note */}
      <Card style={{ padding: 18, marginBottom: 16, background: t.navySoft, border: `1px solid ${t.navy}22` }}>
        <div style={{ display: "flex", alignItems: "center", gap: 8, marginBottom: 8 }}>
          <ShieldCheck size={18} color={t.navy} />
          <div style={{ fontSize: 15, fontWeight: 800, color: t.text }}>About the questions</div>
        </div>
        <div style={{ fontSize: 13.5, color: t.textMuted, lineHeight: 1.65 }}>
          The bank mixes real past-exam and checklist material (credited in each question's source) with AI-generated practice
          questions written to match the curriculum, which are labelled as such. No question bank can guarantee exam results:
          use it to build understanding and find your weak spots, alongside your coursework.
        </div>
      </Card>

      <div style={{ textAlign: "center", fontSize: 12.5, color: t.textFaint, margin: "6px 0 14px", display: "flex", alignItems: "center", justifyContent: "center", gap: 6, flexWrap: "wrap" }}>
        Made with <Heart size={13} color={t.red} fill={t.red} /> in Jos by {BUSINESS_NAME}
      </div>
      <LegalFooter t={t} />
    </div>
  );
}
