-- Perioperative Nursing: Course Notes IV practice questions (hydrocephalus and shunts, PACU, principles of anaesthesia, pharmacology, safer surgery, TURP, testicular biopsy, urological instruments, ergonomics, health-seeking behaviour, colour coding, orthopaedics, neuro investigations)
-- (193 questions). Each explanation says why the right answer is right and why each wrong option is wrong.
-- Run in the Supabase SQL editor. Safe to run more than once: a question already in the
-- Perioperative bank (same wording) is skipped. Only the Perioperative Nursing app sees these.
--   GSO 410 · Occupational Health & Ergonomics: 23
--   GST 401 · Behavioural Science: 14
--   PAN 412 · Pharmacology: 31
--   PAN 414 · Anaesthesia: 9
--   PON 413 · Principles & Practice of Perioperative Nursing: 17
--   PON 415 · Post-Anaesthesia Care (PACU): 21
--   PON 417 · Trauma & Orthopaedics: 12
--   PON 423 · Neurosurgery: 30
--   PON 423 · Urology: 36
set lock_timeout = '10s';
begin;
create temporary table pn_new (n serial, category text, q text, opts jsonb, ans_idx int, exp text) on commit drop;
insert into pn_new (category, q, opts, ans_idx, exp) values
('PON 423 · Neurosurgery', 'Hydrocephalus results from', '["An imbalance between CSF production and its absorption by the arachnoid villi, so CSF builds up in the ventricles", "Too much blood in the brain", "Infection of the scalp only", "Shrinking of the skull bones"]'::jsonb, 0, '✔ An imbalance between CSF production and its absorption by the arachnoid villi, so CSF builds up in the ventricles: The ventricles widen and press on brain tissue. The name comes from hydro (water) and cephalus (head).

Why the other options are wrong:
✘ Too much blood in the brain: Bleeding can cause hydrocephalus, but hydrocephalus itself is excess CSF.
✘ Shrinking of the skull bones: The skull does not shrink in hydrocephalus. In infants the head enlarges.
✘ Infection of the scalp only: A scalp infection does not cause CSF build-up.'),
('PON 423 · Neurosurgery', 'CSF is produced mainly by the', '["Choroid plexus in the ventricles", "Arachnoid villi", "Pituitary gland", "Spinal cord grey matter"]'::jsonb, 0, '✔ Choroid plexus in the ventricles: About 500 ml is made a day and absorbed by the arachnoid villi into the venous sinuses.

Why the other options are wrong:
✘ Arachnoid villi: These absorb CSF rather than produce it.
✘ Pituitary gland: This makes hormones.
✘ Spinal cord grey matter: This does not produce CSF.'),
('PON 423 · Neurosurgery', 'CSF pressure is measured by', '["A sphygmomanometer cuff on the arm", "Inserting a spinal needle into the subarachnoid space at lumbar puncture and connecting it to a manometer", "Weighing the patient", "A pulse oximeter"]'::jsonb, 1, '✔ Inserting a spinal needle into the subarachnoid space at lumbar puncture and connecting it to a manometer: Normal adult pressure is about 10–15 mmHg. Lumbar puncture is avoided if a mass raises ICP.

Why the other options are wrong:
✘ A sphygmomanometer cuff on the arm: This measures blood pressure.
✘ A pulse oximeter: This measures oxygen saturation.
✘ Weighing the patient: Weight does not measure CSF pressure.'),
('PON 423 · Neurosurgery', 'Which sign of hydrocephalus is typical in infants?', '["Projectile vomiting with an olive mass", "Rapidly enlarging head with a bulging fontanelle and sunsetting eyes", "A small head (microcephaly)", "A sunken fontanelle"]'::jsonb, 1, '✔ Rapidly enlarging head with a bulging fontanelle and sunsetting eyes: The skull sutures are not yet fused, so the head grows as pressure rises.

Why the other options are wrong:
✘ A sunken fontanelle: This suggests dehydration.
✘ A small head (microcephaly): Hydrocephalus usually causes a large head.
✘ Projectile vomiting with an olive mass: This is pyloric stenosis.'),
('PON 423 · Neurosurgery', 'The classic triad of normal pressure hydrocephalus in older adults is', '["Hypertension, bradycardia and irregular breathing", "Headache, vomiting and papilloedema only", "Gait disturbance, urinary incontinence and dementia", "Fever, neck stiffness and rash"]'::jsonb, 2, '✔ Gait disturbance, urinary incontinence and dementia: Remembered as "wet, wobbly and wacky". It can be mistaken for Alzheimer''s disease and may improve with a shunt.

Why the other options are wrong:
✘ Fever, neck stiffness and rash: This suggests meningococcal meningitis.
✘ Headache, vomiting and papilloedema only: These are signs of raised ICP. NPH has normal pressure.
✘ Hypertension, bradycardia and irregular breathing: This is Cushing''s triad of raised ICP.'),
('PON 423 · Neurosurgery', 'Non-communicating (obstructive) hydrocephalus occurs when', '["Brain tissue shrinks after a stroke", "CSF flow is blocked within the ventricular system, for example by aqueductal stenosis or a tumour", "CSF pressure is normal in an older adult", "CSF flows freely between the ventricles but is not absorbed"]'::jsonb, 1, '✔ CSF flow is blocked within the ventricular system, for example by aqueductal stenosis or a tumour: CSF cannot pass from one ventricle to the next.

Why the other options are wrong:
✘ CSF flows freely between the ventricles but is not absorbed: This is communicating hydrocephalus.
✘ Brain tissue shrinks after a stroke: This is hydrocephalus ex vacuo.
✘ CSF pressure is normal in an older adult: This describes NPH.'),
('PON 423 · Neurosurgery', 'Hydrocephalus ex vacuo is', '["The most dangerous form, needing an urgent shunt", "Enlarged ventricles because brain tissue has shrunk, not because of excess CSF pressure", "A congenital blockage of the aqueduct", "Hydrocephalus caused by meningitis"]'::jsonb, 1, '✔ Enlarged ventricles because brain tissue has shrunk, not because of excess CSF pressure: It follows stroke, injury or atrophy and is not treated with a shunt.

Why the other options are wrong:
✘ The most dangerous form, needing an urgent shunt: A shunt does not help, because pressure is not raised.
✘ A congenital blockage of the aqueduct: This is aqueductal stenosis.
✘ Hydrocephalus caused by meningitis: Post-meningitis hydrocephalus is usually communicating.'),
('PON 423 · Neurosurgery', 'The commonest type of CSF shunt drains fluid from the ventricle into the', '["Peritoneal cavity (ventriculoperitoneal or VP shunt)", "Right atrium", "Stomach", "Bladder"]'::jsonb, 0, '✔ Peritoneal cavity (ventriculoperitoneal or VP shunt): The peritoneum absorbs the CSF. VA shunts drain into the right atrium.

Why the other options are wrong:
✘ Right atrium: This is a VA shunt, used when the abdomen cannot be used.
✘ Bladder: Shunts do not drain into the bladder.
✘ Stomach: Shunts do not drain into the stomach.'),
('PON 423 · Neurosurgery', 'A ventriculoatrial (VA) shunt drains CSF into the', '["Right atrium of the heart", "Pleural cavity", "Peritoneal cavity", "Lumbar subarachnoid space"]'::jsonb, 0, '✔ Right atrium of the heart: It is used when the peritoneum is unsuitable. It is avoided in endocarditis, heart failure and pulmonary hypertension.

Why the other options are wrong:
✘ Peritoneal cavity: This is a VP shunt.
✘ Pleural cavity: This is a ventriculopleural shunt.
✘ Lumbar subarachnoid space: A lumboperitoneal shunt drains from here.'),
('PON 423 · Neurosurgery', 'A lumboperitoneal (LP) shunt differs from other shunts because it', '["Is placed inside the eye", "Drains blood from the brain", "Drains CSF from the lumbar intrathecal space rather than from the brain''s ventricles", "Drains CSF into the right atrium"]'::jsonb, 2, '✔ Drains CSF from the lumbar intrathecal space rather than from the brain''s ventricles: It is used in communicating hydrocephalus and idiopathic intracranial hypertension, not obstructive hydrocephalus.

Why the other options are wrong:
✘ Drains blood from the brain: Shunts drain CSF.
✘ Drains CSF into the right atrium: This is a VA shunt.
✘ Is placed inside the eye: This is not a shunt site.'),
('PON 423 · Neurosurgery', 'A patient with a programmable (adjustable) shunt valve has an MRI scan. Afterwards the nurse should', '["Do nothing, MRI never affects shunts", "Make sure the valve setting is checked, because strong magnets can change it", "Flush the shunt with saline", "Remove the shunt"]'::jsonb, 1, '✔ Make sure the valve setting is checked, because strong magnets can change it: Adjustable valves are set with an external magnetic tool.

Why the other options are wrong:
✘ Remove the shunt: The shunt does not need removal.
✘ Do nothing, MRI never affects shunts: Some valves can be reset by the magnet.
✘ Flush the shunt with saline: Nurses do not flush shunts.'),
('PON 423 · Neurosurgery', 'Which instrument is used to tunnel the peritoneal catheter of a VP shunt under the skin?', '["Finochietto retractor", "Hudson brace", "Randall''s forceps", "Shunt passer"]'::jsonb, 3, '✔ Shunt passer: It carries the catheter subcutaneously from the head incision to the abdomen.

Why the other options are wrong:
✘ Hudson brace: This makes the burr hole.
✘ Finochietto retractor: This spreads the ribs.
✘ Randall''s forceps: These remove kidney stones.'),
('PON 423 · Neurosurgery', 'During VP shunt insertion, mosquito forceps used on the shunt tubing should have', '["Sharp teeth to grip firmly", "Nothing special", "Rubber shods (\"booties\") on their jaws to avoid damaging the tubing", "Diathermy attached"]'::jsonb, 2, '✔ Rubber shods ("booties") on their jaws to avoid damaging the tubing: Damage to the silicone tubing can cause leaks or fracture later.

Why the other options are wrong:
✘ Sharp teeth to grip firmly: Teeth would damage the tubing.
✘ Diathermy attached: Diathermy is not applied to shunt tubing.
✘ Nothing special: Unprotected jaws can damage the tubing.'),
('PON 423 · Neurosurgery', 'Why is shunt handling kept to a minimum and theatre traffic reduced during shunt insertion?', '["Handling makes the shunt work better", "Shunts are very cheap to replace", "Shunt infection is the main risk and is usually caused by the patient''s own skin bacteria", "Shunts are radioactive"]'::jsonb, 2, '✔ Shunt infection is the main risk and is usually caused by the patient''s own skin bacteria: The no-touch technique, glove changes and fewer door openings lower the infection rate.

Why the other options are wrong:
✘ Shunts are radioactive: They are not radioactive.
✘ Shunts are very cheap to replace: Infection means more surgery and harm.
✘ Handling makes the shunt work better: Handling increases contamination.'),
('PON 423 · Neurosurgery', 'The most common organism causing VP shunt infection is', '["Staphylococcus epidermidis", "Mycobacterium tuberculosis", "Plasmodium falciparum", "Escherichia coli only"]'::jsonb, 0, '✔ Staphylococcus epidermidis: It lives on the skin and forms biofilm on implants. The infected shunt is usually removed, an EVD placed and antibiotics given.

Why the other options are wrong:
✘ Escherichia coli only: Gut organisms cause some infections, especially after bowel perforation, but skin staphylococci are commonest.
✘ Plasmodium falciparum: This causes malaria.
✘ Mycobacterium tuberculosis: This rarely infects shunts.'),
('PON 423 · Neurosurgery', 'Why must the shunt type and batch number be recorded in the patient''s notes?', '["Because shunts expire after one day", "For traceability if the device fails, is recalled or needs revision", "It is not necessary", "Only for billing"]'::jsonb, 1, '✔ For traceability if the device fails, is recalled or needs revision: A label from the packet is placed in the notes.

Why the other options are wrong:
✘ Only for billing: Safety and traceability are the main reasons.
✘ Because shunts expire after one day: This is not the reason.
✘ It is not necessary: It is a required implant record.'),
('PON 423 · Neurosurgery', 'Headache on standing and a subdural haematoma after shunt insertion suggest', '["Over-drainage of CSF", "Under-drainage", "Shunt infection only", "Normal recovery"]'::jsonb, 0, '✔ Over-drainage of CSF: Too much CSF is drained, so the brain sags and bridging veins can tear.

Why the other options are wrong:
✘ Under-drainage: This causes the original symptoms to return.
✘ Normal recovery: These are complications.
✘ Shunt infection only: Infection causes fever and redness rather than these signs.'),
('PON 423 · Neurosurgery', 'Which sign in a child with a VP shunt should be reported immediately as possible malfunction?', '["Mild tiredness after a busy day only, with no other symptoms", "Persistent vomiting, drowsiness and headache, or a bulging fontanelle in an infant", "A healed, dry wound", "Normal appetite and play"]'::jsonb, 1, '✔ Persistent vomiting, drowsiness and headache, or a bulging fontanelle in an infant: These suggest raised ICP from a blocked shunt.

Why the other options are wrong:
✘ Normal appetite and play: This is reassuring.
✘ A healed, dry wound: This is normal.
✘ Mild tiredness after a busy day only, with no other symptoms: This alone is not a malfunction sign, though it should be watched.'),
('PON 423 · Neurosurgery', 'An external ventricular drain (EVD) is', '["A urinary catheter", "A temporary system that drains CSF from the ventricles to a closed external bag and can monitor ICP", "A permanent shunt to the abdomen", "A chest drain"]'::jsonb, 1, '✔ A temporary system that drains CSF from the ventricles to a closed external bag and can monitor ICP: It is used, for example, while a shunt infection is treated.

Why the other options are wrong:
✘ A permanent shunt to the abdomen: This is a VP shunt.
✘ A urinary catheter: This drains urine.
✘ A chest drain: This drains the pleural space.'),
('PON 423 · Neurosurgery', 'Before moving a patient with an EVD, the nurse should', '["Clamp the drain as per policy, then re-level and unclamp after moving", "Disconnect the drain", "Empty the drain onto the floor", "Raise the drainage bag above the head"]'::jsonb, 0, '✔ Clamp the drain as per policy, then re-level and unclamp after moving: Moving without clamping can cause sudden over-drainage and brain injury.

Why the other options are wrong:
✘ Raise the drainage bag above the head: This can reverse flow.
✘ Disconnect the drain: Disconnection risks infection.
✘ Empty the drain onto the floor: This breaks the closed system.'),
('PON 423 · Neurosurgery', 'The usual position for VP shunt insertion is', '["Sitting with the head flexed", "Supine with the head on a ring turned to the opposite side, prepping from head to abdomen", "Lithotomy", "Prone jack-knife"]'::jsonb, 1, '✔ Supine with the head on a ring turned to the opposite side, prepping from head to abdomen: This exposes the scalp and abdomen in one field for tunnelling.

Why the other options are wrong:
✘ Prone jack-knife: This does not expose the head and abdomen together.
✘ Lithotomy: This is for perineal procedures.
✘ Sitting with the head flexed: This does not give the right exposure.'),
('PON 423 · Neurosurgery', 'Endoscopic third ventriculostomy (ETV) is an alternative to a shunt in', '["Obstructive (non-communicating) hydrocephalus, by making a hole in the floor of the third ventricle", "All forms of hydrocephalus equally", "Normal pressure hydrocephalus only", "Hydrocephalus ex vacuo"]'::jsonb, 0, '✔ Obstructive (non-communicating) hydrocephalus, by making a hole in the floor of the third ventricle: CSF bypasses the blockage, and no shunt is left inside.

Why the other options are wrong:
✘ Hydrocephalus ex vacuo: No treatment is needed for raised pressure there.
✘ All forms of hydrocephalus equally: It mainly helps obstructive hydrocephalus.
✘ Normal pressure hydrocephalus only: NPH is usually treated with a shunt.'),
('PON 415 · Post-Anaesthesia Care (PACU)', 'Post-anaesthesia care is needed by', '["Only patients under general anaesthesia", "Only patients who had major surgery", "Every patient who has received general, regional or monitored anaesthesia care, including non-surgical procedures", "Only children"]'::jsonb, 2, '✔ Every patient who has received general, regional or monitored anaesthesia care, including non-surgical procedures: Endoscopy and ECT patients also need recovery care.

Why the other options are wrong:
✘ Only patients who had major surgery: Any anaesthetic needs recovery care.
✘ Only patients under general anaesthesia: Regional anaesthesia and sedation also need recovery.
✘ Only children: All ages need recovery care.'),
('PON 415 · Post-Anaesthesia Care (PACU)', 'A study released in 1947 helped make the PACU standard because it showed that', '["Nearly half of deaths in the first 24 hours after surgery were preventable", "Patients recover faster at home after major surgery", "Anaesthesia was no longer dangerous", "Recovery rooms increased infection"]'::jsonb, 0, '✔ Nearly half of deaths in the first 24 hours after surgery were preventable: By 1949 the PACU was considered a standard of care.

Why the other options are wrong:
✘ Recovery rooms increased infection: The study supported recovery rooms.
✘ Patients recover faster at home after major surgery: This was not the finding.
✘ Anaesthesia was no longer dangerous: The study showed the need for close monitoring.'),
('PON 415 · Post-Anaesthesia Care (PACU)', 'About how many PACU beds are recommended per operating room?', '["No beds, patients go straight to the ward", "1.5 beds per operating room", "10 beds per operating room", "1 bed for the whole theatre suite"]'::jsonb, 1, '✔ 1.5 beds per operating room: This allows patients to flow from theatre without waiting.

Why the other options are wrong:
✘ 10 beds per operating room: This is excessive.
✘ 1 bed for the whole theatre suite: This is far too few.
✘ No beds, patients go straight to the ward: Patients need recovery first.'),
('PON 415 · Post-Anaesthesia Care (PACU)', 'In the PACU, a nurse-to-patient ratio of 2:1 means', '["Two hours of care per patient", "One nurse caring for two patients", "Two nurses caring for one critically ill or unstable patient", "Two patients per bed"]'::jsonb, 2, '✔ Two nurses caring for one critically ill or unstable patient: For example, a ventilated patient with an artificial airway.

Why the other options are wrong:
✘ One nurse caring for two patients: This is written 1:2.
✘ Two patients per bed: This is unsafe and not the meaning.
✘ Two hours of care per patient: This is not the meaning.'),
('PON 415 · Post-Anaesthesia Care (PACU)', 'When is 1:1 nursing used in the PACU?', '["When all patients are ready for discharge", "Never", "Only during the night shift", "During the first 15 minutes as the patient emerges from anaesthesia, and for unstable patients"]'::jsonb, 3, '✔ During the first 15 minutes as the patient emerges from anaesthesia, and for unstable patients: The airway is most at risk during emergence.

Why the other options are wrong:
✘ When all patients are ready for discharge: Then one nurse can care for 3–6 patients.
✘ Only during the night shift: Ratios depend on patient condition, not time.
✘ Never: 1:1 care is standard at first.'),
('PON 415 · Post-Anaesthesia Care (PACU)', 'In the PACU, oxygen saturation is recorded', '["Only if the patient complains", "Only at discharge", "Every 5 minutes for the first 15 minutes, then BP, pulse and respirations every 15 minutes", "Once an hour from arrival"]'::jsonb, 2, '✔ Every 5 minutes for the first 15 minutes, then BP, pulse and respirations every 15 minutes: Temperature is recorded at least once.

Why the other options are wrong:
✘ Once an hour from arrival: This is too infrequent.
✘ Only at discharge: This is unsafe.
✘ Only if the patient complains: Patients may not be able to complain.'),
('PON 415 · Post-Anaesthesia Care (PACU)', 'Patients recovering from general anaesthesia should receive about what concentration of oxygen during emergence?', '["5%", "21% only", "30–40%", "100% for 24 hours"]'::jsonb, 2, '✔ 30–40%: Older adults, those with lung disease, and those after thoracic or upper abdominal surgery may need oxygen throughout their stay.

Why the other options are wrong:
✘ 5%: This is less than room air.
✘ 21% only: This is room air and may not prevent hypoxaemia.
✘ 100% for 24 hours: Prolonged high oxygen is not routine.'),
('PON 415 · Post-Anaesthesia Care (PACU)', 'Why should every PACU patient have blood glucose checked at least once?', '["Only to bill the patient", "Because anaesthesia always lowers glucose to zero", "The stress of surgery can unmask undiagnosed diabetes, and some patients become hypoglycaemic", "Because insulin is given to everyone in PACU"]'::jsonb, 2, '✔ The stress of surgery can unmask undiagnosed diabetes, and some patients become hypoglycaemic: Liver disease reduces glycogen stores.

Why the other options are wrong:
✘ Because anaesthesia always lowers glucose to zero: This is not true.
✘ Only to bill the patient: Glucose is a safety check.
✘ Because insulin is given to everyone in PACU: Insulin is not routine.'),
('PON 415 · Post-Anaesthesia Care (PACU)', 'Why do patients recover more slowly after a long operation?', '["Long operations use no anaesthetic", "The patient is always hypoglycaemic", "More anaesthetic is stored in body tissues and takes longer to leave", "Long operations cause less tissue storage"]'::jsonb, 2, '✔ More anaesthetic is stored in body tissues and takes longer to leave: Poor ventilation and liver or kidney disease also slow recovery.

Why the other options are wrong:
✘ Long operations use no anaesthetic: They use more.
✘ The patient is always hypoglycaemic: This is not the main reason.
✘ Long operations cause less tissue storage: The opposite is true.'),
('PON 415 · Post-Anaesthesia Care (PACU)', 'Inhaled anaesthetic gases are removed from the body mainly through the', '["Bowel", "Kidneys", "Lungs", "Skin"]'::jsonb, 2, '✔ Lungs: Patients who breathe poorly after surgery take longer to clear the anaesthetic.

Why the other options are wrong:
✘ Kidneys: The kidneys excrete many IV drugs but not volatile gases mainly.
✘ Skin: Very little leaves through the skin.
✘ Bowel: Gases are not removed through the bowel.'),
('PON 415 · Post-Anaesthesia Care (PACU)', 'About what proportion of major anaesthesia-related incidents are respiratory?', '["None, all are cardiac", "About 1%", "About two-thirds", "About 10%"]'::jsonb, 2, '✔ About two-thirds: Airway obstruction, hypoxaemia and hypoventilation are the commonest serious PACU problems.

Why the other options are wrong:
✘ About 1%: This greatly underestimates them.
✘ None, all are cardiac: Respiratory problems are the commonest.
✘ About 10%: This underestimates them.'),
('PON 415 · Post-Anaesthesia Care (PACU)', 'A PACU patient after morphine has a respiratory rate of 6 a minute, pinpoint pupils and is hard to rouse. The drug to prepare is', '["Naloxone", "Adrenaline", "Flumazenil", "Neostigmine"]'::jsonb, 0, '✔ Naloxone: It is a pure opioid antagonist. Support the airway and breathing first, and watch for re-sedation as naloxone wears off.

Why the other options are wrong:
✘ Flumazenil: This reverses benzodiazepines.
✘ Neostigmine: This reverses non-depolarising muscle relaxants.
✘ Adrenaline: This is for anaphylaxis or cardiac arrest.'),
('PON 415 · Post-Anaesthesia Care (PACU)', 'The Visual Analogue Scale (VAS) for pain is', '["Six faces showing different pain levels", "A 10 cm line from \"no pain\" to \"worst possible pain\" on which the patient marks their pain", "A list of words such as mild, moderate and severe", "A measure of sedation"]'::jsonb, 1, '✔ A 10 cm line from "no pain" to "worst possible pain" on which the patient marks their pain: The distance is measured to give a score.

Why the other options are wrong:
✘ Six faces showing different pain levels: This is the Wong-Baker FACES scale.
✘ A list of words such as mild, moderate and severe: This is the simple descriptor scale.
✘ A measure of sedation: It measures pain.'),
('PON 415 · Post-Anaesthesia Care (PACU)', 'The Wong-Baker FACES scale is especially useful for', '["Assessing sedation in ventilated patients", "Measuring blood pressure", "Only unconscious adults", "Children and people who cannot easily describe their pain"]'::jsonb, 3, '✔ Children and people who cannot easily describe their pain: Patients point to the face that matches how much it hurts.

Why the other options are wrong:
✘ Measuring blood pressure: It is a pain scale.
✘ Only unconscious adults: Unconscious patients cannot point to faces.
✘ Assessing sedation in ventilated patients: Other scales are used for sedation.'),
('PON 415 · Post-Anaesthesia Care (PACU)', 'NSAIDs such as ibuprofen and diclofenac relieve pain by', '["Causing sleep", "Binding to opioid receptors in the brain", "Blocking nerve conduction like local anaesthetic", "Blocking prostaglandin synthesis at the site of tissue injury"]'::jsonb, 3, '✔ Blocking prostaglandin synthesis at the site of tissue injury: Prostaglandins sensitise pain receptors.

Why the other options are wrong:
✘ Binding to opioid receptors in the brain: This is how opioids work.
✘ Blocking nerve conduction like local anaesthetic: This is how local anaesthetics work.
✘ Causing sleep: NSAIDs are not sedatives.'),
('PON 415 · Post-Anaesthesia Care (PACU)', 'Which is a side effect of opioid analgesics?', '["High blood sugar only", "Diarrhoea and hyperactivity", "Dilated pupils and fast breathing", "Nausea, sedation, respiratory depression and constipation"]'::jsonb, 3, '✔ Nausea, sedation, respiratory depression and constipation: Tolerance and dependence can develop with long use.

Why the other options are wrong:
✘ Diarrhoea and hyperactivity: Opioids usually cause constipation and sedation.
✘ Dilated pupils and fast breathing: Opioids cause pinpoint pupils and slow breathing.
✘ High blood sugar only: This is not a typical opioid effect.'),
('PON 415 · Post-Anaesthesia Care (PACU)', 'Which is a discharge criterion from the PACU after general anaesthesia?', '["Awake and oriented, with stable vital signs for 15–30 minutes, not hypothermic, not bleeding, pain controlled and not vomiting", "Still deeply sedated but breathing", "Vomiting but comfortable", "Hypothermic but awake"]'::jsonb, 0, '✔ Awake and oriented, with stable vital signs for 15–30 minutes, not hypothermic, not bleeding, pain controlled and not vomiting: The patient must also maintain the airway and oxygen saturation.

Why the other options are wrong:
✘ Still deeply sedated but breathing: This patient is not ready.
✘ Vomiting but comfortable: Vomiting must be controlled.
✘ Hypothermic but awake: Hypothermia must be corrected first.'),
('PON 415 · Post-Anaesthesia Care (PACU)', 'The five items scored in the Aldrete score are', '["Pain, nausea, bleeding, urine output and fluid intake", "Heart rate, colour, tone, reflexes and breathing", "Activity, respiration, circulation, consciousness and oxygen saturation", "Eye, verbal and motor responses"]'::jsonb, 2, '✔ Activity, respiration, circulation, consciousness and oxygen saturation: Each scores 0–2, giving a maximum of 10. A score of 8–10 (9 in many units) indicates readiness for discharge.

Why the other options are wrong:
✘ Pain, nausea, bleeding, urine output and fluid intake: The PADSS adds pain, nausea and bleeding.
✘ Eye, verbal and motor responses: These are the GCS components.
✘ Heart rate, colour, tone, reflexes and breathing: These are Apgar components.'),
('PON 415 · Post-Anaesthesia Care (PACU)', 'The Post-Anaesthesia Discharge Scoring System (PADSS) adds which items to the Aldrete criteria?', '["Hearing and vision", "Height and weight", "Pain, nausea and vomiting, and surgical bleeding", "Blood group and cross-match"]'::jsonb, 2, '✔ Pain, nausea and vomiting, and surgical bleeding: It is used for day-case discharge home.

Why the other options are wrong:
✘ Blood group and cross-match: These are not discharge items.
✘ Height and weight: These are not discharge items.
✘ Hearing and vision: These are not part of PADSS.'),
('PON 415 · Post-Anaesthesia Care (PACU)', 'A patient who had spinal anaesthesia should not leave the PACU until', '["They have walked a kilometre", "The surgeon has seen them the next day", "The sensory and motor block is wearing off as per local policy", "They have eaten a full meal"]'::jsonb, 2, '✔ The sensory and motor block is wearing off as per local policy: The patient must be safe to move and able to feel pressure areas.

Why the other options are wrong:
✘ They have eaten a full meal: This is not required.
✘ They have walked a kilometre: This is not required.
✘ The surgeon has seen them the next day: Discharge from PACU is much sooner.'),
('PON 415 · Post-Anaesthesia Care (PACU)', 'Who is responsible for the discharge of a patient from the PACU?', '["The patient''s relatives", "Nobody, the patient leaves when they choose", "A doctor (usually the anaesthetist), often using set criteria applied by the PACU nurse", "The porter"]'::jsonb, 2, '✔ A doctor (usually the anaesthetist), often using set criteria applied by the PACU nurse: The PACU nurse then hands over fully to the ward nurse.

Why the other options are wrong:
✘ The patient''s relatives: They do not decide discharge.
✘ The porter: Porters transport patients.
✘ Nobody, the patient leaves when they choose: Discharge follows criteria.'),
('PAN 414 · Anaesthesia', 'Surgical anaesthesia is best described as', '["Any drug that lowers blood pressure", "Permanent loss of feeling", "Sleep caused by tiredness", "A harmless and reversible state of insensibility that allows surgery without hindrance to the surgeon or harm to the patient"]'::jsonb, 3, '✔ A harmless and reversible state of insensibility that allows surgery without hindrance to the surgeon or harm to the patient: General anaesthesia also implies unconsciousness.

Why the other options are wrong:
✘ Permanent loss of feeling: Anaesthesia must be reversible.
✘ Sleep caused by tiredness: Natural sleep is not anaesthesia.
✘ Any drug that lowers blood pressure: This is not anaesthesia.'),
('PAN 414 · Anaesthesia', 'Which is part of pre-anaesthetic evaluation?', '["Choosing the suture size", "Counting swabs", "Skin closure technique", "History, examination, ASA class, airway assessment, drugs, allergies and fasting status"]'::jsonb, 3, '✔ History, examination, ASA class, airway assessment, drugs, allergies and fasting status: Comorbidities such as hypertension, diabetes, asthma and anaemia are optimised.

Why the other options are wrong:
✘ Skin closure technique: This is a surgical step.
✘ Choosing the suture size: This is surgical.
✘ Counting swabs: This is a nursing safety step.'),
('PAN 414 · Anaesthesia', 'Capnography mainly monitors', '["Oxygenation only", "Body temperature", "Depth of muscle relaxation", "Ventilation, by measuring exhaled carbon dioxide"]'::jsonb, 3, '✔ Ventilation, by measuring exhaled carbon dioxide: Pulse oximetry monitors oxygenation; ECG and BP monitor circulation.

Why the other options are wrong:
✘ Oxygenation only: Pulse oximetry measures oxygen saturation.
✘ Body temperature: A temperature probe does this.
✘ Depth of muscle relaxation: Neuromuscular monitoring does this.'),
('PAN 414 · Anaesthesia', 'Neuromuscular monitoring is used during anaesthesia when', '["Muscle relaxants are given, to guide dosing and safe reversal", "The patient is awake for a local procedure", "The patient has spinal anaesthesia only", "It is never used"]'::jsonb, 0, '✔ Muscle relaxants are given, to guide dosing and safe reversal: Residual paralysis after surgery is dangerous.

Why the other options are wrong:
✘ The patient has spinal anaesthesia only: No relaxant is given.
✘ The patient is awake for a local procedure: No relaxant is given.
✘ It is never used: It is a standard monitor with relaxants.'),
('PAN 414 · Anaesthesia', 'Before every theatre list, the anaesthetic team should check', '["The anaesthetic machine, oxygen supply, breathing circuits and suction", "Only the patient''s name", "Nothing until a problem occurs", "Only the operating light"]'::jsonb, 0, '✔ The anaesthetic machine, oxygen supply, breathing circuits and suction: Equipment failure can be fatal.

Why the other options are wrong:
✘ Only the patient''s name: Equipment must also be checked.
✘ Only the operating light: The light is checked, but airway equipment is vital.
✘ Nothing until a problem occurs: Checks prevent problems.'),
('PAN 414 · Anaesthesia', 'Multimodal analgesia means', '["Using different types of pain relief together to improve control and reduce opioid needs", "Giving pain relief only after the patient complains", "Avoiding all pain relief", "Giving only one opioid in high doses"]'::jsonb, 0, '✔ Using different types of pain relief together to improve control and reduce opioid needs: For example paracetamol, NSAIDs, local anaesthetic blocks and opioids together.

Why the other options are wrong:
✘ Giving only one opioid in high doses: This is single-mode.
✘ Avoiding all pain relief: Pain must be treated.
✘ Giving pain relief only after the patient complains: Pain should be anticipated and prevented.'),
('PAN 414 · Anaesthesia', 'Which anaesthetic complication must the team always be ready to recognise and treat early?', '["Normal vital signs", "Hair growth", "Airway obstruction, hypoxia, arrhythmias, anaphylaxis and malignant hyperthermia", "Improved appetite"]'::jsonb, 2, '✔ Airway obstruction, hypoxia, arrhythmias, anaphylaxis and malignant hyperthermia: Preparedness for emergencies is a core principle.

Why the other options are wrong:
✘ Hair growth: This is unrelated.
✘ Improved appetite: This is not a complication.
✘ Normal vital signs: These are not complications.'),
('PAN 414 · Anaesthesia', 'The highest priority in anaesthesia practice is', '["The surgeon''s convenience", "Using the cheapest drugs", "Patient safety", "Finishing the list quickly"]'::jsonb, 2, '✔ Patient safety: Ethical principles include autonomy, confidentiality, continuing education and clear communication.

Why the other options are wrong:
✘ Finishing the list quickly: Speed must not come before safety.
✘ Using the cheapest drugs: Cost matters but safety comes first.
✘ The surgeon''s convenience: Safety comes first.'),
('PAN 414 · Anaesthesia', 'Regional anaesthesia includes', '["IV propofol alone", "Oral paracetamol", "Inhaled sevoflurane alone", "Spinal, epidural and peripheral nerve blocks"]'::jsonb, 3, '✔ Spinal, epidural and peripheral nerve blocks: Local anaesthesia, general anaesthesia and sedation are other techniques.

Why the other options are wrong:
✘ Inhaled sevoflurane alone: This is general anaesthesia.
✘ IV propofol alone: This is general anaesthesia or sedation.
✘ Oral paracetamol: This is an analgesic, not anaesthesia.'),
('PAN 412 · Pharmacology', 'Pharmacokinetics is best described as', '["The study of poisons only", "What the drug does to the body", "What the body does to the drug, through absorption, distribution, metabolism and excretion", "The use of drugs to treat disease"]'::jsonb, 2, '✔ What the body does to the drug, through absorption, distribution, metabolism and excretion: Pharmacodynamics is what the drug does to the body.

Why the other options are wrong:
✘ What the drug does to the body: This is pharmacodynamics.
✘ The study of poisons only: This is toxicology.
✘ The use of drugs to treat disease: This is therapeutics.'),
('PAN 412 · Pharmacology', 'Pharmacodynamics is the study of', '["The effects of drugs on the body and their mechanisms of action", "How drugs are absorbed and excreted", "Drug prices", "Where drugs come from"]'::jsonb, 0, '✔ The effects of drugs on the body and their mechanisms of action: For example, how atropine blocks muscarinic receptors.

Why the other options are wrong:
✘ How drugs are absorbed and excreted: This is pharmacokinetics.
✘ Where drugs come from: This is pharmacognosy (sources of drugs).
✘ Drug prices: This is pharmacoeconomics.'),
('PAN 412 · Pharmacology', 'Which drug is obtained from a plant source?', '["Heparin", "Magnesium sulphate", "Morphine (from the opium poppy)", "Penicillin"]'::jsonb, 2, '✔ Morphine (from the opium poppy): Digoxin, atropine and quinine also come from plants.

Why the other options are wrong:
✘ Heparin: This comes from animal tissue.
✘ Magnesium sulphate: This is a mineral.
✘ Penicillin: This comes from a mould (micro-organism).'),
('PAN 412 · Pharmacology', 'Human insulin and tissue plasminogen activator are now produced by', '["Fermentation of penicillin mould", "Recombinant DNA technology", "Mining", "Extraction from plants"]'::jsonb, 1, '✔ Recombinant DNA technology: Monoclonal antibodies are made by the hybridoma technique.

Why the other options are wrong:
✘ Extraction from plants: These are not plant products.
✘ Mining: These are not minerals.
✘ Fermentation of penicillin mould: This makes penicillin.'),
('PAN 412 · Pharmacology', 'Bioavailability of a drug given intravenously is', '["100%", "It depends only on the patient''s mood", "0%", "50%"]'::jsonb, 0, '✔ 100%: The whole dose enters the circulation directly. Oral drugs have lower bioavailability because of incomplete absorption and first-pass metabolism.

Why the other options are wrong:
✘ 0%: The drug enters the blood directly.
✘ 50%: IV bioavailability is complete.
✘ It depends only on the patient''s mood: Bioavailability depends on route and absorption.'),
('PAN 412 · Pharmacology', 'First-pass metabolism means', '["The drug is absorbed through the skin", "The first dose is always the strongest", "The drug is excreted unchanged in urine", "Some of an oral drug is broken down in the gut wall and liver before it reaches the systemic circulation"]'::jsonb, 3, '✔ Some of an oral drug is broken down in the gut wall and liver before it reaches the systemic circulation: This is why glyceryl trinitrate is given under the tongue.

Why the other options are wrong:
✘ The drug is excreted unchanged in urine: This is renal excretion.
✘ The drug is absorbed through the skin: This is transdermal absorption.
✘ The first dose is always the strongest: This is not the meaning.'),
('PAN 412 · Pharmacology', 'Why is glyceryl trinitrate (GTN) given sublingually rather than swallowed?', '["It is not absorbed at all from the mouth", "It tastes better under the tongue", "Swallowed GTN is largely destroyed by first-pass metabolism; sublingual absorption bypasses the liver", "Swallowing it causes immediate overdose"]'::jsonb, 2, '✔ Swallowed GTN is largely destroyed by first-pass metabolism; sublingual absorption bypasses the liver: It acts within minutes for angina.

Why the other options are wrong:
✘ It tastes better under the tongue: Taste is not the reason.
✘ It is not absorbed at all from the mouth: It is well absorbed from the mouth.
✘ Swallowing it causes immediate overdose: This is not true.'),
('PAN 412 · Pharmacology', 'Which drugs are absorbed best?', '["Drugs taken with large meals always", "Highly ionised drugs", "Large solid particles", "Lipid-soluble, un-ionised drugs"]'::jsonb, 3, '✔ Lipid-soluble, un-ionised drugs: They pass easily through cell membranes. Highly ionised drugs such as heparin are poorly absorbed orally.

Why the other options are wrong:
✘ Highly ionised drugs: These are poorly absorbed.
✘ Drugs taken with large meals always: Food can reduce absorption of some drugs.
✘ Large solid particles: Smaller particles absorb better.'),
('PAN 412 · Pharmacology', 'Tetracycline should not be taken with milk because', '["It binds (chelates) calcium in the food, reducing its absorption", "Milk turns it into a different antibiotic", "Milk makes it too strong", "Milk destroys the bottle"]'::jsonb, 0, '✔ It binds (chelates) calcium in the food, reducing its absorption: Antacids and iron also reduce its absorption.

Why the other options are wrong:
✘ Milk makes it too strong: Milk reduces absorption.
✘ Milk destroys the bottle: This is not relevant.
✘ Milk turns it into a different antibiotic: This does not happen.'),
('PAN 412 · Pharmacology', 'Only which form of a drug in the plasma is active and can be metabolised and excreted?', '["The form stored in fat only", "The free (unbound) form", "The protein-bound form", "All forms equally"]'::jsonb, 1, '✔ The free (unbound) form: The protein-bound form acts as a reservoir and prolongs action.

Why the other options are wrong:
✘ The protein-bound form: Bound drug is inactive until released.
✘ The form stored in fat only: Stored drug is not acting.
✘ All forms equally: Only the free form is active.'),
('PAN 412 · Pharmacology', 'A patient on warfarin is started on a drug that displaces warfarin from plasma proteins. The risk is', '["No effect at all", "Bleeding, because more free warfarin is available", "Low blood sugar", "Clotting, because warfarin stops working"]'::jsonb, 1, '✔ Bleeding, because more free warfarin is available: Warfarin is about 99% protein-bound, so a small displacement greatly increases free drug.

Why the other options are wrong:
✘ Clotting, because warfarin stops working: Displacement increases its effect.
✘ No effect at all: Displacement interactions can be serious.
✘ Low blood sugar: This is not the expected effect.'),
('PAN 412 · Pharmacology', 'Acidic drugs bind mainly to which plasma protein?', '["Albumin", "Haemoglobin", "Insulin", "Fibrinogen"]'::jsonb, 0, '✔ Albumin: Basic drugs bind mainly to α1-acid glycoprotein.

Why the other options are wrong:
✘ Haemoglobin: Haemoglobin carries oxygen, not most drugs.
✘ Fibrinogen: This is a clotting protein.
✘ Insulin: Insulin is a hormone, not a carrier protein.'),
('PAN 412 · Pharmacology', 'Which statement about penicillin and the blood–brain barrier is correct?', '["Penicillin always crosses the healthy barrier easily", "The blood–brain barrier only blocks water", "Penicillin crosses the healthy blood–brain barrier poorly but enters the CSF better when the meninges are inflamed", "Nothing can ever cross the blood–brain barrier"]'::jsonb, 2, '✔ Penicillin crosses the healthy blood–brain barrier poorly but enters the CSF better when the meninges are inflamed: This is why high doses are used in meningitis.

Why the other options are wrong:
✘ Penicillin always crosses the healthy barrier easily: Penicillin is poorly lipid-soluble and crosses poorly.
✘ Nothing can ever cross the blood–brain barrier: Lipid-soluble drugs cross easily.
✘ The blood–brain barrier only blocks water: It restricts many drugs.'),
('PAN 412 · Pharmacology', 'Thiopentone is stored mainly in', '["Bone", "The retina", "The thyroid", "Fat (adipose tissue)"]'::jsonb, 3, '✔ Fat (adipose tissue): Its lipid solubility lets it accumulate in fat, which prolongs recovery with repeated doses.

Why the other options are wrong:
✘ Bone: Tetracycline is stored in bone and teeth.
✘ The retina: Chloroquine accumulates in the retina.
✘ The thyroid: Iodine accumulates in the thyroid.'),
('PAN 412 · Pharmacology', 'Phase II drug metabolism involves', '["Conjugation with substances such as glucuronic acid to make the drug more water-soluble", "Oxidation, reduction and hydrolysis", "Excretion through the lungs", "Absorption from the gut"]'::jsonb, 0, '✔ Conjugation with substances such as glucuronic acid to make the drug more water-soluble: Phase I involves oxidation, reduction and hydrolysis.

Why the other options are wrong:
✘ Oxidation, reduction and hydrolysis: These are phase I reactions.
✘ Absorption from the gut: Absorption is not metabolism.
✘ Excretion through the lungs: This is excretion.'),
('PAN 412 · Pharmacology', 'The main organ of drug metabolism is the', '["Liver", "Skin", "Spleen", "Heart"]'::jsonb, 0, '✔ Liver: The kidney is the main organ of excretion. Liver disease slows drug metabolism.

Why the other options are wrong:
✘ Spleen: The spleen is not a major site of drug metabolism.
✘ Heart: The heart does not metabolise most drugs.
✘ Skin: The skin metabolises only small amounts.'),
('PAN 412 · Pharmacology', 'Volatile anaesthetic gases and alcohol are excreted partly through the', '["Sweat only", "Lungs", "They are never excreted", "Breast milk only"]'::jsonb, 1, '✔ Lungs: Excretion through the lungs explains the smell of alcohol on the breath and recovery from inhaled anaesthesia by breathing.

Why the other options are wrong:
✘ Sweat only: Sweat excretes very little.
✘ Breast milk only: Milk excretes small amounts.
✘ They are never excreted: They are excreted mainly by the lungs.'),
('PAN 412 · Pharmacology', 'Plasma half-life (t½) is', '["The time for the plasma concentration of a drug to fall by half", "The age at which a drug expires", "Half of the maximum dose", "The time to absorb half a tablet"]'::jsonb, 0, '✔ The time for the plasma concentration of a drug to fall by half: It guides how often a drug is given. Steady state takes about 4–5 half-lives.

Why the other options are wrong:
✘ Half of the maximum dose: This is not half-life.
✘ The time to absorb half a tablet: This is not the definition.
✘ The age at which a drug expires: This is shelf life.'),
('PAN 412 · Pharmacology', 'An antagonist is a drug that', '["Binds to a receptor and blocks the action of an agonist without producing a response itself", "Binds to a receptor and produces a full response", "Never binds to receptors", "Binds and produces a weak response"]'::jsonb, 0, '✔ Binds to a receptor and blocks the action of an agonist without producing a response itself: For example, atropine blocks acetylcholine at muscarinic receptors.

Why the other options are wrong:
✘ Binds to a receptor and produces a full response: This is an agonist.
✘ Binds and produces a weak response: This is a partial agonist.
✘ Never binds to receptors: Antagonists bind to receptors.'),
('PAN 412 · Pharmacology', 'Competitive (reversible) antagonism can be overcome by', '["Giving more antagonist", "Increasing the concentration of the agonist", "Lowering the agonist dose", "Nothing, it is permanent"]'::jsonb, 1, '✔ Increasing the concentration of the agonist: The agonist and antagonist compete for the same receptor.

Why the other options are wrong:
✘ Nothing, it is permanent: This describes irreversible antagonism.
✘ Giving more antagonist: This increases the block.
✘ Lowering the agonist dose: This makes the block stronger.'),
('PAN 412 · Pharmacology', 'Insulin and glucagon having opposite effects on blood glucose is an example of', '["Chemical antagonism", "Competitive receptor antagonism", "Physiological antagonism", "Synergism"]'::jsonb, 2, '✔ Physiological antagonism: They act at different sites to produce opposite effects.

Why the other options are wrong:
✘ Chemical antagonism: In chemical antagonism the drugs react directly with each other.
✘ Competitive receptor antagonism: They do not compete for the same receptor.
✘ Synergism: Synergism increases the effect.'),
('PAN 412 · Pharmacology', 'When two drugs given together produce an effect greater than the sum of their separate effects, this is called', '["Tachyphylaxis", "Synergism (potentiation)", "Antagonism", "An additive effect"]'::jsonb, 1, '✔ Synergism (potentiation): An additive effect is equal to the sum.

Why the other options are wrong:
✘ Antagonism: Antagonism reduces the effect.
✘ An additive effect: Additive means equal to the sum.
✘ Tachyphylaxis: This is rapid tolerance.'),
('PAN 412 · Pharmacology', 'An antacid neutralising stomach acid is an example of', '["Receptor agonism", "Replacement therapy", "Chemical action (chemical antagonism)", "Enzyme inhibition"]'::jsonb, 2, '✔ Chemical action (chemical antagonism): Activated charcoal adsorbing a poison is an example of physical action.

Why the other options are wrong:
✘ Receptor agonism: Antacids do not act on receptors.
✘ Enzyme inhibition: This is not how antacids work.
✘ Replacement therapy: Antacids do not replace a missing substance.'),
('PAN 412 · Pharmacology', 'Allopurinol works by', '["Neutralising stomach acid", "Blocking calcium channels", "Inhibiting the enzyme xanthine oxidase, reducing uric acid production", "Killing bacteria"]'::jsonb, 2, '✔ Inhibiting the enzyme xanthine oxidase, reducing uric acid production: This is an example of drug action through enzymes.

Why the other options are wrong:
✘ Blocking calcium channels: This is the action of calcium-channel blockers.
✘ Neutralising stomach acid: This is the action of antacids.
✘ Killing bacteria: Allopurinol is not an antibiotic.'),
('PAN 412 · Pharmacology', 'Using Young''s formula, what is the dose for a 6-year-old if the adult dose is 500 mg?', '["500 mg", "250 mg", "About 167 mg", "60 mg"]'::jsonb, 2, '✔ About 167 mg: Young''s formula is age ÷ (age + 12) × adult dose, so 6 ÷ 18 × 500 ≈ 167 mg. Weight-based dosing is more accurate in practice.

Why the other options are wrong:
✘ 250 mg: This is half the adult dose.
✘ 500 mg: This is the full adult dose.
✘ 60 mg: This does not follow the formula.'),
('PAN 412 · Pharmacology', 'Magnesium sulphate given orally acts as a purgative but given IV acts as an anticonvulsant. This shows that drug action is modified by', '["Genetic acetylation", "The patient''s sex", "Tachyphylaxis", "The route of administration"]'::jsonb, 3, '✔ The route of administration: Applied topically it can also reduce local oedema.

Why the other options are wrong:
✘ The patient''s sex: Sex is not the explanation here.
✘ Tachyphylaxis: This is rapid tolerance.
✘ Genetic acetylation: This affects drugs such as isoniazid.'),
('PAN 412 · Pharmacology', 'A patient with G6PD deficiency may develop haemolysis after taking', '["Vitamin C in food", "Primaquine, sulphonamides or quinolones", "Paracetamol in normal doses", "Oral rehydration salts"]'::jsonb, 1, '✔ Primaquine, sulphonamides or quinolones: Genetic enzyme deficiency changes the response to these drugs.

Why the other options are wrong:
✘ Paracetamol in normal doses: This is generally safe.
✘ Oral rehydration salts: These do not cause haemolysis.
✘ Vitamin C in food: Normal dietary amounts do not cause haemolysis.'),
('PAN 412 · Pharmacology', 'Tachyphylaxis is', '["Drug synergism", "A slow build-up of drug to toxic levels", "Rapid development of tolerance when a drug is given repeatedly at short intervals", "An allergic reaction"]'::jsonb, 2, '✔ Rapid development of tolerance when a drug is given repeatedly at short intervals: It is also called acute tolerance.

Why the other options are wrong:
✘ A slow build-up of drug to toxic levels: This is cumulation.
✘ An allergic reaction: Allergy is different.
✘ Drug synergism: Synergism increases effect.'),
('PAN 412 · Pharmacology', 'Digoxin toxicity can occur from cumulation because', '["Cumulation only occurs with antibiotics", "Digoxin is eliminated slowly, so repeated doses build up in the body", "Digoxin is never absorbed", "Digoxin is eliminated very quickly"]'::jsonb, 1, '✔ Digoxin is eliminated slowly, so repeated doses build up in the body: Kidney impairment increases the risk. Monitor pulse and levels.

Why the other options are wrong:
✘ Digoxin is eliminated very quickly: It is eliminated slowly.
✘ Digoxin is never absorbed: It is absorbed orally.
✘ Cumulation only occurs with antibiotics: Any slowly eliminated drug can accumulate.'),
('PAN 412 · Pharmacology', 'A placebo is', '["A type of vaccine", "A very strong painkiller", "A drug antidote", "An inert preparation with no drug activity that looks like the real medicine"]'::jsonb, 3, '✔ An inert preparation with no drug activity that looks like the real medicine: Its effect comes from the patient''s expectation.

Why the other options are wrong:
✘ A very strong painkiller: A placebo has no active drug.
✘ A drug antidote: It is not an antidote.
✘ A type of vaccine: It is not a vaccine.'),
('PAN 412 · Pharmacology', 'Slow and fast acetylators differ in their response to', '["Water", "Insulin only", "Isoniazid, hydralazine and some sulphonamides", "Oxygen"]'::jsonb, 2, '✔ Isoniazid, hydralazine and some sulphonamides: Slow acetylators have higher drug levels and more side effects.

Why the other options are wrong:
✘ Insulin only: Insulin is not acetylated in this way.
✘ Oxygen: Oxygen is not affected by acetylation.
✘ Water: Water is not a drug metabolised by acetylation.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'Haynes and colleagues (2009) showed that using the WHO Surgical Safety Checklist reduced deaths from about', '["0.8% to 1.5%", "50% to 10%", "1.5% to 0.8%, and serious complications from 11% to 7%", "It had no effect on deaths"]'::jsonb, 2, '✔ 1.5% to 0.8%, and serious complications from 11% to 7%: These are falls of about 47% and 36%. The checklist was published in 2008.

Why the other options are wrong:
✘ 50% to 10%: These numbers are far too high.
✘ 0.8% to 1.5%: This reverses the direction.
✘ It had no effect on deaths: It reduced deaths significantly.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'In the Five Steps to Safer Surgery, the briefing takes place', '["Before the start of the operating list", "After the patient leaves the theatre", "Before the skin incision for each patient", "At the end of the day"]'::jsonb, 0, '✔ Before the start of the operating list: The team introduces itself and discusses concerns about staff, equipment, surgery and anaesthesia for each patient.

Why the other options are wrong:
✘ After the patient leaves the theatre: This is sign out or debriefing.
✘ Before the skin incision for each patient: This is the time out.
✘ At the end of the day: This is the debriefing.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'Sign in, in the WHO checklist, is done', '["Before the patient leaves the theatre", "Before the skin incision", "Before induction of anaesthesia", "At the end of the list"]'::jsonb, 2, '✔ Before induction of anaesthesia: The team confirms identity, procedure, consent, site marking, allergies, airway risk and expected blood loss, and checks the machine and drugs.

Why the other options are wrong:
✘ Before the skin incision: This is the time out.
✘ Before the patient leaves the theatre: This is sign out.
✘ At the end of the list: This is the debriefing.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'Time out is done', '["After closure", "Before induction", "In the ward before premedication", "Immediately before the skin incision"]'::jsonb, 3, '✔ Immediately before the skin incision: The whole team confirms the patient, procedure and site, critical events, antibiotic prophylaxis, thromboprophylaxis and imaging.

Why the other options are wrong:
✘ Before induction: This is sign in.
✘ In the ward before premedication: This is not time out.
✘ After closure: This is sign out.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'At sign out, the team confirms', '["The patient''s fasting time", "Only the next patient''s name", "The site marking", "The procedure recorded, instrument, swab and sharps counts correct, specimens labelled, equipment problems and the post-operative plan"]'::jsonb, 3, '✔ The procedure recorded, instrument, swab and sharps counts correct, specimens labelled, equipment problems and the post-operative plan: It is done before the patient leaves the theatre.

Why the other options are wrong:
✘ The patient''s fasting time: This is checked before surgery.
✘ The site marking: This is checked at sign in and time out.
✘ Only the next patient''s name: Sign out is about the current patient.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'The purpose of the debriefing at the end of the list is to', '["Count swabs before closure", "Blame individuals for mistakes", "Check the patient''s identity before induction", "Review what went well and what did not, learn from incidents and fix problems such as faulty equipment"]'::jsonb, 3, '✔ Review what went well and what did not, learn from incidents and fix problems such as faulty equipment: It builds a safety culture.

Why the other options are wrong:
✘ Blame individuals for mistakes: The aim is learning, not blame.
✘ Check the patient''s identity before induction: This is sign in.
✘ Count swabs before closure: This is part of counts and sign out.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'Which are the key pillars of safe surgery mentioned in the lecture?', '["Speed, silence, secrecy and size", "Availability, safety, affordability and timeliness", "Sutures, swabs, scalpels and syringes", "Admission, anaesthesia, abdomen and aftercare"]'::jsonb, 1, '✔ Availability, safety, affordability and timeliness: Surgery must be safe, accessible, affordable and done in time.

Why the other options are wrong:
✘ Speed, silence, secrecy and size: These are not the pillars.
✘ Sutures, swabs, scalpels and syringes: These are equipment.
✘ Admission, anaesthesia, abdomen and aftercare: These are not the pillars.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'Children are described as "not miniature adults" because', '["They differ anatomically, physiologically, psychologically and developmentally, with differences that change with age", "They never feel pain", "They need adult drug doses", "They are simply smaller versions of adults"]'::jsonb, 0, '✔ They differ anatomically, physiologically, psychologically and developmentally, with differences that change with age: Doses, fluids, blood volume and approach must be adjusted.

Why the other options are wrong:
✘ They are simply smaller versions of adults: This is the misconception being corrected.
✘ They never feel pain: Children feel pain.
✘ They need adult drug doses: Doses are weight-based.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'The approximate blood volume of a term neonate is', '["80–90 ml/kg", "The same total volume as an adult", "150 ml/kg", "20 ml/kg"]'::jsonb, 0, '✔ 80–90 ml/kg: A 3 kg baby has only about 250 ml of blood, so small losses matter.

Why the other options are wrong:
✘ 20 ml/kg: This is far too low.
✘ 150 ml/kg: This is too high.
✘ The same total volume as an adult: A baby''s total volume is tiny.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'Why are swabs often weighed and suction measured carefully during paediatric surgery?', '["To charge for the swabs", "Because swabs are reused", "A small absolute blood loss is a large proportion of a child''s blood volume", "Because children bleed less than adults always"]'::jsonb, 2, '✔ A small absolute blood loss is a large proportion of a child''s blood volume: Accurate measurement guides transfusion.

Why the other options are wrong:
✘ To charge for the swabs: The reason is safety.
✘ Because children bleed less than adults always: Blood loss must still be measured.
✘ Because swabs are reused: Swabs are not reused.'),
('PON 423 · Urology', 'TURP is performed through the', '["Urethra, using a resectoscope with an electrical wire loop", "Back (flank)", "Perineum", "Abdomen through a lower midline incision"]'::jsonb, 0, '✔ Urethra, using a resectoscope with an electrical wire loop: No external incision is needed.

Why the other options are wrong:
✘ Abdomen through a lower midline incision: This is open (retropubic) prostatectomy.
✘ Perineum: This is perineal prostatectomy.
✘ Back (flank): This is used for kidney surgery.'),
('PON 423 · Urology', 'TURP is mainly performed for', '["Moderate to severe benign prostatic hyperplasia when medical treatment fails", "Urethral stricture in women", "Bladder exstrophy", "Kidney stones"]'::jsonb, 0, '✔ Moderate to severe benign prostatic hyperplasia when medical treatment fails: It removes obstructing tissue to improve urine flow.

Why the other options are wrong:
✘ Kidney stones: These are treated by ureteroscopy, PCNL or lithotripsy.
✘ Bladder exstrophy: This is a congenital anomaly.
✘ Urethral stricture in women: This is not a TURP indication.'),
('PON 423 · Urology', 'Which is a storage symptom of BPH?', '["Terminal dribbling", "Nocturia and urgency", "Weak stream", "Hesitancy"]'::jsonb, 1, '✔ Nocturia and urgency: Voiding symptoms include hesitancy, weak stream and straining.

Why the other options are wrong:
✘ Hesitancy: This is a voiding symptom.
✘ Weak stream: This is a voiding symptom.
✘ Terminal dribbling: This is a voiding symptom.'),
('PON 423 · Urology', 'Finasteride treats BPH by', '["Killing bacteria", "Dissolving stones", "Inhibiting 5α-reductase so the prostate shrinks over several months", "Relaxing smooth muscle within hours"]'::jsonb, 2, '✔ Inhibiting 5α-reductase so the prostate shrinks over several months: Alpha-blockers such as tamsulosin act faster by relaxing the prostate and bladder neck.

Why the other options are wrong:
✘ Relaxing smooth muscle within hours: This describes alpha-blockers.
✘ Killing bacteria: It is not an antibiotic.
✘ Dissolving stones: It does not affect stones.'),
('PON 423 · Urology', 'Why is PSA checked before TURP?', '["To check kidney function", "To measure urine flow", "To check blood group", "To look for possible prostate cancer"]'::jsonb, 3, '✔ To look for possible prostate cancer: The resected chips are also sent for histology.

Why the other options are wrong:
✘ To check kidney function: Urea and creatinine do this.
✘ To check blood group: Group and save does this.
✘ To measure urine flow: Uroflowmetry does this.'),
('PON 423 · Urology', 'During TURP, tissue is usually resected starting with the', '["Bladder dome", "Median lobe, then the lateral lobes", "External sphincter", "Kidney"]'::jsonb, 1, '✔ Median lobe, then the lateral lobes: Bleeding vessels are coagulated with diathermy and chips are washed out.

Why the other options are wrong:
✘ Kidney: The kidney is not involved.
✘ Bladder dome: The dome is not resected.
✘ External sphincter: Damage to it causes incontinence.'),
('PON 423 · Urology', 'Why is spinal anaesthesia often preferred for TURP?', '["It prevents all complications", "It makes the patient bleed more", "The patient stays awake, so early signs of TUR syndrome such as confusion and restlessness are noticed", "It is required by law"]'::jsonb, 2, '✔ The patient stays awake, so early signs of TUR syndrome such as confusion and restlessness are noticed: It also gives good pain relief.

Why the other options are wrong:
✘ It makes the patient bleed more: It may reduce bleeding.
✘ It is required by law: Either spinal or general may be used.
✘ It prevents all complications: It helps detection but does not prevent all complications.'),
('PON 423 · Urology', 'TUR syndrome is caused by', '["Absorption of irrigation fluid (especially glycine) through open prostatic veins, causing fluid overload and low sodium", "Too much blood transfusion", "Spinal anaesthesia", "Infection with E. coli"]'::jsonb, 0, '✔ Absorption of irrigation fluid (especially glycine) through open prostatic veins, causing fluid overload and low sodium: Signs include confusion, nausea, bradycardia and hypertension, then hypotension and seizures.

Why the other options are wrong:
✘ Too much blood transfusion: This causes transfusion overload, not TUR syndrome.
✘ Infection with E. coli: This causes urosepsis.
✘ Spinal anaesthesia: Spinal anaesthesia does not cause TUR syndrome.'),
('PON 423 · Urology', 'Which irrigation fluid is used with monopolar TURP?', '["1.5% glycine, a non-conducting solution", "Water for injection always", "Normal saline", "Blood"]'::jsonb, 0, '✔ 1.5% glycine, a non-conducting solution: Bipolar TURP can use normal saline, which lowers the risk of TUR syndrome.

Why the other options are wrong:
✘ Normal saline: Saline conducts current and cannot be used with monopolar diathermy.
✘ Water for injection always: Water causes haemolysis if absorbed and is less used.
✘ Blood: Blood is not an irrigation fluid.'),
('PON 423 · Urology', 'After TURP, continuous bladder irrigation is run through a', '["3-way Foley catheter, adjusted to keep the outflow light pink and free of clots", "2-way catheter", "Chest drain", "Nasogastric tube"]'::jsonb, 0, '✔ 3-way Foley catheter, adjusted to keep the outflow light pink and free of clots: The third channel allows fluid in while urine and fluid drain out.

Why the other options are wrong:
✘ 2-way catheter: It has no irrigation channel.
✘ Nasogastric tube: This drains the stomach.
✘ Chest drain: This drains the pleura.'),
('PON 423 · Urology', 'During continuous bladder irrigation, true urine output is calculated as', '["Total drainage plus irrigation fluid", "Total drainage minus irrigation fluid put in", "It cannot be calculated", "Irrigation fluid alone"]'::jsonb, 1, '✔ Total drainage minus irrigation fluid put in: This detects oliguria hidden by large irrigation volumes.

Why the other options are wrong:
✘ Total drainage plus irrigation fluid: This double-counts.
✘ Irrigation fluid alone: This is not urine.
✘ It cannot be calculated: It is calculated from the chart.'),
('PON 423 · Urology', 'After TURP, a patient has severe lower abdominal pain, no drainage from the catheter and a distended bladder. The likely problem is', '["Catheter blockage by clots", "TUR syndrome", "Retrograde ejaculation", "Normal recovery"]'::jsonb, 0, '✔ Catheter blockage by clots: Stop the irrigation inflow, check the tubing and wash out the catheter as per policy, and inform the surgeon.

Why the other options are wrong:
✘ Normal recovery: This is an emergency.
✘ TUR syndrome: TUR syndrome causes confusion and low sodium.
✘ Retrograde ejaculation: This is a late complication.'),
('PON 423 · Urology', 'The commonest late complication of TURP is', '["Death", "Bladder exstrophy", "Kidney stones", "Retrograde ejaculation, where semen passes back into the bladder"]'::jsonb, 3, '✔ Retrograde ejaculation, where semen passes back into the bladder: Patients should be told before surgery.

Why the other options are wrong:
✘ Bladder exstrophy: This is congenital.
✘ Kidney stones: These are not the commonest late complication.
✘ Death: Death is rare.'),
('PON 423 · Urology', 'Bladder spasms after TURP are often treated with', '["Diuretics", "Thrombolytics", "Alpha-blockers", "An anticholinergic such as oxybutynin"]'::jsonb, 3, '✔ An anticholinergic such as oxybutynin: Spasms are painful and may push urine around the catheter.

Why the other options are wrong:
✘ Diuretics: These increase urine but do not stop spasms.
✘ Alpha-blockers: These relax the prostate and bladder neck.
✘ Thrombolytics: These dissolve clots and would increase bleeding.'),
('PON 423 · Urology', 'Before discharge after TURP, the patient is advised to', '["Restrict fluids", "Never pass urine at night", "Drink 2–3 litres a day, avoid straining (stool softeners), heavy lifting and sex for a few weeks, and report heavy bleeding", "Lift heavy objects to strengthen the pelvic floor"]'::jsonb, 2, '✔ Drink 2–3 litres a day, avoid straining (stool softeners), heavy lifting and sex for a few weeks, and report heavy bleeding: Straining can cause secondary bleeding.

Why the other options are wrong:
✘ Restrict fluids: Good fluid intake keeps the urine clear.
✘ Lift heavy objects to strengthen the pelvic floor: Heavy lifting can cause bleeding.
✘ Never pass urine at night: This is not advice.'),
('PON 423 · Urology', 'A trial without catheter (TWOC) after TURP means', '["Checking the catheter balloon for leaks", "Removing the bladder", "Removing the catheter and checking that the patient passes urine well with little residual", "Replacing the catheter with a larger one"]'::jsonb, 2, '✔ Removing the catheter and checking that the patient passes urine well with little residual: It is usually done after 1–3 days.

Why the other options are wrong:
✘ Removing the bladder: This is cystectomy.
✘ Replacing the catheter with a larger one: This is not a trial without catheter.
✘ Checking the catheter balloon for leaks: This is not a TWOC.'),
('PON 423 · Urology', 'The main reason for doing a testicular biopsy is to', '["Remove kidney stones", "Investigate male infertility, especially azoospermia, or retrieve sperm for IVF/ICSI", "Treat hydrocele", "Diagnose a suspected testicular cancer through the scrotum"]'::jsonb, 1, '✔ Investigate male infertility, especially azoospermia, or retrieve sperm for IVF/ICSI: It shows whether sperm are being made.

Why the other options are wrong:
✘ Diagnose a suspected testicular cancer through the scrotum: Suspected cancer is treated by inguinal orchidectomy, not scrotal biopsy.
✘ Treat hydrocele: Hydrocele is treated by hydrocelectomy.
✘ Remove kidney stones: This is unrelated.'),
('PON 423 · Urology', 'Azoospermia means', '["Absence of a testis", "Painful ejaculation", "No sperm in the semen", "Very low sperm count"]'::jsonb, 2, '✔ No sperm in the semen: It may be obstructive (normal production, blocked ducts) or non-obstructive (production failure).

Why the other options are wrong:
✘ Very low sperm count: This is oligospermia.
✘ Painful ejaculation: This is not azoospermia.
✘ Absence of a testis: This is anorchia.'),
('PON 423 · Urology', 'Obstructive azoospermia differs from non-obstructive azoospermia in that', '["It is caused by kidney stones", "Sperm production is normal but the ducts are blocked", "There is no sperm production at all", "It cannot be diagnosed by biopsy"]'::jsonb, 1, '✔ Sperm production is normal but the ducts are blocked: In non-obstructive azoospermia the testis itself does not make enough sperm.

Why the other options are wrong:
✘ There is no sperm production at all: This describes non-obstructive azoospermia.
✘ It is caused by kidney stones: This is not the cause.
✘ It cannot be diagnosed by biopsy: Biopsy helps distinguish the two.'),
('PON 423 · Urology', 'Why must a suspected testicular cancer NOT be biopsied through the scrotum?', '["Biopsy always cures the cancer", "It can spread tumour into the scrotal lymphatics; the testis is removed through an inguinal orchidectomy instead", "The testis is too small to biopsy", "Cancer cannot be seen under a microscope"]'::jsonb, 1, '✔ It can spread tumour into the scrotal lymphatics; the testis is removed through an inguinal orchidectomy instead: Diagnosis uses ultrasound and tumour markers.

Why the other options are wrong:
✘ The testis is too small to biopsy: Size is not the reason.
✘ Cancer cannot be seen under a microscope: It can be seen.
✘ Biopsy always cures the cancer: Biopsy is diagnostic only.'),
('PON 423 · Urology', 'TESE stands for', '["Testicular sperm extraction", "Total excision of scrotal epidermis", "Testicular stone extraction", "Transurethral examination of seminal epithelium"]'::jsonb, 0, '✔ Testicular sperm extraction: Sperm are taken directly from testicular tissue for IVF/ICSI.

Why the other options are wrong:
✘ Total excision of scrotal epidermis: This is not the term.
✘ Transurethral examination of seminal epithelium: This is not the term.
✘ Testicular stone extraction: This is not a procedure.'),
('PON 423 · Urology', 'Which open testicular biopsy layer is incised to reach the seminiferous tubules?', '["The tunica albuginea", "The peritoneum", "The pericardium", "The dura mater"]'::jsonb, 0, '✔ The tunica albuginea: It is the tough fibrous capsule of the testis and is closed with fine absorbable sutures.

Why the other options are wrong:
✘ The pericardium: This surrounds the heart.
✘ The peritoneum: This lines the abdomen.
✘ The dura mater: This covers the brain.'),
('PON 423 · Urology', 'A testicular biopsy specimen for histology should be handled by', '["Leaving it dry on the trolley", "Avoiding crushing the tissue and placing it in the fixative the laboratory specifies (Bouin''s or Davidson''s is preferred)", "Squeezing it firmly with toothed forceps", "Placing it in tap water"]'::jsonb, 1, '✔ Avoiding crushing the tissue and placing it in the fixative the laboratory specifies (Bouin''s or Davidson''s is preferred): Formalin can distort the tubules. Sperm retrieval samples go in culture medium to the embryology lab.

Why the other options are wrong:
✘ Squeezing it firmly with toothed forceps: Crushing damages the tubules.
✘ Leaving it dry on the trolley: It must be fixed promptly.
✘ Placing it in tap water: Water damages tissue.'),
('PON 423 · Urology', 'The most common complication after testicular biopsy is', '["Hearing loss", "Pain", "Death", "Kidney failure"]'::jsonb, 1, '✔ Pain: Bleeding, haematoma, infection and scrotal oedema can also occur.

Why the other options are wrong:
✘ Death: This is extremely rare.
✘ Kidney failure: This is unrelated.
✘ Hearing loss: This is unrelated.'),
('PON 423 · Urology', 'After testicular biopsy, the patient should be advised to', '["Run long distances the next day", "Apply hot water bottles to the scrotum continuously", "Stop all fluids", "Wear scrotal support, avoid strenuous activity for 1–2 weeks and avoid intercourse for about a week"]'::jsonb, 3, '✔ Wear scrotal support, avoid strenuous activity for 1–2 weeks and avoid intercourse for about a week: Keep the wound clean and take prescribed pain relief.

Why the other options are wrong:
✘ Run long distances the next day: This increases bleeding risk.
✘ Apply hot water bottles to the scrotum continuously: Heat increases swelling.
✘ Stop all fluids: Fluids are not restricted.'),
('PON 423 · Urology', 'Which is an absolute contraindication to testicular biopsy?', '["An uncontrolled bleeding disorder or patient refusal", "Infertility", "Age over 25", "Azoospermia"]'::jsonb, 0, '✔ An uncontrolled bleeding disorder or patient refusal: Active scrotal infection and anticoagulants are relative contraindications.

Why the other options are wrong:
✘ Infertility: This is the indication.
✘ Azoospermia: This is an indication.
✘ Age over 25: Age is not a contraindication.'),
('PON 423 · Urology', 'Foley catheter size in Charrière (French) units refers to', '["The volume of the balloon", "The outer circumference in millimetres (about 3 times the diameter)", "The length of the catheter in centimetres", "The age of the patient"]'::jsonb, 1, '✔ The outer circumference in millimetres (about 3 times the diameter): A 18 Ch catheter has a diameter of about 6 mm.

Why the other options are wrong:
✘ The length of the catheter in centimetres: Ch refers to circumference.
✘ The volume of the balloon: Balloon volume is marked separately.
✘ The age of the patient: This is unrelated.'),
('PON 423 · Urology', 'A Foley catheter balloon should be filled with', '["Tap water", "Air", "Sterile water, in the volume stated on the catheter", "Normal saline always"]'::jsonb, 2, '✔ Sterile water, in the volume stated on the catheter: Saline can crystallise in the channel and stop the balloon deflating.

Why the other options are wrong:
✘ Air: Air allows the balloon to float and deflate.
✘ Tap water: Tap water is not sterile.
✘ Normal saline always: Saline may crystallise.'),
('PON 423 · Urology', 'Which endoscope is passed through a small incision in the back into the kidney to remove large stones?', '["Laryngoscope", "Colonoscope", "Cystoscope", "Nephroscope"]'::jsonb, 3, '✔ Nephroscope: This is percutaneous nephrolithotomy (PCNL).

Why the other options are wrong:
✘ Cystoscope: This views the bladder through the urethra.
✘ Laryngoscope: This views the larynx.
✘ Colonoscope: This views the colon.'),
('PON 423 · Urology', 'A ureteroscope is used to', '["Look at the bladder only", "Examine the stomach", "Remove the prostate", "View and treat conditions in the ureter and renal pelvis, such as stones"]'::jsonb, 3, '✔ View and treat conditions in the ureter and renal pelvis, such as stones: A laser fibre or basket passes through its working channel.

Why the other options are wrong:
✘ Look at the bladder only: The cystoscope does this.
✘ Remove the prostate: The resectoscope does this.
✘ Examine the stomach: A gastroscope does this.'),
('PON 423 · Urology', 'Urethral sounds are used to', '["Crush bladder stones", "Measure the uterus", "Dilate urethral strictures gradually, passing smooth curved rods of increasing size", "Listen to bladder sounds"]'::jsonb, 2, '✔ Dilate urethral strictures gradually, passing smooth curved rods of increasing size: Force can create a false passage.

Why the other options are wrong:
✘ Listen to bladder sounds: They are not listening instruments.
✘ Crush bladder stones: A lithotrite does this.
✘ Measure the uterus: A uterine sound does this.'),
('PON 423 · Urology', 'A lithotrite is used to', '["Remove the prostate", "Drain the kidney", "Crush bladder stones so the fragments can be washed out", "Measure urine flow"]'::jsonb, 2, '✔ Crush bladder stones so the fragments can be washed out: The procedure is called litholapaxy.

Why the other options are wrong:
✘ Measure urine flow: Uroflowmetry does this.
✘ Remove the prostate: A resectoscope does this.
✘ Drain the kidney: A nephrostomy tube does this.'),
('PON 423 · Urology', 'A guidewire in urology acts as', '["A safety pathway for passing catheters, stents and scopes through the urinary tract", "A suture", "A stone crusher", "A cutting instrument"]'::jsonb, 0, '✔ A safety pathway for passing catheters, stents and scopes through the urinary tract: It keeps access if the scope is withdrawn.

Why the other options are wrong:
✘ A cutting instrument: It does not cut.
✘ A stone crusher: A lithotrite crushes stones.
✘ A suture: It is not a suture.'),
('PON 423 · Urology', 'Flexible fibre-optic ureteroscopes and cystoscopes should be', '["Autoclaved after every case", "Coiled tightly in a drawer", "Leak-tested, cleaned and given high-level disinfection or low-temperature sterilisation, never autoclaved", "Wiped with a dry cloth only"]'::jsonb, 2, '✔ Leak-tested, cleaned and given high-level disinfection or low-temperature sterilisation, never autoclaved: Autoclaving damages fibre-optics and lenses.

Why the other options are wrong:
✘ Autoclaved after every case: This destroys heat-sensitive scopes.
✘ Wiped with a dry cloth only: This is inadequate decontamination.
✘ Coiled tightly in a drawer: This damages the fibre-optics.'),
('PON 423 · Urology', 'Before disinfecting or sterilising urological instruments, the first step is', '["Storing them in a cupboard", "Sterilising them without cleaning", "Thorough cleaning to remove blood, tissue and urine with enzymatic detergent and brushes", "Soaking them in tap water for a week"]'::jsonb, 2, '✔ Thorough cleaning to remove blood, tissue and urine with enzymatic detergent and brushes: Disinfectants and sterilants cannot work through organic debris.

Why the other options are wrong:
✘ Sterilising them without cleaning: Debris prevents sterilisation.
✘ Storing them in a cupboard: They must be cleaned first.
✘ Soaking them in tap water for a week: This damages instruments and does not clean them.'),
('PON 423 · Urology', 'Rough insertion of a catheter or sound can cause', '["Cleft palate", "Kidney stones", "A false passage, mucosal tears, perforation and later urethral stricture", "Improved urine flow"]'::jsonb, 2, '✔ A false passage, mucosal tears, perforation and later urethral stricture: Gentle technique and good lubrication prevent this.

Why the other options are wrong:
✘ Improved urine flow: Trauma worsens problems.
✘ Kidney stones: This is not a direct result.
✘ Cleft palate: This is unrelated.'),
('GSO 410 · Occupational Health & Ergonomics', 'The word ergonomics comes from Greek words meaning', '["Body and mind", "Health and safety", "Energy and motion", "Work (ergon) and laws (nomos), so \"the laws of work\""]'::jsonb, 3, '✔ Work (ergon) and laws (nomos), so "the laws of work": Ergonomics fits the work to the worker.

Why the other options are wrong:
✘ Energy and motion: This is not the derivation.
✘ Body and mind: This is not the derivation.
✘ Health and safety: This is not the derivation.'),
('GSO 410 · Occupational Health & Ergonomics', 'The basic principle of ergonomics is to', '["Choose only strong workers", "Fit the work to the worker, not the worker to the work", "Fit the worker to the work by training only", "Make work as fast as possible regardless of strain"]'::jsonb, 1, '✔ Fit the work to the worker, not the worker to the work: Tasks, tools and workstations are designed around people''s sizes, abilities and limits.

Why the other options are wrong:
✘ Fit the worker to the work by training only: Training helps but design comes first.
✘ Make work as fast as possible regardless of strain: Ergonomics balances safety and productivity.
✘ Choose only strong workers: Ergonomics designs for a wide range of people.'),
('GSO 410 · Occupational Health & Ergonomics', 'The International Ergonomics Association divides ergonomics into which three domains?', '["Medical, surgical and nursing", "Primary, secondary and tertiary", "Physical, cognitive and organisational", "Hot, cold and neutral"]'::jsonb, 2, '✔ Physical, cognitive and organisational: Physical deals with the body, cognitive with mental processes, and organisational with systems and teamwork.

Why the other options are wrong:
✘ Medical, surgical and nursing: These are not the domains.
✘ Primary, secondary and tertiary: These are levels of prevention.
✘ Hot, cold and neutral: These are not the domains.'),
('GSO 410 · Occupational Health & Ergonomics', 'Mental workload, memory and decision-making are concerns of', '["Organisational ergonomics", "Cognitive ergonomics", "Physical ergonomics", "Anthropometry"]'::jsonb, 1, '✔ Cognitive ergonomics: Physical ergonomics deals with posture and lifting; organisational with teamwork and shift design.

Why the other options are wrong:
✘ Physical ergonomics: This deals with body mechanics.
✘ Organisational ergonomics: This deals with systems and structures.
✘ Anthropometry: This is body measurement.'),
('GSO 410 · Occupational Health & Ergonomics', 'Teamwork, communication and shift design are concerns of', '["Organisational ergonomics", "Kinesiology only", "Physical ergonomics", "Cognitive ergonomics"]'::jsonb, 0, '✔ Organisational ergonomics: It optimises sociotechnical systems such as crew resource management and work schedules.

Why the other options are wrong:
✘ Physical ergonomics: This deals with posture and handling.
✘ Cognitive ergonomics: This deals with mental processes.
✘ Kinesiology only: Kinesiology studies body movement.'),
('GSO 410 · Occupational Health & Ergonomics', 'The three main ergonomic stressors to consider in job evaluation are', '["Age, sex and religion", "Force, awkward or static posture, and repetition", "Lighting, music and colour only", "Salary, holidays and uniforms"]'::jsonb, 1, '✔ Force, awkward or static posture, and repetition: Any of these, alone or together, increases the risk of injury.

Why the other options are wrong:
✘ Salary, holidays and uniforms: These are not ergonomic stressors.
✘ Lighting, music and colour only: These matter but are not the three main stressors.
✘ Age, sex and religion: These are not job stressors.'),
('GSO 410 · Occupational Health & Ergonomics', 'Which movement combination is most commonly linked with back injuries during lifting?', '["Standing upright with the load close to the body", "Walking on flat ground", "Sitting with back support", "Bending followed by twisting"]'::jsonb, 3, '✔ Bending followed by twisting: Keep the load close, bend the knees and turn with the feet rather than twisting the spine.

Why the other options are wrong:
✘ Standing upright with the load close to the body: This is safe technique.
✘ Walking on flat ground: This is low risk.
✘ Sitting with back support: This is low risk.'),
('GSO 410 · Occupational Health & Ergonomics', 'According to the lecture, loads heavier than about how much should be lifted by two or more people or with mechanical aids?', '["About 2 kg", "About 23 kg (50 lb)", "About 100 kg", "There is no limit"]'::jsonb, 1, '✔ About 23 kg (50 lb): In nursing, hoists, slide sheets and trolleys should be used for patients wherever possible.

Why the other options are wrong:
✘ About 100 kg: This is far too heavy for one person.
✘ About 2 kg: This is a light load.
✘ There is no limit: Heavy loads cause injury.'),
('GSO 410 · Occupational Health & Ergonomics', 'Cumulative trauma disorders are', '["Ergonomic injuries from strain that builds up over time", "Injuries from a single car crash", "Inherited bone diseases", "Infections spread by touch"]'::jsonb, 0, '✔ Ergonomic injuries from strain that builds up over time: Repetitive strain injuries and musculoskeletal disorders are related terms.

Why the other options are wrong:
✘ Injuries from a single car crash: This is acute trauma.
✘ Infections spread by touch: These are not ergonomic injuries.
✘ Inherited bone diseases: These are not caused by work.'),
('GSO 410 · Occupational Health & Ergonomics', 'Which is a common work-related upper-limb injury?', '["Carpal tunnel syndrome", "Appendicitis", "Cleft palate", "Glaucoma"]'::jsonb, 0, '✔ Carpal tunnel syndrome: Tendinitis, rotator cuff injury, epicondylitis and trigger finger are others.

Why the other options are wrong:
✘ Appendicitis: This is not a work-related limb injury.
✘ Glaucoma: This is an eye disease.
✘ Cleft palate: This is congenital.'),
('GSO 410 · Occupational Health & Ergonomics', 'Which is one of the eight ergonomic risk factors?', '["Taking regular breaks", "Good lighting", "Vibration from tools and equipment", "Drinking enough water"]'::jsonb, 2, '✔ Vibration from tools and equipment: Others are repetition, awkward posture, force, static position, contact pressure, extreme temperature and work stress.

Why the other options are wrong:
✘ Drinking enough water: This is protective.
✘ Taking regular breaks: This is protective.
✘ Good lighting: This is protective.'),
('GSO 410 · Occupational Health & Ergonomics', 'A scrub nurse standing still at the operating table for hours is exposed mainly to which risk factor?', '["Stationary (static) position", "Vibration", "Extreme heat only", "Forceful pounding"]'::jsonb, 0, '✔ Stationary (static) position: Static posture fatigues muscles and joints. Micro-breaks, anti-fatigue mats and changing posture help.

Why the other options are wrong:
✘ Vibration: This comes from vibrating tools.
✘ Extreme heat only: Theatres are kept at a controlled temperature.
✘ Forceful pounding: This is not the main factor.'),
('GSO 410 · Occupational Health & Ergonomics', 'Cold working conditions increase injury risk because cold', '["Speeds up healing", "Increases strength", "Reduces feeling, blood flow, muscle flexibility and strength", "Has no effect"]'::jsonb, 2, '✔ Reduces feeling, blood flow, muscle flexibility and strength: Heat, in contrast, increases fatigue and heat stress.

Why the other options are wrong:
✘ Increases strength: Cold reduces strength.
✘ Has no effect: Cold affects the body.
✘ Speeds up healing: Cold does not speed up healing.'),
('GSO 410 · Occupational Health & Ergonomics', 'The lecture states that the chance of ergonomic injury increases with', '["Fewer risk factors", "Regular breaks", "More risk factors and longer exposure to them", "Shorter exposure"]'::jsonb, 2, '✔ More risk factors and longer exposure to them: Reducing or removing risk factors lowers the chance of injury.

Why the other options are wrong:
✘ Fewer risk factors: Fewer risk factors lower risk.
✘ Shorter exposure: Shorter exposure lowers risk.
✘ Regular breaks: Breaks reduce risk.'),
('GSO 410 · Occupational Health & Ergonomics', 'A Nigerian study of nurses in Ibadan found that nurses with more than 20 years'' experience were', '["Less likely to be affected than students", "About 4 times more likely to develop work-related musculoskeletal disorders than those with 11–20 years", "Never affected by musculoskeletal disorders", "Unaffected by lifting patients"]'::jsonb, 1, '✔ About 4 times more likely to develop work-related musculoskeletal disorders than those with 11–20 years: Getting help with heavy patients was a key coping strategy.

Why the other options are wrong:
✘ Never affected by musculoskeletal disorders: They were more affected.
✘ Less likely to be affected than students: The study compared experience groups.
✘ Unaffected by lifting patients: Lifting is a major risk.'),
('GSO 410 · Occupational Health & Ergonomics', 'After a workplace ergonomic injury, the lecture advises that the worker should', '["Stop working forever", "Hide the injury to avoid paperwork", "Return immediately to the same task without changes", "Not return to the same unchanged conditions; the equipment or activity that caused the injury must be changed"]'::jsonb, 3, '✔ Not return to the same unchanged conditions; the equipment or activity that caused the injury must be changed: Early treatment in a workplace clinic also helps.

Why the other options are wrong:
✘ Return immediately to the same task without changes: The injury is likely to recur.
✘ Hide the injury to avoid paperwork: Early reporting prevents worse harm.
✘ Stop working forever: Most workers can return with changes.'),
('GSO 410 · Occupational Health & Ergonomics', 'Anthropometry is', '["The study of ancient civilisations", "The measurement of human body size, shape, strength and working capacity", "The measurement of blood pressure", "The study of drugs"]'::jsonb, 1, '✔ The measurement of human body size, shape, strength and working capacity: It is used to design chairs, desks and workspaces, usually for the 5th to 95th percentile of users.

Why the other options are wrong:
✘ The study of ancient civilisations: This is anthropology.
✘ The measurement of blood pressure: This is sphygmomanometry.
✘ The study of drugs: This is pharmacology.'),
('GSO 410 · Occupational Health & Ergonomics', 'Grip strength is measured with a', '["Spirometer", "Thermometer", "Dynamometer", "Goniometer"]'::jsonb, 2, '✔ Dynamometer: Women''s grip strength is typically about 60–67% of men''s, and both decline after about 50.

Why the other options are wrong:
✘ Thermometer: This measures temperature.
✘ Spirometer: This measures lung volumes.
✘ Goniometer: This measures joint angles.'),
('GSO 410 · Occupational Health & Ergonomics', 'Muscle strength usually peaks at about what age?', '["20–30 years, then gradually declines", "It never changes with age", "60–70 years", "5–10 years"]'::jsonb, 0, '✔ 20–30 years, then gradually declines: Older workers bring experience, judgement and planning skills that increase with age.

Why the other options are wrong:
✘ 5–10 years: Strength is still developing then.
✘ 60–70 years: Strength is declining by then.
✘ It never changes with age: Strength changes with age.'),
('GSO 410 · Occupational Health & Ergonomics', 'Which is a health-related component of physical fitness?', '["Cardiovascular endurance", "Coordination", "Reaction time", "Agility"]'::jsonb, 0, '✔ Cardiovascular endurance: The five health-related components are cardiovascular endurance, muscular strength, muscular endurance, flexibility and body composition.

Why the other options are wrong:
✘ Reaction time: This is skill-related.
✘ Agility: This is skill-related.
✘ Coordination: This is skill-related.'),
('GSO 410 · Occupational Health & Ergonomics', 'Exercise differs from physical activity in that exercise is', '["Any movement at all", "Only done in a gym", "Always competitive sport", "Planned, structured and repetitive, aimed at improving or maintaining fitness"]'::jsonb, 3, '✔ Planned, structured and repetitive, aimed at improving or maintaining fitness: Physical activity is any bodily movement that uses energy above resting levels.

Why the other options are wrong:
✘ Any movement at all: That is physical activity.
✘ Always competitive sport: Exercise need not be competitive.
✘ Only done in a gym: Exercise can be done anywhere.'),
('GSO 410 · Occupational Health & Ergonomics', 'The WHO global action plan launched in 2018 aims to', '["Reduce physical inactivity by 15% by 2030", "Ban all sitting jobs", "Increase inactivity to save energy", "Make exercise compulsory in hospitals only"]'::jsonb, 0, '✔ Reduce physical inactivity by 15% by 2030: About 1.4 billion adults are insufficiently active.

Why the other options are wrong:
✘ Ban all sitting jobs: This is not the aim.
✘ Increase inactivity to save energy: This is the opposite.
✘ Make exercise compulsory in hospitals only: This is not the plan.'),
('GSO 410 · Occupational Health & Ergonomics', 'Which is a benefit of good ergonomics in the workplace?', '["Lower productivity", "Fewer injuries, less absenteeism and higher productivity", "Higher insurance costs", "More back pain"]'::jsonb, 1, '✔ Fewer injuries, less absenteeism and higher productivity: It also improves morale, quality and safety culture.

Why the other options are wrong:
✘ More back pain: Good ergonomics reduces pain.
✘ Higher insurance costs: Costs usually fall.
✘ Lower productivity: Productivity usually rises.'),
('GST 401 · Behavioural Science', 'Personality is best defined as', '["A medical diagnosis", "A person''s relatively stable pattern of thinking, feeling and behaving", "A person''s physical appearance", "A temporary mood that changes every hour"]'::jsonb, 1, '✔ A person''s relatively stable pattern of thinking, feeling and behaving: It develops from genetics, environment, culture and experience.

Why the other options are wrong:
✘ A person''s physical appearance: Appearance is not personality.
✘ A temporary mood that changes every hour: Moods change. Personality is relatively stable.
✘ A medical diagnosis: Personality is not a disease.'),
('GST 401 · Behavioural Science', 'The Big Five personality traits are', '["Openness, conscientiousness, extraversion, agreeableness and neuroticism (OCEAN)", "Type A, B, C, D and E", "Sight, hearing, smell, taste and touch", "Id, ego, superego, conscious and unconscious"]'::jsonb, 0, '✔ Openness, conscientiousness, extraversion, agreeableness and neuroticism (OCEAN): They are trait theory''s main dimensions.

Why the other options are wrong:
✘ Type A, B, C, D and E: These are not the Big Five.
✘ Id, ego, superego, conscious and unconscious: These are psychodynamic concepts.
✘ Sight, hearing, smell, taste and touch: These are the senses.'),
('GST 401 · Behavioural Science', 'Which Big Five trait is linked with better treatment adherence?', '["Extraversion", "Neuroticism", "Openness only", "Conscientiousness"]'::jsonb, 3, '✔ Conscientiousness: Conscientious people are organised and reliable, so they tend to take medicines and keep appointments.

Why the other options are wrong:
✘ Neuroticism: This is linked with health anxiety.
✘ Extraversion: This is linked with seeking social support.
✘ Openness only: Openness is linked with trying new things.'),
('GST 401 · Behavioural Science', 'High neuroticism is linked with', '["Increased health anxiety", "No interest in health", "Always ignoring symptoms", "Excellent stress control"]'::jsonb, 0, '✔ Increased health anxiety: Anxious patients may report symptoms early and need calm reassurance.

Why the other options are wrong:
✘ Always ignoring symptoms: Neuroticism usually increases concern.
✘ Excellent stress control: Neuroticism is linked with emotional distress.
✘ No interest in health: It is linked with worry about health.'),
('GST 401 · Behavioural Science', 'A patient refuses to accept a cancer diagnosis. In psychodynamic terms this is', '["Conscientiousness", "Reinforcement", "Self-actualisation", "Denial, a defence mechanism used to cope with distress"]'::jsonb, 3, '✔ Denial, a defence mechanism used to cope with distress: The nurse should respond with patience rather than labelling the patient as stubborn.

Why the other options are wrong:
✘ Self-actualisation: This is a humanistic concept of personal growth.
✘ Reinforcement: This is a learning concept.
✘ Conscientiousness: This is a personality trait.'),
('GST 401 · Behavioural Science', 'A patient who grew up seeing parents avoid hospitals now delays seeking care. This is explained best by', '["Social learning theory (behaviour learned by observation)", "Humanistic theory", "Big Five agreeableness", "Pharmacokinetics"]'::jsonb, 0, '✔ Social learning theory (behaviour learned by observation): Family and culture shape health behaviour.

Why the other options are wrong:
✘ Humanistic theory: This focuses on self-concept and growth.
✘ Big Five agreeableness: This is about cooperation.
✘ Pharmacokinetics: This is unrelated.'),
('GST 401 · Behavioural Science', 'Immunisation and screening are examples of which type of health-seeking behaviour?', '["Curative", "Rehabilitative", "Palliative", "Preventive"]'::jsonb, 3, '✔ Preventive: Curative behaviour treats illness after symptoms; rehabilitative restores ability; palliative relieves suffering.

Why the other options are wrong:
✘ Curative: This is treatment after symptoms appear.
✘ Rehabilitative: This restores function.
✘ Palliative: This relieves pain and suffering.'),
('GST 401 · Behavioural Science', 'A patient says, "If God wants me to be well, I will be well, whether I take the drugs or not." This shows', '["Type A personality", "An internal health locus of control", "Conscientiousness", "An external health locus of control"]'::jsonb, 3, '✔ An external health locus of control: The person believes health depends on fate, luck, God or others. The nurse adapts motivation and teaching.

Why the other options are wrong:
✘ An internal health locus of control: Internal locus means "my health depends on my actions".
✘ Conscientiousness: This is a personality trait about reliability.
✘ Type A personality: This is about competitiveness.'),
('GST 401 · Behavioural Science', 'Patients with an internal health locus of control usually', '["Rely completely on luck", "Avoid all health information", "Adhere better to treatment, because they believe their own actions affect their health", "Never take medicines"]'::jsonb, 2, '✔ Adhere better to treatment, because they believe their own actions affect their health: For example: "I recovered because I took my drugs correctly."

Why the other options are wrong:
✘ Never take medicines: They usually adhere better.
✘ Rely completely on luck: This is external locus.
✘ Avoid all health information: They usually seek information.'),
('GST 401 · Behavioural Science', 'A Type C personality is described as', '["Always seeking care early", "Relaxed and easy-going", "Competitive and impatient", "Passive and suppressing emotions, which may lead to delayed care"]'::jsonb, 3, '✔ Passive and suppressing emotions, which may lead to delayed care: These are tendencies, not diagnoses.

Why the other options are wrong:
✘ Competitive and impatient: This is Type A.
✘ Relaxed and easy-going: This is Type B.
✘ Always seeking care early: Type C tends to delay.'),
('GST 401 · Behavioural Science', 'A competitive, impatient Type A personality is linked with', '["Stress-related illness such as heart disease", "Guaranteed long life", "Suppressing all emotions", "Complete absence of stress"]'::jsonb, 0, '✔ Stress-related illness such as heart disease: Stress management is part of health teaching.

Why the other options are wrong:
✘ Complete absence of stress: Type A people tend to be stressed.
✘ Suppressing all emotions: This is Type C.
✘ Guaranteed long life: This is not true.'),
('GST 401 · Behavioural Science', 'Avoidance coping in illness is usually', '["Maladaptive, because the person ignores or avoids dealing with the problem", "Always the best way to cope", "A sign of conscientiousness", "The same as problem-focused coping"]'::jsonb, 0, '✔ Maladaptive, because the person ignores or avoids dealing with the problem: Problem-focused and emotion-focused coping are often more helpful.

Why the other options are wrong:
✘ Always the best way to cope: It often delays care.
✘ The same as problem-focused coping: Problem-focused coping tackles the problem.
✘ A sign of conscientiousness: It is not a trait sign.'),
('GST 401 · Behavioural Science', 'For an overwhelmed patient, the nurse should', '["Avoid explaining anything", "Label the patient as difficult", "Give all information at once in technical language", "Give simple instructions in small steps"]'::jsonb, 3, '✔ Give simple instructions in small steps: Anxious patients need calm reassurance, and independent patients should be encouraged to be autonomous.

Why the other options are wrong:
✘ Give all information at once in technical language: This increases confusion.
✘ Avoid explaining anything: Patients need information.
✘ Label the patient as difficult: Labelling is unethical.'),
('GST 401 · Behavioural Science', 'To avoid stereotyping when considering culture and personality, the nurse should', '["Assume everyone from a group behaves the same", "Refuse care to patients with different beliefs", "Ignore the patient''s beliefs", "Ask questions rather than assume"]'::jsonb, 3, '✔ Ask questions rather than assume: Respect beliefs while promoting health.

Why the other options are wrong:
✘ Assume everyone from a group behaves the same: This is stereotyping.
✘ Ignore the patient''s beliefs: Beliefs affect care.
✘ Refuse care to patients with different beliefs: This is discrimination.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'In surgical colour coding, a red (acute emergency) case should reach theatre within', '["72 hours", "8 hours", "24 hours", "2 hours"]'::jsonb, 3, '✔ 2 hours: Examples include a threatened airway, unstable trauma, extradural haematoma, torsion of the testis and acute limb ischaemia.

Why the other options are wrong:
✘ 8 hours: This is yellow (emergency).
✘ 24 hours: This is green (urgent).
✘ 72 hours: This is blue (semi-urgent).'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'A blocked VP shunt or a perforated viscus in a stable patient is coded', '["Green, within 24 hours", "Yellow, to be operated within 8 hours", "Blue, within 72 hours", "Red, within 2 hours"]'::jsonb, 1, '✔ Yellow, to be operated within 8 hours: Yellow cases are haemodynamically stable but need surgery soon to prevent harm.

Why the other options are wrong:
✘ Red, within 2 hours: Red is for immediate life- or limb-threatening cases.
✘ Green, within 24 hours: Green is for urgent but less time-critical cases.
✘ Blue, within 72 hours: Blue is semi-urgent.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'Acute appendicitis and abscess drainage are usually coded', '["Green, within 24 hours", "Blue", "Red", "Elective with no time limit"]'::jsonb, 0, '✔ Green, within 24 hours: Delay beyond this increases morbidity.

Why the other options are wrong:
✘ Red: These are not usually immediately life-threatening.
✘ Blue: Blue allows up to 72 hours.
✘ Elective with no time limit: These conditions need urgent surgery.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'Secondary suturing and tracheostomy for prolonged ventilation are coded', '["Red", "Blue (semi-urgent), within 72 hours", "Yellow", "Green"]'::jsonb, 1, '✔ Blue (semi-urgent), within 72 hours: The patient is stable but should not leave hospital without the operation.

Why the other options are wrong:
✘ Red: These are not immediate emergencies.
✘ Yellow: These do not need surgery within 8 hours.
✘ Green: These can wait up to 72 hours.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'A green case has waited 50 hours without surgery. According to the colour coding rules, it should be', '["Downgraded to blue", "Cancelled", "Left as green indefinitely", "Upgraded, because the wait is more than double the recommended time"]'::jsonb, 3, '✔ Upgraded, because the wait is more than double the recommended time: Yellow cases over 16 hours and green over 48 hours should be upgraded.

Why the other options are wrong:
✘ Cancelled: The patient still needs surgery.
✘ Left as green indefinitely: Prolonged waiting worsens outcomes.
✘ Downgraded to blue: It should be upgraded.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'Why does colour coding help in theatre?', '["It decides which surgeon is senior", "It replaces the WHO checklist", "It gives a common language for urgency and shortens the decision-to-theatre time", "It is used only for billing"]'::jsonb, 2, '✔ It gives a common language for urgency and shortens the decision-to-theatre time: It also improves fair use of theatre time and staff.

Why the other options are wrong:
✘ It decides which surgeon is senior: It is about case urgency.
✘ It replaces the WHO checklist: It does not replace safety checks.
✘ It is used only for billing: It is a prioritisation tool.'),
('PON 413 · Principles & Practice of Perioperative Nursing', 'During surgery, a "red" state such as cardiac arrest or major bleeding requires', '["Background music and casual talk", "Leaving the theatre to call relatives", "Starting the debriefing", "Speed and accuracy from everyone, with no jokes"]'::jsonb, 3, '✔ Speed and accuracy from everyone, with no jokes: Humour is appropriate only at the right time and never at the patient''s expense.

Why the other options are wrong:
✘ Background music and casual talk: This is for routine (yellow) states.
✘ Leaving the theatre to call relatives: Staff must focus on the crisis.
✘ Starting the debriefing: Debriefing comes after the list.'),
('PON 417 · Trauma & Orthopaedics', 'The word orthopaedics comes from Greek words meaning', '["\"Straight child\" (orthos = straight, paidion = child)", "\"Bone doctor\"", "\"Joint repair\"", "\"Broken bone\""]'::jsonb, 0, '✔ "Straight child" (orthos = straight, paidion = child): The term was coined by Nicolas Andry in 1741.

Why the other options are wrong:
✘ "Bone doctor": This is not the literal meaning.
✘ "Broken bone": This is not the meaning.
✘ "Joint repair": This is not the meaning.'),
('PON 417 · Trauma & Orthopaedics', 'Who is called the father of orthopaedics and coined the term in 1741?', '["Hugh Owen Thomas", "Florence Nightingale", "Nicolas Andry", "Joseph Lister"]'::jsonb, 2, '✔ Nicolas Andry: His book showed a crooked young tree tied to a straight stake, the symbol of orthopaedics.

Why the other options are wrong:
✘ Hugh Owen Thomas: He is the father of British orthopaedics and devised the Thomas splint.
✘ Joseph Lister: He introduced antiseptic surgery.
✘ Florence Nightingale: She founded modern nursing.'),
('PON 417 · Trauma & Orthopaedics', 'The "Andry tree" (a crooked sapling tied to a straight stake) represents', '["Herbal medicine", "Joint replacement", "Amputation", "Using external support to straighten a growing child''s spine or limb"]'::jsonb, 3, '✔ Using external support to straighten a growing child''s spine or limb: It became the symbol of orthopaedics.

Why the other options are wrong:
✘ Amputation: It does not represent amputation.
✘ Joint replacement: It is about correcting deformity.
✘ Herbal medicine: It is a metaphor for correction.'),
('PON 417 · Trauma & Orthopaedics', 'Hugh Owen Thomas (1834–1891), the father of British orthopaedics, is known for', '["Discovering X-rays", "Inventing antiseptic surgery", "Coining the word orthopaedics", "The Thomas splint for fractures of the femur"]'::jsonb, 3, '✔ The Thomas splint for fractures of the femur: It greatly reduced deaths from femoral fractures in the First World War.

Why the other options are wrong:
✘ Inventing antiseptic surgery: This was Joseph Lister.
✘ Coining the word orthopaedics: This was Nicolas Andry.
✘ Discovering X-rays: This was Wilhelm Röntgen.'),
('PON 417 · Trauma & Orthopaedics', 'Joseph Lister''s contribution that made complex bone surgery safer was', '["Plaster of Paris casts", "Antiseptic technique (carbolic acid)", "The Thomas splint", "The first orthopaedic hospital in Switzerland"]'::jsonb, 1, '✔ Antiseptic technique (carbolic acid): Anaesthesia was introduced by others. Together with X-rays these allowed modern orthopaedics.

Why the other options are wrong:
✘ The Thomas splint: This was Hugh Owen Thomas.
✘ Plaster of Paris casts: Plaster of Paris bandages were introduced by Mathijsen.
✘ The first orthopaedic hospital in Switzerland: This was Jean-André Venel.'),
('PON 417 · Trauma & Orthopaedics', 'Jean-André Venel is remembered for', '["Coining the word orthopaedics", "Founding the first orthopaedic institute, in Switzerland in 1780, for children with deformities", "Inventing the Thomas splint", "Describing the skeleton and naming scoliosis"]'::jsonb, 1, '✔ Founding the first orthopaedic institute, in Switzerland in 1780, for children with deformities: He made special braces for club foot and spinal deformity.

Why the other options are wrong:
✘ Coining the word orthopaedics: This was Andry.
✘ Inventing the Thomas splint: This was Thomas.
✘ Describing the skeleton and naming scoliosis: This was Galen.'),
('PON 417 · Trauma & Orthopaedics', 'Galen is credited with', '["Inventing the Thomas splint", "Introducing antisepsis", "Describing skeletal anatomy and introducing the term scoliosis", "Founding the first orthopaedic institute"]'::jsonb, 2, '✔ Describing skeletal anatomy and introducing the term scoliosis: Hippocrates set out principles of fracture and dislocation management.

Why the other options are wrong:
✘ Inventing the Thomas splint: This was Thomas.
✘ Founding the first orthopaedic institute: This was Venel.
✘ Introducing antisepsis: This was Lister.'),
('PON 417 · Trauma & Orthopaedics', 'How many bones are there in the adult axial skeleton?', '["80", "126", "206", "300"]'::jsonb, 0, '✔ 80: The appendicular skeleton has 126, making 206 in total.

Why the other options are wrong:
✘ 126: This is the appendicular skeleton.
✘ 206: This is the whole adult skeleton.
✘ 300: A newborn has about 270–300 bones before fusion.'),
('PON 417 · Trauma & Orthopaedics', 'Arthrodesis means', '["Replacement of a joint", "Looking into a joint with a scope", "Surgical fusion of a joint to stop movement", "Cutting a bone"]'::jsonb, 2, '✔ Surgical fusion of a joint to stop movement: Arthroplasty is joint replacement, and arthrotomy is incision into a joint.

Why the other options are wrong:
✘ Replacement of a joint: This is arthroplasty.
✘ Looking into a joint with a scope: This is arthroscopy.
✘ Cutting a bone: This is osteotomy.'),
('PON 417 · Trauma & Orthopaedics', 'The abbreviation WBAT means', '["Weight bearing after traction", "Weight bearing as tolerated", "Wound bandage applied tightly", "Walking before anaesthesia test"]'::jsonb, 1, '✔ Weight bearing as tolerated: NWB is non-weight bearing, TTWB toe-touch, and PWB partial weight bearing.

Why the other options are wrong:
✘ Wound bandage applied tightly: This is not the abbreviation.
✘ Walking before anaesthesia test: This is not the abbreviation.
✘ Weight bearing after traction: This is not the abbreviation.'),
('PON 417 · Trauma & Orthopaedics', 'An LRS (limb reconstruction system) is', '["A spinal brace", "A type of cast", "An internal plate under the skin", "A modular monolateral external fixator used for limb lengthening, deformity correction, bone loss and complex fractures"]'::jsonb, 3, '✔ A modular monolateral external fixator used for limb lengthening, deformity correction, bone loss and complex fractures: It can compress or distract (lengthen) bone.

Why the other options are wrong:
✘ An internal plate under the skin: This is internal fixation.
✘ A type of cast: A cast is external but not adjustable.
✘ A spinal brace: It is a limb fixator.'),
('PON 417 · Trauma & Orthopaedics', 'Avascular necrosis is', '["Inflammation of a bursa", "Death of bone tissue because of lost blood supply", "Partial dislocation of a joint", "Curvature of the spine"]'::jsonb, 1, '✔ Death of bone tissue because of lost blood supply: It commonly affects the femoral head after hip fractures or dislocations.

Why the other options are wrong:
✘ Inflammation of a bursa: This is bursitis.
✘ Partial dislocation of a joint: This is subluxation.
✘ Curvature of the spine: This is scoliosis, kyphosis or lordosis.'),
('PON 423 · Neurosurgery', 'Which investigation is fastest and best in an emergency to detect intracranial bleeding or skull fracture?', '["PET scan", "Nerve conduction study", "CT scan", "EEG"]'::jsonb, 2, '✔ CT scan: MRI gives more soft-tissue detail but takes longer and needs metal screening.

Why the other options are wrong:
✘ EEG: This records brain electrical activity.
✘ PET scan: This shows metabolism.
✘ Nerve conduction study: This tests peripheral nerves.'),
('PON 423 · Neurosurgery', 'MRI is better than CT for', '["Soft tissue detail, such as the spinal cord, brain tumours and multiple sclerosis", "Rapid detection of skull fractures in trauma", "Measuring electrical activity of the brain", "Measuring nerve conduction speed"]'::jsonb, 0, '✔ Soft tissue detail, such as the spinal cord, brain tumours and multiple sclerosis: It uses magnetic fields and radio waves, not X-rays.

Why the other options are wrong:
✘ Rapid detection of skull fractures in trauma: CT is faster and better for bone.
✘ Measuring electrical activity of the brain: EEG does this.
✘ Measuring nerve conduction speed: Nerve conduction studies do this.'),
('PON 423 · Neurosurgery', 'Before an EEG, the patient is usually asked to', '["Remove all teeth", "Wash the hair and avoid caffeine", "Fast for 24 hours", "Drink coffee to stay awake"]'::jsonb, 1, '✔ Wash the hair and avoid caffeine: Clean hair helps the scalp electrodes record well.

Why the other options are wrong:
✘ Fast for 24 hours: Long fasting is not usually required.
✘ Remove all teeth: This is not required.
✘ Drink coffee to stay awake: Caffeine is usually avoided.'),
('PON 423 · Neurosurgery', 'Electroencephalography (EEG) is used to', '["Image the spinal cord", "Measure muscle strength", "Show brain metabolism", "Diagnose epilepsy, monitor coma and help confirm brain death"]'::jsonb, 3, '✔ Diagnose epilepsy, monitor coma and help confirm brain death: It records brain electrical activity from scalp electrodes.

Why the other options are wrong:
✘ Measure muscle strength: EMG measures muscle electrical activity.
✘ Show brain metabolism: PET shows metabolism.
✘ Image the spinal cord: MRI images the spinal cord.'),
('PON 423 · Neurosurgery', 'A nerve conduction study is useful in diagnosing', '["Epilepsy", "Subarachnoid haemorrhage", "Peripheral neuropathy and carpal tunnel syndrome", "Brain tumours"]'::jsonb, 2, '✔ Peripheral neuropathy and carpal tunnel syndrome: It measures the speed of impulses along nerves.

Why the other options are wrong:
✘ Brain tumours: These are imaged with CT or MRI.
✘ Epilepsy: EEG is used for epilepsy.
✘ Subarachnoid haemorrhage: CT or lumbar puncture is used.'),
('PON 423 · Neurosurgery', 'A PET scan of the brain shows', '["Metabolic activity of brain tissue", "Speed of nerve conduction", "Muscle electrical activity", "Bone fractures"]'::jsonb, 0, '✔ Metabolic activity of brain tissue: It helps in epilepsy, tumours and dementia.

Why the other options are wrong:
✘ Bone fractures: CT shows these.
✘ Muscle electrical activity: EMG shows this.
✘ Speed of nerve conduction: Nerve conduction studies show this.'),
('PON 423 · Neurosurgery', 'A positive Babinski sign (upgoing big toe) in an adult indicates', '["Peripheral neuropathy only", "A normal finding in all adults", "An upper motor neurone lesion", "Good muscle strength"]'::jsonb, 2, '✔ An upper motor neurone lesion: It is a pathological reflex tested during the neurological examination.

Why the other options are wrong:
✘ A normal finding in all adults: In adults it is abnormal. It is normal in infants.
✘ Peripheral neuropathy only: It indicates an upper motor neurone problem.
✘ Good muscle strength: It does not measure strength.'),
('PON 423 · Neurosurgery', 'Lumbar puncture should be avoided when', '["The patient has given consent", "A mass lesion has raised the intracranial pressure", "The patient is lying on their side", "Meningitis is suspected and the CT is normal"]'::jsonb, 1, '✔ A mass lesion has raised the intracranial pressure: Removing CSF below could cause brain herniation. CT is done first if raised ICP is suspected.

Why the other options are wrong:
✘ Meningitis is suspected and the CT is normal: LP is used to confirm meningitis.
✘ The patient is lying on their side: This is the normal LP position.
✘ The patient has given consent: Consent is needed.');

insert into public.questions (id, topic, source, q, opts, ans_idx, exp, category, category_icon, is_active, is_legacy, programme)
select (select coalesce(max(id), 0) from public.questions) + row_number() over (order by d.n),
       d.category, 'Perioperative Course Notes IV (Dec 2026)', d.q, d.opts, d.ans_idx, d.exp, d.category, '', true, false, 'periop'
  from pn_new d
 where not exists (
   select 1 from public.questions y
    where y.programme = 'periop' and y.q = d.q
 );

select count(*) as periop_course_notes_4_questions
  from public.questions
 where programme = 'periop' and source = 'Perioperative Course Notes IV (Dec 2026)';

commit;
