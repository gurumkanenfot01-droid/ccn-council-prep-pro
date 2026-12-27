// Drawn illustrations for the Pharmacology (GNS 125–223) lessons.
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

function Cards({ items, label, arrows }) {
  let y = 0; const parts = [];
  items.forEach(([title, body, c], i) => {
    const lines = wrap(body, 52);
    const h = 30 + lines.length * 16 + 8;
    parts.push(
      <g key={i}>
        <rect x={0} y={y} width={360} height={h} rx={10} fill={c} opacity="0.15" stroke={c} strokeWidth="2" />
        <T x={12} y={y + 21} anchor="start" size={13.5} weight={900} fill={c}>{title}</T>
        {lines.map((ln, k) => <T key={k} x={12} y={y + 40 + k * 16} anchor="start" size={12} weight={500}>{ln}</T>)}
        {arrows && i < items.length - 1 && <line x1={180} y1={y + h} x2={180} y2={y + h + 12} stroke="currentColor" strokeWidth="2" markerEnd={`url(#${arrows})`} />}
      </g>
    );
    y += h + (arrows ? 16 : 8);
  });
  return <svg {...svgProps(y, label)}>{arrows && <Arrow id={arrows} />}{parts}</svg>;
}

// ADME.
function Adme() {
  return <Cards arrows="adme" label="Pharmacokinetics: absorption, distribution, metabolism, excretion" items={[
    ["A · Absorption", "Drug moves from the site of giving into the blood. IV = 100% at once; oral is slower and reduced by food, vomiting and first-pass metabolism in the liver.", BLUE],
    ["D · Distribution", "Blood carries the drug to the tissues. Many drugs bind to albumin; low albumin means more free (active) drug.", TEAL],
    ["M · Metabolism", "Mainly in the liver, which changes drugs into forms that can be removed. Liver disease = drugs build up.", PURPLE],
    ["E · Excretion", "Mainly by the kidneys in urine (also bile, lungs, breast milk). Kidney failure = drugs such as gentamicin and digoxin accumulate.", GREEN],
  ]} />;
}

// Half-life curve.
function HalfLife() {
  const pts = [100, 50, 25, 12.5, 6.25, 3.1];
  const X = i => 40 + i * 58, Y = v => 180 - v * 1.5;
  return (
    <svg {...svgProps(240, "Drug level halving with each half-life")}>
      <line x1={40} y1={30} x2={40} y2={182} stroke="currentColor" strokeWidth="1.5" />
      <line x1={40} y1={182} x2={340} y2={182} stroke="currentColor" strokeWidth="1.5" />
      <polyline points={pts.map((v, i) => `${X(i)},${Y(v)}`).join(" ")} fill="none" stroke={BLUE} strokeWidth="3" />
      {pts.map((v, i) => (
        <g key={i}>
          <circle cx={X(i)} cy={Y(v)} r={5} fill={BLUE} />
          <T x={X(i) + (i ? 0 : 18)} y={Y(v) - 10} size={11.5} weight={800}>{v}%</T>
          <T x={X(i)} y={200} size={11.5} weight={700}>{i}</T>
        </g>
      ))}
      <T x={190} y={218} size={12} weight={800}>Number of half-lives</T>
      <T x={190} y={236} size={11} weight={600}>After 4–5 half-lives the drug is almost gone (or at steady state).</T>
    </svg>
  );
}

// Therapeutic window.
function TherapeuticWindow() {
  return (
    <svg {...svgProps(220, "The therapeutic window between too little and toxic drug levels")}>
      <rect x={0} y={10} width={360} height={52} rx={8} fill={RED} opacity="0.85" />
      <T x={180} y={42} size={13.5} weight={900} fill="#fff">TOXIC: side effects and poisoning</T>
      <rect x={0} y={66} width={360} height={52} rx={8} fill={GREEN} opacity="0.9" />
      <T x={180} y={98} size={13.5} weight={900} fill="#fff">THERAPEUTIC: the drug works safely</T>
      <rect x={0} y={122} width={360} height={52} rx={8} fill={GREY} opacity="0.8" />
      <T x={180} y={154} size={13.5} weight={900} fill="#fff">SUB-THERAPEUTIC: too little to work</T>
      <T x={0} y={196} anchor="start" size={11.5} weight={800}>Narrow window, monitor levels: digoxin, lithium,</T>
      <T x={0} y={212} anchor="start" size={11.5} weight={800}>phenytoin, gentamicin, theophylline, warfarin (INR).</T>
    </svg>
  );
}

