// Blood volume and central venous pressure, and fluids in different clinical conditions,
// explained from the JUTH anaesthesia lectures (Dr S. Nuhu).
export const CVP_LESSON = {
  id: "blood-volume-cvp-lecture-explained",
  title: "Blood volume and central venous pressure (CVP) explained",
  summary: "Total blood volume and distribution, CVP definition and waveform, indications for a central line, catheters and Seldinger technique, levelling and zeroing at the phlebostatic axis, manometer and transducer measurement, normal values, causes of high and low CVP, complications, interpretation and two lecture cases.",
  minutes: 18,
  blocks: [
    { type: "p", text: "Each line from the lecture is followed by **what it means in simple words** and **what the nurse does**. Measuring CVP correctly is a common OSCE station." },
    { type: "key", items: [["Blood volume (adult male)", "70 ml/kg"], ["Female / child / neonate", "65 / 80 / 90 ml/kg"], ["CVP (transducer)", "2 – 8 mmHg"], ["CVP (manometer, mid-axillary)", "0 – 8 cmH₂O"], ["Zero point", "4th ICS, mid-axillary line"]] },

    { type: "h", text: "1 · Blood volume" },
    { type: "explain", line: "Total blood volume = plasma volume × 100 ÷ (100 − haematocrit). Adults: male 70 ml/kg, female 65 ml/kg; children 80 ml/kg; neonates 90 ml/kg.", simple: "Example: a 70 kg man has about 70 × 70 = **4.9 litres** of blood. A 3 kg newborn has only about 270 ml, so even small losses matter." },
    { type: "explain", line: "Distribution: veins 60–70%, arteries 15%, heart 10%, capillaries 5%.", simple: "Most blood sits in the veins (capacitance vessels). CVP tells us how full this venous reservoir is as blood returns to the heart." },

    { type: "h", text: "2 · What CVP is" },
    { type: "explain", line: "CVP is the pressure of blood in the thoracic vena cava at the entrance to the right atrium. It reflects the amount of blood returning to the heart (and right heart function). The jugular venous pressure gives a clinical estimate but is unreliable.", simple: "CVP is a rough guide to the **filling** of the right side of the heart: low = probably empty tank; high = overfilled or failing pump." },
    { type: "image", src: "/learning/cvp-waveform-ecg.jpg", caption: "CVP waveform against the ECG (from the lecture): a wave (atrial contraction), c wave (tricuspid valve bulging), x descent, v wave (atrial filling), y descent (tricuspid opens)." },
    { type: "explain", line: "Indications for a central line: diagnostic (CVP, right heart function, cardiac output indicator), monitoring and guiding fluid therapy, giving hypertonic solutions (TPN) and vasoactive/inotropic drugs, venous access when no peripheral veins, access for a pulmonary artery catheter.", simple: "A central line is a large, secure drip in a big vein near the heart: for measuring, for strong drugs, and for access." },

    { type: "h", text: "3 · Inserting the line" },
    { type: "explain", line: "Catheters: 20 cm for subclavian and internal jugular; 60 cm for femoral and basilic. Methods: catheter over needle, or catheter over guidewire (Seldinger, preferred): small needle into the vein, J-tip guidewire through it, needle out, catheter over the wire.", simple: "The J-shaped wire tip slides past valves without piercing the vein.", nurse: "Watch the ECG during insertion: **a wire pushed too far causes arrhythmias**; tell the doctor immediately." },
    { type: "explain", line: "Equipment: tilting bed, sterile pack and antiseptic, 5 ml lignocaine 1%, correct catheter, syringes and needles, saline to prime and flush, suture (e.g. 2/0 silk). The internal jugular vein is the most commonly used; ultrasound guidance is recommended.", simple: "Head-down tilt fills the neck veins (easier to find) and reduces the risk of **air embolism**." },
    { type: "image", src: "/learning/cvp-internal-jugular.jpg", caption: "Cannulating the internal jugular vein (from the lecture): needle aimed towards the nipple on the same side, lateral to the carotid pulse." },
    { type: "image", src: "/learning/cvp-subclavian-anatomy.jpg", caption: "Subclavian vein anatomy (from the lecture): note the dome of the pleura and the subclavian artery close by, which explain pneumothorax and arterial puncture." },
    { type: "explain", line: "Before use: fluid runs in freely and blood flows back when the bag is lowered; chest X-ray (ideally erect) to check the tip and exclude pneumo-, hydro- or haemothorax (a repeat at 3–4 h may be needed). The tip should lie in the SVC just above the right atrium.", simple: "A line in the wrong place can cause arrhythmias, or the drugs can leak into the chest.", nurse: "Nurse the patient where the line can be supervised; follow written instructions on what the line is for and whom to call with problems." },

    { type: "h", text: "4 · Measuring CVP" },
    { type: "explain", line: "Levelling: align the transducer (or manometer zero) with the catheter tip at the phlebostatic axis: 4th intercostal space, mid-axillary line (level of the atria). Re-level after the patient, bed or transducer moves. Zeroing: open to air and set the reading to zero before readings.", simple: "If the transducer is **too low**, the CVP reads falsely **high**; if **too high**, falsely **low**. Every centimetre counts." },
    { type: "image", src: "/learning/cvp-axillary-lines.jpg", caption: "Anterior, mid- and posterior axillary lines (from the lecture). The phlebostatic axis is the mid-axillary line at the 4th intercostal space." },
    { type: "image", src: "/learning/cvp-manometer.jpg", caption: "Water manometer system (from the lecture): reservoir bag, three-way tap, manometer and patient line." },
    { type: "steps", items: [
      "Explain to the patient; lie supine (or the same position every time); no lateral positioning.",
      "Prime the manometer system with fluid from the reservoir (saline or dextrose).",
      "Align the manometer zero with the right atrium (spirit level at 4th ICS, mid-axillary line); mark the skin for consistency.",
      "Turn the three-way tap: bag → manometer, filling it above the expected level.",
      "Turn the tap: manometer → patient. The fluid falls, then swings gently with breathing.",
      "Read at the **end of expiration**; record in cmH₂O, position and reference point; turn the tap back to bag → patient.",
    ] },
    { type: "image", src: "/learning/cvp-transducer-setup.jpg", caption: "Electronic transducer system (from the lecture): pressure bag at 300 mmHg, transducer at the phlebostatic axis, reading in mmHg on the monitor." },
    { type: "tip", text: "**Units:** manometer readings are in **cmH₂O**, transducer readings in **mmHg**. 1 mmHg ≈ 1.36 cmH₂O. Readings from the sternal angle are about 5–10 cm lower than from the mid-axillary line." },

    { type: "h", text: "5 · Interpreting CVP" },
    { type: "table", head: ["High CVP", "Low CVP"], rows: [
      ["Over-hydration (too much fluid)", "Hypovolaemia: haemorrhage, dehydration, fluid shift"],
      ["Right heart failure, pulmonary stenosis", "Vasodilatation (sepsis, drugs)"],
      ["Positive pressure ventilation, PEEP, straining, coughing", "Negative pressure breathing (retractions)"],
      ["Tension pneumothorax, cardiac tamponade, pleural effusion", ""],
    ] },
    { type: "table", head: ["CVP", "Other features", "Think of", "Treatment (lecture)"], rows: [
      ["Low", "Fast pulse, BP normal or low, low urine, poor capillary refill", "Hypovolaemia", "Fluid challenges (250–500 ml rapidly) until CVP rises and stays up; if CVP rises but BP/urine do not improve, consider inotropes"],
      ["Low, normal or high", "Fast pulse, fever, signs of infection, vasodilatation or constriction", "Sepsis", "Restore circulating volume; consider inotropes or vasoconstrictors"],
    ] },
    { type: "explain", line: "Case 1: a 20-year-old with a large post-partum bleed stayed hypotensive despite large IV volumes. CVP line: pulse 130, BP 90/70, CVP +1 cmH₂O. More fluid brought the pulse down and BP and CVP up.", simple: "A **low CVP** confirmed she was **still empty**: the answer was more fluid (and blood), not less." },
    { type: "explain", line: "Case 2: a 32-year-old after a road crash with a drained right pneumothorax remained hypotensive despite fluids. Pulse 120, BP 90/60, CVP +15 cmH₂O, distended neck veins. Re-examination showed a tension pneumothorax on the left; draining it improved him.", simple: "**Low BP with a high CVP** means blood cannot get into the heart: think **tension pneumothorax, tamponade or heart failure**, not fluid shortage. More fluid would have made it worse." },

    { type: "h", text: "6 · Complications and prevention" },
    { type: "table", head: ["Mechanical", "Infectious", "Thromboembolic"], rows: [
      ["Arterial puncture, haematoma, pneumothorax, haemothorax, haemorrhage, arrhythmias, cardiac tamponade, airway obstruction, thoracic duct and brachial plexus injury", "Local infection, bacteraemia, sepsis", "Vein thrombosis, clot on the catheter, **air embolism**, catheter/guidewire embolism"],
    ] },
    { type: "list", items: [
      "Strict asepsis at insertion (full barrier precautions); ultrasound for internal jugular insertion; experienced help for difficult cases.",
      "Antimicrobial-impregnated catheters; subclavian route has the lowest infection risk; **avoid the femoral route**; no antibiotic ointment.",
      "**Remove the catheter promptly** when no longer needed.",
      "Heparinised saline is no longer routinely necessary for flushing.",
    ] },
    { type: "warn", text: "**Air embolism:** sudden breathlessness, hypotension and a churning heart sound when a line is open or disconnected. Clamp the line, lay the patient **left side down and head down**, give 100% oxygen and call for help. Prevent it by keeping connections locked and the patient flat or head-down when lines are opened or removed." },

    { type: "h", text: "Test yourself" },
    { type: "qa", items: [
      ["Define CVP and state its normal values.", "The pressure of blood in the thoracic vena cava at the right atrium, reflecting venous return and right heart filling. Normal 2–8 mmHg (transducer) or 0–8 cmH₂O from the mid-axillary line (manometer)."],
      ["State four indications for central venous catheterisation.", "CVP monitoring to guide fluid therapy, giving vasoactive/inotropic drugs and hypertonic solutions such as TPN, venous access when no peripheral veins, insertion of a pulmonary artery catheter, cardiac output measurement."],
      ["Describe how to measure CVP with a water manometer.", "Patient supine (same position each time); prime the system; level the manometer zero at the phlebostatic axis (4th ICS, mid-axillary line) with a spirit level and mark the skin; fill the manometer from the bag; turn the tap to the patient; read at end-expiration when the level settles and swings; record value, units and position; return the tap to infusion."],
      ["List five causes of a raised CVP.", "Fluid overload, right heart failure, pulmonary stenosis, positive pressure ventilation/PEEP, straining or coughing, tension pneumothorax, cardiac tamponade, pleural effusion."],
      ["A hypotensive trauma patient has a CVP of +15 cmH₂O and distended neck veins. What should you suspect?", "An obstructive cause such as tension pneumothorax or cardiac tamponade (or heart failure), not hypovolaemia; more fluid will not help."],
      ["Mention six complications of central venous cannulation.", "Arterial puncture, haematoma, pneumothorax, haemothorax, arrhythmias, cardiac tamponade, infection/sepsis, thrombosis, air embolism, catheter or guidewire embolism, thoracic duct or brachial plexus injury."],
      ["Why is the phlebostatic axis used for levelling?", "It corresponds to the level of the right atrium; levelling the transducer there removes the effect of hydrostatic height, so readings are accurate and comparable."],
    ] },
  ],
};

