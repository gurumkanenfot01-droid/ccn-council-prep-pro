import { MID_FIGURES } from "./midFigures.jsx";
import { MH_FIGURES } from "./mhFigures.jsx";
import { MS_FIGURES } from "./msFigures.jsx";
import { AP_FIGURES } from "./apFigures.jsx";
import { CH_FIGURES } from "./chFigures.jsx";
import { MS2_FIGURES } from "./ms2Figures.jsx";
import { PH_FIGURES } from "./phFigures.jsx";
import { MB_FIGURES } from "./mbFigures.jsx";
import { NU_FIGURES } from "./nuFigures.jsx";
import { CM_FIGURES } from "./cmFigures.jsx";
import { FN_FIGURES } from "./fnFigures.jsx";
import { PO_FIGURES } from "./poFigures.jsx";
import { AN_FIGURES } from "./anFigures.jsx";
import { ON_FIGURES } from "./onFigures.jsx";
import { MW2_FIGURES } from "./mw2Figures.jsx";
import { PO2_FIGURES } from "./po2Figures.jsx";
import { AN2_FIGURES } from "./an2Figures.jsx";
import { ON2_FIGURES } from "./on2Figures.jsx";

// Drawn illustrations for Learning lessons. A lesson uses one with
//   { type: "figure", name: "<key below>", caption: "..." }
// Drawn at phone width (viewBox 360 wide) so the text stays readable.
// Text and outlines use currentColor, which follows the theme's text colour.

const AIR = "#4A9CD6", MUSCLE = "#D9534F", WALL = "#F2B8B5", MUCUS = "#E3B341", GREEN = "#2FB673";
const svgProps = (h, label) => ({ viewBox: `0 0 360 ${h}`, width: "100%", role: "img", "aria-label": label, style: { display: "block", maxWidth: 520, margin: "0 auto", fontFamily: "inherit" } });

function T({ x, y, children, anchor = "middle", size = 14, weight = 600, fill = "currentColor" }) {
  return <text x={x} y={y} textAnchor={anchor} fontSize={size} fontWeight={weight} fill={fill}>{children}</text>;
}

// Normal airway vs. airway in a severe asthma attack (cross-section).
function Airway() {
  const key = [[MUSCLE, "1. Muscle around the airway tightens"], [WALL, "2. The lining swells"], [MUCUS, "3. Thick mucus plugs the gap"]];
  return (
    <svg {...svgProps(330, "Normal airway compared with an airway in a severe asthma attack")}>
      <T x={90} y={20} size={15} weight={800}>Normal</T>
      <circle cx={90} cy={105} r={70} fill={MUSCLE} opacity="0.35" />
      <circle cx={90} cy={105} r={60} fill={WALL} />
      <circle cx={90} cy={105} r={46} fill={AIR} />
      <T x={90} y={110} size={13} weight={700} fill="#fff">wide open</T>

      <T x={270} y={20} size={15} weight={800}>Asthma attack</T>
      <circle cx={270} cy={105} r={70} fill={MUSCLE} />
      <circle cx={270} cy={105} r={58} fill={WALL} />
      <circle cx={270} cy={105} r={17} fill={AIR} />
      <ellipse cx={266} cy={103} rx={11} ry={8} fill={MUCUS} />
      <T x={270} y={196} size={13} weight={600}>tiny opening</T>
      <T x={90} y={196} size={13} weight={600}>air flows easily</T>

      {key.map(([c, txt], i) => (
        <g key={i}>
          <rect x={20} y={226 + i * 32} width={20} height={20} rx={5} fill={c} />
          <T x={50} y={241 + i * 32} anchor="start" size={14} weight={600}>{txt}</T>
        </g>
      ))}
    </svg>
  );
}

// Why the ventilator is set with a slow rate and long breathing-out time.
function AirTrapping() {
  const row = (y, title, outW, trapped, note, good) => (
    <g>
      <T x={0} y={y - 10} anchor="start" size={14.5} weight={800}>{title}</T>
      <rect x={0} y={y} width={70} height={32} rx={6} fill={AIR} />
      <T x={35} y={y + 21} size={13} weight={800} fill="#fff">IN</T>
      <rect x={74} y={y} width={outW} height={32} rx={6} fill={good ? GREEN : MUSCLE} />
      <T x={74 + outW / 2} y={y + 21} size={13} weight={800} fill="#fff">OUT</T>
      {trapped > 0 && <rect x={78 + outW} y={y} width={trapped} height={32} rx={6} fill="none" stroke={MUSCLE} strokeWidth="2.5" strokeDasharray="6 4" />}
      {trapped > 0 && <T x={78 + outW + trapped / 2} y={y + 21} size={12} weight={800} fill={MUSCLE}>cut short</T>}
      {note.map((n, i) => <T key={i} x={0} y={y + 54 + i * 19} anchor="start" size={13.5} weight={500}>{n}</T>)}
    </g>
  );
  return (
    <svg {...svgProps(270, "Fast breathing traps air; slow breathing lets the air out")}>
      {row(28, "✗ Fast rate, I:E 1:2", 120, 100, ["The next breath starts before the air is out.", "Air piles up: air trapping (auto-PEEP)."], false)}
      {row(160, "✓ Slow rate 8–10/min, I:E 1:3 – 1:4", 270, 0, ["Enough time to breathe out completely:", "lower pressure, less risk of pneumothorax."], true)}
    </svg>
  );
}

