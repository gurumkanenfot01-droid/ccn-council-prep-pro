// Drawn illustrations for the Medical-Surgical "by body system" lessons
// (heart and circulation, breathing, kidneys and urinary tract).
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

// Stacked cards: [title, body, colour].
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

// Two-column comparison: [heading, colour, items[]] x 2.
function Compare({ left, right, label, note }) {
  const rows = Math.max(left[2].length, right[2].length);
  const lineH = 30, h = 50 + rows * lineH + (note ? 26 : 6);
  const col = (x, [head, c, items]) => (
    <g>
      <rect x={x} y={0} width={176} height={50 + rows * lineH} rx={12} fill={c} opacity="0.13" stroke={c} strokeWidth="2" />
      <T x={x + 88} y={28} size={14} weight={900} fill={c}>{head}</T>
      {items.map((it, i) => wrap(it, 24).map((l, k) => <T key={i + "-" + k} x={x + (k ? 19 : 10)} y={56 + i * lineH + k * 13} anchor="start" size={11.5} weight={600}>{k ? l : "• " + l}</T>))}
    </g>
  );
  return (
    <svg {...svgProps(h, label)}>
      {col(0, left)}{col(184, right)}
      {note && <T x={180} y={h - 6} size={11.5} weight={700}>{note}</T>}
    </svg>
  );
}

// Blood flow through the heart.
function HeartFlow() {
  const box = (x, y, w, txt, c, sub) => (
    <g>
      <rect x={x} y={y} width={w} height={sub ? 42 : 30} rx={8} fill={c} />
      <T x={x + w / 2} y={y + 20} size={12} weight={800} fill="#fff">{txt}</T>
      {sub && <T x={x + w / 2} y={y + 35} size={10} weight={600} fill="#fff">{sub}</T>}
    </g>
  );
  return (
    <svg {...svgProps(330, "Blood flow through the right and left sides of the heart")}>
      <Arrow id="hf" />
      <T x={88} y={14} size={13} weight={900} fill={BLUE}>RIGHT side (to lungs)</T>
      <T x={272} y={14} size={13} weight={900} fill={RED}>LEFT side (to body)</T>
      {box(8, 24, 160, "Vena cavae", BLUE, "blood from the body")}
      {box(8, 86, 160, "Right atrium", BLUE)}
      {box(8, 138, 160, "Tricuspid valve → RV", BLUE)}
      {box(8, 190, 160, "Pulmonary valve", BLUE, "→ pulmonary artery")}
      {box(192, 190, 160, "Pulmonary veins", RED, "O₂-rich blood back")}
      {box(192, 138, 160, "Left atrium", RED)}
      {box(192, 86, 160, "Mitral valve → LV", RED, "thickest wall")}
      {box(192, 24, 160, "Aortic valve → aorta", RED, "to the whole body")}
      {[[88, 66, 88, 84], [88, 116, 88, 136], [88, 168, 88, 188], [272, 188, 272, 170], [272, 136, 272, 130], [272, 84, 272, 68]].map(([a, b, c, d], i) => <line key={i} x1={a} y1={b} x2={c} y2={d} stroke="currentColor" strokeWidth="2" markerEnd="url(#hf)" />)}
      <rect x={100} y={256} width={160} height={36} rx={18} fill={GREEN} />
      <T x={180} y={279} size={13} weight={900} fill="#fff">LUNGS (gas exchange)</T>
      <line x1={88} y1={232} x2={120} y2={256} stroke="currentColor" strokeWidth="2" markerEnd="url(#hf)" />
      <line x1={240} y1={256} x2={272} y2={234} stroke="currentColor" strokeWidth="2" markerEnd="url(#hf)" />
      <T x={180} y={320} size={11.5} weight={700}>Coronary arteries feed the heart muscle itself.</T>
    </svg>
  );
}

