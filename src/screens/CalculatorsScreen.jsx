// Clinical calculators for ICU nursing: fluids, burns, drips, drug doses, infusions,
// blood loss, MAP/shock index, GCS, ABG, urine output, body size and unit conversion.
// All results are teaching aids: the screen reminds users to check against the
// prescription and local protocol.
import { useMemo, useState } from "react";
import { useApp, Card } from "../ui/kit.jsx";
import { Droplets, Flame, Timer, Syringe, Activity, HeartPulse, Brain, FlaskConical, Scale, ArrowLeftRight, Baby, Gauge, ChevronLeft, AlertTriangle, ClipboardList } from "lucide-react";

const n = v => { const x = parseFloat(String(v).replace(",", ".")); return Number.isFinite(x) ? x : NaN; };
const ok = (...v) => v.every(x => Number.isFinite(x) && x >= 0);
const r = (x, d = 0) => (Number.isFinite(x) ? Number(x.toFixed(d)).toLocaleString() : "—");

function Num({ label, value, onChange, unit, placeholder, step = "any" }) {
  const { t } = useApp();
  return (
    <label style={{ display: "block" }}>
      <div style={{ fontSize: 12.5, fontWeight: 700, color: t.textMuted, marginBottom: 5 }}>{label}</div>
      <div style={{ display: "flex", alignItems: "center", gap: 8, border: `1px solid ${t.cardBorder}`, borderRadius: 12, padding: "10px 12px", background: t.bgAlt }}>
        <input inputMode="decimal" type="number" step={step} value={value} placeholder={placeholder} onChange={e => onChange(e.target.value)}
          style={{ border: "none", outline: "none", background: "transparent", fontSize: 16, color: t.text, width: "100%", minWidth: 0 }} />
        {unit && <span style={{ fontSize: 13, color: t.textFaint, fontWeight: 700, whiteSpace: "nowrap" }}>{unit}</span>}
      </div>
    </label>
  );
}
function Pick({ label, value, onChange, options }) {
  const { t } = useApp();
  return (
    <label style={{ display: "block" }}>
      <div style={{ fontSize: 12.5, fontWeight: 700, color: t.textMuted, marginBottom: 5 }}>{label}</div>
      <select value={value} onChange={e => onChange(e.target.value)}
        style={{ width: "100%", border: `1px solid ${t.cardBorder}`, borderRadius: 12, padding: "11px 12px", background: t.bgAlt, color: t.text, fontSize: 15 }}>
        {options.map(([v, l]) => <option key={v} value={v}>{l}</option>)}
      </select>
    </label>
  );
}
function Grid({ children, cols = 2 }) {
  return <div style={{ display: "grid", gridTemplateColumns: `repeat(${cols}, minmax(0, 1fr))`, gap: 12 }}>{children}</div>;
}
function Result({ rows, tone = "good", note }) {
  const { t } = useApp();
  const c = tone === "warn" ? t.amber : tone === "bad" ? t.red : t.emerald;
  const bg = tone === "warn" ? t.amberSoft : tone === "bad" ? t.redSoft : t.emeraldSoft;
  return (
    <div style={{ marginTop: 16, background: bg, border: `1px solid ${c}55`, borderRadius: 14, padding: "14px 16px" }}>
      {rows.map(([k, v], i) => (
        <div key={i} style={{ display: "flex", justifyContent: "space-between", gap: 12, padding: "6px 0", borderTop: i ? `1px dashed ${c}44` : "none" }}>
          <span style={{ fontSize: 14, color: t.text, fontWeight: 600 }}>{k}</span>
          <span style={{ fontSize: 16, color: c, fontWeight: 900, textAlign: "right" }}>{v}</span>
        </div>
      ))}
      {note && <div style={{ fontSize: 13, color: t.textMuted, marginTop: 8, lineHeight: 1.5 }}>{note}</div>}
    </div>
  );
}
function Hint({ children }) {
  const { t } = useApp();
  return <div style={{ fontSize: 13.5, color: t.textMuted, lineHeight: 1.55, marginBottom: 14 }}>{children}</div>;
}

// ---------- Calculators ----------
function maintenancePerHour(kg) {
  if (!(kg > 0)) return NaN;
  return Math.min(kg, 10) * 4 + Math.max(Math.min(kg - 10, 10), 0) * 2 + Math.max(kg - 20, 0) * 1;
}
function FluidsCalc() {
  const [kg, setKg] = useState(""); const [hrs, setHrs] = useState("");
  const w = n(kg), h = n(hrs);
  const mh = maintenancePerHour(w);
  const deficit = ok(h) && Number.isFinite(mh) ? mh * h : NaN;
  return (
    <>
      <Hint>Holliday-Segar <b>4-2-1 rule</b>: 4 ml/kg/h for the first 10 kg, 2 ml/kg/h for the next 10 kg, 1 ml/kg/h for every kg above 20. Add fasting hours to get the deficit and a 3-hour replacement plan (50% / 25% / 25%).</Hint>
      <Grid><Num label="Weight" unit="kg" value={kg} onChange={setKg} placeholder="e.g. 60" /><Num label="Hours fasted (optional)" unit="h" value={hrs} onChange={setHrs} placeholder="e.g. 8" /></Grid>
      {Number.isFinite(mh) && <Result rows={[
        ["Maintenance per hour", `${r(mh)} ml/h`],
        ["Maintenance per 24 h", `${r(mh * 24)} ml`],
        ...(Number.isFinite(deficit) && h > 0 ? [["Fasting deficit", `${r(deficit)} ml`], ["Hour 1 (deficit 50% + maintenance)", `${r(deficit * 0.5 + mh)} ml`], ["Hour 2 (25% + maintenance)", `${r(deficit * 0.25 + mh)} ml`], ["Hour 3 (25% + maintenance)", `${r(deficit * 0.25 + mh)} ml`]] : []),
      ]} note="Add ongoing losses (NG aspirate, drains, bleeding) separately. Reduce in heart failure, renal failure, head injury, the elderly and after surgery (ADH response). Only valid above 2 weeks of age." />}
    </>
  );
}

