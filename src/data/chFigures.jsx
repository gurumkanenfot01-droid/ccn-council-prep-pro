// Drawn illustrations for the Child Health (GNS 312/321) lessons.
// Text wraps automatically so nothing is cut off at phone width.

const BLUE = "#4A9CD6", RED = "#D9534F", GOLD = "#D9A21B", GREEN = "#2FB673", ORANGE = "#E07B39", PURPLE = "#9B3B8E", PINK = "#E0607E", TEAL = "#1C93A8";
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

function Cards({ items, label, solid }) {
  let y = 0; const parts = [];
  items.forEach(([title, body, c], i) => {
    const lines = wrap(body, 52);
    const h = 30 + lines.length * 16 + 8;
    const fg = solid ? "#fff" : c, tx = solid ? "#fff" : "currentColor";
    parts.push(
      <g key={i}>
        <rect x={0} y={y} width={360} height={h} rx={10} fill={c} opacity={solid ? 1 : 0.15} stroke={c} strokeWidth="2" />
        <T x={12} y={y + 21} anchor="start" size={13.5} weight={900} fill={fg}>{title}</T>
        {lines.map((ln, k) => <T key={k} x={12} y={y + 40 + k * 16} anchor="start" size={12} weight={solid ? 600 : 500} fill={tx}>{ln}</T>)}
      </g>
    );
    y += h + 8;
  });
  return <svg {...svgProps(y, label)}>{parts}</svg>;
}

// Developmental milestones timeline.
function Milestones() {
  const m = [["6 weeks", "Social smile"], ["3 months", "Holds head up, follows objects"], ["6 months", "Rolls over, sits with support, reaches"], ["9 months", "Sits alone, crawls, stranger anxiety"], ["12 months", "Stands, first steps, 1–3 words"], ["18 months", "Walks well, 6–20 words, feeds self"], ["2 years", "Runs, 2-word phrases"], ["3 years", "Rides tricycle, short sentences"], ["5 years", "Skips, dresses self, counts"]];
  return (
    <svg {...svgProps(m.length * 38 + 6, "Key developmental milestones from 6 weeks to 5 years")}>
      <line x1={14} y1={12} x2={14} y2={m.length * 38 - 14} stroke="currentColor" strokeWidth="3" opacity="0.3" />
      {m.map(([age, what], i) => {
        const y = 14 + i * 38;
        return (
          <g key={age}>
            <circle cx={14} cy={y} r={9} fill={[PINK, ORANGE, GOLD, GREEN, TEAL, BLUE, PURPLE, RED, GREEN][i]} />
            <T x={34} y={y - 1} anchor="start" size={13} weight={900}>{age}</T>
            <T x={34} y={y + 15} anchor="start" size={11.5} weight={500}>{what}</T>
          </g>
        );
      })}
    </svg>
  );
}

// IMCI colour-coded classification.
function ImciColours() {
  return <Cards solid label="IMCI classification colours and what they mean" items={[
    ["PINK: urgent referral", "Any general danger sign or a severe classification (e.g. severe pneumonia, severe dehydration, severe malnutrition). Give the first dose of treatment and refer urgently.", RED],
    ["YELLOW: treat at the clinic", "Specific treatment and advice, e.g. oral amoxicillin for pneumonia, ORS Plan B for some dehydration, an antimalarial. Follow up in 2–5 days.", GOLD],
    ["GREEN: home care", "Simple advice and home treatment, e.g. cough or cold, no dehydration (Plan A). Teach the mother when to return immediately.", GREEN],
  ]} />;
}

// Fast breathing cut-offs by age.
function FastBreathing() {
  const r = [["Under 2 months", 60, PINK], ["2–12 months", 50, ORANGE], ["12 months – 5 years", 40, BLUE]];
  return (
    <svg {...svgProps(220, "Fast breathing cut-offs by age")}>
      <T x={0} y={14} anchor="start" size={12.5} weight={800}>Fast breathing = at or above (breaths/min)</T>
      {r.map(([a, n, c], i) => (
        <g key={a}>
          <T x={0} y={44 + i * 52} anchor="start" size={12.5} weight={800}>{a}</T>
          <rect x={0} y={52 + i * 52} width={n * 5} height={22} rx={6} fill={c} />
          <T x={n * 5 + 8} y={68 + i * 52} anchor="start" size={15} weight={900}>{n}</T>
        </g>
      ))}
      <T x={0} y={206} anchor="start" size={11.5} weight={600}>Count for a full minute while the child is calm.</T>
    </svg>
  );
}

// Dehydration plans A, B, C.
function DehydrationPlans() {
  return <Cards label="Treatment plans A, B and C for dehydration" items={[
    ["Plan A: no dehydration (home)", "Extra fluids: ORS after each loose stool (under 2 years 50–100 ml; 2–10 years 100–200 ml), continue breastfeeding and food, zinc for 10–14 days, return if worse.", GREEN],
    ["Plan B: some dehydration (clinic)", "ORS 75 ml/kg over 4 hours under observation, then reassess. Continue breastfeeding. Give zinc.", GOLD],
    ["Plan C: severe dehydration (urgent)", "IV Ringer's lactate 100 ml/kg. Under 12 months: 30 ml/kg in 1 hour then 70 ml/kg in 5 hours. 1–5 years: 30 ml/kg in 30 minutes then 70 ml/kg in 2½ hours. Reassess often.", RED],
  ]} />;
}

