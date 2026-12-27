// Drawn illustrations for the General Nursing & Midwifery "Illustrated" lessons.
// Same rules as learningFigures.jsx: viewBox 360 wide, text in currentColor so
// it follows the light/dark theme, fills chosen to read on both.

const BLUE = "#4A9CD6", RED = "#D9534F", PINK = "#F2B8B5", GOLD = "#E3B341", GREEN = "#2FB673", ORANGE = "#E07B39", PURPLE = "#9B3B8E", GREY = "#6B7A8C";
const svgProps = (h, label) => ({ viewBox: `0 0 360 ${h}`, width: "100%", role: "img", "aria-label": label, style: { display: "block", maxWidth: 520, margin: "0 auto", fontFamily: "inherit" } });

function T({ x, y, children, anchor = "middle", size = 14, weight = 600, fill = "currentColor" }) {
  return <text x={x} y={y} textAnchor={anchor} fontSize={size} fontWeight={weight} fill={fill}>{children}</text>;
}
const Arrow = ({ id = "a" }) => (
  <defs><marker id={id} viewBox="0 0 10 10" refX="8" refY="5" markerWidth="6" markerHeight="6" orient="auto"><path d="M0 0 L10 5 L0 10 z" fill="currentColor" /></marker></defs>
);

// Fetal skull seen from above: sutures and fontanelles.
function FetalSkull() {
  return (
    <svg {...svgProps(446, "Fetal skull seen from above showing sutures and fontanelles")}>
      <T x={180} y={18} size={13} weight={700}>FRONT (face / sinciput)</T>
      <ellipse cx={180} cy={180} rx={118} ry={148} fill={PINK} opacity="0.45" stroke="currentColor" strokeWidth="2.5" />
      {/* frontal suture */}
      <line x1={180} y1={34} x2={180} y2={112} stroke="currentColor" strokeWidth="2" strokeDasharray="5 4" />
      {/* coronal suture */}
      <path d="M72 138 Q180 108 288 138" stroke="currentColor" strokeWidth="2.5" fill="none" />
      {/* sagittal suture */}
      <line x1={180} y1={146} x2={180} y2={262} stroke="currentColor" strokeWidth="2.5" />
      {/* lambdoid suture */}
      <path d="M114 292 L180 272 L246 292" stroke="currentColor" strokeWidth="2.5" fill="none" />
      {/* anterior fontanelle (diamond) */}
      <path d="M180 100 L204 128 L180 156 L156 128 Z" fill={GOLD} stroke="currentColor" strokeWidth="2" />
      {/* posterior fontanelle (triangle) */}
      <path d="M180 262 L196 284 L164 284 Z" fill={BLUE} stroke="currentColor" strokeWidth="2" />
      <T x={214} y={133} anchor="start" size={13} weight={900}>A</T>
      <T x={204} y={282} anchor="start" size={13} weight={900}>P</T>
      <path d="M8 386 L20 372 L32 386 L20 400 Z" fill={GOLD} stroke="currentColor" strokeWidth="1.5" />
      <T x={42} y={384} anchor="start" size={12.5} weight={800}>A = Anterior fontanelle (bregma)</T>
      <T x={42} y={400} anchor="start" size={11.5} weight={500}>diamond, 4 sutures meet, closes about 18 months</T>
      <path d="M20 412 L32 432 L8 432 Z" fill={BLUE} stroke="currentColor" strokeWidth="1.5" />
      <T x={42} y={424} anchor="start" size={12.5} weight={800}>P = Posterior fontanelle</T>
      <T x={42} y={440} anchor="start" size={11.5} weight={500}>triangle, 3 sutures meet, closes about 6–8 weeks</T>
      <T x={186} y={72} anchor="start" size={11.5} weight={600}>frontal</T>
      <T x={60} y={128} anchor="start" size={11.5} weight={600}>coronal</T>
      <T x={186} y={214} anchor="start" size={11.5} weight={600}>sagittal</T>
      <T x={246} y={286} anchor="start" size={11.5} weight={600}>lambdoid</T>
      <T x={180} y={354} size={13} weight={700}>BACK (occiput)</T>
    </svg>
  );
}