// Ventilator circuit: where inhaled drugs go.
function Circuit() {
  return (
    <svg {...svgProps(252, "Ventilator circuit showing the inhaler or nebuliser on the inspiratory limb")}>
      <defs>
        <marker id="arr" viewBox="0 0 10 10" refX="8" refY="5" markerWidth="5" markerHeight="5" orient="auto"><path d="M0 0 L10 5 L0 10 z" fill="currentColor" /></marker>
      </defs>
      {/* ventilator */}
      <rect x={4} y={92} width={78} height={110} rx={12} fill="none" stroke="currentColor" strokeWidth="2.5" />
      <T x={43} y={144} size={13.5} weight={800}>Venti-</T>
      <T x={43} y={162} size={13.5} weight={800}>lator</T>
      {/* limbs */}
      <path d="M82 118 H246" stroke={AIR} strokeWidth="12" strokeLinecap="round" />
      <path d="M246 178 H82" stroke={MUSCLE} strokeWidth="12" strokeLinecap="round" />
      <T x={140} y={100} size={12.5} weight={700} fill={AIR}>IN limb →</T>
      <T x={150} y={212} size={12.5} weight={700} fill={MUSCLE}>← OUT limb</T>
      {/* device on IN limb */}
      <rect x={168} y={104} width={60} height={28} rx={8} fill={GREEN} />
      <T x={198} y={123} size={11.5} weight={800} fill="#fff">SPACER</T>
      <rect x={186} y={62} width={24} height={42} rx={6} fill={GREEN} opacity="0.85" />
      <T x={198} y={50} size={13} weight={800}>Drug goes here</T>
      {/* Y-piece, ETT, patient */}
      <path d="M246 118 Q284 118 290 148 Q284 178 246 178" stroke="currentColor" strokeWidth="3" fill="none" />
      <path d="M290 148 H318" stroke="currentColor" strokeWidth="8" strokeLinecap="round" />
      <circle cx={338} cy={148} r={18} fill="none" stroke="currentColor" strokeWidth="2.5" />
      <T x={276} y={240} size={12.5} weight={600}>Y-piece → ETT → patient</T>
      <path d="M276 228 L288 170" stroke="currentColor" strokeWidth="1.5" markerEnd="url(#arr)" />
    </svg>
  );
}

// Step-up ladder of treatment.
function Ladder() {
  const steps = [
    ["Ward treatment", "O₂, salbutamol, ipratropium, steroids, MgSO₄"],
    ["Not improving / worse", "Call for help: ICU review"],
    ["NIV, closely watched", "Weak evidence; never delay intubation"],
    ["Intubate + ventilate", "The main ICU treatment"],
    ["Still not responding", "Rescue: heliox, anaesthetic gases …"],
  ];
  const colors = [GREEN, "#C99A2E", "#E07B39", MUSCLE, "#9B3B8E"];
  return (
    <svg {...svgProps(320, "Treatment ladder for life-threatening asthma")}>
      {steps.map(([a, b], i) => {
        const y = 258 - i * 62, x = i * 10;
        return (
          <g key={i}>
            <rect x={x} y={y} width={360 - x} height={54} rx={10} fill={colors[i]} />
            <T x={x + 12} y={y + 23} anchor="start" size={15} weight={800} fill="#fff">{`${i + 1}. ${a}`}</T>
            <T x={x + 12} y={y + 43} anchor="start" size={12.5} weight={500} fill="#fff">{b}</T>
          </g>
        );
      })}
    </svg>
  );
}

// ---------- BLS ----------
function Drcab() {
  const steps = [["D", "Danger", "Is the scene safe for me?", "#6B7A8C"], ["R", "Response", "Tap shoulders, shout", "#E07B39"], ["C", "Compressions", "30 hard and fast", "#D9534F"], ["A", "Airway", "Head tilt–chin lift", "#4A9CD6"], ["B", "Breathing", "2 rescue breaths", GREEN]];
  return (
    <svg {...svgProps(330, "D-R-C-A-B sequence of basic life support")}>
      {steps.map(([l, a, b, c], i) => {
        const y = 6 + i * 64;
        return (
          <g key={l}>
            <circle cx={30} cy={y + 26} r={24} fill={c} />
            <T x={30} y={y + 33} size={22} weight={900} fill="#fff">{l}</T>
            <T x={66} y={y + 22} anchor="start" size={16} weight={800}>{a}</T>
            <T x={66} y={y + 42} anchor="start" size={13.5} weight={500}>{b}</T>
            {i < 4 && <line x1={30} y1={y + 52} x2={30} y2={y + 64} stroke="currentColor" strokeWidth="2" opacity="0.5" />}
          </g>
        );
      })}
      <T x={250} y={176} size={12.5} weight={700} fill="#D9534F">Compressions</T>
      <T x={250} y={192} size={12.5} weight={700} fill="#D9534F">come before</T>
      <T x={250} y={208} size={12.5} weight={700} fill="#D9534F">airway (since 2010)</T>
    </svg>
  );
}

