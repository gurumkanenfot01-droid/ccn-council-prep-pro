// Anaesthesia Nursing (Nurse Anaesthetist) lessons, one per NAP course, in the
// same "explained" style as the Critical Care lessons: each point in simple
// words, what the nurse anaesthetist does, tables, warnings and self-tests.
// Course codes and scope follow the Anaesthesia Exam Room papers and the
// Anaesthesia Study Notes (supabase/seed_anaes_study_notes.sql).

export const NAP410_430_LESSON = {
  id: "anaes-nap410-430-anatomy-physiology",
  title: "NAP 410 & 430: Anatomy and physiology for anaesthesia",
  summary: "The airway from nose to bronchi, breathing and oxygen stores, the heart and circulation, the spine and epidural space, the brain and CPP, kidney, liver and adrenal: the body parts you work on in every anaesthetic.",
  minutes: 16,
  blocks: [
    { type: "p", text: "Anaesthesia changes breathing, circulation and consciousness within seconds. Knowing **where things are** and **how they work** is what keeps the patient safe." },
    { type: "key", items: [["Larynx", "C3–C6"], ["Cricoid", "C6 — only complete ring"], ["Carina", "T4/T5"], ["Diaphragm", "C3, 4, 5"], ["Spinal cord ends", "L1–L2 (adult)"]] },

    { type: "h", text: "1 · The airway" },
    { type: "explain", line: "The larynx lies at C3–C6. The cricoid cartilage (C6) is the only complete cartilage ring in the airway.", simple: "Because the cricoid is a full ring, pressing on it squeezes the oesophagus shut behind it — the idea behind **cricoid pressure** in rapid sequence induction.", nurse: "Know how to find it: below the thyroid cartilage (Adam's apple) and the cricothyroid membrane." },
    { type: "explain", line: "The narrowest part of the adult airway is the glottis (vocal cords); in young children it is traditionally taught as the cricoid ring.", simple: "In a small child a tube that passes the cords can still be too tight lower down — so tube size matters.", nurse: "Have the calculated size plus a half-size smaller and larger ready for children." },
    { type: "explain", line: "The trachea is about 10–12 cm long and divides at the carina (T4/T5). The right main bronchus is shorter, wider and more vertical.", simple: "A tube pushed too far, or anything aspirated, usually goes into the **right** lung.", nurse: "After intubation, listen to **both** sides of the chest; unequal air entry (quieter left) suggests the tube is too deep." },

    { type: "h", text: "2 · Breathing and oxygen stores" },
    { type: "table", head: ["Term", "Normal", "Why it matters"], rows: [
      ["Tidal volume", "≈ 500 ml (6–8 ml/kg)", "Sets the ventilator volume"],
      ["Functional residual capacity (FRC)", "≈ 2.5 L", "The oxygen store during apnoea — filled by preoxygenation"],
      ["Compliance", "Volume change ÷ pressure change", "Falls in oedema, ARDS, pneumothorax, obesity → high airway pressures"],
      ["Diaphragm nerve", "Phrenic, C3–C5", "High spinal or neck injury can stop breathing"],
    ] },
    { type: "explain", line: "The oxygen–haemoglobin curve shifts right with raised CO₂, acidosis, fever and raised 2,3-DPG.", simple: "A right shift means haemoglobin **lets go** of oxygen more easily to the tissues.", nurse: "Obese, pregnant and small children have a small FRC and **desaturate quickly** — preoxygenate well and act fast." },

    { type: "h", text: "3 · Heart and circulation" },
    { type: "list", items: [
      "**Cardiac output = heart rate × stroke volume** (≈ 5 L/min). **MAP ≈ diastolic + ⅓ pulse pressure.**",
      "The left ventricle is perfused mainly in **diastole** → tachycardia shortens diastole and reduces coronary flow.",
      "The **LAD** artery supplies the anterior wall and septum of the left ventricle.",
      "Blood volume: adult ≈ 70 ml/kg, child ≈ 80 ml/kg, neonate ≈ 85–90 ml/kg.",
      "Vagal stimulation (laryngoscopy, traction on the eye or bowel) causes **bradycardia**; sympathetic outflow is T1–L2.",
    ] },

    { type: "h", text: "4 · Spine and epidural space (NAP 430)" },
    { type: "explain", line: "The spinal cord ends at L1–L2 in adults (about L3 in infants); the dural sac ends at S2. The line joining the iliac crests (Tuffier's line) crosses about L4.", simple: "Spinal needles are put in **below L2** (L3/4 or L4/5) so the needle cannot hit the cord.", nurse: "Position the patient sitting or lateral, back flexed (\"like a cat\"), and help them stay still." },
    { type: "explain", line: "The epidural space lies between the dura and the ligamentum flavum and contains fat, veins, nerve roots and lymphatics.", simple: "Local anaesthetic placed here bathes the nerve roots **outside** the dura; a spinal goes **inside** into the CSF.", nurse: "Watch for accidental intravascular injection (veins) and accidental dural puncture (headache)." },

    { type: "h", text: "5 · Brain, kidney, liver and adrenal (NAP 430)" },
    { type: "table", head: ["Organ", "Key fact", "Anaesthesia link"], rows: [
      ["Brain", "CPP = MAP − ICP; autoregulation MAP ≈ 50–150; CO₂ dilates cerebral vessels", "Keep BP up and CO₂ normal-low in head injury"],
      ["Kidney", "GFR ≈ 125 ml/min; ADH and aldosterone control water and Na⁺", "Drugs cleared by the kidney (e.g. some relaxants) last longer in renal failure"],
      ["Liver", "Metabolises most drugs; makes albumin and clotting factors II, VII, IX, X", "Liver disease → slow drug clearance and bleeding"],
      ["Adrenal", "Medulla: adrenaline; cortex: cortisol, aldosterone", "Patients on long-term steroids need steroid cover (hydrocortisone)"],
    ] },

    { type: "h", text: "Test yourself" },
    { type: "qa", items: [
      ["Why is cricoid pressure applied to the cricoid and not another cartilage?", "The cricoid is the only complete ring in the airway, so pressing it backwards compresses the oesophagus against the vertebra to reduce regurgitation."],
      ["After intubation, breath sounds are absent on the left. What is the likely cause?", "Endobronchial intubation into the right main bronchus (shorter, wider and more vertical); withdraw the tube slightly and recheck."],
      ["Why do pregnant and obese patients desaturate quickly at induction?", "They have a reduced FRC (smaller oxygen store) and higher oxygen consumption."],
      ["At which levels is a spinal anaesthetic given in adults and why?", "Below L2, usually L3/4 or L4/5, because the spinal cord ends at L1–L2."],
      ["What is the formula for cerebral perfusion pressure?", "CPP = MAP − ICP."],
    ] },
  ],
};

