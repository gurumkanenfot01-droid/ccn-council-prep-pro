// Weaning from mechanical ventilation, explained line by line from the JUTH anaesthesia lecture.
export const WEANING_LESSON = {
  id: "weaning-ventilation-explained",
  title: "Weaning from mechanical ventilation explained",
  summary: "Definition, general and respiratory criteria for weaning, and the T-piece, SIMV and pressure-support methods, with the nurse's role during a weaning trial.",
  minutes: 14,
  blocks: [
    { type: "p", text: "Each line from the lecture is followed by **what it means in simple words** and **what the nurse does**. The nurse at the bedside is usually the first to see whether a weaning trial is working or failing." },
    { type: "key", items: [["Respiratory rate", "< 35 /min"], ["Tidal volume", "> 5 ml/kg"], ["Minute ventilation", "< 10 L/min"], ["Vital capacity", "> 10 – 15 ml/kg"], ["Max negative pressure", "beyond −25 cmH₂O"], ["SaO₂", "> 90% on 40 – 50% O₂"]] },

    { type: "h", text: "1 · What weaning is" },
    { type: "explain", line: "Weaning is the process of gradual withdrawal of ventilatory support.", simple: "Like weaning a baby from the breast, the patient is moved step by step from the machine doing the breathing to the patient doing it alone." },
    { type: "explain", line: "Usually no problem after a few days' support; after longer periods rapid weaning is less likely. The ease of weaning is inversely proportional to the duration of ventilation.", simple: "The longer someone has been on the ventilator, the weaker their breathing muscles become and the slower the weaning. A patient ventilated for a day after surgery can come off quickly; one ventilated for three weeks may take days or weeks." },

    { type: "h", text: "2 · Is the patient ready? General criteria" },
    { type: "list", items: [
      "**The illness that needed the ventilator is treated** (e.g. pneumonia improving).",
      "**No major organ failure**, especially cardiovascular: stable BP without high-dose inotropes.",
      "**No severe infection or fever** (fever raises oxygen demand).",
      "**Adequate nutrition** (weak, starved muscles cannot breathe).",
      "**Low intra-abdominal pressure** (a tight abdomen pushes up on the diaphragm).",
      "**Fluid, acid-base and electrolytes normal** (low potassium, phosphate and magnesium weaken muscles).",
      "**Minimal sedation, no severe pain**: awake enough to cough and obey commands.",
    ] },
    { type: "tip", text: "**Memory aid:** the patient must be awake, comfortable, warm (not febrile), fed, dry (fluid balance) and stable before weaning." },

    { type: "h", text: "3 · Respiratory criteria" },
    { type: "table", head: ["Measure", "Target for weaning", "What it shows"], rows: [
      ["ABG", "Near the patient's usual values", "Gas exchange is good enough"],
      ["Respiratory rate", "< 35/min", "Not struggling"],
      ["Maximum negative inspiratory pressure", "More negative than −25 cmH₂O", "Strong diaphragm"],
      ["Tidal volume", "> 5 ml/kg", "Each breath is big enough"],
      ["Minute ventilation", "< 10 L/min", "Not needing excessive breathing"],
      ["Vital capacity", "> 10–15 ml/kg", "Reserve to cough and sigh"],
      ["FRC", "> 50% of predicted", "Lungs not collapsed"],
      ["SaO₂", "> 90% on 40–50% O₂", "Oxygenates on modest oxygen"],
    ] },
    { type: "explain", line: "Humidification of inspired air is important; sitting the patient up may increase FRC and improve diaphragmatic efficiency.", simple: "Dry gas thickens secretions and blocks the tube. Sitting up lets the abdomen fall away from the diaphragm so it can move more freely.", nurse: "Sit the patient up (at least 30–45°), clear secretions before the trial, check humidification, explain what is happening and stay at the bedside." },

    { type: "h", text: "4 · Methods of weaning" },
    { type: "explain", line: "T-piece: periods of spontaneous breathing off the ventilator. The T-piece attaches to the ETT or tracheostomy; humidified O₂/air flows in one limb and out the other.", simple: "The patient breathes completely alone through the tube, with extra oxygen blowing past. It is a real test: no help at all from the machine." },
    { type: "explain", line: "Gas flow must be enough that the mist is not completely drawn back at the distal limb during inspiration.", simple: "If you see the mist disappear back into the tube when the patient breathes in, the flow is too low and they are re-breathing room air: increase the flow." },
    { type: "explain", line: "Stop the trial if there are signs of fatigue: chest retraction, tachypnoea, tachycardia, dysrhythmias or hypertension.", simple: "These signs mean the breathing muscles are tiring. Pushing on only exhausts them further, so put the patient back on the ventilator to rest and try again later.", nurse: "Watch closely throughout: RR, HR, BP, SpO₂, sweating, use of accessory muscles, agitation. Record and report at once." },
    { type: "explain", line: "If tolerated, check ABG after 15–20 minutes; if satisfactory, discontinue ventilation. After long ventilation or severe lung disease, repeated (sequential) T-piece trials may be needed.", simple: "Start with short trials (for example 15–30 minutes) and make them longer each time, with rest on the ventilator in between, especially at night." },
    { type: "explain", line: "SIMV: reduce the number of machine breaths by 1–2 breaths/min at a time while PaCO₂ stays < 45 mmHg and respiratory rate < 30/min. Check ABG after 15–20 minutes at each setting.", simple: "The machine gives fewer and fewer breaths and the patient takes over the rest. When only 1–2 machine breaths are left and oxygenation is good, ventilation is stopped." },
    { type: "explain", line: "Pressure support ventilation (PSV).", simple: "The patient starts every breath and the machine adds a push of pressure. The push is reduced gradually (e.g. by 2 cmH₂O at a time). When the patient copes at a low level (about 5–8 cmH₂O), they are ready for extubation." },

    { type: "h", text: "5 · After weaning: extubation" },
    { type: "list", items: [
      "Explain to the patient; sit upright; pre-oxygenate.",
      "Suction the ETT and mouth; deflate the cuff; remove the tube at the end of a deep breath or cough.",
      "Give humidified oxygen by mask; encourage coughing and deep breathing.",
      "Watch for stridor, hoarseness, falling SpO₂, rising RR or HR: signs of failure needing re-intubation.",
      "Keep nil by mouth for a few hours, then check the swallow before oral fluids.",
    ] },

    { type: "h", text: "Test yourself" },
    { type: "qa", items: [
      ["Define weaning from mechanical ventilation.", "The process of gradual withdrawal of ventilatory support until the patient breathes spontaneously."],
      ["List six general criteria for weaning.", "Precipitating illness treated; no major organ (especially cardiovascular) failure; no severe infection or fever; adequate nutrition; low intra-abdominal pressure; normal fluid, acid-base and electrolytes; minimal sedation and no severe pain."],
      ["State five respiratory criteria for weaning.", "ABG near premorbid values; RR < 35/min; maximum negative inspiratory pressure beyond −25 cmH₂O; tidal volume > 5 ml/kg; minute ventilation < 10 L; vital capacity > 10–15 ml/kg; FRC > 50% predicted; SaO₂ > 90% on 40–50% O₂."],
      ["Outline three methods of weaning.", "T-piece trials (periods of unsupported breathing with humidified oxygen); SIMV (gradually reducing mandatory breaths by 1–2/min); pressure support ventilation (gradually reducing inspiratory pressure support)."],
      ["What signs indicate that a T-piece trial should be stopped?", "Fatigue, chest retraction, tachypnoea, tachycardia, dysrhythmias, hypertension (also falling SpO₂, sweating, agitation)."],
      ["What is the nurse's role during weaning?", "Prepare and explain, position upright, clear secretions, ensure humidification, stay at the bedside, monitor RR/HR/BP/SpO₂ and signs of fatigue, take ABG as ordered, report failure promptly, provide rest periods and nutrition, and support the patient emotionally."],
    ] },
  ],
};