// Presenting diameters of the fetal skull: smaller = easier birth.
function SkullDiameters() {
  const rows = [
    ["Suboccipitobregmatic", 9.5, "Well-flexed vertex", GREEN],
    ["Suboccipitofrontal", 10, "Partly flexed vertex", GREEN],
    ["Occipitofrontal", 11.5, "Deflexed head (often OP)", GOLD],
    ["Mentovertical", 13.5, "Brow: too big to deliver", RED],
    ["Submentobregmatic", 9.5, "Face presentation", BLUE],
  ];
  const scale = 18;
  return (
    <svg {...svgProps(320, "Bar chart of the presenting diameters of the fetal skull")}>
      {rows.map(([name, cm, pres, c], i) => {
        const y = 10 + i * 60;
        return (
          <g key={name}>
            <T x={0} y={y + 12} anchor="start" size={13} weight={800}>{name}</T>
            <rect x={0} y={y + 20} width={cm * scale} height={20} rx={5} fill={c} />
            <T x={cm * scale + 6} y={y + 35} anchor="start" size={13} weight={800}>{cm} cm</T>
            <T x={0} y={y + 55} anchor="start" size={12} weight={500}>{pres}</T>
          </g>
        );
      })}
    </svg>
  );
}

// Pelvis: AP vs transverse at inlet, cavity and outlet.
function PelvisDiameters() {
  const levels = [["Inlet (brim)", 11, 13], ["Cavity", 12, 12], ["Outlet", 13, 11]];
  const s = 13;
  return (
    <svg {...svgProps(300, "Antero-posterior and transverse diameters of the pelvis at inlet, cavity and outlet")}>
      {levels.map(([name, ap, tr], i) => {
        const y = 8 + i * 78;
        return (
          <g key={name}>
            <T x={0} y={y + 14} anchor="start" size={14} weight={800}>{name}</T>
            <rect x={0} y={y + 22} width={ap * s} height={18} rx={4} fill={BLUE} />
            <T x={ap * s + 6} y={y + 36} anchor="start" size={12.5} weight={700}>AP {ap} cm</T>
            <rect x={0} y={y + 46} width={tr * s} height={18} rx={4} fill={ORANGE} />
            <T x={tr * s + 6} y={y + 60} anchor="start" size={12.5} weight={700}>Transverse {tr} cm</T>
          </g>
        );
      })}
      <T x={0} y={256} anchor="start" size={12.5} weight={700}>Widest at the inlet = side to side → head enters transverse.</T>
      <T x={0} y={276} anchor="start" size={12.5} weight={700}>Widest at the outlet = front to back → head rotates</T>
      <T x={0} y={294} anchor="start" size={12.5} weight={700}>to occipito-anterior and is born face down.</T>
    </svg>
  );
}

// The stages of labour on a timeline.
function LabourStages() {
  const st = [
    ["1st stage", "Latent → active (from 5 cm)", "Contractions open the cervix to 10 cm", BLUE, 150],
    ["2nd", "Full dilatation → birth", "Mother pushes; baby born", ORANGE, 70],
    ["3rd", "Birth → placenta", "≤ 30 min with AMTSL", GREEN, 60],
    ["4th", "1–2 h after", "Watch for PPH", PURPLE, 60],
  ];
  let x = 0;
  return (
    <svg {...svgProps(250, "Timeline of the four stages of labour")}>
      {st.map(([name, span, what, c, w], i) => {
        const g = (
          <g key={name}>
            <rect x={x} y={20} width={w - 4} height={44} rx={8} fill={c} />
            <T x={x + (w - 4) / 2} y={47} size={13} weight={800} fill="#fff">{name}</T>
          </g>
        );
        x += w;
        return g;
      })}
      {st.map(([name, span, what, c], i) => (
        <g key={name + "k"}>
          <rect x={0} y={84 + i * 40} width={14} height={14} rx={3} fill={c} />
          <T x={22} y={96 + i * 40} anchor="start" size={13} weight={800}>{span}</T>
          <T x={22} y={113 + i * 40} anchor="start" size={12} weight={500}>{what}</T>
        </g>
      ))}
    </svg>
  );
}

// The cardinal movements (mechanism) of labour.
function Mechanism() {
  const s = [
    ["Descent", "Head moves down through the pelvis"],
    ["Flexion", "Chin to chest: smallest diameter (9.5 cm) leads"],
    ["Internal rotation", "Occiput turns to the front (under the pubis)"],
    ["Extension", "Head is born by extending (crowning)"],
    ["Restitution", "Head untwists to line up with the shoulders"],
    ["External rotation", "Shoulders turn to front–back; head follows"],
    ["Expulsion", "Anterior then posterior shoulder; body follows"],
  ];
  return (
    <svg {...svgProps(7 * 46 + 6, "The seven cardinal movements of labour")}>
      {s.map(([a, b], i) => {
        const y = 4 + i * 46;
        return (
          <g key={a}>
            <circle cx={20} cy={y + 20} r={18} fill={i < 4 ? BLUE : GREEN} />
            <T x={20} y={y + 26} size={16} weight={900} fill="#fff">{i + 1}</T>
            <T x={48} y={y + 16} anchor="start" size={14.5} weight={800}>{a}</T>
            <T x={48} y={y + 34} anchor="start" size={12.5} weight={500}>{b}</T>
            {i < 6 && <line x1={20} y1={y + 38} x2={20} y2={y + 50} stroke="currentColor" strokeWidth="2" opacity="0.4" />}
          </g>
        );
      })}
    </svg>
  );
}