function Chain() {
  const links = [["1", "Early recognition", "and call for help"], ["2", "Early CPR", "by bystanders"], ["3", "Early", "defibrillation"], ["4", "Early advanced", "life support"], ["5", "Post-resuscitation", "care"]];
  const colors = ["#E07B39", "#D9534F", "#C99A2E", "#4A9CD6", GREEN];
  return (
    <svg {...svgProps(300, "Chain of survival")}>
      {links.map(([n, a, b], i) => {
        const y = 8 + i * 58;
        return (
          <g key={n}>
            <rect x={6} y={y} width={348} height={48} rx={24} fill="none" stroke={colors[i]} strokeWidth="4" />
            <circle cx={34} cy={y + 24} r={16} fill={colors[i]} />
            <T x={34} y={y + 30} size={15} weight={900} fill="#fff">{n}</T>
            <T x={62} y={y + 21} anchor="start" size={14.5} weight={800}>{a}</T>
            <T x={62} y={y + 39} anchor="start" size={13} weight={500}>{b}</T>
          </g>
        );
      })}
    </svg>
  );
}

// ---------- Burns ----------
function BurnZones() {
  return (
    <svg {...svgProps(300, "Jackson's three zones of a burn")}>
      <ellipse cx={120} cy={140} rx={112} ry={112} fill="#F6C343" opacity="0.45" />
      <ellipse cx={120} cy={140} rx={76} ry={76} fill="#E07B39" opacity="0.8" />
      <ellipse cx={120} cy={140} rx={38} ry={38} fill="#5A2A1A" />
      <T x={120} y={145} size={11.5} weight={800} fill="#fff">dead</T>
      <g stroke="currentColor" strokeWidth="1.5">
        <line x1={150} y1={128} x2={250} y2={58} /><line x1={186} y1={150} x2={250} y2={140} /><line x1={222} y1={190} x2={250} y2={222} />
      </g>
      <T x={256} y={56} anchor="start" size={13} weight={800}>Coagulation</T>
      <T x={256} y={72} anchor="start" size={11.5} weight={500}>cells dead, lost</T>
      <T x={256} y={138} anchor="start" size={13} weight={800}>Stasis</T>
      <T x={256} y={154} anchor="start" size={11.5} weight={500}>can be saved</T>
      <T x={256} y={220} anchor="start" size={13} weight={800}>Hyperaemia</T>
      <T x={256} y={236} anchor="start" size={11.5} weight={500}>heals by itself</T>
      <T x={180} y={290} size={13} weight={700} fill="#D9534F">Good care protects the zone of stasis</T>
    </svg>
  );
}

function BurnDepth() {
  const cols = [["Superficial", 50, "#F6C343", "red, painful"], ["Partial thickness", 120, "#E07B39", "blisters, painful"], ["Full thickness", 190, "#5A2A1A", "white/leathery, painless"]];
  return (
    <svg {...svgProps(282, "Burn depth through the skin layers")}>
      <rect x={20} y={40} width={320} height={50} fill="#F2B8B5" /><T x={26} y={70} anchor="start" size={12.5} weight={800} fill="#4A1F1F">Epidermis</T>
      <rect x={20} y={90} width={320} height={80} fill="#E8A3A3" /><T x={26} y={136} anchor="start" size={12.5} weight={800} fill="#4A1F1F">Dermis</T>
      <rect x={20} y={170} width={320} height={60} fill="#F5E6C8" /><T x={26} y={204} anchor="start" size={12.5} weight={800} fill="#4A1F1F">Fat / muscle</T>
      {cols.map(([n, h, c, d], i) => {
        const x = 130 + i * 72;
        return (
          <g key={n}>
            <rect x={x} y={40} width={44} height={h} fill={c} opacity="0.92" rx={4} />
            <T x={x + 22} y={258} size={11.5} weight={800}>{n.split(" ")[0]}</T>
            <T x={x + 22} y={274} size={10.5} weight={500}>{i === 1 ? "thickness" : i === 2 ? "thickness" : ""}</T>
          </g>
        );
      })}
      <T x={180} y={24} size={13} weight={700}>Deeper burn = less pain (nerves destroyed)</T>
    </svg>
  );
}

function RuleOfNines() {
  const F = "#4A9CD6", B = "#2E6E9E";
  const W = "#fff";
  return (
    <svg {...svgProps(372, "Rule of nines for adult burn area")}>
      <circle cx={180} cy={42} r={30} fill={F} /><T x={180} y={48} size={15} weight={900} fill={W}>9%</T>
      <rect x={132} y={78} width={96} height={118} rx={12} fill={F} />
      <T x={180} y={124} size={14} weight={900} fill={W}>front 18%</T>
      <T x={180} y={144} size={14} weight={900} fill={W}>back 18%</T>
      <rect x={78} y={82} width={48} height={120} rx={20} fill={B} /><T x={102} y={148} size={14} weight={900} fill={W}>9%</T>
      <rect x={234} y={82} width={48} height={120} rx={20} fill={B} /><T x={258} y={148} size={14} weight={900} fill={W}>9%</T>
      <rect x={134} y={204} width={44} height={116} rx={18} fill={B} /><T x={156} y={268} size={13} weight={900} fill={W}>18%</T>
      <rect x={182} y={204} width={44} height={116} rx={18} fill={B} /><T x={204} y={268} size={13} weight={900} fill={W}>18%</T>
      <circle cx={180} cy={200} r={10} fill="#E3B341" /><T x={250} y={226} anchor="start" size={12} weight={700}>perineum 1%</T>
      <line x1={190} y1={202} x2={246} y2={222} stroke="currentColor" strokeWidth="1.2" />
      <T x={180} y={344} size={12} weight={600}>Palm of the patient's hand ≈ 1%</T>
      <T x={180} y={362} size={12} weight={600}>Children: use Lund & Browder</T>
    </svg>
  );
}

