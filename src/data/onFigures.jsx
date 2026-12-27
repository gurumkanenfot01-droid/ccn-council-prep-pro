// Drawn illustrations for the Oncology Nursing illustrated lessons.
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

function CellCycle() {
  const cx = 180, cy = 140, R = 80;
  const ph = [["G1", "Cell grows", BLUE, cx, cy - R, cx, cy - R - 34, "middle"], ["S", "DNA copied", GREEN, cx + R, cy, cx + R + 32, cy + 5, "start"], ["G2", "Prepares to divide", GOLD, cx, cy + R, cx, cy + R + 44, "middle"], ["M", "Mitosis", RED, cx - R, cy, cx - R - 32, cy + 5, "end"]];
  return (
    <svg {...svgProps(350, "The cell cycle and where chemotherapy acts")}>
      <circle cx={cx} cy={cy} r={R} fill="none" stroke="currentColor" strokeOpacity="0.25" strokeWidth="14" />
      {ph.map(([n, d, c, x, y, lx, ly, an]) => (
        <g key={n}>
          <circle cx={x} cy={y} r={26} fill={c} />
          <T x={x} y={y + 6} size={16} weight={900} fill="#fff">{n}</T>
          <T x={lx} y={ly} anchor={an} size={11} weight={700}>{d}</T>
        </g>
      ))}
      <T x={cx} y={cy + 4} size={11} weight={800}>G0 = resting</T>
      <T x={0} y={290} anchor="start" size={11.5} weight={800}>Cell-cycle specific drugs act in one phase</T>
      <T x={0} y={306} anchor="start" size={11}>e.g. antimetabolites (S), vinca alkaloids (M).</T>
      <T x={0} y={326} anchor="start" size={11.5} weight={800}>Cell-cycle non-specific drugs act in any phase</T>
      <T x={0} y={342} anchor="start" size={11}>e.g. alkylating agents, anthracyclines.</T>
    </svg>
  );
}

function Hallmarks() {
  return <Cards label="How cancer cells differ from normal cells" items={[
    ["Uncontrolled growth", "Cancer cells keep dividing without the normal signals and ignore signals to stop.", RED],
    ["Escape cell death", "They avoid apoptosis (programmed cell death) and can divide without limit.", ORANGE],
    ["New blood vessels", "They make their own blood supply (angiogenesis) to grow beyond 1–2 mm.", GOLD],
    ["Invasion and spread", "They lose contact inhibition, invade nearby tissue and spread by blood and lymph (metastasis).", PURPLE],
    ["Poorly differentiated", "Cells look less like the tissue they came from; the less differentiated, the higher the grade.", BLUE],
  ]} />;
}

function Tnm() {
  return <Cards label="TNM staging" items={[
    ["T: tumour", "Size and local extent of the primary tumour, from Tis (in situ) and T1 (small) to T4 (large or invading nearby structures).", BLUE],
    ["N: nodes", "Spread to regional lymph nodes, from N0 (none) to N3 (many or distant nodes).", GOLD],
    ["M: metastasis", "M0 means no distant spread; M1 means distant metastasis (for example liver, lung, bone, brain).", RED],
    ["Stage groups", "TNM is combined into stage 0 to IV. Stage IV usually means distant spread. Grade (G1–G4) is separate and describes how abnormal the cells look.", TEAL],
  ]} />;
}

function Caution() {
  const s = [["C", "Change in bowel or bladder habits"], ["A", "A sore that does not heal"], ["U", "Unusual bleeding or discharge"], ["T", "Thickening or lump in the breast or elsewhere"], ["I", "Indigestion or difficulty swallowing"], ["O", "Obvious change in a wart or mole"], ["N", "Nagging cough or hoarseness"]];
  return (
    <svg {...svgProps(s.length * 34 + 26, "CAUTION: seven warning signs of cancer")}>
      {s.map(([l, d], i) => (
        <g key={l}>
          <rect x={0} y={i * 34} width={34} height={28} rx={7} fill={i % 2 ? PURPLE : RED} />
          <T x={17} y={i * 34 + 20} size={16} weight={900} fill="#fff">{l}</T>
          <T x={44} y={i * 34 + 19} anchor="start" size={12} weight={600}>{d}</T>
        </g>
      ))}
      <T x={0} y={s.length * 34 + 16} anchor="start" size={11} weight={700}>Add: unexplained weight loss and tiredness.</T>
    </svg>
  );
}

function ChemoClasses() {
  return <Cards label="Main classes of chemotherapy drugs" items={[
    ["Alkylating agents", "Damage DNA in any phase: cyclophosphamide (haemorrhagic cystitis, give mesna and fluids), cisplatin (kidney damage, deafness).", RED],
    ["Antimetabolites", "Block DNA building in S phase: methotrexate (rescue with folinic acid), 5-fluorouracil.", BLUE],
    ["Anti-tumour antibiotics", "Doxorubicin (heart damage, red urine, vesicant), bleomycin (lung fibrosis).", ORANGE],
    ["Plant alkaloids", "Vincristine (nerve damage, constipation, vesicant, never intrathecal), paclitaxel (allergy, neuropathy).", GREEN],
    ["Targeted and hormone", "Tamoxifen (breast), imatinib, trastuzumab (heart), monoclonal antibodies and immunotherapy.", PURPLE],
  ]} />;
}

