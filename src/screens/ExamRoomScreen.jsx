import { useEffect, useState } from "react";
import { ClipboardCheck, Copy, Check, ExternalLink, Crown, Lock, Unlock, UserRound, ArrowRight, RefreshCw } from "lucide-react";
import { Card, SectionHeader, useApp } from "../ui/kit.jsx";
import { PROGRAMME_ID } from "../programmes.js";
import { supabase } from "../lib/supabase.js";
import { PRICE_TEXT } from "../lib/paystack.js";

// The separate Exam Room website (timed, supervised mock exams). Students sign
// up here with their programme and name, get an access code at once, and open
// the Exam Room with it. Free exams (Days 1–3) are open to everyone; the rest
// unlock with a CCN Council Prep subscription.
export const EXAM_ROOM_URL = "https://ccn-exam-room.vercel.app/";

const PROGRAMMES = [
  { id: "ccn", label: "Critical Care Nursing", icon: "🫀" },
  { id: "periop", label: "Perioperative Nursing", icon: "🏥" },
  { id: "anaes", label: "Anaesthesia Nursing", icon: "💉" },
  { id: "neph", label: "Nephrology Nursing", icon: "🩺" },
  { id: "gen", label: "General Nursing & Midwifery", icon: "👩‍⚕️" },
  { id: "mid", label: "Midwifery", icon: "🤰" },
  { id: "onc", label: "Oncology Nursing", icon: "🎗️" },
];
const programmeLabel = id => (PROGRAMMES.find(p => p.id === id) || {}).label || id;

const ERRORS = {
  need_full_name: "Type your full name (at least first name and surname).",
  bad_programme: "Choose your programme.",
  not_signed_in: "Please sign in again, then try once more.",
};

function examLink(code) { return `${EXAM_ROOM_URL}#/?code=${encodeURIComponent(code)}`; }

