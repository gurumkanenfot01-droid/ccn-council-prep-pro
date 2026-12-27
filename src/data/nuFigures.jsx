// Drawn illustrations for the Nutrition & Dietetics (GNS 112/227) lessons.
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

// Two-column table: [left, right] rows with headers.
function Table2({ head, rows, label, colors = [BLUE, GREEN] }) {
  let y = 32; const parts = [];
  rows.forEach(([a, b], i) => {
    const la = wrap(a, 24), lb = wrap(b, 26);
    const h = Math.max(la.length, lb.length) * 14 + 12;
    parts.push(
      <g key={i}>
        <rect x={0} y={y} width={360} height={h} rx={6} fill={GREY} opacity={i % 2 ? 0.08 : 0.16} />
        {la.map((l, k) => <T key={"a" + k} x={8} y={y + 17 + k * 14} anchor="start" size={11.5} weight={800}>{l}</T>)}
        {lb.map((l, k) => <T key={"b" + k} x={176} y={y + 17 + k * 14} anchor="start" size={11.5} weight={600}>{l}</T>)}
      </g>
    );
    y += h + 4;
  });
  return (
    <svg {...svgProps(y, label)}>
      <rect x={0} y={0} width={168} height={26} rx={6} fill={colors[0]} /><T x={84} y={18} size={12.5} weight={900} fill="#fff">{head[0]}</T>
      <rect x={172} y={0} width={188} height={26} rx={6} fill={colors[1]} /><T x={266} y={18} size={12.5} weight={900} fill="#fff">{head[1]}</T>
      {parts}
    </svg>
  );
}

// Food groups (Nigerian examples).
function FoodGroups() {
  return <Cards label="The main food groups with Nigerian examples" items={[
    ["Energy foods (carbohydrates)", "Rice, maize, garri, yam, cassava, bread, plantain, millet, sorghum.", GOLD],
    ["Body-building foods (proteins)", "Beans, groundnuts, soya, eggs, fish, crayfish, meat, milk, chicken.", RED],
    ["Protective foods (vitamins and minerals)", "Fruits and vegetables: ugu, spinach, carrots, oranges, mango, pawpaw, tomatoes.", GREEN],
    ["Fats and oils", "Palm oil (rich in vitamin A), groundnut oil, butter, avocado. Concentrated energy.", ORANGE],
    ["Water", "About 2–3 litres a day for adults; more in heat, fever, breastfeeding and exercise.", BLUE],
  ]} />;
}

// Energy per gram.
function EnergyPerGram() {
  const r = [["Fat", 9, ORANGE], ["Alcohol", 7, PURPLE], ["Protein", 4, RED], ["Carbohydrate", 4, GOLD]];
  return (
    <svg {...svgProps(r.length * 46 + 26, "Energy provided per gram by fat, alcohol, protein and carbohydrate")}>
      {r.map(([a, k, c], i) => (
        <g key={a}>
          <T x={0} y={i * 46 + 18} anchor="start" size={12.5} weight={800}>{a}</T>
          <rect x={110} y={i * 46 + 4} width={k * 20} height={22} rx={6} fill={c} />
          <T x={116 + k * 20} y={i * 46 + 20} anchor="start" size={13} weight={900}>{k} kcal/g</T>
        </g>
      ))}
      <T x={0} y={r.length * 46 + 16} anchor="start" size={11.5} weight={600}>Vitamins, minerals and water give no energy.</T>
    </svg>
  );
}

// Vitamins and deficiency diseases.
function Vitamins() {
  return <Table2 label="Vitamins, their sources and deficiency diseases" head={["Vitamin (sources)", "Deficiency"]} colors={[ORANGE, RED]} rows={[
    ["A (palm oil, carrots, liver, green leaves)", "Night blindness, xerophthalmia, Bitot's spots, infections"],
    ["B1 thiamine (whole grains, beans)", "Beriberi; Wernicke's encephalopathy in alcoholism"],
    ["B3 niacin (meat, groundnuts)", "Pellagra: dermatitis, diarrhoea, dementia"],
    ["B9 folic acid (green leaves, liver)", "Megaloblastic anaemia; neural tube defects in babies"],
    ["B12 (meat, eggs, milk only)", "Pernicious/megaloblastic anaemia, nerve damage"],
    ["C (citrus, guava, tomatoes)", "Scurvy: bleeding gums, poor wound healing"],
    ["D (sunlight, fish oil, eggs)", "Rickets (children), osteomalacia (adults)"],
    ["K (green vegetables, gut bacteria)", "Bleeding (vitamin K deficiency bleeding in newborns)"],
  ]} />;
}

// Minerals and deficiency.
function Minerals() {
  return <Table2 label="Minerals, their sources and deficiency diseases" head={["Mineral (sources)", "Deficiency"]} colors={[TEAL, RED]} rows={[
    ["Iron (meat, liver, beans, green leaves)", "Iron-deficiency anaemia: tiredness, pallor"],
    ["Iodine (iodised salt, seafood)", "Goitre; cretinism in babies"],
    ["Calcium (milk, small fish, crayfish)", "Rickets, osteoporosis, tetany"],
    ["Zinc (meat, seafood, nuts)", "Poor growth, slow healing, diarrhoea"],
    ["Fluoride (water, toothpaste)", "Dental caries"],
  ]} />;
}

