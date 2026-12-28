import { useEffect, useMemo, useState } from "react";
import { Microscope, ChevronLeft, ChevronRight, ChevronDown, Search, Camera, BookOpen, MessageCircleQuestion, Megaphone } from "lucide-react";
import { Card, SectionHeader, useApp } from "../ui/kit.jsx";
import { OSCE_INSTRUMENTS } from "../data/osceInstruments.js";
import { OsceDiagram } from "../data/osceDiagrams.jsx";
import { PROGRAMME } from "../programmes.js";

// Programmes with their own equipment booklet show it instead of the ICU one.
const OWN_LOADERS = {
  // Anaesthesia shares photos and diagrams with the ICU booklet for the same equipment.
  anaes: () => Promise.all([import("../data/programmes/anaesPractical.js"), import("../data/vivaBooklet.js")])
    .then(([m, icu]) => ({ VIVA_ITEMS: m.anaesVivaWithIcuMedia(icu.VIVA_ITEMS), VIVA_ORAL: m.ANAES_VIVA_ORAL })),
  periop: () => import("../data/programmes/periopViva.js").then(m => ({ VIVA_ITEMS: m.PERIOP_VIVA_ITEMS, VIVA_ORAL: m.PERIOP_VIVA_ORAL })),
  gen: () => import("../data/programmes/genMidPractical.js").then(m => ({ VIVA_ITEMS: m.GEN_MID_VIVA, VIVA_ORAL: m.GEN_MID_ORAL })),
  mid: () => import("../data/programmes/genMidPractical.js").then(m => ({ VIVA_ITEMS: m.MID_VIVA, VIVA_ORAL: m.MID_ORAL })),
  onc: () => import("../data/programmes/oncPractical.js").then(m => ({ VIVA_ITEMS: m.ONC_VIVA, VIVA_ORAL: m.ONC_ORAL })),
};
const OWN = OWN_LOADERS[PROGRAMME.id];
const IS_OWN = !!OWN;
const OWN_TAB = PROGRAMME.id === "periop" ? "Surgical instruments" : PROGRAMME.id === "anaes" ? "Anaesthetic equipment" : PROGRAMME.id === "onc" ? "Oncology equipment" : "Equipment";

// The photo booklet (57 instruments, photos, diagrams, 10-point answers) is
// large, so it loads only when this screen opens.
let bookletCache = null;
export function loadVivaBooklet() { return loadBooklet(); }
function loadBooklet() {
  if (!bookletCache) bookletCache = (IS_OWN
    ? OWN()
    : import("../data/vivaBooklet.js")
  ).catch(e => { bookletCache = null; throw e; });
  return bookletCache;
}

const TEN_ORDER = [
  ["Definition", "Definition"], ["Purpose", "Purpose"], ["Indications", "Indications"], ["Parts", "Parts (major components)"],
  ["Principle", "Principle of operation"], ["Preparation", "Preparation and setup"], ["Application", "Application (use on the patient)"],
  ["Monitoring", "Monitoring and nursing responsibilities"],
];

function Tabs({ tab, setTab, counts }) {
  const { t } = useApp();
  const tabs = [["photos", Camera, `${IS_OWN ? OWN_TAB : "Photo booklet"}${counts.photos ? ` (${counts.photos})` : ""}`], ["oral", MessageCircleQuestion, `Oral questions${counts.oral ? ` (${counts.oral})` : ""}`]];
  if (!IS_OWN) tabs.push(["cards", BookOpen, `Diagram cards (${OSCE_INSTRUMENTS.length})`]);
  return (
    <div style={{ display: "flex", gap: 8, overflowX: "auto", marginBottom: 16, paddingBottom: 2 }}>
      {tabs.map(([id, Icon, label]) => (
        <button key={id} onClick={() => setTab(id)} className="press" aria-pressed={tab === id}
          style={{ flexShrink: 0, display: "flex", alignItems: "center", gap: 6, padding: "9px 14px", borderRadius: 999, cursor: "pointer", fontSize: 13.5, fontWeight: 700,
            border: `1px solid ${tab === id ? t.navy : t.cardBorder}`, background: tab === id ? t.navy : t.card, color: tab === id ? "#fff" : t.text }}>
          <Icon size={15} /> {label}
        </button>
      ))}
    </div>
  );
}

