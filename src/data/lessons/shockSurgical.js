// Shock (surgical lecture), explained line by line from the JUTH surgery lecture.
// Complements the general shock lesson with the lecture's pathophysiology, classes and specific types.
export const SHOCK_LECTURE_LESSON = {
  id: "shock-surgical-lecture-explained",
  title: "Shock lecture explained: causes, stages, classes and specific types",
  summary: "The surgical shock lecture: definition, causes, stages of haemorrhagic shock, cellular hypoxia and reperfusion injury, classes of blood loss, septic, obstructive, neurogenic and anaphylactic shock.",
  minutes: 22,
  blocks: [
    { type: "p", text: "This follows the surgery lecture on shock. For the four types, MAP, CVP and drugs in more depth, also read **Shock and haemodynamic monitoring explained** in the Lectures Explained section." },
    { type: "key", items: [["Adult blood volume", "4 – 5 L (75 – 80 ml/kg)"], ["Shock index", "HR ÷ SBP > 0.8"], ["Urine target", "0.5 ml/kg/h (≈ 30 ml/h)"], ["MAP target", "65 – 95 mmHg"], ["Base deficit", "> 6 mmol/L = worse outcome"]] },

    { type: "h", text: "1 · Definition and size of the problem" },
    { type: "explain", line: "Shock is a systemic state of low tissue perfusion, inadequate for normal cellular respiration. Cells switch from aerobic to anaerobic metabolism; if perfusion is not restored in time, cells die.", simple: "Shock = the cells are starving of oxygen and glucose. It is the **most common cause of death in surgical patients**, with a risk of death of 20–50%." },
    { type: "explain", line: "Up to one third of ICU admissions are in circulatory shock: septic 60%, cardiogenic 20%, hypovolaemic 20%.", simple: "In the ICU, **sepsis is by far the commonest cause**. In trauma, it is bleeding." },
    { type: "explain", line: "Shock results when the blood volume is reduced, the heart fails to pump effectively, or blood pools in the peripheral circulation.", simple: "Empty tank, weak pump, or pipes too wide (plus blocked pipes: obstructive shock)." },

    { type: "h", text: "2 · Causes" },
    { type: "table", head: ["Type", "Causes from the lecture"], rows: [
      ["Hypovolaemic", "Haemorrhage – internal (ruptured spleen, ruptured ectopic, haemothorax) or external (bleeding ulcer, open wound, uterine bleeding); plasma loss (burns, peritonitis); fluid loss (intestinal obstruction, vomiting, diarrhoea)"],
      ["Cardiogenic", "Myocardial infarction, dysrhythmias, valve disease, blunt cardiac injury, cardiomyopathy, myocardial depression in sepsis"],
      ["Obstructive", "Cardiac tamponade, tension pneumothorax, pulmonary embolism, diaphragmatic rupture, positive pressure ventilation, abdominal distension"],
      ["Distributive", "Septic, anaphylactic, neurogenic (spinal injury, total spinal anaesthesia, vasovagal), endocrine, some drug overdoses"],
    ] },

    { type: "h", text: "3 · Where the blood is and how the body responds" },
    { type: "image", src: "/learning/circulation.jpg", caption: "The circulation (from the lecture): the heart pumps oxygen-rich blood (red) to the body's capillary beds and oxygen-poor blood (blue) to the lungs. Shock is a failure of this delivery." },
    { type: "explain", line: "Blood is distributed: veins 60–70%, microcirculation about 20%, main arteries about 10%. About 25% must be lost before shock appears.", simple: "Most blood sits in the **veins**, which act as a reservoir. When bleeding starts, the veins squeeze to push their store back to the heart. That is why a healthy person can lose a quarter of their blood before the BP falls." },
    { type: "explain", line: "Alpha receptors cause vasoconstriction, beta receptors vasodilatation. Adrenaline acts on both; noradrenaline mainly on alpha.", simple: "This is why **noradrenaline** is used to tighten wide vessels in septic shock." },
    { type: "explain", line: "Early stage: baroreceptors sense the fall in BP; the adrenal-sympathetic system is stimulated, releasing adrenaline and noradrenaline.", simple: "• Veins constrict → more blood returns to the heart.\n• Heart beats faster and stronger.\n• Arterioles constrict in skin, gut and kidneys.\n• Blood is diverted to the **heart, lungs and brain**.\nThe BP is held up, so the only clues may be a fast pulse and cold, pale skin." },
    { type: "explain", line: "Middle stage: kidney and gut vasoconstriction become marked; urine falls; renin–angiotensin–aldosterone and ADH increase. Gut ischaemia weakens the mucosal barrier and bacteria and toxins enter the blood.", simple: "The kidneys hold salt and water (low urine). The starved gut lining leaks: germs from the bowel enter the blood. This is how bleeding shock can turn into **sepsis** and organ failure." },
    { type: "explain", line: "Late (decompensated) stage: compensation fails, cardiac output falls, blood pools, breathing and brain function are depressed: confusion, coma, death.", simple: "Once the body can no longer compensate, the fall is rapid. The aim is to treat before this stage." },

    { type: "h", text: "4 · What happens inside the cells" },
    { type: "explain", line: "Anaerobic metabolism produces lactic acid, causing metabolic acidosis. When glucose runs out, the sodium/potassium pump fails; the cell swells and bursts; lysosomes release digestive enzymes.", simple: "Without energy, the cell's pump that keeps sodium out and potassium in stops. Water floods in, the cell bursts and potassium leaks into the blood (**hyperkalaemia**)." },
    { type: "explain", line: "Complement, coagulation, neutrophils, free radicals and cytokines injure the capillary lining, making it leaky; fluid leaks out and worsens hypoxia.", simple: "Damaged vessels leak fluid into the tissues (oedema), so even more fluid is needed to fill the circulation." },
    { type: "explain", line: "Ischaemia–reperfusion syndrome: when circulation returns, acid, complement, clots and potassium are flushed into the general circulation and injure the lungs and kidneys (ARDS, AKI, MODS).", simple: "Restoring blood flow is essential, but it washes all the poisons that built up in the starved tissues back into the body. The shorter the period of shock, the less of this damage." },
    { type: "tip", text: "**Modern resuscitation endpoints:** do not stop at a normal pulse and BP. Aim to correct **lactate, base deficit and mixed venous oxygen saturation**: these show whether the tissues are really getting oxygen." },

    { type: "h", text: "5 · Clinical features and classes of haemorrhage" },
    { type: "explain", line: "Early: narrowed pulse pressure, tachycardia, shock index > 0.8, cold skin and pale mucous membranes, postural drop in BP, flat neck veins.", simple: "**Shock index = HR ÷ SBP.** Example: HR 110, BP 100/70 → 110 ÷ 100 = **1.1**: shocked, even though the BP looks acceptable." },
    { type: "explain", line: "Severe (> 2 L loss): rapid thready pulse, low BP, cold clammy mottled skin, CRT > 2 s, collapsed veins, rapid deep breathing, confusion, low urine, low temperature.", simple: "Urine targets: adults **0.5 ml/kg/h**, children **1 ml/kg/h**, infants **2 ml/kg/h**.", nurse: "The pulse may be slow in patients on beta-blockers, in athletes and in about 30% of intra-abdominal bleeds: do not be falsely reassured." },
    { type: "table", head: ["Class", "Blood loss", "Signs", "Treatment"], rows: [
      ["I", "< 15% (< 750 ml)", "Mild tachycardia, BP normal", "Minimal"],
      ["II", "15–30% (750–1500 ml)", "Tachycardia, narrowed pulse pressure", "IV crystalloid"],
      ["III", "30–40% (1.5–2 L)", "Marked tachycardia, low BP, confusion", "Fluids and blood"],
      ["IV", "> 40% (> 2 L)", "Critical BP and HR, drowsy/unconscious", "Aggressive fluids, blood, surgery"],
    ] },

    { type: "h", text: "6 · Management" },
    { type: "explain", line: "Aims: expand the vascular and interstitial volume, increase oxygen delivery, support vital organs, and stop the bleeding.", simple: "**Stopping the bleeding is part of resuscitation**: surgery for a ruptured spleen or ectopic should not wait for the BP to become normal." },
    { type: "explain", line: "Airway and breathing; control of bleeding; blood for cross-match, Hb, electrolytes, urea, lactate, ABG and base deficit; wide-bore IV crystalloids (Ringer's lactate, normal saline).", simple: "Cold, acidic stored blood can depress the heart, so start with warmed crystalloid and give blood as soon as it is ready in major bleeding.", nurse: "Two wide-bore cannulas, warmed fluids, urinary catheter with hourly urine, oxygen, keep the patient warm, record vital signs every 15 minutes." },
    { type: "explain", line: "After resuscitation, patients are responders, transient responders (respond then relapse) or non-responders. Transient and non-responders need surgery to stop the bleeding.", simple: "If the BP rises with fluid and then falls again, the patient is **still bleeding**. Tell the surgeon immediately." },

    { type: "h", text: "7 · Specific types" },
    { type: "explain", line: "Septic shock: sepsis-induced hypotension (SBP < 90 or a fall > 40 mmHg) despite adequate fluids, with perfusion abnormalities (lactic acidosis, oliguria, altered mental state). Gram-negative organisms cause about two-thirds.", simple: "Toxins trigger cytokines that widen and leak the vessels, weaken the heart and start clotting (DIC).\n• **Warm (hyperdynamic)**: shivering, fever 38–41 °C, warm flushed skin, bounding pulse.\n• **Cold**: when hypovolaemia is also present, it looks like hypovolaemic shock.", nurse: "Find the source (chest, urine, wound, pelvis, gallbladder), send cultures before antibiotics, give antibiotics promptly, fluids, oxygen, and prepare for surgery to drain the source." },
    { type: "explain", line: "Obstructive shock: signs of shock with distended neck veins, pulsus paradoxus and a positive Kussmaul sign.", simple: "**Distended neck veins in a shocked patient** = the blood cannot get into the heart (tamponade, tension pneumothorax, massive PE). Fluids alone will not fix it: the obstruction must be relieved." },
    { type: "explain", line: "Neurogenic shock: vasodilatation after pain, fright, prolonged standing, spinal anaesthesia or injury. Low BP, slow pulse, warm skin.", simple: "Simple fainting (vasovagal) is the mild form: lay the patient flat with the legs raised. Spinal injury and total spinal need fluids and vasopressors." },
    { type: "explain", line: "Anaphylactic shock: within seconds of a drug or animal serum; histamine, leukotrienes and bradykinin cause vasodilatation, leaky capillaries, bronchospasm and laryngeal oedema.", simple: "Signs: choking, wheeze, cough, urticaria, swelling, itching, faint pulse, collapse.\nTreatment: **IM adrenaline 1:1000** into the thigh (lecture: 1 ml, repeated every 5 minutes; current adult guideline 0.5 ml = 0.5 mg), oxygen and airway, IV fluids, antihistamine, hydrocortisone 100–250 mg, bronchodilator.", nurse: "Prevention: always ask about allergies before giving drugs; have adrenaline drawn up before giving animal serum (e.g. anti-tetanus serum); observe after the first dose of IV antibiotics." },
    { type: "warn", text: "Some treatments listed in the lecture (naloxone, ibuprofen, antioxidants, monoclonal antibodies for sepsis) were studied but are **not standard care** today. Know them for the exam, but follow current guidelines in practice." },

    { type: "h", text: "8 · Prognosis and monitoring" },
    { type: "table", head: ["Type", "Outcome"], rows: [
      ["Hypovolaemic, anaphylactic, neurogenic", "Usually respond well to treatment"],
      ["Septic", "Mortality 30–50%"],
      ["Cardiogenic", "Mortality 70–90%"],
    ] },
    { type: "explain", line: "Minimum ICU monitoring: continuous HR, SpO₂, non-invasive BP and hourly urine. Most need an arterial line, CVP, cardiac output and base deficit. There is no single normal CVP in shock: assess it dynamically.", simple: "Watch how the CVP and BP **respond to a fluid bolus** rather than chasing one number." },

    { type: "h", text: "Test yourself" },
    { type: "qa", items: [
      ["Define shock.", "A systemic state of low tissue perfusion inadequate for normal cellular respiration, causing cells to switch to anaerobic metabolism and, if not corrected, cell death."],
      ["Classify shock with two causes each.", "Hypovolaemic (haemorrhage, burns); cardiogenic (MI, dysrhythmia); obstructive (tamponade, tension pneumothorax); distributive (sepsis, anaphylaxis, spinal injury)."],
      ["Describe the compensatory changes in early haemorrhagic shock.", "Baroreceptors detect falling BP; sympathetic activity and adrenaline/noradrenaline rise, causing venoconstriction (more venous return), tachycardia, stronger contraction and arteriolar constriction in skin, gut and kidney, diverting blood to heart, lungs and brain."],
      ["What is ischaemia–reperfusion injury?", "When blood flow returns to ischaemic tissue, accumulated acid, potassium, complement and micro-clots are washed into the circulation, injuring distant organs (ARDS, AKI, MODS)."],
      ["Calculate the shock index for HR 120, BP 96/60 and interpret.", "120 ÷ 96 = 1.25; above 0.8, indicating shock."],
      ["Describe the classes of haemorrhagic shock.", "Class I < 15% loss, mild tachycardia, normal BP; class II 15–30%, tachycardia; class III 30–40%, marked tachycardia, hypotension, confusion; class IV > 40%, critical BP and HR, needs aggressive resuscitation and surgery."],
      ["How is anaphylactic shock managed?", "Stop the trigger, airway and oxygen, IM adrenaline 1:1000 (0.5 mg adult) repeated every 5 minutes as needed, IV fluids, antihistamine, hydrocortisone, bronchodilator; monitor closely."],
      ["Name the signs that suggest obstructive shock.", "Shock with distended neck veins, pulsus paradoxus and a positive Kussmaul sign."],
    ] },
  ],
};
