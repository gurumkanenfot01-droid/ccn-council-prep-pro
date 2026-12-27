// Drawn illustrations for the Anatomy & Physiology (GNS 110–220) lessons.
// Text wraps automatically so nothing is cut off at phone width.

const BLUE = "#4A9CD6", RED = "#D9534F", GOLD = "#D9A21B", GREEN = "#2FB673", ORANGE = "#E07B39", PURPLE = "#9B3B8E", GREY = "#6B7A8C", TEAL = "#1C93A8", PINK = "#E58FA0";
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

// A cell and its main parts.
function CellParts() {
  const parts = [["Cell membrane", "controls what enters and leaves", BLUE], ["Nucleus", "holds DNA; controls the cell", PURPLE], ["Mitochondria", "make energy (ATP)", RED], ["Ribosomes", "make proteins", GOLD], ["Endoplasmic reticulum", "makes proteins and fats", ORANGE], ["Golgi apparatus", "packs and sends out products", GREEN], ["Lysosomes", "digest waste and germs", GREY]];
  return (
    <svg {...svgProps(300, "A human cell and the job of each main part")}>
      <ellipse cx={80} cy={150} rx={74} ry={110} fill={PINK} opacity="0.25" stroke={BLUE} strokeWidth="3" />
      <circle cx={80} cy={140} r={28} fill={PURPLE} opacity="0.8" />
      <circle cx={80} cy={140} r={9} fill="#fff" opacity="0.6" />
      <ellipse cx={46} cy={210} rx={16} ry={8} fill={RED} />
      <ellipse cx={114} cy={90} rx={16} ry={8} fill={RED} />
      {[[40, 90], [60, 70], [120, 200], [100, 230], [36, 160]].map(([x, y], i) => <circle key={i} cx={x} cy={y} r={3.5} fill={GOLD} />)}
      <path d="M100 176 q10 6 20 0 q-10 8 -20 0 M98 186 q12 6 24 0" stroke={GREEN} strokeWidth="3" fill="none" />
      <circle cx={60} cy={236} r={7} fill={GREY} />
      {parts.map(([a, b, c], i) => (
        <g key={a}>
          <rect x={170} y={8 + i * 41} width={12} height={12} rx={3} fill={c} />
          <T x={188} y={18 + i * 41} anchor="start" size={12.5} weight={800}>{a}</T>
          <T x={188} y={33 + i * 41} anchor="start" size={10.5} weight={500}>{b}</T>
        </g>
      ))}
    </svg>
  );
}

// The four basic tissue types.
function TissueTypes() {
  return <Cards label="The four basic tissue types" items={[
    ["Epithelial tissue", "Covers surfaces and lines organs and vessels: skin, lining of gut, airways, glands. Protects, absorbs, secretes.", BLUE],
    ["Connective tissue", "Supports and binds: bone, cartilage, tendons, fat, blood. The most widespread tissue.", ORANGE],
    ["Muscle tissue", "Contracts to produce movement: skeletal (voluntary), smooth (gut, vessels) and cardiac (heart).", RED],
    ["Nervous tissue", "Neurones carry electrical signals; neuroglia support them. Found in brain, spinal cord and nerves.", PURPLE],
  ]} />;
}

