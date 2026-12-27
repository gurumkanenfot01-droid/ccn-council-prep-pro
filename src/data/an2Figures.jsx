// Drawn illustrations for the Anaesthesia Nursing Illustrated II lessons.
// Text wraps automatically so nothing is cut off at phone width.

const BLUE = "#4A9CD6", RED = "#D9534F", GOLD = "#D9A21B", GREEN = "#2FB673", ORANGE = "#E07B39", PURPLE = "#9B3B8E", GREY = "#6B7A8C", TEAL = "#1C93A8";
const svgProps = (h, label) => ({ viewBox: `0 0 360 ${h}`, width: "100%", role: "img", "aria-label": label, style: { display: "block", maxWidth: 520, margin: "0 auto", fontFamily: "inherit" } });

function T({ x, y, children, anchor = "middle", size = 14, weight = 600, fill = "currentColor" }) {
  return <text x={x} y={y} textAnchor={anchor} fontSize={size} fontWeight={weight} fill={fill}>{children}</text>;
}
function wrap(text, max) {
  const out = []; let line = "";
  String(text).split(" ").forEach(w => {
    if ((line + " " + w).trim().length > max) { if (line) out.push(line); line = w; } else line = (line + " " + w).trim();
  });
  if (line) out.push(line);
  return out;
}
const Arrow = ({ id }) => (
  <defs><marker id={id} viewBox="0 0 10 10" refX="8" refY="5" markerWidth="6" markerHeight="6" orient="auto"><path d="M0 0 L10 5 L0 10 z" fill="currentColor" /></marker></defs>
);

function Cards({ items, label, arrows, solid }) {
  let y = 0; const parts = [];
  items.forEach(([title, body, c], i) => {
    const lines = wrap(body, 52);
    const h = 30 + lines.length * 16 + 8;
    parts.push(
      <g key={i}>
        <rect x={0} y={y} width={360} height={h} rx={10} fill={c} opacity={solid ? 1 : 0.15} stroke={c} strokeWidth="2" />
        <T x={12} y={y + 21} anchor="start" size={13.5} weight={900} fill={solid ? "#fff" : c}>{title}</T>
        {lines.map((ln, k) => <T key={k} x={12} y={y + 40 + k * 16} anchor="start" size={12} weight={solid ? 600 : 500} fill={solid ? "#fff" : "currentColor"}>{ln}</T>)}
        {arrows && i < items.length - 1 && <line x1={180} y1={y + h} x2={180} y2={y + h + 12} stroke="currentColor" strokeWidth="2" markerEnd={`url(#${arrows})`} />}
      </g>
    );
    y += h + (arrows ? 16 : 8);
  });
  return <svg {...svgProps(y, label)}>{arrows && <Arrow id={arrows} />}{parts}</svg>;
}

function Compare({ label, cols }) {
  const rows = Math.max(...cols.map(c => c[2].length));
  const lines = cols.map(c => c[2].map(t => wrap(t, 24)));
  const rowH = [...Array(rows)].map((_, r) => Math.max(...lines.map(l => (l[r] || [""]).length)) * 14 + 8);
  const H = 40 + rowH.reduce((a, b) => a + b, 0) + 8;
  return (
    <svg {...svgProps(H, label)}>
      {cols.map(([t, c], i) => {
        let y = 40;
        return (
          <g key={t}>
            <rect x={i * 184} y={0} width={176} height={H} rx={12} fill={c} opacity="0.13" stroke={c} strokeWidth="2" />
            <T x={i * 184 + 88} y={25} size={14} weight={900} fill={c}>{t}</T>
            {lines[i].map((ls, r) => { const yy = y; y += rowH[r]; return ls.map((l, k) => <T key={r + "-" + k} x={i * 184 + 10} y={yy + 12 + k * 14} anchor="start" size={11.5} weight={600}>{l}</T>); })}
          </g>
        );
      })}
    </svg>
  );
}