// MUAC tape.
function MuacTape() {
  return (
    <svg {...svgProps(170, "MUAC tape colour bands for children aged 6 to 59 months")}>
      <rect x={0} y={30} width={110} height={44} rx={6} fill={RED} />
      <rect x={110} y={30} width={80} height={44} fill={GOLD} />
      <rect x={190} y={30} width={170} height={44} rx={6} fill={GREEN} />
      <T x={55} y={57} size={13} weight={900} fill="#fff">RED</T>
      <T x={150} y={57} size={13} weight={900} fill="#fff">YELLOW</T>
      <T x={275} y={57} size={13} weight={900} fill="#fff">GREEN</T>
      <T x={110} y={22} size={11.5} weight={800}>11.5 cm</T>
      <T x={190} y={22} size={11.5} weight={800}>12.5 cm</T>
      <T x={55} y={96} size={11.5} weight={800} fill={RED}>&lt; 11.5 cm</T>
      <T x={55} y={112} size={11} weight={600}>Severe acute</T>
      <T x={55} y={126} size={11} weight={600}>malnutrition</T>
      <T x={150} y={96} size={11.5} weight={800} fill={GOLD}>11.5–12.4</T>
      <T x={150} y={112} size={11} weight={600}>Moderate</T>
      <T x={275} y={96} size={11.5} weight={800} fill={GREEN}>≥ 12.5 cm</T>
      <T x={275} y={112} size={11} weight={600}>Normal</T>
      <T x={180} y={160} size={11.5} weight={600}>Measure the left upper arm, midway between shoulder and elbow.</T>
    </svg>
  );
}

// Kwashiorkor vs marasmus.
function KwashMarasmus() {
  const k = ["Bilateral pitting oedema", "Moon face, may look plump", "Flaky-paint skin", "Thin, pale, sparse hair", "Miserable, apathetic", "Enlarged fatty liver"];
  const m = ["Severe wasting, no oedema", "\"Old man\" face", "Ribs and bones visible", "Loose skin folds", "Often alert and hungry", "Very low weight-for-height"];
  return (
    <svg {...svgProps(246, "Comparison of kwashiorkor and marasmus")}>
      <rect x={0} y={0} width={176} height={240} rx={12} fill={ORANGE} opacity="0.13" stroke={ORANGE} strokeWidth="2" />
      <rect x={184} y={0} width={176} height={240} rx={12} fill={PURPLE} opacity="0.13" stroke={PURPLE} strokeWidth="2" />
      <T x={88} y={24} size={14} weight={900} fill={ORANGE}>Kwashiorkor</T>
      <T x={88} y={40} size={10.5} weight={600}>mainly protein lack</T>
      <T x={272} y={24} size={14} weight={900} fill={PURPLE}>Marasmus</T>
      <T x={272} y={40} size={10.5} weight={600}>energy (calorie) lack</T>
      {k.map((t, i) => <T key={t} x={10} y={70 + i * 28} anchor="start" size={11.5} weight={600}>• {t}</T>)}
      {m.map((t, i) => <T key={t} x={192} y={70 + i * 28} anchor="start" size={11.5} weight={600}>• {t}</T>)}
    </svg>
  );
}

// Maintenance fluids (Holliday–Segar).
function MaintenanceFluids() {
  return (
    <svg {...svgProps(230, "Daily maintenance fluid for children by weight")}>
      {[["First 10 kg", "100 ml/kg/day", BLUE], ["Next 10 kg (11–20 kg)", "50 ml/kg/day", TEAL], ["Each kg above 20 kg", "20 ml/kg/day", GREEN]].map(([a, b, c], i) => (
        <g key={a}>
          <rect x={0} y={i * 54} width={360} height={46} rx={10} fill={c} />
          <T x={12} y={i * 54 + 28} anchor="start" size={13.5} weight={900} fill="#fff">{a}</T>
          <T x={348} y={i * 54 + 28} anchor="end" size={13.5} weight={900} fill="#fff">{b}</T>
        </g>
      ))}
      <T x={0} y={186} anchor="start" size={12.5} weight={800}>Example: 24 kg child</T>
      <T x={0} y={204} anchor="start" size={11.5} weight={600}>(10 × 100) + (10 × 50) + (4 × 20) = 1,000 + 500 + 80</T>
      <T x={0} y={222} anchor="start" size={11.5} weight={800}>= 1,580 ml/day ≈ 66 ml/hour</T>
    </svg>
  );
}

// Sickle cell crises.
function SickleCrises() {
  return <Cards label="Types of sickle cell crisis" items={[
    ["Vaso-occlusive (painful) crisis", "Sickled cells block small vessels: severe bone, chest or abdominal pain; hand–foot swelling (dactylitis) in infants. Commonest crisis.", RED],
    ["Acute chest syndrome", "Chest pain, fever, cough, low oxygen and new shadow on X-ray. Life-threatening: oxygen, antibiotics, transfusion.", ORANGE],
    ["Splenic sequestration", "Blood pools in a rapidly enlarging spleen: sudden pallor, weakness, shock. Urgent transfusion.", PURPLE],
    ["Aplastic crisis", "Bone marrow stops making red cells, often after parvovirus B19: severe anaemia with low reticulocytes.", BLUE],
    ["Triggers to avoid", "Dehydration, cold, infection, fever, low oxygen, stress and strenuous exercise.", GREEN],
  ]} />;
}

export const CH_FIGURES = {
  milestones: Milestones, imciColours: ImciColours, fastBreathing: FastBreathing, dehydrationPlans: DehydrationPlans,
  muacTape: MuacTape, kwashMarasmus: KwashMarasmus, maintenanceFluids: MaintenanceFluids, sickleCrises: SickleCrises,
};
