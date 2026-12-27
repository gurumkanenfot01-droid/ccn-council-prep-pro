// Drawn illustrations for the Perioperative Nursing illustrated lessons.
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

// Theatre zones as nested rectangles.
function TheatreZones() {
  const z = [["Outer (unrestricted) zone", "reception, changing rooms, offices: street clothes allowed at entry", GREY], ["Clean (semi-restricted) zone", "corridors, recovery, stores: theatre clothes and caps", BLUE], ["Restricted zone", "anaesthetic room, scrub area, sterile stores: masks in use", GREEN], ["Aseptic zone", "operating room and sterile field: scrubbed team only", RED]];
  return (
    <svg {...svgProps(346, "The four zones of the operating theatre suite")}>
      {z.map(([a, b, c], i) => {
        const pad = i * 26;
        return <rect key={a} x={pad} y={pad} width={360 - pad * 2} height={220 - pad * 2} rx={14} fill={c} opacity={0.12 + i * 0.08} stroke={c} strokeWidth="2" />;
      })}
      <T x={180} y={116} size={14} weight={900} fill={RED}>Sterile field</T>
      {z.map(([a, b, c], i) => (
        <g key={a + "k"}>
          <rect x={0} y={232 + i * 24} width={14} height={14} rx={3} fill={c} />
          <T x={22} y={244 + i * 24} anchor="start" size={11.5} weight={800}>{a}</T>
        </g>
      ))}
      <T x={0} y={340} anchor="start" size={10.5} weight={600}>Movement is one-way: clean to dirty, never back.</T>
    </svg>
  );
}

function WhoChecklist() {
  return <Cards arrows="wc" label="WHO surgical safety checklist: sign in, time out, sign out" items={[
    ["SIGN IN: before induction of anaesthesia", "Identity, site, procedure and consent confirmed; site marked; anaesthesia safety check; pulse oximeter on; allergies; difficult airway or aspiration risk; risk of blood loss > 500 ml (7 ml/kg in children).", BLUE],
    ["TIME OUT: before skin incision", "All team members introduce themselves; confirm patient, site and procedure; antibiotic prophylaxis within 60 minutes; anticipated critical events; imaging displayed; sterility confirmed.", GOLD],
    ["SIGN OUT: before the patient leaves theatre", "Procedure recorded; instrument, swab and needle counts correct; specimen labelled (read aloud); equipment problems; key concerns for recovery.", GREEN],
  ]} />;
}

function ScrubSteps() {
  return <Cards arrows="ss" label="Surgical scrub, gowning and gloving sequence" items={[
    ["1 · Prepare", "Nails short, no jewellery, cap and mask on; check sterile packs; wash hands and forearms first.", GREY],
    ["2 · Surgical hand antisepsis", "Scrub or rub fingertips to elbows with chlorhexidine or povidone-iodine for the manufacturer's time (usually 2–5 min); hands kept above elbows.", BLUE],
    ["3 · Dry", "Sterile towel, one side per arm, fingertips to elbows, without touching the body.", TEAL],
    ["4 · Gown", "Lift gown by the inside neck, let it unfold, insert arms; circulating nurse ties the back.", PURPLE],
    ["5 · Closed gloving", "Hands stay inside the sleeves while gloves are put on, so bare skin never touches the outside of the gown or gloves.", GREEN],
  ]} />;
}

function SterileFieldRules() {
  return <Cards label="Rules of the sterile field" items={[
    ["Only sterile touches sterile", "Scrubbed staff touch only sterile items; the circulating nurse opens packs without reaching over the field.", GREEN],
    ["Gowns are sterile in front only", "From chest to table level and the sleeves to 5 cm above the elbow. Back, below the waist and above the shoulders are not sterile.", BLUE],
    ["Table edges are not sterile", "Only the top surface of a draped table is sterile; anything hanging over the edge is contaminated.", GOLD],
    ["Keep the field in view", "Never turn your back on the field or leave it unattended; stay face-to-face when passing.", ORANGE],
    ["If in doubt, it is contaminated", "Wet strike-through, a hole, or a dropped item means replace it at once.", RED],
  ]} />;
}

function PositionInjury() {
  return <Cards label="Theatre positions and the injuries they can cause" items={[
    ["Supine", "Pressure on occiput, sacrum and heels; arm boards at less than 90° to avoid brachial plexus stretch; ulnar nerve at the elbow.", BLUE],
    ["Lithotomy", "Lift and lower both legs together; padded stirrups to protect the common peroneal nerve; hip and back strain; drop in BP when legs come down.", PURPLE],
    ["Prone", "Eyes, face and breasts/genitals at risk; chest supports so the abdomen hangs free for breathing; protect the airway.", ORANGE],
    ["Lateral", "Axillary roll to protect the brachial plexus; pad the lower leg and ear; secure with supports.", GREEN],
    ["Trendelenburg / reverse", "Head-down raises intracranial pressure and limits breathing; head-up risks low BP; use shoulder supports carefully.", RED],
  ]} />;
}

