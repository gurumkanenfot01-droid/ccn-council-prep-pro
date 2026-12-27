// Drawn illustrations for the Foundation of Nursing (GNS 111–221), Emergency &
// Disaster Nursing (GNS 315) and Management, Ethics & Professional Practice
// (GST 310) lessons. Text wraps automatically.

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

// ---------- Foundation ----------
function VitalSigns() {
  const r = [["Temperature", "36.5–37.5 °C", "fever ≥ 38 °C; hypothermia < 35 °C", RED], ["Pulse", "60–100 /min", "brady < 60; tachy > 100; note rhythm, volume", ORANGE], ["Respiration", "12–20 /min", "count a full minute without telling the patient", BLUE], ["Blood pressure", "< 130/85 mmHg", "hypertension ≥ 140/90; hypotension systolic < 90", PURPLE], ["SpO₂", "95–100%", "COPD target 88–92%", TEAL], ["Pain", "0–10 scale", "the 5th vital sign: reassess after analgesia", GOLD]];
  return (
    <svg {...svgProps(r.length * 48 + 4, "Normal adult vital signs")}>
      {r.map(([a, b, c, col], i) => (
        <g key={a}>
          <rect x={0} y={i * 48} width={360} height={42} rx={8} fill={col} opacity="0.15" stroke={col} strokeWidth="1.5" />
          <T x={10} y={i * 48 + 18} anchor="start" size={13} weight={900} fill={col}>{a}</T>
          <T x={350} y={i * 48 + 18} anchor="end" size={13} weight={900}>{b}</T>
          <T x={10} y={i * 48 + 35} anchor="start" size={11} weight={500}>{c}</T>
        </g>
      ))}
    </svg>
  );
}

function Positions() {
  return <Cards label="Common patient positions and their uses" items={[
    ["Fowler's / semi-Fowler's (sitting up 45–90°)", "Breathlessness, heart failure, feeding, after abdominal or thyroid surgery.", BLUE],
    ["Supine (flat on back)", "Examination, spinal injury (log-roll), some procedures.", GREY],
    ["Lateral / recovery position", "Unconscious but breathing patient; keeps the airway open and lets vomit drain.", GREEN],
    ["Sims' (semi-prone, left side)", "Enema, rectal examination and drugs, vaginal examination.", ORANGE],
    ["Prone (face down)", "Wounds on the back; some patients with severe respiratory failure.", PURPLE],
    ["Lithotomy", "Vaginal delivery, gynaecological examination, catheterisation in women.", TEAL],
    ["Legs raised (passive leg raise)", "Shock or fainting; head-down tilt is no longer routinely recommended.", RED],
  ]} />;
}

function WoundHealing() {
  return <Cards arrows="wh" label="The phases of wound healing" items={[
    ["1 · Haemostasis (minutes–hours)", "Vessels constrict, platelets and a fibrin clot stop bleeding.", RED],
    ["2 · Inflammation (days 1–4)", "Redness, warmth and swelling as white cells clear germs and debris. Normal, not infection.", ORANGE],
    ["3 · Proliferation (days 4–21)", "Granulation tissue (red, bumpy) fills the wound; new skin grows over it.", GREEN],
    ["4 · Maturation (3 weeks – 2 years)", "Scar strengthens and fades; reaches about 80% of normal skin strength.", BLUE],
  ]} />;
}

function PressureStages() {
  return <Cards label="Stages of pressure ulcers" items={[
    ["Stage 1", "Intact skin with redness that does not blanch when pressed (may look purple/darker on dark skin; feel for warmth or hardness).", GOLD],
    ["Stage 2", "Partial-thickness skin loss: shallow open ulcer or blister.", ORANGE],
    ["Stage 3", "Full-thickness skin loss: fat visible, no bone or tendon.", RED],
    ["Stage 4", "Full-thickness tissue loss with exposed bone, tendon or muscle.", PURPLE],
    ["Prevent", "Risk assessment (Braden), turn every 2–4 h, pressure-relieving mattress, keep skin clean and dry, good nutrition.", GREEN],
  ]} />;
}

