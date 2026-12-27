// Drawn illustrations for the Oncology Nursing Illustrated II lessons.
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

function Leukaemias() {
  return <Cards label="The four main leukaemias" items={[
    ["ALL (acute lymphoblastic)", "Commonest cancer in children (peak 2–5 years). Good cure rate with chemotherapy.", BLUE],
    ["AML (acute myeloid)", "Mostly adults. Auer rods on the blood film. Intensive chemotherapy, sometimes transplant.", RED],
    ["CML (chronic myeloid)", "Philadelphia chromosome (BCR-ABL). Huge spleen, very high white count. Treated with imatinib tablets.", GOLD],
    ["CLL (chronic lymphocytic)", "Older adults, often found by chance. Smudge cells; many need only monitoring at first.", GREEN],
  ]} />;
}

function Lymphomas() {
  return <Compare label="Hodgkin vs non-Hodgkin lymphoma" cols={[
    ["Hodgkin", PURPLE, ["Reed-Sternberg cells", "Young adults and over 60s", "Spreads node to node in order", "Painless neck node; pain with alcohol", "B symptoms: fever, night sweats, weight loss", "High cure rate (ABVD)"]],
    ["Non-Hodgkin", TEAL, ["No Reed-Sternberg cells", "More common; older adults", "Spreads unpredictably, outside nodes", "Includes Burkitt lymphoma (jaw) in Africa", "B symptoms possible", "R-CHOP for many types"]],
  ]} />;
}

function Transplant() {
  return <Cards arrows="o2tx" label="Stem cell (bone marrow) transplant journey" items={[
    ["Collect", "Autologous: the patient's own stem cells. Allogeneic: from a matched donor (HLA typing).", BLUE],
    ["Conditioning", "High-dose chemotherapy with or without total body irradiation destroys the marrow.", RED],
    ["Infusion (day 0)", "Stem cells given IV like a blood transfusion; watch for reactions.", PURPLE],
    ["Aplasia", "No blood cells for 2–3 weeks: protective isolation, transfusions, antibiotics.", ORANGE],
    ["Engraftment and after", "Counts recover; in allogeneic transplant watch for graft-versus-host disease (skin, gut, liver).", GREEN],
  ]} />;
}

function ChildCancers() {
  return <Cards label="Common childhood cancers in Nigeria" items={[
    ["Burkitt lymphoma", "Fast-growing jaw or abdominal swelling in children aged 4–9; linked to EBV and malaria. Very chemosensitive; high risk of tumour lysis.", ORANGE],
    ["Wilms tumour (nephroblastoma)", "Smooth abdominal mass in a child under 5. Do NOT palpate the abdomen repeatedly: it may rupture.", PURPLE],
    ["Retinoblastoma", "White pupil reflex (leukocoria) or squint in a young child. Can be inherited (RB1 gene).", BLUE],
    ["Leukaemia (ALL)", "Pallor, bruising, fever, bone pain, enlarged liver, spleen and nodes.", RED],
    ["Others", "Neuroblastoma, brain tumours, rhabdomyosarcoma, osteosarcoma (teenagers, around the knee).", GREY],
  ]} />;
}

function CancerSigns() {
  return <Cards label="Warning signs of other common cancers" items={[
    ["Lung", "Persistent cough, coughing blood, chest pain, weight loss; smoking is the main cause.", GREY],
    ["Colorectal", "Change in bowel habit, blood in stool, iron-deficiency anaemia, tenesmus; screen with FIT or colonoscopy.", ORANGE],
    ["Prostate", "Poor stream, frequency, nocturia, bone pain if spread; PSA and digital rectal exam. Common in Black men.", BLUE],
    ["Liver (hepatocellular)", "Right upper pain, mass, jaundice, weight loss; linked to hepatitis B and C and aflatoxin; AFP raised.", GOLD],
    ["Head and neck / oesophagus", "Hoarseness, difficulty swallowing, mouth ulcer that does not heal; tobacco and alcohol.", PURPLE],
  ]} />;
}

function CentralLines() {
  return <Compare label="Central venous access devices" cols={[
    ["PICC line", BLUE, ["Inserted in an arm vein; tip near the heart", "Weeks to months", "Flush weekly; dressing weekly", "Avoid BP cuff on that arm", "Check arm swelling (clot)"]],
    ["Implanted port", PURPLE, ["Under the skin of the chest", "Months to years", "Access with a non-coring (Huber) needle", "Flush monthly when not in use", "Best for body image and swimming"]],
  ]} />;
}

function LineCare() {
  return <Cards label="Central line care: preventing infection and blockage" items={[
    ["Hands and asepsis", "Hand hygiene, gloves, aseptic non-touch technique; scrub the hub for 15 seconds with 2% chlorhexidine in 70% alcohol.", GREEN],
    ["Flush", "Push-pause flush with 10 ml syringe or larger (lower pressure) using 0.9% saline; positive-pressure clamp.", BLUE],
    ["Dressing", "Transparent dressing, change every 7 days or if wet, loose or soiled.", GOLD],
    ["Watch for", "Fever or rigors on flushing (line infection), redness at the site, arm or neck swelling (clot), no blood return.", RED],
  ]} />;
}

function Cachexia() {
  return <Cards label="Nutrition and cancer cachexia" items={[
    ["Cachexia", "Loss of muscle and weight that normal eating cannot reverse, driven by tumour chemicals and inflammation.", RED],
    ["Screen", "Weigh weekly; use a tool such as MUST; ask about appetite, taste changes, mouth pain and swallowing.", BLUE],
    ["Help eating", "Small frequent high-protein, high-energy meals; supplements; treat nausea, mucositis and constipation.", GREEN],
    ["Feeding support", "Nasogastric or gastrostomy tube if swallowing fails; parenteral nutrition only when the gut cannot be used.", PURPLE],
  ]} />;
}

function Immunotherapy() {
  return <Cards label="Immune checkpoint inhibitor side effects (any organ can become inflamed)" items={[
    ["Skin", "Rash, itching, vitiligo: most common and early.", GOLD],
    ["Gut (colitis)", "Diarrhoea, abdominal pain, blood in stool: report at once; may need steroids.", ORANGE],
    ["Lungs (pneumonitis)", "New cough or breathlessness: urgent review.", BLUE],
    ["Liver and glands", "Hepatitis (raised liver tests), thyroid problems, hypophysitis, new diabetes.", PURPLE],
    ["Key nursing point", "Effects can start weeks or months after a dose. Steroids are the main treatment; carry an alert card.", GREEN],
  ]} />;
}

function Spikes() {
  return <Cards arrows="o2sp" label="SPIKES: breaking bad news" items={[
    ["S: Setting", "Private room, sit down, phone silent, family present if the patient wishes.", BLUE],
    ["P: Perception", "Ask what the patient already knows or suspects.", GREEN],
    ["I: Invitation", "Ask how much they want to know.", GOLD],
    ["K: Knowledge", "Warning shot, then give the news simply, in small pieces, without jargon.", ORANGE],
    ["E: Emotions", "Allow silence and tears; acknowledge feelings with empathy.", RED],
    ["S: Strategy and summary", "Agree the plan and the next step, and check understanding.", PURPLE],
  ]} />;
}

export const ON2_FIGURES = { leukaemias: Leukaemias, lymphomas: Lymphomas, stemCellTransplant: Transplant, childCancers: ChildCancers, otherCancerSigns: CancerSigns, centralLines: CentralLines, centralLineCare: LineCare, cachexia: Cachexia, immunoSideEffects: Immunotherapy, spikes: Spikes };
