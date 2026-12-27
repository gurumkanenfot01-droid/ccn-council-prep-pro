// Drawn illustrations for Medical-Surgical by Body System, part 2
// (diabetes, gut and liver, brain and nerves, bones, cancer care).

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

function Compare({ left, right, label, note }) {
  const lineH = 13;
  const colLines = ([, , items]) => items.map(it => wrap(it, 24));
  const L = colLines(left), R = colLines(right);
  const rowH = L.map((l, i) => Math.max(l.length, (R[i] || []).length) * lineH + 12);
  const bodyH = rowH.reduce((a, b) => a + b, 0);
  const h = 44 + bodyH + 8 + (note ? 24 : 0);
  const col = (x, [head, c], lines) => {
    let y = 58;
    return (
      <g>
        <rect x={x} y={0} width={176} height={44 + bodyH + 8} rx={12} fill={c} opacity="0.13" stroke={c} strokeWidth="2" />
        <T x={x + 88} y={28} size={14} weight={900} fill={c}>{head}</T>
        {lines.map((ls, i) => { const g = ls.map((l, k) => <T key={i + "-" + k} x={x + (k ? 19 : 10)} y={y + k * lineH} anchor="start" size={11.5} weight={600}>{k ? l : "• " + l}</T>); y += rowH[i]; return g; })}
      </g>
    );
  };
  return (
    <svg {...svgProps(h, label)}>
      {col(0, left, L)}{col(184, right, R)}
      {note && <T x={180} y={h - 6} size={11.5} weight={700}>{note}</T>}
    </svg>
  );
}

function DiabetesTypes() {
  return <Compare label="Type 1 and type 2 diabetes compared" note="Both: thirst, passing much urine, tiredness, weight loss, infections."
    left={["Type 1", BLUE, ["Usually children and young adults", "Autoimmune: no insulin made", "Sudden onset, often with DKA", "Insulin needed for life", "Usually thin"]]}
    right={["Type 2", ORANGE, ["Usually over 40 (now younger)", "Insulin resistance", "Slow onset; often found by chance", "Diet, exercise, tablets, then insulin", "Linked with obesity, inactivity"]]} />;
}

function HypoHyper() {
  return <Compare label="Hypoglycaemia and hyperglycaemia compared" note="If unsure, check glucose; treat low sugar first."
    left={["Hypo (< 4 mmol/l)", RED, ["Sudden onset (minutes)", "Sweating, shaking, pale", "Hunger, palpitations", "Confusion, odd behaviour, fits", "Treat: 15–20 g fast sugar"]]}
    right={["Hyper (high glucose)", PURPLE, ["Gradual onset (hours–days)", "Thirst, passing much urine", "Dry skin, dehydration", "DKA: deep breathing, fruity breath, vomiting", "Treat: fluids, insulin"]]} />;
}

function InsulinTypes() {
  const r = [["Rapid-acting", "lispro, aspart", "onset 15 min, lasts 3–5 h", 60, GREEN], ["Short-acting (soluble)", "Actrapid", "onset 30 min, lasts 6–8 h", 110, BLUE], ["Intermediate", "NPH / Insulatard", "onset 1–2 h, lasts 12–18 h", 200, GOLD], ["Pre-mixed", "Mixtard 30/70", "short + intermediate", 200, ORANGE], ["Long-acting", "glargine, detemir", "lasts about 24 h, no peak", 300, PURPLE]];
  return (
    <svg {...svgProps(r.length * 50 + 10, "Types of insulin and how long they act")}>
      {r.map(([a, b, c, w, col], i) => (
        <g key={a}>
          <rect x={0} y={i * 50} width={w + 60} height={22} rx={6} fill={col} />
          <T x={8} y={i * 50 + 16} anchor="start" size={12} weight={900} fill="#fff">{a}</T>
          <T x={0} y={i * 50 + 38} anchor="start" size={11} weight={600}>{b} · {c}</T>
        </g>
      ))}
    </svg>
  );
}

function FootCare() {
  return <Cards label="Diabetic foot care teaching" items={[
    ["Look every day", "Check feet daily (use a mirror) for cuts, blisters, cracks, colour change or swelling. Numb feet cannot feel injury.", RED],
    ["Wash and dry", "Wash daily in lukewarm water (test with elbow), dry well between toes, moisturise but not between toes.", BLUE],
    ["Never barefoot", "Wear well-fitting shoes and clean socks; check inside shoes before wearing.", GREEN],
    ["Nails and corns", "Cut nails straight across; do not cut corns or use corn plasters; see a health worker.", GOLD],
    ["Report early", "Any wound, redness or swelling needs prompt care: diabetic ulcers can lead to amputation.", PURPLE],
  ]} />;
}

