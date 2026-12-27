// Drawn illustrations for the Midwifery Illustrated II lessons.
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

function FetalDevelopment() {
  return <Cards arrows="mwfd" label="Fertilisation and fetal development" items={[
    ["Fertilisation (day 0)", "Sperm meets ovum in the ampulla of the fallopian tube, forming a zygote.", PURPLE],
    ["Implantation (days 6–10)", "The blastocyst embeds in the endometrium (decidua); hCG is made, so a pregnancy test turns positive.", BLUE],
    ["Embryo (weeks 3–8)", "All major organs form. This is when drugs, infections and radiation cause the worst birth defects.", RED],
    ["Fetus (week 9 to birth)", "Organs grow and mature. Heart beat seen on scan at about 6 weeks; movements (quickening) felt at 16–20 weeks.", GREEN],
    ["Viability", "Lungs make surfactant from about 24 weeks; term is 37–42 weeks.", GOLD],
  ]} />;
}

function PregnancyChanges() {
  return <Cards label="Physiological changes of pregnancy" items={[
    ["Blood and heart", "Plasma volume rises about 50%, more than red cells, so haemoglobin falls (physiological anaemia). Cardiac output rises 30–50%.", RED],
    ["Breathing", "Tidal volume rises; the woman may feel short of breath. The diaphragm is pushed up.", BLUE],
    ["Kidneys", "Blood flow and filtration rise, so she passes urine often; ureters dilate, raising UTI risk.", TEAL],
    ["Gut", "Progesterone relaxes smooth muscle: heartburn, constipation, nausea in early pregnancy.", GOLD],
    ["Skin and body", "Linea nigra, chloasma, striae; weight gain about 10–12 kg; a clotting tendency rises.", PURPLE],
  ]} />;
}

function ApsCompare() {
  return <Compare label="Placenta praevia vs placental abruption" cols={[
    ["Placenta praevia", BLUE, ["Placenta lies low, over or near the cervix", "Painless, bright red, recurrent bleeding", "Uterus soft, not tender", "Fetal parts easy to feel; often malpresentation", "Bleeding matches shock", "NO vaginal exam: scan first"]],
    ["Abruption", RED, ["Normal placenta separates before birth", "Painful, dark bleeding, may be hidden", "Uterus hard, woody and tender", "Fetal parts hard to feel; fetal distress", "Shock worse than visible loss", "Risk of DIC; urgent delivery"]],
  ]} />;
}

function CordProlapse() {
  return <Cards arrows="mwcp" label="Cord prolapse: emergency actions" items={[
    ["Recognise", "Cord seen or felt below the presenting part after the membranes rupture; fetal heart slows.", ORANGE],
    ["Call for help", "Emergency bell; prepare for immediate delivery (usually caesarean).", RED],
    ["Relieve pressure", "Knee-chest or exaggerated Sims' position; push the presenting part up with fingers or fill the bladder with 500 ml saline.", BLUE],
    ["Protect the cord", "Handle as little as possible; do not push it back. Keep it warm and moist.", GOLD],
    ["Deliver", "Caesarean section, or assisted vaginal birth if fully dilated and birth is quick.", GREEN],
  ]} />;
}

function ShoulderDystocia() {
  return <Cards label="Shoulder dystocia: HELPERR" items={[
    ["H: Help", "Call for help: senior midwife, obstetrician, paediatrician. Note the time the head delivered.", RED],
    ["E: Evaluate for episiotomy", "Episiotomy gives room for hands; it does not free the shoulder by itself.", ORANGE],
    ["L: Legs (McRoberts)", "Flex and abduct the mother's legs onto her abdomen. Solves many cases.", GOLD],
    ["P: Pressure (suprapubic)", "Press above the pubic bone behind the baby's anterior shoulder. Never fundal pressure.", GREEN],
    ["E: Enter (internal manoeuvres)", "Rotate the shoulders (Rubin, Woods' screw).", BLUE],
    ["R: Remove posterior arm", "Deliver the posterior arm to reduce the shoulder width.", PURPLE],
    ["R: Roll", "Roll onto all fours (Gaskin) and try again.", TEAL],
  ]} />;
}

function ObstructedLabour() {
  return <Cards arrows="mwol" label="Obstructed labour and its complications" items={[
    ["Causes", "Big baby, small or contracted pelvis (cephalopelvic disproportion), malpresentation (brow, shoulder), hydrocephalus.", ORANGE],
    ["Signs", "Long labour, no descent, caput and moulding, Bandl's ring, dehydration, fever, fetal distress.", GOLD],
    ["Complications", "Uterine rupture, fistula, sepsis, PPH, fetal death.", RED],
    ["VVF", "Pressure of the head on the bladder causes tissue death and a hole: constant leaking of urine. Prevent with partograph use and early referral.", PURPLE],
    ["Action", "IV fluids, catheter, antibiotics, urgent referral for caesarean section.", GREEN],
  ]} />;
}

