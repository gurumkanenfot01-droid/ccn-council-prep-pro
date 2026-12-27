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

// Fundal height at different weeks of pregnancy.
function FundalHeight() {
  const marks = [["36 wk", 70, "At the xiphisternum"], ["40 wk", 104, "Drops as head engages"], ["28 wk", 150, "Above the umbilicus"], ["20–24 wk", 196, "At the umbilicus"], ["16 wk", 252, "Halfway to umbilicus"], ["12 wk", 292, "Just above symphysis"]];
  return (
    <svg {...svgProps(340, "Height of the uterine fundus at different weeks of pregnancy")}>
      <path d="M14 30 Q6 180 40 330 L160 330 Q194 180 186 30" fill={PINK} opacity="0.35" stroke="currentColor" strokeWidth="2" />
      <path d="M88 50 L100 38 L112 50" stroke="currentColor" strokeWidth="2" fill="none" />
      <T x={100} y={30} size={11} weight={600}>xiphisternum</T>
      <circle cx={100} cy={200} r={5} fill="currentColor" />
      <T x={100} y={218} size={11} weight={600}>umbilicus</T>
      <line x1={60} y1={312} x2={140} y2={312} stroke="currentColor" strokeWidth="3" />
      <T x={100} y={330} size={11} weight={600}>symphysis pubis</T>
      {marks.map(([w, y, txt], i) => (
        <g key={w}>
          <path d={`M54 ${y + 8} Q100 ${y - 12} 146 ${y + 8}`} stroke={i === 1 ? GREEN : BLUE} strokeWidth="2.5" fill="none" strokeDasharray={i === 1 ? "5 4" : "0"} />
          <line x1={148} y1={y + 2} x2={206} y2={y + 2} stroke="currentColor" strokeWidth="1" opacity="0.5" />
          <T x={210} y={y} anchor="start" size={12.5} weight={800}>{w}</T>
          <T x={210} y={y + 15} anchor="start" size={10.5} weight={500}>{txt}</T>
        </g>
      ))}
    </svg>
  );
}

// The four Leopold manoeuvres.
function Leopold() {
  const g = [
    ["1 · Fundal grip", "Hands on the fundus: what is at the top? Soft and broad = breech; hard and round = head.", "Finds the LIE and what is in the fundus"],
    ["2 · Lateral grip", "Hands on each side: smooth firm curve = back; knobbly small parts = limbs.", "Finds the POSITION (where the back is)"],
    ["3 · Pawlik's grip", "One hand grasps the lower pole above the pubis.", "Finds the PRESENTATION and if it is free"],
    ["4 · Pelvic grip", "Facing her feet, fingers slide down into the pelvis.", "Finds ENGAGEMENT (fifths palpable)"],
  ];
  const c = [BLUE, GREEN, ORANGE, PURPLE];
  return (
    <svg {...svgProps(4 * 82, "The four Leopold manoeuvres of abdominal palpation")}>
      {g.map(([a, b, d], i) => {
        const y = i * 82;
        return (
          <g key={a}>
            <rect x={0} y={y} width={360} height={76} rx={10} fill={c[i]} opacity="0.14" stroke={c[i]} strokeWidth="2" />
            <T x={12} y={y + 22} anchor="start" size={14} weight={900} fill={c[i]}>{a}</T>
            <T x={12} y={y + 42} anchor="start" size={11.5} weight={500}>{b.length > 58 ? b.slice(0, b.lastIndexOf(" ", 58)) : b}</T>
            <T x={12} y={y + 56} anchor="start" size={11.5} weight={500}>{b.length > 58 ? b.slice(b.lastIndexOf(" ", 58) + 1) : ""}</T>
            <T x={12} y={y + 71} anchor="start" size={11.5} weight={800}>→ {d}</T>
          </g>
        );
      })}
    </svg>
  );
}

// Fifths of the head palpable above the brim.
function Fifths() {
  return (
    <svg {...svgProps(248, "Fifths of the fetal head palpable above the pelvic brim")}>
      <T x={356} y={134} anchor="end" size={11} weight={800}>brim</T>
      {[5, 4, 3, 2, 1, 0].map((f, i) => {
        const x = 8 + i * 58, cy = 142 - 44 * f / 5 + 22;
        return (
          <g key={f}>
            <circle cx={x + 24} cy={cy} r={22} fill={f <= 2 ? GREEN : GOLD} opacity="0.9" />
            <line x1={x - 4} y1={142} x2={x + 52} y2={142} stroke="currentColor" strokeWidth="3" />
            <T x={x + 24} y={206} size={14} weight={900}>{f}/5</T>
          </g>
        );
      })}
      <circle cx={20} cy={232} r={8} fill={GOLD} /><T x={32} y={237} anchor="start" size={12} weight={700}>not engaged (5/5–3/5)</T>
      <circle cx={196} cy={232} r={8} fill={GREEN} /><T x={208} y={237} anchor="start" size={12} weight={700}>engaged (≤ 2/5)</T>
    </svg>
  );
}

