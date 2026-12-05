// Shock and haemodynamic monitoring, explained line by line (CCN 412: cardiovascular / shock).
export const SHOCK_LESSON = {
  id: "shock-explained",
  title: "Shock and haemodynamic monitoring explained",
  summary: "The four types of shock, the stages, MAP and CVP, fluids, vasopressors and inotropes, with diagrams and nursing roles.",
  minutes: 20,
  blocks: [
    { type: "p", text: "Each line is followed by **what it means in simple words** and, where it matters, **what the nurse does**. Shock is examined every year: learn the four types and the nursing care well." },
    { type: "key", items: [["MAP target", "≥ 65 mmHg"], ["MAP formula", "(SBP + 2 × DBP) ÷ 3"], ["CVP (normal)", "2 – 8 mmHg (3 – 10 cmH₂O)"], ["Urine target", "≥ 0.5 ml/kg/h"], ["Lactate", "< 2 mmol/L"], ["Shock index", "HR ÷ SBP; > 1 = shock"]] },

    { type: "h", text: "1 · What shock is" },
    { type: "explain", line: "Shock is a life-threatening state of inadequate tissue perfusion, so cells do not receive enough oxygen.", simple: "Shock is **not** just low blood pressure. It means the organs are starving of oxygen. Low BP is often a **late** sign, especially in the young, who can hold their BP up until they suddenly crash." },
    { type: "explain", line: "Without oxygen, cells switch to anaerobic metabolism and produce lactic acid.", simple: "Cells without oxygen burn sugar the inefficient way and make **lactate**. A rising lactate means the shock is getting worse; a falling lactate means treatment is working.", nurse: "Send lactate with the ABG and repeat it as ordered (for example every 2–6 hours)." },
    { type: "explain", line: "Blood pressure = cardiac output × systemic vascular resistance.", simple: "Think of the circulation as plumbing: the **tank** (blood volume), the **pump** (the heart) and the **pipes** (blood vessels). Shock happens when one of them fails, or when the pipe is blocked." },

    { type: "h", text: "2 · The four types" },
    { type: "figure", name: "shockTypes", caption: "Each type of shock is a failure of a different part of the plumbing." },
    { type: "table", head: ["Type", "Skin", "CVP", "Main treatment"], rows: [
      ["Hypovolaemic", "Cold, pale, clammy", "Low", "Stop the loss; fluids or blood"],
      ["Cardiogenic", "Cold, clammy", "High (raised JVP, crackles)", "Inotropes (dobutamine), treat the cause; careful fluids"],
      ["Septic (distributive)", "Warm, flushed early; cold late", "Low/normal", "Antibiotics within 1 h, fluids, noradrenaline"],
      ["Anaphylactic (distributive)", "Flushed, urticaria, swelling", "Low", "IM adrenaline 0.5 mg (1:1000), fluids, O₂"],
      ["Neurogenic (distributive)", "Warm, dry", "Low", "Fluids, vasopressors, atropine for bradycardia"],
      ["Obstructive", "Cold, distended neck veins", "High", "Remove the block: needle decompression, pericardiocentesis, thrombolysis"],
    ] },
    { type: "tip", text: "**Exam tip:** neurogenic shock is the one with **low BP and a slow pulse** (the sympathetic nerves are cut). Every other shock has a fast pulse." },

    { type: "h", text: "3 · The stages" },
    { type: "explain", line: "Stage 1 (initial): cellular changes, no obvious signs.", simple: "Damage has begun inside the cells, but the patient looks fine. Only a raised lactate may show it." },
    { type: "explain", line: "Stage 2 (compensatory): the body releases adrenaline, renin and ADH to keep BP up.", simple: "The body fights back:\n• **Fast heart rate** to pump more.\n• **Narrowed vessels** in skin and gut, so the skin is cold and pale and capillary refill is > 2 s.\n• **Kidneys hold water**, so urine falls.\n• **Fast breathing**.\nBP may still be normal: this is the stage to catch it." },
    { type: "explain", line: "Stage 3 (progressive): compensation fails; BP falls, organs start failing.", simple: "Confusion, falling urine output, low BP, rising lactate and acidosis. Each organ begins to fail: kidneys (AKI), lungs (ARDS), gut, liver, clotting (DIC)." },
    { type: "explain", line: "Stage 4 (refractory/irreversible): organ damage is too severe to recover.", simple: "Even with full treatment the patient does not respond. This is why **early recognition** saves lives." },

    { type: "h", text: "4 · Monitoring the haemodynamics" },
    { type: "explain", line: "Mean arterial pressure (MAP) is the average pressure that pushes blood into the organs.", simple: "**MAP = (SBP + 2 × DBP) ÷ 3.** Example: BP 90/60 → (90 + 120) ÷ 3 = **70 mmHg**. The target is **65 or more**; below that the kidneys and brain do not get enough blood." },
    { type: "explain", line: "Central venous pressure (CVP) reflects the pressure in the right atrium and helps judge fluid status.", simple: "A low CVP suggests the tank is empty (give fluid). A high CVP suggests the pump is failing or the tank is overfilled. **The trend** and the response to a fluid bolus matter more than one number.", nurse: "Level the transducer at the **phlebostatic axis** (4th intercostal space, mid-axillary line), zero it to air, read at the end of expiration, and keep the patient in the same position for each reading." },
    { type: "explain", line: "An arterial line gives beat-by-beat BP and allows repeated blood gases.", simple: "In shock the cuff BP is often unreliable and too slow. An arterial line shows every beat.", nurse: "Check the waveform, keep the pressure bag at 300 mmHg, check the hand below the line (colour, warmth, capillary refill), and never inject drugs into it." },
    { type: "explain", line: "Pulmonary artery catheter (Swan-Ganz) measures pulmonary artery wedge pressure (PAWP) and cardiac output.", simple: "A long catheter floats through the right heart into the lung artery. The **wedge pressure** (normal 6–12 mmHg) reflects the **left** side of the heart. A high wedge pressure with low output = cardiogenic shock." },
    { type: "explain", line: "Intra-aortic balloon pump (IABP): inflates in diastole and deflates in systole.", simple: "A balloon in the aorta inflates when the heart relaxes, pushing more blood into the **coronary arteries**. It deflates just before the heart squeezes, so the heart pumps against less resistance. It is used in cardiogenic shock.", nurse: "Check the leg pulses and the left radial pulse (the balloon can move up), keep the leg straight, and watch for bleeding." },

    { type: "h", text: "5 · Treatment: the general approach" },
    { type: "explain", line: "ABCDE assessment, high-flow oxygen, two large-bore IV lines, and treat the cause.", simple: "• **A/B:** open airway, 15 L/min oxygen via a non-rebreather mask.\n• **C:** two wide cannulas (14–16G), bloods (FBC, cross-match, U&E, lactate, cultures), lie flat with the legs raised (unless cardiogenic).\n• **Fluid challenge:** 500 ml crystalloid over 15 minutes, then reassess.\n• **Catheter:** hourly urine.", nurse: "Record vital signs every 15 minutes, keep the patient warm, and report urine below 0.5 ml/kg/h." },
    { type: "warn", text: "**Cardiogenic shock:** big fluid boluses worsen pulmonary oedema. Give small boluses (250 ml) only if the lungs are clear, and sit the patient up if breathless." },

    { type: "h", text: "6 · Vasopressors and inotropes" },
    { type: "table", head: ["Drug", "Main action", "Used for"], rows: [
      ["Noradrenaline", "Narrows vessels (α)", "First choice in septic shock"],
      ["Adrenaline", "Narrows vessels + stronger heartbeat", "Anaphylaxis, cardiac arrest, refractory shock"],
      ["Dobutamine", "Stronger heartbeat (β₁)", "Cardiogenic shock"],
      ["Dopamine", "Dose-dependent", "Less used now (causes arrhythmias)"],
      ["Vasopressin", "Narrows vessels (non-adrenergic)", "Added to noradrenaline in septic shock"],
    ] },
    { type: "explain", line: "Vasopressors should run through a central line on a dedicated lumen, by syringe pump.", simple: "These drugs are very strong and short-acting: a small interruption drops the BP within seconds. In a peripheral vein they can leak and kill the skin (extravasation).", nurse: "Label the line; never flush it or give other drugs through it; prepare the next syringe before the current one ends (\"double pumping\"); check the cannula site often." },
    { type: "tip", text: "**Fill the tank before you squeeze the pipes:** give fluids before starting vasopressors, except in cardiogenic shock." },

    { type: "h", text: "Test yourself" },
    { type: "qa", items: [
      ["Define shock.", "A life-threatening state of inadequate tissue perfusion in which cells do not receive enough oxygen to meet their needs, leading to anaerobic metabolism and organ dysfunction."],
      ["Classify shock with one example each.", "Hypovolaemic (haemorrhage), cardiogenic (myocardial infarction), distributive (sepsis, anaphylaxis, spinal injury) and obstructive (tension pneumothorax, tamponade, massive PE)."],
      ["Calculate the MAP for a BP of 84/48.", "(84 + 2 × 48) ÷ 3 = 180 ÷ 3 = 60 mmHg, which is below the 65 mmHg target."],
      ["Which shock presents with hypotension and bradycardia?", "Neurogenic shock, from loss of sympathetic tone after a high spinal cord injury."],
      ["List five signs of the compensatory stage.", "Tachycardia, tachypnoea, cold pale clammy skin, capillary refill over 2 s, reduced urine output, anxiety or restlessness (BP may still be normal)."],
      ["How do you measure CVP accurately?", "Patient flat (or the same position each time), transducer levelled at the phlebostatic axis (4th ICS, mid-axillary line), zeroed to atmosphere, read at end-expiration; follow trends."],
      ["State four nursing responsibilities for a patient on noradrenaline.", "Central line on a dedicated lumen via syringe pump, no flushing or bolus through that line, continuous arterial BP monitoring, double-pumping when changing syringes, check for extravasation, titrate to MAP ≥ 65 as prescribed."],
      ["How does the IABP help in cardiogenic shock?", "It inflates in diastole to improve coronary perfusion and deflates in systole to reduce afterload, so the heart works less and pumps more."],
    ] },
  ],
};