// BMI bands.
function BmiBands() {
  const b = [["< 18.5", "Underweight", BLUE], ["18.5–24.9", "Normal", GREEN], ["25–29.9", "Overweight", GOLD], ["≥ 30", "Obese", RED]];
  return (
    <svg {...svgProps(170, "Body mass index categories for adults")}>
      {b.map(([r, n, c], i) => (
        <g key={n}>
          <rect x={i * 90} y={20} width={88} height={56} rx={8} fill={c} />
          <T x={i * 90 + 44} y={44} size={13} weight={900} fill="#fff">{r}</T>
          <T x={i * 90 + 44} y={64} size={11.5} weight={800} fill="#fff">{n}</T>
        </g>
      ))}
      <T x={180} y={110} size={13} weight={900}>BMI = weight (kg) ÷ height (m)²</T>
      <T x={180} y={134} size={11.5} weight={600}>Example: 70 kg, 1.65 m → 70 ÷ (1.65 × 1.65) = 25.7</T>
      <T x={180} y={154} size={11.5} weight={600}>Waist &gt; 94 cm (men) or &gt; 80 cm (women) = higher risk</T>
    </svg>
  );
}

// Therapeutic diets.
function TherapeuticDiets() {
  return <Cards label="Common therapeutic diets and when they are used" items={[
    ["Diabetic diet", "Regular meals, high fibre, low glycaemic index foods (beans, unripe plantain, whole grains), limit sugar and sugary drinks, portion control.", GOLD],
    ["Low-salt / cardiac diet", "Hypertension and heart failure: salt < 5 g/day, avoid seasoning cubes and processed foods, less saturated fat, more fruit and vegetables.", RED],
    ["Renal diet", "CKD: restrict salt, potassium (bananas, oranges, dried fruit) and phosphate; moderate protein; fluid as prescribed.", PURPLE],
    ["High-protein, high-energy diet", "Burns, wounds, surgery, TB, malnutrition: extra eggs, beans, fish, milk, snacks between meals.", GREEN],
    ["Low-residue / high-fibre diets", "Low-residue before bowel surgery or in flare-ups; high-fibre to prevent constipation and diverticular disease.", BLUE],
    ["Fluid and soft diets", "Clear fluids after surgery, then full fluids, soft and normal diet as tolerated.", TEAL],
  ]} />;
}

// Enteral vs parenteral.
function EnteralParenteral() {
  return <Cards label="Choosing the feeding route" items={[
    ["If the gut works, use it", "Oral feeding first, with help, supplements and food fortification.", GREEN],
    ["Enteral feeding (tube into the gut)", "Nasogastric tube short-term; gastrostomy (PEG) long-term. Used when the patient cannot swallow safely (stroke, coma) but the gut works.", BLUE],
    ["Parenteral nutrition (into a vein)", "Total parenteral nutrition (TPN) through a central line when the gut cannot be used (obstruction, severe pancreatitis, short bowel). Risks: line infection, high glucose, refeeding problems.", PURPLE],
  ]} />;
}

// NG tube position check.
function NgCheck() {
  return <Cards arrows="ng" label="Checking nasogastric tube position before feeding" items={[
    ["1 · Check the tube mark", "Confirm the external length mark has not moved since it was placed.", BLUE],
    ["2 · Aspirate and test pH", "Draw back gently with a 50 ml syringe; pH 1–5.5 on pH paper confirms the stomach.", GREEN],
    ["3 · If pH > 5.5 or no aspirate", "Do not feed. Turn patient, wait, retry; if still unsure, request a chest X-ray.", ORANGE],
    ["Never use", "The \"whoosh\" test (air with stethoscope) or blue litmus: they are unreliable and feeding into the lung kills.", RED],
  ]} />;
}

// Nutrition through the life span.
function LifeStages() {
  return <Cards label="Nutrition needs through the life span" items={[
    ["Pregnancy", "Extra energy and protein, iron 30–60 mg and folic acid 400 µg daily, iodised salt, calcium; avoid alcohol.", PURPLE],
    ["Breastfeeding", "Extra 500 kcal a day, plenty of fluids, varied diet.", ORANGE],
    ["Infants 0–6 months", "Exclusive breastfeeding: no water, pap or formula.", GREEN],
    ["6–24 months", "Complementary foods from 6 months, enriched with protein and oil, 2–4 meals plus snacks; continue breastfeeding.", GOLD],
    ["Adolescents", "High energy, iron (girls), calcium for bones; avoid junk food.", BLUE],
    ["Older adults", "Less energy but same nutrients; protein, calcium, vitamin D, fibre and fluids; watch for poor dentition and loneliness.", GREY],
  ]} />;
}

export const NU_FIGURES = {
  foodGroups: FoodGroups, energyPerGram: EnergyPerGram, vitaminTable: Vitamins, mineralTable: Minerals,
  bmiBands: BmiBands, therapeuticDiets: TherapeuticDiets, enteralParenteral: EnteralParenteral, ngCheck: NgCheck, lifeStages: LifeStages,
};
