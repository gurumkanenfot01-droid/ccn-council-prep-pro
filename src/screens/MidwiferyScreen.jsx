import { useMemo } from "react";
import { Baby, GraduationCap, PlayCircle, Stethoscope, Microscope, Layers, ChevronRight } from "lucide-react";
import { Card, SectionHeader, useApp } from "../ui/kit.jsx";
import { QUESTION_BANK } from "../App.jsx";

// Midwifery section of the General Nursing & Midwifery app: everything
// midwifery in one place. Midwifery categories all start with "Midwifery · ".
export const MIDWIFERY_PREFIX = "Midwifery · ";

function Row({ icon: Icon, title, text, onClick, color }) {
  const { t } = useApp();
  return (
    <Card hover onClick={onClick} style={{ padding: "14px 16px", marginBottom: 10, display: "flex", alignItems: "center", gap: 14 }}>
      <div style={{ width: 42, height: 42, borderRadius: 12, background: `${color || t.navy}18`, display: "flex", alignItems: "center", justifyContent: "center", flexShrink: 0 }}>
        <Icon size={21} color={color || t.navy} />
      </div>
      <div style={{ flex: 1, minWidth: 0 }}>
        <div style={{ fontSize: 15.5, fontWeight: 800, color: t.text }}>{title}</div>
        <div style={{ fontSize: 13, color: t.textMuted, lineHeight: 1.4 }}>{text}</div>
      </div>
      <ChevronRight size={18} color={t.textFaint} />
    </Card>
  );
}

export default function MidwiferyScreen({ go, startQuiz }) {
  const { t } = useApp();
  const { all, cats } = useMemo(() => {
    const qs = QUESTION_BANK.filter(q => (q.category || "").startsWith(MIDWIFERY_PREFIX));
    const m = new Map();
    for (const q of qs) m.set(q.category, (m.get(q.category) || 0) + 1);
    return { all: qs, cats: [...m.entries()].sort((a, b) => a[0].localeCompare(b[0])) };
  }, []);

  return (
    <div className="fade-in">
      <SectionHeader icon={Baby} title="Midwifery Section" />
      <Card style={{ padding: "14px 18px", marginBottom: 18, background: "linear-gradient(135deg, #C2417A 0%, #8E2C5E 100%)", color: "#fff", border: "none" }}>
        <div style={{ fontSize: 14.5, lineHeight: 1.55 }}>
          Everything for midwifery in one place: lessons, questions by topic, OSCE stations and equipment — pregnancy, labour, the newborn, emergencies and family planning.
        </div>
      </Card>

      <Row icon={GraduationCap} title="Midwifery lessons" text="Anatomy, antenatal care, labour, puerperium, newborn, complications, emergencies, family planning, drugs, maternal nutrition, Labour Care Guide" color="#1FA866" onClick={() => go("learning", { module: "mid-core" })} />
      <Row icon={PlayCircle} title={`Practise all midwifery (${all.length})`} text="A 20-question mixed midwifery quiz" color="#C2417A"
        onClick={() => all.length ? startQuiz({ count: Math.min(20, all.length), category: "Midwifery (all topics)", idPool: all.map(q => q.id) }) : window.alert("Midwifery questions are being added. Please check back soon.")} />
      <Row icon={Stethoscope} title="Midwifery OSCE stations" text="Abdominal exam, delivery, partograph, resuscitation, PPH, breastfeeding, NASG, breech mechanism, Jadelle removal, newborn exam, family planning talk" color="#8E4BC2" onClick={() => go("osce")} />
      <Row icon={Microscope} title="Midwifery equipment (viva)" text="Pinard, delivery pack, vacuum extractor, bag and mask, IUD and more" color="#1479B8" onClick={() => go("viva")} />
      <Row icon={Layers} title="Midwifery topics" text="Drugs in midwifery and the numbers to know" color="#B8660B" onClick={() => go("topics")} />

      {cats.length > 0 && <>
        <div style={{ fontSize: 12.5, fontWeight: 800, color: t.textFaint, letterSpacing: 0.6, margin: "18px 2px 10px" }}>PRACTISE BY TOPIC</div>
        <div style={{ display: "grid", gridTemplateColumns: "repeat(auto-fill, minmax(220px, 1fr))", gap: 10 }}>
          {cats.map(([cat, n]) => (
            <Card key={cat} hover onClick={() => go("setup", { category: cat })} style={{ padding: "12px 14px" }}>
              <div style={{ fontSize: 14.5, fontWeight: 700, color: t.text }}>{cat.slice(MIDWIFERY_PREFIX.length)}</div>
              <div style={{ fontSize: 12.5, color: t.textFaint, marginTop: 2 }}>{n} questions</div>
            </Card>
          ))}
        </div>
      </>}
    </div>
  );
}