export const NAP411_LESSON = {
  id: "anaes-nap411-fundamentals",
  title: "NAP 411: Fundamentals of nursing anaesthesia",
  summary: "The nurse anaesthetist's role and regulation, pre-anaesthetic assessment, ASA grading, fasting rules, consent, the WHO Surgical Safety Checklist, minimum monitoring and the anaesthetic record.",
  minutes: 14,
  blocks: [
    { type: "p", text: "Every safe anaesthetic starts **before** the patient reaches theatre. This course is about assessment, preparation and safety systems." },
    { type: "key", items: [["Regulator", "NMCN"], ["Clear fluids", "2 h"], ["Light meal", "6 h"], ["Fatty meal", "8 h"], ["Checklist", "Sign In · Time Out · Sign Out"]] },

    { type: "h", text: "1 · The nurse anaesthetist" },
    { type: "explain", line: "Nurse anaesthetist training and licensing in Nigeria is regulated by the Nursing and Midwifery Council of Nigeria (NMCN).", simple: "You work within the scope of practice and code of conduct the council sets, and you are accountable for your actions.", nurse: "Know your hospital's protocols, work as part of the theatre team, and document everything you do." },

    { type: "h", text: "2 · Pre-anaesthetic assessment" },
    { type: "list", items: [
      "**History:** previous anaesthetics and problems, family history (malignant hyperthermia, suxamethonium apnoea), illnesses (heart, lungs, diabetes, sickle cell).",
      "**Drugs and allergies:** anticoagulants, steroids, insulin, antihypertensives; drug, latex, chlorhexidine allergies.",
      "**Fasting status** and risk of aspiration.",
      "**Airway:** mouth opening, Mallampati, neck movement, teeth (loose or capped).",
      "**Functional capacity:** cannot climb two flights of stairs (< 4 METs) → higher risk.",
      "**Investigations** as indicated: Hb, electrolytes, glucose, ECG, chest X-ray, group and save.",
    ] },
    { type: "table", head: ["ASA grade", "Meaning", "Example"], rows: [
      ["I", "Healthy patient", "Fit adult for hernia repair"],
      ["II", "Mild systemic disease", "Controlled hypertension"],
      ["III", "Severe systemic disease", "Poorly controlled diabetes with complications"],
      ["IV", "Severe disease, constant threat to life", "Recent heart attack, severe sepsis"],
      ["V", "Moribund, not expected to survive without surgery", "Ruptured aortic aneurysm"],
      ["VI", "Brain-dead organ donor", ""],
    ] },
    { type: "tip", text: "Add **E** for emergency surgery (e.g. ASA IIIE)." },

    { type: "h", text: "3 · Fasting" },
    { type: "table", head: ["Intake", "Stop before anaesthesia"], rows: [
      ["Clear fluids (water, clear juice)", "2 hours"],
      ["Breast milk", "4 hours"],
      ["Formula or animal milk, light meal", "6 hours"],
      ["Fried or fatty meal", "8 hours"],
    ] },
    { type: "warn", text: "Emergency patients, pregnant women, bowel obstruction, trauma and diabetic gastroparesis are treated as a **full stomach** whatever the fasting time." },

    { type: "h", text: "4 · Consent and safety" },
    { type: "explain", line: "Consent must be informed, voluntary and given by a competent person, before premedication.", simple: "Sedative premedication can cloud judgement, so consent taken afterwards may not be valid.", nurse: "Check the signed consent matches the procedure, site and side." },
    { type: "steps", items: [
      "**Sign In** (before induction): identity, site marked, consent, allergies, airway/aspiration risk, blood loss risk, machine and drugs checked.",
      "**Time Out** (before skin incision): team introduce themselves, confirm patient, procedure and site, antibiotics given, critical events reviewed.",
      "**Sign Out** (before leaving theatre): procedure recorded, counts correct (instruments, swabs, needles), specimens labelled, concerns for recovery.",
    ] },

    { type: "h", text: "5 · Monitoring and records" },
    { type: "list", items: [
      "A **trained anaesthetist present throughout** — the most important monitor.",
      "**Pulse oximetry, NIBP, ECG, capnography, inspired oxygen analyser**; temperature and nerve stimulator when needed.",
      "The anaesthetic record shows every drug, dose and time, vital signs, fluids, blood loss and events — **\"not documented = not done\"**.",
    ] },

    { type: "h", text: "Test yourself" },
    { type: "qa", items: [
      ["List the components of a pre-anaesthetic assessment.", "History (previous anaesthetics, family history, illnesses), drugs and allergies, fasting status, airway assessment, functional capacity, examination, investigations and ASA grading."],
      ["Describe the ASA classification.", "I healthy; II mild systemic disease; III severe systemic disease; IV severe disease that is a constant threat to life; V moribund, not expected to survive without surgery; VI brain-dead organ donor; E added for emergencies."],
      ["State the fasting times before elective anaesthesia.", "Clear fluids 2 h, breast milk 4 h, formula/non-human milk and light meal 6 h, fatty meal 8 h."],
      ["What are the three phases of the WHO Surgical Safety Checklist?", "Sign In before induction, Time Out before skin incision, Sign Out before the patient leaves theatre."],
      ["Name the minimum monitoring standards during anaesthesia.", "Continuous presence of a trained anaesthetist, pulse oximetry, NIBP, ECG, capnography and inspired oxygen analysis, plus temperature and neuromuscular monitoring when indicated."],
    ] },
  ],
};

export const NAP412_LESSON = {
  id: "anaes-nap412-physics-equipment",
  title: "NAP 412: Physics, chemistry and radiology in anaesthesia",
  summary: "Gas laws, cylinders and the Pin Index Safety System, critical temperature, flow through tubes, theatre fires and diathermy, radiation protection and reading tube positions on X-ray.",
  minutes: 14,
  blocks: [
    { type: "p", text: "Anaesthetic gases are stored, measured and delivered using simple physics. These rules explain why cylinders, flowmeters and vaporisers work the way they do." },
    { type: "key", items: [["O₂ pins", "2 & 5"], ["N₂O pins", "3 & 5"], ["Air pins", "1 & 5"], ["Entonox", "7"], ["Flow ∝", "radius⁴"]] },

    { type: "h", text: "1 · Gas laws" },
    { type: "table", head: ["Law", "Statement", "Use"], rows: [
      ["Boyle", "P₁V₁ = P₂V₂ (temperature constant)", "Work out how much O₂ is left in a cylinder from its pressure"],
      ["Charles", "V ∝ T (pressure constant)", "Gases expand when warm"],
      ["Gay-Lussac", "P ∝ T (volume constant)", "Cylinders in the sun build up pressure"],
      ["Dalton", "Total pressure = sum of partial pressures", "Partial pressure of O₂ in a gas mixture"],
      ["Henry", "Dissolved gas ∝ its partial pressure", "More O₂ dissolves in blood at higher FiO₂"],
    ] },

    { type: "h", text: "2 · Cylinders and pipelines" },
    { type: "explain", line: "Critical temperature: oxygen −118 °C; nitrous oxide 36.5 °C.", simple: "Oxygen is always a gas at room temperature, so its **gauge shows how much is left**. N₂O is a **liquid** in the cylinder, so its pressure stays about the same until it is nearly empty — **weigh it** to know the contents.", nurse: "Always have a full spare O₂ cylinder on the machine and check it before every list." },
    { type: "explain", line: "The Pin Index Safety System uses pin positions to stop the wrong cylinder being fitted: O₂ 2 & 5, N₂O 3 & 5, air 1 & 5, Entonox 7.", simple: "A nitrous oxide cylinder physically cannot be attached where oxygen should go.", nurse: "Never force a cylinder or remove pins; check labels and colours as well." },

    { type: "h", text: "3 · Flow" },
    { type: "explain", line: "Laminar flow is proportional to the radius to the power 4 (Hagen–Poiseuille); turbulent flow depends on gas density.", simple: "Halve the tube radius and flow drops **16 times** — a small kinked or narrow tube makes breathing much harder. Heliox (low density) helps turbulent flow through a narrowed airway.", nurse: "Use the largest suitable tube; check for kinks and secretions when airway pressure rises." },

    { type: "h", text: "4 · Fire and electrical safety" },
    { type: "list", items: [
      "**Fire triangle:** oxygen (oxidiser) + fuel (drapes, gauze, alcohol skin prep) + ignition (diathermy — the main source).",
      "Let alcohol skin preparations **dry completely** before draping and diathermy.",
      "Reduce oxygen concentration near the surgical field during head and neck surgery when possible.",
      "**Monopolar diathermy** needs a return plate on a well-perfused, hairless muscle area, away from metal implants and bony points; **bipolar** needs no plate.",
    ] },

    { type: "h", text: "5 · Radiology" },
    { type: "list", items: [
      "Radiation protection (**ALARA**): less time, more distance (inverse square law), shielding (lead apron, thyroid shield).",
      "Chest X-ray: **ETT tip** in the mid-trachea about 3–5 cm above the carina; **central line tip** in the lower SVC / cavo-atrial junction.",
      "**Positive contrast** (iodine, barium) appears white; **negative contrast** (air, CO₂) appears dark.",
      "Non-contrast **CT head** is the first imaging in suspected acute stroke.",
    ] },

    { type: "h", text: "Test yourself" },
    { type: "qa", items: [
      ["Why does the pressure gauge not show the contents of a nitrous oxide cylinder?", "N₂O is stored as a liquid (critical temperature 36.5 °C); the pressure stays constant while liquid remains, so contents are judged by weight."],
      ["State the Pin Index positions for oxygen and nitrous oxide.", "Oxygen 2 and 5; nitrous oxide 3 and 5."],
      ["What happens to laminar flow if the tube radius is halved?", "Flow falls to one-sixteenth, because flow is proportional to radius⁴."],
      ["Name the three parts of the fire triangle in theatre.", "Oxidiser (oxygen, N₂O), fuel (drapes, alcohol prep) and ignition source (diathermy, laser)."],
      ["Where should the tip of an endotracheal tube lie on chest X-ray?", "Mid-trachea, about 3–5 cm above the carina."],
    ] },
  ],
};