export default function ExamRoomScreen({ go }) {
  const { t, profile, isSubscribed } = useApp();
  const [reg, setReg] = useState(undefined); // undefined = loading, null = not registered
  const [loadError, setLoadError] = useState("");
  const [programme, setProgramme] = useState(() => (PROGRAMMES.some(p => p.id === PROGRAMME_ID) ? PROGRAMME_ID : "ccn"));
  const [name, setName] = useState(profile?.name || "");
  const [busy, setBusy] = useState(false);
  const [error, setError] = useState("");
  const [copied, setCopied] = useState(false);

  async function load() {
    setLoadError("");
    const { data, error: e } = await supabase.rpc("exam_my_signup");
    if (e) { setLoadError("The Exam Room sign-up isn't ready yet. Please try again in a few minutes."); setReg(null); return; }
    setReg(data || null);
  }
  useEffect(() => { load(); }, [isSubscribed]);

  async function register(ev) {
    ev.preventDefault();
    setBusy(true); setError("");
    const { data, error: e } = await supabase.rpc("exam_self_register", { p_name: name.trim(), p_specialty: programme });
    setBusy(false);
    if (e) { setError("Could not register right now. Check your internet and try again."); return; }
    if (data?.error) { setError(ERRORS[data.error] || "Could not register. Please try again."); return; }
    setReg(data);
  }

  function copy() {
    const done = () => { setCopied(true); setTimeout(() => setCopied(false), 2000); };
    if (navigator.clipboard) navigator.clipboard.writeText(reg.code).then(done, () => {});
  }

  const steps = [
    "Choose your programme and type your full name.",
    "You get your personal access code straight away.",
    "Open the Exam Room: your code is filled in for you.",
    "Days 1 to 3 are free. Subscribe to unlock every exam.",
  ];

  return (
    <div className="fade-in" style={{ maxWidth: 720 }}>
      <SectionHeader icon={ClipboardCheck} title="Exam Room" />

      <Card style={{ padding: "18px 18px", marginBottom: 16, background: `linear-gradient(135deg, ${t.navy} 0%, ${t.navyDark} 100%)`, color: "#fff", border: "none" }}>
        <div style={{ fontSize: 18, fontWeight: 800, marginBottom: 6 }}>Timed mock exams, like the real council exam</div>
        <div style={{ fontSize: 14, opacity: 0.9, lineHeight: 1.55 }}>
          Full-length papers in a separate, supervised exam site, with your score at the end. <strong>Day 1, Day 2 and Day 3 are free.</strong>
        </div>
      </Card>

      {reg === undefined ? (
        <Card style={{ padding: 20, color: t.textMuted, fontSize: 14 }}>Loading…</Card>
      ) : reg ? (
        <>
          <Card style={{ padding: "20px 18px", marginBottom: 14, textAlign: "center" }}>
            <div style={{ fontSize: 14, color: t.textMuted }}>Hello <strong style={{ color: t.text }}>{reg.name}</strong>, your access code is</div>
            <div style={{ fontFamily: "ui-monospace, SFMono-Regular, Menlo, monospace", fontSize: 34, fontWeight: 800, letterSpacing: 5, color: t.navy, margin: "10px 0 6px" }}>{reg.code}</div>
            <div style={{ fontSize: 13, color: t.textFaint, marginBottom: 14 }}>{programmeLabel(reg.specialty)}</div>
            <div style={{ display: "flex", gap: 10, justifyContent: "center", flexWrap: "wrap" }}>
              <button onClick={copy} className="press" style={{ display: "flex", alignItems: "center", gap: 6, padding: "11px 16px", borderRadius: 12, border: `1px solid ${t.cardBorder}`, background: t.bgAlt, color: t.text, fontWeight: 700, fontSize: 14, cursor: "pointer" }}>
                {copied ? <Check size={16} /> : <Copy size={16} />} {copied ? "Copied" : "Copy code"}
              </button>
              <a href={examLink(reg.code)} target="_blank" rel="noreferrer" className="press" style={{ display: "flex", alignItems: "center", gap: 6, padding: "11px 18px", borderRadius: 12, background: t.emerald, color: "#fff", fontWeight: 800, fontSize: 14, textDecoration: "none" }}>
                Open Exam Room <ExternalLink size={16} />
              </a>
            </div>
            {!reg.active && <div style={{ marginTop: 12, fontSize: 13, color: t.red }}>This code has been switched off. Please contact Customer Care.</div>}
          </Card>

          <Card style={{ padding: "16px 18px", marginBottom: 14, display: "flex", gap: 12, alignItems: "flex-start", background: reg.paid ? t.emeraldSoft : t.bgAlt }}>
            {reg.paid ? <Unlock size={20} color={t.emerald} style={{ flexShrink: 0, marginTop: 2 }} /> : <Lock size={20} color={t.textMuted} style={{ flexShrink: 0, marginTop: 2 }} />}
            <div style={{ flex: 1, minWidth: 0, fontSize: 14, color: t.text, lineHeight: 1.55 }}>
              {reg.paid ? (
                <><strong>Full access.</strong> All {reg.all_exams || ""} exams are unlocked for you.</>
              ) : (
                <>
                  <strong>Free access:</strong> Days 1 to 3 ({reg.free_exams} exam{reg.free_exams === 1 ? "" : "s"}).
                  {" "}Subscribe ({PRICE_TEXT}) to unlock all {reg.all_exams} exams. Your Exam Room unlocks as soon as your payment is confirmed.
                  <div style={{ display: "flex", gap: 10, marginTop: 12, flexWrap: "wrap" }}>
                    <button onClick={() => go("subscribe")} className="press" style={{ display: "flex", alignItems: "center", gap: 6, padding: "10px 16px", borderRadius: 12, border: "none", background: t.navy, color: "#fff", fontWeight: 700, fontSize: 14, cursor: "pointer" }}>
                      <Crown size={16} /> Subscribe to unlock all
                    </button>
                    <button onClick={load} className="press" style={{ display: "flex", alignItems: "center", gap: 6, padding: "10px 14px", borderRadius: 12, border: `1px solid ${t.cardBorder}`, background: t.card, color: t.text, fontWeight: 600, fontSize: 13.5, cursor: "pointer" }}>
                      <RefreshCw size={14} /> I've paid: check again
                    </button>
                  </div>
                </>
              )}
            </div>
          </Card>

          <Card style={{ padding: "14px 18px", fontSize: 13.5, color: t.textMuted, lineHeight: 1.6 }}>
            Keep your code private: it is linked to your account and, on the Exam Room, to your face. You can always come back here to see it again.
          </Card>
        </>
      ) : (
        <>
          <Card style={{ padding: "16px 18px", marginBottom: 14 }}>
            <div style={{ fontSize: 15, fontWeight: 700, color: t.text, marginBottom: 10 }}>How it works</div>
            {steps.map((s, i) => (
              <div key={i} style={{ display: "flex", gap: 10, marginBottom: i < steps.length - 1 ? 8 : 0 }}>
                <div style={{ width: 22, height: 22, borderRadius: "50%", background: t.navy, color: "#fff", fontSize: 12, fontWeight: 800, display: "flex", alignItems: "center", justifyContent: "center", flexShrink: 0 }}>{i + 1}</div>
                <div style={{ fontSize: 14, color: t.text, lineHeight: 1.5 }}>{s}</div>
              </div>
            ))}
          </Card>

          <form onSubmit={register}>
            <Card style={{ padding: "18px 18px" }}>
              <div style={{ fontSize: 15, fontWeight: 700, color: t.text, marginBottom: 10 }}>1. Choose your programme</div>
              <div style={{ display: "grid", gridTemplateColumns: "repeat(auto-fill, minmax(200px, 1fr))", gap: 10, marginBottom: 18 }}>
                {PROGRAMMES.map(p => {
                  const on = programme === p.id;
                  return (
                    <button type="button" key={p.id} onClick={() => setProgramme(p.id)} aria-pressed={on} className="press"
                      style={{ display: "flex", alignItems: "center", gap: 10, padding: "12px 14px", borderRadius: 12, cursor: "pointer", textAlign: "left",
                        border: `2px solid ${on ? t.emerald : t.cardBorder}`, background: on ? t.emeraldSoft : t.card, color: t.text, fontSize: 14.5, fontWeight: on ? 800 : 600 }}>
                      <span style={{ fontSize: 22 }}>{p.icon}</span> {p.label}
                    </button>
                  );
                })}
              </div>

              <label htmlFor="exam-room-name" style={{ display: "block", fontSize: 15, fontWeight: 700, color: t.text, marginBottom: 8 }}>2. Your full name</label>
              <div style={{ position: "relative", marginBottom: 6 }}>
                <UserRound size={16} color={t.textFaint} style={{ position: "absolute", left: 14, top: "50%", transform: "translateY(-50%)" }} />
                <input id="exam-room-name" value={name} onChange={e => setName(e.target.value.slice(0, 80))} placeholder="e.g. Grace Ade" autoComplete="name" autoCapitalize="words" required
                  style={{ width: "100%", boxSizing: "border-box", padding: "12px 14px 12px 40px", borderRadius: 12, border: `1px solid ${t.cardBorder}`, background: t.card, color: t.text, fontSize: 15, outline: "none" }} />
              </div>
              <div style={{ fontSize: 12.5, color: t.textFaint, marginBottom: 14 }}>As it should appear on your results. You can only register once, so check it carefully.</div>

              {(error || loadError) && <div role="alert" style={{ fontSize: 13.5, color: t.red, marginBottom: 12 }}>{error || loadError}</div>}
              <button disabled={busy || name.trim().length < 3} className="press"
                style={{ width: "100%", display: "flex", alignItems: "center", justifyContent: "center", gap: 8, padding: "14px 16px", borderRadius: 12, border: "none", background: t.emerald, color: "#fff", fontWeight: 800, fontSize: 15, cursor: busy ? "default" : "pointer", opacity: busy || name.trim().length < 3 ? 0.6 : 1 }}>
                {busy ? "Getting your code…" : <>Get my access code <ArrowRight size={17} /></>}
              </button>
            </Card>
          </form>
        </>
      )}
    </div>
  );
}
