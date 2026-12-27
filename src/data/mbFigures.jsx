// Drawn illustrations for the Microbiology & Infection Control (GNS 124) lessons.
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

// Types of micro-organisms.
function MicrobeTypes() {
  return <Cards label="The main types of micro-organism" items={[
    ["Bacteria", "Single cells with no nucleus; cocci (round), bacilli (rods), spirilla. Gram-positive (purple) or Gram-negative (pink). Treated with antibiotics. E.g. Staph, Strep, E. coli, TB.", BLUE],
    ["Viruses", "Tiny; can only multiply inside living cells; not killed by antibiotics. E.g. HIV, hepatitis B, measles, Lassa, influenza.", RED],
    ["Fungi", "Yeasts and moulds. E.g. Candida (thrush), ringworm (tinea). Treated with antifungals.", GOLD],
    ["Protozoa", "Single-celled parasites. E.g. Plasmodium (malaria), Entamoeba (amoebic dysentery), Trichomonas.", PURPLE],
    ["Helminths (worms)", "Roundworm, hookworm, tapeworm, schistosoma. Treated with anthelmintics (albendazole, praziquantel).", GREEN],
  ]} />;
}

// Bacterial shapes.
function BacteriaShapes() {
  return (
    <svg {...svgProps(170, "Shapes of bacteria: cocci, bacilli and spirilla")}>
      {[[40, 50], [62, 50], [84, 50], [106, 50]].map(([x, y], i) => <circle key={i} cx={x} cy={y} r={10} fill={BLUE} />)}
      {[[40, 84], [60, 76], [52, 96], [74, 92], [66, 70]].map(([x, y], i) => <circle key={"g" + i} cx={x + 40} cy={y + 10} r={9} fill={BLUE} opacity="0.7" />)}
      <T x={70} y={20} size={12.5} weight={900}>Cocci (round)</T>
      <T x={70} y={140} size={10.5} weight={600}>chains = Strep</T>
      <T x={70} y={154} size={10.5} weight={600}>clusters = Staph</T>
      {[0, 1, 2].map(i => <rect key={i} x={160} y={40 + i * 30} width={50} height={16} rx={8} fill={ORANGE} />)}
      <T x={185} y={20} size={12.5} weight={900}>Bacilli (rods)</T>
      <T x={185} y={140} size={10.5} weight={600}>e.g. E. coli, TB,</T>
      <T x={185} y={154} size={10.5} weight={600}>Salmonella</T>
      <path d="M262 60 q10 -14 20 0 t20 0 t20 0 t20 0" stroke={GREEN} strokeWidth="6" fill="none" strokeLinecap="round" />
      <path d="M262 100 q10 -14 20 0 t20 0 t20 0 t20 0" stroke={GREEN} strokeWidth="6" fill="none" strokeLinecap="round" />
      <T x={302} y={20} size={12.5} weight={900}>Spirilla</T>
      <T x={302} y={140} size={10.5} weight={600}>e.g. syphilis</T>
      <T x={302} y={154} size={10.5} weight={600}>(Treponema)</T>
    </svg>
  );
}

// Chain of infection.
function ChainOfInfection() {
  const links = [["Infectious agent", "the germ", RED], ["Reservoir", "where it lives", ORANGE], ["Portal of exit", "how it leaves", GOLD], ["Mode of transmission", "how it travels", GREEN], ["Portal of entry", "how it gets in", TEAL], ["Susceptible host", "who it infects", PURPLE]];
  const cx = 180, cy = 160, r = 118;
  return (
    <svg {...svgProps(330, "The six links in the chain of infection")}>
      <circle cx={cx} cy={cy} r={r} fill="none" stroke="currentColor" strokeWidth="2" strokeDasharray="6 6" opacity="0.4" />
      <T x={cx} y={cy - 6} size={12} weight={900}>Break any link</T>
      <T x={cx} y={cy + 10} size={12} weight={900}>to stop infection</T>
      {links.map(([a, b, c], i) => {
        const ang = -Math.PI / 2 + i * Math.PI / 3;
        const x = cx + r * Math.cos(ang), y = cy + r * Math.sin(ang);
        return (
          <g key={a}>
            <rect x={x - 58} y={y - 22} width={116} height={44} rx={10} fill={c} />
            {wrap(a, 16).map((l, k, arr) => <T key={k} x={x} y={y - (arr.length > 1 ? 7 : 2) + k * 13} size={11} weight={900} fill="#fff">{l}</T>)}
            <T x={x} y={y + 16} size={9.5} weight={600} fill="#fff">{b}</T>
          </g>
        );
      })}
    </svg>
  );
}