// Blood pressure categories (adult, office readings).
function BpCategories() {
  const rows = [["Normal", "< 130 / < 85", GREEN], ["High-normal", "130–139 / 85–89", GOLD], ["Grade 1 hypertension", "140–159 / 90–99", ORANGE], ["Grade 2 hypertension", "≥ 160 / ≥ 100", RED], ["Hypertensive emergency", "≥ 180 / ≥ 120 + organ damage", PURPLE]];
  return (
    <svg {...svgProps(rows.length * 50 + 24, "Blood pressure categories for adults")}>
      {rows.map(([a, b, c], i) => (
        <g key={a}>
          <rect x={0} y={i * 50} width={120 + i * 48} height={42} rx={8} fill={c} />
          <T x={10} y={i * 50 + 18} anchor="start" size={12.5} weight={900} fill="#fff">{a}</T>
          <T x={10} y={i * 50 + 35} anchor="start" size={11.5} weight={700} fill="#fff">{b} mmHg</T>
        </g>
      ))}
      <T x={0} y={rows.length * 50 + 16} anchor="start" size={11} weight={600}>Diagnose on repeated readings, not one high value.</T>
    </svg>
  );
}

// Left vs right heart failure.
function LeftRightHf() {
  return <Compare label="Signs of left-sided and right-sided heart failure" note="Remember: Left = Lungs, Right = the Rest of the body."
    left={["Left-sided", RED, ["Breathlessness on exertion", "Orthopnoea (worse lying flat)", "Waking breathless at night (PND)", "Crackles in the lungs", "Pink frothy sputum (pulmonary oedema)"]]}
    right={["Right-sided", BLUE, ["Swollen ankles and legs", "Raised JVP (neck veins)", "Enlarged tender liver", "Ascites", "Weight gain from fluid"]]} />;
}

// From plaque to heart attack, and the first actions.
function AcsPathway() {
  return <Cards arrows="acs" label="How a heart attack happens and the first actions" items={[
    ["1 · Atherosclerosis", "Fatty plaque builds up in a coronary artery over years (smoking, high BP, diabetes, high cholesterol).", GOLD],
    ["2 · Plaque ruptures", "A clot forms on the cracked plaque and blocks the artery. Heart muscle beyond it is starved of oxygen.", ORANGE],
    ["3 · Myocardial infarction", "Crushing central chest pain > 20 min, may spread to arm, jaw or back, with sweating, nausea, breathlessness.", RED],
    ["4 · First actions: time is muscle", "12-lead ECG within 10 minutes, aspirin 300 mg chewed, oxygen only if SpO₂ < 94%, GTN if BP allows, morphine for pain, troponin, urgent reperfusion.", BLUE],
  ]} />;
}

// The respiratory tract.
function Airways() {
  const steps = [["Nose / mouth", "warms, filters, moistens air"], ["Pharynx → larynx", "epiglottis protects the airway"], ["Trachea", "cartilage rings keep it open"], ["Bronchi → bronchioles", "narrow in asthma and COPD"], ["Alveoli", "O₂ in, CO₂ out"]];
  return (
    <svg {...svgProps(steps.length * 54, "The path of air from the nose to the alveoli")}>
      <Arrow id="aw" />
      {steps.map(([a, b], i) => (
        <g key={a}>
          <rect x={30 + i * 12} y={i * 54} width={300 - i * 24} height={42} rx={10} fill={[TEAL, BLUE, PURPLE, ORANGE, GREEN][i]} />
          <T x={180} y={i * 54 + 18} size={13} weight={900} fill="#fff">{a}</T>
          <T x={180} y={i * 54 + 34} size={11} weight={600} fill="#fff">{b}</T>
          {i < steps.length - 1 && <line x1={180} y1={i * 54 + 42} x2={180} y2={i * 54 + 52} stroke="currentColor" strokeWidth="2" markerEnd="url(#aw)" />}
        </g>
      ))}
    </svg>
  );
}