// Classic WHO partograph cervicograph with alert and action lines.
function Cervicograph() {
  const X = h => 44 + h * 25, Y = cm => 230 - (cm - 4) * 32;
  const plot = [[0, 4], [2, 5], [4, 6], [6, 7], [8, 9], [9, 10]];
  return (
    <svg {...svgProps(286, "Partograph cervicograph showing alert and action lines")}>
      {[4, 5, 6, 7, 8, 9, 10].map(cm => (
        <g key={cm}>
          <line x1={44} y1={Y(cm)} x2={344} y2={Y(cm)} stroke="currentColor" strokeWidth="0.6" opacity="0.25" />
          <T x={36} y={Y(cm) + 5} anchor="end" size={12} weight={600}>{cm}</T>
        </g>
      ))}
      {[0, 2, 4, 6, 8, 10, 12].map(h => <T key={h} x={X(h)} y={252} size={12} weight={600}>{h}</T>)}
      <T x={194} y={272} size={12.5} weight={700}>Hours in active labour</T>
      <T x={10} y={14} anchor="start" size={12.5} weight={700}>Cervix (cm)</T>
      <line x1={X(0)} y1={Y(4)} x2={X(6)} y2={Y(10)} stroke={GOLD} strokeWidth="3" />
      <line x1={X(4)} y1={Y(4)} x2={X(10)} y2={Y(10)} stroke={RED} strokeWidth="3" />
      <T x={X(2.2)} y={Y(8.6)} size={12.5} weight={800} fill={GOLD}>ALERT</T>
      <T x={X(9.4)} y={Y(7.4)} size={12.5} weight={800} fill={RED}>ACTION</T>
      <polyline points={plot.map(([h, c]) => `${X(h)},${Y(c)}`).join(" ")} fill="none" stroke={BLUE} strokeWidth="2.5" />
      {plot.map(([h, c], i) => <text key={i} x={X(h)} y={Y(c) + 5} textAnchor="middle" fontSize="15" fontWeight="900" fill={BLUE}>×</text>)}
    </svg>
  );
}

// The 4 Ts of postpartum haemorrhage.
function FourTs() {
  const cells = [
    ["TONE", "≈70%", "Soft uterus (atony)", "Massage + oxytocin", BLUE],
    ["TRAUMA", "≈20%", "Tears, rupture, inversion", "Find and repair", RED],
    ["TISSUE", "≈10%", "Retained placenta / clots", "Remove", GOLD],
    ["THROMBIN", "<1%", "Clotting failure (DIC)", "Blood products", PURPLE],
  ];
  return (
    <svg {...svgProps(268, "The four Ts: causes of postpartum haemorrhage")}>
      {cells.map(([a, pct, cause, fix, c], i) => {
        const x = (i % 2) * 182, y = Math.floor(i / 2) * 134;
        return (
          <g key={a}>
            <rect x={x} y={y} width={176} height={126} rx={12} fill={c} opacity="0.92" />
            <T x={x + 88} y={y + 30} size={18} weight={900} fill="#fff">{a}</T>
            <T x={x + 88} y={y + 52} size={14} weight={800} fill="#fff">{pct}</T>
            <T x={x + 88} y={y + 80} size={12} weight={600} fill="#fff">{cause}</T>
            <T x={x + 88} y={y + 106} size={12.5} weight={800} fill="#fff">→ {fix}</T>
          </g>
        );
      })}
    </svg>
  );
}