function PuerperalSepsis() {
  return <Cards label="Puerperal sepsis" items={[
    ["Definition", "Infection of the genital tract from rupture of membranes up to 42 days after birth.", PURPLE],
    ["Risks", "Prolonged rupture of membranes, long labour, many vaginal exams, caesarean, retained products, poor hygiene, anaemia.", ORANGE],
    ["Signs", "Fever of 38 °C or more, lower abdominal pain, offensive lochia, tender uterus that is not involuting, fast pulse.", RED],
    ["Care", "Blood cultures, IV antibiotics within 1 hour, fluids, remove retained products, monitor with MEOWS.", GREEN],
    ["Prevent", "Hand hygiene, clean birth kit, limited vaginal exams, perineal care, early treatment of infection.", BLUE],
  ]} />;
}

function Pmtct() {
  return <Cards label="Preventing mother-to-child transmission of HIV" items={[
    ["Test", "Offer HIV testing to every pregnant woman at booking (opt-out) and test partners.", BLUE],
    ["Treat the mother", "Lifelong antiretroviral therapy (ART) started at once, whatever the CD4 count; aim for an undetectable viral load.", GREEN],
    ["During labour", "Avoid artificial rupture of membranes, episiotomy and instrumental delivery when possible.", GOLD],
    ["The baby", "Nevirapine (with or without zidovudine) prophylaxis; early infant diagnosis by PCR at 6 weeks.", PURPLE],
    ["Feeding", "Exclusive breastfeeding for 6 months while the mother takes ART; avoid mixed feeding.", TEAL],
  ]} />;
}

function BishopScore() {
  const r = [["Dilatation (cm)", "0", "1–2", "3–4", "5+"], ["Length (cm)", "3", "2", "1", "0"], ["Station", "−3", "−2", "−1/0", "+1/+2"], ["Consistency", "Firm", "Medium", "Soft", "–"], ["Position", "Post.", "Mid", "Ant.", "–"]];
  const w = [104, 64, 64, 64, 64];
  const xs = w.map((_, i) => w.slice(0, i).reduce((a, b) => a + b, 0));
  return (
    <svg {...svgProps(36 + r.length * 30 + 30, "Bishop score")}>
      {["Score", "0", "1", "2", "3"].map((h, i) => (<g key={h}><rect x={xs[i]} y={0} width={w[i] - 2} height={30} rx={5} fill={PURPLE} /><T x={xs[i] + w[i] / 2} y={20} size={12} weight={900} fill="#fff">{h}</T></g>))}
      {r.map((row, j) => row.map((c, i) => (
        <g key={j + "-" + i}>
          <rect x={xs[i]} y={34 + j * 30} width={w[i] - 2} height={28} rx={5} fill={i ? BLUE : GREY} opacity={i ? 0.15 : 0.25} />
          <T x={i ? xs[i] + w[i] / 2 : xs[i] + 6} y={53 + j * 30} anchor={i ? "middle" : "start"} size={11} weight={i ? 600 : 800}>{c}</T>
        </g>
      )))}
      <T x={0} y={34 + r.length * 30 + 20} anchor="start" size={11.5} weight={800}>Score 8 or more: cervix favourable for induction.</T>
    </svg>
  );
}

function CaesareanCare() {
  return <Cards arrows="mwcs" label="Care around caesarean section" items={[
    ["Before", "Consent, fasting, antacid (omeprazole), blood group and crossmatch, catheter, shave if needed, remove jewellery.", BLUE],
    ["In theatre", "Left lateral tilt, prophylactic antibiotic before skin incision, oxytocin after the baby is delivered.", PURPLE],
    ["Recovery", "Airway, vital signs, wound and lochia checks, fundus, urine output, pain relief.", GOLD],
    ["After", "Early mobilisation and thromboprophylaxis, early breastfeeding, wound care, remove the catheter after 12–24 hours.", GREEN],
    ["Advice", "Rest, no heavy lifting for 6 weeks, family planning, report fever, wound discharge or heavy bleeding.", TEAL],
  ]} />;
}

export const MW2_FIGURES = { fetalDevelopment: FetalDevelopment, pregnancyChanges: PregnancyChanges, apsCompare: ApsCompare, cordProlapse: CordProlapse, shoulderDystocia: ShoulderDystocia, obstructedLabour: ObstructedLabour, puerperalSepsis: PuerperalSepsis, pmtct: Pmtct, bishopScore: BishopScore, caesareanCare: CaesareanCare };