// ---------- ABG ----------
function PhScale() {
  return (
    <svg {...svgProps(150, "pH scale: acidaemia below 7.35, alkalaemia above 7.45")}>
      <defs><linearGradient id="ph-g" x1="0" x2="1"><stop offset="0" stopColor="#D9534F" /><stop offset="0.45" stopColor={GREEN} /><stop offset="0.55" stopColor={GREEN} /><stop offset="1" stopColor="#4A6FD9" /></linearGradient></defs>
      <rect x={10} y={46} width={340} height={30} rx={15} fill="url(#ph-g)" />
      <line x1={153} y1={36} x2={153} y2={86} stroke="currentColor" strokeWidth="2" /><line x1={207} y1={36} x2={207} y2={86} stroke="currentColor" strokeWidth="2" />
      <T x={153} y={28} size={13} weight={800}>7.35</T><T x={207} y={28} size={13} weight={800}>7.45</T>
      <T x={180} y={66} size={12} weight={900} fill="#fff">normal</T>
      <T x={70} y={106} size={14} weight={800} fill="#D9534F">ACIDAEMIA</T><T x={70} y={124} size={12} weight={500}>pH below 7.35</T>
      <T x={290} y={106} size={14} weight={800} fill="#4A6FD9">ALKALAEMIA</T><T x={290} y={124} size={12} weight={500}>pH above 7.45</T>
      <T x={180} y={144} size={11.5} weight={600}>Life-threatening: below 6.8 or above 7.8</T>
    </svg>
  );
}

function AbgSteps() {
  const steps = [["Oxygenation", "PaO₂ < 80 mmHg = hypoxaemia"], ["pH", "< 7.35 acid · > 7.45 alkaline"], ["PaCO₂ (lungs)", "> 45 acid · < 35 alkaline"], ["HCO₃⁻ (kidneys)", "< 22 acid · > 26–28 alkaline"], ["Which one matches the pH?", "That one is the cause"], ["Is the other moving opposite?", "Then it is compensating"]];
  return (
    <svg {...svgProps(400, "Six steps to read an arterial blood gas")}>
      {steps.map(([a, b], i) => {
        const y = 6 + i * 66;
        return (
          <g key={i}>
            <rect x={4} y={y} width={352} height={54} rx={12} fill="none" stroke={i < 4 ? "#4A9CD6" : GREEN} strokeWidth="2.5" />
            <circle cx={30} cy={y + 27} r={16} fill={i < 4 ? "#4A9CD6" : GREEN} />
            <T x={30} y={y + 33} size={15} weight={900} fill="#fff">{i + 1}</T>
            <T x={56} y={y + 23} anchor="start" size={14.5} weight={800}>{a}</T>
            <T x={56} y={y + 42} anchor="start" size={12.5} weight={500}>{b}</T>
            {i < 5 && <line x1={30} y1={y + 54} x2={30} y2={y + 66} stroke="currentColor" strokeWidth="2" opacity="0.5" />}
          </g>
        );
      })}
    </svg>
  );
}

// ---------- Shock, sepsis, neuro ----------
// The four types of shock as problems with the "plumbing".
function ShockTypes() {
  const items = [
    ["#4A9CD6", "Hypovolaemic", "Empty tank: not enough blood", "Bleeding, burns, vomiting, diarrhoea"],
    ["#D9534F", "Cardiogenic", "Weak pump: the heart fails", "Heart attack, arrhythmia, cardiomyopathy"],
    ["#C99A2E", "Distributive", "Pipes too wide: vessels dilate", "Sepsis, anaphylaxis, spinal injury"],
    ["#7A5CC2", "Obstructive", "Blocked pipe: flow is stopped", "Tension pneumo, tamponade, massive PE"],
  ];
  return (
    <svg {...svgProps(372, "The four types of shock")}>
      {items.map(([c, a, b, d], i) => {
        const y = 6 + i * 92;
        return (
          <g key={a}>
            <rect x={4} y={y} width={352} height={80} rx={14} fill="none" stroke={c} strokeWidth="3" />
            <rect x={4} y={y} width={14} height={80} rx={7} fill={c} />
            <T x={30} y={y + 24} anchor="start" size={15.5} weight={900} fill={c}>{a}</T>
            <T x={30} y={y + 46} anchor="start" size={14} weight={700}>{b}</T>
            <T x={30} y={y + 67} anchor="start" size={12.5} weight={500}>{d}</T>
          </g>
        );
      })}
    </svg>
  );
}

// From infection to multi-organ failure.
function SepsisLadder() {
  const steps = [["Infection", "germs in the body", "#2FB673"], ["SIRS", "whole-body inflammation", "#C99A2E"], ["Sepsis", "infection + organ damage", "#E07B39"], ["Septic shock", "low BP despite fluids, lactate > 2", "#D9534F"], ["MODS", "two or more organs fail", "#8E2B2B"]];
  return (
    <svg {...svgProps(330, "From infection to multiple organ dysfunction")}>
      {steps.map(([a, b, c], i) => {
        const y = 6 + i * 64, x = 4 + i * 14, w = 352 - i * 28;
        return (
          <g key={a}>
            <rect x={x} y={y} width={w} height={54} rx={12} fill={c} />
            <T x={180} y={y + 23} size={15.5} weight={900} fill="#fff">{a}</T>
            <T x={180} y={y + 43} size={12.5} weight={600} fill="#fff">{b}</T>
          </g>
        );
      })}
    </svg>
  );
}