// Step-up management of PPH.
function PphLadder() {
  const steps = [
    ["Call for help · rub the uterus · oxytocin", "Empty bladder, check placenta is complete"],
    ["2 large IV lines · fluids · bloods · TXA 1 g", "Ergometrine/misoprostol if still bleeding"],
    ["Bimanual compression · balloon tamponade", "NASG for transfer"],
    ["Theatre", "Repair, B-Lynch suture, ligation, hysterectomy"],
  ];
  const colors = [GREEN, GOLD, ORANGE, RED];
  return (
    <svg {...svgProps(262, "Step-up management of postpartum haemorrhage")}>
      {steps.map(([a, b], i) => {
        const y = 196 - i * 64, x = i * 10;
        return (
          <g key={i}>
            <rect x={x} y={y} width={360 - x} height={58} rx={10} fill={colors[i]} />
            <T x={x + 12} y={y + 24} anchor="start" size={13.5} weight={800} fill="#fff">{`${i + 1}. ${a}`}</T>
            <T x={x + 12} y={y + 45} anchor="start" size={12} weight={500} fill="#fff">{b}</T>
          </g>
        );
      })}
    </svg>
  );
}

// Magnesium sulphate: regimen and the three safety checks.
function MgChecks() {
  const checks = [["Breathing", "RR ≥ 16/min"], ["Reflexes", "Knee jerk present"], ["Urine", "≥ 30 ml/hour"]];
  return (
    <svg {...svgProps(300, "Magnesium sulphate regimen and the safety checks before each dose")}>
      <rect x={0} y={0} width={360} height={92} rx={12} fill={BLUE} />
      <T x={14} y={26} anchor="start" size={14} weight={900} fill="#fff">Pritchard regimen</T>
      <T x={14} y={50} anchor="start" size={12.5} weight={600} fill="#fff">Load: 4 g IV slowly + 5 g IM each buttock</T>
      <T x={14} y={72} anchor="start" size={12.5} weight={600} fill="#fff">Then 5 g IM every 4 h, alternate buttocks, 24 h</T>
      <T x={180} y={122} size={14} weight={800}>Before EVERY dose, check all three:</T>
      {checks.map(([a, b], i) => (
        <g key={a}>
          <rect x={i * 122} y={136} width={116} height={78} rx={10} fill={GREEN} />
          <T x={i * 122 + 58} y={166} size={14.5} weight={900} fill="#fff">{a}</T>
          <T x={i * 122 + 58} y={190} size={12} weight={700} fill="#fff">{b}</T>
        </g>
      ))}
      <rect x={0} y={228} width={360} height={66} rx={12} fill={RED} />
      <T x={180} y={254} size={13.5} weight={900} fill="#fff">Any check fails → withhold and call the doctor</T>
      <T x={180} y={278} size={12.5} weight={700} fill="#fff">Antidote: calcium gluconate 10% 10 ml IV slowly</T>
    </svg>
  );
}

// Good vs poor attachment at the breast.
function Attachment() {
  const good = ["Mouth wide open", "More areola above top lip", "Lower lip turned out", "Chin touches the breast", "Slow, deep sucks; no pain"];
  const poor = ["Mouth not wide", "Only the nipple in mouth", "Lips pushed in", "Chin away from breast", "Clicking, dimpled cheeks"];
  return (
    <svg {...svgProps(300, "Signs of good and poor attachment at the breast")}>
      {/* simple side view: breast and mouth */}
      <path d="M0 60 Q70 0 140 60 Q70 120 0 60" fill={PINK} stroke="currentColor" strokeWidth="2" />
      <ellipse cx={118} cy={60} rx={16} ry={22} fill="#C07A6A" />
      <path d="M136 34 Q164 60 136 86" stroke={GREEN} strokeWidth="6" fill="none" strokeLinecap="round" />
      <T x={176} y={44} anchor="start" size={12.5} weight={800} fill={GREEN}>Wide mouth takes in</T>
      <T x={176} y={62} anchor="start" size={12.5} weight={800} fill={GREEN}>nipple + much areola,</T>
      <T x={176} y={80} anchor="start" size={12.5} weight={800} fill={GREEN}>more below than above</T>
      <rect x={0} y={118} width={176} height={178} rx={10} fill={GREEN} opacity="0.15" stroke={GREEN} strokeWidth="2" />
      <rect x={184} y={118} width={176} height={178} rx={10} fill={RED} opacity="0.12" stroke={RED} strokeWidth="2" />
      <T x={88} y={140} size={14} weight={900} fill={GREEN}>✓ Good</T>
      <T x={272} y={140} size={14} weight={900} fill={RED}>✗ Poor</T>
      {good.map((g, i) => <T key={g} x={10} y={168 + i * 26} anchor="start" size={12} weight={600}>{g}</T>)}
      {poor.map((g, i) => <T key={g} x={194} y={168 + i * 26} anchor="start" size={12} weight={600}>{g}</T>)}
    </svg>
  );
}