// TB treatment timeline.
function TbTreatment() {
  return (
    <svg {...svgProps(220, "Six-month treatment of drug-sensitive tuberculosis")}>
      <rect x={0} y={20} width={120} height={56} rx={10} fill={RED} />
      <T x={60} y={44} size={14} weight={900} fill="#fff">2 months</T>
      <T x={60} y={64} size={12} weight={800} fill="#fff">RHZE</T>
      <rect x={124} y={20} width={236} height={56} rx={10} fill={BLUE} />
      <T x={242} y={44} size={14} weight={900} fill="#fff">4 months</T>
      <T x={242} y={64} size={12} weight={800} fill="#fff">RH</T>
      <T x={60} y={12} size={11} weight={700}>Intensive phase</T>
      <T x={242} y={12} size={11} weight={700}>Continuation phase</T>
      {[["R", "Rifampicin", "orange urine/tears; reduces pill effect"], ["H", "Isoniazid", "neuropathy: give pyridoxine (B6)"], ["Z", "Pyrazinamide", "joint pain, liver damage"], ["E", "Ethambutol", "eye damage: check vision"]].map(([l, n, s], i) => (
        <g key={l}>
          <circle cx={14} cy={104 + i * 30} r={11} fill={[ORANGE, GREEN, GOLD, PURPLE][i]} />
          <T x={14} y={109 + i * 30} size={12} weight={900} fill="#fff">{l}</T>
          <T x={32} y={109 + i * 30} anchor="start" size={12} weight={800}>{n}</T>
          <T x={128} y={109 + i * 30} anchor="start" size={11} weight={500}>{s}</T>
        </g>
      ))}
    </svg>
  );
}

// Asthma vs COPD.
function AsthmaCopd() {
  return <Compare label="Comparison of asthma and COPD" note="COPD target SpO₂ 88–92%; asthma 94–98%."
    left={["Asthma", BLUE, ["Any age, often childhood", "Triggers: dust, cold, exercise", "Symptoms come and go", "Reversible narrowing", "Inhaled steroid + reliever"]]}
    right={["COPD", ORANGE, ["Usually over 40", "Smoking, firewood smoke", "Daily cough and sputum", "Not fully reversible", "Stop smoking, bronchodilators"]]} />;
}

// Using a metered-dose inhaler with a spacer.
function InhalerSteps() {
  return <Cards label="How to use a metered-dose inhaler with a spacer" items={[
    ["1 · Shake and fit", "Remove the cap, shake the inhaler, fit it into the spacer.", BLUE],
    ["2 · Breathe out", "Breathe out gently, away from the spacer.", TEAL],
    ["3 · Seal and press", "Seal lips around the mouthpiece (or mask over nose and mouth for a child) and press once.", PURPLE],
    ["4 · Breathe in", "Take 4–5 normal breaths, or one slow deep breath held for 10 seconds.", GREEN],
    ["5 · Repeat and rinse", "Wait 30–60 seconds before the next puff. Rinse mouth after steroid inhalers.", GOLD],
  ]} />;
}

// The urinary tract.
function UrinaryTract() {
  return (
    <svg {...svgProps(356, "The urinary tract: kidneys, ureters, bladder and urethra")}>
      <T x={180} y={16} size={11.5} weight={700}>Kidneys filter blood, make urine, control</T>
      <T x={180} y={32} size={11.5} weight={700}>fluid, BP and salts, and make EPO and vitamin D</T>
      <ellipse cx={90} cy={110} rx={36} ry={46} fill={RED} opacity="0.85" />
      <ellipse cx={270} cy={110} rx={36} ry={46} fill={RED} opacity="0.85" />
      <T x={90} y={115} size={12} weight={900} fill="#fff">Kidney</T>
      <T x={270} y={115} size={12} weight={900} fill="#fff">Kidney</T>
      <path d="M110 150 Q130 210 160 240" stroke={GOLD} strokeWidth="7" fill="none" strokeLinecap="round" />
      <path d="M250 150 Q230 210 200 240" stroke={GOLD} strokeWidth="7" fill="none" strokeLinecap="round" />
      <T x={112} y={214} anchor="end" size={11.5} weight={800}>Ureter</T>
      <T x={248} y={214} anchor="start" size={11.5} weight={800}>Ureter</T>
      <path d="M140 236 Q180 220 220 236 Q236 280 180 296 Q124 280 140 236 Z" fill={GOLD} opacity="0.7" />
      <T x={180} y={268} size={12} weight={900}>Bladder</T>
      <line x1={180} y1={296} x2={180} y2={340} stroke={GOLD} strokeWidth="7" strokeLinecap="round" />
      <T x={192} y={322} anchor="start" size={11.5} weight={800}>Urethra</T>
      <T x={192} y={338} anchor="start" size={11} weight={600}>short in women = more UTIs</T>
    </svg>
  );
}