export const NAP414_LESSON = {
  id: "anaes-nap414-practice-equipment",
  title: "NAP 414: Nursing anaesthesia practice — machine, airway and recovery",
  summary: "The anaesthetic machine check, safety features, airway equipment and tube sizes, confirming tube placement, positioning and pressure areas, and the recovery-room handover and discharge criteria.",
  minutes: 15,
  blocks: [
    { type: "p", text: "This is the practical course: what you check, prepare and do with your hands before, during and after every anaesthetic." },
    { type: "key", items: [["Cuff pressure", "20–30 cmH₂O"], ["Male ETT", "8.0–8.5 mm"], ["Female ETT", "7.0–7.5 mm"], ["Child cuffed", "age/4 + 3.5"], ["PACU discharge", "Aldrete ≥ 9"]] },

    { type: "h", text: "1 · Machine check (before every list)" },
    { type: "steps", items: [
      "**Gas supplies:** pipelines connected (tug test), cylinders full and turned off, spare O₂ cylinder.",
      "**Flowmeters** move smoothly; **oxygen failure alarm** works.",
      "**Vaporisers** filled, seated and locked, turned off.",
      "**Leak test** of the machine and the breathing system; check valves and the reservoir bag.",
      "**Ventilator** and alarms working; **capnograph** and monitors on.",
      "**Suction** working and within reach.",
      "**Airway kit, drugs (including emergency drugs) and a tilting trolley** ready.",
    ] },
    { type: "explain", line: "The hypoxic guard prevents the machine delivering a nitrous oxide/oxygen mixture with too little oxygen.", simple: "Even if you turn N₂O up by mistake, the machine keeps oxygen above a safe minimum.", nurse: "Safety features are a back-up — still watch the oxygen analyser." },

    { type: "h", text: "2 · Airway equipment" },
    { type: "table", head: ["Item", "Key point"], rows: [
      ["Oropharyngeal (Guedel) airway", "Size = incisors to angle of the jaw"],
      ["Nasopharyngeal airway", "Avoid in suspected basal skull fracture"],
      ["Macintosh (curved) blade", "Tip in the vallecula"],
      ["Miller (straight) blade", "Lifts the epiglottis; often used in infants"],
      ["Bougie, stylet, laryngeal mask (LMA)", "Ready for difficult intubation"],
      ["Endotracheal tube", "Adult female 7.0–7.5, male 8.0–8.5 mm; child cuffed age/4 + 3.5, uncuffed age/4 + 4; oral length age/2 + 12 cm"],
    ] },
    { type: "explain", line: "Confirm tube placement with a sustained capnography trace — the gold standard — plus chest rise and equal breath sounds.", simple: "Six or more breaths with a normal CO₂ wave means the tube is in the trachea. **\"No trace = wrong place.\"**", nurse: "Keep cuff pressure 20–30 cmH₂O; secure and record the tube length at the teeth." },
    { type: "warn", text: "If there is no CO₂ trace after intubation, assume **oesophageal intubation**: remove the tube and oxygenate by face mask." },

    { type: "h", text: "3 · Positioning" },
    { type: "list", items: [
      "Tape the **eyes** closed (corneal abrasion).",
      "Pad **pressure points**: heels, sacrum, elbows, occiput.",
      "Keep arm abduction **under 90°** (brachial plexus injury); protect the **ulnar nerve** at the elbow and the **common peroneal nerve** at the knee in lithotomy.",
      "Move the anaesthetised patient slowly and with enough staff; watch the tube and lines.",
    ] },

    { type: "h", text: "4 · Recovery (PACU)" },
    { type: "steps", items: [
      "**Handover:** patient, procedure, anaesthetic, drugs given, fluids and blood loss, problems, analgesia and the plan.",
      "**Airway first:** oxygen, chin lift/jaw thrust, recovery position if needed; suction ready.",
      "**Monitor:** SpO₂, RR, HR, BP, consciousness, pain, nausea, temperature, wound and drains.",
      "**Discharge to the ward** when airway reflexes are back, vital signs stable, pain and nausea controlled, warm, and the Aldrete score is ≥ 9.",
    ] },

    { type: "h", text: "Test yourself" },
    { type: "qa", items: [
      ["Outline the checks of the anaesthetic machine before a list.", "Gas supplies and cylinders, flowmeters, oxygen failure alarm, vaporisers, leak test of machine and breathing system, ventilator and alarms, monitors and capnograph, suction, airway equipment, drugs and a tilting trolley."],
      ["How is correct placement of an endotracheal tube confirmed?", "A sustained capnography trace (gold standard), bilateral chest movement, equal breath sounds and no sounds over the epigastrium; chest X-ray for depth if needed."],
      ["How do you size an oropharyngeal airway?", "From the incisors (centre of the mouth) to the angle of the jaw."],
      ["Calculate the cuffed tube size for a 6-year-old.", "6/4 + 3.5 = 5.0 mm internal diameter."],
      ["State the criteria for discharging a patient from PACU.", "Protected airway with reflexes, stable vital signs, adequate oxygenation, pain and nausea controlled, normothermia, and an Aldrete score of 9 or more."],
    ] },
  ],
};