// Routine immunisation timeline (Nigeria, simplified).
function ImmunTimeline() {
  const pts = [
    ["Birth", "BCG · OPV0 · Hep B0"],
    ["6 weeks", "Penta1 · OPV1 · PCV1 · Rota1 · IPV1"],
    ["10 weeks", "Penta2 · OPV2 · PCV2 · Rota2"],
    ["14 weeks", "Penta3 · OPV3 · PCV3 · Rota3 · IPV2"],
    ["6 months", "Vitamin A (then every 6 months)"],
    ["9 months", "Measles 1 · Yellow fever · Men A"],
    ["15 months", "Measles 2"],
  ];
  return (
    <svg {...svgProps(pts.length * 44 + 8, "Routine childhood immunisation timeline")}>
      <line x1={18} y1={14} x2={18} y2={pts.length * 44 - 14} stroke="currentColor" strokeWidth="3" opacity="0.35" />
      {pts.map(([age, v], i) => {
        const y = 14 + i * 44;
        return (
          <g key={age}>
            <circle cx={18} cy={y} r={10} fill={i === 0 ? GOLD : i < 4 ? BLUE : GREEN} />
            <T x={40} y={y - 2} anchor="start" size={14} weight={800}>{age}</T>
            <T x={40} y={y + 16} anchor="start" size={12} weight={500}>{v}</T>
          </g>
        );
      })}
    </svg>
  );
}

// Fetal circulation: the three shunts.
function FetalCirculation() {
  const box = (x, y, w, txt, c, sub) => (
    <g>
      <rect x={x} y={y} width={w} height={sub ? 44 : 32} rx={8} fill={c} />
      <T x={x + w / 2} y={y + 21} size={12.5} weight={800} fill="#fff">{txt}</T>
      {sub && <T x={x + w / 2} y={y + 37} size={10.5} weight={600} fill="#fff">{sub}</T>}
    </g>
  );
  return (
    <svg {...svgProps(404, "Fetal circulation and its three shunts")}>
      <Arrow id="fc" />
      {box(110, 0, 140, "Placenta (O₂ in)", RED)}
      <line x1={180} y1={32} x2={180} y2={52} stroke="currentColor" strokeWidth="2" markerEnd="url(#fc)" />
      {box(100, 54, 160, "Umbilical vein", RED, "carries OXYGENATED blood")}
      <line x1={180} y1={98} x2={180} y2={116} stroke="currentColor" strokeWidth="2" markerEnd="url(#fc)" />
      {box(80, 118, 200, "① Ductus venosus", PURPLE, "bypasses the LIVER")}
      <line x1={180} y1={162} x2={180} y2={180} stroke="currentColor" strokeWidth="2" markerEnd="url(#fc)" />
      {box(110, 182, 140, "Right atrium", BLUE)}
      <line x1={140} y1={214} x2={80} y2={242} stroke="currentColor" strokeWidth="2" markerEnd="url(#fc)" />
      <line x1={220} y1={214} x2={280} y2={242} stroke="currentColor" strokeWidth="2" markerEnd="url(#fc)" />
      {box(0, 244, 168, "② Foramen ovale", PURPLE, "RA → LA, skips LUNGS")}
      {box(192, 244, 168, "Right ventricle", BLUE, "→ pulmonary artery")}
      <line x1={276} y1={288} x2={276} y2={306} stroke="currentColor" strokeWidth="2" markerEnd="url(#fc)" />
      {box(192, 308, 168, "③ Ductus arteriosus", PURPLE, "PA → aorta, skips LUNGS")}
      <line x1={84} y1={288} x2={84} y2={306} stroke="currentColor" strokeWidth="2" markerEnd="url(#fc)" />
      {box(0, 308, 168, "Left heart → aorta", BLUE, "→ brain and body")}
      <line x1={84} y1={352} x2={130} y2={366} stroke="currentColor" strokeWidth="2" markerEnd="url(#fc)" />
      <line x1={276} y1={352} x2={230} y2={366} stroke="currentColor" strokeWidth="2" markerEnd="url(#fc)" />
      {box(60, 368, 240, "Umbilical arteries → placenta", GREY)}
    </svg>
  );
}

export const MID_FIGURES = {
  fetalSkull: FetalSkull, skullDiameters: SkullDiameters, pelvisDiameters: PelvisDiameters,
  labourStages: LabourStages, mechanism: Mechanism, cervicograph: Cervicograph,
  fourTs: FourTs, pphLadder: PphLadder, mgChecks: MgChecks, attachment: Attachment,
  immunTimeline: ImmunTimeline, fetalCirculation: FetalCirculation,
};