// Catheter care bundle.
function CatheterCare() {
  return <Cards label="Urinary catheter care bundle" items={[
    ["Insert only if needed", "Clear reason (retention, accurate output in the critically ill, surgery). Aseptic technique, smallest suitable size.", BLUE],
    ["Keep it closed", "Do not disconnect the bag; empty from the bottom tap into a clean container for each patient.", TEAL],
    ["Bag below the bladder", "Never on the floor; no kinks; secure the tube to the thigh.", GREEN],
    ["Daily hygiene", "Clean the meatus with soap and water; hand hygiene and gloves for every contact.", GOLD],
    ["Remove early", "Review the need every day. Risk of infection rises each day the catheter stays in.", RED],
  ]} />;
}

// Causes of acute kidney injury.
function AkiCauses() {
  return <Cards label="Pre-renal, renal and post-renal causes of acute kidney injury" items={[
    ["Pre-renal: poor blood flow to the kidneys", "Dehydration (diarrhoea, vomiting), bleeding, shock, sepsis, heart failure. Commonest; reversible with fluids if treated early.", BLUE],
    ["Renal (intrinsic): damage to the kidney itself", "Prolonged low BP (acute tubular necrosis), nephrotoxic drugs (NSAIDs, gentamicin, herbal remedies), glomerulonephritis, severe malaria.", RED],
    ["Post-renal: blocked urine outflow", "Enlarged prostate, stones, pelvic tumours, blocked catheter. Relieve the obstruction (catheter).", GOLD],
  ]} />;
}

// CKD stages by eGFR.
function CkdStages() {
  const st = [["G1", "≥ 90", "Normal GFR with kidney damage", GREEN], ["G2", "60–89", "Mild", "#7CC36A"], ["G3a", "45–59", "Mild–moderate", GOLD], ["G3b", "30–44", "Moderate–severe", ORANGE], ["G4", "15–29", "Severe", RED], ["G5", "< 15", "Kidney failure: dialysis or transplant", PURPLE]];
  return (
    <svg {...svgProps(st.length * 44 + 22, "Stages of chronic kidney disease by eGFR")}>
      <T x={0} y={12} anchor="start" size={11.5} weight={800}>Stage · eGFR (ml/min/1.73 m²)</T>
      {st.map(([s, g, d, c], i) => (
        <g key={s}>
          <rect x={0} y={20 + i * 44} width={360} height={38} rx={8} fill={c} opacity="0.9" />
          <T x={12} y={44 + i * 44} anchor="start" size={14} weight={900} fill="#fff">{s}</T>
          <T x={60} y={44 + i * 44} anchor="start" size={12.5} weight={800} fill="#fff">{g}</T>
          <T x={130} y={44 + i * 44} anchor="start" size={11.5} weight={700} fill="#fff">{d}</T>
        </g>
      ))}
    </svg>
  );
}

// Hyperkalaemia emergency treatment.
function Hyperkalaemia() {
  return <Cards arrows="hk" label="Emergency treatment of high potassium" items={[
    ["1 · Protect the heart", "Calcium gluconate 10% 10 ml IV over 5–10 minutes (ECG changes: tall peaked T waves, wide QRS).", RED],
    ["2 · Push potassium into cells", "Insulin 10 units with 50 ml of 50% glucose IV; nebulised salbutamol. Check glucose often.", ORANGE],
    ["3 · Remove potassium", "Treat the cause, stop K⁺-raising drugs (ACE inhibitors, spironolactone), potassium binders, dialysis if severe or not responding.", BLUE],
  ]} />;
}

export const MS_FIGURES = {
  heartFlow: HeartFlow, bpCategories: BpCategories, leftRightHf: LeftRightHf, acsPathway: AcsPathway,
  airways: Airways, tbTreatment: TbTreatment, asthmaCopd: AsthmaCopd, inhalerSteps: InhalerSteps,
  urinaryTract: UrinaryTract, catheterCare: CatheterCare, akiCauses: AkiCauses, ckdStages: CkdStages, hyperkalaemia: Hyperkalaemia,
};
