-- General Nursing practice bank 7: theatre and CSSD, blood gases, ECG and ICU basics, environmental health, care of older and disabled people, palliative care, obstetric terms, newborn anomalies, child health, pharmacology principles, mental health recovery, quality improvement, infection outbreaks, emergencies, nutrition, anatomy, medical terms and med-surg teaching
-- (130 questions). Each explanation says why the right answer is right and why each wrong option is wrong.
-- Run in the Supabase SQL editor. Safe to run more than once: a question already in that app's bank
-- (same wording) is skipped. All questions go to the General Nursing & Midwifery app (gen);
-- the 'Midwifery · ...' questions are also added to the Midwifery app (mid).
--   GNS 110–220 · Anatomy & Physiology: 5
--   GNS 111–221 · Foundation of Nursing: 14
--   GNS 112/227 · Nutrition & Dietetics: 4
--   GNS 122–320 · Medical-Surgical Nursing: 41
--   GNS 123–313 · Primary Health Care & Community Health: 8
--   GNS 124 · Microbiology & Infection Control: 6
--   GNS 125–223 · Pharmacology: 8
--   GNS 312/321 · Child Health: 7
--   GNS 314 · Mental Health Nursing: 5
--   GNS 315 · Emergency & Disaster Nursing: 4
--   GST 110–321 · General Studies: 5
--   GST 310 · Management, Ethics & Professional Practice: 7
--   Midwifery · Antenatal Care: 7
--   Midwifery · Care of the Newborn: 5
--   Midwifery · Puerperium & Breastfeeding: 4
set lock_timeout = '10s';
begin;
create temporary table pn_new (n serial, category text, q text, opts jsonb, ans_idx int, exp text) on commit drop;
insert into pn_new (category, q, opts, ans_idx, exp) values
('GNS 122–320 · Medical-Surgical Nursing', 'The scrub nurse in theatre is responsible for', '["Preparing and passing sterile instruments, maintaining the sterile field and doing swab and instrument counts", "Giving the anaesthetic", "Recording the patient''s diet", "Fetching supplies from outside the sterile field"]'::jsonb, 0, '✔ Preparing and passing sterile instruments, maintaining the sterile field and doing swab and instrument counts: The circulating nurse works outside the sterile field.

Why the other options are wrong:
✘ Giving the anaesthetic: That is the anaesthetist.
✘ Fetching supplies from outside the sterile field: The circulating nurse does this.
✘ Recording the patient''s diet: Not the role.'),
('GNS 122–320 · Medical-Surgical Nursing', 'The circulating nurse in theatre', '["Works outside the sterile field, opening packs, fetching items, positioning and documenting", "Holds retractors in the wound", "Wears no mask in theatre", "Performs the surgery"]'::jsonb, 0, '✔ Works outside the sterile field, opening packs, fetching items, positioning and documenting: Supports the scrub team.

Why the other options are wrong:
✘ Holds retractors in the wound: Done by the assistant.
✘ Wears no mask in theatre: Masks are required.
✘ Performs the surgery: Not the role.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A sterile field is contaminated when', '["A sterile gloved hand touches it", "A non-sterile item touches it, it gets wet (strike-through), or it is left unattended", "The lights are turned on", "Sterile instruments are placed on it"]'::jsonb, 1, '✔ A non-sterile item touches it, it gets wet (strike-through), or it is left unattended: Contaminated items must be replaced.

Why the other options are wrong:
✘ A sterile gloved hand touches it: That keeps it sterile.
✘ Sterile instruments are placed on it: That is its use.
✘ The lights are turned on: Not contamination.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A surgical scrub before theatre lasts about', '["Only after gloving", "2–5 minutes using an antiseptic, hands held above the elbows", "30 minutes", "10 seconds"]'::jsonb, 1, '✔ 2–5 minutes using an antiseptic, hands held above the elbows: Water runs from hands to elbows.

Why the other options are wrong:
✘ 10 seconds: Too short.
✘ 30 minutes: Excessive and damages skin.
✘ Only after gloving: Scrub comes before gloving.'),
('GNS 122–320 · Medical-Surgical Nursing', 'During gowning and gloving, sterile team members should keep their hands', '["Below the waist", "In the armpits", "Above waist level and below shoulder level, in front of the body", "Behind the back"]'::jsonb, 2, '✔ Above waist level and below shoulder level, in front of the body: Areas outside this are not considered sterile.

Why the other options are wrong:
✘ Behind the back: Not sterile.
✘ In the armpits: Not sterile.
✘ Below the waist: Not sterile.'),
('GNS 122–320 · Medical-Surgical Nursing', 'The Central Sterile Supply Department (CSSD) is responsible for', '["Laundry of staff uniforms only", "Cleaning, packing, sterilising and distributing reusable instruments and supplies", "Patient admissions", "Dispensing oral drugs"]'::jsonb, 1, '✔ Cleaning, packing, sterilising and distributing reusable instruments and supplies: It follows a one-way flow from dirty to clean.

Why the other options are wrong:
✘ Dispensing oral drugs: Pharmacy.
✘ Laundry of staff uniforms only: Not CSSD.
✘ Patient admissions: Not CSSD.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Autoclave indicator tape that changes colour shows that', '["The pack is definitely sterile", "The pack has been exposed to the sterilising process, not that it is definitely sterile", "The pack is expired", "The pack contains a swab"]'::jsonb, 1, '✔ The pack has been exposed to the sterilising process, not that it is definitely sterile: Biological indicators confirm sterilisation.

Why the other options are wrong:
✘ The pack is definitely sterile: Not proof alone.
✘ The pack is expired: Not the meaning.
✘ The pack contains a swab: Not the meaning.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A biological indicator for sterilisation uses', '["Bacterial spores (e.g. Geobacillus stearothermophilus) that should be killed by the cycle", "Viruses", "Blood samples", "Coloured tape only"]'::jsonb, 0, '✔ Bacterial spores (e.g. Geobacillus stearothermophilus) that should be killed by the cycle: If spores grow, sterilisation failed.

Why the other options are wrong:
✘ Viruses: Not used.
✘ Coloured tape only: That is a chemical indicator.
✘ Blood samples: Not used.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Instruments must be cleaned before sterilisation because', '["Blood and debris protect microorganisms from the sterilant", "Cleaning makes them heavier", "Sterilisers cannot hold dirty items legally", "It is optional"]'::jsonb, 0, '✔ Blood and debris protect microorganisms from the sterilant: Cleaning is the first essential step.

Why the other options are wrong:
✘ Sterilisers cannot hold dirty items legally: Not the reason.
✘ Cleaning makes them heavier: Not the reason.
✘ It is optional: It is essential.'),
('GNS 122–320 · Medical-Surgical Nursing', 'The arterial blood gas value showing low pH and low bicarbonate indicates', '["Respiratory alkalosis", "Respiratory acidosis", "Metabolic acidosis", "Metabolic alkalosis"]'::jsonb, 2, '✔ Metabolic acidosis: Causes include DKA, renal failure and lactic acidosis.

Why the other options are wrong:
✘ Respiratory acidosis: CO2 would be high.
✘ Metabolic alkalosis: pH would be high.
✘ Respiratory alkalosis: pH high, CO2 low.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A high pH with low PaCO2 indicates', '["Metabolic acidosis", "Respiratory alkalosis", "Normal gases", "Respiratory acidosis"]'::jsonb, 1, '✔ Respiratory alkalosis: Often from hyperventilation due to anxiety or pain.

Why the other options are wrong:
✘ Respiratory acidosis: Opposite.
✘ Metabolic acidosis: pH would be low.
✘ Normal gases: Not normal.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Normal PaCO2 is about', '["1 kPa", "13 kPa", "20 kPa", "4.7–6.0 kPa (35–45 mmHg)"]'::jsonb, 3, '✔ 4.7–6.0 kPa (35–45 mmHg): CO2 above this means hypoventilation.

Why the other options are wrong:
✘ 13 kPa: Too high.
✘ 1 kPa: Too low.
✘ 20 kPa: Far too high.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Normal bicarbonate in arterial blood is about', '["2–6 mmol/L", "50–60 mmol/L", "22–26 mmol/L", "135–145 mmol/L"]'::jsonb, 2, '✔ 22–26 mmol/L: Low in metabolic acidosis, high in metabolic alkalosis.

Why the other options are wrong:
✘ 2–6 mmol/L: Too low.
✘ 135–145 mmol/L: Sodium range.
✘ 50–60 mmol/L: Too high.'),
('GNS 122–320 · Medical-Surgical Nursing', 'On a normal ECG, the QRS complex represents', '["Atrial repolarisation", "Ventricular repolarisation", "Ventricular depolarisation", "Atrial depolarisation"]'::jsonb, 2, '✔ Ventricular depolarisation: It is normally under 0.12 seconds.

Why the other options are wrong:
✘ Atrial depolarisation: The P wave.
✘ Ventricular repolarisation: The T wave.
✘ Atrial repolarisation: Hidden in the QRS.'),
('GNS 122–320 · Medical-Surgical Nursing', 'The P wave on an ECG represents', '["Atrial depolarisation", "Blood pressure", "Ventricular repolarisation", "Ventricular contraction"]'::jsonb, 0, '✔ Atrial depolarisation: Absent P waves suggest atrial fibrillation.

Why the other options are wrong:
✘ Ventricular contraction: QRS.
✘ Ventricular repolarisation: T wave.
✘ Blood pressure: Not ECG.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Sinus tachycardia is a heart rate over 100 with', '["Wide bizarre QRS only", "A normal P wave before every QRS", "A flat line", "No P waves"]'::jsonb, 1, '✔ A normal P wave before every QRS: Causes include fever, pain, anxiety, bleeding and dehydration.

Why the other options are wrong:
✘ No P waves: Atrial fibrillation.
✘ Wide bizarre QRS only: Ventricular tachycardia.
✘ A flat line: Asystole.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Ventricular tachycardia with no pulse is treated as', '["Cardiac arrest with CPR and defibrillation", "A normal rhythm", "Indigestion", "Something to observe only"]'::jsonb, 0, '✔ Cardiac arrest with CPR and defibrillation: It is a shockable rhythm.

Why the other options are wrong:
✘ A normal rhythm: Dangerous.
✘ Something to observe only: Fatal if untreated.
✘ Indigestion: Not consistent.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Complete (third-degree) heart block may need', '["Digoxin increase", "Atropine and a temporary or permanent pacemaker", "No treatment ever", "Defibrillation"]'::jsonb, 1, '✔ Atropine and a temporary or permanent pacemaker: Atria and ventricles beat independently, often with a slow rate.

Why the other options are wrong:
✘ Defibrillation: Not the treatment.
✘ No treatment ever: Often needs pacing.
✘ Digoxin increase: May worsen.'),
('GNS 122–320 · Medical-Surgical Nursing', 'The ICU nurse monitors a central venous pressure (CVP) line to assess', '["Brain pressure", "Right heart filling and fluid status", "Blood glucose", "Bladder pressure"]'::jsonb, 1, '✔ Right heart filling and fluid status: Trends matter more than single values.

Why the other options are wrong:
✘ Blood glucose: Not CVP.
✘ Brain pressure: Not CVP.
✘ Bladder pressure: Not CVP.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A patient on a ventilator should have the head of the bed raised to 30–45° to prevent', '["Ventilator-associated pneumonia", "Pressure ulcers only", "Hypoglycaemia", "Hypertension"]'::jsonb, 0, '✔ Ventilator-associated pneumonia: Mouth care and sedation breaks also help.

Why the other options are wrong:
✘ Hypertension: Not the reason.
✘ Pressure ulcers only: Not the main reason.
✘ Hypoglycaemia: Not the reason.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Inotropes such as dobutamine are given to', '["Lower blood glucose", "Increase the strength of heart contraction in cardiogenic shock", "Treat infection", "Slow the heart"]'::jsonb, 1, '✔ Increase the strength of heart contraction in cardiogenic shock: Given by infusion with close monitoring.

Why the other options are wrong:
✘ Slow the heart: Not their action.
✘ Treat infection: Not antibiotics.
✘ Lower blood glucose: Not their action.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Noradrenaline infusion in septic shock is given to', '["Raise blood pressure by vasoconstriction after adequate fluids", "Treat pain", "Sedate the patient", "Lower blood pressure"]'::jsonb, 0, '✔ Raise blood pressure by vasoconstriction after adequate fluids: Ideally via a central line.

Why the other options are wrong:
✘ Lower blood pressure: Opposite.
✘ Treat pain: Not its use.
✘ Sedate the patient: Not its use.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Sedation scoring (e.g. RASS) in ICU helps to', '["Measure pain only", "Diagnose sepsis", "Avoid over- or under-sedation of ventilated patients", "Count breaths"]'::jsonb, 2, '✔ Avoid over- or under-sedation of ventilated patients: Daily sedation breaks reduce ventilation time.

Why the other options are wrong:
✘ Diagnose sepsis: Not its purpose.
✘ Measure pain only: Pain scores are separate.
✘ Count breaths: Not its purpose.'),
('GNS 123–313 · Primary Health Care & Community Health', 'Indoor air pollution from cooking with firewood mainly increases the risk of', '["Pneumonia in children and COPD in women", "Malaria", "Goitre", "Dental caries"]'::jsonb, 0, '✔ Pneumonia in children and COPD in women: Cleaner fuels and ventilation reduce it.

Why the other options are wrong:
✘ Dental caries: Not linked.
✘ Malaria: Not linked.
✘ Goitre: Not linked.'),
('GNS 123–313 · Primary Health Care & Community Health', 'Lead exposure in the environment comes from sources such as', '["Sunlight", "Old paint, battery recycling, contaminated soil and some cosmetics", "Clean drinking water", "Fresh vegetables only"]'::jsonb, 1, '✔ Old paint, battery recycling, contaminated soil and some cosmetics: It harms children''s brains.

Why the other options are wrong:
✘ Clean drinking water: Not a source.
✘ Fresh vegetables only: Not a source.
✘ Sunlight: Not a source.'),
('GNS 123–313 · Primary Health Care & Community Health', 'Gas flaring and oil spills in the Niger Delta are linked to', '["No health effects", "Better crop yields", "Respiratory illness, skin disease and contamination of water and food", "Improved air quality"]'::jsonb, 2, '✔ Respiratory illness, skin disease and contamination of water and food: Environmental health measures are needed.

Why the other options are wrong:
✘ Better crop yields: Not true.
✘ Improved air quality: Opposite.
✘ No health effects: Many effects.'),
('GNS 123–313 · Primary Health Care & Community Health', 'Excessive noise exposure over 85 decibels for long periods causes', '["Better hearing", "Malaria", "Eye disease", "Permanent hearing loss"]'::jsonb, 3, '✔ Permanent hearing loss: Ear protection and noise control prevent it.

Why the other options are wrong:
✘ Better hearing: Not true.
✘ Eye disease: Not related.
✘ Malaria: Not related.'),
('GNS 123–313 · Primary Health Care & Community Health', 'Ionising radiation safety in hospitals follows the principles of', '["Sleep, food and rest", "Light, sound and colour", "Time, distance and shielding", "Speed, heat and water"]'::jsonb, 2, '✔ Time, distance and shielding: Minimise time near the source, increase distance and use lead protection.

Why the other options are wrong:
✘ Speed, heat and water: Not the principles.
✘ Light, sound and colour: Not the principles.
✘ Sleep, food and rest: Not the principles.'),
('GNS 123–313 · Primary Health Care & Community Health', 'Climate change affects health in Nigeria through', '["No effects", "Only cooler weather", "Heat stress, floods, drought, food insecurity and changes in vector-borne disease", "Elimination of malaria"]'::jsonb, 2, '✔ Heat stress, floods, drought, food insecurity and changes in vector-borne disease: Nurses help communities adapt.

Why the other options are wrong:
✘ No effects: Many effects.
✘ Only cooler weather: Not the pattern.
✘ Elimination of malaria: Not true.'),
('GNS 123–313 · Primary Health Care & Community Health', 'The main health risk of open burning of refuse is', '["Fewer flies only", "Improved soil", "Air pollution with smoke and toxic chemicals that harm the lungs", "Cleaner air"]'::jsonb, 2, '✔ Air pollution with smoke and toxic chemicals that harm the lungs: Proper waste management is better.

Why the other options are wrong:
✘ Improved soil: Not true.
✘ Fewer flies only: Not the main effect.
✘ Cleaner air: Opposite.'),
('GNS 123–313 · Primary Health Care & Community Health', 'Safe disposal of human faeces in communities without toilets can begin with', '["Defecating near rivers", "Using open fields far from homes only", "Building and using simple pit latrines and handwashing stations", "Burying in shallow ground anywhere"]'::jsonb, 2, '✔ Building and using simple pit latrines and handwashing stations: Ending open defecation reduces diarrhoea.

Why the other options are wrong:
✘ Defecating near rivers: Contaminates water.
✘ Using open fields far from homes only: Still contaminates.
✘ Burying in shallow ground anywhere: Inadequate.'),
('GNS 111–221 · Foundation of Nursing', 'Older adults are at higher risk of dehydration because', '["They sweat more", "They always drink too much", "Thirst sensation declines, kidney concentrating ability falls and some take diuretics", "Their kidneys work better"]'::jsonb, 2, '✔ Thirst sensation declines, kidney concentrating ability falls and some take diuretics: Offer fluids regularly.

Why the other options are wrong:
✘ They always drink too much: Not true.
✘ Their kidneys work better: Not true.
✘ They sweat more: Not the main reason.'),
('GNS 111–221 · Foundation of Nursing', 'Polypharmacy in older people means', '["Taking only herbal drugs", "Taking no medicines", "Taking many medicines, increasing the risk of interactions and side effects", "Seeing many pharmacists"]'::jsonb, 2, '✔ Taking many medicines, increasing the risk of interactions and side effects: Regular medication review is needed.

Why the other options are wrong:
✘ Taking no medicines: Not the meaning.
✘ Taking only herbal drugs: Not the meaning.
✘ Seeing many pharmacists: Not the meaning.'),
('GNS 111–221 · Foundation of Nursing', 'Sundowning in dementia refers to', '["Increased confusion and agitation in the late afternoon or evening", "Early waking only", "Better behaviour at night", "Sunburn"]'::jsonb, 0, '✔ Increased confusion and agitation in the late afternoon or evening: A calm routine and good lighting help.

Why the other options are wrong:
✘ Better behaviour at night: Opposite.
✘ Sunburn: Not the meaning.
✘ Early waking only: Not the meaning.'),
('GNS 111–221 · Foundation of Nursing', 'A person with a learning disability in hospital should be supported by', '["Ignoring their communication needs", "Reasonable adjustments such as easy-read information, extra time and involving carers", "Making all decisions for them without involvement", "Refusing family presence"]'::jsonb, 1, '✔ Reasonable adjustments such as easy-read information, extra time and involving carers: This ensures equal care.

Why the other options are wrong:
✘ Ignoring their communication needs: Unequal care.
✘ Making all decisions for them without involvement: Disrespects autonomy.
✘ Refusing family presence: Removes support.'),
('GNS 111–221 · Foundation of Nursing', 'Wheelchair users benefit when buildings have', '["Upstairs toilets only", "Steps only", "Narrow doors", "Ramps, wide doors, accessible toilets and lifts"]'::jsonb, 3, '✔ Ramps, wide doors, accessible toilets and lifts: Accessibility enables independence.

Why the other options are wrong:
✘ Steps only: A barrier.
✘ Narrow doors: A barrier.
✘ Upstairs toilets only: A barrier.'),
('GNS 111–221 · Foundation of Nursing', 'Communicating with a patient who has aphasia is helped by', '["Long complex questions", "Speaking very fast", "Shouting", "Short simple sentences, yes/no questions, pictures and patience"]'::jsonb, 3, '✔ Short simple sentences, yes/no questions, pictures and patience: Do not rush or finish their sentences.

Why the other options are wrong:
✘ Speaking very fast: Not helpful.
✘ Shouting: Not helpful.
✘ Long complex questions: Not helpful.'),
('GNS 111–221 · Foundation of Nursing', 'The goal of palliative care for a dying patient is', '["Isolation from family", "Aggressive cure at all costs", "Avoiding all medication", "Comfort, dignity, symptom relief and support for the family"]'::jsonb, 3, '✔ Comfort, dignity, symptom relief and support for the family: Not to hasten or postpone death.

Why the other options are wrong:
✘ Aggressive cure at all costs: Not palliative.
✘ Avoiding all medication: Symptoms need relief.
✘ Isolation from family: Family support matters.'),
('GNS 111–221 · Foundation of Nursing', 'Breathlessness at the end of life may be relieved by', '["Positioning upright, a fan to the face, calm reassurance and low-dose opioids as prescribed", "Lying flat", "Leaving the patient alone", "Restricting all fluids suddenly"]'::jsonb, 0, '✔ Positioning upright, a fan to the face, calm reassurance and low-dose opioids as prescribed: Oxygen helps only if hypoxic.

Why the other options are wrong:
✘ Lying flat: Worsens.
✘ Leaving the patient alone: Increases fear.
✘ Restricting all fluids suddenly: Not the treatment.'),
('GNS 111–221 · Foundation of Nursing', 'Mouth care for a dying patient is important because', '["It cures the illness", "It prolongs life greatly", "A dry mouth is uncomfortable, and moist care maintains dignity and comfort", "It is unnecessary"]'::jsonb, 2, '✔ A dry mouth is uncomfortable, and moist care maintains dignity and comfort: Use moist swabs and lip balm.

Why the other options are wrong:
✘ It cures the illness: Not the aim.
✘ It is unnecessary: It matters.
✘ It prolongs life greatly: Not the aim.'),
('GNS 111–221 · Foundation of Nursing', 'Bereavement support for families includes', '["Rushing them out", "Avoiding them", "Listening, practical information, respecting cultural rites and referring for counselling if needed", "Telling them to stop crying"]'::jsonb, 2, '✔ Listening, practical information, respecting cultural rites and referring for counselling if needed: Grief is individual.

Why the other options are wrong:
✘ Telling them to stop crying: Unhelpful.
✘ Avoiding them: Unhelpful.
✘ Rushing them out: Disrespectful.'),
('GNS 111–221 · Foundation of Nursing', 'A verbal handover at the bedside involving the patient', '["Must include gossip", "Should be shouted", "Improves safety and lets patients correct errors and feel involved", "Is always forbidden"]'::jsonb, 2, '✔ Improves safety and lets patients correct errors and feel involved: Respect privacy for sensitive information.

Why the other options are wrong:
✘ Is always forbidden: Not true.
✘ Must include gossip: Unprofessional.
✘ Should be shouted: Breaches privacy.'),
('GNS 111–221 · Foundation of Nursing', 'Nursing informatics refers to', '["Only typing skills", "Repairing computers", "Using information and technology to support nursing practice, documentation and decision-making", "Social media use"]'::jsonb, 2, '✔ Using information and technology to support nursing practice, documentation and decision-making: Examples are electronic records and decision tools.

Why the other options are wrong:
✘ Only typing skills: Too narrow.
✘ Social media use: Not the meaning.
✘ Repairing computers: Not the meaning.'),
('GNS 111–221 · Foundation of Nursing', 'Clinical decision-support tools such as early warning score charts help nurses to', '["Replace doctors", "Avoid assessing patients", "Diagnose all diseases automatically", "Recognise deterioration early and escalate"]'::jsonb, 3, '✔ Recognise deterioration early and escalate: They support, not replace, judgement.

Why the other options are wrong:
✘ Avoid assessing patients: Not true.
✘ Diagnose all diseases automatically: Not true.
✘ Replace doctors: Not true.'),
('GNS 111–221 · Foundation of Nursing', 'The nurse''s role in health promotion includes', '["Avoiding patient education", "Selling products", "Only treating illness", "Teaching healthy behaviours, screening, immunisation and advocating for healthy environments"]'::jsonb, 3, '✔ Teaching healthy behaviours, screening, immunisation and advocating for healthy environments: Every contact is an opportunity.

Why the other options are wrong:
✘ Only treating illness: Too narrow.
✘ Avoiding patient education: Opposite.
✘ Selling products: Unethical.'),
('Midwifery · Antenatal Care', 'A grand multipara is a woman who has had', '["One previous birth", "No births", "Twins once only", "Five or more births after 28 weeks"]'::jsonb, 3, '✔ Five or more births after 28 weeks: She is at higher risk of PPH, malpresentation and uterine rupture.

Why the other options are wrong:
✘ One previous birth: Primipara.
✘ No births: Nullipara.
✘ Twins once only: Not the definition.'),
('Midwifery · Antenatal Care', 'Gravida refers to', '["The total number of pregnancies, including the current one", "Only miscarriages", "Only live births", "The number of children alive"]'::jsonb, 0, '✔ The total number of pregnancies, including the current one: Para counts births after viability.

Why the other options are wrong:
✘ Only live births: That is part of para.
✘ Only miscarriages: Not the definition.
✘ The number of children alive: Not the definition.'),
('Midwifery · Antenatal Care', 'A woman who is pregnant for the third time, with one previous birth at term and one miscarriage, is described as', '["G3 P1+1", "G1 P3", "G3 P3", "G2 P2"]'::jsonb, 0, '✔ G3 P1+1: Gravida 3, para 1, one pregnancy lost before viability.

Why the other options are wrong:
✘ G1 P3: Reversed.
✘ G2 P2: Not correct.
✘ G3 P3: Not correct.'),
('Midwifery · Antenatal Care', 'The booking visit should ideally take place', '["Before 12 weeks of pregnancy", "In labour", "Only after quickening", "After 36 weeks"]'::jsonb, 0, '✔ Before 12 weeks of pregnancy: Early booking allows screening and planning.

Why the other options are wrong:
✘ After 36 weeks: Too late.
✘ Only after quickening: Too late.
✘ In labour: Too late.'),
('Midwifery · Antenatal Care', 'Women at high risk who should deliver in a hospital include those with', '["Good weight gain", "A normal first pregnancy only", "Previous caesarean section, pre-eclampsia, multiple pregnancy or malpresentation", "Mild morning sickness"]'::jsonb, 2, '✔ Previous caesarean section, pre-eclampsia, multiple pregnancy or malpresentation: These need skilled care and theatre access.

Why the other options are wrong:
✘ A normal first pregnancy only: Can deliver with a skilled attendant at a facility.
✘ Mild morning sickness: Not high risk.
✘ Good weight gain: Not high risk.'),
('Midwifery · Antenatal Care', 'Teenage pregnancy carries increased risk of', '["Post-term pregnancy only", "Larger babies always", "Anaemia, pre-eclampsia, obstructed labour and low birth weight", "Fewer complications"]'::jsonb, 2, '✔ Anaemia, pre-eclampsia, obstructed labour and low birth weight: Plus social and educational impacts.

Why the other options are wrong:
✘ Fewer complications: Not true.
✘ Larger babies always: Not true.
✘ Post-term pregnancy only: Not the main risk.'),
('Midwifery · Antenatal Care', 'Pregnancy in women over 35 years increases the risk of', '["Only twins", "Rickets in the baby", "No additional risks", "Chromosomal anomalies such as Down syndrome, hypertension and diabetes"]'::jsonb, 3, '✔ Chromosomal anomalies such as Down syndrome, hypertension and diabetes: Extra screening is offered.

Why the other options are wrong:
✘ No additional risks: Risks rise with age.
✘ Only twins: Not the main concern.
✘ Rickets in the baby: Not related.'),
('Midwifery · Puerperium & Breastfeeding', 'After-pains in the puerperium are', '["Caused by constipation only", "A sign of infection always", "Cramping pains from uterine contractions, often stronger in multiparas and during breastfeeding", "Heart pain"]'::jsonb, 2, '✔ Cramping pains from uterine contractions, often stronger in multiparas and during breastfeeding: Simple analgesia helps.

Why the other options are wrong:
✘ A sign of infection always: Usually normal.
✘ Caused by constipation only: Not the cause.
✘ Heart pain: Not related.'),
('Midwifery · Puerperium & Breastfeeding', 'Postnatal visits are recommended at least', '["Within 24 hours, on day 3, at 1–2 weeks and at 6 weeks after birth", "Only at 6 months", "Only for caesarean births", "Never if the birth was normal"]'::jsonb, 0, '✔ Within 24 hours, on day 3, at 1–2 weeks and at 6 weeks after birth: Most deaths happen in the first days.

Why the other options are wrong:
✘ Only at 6 months: Too late.
✘ Never if the birth was normal: Not recommended.
✘ Only for caesarean births: All need them.'),
('Midwifery · Puerperium & Breastfeeding', 'Diastasis recti after pregnancy is', '["A hernia of the groin", "A breast infection", "Separation of the rectus abdominis muscles", "A vaginal tear"]'::jsonb, 2, '✔ Separation of the rectus abdominis muscles: Gentle exercises help it improve.

Why the other options are wrong:
✘ A hernia of the groin: Different.
✘ A breast infection: Different.
✘ A vaginal tear: Different.'),
('Midwifery · Puerperium & Breastfeeding', 'Pelvic floor exercises after birth help prevent', '["Hypertension", "Urinary incontinence and prolapse", "Jaundice in the baby", "Breast engorgement"]'::jsonb, 1, '✔ Urinary incontinence and prolapse: Start gently soon after delivery.

Why the other options are wrong:
✘ Breast engorgement: Not related.
✘ Jaundice in the baby: Not related.
✘ Hypertension: Not related.'),
('Midwifery · Care of the Newborn', 'The Ortolani and Barlow tests screen for', '["Developmental dysplasia of the hip", "Heart disease", "Club foot", "Hearing loss"]'::jsonb, 0, '✔ Developmental dysplasia of the hip: Done gently by a trained examiner.

Why the other options are wrong:
✘ Club foot: Seen on inspection.
✘ Hearing loss: Different test.
✘ Heart disease: Different test.'),
('Midwifery · Care of the Newborn', 'Talipes equinovarus (club foot) is treated with', '["Surgery only at adulthood", "Tight bandaging by the family", "Ignoring it", "Early serial casting (Ponseti method)"]'::jsonb, 3, '✔ Early serial casting (Ponseti method): Started in the first weeks.

Why the other options are wrong:
✘ Ignoring it: Worsens.
✘ Surgery only at adulthood: Too late.
✘ Tight bandaging by the family: Harmful.'),
('Midwifery · Care of the Newborn', 'A newborn with a single palmar crease, low muscle tone and upward slanting eyes may have', '["Malaria", "Rickets", "Down syndrome", "Normal features always"]'::jsonb, 2, '✔ Down syndrome: Confirm with chromosome testing and check the heart.

Why the other options are wrong:
✘ Rickets: Not consistent.
✘ Malaria: Not consistent.
✘ Normal features always: Needs assessment.'),
('Midwifery · Care of the Newborn', 'An imperforate anus is detected by', '["Checking the eyes", "Weighing the baby", "Hearing test", "Inspecting the anus at the newborn examination and noting failure to pass meconium"]'::jsonb, 3, '✔ Inspecting the anus at the newborn examination and noting failure to pass meconium: It needs surgery.

Why the other options are wrong:
✘ Weighing the baby: Not detected this way.
✘ Checking the eyes: Not related.
✘ Hearing test: Not related.'),
('Midwifery · Care of the Newborn', 'Oesophageal atresia should be suspected in a newborn with', '["Frothy saliva, choking with feeds and inability to pass a nasogastric tube", "Blue hands only", "Normal feeding", "Yellow eyes only"]'::jsonb, 0, '✔ Frothy saliva, choking with feeds and inability to pass a nasogastric tube: Maternal polyhydramnios is common.

Why the other options are wrong:
✘ Normal feeding: Not suspicious.
✘ Yellow eyes only: Jaundice.
✘ Blue hands only: Acrocyanosis.'),
('GNS 312/321 · Child Health', 'Immunisation at 14 weeks in Nigeria includes', '["BCG", "Pentavalent 3, OPV3, PCV3 and IPV", "Measles 1", "Yellow fever"]'::jsonb, 1, '✔ Pentavalent 3, OPV3, PCV3 and IPV: The third doses complete the primary series.

Why the other options are wrong:
✘ Measles 1: 9 months.
✘ BCG: Birth.
✘ Yellow fever: 9 months.'),
('GNS 312/321 · Child Health', 'A child of 2 years who is not yet walking should be', '["Given only vitamins", "Referred for developmental assessment", "Forced to walk daily", "Considered normal"]'::jsonb, 1, '✔ Referred for developmental assessment: Walking usually starts by 12–18 months.

Why the other options are wrong:
✘ Considered normal: Delayed.
✘ Given only vitamins: Needs assessment.
✘ Forced to walk daily: Not the approach.'),
('GNS 312/321 · Child Health', 'Speech delay in a toddler should first be checked for', '["Hearing loss", "Vision only", "Height", "Teeth"]'::jsonb, 0, '✔ Hearing loss: Hearing problems are a common treatable cause.

Why the other options are wrong:
✘ Vision only: Hearing comes first.
✘ Teeth: Not the main cause.
✘ Height: Not related.'),
('GNS 312/321 · Child Health', 'Childhood obesity is best prevented by', '["Unlimited soft drinks", "Skipping breakfast", "Healthy family meals, limiting sugary drinks and snacks, and active play", "More screen time"]'::jsonb, 2, '✔ Healthy family meals, limiting sugary drinks and snacks, and active play: Screen time limits help.

Why the other options are wrong:
✘ Unlimited soft drinks: Increases obesity.
✘ More screen time: Increases inactivity.
✘ Skipping breakfast: Not helpful.'),
('GNS 312/321 · Child Health', 'Hand, foot and mouth disease in children presents with', '["Jaundice", "Bloody diarrhoea", "Stiff neck always", "Fever, mouth ulcers and a rash on hands and feet"]'::jsonb, 3, '✔ Fever, mouth ulcers and a rash on hands and feet: It is viral and usually mild.

Why the other options are wrong:
✘ Jaundice: Not typical.
✘ Bloody diarrhoea: Not typical.
✘ Stiff neck always: Not typical.'),
('GNS 312/321 · Child Health', 'Chickenpox in a child is managed with', '["Rest, fluids, paracetamol for fever, calamine for itching and keeping nails short", "Aspirin for fever", "Scratching the spots", "Antibiotics for all"]'::jsonb, 0, '✔ Rest, fluids, paracetamol for fever, calamine for itching and keeping nails short: Avoid aspirin.

Why the other options are wrong:
✘ Aspirin for fever: Risk of Reye''s syndrome.
✘ Antibiotics for all: Not needed unless secondary infection.
✘ Scratching the spots: Causes scarring.'),
('GNS 312/321 · Child Health', 'Rheumatic fever in children follows untreated', '["Streptococcal sore throat", "Common cold", "Measles", "Malaria"]'::jsonb, 0, '✔ Streptococcal sore throat: Penicillin treatment of strep throat prevents it.

Why the other options are wrong:
✘ Measles: Not linked.
✘ Malaria: Not linked.
✘ Common cold: Not linked.'),
('GNS 125–223 · Pharmacology', 'An agonist drug', '["Blocks a receptor without activating it", "Binds to a receptor and activates it", "Is always an antibiotic", "Has no effect on receptors"]'::jsonb, 1, '✔ Binds to a receptor and activates it: For example, salbutamol at beta-2 receptors.

Why the other options are wrong:
✘ Blocks a receptor without activating it: That is an antagonist.
✘ Has no effect on receptors: Not the meaning.
✘ Is always an antibiotic: Not the meaning.'),
('GNS 125–223 · Pharmacology', 'An antagonist drug', '["Binds to a receptor and blocks the action of the natural substance or agonist", "Is a vitamin", "Activates the receptor fully", "Increases hormone release always"]'::jsonb, 0, '✔ Binds to a receptor and blocks the action of the natural substance or agonist: For example, naloxone at opioid receptors.

Why the other options are wrong:
✘ Activates the receptor fully: That is an agonist.
✘ Increases hormone release always: Not the meaning.
✘ Is a vitamin: Not the meaning.'),
('GNS 125–223 · Pharmacology', 'Synergism means that two drugs together', '["Produce a greater effect than the sum of their separate effects", "Cancel each other", "Are the same drug", "Have no effect"]'::jsonb, 0, '✔ Produce a greater effect than the sum of their separate effects: For example, alcohol with sedatives.

Why the other options are wrong:
✘ Cancel each other: Antagonism.
✘ Have no effect: Not the meaning.
✘ Are the same drug: Not the meaning.'),
('GNS 125–223 · Pharmacology', 'The loading dose of a drug is', '["A dose given at discharge only", "A larger first dose to reach effective levels quickly", "An overdose", "The smallest possible dose"]'::jsonb, 1, '✔ A larger first dose to reach effective levels quickly: Followed by maintenance doses.

Why the other options are wrong:
✘ The smallest possible dose: Not the meaning.
✘ A dose given at discharge only: Not the meaning.
✘ An overdose: Not the meaning.'),
('GNS 125–223 · Pharmacology', 'Bioavailability refers to', '["The price of a drug", "How long a drug is stored", "The proportion of a drug that reaches the systemic circulation unchanged", "The drug''s colour"]'::jsonb, 2, '✔ The proportion of a drug that reaches the systemic circulation unchanged: IV drugs have 100%.

Why the other options are wrong:
✘ The price of a drug: Not the meaning.
✘ How long a drug is stored: Shelf life.
✘ The drug''s colour: Not the meaning.'),
('GNS 125–223 · Pharmacology', 'Drug allergies should be recorded', '["Never", "Clearly in the notes, on the drug chart and on an allergy wristband, with the reaction type", "Only verbally", "Only if severe"]'::jsonb, 1, '✔ Clearly in the notes, on the drug chart and on an allergy wristband, with the reaction type: Prevents re-exposure.

Why the other options are wrong:
✘ Only verbally: Unsafe.
✘ Only if severe: All should be recorded.
✘ Never: Unsafe.'),
('GNS 125–223 · Pharmacology', 'Look-alike sound-alike drugs cause errors; prevention includes', '["Storing them together for speed", "Skipping label checks", "Reading the label carefully, separating storage, and using tall-man lettering", "Guessing by package colour"]'::jsonb, 2, '✔ Reading the label carefully, separating storage, and using tall-man lettering: Double checks help.

Why the other options are wrong:
✘ Storing them together for speed: Increases errors.
✘ Guessing by package colour: Unsafe.
✘ Skipping label checks: Unsafe.'),
('GNS 125–223 · Pharmacology', 'High-alert medicines that need extra checks include', '["Saline flush only", "Vitamin C tablets", "Insulin, potassium chloride concentrate, anticoagulants, opioids and chemotherapy", "Simple emollient creams"]'::jsonb, 2, '✔ Insulin, potassium chloride concentrate, anticoagulants, opioids and chemotherapy: Errors cause serious harm.

Why the other options are wrong:
✘ Vitamin C tablets: Low risk.
✘ Saline flush only: Low risk.
✘ Simple emollient creams: Low risk.'),
('GNS 314 · Mental Health Nursing', 'Psychoeducation for families of patients with schizophrenia helps by', '["Replacing medication", "Blaming families for the illness", "Improving understanding of the illness, medication and early warning signs of relapse", "Isolating the patient"]'::jsonb, 2, '✔ Improving understanding of the illness, medication and early warning signs of relapse: It reduces relapse.

Why the other options are wrong:
✘ Blaming families for the illness: Harmful.
✘ Replacing medication: Not a replacement.
✘ Isolating the patient: Harmful.'),
('GNS 314 · Mental Health Nursing', 'Early warning signs of relapse in psychosis may include', '["Attending appointments", "Improved sleep and social activity", "Taking medication regularly", "Poor sleep, withdrawal, suspiciousness and stopping medication"]'::jsonb, 3, '✔ Poor sleep, withdrawal, suspiciousness and stopping medication: Early help prevents crisis.

Why the other options are wrong:
✘ Improved sleep and social activity: Not warning signs.
✘ Taking medication regularly: Protective.
✘ Attending appointments: Protective.'),
('GNS 314 · Mental Health Nursing', 'A crisis plan for a mental health service user describes', '["Nothing personal", "Warning signs, coping strategies, contacts and preferred treatment during a crisis", "Only the hospital''s address", "Punishments for relapse"]'::jsonb, 1, '✔ Warning signs, coping strategies, contacts and preferred treatment during a crisis: Made with the person when well.

Why the other options are wrong:
✘ Only the hospital''s address: Too narrow.
✘ Punishments for relapse: Not appropriate.
✘ Nothing personal: It is personalised.'),
('GNS 314 · Mental Health Nursing', 'Prayer camps that chain people with mental illness violate', '["School rules", "Nothing; it is effective treatment", "Human rights and the dignity of patients", "Only traffic laws"]'::jsonb, 2, '✔ Human rights and the dignity of patients: Community mental health care is the alternative.

Why the other options are wrong:
✘ Nothing; it is effective treatment: Harmful.
✘ Only traffic laws: Not relevant.
✘ School rules: Not relevant.'),
('GNS 314 · Mental Health Nursing', 'The recovery model in mental health focuses on', '["Removing all choice", "Hope, self-management and living a meaningful life with or without symptoms", "Only medication", "Lifelong hospital admission"]'::jsonb, 1, '✔ Hope, self-management and living a meaningful life with or without symptoms: The person leads their recovery.

Why the other options are wrong:
✘ Lifelong hospital admission: Not the model.
✘ Only medication: Too narrow.
✘ Removing all choice: Opposite.'),
('GST 310 · Management, Ethics & Professional Practice', 'SMART objectives are', '["Short, Many, Active, Random, Timed", "Simple, Modern, Attractive, Rapid, Tidy", "Safe, Medical, Accurate, Reliable, Tested", "Specific, Measurable, Achievable, Realistic and Time-bound"]'::jsonb, 3, '✔ Specific, Measurable, Achievable, Realistic and Time-bound: Used in planning care and services.

Why the other options are wrong:
✘ Simple, Modern, Attractive, Rapid, Tidy: Not SMART.
✘ Safe, Medical, Accurate, Reliable, Tested: Not SMART.
✘ Short, Many, Active, Random, Timed: Not SMART.'),
('GST 310 · Management, Ethics & Professional Practice', 'A ward audit of hand hygiene compliance is an example of', '["Budgeting", "Disciplinary action", "Quality monitoring", "Research to create new theory"]'::jsonb, 2, '✔ Quality monitoring: Results are fed back to improve practice.

Why the other options are wrong:
✘ Disciplinary action: Not its purpose.
✘ Research to create new theory: It measures practice.
✘ Budgeting: Not budgeting.'),
('GST 310 · Management, Ethics & Professional Practice', 'The PDSA cycle in quality improvement stands for', '["Pay, Discuss, Sign, Approve", "Prepare, Deliver, Stop, Assess", "Plan, Do, Study, Act", "Prevent, Detect, Solve, Audit"]'::jsonb, 2, '✔ Plan, Do, Study, Act: Small tests of change are repeated.

Why the other options are wrong:
✘ Prepare, Deliver, Stop, Assess: Not PDSA.
✘ Pay, Discuss, Sign, Approve: Not PDSA.
✘ Prevent, Detect, Solve, Audit: Not PDSA.'),
('GST 310 · Management, Ethics & Professional Practice', 'Patient satisfaction surveys help managers to', '["Understand patients'' experiences and improve services", "Punish staff", "Increase fees only", "Avoid complaints by hiding them"]'::jsonb, 0, '✔ Understand patients'' experiences and improve services: Feedback guides change.

Why the other options are wrong:
✘ Punish staff: Not the purpose.
✘ Increase fees only: Not the purpose.
✘ Avoid complaints by hiding them: Not the purpose.'),
('GST 310 · Management, Ethics & Professional Practice', 'A complaint from a patient should be handled by', '["Threatening the patient", "Ignoring it", "Listening, apologising where appropriate, investigating fairly and responding in time", "Destroying the complaint"]'::jsonb, 2, '✔ Listening, apologising where appropriate, investigating fairly and responding in time: Learning prevents repeats.

Why the other options are wrong:
✘ Ignoring it: Worsens trust.
✘ Threatening the patient: Unprofessional.
✘ Destroying the complaint: Unethical.'),
('GST 310 · Management, Ethics & Professional Practice', 'Mentorship of student nurses involves', '["Humiliating students", "Using students as unpaid cleaners only", "Leaving students unsupervised with complex tasks", "Teaching, supervising, assessing and supporting students in practice"]'::jsonb, 3, '✔ Teaching, supervising, assessing and supporting students in practice: Mentors model professional behaviour.

Why the other options are wrong:
✘ Using students as unpaid cleaners only: Not mentorship.
✘ Leaving students unsupervised with complex tasks: Unsafe.
✘ Humiliating students: Harmful.'),
('GST 310 · Management, Ethics & Professional Practice', 'The nursing workforce shortage (brain drain) in Nigeria can be addressed by', '["Ignoring the problem", "Increasing unpaid overtime", "Banning nursing training", "Better pay and conditions, career development, safe staffing and recognition"]'::jsonb, 3, '✔ Better pay and conditions, career development, safe staffing and recognition: Retention policies matter.

Why the other options are wrong:
✘ Ignoring the problem: Worsens it.
✘ Banning nursing training: Worsens it.
✘ Increasing unpaid overtime: Worsens burnout.'),
('GNS 124 · Microbiology & Infection Control', 'Antimicrobial stewardship aims to', '["Use the broadest antibiotic always", "Give antibiotics to every patient", "Ban all antibiotics", "Use antibiotics only when needed, with the right drug, dose and duration"]'::jsonb, 3, '✔ Use antibiotics only when needed, with the right drug, dose and duration: It slows resistance.

Why the other options are wrong:
✘ Give antibiotics to every patient: Increases resistance.
✘ Ban all antibiotics: Not the aim.
✘ Use the broadest antibiotic always: Increases resistance.'),
('GNS 124 · Microbiology & Infection Control', 'An outbreak of diarrhoea on a ward should be managed by', '["Ignoring it", "Isolating or cohorting cases, reinforcing hand hygiene and cleaning, and informing infection control", "Moving patients around freely", "Using alcohol rub only for norovirus"]'::jsonb, 1, '✔ Isolating or cohorting cases, reinforcing hand hygiene and cleaning, and informing infection control: Stop admissions if advised.

Why the other options are wrong:
✘ Ignoring it: Spreads.
✘ Moving patients around freely: Spreads.
✘ Using alcohol rub only for norovirus: Soap and water are better for some organisms.'),
('GNS 124 · Microbiology & Infection Control', 'Cohort nursing means', '["Grouping patients with the same infection together, cared for by dedicated staff", "Nursing only in the community", "Training nurses in groups", "Mixing infected and uninfected patients"]'::jsonb, 0, '✔ Grouping patients with the same infection together, cared for by dedicated staff: Used when single rooms are lacking.

Why the other options are wrong:
✘ Mixing infected and uninfected patients: Spreads infection.
✘ Nursing only in the community: Not the meaning.
✘ Training nurses in groups: Not the meaning.'),
('GNS 124 · Microbiology & Infection Control', 'Spillage of blood on the floor should be cleaned by', '["Wearing gloves, covering with absorbent material and applying chlorine (e.g. 1% for large spills), then cleaning", "Using bare hands", "Leaving it to dry", "Wiping with a dry cloth only"]'::jsonb, 0, '✔ Wearing gloves, covering with absorbent material and applying chlorine (e.g. 1% for large spills), then cleaning: Follow the spill policy.

Why the other options are wrong:
✘ Wiping with a dry cloth only: Inadequate.
✘ Leaving it to dry: Hazard.
✘ Using bare hands: Unsafe.'),
('GNS 124 · Microbiology & Infection Control', 'Terminal cleaning of a room means', '["Cleaning only the bin", "Cleaning the corridor", "Thorough cleaning and disinfection after an infectious patient is discharged", "Cleaning during visiting hours only"]'::jsonb, 2, '✔ Thorough cleaning and disinfection after an infectious patient is discharged: Prepares it for the next patient.

Why the other options are wrong:
✘ Cleaning only the bin: Too limited.
✘ Cleaning during visiting hours only: Not the meaning.
✘ Cleaning the corridor: Not the meaning.'),
('GNS 124 · Microbiology & Infection Control', 'Gloves do not replace hand hygiene because', '["Gloves can have tiny holes and hands get contaminated when removing them", "Gloves kill germs", "Hands never get dirty under gloves", "Gloves sterilise hands"]'::jsonb, 0, '✔ Gloves can have tiny holes and hands get contaminated when removing them: Clean hands after glove removal.

Why the other options are wrong:
✘ Gloves sterilise hands: Not true.
✘ Hands never get dirty under gloves: Not true.
✘ Gloves kill germs: Not true.'),
('GNS 315 · Emergency & Disaster Nursing', 'Building collapse rescue victims may develop crush syndrome after release; first responders should', '["Start IV fluids before or at release where possible and monitor for high potassium", "Give potassium", "Restrict fluids", "Release them and walk them home"]'::jsonb, 0, '✔ Start IV fluids before or at release where possible and monitor for high potassium: Kidney failure and arrhythmia are risks.

Why the other options are wrong:
✘ Release them and walk them home: Dangerous.
✘ Restrict fluids: Worsens kidney injury.
✘ Give potassium: Dangerous.'),
('GNS 315 · Emergency & Disaster Nursing', 'In a stampede or crowd crush, the main cause of death is', '["Poisoning", "Compression asphyxia", "Drowning", "Burns"]'::jsonb, 1, '✔ Compression asphyxia: People cannot breathe when crushed.

Why the other options are wrong:
✘ Burns: Not typical.
✘ Drowning: Not typical.
✘ Poisoning: Not typical.'),
('GNS 315 · Emergency & Disaster Nursing', 'The emergency department triage category for a patient with chest pain and sweating is', '["Routine next week", "Discharge without assessment", "Very urgent or emergency, seen immediately", "Non-urgent"]'::jsonb, 2, '✔ Very urgent or emergency, seen immediately: Possible heart attack.

Why the other options are wrong:
✘ Non-urgent: Dangerous.
✘ Routine next week: Dangerous.
✘ Discharge without assessment: Dangerous.'),
('GNS 315 · Emergency & Disaster Nursing', 'During a terrorist bomb blast response, health workers should prioritise', '["Taking photographs", "Entering an unsafe scene alone", "Treating minor cuts first", "Scene safety, triage and treatment of life-threatening injuries"]'::jsonb, 3, '✔ Scene safety, triage and treatment of life-threatening injuries: Secondary devices may be present.

Why the other options are wrong:
✘ Taking photographs: Not a priority.
✘ Treating minor cuts first: Not the priority.
✘ Entering an unsafe scene alone: Dangerous.'),
('GNS 112/227 · Nutrition & Dietetics', 'A good source of vitamin A for children in Nigeria is', '["Sugar", "Red palm oil, dark green leafy vegetables, carrots, mango and liver", "Cassava flour", "White rice"]'::jsonb, 1, '✔ Red palm oil, dark green leafy vegetables, carrots, mango and liver: Prevents night blindness.

Why the other options are wrong:
✘ White rice: Poor source.
✘ Sugar: No vitamin A.
✘ Cassava flour: Poor source.'),
('GNS 112/227 · Nutrition & Dietetics', 'Moringa leaves are valued because they are rich in', '["Sugar only", "Alcohol", "Vitamins A and C, calcium, iron and protein", "Only water"]'::jsonb, 2, '✔ Vitamins A and C, calcium, iron and protein: A useful local food.

Why the other options are wrong:
✘ Alcohol: Not true.
✘ Only water: Not true.
✘ Sugar only: Not true.'),
('GNS 112/227 · Nutrition & Dietetics', 'Kosher, halal and vegetarian diets in hospital should be', '["Respected and provided where possible", "Ignored", "Forced to change", "Mocked"]'::jsonb, 0, '✔ Respected and provided where possible: Religious and cultural needs are part of holistic care.

Why the other options are wrong:
✘ Ignored: Disrespectful.
✘ Mocked: Unprofessional.
✘ Forced to change: Unethical.'),
('GNS 112/227 · Nutrition & Dietetics', 'Patients with dysphagia may need thickened fluids because', '["Thin fluids move fast and are easily aspirated", "Thin fluids are unsafe for everyone", "Thick fluids taste better", "It speeds digestion"]'::jsonb, 0, '✔ Thin fluids move fast and are easily aspirated: The speech therapist sets the consistency.

Why the other options are wrong:
✘ Thick fluids taste better: Not the reason.
✘ Thin fluids are unsafe for everyone: Not the reason.
✘ It speeds digestion: Not the reason.'),
('GNS 110–220 · Anatomy & Physiology', 'The pharynx is shared by', '["The respiratory and digestive systems", "The urinary and digestive systems", "The reproductive and urinary systems only", "The nervous and muscular systems"]'::jsonb, 0, '✔ The respiratory and digestive systems: The epiglottis closes the larynx during swallowing.

Why the other options are wrong:
✘ The urinary and digestive systems: Not correct.
✘ The nervous and muscular systems: Not correct.
✘ The reproductive and urinary systems only: Not correct.'),
('GNS 110–220 · Anatomy & Physiology', 'The epiglottis prevents', '["Air from entering the lungs", "Food from entering the larynx and trachea during swallowing", "Urine leakage", "Bile from entering the gut"]'::jsonb, 1, '✔ Food from entering the larynx and trachea during swallowing: Failure causes aspiration.

Why the other options are wrong:
✘ Air from entering the lungs: Not its role.
✘ Bile from entering the gut: Not its role.
✘ Urine leakage: Not its role.'),
('GNS 110–220 · Anatomy & Physiology', 'The right lung has', '["Three lobes; the left lung has two", "One lobe", "Five lobes", "Two lobes; the left has three"]'::jsonb, 0, '✔ Three lobes; the left lung has two: The left has the cardiac notch.

Why the other options are wrong:
✘ Two lobes; the left has three: Reversed.
✘ One lobe: Not correct.
✘ Five lobes: Not correct.'),
('GNS 110–220 · Anatomy & Physiology', 'The right main bronchus is', '["Horizontal", "Narrower than the left", "Absent", "Wider, shorter and more vertical than the left, so inhaled objects usually enter it"]'::jsonb, 3, '✔ Wider, shorter and more vertical than the left, so inhaled objects usually enter it: Aspiration pneumonia often affects the right lung.

Why the other options are wrong:
✘ Narrower than the left: Opposite.
✘ Absent: Not true.
✘ Horizontal: Not correct.'),
('GNS 110–220 · Anatomy & Physiology', 'The liver receives blood from the', '["Pulmonary artery", "Carotid artery", "Renal artery", "Hepatic artery and the hepatic portal vein"]'::jsonb, 3, '✔ Hepatic artery and the hepatic portal vein: The portal vein brings nutrient-rich blood from the gut.

Why the other options are wrong:
✘ Pulmonary artery: Not correct.
✘ Renal artery: Not correct.
✘ Carotid artery: Not correct.'),
('GST 110–321 · General Studies', 'The word "contraindication" means', '["A reason to give a treatment", "A drug interaction", "A reason not to give a treatment", "A side effect"]'::jsonb, 2, '✔ A reason not to give a treatment: For example, ergometrine in hypertension.

Why the other options are wrong:
✘ A reason to give a treatment: That is an indication.
✘ A side effect: Different.
✘ A drug interaction: Different.'),
('GST 110–321 · General Studies', '"Prognosis" means', '["The treatment", "Identifying the disease", "The likely outcome of a disease", "The cause of disease"]'::jsonb, 2, '✔ The likely outcome of a disease: Different from diagnosis.

Why the other options are wrong:
✘ Identifying the disease: Diagnosis.
✘ The cause of disease: Aetiology.
✘ The treatment: Therapy.'),
('GST 110–321 · General Studies', '"Aetiology" refers to', '["The cure", "The cause of a disease", "The signs", "The outcome"]'::jsonb, 1, '✔ The cause of a disease: For example, H. pylori in peptic ulcer.

Why the other options are wrong:
✘ The outcome: Prognosis.
✘ The signs: Clinical features.
✘ The cure: Treatment.'),
('GST 110–321 · General Studies', 'An idiopathic condition is one', '["That is inherited only", "Caused by infection always", "Whose cause is unknown", "Caused by a doctor"]'::jsonb, 2, '✔ Whose cause is unknown: For example, idiopathic thrombocytopenic purpura.

Why the other options are wrong:
✘ Caused by a doctor: Iatrogenic.
✘ Caused by infection always: Not the meaning.
✘ That is inherited only: Not the meaning.'),
('GST 110–321 · General Studies', 'Iatrogenic illness is', '["Illness caused by genes", "Illness caused by medical treatment or procedures", "Illness with unknown cause", "Illness caused by worms"]'::jsonb, 1, '✔ Illness caused by medical treatment or procedures: For example, drug side effects.

Why the other options are wrong:
✘ Illness with unknown cause: Idiopathic.
✘ Illness caused by genes: Hereditary.
✘ Illness caused by worms: Not the meaning.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Hypertensive patients should be taught to measure blood pressure at home by', '["Standing and talking", "Sitting quietly for 5 minutes, arm supported at heart level, using the right cuff size, and recording readings", "Measuring right after exercise", "Using any cuff size"]'::jsonb, 1, '✔ Sitting quietly for 5 minutes, arm supported at heart level, using the right cuff size, and recording readings: Avoid caffeine and smoking 30 minutes before.

Why the other options are wrong:
✘ Measuring right after exercise: Gives false highs.
✘ Using any cuff size: Inaccurate.
✘ Standing and talking: Inaccurate.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A patient with diabetes should check feet daily for', '["Cuts, blisters, colour change, swelling and infection, using a mirror if needed", "Hair growth only", "Shoe colour", "Nothing; feet are not affected"]'::jsonb, 0, '✔ Cuts, blisters, colour change, swelling and infection, using a mirror if needed: Early care prevents ulcers.

Why the other options are wrong:
✘ Hair growth only: Not the purpose.
✘ Nothing; feet are not affected: They are at risk.
✘ Shoe colour: Not relevant.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Sick-day advice for a patient on metformin and SGLT2 inhibitors with vomiting includes', '["Temporarily stopping these drugs as advised and seeking help if unable to keep fluids down", "Stopping all fluids", "Doubling the doses", "Ignoring vomiting"]'::jsonb, 0, '✔ Temporarily stopping these drugs as advised and seeking help if unable to keep fluids down: They raise risk of acidosis and dehydration.

Why the other options are wrong:
✘ Doubling the doses: Dangerous.
✘ Stopping all fluids: Dangerous.
✘ Ignoring vomiting: Risky.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A patient newly started on insulin needs teaching about', '["Injecting into the same spot always", "Injection technique, site rotation, storage, glucose monitoring and hypoglycaemia treatment", "Only the colour of the pen", "Never checking glucose"]'::jsonb, 1, '✔ Injection technique, site rotation, storage, glucose monitoring and hypoglycaemia treatment: Safe self-management.

Why the other options are wrong:
✘ Only the colour of the pen: Insufficient.
✘ Injecting into the same spot always: Causes lipohypertrophy.
✘ Never checking glucose: Unsafe.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Signs of a urinary tract infection in a catheterised patient include', '["Increased energy", "Fever, cloudy foul urine, suprapubic pain or new confusion", "Clear urine with no symptoms only", "Better appetite"]'::jsonb, 1, '✔ Fever, cloudy foul urine, suprapubic pain or new confusion: Report and send a sample from the catheter port.

Why the other options are wrong:
✘ Clear urine with no symptoms only: Not infection.
✘ Better appetite: Not a sign.
✘ Increased energy: Not a sign.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A urine sample from a catheter should be taken from', '["The drainage bag tap", "By disconnecting the catheter", "The floor", "The sampling port using aseptic technique, not from the drainage bag"]'::jsonb, 3, '✔ The sampling port using aseptic technique, not from the drainage bag: Bag urine is contaminated.

Why the other options are wrong:
✘ The drainage bag tap: Contaminated.
✘ By disconnecting the catheter: Breaks the closed system.
✘ The floor: Not appropriate.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Bladder training for urge incontinence involves', '["Gradually increasing the time between voids according to a schedule", "Drinking very little", "Voiding every 10 minutes forever", "Using a permanent catheter first"]'::jsonb, 0, '✔ Gradually increasing the time between voids according to a schedule: Combined with pelvic floor exercises.

Why the other options are wrong:
✘ Drinking very little: Concentrated urine irritates the bladder.
✘ Using a permanent catheter first: Last resort.
✘ Voiding every 10 minutes forever: Not training.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Benign paroxysmal positional vertigo causes', '["Chest pain", "Brief spinning episodes with head movements", "Continuous vertigo with deafness always", "Fever"]'::jsonb, 1, '✔ Brief spinning episodes with head movements: Repositioning manoeuvres (e.g. Epley) help.

Why the other options are wrong:
✘ Continuous vertigo with deafness always: Different conditions.
✘ Chest pain: Not related.
✘ Fever: Not related.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A patient with severe vomiting is at risk of', '["Metabolic acidosis always", "High potassium always", "Dehydration, low potassium and metabolic alkalosis", "Weight gain"]'::jsonb, 2, '✔ Dehydration, low potassium and metabolic alkalosis: Replace fluids and electrolytes.

Why the other options are wrong:
✘ High potassium always: Usually low.
✘ Metabolic acidosis always: Usually alkalosis.
✘ Weight gain: Not typical.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Peptic ulcer patients should avoid', '["Regular meals", "Prescribed PPIs", "All fruit", "NSAIDs, smoking and excess alcohol"]'::jsonb, 3, '✔ NSAIDs, smoking and excess alcohol: These damage the stomach lining.

Why the other options are wrong:
✘ All fruit: Not necessary.
✘ Regular meals: Not necessary.
✘ Prescribed PPIs: These help.'),
('GNS 122–320 · Medical-Surgical Nursing', 'After a colonoscopy with polyp removal, the patient should report', '["Passing wind", "Hunger", "Mild bloating for a few hours", "Heavy rectal bleeding, severe abdominal pain or fever"]'::jsonb, 3, '✔ Heavy rectal bleeding, severe abdominal pain or fever: Signs of bleeding or perforation.

Why the other options are wrong:
✘ Passing wind: Normal.
✘ Mild bloating for a few hours: Common.
✘ Hunger: Normal.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Lumbar disc prolapse may cause', '["Chest pain", "Eye pain", "Back pain radiating down the leg (sciatica), with numbness or weakness", "Headache only"]'::jsonb, 2, '✔ Back pain radiating down the leg (sciatica), with numbness or weakness: Red flags need urgent review.

Why the other options are wrong:
✘ Headache only: Not typical.
✘ Chest pain: Not typical.
✘ Eye pain: Not typical.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Cauda equina syndrome is an emergency presenting with', '["Itchy skin", "Fever only", "Saddle numbness, bladder or bowel dysfunction and leg weakness", "Mild back stiffness only"]'::jsonb, 2, '✔ Saddle numbness, bladder or bowel dysfunction and leg weakness: Needs urgent MRI and surgery.

Why the other options are wrong:
✘ Mild back stiffness only: Not this syndrome.
✘ Itchy skin: Not related.
✘ Fever only: Not related.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A Colles'' fracture is a fracture of the', '["Distal radius, typically after a fall on an outstretched hand", "Ankle", "Skull", "Femoral neck"]'::jsonb, 0, '✔ Distal radius, typically after a fall on an outstretched hand: Common in older women with osteoporosis.

Why the other options are wrong:
✘ Femoral neck: Different.
✘ Skull: Different.
✘ Ankle: Different.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Scaphoid fracture is important to recognise because', '["It never causes problems", "It is in the foot", "Poor blood supply can lead to avascular necrosis if missed", "It always heals in a day"]'::jsonb, 2, '✔ Poor blood supply can lead to avascular necrosis if missed: Tenderness in the anatomical snuffbox is a sign.

Why the other options are wrong:
✘ It never causes problems: Not true.
✘ It always heals in a day: Not true.
✘ It is in the foot: It is in the wrist.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A patient with a below-knee plaster cast should be advised to', '["Get it wet freely", "Push a stick inside to scratch", "Keep it dry, elevate the leg, move the toes and report pain, numbness or tightness", "Ignore swelling"]'::jsonb, 2, '✔ Keep it dry, elevate the leg, move the toes and report pain, numbness or tightness: Never push objects inside to scratch.

Why the other options are wrong:
✘ Push a stick inside to scratch: Damages skin.
✘ Get it wet freely: Weakens the cast.
✘ Ignore swelling: Risky.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A patient with a newly diagnosed HIV infection and TB should usually', '["Delay both for a year", "Stop TB treatment for ART", "Start TB treatment first, then ART within the timeline guidelines recommend", "Never start ART"]'::jsonb, 2, '✔ Start TB treatment first, then ART within the timeline guidelines recommend: Usually within 2–8 weeks.

Why the other options are wrong:
✘ Never start ART: Harmful.
✘ Stop TB treatment for ART: Harmful.
✘ Delay both for a year: Harmful.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Immune reconstitution inflammatory syndrome (IRIS) is', '["An allergy to food", "A type of cancer", "Failure of ART always", "A worsening of an infection''s symptoms soon after starting ART as immunity recovers"]'::jsonb, 3, '✔ A worsening of an infection''s symptoms soon after starting ART as immunity recovers: It is managed without stopping ART in most cases.

Why the other options are wrong:
✘ Failure of ART always: Not the meaning.
✘ An allergy to food: Not related.
✘ A type of cancer: Not related.');

insert into public.questions (id, topic, source, q, opts, ans_idx, exp, category, category_icon, is_active, is_legacy, programme)
select (select coalesce(max(id), 0) from public.questions) + row_number() over (order by d.n),
       d.category, 'General Nursing Practice Bank 7 (Dec 2026)', d.q, d.opts, d.ans_idx, d.exp, d.category, '', true, false, 'gen'
  from pn_new d
 where not exists (
   select 1 from public.questions y
    where y.programme = 'gen' and y.q = d.q
 );

insert into public.questions (id, topic, source, q, opts, ans_idx, exp, category, category_icon, is_active, is_legacy, programme)
select (select coalesce(max(id), 0) from public.questions) + row_number() over (order by d.n),
       d.category, 'General Nursing Practice Bank 7 (Dec 2026)', d.q, d.opts, d.ans_idx, d.exp, d.category, '', true, false, 'mid'
  from pn_new d
 where d.category like 'Midwifery · %' and not exists (
   select 1 from public.questions y
    where y.programme = 'mid' and y.q = d.q
 );

select programme, count(*) as council_qa_questions
  from public.questions
 where programme in ('gen','mid') and source = 'General Nursing Practice Bank 7 (Dec 2026)'
 group by programme order by programme;

commit;
