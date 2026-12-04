// Arterial blood gas analysis, explained line by line from the CCN lecture notes (Topics 12–13).
export const ABG_LESSON = {
  id: "abg-explained",
  title: "Arterial blood gas (ABG) analysis explained",
  summary: "Normal values, the 6-step method, compensation formulas with worked examples, respiratory failure and safe sampling, with diagrams.",
  minutes: 22,
  blocks: [
    { type: "p", text: "Each line from the lecture is followed by **what it means in simple words** and, where it matters, **what the nurse does**. Learn the normal values first: every question depends on them." },
    { type: "key", items: [["pH", "7.35 – 7.45"], ["PaCO₂", "35 – 45 mmHg (4.7 – 6.0 kPa)"], ["HCO₃⁻", "22 – 26/28 mmol/L"], ["PaO₂", "80 – 100 mmHg (> 10.6 kPa)"], ["SaO₂", "> 95%"], ["Base excess", "−2 to +2"], ["Anion gap", "8 – 16 (10 – 18 with K⁺)"]] },

    { type: "h", text: "1 · Why we do an ABG" },
    { type: "explain", line: "Indications: to make a diagnosis, assess severity, guide and monitor treatment, and manage the ventilator.", simple: "An ABG shows three things a pulse oximeter cannot: **CO₂**, **acid-base (pH)** and **exact oxygen**. We repeat it to see whether the patient is getting better." },
    { type: "explain", line: "A pulse oximeter does not measure PaCO₂ or acid-base balance, and is less accurate below 75% saturation.", simple: "A patient can have a normal SpO₂ on oxygen while CO₂ is building up dangerously. That is why breathing problems need an ABG, not just a probe." },

    { type: "h", text: "2 · Oxygen" },
    { type: "explain", line: "Hypoxaemia = low oxygen content in arterial blood. Hypoxia = tissues not getting enough oxygen.", simple: "Hypox**aemia** is about the **blood**; hypox**ia** is about the **tissues**. Tissues can be hypoxic with normal blood oxygen, for example when blood flow is blocked (ischaemia)." },
    { type: "explain", line: "PO₂ measures only free, unbound oxygen; almost all oxygen in blood is carried on haemoglobin.", simple: "Think of haemoglobin as a fleet of buses and saturation as how many seats are full. A patient with severe anaemia can have a normal PaO₂ but carry little oxygen." },

    { type: "h", text: "3 · Respiratory failure: type 1 and type 2" },
    { type: "table", head: ["", "Type 1", "Type 2"], rows: [
      ["PaO₂", "Low (< 60 mmHg / 8 kPa)", "Low"],
      ["PaCO₂", "Normal or low", "High (> 45–50 mmHg)"],
      ["Problem", "Oxygenation (V/Q mismatch)", "Ventilation (not breathing enough)"],
      ["Causes", "Pneumonia, asthma, PE, ARDS, pulmonary oedema, pneumothorax", "COPD, opioid/benzodiazepine overdose, exhaustion, flail chest, neuromuscular disease"],
    ] },
    { type: "explain", line: "PaCO₂ is controlled by alveolar ventilation; a high PaCO₂ almost always means reduced ventilation.", simple: "CO₂ leaves the body as fast as we breathe it out. If CO₂ is rising, the patient is not breathing enough (tired, sedated or obstructed)." },
    { type: "warn", text: "**Chronic CO₂ retainers (e.g. COPD):** they rely on low oxygen to drive breathing. Too much oxygen can stop their drive and CO₂ rises sharply. Give **controlled oxygen** (e.g. 24–28% via Venturi) and target SpO₂ 88–92%." },

    { type: "h", text: "4 · Acid and base" },
    { type: "figure", name: "phScale", caption: "\"-aemia\" is the state of the blood; \"-osis\" is the process causing it." },
    { type: "explain", line: "Excess acid is removed by the lungs (CO₂) or the kidneys (HCO₃⁻).", simple: "Two exit doors: the **lungs** act fast (minutes) by breathing CO₂ out; the **kidneys** act slowly (days) by keeping or losing bicarbonate." },
    { type: "explain", line: "A CO₂ problem is respiratory; an HCO₃⁻ problem is metabolic.", simple: "• High CO₂ → **respiratory acidosis**.\n• Low CO₂ → **respiratory alkalosis**.\n• Low HCO₃⁻ → **metabolic acidosis**.\n• High HCO₃⁻ → **metabolic alkalosis**." },
    { type: "tip", text: "**ROME:** Respiratory = Opposite (pH falls as CO₂ rises); Metabolic = Equal (pH and HCO₃⁻ move the same way)." },

    { type: "h", text: "5 · Reading an ABG step by step" },
    { type: "figure", name: "abgSteps", caption: "Use the same order every time and you will not get lost." },
    { type: "explain", line: "Step 1: oxygenation. Is the patient hypoxaemic?", simple: "Check PaO₂ (normal 80–100 mmHg) against how much oxygen they are on. A PaO₂ of 90 on 60% oxygen is poor." },
    { type: "explain", line: "Step 2: pH. Acidaemia or alkalaemia?", simple: "Below 7.35 = acid; above 7.45 = alkaline. This tells you the overall direction." },
    { type: "explain", line: "Step 3: the primary disorder. Which of PaCO₂ or HCO₃⁻ matches the pH?", simple: "If pH is low and CO₂ is high, CO₂ is the cause (respiratory). If pH is low and HCO₃⁻ is low, HCO₃⁻ is the cause (metabolic)." },
    { type: "explain", line: "Step 4: in metabolic acidosis, check base excess and anion gap.", simple: "**Anion gap = (Na⁺ + K⁺) − (Cl⁻ + HCO₃⁻).** A high gap means an extra acid has been added; a normal gap means bicarbonate has been lost.\n• High gap: lactic acidosis, ketoacidosis (DKA, starvation, alcohol), renal failure, poisoning (aspirin, methanol), rhabdomyolysis.\n• Normal gap: diarrhoea, renal tubular acidosis, acetazolamide, adrenal insufficiency." },
    { type: "explain", line: "Step 5: compensation. Is the other system moving the opposite way?", simple: "• Metabolic acidosis → breathe fast to lower CO₂.\n• Metabolic alkalosis → breathe slower to keep CO₂.\n• Respiratory acidosis → kidneys keep HCO₃⁻.\n• Respiratory alkalosis → kidneys lose HCO₃⁻.\nIf the pH is back in the normal range, it is **fully compensated**; if not, **partly compensated**." },
    { type: "explain", line: "The compensating system never over-compensates.", simple: "Compensation pulls the pH back **towards** normal, never past it. So a pH of 7.36 with high CO₂ and high HCO₃⁻ is a compensated respiratory acidosis, not an alkalosis." },

    { type: "h", text: "6 · Is the compensation enough? (formulas)" },
    { type: "table", head: ["Primary problem", "Expected compensation"], rows: [
      ["Metabolic acidosis", "PaCO₂ falls by 1–1.5 × drop in HCO₃⁻ (± 2), below 40"],
      ["Metabolic alkalosis", "PaCO₂ rises by 0.7 × rise in HCO₃⁻ (± 2), above 40"],
      ["Respiratory acidosis", "HCO₃⁻ rises by 0.1 × rise in PaCO₂ (acute)"],
      ["Respiratory alkalosis", "HCO₃⁻ falls by 0.2 × fall in PaCO₂"],
    ] },
    { type: "tip", text: "**Example (metabolic acidosis):** pH 7.27, PaCO₂ 27, HCO₃⁻ 13. HCO₃⁻ fell 25 − 13 = 12. Expected CO₂ fall = 1.25 × 12 = 15, so expected PaCO₂ = 40 − 15 = 25 ± 2. Actual 27 → **adequate respiratory compensation**." },
    { type: "tip", text: "**Example (respiratory acidosis):** pH 7.1, PaCO₂ 80, HCO₃⁻ 28. Expected HCO₃⁻ rise = 0.1 × (80 − 40) = 4, so 25 + 4 = 29. Actual 28 → **adequate (acute) compensation**." },

    { type: "h", text: "7 · Taking the sample safely" },
    { type: "explain", line: "Use the radial artery of the non-dominant arm, after a modified Allen's test.", simple: "The radial artery is easy to feel and press on afterwards. The Allen's test checks that the **ulnar artery** can feed the hand on its own if the radial artery is damaged." },
    { type: "explain", line: "Allen's test: clench the fist, press both radial and ulnar arteries, open the hand, release the ulnar only. Colour back in 5–15 s = positive (safe).", simple: "If the palm stays pale after you release the ulnar artery, the hand depends on the radial artery: **do not puncture it**, choose another site." },
    { type: "explain", line: "Wrist extended 20–30°, needle at 45° bevel up; arterial blood fills the syringe by itself in pulses.", simple: "Dark blood that does not flow in by itself and needs you to pull suggests you hit a vein.", nurse: "Prepare a heparinised syringe, gauze, cap and sharps bin; explain the procedure; note the FiO₂ and the patient's temperature on the request." },
    { type: "explain", line: "Press firmly on the site for at least 5 minutes; remove air bubbles; analyse within 10 minutes or put on ice.", simple: "Arteries are under high pressure, so they bleed longer (longer if on anticoagulants).\n• **Air bubbles** falsely raise pH and PaO₂ and lower PaCO₂.\n• **Delay** lets cells keep using oxygen.\n• **Too much liquid heparin** dilutes the sample (falsely low PaCO₂ and HCO₃⁻)." },

    { type: "h", text: "Test yourself" },
    { type: "qa", items: [
      ["pH 7.25, PaCO₂ 60, HCO₃⁻ 25. Interpret.", "Uncompensated respiratory acidosis: pH low, CO₂ high (matches), HCO₃⁻ normal (no compensation yet)."],
      ["pH 7.30, PaCO₂ 30, HCO₃⁻ 15. Interpret and give a cause.", "Metabolic acidosis with partial respiratory compensation (pH still low). Causes: DKA, lactic acidosis, renal failure."],
      ["pH 7.48, PaCO₂ 48, HCO₃⁻ 34. Interpret.", "Metabolic alkalosis with respiratory compensation (expected PaCO₂ = 40 + 0.7 × 9 ≈ 46 ± 2, so adequate). Causes: vomiting, NG suction, diuretics."],
      ["Differentiate type 1 from type 2 respiratory failure.", "Type 1: low PaO₂ with normal/low PaCO₂ (oxygenation problem, e.g. pneumonia). Type 2: low PaO₂ with high PaCO₂ (ventilation problem, e.g. COPD, opioid overdose, exhaustion)."],
      ["Describe the modified Allen's test.", "Patient clenches the fist; press both radial and ulnar arteries; patient opens the pale hand; release the ulnar artery only. Colour returning within 5–15 s is positive (safe to use the radial artery)."],
      ["State three errors that can affect an ABG result.", "Air bubbles (↑pH, ↑PaO₂, ↓PaCO₂), delay in analysis (cells consume O₂), excess liquid heparin (dilution, ↓PaCO₂ and HCO₃⁻), venous instead of arterial sample."],
      ["What is the anion gap and why does it matter?", "(Na⁺ + K⁺) − (Cl⁻ + HCO₃⁻), normal about 10–18. A high gap means an extra acid (lactate, ketones, toxins, renal failure); a normal gap means bicarbonate loss (diarrhoea, RTA)."],
      ["Why give controlled oxygen to a COPD patient with high CO₂?", "They may rely on hypoxic drive; high oxygen can depress breathing and cause a dangerous rise in CO₂. Use 24–28% Venturi and aim for SpO₂ 88–92%."],
    ] },
  ],
};