function List({ items, style }) {
  const { t } = useApp();
  return (
    <div style={{ display: "flex", flexDirection: "column", gap: 7, ...style }}>
      {items.map((x, i) => (
        <div key={i} style={{ display: "flex", gap: 10 }}>
          <div style={{ width: 6, height: 6, borderRadius: "50%", background: t.navy, marginTop: 9, flexShrink: 0 }} />
          <div style={{ fontSize: 15, color: t.text, lineHeight: 1.6, minWidth: 0 }}>{x}</div>
        </div>
      ))}
    </div>
  );
}

function Section({ title, children, defaultOpen = true }) {
  const { t } = useApp();
  const [open, setOpen] = useState(defaultOpen);
  return (
    <Card style={{ padding: 0, marginBottom: 12, overflow: "hidden" }}>
      <button onClick={() => setOpen(!open)} className="press" style={{ width: "100%", display: "flex", alignItems: "center", gap: 8, padding: "14px 16px", background: "none", border: "none", cursor: "pointer", textAlign: "left" }}>
        <span style={{ flex: 1, fontSize: 15.5, fontWeight: 800, color: t.navy }}>{title}</span>
        <ChevronDown size={17} color={t.textFaint} style={{ transform: open ? "rotate(180deg)" : "none", transition: "transform .2s" }} />
      </button>
      {open && <div style={{ padding: "0 16px 16px" }}>{children}</div>}
    </Card>
  );
}

function QA({ q, a }) {
  const { t } = useApp();
  const [open, setOpen] = useState(false);
  return (
    <div style={{ border: `1px solid ${t.cardBorder}`, borderRadius: 12, marginBottom: 8, overflow: "hidden" }}>
      <button onClick={() => setOpen(!open)} className="press" style={{ width: "100%", display: "flex", alignItems: "center", gap: 10, padding: "12px 14px", background: t.bgAlt, border: "none", cursor: "pointer", textAlign: "left", color: t.text, fontSize: 15, fontWeight: 700, lineHeight: 1.45 }}>
        <span style={{ flex: 1, minWidth: 0 }}>{q}</span>
        <ChevronDown size={16} color={t.textFaint} style={{ flexShrink: 0, transform: open ? "rotate(180deg)" : "none", transition: "transform .2s" }} />
      </button>
      {open && <div style={{ padding: "12px 14px 14px", fontSize: 15, lineHeight: 1.65, color: t.text, background: t.emeraldSoft }}>{a}</div>}
    </div>
  );
}

function Picture({ src, alt }) {
  const { t } = useApp();
  return (
    <a href={src} target="_blank" rel="noreferrer" style={{ display: "block", borderRadius: 12, overflow: "hidden", border: `1px solid ${t.cardBorder}`, background: "#fff" }}>
      <img src={src} alt={alt} loading="lazy" style={{ display: "block", width: "100%", height: "auto" }} />
    </a>
  );
}