export const NAP421_LESSON = {
  id: "anaes-nap421-anaesthetic-drugs",
  title: "NAP 421: Anaesthetic drugs — induction, volatiles, relaxants and opioids",
  summary: "Intravenous induction agents, inhalational agents and MAC, nitrous oxide, depolarising and non-depolarising muscle relaxants, reversal, and opioids with their antidote.",
  minutes: 18,
  blocks: [
    { type: "p", text: "Most exam questions in pharmacology ask about **doses, side effects and when to avoid** each drug. The tables below hold the must-know facts." },
    { type: "key", items: [["Propofol", "1.5–2.5 mg/kg"], ["Ketamine", "1–2 mg/kg IV"], ["Suxamethonium", "1–1.5 mg/kg"], ["Rocuronium RSI", "1.2 mg/kg"], ["Neostigmine", "50 mcg/kg (max 5 mg)"]] },

    { type: "h", text: "1 · Intravenous induction agents" },
    { type: "table", head: ["Drug", "Dose", "Good for", "Watch out"], rows: [
      ["Propofol", "1.5–2.5 mg/kg", "Most inductions, TIVA; antiemetic", "Pain on injection, hypotension, apnoea"],
      ["Thiopentone", "3–5 mg/kg", "Smooth induction, anticonvulsant", "Contraindicated in porphyria; intra-arterial injection → gangrene"],
      ["Ketamine", "1–2 mg/kg IV", "Shock, asthma (bronchodilates), field settings; keeps BP and airway reflexes", "Emergence reactions (give a benzodiazepine), secretions"],
      ["Etomidate", "0.3 mg/kg", "Cardiac instability", "Adrenal suppression, myoclonus"],
    ] },

    { type: "h", text: "2 · Inhalational agents" },
    { type: "explain", line: "MAC is the minimum alveolar concentration that prevents movement to skin incision in 50% of patients.", simple: "MAC compares the strength of volatile agents: the **lower the MAC, the stronger** the agent.", nurse: "MAC falls in the elderly, pregnancy, hypothermia and with opioids — less agent is needed." },
    { type: "explain", line: "Agents with low blood/gas solubility work and wear off quickly: desflurane < N₂O < sevoflurane < isoflurane < halothane.", simple: "Low solubility = the brain level rises and falls fast = quick induction and quick wake-up." },
    { type: "table", head: ["Agent", "Key features"], rows: [
      ["Sevoflurane", "Sweet, non-irritant → inhalational induction, especially children"],
      ["Isoflurane", "Pungent; common maintenance agent"],
      ["Halothane", "Arrhythmias with adrenaline; halothane hepatitis"],
      ["Desflurane", "Fast offset; needs a heated vaporiser; irritant to the airway"],
      ["Nitrous oxide", "Analgesic; diffusion hypoxia at the end (give 100% O₂); expands air spaces → avoid in pneumothorax and bowel obstruction"],
    ] },

    { type: "h", text: "3 · Muscle relaxants" },
    { type: "explain", line: "Suxamethonium 1–1.5 mg/kg is a depolarising relaxant: onset about 60 seconds, lasting 5–10 minutes.", simple: "It works fast, so it is used when the airway must be secured quickly (rapid sequence induction).", nurse: "Know its many side effects (table) and have a plan if the block lasts too long." },
    { type: "table", head: ["Suxamethonium side effect", "Detail"], rows: [
      ["Fasciculations and myalgia", "Muscle pains the next day"],
      ["Hyperkalaemia", "Burns (after 24 h), crush injury, spinal cord injury, prolonged immobility → risk of cardiac arrest"],
      ["Bradycardia", "Especially repeat doses and children"],
      ["Raised pressure", "Intraocular, intracranial and intragastric"],
      ["Malignant hyperthermia", "A trigger in susceptible patients"],
      ["Prolonged block (\"scoline apnoea\")", "Pseudocholinesterase deficiency — keep sedated and ventilated until it wears off"],
    ] },
    { type: "table", head: ["Non-depolarising relaxant", "Key point"], rows: [
      ["Atracurium", "Hofmann elimination (breaks down in blood) → good in renal/liver failure; histamine release"],
      ["Vecuronium", "Cardiostable"],
      ["Rocuronium", "0.6 mg/kg; 1.2 mg/kg for RSI; reversed by sugammadex"],
      ["Pancuronium", "Long-acting; tachycardia"],
    ] },
    { type: "explain", line: "Neostigmine 50 mcg/kg (maximum 5 mg) reverses non-depolarising block and is given with glycopyrrolate or atropine.", simple: "Neostigmine increases acetylcholine everywhere, including the heart and glands, so glycopyrrolate/atropine is added to stop **bradycardia and secretions**.", nurse: "Only reverse when there are signs of recovery (train-of-four); check the patient can lift the head and breathe well before extubation." },

    { type: "h", text: "4 · Opioids" },
    { type: "list", items: [
      "**Morphine, fentanyl (1–2 mcg/kg at induction), pethidine, remifentanil.**",
      "Side effects: **respiratory depression**, sedation, nausea and vomiting, pruritus, constipation, urinary retention.",
      "**Naloxone** reverses opioids; it is short-acting, so the patient can become sedated again — keep observing.",
      "Avoid **pethidine with MAOIs** (dangerous excitatory reaction); pethidine is also used for post-operative shivering.",
    ] },

    { type: "h", text: "Test yourself" },
    { type: "qa", items: [
      ["Why is ketamine useful in a shocked patient?", "It stimulates the sympathetic system, maintaining blood pressure and heart rate, and preserves airway reflexes."],
      ["Define MAC.", "The minimum alveolar concentration of an inhalational agent that prevents movement to a surgical incision in 50% of patients."],
      ["List five side effects of suxamethonium.", "Fasciculations/myalgia, hyperkalaemia, bradycardia, raised intraocular/intracranial/intragastric pressure, malignant hyperthermia trigger, prolonged block in pseudocholinesterase deficiency."],
      ["Why is glycopyrrolate given with neostigmine?", "To block the muscarinic effects of the increased acetylcholine (bradycardia, secretions, bronchospasm)."],
      ["Why must you give 100% oxygen at the end of an anaesthetic with nitrous oxide?", "To prevent diffusion hypoxia, as N₂O floods into the alveoli and dilutes oxygen."],
    ] },
  ],
};