const NINES = [
  ["Head & neck", 9], ["Front of trunk", 18], ["Back of trunk", 18], ["Right arm", 9], ["Left arm", 9],
  ["Right leg", 18], ["Left leg", 18], ["Perineum", 1],
];
function BurnsCalc() {
  const { t } = useApp();
  const [kg, setKg] = useState(""); const [sel, setSel] = useState({}); const [manual, setManual] = useState(""); const [since, setSince] = useState("0"); const [child, setChild] = useState("adult");
  const fromNines = NINES.reduce((s, [k, v]) => s + (sel[k] ? v : 0), 0);
  const tbsa = manual !== "" ? n(manual) : fromNines;
  const w = n(kg), hs = n(since);
  const total = ok(w, tbsa) ? 4 * w * tbsa : NaN;
  const first8 = total / 2, remain8 = Math.max(8 - (Number.isFinite(hs) ? hs : 0), 0);
  const urineTarget = child === "adult" ? [0.5 * w, 1 * w] : [1 * w, 1 * w];
  const needsIV = child === "adult" ? tbsa > 20 : child === "infant" ? tbsa >= 10 : tbsa > 15;
  return (
    <>
      <Hint><b>Parkland formula:</b> 4 ml × kg × %TBSA of Ringer's lactate in 24 h, half in the first 8 h <b>from the time of the burn</b>, half over the next 16 h. Tap the burnt areas (adult rule of nines) or type the % yourself. Count only partial- and full-thickness burns.</Hint>
      <Grid>
        <Num label="Weight" unit="kg" value={kg} onChange={setKg} placeholder="e.g. 70" />
        <Num label="Hours since burn" unit="h" value={since} onChange={setSince} />
      </Grid>
      <div style={{ marginTop: 12 }}><Pick label="Patient" value={child} onChange={setChild} options={[["adult", "Adult"], ["child", "Child (use Lund & Browder for %)"], ["infant", "Infant"]]} /></div>
      <div style={{ fontSize: 12.5, fontWeight: 700, color: t.textMuted, margin: "14px 0 6px" }}>Burnt areas (adult rule of nines)</div>
      <div style={{ display: "flex", flexWrap: "wrap", gap: 8 }}>
        {NINES.map(([k, v]) => (
          <button key={k} type="button" onClick={() => setSel(s => ({ ...s, [k]: !s[k] }))}
            style={{ border: `1.5px solid ${sel[k] ? t.red : t.cardBorder}`, background: sel[k] ? t.redSoft : t.bgAlt, color: sel[k] ? t.red : t.text, borderRadius: 999, padding: "8px 12px", fontWeight: 700, fontSize: 13, cursor: "pointer" }}>
            {k} {v}%
          </button>
        ))}
      </div>
      <div style={{ marginTop: 12 }}><Num label="…or type %TBSA directly (overrides the areas)" unit="%" value={manual} onChange={setManual} placeholder={fromNines ? String(fromNines) : "e.g. 36"} /></div>
      {Number.isFinite(total) && tbsa > 0 && <Result tone={needsIV ? "warn" : "good"} rows={[
        ["Burn size", `${r(tbsa, 1)}% TBSA`],
        ["Total in 24 h (Parkland)", `${r(total)} ml`],
        ["First half (by 8 h after burn)", `${r(first8)} ml`],
        ["Rate for first half", remain8 > 0 ? `${r(first8 / remain8)} ml/h over ${r(remain8, 1)} h` : "Overdue: give urgently, call doctor"],
        ["Second half (next 16 h)", `${r(total / 2)} ml at ${r(total / 2 / 16)} ml/h`],
        ["Urine target", `${r(urineTarget[0])}${urineTarget[1] !== urineTarget[0] ? `–${r(urineTarget[1])}` : ""} ml/h`],
      ]} note={`${needsIV ? "IV resuscitation is indicated for this burn size. " : "Below the usual threshold for formal IV resuscitation; reassess. "}The formula is only a start: adjust hourly to urine output. Children also need maintenance fluid with glucose. Electrical burns need more fluid than predicted.`} />}
    </>
  );
}

function DripCalc() {
  const [vol, setVol] = useState(""); const [hrs, setHrs] = useState(""); const [mins, setMins] = useState("0"); const [df, setDf] = useState("20");
  const v = n(vol), time = n(hrs) * 60 + (n(mins) || 0), d = n(df);
  const mlh = ok(v) && time > 0 ? v / (time / 60) : NaN;
  const dpm = Number.isFinite(mlh) ? (v * d) / time : NaN;
  return (
    <>
      <Hint><b>Drops per minute = volume (ml) × drop factor ÷ time (minutes).</b> Standard (macro) giving sets are usually 20 drops/ml (some 15); paediatric burettes (micro) are 60 drops/ml; blood sets 15 drops/ml.</Hint>
      <Grid><Num label="Volume" unit="ml" value={vol} onChange={setVol} placeholder="e.g. 1000" /><Pick label="Drop factor" value={df} onChange={setDf} options={[["20", "20 drops/ml (macro)"], ["15", "15 drops/ml (blood/macro)"], ["10", "10 drops/ml"], ["60", "60 drops/ml (micro)"]]} /></Grid>
      <div style={{ marginTop: 12 }}><Grid><Num label="Time: hours" unit="h" value={hrs} onChange={setHrs} placeholder="e.g. 8" /><Num label="Time: minutes" unit="min" value={mins} onChange={setMins} /></Grid></div>
      {Number.isFinite(dpm) && <Result rows={[["Drip rate", `${r(dpm)} drops/min`], ["About", `${r(dpm / 4, 1)} drops every 15 s`], ["Pump rate", `${r(mlh, 1)} ml/h`]]} note="Round to the nearest whole drop. Recheck the rate after moving the patient or the bag height." />}
    </>
  );
}

