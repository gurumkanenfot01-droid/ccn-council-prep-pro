// Drawn illustrations for the Mental Health Nursing (GNS 314) lessons.
// Text wraps automatically so nothing is cut off at phone width.

const BLUE = "#4A9CD6", RED = "#D9534F", GOLD = "#D9A21B", GREEN = "#2FB673", ORANGE = "#E07B39", PURPLE = "#9B3B8E", GREY = "#6B7A8C", TEAL = "#1C93A8";
const svgProps = (h, label) => ({ viewBox: `0 0 360 ${h}`, width: "100%", role: "img", "aria-label": label, style: { display: "block", maxWidth: 520, margin: "0 auto", fontFamily: "inherit" } });

function T({ x, y, children, anchor = "middle", size = 14, weight = 600, fill = "currentColor" }) {
  return <text x={x} y={y} textAnchor={anchor} fontSize={size} fontWeight={weight} fill={fill}>{children}</text>;
}
// Split text into lines of at most `max` characters.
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

// Generic stacked cards: [title, body, colour]. Height grows with the text.
function Cards({ items, label, letter, arrows, size = 12 }) {
  let y = 0; const parts = [];
  items.forEach(([title, body, c, l], i) => {
    const lines = wrap(body, letter ? 46 : 52);
    const h = 30 + lines.length * (size + 4) + 8;
    const x0 = letter ? 44 : 12;
    parts.push(
      <g key={i}>
        <rect x={0} y={y} width={360} height={h} rx={10} fill={c} opacity="0.15" stroke={c} strokeWidth="2" />
        {letter && <circle cx={22} cy={y + h / 2} r={15} fill={c} />}
        {letter && <T x={22} y={y + h / 2 + 5} size={14} weight={900} fill="#fff">{l}</T>}
        <T x={x0} y={y + 21} anchor="start" size={13.5} weight={900} fill={c}>{title}</T>
        {lines.map((ln, k) => <T key={k} x={x0} y={y + 40 + k * (size + 4)} anchor="start" size={size} weight={500}>{ln}</T>)}
        {arrows && i < items.length - 1 && <line x1={180} y1={y + h} x2={180} y2={y + h + 12} stroke="currentColor" strokeWidth="2" markerEnd={`url(#${arrows})`} />}
      </g>
    );
    y += h + (arrows ? 16 : 8);
  });
  return <svg {...svgProps(y, label)}>{arrows && <Arrow id={arrows} />}{parts}</svg>;
}

// Biopsychosocial causes of mental illness.
function Biopsychosocial() {
  return (
    <svg {...svgProps(280, "Biological, psychological and social causes of mental illness overlap")}>
      <circle cx={130} cy={100} r={84} fill={BLUE} opacity="0.25" stroke={BLUE} strokeWidth="2" />
      <circle cx={230} cy={100} r={84} fill={GREEN} opacity="0.25" stroke={GREEN} strokeWidth="2" />
      <circle cx={180} cy={186} r={84} fill={ORANGE} opacity="0.25" stroke={ORANGE} strokeWidth="2" />
      <T x={104} y={70} size={13.5} weight={900} fill={BLUE}>Biological</T>
      <T x={104} y={88} size={11} weight={500}>genes, brain</T>
      <T x={104} y={102} size={11} weight={500}>chemicals, drugs,</T>
      <T x={104} y={116} size={11} weight={500}>infection, injury</T>
      <T x={256} y={70} size={13.5} weight={900} fill={GREEN}>Psychological</T>
      <T x={256} y={88} size={11} weight={500}>personality,</T>
      <T x={256} y={102} size={11} weight={500}>trauma, coping,</T>
      <T x={256} y={116} size={11} weight={500}>thinking style</T>
      <T x={180} y={226} size={13.5} weight={900} fill={ORANGE}>Social</T>
      <T x={180} y={244} size={11} weight={500}>poverty, stigma, family,</T>
      <T x={180} y={258} size={11} weight={500}>loss, unemployment, conflict</T>
      <T x={180} y={140} size={12.5} weight={900}>Mental</T>
      <T x={180} y={156} size={12.5} weight={900}>illness</T>
    </svg>
  );
}