function GasLaws() {
  return <Cards label="Gas laws used in anaesthesia" items={[
    ["Boyle's law", "At constant temperature, pressure × volume is constant. Explains how a full oxygen cylinder gauge falls as gas is used.", BLUE],
    ["Charles' law", "At constant pressure, volume rises with temperature.", ORANGE],
    ["Gay-Lussac's law", "At constant volume, pressure rises with temperature: cylinders must be kept away from heat.", RED],
    ["Dalton's law", "Total pressure of a gas mixture is the sum of each gas's partial pressure.", GREEN],
    ["Henry's law", "The amount of gas dissolved in a liquid is proportional to its partial pressure: the basis of uptake of anaesthetic agents.", PURPLE],
  ]} />;
}

function Cylinders() {
  const r = [["Oxygen", "White shoulder, black body (new: white)", "137 bar, gas", "#e8e8e8", "#222"], ["Nitrous oxide", "Blue", "44 bar, liquid", "#2b5fb5", "#fff"], ["Medical air", "Black and white shoulder, grey body", "137 bar, gas", "#777", "#fff"], ["Entonox (50:50 O₂/N₂O)", "Blue and white shoulder", "137 bar, gas", "#2b5fb5", "#fff"], ["Carbon dioxide", "Grey", "50 bar, liquid", "#9aa3ad", "#111"]];
  return (
    <svg {...svgProps(r.length * 48 + 30, "Medical gas cylinder colours and pressures")}>
      {r.map(([g, c, p, f, t], i) => (
        <g key={g}>
          <rect x={0} y={i * 48} width={34} height={40} rx={10} fill={f} stroke="currentColor" strokeOpacity="0.4" />
          <rect x={6} y={i * 48 - 4} width={22} height={8} rx={2} fill={i === 0 ? "#fff" : i === 2 || i === 3 ? "#fff" : f} stroke="currentColor" strokeOpacity="0.4" />
          <T x={46} y={i * 48 + 15} anchor="start" size={12.5} weight={900}>{g}</T>
          <T x={46} y={i * 48 + 32} anchor="start" size={11}>{c} · {p}</T>
        </g>
      ))}
      <T x={0} y={r.length * 48 + 18} anchor="start" size={11} weight={700}>Always read the label; colours vary between countries.</T>
    </svg>
  );
}

function FluidsCompare() {
  return <Compare label="Crystalloids vs colloids" cols={[
    ["Crystalloids", BLUE, ["Small molecules; leave the vessels quickly", "0.9% saline, Hartmann's (Ringer's lactate), 5% dextrose", "Cheap, used for maintenance and replacement", "Give about 3 times the blood lost", "Too much saline: hyperchloraemic acidosis"]],
    ["Colloids and blood", RED, ["Large molecules; stay in the vessels longer", "Gelatins (Haemaccel, Gelofusine), albumin, blood", "Used for volume expansion", "Risk of allergy; starches avoided", "Blood when Hb low or major bleeding"]],
  ]} />;
}

function Transfusion() {
  return <Cards arrows="antr" label="Safe blood transfusion in theatre" items={[
    ["Check", "Two people check patient identity against the blood bag and form: name, number, blood group, expiry, unit number.", BLUE],
    ["Start", "Baseline observations; use a blood giving set with a filter and a blood warmer for rapid transfusion.", GREEN],
    ["Watch", "Observe closely in the first 15 minutes; under anaesthesia signs may be only low BP, high heart rate, rash or bleeding.", GOLD],
    ["Reaction", "Stop the transfusion, keep the line open with saline, inform the anaesthetist, treat, send bag and samples to the lab.", RED],
    ["Massive transfusion", "Give red cells, plasma and platelets in ratio; watch calcium, potassium, temperature and clotting.", PURPLE],
  ]} />;
}

function ObstetricAnaes() {
  return <Cards label="Why the pregnant woman is different" items={[
    ["Airway", "Swollen airway and big breasts make intubation harder; failed intubation is more common.", RED],
    ["Stomach", "Slow emptying and a weak sphincter raise aspiration risk: antacid, RSI with cricoid pressure.", ORANGE],
    ["Breathing", "Less oxygen reserve (low FRC) and higher oxygen use: she desaturates fast; pre-oxygenate well.", BLUE],
    ["Circulation", "Aortocaval compression when supine: always use left uterine displacement (15° tilt).", PURPLE],
    ["Regional first", "Spinal is preferred for caesarean: mother awake, less airway risk, less drug to the baby.", GREEN],
  ]} />;
}

