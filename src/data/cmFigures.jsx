// Drawn illustrations for the Primary Health Care & Community Health
// (GNS 123–313) lessons. Text wraps automatically.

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

// PHC principles.
function PhcPrinciples() {
  return <Cards label="Principles of primary health care" items={[
    ["Equity", "Care for everyone, with priority to those in greatest need (rural, poor, women and children).", BLUE],
    ["Community participation", "Communities help plan, run and fund services (e.g. Ward Development Committees).", GREEN],
    ["Intersectoral collaboration", "Health works with water, agriculture, education, housing and local government.", ORANGE],
    ["Appropriate technology", "Methods that are scientifically sound, affordable and acceptable, e.g. ORS, growth charts.", PURPLE],
    ["Focus on prevention and promotion", "Immunisation, health education, sanitation, nutrition, family planning, alongside treatment.", GOLD],
  ]} />;
}

// Levels of the health system.
function HealthLevels() {
  const lv = [["Tertiary care", "Teaching hospitals, Federal Medical Centres: specialist care, training, research", "Federal government", PURPLE], ["Secondary care", "General hospitals: admissions, surgery, referral from PHC", "State government", BLUE], ["Primary care", "PHC centres, health posts: first contact, prevention, basic treatment", "LGA (NPHCDA/SPHCDA)", GREEN]];
  return (
    <svg {...svgProps(260, "The three levels of the Nigerian health system")}>
      <Arrow id="hl" />
      {lv.map(([a, b, c, col], i) => {
        const y = i * 82, inset = (2 - i) * 24;
        return (
          <g key={a}>
            <rect x={inset} y={y} width={360 - inset * 2} height={74} rx={12} fill={col} />
            <T x={180} y={y + 22} size={14} weight={900} fill="#fff">{a}</T>
            {wrap(b, 44).map((l, k) => <T key={k} x={180} y={y + 40 + k * 13} size={10.5} weight={600} fill="#fff">{l}</T>)}
            <T x={180} y={y + 68} size={10} weight={800} fill="#fff">{c}</T>
          </g>
        );
      })}
      <T x={180} y={256} size={11.5} weight={700}>Referral goes up; feedback and support come down.</T>
    </svg>
  );
}

// Levels of prevention.
function PreventionLevels() {
  return <Cards label="Levels of prevention" items={[
    ["Primordial", "Prevent risk factors from appearing at all, e.g. healthy school meals, tobacco laws.", GREY],
    ["Primary: before disease starts", "Immunisation, health education, safe water, bed nets, condoms, iodised salt.", GREEN],
    ["Secondary: early detection and treatment", "Screening (BP, cervical VIA, HIV testing), early treatment to stop progression.", GOLD],
    ["Tertiary: limit disability", "Rehabilitation after stroke, physiotherapy, prostheses, diabetic foot care.", ORANGE],
  ]} />;
}

// Epidemiological rates.
function EpiRates() {
  const r = [["Incidence", "New cases in a period ÷ population at risk"], ["Prevalence", "All existing cases at a time ÷ population"], ["Crude birth rate", "Live births per 1,000 population per year"], ["Infant mortality rate", "Deaths < 1 year per 1,000 live births"], ["Neonatal mortality rate", "Deaths in first 28 days per 1,000 live births"], ["Under-5 mortality rate", "Deaths < 5 years per 1,000 live births"], ["Maternal mortality ratio", "Maternal deaths per 100,000 live births"], ["Case fatality rate", "Deaths from a disease ÷ cases × 100"]];
  return (
    <svg {...svgProps(r.length * 40 + 4, "Common epidemiological rates and how they are calculated")}>
      {r.map(([a, b], i) => {
        const yy = i * 40;
        return (
          <g key={a}>
            <rect x={0} y={yy} width={360} height={36} rx={6} fill={[BLUE, TEAL, GREEN, GOLD, ORANGE, RED, PURPLE, GREY][i]} opacity="0.16" />
            <T x={8} y={yy + 15} anchor="start" size={12} weight={900}>{a}</T>
            <T x={8} y={yy + 30} anchor="start" size={11} weight={500}>{b}</T>
          </g>
        );
      })}
    </svg>
  );
}

// Household water treatment.
function WaterTreatment() {
  return <Cards arrows="wt" label="Making drinking water safe at home" items={[
    ["1 · Protect the source", "Covered wells and boreholes, away from latrines (at least 30 m).", BLUE],
    ["2 · Settle and filter", "Let dirty water stand, pour off the top; filter through clean cloth or a ceramic filter.", TEAL],
    ["3 · Disinfect", "Boil (rolling boil for 1 minute), add chlorine (e.g. Aquatabs), or solar disinfection (clear bottle in sun for 6 hours).", GREEN],
    ["4 · Store safely", "Clean covered container with a tap or long-handled cup; never dip hands in.", GOLD],
  ]} />;
}

// Vector control.
function VectorControl() {
  return <Cards label="Common disease vectors and how to control them" items={[
    ["Anopheles mosquito → malaria", "Insecticide-treated nets, indoor residual spraying, clear stagnant water, window screens.", RED],
    ["Aedes mosquito → yellow fever, dengue", "Remove water containers and old tyres; yellow fever vaccine.", ORANGE],
    ["Houseflies → diarrhoea, trachoma", "Cover food, use latrines, proper refuse disposal, face washing.", GOLD],
    ["Rats → Lassa fever, plague", "Store food in sealed containers, keep surroundings clean, rat-proof houses; do not dry food on the roadside.", GREY],
    ["Blackfly → onchocerciasis; snails → schistosomiasis", "Mass ivermectin/praziquantel, avoid contact with infested water.", TEAL],
  ]} />;
}

// Home visit steps.
function HomeVisit() {
  return <Cards arrows="hv" label="Steps of a community nursing home visit" items={[
    ["Plan", "Review records, set objectives, arrange time with the family, prepare the nursing bag.", BLUE],
    ["Introduce and assess", "Greet, explain the purpose, get consent; assess the person, family and home environment.", GREEN],
    ["Give care and teach", "Use bag technique (clean hands, clean surface, clean items out, dirty items in a separate bag); health education.", GOLD],
    ["Evaluate and plan follow-up", "Check understanding, agree next steps, refer if needed.", ORANGE],
    ["Record and report", "Document findings, care given and referrals the same day.", PURPLE],
  ]} />;
}

export const CM_FIGURES = {
  phcPrinciples: PhcPrinciples, healthLevels: HealthLevels, preventionLevels: PreventionLevels, epiRates: EpiRates,
  waterTreatment: WaterTreatment, vectorControl: VectorControl, homeVisit: HomeVisit,
};