// Mental State Examination: ASEPTIC.
function MseAseptic() {
  return <Cards letter label="Mental State Examination headings: ASEPTIC" items={[
    ["Appearance & behaviour", "Dress, hygiene, eye contact, posture, movement, rapport, agitation", BLUE, "A"],
    ["Speech", "Rate, volume, tone, amount: pressured, slow, mute, slurred", TEAL, "S"],
    ["Emotion: mood & affect", "Mood = what the patient says they feel. Affect = what you observe (flat, labile, incongruent)", PURPLE, "E"],
    ["Perception", "Hallucinations (hearing, seeing, smell, touch), illusions", ORANGE, "P"],
    ["Thought: form & content", "Form: flight of ideas, loosening of associations. Content: delusions, obsessions, suicidal ideas", RED, "T"],
    ["Insight & judgement", "Does the patient know they are ill and accept treatment?", GOLD, "I"],
    ["Cognition", "Orientation to time, place and person; attention; memory; consciousness", GREEN, "C"],
  ]} />;
}

// Peplau's phases of the nurse–patient relationship.
function Peplau() {
  return <Cards arrows="pp" label="Peplau's phases of the nurse-patient relationship" items={[
    ["1 · Orientation", "Meet, introduce yourself, explain your role, agree goals, set boundaries and confidentiality. Trust starts here.", BLUE],
    ["2 · Working (identification + exploitation)", "The patient explores problems and uses the help offered; the nurse listens, teaches and supports new coping.", GREEN],
    ["3 · Termination (resolution)", "Plan the ending from the start, review progress, discuss feelings about ending, link to ongoing care.", PURPLE],
  ]} />;
}

// Common defence mechanisms.
function Defences() {
  const rows = [
    ["Denial", "Refusing to accept a painful fact", "\"I don't have a drinking problem.\""],
    ["Projection", "Putting own feelings on others", "\"The nurse hates me\" (patient is angry)"],
    ["Displacement", "Moving feelings to a safer target", "Angry at boss, shouts at child"],
    ["Rationalisation", "Logical excuse for behaviour", "\"I failed because the exam was unfair.\""],
    ["Regression", "Going back to childish behaviour", "Adult sulks, sucks thumb when ill"],
    ["Repression", "Unconsciously forgetting painful events", "Cannot recall childhood abuse"],
    ["Sublimation", "Channelling urges into acceptable acts", "Aggression → boxing"],
  ];
  return (
    <svg {...svgProps(rows.length * 46 + 4, "Common defence mechanisms with examples")}>
      {rows.map(([a, b, c], i) => {
        const y = i * 46;
        return (
          <g key={a}>
            <rect x={0} y={y} width={360} height={42} rx={8} fill={[BLUE, TEAL, PURPLE, ORANGE, RED, GREY, GREEN][i]} opacity="0.15" />
            <T x={8} y={y + 17} anchor="start" size={13} weight={900}>{a}</T>
            <T x={122} y={y + 17} anchor="start" size={11} weight={600}>{b}</T>
            <T x={122} y={y + 34} anchor="start" size={11} weight={500}>{c}</T>
          </g>
        );
      })}
    </svg>
  );
}

// Positive vs negative symptoms of schizophrenia.
function PosNeg() {
  const pos = ["Hallucinations", "Delusions", "Disorganised speech", "Disorganised behaviour", "Catatonia"];
  const neg = ["Flat (blunted) affect", "Poverty of speech (alogia)", "Lack of motivation (avolition)", "Social withdrawal", "Anhedonia (no pleasure)"];
  return (
    <svg {...svgProps(232, "Positive and negative symptoms of schizophrenia")}>
      <rect x={0} y={0} width={176} height={228} rx={12} fill={RED} opacity="0.13" stroke={RED} strokeWidth="2" />
      <rect x={184} y={0} width={176} height={228} rx={12} fill={BLUE} opacity="0.13" stroke={BLUE} strokeWidth="2" />
      <T x={88} y={24} size={14} weight={900} fill={RED}>➕ Positive</T>
      <T x={88} y={42} size={10.5} weight={600}>added experiences</T>
      <T x={272} y={24} size={14} weight={900} fill={BLUE}>➖ Negative</T>
      <T x={272} y={42} size={10.5} weight={600}>things taken away</T>
      {pos.map((p, i) => <T key={p} x={10} y={72 + i * 30} anchor="start" size={12} weight={600}>• {p}</T>)}
      {neg.map((p, i) => <T key={p} x={192} y={72 + i * 30} anchor="start" size={11.5} weight={600}>• {p}</T>)}
      <T x={88} y={220} size={10.5} weight={700} fill={RED}>respond well to drugs</T>
      <T x={272} y={220} size={10.5} weight={700} fill={BLUE}>harder to treat</T>
    </svg>
  );
}