// Types of immunity.
function ImmunityTypes() {
  return <Cards label="Types of immunity" items={[
    ["Innate (non-specific)", "Present from birth: skin, mucous membranes, stomach acid, cilia, fever, inflammation, phagocytes. Acts fast against any germ.", GREEN],
    ["Adaptive (specific)", "Learned: B cells make antibodies, T cells kill infected cells; leaves memory so the second attack is faster.", BLUE],
    ["Active natural / active artificial", "Body makes its own antibodies after infection (natural) or a vaccine (artificial). Long-lasting.", PURPLE],
    ["Passive natural / passive artificial", "Ready-made antibodies from mother via placenta and breast milk (natural) or by injection, e.g. tetanus immunoglobulin, anti-rabies serum (artificial). Short-lived.", ORANGE],
  ]} />;
}

// Five moments of hand hygiene.
function FiveMoments() {
  const m = [["1", "Before touching a patient"], ["2", "Before a clean or aseptic procedure"], ["3", "After body fluid exposure risk"], ["4", "After touching a patient"], ["5", "After touching patient surroundings"]];
  return (
    <svg {...svgProps(m.length * 44 + 30, "The WHO five moments for hand hygiene")}>
      {m.map(([n, t], i) => (
        <g key={n}>
          <circle cx={22} cy={i * 44 + 20} r={18} fill={[BLUE, GREEN, RED, ORANGE, PURPLE][i]} />
          <T x={22} y={i * 44 + 26} size={16} weight={900} fill="#fff">{n}</T>
          <T x={50} y={i * 44 + 25} anchor="start" size={13} weight={700}>{t}</T>
        </g>
      ))}
      <T x={0} y={m.length * 44 + 20} anchor="start" size={11.5} weight={700}>Rub 20–30 s · Wash with soap 40–60 s (if visibly dirty).</T>
    </svg>
  );
}

// PPE donning and doffing.
function PpeOrder() {
  const on = ["Hand hygiene", "Gown", "Mask / respirator", "Goggles / face shield", "Gloves"];
  const off = ["Gloves", "Hand hygiene", "Goggles / face shield", "Gown", "Mask (outside room)", "Hand hygiene"];
  return (
    <svg {...svgProps(268, "Order for putting on and taking off PPE")}>
      <rect x={0} y={0} width={176} height={264} rx={12} fill={GREEN} opacity="0.13" stroke={GREEN} strokeWidth="2" />
      <rect x={184} y={0} width={176} height={264} rx={12} fill={RED} opacity="0.13" stroke={RED} strokeWidth="2" />
      <T x={88} y={26} size={14} weight={900} fill={GREEN}>Putting ON</T>
      <T x={272} y={26} size={14} weight={900} fill={RED}>Taking OFF</T>
      {on.map((t, i) => <T key={t} x={12} y={60 + i * 34} anchor="start" size={12} weight={700}>{i + 1}. {t}</T>)}
      {off.map((t, i) => <T key={t + i} x={196} y={60 + i * 34} anchor="start" size={12} weight={700}>{i + 1}. {t}</T>)}
    </svg>
  );
}