function DoseCalc() {
  const [kg, setKg] = useState(""); const [dose, setDose] = useState(""); const [unit, setUnit] = useState("mg"); const [conc, setConc] = useState(""); const [freq, setFreq] = useState("1"); const [max, setMax] = useState("");
  const w = n(kg), dd = n(dose), c = n(conc), f = n(freq), mx = n(max);
  const per = ok(w, dd) ? w * dd : NaN;
  const capped = Number.isFinite(mx) && mx > 0 && per > mx;
  const give = capped ? mx : per;
  const ml = Number.isFinite(give) && c > 0 ? give / c : NaN;
  return (
    <>
      <Hint><b>Dose = dose per kg × weight.</b> <b>Volume to give = dose ÷ concentration.</b> Example: furosemide 1 mg/kg for a 12 kg child = 12 mg; vial 10 mg/ml → 1.2 ml.</Hint>
      <Grid>
        <Num label="Weight" unit="kg" value={kg} onChange={setKg} placeholder="e.g. 12" />
        <Pick label="Unit" value={unit} onChange={setUnit} options={[["mg", "mg"], ["mcg", "micrograms (mcg)"], ["units", "units"], ["mmol", "mmol"], ["ml", "ml"]]} />
        <Num label={`Dose per kg`} unit={`${unit}/kg`} value={dose} onChange={setDose} placeholder="e.g. 1" />
        <Num label="Stock strength" unit={`${unit}/ml`} value={conc} onChange={setConc} placeholder="e.g. 10" />
        <Num label="Doses per day (optional)" unit="×/day" value={freq} onChange={setFreq} />
        <Num label="Maximum single dose (optional)" unit={unit} value={max} onChange={setMax} />
      </Grid>
      {Number.isFinite(per) && <Result tone={capped ? "warn" : "good"} rows={[
        ["Calculated dose", `${r(per, 2)} ${unit}`],
        ...(capped ? [["Capped at maximum", `${r(mx, 2)} ${unit}`]] : []),
        ...(Number.isFinite(ml) ? [["Volume to give", `${r(ml, 2)} ml`]] : []),
        ...(f > 1 ? [["Total per day", `${r(give * f, 2)} ${unit}`]] : []),
      ]} note="Children's dose must never exceed the adult dose. Always have a second nurse check the calculation and the prescription." />}
    </>
  );
}

function InfusionCalc() {
  const [mode, setMode] = useState("mcgkgmin"); const [kg, setKg] = useState(""); const [dose, setDose] = useState(""); const [mg, setMg] = useState(""); const [ml, setMl] = useState("50"); const [rate, setRate] = useState("");
  const w = n(kg), d = n(dose), drug = n(mg), vol = n(ml), rt = n(rate);
  const concMcgMl = drug > 0 && vol > 0 ? (drug * 1000) / vol : NaN;
  let mlh = NaN, back = NaN;
  if (mode === "mcgkgmin" && ok(w, d) && Number.isFinite(concMcgMl)) mlh = (d * w * 60) / concMcgMl;
  if (mode === "mcgmin" && ok(d) && Number.isFinite(concMcgMl)) mlh = (d * 60) / concMcgMl;
  if (mode === "mgh" && ok(d) && Number.isFinite(concMcgMl)) mlh = (d * 1000) / concMcgMl;
  if (mode === "units" && ok(d) && drug > 0 && vol > 0) mlh = d / (drug / vol);
  if (Number.isFinite(rt) && Number.isFinite(concMcgMl) && w > 0) back = (rt * concMcgMl) / 60 / w;
  const label = { mcgkgmin: "mcg/kg/min", mcgmin: "mcg/min", mgh: "mg/h", units: "units/h" }[mode];
  return (
    <>
      <Hint>Syringe-pump rate for inotropes, vasopressors, sedatives and insulin. Example: noradrenaline 4 mg in 50 ml = 80 mcg/ml. For insulin choose "units/h" and enter units in the syringe (e.g. 50 units in 50 ml).</Hint>
      <Pick label="Prescribed as" value={mode} onChange={setMode} options={[["mcgkgmin", "mcg/kg/min (dobutamine, dopamine, noradrenaline)"], ["mcgmin", "mcg/min (GTN, adrenaline)"], ["mgh", "mg/h (midazolam, furosemide, morphine)"], ["units", "units/h (insulin, heparin)"]]} />
      <div style={{ marginTop: 12 }}><Grid>
        {mode === "mcgkgmin" && <Num label="Weight" unit="kg" value={kg} onChange={setKg} placeholder="e.g. 70" />}
        <Num label="Prescribed dose" unit={label} value={dose} onChange={setDose} placeholder="e.g. 5" />
        <Num label={mode === "units" ? "Units in syringe" : "Drug in syringe"} unit={mode === "units" ? "units" : "mg"} value={mg} onChange={setMg} placeholder={mode === "units" ? "50" : "e.g. 250"} />
        <Num label="Total volume" unit="ml" value={ml} onChange={setMl} />
      </Grid></div>
      {Number.isFinite(mlh) && <Result rows={[
        ...(mode !== "units" && Number.isFinite(concMcgMl) ? [["Concentration", `${r(concMcgMl, 1)} mcg/ml (${r(concMcgMl / 1000, 3)} mg/ml)`]] : [["Concentration", `${r(drug / vol, 2)} units/ml`]]),
        ["Pump rate", `${r(mlh, 2)} ml/h`],
        ["Syringe lasts", `${r(vol / mlh, 1)} h`],
      ]} note="Run vasoactive drugs through a dedicated central line; prepare the next syringe before this one ends." />}
      {mode === "mcgkgmin" && <div style={{ marginTop: 14 }}><Num label="Reverse check: current pump rate" unit="ml/h" value={rate} onChange={setRate} placeholder="e.g. 8.4" /></div>}
      {mode === "mcgkgmin" && Number.isFinite(back) && <Result rows={[["Dose being given", `${r(back, 2)} mcg/kg/min`]]} />}
    </>
  );
}