// Mood spectrum from depression to mania.
function MoodSpectrum() {
  const pts = [["Severe depression", 30, BLUE], ["Mild depression", 100, TEAL], ["Normal mood", 180, GREEN], ["Hypomania", 260, GOLD], ["Mania", 330, RED]];
  return (
    <svg {...svgProps(250, "The mood spectrum from severe depression to mania")}>
      <defs><linearGradient id="mood" x1="0" x2="1"><stop offset="0" stopColor={BLUE} /><stop offset="0.5" stopColor={GREEN} /><stop offset="1" stopColor={RED} /></linearGradient></defs>
      <rect x={10} y={40} width={340} height={18} rx={9} fill="url(#mood)" />
      {pts.map(([a, x, c]) => (
        <g key={a}><circle cx={x} cy={49} r={10} fill={c} stroke="#fff" strokeWidth="2" />
          {wrap(a, 11).map((l, k) => <T key={k} x={x} y={80 + k * 15} size={11} weight={800}>{l}</T>)}</g>
      ))}
      <T x={10} y={24} anchor="start" size={12.5} weight={800} fill={BLUE}>◀ low</T>
      <T x={350} y={24} anchor="end" size={12.5} weight={800} fill={RED}>high ▶</T>
      <rect x={0} y={128} width={174} height={118} rx={10} fill={BLUE} opacity="0.13" />
      <T x={8} y={148} anchor="start" size={12.5} weight={900} fill={BLUE}>Depression</T>
      {["Low mood, no interest", "Poor sleep and appetite", "Guilt, hopelessness", "Slow thinking", "Suicidal thoughts"].map((l, i) => <T key={l} x={8} y={168 + i * 16} anchor="start" size={11} weight={500}>• {l}</T>)}
      <rect x={186} y={128} width={174} height={118} rx={10} fill={RED} opacity="0.13" />
      <T x={194} y={148} anchor="start" size={12.5} weight={900} fill={RED}>Mania</T>
      {["Elated or irritable mood", "Little need for sleep", "Pressured speech", "Flight of ideas, grandiose", "Reckless spending, sex"].map((l, i) => <T key={l} x={194} y={168 + i * 16} anchor="start" size={11} weight={500}>• {l}</T>)}
    </svg>
  );
}

// Suicide risk factors.
function SuicideRisk() {
  return <Cards label="Suicide risk factors and protective factors" items={[
    ["High-risk warning signs", "A plan, access to means (pesticides, rope, drugs), previous attempt, talking about death, giving belongings away, sudden calm after depression", RED],
    ["Risk factors", "Depression, psychosis, alcohol and drug misuse, chronic pain or illness, recent loss, living alone, young men and older adults, family history of suicide", ORANGE],
    ["Protective factors", "Family and social support, faith, children at home, hope and reasons for living, good access to care", GREEN],
    ["Nurse's action", "Ask directly, assess the plan, remove means, keep under close observation, never leave a high-risk patient alone, document and inform the team", BLUE],
  ]} />;
}

// The anxiety cycle.
function AnxietyCycle() {
  const st = [["Trigger", "place, thought, event"], ["Anxious thought", "worst-case worry"], ["Body alarm", "racing heart, sweating"], ["Avoidance", "escape or avoid"], ["Short relief", "fear grows later"]];
  const cx = 180, cy = 150, r = 108;
  return (
    <svg {...svgProps(310, "The cycle that keeps anxiety going")}>
      <circle cx={cx} cy={cy} r={r} fill="none" stroke="currentColor" strokeWidth="2" strokeDasharray="6 6" opacity="0.5" />
      <T x={cx} y={cy - 4} size={12.5} weight={900}>CBT breaks</T>
      <T x={cx} y={cy + 12} size={12.5} weight={900}>the cycle</T>
      {st.map(([a, b], i) => {
        const ang = -Math.PI / 2 + i * 2 * Math.PI / 5;
        const x = cx + r * Math.cos(ang), y = cy + r * Math.sin(ang);
        return (
          <g key={a}>
            <rect x={x - 56} y={y - 24} width={112} height={48} rx={10} fill={[GOLD, ORANGE, RED, PURPLE, BLUE][i]} />
            <T x={x} y={y - 4} size={12} weight={900} fill="#fff">{a}</T>
            <T x={x} y={y + 12} size={9.5} weight={600} fill="#fff">{b}</T>
          </g>
        );
      })}
    </svg>
  );
}

// Alcohol withdrawal timeline.
function AlcoholWithdrawal() {
  return <Cards arrows="aw" label="Timeline of alcohol withdrawal" items={[
    ["6–12 hours", "Tremor (shakes), sweating, anxiety, nausea, fast pulse, craving, poor sleep", GOLD],
    ["12–48 hours", "Hallucinations (often seeing insects or animals); withdrawal seizures may occur", ORANGE],
    ["48–72 hours: delirium tremens", "Confusion, disorientation, severe tremor, fever, fast pulse, high BP, terrifying hallucinations. Medical emergency.", RED],
    ["Treatment", "Benzodiazepine (chlordiazepoxide or diazepam) on a reducing scale, IV thiamine BEFORE glucose, fluids, calm lit room, close observation", BLUE],
  ]} />;
}