export const NAP413_431_LESSON = {
  id: "anaes-nap413-431-pharmacology-emergencies",
  title: "NAP 413 & 431: Pharmacology principles, local anaesthetics and emergency drugs",
  summary: "Pharmacokinetics and pharmacodynamics, drug calculations, local anaesthetic doses and toxicity, malignant hyperthermia, emergency drugs, reversal agents and important interactions.",
  minutes: 16,
  blocks: [
    { type: "p", text: "Drug errors are among the commonest causes of harm in theatre. This lesson covers the principles, the calculations and the drugs you reach for in an emergency." },
    { type: "key", items: [["1%", "10 mg/ml"], ["1:1,000", "1 mg/ml"], ["Lidocaine max", "3 mg/kg (7 with adrenaline)"], ["Bupivacaine max", "2 mg/kg"], ["Lipid 20%", "1.5 ml/kg bolus"]] },

    { type: "h", text: "1 · Principles (NAP 413)" },
    { type: "explain", line: "Pharmacokinetics is what the body does to the drug (absorption, distribution, metabolism, excretion); pharmacodynamics is what the drug does to the body.", simple: "Kinetics = the drug's journey; dynamics = the drug's effect." },
    { type: "list", items: [
      "IV bioavailability = 100%; oral drugs lose some to **first-pass** metabolism in the liver.",
      "About **5 half-lives** to reach steady state, and about 5 to clear a drug.",
      "**Agonist** activates a receptor; **antagonist** blocks it (naloxone); **partial agonist** gives a smaller effect.",
      "**Narrow therapeutic index** (monitor): digoxin, gentamicin, lithium, phenytoin, theophylline, warfarin.",
      "**Enzyme inducers** (rifampicin, phenytoin, carbamazepine, chronic alcohol) reduce drug effect; **inhibitors** (erythromycin, fluconazole, cimetidine, ciprofloxacin) increase it.",
    ] },
    { type: "table", head: ["Calculation", "Rule", "Example"], rows: [
      ["Volume to give", "Dose ÷ concentration", "50 mg of 10 mg/ml = 5 ml"],
      ["Percentage", "1% = 10 mg/ml", "Lidocaine 2% = 20 mg/ml"],
      ["Adrenaline ratio", "1:1,000 = 1 mg/ml; 1:10,000 = 0.1 mg/ml", "1 mg arrest dose = 10 ml of 1:10,000"],
      ["Infusion (ml/h)", "mcg/kg/min × kg × 60 ÷ mcg/ml", "Use the Infusion calculator to check"],
      ["Weight", "lb ÷ 2.2 = kg", "A dose worked out in pounds is more than double"],
    ] },

    { type: "h", text: "2 · Local anaesthetics" },
    { type: "explain", line: "Maximum doses: lidocaine about 3 mg/kg plain and 7 mg/kg with adrenaline; bupivacaine 2 mg/kg.", simple: "Adrenaline narrows vessels so the drug is absorbed more slowly — more can be used safely.", nurse: "Calculate the maximum dose for the patient's weight before the block, aspirate before injecting, inject slowly. **Never use bupivacaine for IV regional (Bier's) block** — it is cardiotoxic." },
    { type: "steps", items: [
      "**Early signs of toxicity:** circumoral tingling, tinnitus, metallic taste, light-headedness.",
      "**Later:** agitation, seizures, loss of consciousness.",
      "**Cardiac:** bradycardia, arrhythmias, cardiac arrest.",
      "**Management:** stop injecting, call for help, ABC with 100% O₂, treat seizures (benzodiazepine), **20% lipid emulsion 1.5 ml/kg bolus** then infusion; prolonged CPR may be needed.",
    ] },

    { type: "h", text: "3 · Malignant hyperthermia" },
    { type: "explain", line: "Malignant hyperthermia is an inherited muscle reaction triggered by volatile agents and suxamethonium.", simple: "The muscles burn energy uncontrollably: the **first sign is a rising end-tidal CO₂**, then tachycardia, masseter spasm, rigidity; high temperature comes **late**.", nurse: "Stop triggers, 100% O₂ at high flow, call for help, **dantrolene 2.5 mg/kg IV** (repeat), cool the patient, treat hyperkalaemia and arrhythmias, monitor urine (myoglobin)." },

    { type: "h", text: "4 · Emergency drugs and reversal (NAP 431)" },
    { type: "table", head: ["Drug", "Use", "Dose / note"], rows: [
      ["Atropine", "Bradycardia", "0.5 mg IV, repeat to max 3 mg"],
      ["Ephedrine", "Hypotension (e.g. after spinal)", "3–6 mg boluses; raises HR and BP"],
      ["Phenylephrine", "Hypotension", "50–100 mcg; pure α — may slow the heart"],
      ["Adrenaline", "Cardiac arrest, anaphylaxis", "1 mg IV in arrest; 0.5 mg IM in anaphylaxis"],
      ["Calcium gluconate 10%", "Hyperkalaemia, magnesium toxicity", "10 ml IV slowly"],
      ["Insulin + dextrose", "Hyperkalaemia", "Drives K⁺ into cells"],
    ] },
    { type: "table", head: ["Reversal agent", "Reverses"], rows: [
      ["Naloxone", "Opioids"],
      ["Flumazenil", "Benzodiazepines (may cause seizures)"],
      ["Sugammadex", "Rocuronium, vecuronium"],
      ["Neostigmine + glycopyrrolate", "Non-depolarising block"],
      ["Protamine", "Heparin (1 mg per 100 units)"],
      ["Vitamin K / prothrombin complex", "Warfarin"],
      ["Dantrolene", "Malignant hyperthermia"],
      ["Lipid emulsion", "Local anaesthetic toxicity"],
    ] },
    { type: "list", items: [
      "**Interactions:** aminoglycosides, magnesium and volatile agents prolong neuromuscular block; pethidine + MAOIs → excitatory reaction.",
      "**Digoxin toxicity:** nausea, yellow–green vision, bradycardia and arrhythmias; worse with low potassium.",
      "**Antiemetics:** ondansetron, dexamethasone 4–8 mg (best at induction), metoclopramide (avoid in bowel obstruction), cyclizine.",
      "**Anticoagulants and neuraxial blocks:** stop prophylactic LMWH ≥ 12 h and treatment-dose ≥ 24 h before.",
    ] },

    { type: "h", text: "Test yourself" },
    { type: "qa", items: [
      ["How many mg of lidocaine are in 10 ml of a 2% solution?", "2% = 20 mg/ml, so 10 ml = 200 mg."],
      ["What is the maximum dose of plain lidocaine for a 60 kg patient?", "About 3 mg/kg × 60 = 180 mg."],
      ["List the signs and treatment of local anaesthetic toxicity.", "Circumoral tingling, tinnitus, metallic taste, agitation, seizures, arrhythmias and arrest; stop injection, ABC with oxygen, treat seizures, give 20% lipid emulsion 1.5 ml/kg and start CPR if needed."],
      ["What is the earliest sign of malignant hyperthermia and its specific treatment?", "A rising end-tidal CO₂; dantrolene 2.5 mg/kg IV."],
      ["Match the reversal agent: rocuronium, heparin, midazolam.", "Sugammadex; protamine; flumazenil."],
    ] },
  ],
};