// Apgar score card.
function ApgarCard() {
  const rows = [
    ["A", "Appearance", "Blue/pale all over", "Body pink, limbs blue", "Pink all over"],
    ["P", "Pulse", "Absent", "< 100", "≥ 100"],
    ["G", "Grimace", "No response", "Grimace", "Cry, cough, sneeze"],
    ["A", "Activity", "Limp", "Some flexion", "Active movement"],
    ["R", "Respiration", "Absent", "Slow, irregular", "Good cry"],
  ];
  const cx = [0, 118, 200, 282];
  return (
    <svg {...svgProps(258, "Apgar score: five signs scored 0, 1 or 2")}>
      {["Sign", "0", "1", "2"].map((h, i) => (
        <g key={h}><rect x={cx[i]} y={0} width={i ? 76 : 114} height={28} rx={6} fill={[GREY, RED, GOLD, GREEN][i]} /><T x={cx[i] + (i ? 38 : 57)} y={19} size={13} weight={900} fill="#fff">{h}</T></g>
      ))}
      {rows.map(([l, n, a, b, c], r) => {
        const y = 34 + r * 44;
        return (
          <g key={n}>
            <circle cx={16} cy={y + 20} r={14} fill={BLUE} /><T x={16} y={y + 25} size={14} weight={900} fill="#fff">{l}</T>
            <T x={36} y={y + 25} anchor="start" size={12.5} weight={800}>{n}</T>
            {[a, b, c].map((v, j) => {
              const words = v.split(" "); const half = Math.ceil(words.length / 2);
              const l1 = v.length > 12 ? words.slice(0, half).join(" ") : v, l2 = v.length > 12 ? words.slice(half).join(" ") : "";
              return (<g key={j}><T x={cx[j + 1] + 38} y={y + (l2 ? 18 : 25)} size={10.5} weight={600}>{l1}</T>{l2 && <T x={cx[j + 1] + 38} y={y + 32} size={10.5} weight={600}>{l2}</T>}</g>);
            })}
          </g>
        );
      })}
    </svg>
  );
}

// Newborn resuscitation: the Golden Minute.
function GoldenMinute() {
  const s = [
    ["At birth", "Dry thoroughly, keep warm, assess breathing", GREEN],
    ["Not breathing?", "Clear airway if needed, stimulate (rub back)", GOLD],
    ["Still not breathing by 60 s", "Ventilate with bag and mask, 40–60 breaths/min", ORANGE],
    ["Check heart rate", "HR < 100: improve ventilation; HR < 60 after 30 s good ventilation: compressions 3:1", RED],
  ];
  return (
    <svg {...svgProps(4 * 70 + 10, "Newborn resuscitation steps within the golden minute")}>
      <Arrow id="gm" />
      {s.map(([a, b, c], i) => {
        const y = i * 70;
        const long = b.length > 52;
        return (
          <g key={a}>
            <rect x={0} y={y} width={360} height={58} rx={10} fill={c} />
            <T x={12} y={y + 22} anchor="start" size={14} weight={900} fill="#fff">{a}</T>
            <T x={12} y={y + 40} anchor="start" size={11.5} weight={600} fill="#fff">{long ? b.slice(0, b.indexOf(";") + 1) : b}</T>
            {long && <T x={12} y={y + 53} anchor="start" size={11.5} weight={600} fill="#fff">{b.slice(b.indexOf(";") + 2)}</T>}
            {i < 3 && <line x1={180} y1={y + 58} x2={180} y2={y + 68} stroke="currentColor" strokeWidth="2" markerEnd="url(#gm)" />}
          </g>
        );
      })}
    </svg>
  );
}