// Composition of blood.
function BloodComponents() {
  return (
    <svg {...svgProps(300, "Composition of blood: plasma, white cells and platelets, red cells")}>
      <rect x={40} y={10} width={90} height={280} rx={14} fill="none" stroke="currentColor" strokeWidth="2.5" />
      <rect x={42} y={12} width={86} height={150} rx={12} fill={GOLD} opacity="0.75" />
      <rect x={42} y={162} width={86} height={8} fill="#F4F4F4" />
      <rect x={42} y={170} width={86} height={118} rx={12} fill={RED} />
      <T x={85} y={92} size={13} weight={900} fill="#fff">Plasma</T>
      <T x={85} y={110} size={11} weight={800} fill="#fff">~55%</T>
      <T x={85} y={232} size={12} weight={900} fill="#fff">Red cells</T>
      <T x={85} y={250} size={11} weight={800} fill="#fff">~45%</T>
      <T x={150} y={34} anchor="start" size={12.5} weight={900} fill={GOLD}>Plasma: 90% water</T>
      <T x={150} y={50} anchor="start" size={11} weight={500}>proteins (albumin, clotting factors,</T>
      <T x={150} y={64} anchor="start" size={11} weight={500}>antibodies), salts, glucose, hormones</T>
      <T x={150} y={152} anchor="start" size={12.5} weight={900}>Buffy coat (&lt; 1%)</T>
      <T x={150} y={168} anchor="start" size={11} weight={500}>white cells: fight infection</T>
      <T x={150} y={182} anchor="start" size={11} weight={500}>platelets: clotting (150–400 × 10⁹/l)</T>
      <T x={150} y={226} anchor="start" size={12.5} weight={900} fill={RED}>Red cells (erythrocytes)</T>
      <T x={150} y={242} anchor="start" size={11} weight={500}>carry O₂ on haemoglobin</T>
      <T x={150} y={256} anchor="start" size={11} weight={500}>live about 120 days</T>
      <T x={150} y={270} anchor="start" size={11} weight={500}>no nucleus; made in bone marrow</T>
    </svg>
  );
}

// Conduction system of the heart.
function Conduction() {
  return <Cards arrows="cd" label="The electrical conduction system of the heart" items={[
    ["SA node (pacemaker)", "In the right atrium; fires 60–100 times a minute and makes the atria contract.", RED],
    ["AV node", "Delays the signal slightly so the atria finish emptying into the ventricles.", ORANGE],
    ["Bundle of His → bundle branches", "Carry the signal down the septum between the ventricles.", GOLD],
    ["Purkinje fibres", "Spread the signal through the ventricle walls, which contract and pump blood out.", GREEN],
  ]} />;
}

// Gas exchange in the alveolus.
function GasExchange() {
  return (
    <svg {...svgProps(240, "Gas exchange between an alveolus and a capillary")}>
      <circle cx={110} cy={110} r={90} fill={BLUE} opacity="0.18" stroke={BLUE} strokeWidth="3" />
      <T x={110} y={70} size={14} weight={900} fill={BLUE}>Alveolus</T>
      <T x={110} y={88} size={11} weight={600}>(air sac)</T>
      <path d="M204 20 Q236 110 204 200" stroke={RED} strokeWidth="26" fill="none" opacity="0.8" strokeLinecap="round" />
      <T x={300} y={40} size={13} weight={900} fill={RED}>Capillary</T>
      <T x={300} y={58} size={10.5} weight={600}>one cell thick</T>
      <defs><marker id="ge" viewBox="0 0 10 10" refX="8" refY="5" markerWidth="6" markerHeight="6" orient="auto"><path d="M0 0 L10 5 L0 10 z" fill="currentColor" /></marker></defs>
      <line x1={140} y1={110} x2={196} y2={110} stroke={GREEN} strokeWidth="4" markerEnd="url(#ge)" />
      <T x={160} y={102} size={13} weight={900} fill={GREEN}>O₂</T>
      <line x1={196} y1={150} x2={140} y2={150} stroke={GOLD} strokeWidth="4" markerEnd="url(#ge)" />
      <T x={160} y={172} size={13} weight={900} fill={GOLD}>CO₂</T>
      <T x={300} y={120} size={11.5} weight={700}>Diffusion from</T>
      <T x={300} y={136} size={11.5} weight={700}>high to low</T>
      <T x={300} y={152} size={11.5} weight={700}>concentration</T>
      <T x={180} y={230} size={11.5} weight={600}>~300 million alveoli give a surface the size of a tennis court.</T>
    </svg>
  );
}