export const NAP422_LESSON = {
  id: "anaes-nap422-chempath-haematology",
  title: "NAP 422: Chemical pathology and haematology for anaesthesia",
  summary: "Normal values, potassium and sodium problems, ABG basics, blood groups and compatibility, clotting tests and reversal, sickle cell disease and massive transfusion.",
  minutes: 13,
  blocks: [
    { type: "p", text: "Laboratory results decide whether surgery goes ahead and how safe the anaesthetic is. Learn the normal ranges and what to do when they are abnormal." },
    { type: "table", head: ["Test", "Normal"], rows: [
      ["Sodium", "135–145 mmol/L"], ["Potassium", "3.5–5.0 mmol/L"], ["Total calcium", "2.2–2.6 mmol/L"],
      ["Fasting glucose", "3.9–5.5 mmol/L"], ["Urea", "2.5–7.8 mmol/L"], ["Creatinine", "≈ 60–110 µmol/L"],
      ["Haemoglobin", "Men 13–17; women 12–15 g/dl"], ["Platelets", "150–400 × 10⁹/L"], ["White cells", "4–11 × 10⁹/L"],
      ["ABG", "pH 7.35–7.45; PaCO₂ 4.7–6.0 kPa; HCO₃⁻ 22–26; BE −2 to +2; PaO₂ 10–13 kPa on air"],
    ] },

    { type: "h", text: "1 · Potassium and sodium" },
    { type: "explain", line: "Hyperkalaemia ECG: peaked T waves → flat P waves → wide QRS → sine wave.", simple: "High potassium can stop the heart. **Suxamethonium raises potassium** further.", nurse: "Treat: calcium gluconate (protects the heart), insulin + dextrose and salbutamol (move K⁺ into cells), then remove K⁺ (diuretics, dialysis)." },
    { type: "explain", line: "Hypokalaemia causes flat T waves and U waves, worsens digoxin toxicity and prolongs non-depolarising block.", simple: "Low potassium makes the heart irritable and relaxants last longer.", nurse: "Never give potassium as an IV bolus; follow the infusion rate limits." },
    { type: "warn", text: "Correct chronic low sodium **slowly** (no more than 8–10 mmol/L in 24 hours) to avoid osmotic demyelination." },

    { type: "h", text: "2 · Blood groups and transfusion" },
    { type: "list", items: [
      "**Group O** = universal red-cell donor; **AB** = universal plasma donor and universal red-cell recipient.",
      "Give **Rh-negative** blood to Rh-negative girls and women of childbearing age.",
      "**Serum** = plasma without clotting factors (fibrinogen).",
      "Check every unit at the bedside with two staff (see the transfusion lesson).",
    ] },

    { type: "h", text: "3 · Clotting" },
    { type: "table", head: ["Test", "Measures", "Prolonged by"], rows: [
      ["PT / INR", "Extrinsic pathway", "Warfarin, liver disease, vitamin K deficiency"],
      ["APTT", "Intrinsic pathway", "Heparin, haemophilia"],
      ["Platelets", "Number", "Low in DIC, massive transfusion"],
    ] },
    { type: "list", items: [
      "**Warfarin reversal:** vitamin K + prothrombin complex concentrate (or FFP).",
      "**Heparin reversal:** protamine, 1 mg per 100 units.",
      "**Massive transfusion:** hypothermia, low calcium (citrate), high potassium, dilutional coagulopathy, acidosis — warm blood, give calcium, check clotting.",
    ] },

    { type: "h", text: "4 · Sickle cell disease" },
    { type: "explain", line: "Avoid hypoxia, dehydration, hypothermia, acidosis and stasis (prolonged tourniquets) in sickle cell patients.", simple: "Each of these makes the red cells sickle and block small vessels, causing a crisis.", nurse: "Preoxygenate, keep warm, give IV fluids during fasting, good analgesia, avoid tourniquets where possible, high SpO₂ in recovery." },

    { type: "h", text: "Test yourself" },
    { type: "qa", items: [
      ["Describe the ECG changes of hyperkalaemia.", "Peaked T waves, flattened or absent P waves, widened QRS, progressing to a sine-wave pattern and arrest."],
      ["Which blood group is the universal red-cell donor and which is the universal plasma donor?", "O is the universal red-cell donor; AB is the universal plasma donor."],
      ["How is heparin reversed?", "With protamine sulphate, 1 mg for every 100 units of heparin."],
      ["List five complications of massive transfusion.", "Hypothermia, hypocalcaemia, hyperkalaemia, dilutional coagulopathy and thrombocytopenia, acidosis."],
      ["What factors precipitate sickling during anaesthesia?", "Hypoxia, dehydration, hypothermia, acidosis and circulatory stasis."],
    ] },
  ],
};

export const NAP423_LESSON = {
  id: "anaes-nap423-general-anaesthesia-1",
  title: "NAP 423: General anaesthesia I — induction, airway and RSI",
  summary: "The triad and stages of anaesthesia, preoxygenation, airway assessment, rapid sequence induction, laryngospasm, aspiration and safe emergence and extubation.",
  minutes: 16,
  blocks: [
    { type: "p", text: "General anaesthesia means making the patient unconscious, pain-free and still — and handing them back safely. The riskiest moments are **induction** and **emergence**." },
    { type: "key", items: [["Triad", "hypnosis, analgesia, relaxation"], ["Preoxygenate", "3 min / ETO₂ > 90%"], ["Cricoid force", "10 N → 30 N"], ["Aspiration risk", "pH < 2.5, > 25 ml"]] },

    { type: "h", text: "1 · Triad and stages" },
    { type: "table", head: ["Guedel stage", "What happens"], rows: [
      ["1 Analgesia", "Conscious, pain reduced"],
      ["2 Excitement", "Unconscious but irregular breathing, movement, risk of laryngospasm and vomiting — pass through quickly"],
      ["3 Surgical anaesthesia", "Regular breathing, eyes central, surgery possible (4 planes)"],
      ["4 Medullary paralysis", "Overdose: breathing and circulation fail"],
    ] },

    { type: "h", text: "2 · Before induction" },
    { type: "explain", line: "Preoxygenate with 100% oxygen for 3 minutes, or until end-tidal oxygen is over 90%.", simple: "This replaces nitrogen in the lungs with oxygen, filling the FRC — giving minutes, not seconds, of safe time if intubation is slow.", nurse: "Use a tight-fitting mask; sit obese patients head-up." },
    { type: "list", items: [
      "**Airway assessment:** Mallampati I–IV, thyromental distance (< 6 cm = difficult), mouth opening, neck movement, jaw protrusion (**LEMON**: Look, Evaluate 3-3-2, Mallampati, Obstruction, Neck).",
      "**Cormack–Lehane** grades 1–4 describe the view at laryngoscopy (3–4 = difficult).",
      "Prepare **plan B**: bougie, LMA, smaller tubes, suction, help.",
    ] },

    { type: "h", text: "3 · Rapid sequence induction (RSI)" },
    { type: "explain", line: "RSI is used for patients with a full stomach: emergencies, bowel obstruction, trauma, pregnancy and diabetic gastroparesis.", simple: "The aim is to get a cuffed tube into the trachea **as fast as possible**, before stomach contents can reach the lungs." },
    { type: "steps", items: [
      "Check equipment, suction on and under the pillow, tilting trolley, IV access.",
      "Aspirate the NG tube if present.",
      "Preoxygenate.",
      "**Cricoid pressure** by a trained assistant: 10 N while awake, 30 N once unconscious.",
      "Induction agent + rapid-onset relaxant (suxamethonium or rocuronium 1.2 mg/kg).",
      "Intubate with a cuffed tube, inflate the cuff.",
      "**Confirm with capnography**, then release cricoid on the anaesthetist's instruction.",
    ] },
    { type: "warn", text: "If the patient actively vomits during cricoid pressure, release it (risk of oesophageal rupture), tilt head-down and suction." },

    { type: "h", text: "4 · Airway problems" },
    { type: "explain", line: "Laryngospasm is reflex closure of the vocal cords, often in light anaesthesia when the airway is stimulated.", simple: "Signs: stridor or complete silence with chest effort and falling SpO₂.", nurse: "Stop the stimulus, 100% O₂ with CPAP (tight mask), jaw thrust, deepen anaesthesia (propofol); small dose of suxamethonium if it does not break." },
    { type: "explain", line: "Aspiration (Mendelson's syndrome) risk rises with gastric pH below 2.5 and volume over 25 ml.", simple: "Acid in the lungs causes a chemical pneumonitis.", nurse: "Prevention: fasting, antacid (sodium citrate), H₂ blocker/PPI, metoclopramide and RSI." },

    { type: "h", text: "5 · Maintenance and emergence" },
    { type: "list", items: [
      "Keep the patient **warm** — post-operative shivering greatly increases oxygen consumption.",
      "Extubate **awake** (or deliberately deep) after suctioning, on 100% O₂; recover in the lateral position if at risk.",
      "Watch for airway obstruction, laryngospasm and residual block after extubation.",
    ] },

    { type: "h", text: "Test yourself" },
    { type: "qa", items: [
      ["What is the triad of anaesthesia?", "Hypnosis (unconsciousness), analgesia and muscle relaxation."],
      ["Why is preoxygenation performed?", "To replace nitrogen in the FRC with oxygen, increasing the safe apnoea time before desaturation."],
      ["List the indications for rapid sequence induction.", "Full stomach: emergency surgery, bowel obstruction, trauma, pregnancy, diabetic gastroparesis, recent food intake."],
      ["Describe the steps of RSI.", "Prepare equipment and suction, preoxygenate, cricoid pressure 10 N then 30 N, induction agent and rapid relaxant, intubate with cuffed tube, confirm with capnography, release cricoid."],
      ["How is laryngospasm managed?", "Remove the stimulus, 100% oxygen with CPAP and jaw thrust, deepen anaesthesia with propofol, and give a small dose of suxamethonium if it persists."],
    ] },
  ],
};