function OxygenDevices() {
  const r = [["Nasal cannula", "1–4 L/min", "24–40%", BLUE], ["Simple face mask", "5–10 L/min", "40–60%", TEAL], ["Venturi mask", "set by valve", "24–60% (exact)", PURPLE], ["Non-rebreather mask", "10–15 L/min", "up to 85–90%", RED]];
  return (
    <svg {...svgProps(r.length * 54 + 40, "Oxygen delivery devices, flow rates and oxygen percentages")}>
      {r.map(([a, b, c, col], i) => (
        <g key={a}>
          <rect x={0} y={i * 54} width={360} height={46} rx={10} fill={col} />
          <T x={12} y={i * 54 + 28} anchor="start" size={13.5} weight={900} fill="#fff">{a}</T>
          <T x={250} y={i * 54 + 20} size={11.5} weight={800} fill="#fff">{b}</T>
          <T x={250} y={i * 54 + 36} size={11.5} weight={800} fill="#fff">{c}</T>
        </g>
      ))}
      <T x={0} y={r.length * 54 + 14} anchor="start" size={11.5} weight={700}>Oxygen is a drug: prescribe, titrate to target SpO₂,</T>
      <T x={0} y={r.length * 54 + 30} anchor="start" size={11.5} weight={700}>humidify high flows, no smoking or naked flames nearby.</T>
    </svg>
  );
}

// ---------- Emergency ----------
function TriageColours() {
  return <Cards solid label="Mass casualty triage categories" items={[
    ["RED: Immediate (priority 1)", "Life-threatening but treatable now: airway problems, RR > 30, no radial pulse or capillary refill > 2 s, not following commands.", RED],
    ["YELLOW: Delayed (priority 2)", "Serious injuries but stable for now, cannot walk.", GOLD],
    ["GREEN: Minor (priority 3)", "Walking wounded: minor injuries.", GREEN],
    ["BLACK: Dead or expectant", "Not breathing after the airway is opened, or injuries not survivable with available resources.", "#333"],
  ]} />;
}

function Abcde() {
  const s = [["A", "Airway", "Talking? Noisy breathing? Head tilt–chin lift (jaw thrust if neck injury), suction, airway adjunct.", RED], ["B", "Breathing", "Rate, SpO₂, chest movement, breath sounds; oxygen; treat tension pneumothorax, asthma.", ORANGE], ["C", "Circulation", "Pulse, BP, capillary refill, bleeding; stop bleeding, 2 IV lines, fluids/blood.", GOLD], ["D", "Disability", "AVPU or GCS, pupils, blood glucose ('Don't Ever Forget Glucose').", BLUE], ["E", "Exposure", "Undress and examine head to toe, temperature; prevent hypothermia, keep dignity.", PURPLE]];
  let y = 0;
  return (
    <svg {...svgProps(s.reduce((a, [, , t]) => a + (wrap(t, 44).length * 14 + 30), 0) + 4, "The ABCDE primary survey")}>
      {s.map(([l, a, t, c]) => {
        const lines = wrap(t, 44), h = lines.length * 14 + 24, yy = y; y += h + 6;
        return (
          <g key={l}>
            <rect x={0} y={yy} width={360} height={h} rx={10} fill={c} opacity="0.15" stroke={c} strokeWidth="2" />
            <circle cx={24} cy={yy + h / 2} r={16} fill={c} />
            <T x={24} y={yy + h / 2 + 6} size={16} weight={900} fill="#fff">{l}</T>
            <T x={50} y={yy + 17} anchor="start" size={13} weight={900} fill={c}>{a}</T>
            {lines.map((ln, k) => <T key={k} x={50} y={yy + 33 + k * 14} anchor="start" size={11} weight={500}>{ln}</T>)}
          </g>
        );
      })}
    </svg>
  );
}

function DisasterCycle() {
  const st = [["Mitigation", "reduce risk", BLUE], ["Preparedness", "plans, drills, stock", GREEN], ["Response", "rescue, triage, care", RED], ["Recovery", "rebuild, rehabilitate", GOLD]];
  const cx = 180, cy = 150, r = 112;
  return (
    <svg {...svgProps(310, "The disaster management cycle")}>
      <circle cx={cx} cy={cy} r={r} fill="none" stroke="currentColor" strokeWidth="2" strokeDasharray="6 6" opacity="0.45" />
      <T x={cx} y={cy - 4} size={13} weight={900}>Disaster</T>
      <T x={cx} y={cy + 12} size={11} weight={600}>cycle</T>
      {st.map(([a, b, c], i) => {
        const ang = -Math.PI / 2 + i * Math.PI / 2, x = cx + r * Math.cos(ang), y = cy + r * Math.sin(ang);
        return (
          <g key={a}>
            <rect x={x - 56} y={y - 22} width={112} height={44} rx={10} fill={c} />
            <T x={x} y={y - 2} size={12.5} weight={900} fill="#fff">{a}</T>
            <T x={x} y={y + 14} size={10} weight={600} fill="#fff">{b}</T>
          </g>
        );
      })}
      <T x={180} y={304} size={11} weight={700}>Before: mitigation, preparedness · After: response, recovery</T>
    </svg>
  );
}