// The digestive tract.
function GiTract() {
  return <Cards arrows="gi" label="The digestive tract and what each part does" items={[
    ["Mouth", "Chewing; saliva with salivary amylase starts starch digestion.", ORANGE],
    ["Oesophagus", "Moves food to the stomach by peristalsis.", GOLD],
    ["Stomach", "Acid (HCl) kills germs; pepsin starts protein digestion; intrinsic factor for vitamin B12.", RED],
    ["Small intestine (duodenum, jejunum, ileum)", "Bile and pancreatic enzymes digest fat, protein and carbohydrate; villi absorb nutrients. B12 absorbed in the ileum.", PURPLE],
    ["Large intestine (colon) → rectum → anus", "Absorbs water and salts; bacteria make vitamin K; stores and passes faeces.", GREEN],
  ]} />;
}

// Brain: main parts and jobs.
function BrainParts() {
  return (
    <svg {...svgProps(392, "Main parts of the brain and their functions")}>
      <path d="M30 140 Q20 50 120 30 Q220 10 290 70 Q330 110 300 160 Q280 190 230 185 L120 190 Q50 190 30 140 Z" fill={PINK} opacity="0.25" stroke="currentColor" strokeWidth="2" />
      <path d="M150 34 Q160 110 140 188" stroke="currentColor" strokeWidth="1.5" fill="none" strokeDasharray="5 4" />
      <path d="M230 50 Q220 110 250 186" stroke="currentColor" strokeWidth="1.5" fill="none" strokeDasharray="5 4" />
      <path d="M140 140 Q200 125 250 150" stroke="currentColor" strokeWidth="1.5" fill="none" strokeDasharray="5 4" />
      <T x={82} y={110} size={12.5} weight={900} fill={BLUE}>Frontal</T>
      <T x={192} y={82} size={12.5} weight={900} fill={GREEN}>Parietal</T>
      <T x={280} y={120} size={12.5} weight={900} fill={PURPLE}>Occipital</T>
      <T x={196} y={168} size={12.5} weight={900} fill={ORANGE}>Temporal</T>
      <ellipse cx={268} cy={212} rx={42} ry={22} fill={GOLD} opacity="0.7" />
      <T x={268} y={217} size={11.5} weight={900}>Cerebellum</T>
      <rect x={196} y={188} width={22} height={52} rx={8} fill={RED} opacity="0.75" />
      <T x={170} y={232} anchor="end" size={11.5} weight={900} fill={RED}>Brainstem</T>
      {[["Frontal", "thinking, personality, movement, speech", BLUE], ["Parietal", "touch, pain, temperature, position", GREEN], ["Temporal", "hearing, memory, understanding speech", ORANGE], ["Occipital", "vision", PURPLE], ["Cerebellum", "balance and coordination", GOLD], ["Brainstem", "breathing, heart rate, consciousness", RED]].map(([a, b, c], i) => {
        const x = (i % 2) * 182, y = 258 + Math.floor(i / 2) * 46;
        return (
          <g key={a}>
            <T x={x} y={y} anchor="start" size={11.5} weight={900} fill={c}>{a}</T>
            {wrap(b, 32).map((l, k) => <T key={k} x={x} y={y + 13 + k * 12} anchor="start" size={10} weight={500}>{l}</T>)}
          </g>
        );
      })}
    </svg>
  );
}

// The reflex arc.
function ReflexArc() {
  return <Cards arrows="ra" label="The five parts of a reflex arc" items={[
    ["1 · Receptor", "Detects the stimulus (e.g. sharp object on the skin, tap on the patellar tendon).", BLUE],
    ["2 · Sensory (afferent) neurone", "Carries the impulse to the spinal cord.", TEAL],
    ["3 · Relay (inter) neurone in the spinal cord", "Connects sensory to motor neurone; the brain is told afterwards.", PURPLE],
    ["4 · Motor (efferent) neurone", "Carries the impulse out to the muscle.", ORANGE],
    ["5 · Effector", "Muscle contracts (hand pulls away, knee jerks) before you feel the pain.", RED],
  ]} />;
}