export const NAP432_LESSON = {
  id: "anaes-nap432-general-anaesthesia-2",
  title: "NAP 432: General anaesthesia II — difficult airway, regional blocks and critical incidents",
  summary: "The DAS difficult airway plan and CICO, spinal vs epidural, contraindications and high spinal, recovery-room risks and the common critical incidents in theatre.",
  minutes: 15,
  blocks: [
    { type: "p", text: "This course builds on NAP 423: what to do when the airway is difficult, how regional anaesthesia works, and how to recognise and manage emergencies in theatre." },

    { type: "h", text: "1 · Difficult airway (DAS plan)" },
    { type: "steps", items: [
      "**Plan A:** face-mask ventilation and tracheal intubation (limited attempts).",
      "**Plan B:** supraglottic airway (LMA) to oxygenate.",
      "**Plan C:** face-mask oxygenation; consider waking the patient.",
      "**Plan D — CICO (can't intubate, can't oxygenate):** front-of-neck access — scalpel cricothyroidotomy.",
    ] },
    { type: "tip", text: "**Oxygenation, not intubation, is the priority.** Call for help early and say \"this is a CICO situation\" out loud." },

    { type: "h", text: "2 · Regional anaesthesia" },
    { type: "table", head: ["", "Spinal (subarachnoid)", "Epidural"], rows: [
      ["Where", "Into CSF, below L2", "Epidural space, any level"],
      ["Dose", "Small", "Large volume"],
      ["Onset", "Fast, dense block", "Slower"],
      ["Catheter", "Usually single shot", "Catheter for top-ups and analgesia"],
    ] },
    { type: "list", items: [
      "**Contraindications:** patient refusal, infection at the site, coagulopathy/anticoagulation, raised ICP, severe hypovolaemia.",
      "**Hypotension** (sympathetic block) is common — fluids and vasopressors (phenylephrine, ephedrine).",
      "**Post-dural puncture headache:** worse sitting, better lying; fluids, analgesia, caffeine, epidural blood patch.",
    ] },
    { type: "explain", line: "High or total spinal: severe hypotension, bradycardia, difficulty breathing, arm weakness, loss of consciousness.", simple: "The local anaesthetic has spread too high and is blocking the nerves to the breathing muscles and the heart.", nurse: "Call for help, support airway and ventilate, vasopressors and atropine, fluids, left uterine displacement in pregnancy." },

    { type: "h", text: "3 · Recovery room risks" },
    { type: "list", items: [
      "**Airway obstruction** by the tongue — the most common problem: jaw thrust, airway adjunct, lateral position.",
      "Hypoxia, hypotension, PONV, pain, hypothermia, shivering.",
      "**Aspiration risk** is highest in drowsy patients with a full stomach.",
      "Discharge when reflexes are back, vital signs stable, pain and nausea controlled, warm, Aldrete ≥ 9.",
    ] },

    { type: "h", text: "4 · Critical incidents" },
    { type: "table", head: ["Incident", "Clues", "First actions"], rows: [
      ["Hypoxia", "Falling SpO₂", "100% O₂, check tube (DOPE: Displacement, Obstruction, Pneumothorax, Equipment)"],
      ["High airway pressure", "Rising peak pressure", "Kink, secretions, bronchospasm, endobronchial tube, light anaesthesia"],
      ["Anaphylaxis", "Hypotension, bronchospasm, rash", "Stop trigger, 100% O₂, adrenaline, fluids"],
      ["Malignant hyperthermia", "Rising ETCO₂, tachycardia, rigidity", "Stop volatile, dantrolene"],
      ["Awareness", "Tachycardia, sweating, tears under relaxants", "Check delivery of agent; higher risk with TIVA, obstetric GA, cardiac surgery"],
    ] },
    { type: "list", items: [
      "**Ketamine** was traditionally avoided in head injury because of concern about raised ICP.",
      "**Sickle cell** patients: avoid hypoxia, hypothermia, dehydration and acidosis.",
      "**Dexamethasone** for PONV is best given at induction.",
    ] },

    { type: "h", text: "Test yourself" },
    { type: "qa", items: [
      ["Outline the DAS difficult airway plans.", "A: face mask and intubation; B: supraglottic airway; C: face-mask oxygenation and consider waking; D: CICO — front-of-neck access by scalpel cricothyroidotomy."],
      ["Differentiate spinal from epidural anaesthesia.", "Spinal: small dose into CSF below L2, fast dense block, single shot. Epidural: larger volume into the epidural space, slower onset, catheter allows continuous use."],
      ["List the contraindications to central neuraxial block.", "Patient refusal, local infection, coagulopathy or anticoagulation, raised ICP, severe hypovolaemia."],
      ["What is the most common cause of airway obstruction in PACU and how is it managed?", "The tongue falling back; jaw thrust/chin lift, oropharyngeal or nasopharyngeal airway, lateral position and oxygen."],
      ["Name four critical incidents in theatre.", "Hypoxia, high airway pressure/bronchospasm, anaphylaxis, malignant hyperthermia, awareness, cardiac arrest."],
    ] },
  ],
};