function SafeHandling() {
  return <Cards label="Safe handling of cytotoxic drugs" items={[
    ["Prepare safely", "Prepared in a biological safety cabinet by trained staff; closed-system transfer devices.", BLUE],
    ["Protect yourself", "Double chemo-tested gloves, long-sleeved impermeable gown, eye protection if splash risk. Pregnant staff should not handle.", PURPLE],
    ["Spills", "Use the spill kit: contain, absorb, clean from outside in, dispose as cytotoxic waste, report.", ORANGE],
    ["Waste and excreta", "Purple-lidded cytotoxic bins. Body fluids are contaminated for about 48 hours (up to 7 days for some): gloves and double flush.", RED],
  ]} />;
}

function Extravasation() {
  return <Cards arrows="onx" label="Managing extravasation of a vesicant drug" items={[
    ["Recognise", "Pain, burning, swelling, redness at the site, or loss of blood return.", ORANGE],
    ["Stop", "Stop the infusion at once; leave the cannula in place.", RED],
    ["Aspirate", "Try to withdraw the drug through the cannula, then remove it. Mark the area.", GOLD],
    ["Treat", "Cold pack for most drugs (anthracyclines); warm pack for vinca alkaloids. Antidote if available (dexrazoxane, hyaluronidase). Elevate.", BLUE],
    ["Record and follow up", "Report, photograph, document and review the site; refer to plastics if severe.", GREEN],
  ]} />;
}

function RadioSkin() {
  return <Cards label="Radiotherapy skin care" items={[
    ["Wash gently", "Lukewarm water and mild unperfumed soap; pat dry. Do not remove the marks.", BLUE],
    ["Avoid", "Perfumes, talc, creams not prescribed, shaving with blades, heat pads, ice packs and tight clothing over the area.", RED],
    ["Protect", "Loose cotton clothing; keep out of the sun; use sunscreen on the area for life after treatment.", GOLD],
    ["Report", "Moist peeling, blistering or signs of infection. Tiredness is the commonest general effect.", PURPLE],
  ]} />;
}

function OncEmergencies() {
  return <Cards label="Oncological emergencies" items={[
    ["Neutropenic sepsis", "Temperature 38 °C or more (or unwell) with neutrophils below 0.5. Antibiotics within 1 hour.", RED],
    ["Spinal cord compression", "Back pain, leg weakness, numbness, bladder or bowel problems. Flat bed rest, dexamethasone, urgent MRI.", ORANGE],
    ["Hypercalcaemia", "Thirst, confusion, constipation, vomiting. IV saline then bisphosphonate.", GOLD],
    ["Tumour lysis syndrome", "High potassium, phosphate and uric acid, low calcium after treatment. Fluids and allopurinol or rasburicase.", PURPLE],
    ["SVC obstruction", "Swelling of face and arms, breathlessness, distended neck veins. Sit up, oxygen, steroids, stent or radiotherapy.", BLUE],
  ]} />;
}

function NeutropenicSepsis() {
  return <Cards arrows="onn" label="Neutropenic sepsis: the first hour" items={[
    ["Suspect", "Any patient within 6 weeks of chemotherapy with fever, rigors or feeling unwell.", ORANGE],
    ["Assess", "Observations and NEWS, blood cultures (line and peripheral), FBC, urea and electrolytes, lactate.", GOLD],
    ["Treat within 1 hour", "Broad-spectrum IV antibiotics (e.g. piperacillin-tazobactam) without waiting for the count. Fluids for low BP.", RED],
    ["Protect", "Hand hygiene, single room, no rectal temperatures or suppositories, safe food.", GREEN],
  ]} />;
}

function Mucositis() {
  return <Cards label="Mouth care in mucositis" items={[
    ["Assess daily", "Look for redness, ulcers, white patches (thrush) and pain using a mouth assessment tool.", BLUE],
    ["Clean", "Soft toothbrush, rinses with saline or sodium bicarbonate 4 times a day; avoid alcohol mouthwashes.", GREEN],
    ["Comfort", "Analgesic mouthwash, soft cool foods, sips of water; avoid spicy, hot and acidic foods.", GOLD],
    ["Treat infection", "Antifungal for thrush (nystatin, fluconazole) and aciclovir for herpes.", RED],
  ]} />;
}

function BreastCervical() {
  return (
    <svg {...svgProps(250, "Breast and cervical cancer at a glance")}>
      {[["Breast cancer", PURPLE, ["Risk: female, age, family", "history (BRCA), early", "periods, late menopause,", "no breastfeeding, obesity", "Screen: breast self-exam,", "clinical exam, mammogram", "Treat: surgery, chemo,", "radiotherapy, tamoxifen"]],
        ["Cervical cancer", TEAL, ["Cause: HPV 16 and 18", "Risk: early sex, many", "partners, smoking, HIV", "Sign: bleeding after sex", "Screen: Pap smear, VIA,", "HPV test", "Prevent: HPV vaccine", "for girls 9–14 years"]]].map(([t, c, ls], i) => (
        <g key={t}>
          <rect x={i * 184} y={0} width={176} height={250} rx={12} fill={c} opacity="0.13" stroke={c} strokeWidth="2" />
          <T x={i * 184 + 88} y={24} size={14} weight={900} fill={c}>{t}</T>
          {ls.map((l, k) => <T key={k} x={i * 184 + 10} y={50 + k * 24} anchor="start" size={11.5} weight={600}>{l}</T>)}
        </g>
      ))}
    </svg>
  );
}

export const ON_FIGURES = { cellCycle: CellCycle, cancerHallmarks: Hallmarks, tnmStaging: Tnm, cautionSigns: Caution, chemoClasses: ChemoClasses, cytoSafeHandling: SafeHandling, extravasation: Extravasation, radioSkin: RadioSkin, oncEmergencies: OncEmergencies, neutropenicSepsis: NeutropenicSepsis, mucositis: Mucositis, breastCervical: BreastCervical };