function BookletDetail({ item, items, onOpen, onBack }) {
  const { t } = useApp();
  const i = items.indexOf(item);
  const prev = items[i - 1], next = items[i + 1];
  useEffect(() => { window.scrollTo?.(0, 0); }, [item]);
  const ten = item.ten || {};
  return (
    <div className="fade-in" style={{ maxWidth: 760 }}>
      <button onClick={onBack} className="press" style={{ display: "flex", alignItems: "center", gap: 6, background: "none", border: "none", cursor: "pointer", color: t.navy, fontWeight: 700, fontSize: 13.5, marginBottom: 14, padding: 0 }}>
        <ChevronLeft size={16} /> All instruments
      </button>
      <div style={{ fontSize: 12, fontWeight: 800, color: t.navy, letterSpacing: 0.5, marginBottom: 4 }}>{item.num}. {item.category.toUpperCase()}</div>
      <div style={{ fontSize: 23, fontWeight: 800, color: t.text, lineHeight: 1.25, letterSpacing: -0.3, marginBottom: 14 }}>{item.name}</div>

      {item.sayFirst && (
        <div style={{ display: "flex", gap: 10, background: t.navy, color: "#fff", borderRadius: 14, padding: "14px 16px", marginBottom: 14 }}>
          <Megaphone size={18} color="#FFD166" style={{ flexShrink: 0, marginTop: 2 }} />
          <div style={{ fontSize: 15, lineHeight: 1.6 }}><strong style={{ color: "#FFD166" }}>Say first: </strong>{item.sayFirst}</div>
        </div>
      )}

      {item.photos.length > 0 && (
        <Section title={`Your photos (${item.photos.length})`}>
          <div style={{ display: "grid", gridTemplateColumns: "repeat(auto-fill, minmax(260px, 1fr))", gap: 14 }}>
            {item.photos.map((p, k) => (
              <div key={k}>
                <Picture src={p.src} alt={`${item.name} photo ${k + 1}`} />
                {p.labels.length > 0 && (
                  <ol style={{ margin: "10px 0 0", paddingLeft: 0, listStyle: "none", display: "flex", flexDirection: "column", gap: 5 }}>
                    {p.labels.map((l, j) => (
                      <li key={j} style={{ display: "flex", gap: 8, fontSize: 14.5, color: t.text, lineHeight: 1.45 }}>
                        <span style={{ flexShrink: 0, width: 22, height: 22, borderRadius: "50%", background: "#D62828", color: "#fff", fontSize: 12, fontWeight: 800, display: "flex", alignItems: "center", justifyContent: "center" }}>{j + 1}</span>
                        <span style={{ minWidth: 0 }}>{l}</span>
                      </li>
                    ))}
                  </ol>
                )}
              </div>
            ))}
          </div>
        </Section>
      )}

      {(item.drawing || item.diagrams.length > 0) && (
        <Section title="Labelled diagrams">
          <div style={{ display: "flex", flexDirection: "column", gap: 12 }}>
            {item.drawing && <Picture src={item.drawing} alt={`${item.name} labelled drawing`} />}
            {item.diagrams.map((d, k) => <Picture key={k} src={d} alt={`${item.name} diagram ${k + 1}`} />)}
          </div>
        </Section>
      )}

      {(item.description || item.uses.length > 0) && (
        <Section title="Quick answer">
          {item.description && <><div style={{ fontSize: 13, fontWeight: 800, color: t.textMuted, marginBottom: 4 }}>DESCRIPTION</div><div style={{ fontSize: 15, color: t.text, lineHeight: 1.65, marginBottom: 14 }}>{item.description}</div></>}
          {[["USES / FUNCTIONS", item.uses], ["HOW TO USE / CHECK", item.howTo], ["NURSING RESPONSIBILITIES & DANGERS", item.nursing]].map(([h, xs]) => xs.length > 0 && (
            <div key={h} style={{ marginBottom: 14 }}>
              <div style={{ fontSize: 13, fontWeight: 800, color: t.textMuted, marginBottom: 6 }}>{h}</div>
              <List items={xs} />
            </div>
          ))}
        </Section>
      )}

      {Object.keys(ten).length > 0 && (
        <Section title="Full answer: the 10 points" defaultOpen={!item.description}>
          <div style={{ fontSize: 13.5, color: t.textMuted, marginBottom: 12 }}>Say points 1–4 first; the examiner usually then asks you to demonstrate.</div>
          {ten.Identification && <TenPoint n={1} label="Identification">{ten.Identification}</TenPoint>}
          {TEN_ORDER.map(([k, label], j) => ten[k] && (
            <TenPoint key={k} n={j + 2} label={label}>{Array.isArray(ten[k]) ? <List items={ten[k]} /> : ten[k]}</TenPoint>
          ))}
          {(item.complications.length > 0 || item.precautions.length > 0) && (
            <TenPoint n={10} label="Complications and precautions">
              {item.complications.length > 0 && <><div style={{ fontSize: 13, fontWeight: 800, color: t.red, margin: "2px 0 6px" }}>Complications</div><List items={item.complications} style={{ marginBottom: 10 }} /></>}
              {item.precautions.length > 0 && <><div style={{ fontSize: 13, fontWeight: 800, color: t.emerald, margin: "2px 0 6px" }}>Precautions</div><List items={item.precautions} /></>}
            </TenPoint>
          )}
        </Section>
      )}

      {item.qa.length > 0 && (
        <Section title={`Possible viva questions (${item.qa.length})`}>
          {item.qa.map(([q, a], k) => <QA key={k} q={q} a={a} />)}
        </Section>
      )}

      <div style={{ display: "flex", gap: 10, marginTop: 6, flexWrap: "wrap" }}>
        {prev && <Card hover onClick={() => onOpen(prev)} style={{ flex: "1 1 200px", padding: "12px 14px", minWidth: 0 }}>
          <div style={{ fontSize: 12, color: t.textFaint, display: "flex", alignItems: "center", gap: 4 }}><ChevronLeft size={13} />Previous</div>
          <div style={{ fontSize: 14, fontWeight: 700, color: t.text, marginTop: 2 }}>{prev.name}</div>
        </Card>}
        {next && <Card hover onClick={() => onOpen(next)} style={{ flex: "1 1 200px", padding: "12px 14px", minWidth: 0, textAlign: "right" }}>
          <div style={{ fontSize: 12, color: t.textFaint, display: "flex", alignItems: "center", gap: 4, justifyContent: "flex-end" }}>Next<ChevronRight size={13} /></div>
          <div style={{ fontSize: 14, fontWeight: 700, color: t.text, marginTop: 2 }}>{next.name}</div>
        </Card>}
      </div>
    </div>
  );
}

