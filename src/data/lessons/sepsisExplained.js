// Sepsis, septic shock and multi-organ failure, explained line by line
// (CCN 412/CCN 421 medical-surgical emergencies: sepsis, MOF, HAI/VAP).
export const SEPSIS_LESSON = {
  id: "sepsis-explained",
  title: "Sepsis, septic shock and multi-organ failure explained",
  summary: "SIRS, qSOFA, the 1-hour sepsis bundle, septic shock, MODS and preventing ICU infections (VAP), line by line with diagrams.",
  minutes: 18,
  blocks: [
    { type: "p", text: "Sepsis is the commonest cause of death in the ICU. Each line is followed by **what it means in simple words** and **what the nurse does**." },
    { type: "key", items: [["Antibiotics", "within 1 hour"], ["Fluid bolus", "30 ml/kg crystalloid"], ["MAP target", "≥ 65 mmHg"], ["Lactate", "> 2 = sepsis concern; > 4 = severe"], ["qSOFA", "RR ≥ 22 · confusion · SBP ≤ 100"]] },

    { type: "h", text: "1 · The words" },
    { type: "figure", name: "sepsisLadder", caption: "Each step is more dangerous than the one before. Act at the top of the ladder." },
    { type: "explain", line: "SIRS: two or more of temperature > 38 °C or < 36 °C, HR > 90, RR > 20 (or PaCO₂ < 32 mmHg), WBC > 12,000 or < 4,000.", simple: "SIRS means the **whole body** is inflamed. It can be caused by infection, but also by burns, pancreatitis or major trauma." },
    { type: "explain", line: "Sepsis: life-threatening organ dysfunction caused by a dysregulated host response to infection.", simple: "The germ is not the main killer; **the body's own over-reaction** is. The immune response damages the vessels and organs it is meant to protect." },
    { type: "explain", line: "Septic shock: sepsis needing vasopressors to keep MAP ≥ 65 mmHg, with lactate > 2 mmol/L despite adequate fluids.", simple: "The vessels are so wide and leaky that fluid alone cannot hold the BP. Death rate is above 40%." },
    { type: "explain", line: "qSOFA (bedside screen): respiratory rate ≥ 22, altered mentation, systolic BP ≤ 100. Two or more = high risk.", simple: "Three quick checks any nurse can do in a minute: **fast breathing, confusion, low BP**. Two of three: call the doctor now." },

    { type: "h", text: "2 · What happens inside" },
    { type: "explain", line: "Inflammatory mediators cause vasodilation, capillary leak and micro-clots.", simple: "• **Vasodilation**: pipes too wide, so BP falls.\n• **Capillary leak**: fluid escapes into the tissues (oedema) and lungs.\n• **Micro-clots**: tiny clots block small vessels and use up clotting factors (risk of DIC and bleeding).\nResult: organs are starved of oxygen even when the heart is pumping hard." },
    { type: "explain", line: "Early (warm) septic shock vs late (cold) septic shock.", simple: "**Warm:** flushed, warm skin, bounding pulse, fever. **Cold:** the heart tires, skin turns cold and mottled, pulse weak. The warm stage can fool you into thinking the patient is fine." },

    { type: "h", text: "3 · The 1-hour bundle (Surviving Sepsis)" },
    { type: "steps", items: [
      "**Measure lactate**; repeat if above 2 mmol/L.",
      "**Take blood cultures before antibiotics** (two sets, from two sites).",
      "**Give broad-spectrum antibiotics** within 1 hour.",
      "**Give 30 ml/kg crystalloid** for low BP or lactate ≥ 4 mmol/L.",
      "**Start vasopressors** (noradrenaline) if MAP stays below 65 mmHg during or after fluids.",
    ] },
    { type: "explain", line: "Every hour of delay in antibiotics increases mortality.", simple: "Cultures first, but **never delay antibiotics** waiting for a difficult culture. Hunt for the source (chest, urine, wound, line, abdomen) and remove it: drain the abscess, change the infected line.", nurse: "Note the time of recognition and the time the first antibiotic dose was given. These times are audited." },
    { type: "tip", text: "**Worked example:** a 70 kg patient needs 30 × 70 = **2,100 ml** crystalloid in the first 3 hours. Reassess after each 500 ml (BP, HR, urine, lungs)." },

    { type: "h", text: "4 · Multi-organ dysfunction syndrome (MODS)" },
    { type: "explain", line: "MODS: progressive dysfunction of two or more organ systems in an acutely ill patient, needing intervention to maintain homeostasis.", simple: "One failing organ drags the others down. The more organs fail, the higher the death rate (roughly 20% more per organ)." },
    { type: "table", head: ["Organ", "Sign of failure", "Support"], rows: [
      ["Lungs", "ARDS: PaO₂/FiO₂ < 300, bilateral infiltrates", "Lung-protective ventilation, PEEP, prone"],
      ["Kidneys", "Urine < 0.5 ml/kg/h, rising creatinine", "Fluids, avoid nephrotoxins, dialysis"],
      ["Heart/vessels", "MAP < 65, needs vasopressors", "Fluids, noradrenaline, dobutamine"],
      ["Brain", "Confusion, low GCS", "Treat the cause, avoid oversedation"],
      ["Liver", "Jaundice, raised bilirubin", "Supportive, nutrition"],
      ["Blood", "Low platelets, DIC (bleeding)", "Platelets, FFP, cryoprecipitate"],
      ["Gut", "Stress ulcer, ileus, gut barrier failure", "Early enteral feed, PPI"],
    ] },

    { type: "h", text: "5 · Nursing care in the ICU" },
    { type: "list", items: [
      "**Monitoring:** continuous ECG, SpO₂, arterial BP, hourly urine, temperature, GCS, lactate trend, fluid balance.",
      "**Glucose:** keep 140–180 mg/dL (7.8–10 mmol/L); avoid hypoglycaemia.",
      "**Nutrition:** start enteral feeding within 24–48 h if the gut works.",
      "**Prevention bundle:** DVT prophylaxis, stress-ulcer prophylaxis, pressure-area care every 2 h, mouth care.",
      "**Family:** explain what is happening; sepsis is frightening and can change quickly.",
    ] },

    { type: "h", text: "6 · Preventing ICU infections" },
    { type: "explain", line: "Ventilator-associated pneumonia (VAP): pneumonia developing more than 48 hours after intubation.", simple: "Germs from the mouth and stomach leak past the tube cuff into the lungs. It is one of the commonest ICU infections." },
    { type: "explain", line: "VAP bundle: head of bed 30–45°, daily sedation hold and readiness-to-wean check, oral care with chlorhexidine, subglottic suction, cuff pressure 20–30 cmH₂O, DVT and ulcer prophylaxis.", simple: "Each item blocks one route for the germs: sitting up stops stomach contents running into the lungs; mouth care reduces germs; the right cuff pressure seals the trachea without damaging it; daily sedation breaks get the tube out sooner.", nurse: "Hand hygiene before and after every contact is the single most effective measure against all hospital infections." },
    { type: "tip", text: "Other ICU infections have their own bundles: **CLABSI** (central line: full barrier precautions, chlorhexidine skin prep, remove unneeded lines) and **CAUTI** (catheter: closed system, bag below the bladder, remove early)." },

    { type: "h", text: "Test yourself" },
    { type: "qa", items: [
      ["Define sepsis and septic shock.", "Sepsis: life-threatening organ dysfunction caused by a dysregulated host response to infection. Septic shock: sepsis needing vasopressors to keep MAP ≥ 65 mmHg with lactate > 2 mmol/L despite adequate fluid resuscitation."],
      ["List the SIRS criteria.", "Temperature > 38 °C or < 36 °C; heart rate > 90; respiratory rate > 20 or PaCO₂ < 32 mmHg; WBC > 12,000, < 4,000 or > 10% band forms. Two or more = SIRS."],
      ["What is qSOFA?", "A bedside screen: respiratory rate ≥ 22, altered mental state, systolic BP ≤ 100 mmHg. Two or more suggests a high risk of poor outcome."],
      ["State the elements of the sepsis 1-hour bundle.", "Measure lactate, blood cultures before antibiotics, broad-spectrum antibiotics, 30 ml/kg crystalloid for hypotension or lactate ≥ 4, vasopressors if MAP < 65 despite fluids."],
      ["Define MODS and list four organs commonly affected.", "Progressive dysfunction of two or more organ systems in an acutely ill patient needing intervention to maintain homeostasis. Lungs (ARDS), kidneys (AKI), cardiovascular, liver, brain, blood (DIC), gut."],
      ["List five components of the VAP bundle.", "Head of bed 30–45°, daily sedation interruption and weaning assessment, oral care with chlorhexidine, subglottic secretion drainage, cuff pressure 20–30 cmH₂O, DVT and peptic ulcer prophylaxis, hand hygiene."],
    ] },
  ],
};