// Transmission-based precautions.
function Precautions() {
  return <Cards label="Standard and transmission-based precautions" items={[
    ["Standard precautions: EVERY patient", "Hand hygiene, PPE for expected contact with blood or body fluids, safe sharps, respiratory hygiene, clean equipment and environment, safe waste and linen.", BLUE],
    ["Contact precautions", "MRSA, C. difficile, infectious diarrhoea, scabies: gloves and apron/gown, dedicated equipment, single room or cohort.", ORANGE],
    ["Droplet precautions", "Influenza, meningococcal meningitis, pertussis, diphtheria: surgical mask within 1–2 m, single room or cohort.", GOLD],
    ["Airborne precautions", "Pulmonary TB, measles, chickenpox: N95 respirator, single well-ventilated (negative-pressure) room, door closed.", RED],
  ]} />;
}

// Spaulding classification.
function Spaulding() {
  return <Cards label="Spaulding classification for decontaminating equipment" items={[
    ["Critical: enters sterile tissue or blood", "Surgical instruments, needles, urinary catheters, IV cannulas → STERILISATION (autoclave).", RED],
    ["Semi-critical: touches mucous membranes", "Endoscopes, vaginal speculums, laryngoscope blades → HIGH-LEVEL DISINFECTION (or sterilisation).", GOLD],
    ["Non-critical: touches intact skin", "BP cuffs, stethoscopes, bedpans, thermometers → CLEANING and low-level disinfection.", GREEN],
  ]} />;
}

// Healthcare waste colour coding.
function WasteColours() {
  const w = [["Black bag", "General (non-infectious) waste: paper, food, packaging", "#333"], ["Yellow / red bag", "Infectious waste: dressings, blood-soaked items, swabs (follow local code)", GOLD], ["Sharps box", "Needles, blades, broken ampoules: puncture-proof, close at ¾ full", RED], ["Cytotoxic / pharmaceutical", "Labelled bins for chemotherapy and expired drugs", PURPLE]];
  return (
    <svg {...svgProps(w.length * 58 + 4, "Colour coding for healthcare waste")}>
      {w.map(([a, b, c], i) => (
        <g key={a}>
          <rect x={0} y={i * 58} width={50} height={50} rx={8} fill={c} />
          <T x={60} y={i * 58 + 20} anchor="start" size={13} weight={900}>{a}</T>
          {wrap(b, 44).map((l, k) => <T key={k} x={60} y={i * 58 + 36 + k * 13} anchor="start" size={11} weight={500}>{l}</T>)}
        </g>
      ))}
    </svg>
  );
}

// Outbreak diseases in Nigeria.
function OutbreakDiseases() {
  return <Cards label="Important outbreak-prone diseases in Nigeria" items={[
    ["Lassa fever", "Rats (Mastomys) and body fluids. Fever, sore throat, bleeding. Strict barrier nursing; early ribavirin. Report at once to NCDC.", RED],
    ["Cholera", "Contaminated water. Profuse rice-water diarrhoea. Rapid ORS/IV fluids, safe water, hygiene.", BLUE],
    ["Meningococcal meningitis", "Droplets; dry season in the north. Fever, stiff neck, rash. Ceftriaxone, contact prophylaxis, vaccination.", PURPLE],
    ["Measles and diphtheria", "Airborne/droplet; low vaccine coverage. Isolate, vitamin A for measles, antitoxin for diphtheria, vaccinate.", ORANGE],
    ["Mpox, yellow fever, Ebola", "Report suspected cases; isolate; use full PPE for viral haemorrhagic fevers.", GREY],
  ]} />;
}

export const MB_FIGURES = {
  microbeTypes: MicrobeTypes, bacteriaShapes: BacteriaShapes, chainOfInfection: ChainOfInfection, immunityTypes: ImmunityTypes,
  fiveMoments: FiveMoments, ppeOrder: PpeOrder, precautions: Precautions, spaulding: Spaulding, wasteColours: WasteColours, outbreakDiseases: OutbreakDiseases,
};