function TenPoint({ n, label, children }) {
  const { t } = useApp();
  return (
    <div style={{ display: "flex", gap: 12, padding: "10px 0", borderTop: n > 1 ? `1px solid ${t.cardBorder}` : "none" }}>
      <div style={{ flexShrink: 0, width: 28, height: 28, borderRadius: "50%", background: t.navy, color: "#fff", fontSize: 13, fontWeight: 800, display: "flex", alignItems: "center", justifyContent: "center" }}>{n}</div>
      <div style={{ minWidth: 0, flex: 1 }}>
        <div style={{ fontSize: 15, fontWeight: 800, color: t.text, marginBottom: 4 }}>{label}</div>
        <div style={{ fontSize: 15, color: t.text, lineHeight: 1.6 }}>{children}</div>
      </div>
    </div>
  );
}

function BookletGrid({ items, onOpen }) {
  const { t } = useApp();
  const [q, setQ] = useState("");
  const shown = useMemo(() => {
    const s = q.trim().toLowerCase();
    return s ? items.filter(it => (it.name + " " + it.category + " " + (it.ten?.Definition || "")).toLowerCase().includes(s)) : items;
  }, [q, items]);
  const groups = useMemo(() => {
    const m = new Map();
    for (const it of shown) { if (!m.has(it.category)) m.set(it.category, []); m.get(it.category).push(it); }
    return [...m.entries()];
  }, [shown]);
  return (
    <>
      <Card style={{ padding: "14px 16px", marginBottom: 14, background: t.navySoft, border: `1px solid ${t.navy}22` }}>
        <div style={{ fontSize: 14, color: t.text, lineHeight: 1.55 }}>
          <strong>When handed an instrument, answer in this order:</strong> 1) name it · 2) describe it and its parts · 3) uses · 4) how to use or check it · 5) nursing care and dangers.
        </div>
      </Card>
      <div style={{ position: "relative", marginBottom: 16 }}>
        <Search size={16} color={t.textFaint} style={{ position: "absolute", left: 14, top: "50%", transform: "translateY(-50%)" }} />
        <input value={q} onChange={e => setQ(e.target.value)} placeholder="Search instruments" aria-label="Search instruments"
          style={{ width: "100%", boxSizing: "border-box", padding: "12px 14px 12px 40px", borderRadius: 12, border: `1px solid ${t.cardBorder}`, background: t.card, color: t.text, fontSize: 15, outline: "none" }} />
      </div>
      {groups.map(([cat, list]) => (
        <div key={cat} style={{ marginBottom: 20 }}>
          <div style={{ fontSize: 12.5, fontWeight: 800, color: t.textFaint, letterSpacing: 0.6, margin: "0 2px 10px" }}>{cat.toUpperCase()} · {list.length}</div>
          <div style={{ display: "grid", gridTemplateColumns: "repeat(auto-fill, minmax(150px, 1fr))", gap: 12 }}>
            {list.map(it => {
              const thumb = it.photos[0]?.src || it.drawing || it.diagrams[0];
              return (
                <Card key={it.slug} hover onClick={() => onOpen(it)} style={{ padding: 0, overflow: "hidden" }}>
                  <div style={{ aspectRatio: "4 / 3", background: "#fff", borderBottom: `1px solid ${t.cardBorder}` }}>
                    {thumb ? <img src={thumb} alt="" loading="lazy" style={{ width: "100%", height: "100%", objectFit: "cover", display: "block" }} />
                      : <div style={{ width: "100%", height: "100%", display: "flex", alignItems: "center", justifyContent: "center", fontSize: 40, background: t.navySoft }}>{it.icon || "🔧"}</div>}
                  </div>
                  <div style={{ padding: "10px 12px 12px" }}>
                    <div style={{ fontSize: 11.5, fontWeight: 800, color: t.navy, marginBottom: 3 }}>No. {it.num}</div>
                    <div style={{ fontSize: 14, fontWeight: 700, color: t.text, lineHeight: 1.3 }}>{it.name}</div>
                  </div>
                </Card>
              );
            })}
          </div>
        </div>
      ))}
      {shown.length === 0 && <Card style={{ padding: 18, color: t.textMuted, fontSize: 14 }}>No instrument matches your search.</Card>}
    </>
  );
}