// Delirium vs dementia.
function DeliriumDementia() {
  const rows = [["Onset", "Sudden (hours–days)", "Gradual (months–years)"], ["Course", "Fluctuates, worse at night", "Slowly worsening"], ["Attention", "Poor: key feature", "Normal early"], ["Consciousness", "Clouded or drowsy", "Clear"], ["Cause", "Infection, drugs, dehydration, low O₂", "Alzheimer's, vascular"], ["Reversible?", "Usually, if cause treated", "Mostly no"]];
  return (
    <svg {...svgProps(rows.length * 40 + 40, "Comparison of delirium and dementia")}>
      <rect x={104} y={0} width={124} height={30} rx={6} fill={RED} /><T x={166} y={20} size={13} weight={900} fill="#fff">Delirium</T>
      <rect x={236} y={0} width={124} height={30} rx={6} fill={PURPLE} /><T x={298} y={20} size={13} weight={900} fill="#fff">Dementia</T>
      {rows.map(([a, b, c], i) => {
        const y = 36 + i * 40;
        return (
          <g key={a}>
            <rect x={0} y={y} width={360} height={36} rx={6} fill={GREY} opacity={i % 2 ? 0.08 : 0.16} />
            <T x={6} y={y + 22} anchor="start" size={11.5} weight={900}>{a}</T>
            {wrap(b, 20).map((l, k, arr) => <T key={k} x={166} y={y + (arr.length > 1 ? 15 : 22) + k * 13} size={10.5} weight={600}>{l}</T>)}
            {wrap(c, 20).map((l, k, arr) => <T key={k} x={298} y={y + (arr.length > 1 ? 15 : 22) + k * 13} size={10.5} weight={600}>{l}</T>)}
          </g>
        );
      })}
    </svg>
  );
}

// Main psychiatric drug groups.
function PsychDrugs() {
  return <Cards label="Main psychiatric drug groups and what to watch for" items={[
    ["Antipsychotics", "Haloperidol, chlorpromazine, risperidone, olanzapine, clozapine. Watch: dystonia, parkinsonism, akathisia, tardive dyskinesia, NMS, weight gain; clozapine needs blood counts.", RED],
    ["Antidepressants", "SSRIs (fluoxetine, sertraline), tricyclics (amitriptyline, imipramine). Take 2–4 weeks to work; tricyclics are dangerous in overdose.", BLUE],
    ["Mood stabilisers", "Lithium (narrow range 0.4–1.0 mmol/l; toxicity = coarse tremor, vomiting, confusion), carbamazepine, sodium valproate (avoid in pregnancy).", GREEN],
    ["Anxiolytics / hypnotics", "Benzodiazepines (diazepam, lorazepam): short-term only; cause drowsiness and dependence; antidote flumazenil.", GOLD],
    ["Anticholinergics", "Benzhexol (trihexyphenidyl), procyclidine: treat extrapyramidal side effects.", PURPLE],
  ]} />;
}

// The assault (aggression) cycle and de-escalation.
function AggressionCycle() {
  return <Cards arrows="ag" label="The aggression cycle and what the nurse does at each phase" items={[
    ["1 · Trigger", "Something upsets the patient: frustration, fear, noise, being refused. Spot it and reduce it.", GOLD],
    ["2 · Escalation", "Pacing, raised voice, clenched fists, staring. Use de-escalation: calm voice, listen, give space and choices.", ORANGE],
    ["3 · Crisis", "Physical aggression. Safety first: call for help, keep exits clear, trained team, restraint or rapid tranquillisation only as a last resort under policy.", RED],
    ["4 · Recovery", "Patient calms but can flare again. Keep calm, allow time; check injuries.", BLUE],
    ["5 · Post-crisis", "Patient may feel shame. Debrief patient and staff, document, update the care plan.", GREEN],
  ]} />;
}

export const MH_FIGURES = {
  biopsychosocial: Biopsychosocial, mseAseptic: MseAseptic, peplau: Peplau, defences: Defences,
  posNeg: PosNeg, moodSpectrum: MoodSpectrum, suicideRisk: SuicideRisk, anxietyCycle: AnxietyCycle,
  alcoholWithdrawal: AlcoholWithdrawal, deliriumDementia: DeliriumDementia, psychDrugs: PsychDrugs, aggressionCycle: AggressionCycle,
};