function BloodCalc() {
  const [kg, setKg] = useState(""); const [grp, setGrp] = useState("70"); const [loss, setLoss] = useState("");
  const w = n(kg), ebv = ok(w) ? w * n(grp) : NaN, l = n(loss);
  const pct = Number.isFinite(ebv) && ok(l) ? (l / ebv) * 100 : NaN;
  const cls = pct < 15 ? "I (< 15%)" : pct < 30 ? "II (15–30%)" : pct < 40 ? "III (30–40%)" : "IV (> 40%)";
  return (
    <>
      <Hint><b>Estimated blood volume</b> = weight × 70 ml/kg (adult male), 65 (female), 80 (child), 90 (neonate). <b>Replace</b> 1 ml blood with 3 ml crystalloid or 1 ml colloid.</Hint>
      <Grid>
        <Num label="Weight" unit="kg" value={kg} onChange={setKg} placeholder="e.g. 70" />
        <Pick label="Patient" value={grp} onChange={setGrp} options={[["70", "Adult male (70 ml/kg)"], ["65", "Adult female (65 ml/kg)"], ["80", "Child (80 ml/kg)"], ["90", "Neonate (90 ml/kg)"]]} />
      </Grid>
      <div style={{ marginTop: 12 }}><Num label="Estimated blood loss" unit="ml" value={loss} onChange={setLoss} placeholder="e.g. 500" /></div>
      {Number.isFinite(ebv) && <Result tone={pct >= 30 ? "bad" : pct >= 15 ? "warn" : "good"} rows={[
        ["Estimated blood volume", `${r(ebv)} ml`],
        ...(Number.isFinite(pct) ? [["Loss", `${r(pct, 1)}% of blood volume`], ["Haemorrhage class", cls], ["Crystalloid to replace (3:1)", `${r(l * 3)} ml`], ["or colloid (1:1)", `${r(l)} ml`]] : []),
      ]} note={pct >= 30 ? "Class III–IV: blood is needed, not just fluid. Call for help and cross-match urgently." : "Recheck pulse, BP, urine and Hb as you replace."} />}
    </>
  );
}

function HaemoCalc() {
  const [sbp, setSbp] = useState(""); const [dbp, setDbp] = useState(""); const [hr, setHr] = useState(""); const [icp, setIcp] = useState("");
  const s = n(sbp), d = n(dbp), h = n(hr), i = n(icp);
  const map = ok(s, d) ? (s + 2 * d) / 3 : NaN;
  const si = ok(h, s) && s > 0 ? h / s : NaN;
  const cpp = Number.isFinite(map) && ok(i) && icp !== "" ? map - i : NaN;
  const tone = map < 65 || si > 1 ? "bad" : si > 0.8 ? "warn" : "good";
  return (
    <>
      <Hint><b>MAP = (SBP + 2 × DBP) ÷ 3</b>, target ≥ 65 mmHg. <b>Shock index = HR ÷ SBP</b>, above 0.8 suggests shock. <b>CPP = MAP − ICP</b>, target 60–70 mmHg.</Hint>
      <Grid>
        <Num label="Systolic BP" unit="mmHg" value={sbp} onChange={setSbp} placeholder="120" />
        <Num label="Diastolic BP" unit="mmHg" value={dbp} onChange={setDbp} placeholder="80" />
        <Num label="Heart rate" unit="/min" value={hr} onChange={setHr} placeholder="90" />
        <Num label="ICP (optional)" unit="mmHg" value={icp} onChange={setIcp} />
      </Grid>
      {Number.isFinite(map) && <Result tone={tone} rows={[
        ["Mean arterial pressure", `${r(map)} mmHg${map < 65 ? " (low)" : ""}`],
        ["Pulse pressure", `${r(s - d)} mmHg`],
        ...(Number.isFinite(si) ? [["Shock index", `${r(si, 2)}${si > 1 ? " (shocked)" : si > 0.8 ? " (warning)" : " (normal)"}`]] : []),
        ...(Number.isFinite(cpp) ? [["Cerebral perfusion pressure", `${r(cpp)} mmHg${cpp < 60 ? " (low)" : ""}`]] : []),
      ]} />}
    </>
  );
}

const GCS = {
  E: [[4, "Opens spontaneously"], [3, "Opens to voice"], [2, "Opens to pain"], [1, "None"]],
  V: [[5, "Orientated"], [4, "Confused"], [3, "Inappropriate words"], [2, "Incomprehensible sounds"], [1, "None"], [0, "Intubated (T)"]],
  M: [[6, "Obeys commands"], [5, "Localises pain"], [4, "Withdraws from pain"], [3, "Abnormal flexion"], [2, "Extension"], [1, "None"]],
};
function GcsCalc() {
  const { t } = useApp();
  const [s, setS] = useState({ E: 4, V: 5, M: 6 });
  const intub = s.V === 0;
  const total = s.E + (intub ? 0 : s.V) + s.M;
  const tone = !intub && total <= 8 ? "bad" : total <= 12 ? "warn" : "good";
  return (
    <>
      <Hint>Tap the best response in each part. Report the parts as well as the total (e.g. E2 V3 M5 = 10).</Hint>
      {["E", "V", "M"].map(k => (
        <div key={k} style={{ marginBottom: 12 }}>
          <div style={{ fontSize: 13, fontWeight: 800, color: t.text, marginBottom: 6 }}>{k === "E" ? "Eyes" : k === "V" ? "Verbal" : "Motor"}</div>
          <div style={{ display: "flex", flexWrap: "wrap", gap: 7 }}>
            {GCS[k].map(([v, l]) => (
              <button key={v} type="button" onClick={() => setS(x => ({ ...x, [k]: v }))}
                style={{ border: `1.5px solid ${s[k] === v ? t.navy : t.cardBorder}`, background: s[k] === v ? t.navySoft : t.bgAlt, color: s[k] === v ? t.navy : t.text, borderRadius: 10, padding: "7px 10px", fontWeight: 700, fontSize: 12.5, cursor: "pointer" }}>
                {k === "V" && v === 0 ? "T" : v} · {l}
              </button>
            ))}
          </div>
        </div>
      ))}
      <Result tone={tone} rows={[["GCS", intub ? `E${s.E} VT M${s.M} = ${total}T` : `E${s.E} V${s.V} M${s.M} = ${total}/15`], ["Interpretation", intub ? "Intubated: verbal not scored" : total <= 8 ? "Coma: protect the airway" : total <= 12 ? "Moderate impairment" : "Mild / normal"]]}
        note="A fall of 2 or more points is a significant deterioration: report at once and check pupils." />
    </>
  );
}