function PaedAirway() {
  return <Compare label="The child's airway compared with the adult's" cols={[
    ["Child", ORANGE, ["Large head and occiput: neck flexes", "Large tongue, floppy epiglottis", "Larynx high and anterior (C3–4)", "Narrowest point: cricoid ring (young child)", "Nose breathers in infancy", "Small oxygen reserve: desaturate fast"]],
    ["Adult", BLUE, ["Head in proportion; sniffing position", "Tongue in proportion", "Larynx lower (C5–6)", "Narrowest point: vocal cords", "Breathe through nose or mouth", "Larger oxygen reserve"]],
  ]} />;
}

function PaedFormulas() {
  return <Cards label="Useful paediatric formulas (over 1 year)" items={[
    ["Weight (kg)", "(Age + 4) × 2, for children aged 1–10 years.", BLUE],
    ["Tube size (mm ID)", "Age ÷ 4 + 4 for uncuffed; age ÷ 4 + 3.5 for cuffed tubes.", GREEN],
    ["Tube length (oral, cm)", "Age ÷ 2 + 12.", GOLD],
    ["Maintenance fluid (4-2-1)", "4 ml/kg/h for the first 10 kg, 2 ml/kg/h for the next 10 kg, 1 ml/kg/h for each kg above 20.", PURPLE],
    ["Fasting", "Clear fluids 1 hour (current guidance), breast milk 4 hours, formula and food 6 hours.", ORANGE],
  ]} />;
}

function PonvRisk() {
  return <Cards label="Post-operative nausea and vomiting (PONV)" items={[
    ["Risk factors (Apfel)", "Female, non-smoker, history of PONV or motion sickness, post-operative opioids.", ORANGE],
    ["Surgery and anaesthesia", "Volatile agents and nitrous oxide, long operations, laparoscopy, ENT, squint and gynaecological surgery.", GOLD],
    ["Prevent", "Reduce risk (TIVA with propofol, regional techniques, hydration) and give antiemetics according to risk.", GREEN],
    ["Drugs", "Ondansetron, dexamethasone, cyclizine, droperidol, metoclopramide; use a different class for rescue.", BLUE],
  ]} />;
}

function PacuDischarge() {
  return <Cards label="Criteria for discharge from the recovery room" items={[
    ["Airway and breathing", "Awake or easily roused, protecting the airway, adequate breathing, SpO₂ at the agreed level.", BLUE],
    ["Circulation", "Stable pulse and BP close to pre-operative values; no active bleeding.", RED],
    ["Comfort", "Pain and nausea controlled; temperature above 36 °C.", GREEN],
    ["Checks", "Drains, catheter and wound checked; prescriptions and handover complete; Aldrete score of 9 or more.", PURPLE],
  ]} />;
}

function SedationLevels() {
  return <Cards arrows="ansd" label="The sedation continuum" items={[
    ["Minimal (anxiolysis)", "Responds normally to speech; airway and breathing unaffected.", GREEN],
    ["Moderate (conscious sedation)", "Responds purposefully to speech or light touch; airway usually maintained.", GOLD],
    ["Deep sedation", "Responds only to repeated or painful stimuli; may need airway support.", ORANGE],
    ["General anaesthesia", "Not rousable even to pain; airway and breathing often need support.", RED],
  ]} />;
}

export const AN2_FIGURES = { gasLaws: GasLaws, gasCylinders: Cylinders, fluidsCompare: FluidsCompare, theatreTransfusion: Transfusion, obstetricAnaes: ObstetricAnaes, paedAirway: PaedAirway, paedFormulas: PaedFormulas, ponvRisk: PonvRisk, pacuDischarge: PacuDischarge, sedationLevels: SedationLevels };