// Endocrine glands and key hormones.
function EndocrineGlands() {
  return <Cards label="Main endocrine glands and their key hormones" items={[
    ["Pituitary (the master gland)", "GH, TSH, ACTH, FSH, LH, prolactin (anterior); ADH and oxytocin (posterior).", PURPLE],
    ["Thyroid", "T3 and T4 control metabolic rate; calcitonin lowers calcium. Needs iodine.", BLUE],
    ["Parathyroids", "Parathyroid hormone raises blood calcium.", TEAL],
    ["Adrenal glands", "Cortex: cortisol, aldosterone, sex hormones. Medulla: adrenaline, noradrenaline.", ORANGE],
    ["Pancreas (islets of Langerhans)", "Beta cells: insulin lowers glucose. Alpha cells: glucagon raises glucose.", GOLD],
    ["Ovaries / testes", "Oestrogen and progesterone / testosterone.", PINK],
  ]} />;
}

// Negative feedback loop.
function NegativeFeedback() {
  return <Cards arrows="nf" label="Negative feedback: how the body keeps things stable" items={[
    ["Change", "Example: blood glucose rises after a meal.", ORANGE],
    ["Sensor detects it", "Beta cells in the pancreas sense the high glucose.", GOLD],
    ["Response", "Insulin is released; cells take up glucose and the liver stores it as glycogen.", BLUE],
    ["Back to normal", "Glucose falls, so insulin release falls. The response switches itself off.", GREEN],
  ]} />;
}

// Axial vs appendicular skeleton, and muscle types.
function Skeleton() {
  return (
    <svg {...svgProps(290, "The axial and appendicular skeleton")}>
      <rect x={0} y={0} width={176} height={190} rx={12} fill={BLUE} opacity="0.13" stroke={BLUE} strokeWidth="2" />
      <rect x={184} y={0} width={176} height={190} rx={12} fill={ORANGE} opacity="0.13" stroke={ORANGE} strokeWidth="2" />
      <T x={88} y={26} size={14} weight={900} fill={BLUE}>Axial (80 bones)</T>
      <T x={272} y={26} size={14} weight={900} fill={ORANGE}>Appendicular (126)</T>
      {["Skull (cranium + face)", "Vertebral column: 7 C,", "12 T, 5 L, sacrum, coccyx", "Ribs (12 pairs)", "Sternum", "Hyoid, ear ossicles"].map((t, i) => <T key={t} x={i === 2 ? 22 : 10} y={54 + i * 22} anchor="start" size={11.5} weight={600}>{i === 2 ? t : "• " + t}</T>)}
      {["Shoulder girdle", "(clavicle, scapula)", "Arms and hands", "Pelvic girdle (hip bones)", "Legs and feet", "Longest bone: femur"].map((t, i) => <T key={t} x={i === 1 ? 206 : 194} y={54 + i * 22} anchor="start" size={11.5} weight={600}>{i === 1 ? t : "• " + t}</T>)}
      <T x={180} y={214} size={13} weight={900}>206 bones in the adult skeleton</T>
      {[["Skeletal", "voluntary, striated", RED], ["Smooth", "involuntary, gut and vessels", GREEN], ["Cardiac", "involuntary, striated, heart only", PURPLE]].map(([a, b, c], i) => (
        <g key={a}>
          <rect x={i * 122} y={228} width={116} height={58} rx={10} fill={c} />
          <T x={i * 122 + 58} y={250} size={13} weight={900} fill="#fff">{a}</T>
          {wrap(b, 18).map((l, k) => <T key={k} x={i * 122 + 58} y={266 + k * 13} size={10} weight={600} fill="#fff">{l}</T>)}
        </g>
      ))}
    </svg>
  );
}

export const AP_FIGURES = {
  cellParts: CellParts, tissueTypes: TissueTypes, bloodComponents: BloodComponents, conduction: Conduction,
  gasExchange: GasExchange, giTract: GiTract, brainParts: BrainParts, reflexArc: ReflexArc,
  endocrineGlands: EndocrineGlands, negativeFeedback: NegativeFeedback, skeleton: Skeleton,
};