function AbgCalc() {
  const [ph, setPh] = useState(""); const [co2, setCo2] = useState(""); const [hco3, setHco3] = useState(""); const [na, setNa] = useState(""); const [k, setK] = useState(""); const [cl, setCl] = useState(""); const [po2, setPo2] = useState(""); const [fio2, setFio2] = useState("");
  const out = useMemo(() => {
    const p = n(ph), c = n(co2), b = n(hco3);
    if (!ok(p, c, b) || p === 0) return null;
    const rows = []; let tone = "good"; let note = "";
    const acid = p < 7.35, alk = p > 7.45;
    rows.push(["pH", acid ? "Acidaemia" : alk ? "Alkalaemia" : "Normal range"]);
    let primary = "";
    if (acid) primary = c > 45 && b < 22 ? "Mixed respiratory + metabolic acidosis" : c > 45 ? "Respiratory acidosis" : b < 22 ? "Metabolic acidosis" : "Acidosis (check values)";
    else if (alk) primary = c < 35 && b > 26 ? "Mixed respiratory + metabolic alkalosis" : c < 35 ? "Respiratory alkalosis" : b > 26 ? "Metabolic alkalosis" : "Alkalosis (check values)";
    else primary = (c > 45 && b > 26) ? "Compensated respiratory acidosis or metabolic alkalosis (look at the history)" : (c < 35 && b < 22) ? "Compensated respiratory alkalosis or metabolic acidosis (look at the history)" : (c > 45 || c < 35 || b < 22 || b > 26) ? "Mixed disorder possible" : "No acid-base disturbance";
    rows.push(["Primary problem", primary]);
    if (primary === "Metabolic acidosis") { const exp = 1.5 * b + 8; rows.push(["Expected PaCO₂ (Winter's)", `${r(exp - 2)}–${r(exp + 2)} mmHg`]); note = c > exp + 2 ? "PaCO₂ higher than expected: an added respiratory acidosis (tiring patient)." : c < exp - 2 ? "PaCO₂ lower than expected: an added respiratory alkalosis." : "Respiratory compensation is appropriate."; }
    if (primary === "Metabolic alkalosis") { const exp = 40 + 0.7 * (b - 24); rows.push(["Expected PaCO₂", `${r(exp - 2)}–${r(exp + 2)} mmHg`]); }
    if (primary === "Respiratory acidosis") { const ac = 24 + 0.1 * (c - 40), ch = 24 + 0.35 * (c - 40); rows.push(["Expected HCO₃⁻ (acute / chronic)", `${r(ac)} / ${r(ch)} mmol/L`]); }
    if (primary === "Respiratory alkalosis") { const ac = 24 - 0.2 * (40 - c), ch = 24 - 0.5 * (40 - c); rows.push(["Expected HCO₃⁻ (acute / chronic)", `${r(ac)} / ${r(ch)} mmol/L`]); }
    if (acid || alk) tone = p < 7.2 || p > 7.55 ? "bad" : "warn";
    const nN = n(na), nC = n(cl), nK = k === "" ? 0 : n(k);
    if (ok(nN, nC) && na !== "" && cl !== "") { const ag = nN + (Number.isFinite(nK) ? nK : 0) - nC - b; rows.push([`Anion gap${k === "" ? " (no K⁺)" : ""}`, `${r(ag, 1)} mmol/L ${ag > (k === "" ? 12 : 16) ? "(high)" : "(normal)"}`]); }
    const o2 = n(po2), f = n(fio2);
    if (ok(o2) && po2 !== "") rows.push(["Oxygenation", o2 < 60 ? "Severe hypoxaemia / respiratory failure" : o2 < 80 ? "Hypoxaemia" : "Adequate"]);
    if (ok(o2, f) && f > 0 && po2 !== "") { const fr = f > 1 ? f / 100 : f; const pf = o2 / fr; rows.push(["P/F ratio", `${r(pf)} ${pf < 100 ? "(severe ARDS range)" : pf < 200 ? "(moderate)" : pf < 300 ? "(mild)" : "(normal)"}`]); }
    return { rows, tone, note };
  }, [ph, co2, hco3, na, k, cl, po2, fio2]);
  return (
    <>
      <Hint>Enter pH, PaCO₂ (mmHg) and HCO₃⁻. Add Na⁺, K⁺, Cl⁻ for the anion gap, and PaO₂ with FiO₂ (e.g. 0.4 or 40) for the P/F ratio. Always interpret with the patient's history.</Hint>
      <Grid>
        <Num label="pH" value={ph} onChange={setPh} placeholder="7.40" />
        <Num label="PaCO₂" unit="mmHg" value={co2} onChange={setCo2} placeholder="40" />
        <Num label="HCO₃⁻" unit="mmol/L" value={hco3} onChange={setHco3} placeholder="24" />
        <Num label="PaO₂ (optional)" unit="mmHg" value={po2} onChange={setPo2} />
        <Num label="FiO₂ (optional)" value={fio2} onChange={setFio2} placeholder="0.21" />
        <Num label="Na⁺ (optional)" unit="mmol/L" value={na} onChange={setNa} />
        <Num label="Cl⁻ (optional)" unit="mmol/L" value={cl} onChange={setCl} />
        <Num label="K⁺ (optional)" unit="mmol/L" value={k} onChange={setK} />
      </Grid>
      {out && <Result tone={out.tone} rows={out.rows} note={out.note || "kPa → mmHg: multiply by 7.5."} />}
    </>
  );
}