// Glasgow Coma Scale: three parts that add up to 15.
function GcsScale() {
  const parts = [["E", "Eyes", 4, "#4A9CD6", "open spontaneously = 4"], ["V", "Verbal", 5, "#C99A2E", "orientated = 5"], ["M", "Motor", 6, "#2FB673", "obeys commands = 6"]];
  return (
    <svg {...svgProps(300, "Glasgow Coma Scale: eyes 4, verbal 5, motor 6")}>
      {parts.map(([k, a, n, c, d], i) => {
        const y = 8 + i * 66;
        return (
          <g key={k}>
            <circle cx={28} cy={y + 26} r={22} fill={c} />
            <T x={28} y={y + 33} size={20} weight={900} fill="#fff">{k}</T>
            <T x={60} y={y + 20} anchor="start" size={15} weight={800}>{a}: 1 – {n}</T>
            {Array.from({ length: n }).map((_, j) => <rect key={j} x={60 + j * 48} y={y + 30} width={42} height={16} rx={4} fill={c} opacity={0.35 + (j + 1) / n * 0.65} />)}
            <T x={356} y={y + 20} anchor="end" size={12} weight={500}>{d}</T>
          </g>
        );
      })}
      <rect x={4} y={212} width={352} height={80} rx={14} fill="none" stroke="currentColor" strokeWidth="2" opacity="0.6" />
      <T x={180} y={238} size={15} weight={900}>Total 3 (worst) – 15 (normal)</T>
      <T x={180} y={260} size={13.5} weight={700} fill="#D9534F">8 or less = coma: protect the airway</T>
      <T x={180} y={280} size={12.5} weight={500}>"GCS 8, intubate"</T>
    </svg>
  );
}

// ---------- Course notes: ICT and nutrition ----------
// Input → CPU → output, with storage underneath.
function ComputerParts() {
  const box = (x, y, w, h, c, a, b) => (
    <g>
      <rect x={x} y={y} width={w} height={h} rx={12} fill="none" stroke={c} strokeWidth="3" />
      <T x={x + w / 2} y={y + 24} size={14.5} weight={900} fill={c}>{a}</T>
      {b.map((l, i) => <T key={i} x={x + w / 2} y={y + 44 + i * 17} size={12} weight={500}>{l}</T>)}
    </g>
  );
  const arrow = (x1, y1, x2, y2) => <line x1={x1} y1={y1} x2={x2} y2={y2} stroke="currentColor" strokeWidth="2.5" markerEnd="url(#arr)" opacity="0.7" />;
  return (
    <svg {...svgProps(262, "Parts of a computer: input, CPU, output and storage")}>
      <defs><marker id="arr" markerWidth="10" markerHeight="10" refX="8" refY="5" orient="auto" markerUnits="userSpaceOnUse"><path d="M0,0 L10,5 L0,10 z" fill="currentColor" /></marker></defs>
      {box(2, 10, 104, 110, "#4A9CD6", "INPUT", ["keyboard", "mouse", "scanner", "barcode"])}
      {box(128, 10, 104, 110, "#D9534F", "CPU", ["ALU: maths", "and logic", "Control unit:", "directs flow"])}
      {box(254, 10, 104, 110, "#2FB673", "OUTPUT", ["monitor", "printer", "speaker", "projector"])}
      {arrow(106, 65, 126, 65)}
      {arrow(232, 65, 252, 65)}
      {arrow(180, 120, 180, 150)}
      {box(40, 152, 280, 106, "#C99A2E", "MEMORY / STORAGE", ["Primary (RAM, ROM): working memory,", "used directly by the CPU", "Secondary (hard disk, flash, DVD):", "keeps data long term, even with power off"])}
    </svg>
  );
}

// Food classified by what it does in the body.
function FoodFunctions() {
  const rows = [
    ["#E07B39", "Energy-giving", "Carbohydrates and fats", "rice, yam, bread, garri, oil, butter"],
    ["#D9534F", "Body-building", "Proteins: growth and repair", "meat, fish, eggs, beans, milk"],
    ["#2FB673", "Protective", "Vitamins and minerals", "fruits, leafy vegetables, carrots"],
  ];
  return (
    <svg {...svgProps(300, "Classification of food by function")}>
      {rows.map(([c, a, b, d], i) => {
        const y = 6 + i * 98;
        return (
          <g key={a}>
            <rect x={4} y={y} width={352} height={86} rx={14} fill={c} opacity="0.14" />
            <rect x={4} y={y} width={352} height={86} rx={14} fill="none" stroke={c} strokeWidth="3" />
            <T x={20} y={y + 28} anchor="start" size={16} weight={900} fill={c}>{a}</T>
            <T x={20} y={y + 51} anchor="start" size={14} weight={700}>{b}</T>
            <T x={20} y={y + 72} anchor="start" size={12.5} weight={500}>{d}</T>
          </g>
        );
      })}
    </svg>
  );
}