function JaundiceTypes() {
  return <Cards label="Pre-hepatic, hepatic and post-hepatic jaundice" items={[
    ["Pre-hepatic (haemolytic)", "Too many red cells broken down: sickle cell crisis, malaria, G6PD deficiency. Unconjugated bilirubin; normal-coloured urine.", GOLD],
    ["Hepatic (hepatocellular)", "Liver cells damaged: hepatitis A/B/C, alcohol, drugs, cirrhosis. Dark urine; liver enzymes high.", ORANGE],
    ["Post-hepatic (obstructive)", "Bile flow blocked: gallstones, cancer of the head of the pancreas. Dark urine, PALE stools, itching.", GREEN],
  ]} />;
}

function Cirrhosis() {
  return <Cards label="Complications of liver cirrhosis" items={[
    ["Portal hypertension", "Raised pressure in the portal vein → oesophageal varices (vomiting blood), big spleen, ascites.", RED],
    ["Ascites and oedema", "Low albumin and salt retention → fluid in the abdomen. Daily weight, girth, salt restriction, diuretics.", BLUE],
    ["Hepatic encephalopathy", "Ammonia builds up → confusion, flapping tremor, coma. Lactulose, treat triggers (bleeding, infection, constipation).", PURPLE],
    ["Bleeding and jaundice", "Fewer clotting factors and low platelets; bilirubin not cleared.", GOLD],
    ["Liver cancer", "Higher risk, especially with hepatitis B and C. Hepatitis B vaccine prevents most cases.", GREY],
  ]} />;
}

function StrokeTypes() {
  return <Compare label="Ischaemic and haemorrhagic stroke compared" note="Both: FAST signs. A CT scan is needed to tell them apart."
    left={["Ischaemic (~80%)", BLUE, ["A clot blocks an artery", "Causes: atherosclerosis, AF", "Clot-busting drugs within 4.5 h", "Aspirin after bleed excluded"]]}
    right={["Haemorrhagic (~20%)", RED, ["A vessel bursts and bleeds", "Causes: hypertension, aneurysm", "Sudden severe headache, vomiting", "No aspirin; control BP"]]} />;
}

function IcpSigns() {
  return <Cards arrows="icp" label="Signs of rising intracranial pressure" items={[
    ["Early", "Headache, vomiting, restlessness or confusion, falling GCS.", GOLD],
    ["Later", "Pupil on the same side dilates and reacts slowly; weakness on the opposite side.", ORANGE],
    ["Late (Cushing's triad)", "Rising BP with wide pulse pressure, slow pulse, irregular breathing. Brain herniation is close.", RED],
    ["Nursing care", "Head up 30°, head in midline, avoid neck ties, keep oxygen and BP normal, treat fever and fits, report any fall in GCS of 2 or more.", BLUE],
  ]} />;
}

function FractureTypes() {
  return <Cards label="Types of fracture" items={[
    ["Closed (simple)", "Skin intact.", BLUE],
    ["Open (compound)", "Bone breaks the skin: high infection risk, needs antibiotics, tetanus cover and surgical cleaning.", RED],
    ["Greenstick", "Incomplete break bending one side, in children's soft bones.", GREEN],
    ["Comminuted", "Bone broken into several pieces.", ORANGE],
    ["Pathological", "Through bone weakened by disease (cancer, osteoporosis) after little force.", PURPLE],
  ]} />;
}

function BoneHealing() {
  return <Cards arrows="bh" label="The stages of bone healing" items={[
    ["1 · Haematoma (days 1–3)", "Bleeding forms a clot around the broken ends.", RED],
    ["2 · Granulation / soft callus (days 3–14)", "New blood vessels and cells bridge the gap.", ORANGE],
    ["3 · Hard callus (weeks 2–6)", "Woven bone joins the ends; fracture becomes stable.", GOLD],
    ["4 · Remodelling (months)", "Bone is reshaped to normal strength.", GREEN],
  ]} />;
}

