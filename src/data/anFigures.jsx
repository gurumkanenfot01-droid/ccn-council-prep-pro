// Drawn illustrations for the Anaesthesia Nursing illustrated lessons.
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

function AsaGrades() {
  const g = [["ASA I", "Normal healthy patient", GREEN], ["ASA II", "Mild systemic disease (controlled hypertension, smoker, pregnancy)", "#7CC36A"], ["ASA III", "Severe systemic disease (poorly controlled diabetes, morbid obesity)", GOLD], ["ASA IV", "Severe disease that is a constant threat to life (recent MI, sepsis)", ORANGE], ["ASA V", "Moribund: not expected to survive without the operation", RED], ["ASA VI", "Brain-dead organ donor", GREY]];
  let y = 0;
  return (
    <svg {...svgProps(g.reduce((a, [, d]) => a + wrap(d, 40).length * 14 + 22, 0) + 30, "ASA physical status classification")}>
      {g.map(([a, d, c]) => {
        const lines = wrap(d, 40), h = lines.length * 14 + 16, yy = y; y += h + 6;
        return (
          <g key={a}>
            <rect x={0} y={yy} width={74} height={h} rx={8} fill={c} />
            <T x={37} y={yy + h / 2 + 5} size={13} weight={900} fill="#fff">{a}</T>
            {lines.map((l, k) => <T key={k} x={84} y={yy + 18 + k * 14} anchor="start" size={11.5} weight={600}>{l}</T>)}
          </g>
        );
      })}
      <T x={0} y={y + 16} anchor="start" size={11.5} weight={800}>Add "E" for an emergency operation (e.g. ASA III E).</T>
    </svg>
  );
}

function FastingRules() {
  const r = [["Clear fluids", "2 hours", 90, BLUE], ["Breast milk", "4 hours", 160, GREEN], ["Formula / cow's milk / light meal", "6 hours", 240, GOLD], ["Fatty or heavy meal", "8 hours", 300, ORANGE]];
  return (
    <svg {...svgProps(r.length * 52 + 30, "Pre-operative fasting times for elective surgery")}>
      {r.map(([a, b, w, c], i) => (
        <g key={a}>
          <T x={0} y={i * 52 + 14} anchor="start" size={12} weight={800}>{a}</T>
          <rect x={0} y={i * 52 + 20} width={w} height={22} rx={6} fill={c} />
          <T x={w + 8} y={i * 52 + 36} anchor="start" size={13} weight={900}>{b}</T>
        </g>
      ))}
      <T x={0} y={r.length * 52 + 18} anchor="start" size={11} weight={600}>Rule 2-4-6 (8). Usual medicines with a sip of water.</T>
    </svg>
  );
}

function MachineCheck() {
  return <Cards label="Checking the anaesthetic machine and environment before every list" items={[
    ["Gas supplies", "Pipelines connected (tug test), cylinders full and turned off, oxygen failure alarm working.", BLUE],
    ["Vaporisers and breathing system", "Vaporisers filled and seated; breathing system and ventilator leak test; bag and valve working.", PURPLE],
    ["Suction", "Working, with a rigid sucker (Yankauer) attached.", TEAL],
    ["Monitoring", "Pulse oximeter, ECG, non-invasive BP, capnography and gas analysis switched on with alarms set.", GREEN],
    ["Airway equipment and drugs", "Laryngoscopes (two, lights working), tubes of several sizes, bougie, supraglottic airways; drugs drawn up and labelled; emergency drugs available.", GOLD],
    ["Backup", "Self-inflating bag and a spare oxygen cylinder in case of gas or power failure.", RED],
  ]} />;
}

function AnaesTriad() {
  return (
    <svg {...svgProps(270, "The triad of general anaesthesia")}>
      <circle cx={180} cy={70} r={62} fill={PURPLE} opacity="0.85" />
      <circle cx={110} cy={180} r={62} fill={BLUE} opacity="0.85" />
      <circle cx={250} cy={180} r={62} fill={ORANGE} opacity="0.85" />
      <T x={180} y={64} size={13.5} weight={900} fill="#fff">Hypnosis</T>
      <T x={180} y={82} size={10.5} weight={700} fill="#fff">unconsciousness</T>
      <T x={180} y={98} size={10} weight={600} fill="#fff">propofol, volatiles</T>
      <T x={110} y={176} size={13.5} weight={900} fill="#fff">Analgesia</T>
      <T x={110} y={194} size={10} weight={600} fill="#fff">opioids, LA, NSAIDs</T>
      <T x={250} y={176} size={13} weight={900} fill="#fff">Muscle</T>
      <T x={250} y={192} size={13} weight={900} fill="#fff">relaxation</T>
      <T x={250} y={208} size={10} weight={600} fill="#fff">rocuronium</T>
      <T x={180} y={262} size={11.5} weight={700}>Balanced anaesthesia uses several drugs for each part.</T>
    </svg>
  );
}

function GuedelStages() {
  return <Cards arrows="gs" label="Guedel's stages of anaesthesia" items={[
    ["Stage 1 · Analgesia", "From induction to loss of consciousness. Patient drowsy, still responds.", GREEN],
    ["Stage 2 · Excitement (delirium)", "Irregular breathing, struggling, vomiting, laryngospasm risk. Avoid stimulation; modern IV induction passes through it quickly.", ORANGE],
    ["Stage 3 · Surgical anaesthesia", "Regular breathing, eyes central, muscles relax. Surgery is performed here (four planes).", BLUE],
    ["Stage 4 · Overdose (medullary paralysis)", "Breathing stops, BP falls, pupils fixed and dilated. Fatal without immediate support.", RED],
  ]} />;
}