// ---------- Kidney ----------
// A simplified nephron with numbered parts and a key.
function Nephron() {
  const RED = "#D9534F", TUBE = "#C99A2E", CD = "#4A9CD6";
  const key = [
    ["Glomerulus", "knot of capillaries: filters the blood"],
    ["Bowman's capsule", "cup that catches the filtrate"],
    ["Proximal tubule (PCT)", "takes back most water, salt, all glucose"],
    ["Loop of Henle", "concentrates the urine"],
    ["Distal tubule (DCT)", "fine-tunes salt (aldosterone)"],
    ["Collecting duct", "fine-tunes water (ADH) → urine"],
  ];
  const num = (x, y, n, fill) => (
    <g><circle cx={x} cy={y} r={11} fill={fill} /><T x={x} y={y + 5} size={13} weight={900} fill="#fff">{n}</T></g>
  );
  return (
    <svg {...svgProps(476, "Simplified nephron with its six main parts")}>
      <path d="M0,78 L34,62" stroke={RED} strokeWidth="5" fill="none" />
      <T x={4} y={98} anchor="start" size={11} weight={600} fill={RED}>blood in</T>
      <circle cx={56} cy={54} r={28} fill="none" stroke={TUBE} strokeWidth="5" />
      <circle cx={56} cy={54} r={17} fill={RED} />
      {num(56, 54, 1, "#8E2B2B")}
      {num(20, 20, 2, TUBE)}
      <path d="M84,54 q10,-18 20,0 t20,0 t20,0 t16,0 L160,180 q12,18 24,0 L184,76 q8,-16 16,0 t16,0 t16,0 t12,0 L292,76 L292,206" fill="none" stroke={TUBE} strokeWidth="6" strokeLinejoin="round" />
      <path d="M260,76 L292,76 L292,206" fill="none" stroke={CD} strokeWidth="7" />
      {num(122, 28, 3, TUBE)}
      {num(138, 150, 4, TUBE)}
      {num(222, 52, 5, TUBE)}
      {num(318, 140, 6, CD)}
      <T x={292} y={226} size={12} weight={700} fill={CD}>urine ↓</T>
      {key.map(([a, b], i) => (
        <g key={a}>
          {num(14, 254 + i * 38, i + 1, i === 0 ? "#8E2B2B" : i === 5 ? CD : TUBE)}
          <T x={32} y={252 + i * 38} anchor="start" size={13.5} weight={800}>{a}</T>
          <T x={32} y={269 + i * 38} anchor="start" size={12.5} weight={500}>{b}</T>
        </g>
      ))}
    </svg>
  );
}

// Renin–angiotensin–aldosterone system as a flow.
function Raas() {
  const steps = [
    ["Low BP or low blood flow to the kidney", "#4A9CD6"],
    ["Kidney (JGA) releases RENIN", "#4A9CD6"],
    ["Angiotensinogen (liver) → Angiotensin I", "#C99A2E"],
    ["ACE (lungs) → ANGIOTENSIN II", "#D9534F"],
    ["Vessels narrow + ALDOSTERONE holds Na⁺/water", "#D9534F"],
    ["Blood pressure rises", GREEN],
  ];
  return (
    <svg {...svgProps(384, "Renin angiotensin aldosterone system")}>
      {steps.map(([a, c], i) => {
        const y = 4 + i * 64;
        return (
          <g key={i}>
            <rect x={4} y={y} width={352} height={46} rx={12} fill="none" stroke={c} strokeWidth="2.5" />
            <T x={180} y={y + 28} size={13.5} weight={800}>{a}</T>
            {i < 5 && <T x={180} y={y + 61} size={15} weight={900} fill={c}>↓</T>}
          </g>
        );
      })}
      <T x={352} y={257} anchor="end" size={11.5} weight={800} fill="#D9534F">captopril blocks ACE ✕</T>
    </svg>
  );
}

// ---------- Ventilation, research, NMCN ----------
// Alveoli at the end of breathing out, without and with PEEP.
function PeepAlveoli() {
  const al = (cx, open, label, sub, c) => (
    <g>
      <line x1={cx} y1={20} x2={cx} y2={open ? 68 : 104} stroke="currentColor" strokeWidth="6" opacity="0.5" />
      {open ? <circle cx={cx} cy={118} r={52} fill={AIR} opacity="0.85" /> : <ellipse cx={cx} cy={118} rx={40} ry={14} fill={WALL} stroke={MUSCLE} strokeWidth="2" />}
      <T x={cx} y={123} size={13} weight={800} fill={open ? "#fff" : MUSCLE}>{open ? "stays open" : "collapsed"}</T>
      <T x={cx} y={198} size={14.5} weight={900} fill={c}>{label}</T>
      {sub.map((l, i) => <T key={i} x={cx} y={218 + i * 18} size={12.5} weight={500}>{l}</T>)}
    </g>
  );
  return (
    <svg {...svgProps(266, "Alveoli collapse at end-expiration without PEEP and stay open with PEEP")}>
      {al(90, false, "No PEEP", ["pressure falls to 0", "small alveoli collapse", "less area for O₂"], MUSCLE)}
      {al(270, true, "PEEP 5–10 cmH₂O", ["pressure kept above 0", "alveoli stay open", "↑ FRC, ↑ oxygenation"], GREEN)}
    </svg>
  );
}