// Calculation formulas.
function CalcFormulas() {
  return <Cards label="Key drug calculation formulas" items={[
    ["Tablets or liquids", "Dose to give = (what you want ÷ what you have) × volume it comes in. Example: 500 mg wanted, 250 mg in 5 ml → 500 ÷ 250 × 5 = 10 ml.", BLUE],
    ["Drip rate (drops/min)", "Volume (ml) × drop factor ÷ time (minutes). Example: 1,000 ml over 8 h with 20 drops/ml → 1,000 × 20 ÷ 480 ≈ 42 drops/min.", ORANGE],
    ["Infusion pump (ml/hour)", "Volume (ml) ÷ time (hours). Example: 500 ml over 4 h = 125 ml/h.", GREEN],
    ["Weight-based dose", "Dose = mg/kg × weight (kg). Example: 15 mg/kg paracetamol for 12 kg = 180 mg.", PURPLE],
    ["Conversions", "1 g = 1,000 mg · 1 mg = 1,000 micrograms · 1 L = 1,000 ml. Write \"micrograms\" in full, never \"µg\" or \"mcg\" in handwriting.", GOLD],
  ]} />;
}

// Rights of administration.
function NineRights() {
  const r = ["Right patient", "Right drug", "Right dose", "Right route", "Right time", "Right record", "Right reason", "Right response", "Right to refuse"];
  return (
    <svg {...svgProps(170, "The rights of medication administration")}>
      {r.map((t, i) => {
        const x = (i % 3) * 122, y = Math.floor(i / 3) * 56;
        return (
          <g key={t}>
            <rect x={x} y={y} width={116} height={48} rx={10} fill={[BLUE, GREEN, ORANGE, PURPLE, TEAL, GOLD, RED, GREY, BLUE][i]} />
            <T x={x + 58} y={y + 20} size={15} weight={900} fill="#fff">✓ {i + 1}</T>
            <T x={x + 58} y={y + 38} size={11} weight={800} fill="#fff">{t}</T>
          </g>
        );
      })}
    </svg>
  );
}

// Routes and speed of onset.
function RoutesOnset() {
  const r = [["Intravenous (IV)", "seconds", 330, RED], ["Inhaled / sublingual", "1–5 minutes", 280, ORANGE], ["Intramuscular (IM)", "10–30 minutes", 220, GOLD], ["Subcutaneous (SC)", "15–30 minutes", 200, TEAL], ["Oral", "30–60 minutes", 150, BLUE], ["Skin patch", "hours", 110, PURPLE]];
  return (
    <svg {...svgProps(r.length * 46 + 4, "How fast drugs act by different routes")}>
      {r.map(([a, b, w, c], i) => (
        <g key={a}>
          <rect x={0} y={i * 46} width={w} height={36} rx={8} fill={c} />
          <T x={10} y={i * 46 + 23} anchor="start" size={12.5} weight={900} fill="#fff">{a}</T>
          <T x={w + 8} y={i * 46 + 23} anchor="start" size={11.5} weight={700}>{w < 300 ? b : ""}</T>
          {w >= 300 && <T x={w - 8} y={i * 46 + 23} anchor="end" size={11.5} weight={800} fill="#fff">{b}</T>}
        </g>
      ))}
    </svg>
  );
}

// Antibiotic groups.
function AntibioticClasses() {
  return <Cards label="Main antibiotic groups, examples and key cautions" items={[
    ["Penicillins", "Amoxicillin, ampicillin, benzylpenicillin, flucloxacillin, co-amoxiclav. Ask about penicillin allergy (anaphylaxis).", BLUE],
    ["Cephalosporins", "Ceftriaxone, cefuroxime, cefazolin. Small cross-allergy with penicillin.", TEAL],
    ["Macrolides", "Erythromycin, azithromycin, clarithromycin. Useful in penicillin allergy; GI upset.", GREEN],
    ["Aminoglycosides", "Gentamicin, streptomycin. Kidney damage and deafness: monitor levels and kidney function.", RED],
    ["Quinolones", "Ciprofloxacin, levofloxacin. Tendon problems; avoid in pregnancy and children where possible.", ORANGE],
    ["Tetracyclines", "Doxycycline. Stain teeth: avoid in pregnancy and under 8; not with milk, antacids or iron.", GOLD],
    ["Others", "Metronidazole (no alcohol), co-trimoxazole, vancomycin (red man syndrome if given fast).", PURPLE],
  ]} />;
}