// ---------- Management & ethics ----------
function EthicsPrinciples() {
  return <Cards label="The main principles of health care ethics" items={[
    ["Autonomy", "Respect the patient's right to make informed decisions about their own care, including refusal.", BLUE],
    ["Beneficence", "Act for the patient's good.", GREEN],
    ["Non-maleficence", "Do no harm; weigh risks of every action.", RED],
    ["Justice", "Treat people fairly and share resources fairly.", PURPLE],
    ["Veracity, fidelity, confidentiality", "Tell the truth, keep promises, protect private information.", GOLD],
  ]} />;
}

function Negligence() {
  return <Cards arrows="ng2" label="The four elements that must be proved for negligence" items={[
    ["1 · Duty of care", "A nurse–patient relationship existed.", BLUE],
    ["2 · Breach of duty", "The care fell below the standard expected of a reasonable nurse.", ORANGE],
    ["3 · Causation", "The breach caused the harm.", PURPLE],
    ["4 · Harm (damage)", "The patient suffered actual injury or loss.", RED],
  ]} />;
}

function MgmtFunctions() {
  const f = [["P", "Planning"], ["O", "Organising"], ["S", "Staffing"], ["D", "Directing"], ["Co", "Coordinating"], ["R", "Reporting"], ["B", "Budgeting"]];
  return (
    <svg {...svgProps(180, "Functions of management: POSDCORB")}>
      {f.map(([l, n], i) => {
        const x = (i % 4) * 90, y = Math.floor(i / 4) * 80;
        return (
          <g key={n}>
            <rect x={x} y={y} width={84} height={72} rx={10} fill={[BLUE, GREEN, ORANGE, PURPLE, TEAL, GOLD, RED][i]} />
            <T x={x + 42} y={y + 34} size={20} weight={900} fill="#fff">{l}</T>
            <T x={x + 42} y={y + 56} size={11} weight={800} fill="#fff">{n}</T>
          </g>
        );
      })}
      <T x={315} y={128} size={11} weight={700}>Gulick's</T>
      <T x={315} y={144} size={11} weight={700}>POSDCORB</T>
    </svg>
  );
}

function LeadershipStyles() {
  return <Cards label="Leadership styles and when each fits" items={[
    ["Autocratic", "Leader decides alone. Useful in emergencies (cardiac arrest); lowers morale if used all the time.", RED],
    ["Democratic (participative)", "Staff share in decisions; better morale and commitment; slower.", GREEN],
    ["Laissez-faire", "Little direction; works only with highly skilled, motivated teams.", GOLD],
    ["Transformational", "Inspires a shared vision, motivates and develops staff.", PURPLE],
    ["Situational", "Changes style to suit the task and the staff's ability.", BLUE],
  ]} />;
}

function DelegationRights() {
  const r = ["Right task", "Right circumstances", "Right person", "Right direction / communication", "Right supervision and evaluation"];
  return (
    <svg {...svgProps(r.length * 40 + 28, "The five rights of delegation")}>
      {r.map((t, i) => (
        <g key={t}>
          <circle cx={20} cy={i * 40 + 18} r={16} fill={[BLUE, GREEN, ORANGE, PURPLE, RED][i]} />
          <T x={20} y={i * 40 + 23} size={14} weight={900} fill="#fff">{i + 1}</T>
          <T x={46} y={i * 40 + 23} anchor="start" size={13} weight={800}>{t}</T>
        </g>
      ))}
      <T x={0} y={r.length * 40 + 18} anchor="start" size={11.5} weight={700}>The registered nurse stays accountable for delegated care.</T>
    </svg>
  );
}

function Pdsa() {
  const st = [["Plan", "the change and prediction", BLUE], ["Do", "try it on a small scale", GREEN], ["Study", "measure what happened", GOLD], ["Act", "adopt, adapt or abandon", RED]];
  return (
    <svg {...svgProps(200, "The Plan-Do-Study-Act quality improvement cycle")}>
      {st.map(([a, b, c], i) => {
        const x = (i % 2) * 182, y = Math.floor(i / 2) * 96;
        return (
          <g key={a}>
            <rect x={x} y={y} width={176} height={88} rx={12} fill={c} />
            <T x={x + 88} y={y + 40} size={20} weight={900} fill="#fff">{a}</T>
            <T x={x + 88} y={y + 62} size={11} weight={700} fill="#fff">{b}</T>
          </g>
        );
      })}
    </svg>
  );
}

export const FN_FIGURES = {
  vitalSigns: VitalSigns, positions: Positions, woundHealing: WoundHealing, pressureStages: PressureStages, oxygenDevices: OxygenDevices,
  triageColours: TriageColours, abcde: Abcde, disasterCycle: DisasterCycle,
  ethicsPrinciples: EthicsPrinciples, negligence: Negligence, mgmtFunctions: MgmtFunctions, leadershipStyles: LeadershipStyles, delegationRights: DelegationRights, pdsa: Pdsa,
};