function UrineCalc() {
  const [kg, setKg] = useState(""); const [ml, setMl] = useState(""); const [hrs, setHrs] = useState("1"); const [grp, setGrp] = useState("0.5");
  const w = n(kg), v = n(ml), h = n(hrs), target = n(grp);
  const rate = ok(w, v) && w > 0 && h > 0 ? v / w / h : NaN;
  return (
    <>
      <Hint><b>Urine output (ml/kg/h) = volume ÷ weight ÷ hours.</b> Targets: adult ≥ 0.5, child ≥ 1, infant ≥ 2 ml/kg/h. Below 0.5 ml/kg/h for 6 h is an AKI warning.</Hint>
      <Grid>
        <Num label="Weight" unit="kg" value={kg} onChange={setKg} placeholder="70" />
        <Pick label="Patient" value={grp} onChange={setGrp} options={[["0.5", "Adult (≥ 0.5)"], ["1", "Child (≥ 1)"], ["2", "Infant (≥ 2)"]]} />
        <Num label="Urine collected" unit="ml" value={ml} onChange={setMl} placeholder="e.g. 120" />
        <Num label="Over" unit="h" value={hrs} onChange={setHrs} />
      </Grid>
      {Number.isFinite(rate) && <Result tone={rate < target ? "bad" : "good"} rows={[["Urine output", `${r(rate, 2)} ml/kg/h`], ["Minimum for this patient", `${r(target * w)} ml/h`]]} note={rate < target ? "Below target: check catheter patency, BP and fluid status, and inform the doctor." : "Adequate output."} />}
    </>
  );
}

function BodyCalc() {
  const [kg, setKg] = useState(""); const [cm, setCm] = useState(""); const [sex, setSex] = useState("m");
  const w = n(kg), h = n(cm);
  const bmi = ok(w, h) && h > 0 ? w / ((h / 100) ** 2) : NaN;
  const ibw = ok(h) && h > 0 ? (sex === "m" ? 50 : 45.5) + 0.91 * (h - 152.4) : NaN;
  const bsa = ok(w, h) && h > 0 ? Math.sqrt((w * h) / 3600) : NaN;
  const cat = bmi < 18.5 ? "Underweight" : bmi < 25 ? "Normal" : bmi < 30 ? "Overweight" : "Obese";
  return (
    <>
      <Hint><b>BMI</b> = kg ÷ m². <b>Ideal body weight</b> (Devine) sets the ventilator tidal volume: <b>6–8 ml/kg IBW</b>. <b>BSA</b> (Mosteller) for some drug doses.</Hint>
      <Grid>
        <Num label="Weight" unit="kg" value={kg} onChange={setKg} placeholder="70" />
        <Num label="Height" unit="cm" value={cm} onChange={setCm} placeholder="170" />
        <Pick label="Sex" value={sex} onChange={setSex} options={[["m", "Male"], ["f", "Female"]]} />
      </Grid>
      {(Number.isFinite(bmi) || Number.isFinite(ibw)) && <Result rows={[
        ...(Number.isFinite(bmi) ? [["BMI", `${r(bmi, 1)} kg/m² (${cat})`]] : []),
        ...(Number.isFinite(ibw) ? [["Ideal body weight", `${r(ibw, 1)} kg`], ["Tidal volume 6–8 ml/kg IBW", `${r(ibw * 6)}–${r(ibw * 8)} ml`]] : []),
        ...(Number.isFinite(bsa) ? [["Body surface area", `${r(bsa, 2)} m²`]] : []),
      ]} />}
    </>
  );
}

function PaedsCalc() {
  const [age, setAge] = useState(""); const [kg, setKg] = useState("");
  const a = n(age); const est = ok(a) && age !== "" ? (a < 1 ? NaN : a <= 5 ? 2 * (a + 4) : a <= 12 ? 3 * a + 7 : NaN) : NaN;
  const w = kg !== "" ? n(kg) : est;
  return (
    <>
      <Hint>Estimate weight from age when you cannot weigh the child (APLS: 1–5 years = 2 × (age + 4); 6–12 years = 3 × age + 7), then get emergency doses. <b>Always weigh when possible.</b></Hint>
      <Grid><Num label="Age (1–12)" unit="years" value={age} onChange={setAge} placeholder="e.g. 4" /><Num label="…or actual weight" unit="kg" value={kg} onChange={setKg} /></Grid>
      {Number.isFinite(w) && w > 0 && <Result rows={[
        ["Weight used", `${r(w, 1)} kg${kg === "" ? " (estimated)" : ""}`],
        ["Fluid bolus 20 ml/kg (10 ml/kg in SAM/cardiac/trauma)", `${r(w * 20)} ml (${r(w * 10)} ml)`],
        ["Maintenance (4-2-1)", `${r(maintenancePerHour(w))} ml/h`],
        ["Adrenaline (arrest) 10 mcg/kg = 0.1 ml/kg of 1:10,000", `${r(w * 10)} mcg = ${r(w * 0.1, 1)} ml`],
        ["Glucose 10% for hypoglycaemia 2–5 ml/kg", `${r(w * 2)}–${r(w * 5)} ml`],
        ["Diazepam IV 0.1–0.3 mg/kg", `${r(w * 0.1, 1)}–${r(w * 0.3, 1)} mg`],
        ["Diazepam rectal 0.5 mg/kg", `${r(w * 0.5, 1)} mg`],
        ["Defibrillation 4 J/kg", `${r(w * 4)} J`],
        ["ETT size (uncuffed) = age/4 + 4", Number.isFinite(a) && a >= 1 ? `${r(a / 4 + 4, 1)} mm` : "—"],
      ]} note="Check every dose against the prescription and a paediatric formulary; never exceed adult doses." />}
    </>
  );
}