function FivePs() {
  const p = [["Pain", "out of proportion, worse on passive stretch: earliest sign"], ["Pallor", "pale, cool limb"], ["Paraesthesia", "pins and needles, numbness"], ["Paralysis", "cannot move fingers or toes"], ["Pulselessness", "a late sign: do not wait for it"]];
  return (
    <svg {...svgProps(p.length * 44 + 30, "The five Ps of compartment syndrome and neurovascular checks")}>
      {p.map(([a, b], i) => (
        <g key={a}>
          <circle cx={20} cy={i * 44 + 20} r={17} fill={[RED, GREY, PURPLE, ORANGE, BLUE][i]} />
          <T x={20} y={i * 44 + 26} size={15} weight={900} fill="#fff">P</T>
          <T x={46} y={i * 44 + 16} anchor="start" size={13.5} weight={900}>{a}</T>
          <T x={46} y={i * 44 + 32} anchor="start" size={11.5} weight={500}>{b}</T>
        </g>
      ))}
      <T x={0} y={p.length * 44 + 22} anchor="start" size={11.5} weight={800}>Act now: elevate, loosen the cast, call the doctor.</T>
    </svg>
  );
}

function Caution() {
  const c = [["C", "Change in bowel or bladder habits"], ["A", "A sore that does not heal"], ["U", "Unusual bleeding or discharge"], ["T", "Thickening or lump in the breast or elsewhere"], ["I", "Indigestion or difficulty swallowing"], ["O", "Obvious change in a wart or mole"], ["N", "Nagging cough or hoarseness"]];
  return (
    <svg {...svgProps(c.length * 36 + 6, "CAUTION: the seven warning signs of cancer")}>
      {c.map(([l, t], i) => (
        <g key={l + i}>
          <rect x={0} y={i * 36} width={30} height={30} rx={8} fill={PURPLE} />
          <T x={15} y={i * 36 + 21} size={16} weight={900} fill="#fff">{l}</T>
          <T x={40} y={i * 36 + 20} anchor="start" size={12.5} weight={600}>{t}</T>
        </g>
      ))}
    </svg>
  );
}

function PainLadder() {
  const s = [["Step 1 · Mild pain", "Non-opioid: paracetamol, NSAID ± adjuvant", GREEN], ["Step 2 · Moderate pain", "Weak opioid (codeine, tramadol) + non-opioid", GOLD], ["Step 3 · Severe pain", "Strong opioid (morphine) + non-opioid ± adjuvant", RED]];
  return (
    <svg {...svgProps(236, "The WHO analgesic ladder")}>
      {s.map(([a, b, c], i) => {
        const y = 172 - i * 66, x = i * 14;
        return (
          <g key={a}>
            <rect x={x} y={y} width={360 - x} height={58} rx={10} fill={c} />
            <T x={x + 12} y={y + 24} anchor="start" size={14} weight={900} fill="#fff">{a}</T>
            <T x={x + 12} y={y + 44} anchor="start" size={11.5} weight={600} fill="#fff">{b}</T>
          </g>
        );
      })}
      <T x={0} y={18} anchor="start" size={11} weight={700}>By the mouth, by the clock, by the ladder.</T>
    </svg>
  );
}

function ChemoSafety() {
  return <Cards label="Safe handling of cytotoxic drugs" items={[
    ["Trained staff only", "Prepare in a designated area or safety cabinet; pregnant staff should not handle them.", PURPLE],
    ["Protect yourself", "Double gloves, long-sleeved gown, eye protection and mask; no eating or drinking in the area.", BLUE],
    ["Watch the IV site", "Many drugs are vesicants: stop at once if pain, swelling or redness (extravasation) and follow the protocol.", RED],
    ["Body fluids", "Urine, vomit and stool contain drug for about 48 hours: wear gloves and apron, double-flush toilets.", GOLD],
    ["Spills and waste", "Use the spill kit; dispose in labelled cytotoxic waste bins.", GREEN],
  ]} />;
}

export const MS2_FIGURES = {
  diabetesTypes: DiabetesTypes, hypoHyper: HypoHyper, insulinTypes: InsulinTypes, footCare: FootCare,
  jaundiceTypes: JaundiceTypes, cirrhosis: Cirrhosis, strokeTypes: StrokeTypes, icpSigns: IcpSigns,
  fractureTypes: FractureTypes, boneHealing: BoneHealing, fivePs: FivePs, caution: Caution, painLadder: PainLadder, chemoSafety: ChemoSafety,
};