export const FLUIDS_LESSON = {
  id: "fluids-clinical-conditions-lecture-explained",
  title: "Fluid therapy in different clinical conditions explained",
  summary: "Body water compartments, daily balance, regulation, crystalloids vs colloids, tonicity, the stress response, 4-2-1 maintenance, pre-op deficit and blood-loss replacement, real ward cases of overload and losses, and fluids in eclampsia, burns, shock, kidney and liver failure, anaphylaxis, neurogenic and cardiogenic shock, PE and lung contusion.",
  minutes: 22,
  blocks: [
    { type: "p", text: "Each line from the lecture is followed by **what it means in simple words** and **what the nurse does**. The national enquiry quoted in the lecture found that **errors in fluid management, usually too much fluid**, were the commonest cause of peri-operative morbidity and death." },
    { type: "key", items: [["Total body water (male)", "60% of body weight"], ["Maintenance (4-2-1)", "4 / 2 / 1 ml/kg/h"], ["Blood loss replacement", "1:1 colloid, 3:1 crystalloid"], ["Fasting", "clear fluids 2 h, milk 4 h"], ["Urine target", "≥ 0.5 ml/kg/h (child 1, infant 2)"]] },

    { type: "h", text: "1 · Body water" },
    { type: "table", head: ["Compartment (70 kg man)", "Share of body weight", "Volume"], rows: [
      ["Total body water", "60% (women 50–55%, infants ~80%)", "42 L"],
      ["Intracellular fluid", "40%", "28 L"],
      ["Extracellular fluid", "20%", "14 L"],
      ["• Interstitial", "13.5%", "9.5 L"],
      ["• Plasma", "5%", "3.5 L"],
      ["• Transcellular (CSF, joint, gut fluids)", "1.5%", "1 L"],
    ] },
    { type: "explain", line: "Women have less water because they have more fat; body water falls with age. Fluids move by diffusion, osmosis, filtration and active transport, regulated by intake (thirst centre, hypothalamus), output (ADH from osmoreceptors), hormones, lymphatics, nerves and kidneys.", simple: "Elderly people and women have smaller water reserves, so they dehydrate faster." },
    { type: "table", head: ["Daily input (adult)", "Daily output"], rows: [
      ["Drinks 1.5 L", "Urine 1.5 L"],
      ["Food 1.2 L", "Faeces 0.1 L"],
      ["Metabolism 0.3 L", "Skin and lungs (insensible) 0.9 L temperate, **1.5 L in the tropics**"],
      ["**Total ≈ 3 L**", "**Total ≈ 3 L** (input = output)"],
    ] },

    { type: "h", text: "2 · Types of fluid" },
    { type: "table", head: ["", "Crystalloids", "Colloids"], rows: [
      ["What", "Water + electrolytes/glucose; cross membranes", "Large particles; stay in the vessels longer"],
      ["Examples", "Normal saline, dextrose, Ringer's lactate/Hartmann's, bicarbonate", "Albumin, dextrans, starches (HES), gelatins (Haemaccel, Gelofusine)"],
      ["Volume effect of 1 L", "Normal saline ≈ 180 ml stays in vessels", "Dextran ≈ 800 ml, hetastarch ≈ 750 ml, 5% albumin ≈ 500 ml"],
      ["Problems", "Large volumes cause oedema", "Coagulopathy, allergic reactions; starches linked to kidney injury in sepsis; leak out in sepsis/trauma"],
    ] },
    { type: "explain", line: "Crystalloids remain the cornerstone of volume resuscitation; meta-analyses show no mortality benefit for colloids. Profound deficits may benefit from colloids in addition.", simple: "\"**It is the dose rather than the type of fluid that matters.**\"" },
    { type: "image", src: "/learning/cells-tonicity.jpg", caption: "A red cell in isotonic, hypertonic and hypotonic solution (from the lecture): normal, shrunken, swollen." },
    { type: "explain", line: "Hypotonic (e.g. 4.3% dextrose saline) draws water into cells; isotonic (normal saline) stays outside cells; hypertonic (mannitol, hypertonic saline) draws water out of cells.", simple: "That is why **hypertonic fluids reduce brain swelling** and why too much hypotonic fluid can cause dangerous **low sodium** (hyponatraemia) and brain swelling." },
    { type: "image", src: "/learning/capillary-leak.jpg", caption: "Systemic capillary leak after injury or sepsis (from the lecture): fluid and albumin escape into the tissues." },

    { type: "h", text: "3 · The stress response to surgery" },
    { type: "explain", line: "Surgery and anaesthesia increase ADH, aldosterone and renin for 2–4 days: water and sodium are retained and potassium is lost.", simple: "After an operation the body **holds on to water and salt**. Giving large maintenance volumes at this time easily causes overload and low sodium." },

    { type: "h", text: "4 · Assessment and calculation" },
    { type: "explain", line: "History: fasting, vomiting, diarrhoea, alcohol, diabetes (mellitus/insipidus), diuretics, bowel preparation, ileus, peritonitis, burns, fever. Examination: skin turgor, mucous membranes, capillary refill, oedema, effusions, crackles, ascites. Vital signs: pulse, pulse pressure, RR, postural changes, CVP, PCWP, urine output.", simple: "Look at the whole patient: dry mouth and poor urine suggest too little; swollen legs and crackles suggest too much." },
    { type: "explain", line: "Maintenance (Holliday-Segar, 4-2-1): 4 ml/kg/h for the first 10 kg, 2 ml/kg/h for the next 10 kg, 1 ml/kg/h for each kg above 20 (= 100/50/20 ml/kg/day). Only valid above 2 weeks of age.", simple: "**50 kg adult:** (4 × 10) + (2 × 10) + (1 × 30) = 40 + 20 + 30 = **90 ml/h**.\n**Shortcut for adults over 20 kg:** weight + 40 ml/h (50 + 40 = 90)." },
    { type: "explain", line: "Pre-operative deficit = maintenance per hour × hours fasted; replace over 3 hours: 50% in the 1st hour, 25% in the 2nd, 25% in the 3rd. Ongoing losses are replaced separately.", simple: "The same 50 kg patient fasted 8 h: 8 × 90 = **720 ml** deficit → 360 ml in hour 1, 180 ml in hour 2, 180 ml in hour 3 (plus maintenance)." },
    { type: "explain", line: "Blood loss: replace 1 ml blood with 1 ml colloid or 3 ml crystalloid.", simple: "300 ml blood loss = 300 ml colloid **or** 900 ml crystalloid (because most crystalloid leaves the vessels)." },
    { type: "tip", text: "**Modern fasting rule:** clear fluids up to 2 hours and milk up to 4 hours before surgery. Long unnecessary fasts cause dehydration and big deficits." },

    { type: "h", text: "5 · Lessons from real cases (lecture)" },
    { type: "table", head: ["Case", "What went wrong", "Lesson"], rows: [
      ["75-year-old lady, 55 kg, 5 days post-Hartmann's; on TPN plus > 3 L IV/day", "Breathless, wet lungs, gross oedema, ileus, Na 130", "Fluid restriction, stop IV fluids, gentle diuresis"],
      ["80-year-old man, 60 kg, mild angina; surgery delayed 6 days with repeated fasting", "16.5 L IV over 6 days (needed ≈ 10.8 L); Na fell to 123; heart failure, pulmonary oedema, angina, creatinine 300", "Overload is **iatrogenic and preventable**: calculate needs, avoid repeated fasting"],
      ["80-year-old post-Hartmann's with NG losses 4 L/day for a week", "Losses not replaced: pH 7.61, severe dehydration, low Na and K; ICU admission; anastomotic leak", "Measure and **replace ongoing losses** (NG aspirate) volume for volume with electrolytes"],
    ] },
    { type: "explain", line: "The nurse is the first line of defence against fluid errors.", simple: "Most fluid disasters happen slowly on the ward over days, and an accurate chart shows them early.", nurse: "Keep an accurate fluid balance chart (all IV fluids, TPN, drugs, NG aspirate, drains, urine), weigh daily, check U&E, and question prescriptions that look excessive for an elderly or cardiac patient." },

    { type: "h", text: "6 · Fluids in specific conditions" },
    { type: "table", head: ["Condition", "Fluid approach (lecture)"], rows: [
      ["Pre-eclampsia/eclampsia", "Contracted intravascular volume and low oncotic pressure: **prone to fluid overload and pulmonary oedema**; restrict and monitor closely"],
      ["Burns", "Start early (delay raises needs). IV if > 20% TBSA in adults, ≥ 10% in infants, > 15% in older children. **Parkland:** 4 ml × %TBSA × kg Ringer's lactate, half in first 8 h, half in next 16 h. **Muir and Barclay** (colloid): 0.5 × %TBSA × kg per period over 4, 4, 4, 6, 6, 12 h. Urine 0.5–1 ml/kg/h. Electrical burns need more than predicted. Colloids no better than crystalloids"],
      ["Hypovolaemic shock", "Commonest shock. Crystalloid (NS, RL), then blood products; assess deficit, replace, reassess; aim for end points"],
      ["Kidney failure (AKI)", "Fluid restriction if established failure; furosemide challenge debated"],
      ["Liver failure", "Low albumin: fluid leaks out (oedema, ascites) while vessels are dry. Avoid excess crystalloid; **5% albumin** if acutely hypovolaemic, 25% albumin to restore oncotic pressure; keep potassium normal"],
      ["Anaphylaxis", "Up to 50% of plasma can leak out within 10 min: **adrenaline + 2–4 L** RL, NS or colloid"],
      ["Neurogenic shock", "Assume hypovolaemia from other injuries first; venous pooling and bradycardia: several litres of balanced salt solution, atropine (pacing if severe), vasopressors"],
      ["Cardiogenic shock", "May still be effectively hypovolaemic: if PCWP < 10–12 mmHg give small fluid boluses, measuring cardiac output after each 2–3 mmHg rise; may need PCWP near 20"],
      ["Massive pulmonary embolism", "Excess fluid can **worsen** hypotension: give cautiously"],
      ["Pulmonary contusion", "Lungs worsen over 48 h; **avoid over-hydration**; IPPV may be needed"],
    ] },
    { type: "explain", line: "Indices of successful resuscitation: better BP, falling heart rate, falling lactate, normalising pH, rising central venous O₂ saturation, urine > 0.5 ml/kg/h (child > 1, infant > 2), improving consciousness and peripheral perfusion, cardiac output ≥ 3.5 L/min.", simple: "Resuscitation is about **getting oxygen to the tissues**: watch the whole patient, not just the BP." },

    { type: "h", text: "Test yourself" },
    { type: "qa", items: [
      ["Describe the distribution of total body water in a 70 kg man.", "TBW 60% = 42 L: intracellular 40% (28 L), extracellular 20% (14 L) made up of interstitial 13.5% (9.5 L), plasma 5% (3.5 L) and transcellular 1.5% (1 L)."],
      ["Differentiate crystalloids from colloids with examples.", "Crystalloids are clear electrolyte/glucose solutions that cross capillary membranes (normal saline, dextrose, Ringer's lactate); colloids contain large particles that stay longer in the vessels (albumin, dextrans, starches, gelatins)."],
      ["Calculate the hourly maintenance fluid for a 65 kg adult.", "4 × 10 + 2 × 10 + 1 × 45 = 40 + 20 + 45 = 105 ml/h."],
      ["A 60 kg patient fasted for 10 hours. Calculate the deficit and how it is replaced.", "Maintenance = 40 + 20 + 40 = 100 ml/h; deficit = 100 × 10 = 1000 ml; replace 500 ml in the 1st hour, 250 ml in the 2nd and 250 ml in the 3rd, plus maintenance and ongoing losses."],
      ["How is 400 ml of blood loss replaced with crystalloid or colloid?", "With 1200 ml of crystalloid (3:1) or 400 ml of colloid (1:1)."],
      ["Using the Parkland formula, calculate the fluid for a 60 kg adult with 30% burns.", "4 × 30 × 60 = 7200 ml Ringer's lactate in 24 h: 3600 ml in the first 8 h from the burn, 3600 ml over the next 16 h."],
      ["Why are pre-eclamptic patients prone to fluid overload?", "They have a contracted intravascular volume, leaky capillaries and low colloid osmotic pressure, so infused fluid easily moves into the lungs (pulmonary oedema)."],
      ["List six indices of successful fluid resuscitation.", "Improved BP, reduced tachycardia, falling lactate, normalising pH, rising central venous O₂ saturation, adequate urine output, improving consciousness and peripheral perfusion, rising cardiac output."],
    ] },
  ],
};

