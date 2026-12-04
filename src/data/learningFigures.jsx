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

export const FIGURES = { airway: Airway, airTrapping: AirTrapping, circuit: Circuit, ladder: Ladder };