function ConvertCalc() {
  const [g, setG] = useState(""); const [gu, setGu] = useState("mmol"); const [p, setP] = useState(""); const [pu, setPu] = useState("mmHg"); const [tmp, setTmp] = useState(""); const [tu, setTu] = useState("C"); const [kg, setKg] = useState("");
  const gv = n(g), pv = n(p), tv = n(tmp), lb = n(kg);
  return (
    <>
      <Hint>Quick conversions you meet on clinical charts.</Hint>
      <Grid>
        <Num label="Blood glucose" value={g} onChange={setG} placeholder="e.g. 7" />
        <Pick label="Entered in" value={gu} onChange={setGu} options={[["mmol", "mmol/L"], ["mg", "mg/dL"]]} />
      </Grid>
      {Number.isFinite(gv) && <Result rows={[["Glucose", gu === "mmol" ? `${r(gv * 18)} mg/dL` : `${r(gv / 18, 1)} mmol/L`]]} />}
      <div style={{ height: 14 }} />
      <Grid>
        <Num label="Pressure (CVP, PaO₂…)" value={p} onChange={setP} placeholder="e.g. 8" />
        <Pick label="Entered in" value={pu} onChange={setPu} options={[["mmHg", "mmHg"], ["cmH2O", "cmH₂O"], ["kPa", "kPa"]]} />
      </Grid>
      {Number.isFinite(pv) && <Result rows={pu === "mmHg" ? [["cmH₂O", r(pv * 1.36, 1)], ["kPa", r(pv / 7.5, 2)]] : pu === "cmH2O" ? [["mmHg", r(pv / 1.36, 1)], ["kPa", r(pv / 10.2, 2)]] : [["mmHg", r(pv * 7.5, 1)], ["cmH₂O", r(pv * 10.2, 1)]]} />}
      <div style={{ height: 14 }} />
      <Grid>
        <Num label="Temperature" value={tmp} onChange={setTmp} placeholder="e.g. 38.5" />
        <Pick label="Entered in" value={tu} onChange={setTu} options={[["C", "°C"], ["F", "°F"]]} />
      </Grid>
      {Number.isFinite(tv) && <Result rows={[["Temperature", tu === "C" ? `${r(tv * 9 / 5 + 32, 1)} °F` : `${r((tv - 32) * 5 / 9, 1)} °C`]]} />}
      <div style={{ height: 14 }} />
      <Num label="Weight in pounds → kg" unit="lb" value={kg} onChange={setKg} placeholder="e.g. 154" />
      {Number.isFinite(lb) && <Result rows={[["Weight", `${r(lb / 2.2046, 1)} kg`]]} />}
    </>
  );
}

function BalanceCalc() {
  const { t } = useApp();
  const blank = { iv: "", oral: "", ng: "", other: "", urine: "", ngout: "", drain: "", vomit: "", stool: "" };
  const [v, setV] = useState(blank); const [insens, setInsens] = useState("800");
  const set = k => x => setV(s => ({ ...s, [k]: x }));
  const sum = ks => ks.reduce((a, k) => a + (n(v[k]) || 0), 0);
  const inn = sum(["iv", "oral", "ng", "other"]); const out = sum(["urine", "ngout", "drain", "vomit", "stool"]) + (n(insens) || 0);
  const bal = inn - out;
  return (
    <>
      <Hint>Add everything in and out over the period (usually 24 h). Insensible loss ≈ 800–1000 ml/day (more in fever, about +10% per °C above 37, and in the tropics).</Hint>
      <div style={{ fontSize: 13, fontWeight: 800, color: t.text, marginBottom: 8 }}>Input (ml)</div>
      <Grid><Num label="IV fluids & drugs" value={v.iv} onChange={set("iv")} /><Num label="Oral" value={v.oral} onChange={set("oral")} /><Num label="NG / enteral feed" value={v.ng} onChange={set("ng")} /><Num label="Blood / other" value={v.other} onChange={set("other")} /></Grid>
      <div style={{ fontSize: 13, fontWeight: 800, color: t.text, margin: "14px 0 8px" }}>Output (ml)</div>
      <Grid><Num label="Urine" value={v.urine} onChange={set("urine")} /><Num label="NG aspirate" value={v.ngout} onChange={set("ngout")} /><Num label="Drains" value={v.drain} onChange={set("drain")} /><Num label="Vomit" value={v.vomit} onChange={set("vomit")} /><Num label="Stool / diarrhoea" value={v.stool} onChange={set("stool")} /><Num label="Insensible" value={insens} onChange={setInsens} /></Grid>
      {(inn > 0 || out > 0) && <Result tone={Math.abs(bal) > 1500 ? "warn" : "good"} rows={[["Total in", `${r(inn)} ml`], ["Total out", `${r(out)} ml`], ["Balance", `${bal > 0 ? "+" : ""}${r(bal)} ml ${bal > 0 ? "(positive)" : bal < 0 ? "(negative)" : ""}`]]} note="A steadily positive balance with weight gain, oedema or crackles suggests overload; a negative balance with low urine and rising urea suggests dehydration." />}
    </>
  );
}