export const JUSTICE_LESSON = {
  id: "principle-justice-fairness-explained",
  title: "Principle of justice and fairness explained",
  summary: "Justice vs fairness, justice in nursing (fair care and resource allocation, triage by need, advocacy), equity vs equality, types of justice (distributive, procedural, corrective), examples, and ethical dilemmas of limited resources.",
  minutes: 10,
  blocks: [
    { type: "p", text: "Each line from the handwritten ethics notes is followed by **what it means in simple words**, with ICU examples." },
    { type: "key", items: [["Justice", "statement of rightness"], ["Fairness", "impartiality and equal treatment"], ["Distributive justice", "fair sharing of resources (John Rawls)"], ["Procedural justice", "fair process"], ["Corrective justice", "putting wrongs right"]] },

    { type: "h", text: "1 · Justice and fairness" },
    { type: "explain", line: "Justice includes both achieving what is just and the philosophical discussion of what is just, drawing on ethics, rationality, law, religion, equity and fairness. It is often divided into social justice (philosophy, theology, religion) and procedural justice (law).", simple: "Justice is about **doing what is right**: treating people equally, holding them accountable, applying rules impartially and distributing rewards and punishments fairly." },
    { type: "explain", line: "Justice refers to a statement of rightness; fairness emphasises impartiality and equal treatment. Justice is the right proportion between what we deserve and what happens to us, and is the foundation of social order and law.", simple: "Justice gives people what they are **entitled to** (and proper punishment for wrongdoing)." },
    { type: "explain", line: "Justice is not always fair when inequalities already exist: applying the same rules to everyone ignores different starting points and barriers. Fairness means treating people differently but equitably to close the gaps.", simple: "**Equality** = everyone gets the same. **Equity** = everyone gets what they need to reach the same outcome. Giving extra support to a disadvantaged patient is not favouritism; it is fairness." },

    { type: "h", text: "2 · Justice in nursing" },
    { type: "explain", line: "In nursing ethics, justice means fairness and impartiality in distributing resources and care, so all patients receive equal treatment regardless of background; nurses eliminate bias and ensure equitable access.", simple: "The rich man, the poor farmer and the unknown accident victim all get the same standard of care." },
    { type: "list", items: [
      "**Fairness and impartiality:** no discrimination by age, gender, tribe, religion, wealth or sexual orientation.",
      "**Equal access to care:** advocate so every patient gets the care and resources they need.",
      "**Resource allocation:** share drugs, equipment, beds and staff time so no patient is unfairly disadvantaged.",
      "**Prioritising (triage):** by clinical need, not personal characteristics or who the patient knows.",
      "**Equal care:** no better or worse care because of insurance, money or status.",
      "**Advocating for the vulnerable:** the poor, disabled, unconscious and those without relatives.",
    ] },
    { type: "explain", line: "Ethical dilemmas: with limited resources (one ICU bed, one ventilator) nurses face difficult allocation decisions. Justice requires deciding fairly and transparently, considering the needs of all patients.", simple: "Example: two patients need the last ventilator. The decision should follow clear clinical criteria (who will benefit most), made openly by the team, not by status, money or connections." },

    { type: "h", text: "3 · Types of justice and examples" },
    { type: "table", head: ["Type", "Meaning", "Example"], rows: [
      ["Distributive", "Fair allocation of resources and benefits in society (John Rawls)", "Free emergency care so the poor can access treatment"],
      ["Procedural", "Fair processes and procedures for decisions", "A disciplinary hearing where the nurse is heard before judgement"],
      ["Corrective", "Addressing past wrongs and giving redress", "Compensating victims of discrimination or abuse"],
    ] },
    { type: "list", items: [
      "Equal pay for equal work; fair hiring on qualifications, not bias.",
      "Impartial application of rules, without favouritism.",
      "Giving to those in need (welfare programmes); punishing wrongdoers appropriately.",
      "Treating everyone with respect; avoiding discrimination.",
      "Transparency and accountability: being able to explain and justify decisions.",
      "Equal opportunity for everyone to succeed.",
    ] },

    { type: "h", text: "Test yourself" },
    { type: "qa", items: [
      ["Differentiate justice from fairness.", "Justice is a statement of rightness: giving people what they are due and applying laws impartially. Fairness emphasises impartiality and equitable treatment, sometimes treating people differently according to need to close gaps created by inequality."],
      ["Explain the principle of justice in nursing practice.", "Fair, impartial distribution of care and resources so every patient receives appropriate treatment regardless of background: no discrimination, equal access, fair resource allocation, triage by clinical need, equal care irrespective of wealth, and advocacy for vulnerable patients."],
      ["Name and explain three types of justice.", "Distributive (fair allocation of resources and benefits), procedural (fair decision-making processes), corrective (redress for past wrongs)."],
      ["Differentiate equality from equity with a nursing example.", "Equality gives everyone the same; equity gives according to need. E.g. all patients get a nurse, but a ventilated patient gets one-to-one nursing because their need is greater."],
      ["How should a nurse handle allocation of a scarce ICU resource?", "Use clear clinical criteria (need and likely benefit), decide transparently with the team, document the reasoning, avoid bias by status or wealth, and continue care and advocacy for all patients."],
    ] },
  ],
};