function Mallampati() {
  const c = [["I", "Soft palate, fauces, uvula, pillars seen", GREEN], ["II", "Soft palate, fauces, uvula seen", "#7CC36A"], ["III", "Soft palate and base of uvula only", GOLD], ["IV", "Hard palate only", RED]];
  return (
    <svg {...svgProps(200, "Mallampati classes for predicting a difficult airway")}>
      {c.map(([n, d, col], i) => (
        <g key={n}>
          <rect x={i * 90} y={0} width={84} height={110} rx={12} fill={col} opacity="0.85" />
          <T x={i * 90 + 42} y={36} size={22} weight={900} fill="#fff">{n}</T>
          {wrap(d, 13).map((l, k) => <T key={k} x={i * 90 + 42} y={58 + k * 13} size={10} weight={700} fill="#fff">{l}</T>)}
        </g>
      ))}
      <T x={180} y={136} size={12} weight={800}>Patient sits, opens mouth fully, tongue out, no phonation.</T>
      <T x={180} y={156} size={11.5} weight={600}>Class III–IV suggests a difficult intubation:</T>
      <T x={180} y={174} size={11.5} weight={600}>prepare the difficult airway trolley and a plan B.</T>
    </svg>
  );
}

function SpinalEpidural() {
  return (
    <svg {...svgProps(300, "Spinal and epidural anaesthesia compared")}>
      <rect x={0} y={0} width={176} height={252} rx={12} fill={BLUE} opacity="0.13" stroke={BLUE} strokeWidth="2" />
      <rect x={184} y={0} width={176} height={252} rx={12} fill={PURPLE} opacity="0.13" stroke={PURPLE} strokeWidth="2" />
      <T x={88} y={26} size={14} weight={900} fill={BLUE}>Spinal</T>
      <T x={272} y={26} size={14} weight={900} fill={PURPLE}>Epidural</T>
      {["Into the CSF (subarachnoid)", "Below L1 (L3–4 or L4–5)", "Small dose, e.g. 2–3 ml", "heavy bupivacaine", "Fast onset (minutes)", "Dense block", "Single shot", "Risks: low BP, headache"].map((t, i) => <T key={t} x={10} y={54 + i * 24} anchor="start" size={11} weight={600}>{t}</T>)}
      {["Into the epidural space", "outside the dura", "Larger volume, 10–20 ml", "Slower onset (15–30 min)", "Less dense; can top up", "Catheter for labour and", "post-op pain relief", "Risks: low BP, total spinal"].map((t, i) => <T key={t} x={194} y={54 + i * 24} anchor="start" size={11} weight={600}>{t}</T>)}
      <T x={180} y={276} size={11.5} weight={800}>Both: IV access, fluids, vasopressor ready, monitor BP</T>
      <T x={180} y={292} size={11.5} weight={800}>every 2–5 minutes after the block.</T>
    </svg>
  );
}

function LaToxicity() {
  return <Cards arrows="la" label="Local anaesthetic systemic toxicity" items={[
    ["Maximum doses", "Lidocaine 3 mg/kg plain (7 mg/kg with adrenaline); bupivacaine 2 mg/kg. Always aspirate before injecting.", BLUE],
    ["Early signs", "Numb lips and tongue, metallic taste, ringing in the ears, light-headedness, anxiety, slurred speech.", GOLD],
    ["Late signs", "Muscle twitching, seizures, coma, low BP, arrhythmias and cardiac arrest.", RED],
    ["Treatment", "Stop injecting, call for help, airway and oxygen, treat seizures, CPR if needed, and 20% lipid emulsion IV.", GREEN],
  ]} />;
}

function MuscleRelaxants() {
  return <Cards label="Muscle relaxants and their reversal" items={[
    ["Depolarising: suxamethonium", "Fastest onset (under 1 min), short action; used for rapid sequence induction. Causes fasciculations, muscle pains, high potassium, malignant hyperthermia; prolonged apnoea if pseudocholinesterase is low.", ORANGE],
    ["Non-depolarising", "Atracurium, cisatracurium (Hofmann breakdown, safe in liver/kidney failure), vecuronium, rocuronium (fast onset at high dose).", BLUE],
    ["Reversal", "Neostigmine with glycopyrrolate or atropine (to block its slowing of the heart); sugammadex reverses rocuronium and vecuronium.", GREEN],
    ["Check before extubation", "Nerve stimulator train-of-four, sustained head lift, good tidal volume, obeying commands.", PURPLE],
  ]} />;
}

function MhSigns() {
  return <Cards arrows="mh" label="Malignant hyperthermia: triggers, signs and treatment" items={[
    ["Triggers", "Volatile agents (sevoflurane, isoflurane, halothane) and suxamethonium in a genetically susceptible patient.", ORANGE],
    ["Early signs", "Unexplained rise in end-tidal CO₂, tachycardia, masseter spasm or generalised rigidity.", GOLD],
    ["Later signs", "Rapidly rising temperature, sweating, high potassium, arrhythmias, dark urine (myoglobin).", RED],
    ["Treatment", "Stop triggers, call for help, 100% O₂ at high flow, dantrolene 2.5 mg/kg IV (repeat), active cooling, treat potassium, monitor urine.", GREEN],
  ]} />;
}

export const AN_FIGURES = {
  asaGrades: AsaGrades, fastingRules: FastingRules, machineCheck: MachineCheck, anaesTriad: AnaesTriad, guedelStages: GuedelStages,
  mallampati: Mallampati, spinalEpidural: SpinalEpidural, laToxicity: LaToxicity, muscleRelaxants: MuscleRelaxants, mhSigns: MhSigns,
};