// Jaundice spreading head to toe (Kramer zones).
function JaundiceZones() {
  const z = [["1", "Head and neck", "~100"], ["2", "Chest to umbilicus", "~150"], ["3", "Below umbilicus to knees", "~200"], ["4", "Arms and lower legs", "~250"], ["5", "Palms and soles", "> 250"]];
  const shade = ["#F6E7A1", "#F1D873", "#E9C443", "#E0AE1C", "#C98F0B"];
  return (
    <svg {...svgProps(300, "Jaundice spreads from head to toe as bilirubin rises")}>
      {/* simple baby outline with zones */}
      <circle cx={70} cy={40} r={28} fill={shade[0]} stroke="currentColor" strokeWidth="1.5" />
      <rect x={42} y={70} width={56} height={56} rx={12} fill={shade[1]} stroke="currentColor" strokeWidth="1.5" />
      <rect x={42} y={126} width={56} height={70} rx={10} fill={shade[2]} stroke="currentColor" strokeWidth="1.5" />
      <rect x={14} y={74} width={22} height={96} rx={10} fill={shade[3]} stroke="currentColor" strokeWidth="1.5" />
      <rect x={104} y={74} width={22} height={96} rx={10} fill={shade[3]} stroke="currentColor" strokeWidth="1.5" />
      <rect x={44} y={196} width={22} height={70} rx={10} fill={shade[3]} stroke="currentColor" strokeWidth="1.5" />
      <rect x={74} y={196} width={22} height={70} rx={10} fill={shade[3]} stroke="currentColor" strokeWidth="1.5" />
      <ellipse cx={25} cy={178} rx={12} ry={8} fill={shade[4]} stroke="currentColor" strokeWidth="1.5" />
      <ellipse cx={115} cy={178} rx={12} ry={8} fill={shade[4]} stroke="currentColor" strokeWidth="1.5" />
      <ellipse cx={55} cy={274} rx={13} ry={8} fill={shade[4]} stroke="currentColor" strokeWidth="1.5" />
      <ellipse cx={85} cy={274} rx={13} ry={8} fill={shade[4]} stroke="currentColor" strokeWidth="1.5" />
      <T x={156} y={20} anchor="start" size={12} weight={800}>Zone · where · approx. µmol/l</T>
      {z.map(([n, w, v], i) => (
        <g key={n}>
          <rect x={156} y={34 + i * 44} width={22} height={22} rx={5} fill={shade[i]} stroke="currentColor" strokeWidth="1" />
          <T x={167} y={50 + i * 44} size={12} weight={900} fill="#333">{n}</T>
          <T x={186} y={46 + i * 44} anchor="start" size={12} weight={700}>{w}</T>
          <T x={186} y={62 + i * 44} anchor="start" size={11} weight={500}>{v} µmol/l</T>
        </g>
      ))}
      <T x={156} y={262} anchor="start" size={11.5} weight={700}>A rough guide only: always</T>
      <T x={156} y={278} anchor="start" size={11.5} weight={700}>measure bilirubin if in doubt.</T>
    </svg>
  );
}

// Contraceptive effectiveness tiers.
function ContraTiers() {
  const t = [
    ["Most effective", "< 1 pregnancy per 100 women a year", "Implant · IUD · sterilisation", GREEN],
    ["Very effective (if used correctly)", "4–7 per 100 with typical use", "Injectable · pills · LAM", GOLD],
    ["Less effective", "13–24 per 100 with typical use", "Condoms · fertility awareness · withdrawal", RED],
  ];
  return (
    <svg {...svgProps(256, "Effectiveness of contraceptive methods in three tiers")}>
      {t.map(([a, b, c, col], i) => {
        const y = i * 86, w = 360 - i * 30;
        return (
          <g key={a}>
            <rect x={i * 15} y={y} width={w} height={78} rx={12} fill={col} />
            <T x={i * 15 + 12} y={y + 24} anchor="start" size={14} weight={900} fill="#fff">{a}</T>
            <T x={i * 15 + 12} y={y + 44} anchor="start" size={11.5} weight={600} fill="#fff">{b}</T>
            <T x={i * 15 + 12} y={y + 64} anchor="start" size={12} weight={800} fill="#fff">{c}</T>
          </g>
        );
      })}
    </svg>
  );
}