// Analgesics compared.
function AnalgesicCompare() {
  return <Cards label="The main analgesic groups compared" items={[
    ["Paracetamol", "Pain and fever; no anti-inflammatory effect. Safe at normal doses (adult max 4 g/day); overdose damages the liver (antidote N-acetylcysteine).", GREEN],
    ["NSAIDs (ibuprofen, diclofenac)", "Pain, fever and inflammation. Can cause stomach ulcers and bleeding, kidney damage and asthma attacks; give with food.", GOLD],
    ["Opioids (morphine, pethidine, tramadol, codeine)", "Moderate to severe pain. Watch for respiratory depression, sedation, constipation, nausea; controlled drugs; antidote naloxone.", RED],
    ["Adjuvants", "Help specific pain: amitriptyline or gabapentin for nerve pain, steroids for swelling, antispasmodics for colic.", PURPLE],
  ]} />;
}

// Cardiovascular drugs.
function CvsDrugs() {
  return <Cards label="Cardiovascular drug groups and nursing checks" items={[
    ["ACE inhibitors / ARBs (lisinopril, losartan)", "Lower BP, protect heart and kidneys. Dry cough (ACEi), high potassium, first-dose low BP; not in pregnancy.", BLUE],
    ["Beta blockers (atenolol, propranolol)", "Slow the heart, lower BP. Check pulse (hold if < 60), avoid in asthma, may mask low sugar.", PURPLE],
    ["Calcium-channel blockers (amlodipine, nifedipine)", "Lower BP. Ankle swelling, headache, flushing.", TEAL],
    ["Diuretics (furosemide, hydrochlorothiazide, spironolactone)", "Remove fluid. Give in the morning; check BP, weight, potassium (low with furosemide, high with spironolactone).", GREEN],
    ["Digoxin", "Heart failure and AF. Check apical pulse for 1 full minute; hold if < 60. Toxicity: nausea, yellow vision, arrhythmia.", ORANGE],
    ["Anticoagulants (heparin, warfarin)", "Prevent clots. Watch for bleeding; heparin by APTT (antidote protamine); warfarin by INR (antidote vitamin K).", RED],
  ]} />;
}

// Antidotes table.
function Antidotes() {
  const r = [["Opioids (morphine)", "Naloxone"], ["Benzodiazepines", "Flumazenil"], ["Paracetamol", "N-acetylcysteine"], ["Heparin", "Protamine sulphate"], ["Warfarin", "Vitamin K (± PCC/FFP)"], ["Magnesium sulphate", "Calcium gluconate"], ["Organophosphates", "Atropine (+ pralidoxime)"], ["Insulin / hypoglycaemia", "Glucose or glucagon"], ["Iron", "Desferrioxamine"], ["Digoxin", "Digoxin antibody (Digibind)"]];
  return (
    <svg {...svgProps(r.length * 32 + 34, "Common poisons and their antidotes")}>
      <rect x={0} y={0} width={176} height={26} rx={6} fill={RED} /><T x={88} y={18} size={12.5} weight={900} fill="#fff">Drug / poison</T>
      <rect x={184} y={0} width={176} height={26} rx={6} fill={GREEN} /><T x={272} y={18} size={12.5} weight={900} fill="#fff">Antidote</T>
      {r.map(([a, b], i) => (
        <g key={a}>
          <rect x={0} y={32 + i * 32} width={360} height={28} rx={6} fill={GREY} opacity={i % 2 ? 0.08 : 0.16} />
          <T x={8} y={51 + i * 32} anchor="start" size={12} weight={700}>{a}</T>
          <T x={192} y={51 + i * 32} anchor="start" size={12} weight={800}>{b}</T>
        </g>
      ))}
    </svg>
  );
}

export const PH_FIGURES = {
  adme: Adme, halfLife: HalfLife, therapeuticWindow: TherapeuticWindow, calcFormulas: CalcFormulas,
  nineRights: NineRights, routesOnset: RoutesOnset, antibioticClasses: AntibioticClasses, analgesicCompare: AnalgesicCompare,
  cvsDrugs: CvsDrugs, antidotes: Antidotes,
};