function OralQuestions({ sets }) {
  const { t } = useApp();
  return (
    <>
      <Card style={{ padding: "14px 16px", marginBottom: 14, background: t.navySoft, border: `1px solid ${t.navy}22` }}>
        <div style={{ fontSize: 14, color: t.text, lineHeight: 1.55 }}>
          <strong>Use a structure:</strong> define it, give causes or types, signs, investigations, then management ("My immediate priority is Airway, Breathing, Circulation…"), complications and health education.
        </div>
      </Card>
      {sets.map(s => (
        <Section key={s.title} title={`${s.title} (${s.qa.length})`} defaultOpen={false}>
          {s.qa.map(([q, a], k) => <QA key={k} q={q} a={a} />)}
        </Section>
      ))}
    </>
  );
}

function CardsGrid({ onSelect }) {
  const { t } = useApp();
  return (
    <div style={{ display: "grid", gridTemplateColumns: "repeat(auto-fill, minmax(160px, 1fr))", gap: 14 }}>
      {OSCE_INSTRUMENTS.map(inst => (
        <Card key={inst.slug} hover onClick={() => onSelect(inst)} style={{ padding: 14 }}>
          <div style={{ background: t.bgAlt, borderRadius: 10, padding: 8, marginBottom: 10, border: `1px solid ${t.cardBorder}` }}>
            <OsceDiagram id={inst.diagramId} theme={t} />
          </div>
          <div style={{ fontSize: 11, fontWeight: 700, color: t.navy, textTransform: "uppercase", letterSpacing: 0.4, marginBottom: 3 }}>{inst.category}</div>
          <div style={{ fontSize: 14, fontWeight: 700, color: t.text, lineHeight: 1.3 }}>{inst.name}</div>
        </Card>
      ))}
    </div>
  );
}

