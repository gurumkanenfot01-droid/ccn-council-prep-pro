// Basic Life Support, explained line by line from the CCN notes (Topic 1).
export const BLS_LESSON = {
  id: "bls-explained",
  title: "Basic Life Support (BLS) explained",
  summary: "Cardiac arrest signs, D-R-C-A-B, compression numbers, AED, choking and after-care, line by line with diagrams.",
  minutes: 18,
  blocks: [
    { type: "p", text: "Each line from your notes is followed by **what it means in simple words** and, where it matters, **what the nurse does**. Read it once, then test yourself at the end." },
    { type: "key", items: [["Rate", "100 – 120 / min"], ["Depth (adult)", "5 – 6 cm"], ["Ratio", "30 : 2"], ["Pulse/breathing check", "≤ 10 seconds"], ["Advanced airway", "10 breaths/min, nonstop compressions"]] },

    { type: "h", text: "1 · What BLS is" },
    { type: "explain", line: "BLS = cardiopulmonary resuscitation (CPR) using no equipment other than a protective oral device (face shield), with or without an AED.", simple: "BLS is what anyone can do with their **hands and breath** to keep blood and oxygen moving to the brain until advanced help arrives. An AED (automatic defibrillator) is now part of BLS.", nurse: "In the ICU you are usually the first responder: start BLS, call the team, and bring the crash trolley and defibrillator." },
    { type: "explain", line: "It can be done by anyone, anywhere, anytime.", simple: "No machine is needed. Bystander CPR doubles or triples the chance of survival, so starting immediately matters more than doing it perfectly." },

    { type: "h", text: "2 · Recognising cardiac arrest" },
    { type: "explain", line: "Three cardinal signs: loss of consciousness, no major pulse, apnoea.", simple: "• **Unconscious** – no response to voice or touch.\n• **No pulse** – feel the carotid (adult/child) or brachial (infant).\n• **Not breathing** – this includes gasping.\nIf all three are present, the heart has stopped: start CPR." },
    { type: "warn", text: "**Agonal breathing** (gasping, gurgling) is NOT normal breathing. It is a sign of cardiac arrest. Do not wait for dilated pupils or cyanosis: they are late signs." },
    { type: "explain", line: "Check breathing and pulse together, for no more than 10 seconds.", simple: "Every second without compressions starves the brain. If you are unsure after 10 seconds, treat it as cardiac arrest and start compressions." },

    { type: "h", text: "3 · The sequence: D-R-C-A-B" },
    { type: "figure", name: "drcab", caption: "Danger, Response, Compressions, Airway, Breathing. Compressions come before airway and breathing." },
    { type: "explain", line: "D – Danger: check the scene is safe for you first.", simple: "A rescuer who becomes a casualty helps no one. Look for spilled fluids, exposed wires, fire or traffic." },
    { type: "explain", line: "R – Response: tap the shoulders and shout \"Are you okay?\".", simple: "This separates someone who is asleep from someone who has collapsed. No response = **shout for help**, send someone for the AED/crash trolley, call the resuscitation team." },
    { type: "explain", line: "C – Compressions: 30 chest compressions, started immediately.", simple: "Compressions are the patient's heartbeat now. They come **before** airway and breathing (since the 2010 guidelines) because the blood still has some oxygen in it; what is missing is the pump." },
    { type: "explain", line: "A – Airway: head tilt–chin lift (jaw thrust if neck injury is suspected).", simple: "In an unconscious patient the tongue falls back and blocks the throat. Tilting the head and lifting the chin pulls it forward. Jaw thrust opens the airway without moving the neck." },
    { type: "explain", line: "B – Breathing: 2 rescue breaths.", simple: "Each breath over about **1 second**, just enough to see the chest rise. Too much air goes into the stomach and causes vomiting." },

    { type: "h", text: "4 · Good-quality compressions" },
    { type: "table", head: ["", "Adult", "Child", "Infant"], rows: [
      ["Rate", "100–120/min", "100–120/min", "100–120/min"],
      ["Depth", "5–6 cm", "about 5 cm", "about 4 cm"],
      ["Ratio, 1 rescuer", "30:2", "30:2", "30:2"],
      ["Ratio, 2 rescuers", "30:2", "15:2", "15:2"],
      ["Technique", "2 hands", "1–2 hands", "2 fingers / 2 thumbs"],
      ["Pulse check", "Carotid", "Carotid", "Brachial"],
    ] },
    { type: "explain", line: "Heel of the hand on the lower half of the sternum, arms straight, shoulders over the hands.", simple: "Straight arms let you use your body weight, so you can keep the depth for minutes without tiring. Never press on the xiphoid: it can break and tear the liver." },
    { type: "explain", line: "Allow full chest recoil and keep interruptions under 10 seconds.", simple: "The heart fills with blood when the chest comes back up. Leaning on the chest stops it filling. Pauses let the pressure fall to zero, so keep them short. Change the person compressing every 2 minutes, because tired rescuers press too shallow." },
    { type: "tip", text: "**Memory aid:** \"Stayin' Alive\" by the Bee Gees is about 100 beats per minute: compress to its rhythm." },
    { type: "explain", line: "Intubated patient: continuous compressions plus 10 breaths per minute (1 every 6 seconds), no more 30:2.", simple: "Once there is an ETT or LMA, the airway is protected, so compressions never stop for breaths. One person compresses nonstop while another gives a breath every 6 seconds." },

    { type: "h", text: "5 · Chain of survival" },
    { type: "figure", name: "chain", caption: "Every link must be strong. A weak link (for example a late defibrillation) breaks the chain." },
    { type: "explain", line: "Early recognition, early CPR, early defibrillation, early advanced life support, post-resuscitation care.", simple: "Survival depends on all five happening fast. Defibrillation within 1–2 minutes of a VF arrest gives the best chance of survival; every minute of delay lowers it." },

    { type: "h", text: "6 · Using the AED" },
    { type: "explain", line: "Turn on, attach pads, let it analyse, shock if advised, then resume CPR immediately.", simple: "• **Turn it on** – it talks you through every step.\n• **Pads**: one below the right collarbone, one on the left side below the armpit.\n• **Analyse**: nobody touches the patient.\n• **Shock if advised**: shout \"Stand clear!\", check, press shock.\n• **Restart compressions straight away** for 2 minutes; do not stop to feel for a pulse.", nurse: "Remove medication patches, dry a wet chest, and shave a very hairy chest if the pads will not stick." },
    { type: "explain", line: "AED with a pacemaker: move the pad at least 1 inch (4 fingers) away from the device.", simple: "A shock straight over a pacemaker can damage it and blocks the current. Place the pad beside it, not on it." },
    { type: "explain", line: "The AED only shocks shockable rhythms (VF and pulseless VT).", simple: "You cannot accidentally shock a normal heart. Asystole (flat line) and PEA are not shockable: continue CPR and give adrenaline." },

    { type: "h", text: "7 · Special situations" },
    { type: "explain", line: "Drowning: give 5 rescue breaths first, then 30:2.", simple: "In drowning the problem is lack of oxygen, not the heart, so oxygen (breaths) comes first." },
    { type: "explain", line: "Recovery position: for an unconscious patient who IS breathing.", simple: "It keeps the airway open and lets vomit drain out. It is never used for someone in cardiac arrest: they need CPR." },
    { type: "explain", line: "Stopping CPR is the doctor's decision.", simple: "CPR continues until the patient recovers, the team leader decides to stop (no reversible cause, no response), or you are too exhausted to continue. An ETCO₂ below 10 mmHg after 20 minutes of good CPR suggests a very poor outcome." },

    { type: "h", text: "8 · Drugs in cardiac arrest" },
    { type: "table", head: ["Drug", "Dose", "When"], rows: [
      ["Adrenaline", "1 mg IV", "Every 3–5 min in all arrests (asap in non-shockable; after 3rd shock in VF/VT)"],
      ["Amiodarone", "300 mg IV, then 150 mg", "VF/pulseless VT after the 3rd shock"],
      ["Atropine", "as prescribed", "Symptomatic bradycardia (not routine in arrest)"],
      ["Calcium", "as prescribed", "Hyperkalaemia, hypocalcaemia"],
      ["Sodium bicarbonate", "as prescribed", "Severe acidosis or hyperkalaemia"],
    ] },
    { type: "tip", text: "**Reversible causes – 4 Hs and 4 Ts:** Hypoxia, Hypovolaemia, Hypo/hyperkalaemia, Hypothermia · Tension pneumothorax, Tamponade, Toxins, Thrombosis (PE/MI)." },

    { type: "h", text: "9 · Choking" },
    { type: "warn", text: "Universal choking sign: **both hands around the throat**. Infants never get abdominal thrusts: their liver is large and unprotected." },
    { type: "table", head: ["Patient", "What to do"], rows: [
      ["Adult, mild (can cough, speak)", "Encourage coughing; do not intervene yet"],
      ["Adult, severe (cannot cough)", "5 back blows, then 5 abdominal thrusts; repeat"],
      ["Becomes unconscious", "Start CPR; look in the mouth before each breath"],
      ["Infant", "5 back blows, then 5 CHEST thrusts"],
      ["Pregnant or obese", "Chest thrusts instead of abdominal thrusts"],
    ] },

    { type: "h", text: "10 · After the heart restarts (post-ROSC care)" },
    { type: "explain", line: "Support four systems: airway and breathing, circulation, brain, glucose.", simple: "• **Airway/breathing** – ventilator if needed, SpO₂ 94–98%, avoid too much oxygen.\n• **Circulation** – keep BP up, continuous ECG, 12-lead ECG for a heart attack.\n• **Brain** – targeted temperature management; prevent fever and seizures.\n• **Glucose** – avoid both very high and very low sugar.", nurse: "Monitor and record vital signs closely, keep IV access, support the family, and document the arrest timeline." },

    { type: "h", text: "Test yourself" },
    { type: "qa", items: [
      ["State the three cardinal signs of cardiac arrest.", "Loss of consciousness, absence of a major pulse (carotid in adults, brachial in infants) and apnoea (including agonal breathing)."],
      ["List the steps of BLS in order.", "D-R-C-A-B: Danger, Response (and call for help), Compressions (30), Airway (head tilt–chin lift), Breathing (2 breaths); repeat 30:2 and use the AED as soon as it arrives."],
      ["State the rate, depth and ratio of adult compressions.", "100–120 per minute, 5–6 cm deep, 30 compressions to 2 breaths, with full recoil and minimal interruptions."],
      ["How do compressions and breaths change once the patient is intubated?", "Continuous compressions with 10 breaths per minute (one every 6 seconds); no pauses for 30:2."],
      ["Where do the AED pads go, and what if the patient has a pacemaker?", "One below the right clavicle, one on the left mid-axillary line; keep the pad at least 1 inch (4 fingers) away from a pacemaker."],
      ["Why are abdominal thrusts never used in infants?", "The infant liver is large and unprotected, so thrusts could injure it; use 5 back blows and 5 chest thrusts."],
      ["Why do drowning victims get 5 rescue breaths first?", "The arrest is caused by hypoxia, so restoring oxygen comes first."],
      ["Name the 4 Hs and 4 Ts.", "Hypoxia, hypovolaemia, hypo/hyperkalaemia (metabolic), hypothermia; tension pneumothorax, tamponade, toxins, thrombosis (coronary or pulmonary)."],
    ] },
  ],
};