const CALCS = [
  { id: "fluids", title: "Maintenance fluid & fasting deficit", sub: "4-2-1 rule, 3-hour replacement", icon: Droplets, color: "#1479B8", C: FluidsCalc },
  { id: "burns", title: "Burns: Parkland & rule of nines", sub: "Tap burnt areas, get rates and urine target", icon: Flame, color: "#D9534F", C: BurnsCalc },
  { id: "drip", title: "IV drip rate", sub: "Drops/min and ml/h", icon: Timer, color: "#0F8B8D", C: DripCalc },
  { id: "dose", title: "Drug dose by weight", sub: "mg/kg → mg → ml", icon: Syringe, color: "#8E4BC2", C: DoseCalc },
  { id: "infusion", title: "Infusion pump rate", sub: "mcg/kg/min, mcg/min, mg/h, units/h", icon: Gauge, color: "#B8660B", C: InfusionCalc },
  { id: "paeds", title: "Paediatric emergency doses", sub: "Weight from age, bolus, adrenaline, ETT", icon: Baby, color: "#E07B39", C: PaedsCalc },
  { id: "blood", title: "Blood loss & replacement", sub: "Blood volume, class, 3:1 rule", icon: HeartPulse, color: "#C0392B", C: BloodCalc },
  { id: "haemo", title: "MAP, shock index & CPP", sub: "Perfusion pressures", icon: Activity, color: "#1B8A5A", C: HaemoCalc },
  { id: "gcs", title: "Glasgow Coma Scale", sub: "Tap E, V, M", icon: Brain, color: "#4A6FD6", C: GcsCalc },
  { id: "abg", title: "ABG interpreter", sub: "Primary disorder, compensation, anion gap, P/F", icon: FlaskConical, color: "#0B3C5D", C: AbgCalc },
  { id: "urine", title: "Urine output", sub: "ml/kg/h vs target", icon: Droplets, color: "#C99A2E", C: UrineCalc },
  { id: "balance", title: "Fluid balance chart", sub: "Total in, out and balance", icon: ClipboardList, color: "#5B6B7C", C: BalanceCalc },
  { id: "body", title: "BMI, ideal weight & tidal volume", sub: "IBW, 6–8 ml/kg, BSA", icon: Scale, color: "#2FB673", C: BodyCalc },
  { id: "convert", title: "Unit converter", sub: "Glucose, pressure, temperature, weight", icon: ArrowLeftRight, color: "#7A5CC2", C: ConvertCalc },
];

export default function CalculatorsScreen() {
  const { t } = useApp();
  const [open, setOpen] = useState(null);
  const calc = CALCS.find(c => c.id === open);
  if (calc) {
    const C = calc.C; const Icon = calc.icon;
    return (
      <div style={{ maxWidth: 720, margin: "0 auto" }}>
        <button type="button" onClick={() => setOpen(null)} style={{ display: "flex", alignItems: "center", gap: 6, border: "none", background: "transparent", color: t.navy, fontWeight: 800, fontSize: 14, cursor: "pointer", marginBottom: 12, padding: 0 }}>
          <ChevronLeft size={18} /> All calculators
        </button>
        <Card style={{ padding: 18 }}>
          <div style={{ display: "flex", alignItems: "center", gap: 12, marginBottom: 14 }}>
            <div style={{ width: 42, height: 42, borderRadius: 12, background: calc.color, color: "#fff", display: "flex", alignItems: "center", justifyContent: "center", flexShrink: 0 }}><Icon size={22} /></div>
            <div className="f-serif" style={{ fontSize: 19, fontWeight: 800, color: t.text, lineHeight: 1.2 }}>{calc.title}</div>
          </div>
          <C />
        </Card>
        <Disclaimer />
      </div>
    );
  }
  return (
    <div style={{ maxWidth: 900, margin: "0 auto" }}>
      <div style={{ marginBottom: 16 }}>
        <div className="f-serif" style={{ fontSize: 24, fontWeight: 800, color: t.text }}>Clinical Calculators</div>
        <div style={{ fontSize: 14, color: t.textMuted, marginTop: 4, lineHeight: 1.5 }}>Fluids, burns, drips, drug doses and more: the sums you meet on the ward, in theatre and in the exam, worked out instantly.</div>
      </div>
      <div style={{ display: "grid", gridTemplateColumns: "repeat(auto-fill, minmax(260px, 1fr))", gap: 12 }}>
        {CALCS.map(c => {
          const Icon = c.icon;
          return (
            <Card key={c.id} hover onClick={() => setOpen(c.id)} style={{ padding: 14, display: "flex", alignItems: "center", gap: 12 }}>
              <div style={{ width: 44, height: 44, borderRadius: 12, background: c.color, color: "#fff", display: "flex", alignItems: "center", justifyContent: "center", flexShrink: 0 }}><Icon size={22} /></div>
              <div style={{ minWidth: 0 }}>
                <div style={{ fontSize: 15, fontWeight: 800, color: t.text, lineHeight: 1.25 }}>{c.title}</div>
                <div style={{ fontSize: 12.5, color: t.textMuted, marginTop: 2 }}>{c.sub}</div>
              </div>
            </Card>
          );
        })}
      </div>
      <Disclaimer />
    </div>
  );
}

function Disclaimer() {
  const { t } = useApp();
  return (
    <div style={{ display: "flex", gap: 10, alignItems: "flex-start", marginTop: 16, padding: "12px 14px", borderRadius: 12, background: t.amberSoft, color: t.text, fontSize: 13, lineHeight: 1.5 }}>
      <AlertTriangle size={18} color={t.amber} style={{ flexShrink: 0, marginTop: 1 }} />
      <div>For learning and as a double-check only. Always follow the prescription, your hospital protocol and a second-nurse check before giving any drug or fluid.</div>
    </div>
  );
}
