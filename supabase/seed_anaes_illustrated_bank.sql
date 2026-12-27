-- Anaesthesia Nursing: practice questions for the "Anaesthesia Nursing Illustrated" lessons
-- (73 questions). Each explanation says why the right answer is right and why each wrong option is wrong.
-- Run in the Supabase SQL editor. Safe to run more than once: a question already in the
-- Anaesthesia bank (same wording) is skipped. Only the Anaesthesia app sees these.
--   NAP 411 · Fundamentals of Nursing Anaesthesia: 10
--   NAP 413 · Applied Pharmacology I: 11
--   NAP 414 · Nursing Anaesthesia Practice: 14
--   NAP 421 · Applied Pharmacology II: 12
--   NAP 423 · General Anaesthesia I: 10
--   NAP 424 · Resuscitation & Intensive Care: 10
--   NAP 432 · General Anaesthesia II: 6
set lock_timeout = '10s';
begin;
create temporary table pn_new (n serial, category text, q text, opts jsonb, ans_idx int, exp text) on commit drop;
insert into pn_new (category, q, opts, ans_idx, exp) values
('NAP 411 · Fundamentals of Nursing Anaesthesia', 'A patient with poorly controlled diabetes and morbid obesity is listed for surgery. What is the ASA grade?', '["ASA III", "ASA I", "ASA V", "ASA II"]'::jsonb, 0, '✔ ASA III: ASA III is severe systemic disease, which includes poorly controlled diabetes and morbid obesity.

Why the other options are wrong:
✘ ASA I: ASA I is a normal healthy patient with no systemic disease.
✘ ASA II: ASA II is mild, well-controlled systemic disease such as controlled hypertension.
✘ ASA V: ASA V is a moribund patient not expected to survive without the operation.'),
('NAP 411 · Fundamentals of Nursing Anaesthesia', 'What does the letter "E" added to an ASA grade indicate?', '["The operation is an emergency", "The patient has epilepsy", "The patient is elderly", "Epidural anaesthesia is planned"]'::jsonb, 0, '✔ The operation is an emergency: The suffix E marks emergency surgery, which carries extra risk, for example ASA III E.

Why the other options are wrong:
✘ The patient has epilepsy: E does not refer to any disease; it refers to the urgency of surgery.
✘ The patient is elderly: Age alone is not shown by a letter in the ASA system.
✘ Epidural anaesthesia is planned: The ASA grade does not describe the anaesthetic technique.'),
('NAP 411 · Fundamentals of Nursing Anaesthesia', 'A patient who is brain-dead and listed for organ donation is graded as', '["ASA V", "ASA VI", "ASA III E", "ASA IV"]'::jsonb, 1, '✔ ASA VI: ASA VI is a declared brain-dead patient whose organs are being removed for donation.

Why the other options are wrong:
✘ ASA V: ASA V is a moribund patient who is still alive but not expected to survive without surgery.
✘ ASA IV: ASA IV is severe disease that is a constant threat to life.
✘ ASA III E: This describes severe systemic disease having emergency surgery, not a donor.'),
('NAP 411 · Fundamentals of Nursing Anaesthesia', 'Under the usual adult fasting guidelines, how long before elective surgery should solid food be stopped?', '["12 hours", "6 hours", "4 hours", "2 hours"]'::jsonb, 1, '✔ 6 hours: A light meal or solid food is stopped 6 hours before; fatty meals may need 8 hours.

Why the other options are wrong:
✘ 2 hours: 2 hours applies to clear fluids, not food.
✘ 4 hours: 4 hours applies to breast milk in infants.
✘ 12 hours: Fasting from midnight or 12 hours is outdated and causes dehydration and hypoglycaemia.'),
('NAP 411 · Fundamentals of Nursing Anaesthesia', 'An infant is breastfed. What is the minimum fasting time from breast milk before anaesthesia?', '["8 hours", "6 hours", "4 hours", "2 hours"]'::jsonb, 2, '✔ 4 hours: Breast milk empties from the stomach faster than formula, so 4 hours is the usual limit.

Why the other options are wrong:
✘ 2 hours: 2 hours is for clear fluids.
✘ 6 hours: 6 hours is for formula, cow''s milk and light meals.
✘ 8 hours: 8 hours is for fatty or heavy meals.'),
('NAP 411 · Fundamentals of Nursing Anaesthesia', 'Why is prolonged fasting before surgery harmful, especially in children?', '["It makes intubation more difficult", "It causes dehydration, hypoglycaemia and hypotension at induction", "It increases the risk of malignant hyperthermia", "It increases the stomach volume"]'::jsonb, 1, '✔ It causes dehydration, hypoglycaemia and hypotension at induction: Over-long fasting dries the patient out and lowers blood sugar, so induction drops BP more.

Why the other options are wrong:
✘ It increases the stomach volume: Longer fasting does not increase gastric volume; it is the reason fasting is used.
✘ It makes intubation more difficult: Fasting time does not change airway anatomy.
✘ It increases the risk of malignant hyperthermia: MH is genetic and triggered by drugs, not by fasting.'),
('NAP 411 · Fundamentals of Nursing Anaesthesia', 'Which finding on airway assessment predicts a difficult intubation?', '["Mouth opening of three finger-breadths", "Thyromental distance of less than 6 cm", "Mallampati class I", "Full neck extension"]'::jsonb, 1, '✔ Thyromental distance of less than 6 cm: A short thyromental distance means the larynx sits anterior and is hard to see.

Why the other options are wrong:
✘ Mouth opening of three finger-breadths: Three finger-breadths is normal mouth opening.
✘ Mallampati class I: Class I, where the whole uvula and pillars are seen, predicts an easy intubation.
✘ Full neck extension: Good neck movement makes laryngoscopy easier.'),
('NAP 411 · Fundamentals of Nursing Anaesthesia', 'In Mallampati class IV, what can be seen with the mouth open and tongue out?', '["Only the hard palate", "The soft palate, fauces, uvula and pillars", "The soft palate and the base of the uvula", "The soft palate, fauces and uvula"]'::jsonb, 0, '✔ Only the hard palate: Class IV shows the hard palate only and predicts a difficult intubation.

Why the other options are wrong:
✘ The soft palate, fauces, uvula and pillars: This is class I.
✘ The soft palate, fauces and uvula: This is class II.
✘ The soft palate and the base of the uvula: This is class III.'),
('NAP 411 · Fundamentals of Nursing Anaesthesia', 'Which question in the pre-anaesthetic history helps detect a risk of malignant hyperthermia?', '["Has any family member had a serious problem with an anaesthetic?", "Have you had a cough recently?", "Do you have any allergy to penicillin?", "When did you last pass urine?"]'::jsonb, 0, '✔ Has any family member had a serious problem with an anaesthetic?: MH is inherited, so a family history of anaesthetic reactions is a warning sign.

Why the other options are wrong:
✘ Do you have any allergy to penicillin?: Penicillin allergy is important but not related to MH.
✘ Have you had a cough recently?: A recent cough matters for the airway but not for MH.
✘ When did you last pass urine?: This is part of preparation, not MH screening.'),
('NAP 411 · Fundamentals of Nursing Anaesthesia', 'Which pre-operative test is especially important in Nigerian patients before anaesthesia?', '["Lumbar puncture", "Routine skull X-ray", "Haemoglobin genotype (sickling test)", "Thyroid function in every patient"]'::jsonb, 2, '✔ Haemoglobin genotype (sickling test): Sickle cell disease is common, and hypoxia, cold and dehydration under anaesthesia can trigger a crisis.

Why the other options are wrong:
✘ Routine skull X-ray: A skull X-ray is not a routine pre-anaesthetic test.
✘ Thyroid function in every patient: Thyroid tests are done only when the history suggests disease.
✘ Lumbar puncture: Lumbar puncture is not a pre-anaesthetic investigation.'),
('NAP 414 · Nursing Anaesthesia Practice', 'What is the gold standard to confirm that an endotracheal tube is in the trachea?', '["Listening over the chest only", "A sustained capnography (end-tidal CO₂) trace", "A normal pulse oximeter reading", "Misting of the tube"]'::jsonb, 1, '✔ A sustained capnography (end-tidal CO₂) trace: A repeated CO₂ waveform proves gas is coming from the lungs; no trace means the tube is in the wrong place.

Why the other options are wrong:
✘ Misting of the tube: Misting can happen with an oesophageal tube and is not reliable.
✘ Listening over the chest only: Breath sounds can be misleading; they support but do not prove placement.
✘ A normal pulse oximeter reading: SpO₂ can stay normal for minutes after oesophageal intubation because of pre-oxygenation.'),
('NAP 414 · Nursing Anaesthesia Practice', 'Immediately after intubation, no CO₂ waveform appears on the capnograph. What is the most likely cause?', '["Hypoventilation", "Malignant hyperthermia", "Light anaesthesia", "Oesophageal intubation"]'::jsonb, 3, '✔ Oesophageal intubation: "No trace, wrong place": the tube must be assumed to be in the oesophagus until proved otherwise.

Why the other options are wrong:
✘ Malignant hyperthermia: MH raises end-tidal CO₂; it does not cause a flat trace.
✘ Hypoventilation: Hypoventilation raises the CO₂ value; it still shows a trace.
✘ Light anaesthesia: Light anaesthesia does not abolish the CO₂ trace.'),
('NAP 414 · Nursing Anaesthesia Practice', 'Which is a safety feature that prevents the wrong medical gas cylinder being fitted to the anaesthetic machine?', '["The vaporiser filler", "The adjustable pressure-limiting valve", "The pin-index system", "The scavenging system"]'::jsonb, 2, '✔ The pin-index system: Each gas cylinder has pins in a unique position, so only the right cylinder fits the yoke.

Why the other options are wrong:
✘ The vaporiser filler: The filler prevents the wrong volatile liquid, not the wrong gas cylinder.
✘ The scavenging system: Scavenging removes waste gases; it does not check cylinders.
✘ The adjustable pressure-limiting valve: The APL valve controls pressure in the breathing system.'),
('NAP 414 · Nursing Anaesthesia Practice', 'What must always be available in theatre in case of oxygen pipeline or machine failure?', '["An extra diathermy plate", "A second scavenging hose", "A self-inflating bag and a spare oxygen cylinder", "A spare vaporiser"]'::jsonb, 2, '✔ A self-inflating bag and a spare oxygen cylinder: These allow ventilation with air or oxygen if the machine supply fails.

Why the other options are wrong:
✘ A spare vaporiser: A vaporiser cannot deliver oxygen.
✘ A second scavenging hose: Scavenging does not supply gas to the patient.
✘ An extra diathermy plate: Diathermy is unrelated to gas failure.'),
('NAP 414 · Nursing Anaesthesia Practice', 'What is the purpose of the scavenging system on an anaesthetic machine?', '["To remove waste anaesthetic gases from theatre to protect staff", "To absorb carbon dioxide from the breathing system", "To warm and humidify the inspired gases", "To add oxygen when the patient is hypoxic"]'::jsonb, 0, '✔ To remove waste anaesthetic gases from theatre to protect staff: Scavenging carries exhaled anaesthetic gases out of the theatre.

Why the other options are wrong:
✘ To add oxygen when the patient is hypoxic: Scavenging does not deliver oxygen.
✘ To warm and humidify the inspired gases: Humidifiers and heat-moisture exchangers do this.
✘ To absorb carbon dioxide from the breathing system: Soda lime absorbs CO₂ in a circle system.'),
('NAP 414 · Nursing Anaesthesia Practice', 'Which of the following is part of minimum monitoring during general anaesthesia?', '["Intracranial pressure", "Capnography", "Arterial blood gas every 15 minutes", "Central venous pressure"]'::jsonb, 1, '✔ Capnography: Minimum monitoring is SpO₂, ECG, NIBP, capnography and gas analysis, with a trained practitioner present.

Why the other options are wrong:
✘ Central venous pressure: CVP is invasive monitoring used only in selected cases.
✘ Intracranial pressure: ICP monitoring is used only in special neurosurgical cases.
✘ Arterial blood gas every 15 minutes: ABGs are taken when indicated, not as minimum monitoring.'),
('NAP 414 · Nursing Anaesthesia Practice', 'A sudden fall of end-tidal CO₂ to near zero during a case is most likely to mean', '["Disconnection of the breathing system or cardiac arrest", "Malignant hyperthermia", "The patient is in pain", "Hypoventilation"]'::jsonb, 0, '✔ Disconnection of the breathing system or cardiac arrest: Without ventilation or circulation, CO₂ stops reaching the sensor.

Why the other options are wrong:
✘ Malignant hyperthermia: MH causes a rise, not a fall.
✘ Hypoventilation: Hypoventilation raises end-tidal CO₂.
✘ The patient is in pain: Pain may raise CO₂ through breathing changes but does not abolish it.'),
('NAP 414 · Nursing Anaesthesia Practice', 'What size of endotracheal tube is usually chosen for an adult woman?', '["10 mm", "7.0–7.5 mm internal diameter", "5.5 mm", "4.0 mm"]'::jsonb, 1, '✔ 7.0–7.5 mm internal diameter: Adult women usually take 7.0–7.5 mm and adult men 8.0–8.5 mm.

Why the other options are wrong:
✘ 4.0 mm: 4.0 mm is a child''s size.
✘ 5.5 mm: 5.5 mm is too small for most adults.
✘ 10 mm: 10 mm is too large and would damage the larynx.'),
('NAP 414 · Nursing Anaesthesia Practice', 'How is the correct size of an oropharyngeal (Guedel) airway chosen?', '["From the chin to the sternal notch", "From the incisors to the angle of the jaw", "From the nose tip to the earlobe", "By the patient''s age only"]'::jsonb, 1, '✔ From the incisors to the angle of the jaw: This measurement matches the curve from the lips to the back of the tongue.

Why the other options are wrong:
✘ From the nose tip to the earlobe: That measurement is used for a nasopharyngeal airway.
✘ From the chin to the sternal notch: This is not a sizing method.
✘ By the patient''s age only: Age is a rough guide; direct measurement is used.'),
('NAP 414 · Nursing Anaesthesia Practice', 'Which airway adjunct is avoided in a patient with suspected base-of-skull fracture?', '["Nasopharyngeal airway", "Laryngeal mask airway", "Face mask", "Oropharyngeal airway"]'::jsonb, 0, '✔ Nasopharyngeal airway: A nasal airway could pass through the fracture into the skull.

Why the other options are wrong:
✘ Oropharyngeal airway: An oral airway is safe in base-of-skull fracture.
✘ Laryngeal mask airway: An LMA goes through the mouth and is not contraindicated by a skull-base fracture.
✘ Face mask: A face mask does not enter the nose.'),
('NAP 414 · Nursing Anaesthesia Practice', 'A tube that is advanced too far usually enters which bronchus?', '["The right lower lobe bronchus only", "The right main bronchus", "The oesophagus", "The left main bronchus"]'::jsonb, 1, '✔ The right main bronchus: The right bronchus is wider, shorter and more vertical, so a deep tube goes there.

Why the other options are wrong:
✘ The left main bronchus: The left bronchus is narrower and more angled.
✘ The oesophagus: The oesophagus is not a bronchus; a deep tube stays in the airway.
✘ The right lower lobe bronchus only: A deep tube enters the main bronchus first.'),
('NAP 414 · Nursing Anaesthesia Practice', 'Why is a supraglottic airway (for example an LMA) avoided when the stomach may be full?', '["It does not fully protect the airway from aspiration", "It always causes laryngospasm", "It cannot be inserted without muscle relaxant", "It cannot be used for ventilation"]'::jsonb, 0, '✔ It does not fully protect the airway from aspiration: The LMA sits above the larynx and does not seal the trachea.

Why the other options are wrong:
✘ It cannot be used for ventilation: LMAs are used for ventilation every day.
✘ It always causes laryngospasm: Laryngospasm can happen but is not the reason for avoiding it.
✘ It cannot be inserted without muscle relaxant: LMAs are usually inserted without relaxants.'),
('NAP 414 · Nursing Anaesthesia Practice', 'In a "cannot intubate, cannot oxygenate" (CICO) emergency, what is the final step?', '["Waking the patient with naloxone", "Another attempt at intubation with the same blade", "Emergency front-of-neck access (scalpel cricothyroidotomy)", "Giving more muscle relaxant"]'::jsonb, 2, '✔ Emergency front-of-neck access (scalpel cricothyroidotomy): When no other way oxygenates, a surgical airway through the cricothyroid membrane is life-saving.

Why the other options are wrong:
✘ Another attempt at intubation with the same blade: Repeated attempts cause swelling and delay oxygenation.
✘ Waking the patient with naloxone: Waking may be an option earlier but not once oxygenation has failed.
✘ Giving more muscle relaxant: Relaxant does not solve the lack of oxygenation.'),
('NAP 414 · Nursing Anaesthesia Practice', 'Which manoeuvre opens the airway in an unconscious patient with suspected neck injury?', '["Jaw thrust", "Neck hyperextension", "Placing the patient prone", "Head tilt–chin lift"]'::jsonb, 0, '✔ Jaw thrust: Jaw thrust lifts the tongue forward without moving the neck.

Why the other options are wrong:
✘ Head tilt–chin lift: Head tilt moves the cervical spine and is avoided in neck injury.
✘ Neck hyperextension: Hyperextension risks spinal cord damage.
✘ Placing the patient prone: Prone position does not open the airway and stops access.'),
('NAP 423 · General Anaesthesia I', 'What are the three components of the triad of general anaesthesia?', '["Oxygenation, ventilation and circulation", "Hypnosis, analgesia and muscle relaxation", "Hypnosis, amnesia and hypotension", "Analgesia, sedation and antiemesis"]'::jsonb, 1, '✔ Hypnosis, analgesia and muscle relaxation: The triad is unconsciousness, pain relief and relaxation of muscles.

Why the other options are wrong:
✘ Hypnosis, amnesia and hypotension: Hypotension is a side effect, not a goal.
✘ Analgesia, sedation and antiemesis: Antiemesis is an addition, not part of the triad.
✘ Oxygenation, ventilation and circulation: These are physiological needs, not the triad.'),
('NAP 423 · General Anaesthesia I', 'What is meant by "balanced anaesthesia"?', '["Equal doses of every drug available", "Giving one deep volatile agent for everything", "Using several drugs in smaller doses, each for one part of the triad", "Balancing fluid input and output"]'::jsonb, 2, '✔ Using several drugs in smaller doses, each for one part of the triad: Combining drugs reduces the dose and side effects of each.

Why the other options are wrong:
✘ Giving one deep volatile agent for everything: A single agent at high dose causes more side effects.
✘ Balancing fluid input and output: This is fluid balance, not balanced anaesthesia.
✘ Equal doses of every drug available: Drugs are chosen for a purpose, not in equal doses.'),
('NAP 423 · General Anaesthesia I', 'In which of Guedel''s stages of anaesthesia is surgery performed?', '["Stage 1, analgesia", "Stage 4, overdose", "Stage 2, excitement", "Stage 3, surgical anaesthesia"]'::jsonb, 3, '✔ Stage 3, surgical anaesthesia: In stage 3 breathing is regular, eyes are central and muscles relax.

Why the other options are wrong:
✘ Stage 1, analgesia: Stage 1 runs from induction to loss of consciousness.
✘ Stage 2, excitement: Stage 2 is the dangerous stage of struggling and laryngospasm.
✘ Stage 4, overdose: Stage 4 is medullary paralysis with respiratory arrest.'),
('NAP 423 · General Anaesthesia I', 'Why should the theatre be kept quiet and the patient not touched during induction and emergence?', '["Touch causes malignant hyperthermia", "It reduces the dose of muscle relaxant needed", "Stimulation during the excitement stage can cause laryngospasm, vomiting and struggling", "Noise makes the anaesthetic last longer"]'::jsonb, 2, '✔ Stimulation during the excitement stage can cause laryngospasm, vomiting and struggling: Stage 2 reflexes are exaggerated, so noise and touch can trigger airway problems.

Why the other options are wrong:
✘ Noise makes the anaesthetic last longer: Noise does not lengthen the anaesthetic.
✘ It reduces the dose of muscle relaxant needed: Quietness has no effect on relaxant dose.
✘ Touch causes malignant hyperthermia: MH is triggered by drugs, not touch.'),
('NAP 423 · General Anaesthesia I', 'Which patient most needs a rapid sequence induction?', '["A fasted adult for elective hernia repair", "A child for elective grommets", "A patient with bowel obstruction for emergency laparotomy", "A fasted patient for cataract surgery under local"]'::jsonb, 2, '✔ A patient with bowel obstruction for emergency laparotomy: A full stomach in bowel obstruction carries a high aspiration risk.

Why the other options are wrong:
✘ A fasted adult for elective hernia repair: A fasted elective patient usually has a standard induction.
✘ A child for elective grommets: A fasted child is not a full-stomach case.
✘ A fasted patient for cataract surgery under local: Local anaesthesia does not need RSI.'),
('NAP 423 · General Anaesthesia I', 'Which step is part of rapid sequence induction?', '["Insertion of a laryngeal mask airway", "Slow gas induction with sevoflurane", "Pre-oxygenation followed by induction agent and fast-acting relaxant without bag-mask ventilation", "Waiting 10 minutes after relaxant before intubation"]'::jsonb, 2, '✔ Pre-oxygenation followed by induction agent and fast-acting relaxant without bag-mask ventilation: RSI secures the airway quickly while avoiding inflating the stomach.

Why the other options are wrong:
✘ Slow gas induction with sevoflurane: Gas induction is slow and is not RSI.
✘ Insertion of a laryngeal mask airway: An LMA does not protect against aspiration.
✘ Waiting 10 minutes after relaxant before intubation: RSI aims to intubate within about a minute.'),
('NAP 423 · General Anaesthesia I', 'What force of cricoid pressure is applied once the patient loses consciousness?', '["About 5 newtons", "About 100 newtons", "About 30 newtons", "No force; it is released at induction"]'::jsonb, 2, '✔ About 30 newtons: About 10 N is used while awake and 30 N after loss of consciousness.

Why the other options are wrong:
✘ About 5 newtons: 5 N is too little to compress the oesophagus.
✘ About 100 newtons: This force would distort the airway and could injure the patient.
✘ No force; it is released at induction: Pressure is held until the cuff is inflated and position confirmed.'),
('NAP 423 · General Anaesthesia I', 'When should cricoid pressure be released during RSI?', '["Only at the end of surgery", "As soon as the induction agent is given", "When the anaesthetist confirms the cuffed tube position, or if the patient actively vomits", "Before pre-oxygenation"]'::jsonb, 2, '✔ When the anaesthetist confirms the cuffed tube position, or if the patient actively vomits: Release on instruction once the airway is secure, or during active vomiting to prevent oesophageal rupture.

Why the other options are wrong:
✘ As soon as the induction agent is given: Pressure is needed most from induction until intubation.
✘ Before pre-oxygenation: Cricoid pressure is applied at induction, not before.
✘ Only at the end of surgery: It is not held throughout surgery.'),
('NAP 423 · General Anaesthesia I', 'What happens during the emergence phase of anaesthesia?', '["The patient is placed in deep stage 3", "Muscle relaxant is given to keep the patient still", "Anaesthetic agents are stopped, relaxant is reversed and the patient is extubated when awake", "The volatile agent is increased"]'::jsonb, 2, '✔ Anaesthetic agents are stopped, relaxant is reversed and the patient is extubated when awake: Emergence returns the patient to consciousness with protective reflexes.

Why the other options are wrong:
✘ Muscle relaxant is given to keep the patient still: Relaxants are reversed, not given, at emergence.
✘ The patient is placed in deep stage 3: Emergence moves away from surgical anaesthesia.
✘ The volatile agent is increased: Agents are switched off at emergence.'),
('NAP 423 · General Anaesthesia I', 'What does TIVA stand for?', '["Total intravenous anaesthesia", "Tracheal intubation and ventilation anaesthesia", "Total inhalational volatile anaesthesia", "Topical intravenous analgesia"]'::jsonb, 0, '✔ Total intravenous anaesthesia: TIVA maintains anaesthesia with IV drugs such as propofol and remifentanil instead of volatile gases.

Why the other options are wrong:
✘ Total inhalational volatile anaesthesia: TIVA uses no volatile agent.
✘ Topical intravenous analgesia: This is not a recognised technique.
✘ Tracheal intubation and ventilation anaesthesia: Intubation is an airway method, not TIVA.'),
('NAP 413 · Applied Pharmacology I', 'What is the usual IV induction dose of propofol in a healthy adult?', '["0.1 mg/kg", "1.5–2.5 mg/kg", "10 mg/kg", "25 mg/kg"]'::jsonb, 1, '✔ 1.5–2.5 mg/kg: Propofol is given at about 1.5–2.5 mg/kg; less is used in older and sick patients.

Why the other options are wrong:
✘ 0.1 mg/kg: 0.1 mg/kg would not produce sleep.
✘ 10 mg/kg: 10 mg/kg would cause severe hypotension and apnoea.
✘ 25 mg/kg: 25 mg/kg is a massive overdose.'),
('NAP 413 · Applied Pharmacology I', 'Why is an open ampoule of propofol discarded after 6 hours?', '["It loses all its potency at room temperature", "It turns into thiopentone", "It becomes too thick to inject", "The lipid emulsion supports bacterial growth"]'::jsonb, 3, '✔ The lipid emulsion supports bacterial growth: Propofol is a white fat emulsion with no preservative, so it can grow bacteria.

Why the other options are wrong:
✘ It turns into thiopentone: Propofol does not change into another drug.
✘ It becomes too thick to inject: Viscosity does not change meaningfully in 6 hours.
✘ It loses all its potency at room temperature: The main concern is contamination, not loss of potency.'),
('NAP 413 · Applied Pharmacology I', 'Which induction agent best maintains blood pressure in a shocked patient?', '["Midazolam in large doses", "Propofol", "Thiopentone", "Ketamine"]'::jsonb, 3, '✔ Ketamine: Ketamine stimulates the sympathetic system, so BP and heart rate are maintained.

Why the other options are wrong:
✘ Propofol: Propofol causes vasodilation and a fall in BP.
✘ Thiopentone: Thiopentone depresses the heart and lowers BP.
✘ Midazolam in large doses: Large doses of midazolam also lower BP.'),
('NAP 413 · Applied Pharmacology I', 'What side effect of ketamine is reduced by giving a benzodiazepine?', '["Hypoglycaemia", "Hypotension", "Bronchospasm", "Emergence hallucinations and nightmares"]'::jsonb, 3, '✔ Emergence hallucinations and nightmares: A benzodiazepine reduces the vivid dreams that ketamine causes on waking.

Why the other options are wrong:
✘ Hypotension: Ketamine usually raises rather than lowers BP.
✘ Bronchospasm: Ketamine is a bronchodilator.
✘ Hypoglycaemia: Ketamine does not cause hypoglycaemia.'),
('NAP 413 · Applied Pharmacology I', 'Accidental intra-arterial injection of which induction agent can cause gangrene?', '["Thiopentone", "Ketamine", "Etomidate", "Midazolam"]'::jsonb, 0, '✔ Thiopentone: Thiopentone crystallises in arteries, causing severe pain, spasm and tissue death.

Why the other options are wrong:
✘ Ketamine: Ketamine is not known for this.
✘ Etomidate: Etomidate''s main concern is adrenal suppression.
✘ Midazolam: Midazolam is not linked with gangrene from intra-arterial injection.'),
('NAP 413 · Applied Pharmacology I', 'What is the main disadvantage of etomidate?', '["Severe hypotension", "It causes malignant hyperthermia", "Adrenal (cortisol) suppression", "Hallucinations on waking"]'::jsonb, 2, '✔ Adrenal (cortisol) suppression: Etomidate blocks steroid production, so it is avoided by repeated dosing and in sepsis.

Why the other options are wrong:
✘ Severe hypotension: Etomidate is chosen because it is cardiostable.
✘ Hallucinations on waking: This is typical of ketamine.
✘ It causes malignant hyperthermia: Etomidate is not an MH trigger.'),
('NAP 413 · Applied Pharmacology I', 'The minimum alveolar concentration (MAC) of a volatile agent describes', '["Its boiling point", "How fast it leaves the body", "Its potency, where the lower the MAC, the more potent the agent", "Its maximum safe concentration"]'::jsonb, 2, '✔ Its potency, where the lower the MAC, the more potent the agent: MAC is the concentration that stops movement in 50% of patients to a surgical incision.

Why the other options are wrong:
✘ Its maximum safe concentration: MAC is not a maximum limit.
✘ How fast it leaves the body: Speed depends on solubility, not MAC.
✘ Its boiling point: Boiling point is a physical property unrelated to MAC.'),
('NAP 413 · Applied Pharmacology I', 'Which volatile agent is preferred for inhalational (gas) induction in children?', '["Desflurane", "Nitrous oxide alone", "Sevoflurane", "Isoflurane"]'::jsonb, 2, '✔ Sevoflurane: Sevoflurane has a pleasant smell and does not irritate the airway.

Why the other options are wrong:
✘ Isoflurane: Isoflurane is pungent and causes coughing.
✘ Desflurane: Desflurane is very irritant to the airway.
✘ Nitrous oxide alone: Nitrous oxide is too weak to produce anaesthesia alone.'),
('NAP 413 · Applied Pharmacology I', 'Why is 100% oxygen given for a few minutes when nitrous oxide is switched off?', '["To reverse the muscle relaxant", "To treat malignant hyperthermia", "To prevent diffusion hypoxia", "To speed the uptake of the volatile agent"]'::jsonb, 2, '✔ To prevent diffusion hypoxia: Nitrous oxide floods from the blood into the alveoli and dilutes the oxygen there.

Why the other options are wrong:
✘ To reverse the muscle relaxant: Oxygen does not reverse relaxants.
✘ To speed the uptake of the volatile agent: The volatile agent is also being stopped.
✘ To treat malignant hyperthermia: There is no MH in this scenario.'),
('NAP 413 · Applied Pharmacology I', 'Nitrous oxide should be avoided in which condition?', '["Diabetes", "Asthma", "Hypertension", "Pneumothorax"]'::jsonb, 3, '✔ Pneumothorax: Nitrous oxide enters air-filled spaces faster than nitrogen leaves, so a pneumothorax expands.

Why the other options are wrong:
✘ Asthma: Nitrous oxide is not contraindicated in asthma.
✘ Hypertension: Hypertension is not a reason to avoid nitrous oxide.
✘ Diabetes: Diabetes is not a contraindication.'),
('NAP 413 · Applied Pharmacology I', 'Which volatile agent is linked with liver damage and arrhythmias with adrenaline?', '["Isoflurane", "Nitrous oxide", "Sevoflurane", "Halothane"]'::jsonb, 3, '✔ Halothane: Halothane can cause halothane hepatitis and makes the heart sensitive to adrenaline.

Why the other options are wrong:
✘ Sevoflurane: Sevoflurane is not associated with these problems.
✘ Isoflurane: Isoflurane rarely causes liver damage and is less arrhythmogenic.
✘ Nitrous oxide: Nitrous oxide is not linked to hepatitis.'),
('NAP 421 · Applied Pharmacology II', 'Which muscle relaxant has the fastest onset and is a depolarising agent?', '["Atracurium", "Vecuronium", "Pancuronium", "Suxamethonium"]'::jsonb, 3, '✔ Suxamethonium: Suxamethonium works in under a minute, which suits rapid sequence induction.

Why the other options are wrong:
✘ Atracurium: Atracurium is non-depolarising and slower in onset.
✘ Vecuronium: Vecuronium is non-depolarising.
✘ Pancuronium: Pancuronium is non-depolarising and long-acting.'),
('NAP 421 · Applied Pharmacology II', 'Muscle twitching seen just after suxamethonium is given is called', '["Fasciculations", "Seizures", "Tetany", "Rigors"]'::jsonb, 0, '✔ Fasciculations: Suxamethonium first stimulates the muscle before paralysing it, causing visible twitches.

Why the other options are wrong:
✘ Tetany: Tetany is due to low calcium.
✘ Seizures: Fasciculations are muscle twitches, not a brain seizure.
✘ Rigors: Rigors are shivering from fever.'),
('NAP 421 · Applied Pharmacology II', 'A patient remains paralysed for hours after a single dose of suxamethonium. What is the likely cause?', '["Low or abnormal plasma cholinesterase (suxamethonium apnoea)", "Malignant hyperthermia", "Hypoglycaemia", "Overdose of propofol"]'::jsonb, 0, '✔ Low or abnormal plasma cholinesterase (suxamethonium apnoea): Suxamethonium is broken down by plasma cholinesterase; deficiency prolongs its action.

Why the other options are wrong:
✘ Malignant hyperthermia: MH causes rigidity and fever, not prolonged paralysis.
✘ Overdose of propofol: Propofol does not cause paralysis.
✘ Hypoglycaemia: Hypoglycaemia does not cause paralysis of this kind.'),
('NAP 421 · Applied Pharmacology II', 'Which muscle relaxant is safe in liver and kidney failure because it breaks down in the blood by Hofmann degradation?', '["Atracurium (or cisatracurium)", "Rocuronium", "Pancuronium", "Vecuronium"]'::jsonb, 0, '✔ Atracurium (or cisatracurium): Hofmann degradation depends on body temperature and pH, not on the liver or kidneys.

Why the other options are wrong:
✘ Vecuronium: Vecuronium relies on liver and kidney clearance.
✘ Pancuronium: Pancuronium is excreted by the kidneys.
✘ Rocuronium: Rocuronium is cleared mainly by the liver.'),
('NAP 421 · Applied Pharmacology II', 'Why is glycopyrrolate or atropine given together with neostigmine?', '["To treat pain after surgery", "To make neostigmine work faster on the muscles", "To block the slowing of the heart and secretions caused by neostigmine", "To reverse suxamethonium"]'::jsonb, 2, '✔ To block the slowing of the heart and secretions caused by neostigmine: Neostigmine increases acetylcholine at the heart too, causing bradycardia.

Why the other options are wrong:
✘ To make neostigmine work faster on the muscles: The anticholinergic has no effect on muscle reversal.
✘ To reverse suxamethonium: Neostigmine does not reverse suxamethonium.
✘ To treat pain after surgery: These drugs are not analgesics.'),
('NAP 421 · Applied Pharmacology II', 'Which drug rapidly reverses rocuronium by binding it?', '["Dantrolene", "Flumazenil", "Sugammadex", "Naloxone"]'::jsonb, 2, '✔ Sugammadex: Sugammadex encapsulates rocuronium and vecuronium, reversing even deep block.

Why the other options are wrong:
✘ Naloxone: Naloxone reverses opioids.
✘ Flumazenil: Flumazenil reverses benzodiazepines.
✘ Dantrolene: Dantrolene treats malignant hyperthermia.'),
('NAP 421 · Applied Pharmacology II', 'Which is a sign that the patient has recovered enough from muscle relaxant to be extubated?', '["Fasciculations are seen", "The BP is low", "The patient is still not breathing spontaneously", "Sustained head lift for 5 seconds"]'::jsonb, 3, '✔ Sustained head lift for 5 seconds: A sustained head lift shows recovery of muscle strength, along with good train-of-four.

Why the other options are wrong:
✘ The patient is still not breathing spontaneously: Apnoea means relaxant or anaesthetic is still acting.
✘ Fasciculations are seen: Fasciculations occur after suxamethonium, not on recovery.
✘ The BP is low: Low BP is not a sign of recovery.'),
('NAP 421 · Applied Pharmacology II', 'How do local anaesthetics block nerve conduction?', '["They destroy the nerve fibres", "They block potassium release from muscle", "They block sodium channels in the nerve membrane", "They stimulate opioid receptors"]'::jsonb, 2, '✔ They block sodium channels in the nerve membrane: Without sodium entry, the nerve cannot fire an impulse.

Why the other options are wrong:
✘ They block potassium release from muscle: This is not their mechanism.
✘ They destroy the nerve fibres: The block is reversible.
✘ They stimulate opioid receptors: That is how opioids work.'),
('NAP 421 · Applied Pharmacology II', 'Why must lidocaine with adrenaline not be used for a ring block of a finger?', '["Adrenaline constricts the end artery and can cause ischaemia", "Adrenaline makes the block wear off faster", "Adrenaline causes bleeding", "Lidocaine does not work in fingers"]'::jsonb, 0, '✔ Adrenaline constricts the end artery and can cause ischaemia: Fingers, toes and penis depend on end arteries that adrenaline can close.

Why the other options are wrong:
✘ Adrenaline makes the block wear off faster: Adrenaline prolongs the block.
✘ Lidocaine does not work in fingers: Plain lidocaine is commonly used in fingers.
✘ Adrenaline causes bleeding: Adrenaline reduces bleeding.'),
('NAP 421 · Applied Pharmacology II', 'What is the maximum safe dose of plain lidocaine?', '["7 mg/kg", "2 mg/kg", "3 mg/kg", "15 mg/kg"]'::jsonb, 2, '✔ 3 mg/kg: Plain lidocaine maximum is 3 mg/kg, rising to 7 mg/kg with adrenaline.

Why the other options are wrong:
✘ 7 mg/kg: 7 mg/kg is the maximum only when adrenaline is added.
✘ 2 mg/kg: 2 mg/kg is the usual maximum for bupivacaine.
✘ 15 mg/kg: 15 mg/kg is a toxic dose.'),
('NAP 421 · Applied Pharmacology II', 'What is an early sign of local anaesthetic systemic toxicity?', '["Hyperthermia", "Numbness of the lips and tongue with a metallic taste", "Wheezing and rash", "Cardiac arrest"]'::jsonb, 1, '✔ Numbness of the lips and tongue with a metallic taste: Early CNS signs come before seizures and cardiac arrest.

Why the other options are wrong:
✘ Cardiac arrest: Cardiac arrest is a late sign.
✘ Wheezing and rash: These suggest allergy, not toxicity.
✘ Hyperthermia: Hyperthermia is not a sign of LA toxicity.'),
('NAP 421 · Applied Pharmacology II', 'What is the specific treatment for severe local anaesthetic systemic toxicity?', '["20% lipid emulsion IV", "Dantrolene", "Naloxone", "Sugammadex"]'::jsonb, 0, '✔ 20% lipid emulsion IV: Lipid emulsion draws the local anaesthetic out of the tissues, together with airway support and CPR.

Why the other options are wrong:
✘ Naloxone: Naloxone reverses opioids, not local anaesthetics.
✘ Sugammadex: Sugammadex reverses rocuronium.
✘ Dantrolene: Dantrolene treats malignant hyperthermia.'),
('NAP 432 · General Anaesthesia II', 'Into which space is a spinal anaesthetic injected?', '["The subdural space", "The intravenous space", "The epidural space", "The subarachnoid space containing CSF"]'::jsonb, 3, '✔ The subarachnoid space containing CSF: Spinal anaesthesia places a small dose directly into the cerebrospinal fluid.

Why the other options are wrong:
✘ The epidural space: The epidural space is outside the dura.
✘ The subdural space: The subdural space is not the target.
✘ The intravenous space: Spinal drugs are not given into a vein.'),
('NAP 432 · General Anaesthesia II', 'How does an epidural differ from a spinal anaesthetic?', '["An epidural works faster than a spinal", "An epidural is given into the CSF", "An epidural uses a larger volume outside the dura, with slower onset, and a catheter can be left for top-ups", "An epidural cannot be used for labour pain"]'::jsonb, 2, '✔ An epidural uses a larger volume outside the dura, with slower onset, and a catheter can be left for top-ups: The epidural space is outside the dura, so more drug is needed and onset is slower.

Why the other options are wrong:
✘ An epidural is given into the CSF: The spinal is the one given into the CSF.
✘ An epidural works faster than a spinal: Spinals work in minutes; epidurals take 15–30 minutes.
✘ An epidural cannot be used for labour pain: Epidurals are widely used for labour.'),
('NAP 432 · General Anaesthesia II', 'What is the commonest complication of spinal anaesthesia?', '["Total spinal", "Post-dural puncture headache", "Permanent paralysis", "Hypotension"]'::jsonb, 3, '✔ Hypotension: Blocking sympathetic nerves dilates vessels and lowers BP.

Why the other options are wrong:
✘ Post-dural puncture headache: Headache occurs but is less common than hypotension.
✘ Total spinal: Total spinal is rare.
✘ Permanent paralysis: Permanent nerve damage is very rare.'),
('NAP 432 · General Anaesthesia II', 'Which is a contraindication to spinal anaesthesia?', '["A patient on full-dose anticoagulants", "An elderly patient for hip surgery", "A patient for caesarean section", "A patient with mild asthma"]'::jsonb, 0, '✔ A patient on full-dose anticoagulants: Clotting problems risk a spinal haematoma that could compress the cord.

Why the other options are wrong:
✘ A patient for caesarean section: Spinal is the usual anaesthetic for caesarean section.
✘ A patient with mild asthma: Asthma favours regional rather than general anaesthesia.
✘ An elderly patient for hip surgery: Spinal is commonly used for hip surgery in older patients.'),
('NAP 432 · General Anaesthesia II', 'How is a post-dural puncture headache recognised?', '["Headache with high fever and neck stiffness only", "Headache worse on sitting or standing and relieved by lying flat", "Headache worse when lying flat", "Headache immediately during the injection"]'::jsonb, 1, '✔ Headache worse on sitting or standing and relieved by lying flat: CSF leaks through the dural hole, so the brain sags when upright.

Why the other options are wrong:
✘ Headache worse when lying flat: This is the opposite of the typical pattern.
✘ Headache with high fever and neck stiffness only: Fever and neck stiffness suggest meningitis.
✘ Headache immediately during the injection: PDPH usually starts 1–3 days after the puncture.'),
('NAP 432 · General Anaesthesia II', 'How is low blood pressure after spinal anaesthesia treated?', '["Sitting the patient upright", "IV fluids and a vasopressor such as ephedrine or phenylephrine", "Giving furosemide", "Giving more local anaesthetic"]'::jsonb, 1, '✔ IV fluids and a vasopressor such as ephedrine or phenylephrine: Fluids fill the dilated vessels and vasopressors tighten them.

Why the other options are wrong:
✘ Giving more local anaesthetic: More drug would worsen the block.
✘ Sitting the patient upright: Sitting up lowers BP further.
✘ Giving furosemide: A diuretic would worsen hypotension.'),
('NAP 424 · Resuscitation & Intensive Care', 'Which drugs trigger malignant hyperthermia in a susceptible patient?', '["Volatile agents and suxamethonium", "Propofol and fentanyl", "Nitrous oxide only", "Local anaesthetics"]'::jsonb, 0, '✔ Volatile agents and suxamethonium: All volatile agents and suxamethonium can trigger MH; IV agents such as propofol are safe.

Why the other options are wrong:
✘ Propofol and fentanyl: These are not triggers and are used for MH-safe anaesthesia.
✘ Local anaesthetics: Local anaesthetics are safe in MH.
✘ Nitrous oxide only: Nitrous oxide is not a trigger.'),
('NAP 424 · Resuscitation & Intensive Care', 'What is often the earliest sign of malignant hyperthermia under anaesthesia?', '["A high temperature", "Low potassium", "An unexplained rise in end-tidal CO₂", "Low heart rate"]'::jsonb, 2, '✔ An unexplained rise in end-tidal CO₂: Muscle metabolism increases suddenly, producing much more CO₂ before temperature rises.

Why the other options are wrong:
✘ A high temperature: Temperature rise is often a later sign.
✘ Low heart rate: Tachycardia, not bradycardia, is seen.
✘ Low potassium: Potassium rises in MH.'),
('NAP 424 · Resuscitation & Intensive Care', 'What is the specific drug treatment for malignant hyperthermia?', '["Suxamethonium", "Paracetamol", "Neostigmine", "Dantrolene 2.5 mg/kg IV, repeated as needed"]'::jsonb, 3, '✔ Dantrolene 2.5 mg/kg IV, repeated as needed: Dantrolene stops calcium release in muscle, ending the hypermetabolic crisis.

Why the other options are wrong:
✘ Suxamethonium: Suxamethonium is a trigger.
✘ Paracetamol: Paracetamol does not stop the muscle reaction.
✘ Neostigmine: Neostigmine reverses relaxants and does not treat MH.'),
('NAP 424 · Resuscitation & Intensive Care', 'During anaesthesia a patient suddenly has severe hypotension, wheeze and rash after an antibiotic. What is the first drug given after stopping the trigger and giving oxygen?', '["Adrenaline", "Chlorphenamine alone", "Furosemide", "Hydrocortisone alone"]'::jsonb, 0, '✔ Adrenaline: Adrenaline is the key drug in anaphylaxis, given in small IV doses by the anaesthetist or 0.5 mg IM.

Why the other options are wrong:
✘ Chlorphenamine alone: Antihistamines are given later and do not treat the shock.
✘ Hydrocortisone alone: Steroids act slowly and are not first-line.
✘ Furosemide: A diuretic would worsen the shock.'),
('NAP 424 · Resuscitation & Intensive Care', 'Which blood test helps confirm anaphylaxis after the event?', '["Mast cell tryptase", "Blood culture", "Serum amylase", "Creatine kinase"]'::jsonb, 0, '✔ Mast cell tryptase: Tryptase rises after anaphylaxis; samples are taken at about 1, 2–4 and 24 hours.

Why the other options are wrong:
✘ Serum amylase: Amylase relates to the pancreas.
✘ Creatine kinase: CK rises in muscle breakdown, as in MH.
✘ Blood culture: Cultures look for infection.'),
('NAP 424 · Resuscitation & Intensive Care', 'Aspiration of acidic stomach contents during anaesthesia causing pneumonitis is known as', '["Malignant hyperthermia", "Mendelson''s syndrome", "Horner''s syndrome", "Sellick''s syndrome"]'::jsonb, 1, '✔ Mendelson''s syndrome: Mendelson described acid aspiration pneumonitis in obstetric anaesthesia.

Why the other options are wrong:
✘ Malignant hyperthermia: MH is a muscle disorder.
✘ Sellick''s syndrome: Sellick described cricoid pressure, not a syndrome.
✘ Horner''s syndrome: Horner''s is a sympathetic nerve problem in the eye and face.'),
('NAP 424 · Resuscitation & Intensive Care', 'What is the first nursing action if a patient vomits and aspirates during induction?', '["Tilt the patient head-down and suction the airway", "Remove all monitoring", "Sit the patient upright", "Give oral fluids"]'::jsonb, 0, '✔ Tilt the patient head-down and suction the airway: Head-down tilt drains material away from the lungs, while suction clears the airway.

Why the other options are wrong:
✘ Sit the patient upright: Sitting up lets the material flow into the lungs.
✘ Give oral fluids: Oral intake is unsafe in an unconscious patient.
✘ Remove all monitoring: Monitoring is needed more than ever.'),
('NAP 424 · Resuscitation & Intensive Care', 'What is the first-line management of laryngospasm?', '["100% oxygen with jaw thrust and CPAP through a tight-fitting mask", "Immediate cricothyroidotomy", "Giving more volatile agent through a leaking mask", "Removing the oxygen mask"]'::jsonb, 0, '✔ 100% oxygen with jaw thrust and CPAP through a tight-fitting mask: Positive pressure and removing the stimulus usually break the spasm.

Why the other options are wrong:
✘ Immediate cricothyroidotomy: A surgical airway is a last resort.
✘ Removing the oxygen mask: The patient needs oxygen most urgently.
✘ Giving more volatile agent through a leaking mask: Gas cannot reach the lungs through closed cords.'),
('NAP 424 · Resuscitation & Intensive Care', 'A woman with a labour epidural becomes breathless, hypotensive and cannot move her arms after a top-up. What is the likely cause?', '["Malignant hyperthermia", "High or total spinal block", "Hypoglycaemia", "Post-dural puncture headache"]'::jsonb, 1, '✔ High or total spinal block: The epidural dose has entered the CSF and spread too high, blocking breathing muscles.

Why the other options are wrong:
✘ Post-dural puncture headache: PDPH causes a headache, not paralysis.
✘ Malignant hyperthermia: MH does not cause arm weakness and hypotension like this.
✘ Hypoglycaemia: Hypoglycaemia does not cause this pattern.'),
('NAP 424 · Resuscitation & Intensive Care', 'Which is a correct part of managing a total spinal?', '["Giving more epidural local anaesthetic", "Sitting the patient up to stop the spread", "Airway support and ventilation, IV fluids, vasopressors and left uterine displacement in pregnancy", "Waiting quietly without intervention"]'::jsonb, 2, '✔ Airway support and ventilation, IV fluids, vasopressors and left uterine displacement in pregnancy: Breathing and circulation are supported until the block wears off.

Why the other options are wrong:
✘ Giving more epidural local anaesthetic: More drug would worsen the block.
✘ Sitting the patient up to stop the spread: Sitting up worsens hypotension.
✘ Waiting quietly without intervention: Without support the patient may die.');

insert into public.questions (id, topic, source, q, opts, ans_idx, exp, category, category_icon, is_active, is_legacy, programme)
select (select coalesce(max(id), 0) from public.questions) + row_number() over (order by d.n),
       d.category, 'Anaesthesia Nursing Illustrated (Dec 2026)', d.q, d.opts, d.ans_idx, d.exp, d.category, '', true, false, 'anaes'
  from pn_new d
 where not exists (
   select 1 from public.questions y
    where y.programme = 'anaes' and y.q = d.q
 );

select count(*) as new_class_note_questions
  from public.questions
 where programme = 'anaes' and source = 'Anaesthesia Nursing Illustrated (Dec 2026)';

commit;