function CardDetail({ inst, onBack }) {
  const { t } = useApp();
  return (
    <div className="fade-in" style={{ maxWidth: 760 }}>
      <button onClick={onBack} className="press" style={{ display: "flex", alignItems: "center", gap: 6, background: "none", border: "none", cursor: "pointer", color: t.navy, fontWeight: 700, fontSize: 13.5, marginBottom: 14, padding: 0 }}>
        <ChevronLeft size={16} /> All diagram cards
      </button>
      <div style={{ fontSize: 12, fontWeight: 800, color: t.navy, letterSpacing: 0.5, marginBottom: 4 }}>{inst.category.toUpperCase()}</div>
      <div style={{ fontSize: 23, fontWeight: 800, color: t.text, marginBottom: 16 }}>{inst.name}</div>
      <Card style={{ padding: 18, marginBottom: 14, textAlign: "center" }}><OsceDiagram id={inst.diagramId} theme={t} /></Card>
      <Section title="Function"><div style={{ fontSize: 15, color: t.text, lineHeight: 1.6 }}>{inst.function}</div></Section>
      <Section title="Key parts">
        {inst.parts.map((p, i) => (
          <div key={i} style={{ padding: "8px 0", borderTop: i > 0 ? `1px solid ${t.cardBorder}` : "none" }}>
            <div style={{ fontSize: 15, fontWeight: 700, color: t.text }}>{p.label}</div>
            <div style={{ fontSize: 14.5, color: t.textMuted, lineHeight: 1.5 }}>{p.description}</div>
          </div>
        ))}
      </Section>
      <Section title="Viva-ready facts"><List items={inst.keyFacts} /></Section>
    </div>
  );
}

export default function VivaScreen() {
  const { t } = useApp();
  const [tab, setTab] = useState("photos");
  const [data, setData] = useState(null);
  const [failed, setFailed] = useState(false);
  const [item, setItem] = useState(null);
  const [card, setCard] = useState(null);

  useEffect(() => {
    if (failed) return undefined;
    let alive = true;
    loadBooklet().then(m => { if (alive) setData({ items: m.VIVA_ITEMS, oral: m.VIVA_ORAL }); }).catch(() => { if (alive) setFailed(true); });
    return () => { alive = false; };
  }, [failed]);

  if (item && data) return <BookletDetail item={item} items={data.items} onOpen={setItem} onBack={() => setItem(null)} />;
  if (card) return <CardDetail inst={card} onBack={() => setCard(null)} />;

  const oralCount = data ? data.oral.reduce((n, s) => n + s.qa.length, 0) : 0;
  return (
    <div className="fade-in">
      <SectionHeader icon={Microscope} title="Viva / Instruments" />
      <Tabs tab={tab} setTab={setTab} counts={{ photos: data?.items.length, oral: oralCount }} />
      {tab === "cards" ? <CardsGrid onSelect={setCard} />
        : !data ? (
          <Card style={{ padding: 20, fontSize: 14, color: t.textMuted }}>
            {failed ? <>Could not load the booklet. <button onClick={() => setFailed(false)} style={{ background: "none", border: "none", color: t.navy, fontWeight: 700, cursor: "pointer", padding: 0 }}>Try again</button></> : "Loading the viva booklet…"}
          </Card>
        ) : tab === "oral" ? <OralQuestions sets={data.oral} />
        : <BookletGrid items={data.items} onOpen={setItem} />}
    </div>
  );
}