// Independent, dependent and extraneous variables.
function Variables() {
  return (
    <svg {...svgProps(250, "Independent variable causes change in dependent variable; extraneous variables must be controlled")}>
      <defs><marker id="arrv" markerWidth="10" markerHeight="10" refX="8" refY="5" orient="auto" markerUnits="userSpaceOnUse"><path d="M0,0 L10,5 L0,10 z" fill="currentColor" /></marker></defs>
      <rect x={4} y={20} width={150} height={92} rx={14} fill="none" stroke="#4A9CD6" strokeWidth="3" />
      <T x={79} y={46} size={14} weight={900} fill="#4A9CD6">INDEPENDENT</T>
      <T x={79} y={66} size={12} weight={600}>the cause / treatment</T>
      <T x={79} y={90} size={12} weight={500}>e.g. dietary counselling</T>
      <line x1={156} y1={66} x2={202} y2={66} stroke="currentColor" strokeWidth="3" markerEnd="url(#arrv)" />
      <rect x={206} y={20} width={150} height={92} rx={14} fill="none" stroke={GREEN} strokeWidth="3" />
      <T x={281} y={46} size={14} weight={900} fill={GREEN}>DEPENDENT</T>
      <T x={281} y={66} size={12} weight={600}>the effect / result</T>
      <T x={281} y={90} size={12} weight={500}>e.g. diet compliance</T>
      <rect x={60} y={150} width={240} height={86} rx={14} fill="none" stroke={MUSCLE} strokeWidth="2.5" strokeDasharray="7 5" />
      <T x={180} y={176} size={14} weight={900} fill={MUSCLE}>EXTRANEOUS</T>
      <T x={180} y={196} size={12} weight={600}>can spoil the result: control it</T>
      <T x={180} y={218} size={12} weight={500}>e.g. income, age, other illness</T>
      <line x1={180} y1={148} x2={190} y2={116} stroke={MUSCLE} strokeWidth="2" strokeDasharray="5 4" />
    </svg>
  );
}

// Nursing and Midwifery Council of Nigeria: simplified organogram.
function NmcnOrg() {
  const depts = [["Admin &", "Finance"], ["Planning,", "Research &", "Statistics"], ["Education"], ["Inspectorate"]];
  const cols = ["#C99A2E", "#4A9CD6", GREEN, MUSCLE];
  return (
    <svg {...svgProps(290, "Organogram of the Nursing and Midwifery Council of Nigeria")}>
      <rect x={90} y={4} width={180} height={34} rx={10} fill="#1F3A5F" />
      <T x={180} y={26} size={13.5} weight={900} fill="#fff">Governing Council (Board)</T>
      <line x1={180} y1={38} x2={180} y2={56} stroke="currentColor" strokeWidth="2" />
      <rect x={70} y={56} width={220} height={34} rx={10} fill="none" stroke="currentColor" strokeWidth="2.5" />
      <T x={180} y={78} size={13} weight={800}>Secretary General / Registrar</T>
      <T x={180} y={110} size={11.5} weight={600}>+ Legal, Audit, Public Relations, ICT units</T>
      <line x1={180} y1={118} x2={180} y2={136} stroke="currentColor" strokeWidth="2" />
      <line x1={45} y1={136} x2={315} y2={136} stroke="currentColor" strokeWidth="2" />
      {depts.map((d, i) => {
        const x = 4 + i * 89;
        return (
          <g key={i}>
            <line x1={x + 41} y1={136} x2={x + 41} y2={152} stroke="currentColor" strokeWidth="2" />
            <rect x={x} y={152} width={82} height={74} rx={10} fill="none" stroke={cols[i]} strokeWidth="2.5" />
            {d.map((l, j) => <T key={j} x={x + 41} y={176 + j * 16} size={11.5} weight={800} fill={cols[i]}>{l}</T>)}
          </g>
        );
      })}
      <T x={180} y={254} size={12} weight={600}>Zonal offices: Sokoto, Kaduna, Bauchi,</T>
      <T x={180} y={272} size={12} weight={600}>Enugu, Port Harcourt, Lagos · HQ Abuja</T>
    </svg>
  );
}

// ---------- Diabetes, pharmacology, behaviour ----------
// Insulin lowers, glucagon raises blood glucose.
function GlucoseBalance() {
  return (
    <svg {...svgProps(300, "Insulin lowers blood glucose and glucagon raises it")}>
      <rect x={110} y={110} width={140} height={70} rx={14} fill="none" stroke="currentColor" strokeWidth="2.5" />
      <T x={180} y={138} size={14} weight={900}>Blood glucose</T>
      <T x={180} y={160} size={12.5} weight={600}>4 – 7 mmol/L</T>
      <rect x={4} y={8} width={160} height={88} rx={14} fill="#4A9CD6" opacity="0.15" stroke="#4A9CD6" strokeWidth="2.5" />
      <T x={84} y={32} size={14.5} weight={900} fill="#4A9CD6">INSULIN (β cells)</T>
      <T x={84} y={52} size={12} weight={600}>after a meal</T>
      <T x={84} y={70} size={12} weight={500}>sugar into cells, stored</T>
      <T x={84} y={87} size={12} weight={800} fill="#4A9CD6">glucose ↓</T>
      <rect x={196} y={8} width={160} height={88} rx={14} fill="#E07B39" opacity="0.15" stroke="#E07B39" strokeWidth="2.5" />
      <T x={276} y={32} size={14.5} weight={900} fill="#E07B39">GLUCAGON (α cells)</T>
      <T x={276} y={52} size={12} weight={600}>when fasting</T>
      <T x={276} y={70} size={12} weight={500}>liver releases glucose</T>
      <T x={276} y={87} size={12} weight={800} fill="#E07B39">glucose ↑</T>
      <line x1={84} y1={96} x2={140} y2={110} stroke="#4A9CD6" strokeWidth="3" />
      <line x1={276} y1={96} x2={220} y2={110} stroke="#E07B39" strokeWidth="3" />
      <rect x={4} y={200} width={170} height={92} rx={14} fill="none" stroke={MUSCLE} strokeWidth="2.5" />
      <T x={89} y={224} size={13.5} weight={900} fill={MUSCLE}>Type 1</T>
      <T x={89} y={244} size={12} weight={600}>β cells destroyed</T>
      <T x={89} y={262} size={12} weight={500}>no insulin → DKA</T>
      <T x={89} y={280} size={12} weight={500}>young, insulin for life</T>
      <rect x={186} y={200} width={170} height={92} rx={14} fill="none" stroke="#C99A2E" strokeWidth="2.5" />
      <T x={271} y={224} size={13.5} weight={900} fill="#C99A2E">Type 2</T>
      <T x={271} y={244} size={12} weight={600}>insulin resistance</T>
      <T x={271} y={262} size={12} weight={500}>pancreas tires out</T>
      <T x={271} y={280} size={12} weight={500}>adults, obesity, 90–95%</T>
    </svg>
  );
}

