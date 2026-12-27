// Drawn illustrations for the Perioperative Nursing Illustrated II lessons.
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

function Spaulding() {
  return <Cards label="Spaulding classification of equipment" items={[
    ["Critical: sterilise", "Enters sterile tissue or blood vessels: surgical instruments, implants, needles, urinary catheters.", RED],
    ["Semi-critical: high-level disinfection", "Touches mucous membranes or broken skin: endoscopes, laryngoscope blades, vaginal specula. Sterilise if possible.", GOLD],
    ["Non-critical: clean or low-level disinfection", "Touches intact skin only: BP cuffs, stethoscopes, bedpans, theatre furniture.", GREEN],
  ]} />;
}

function Autoclave() {
  return <Cards arrows="poac" label="Steam sterilisation and its indicators" items={[
    ["Clean first", "Instruments must be cleaned and dried before sterilising; dirt protects microorganisms from steam.", BLUE],
    ["Pack and load", "Wrap or contain items, open hinges, do not overload so steam can reach every surface.", PURPLE],
    ["Cycle", "Common cycles: 121 °C for 15 minutes or 134 °C for 3 minutes (holding time), with air removed and items dried.", RED],
    ["Check indicators", "Chemical tape changes colour (shows exposure only); Bowie-Dick test daily for air removal; biological spores test proves sterility.", GOLD],
    ["Store", "Clean, dry, dust-free shelves; check packs are intact and dry and within date (event-related shelf life).", GREEN],
  ]} />;
}

function SterilMethods() {
  return <Compare label="Sterilisation and disinfection methods" cols={[
    ["Sterilisation", RED, ["Kills all microbes including spores", "Steam autoclave: most instruments", "Dry heat: glass, powders, oils", "Ethylene oxide: heat-sensitive plastics; needs aeration", "Low-temperature plasma (hydrogen peroxide)", "Gamma irradiation: factory single-use items"]],
    ["Disinfection", BLUE, ["Kills most microbes but not all spores", "Boiling 100 °C: not sterilisation", "Glutaraldehyde 2%: endoscopes (high level)", "Chlorine 0.5%: spills and surfaces", "Alcohol 70%: skin and small surfaces", "Chlorhexidine: skin antisepsis"]],
  ]} />;
}

function InstrumentGroups() {
  return <Cards label="Surgical instruments by function" items={[
    ["Cutting and dissecting", "Scalpel (blade sizes 10, 11, 15, 22), Mayo and Metzenbaum scissors.", RED],
    ["Grasping and holding", "Toothed and non-toothed dissecting forceps, Allis, Babcock (bowel), Lane's tissue forceps.", BLUE],
    ["Clamping (haemostats)", "Artery forceps such as Spencer Wells, Kocher's, mosquito forceps.", ORANGE],
    ["Retracting", "Langenbeck, Deaver, Morris, and self-retaining Balfour or Gelpi.", GREEN],
    ["Suturing", "Needle holders (Mayo-Hegar), sutures, staplers.", PURPLE],
    ["Suction and accessory", "Yankauer and Poole suction, towel clips, swab-holding forceps (Rampley).", TEAL],
  ]} />;
}

function WoundHealing() {
  return <Cards arrows="powh" label="Phases of wound healing" items={[
    ["Haemostasis (minutes)", "Vessels constrict, platelets plug and clot forms.", RED],
    ["Inflammation (days 1–4)", "Redness, warmth, swelling; white cells clear bacteria and debris.", ORANGE],
    ["Proliferation (days 4–21)", "Granulation tissue, new vessels and collagen fill the wound; edges contract and skin grows over.", GREEN],
    ["Maturation (3 weeks to 2 years)", "Collagen remodels; the scar becomes paler and stronger, reaching about 80% of normal strength.", BLUE],
  ]} />;
}

function Sutures() {
  return <Compare label="Absorbable vs non-absorbable sutures" cols={[
    ["Absorbable", GREEN, ["Broken down by the body", "Used for deep layers, bowel, uterus, subcuticular skin", "Polyglactin (Vicryl), polydioxanone (PDS), chromic catgut", "No removal needed"]],
    ["Non-absorbable", PURPLE, ["Stay until removed or permanently", "Used for skin, tendons, vessels, hernia repair", "Nylon, polypropylene (Prolene), silk, steel", "Skin sutures removed at 5–14 days"]],
  ]} />;
}

function Drains() {
  return <Cards label="Surgical drains" items={[
    ["Why", "Remove blood, pus, bile or air from a wound or cavity, preventing collection and infection.", BLUE],
    ["Open (passive)", "Corrugated or Penrose drain into a dressing or bag.", GOLD],
    ["Closed suction", "Redivac or Jackson-Pratt drain with a vacuum bottle; lower infection risk.", GREEN],
    ["Chest drain", "Underwater seal; bottle below chest level; never clamp routinely; watch swinging and bubbling.", PURPLE],
    ["Nursing care", "Secure, keep patent, record amount and colour, report more than about 100 ml/h of blood, remove as ordered.", RED],
  ]} />;
}

function PostopComplications() {
  return <Cards label="Post-operative complications by time" items={[
    ["Immediate (0–24 h)", "Primary haemorrhage, shock, airway obstruction, hypothermia, nausea and vomiting, pain.", RED],
    ["Early (1–7 days)", "Atelectasis and chest infection (day 1–3), urinary retention, paralytic ileus, wound infection (day 3–7), reactionary or secondary haemorrhage.", ORANGE],
    ["About days 5–10", "Wound dehiscence; deep vein thrombosis and pulmonary embolism (can happen any time to 6 weeks).", GOLD],
    ["Late (weeks to months)", "Incisional hernia, adhesions and bowel obstruction, keloid scar, chronic pain.", PURPLE],
  ]} />;
}

function SsiBundle() {
  return <Cards label="Surgical site infection prevention bundle" items={[
    ["Before", "Shower with soap; treat existing infections; do not shave (clip on the day if needed); stop smoking.", BLUE],
    ["Antibiotic", "Prophylactic antibiotic within 60 minutes before incision; repeat in long operations.", PURPLE],
    ["In theatre", "Chlorhexidine-alcohol skin prep, normal body temperature, blood glucose control, oxygen, few door openings.", GREEN],
    ["After", "Sterile dressing for 48 hours, aseptic wound care, hand hygiene, nutrition, early detection of infection.", GOLD],
  ]} />;
}

export const PO2_FIGURES = { spaulding: Spaulding, autoclave: Autoclave, sterilMethods: SterilMethods, instrumentGroups: InstrumentGroups, woundHealing: WoundHealing, sutures: Sutures, drains: Drains, postopComplications: PostopComplications, ssiBundle: SsiBundle };
