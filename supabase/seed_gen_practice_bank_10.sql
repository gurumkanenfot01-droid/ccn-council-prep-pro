-- General Nursing practice bank 10: order-of-steps and "which patient first" priority questions across procedures, med-surg, emergencies, midwifery, community, mental health and management; cancer care in Nigeria; sickle cell, HIV and TB in children; blood vessels
-- (60 questions). Each explanation says why the right answer is right and why each wrong option is wrong.
-- Run in the Supabase SQL editor. Safe to run more than once: a question already in that app's bank
-- (same wording) is skipped. All questions go to the General Nursing & Midwifery app (gen);
-- the 'Midwifery · ...' questions are also added to the Midwifery app (mid).
--   GNS 110–220 · Anatomy & Physiology: 5
--   GNS 111–221 · Foundation of Nursing: 10
--   GNS 112/227 · Nutrition & Dietetics: 2
--   GNS 122–320 · Medical-Surgical Nursing: 13
--   GNS 123–313 · Primary Health Care & Community Health: 3
--   GNS 124 · Microbiology & Infection Control: 2
--   GNS 125–223 · Pharmacology: 3
--   GNS 312/321 · Child Health: 8
--   GNS 314 · Mental Health Nursing: 2
--   GNS 315 · Emergency & Disaster Nursing: 2
--   GST 110–321 · General Studies: 2
--   GST 310 · Management, Ethics & Professional Practice: 2
--   Midwifery · Antenatal Care: 1
--   Midwifery · Care of the Newborn: 1
--   Midwifery · Labour & Delivery: 2
--   Midwifery · Obstetric Emergencies: 2
set lock_timeout = '10s';
begin;
create temporary table pn_new (n serial, category text, q text, opts jsonb, ans_idx int, exp text) on commit drop;
insert into pn_new (category, q, opts, ans_idx, exp) values
('GNS 111–221 · Foundation of Nursing', 'Before any procedure, the FIRST thing the nurse does after greeting the patient is to', '["Confirm the patient''s identity and explain the procedure to gain consent", "Put on sterile gloves", "Document the procedure as done", "Start the procedure straight away"]'::jsonb, 0, '✔ Confirm the patient''s identity and explain the procedure to gain consent: Then hand hygiene and preparation.

Why the other options are wrong:
✘ Put on sterile gloves: Comes later.
✘ Start the procedure straight away: Unsafe and disrespectful.
✘ Document the procedure as done: Documentation comes after.'),
('GNS 111–221 · Foundation of Nursing', 'The correct order for a simple wound dressing is', '["Explain and consent, hand hygiene, prepare the trolley, remove old dressing, clean, apply new dressing, dispose, document", "Apply new dressing, then remove the old one", "Document first, then prepare", "Clean the wound before washing hands"]'::jsonb, 0, '✔ Explain and consent, hand hygiene, prepare the trolley, remove old dressing, clean, apply new dressing, dispose, document: Asepsis throughout.

Why the other options are wrong:
✘ Apply new dressing, then remove the old one: Impossible.
✘ Document first, then prepare: Records come after care.
✘ Clean the wound before washing hands: Hands first.'),
('GNS 111–221 · Foundation of Nursing', 'When giving an intramuscular injection, after checking the prescription and the patient, the nurse next', '["Injects without choosing a site", "Prepares the drug aseptically, selects and cleans the site, then injects", "Discards the prescription", "Recaps the needle before use"]'::jsonb, 1, '✔ Prepares the drug aseptically, selects and cleans the site, then injects: Check rights at each stage.

Why the other options are wrong:
✘ Injects without choosing a site: Unsafe.
✘ Recaps the needle before use: Not relevant.
✘ Discards the prescription: Not appropriate.'),
('GNS 111–221 · Foundation of Nursing', 'In urinary catheterisation, the balloon is inflated', '["Never", "After urine flows through the catheter", "When the tip is in the urethra", "Before insertion"]'::jsonb, 1, '✔ After urine flows through the catheter: Confirms placement in the bladder.

Why the other options are wrong:
✘ Before insertion: Cannot be inserted.
✘ When the tip is in the urethra: Causes injury.
✘ Never: Needed for retention.'),
('GNS 111–221 · Foundation of Nursing', 'When removing a urinary catheter, the nurse first', '["Inflates the balloon more", "Cuts the catheter", "Deflates the balloon fully with a syringe", "Pulls the catheter out quickly"]'::jsonb, 2, '✔ Deflates the balloon fully with a syringe: Then withdraws gently.

Why the other options are wrong:
✘ Pulls the catheter out quickly: Trauma if balloon is inflated.
✘ Cuts the catheter: Not recommended.
✘ Inflates the balloon more: Harmful.'),
('GNS 111–221 · Foundation of Nursing', 'In taking a blood pressure manually, the cuff is first inflated to about', '["50 mmHg", "20–30 mmHg above the point where the radial pulse disappears", "Any random level", "300 mmHg for everyone"]'::jsonb, 1, '✔ 20–30 mmHg above the point where the radial pulse disappears: Avoids missing an auscultatory gap.

Why the other options are wrong:
✘ 300 mmHg for everyone: Painful and unnecessary.
✘ 50 mmHg: Too low.
✘ Any random level: Inaccurate.'),
('GNS 111–221 · Foundation of Nursing', 'After a patient falls, the order of action is', '["Lift first, assess later", "Check for danger and responsiveness, assess for injury, call for help, then move safely and document", "Document first", "Leave the patient on the floor without assessment"]'::jsonb, 1, '✔ Check for danger and responsiveness, assess for injury, call for help, then move safely and document: Never rush to lift.

Why the other options are wrong:
✘ Lift first, assess later: Risks injury.
✘ Document first: Care comes first.
✘ Leave the patient on the floor without assessment: Unsafe.'),
('GNS 111–221 · Foundation of Nursing', 'For a patient choking who becomes unresponsive, the nurse should', '["Lower them to the floor, call for help and start CPR", "Keep giving back blows standing", "Wait for them to wake", "Give water"]'::jsonb, 0, '✔ Lower them to the floor, call for help and start CPR: Look in the mouth before breaths.

Why the other options are wrong:
✘ Keep giving back blows standing: Not once unresponsive.
✘ Give water: Unsafe.
✘ Wait for them to wake: Dangerous.'),
('GNS 111–221 · Foundation of Nursing', 'When putting on PPE for airborne precautions, the respirator should be', '["Fit-checked each time it is put on", "Shared between staff", "Worn under the chin", "Put on after entering the room"]'::jsonb, 0, '✔ Fit-checked each time it is put on: A poor seal lets particles in.

Why the other options are wrong:
✘ Worn under the chin: Not protective.
✘ Shared between staff: Unhygienic.
✘ Put on after entering the room: Before entering.'),
('GNS 111–221 · Foundation of Nursing', 'When removing PPE after caring for an isolated patient, the respirator is removed', '["Never removed", "First, inside the room", "Last, after leaving the room, by the straps", "By touching the front"]'::jsonb, 2, '✔ Last, after leaving the room, by the straps: Then hand hygiene.

Why the other options are wrong:
✘ First, inside the room: Exposure risk.
✘ By touching the front: Contaminates hands.
✘ Never removed: Not practical.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Of these four patients, the nurse should see FIRST the one with', '["A patient with mild pain scored 3/10", "A post-operative patient with BP 80/50 and pulse 130", "A patient waiting for discharge", "A patient asking for a blanket"]'::jsonb, 1, '✔ A post-operative patient with BP 80/50 and pulse 130: Signs of shock.

Why the other options are wrong:
✘ A patient asking for a blanket: Less urgent.
✘ A patient with mild pain scored 3/10: Less urgent.
✘ A patient waiting for discharge: Least urgent.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Which patient needs URGENT review?', '["A patient eating a full breakfast", "A patient with a glucose of 6 mmol/L before lunch", "A patient with stable vital signs reading", "A diabetic patient who is sweaty and confused"]'::jsonb, 3, '✔ A diabetic patient who is sweaty and confused: Possible hypoglycaemia.

Why the other options are wrong:
✘ A patient with a glucose of 6 mmol/L before lunch: Normal.
✘ A patient eating a full breakfast: Normal.
✘ A patient with stable vital signs reading: Stable.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A post-thyroidectomy patient''s priority nursing assessment is', '["Wound appearance only", "Bowel sounds", "Airway and breathing, watching for neck swelling and stridor", "Appetite"]'::jsonb, 2, '✔ Airway and breathing, watching for neck swelling and stridor: Airway first.

Why the other options are wrong:
✘ Wound appearance only: Secondary.
✘ Appetite: Not the priority.
✘ Bowel sounds: Not the priority.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A burns patient''s priority in the first hours is', '["Physiotherapy only", "Skin grafting immediately", "Airway, breathing and fluid resuscitation", "Cosmetic appearance"]'::jsonb, 2, '✔ Airway, breathing and fluid resuscitation: Shock and airway swelling kill early.

Why the other options are wrong:
✘ Cosmetic appearance: Later.
✘ Skin grafting immediately: Later.
✘ Physiotherapy only: Later.'),
('GNS 122–320 · Medical-Surgical Nursing', 'For a patient with a head injury, which finding needs IMMEDIATE action?', '["A falling GCS with one dilated pupil", "Request for water with GCS 15", "Small scalp abrasion", "Mild headache with GCS 15"]'::jsonb, 0, '✔ A falling GCS with one dilated pupil: Signs of brain compression.

Why the other options are wrong:
✘ Mild headache with GCS 15: Observe.
✘ Small scalp abrasion: Minor.
✘ Request for water with GCS 15: Minor.'),
('GNS 122–320 · Medical-Surgical Nursing', 'For a patient after cardiac catheterisation, which finding needs IMMEDIATE action?', '["Feeling hungry", "A cold, pale foot with no pulse on the puncture side", "Wanting to sleep", "Mild bruising at the site"]'::jsonb, 1, '✔ A cold, pale foot with no pulse on the puncture side: Arterial occlusion.

Why the other options are wrong:
✘ Mild bruising at the site: Common.
✘ Feeling hungry: Normal.
✘ Wanting to sleep: Normal.'),
('GNS 315 · Emergency & Disaster Nursing', 'At a scene with multiple casualties, the first action of the arriving nurse is to', '["Ensure scene safety and start triage", "Treat the first person seen fully", "Leave because it is chaotic", "Take photographs"]'::jsonb, 0, '✔ Ensure scene safety and start triage: Doing so saves the most lives.

Why the other options are wrong:
✘ Treat the first person seen fully: Delays others.
✘ Take photographs: Not appropriate.
✘ Leave because it is chaotic: Abandons victims.'),
('GNS 315 · Emergency & Disaster Nursing', 'In the ABCDE approach, a patient with stridor and a normal blood pressure needs attention first to', '["Disability", "The airway", "Exposure", "Circulation"]'::jsonb, 1, '✔ The airway: Airway comes before circulation.

Why the other options are wrong:
✘ Circulation: Comes after airway.
✘ Exposure: Comes last.
✘ Disability: Comes after breathing and circulation.'),
('Midwifery · Obstetric Emergencies', 'The order of response to postpartum haemorrhage begins with', '["Weighing the baby", "Calling for help and massaging the uterus, then giving uterotonics", "Writing the delivery notes", "Waiting for the doctor without acting"]'::jsonb, 1, '✔ Calling for help and massaging the uterus, then giving uterotonics: Then IV access, fluids and finding the cause.

Why the other options are wrong:
✘ Writing the delivery notes: After the emergency.
✘ Weighing the baby: Not the priority.
✘ Waiting for the doctor without acting: Delay.'),
('Midwifery · Obstetric Emergencies', 'In eclampsia, after protecting the airway, the next priority is', '["Giving magnesium sulphate to stop and prevent fits", "Feeding the woman", "Discharge planning", "Immediate vaginal examination"]'::jsonb, 0, '✔ Giving magnesium sulphate to stop and prevent fits: Then control BP and plan delivery.

Why the other options are wrong:
✘ Immediate vaginal examination: Not the priority.
✘ Feeding the woman: Unsafe.
✘ Discharge planning: Not appropriate.'),
('Midwifery · Care of the Newborn', 'The correct order of newborn care at birth is', '["Separate from the mother for an hour first", "Dry and assess breathing, keep warm (skin-to-skin), clamp the cord, start breastfeeding, then eye care, vitamin K and examination", "Vitamin K before checking breathing", "Weigh and bath before drying"]'::jsonb, 1, '✔ Dry and assess breathing, keep warm (skin-to-skin), clamp the cord, start breastfeeding, then eye care, vitamin K and examination: Resuscitate if not breathing.

Why the other options are wrong:
✘ Weigh and bath before drying: Causes hypothermia.
✘ Vitamin K before checking breathing: Breathing first.
✘ Separate from the mother for an hour first: Not recommended.'),
('GNS 122–320 · Medical-Surgical Nursing', 'The commonest cancers in Nigerian women are', '["Breast and cervical cancer", "Skin and eye cancer", "Bone and brain cancer", "Prostate and lung cancer"]'::jsonb, 0, '✔ Breast and cervical cancer: Screening and HPV vaccination reduce deaths.

Why the other options are wrong:
✘ Prostate and lung cancer: Prostate occurs only in men.
✘ Skin and eye cancer: Less common.
✘ Bone and brain cancer: Less common.'),
('GNS 122–320 · Medical-Surgical Nursing', 'The commonest cancer in Nigerian men is', '["Cervical cancer", "Breast cancer", "Prostate cancer", "Ovarian cancer"]'::jsonb, 2, '✔ Prostate cancer: Liver cancer is also common.

Why the other options are wrong:
✘ Breast cancer: Rare in men.
✘ Cervical cancer: Women only.
✘ Ovarian cancer: Women only.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Late presentation of cancer in Nigeria is often due to', '["Low awareness, fear, cost, stigma and reliance on unproven remedies", "Cancer being painless always", "Too many oncology centres", "Excellent screening coverage"]'::jsonb, 0, '✔ Low awareness, fear, cost, stigma and reliance on unproven remedies: Health education encourages early care.

Why the other options are wrong:
✘ Excellent screening coverage: Not the case.
✘ Cancer being painless always: Not the main reason.
✘ Too many oncology centres: Not the case.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A patient receiving radiotherapy to the head and neck may develop', '["Improved taste", "Dry mouth, sore mouth, taste changes and difficulty swallowing", "Hair growth in the treated area", "Increased saliva"]'::jsonb, 1, '✔ Dry mouth, sore mouth, taste changes and difficulty swallowing: Mouth care and nutrition support help.

Why the other options are wrong:
✘ Hair growth in the treated area: Hair is lost.
✘ Increased saliva: Usually reduced.
✘ Improved taste: Usually worse.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Fatigue during cancer treatment is managed by', '["Stopping all treatment", "Complete bed rest for months", "Balancing rest and gentle activity, good nutrition and treating anaemia or depression", "Ignoring it"]'::jsonb, 2, '✔ Balancing rest and gentle activity, good nutrition and treating anaemia or depression: It is very common.

Why the other options are wrong:
✘ Complete bed rest for months: Worsens fatigue.
✘ Ignoring it: Should be managed.
✘ Stopping all treatment: Not usually needed.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A cancer patient with nausea from chemotherapy should receive', '["Antiemetics only after vomiting starts", "Fatty heavy meals", "No food for a week", "Antiemetics before chemotherapy and regularly afterwards as prescribed"]'::jsonb, 3, '✔ Antiemetics before chemotherapy and regularly afterwards as prescribed: Prevention works better than treatment.

Why the other options are wrong:
✘ Antiemetics only after vomiting starts: Less effective.
✘ No food for a week: Not advised.
✘ Fatty heavy meals: Worsen nausea.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Breaking the news of a cancer diagnosis should include', '["Using technical jargon only", "Giving the news by text message", "Clear information, time for questions, emotional support and a plan for next steps", "Hiding the diagnosis from a competent patient"]'::jsonb, 2, '✔ Clear information, time for questions, emotional support and a plan for next steps: Involve family if the patient wishes.

Why the other options are wrong:
✘ Hiding the diagnosis from a competent patient: Undermines autonomy.
✘ Giving the news by text message: Inappropriate.
✘ Using technical jargon only: Confusing.'),
('GNS 312/321 · Child Health', 'A child with sickle cell disease should be immunised against', '["Nothing extra", "Only BCG", "Pneumococcus, Haemophilus influenzae type b, meningococcus and all routine vaccines", "Only yellow fever"]'::jsonb, 2, '✔ Pneumococcus, Haemophilus influenzae type b, meningococcus and all routine vaccines: They are at high risk of serious infection.

Why the other options are wrong:
✘ Nothing extra: They need extra protection.
✘ Only BCG: Not enough.
✘ Only yellow fever: Not enough.'),
('GNS 312/321 · Child Health', 'Transcranial Doppler screening in children with sickle cell disease detects', '["Kidney stones", "Hearing loss", "High stroke risk, so preventive transfusion or hydroxyurea can be started", "Malaria"]'::jsonb, 2, '✔ High stroke risk, so preventive transfusion or hydroxyurea can be started: Stroke is a major complication.

Why the other options are wrong:
✘ Hearing loss: Not its purpose.
✘ Kidney stones: Not its purpose.
✘ Malaria: Not its purpose.'),
('GNS 312/321 · Child Health', 'Priapism in a boy with sickle cell disease is', '["Normal and harmless", "Treated by ignoring it", "A painful prolonged erection needing urgent treatment to prevent damage", "A sign of puberty only"]'::jsonb, 2, '✔ A painful prolonged erection needing urgent treatment to prevent damage: Seek help within a few hours.

Why the other options are wrong:
✘ Normal and harmless: It is an emergency.
✘ Treated by ignoring it: Causes damage.
✘ A sign of puberty only: Not the case.'),
('GNS 312/321 · Child Health', 'Children born to HIV-positive mothers should have', '["Formula feeding regardless of setting", "No testing until age 5", "Infant prophylaxis, early DNA PCR testing and co-trimoxazole until HIV is excluded", "Antibody tests at birth only"]'::jsonb, 2, '✔ Infant prophylaxis, early DNA PCR testing and co-trimoxazole until HIV is excluded: Plus follow-up through breastfeeding.

Why the other options are wrong:
✘ No testing until age 5: Too late.
✘ Antibody tests at birth only: Show maternal antibodies.
✘ Formula feeding regardless of setting: Depends on guidance.'),
('GNS 312/321 · Child Health', 'Children with HIV should start ART', '["Only after AIDS develops", "Only when they reach adulthood", "As soon as they are diagnosed, at any CD4 count", "Never"]'::jsonb, 2, '✔ As soon as they are diagnosed, at any CD4 count: Early ART saves lives.

Why the other options are wrong:
✘ Only when they reach adulthood: Too late.
✘ Only after AIDS develops: Too late.
✘ Never: ART is effective.'),
('GNS 312/321 · Child Health', 'Tuberculosis in young children is often hard to diagnose because', '["They cannot produce sputum easily and have few bacilli", "TB has no symptoms in children", "They never get TB", "Their sputum is always positive"]'::jsonb, 0, '✔ They cannot produce sputum easily and have few bacilli: Contact history, symptoms, X-ray and GeneXpert on gastric aspirate or stool help.

Why the other options are wrong:
✘ They never get TB: They do.
✘ Their sputum is always positive: Often negative.
✘ TB has no symptoms in children: Symptoms occur.'),
('GNS 312/321 · Child Health', 'Child contacts of a person with infectious TB who do not have disease should receive', '["Nothing", "TB preventive therapy (e.g. isoniazid)", "Full 6-month TB treatment always", "BCG revaccination only"]'::jsonb, 1, '✔ TB preventive therapy (e.g. isoniazid): It prevents progression to disease.

Why the other options are wrong:
✘ Nothing: At high risk.
✘ Full 6-month TB treatment always: Only if disease is present.
✘ BCG revaccination only: Not the main measure.'),
('GNS 312/321 · Child Health', 'Signs of TB meningitis in a child include', '["Normal behaviour", "Sudden sneezing only", "Itchy skin only", "Gradual onset of fever, irritability, vomiting, headache and later drowsiness and neck stiffness"]'::jsonb, 3, '✔ Gradual onset of fever, irritability, vomiting, headache and later drowsiness and neck stiffness: It is a medical emergency.

Why the other options are wrong:
✘ Sudden sneezing only: Not typical.
✘ Itchy skin only: Not typical.
✘ Normal behaviour: Not typical.'),
('GNS 110–220 · Anatomy & Physiology', 'The coronary arteries supply blood to the', '["Kidneys", "Lungs", "Brain", "Heart muscle"]'::jsonb, 3, '✔ Heart muscle: Blockage causes angina or heart attack.

Why the other options are wrong:
✘ Lungs: Pulmonary arteries.
✘ Brain: Carotid and vertebral arteries.
✘ Kidneys: Renal arteries.'),
('GNS 110–220 · Anatomy & Physiology', 'The circle of Willis is found', '["In the liver", "Around the heart", "In the kidney", "At the base of the brain, linking the cerebral arteries"]'::jsonb, 3, '✔ At the base of the brain, linking the cerebral arteries: It provides collateral circulation.

Why the other options are wrong:
✘ Around the heart: Not correct.
✘ In the kidney: Not correct.
✘ In the liver: Not correct.'),
('GNS 110–220 · Anatomy & Physiology', 'The hepatic portal vein carries blood from the', '["Gut and spleen to the liver", "Liver to the heart directly", "Heart to the lungs", "Kidney to the bladder"]'::jsonb, 0, '✔ Gut and spleen to the liver: Nutrients are processed before reaching the body.

Why the other options are wrong:
✘ Liver to the heart directly: That is hepatic veins to IVC.
✘ Heart to the lungs: Pulmonary artery.
✘ Kidney to the bladder: Ureter carries urine.'),
('GNS 110–220 · Anatomy & Physiology', 'The largest artery in the body is the', '["Pulmonary vein", "Carotid artery", "Aorta", "Femoral artery"]'::jsonb, 2, '✔ Aorta: It carries blood from the left ventricle.

Why the other options are wrong:
✘ Pulmonary vein: A vein.
✘ Femoral artery: Smaller.
✘ Carotid artery: Smaller.'),
('GNS 110–220 · Anatomy & Physiology', 'The inferior vena cava returns blood from the', '["Heart muscle only", "Lungs", "Lower body to the right atrium", "Head and arms"]'::jsonb, 2, '✔ Lower body to the right atrium: The superior vena cava drains the upper body.

Why the other options are wrong:
✘ Head and arms: Superior vena cava.
✘ Lungs: Pulmonary veins.
✘ Heart muscle only: Coronary sinus.'),
('GNS 123–313 · Primary Health Care & Community Health', 'The first step in planning a community health programme is', '["Evaluating results", "Writing the final report", "Assessing the community''s needs and resources (community diagnosis)", "Buying equipment"]'::jsonb, 2, '✔ Assessing the community''s needs and resources (community diagnosis): Planning, implementation and evaluation follow.

Why the other options are wrong:
✘ Buying equipment: Comes later.
✘ Evaluating results: Comes last.
✘ Writing the final report: Comes last.'),
('GNS 123–313 · Primary Health Care & Community Health', 'Evaluation of a health programme compares', '["Staff salaries with budgets only", "Nothing", "Results achieved with the objectives set at the start", "Weather patterns"]'::jsonb, 2, '✔ Results achieved with the objectives set at the start: It shows what worked and what to change.

Why the other options are wrong:
✘ Staff salaries with budgets only: Too narrow.
✘ Weather patterns: Not relevant.
✘ Nothing: Evaluation is essential.'),
('GNS 123–313 · Primary Health Care & Community Health', 'An indicator such as "percentage of deliveries by skilled attendants" measures', '["Staff attendance", "Number of hospital beds", "Drug prices", "Access to safe childbirth care"]'::jsonb, 3, '✔ Access to safe childbirth care: Higher coverage reduces maternal deaths.

Why the other options are wrong:
✘ Number of hospital beds: Different.
✘ Drug prices: Different.
✘ Staff attendance: Different.'),
('GNS 112/227 · Nutrition & Dietetics', 'The first sign of protein-energy malnutrition in children is usually', '["Oedema always", "Blindness", "Hair loss only", "Growth faltering (failure to gain weight)"]'::jsonb, 3, '✔ Growth faltering (failure to gain weight): Detected by regular growth monitoring.

Why the other options are wrong:
✘ Hair loss only: Later.
✘ Oedema always: Kwashiorkor only.
✘ Blindness: Not the first sign.'),
('GNS 112/227 · Nutrition & Dietetics', 'A child with severe acute malnutrition and no appetite should be', '["Sent home with RUTF only", "Given only water", "Ignored", "Admitted for inpatient care"]'::jsonb, 3, '✔ Admitted for inpatient care: Failing the appetite test means complicated SAM.

Why the other options are wrong:
✘ Sent home with RUTF only: Needs inpatient care.
✘ Given only water: Not enough.
✘ Ignored: Dangerous.'),
('GNS 314 · Mental Health Nursing', 'The first priority when a patient threatens to jump from a window is', '["Ensuring safety, calling for help and staying calm and engaged with the patient", "Leaving to fetch paperwork", "Arguing with the patient", "Laughing it off"]'::jsonb, 0, '✔ Ensuring safety, calling for help and staying calm and engaged with the patient: Remove means of harm where safe.

Why the other options are wrong:
✘ Arguing with the patient: Escalates.
✘ Leaving to fetch paperwork: Unsafe.
✘ Laughing it off: Dangerous.'),
('GNS 314 · Mental Health Nursing', 'After a patient has been restrained, the nurse must', '["Monitor breathing, circulation and wellbeing closely, and document the reason and duration", "Leave the patient alone for hours", "Skip documentation", "Tighten restraints further"]'::jsonb, 0, '✔ Monitor breathing, circulation and wellbeing closely, and document the reason and duration: Review the need regularly.

Why the other options are wrong:
✘ Leave the patient alone for hours: Unsafe.
✘ Tighten restraints further: Harmful.
✘ Skip documentation: Required.'),
('GNS 125–223 · Pharmacology', 'The first action if a patient vomits immediately after taking an oral antimalarial is to', '["Check the drug''s guidance; many advise repeating the dose if vomited within 30–60 minutes", "Stop the course", "Double all later doses", "Ignore it"]'::jsonb, 0, '✔ Check the drug''s guidance; many advise repeating the dose if vomited within 30–60 minutes: Ensures the full dose is absorbed.

Why the other options are wrong:
✘ Ignore it: The dose may be lost.
✘ Double all later doses: Not advised.
✘ Stop the course: Not advised.'),
('GNS 125–223 · Pharmacology', 'If a patient has a seizure after taking tramadol, the nurse should suspect', '["Low blood pressure only", "Normal effect", "Tramadol toxicity, as it lowers the seizure threshold", "Allergy to food"]'::jsonb, 2, '✔ Tramadol toxicity, as it lowers the seizure threshold: Manage the seizure and report.

Why the other options are wrong:
✘ Normal effect: Not normal.
✘ Allergy to food: Not consistent.
✘ Low blood pressure only: Not consistent.'),
('GNS 125–223 · Pharmacology', 'Which drug should be checked before giving if the patient''s respiratory rate is 8 per minute?', '["Ferrous sulphate", "Folic acid", "An opioid such as morphine", "Paracetamol"]'::jsonb, 2, '✔ An opioid such as morphine: Withhold and report.

Why the other options are wrong:
✘ Paracetamol: Not affected by breathing rate.
✘ Folic acid: Not affected.
✘ Ferrous sulphate: Not affected.'),
('GNS 124 · Microbiology & Infection Control', 'The first action after a blood splash into the eye is to', '["Ignore it", "Apply antiseptic into the eye", "Rub the eye", "Irrigate the eye with water or saline immediately, then report for risk assessment"]'::jsonb, 3, '✔ Irrigate the eye with water or saline immediately, then report for risk assessment: PEP may be needed.

Why the other options are wrong:
✘ Rub the eye: Spreads exposure.
✘ Ignore it: Infection risk.
✘ Apply antiseptic into the eye: Damages the eye.'),
('GNS 124 · Microbiology & Infection Control', 'When a ward has its third case of diarrhoea in two days, the nurse should first', '["Move patients to other wards", "Wait for more cases", "Report to infection control and isolate the affected patients", "Stop hand hygiene"]'::jsonb, 2, '✔ Report to infection control and isolate the affected patients: Early action stops outbreaks.

Why the other options are wrong:
✘ Wait for more cases: Spreads.
✘ Move patients to other wards: Spreads.
✘ Stop hand hygiene: Opposite.'),
('GST 310 · Management, Ethics & Professional Practice', 'When two urgent tasks come at once, the nurse manager should', '["Prioritise by patient safety and delegate appropriately", "Do neither", "Leave the ward", "Choose the easier task"]'::jsonb, 0, '✔ Prioritise by patient safety and delegate appropriately: Communicate clearly with the team.

Why the other options are wrong:
✘ Do neither: Unsafe.
✘ Choose the easier task: Not based on need.
✘ Leave the ward: Abandonment.'),
('GST 310 · Management, Ethics & Professional Practice', 'The first step in resolving a conflict between staff is to', '["Punish both immediately", "Ignore it", "Identify and understand the cause by listening to both sides", "Take sides without hearing"]'::jsonb, 2, '✔ Identify and understand the cause by listening to both sides: Then work towards a solution.

Why the other options are wrong:
✘ Punish both immediately: Unfair.
✘ Ignore it: Grows.
✘ Take sides without hearing: Unfair.'),
('GST 110–321 · General Studies', 'The first step of the research process is', '["Publishing", "Identifying the research problem", "Writing the conclusion", "Data analysis"]'::jsonb, 1, '✔ Identifying the research problem: Then literature review, design, data collection, analysis and reporting.

Why the other options are wrong:
✘ Data analysis: Later.
✘ Writing the conclusion: Last.
✘ Publishing: Last.'),
('GST 110–321 · General Studies', 'The step after data collection in research is', '["Data analysis", "Ethical approval", "Choosing the topic", "Literature review"]'::jsonb, 0, '✔ Data analysis: Followed by interpretation and reporting.

Why the other options are wrong:
✘ Choosing the topic: Earlier.
✘ Literature review: Earlier.
✘ Ethical approval: Earlier.'),
('Midwifery · Labour & Delivery', 'When a woman arrives in labour, the midwife''s first assessment includes', '["Discharge home without assessment", "Routine enema", "Immediate episiotomy", "History, vital signs, abdominal palpation, fetal heart and VE if indicated"]'::jsonb, 3, '✔ History, vital signs, abdominal palpation, fetal heart and VE if indicated: Determines stage and risk.

Why the other options are wrong:
✘ Immediate episiotomy: Not indicated.
✘ Discharge home without assessment: Unsafe.
✘ Routine enema: Not routine.'),
('Midwifery · Labour & Delivery', 'When the cervix is fully dilated and the woman feels the urge to push, the midwife should', '["Ask her to lie flat and still", "Tell her to push continuously between contractions", "Support her to push with contractions in a comfortable upright or side position, monitoring the fetal heart", "Leave her alone"]'::jsonb, 2, '✔ Support her to push with contractions in a comfortable upright or side position, monitoring the fetal heart: Avoid prolonged breath-holding.

Why the other options are wrong:
✘ Tell her to push continuously between contractions: Exhausting.
✘ Ask her to lie flat and still: Not necessary.
✘ Leave her alone: Unsafe.'),
('Midwifery · Antenatal Care', 'The first thing to check when a pregnant woman reports a severe headache at 36 weeks is', '["Her appetite", "Her shoe size", "Her baby''s sex", "Her blood pressure and urine for protein"]'::jsonb, 3, '✔ Her blood pressure and urine for protein: Possible pre-eclampsia.

Why the other options are wrong:
✘ Her shoe size: Irrelevant.
✘ Her appetite: Not the priority.
✘ Her baby''s sex: Irrelevant.');

insert into public.questions (id, topic, source, q, opts, ans_idx, exp, category, category_icon, is_active, is_legacy, programme)
select (select coalesce(max(id), 0) from public.questions) + row_number() over (order by d.n),
       d.category, 'General Nursing Practice Bank 10 (Dec 2026)', d.q, d.opts, d.ans_idx, d.exp, d.category, '', true, false, 'gen'
  from pn_new d
 where not exists (
   select 1 from public.questions y
    where y.programme = 'gen' and y.q = d.q
 );

insert into public.questions (id, topic, source, q, opts, ans_idx, exp, category, category_icon, is_active, is_legacy, programme)
select (select coalesce(max(id), 0) from public.questions) + row_number() over (order by d.n),
       d.category, 'General Nursing Practice Bank 10 (Dec 2026)', d.q, d.opts, d.ans_idx, d.exp, d.category, '', true, false, 'mid'
  from pn_new d
 where d.category like 'Midwifery · %' and not exists (
   select 1 from public.questions y
    where y.programme = 'mid' and y.q = d.q
 );

select programme, count(*) as council_qa_questions
  from public.questions
 where programme in ('gen','mid') and source = 'General Nursing Practice Bank 10 (Dec 2026)'
 group by programme order by programme;

commit;