// Three classic theories of emotion as sequences.
function EmotionTheories() {
  const rows = [
    ["James–Lange", ["Snake", "Heart races", "I feel afraid"], "#4A9CD6", "body first, then the feeling"],
    ["Cannon–Bard", ["Snake", "Body reacts", "+ fear together"], "#C99A2E", "thalamus signals both at once"],
    ["Schachter–Singer", ["Arousal", "Label it", "Emotion"], GREEN, "arousal + how we interpret it"],
  ];
  return (
    <svg {...svgProps(330, "James-Lange, Cannon-Bard and Schachter-Singer theories of emotion")}>
      {rows.map(([name, steps, c, note], i) => {
        const y = 6 + i * 108;
        return (
          <g key={name}>
            <T x={4} y={y + 16} anchor="start" size={14.5} weight={900} fill={c}>{name}</T>
            {steps.map((st, j) => (
              <g key={j}>
                <rect x={4 + j * 120} y={y + 26} width={108} height={44} rx={10} fill="none" stroke={c} strokeWidth="2.5" />
                <T x={58 + j * 120} y={y + 53} size={12.5} weight={700}>{st}</T>
                {j < 2 && <T x={118 + j * 120} y={y + 54} size={14} weight={900} fill={c}>→</T>}
              </g>
            ))}
            <T x={4} y={y + 92} anchor="start" size={12} weight={500}>{note}</T>
          </g>
        );
      })}
    </svg>
  );
}

// Dose-response of sedative-hypnotics (redrawn from the lecture).
function SedationDose() {
  return (
    <svg {...svgProps(272, "Increasing dose of a sedative moves from sedation to hypnosis, anaesthesia and coma")}>
      <line x1={110} y1={20} x2={110} y2={200} stroke="currentColor" strokeWidth="2" />
      <line x1={110} y1={200} x2={350} y2={200} stroke="currentColor" strokeWidth="2" />
      {["Coma", "Anaesthesia", "Hypnosis (sleep)", "Sedation (calm)"].map((l, i) => (
        <g key={l}><line x1={104} y1={36 + i * 44} x2={110} y2={36 + i * 44} stroke="currentColor" strokeWidth="2" /><T x={100} y={41 + i * 44} anchor="end" size={12} weight={700}>{l}</T></g>
      ))}
      <path d="M112,198 L330,30" stroke={MUSCLE} strokeWidth="3.5" fill="none" />
      <T x={300} y={30} size={12.5} weight={900} fill={MUSCLE}>Drug A</T>
      <path d="M112,198 L190,130 Q215,118 240,122 L345,122" stroke="#4A9CD6" strokeWidth="3.5" fill="none" />
      <T x={318} y={114} size={12.5} weight={900} fill="#4A9CD6">Drug B</T>
      <T x={230} y={222} size={12.5} weight={700}>Increasing dose →</T>
      <T x={180} y={244} size={11.5} weight={500}>A (barbiturate): keeps deepening</T>
      <T x={180} y={262} size={11.5} weight={500}>B (benzodiazepine): levels off</T>
    </svg>
  );
}

export const FIGURES = { ...MID_FIGURES, ...MH_FIGURES, ...MS_FIGURES, ...AP_FIGURES, ...CH_FIGURES, ...MS2_FIGURES, ...PH_FIGURES, ...MB_FIGURES, ...NU_FIGURES, ...CM_FIGURES, ...FN_FIGURES, ...PO_FIGURES, ...AN_FIGURES, ...ON_FIGURES, ...MW2_FIGURES, ...PO2_FIGURES, ...AN2_FIGURES, ...ON2_FIGURES, airway: Airway, airTrapping: AirTrapping, circuit: Circuit, ladder: Ladder, drcab: Drcab, chain: Chain, burnZones: BurnZones, burnDepth: BurnDepth, ruleOfNines: RuleOfNines, phScale: PhScale, abgSteps: AbgSteps, shockTypes: ShockTypes, sepsisLadder: SepsisLadder, gcsScale: GcsScale, computerParts: ComputerParts, foodFunctions: FoodFunctions, nephron: Nephron, raas: Raas, peepAlveoli: PeepAlveoli, variables: Variables, nmcnOrg: NmcnOrg, glucoseBalance: GlucoseBalance, emotionTheories: EmotionTheories, sedationDose: SedationDose };