export const NAP425_LESSON = {
  id: "anaes-nap425-obstetric-paediatric",
  title: "NAP 425: Special surgery I — obstetric, paediatric and emergency anaesthesia",
  summary: "Changes of pregnancy, anaesthesia for caesarean section, post-dural puncture headache, eclampsia and magnesium, PPH and uterotonics, children's anatomy and doses, and the full-stomach emergency.",
  minutes: 16,
  blocks: [
    { type: "p", text: "Pregnant women and children are not just \"small\" or \"different\" adults: their anatomy and physiology change how we anaesthetise them." },
    { type: "key", items: [["Left tilt", "from ≈ 20 weeks"], ["Spinal for CS", "block to T4"], ["MgSO₄", "4 g IV, then 1 g/h"], ["PPH", "≥ 500 ml"], ["Child weight", "2 × (age + 4) kg"]] },

    { type: "h", text: "1 · Pregnancy" },
    { type: "list", items: [
      "**Aortocaval compression** from about 20 weeks → hypotension lying flat → **left uterine displacement / 15° left tilt**.",
      "**Full stomach** and acid reflux → aspiration risk → RSI for GA.",
      "**Difficult airway:** oedema, large breasts, weight gain.",
      "**Small FRC and high O₂ consumption** → rapid desaturation.",
    ] },
    { type: "explain", line: "For caesarean section, spinal anaesthesia is preferred; the block must reach T4.", simple: "Spinal avoids the airway risks of GA and the mother can be awake for the birth.", nurse: "Treat spinal hypotension with phenylephrine and fluids; give oxygen; keep left tilt; monitor the baby's delivery time and the mother's comfort." },

    { type: "h", text: "2 · Eclampsia and haemorrhage" },
    { type: "explain", line: "Magnesium sulphate 4 g IV over 5–15 minutes, then 1 g/hour, prevents and treats eclamptic fits.", simple: "Too much magnesium first removes the knee jerk, then slows breathing.", nurse: "Check patellar reflexes, respiratory rate and urine output hourly. Toxicity → stop and give **calcium gluconate 10% 10 ml**. Magnesium **prolongs non-depolarising block**." },
    { type: "table", head: ["Uterotonic", "Avoid in"], rows: [
      ["Oxytocin", "— (first line)"],
      ["Ergometrine", "Hypertension, pre-eclampsia"],
      ["Carboprost", "Asthma"],
      ["Misoprostol", "—"],
    ] },
    { type: "tip", text: "Primary PPH is ≥ 500 ml after vaginal delivery. Give **tranexamic acid within 3 hours** and resuscitate with fluids and blood." },

    { type: "h", text: "3 · Children" },
    { type: "list", items: [
      "Large head and tongue, floppy epiglottis, high anterior larynx; neonates are **nose breathers**.",
      "High oxygen consumption → desaturate fast; lose heat quickly → warm theatre, cover the head.",
      "Weight (1–5 years) ≈ **2 × (age + 4) kg**; maintenance fluids 4-2-1 ml/kg/h; fasting as for adults.",
      "Inhalational induction with **sevoflurane** is common; uncuffed tube age/4 + 4, cuffed age/4 + 3.5.",
    ] },

    { type: "h", text: "4 · Emergencies" },
    { type: "list", items: [
      "**Emergency laparotomy** = full stomach: aspirate the NG tube, then RSI.",
      "**Severe childhood asthma** not responding to salbutamol: magnesium, aminophylline, ventilation if needed.",
      "**Suspected meningitis:** antibiotics first — do not delay for lumbar puncture.",
    ] },

    { type: "h", text: "Test yourself" },
    { type: "qa", items: [
      ["Why is a pregnant woman at term placed in left lateral tilt?", "To relieve aortocaval compression by the uterus, which reduces venous return and causes hypotension."],
      ["Why is spinal preferred to general anaesthesia for caesarean section?", "It avoids the risks of difficult intubation and aspiration, and the mother stays awake; less drug reaches the baby."],
      ["Describe magnesium sulphate monitoring and its antidote.", "Patellar reflexes, respiratory rate and urine output; loss of reflexes is the first sign of toxicity; antidote is calcium gluconate 10% 10 ml."],
      ["Which uterotonics are avoided in hypertension and in asthma?", "Ergometrine in hypertension/pre-eclampsia; carboprost in asthma."],
      ["List three anatomical airway differences in children.", "Large head and tongue, floppy epiglottis, high anterior larynx; neonates are obligate nasal breathers."],
    ] },
  ],
};

export const NAP433_LESSON = {
  id: "anaes-nap433-special-surgery-2",
  title: "NAP 433: Special surgery II — maxillofacial, ENT, neuro, eye, laparoscopic and orthopaedic",
  summary: "The shared airway and throat packs, jaw wiring, basal skull fracture, bleeding tonsil, neuroanaesthesia and raised ICP, the oculocardiac reflex, laparoscopy and orthopaedic risks.",
  minutes: 14,
  blocks: [
    { type: "p", text: "Each surgical specialty brings its own anaesthetic problems. The common theme: **plan the airway**, know the specific risks, and be ready for them." },

    { type: "h", text: "1 · Maxillofacial and ENT" },
    { type: "explain", line: "Maxillofacial and ENT surgery share the airway with the surgeon.", simple: "The surgeon works where the tube is, so the tube can kink or be pulled out, and blood can soil the airway.", nurse: "Secure the tube well, use a **throat pack** (count it in and out, record it), suction ready, plan extubation." },
    { type: "list", items: [
      "After **intermaxillary (jaw) wiring**, wire cutters must stay at the bedside in recovery and on the ward.",
      "Avoid nasal tubes in suspected **basal skull fracture**: CSF rhinorrhoea, raccoon eyes, **Battle's sign** (bruising behind the ear).",
      "**Bleeding after tonsillectomy:** hypovolaemia + stomach full of blood → resuscitate, RSI by an experienced anaesthetist, two suckers ready.",
      "Children's **dental** anaesthesia often uses inhalational induction with sevoflurane.",
    ] },

    { type: "h", text: "2 · Neuroanaesthesia" },
    { type: "list", items: [
      "Prevent raised ICP: **head up 30°**, avoid coughing and straining, keep **PaCO₂ normal-low (≈ 4.5–5 kPa)**, normal BP, avoid hyperthermia and hyperglycaemia, no tight neck ties.",
      "**Sitting position** risks venous air embolism.",
      "**Subdural haematoma** = torn bridging veins; **extradural** = middle meningeal artery (lucid interval).",
    ] },

    { type: "h", text: "3 · Eye surgery" },
    { type: "explain", line: "The oculocardiac reflex: traction on the eye muscles causes bradycardia.", simple: "Pulling on the eye can slow the heart sharply, even to arrest.", nurse: "Tell the surgeon to stop traction, give atropine if it persists. **Suxamethonium raises intraocular pressure** — caution in open eye injury." },

    { type: "h", text: "4 · Laparoscopy" },
    { type: "list", items: [
      "CO₂ pneumoperitoneum raises abdominal pressure → reduced venous return and splinted diaphragm.",
      "CO₂ absorption → **hypercarbia** (raise ventilation).",
      "Rare but serious: **gas embolism**; afterwards **shoulder-tip pain**.",
    ] },

    { type: "h", text: "5 · Orthopaedics" },
    { type: "list", items: [
      "Record **tourniquet** time and keep it under about 2 hours.",
      "**Fat embolism** after long-bone fractures: hypoxia, confusion, petechial rash.",
      "**Bone cement implantation syndrome:** hypoxia, hypotension, arrhythmia when cement is inserted — warn and watch.",
    ] },

    { type: "h", text: "Test yourself" },
    { type: "qa", items: [
      ["What must be kept at the bedside after intermaxillary fixation and why?", "Wire cutters, to release the jaw immediately if the patient vomits or the airway is obstructed."],
      ["Why are nasal tubes avoided in basal skull fracture?", "A nasal tube can pass through the fracture into the cranial cavity; signs include CSF rhinorrhoea, raccoon eyes and Battle's sign."],
      ["List measures to prevent raised ICP during neurosurgery.", "Head up 30°, avoid coughing and straining, normal-low PaCO₂, maintain BP, avoid hyperthermia and hyperglycaemia, avoid neck venous obstruction."],
      ["What is the oculocardiac reflex and its management?", "Bradycardia from traction on the extraocular muscles; stop traction and give atropine."],
      ["What are the effects of a CO₂ pneumoperitoneum?", "Raised intra-abdominal pressure, reduced venous return, splinted diaphragm, hypercarbia, risk of gas embolism and shoulder-tip pain."],
    ] },
  ],
};

export const ANAES_COURSE_LESSONS = [
  NAP410_430_LESSON, NAP411_LESSON, NAP412_LESSON, NAP413_431_LESSON, NAP414_LESSON,
  NAP421_LESSON, NAP422_LESSON, NAP423_LESSON, NAP432_LESSON, NAP425_LESSON, NAP433_LESSON,
];