function DiathermyTypes() {
  return (
    <svg {...svgProps(240, "Monopolar and bipolar diathermy compared")}>
      <rect x={0} y={0} width={176} height={200} rx={12} fill={ORANGE} opacity="0.13" stroke={ORANGE} strokeWidth="2" />
      <rect x={184} y={0} width={176} height={200} rx={12} fill={BLUE} opacity="0.13" stroke={BLUE} strokeWidth="2" />
      <T x={88} y={26} size={14} weight={900} fill={ORANGE}>Monopolar</T>
      <T x={272} y={26} size={14} weight={900} fill={BLUE}>Bipolar</T>
      {["Current flows from the pen", "through the patient's body", "to a return electrode (plate)", "Plate: clean, dry, hairless,", "fleshy area near the site;", "away from bony prominences", "and metal implants"].map((t, i) => <T key={t} x={10} y={54 + i * 20} anchor="start" size={11} weight={600}>{t}</T>)}
      {["Current flows only between", "the two tips of the forceps", "No return plate needed", "Safer near pacemakers and", "in fingers, penis and", "paediatric surgery"].map((t, i) => <T key={t} x={194} y={54 + i * 20} anchor="start" size={11} weight={600}>{t}</T>)}
      <T x={180} y={222} size={11.5} weight={800}>Keep the active pen in an insulated quiver when not in use.</T>
    </svg>
  );
}

function FireTriangle() {
  return (
    <svg {...svgProps(304, "The theatre fire triangle")}>
      <path d="M180 50 L310 220 L50 220 Z" fill={RED} opacity="0.12" stroke={RED} strokeWidth="4" />
      <T x={180} y={160} size={18} weight={900} fill={RED}>FIRE</T>
      <T x={180} y={20} size={13} weight={900} fill={GOLD}>Fuel</T>
      <T x={180} y={38} size={10.5} weight={600}>alcohol skin prep, drapes, gauze, hair</T>
      <T x={50} y={242} size={13} weight={900} fill={ORANGE}>Ignition</T>
      <T x={86} y={258} size={10.5} weight={600}>diathermy, lasers, light cables</T>
      <T x={310} y={242} size={13} weight={900} fill={BLUE}>Oxidiser</T>
      <T x={300} y={258} size={10.5} weight={600}>oxygen, nitrous oxide</T>
      <T x={180} y={282} size={11} weight={700}>Remove one side and fire cannot start: let alcohol</T>
      <T x={180} y={298} size={11} weight={700}>prep dry, reduce O₂ near the field, holster the pen.</T>
    </svg>
  );
}

function CountTimes() {
  return <Cards arrows="ct" label="When swabs, sharps and instruments are counted" items={[
    ["Before the operation starts", "Baseline count by the scrub and circulating nurse together, aloud, and recorded on the count board.", BLUE],
    ["Before closing a cavity", "e.g. before closing the peritoneum, uterus or chest.", GOLD],
    ["Before closing the wound (skin)", "Final count; surgeon is told the result.", GREEN],
    ["Whenever staff change or items are added", "Any discrepancy: stop, search the field, floor and bins; X-ray if still missing; document and report.", RED],
  ]} />;
}

function Aldrete() {
  const r = [["Activity", "moves 4 limbs = 2", "2 limbs = 1", "none = 0"], ["Respiration", "deep breath, cough = 2", "shallow/limited = 1", "apnoeic = 0"], ["Circulation", "BP ± 20% of pre-op = 2", "± 20–50% = 1", "> 50% = 0"], ["Consciousness", "fully awake = 2", "rousable = 1", "not responding = 0"], ["SpO₂ (colour)", "> 92% on air = 2", "needs O₂ = 1", "< 90% on O₂ = 0"]];
  return (
    <svg {...svgProps(r.length * 46 + 56, "The modified Aldrete recovery score")}>
      {r.map(([a, b, c, d], i) => (
        <g key={a}>
          <rect x={0} y={i * 46} width={360} height={42} rx={8} fill={[GREEN, BLUE, RED, PURPLE, TEAL][i]} opacity="0.15" />
          <T x={8} y={i * 46 + 17} anchor="start" size={12.5} weight={900}>{a}</T>
          <T x={8} y={i * 46 + 34} anchor="start" size={10} weight={600}>{b} · {c} · {d}</T>
        </g>
      ))}
      <rect x={0} y={r.length * 46 + 4} width={360} height={46} rx={10} fill={GREEN} />
      <T x={180} y={r.length * 46 + 24} size={13} weight={900} fill="#fff">Maximum 10. A score of 9 or more</T>
      <T x={180} y={r.length * 46 + 41} size={12} weight={700} fill="#fff">is usually needed for discharge from PACU</T>
    </svg>
  );
}

function PacuProblems() {
  return <Cards label="Common problems in the recovery room (PACU)" items={[
    ["Airway obstruction", "Tongue falling back, laryngospasm, secretions: jaw thrust, suction, oxygen, call the anaesthetist.", RED],
    ["Hypoxia and hypoventilation", "Residual anaesthetic or opioid, pain limiting breathing: oxygen, sit up, reversal if prescribed.", ORANGE],
    ["Hypotension and bleeding", "Check drains and wound, pulse and BP, fluid balance; report rising pulse and falling BP.", PURPLE],
    ["Pain", "Assess with a pain score; give prescribed analgesia; reassess.", GOLD],
    ["PONV (nausea and vomiting)", "Antiemetics, position on side if drowsy, protect the airway.", GREEN],
    ["Hypothermia and shivering", "Warm blankets or forced-air warmer; shivering increases oxygen use.", BLUE],
  ]} />;
}

export const PO_FIGURES = {
  theatreZones: TheatreZones, whoChecklist: WhoChecklist, scrubSteps: ScrubSteps, sterileFieldRules: SterileFieldRules,
  positionInjury: PositionInjury, diathermyTypes: DiathermyTypes, fireTriangle: FireTriangle, countTimes: CountTimes,
  aldrete: Aldrete, pacuProblems: PacuProblems,
};