// Malaria in pregnancy: prevention and effects.
function MalariaPregnancy() {
  const eff = ["Maternal anaemia", "Severe malaria", "Miscarriage, stillbirth", "Preterm birth", "Low birth weight"];
  return (
    <svg {...svgProps(300, "Malaria in pregnancy: effects and prevention")}>
      <rect x={0} y={0} width={170} height={176} rx={12} fill={RED} opacity="0.13" stroke={RED} strokeWidth="2" />
      <T x={85} y={24} size={13.5} weight={900} fill={RED}>Parasites in the</T>
      <T x={85} y={42} size={13.5} weight={900} fill={RED}>placenta cause</T>
      {eff.map((e, i) => <T key={e} x={12} y={70 + i * 22} anchor="start" size={12} weight={600}>• {e}</T>)}
      <rect x={180} y={0} width={180} height={176} rx={12} fill={GREEN} opacity="0.13" stroke={GREEN} strokeWidth="2" />
      <T x={270} y={24} size={13.5} weight={900} fill={GREEN}>Prevent with</T>
      <T x={192} y={52} anchor="start" size={12} weight={800}>1. ITN every night</T>
      <T x={192} y={76} anchor="start" size={12} weight={800}>2. IPTp-SP from 13 wk</T>
      <T x={204} y={92} anchor="start" size={11} weight={500}>monthly, at least 3 doses,</T>
      <T x={204} y={106} anchor="start" size={11} weight={500}>swallowed in front of you</T>
      <T x={192} y={130} anchor="start" size={12} weight={800}>3. Test any fever (RDT)</T>
      <T x={192} y={154} anchor="start" size={12} weight={800}>4. Treat promptly (ACT)</T>
      <T x={0} y={204} anchor="start" size={12.5} weight={800}>IPTp-SP timeline (weeks)</T>
      <line x1={10} y1={240} x2={350} y2={240} stroke="currentColor" strokeWidth="2" opacity="0.5" />
      {[[13, "1st"], [17, "2nd"], [21, "3rd"], [25, "4th"], [29, "5th"], [33, "6th"]].map(([w, d], i) => {
        const x = 10 + (w - 10) * 12;
        return (<g key={w}><circle cx={x} cy={240} r={9} fill={i < 3 ? GREEN : BLUE} /><T x={x} y={226} size={11} weight={800}>{d}</T><T x={x} y={266} size={11} weight={600}>{w}</T></g>);
      })}
      <T x={0} y={292} anchor="start" size={11} weight={600}>At least 4 weeks apart. Not with cotrimoxazole (HIV).</T>
    </svg>
  );
}

// The nursing process cycle (ADPIE).
function NursingProcess() {
  const st = [["A", "Assess", "collect data"], ["D", "Diagnose", "name the problem"], ["P", "Plan", "SMART goals"], ["I", "Implement", "give the care"], ["E", "Evaluate", "goal met?"]];
  const cx = 180, cy = 168, r = 106;
  return (
    <svg {...svgProps(330, "The nursing process cycle: assess, diagnose, plan, implement, evaluate")}>
      <Arrow id="np" />
      <circle cx={cx} cy={cy} r={r} fill="none" stroke="currentColor" strokeWidth="2" strokeDasharray="6 6" opacity="0.5" />
      <T x={cx} y={cy - 4} size={14} weight={900}>Patient-</T>
      <T x={cx} y={cy + 14} size={14} weight={900}>centred</T>
      {st.map(([l, a, b], i) => {
        const ang = -Math.PI / 2 + i * 2 * Math.PI / 5;
        const x = cx + r * Math.cos(ang), y = cy + r * Math.sin(ang);
        return (
          <g key={l}>
            <circle cx={x} cy={y} r={32} fill={[BLUE, PURPLE, GOLD, GREEN, ORANGE][i]} />
            <T x={x} y={y - 2} size={18} weight={900} fill="#fff">{l}</T>
            <T x={x} y={y + 14} size={10} weight={700} fill="#fff">{a}</T>
            <T x={x} y={y + (i === 0 ? -40 : 48)} size={11} weight={600}>{b}</T>
          </g>
        );
      })}
    </svg>
  );
}

export const MID_FIGURES = {
  fetalSkull: FetalSkull, skullDiameters: SkullDiameters, pelvisDiameters: PelvisDiameters,
  labourStages: LabourStages, mechanism: Mechanism, cervicograph: Cervicograph,
  fourTs: FourTs, pphLadder: PphLadder, mgChecks: MgChecks, attachment: Attachment,
  immunTimeline: ImmunTimeline, fetalCirculation: FetalCirculation,
  fundalHeight: FundalHeight, leopold: Leopold, fifths: Fifths, apgarCard: ApgarCard, goldenMinute: GoldenMinute,
  jaundiceZones: JaundiceZones, contraTiers: ContraTiers, malariaPregnancy: MalariaPregnancy, nursingProcess: NursingProcess,
};
