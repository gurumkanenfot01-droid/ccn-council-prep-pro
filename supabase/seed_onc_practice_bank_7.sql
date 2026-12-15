-- Oncology Nursing: practice questions batch 7 (priority and judgement questions, myeloma drugs, screening statistics, specific cancers, radiotherapy techniques, care planning, infection control, transplant and children's cancers, palliative care, carcinogens, plus calculations: % solutions, unit conversions, tablets, daily totals, mcg/kg doses, remaining infusion time, MR morphine)
-- (182 questions). Each explanation says why the right answer is right and why each wrong option is wrong.
-- Run in the Supabase SQL editor. Safe to run more than once: a question already in the
-- Oncology bank (same wording) is skipped. Only the Oncology Nursing app sees these.
--   Oncology · Cancer Biology & Epidemiology: 5
--   Oncology · Chemotherapy & Safe Handling: 8
--   Oncology · Common Cancers: 18
--   Oncology · Haematological Cancers & Transplant: 6
--   Oncology · Nursing Process, Management & Infection Control: 5
--   Oncology · Oncologic Emergencies: 10
--   Oncology · Paediatric Oncology: 6
--   Oncology · Palliative & End-of-Life Care: 8
--   Oncology · Pharmacology & Calculations: 83
--   Oncology · Prevention, Screening & Diagnosis: 7
--   Oncology · Psychosocial Care, Ethics & Research: 7
--   Oncology · Radiotherapy, Surgery & Other Treatments: 6
--   Oncology · Side Effects & Symptom Management: 7
--   Oncology · Vascular Access & Nutrition: 6
set lock_timeout = '10s';
begin;
create temporary table pn_new (n serial, category text, q text, opts jsonb, ans_idx int, exp text) on commit drop;
insert into pn_new (category, q, opts, ans_idx, exp) values
('Oncology · Chemotherapy & Safe Handling', 'Before giving cycle 4 of chemotherapy, which finding should make the nurse WITHHOLD treatment and contact the prescriber?', '["Platelets 60 × 10⁹/L when the protocol requires at least 100 × 10⁹/L", "Mild tiredness reported by the patient", "Normal kidney function", "Hair thinning"]'::jsonb, 0, '✔ Platelets 60 × 10⁹/L when the protocol requires at least 100 × 10⁹/L: Never give chemotherapy outside protocol limits without a documented prescriber decision.

Why the other options are wrong:
✘ Mild tiredness reported by the patient: Common and not usually a reason to delay.
✘ Hair thinning: Expected and not a reason to delay.
✘ Normal kidney function: Not a reason to delay.'),
('Oncology · Chemotherapy & Safe Handling', 'The MOST important reason for checking blood return during a vesicant push is to', '["Confirm the cannula is still in the vein and detect extravasation early", "Measure haemoglobin", "Warm the drug", "Speed up the injection"]'::jsonb, 0, '✔ Confirm the cannula is still in the vein and detect extravasation early: Loss of blood return is a warning sign.

Why the other options are wrong:
✘ Measure haemoglobin: Not its purpose.
✘ Warm the drug: Not its purpose.
✘ Speed up the injection: Not its purpose.'),
('Oncology · Chemotherapy & Safe Handling', 'A patient receiving cisplatin has urine output of 50 ml in the last 2 hours. The nurse should', '["Continue and check again tomorrow", "Report it promptly because low output risks cisplatin kidney damage; fluids or diuretics may be prescribed", "Give an extra dose of cisplatin", "Restrict fluids"]'::jsonb, 1, '✔ Report it promptly because low output risks cisplatin kidney damage; fluids or diuretics may be prescribed: Output should usually be at least 100 ml/h during cisplatin hydration (per protocol).

Why the other options are wrong:
✘ Continue and check again tomorrow: Delay risks kidney injury.
✘ Restrict fluids: Worsens kidney injury.
✘ Give an extra dose of cisplatin: Dangerous.'),
('Oncology · Chemotherapy & Safe Handling', 'The chemotherapy regimen sheet says "Day 1 and Day 8". If today is Day 8, the nurse should check', '["Only the weather", "That Day 8 blood results meet the protocol and that the Day 8 drugs and doses are correct", "Only the patient''s name", "Nothing, because Day 1 was already checked"]'::jsonb, 1, '✔ That Day 8 blood results meet the protocol and that the Day 8 drugs and doses are correct: Some drugs are given only on Day 1.

Why the other options are wrong:
✘ Nothing, because Day 1 was already checked: Each treatment day needs checks.
✘ Only the patient''s name: Not enough.
✘ Only the weather: Not relevant.'),
('Oncology · Chemotherapy & Safe Handling', 'A patient vomits within 30 minutes of taking an oral chemotherapy tablet. The correct action is to', '["Stop the course permanently without advice", "Take two tablets tomorrow", "Not repeat the dose unless instructed, and contact the team for advice", "Take another tablet immediately"]'::jsonb, 2, '✔ Not repeat the dose unless instructed, and contact the team for advice: Repeating may double the dose.

Why the other options are wrong:
✘ Take another tablet immediately: Risk of overdose.
✘ Take two tablets tomorrow: Risk of overdose.
✘ Stop the course permanently without advice: Not appropriate.'),
('Oncology · Chemotherapy & Safe Handling', 'Patients should be warned that bortezomib (used in myeloma) commonly causes', '["Haemorrhagic cystitis", "Peripheral neuropathy and low platelets", "Hearing loss", "Red urine"]'::jsonb, 1, '✔ Peripheral neuropathy and low platelets: It is given subcutaneously; report tingling and numbness.

Why the other options are wrong:
✘ Red urine: Doxorubicin.
✘ Haemorrhagic cystitis: Cyclophosphamide.
✘ Hearing loss: Cisplatin.'),
('Oncology · Chemotherapy & Safe Handling', 'Thalidomide and lenalidomide (myeloma) require strict pregnancy prevention because', '["They improve fertility", "They cause severe birth defects", "They are harmless in pregnancy", "They cure pregnancy-related nausea safely"]'::jsonb, 1, '✔ They cause severe birth defects: Pregnancy testing and contraception programmes are compulsory.

Why the other options are wrong:
✘ They improve fertility: Not correct.
✘ They are harmless in pregnancy: Not correct.
✘ They cure pregnancy-related nausea safely: Not correct.'),
('Oncology · Chemotherapy & Safe Handling', 'Thalidomide and lenalidomide also increase the risk of', '["Venous thromboembolism, so thromboprophylaxis is given", "Hair growth", "Ear infections", "High platelets only"]'::jsonb, 0, '✔ Venous thromboembolism, so thromboprophylaxis is given: Report leg swelling and breathlessness.

Why the other options are wrong:
✘ Hair growth: Not correct.
✘ High platelets only: Not correct.
✘ Ear infections: Not correct.'),
('Oncology · Oncologic Emergencies', 'Of these four patients, who needs the MOST urgent attention?', '["A patient with prostate cancer and new leg weakness and urinary retention", "A patient asking about diet", "A patient with mild nausea after chemotherapy", "A patient with stable chronic back pain unchanged for months"]'::jsonb, 0, '✔ A patient with prostate cancer and new leg weakness and urinary retention: Possible spinal cord compression — paralysis can become permanent within hours.

Why the other options are wrong:
✘ A patient with mild nausea after chemotherapy: Less urgent.
✘ A patient asking about diet: Not urgent.
✘ A patient with stable chronic back pain unchanged for months: Less urgent.'),
('Oncology · Oncologic Emergencies', 'In febrile neutropenia, blood cultures should be taken', '["Instead of antibiotics", "Only after 3 days of antibiotics", "Before antibiotics, but antibiotics must not be delayed beyond 1 hour waiting for cultures", "Never in neutropenic patients"]'::jsonb, 2, '✔ Before antibiotics, but antibiotics must not be delayed beyond 1 hour waiting for cultures: Both are part of the first hour.

Why the other options are wrong:
✘ Only after 3 days of antibiotics: Too late.
✘ Never in neutropenic patients: They are essential.
✘ Instead of antibiotics: Antibiotics are essential.'),
('Oncology · Oncologic Emergencies', 'A patient with lung cancer has seizures, low sodium and concentrated urine. Which drug may be used if fluid restriction fails?', '["Furosemide alone as first choice always", "Tolvaptan or demeclocycline as prescribed, with careful sodium monitoring", "Desmopressin", "Large volumes of IV dextrose 5%"]'::jsonb, 1, '✔ Tolvaptan or demeclocycline as prescribed, with careful sodium monitoring: Treating the cancer also helps.

Why the other options are wrong:
✘ Large volumes of IV dextrose 5%: Worsens hyponatraemia.
✘ Furosemide alone as first choice always: Not the standard first choice.
✘ Desmopressin: Worsens SIADH.'),
('Oncology · Oncologic Emergencies', 'A patient receiving rituximab develops tumour lysis syndrome. This most often occurs with', '["Early breast cancer on tamoxifen", "Small skin cancers", "No tumour at all", "A high tumour burden such as bulky lymphoma or high lymphocyte counts"]'::jsonb, 3, '✔ A high tumour burden such as bulky lymphoma or high lymphocyte counts: Prophylaxis and monitoring are needed with the first doses.

Why the other options are wrong:
✘ Small skin cancers: Low risk.
✘ Early breast cancer on tamoxifen: Low risk.
✘ No tumour at all: Not possible.'),
('Oncology · Oncologic Emergencies', 'Signs of anaphylaxis include', '["Gradual hair loss over weeks", "Mild headache next morning only", "Airway swelling, wheeze, hypotension, urticaria and a sense of impending doom, developing within minutes", "Constipation for days"]'::jsonb, 2, '✔ Airway swelling, wheeze, hypotension, urticaria and a sense of impending doom, developing within minutes: Adrenaline IM is the first-line drug.

Why the other options are wrong:
✘ Gradual hair loss over weeks: Not anaphylaxis.
✘ Constipation for days: Not anaphylaxis.
✘ Mild headache next morning only: Not anaphylaxis.'),
('Oncology · Side Effects & Symptom Management', 'A patient asks why her mouth is sore 7–10 days after chemotherapy. The nurse explains that', '["It is caused by brushing teeth", "Mouth soreness means the cancer is spreading", "The lining of the mouth renews quickly and chemotherapy damages these dividing cells, so mucositis appears about a week later", "She has eaten too much salt"]'::jsonb, 2, '✔ The lining of the mouth renews quickly and chemotherapy damages these dividing cells, so mucositis appears about a week later: It usually heals as counts recover.

Why the other options are wrong:
✘ She has eaten too much salt: Not the cause.
✘ Mouth soreness means the cancer is spreading: Not the cause.
✘ It is caused by brushing teeth: Not the cause.'),
('Oncology · Side Effects & Symptom Management', 'The goal of antiemetic therapy in chemotherapy is', '["Complete prevention of nausea and vomiting, not just treating it after it starts", "To reduce appetite", "To make the patient sleep all the time", "Only to treat vomiting after it happens"]'::jsonb, 0, '✔ Complete prevention of nausea and vomiting, not just treating it after it starts: Regular prophylactic dosing is key.

Why the other options are wrong:
✘ Only to treat vomiting after it happens: Prevention is better.
✘ To make the patient sleep all the time: Not the goal.
✘ To reduce appetite: Not the goal.'),
('Oncology · Side Effects & Symptom Management', 'Fatigue in cancer is different from ordinary tiredness because', '["It only occurs in children", "It is persistent, not relieved by rest, and out of proportion to activity", "It is always caused by laziness", "It disappears after one night''s sleep"]'::jsonb, 1, '✔ It is persistent, not relieved by rest, and out of proportion to activity: It affects quality of life and should be assessed.

Why the other options are wrong:
✘ It disappears after one night''s sleep: Not cancer-related fatigue.
✘ It only occurs in children: Not correct.
✘ It is always caused by laziness: Not correct.'),
('Oncology · Side Effects & Symptom Management', 'A neutropenic patient wants to keep a pet cat at home. Advice is', '["Avoid cleaning litter trays and bird cages, wash hands after touching pets, and keep pets healthy", "Remove all pets immediately and permanently", "Ignore hygiene with pets", "Let the cat sleep on the pillow and clean the litter tray daily without gloves"]'::jsonb, 0, '✔ Avoid cleaning litter trays and bird cages, wash hands after touching pets, and keep pets healthy: Pets need not be removed.

Why the other options are wrong:
✘ Remove all pets immediately and permanently: Usually not necessary.
✘ Let the cat sleep on the pillow and clean the litter tray daily without gloves: Risk of infection.
✘ Ignore hygiene with pets: Risk of infection.'),
('Oncology · Palliative & End-of-Life Care', 'A patient on morphine 10 mg orally every 4 hours needs 4 breakthrough doses of 10 mg a day. The new regular 24-hour dose should be about', '["200 mg", "100 mg", "40 mg", "60 mg"]'::jsonb, 1, '✔ 100 mg: Regular 60 mg + breakthrough 40 mg = 100 mg per 24 hours, e.g. MR 50 mg twice daily.

Why the other options are wrong:
✘ 60 mg: Ignores breakthrough use.
✘ 40 mg: Only the breakthrough total.
✘ 200 mg: Too high.'),
('Oncology · Palliative & End-of-Life Care', 'Which symptom in a dying patient most often distresses relatives even though the patient seems unaware?', '["Warm hands", "Noisy respiratory secretions (\"death rattle\")", "Peaceful sleep", "Normal breathing"]'::jsonb, 1, '✔ Noisy respiratory secretions ("death rattle"): Explanation and repositioning help relatives.

Why the other options are wrong:
✘ Peaceful sleep: Not distressing.
✘ Warm hands: Not typical.
✘ Normal breathing: Not distressing.'),
('Oncology · Palliative & End-of-Life Care', 'Grief reactions in children may include', '["Regression, behaviour changes, sleep problems and play about death", "Only adult-like crying", "Immediate full understanding of death at any age", "No reaction at all in all children"]'::jsonb, 0, '✔ Regression, behaviour changes, sleep problems and play about death: Children need honest explanations and routine.

Why the other options are wrong:
✘ No reaction at all in all children: Children do grieve.
✘ Only adult-like crying: Reactions vary.
✘ Immediate full understanding of death at any age: Depends on development.'),
('Oncology · Palliative & End-of-Life Care', 'The hospice philosophy emphasises', '["Avoiding all medicines", "Quality of life, dignity, symptom control and support for the whole family", "Isolating the patient from family", "Aggressive life-prolonging treatment at all costs"]'::jsonb, 1, '✔ Quality of life, dignity, symptom control and support for the whole family: Death is seen as a natural process.

Why the other options are wrong:
✘ Aggressive life-prolonging treatment at all costs: Not hospice care.
✘ Isolating the patient from family: Not hospice care.
✘ Avoiding all medicines: Medicines relieve symptoms.'),
('Oncology · Common Cancers', 'A woman of 45 has a hard breast lump, and a biopsy shows invasive ductal carcinoma, ER-positive, HER2-negative. Which therapy will she most likely receive after surgery and chemotherapy?', '["Hormone therapy such as tamoxifen for 5–10 years", "Imatinib", "Rituximab", "Trastuzumab"]'::jsonb, 0, '✔ Hormone therapy such as tamoxifen for 5–10 years: ER-positive tumours respond to hormonal treatment; HER2-negative tumours do not need trastuzumab.

Why the other options are wrong:
✘ Trastuzumab: For HER2-positive disease.
✘ Imatinib: For CML.
✘ Rituximab: For CD20-positive lymphoma.'),
('Oncology · Common Cancers', 'The commonest histological type of breast cancer is', '["Sarcoma", "Squamous cell carcinoma", "Invasive ductal carcinoma", "Lymphoma"]'::jsonb, 2, '✔ Invasive ductal carcinoma: Invasive lobular carcinoma is the second commonest.

Why the other options are wrong:
✘ Squamous cell carcinoma: Rare in the breast.
✘ Sarcoma: Rare in the breast.
✘ Lymphoma: Rare in the breast.'),
('Oncology · Common Cancers', 'The Gleason score in prostate cancer describes', '["How aggressive the cancer cells look under the microscope (grade)", "The size of the prostate", "The number of urinary infections", "The PSA level"]'::jsonb, 0, '✔ How aggressive the cancer cells look under the microscope (grade): Higher scores mean more aggressive cancer.

Why the other options are wrong:
✘ The PSA level: Not the Gleason score.
✘ The size of the prostate: Not the Gleason score.
✘ The number of urinary infections: Not the Gleason score.'),
('Oncology · Common Cancers', 'A colonoscopy finds a polyp. Removing it helps prevent colorectal cancer because', '["Polyps are always cancer", "Most colorectal cancers develop from adenomatous polyps over years", "Polyps are infectious", "Polyps cause hair loss"]'::jsonb, 1, '✔ Most colorectal cancers develop from adenomatous polyps over years: This is the adenoma–carcinoma sequence.

Why the other options are wrong:
✘ Polyps are infectious: Not correct.
✘ Polyps cause hair loss: Not correct.
✘ Polyps are always cancer: Most are benign but can change.'),
('Oncology · Common Cancers', 'Hepatoblastoma, Wilms tumour and neuroblastoma are all', '["Infections", "Adult skin cancers", "Embryonal tumours of young children", "Benign tumours"]'::jsonb, 2, '✔ Embryonal tumours of young children: They arise from immature cells and often respond to chemotherapy.

Why the other options are wrong:
✘ Adult skin cancers: Not correct.
✘ Benign tumours: They are malignant.
✘ Infections: Not correct.'),
('Oncology · Common Cancers', 'A smoker with lung cancer has drooping of one eyelid, a small pupil and absent sweating on the same side of the face. This is', '["Bell''s palsy", "Conjunctivitis", "Normal ageing", "Horner''s syndrome from a Pancoast tumour"]'::jsonb, 3, '✔ Horner''s syndrome from a Pancoast tumour: It is caused by involvement of the sympathetic chain.

Why the other options are wrong:
✘ Bell''s palsy: Facial weakness, different.
✘ Normal ageing: Not normal.
✘ Conjunctivitis: Different.'),
('Oncology · Prevention, Screening & Diagnosis', 'Cancer staging is important mainly because it', '["Is only for research", "Replaces biopsy", "Guides treatment choice and predicts prognosis", "Decides the patient''s diet only"]'::jsonb, 2, '✔ Guides treatment choice and predicts prognosis: It also allows comparison of results between centres.

Why the other options are wrong:
✘ Decides the patient''s diet only: Not the main reason.
✘ Replaces biopsy: Biopsy is still needed.
✘ Is only for research: It guides care.'),
('Oncology · Prevention, Screening & Diagnosis', 'A "false-positive" screening result means', '["The test correctly detects disease", "The test misses disease", "The test suggests disease when the person does not have it", "The test was not done"]'::jsonb, 2, '✔ The test suggests disease when the person does not have it: It causes anxiety and unnecessary tests.

Why the other options are wrong:
✘ The test correctly detects disease: That is a true positive.
✘ The test misses disease: That is a false negative.
✘ The test was not done: Not correct.'),
('Oncology · Prevention, Screening & Diagnosis', 'Sensitivity of a screening test is', '["Its cost", "Its ability to identify people without disease", "Its ability to correctly identify people who have the disease", "Its speed"]'::jsonb, 2, '✔ Its ability to correctly identify people who have the disease: High sensitivity means few false negatives.

Why the other options are wrong:
✘ Its ability to identify people without disease: That is specificity.
✘ Its cost: Not correct.
✘ Its speed: Not correct.'),
('Oncology · Prevention, Screening & Diagnosis', 'Specificity of a screening test is', '["Its ability to detect disease", "The number of people screened", "Its ability to correctly identify people who do not have the disease", "The age range screened"]'::jsonb, 2, '✔ Its ability to correctly identify people who do not have the disease: High specificity means few false positives.

Why the other options are wrong:
✘ Its ability to detect disease: That is sensitivity.
✘ The number of people screened: Not correct.
✘ The age range screened: Not correct.'),
('Oncology · Psychosocial Care, Ethics & Research', 'A patient says she would rather not know the details of her prognosis. The nurse should', '["Refuse to care for her", "Tell her all the details anyway", "Respect her wish, check what she does want to know and whom she wants informed", "Tell all relatives without asking her"]'::jsonb, 2, '✔ Respect her wish, check what she does want to know and whom she wants informed: Patients have a right not to know.

Why the other options are wrong:
✘ Tell her all the details anyway: Disrespects her wishes.
✘ Tell all relatives without asking her: Breach of confidentiality.
✘ Refuse to care for her: Not appropriate.'),
('Oncology · Psychosocial Care, Ethics & Research', 'Which is an example of non-maleficence in oncology nursing?', '["Respecting refusal of treatment", "Allocating beds fairly", "Using safe handling and checking procedures to avoid harming the patient with chemotherapy errors", "Telling the truth"]'::jsonb, 2, '✔ Using safe handling and checking procedures to avoid harming the patient with chemotherapy errors: "First, do no harm."

Why the other options are wrong:
✘ Allocating beds fairly: Justice.
✘ Respecting refusal of treatment: Autonomy.
✘ Telling the truth: Veracity.'),
('Oncology · Psychosocial Care, Ethics & Research', 'The Helsinki Declaration relates to', '["Ethical principles for medical research involving human participants", "Radiotherapy machines", "Cancer staging", "Hand hygiene"]'::jsonb, 0, '✔ Ethical principles for medical research involving human participants: It covers consent, risk–benefit and ethics committee review.

Why the other options are wrong:
✘ Cancer staging: Not correct.
✘ Hand hygiene: Not correct.
✘ Radiotherapy machines: Not correct.'),
('Oncology · Paediatric Oncology', 'Hair loss is often especially distressing for', '["Newborn babies", "Adolescents, because of body image and peer acceptance", "Unconscious patients", "No age group"]'::jsonb, 1, '✔ Adolescents, because of body image and peer acceptance: Offer choices such as caps, scarves and wigs.

Why the other options are wrong:
✘ Newborn babies: Not typically aware.
✘ Unconscious patients: Not aware.
✘ No age group: It distresses many.'),
('Oncology · Paediatric Oncology', 'Parents of a child newly diagnosed with cancer often feel', '["Nothing at all", "Indifferent", "Relieved only", "Shock, guilt, fear and anger"]'::jsonb, 3, '✔ Shock, guilt, fear and anger: Provide clear information, time and emotional support.

Why the other options are wrong:
✘ Indifferent: Not typical.
✘ Relieved only: Not typical.
✘ Nothing at all: Not typical.'),
('Oncology · Haematological Cancers & Transplant', 'A patient with myeloma should avoid', '["Calcium checks", "Drinking adequate fluids", "Gentle exercise", "Dehydration and nephrotoxic drugs such as NSAIDs and IV contrast where possible"]'::jsonb, 3, '✔ Dehydration and nephrotoxic drugs such as NSAIDs and IV contrast where possible: Kidney failure is a major complication.

Why the other options are wrong:
✘ Drinking adequate fluids: Fluids are encouraged.
✘ Gentle exercise: Encouraged.
✘ Calcium checks: Needed.'),
('Oncology · Haematological Cancers & Transplant', 'Lymphoma staging uses', '["FIGO", "TNM only", "Gleason score", "The Ann Arbor/Lugano system (stages I–IV, with A or B for symptoms)"]'::jsonb, 3, '✔ The Ann Arbor/Lugano system (stages I–IV, with A or B for symptoms): B symptoms are fever, night sweats and weight loss.

Why the other options are wrong:
✘ TNM only: Lymphoma uses Ann Arbor/Lugano.
✘ Gleason score: Prostate.
✘ FIGO: Gynaecological cancers.'),
('Oncology · Vascular Access & Nutrition', 'A PICC line should NOT be used for', '["Power injection of contrast unless it is labelled as power-injectable", "Chemotherapy", "Blood sampling", "Antibiotics"]'::jsonb, 0, '✔ Power injection of contrast unless it is labelled as power-injectable: Ordinary PICCs can rupture under high pressure.

Why the other options are wrong:
✘ Chemotherapy: A common use.
✘ Blood sampling: A common use.
✘ Antibiotics: A common use.'),
('Oncology · Vascular Access & Nutrition', 'Oral nutritional supplements are MOST useful for a patient who', '["Has complete bowel obstruction", "Eats well and gains weight", "Can swallow but cannot eat enough to meet needs", "Is unconscious"]'::jsonb, 2, '✔ Can swallow but cannot eat enough to meet needs: They add energy and protein between meals.

Why the other options are wrong:
✘ Has complete bowel obstruction: Cannot use the gut.
✘ Is unconscious: Cannot swallow safely.
✘ Eats well and gains weight: Not needed.'),
('Oncology · Common Cancers', 'Inflammatory breast cancer differs from mastitis because it', '["Is always painless and small", "Only occurs during lactation", "Does not respond to antibiotics and occurs without breastfeeding, with peau d''orange and a rapidly enlarging red breast", "Always comes with a fever and responds to antibiotics"]'::jsonb, 2, '✔ Does not respond to antibiotics and occurs without breastfeeding, with peau d''orange and a rapidly enlarging red breast: Urgent biopsy is needed.

Why the other options are wrong:
✘ Always comes with a fever and responds to antibiotics: That suggests mastitis.
✘ Only occurs during lactation: Not correct.
✘ Is always painless and small: Not correct.'),
('Oncology · Common Cancers', 'A lump in the breast of a 75-year-old woman should be', '["Treated with antibiotics only", "Massaged daily", "Assessed urgently, as breast cancer risk increases with age", "Ignored because of her age"]'::jsonb, 2, '✔ Assessed urgently, as breast cancer risk increases with age: Never assume it is benign because of age.

Why the other options are wrong:
✘ Ignored because of her age: Inappropriate.
✘ Treated with antibiotics only: Not appropriate without assessment.
✘ Massaged daily: Not appropriate.'),
('Oncology · Common Cancers', 'The most common symptom of endometrial cancer in premenopausal women is', '["Breast pain", "Constipation only", "Irregular or heavy bleeding between periods", "Headache"]'::jsonb, 2, '✔ Irregular or heavy bleeding between periods: Persistent abnormal bleeding needs investigation, especially with obesity or PCOS.

Why the other options are wrong:
✘ Breast pain: Not related.
✘ Headache: Not related.
✘ Constipation only: Not typical.'),
('Oncology · Common Cancers', 'Fallopian tube and ovarian cancers in BRCA carriers can be reduced by', '["Avoiding vegetables", "Antibiotics", "Daily aspirin only", "Risk-reducing removal of tubes and ovaries after childbearing is complete"]'::jsonb, 3, '✔ Risk-reducing removal of tubes and ovaries after childbearing is complete: Specialist counselling is needed.

Why the other options are wrong:
✘ Antibiotics: Not preventive.
✘ Daily aspirin only: Not the main measure.
✘ Avoiding vegetables: Not related.'),
('Oncology · Common Cancers', 'A man with advanced prostate cancer has bone pain despite regular analgesia. An option to consider is', '["Testosterone injections", "Prolonged bed rest only", "Stopping all analgesia", "Single-fraction palliative radiotherapy and bone-targeting agents"]'::jsonb, 3, '✔ Single-fraction palliative radiotherapy and bone-targeting agents: These relieve pain and reduce fractures.

Why the other options are wrong:
✘ Stopping all analgesia: Pain worsens.
✘ Testosterone injections: Fuel the cancer.
✘ Prolonged bed rest only: Causes complications.'),
('Oncology · Common Cancers', 'Bladder cancer surveillance after TURBT usually involves', '["No follow-up", "Only skin checks", "Only eye tests", "Regular cystoscopy, because recurrence is common"]'::jsonb, 3, '✔ Regular cystoscopy, because recurrence is common: Report any new haematuria.

Why the other options are wrong:
✘ No follow-up: Recurrence is common.
✘ Only skin checks: Not relevant.
✘ Only eye tests: Not relevant.'),
('Oncology · Common Cancers', 'A patient with a nephrostomy tube for ureteric obstruction from cancer needs', '["Secure fixation, monitoring of drainage, site care and teaching to report fever, leakage or reduced output", "No care", "The tube clamped permanently", "Daily removal and reinsertion by the family"]'::jsonb, 0, '✔ Secure fixation, monitoring of drainage, site care and teaching to report fever, leakage or reduced output: It drains urine directly from the kidney.

Why the other options are wrong:
✘ The tube clamped permanently: Causes obstruction.
✘ No care: Risk of infection and dislodgement.
✘ Daily removal and reinsertion by the family: Not appropriate.'),
('Oncology · Common Cancers', 'A smoker''s chronic cough becomes blood-streaked and he loses weight. The nurse should advise', '["Prompt medical review with chest imaging", "Cough syrup and wait for months", "Herbal remedies only", "Smoking more to clear the chest"]'::jsonb, 0, '✔ Prompt medical review with chest imaging: Haemoptysis with weight loss in a smoker suggests lung cancer or TB.

Why the other options are wrong:
✘ Cough syrup and wait for months: Delays diagnosis.
✘ Smoking more to clear the chest: Harmful.
✘ Herbal remedies only: Delays diagnosis.'),
('Oncology · Common Cancers', 'TB and lung cancer can be confused in Nigeria because both cause', '["Chronic cough, haemoptysis, weight loss and night sweats", "Breast lumps", "Leg ulcers", "Hair loss only"]'::jsonb, 0, '✔ Chronic cough, haemoptysis, weight loss and night sweats: Investigate fully; a patient can have both.

Why the other options are wrong:
✘ Hair loss only: Not typical.
✘ Leg ulcers: Not typical.
✘ Breast lumps: Not typical.'),
('Oncology · Common Cancers', 'The commonest type of skin cancer worldwide is', '["Lymphoma", "Melanoma", "Basal cell carcinoma", "Kaposi sarcoma"]'::jsonb, 2, '✔ Basal cell carcinoma: It rarely spreads but can destroy local tissue.

Why the other options are wrong:
✘ Melanoma: Less common but more deadly.
✘ Kaposi sarcoma: Less common.
✘ Lymphoma: Not a skin cancer type mainly.'),
('Oncology · Common Cancers', 'Acral lentiginous melanoma under a nail may look like', '["Fungal yellow nail only", "White spots on the nail", "A dark streak under the nail that widens or spreads to the surrounding skin (Hutchinson''s sign)", "A normal bruise that fades in days"]'::jsonb, 2, '✔ A dark streak under the nail that widens or spreads to the surrounding skin (Hutchinson''s sign): Refer for biopsy.

Why the other options are wrong:
✘ A normal bruise that fades in days: A bruise grows out.
✘ White spots on the nail: Usually harmless.
✘ Fungal yellow nail only: Not typical.'),
('Oncology · Common Cancers', 'Neck lumps from metastatic cancer often come from', '["Ear wax", "Dental caries only", "Ankle sprains", "Head and neck cancers, thyroid cancer, lymphoma or lung cancer"]'::jsonb, 3, '✔ Head and neck cancers, thyroid cancer, lymphoma or lung cancer: Examine the mouth, throat and thyroid.

Why the other options are wrong:
✘ Ankle sprains: Not related.
✘ Ear wax: Not related.
✘ Dental caries only: Not a cancer source.'),
('Oncology · Radiotherapy, Surgery & Other Treatments', 'Image-guided radiotherapy (IGRT) uses', '["Photographs of the family", "Chemotherapy pictures", "Imaging before or during each treatment to check the tumour position", "No imaging at all"]'::jsonb, 2, '✔ Imaging before or during each treatment to check the tumour position: It improves accuracy.

Why the other options are wrong:
✘ Chemotherapy pictures: Not correct.
✘ Photographs of the family: Not correct.
✘ No imaging at all: Not correct.'),
('Oncology · Radiotherapy, Surgery & Other Treatments', 'Intensity-modulated radiotherapy (IMRT) is useful because it', '["Shapes the radiation dose closely to the tumour, sparing nearby organs such as salivary glands", "Gives radiation to the whole body", "Is a type of surgery", "Uses no planning"]'::jsonb, 0, '✔ Shapes the radiation dose closely to the tumour, sparing nearby organs such as salivary glands: This reduces side effects.

Why the other options are wrong:
✘ Gives radiation to the whole body: Not correct.
✘ Uses no planning: It requires careful planning.
✘ Is a type of surgery: Not correct.'),
('Oncology · Radiotherapy, Surgery & Other Treatments', 'A patient asks if radiotherapy will hurt. The nurse explains that', '["It feels like burning during treatment", "It requires general anaesthesia for adults", "The treatment itself is painless and lasts minutes; side effects may develop later in the treated area", "It is very painful every day"]'::jsonb, 2, '✔ The treatment itself is painless and lasts minutes; side effects may develop later in the treated area: Reassurance reduces anxiety.

Why the other options are wrong:
✘ It feels like burning during treatment: Not correct.
✘ It requires general anaesthesia for adults: Not usually.
✘ It is very painful every day: Not correct.'),
('Oncology · Radiotherapy, Surgery & Other Treatments', 'Limb-sparing surgery for sarcoma', '["Is done only on the skull", "Removes the tumour while preserving the limb, sometimes with a bone graft or metal prosthesis", "Is a type of radiotherapy", "Always removes the whole limb"]'::jsonb, 1, '✔ Removes the tumour while preserving the limb, sometimes with a bone graft or metal prosthesis: Rehabilitation is needed.

Why the other options are wrong:
✘ Always removes the whole limb: That is amputation.
✘ Is a type of radiotherapy: Not correct.
✘ Is done only on the skull: Not correct.'),
('Oncology · Radiotherapy, Surgery & Other Treatments', 'Palliative stenting is used for', '["Relieving obstruction of the oesophagus, bile duct, bowel or airway by tumour", "Collecting stem cells", "Curing the cancer", "Screening for cancer"]'::jsonb, 0, '✔ Relieving obstruction of the oesophagus, bile duct, bowel or airway by tumour: It improves symptoms and quality of life.

Why the other options are wrong:
✘ Curing the cancer: Palliative only.
✘ Screening for cancer: Not correct.
✘ Collecting stem cells: Not correct.'),
('Oncology · Radiotherapy, Surgery & Other Treatments', 'A patient after a Whipple procedure (pancreaticoduodenectomy) needs monitoring for', '["Hearing loss", "Leg lymphoedema only", "Hair loss only", "Anastomotic leak, bleeding, delayed gastric emptying and blood sugar changes"]'::jsonb, 3, '✔ Anastomotic leak, bleeding, delayed gastric emptying and blood sugar changes: It is a major operation for pancreatic head cancer.

Why the other options are wrong:
✘ Hair loss only: Not the main concern.
✘ Hearing loss: Not relevant.
✘ Leg lymphoedema only: Not the main concern.'),
('Oncology · Nursing Process, Management & Infection Control', 'Assessment for a patient starting chemotherapy should include', '["Only height", "Only the patient''s address", "Performance status, blood results, nutrition, psychosocial needs, understanding of treatment and baseline symptoms", "Only next of kin"]'::jsonb, 2, '✔ Performance status, blood results, nutrition, psychosocial needs, understanding of treatment and baseline symptoms: A baseline allows changes to be detected.

Why the other options are wrong:
✘ Only the patient''s address: Not enough.
✘ Only height: Not enough.
✘ Only next of kin: Not enough.'),
('Oncology · Nursing Process, Management & Infection Control', 'A nurse notices a colleague crushing chemotherapy tablets without protection. The best action is to', '["Join in to save time", "Ignore it", "Post about it on social media", "Stop the practice safely, explain the risk and report according to policy"]'::jsonb, 3, '✔ Stop the practice safely, explain the risk and report according to policy: Safety concerns must be raised.

Why the other options are wrong:
✘ Ignore it: Unsafe.
✘ Join in to save time: Unsafe.
✘ Post about it on social media: Unprofessional.'),
('Oncology · Nursing Process, Management & Infection Control', 'Infection control in a bone marrow transplant unit includes', '["HEPA-filtered air, positive-pressure rooms, strict hand hygiene and restricted visitors", "Shared towels", "Open windows to dusty construction areas", "Fresh flowers in every room"]'::jsonb, 0, '✔ HEPA-filtered air, positive-pressure rooms, strict hand hygiene and restricted visitors: These protect severely immunosuppressed patients.

Why the other options are wrong:
✘ Open windows to dusty construction areas: Fungal risk.
✘ Fresh flowers in every room: Fungal and bacterial risk.
✘ Shared towels: Infection risk.'),
('Oncology · Nursing Process, Management & Infection Control', 'Hospital building work near an oncology unit increases the risk of', '["Hypercalcaemia", "Aspergillus (fungal) infection from dust", "Hair growth", "Hearing loss"]'::jsonb, 1, '✔ Aspergillus (fungal) infection from dust: Seal areas and use air filtration.

Why the other options are wrong:
✘ Hair growth: Not correct.
✘ Hypercalcaemia: Not correct.
✘ Hearing loss: Not correct.'),
('Oncology · Nursing Process, Management & Infection Control', 'The nurse in charge allocates the most experienced nurse to', '["Paperwork only", "The most complex and unstable patients, such as those with sepsis or receiving first-dose monoclonal antibodies", "Nobody", "Only the stable patients"]'::jsonb, 1, '✔ The most complex and unstable patients, such as those with sepsis or receiving first-dose monoclonal antibodies: Matching skill to need improves safety.

Why the other options are wrong:
✘ Only the stable patients: Wastes expertise.
✘ Paperwork only: Not optimal.
✘ Nobody: Not appropriate.'),
('Oncology · Side Effects & Symptom Management', 'Peripheral neuropathy assessment before each dose includes asking about', '["Numbness, tingling, pain, difficulty with buttons or writing, and unsteadiness", "Hair colour", "Hearing only", "Appetite only"]'::jsonb, 0, '✔ Numbness, tingling, pain, difficulty with buttons or writing, and unsteadiness: Function guides dose adjustment.

Why the other options are wrong:
✘ Hair colour: Not relevant.
✘ Appetite only: Not relevant.
✘ Hearing only: Not the focus.'),
('Oncology · Side Effects & Symptom Management', 'Fatigue during chemotherapy can be helped by', '["Complete bed rest", "Ignoring it", "Planning activities, taking short rests, light exercise, good nutrition and treating anaemia or depression", "Large amounts of coffee at night"]'::jsonb, 2, '✔ Planning activities, taking short rests, light exercise, good nutrition and treating anaemia or depression: Complete bed rest worsens fatigue.

Why the other options are wrong:
✘ Complete bed rest: Worsens deconditioning.
✘ Large amounts of coffee at night: Disturbs sleep.
✘ Ignoring it: Affects quality of life.'),
('Oncology · Side Effects & Symptom Management', 'A patient has bleeding gums with platelets 15 × 10⁹/L. Mouth care should be', '["Vigorous brushing and flossing", "No mouth care at all", "Alcohol mouthwash hourly", "Gentle with soft swabs and saline rinses, avoiding brushing and flossing until platelets recover"]'::jsonb, 3, '✔ Gentle with soft swabs and saline rinses, avoiding brushing and flossing until platelets recover: Report bleeding.

Why the other options are wrong:
✘ Vigorous brushing and flossing: Worsens bleeding.
✘ No mouth care at all: Risk of infection.
✘ Alcohol mouthwash hourly: Irritates.'),
('Oncology · Prevention, Screening & Diagnosis', 'Biopsy results are usually available after', '["A few days to weeks, depending on tests needed (e.g. receptor testing)", "One minute", "Never", "Many years"]'::jsonb, 0, '✔ A few days to weeks, depending on tests needed (e.g. receptor testing): Prepare patients for the wait and offer support.

Why the other options are wrong:
✘ One minute: Not realistic.
✘ Many years: Not realistic.
✘ Never: Results are reported.'),
('Oncology · Prevention, Screening & Diagnosis', 'Tumour grade 3 (poorly differentiated) means', '["The cells look very abnormal and the tumour is likely to grow and spread faster", "The tumour is 3 cm", "The tumour is benign", "The cancer has spread to 3 organs"]'::jsonb, 0, '✔ The cells look very abnormal and the tumour is likely to grow and spread faster: It influences treatment choice.

Why the other options are wrong:
✘ The tumour is benign: Not correct.
✘ The cancer has spread to 3 organs: That is staging, not grade.
✘ The tumour is 3 cm: That is size.'),
('Oncology · Prevention, Screening & Diagnosis', 'Stage IV cancer generally means', '["The cancer is very small and local", "The cancer has spread to distant organs (metastatic disease)", "The cancer is benign", "The patient is cured"]'::jsonb, 1, '✔ The cancer has spread to distant organs (metastatic disease): Treatment is usually aimed at control and quality of life.

Why the other options are wrong:
✘ The cancer is very small and local: Stage I.
✘ The patient is cured: Not correct.
✘ The cancer is benign: Not correct.'),
('Oncology · Pharmacology & Calculations', 'A 2% lidocaine solution contains how many milligrams per millilitre?', '["20 mg/ml", "0.2 mg/ml", "2 mg/ml", "200 mg/ml"]'::jsonb, 0, '✔ 20 mg/ml: A % w/v solution contains that many grams per 100 ml: 2 g/100 ml = 20 mg/ml.

Why the other options are wrong:
✘ 2 mg/ml: A tenfold error.
✘ 200 mg/ml: A tenfold error.
✘ 0.2 mg/ml: A hundredfold error.'),
('Oncology · Pharmacology & Calculations', 'How many micrograms are in 0.5 mg?', '["500 micrograms", "50 micrograms", "5000 micrograms", "5 micrograms"]'::jsonb, 0, '✔ 500 micrograms: 1 mg = 1000 micrograms.

Why the other options are wrong:
✘ 50 micrograms: Tenfold error.
✘ 5 micrograms: Hundredfold error.
✘ 5000 micrograms: Tenfold error.'),
('Oncology · Pharmacology & Calculations', 'A patient is prescribed dexamethasone 8 mg. Tablets are 2 mg. How many tablets?', '["16 tablets", "4 tablets", "6 tablets", "2 tablets"]'::jsonb, 1, '✔ 4 tablets: 8 ÷ 2 = 4.

Why the other options are wrong:
✘ 2 tablets: Too few.
✘ 16 tablets: Multiplies instead of dividing.
✘ 6 tablets: Not correct.'),
('Oncology · Pharmacology & Calculations', 'Ondansetron 8 mg twice daily gives what total daily dose?', '["8 mg", "4 mg", "16 mg", "32 mg"]'::jsonb, 2, '✔ 16 mg: 8 × 2 = 16 mg.

Why the other options are wrong:
✘ 8 mg: One dose only.
✘ 4 mg: Half a dose.
✘ 32 mg: Four doses.'),
('Oncology · Pharmacology & Calculations', 'Filgrastim 5 micrograms/kg is prescribed for a 60 kg patient. The dose is', '["65 micrograms", "300 micrograms", "30 micrograms", "3000 micrograms"]'::jsonb, 1, '✔ 300 micrograms: 5 × 60 = 300 micrograms (commonly supplied as a 300 microgram syringe).

Why the other options are wrong:
✘ 30 micrograms: Tenfold error.
✘ 3000 micrograms: Tenfold error.
✘ 65 micrograms: Adds instead of multiplying.'),
('Oncology · Oncologic Emergencies', 'A patient receiving IV fluids for hypercalcaemia develops crackles and breathlessness. The nurse should', '["Increase the infusion rate", "Give more calcium", "Slow or stop the infusion, sit the patient up, give oxygen and inform the doctor", "Lay the patient flat"]'::jsonb, 2, '✔ Slow or stop the infusion, sit the patient up, give oxygen and inform the doctor: This suggests fluid overload; a diuretic may be prescribed.

Why the other options are wrong:
✘ Increase the infusion rate: Worsens overload.
✘ Lay the patient flat: Worsens breathlessness.
✘ Give more calcium: Not relevant.'),
('Oncology · Oncologic Emergencies', 'The MOST important early nursing action for suspected metastatic spinal cord compression is', '["Waiting for the next ward round", "Physiotherapy to strengthen legs first", "Urgent escalation for MRI and steroids, with the patient kept flat until spinal stability is known", "Giving a laxative only"]'::jsonb, 2, '✔ Urgent escalation for MRI and steroids, with the patient kept flat until spinal stability is known: Time to treatment determines whether the patient walks again.

Why the other options are wrong:
✘ Physiotherapy to strengthen legs first: Imaging first.
✘ Waiting for the next ward round: Delay can cause paralysis.
✘ Giving a laxative only: Not the priority.'),
('Oncology · Oncologic Emergencies', 'A neutropenic patient''s temperature is 37.9 °C on two readings an hour apart. Many protocols treat this as', '["A reason to give aspirin", "Normal and needing no action", "Febrile neutropenia requiring the sepsis pathway", "A reason to stop fluids"]'::jsonb, 2, '✔ Febrile neutropenia requiring the sepsis pathway: Check local definitions and treat promptly if unwell.

Why the other options are wrong:
✘ Normal and needing no action: May be early sepsis.
✘ A reason to give aspirin: Aspirin is avoided.
✘ A reason to stop fluids: Not appropriate.'),
('Oncology · Oncologic Emergencies', 'A patient with a brain tumour has a seizure lasting more than 5 minutes. This is', '["Sleep", "A normal short fit", "Fainting only", "Status epilepticus, a medical emergency needing IV/buccal benzodiazepine and senior help"]'::jsonb, 3, '✔ Status epilepticus, a medical emergency needing IV/buccal benzodiazepine and senior help: Protect the airway and give oxygen.

Why the other options are wrong:
✘ A normal short fit: Prolonged seizures are dangerous.
✘ Fainting only: Not correct.
✘ Sleep: Not correct.'),
('Oncology · Oncologic Emergencies', 'An oncology patient with chest pain, breathlessness and tachycardia one week after surgery may have', '["Normal recovery", "Pulmonary embolism", "Indigestion only", "Anxiety only"]'::jsonb, 1, '✔ Pulmonary embolism: Cancer and surgery greatly raise clot risk; seek urgent assessment.

Why the other options are wrong:
✘ Indigestion only: Must exclude PE.
✘ Anxiety only: Must exclude PE.
✘ Normal recovery: Not normal.'),
('Oncology · Haematological Cancers & Transplant', 'A blood transfusion is running and the patient develops itching and a mild rash only, with normal vital signs. The nurse should', '["Remove the cannula and discard the patient''s chart", "Continue at a faster rate", "Stop the transfusion temporarily, check observations, inform the doctor, and continue slowly after an antihistamine if advised", "Ignore it"]'::jsonb, 2, '✔ Stop the transfusion temporarily, check observations, inform the doctor, and continue slowly after an antihistamine if advised: Mild allergic reactions are common.

Why the other options are wrong:
✘ Continue at a faster rate: Not appropriate.
✘ Ignore it: Must be assessed.
✘ Remove the cannula and discard the patient''s chart: Not appropriate.'),
('Oncology · Haematological Cancers & Transplant', 'Bence Jones protein in the urine is associated with', '["Cervical cancer", "Multiple myeloma", "Retinoblastoma", "Breast cancer"]'::jsonb, 1, '✔ Multiple myeloma: It consists of free light chains of immunoglobulin.

Why the other options are wrong:
✘ Breast cancer: Not correct.
✘ Retinoblastoma: Not correct.
✘ Cervical cancer: Not correct.'),
('Oncology · Haematological Cancers & Transplant', 'Splenomegaly in CML may cause', '["Hair growth", "Right knee pain", "Hearing loss", "Left upper abdominal discomfort and early fullness after meals"]'::jsonb, 3, '✔ Left upper abdominal discomfort and early fullness after meals: The spleen shrinks with treatment.

Why the other options are wrong:
✘ Right knee pain: Not typical.
✘ Hearing loss: Not typical.
✘ Hair growth: Not typical.'),
('Oncology · Haematological Cancers & Transplant', 'Stem cell transplant patients need lifelong', '["Avoidance of all food", "No follow-up after one month", "Follow-up for late effects, re-vaccination and cancer screening", "Daily chemotherapy"]'::jsonb, 2, '✔ Follow-up for late effects, re-vaccination and cancer screening: Many effects appear years later.

Why the other options are wrong:
✘ No follow-up after one month: Follow-up is long-term.
✘ Daily chemotherapy: Not usually.
✘ Avoidance of all food: Not correct.'),
('Oncology · Paediatric Oncology', 'A child receiving chemotherapy should avoid', '["Seeing family", "Going outside at all", "Contact with children who have chickenpox or measles", "Hand washing"]'::jsonb, 2, '✔ Contact with children who have chickenpox or measles: Report any exposure urgently.

Why the other options are wrong:
✘ Going outside at all: Normal life with precautions is encouraged.
✘ Seeing family: Family support is important.
✘ Hand washing: Essential.'),
('Oncology · Paediatric Oncology', 'Growth and development monitoring in children with cancer is important because', '["Treatment can affect growth, puberty, learning and emotional development", "Children never grow during treatment", "It is only for adults", "It replaces blood tests"]'::jsonb, 0, '✔ Treatment can affect growth, puberty, learning and emotional development: Early support reduces long-term effects.

Why the other options are wrong:
✘ Children never grow during treatment: Not correct.
✘ It is only for adults: Not correct.
✘ It replaces blood tests: Not correct.'),
('Oncology · Paediatric Oncology', 'Play therapy for children with cancer helps by', '["Increasing pain", "Wasting nursing time", "Reducing fear, helping them understand procedures and express feelings", "Replacing analgesia"]'::jsonb, 2, '✔ Reducing fear, helping them understand procedures and express feelings: It is part of holistic care.

Why the other options are wrong:
✘ Wasting nursing time: It is valuable.
✘ Increasing pain: Not correct.
✘ Replacing analgesia: Not correct.'),
('Oncology · Paediatric Oncology', 'A school-age child returning to school after cancer treatment needs', '["To repeat every class automatically", "To be kept home for life", "No preparation", "Communication between the family, hospital and school about infection risks, appearance changes and learning support"]'::jsonb, 3, '✔ Communication between the family, hospital and school about infection risks, appearance changes and learning support: This eases reintegration.

Why the other options are wrong:
✘ To be kept home for life: Not appropriate.
✘ No preparation: Can lead to bullying and missed learning.
✘ To repeat every class automatically: Not necessary.'),
('Oncology · Vascular Access & Nutrition', 'Before giving a drug through an implanted port, the nurse must confirm', '["The patient''s shoe size", "That the patient has fasted", "The colour of the port only", "Correct needle placement by good blood return and easy flushing without swelling or pain"]'::jsonb, 3, '✔ Correct needle placement by good blood return and easy flushing without swelling or pain: Prevents extravasation into the chest wall.

Why the other options are wrong:
✘ The patient''s shoe size: Not relevant.
✘ The colour of the port only: Not enough.
✘ That the patient has fasted: Not required.'),
('Oncology · Vascular Access & Nutrition', 'The safest way to remove a central venous catheter (non-tunnelled) is with the patient', '["Lying prone only", "Sitting upright and taking a deep breath in", "Standing and walking", "Lying flat or head-down, holding the breath or exhaling, then applying an occlusive dressing"]'::jsonb, 3, '✔ Lying flat or head-down, holding the breath or exhaling, then applying an occlusive dressing: This reduces air embolism risk.

Why the other options are wrong:
✘ Sitting upright and taking a deep breath in: Increases air embolism risk.
✘ Standing and walking: Unsafe.
✘ Lying prone only: Not the recommended position.'),
('Oncology · Vascular Access & Nutrition', 'Patients on enteral feeding should have the head of the bed raised to', '["0 degrees (flat)", "At least 30–45 degrees during and for an hour after feeds", "90 degrees for 24 hours always", "Head down"]'::jsonb, 1, '✔ At least 30–45 degrees during and for an hour after feeds: Reduces aspiration risk.

Why the other options are wrong:
✘ 0 degrees (flat): Increases aspiration.
✘ 90 degrees for 24 hours always: Not necessary.
✘ Head down: Dangerous.'),
('Oncology · Vascular Access & Nutrition', 'Neutropenic diet advice includes avoiding', '["Raw or undercooked eggs, meat and fish, unpasteurised milk and unwashed raw vegetables", "Boiled water", "Peeled cooked fruit", "Freshly cooked rice"]'::jsonb, 0, '✔ Raw or undercooked eggs, meat and fish, unpasteurised milk and unwashed raw vegetables: These may carry harmful organisms.

Why the other options are wrong:
✘ Freshly cooked rice: Safe.
✘ Boiled water: Safe.
✘ Peeled cooked fruit: Safe.'),
('Oncology · Psychosocial Care, Ethics & Research', 'A patient asks the nurse whether a herbal "cancer cure" advertised on social media works. The nurse should', '["Explain that there is no evidence it cures cancer, discuss possible harms and delays, and encourage discussion with the oncology team", "Refuse to discuss it", "Mock the patient", "Recommend buying it immediately"]'::jsonb, 0, '✔ Explain that there is no evidence it cures cancer, discuss possible harms and delays, and encourage discussion with the oncology team: Respect the patient''s feelings.

Why the other options are wrong:
✘ Recommend buying it immediately: Unsafe.
✘ Mock the patient: Disrespectful.
✘ Refuse to discuss it: Misses an opportunity to protect the patient.'),
('Oncology · Psychosocial Care, Ethics & Research', 'Financial toxicity in cancer care refers to', '["Drug side effects on the liver", "Bank errors only", "The financial burden of treatment costs causing hardship and affecting decisions and wellbeing", "Poisoning by money"]'::jsonb, 2, '✔ The financial burden of treatment costs causing hardship and affecting decisions and wellbeing: Social work and insurance support help.

Why the other options are wrong:
✘ Drug side effects on the liver: Not correct.
✘ Poisoning by money: Not correct.
✘ Bank errors only: Not correct.'),
('Oncology · Psychosocial Care, Ethics & Research', 'The NHIA in Nigeria can help cancer patients by', '["Providing health insurance cover that reduces out-of-pocket costs for some services", "Running cancer registries only", "Training surgeons only", "Manufacturing chemotherapy drugs"]'::jsonb, 0, '✔ Providing health insurance cover that reduces out-of-pocket costs for some services: Nurses should guide patients on enrolment.

Why the other options are wrong:
✘ Manufacturing chemotherapy drugs: Not its role.
✘ Training surgeons only: Not its role.
✘ Running cancer registries only: Not its role.'),
('Oncology · Psychosocial Care, Ethics & Research', 'Respecting a Muslim patient''s wish to be cared for by a female nurse is an example of', '["Culturally sensitive care", "Ignoring patient rights", "Breach of policy always", "Discrimination against nurses"]'::jsonb, 0, '✔ Culturally sensitive care: Accommodate where possible and explain if not.

Why the other options are wrong:
✘ Discrimination against nurses: Not correct.
✘ Breach of policy always: Not correct.
✘ Ignoring patient rights: It respects rights.'),
('Oncology · Palliative & End-of-Life Care', 'The main aim of palliative sedation is', '["To stop family visits", "To relieve refractory suffering, not to hasten death", "To save nursing time", "To end life quickly"]'::jsonb, 1, '✔ To relieve refractory suffering, not to hasten death: Doses are titrated to comfort.

Why the other options are wrong:
✘ To end life quickly: That is euthanasia.
✘ To save nursing time: Not appropriate.
✘ To stop family visits: Not appropriate.'),
('Oncology · Palliative & End-of-Life Care', 'When a dying patient can no longer take oral medicines, essential symptom drugs should be', '["Given by mouth anyway", "Changed to IM injections hourly", "Converted to the subcutaneous route, often via syringe driver", "All stopped at once, including pain relief"]'::jsonb, 2, '✔ Converted to the subcutaneous route, often via syringe driver: Non-essential drugs are stopped.

Why the other options are wrong:
✘ All stopped at once, including pain relief: Causes suffering.
✘ Given by mouth anyway: Risk of choking.
✘ Changed to IM injections hourly: Painful.'),
('Oncology · Palliative & End-of-Life Care', 'Signs of opioid withdrawal if morphine is stopped suddenly include', '["Constipation and pinpoint pupils", "Slow breathing", "Deep sleep", "Anxiety, sweating, diarrhoea, abdominal cramps and pain"]'::jsonb, 3, '✔ Anxiety, sweating, diarrhoea, abdominal cramps and pain: Opioids should be reduced gradually.

Why the other options are wrong:
✘ Constipation and pinpoint pupils: Signs of opioid effect, not withdrawal.
✘ Deep sleep: Not typical.
✘ Slow breathing: Toxicity, not withdrawal.'),
('Oncology · Palliative & End-of-Life Care', 'A patient at home with advanced cancer has uncontrolled pain at night. The palliative nurse should', '["Advise the family to give extra herbal mixtures", "Review the pain, adjust regular and breakthrough analgesia with the prescriber, and ensure medicines and a contact number are available out of hours", "Withdraw from the case", "Tell the family to wait until Monday"]'::jsonb, 1, '✔ Review the pain, adjust regular and breakthrough analgesia with the prescriber, and ensure medicines and a contact number are available out of hours: Continuity prevents crises.

Why the other options are wrong:
✘ Tell the family to wait until Monday: Unacceptable.
✘ Advise the family to give extra herbal mixtures: Unsafe.
✘ Withdraw from the case: Not appropriate.'),
('Oncology · Cancer Biology & Epidemiology', 'Contact inhibition, apoptosis and DNA repair are all mechanisms that', '["Spread cancer to bone", "Cause cancer directly", "Normally prevent uncontrolled cell growth and are lost in cancer", "Are found only in cancer cells"]'::jsonb, 2, '✔ Normally prevent uncontrolled cell growth and are lost in cancer: Their loss allows tumours to develop.

Why the other options are wrong:
✘ Cause cancer directly: They protect against it.
✘ Are found only in cancer cells: Normal cells have them.
✘ Spread cancer to bone: Not correct.'),
('Oncology · Cancer Biology & Epidemiology', 'Survival from childhood cancer in high-income countries is above 80% but much lower in many African countries mainly because of', '["Late diagnosis, limited access to treatment and supportive care, and treatment abandonment", "Different biology in all African children", "Excess treatment", "Children not getting cancer in Africa"]'::jsonb, 0, '✔ Late diagnosis, limited access to treatment and supportive care, and treatment abandonment: Improving access and early detection saves lives.

Why the other options are wrong:
✘ Different biology in all African children: Not the main reason.
✘ Children not getting cancer in Africa: Not correct.
✘ Excess treatment: Not the main reason.'),
('Oncology · Cancer Biology & Epidemiology', 'The International Agency for Research on Cancer (IARC) classifies agents as', '["Carcinogenic (Group 1), probably carcinogenic (2A), possibly carcinogenic (2B), or not classifiable (3)", "Stages of cancer", "Types of chemotherapy", "Grades of nausea"]'::jsonb, 0, '✔ Carcinogenic (Group 1), probably carcinogenic (2A), possibly carcinogenic (2B), or not classifiable (3): Tobacco, alcohol and aflatoxin are Group 1.

Why the other options are wrong:
✘ Types of chemotherapy: Not correct.
✘ Stages of cancer: Not correct.
✘ Grades of nausea: Not correct.'),
('Oncology · Cancer Biology & Epidemiology', 'Alcohol is a Group 1 carcinogen linked to cancers of the', '["Mouth, throat, oesophagus, liver, breast and bowel", "Retina only", "Kidney in children only", "Bone only"]'::jsonb, 0, '✔ Mouth, throat, oesophagus, liver, breast and bowel: Risk rises with the amount drunk.

Why the other options are wrong:
✘ Retina only: Not correct.
✘ Bone only: Not correct.
✘ Kidney in children only: Not correct.'),
('Oncology · Cancer Biology & Epidemiology', 'Processed meat (e.g. sausages, smoked meats) is classified by IARC as', '["Completely safe", "Group 1 — carcinogenic, linked to colorectal cancer", "Not studied", "Protective against cancer"]'::jsonb, 1, '✔ Group 1 — carcinogenic, linked to colorectal cancer: Reduce intake.

Why the other options are wrong:
✘ Completely safe: Not correct.
✘ Protective against cancer: Not correct.
✘ Not studied: It has been classified.'),
('Oncology · Pharmacology & Calculations', 'Convert 0.5 mg to micrograms.', '["500 micrograms", "5000 micrograms", "0.5 micrograms", "50 micrograms"]'::jsonb, 0, '✔ 500 micrograms: 1 mg = 1000 micrograms, so 0.5 × 1000 = 500 micrograms. Write ''micrograms'' in full to avoid errors.

Why the other options are wrong:
✘ 50 micrograms: A tenfold error.
✘ 5000 micrograms: A tenfold error.
✘ 0.5 micrograms: No conversion done.'),
('Oncology · Pharmacology & Calculations', 'Convert 0.05 mg to micrograms.', '["0.05 micrograms", "5 micrograms", "500 micrograms", "50 micrograms"]'::jsonb, 3, '✔ 50 micrograms: 1 mg = 1000 micrograms, so 0.05 × 1000 = 50 micrograms. Write ''micrograms'' in full to avoid errors.

Why the other options are wrong:
✘ 5 micrograms: A tenfold error.
✘ 500 micrograms: A tenfold error.
✘ 0.05 micrograms: No conversion done.'),
('Oncology · Pharmacology & Calculations', 'Convert 0.25 mg to micrograms.', '["25 micrograms", "0.25 micrograms", "2500 micrograms", "250 micrograms"]'::jsonb, 3, '✔ 250 micrograms: 1 mg = 1000 micrograms, so 0.25 × 1000 = 250 micrograms. Write ''micrograms'' in full to avoid errors.

Why the other options are wrong:
✘ 25 micrograms: A tenfold error.
✘ 2500 micrograms: A tenfold error.
✘ 0.25 micrograms: No conversion done.'),
('Oncology · Pharmacology & Calculations', 'Convert 2.5 mg to micrograms.', '["250 micrograms", "2.5 micrograms", "2500 micrograms", "25000 micrograms"]'::jsonb, 2, '✔ 2500 micrograms: 1 mg = 1000 micrograms, so 2.5 × 1000 = 2500 micrograms. Write ''micrograms'' in full to avoid errors.

Why the other options are wrong:
✘ 250 micrograms: A tenfold error.
✘ 25000 micrograms: A tenfold error.
✘ 2.5 micrograms: No conversion done.'),
('Oncology · Pharmacology & Calculations', 'Convert 1.5 mg to micrograms.', '["1.5 micrograms", "150 micrograms", "1500 micrograms", "15000 micrograms"]'::jsonb, 2, '✔ 1500 micrograms: 1 mg = 1000 micrograms, so 1.5 × 1000 = 1500 micrograms. Write ''micrograms'' in full to avoid errors.

Why the other options are wrong:
✘ 150 micrograms: A tenfold error.
✘ 15000 micrograms: A tenfold error.
✘ 1.5 micrograms: No conversion done.'),
('Oncology · Pharmacology & Calculations', 'Convert 0.125 mg to micrograms.', '["0.12 micrograms", "125 micrograms", "1250 micrograms", "12.5 micrograms"]'::jsonb, 1, '✔ 125 micrograms: 1 mg = 1000 micrograms, so 0.125 × 1000 = 125 micrograms. Write ''micrograms'' in full to avoid errors.

Why the other options are wrong:
✘ 12.5 micrograms: A tenfold error.
✘ 1250 micrograms: A tenfold error.
✘ 0.12 micrograms: No conversion done.'),
('Oncology · Pharmacology & Calculations', 'Convert 0.75 mg to micrograms.', '["0.75 micrograms", "7500 micrograms", "750 micrograms", "75 micrograms"]'::jsonb, 2, '✔ 750 micrograms: 1 mg = 1000 micrograms, so 0.75 × 1000 = 750 micrograms. Write ''micrograms'' in full to avoid errors.

Why the other options are wrong:
✘ 75 micrograms: A tenfold error.
✘ 7500 micrograms: A tenfold error.
✘ 0.75 micrograms: No conversion done.'),
('Oncology · Pharmacology & Calculations', 'Convert 0.4 mg to micrograms.', '["4000 micrograms", "400 micrograms", "40 micrograms", "0.4 micrograms"]'::jsonb, 1, '✔ 400 micrograms: 1 mg = 1000 micrograms, so 0.4 × 1000 = 400 micrograms. Write ''micrograms'' in full to avoid errors.

Why the other options are wrong:
✘ 40 micrograms: A tenfold error.
✘ 4000 micrograms: A tenfold error.
✘ 0.4 micrograms: No conversion done.'),
('Oncology · Pharmacology & Calculations', 'Convert 0.2 mg to micrograms.', '["0.2 micrograms", "200 micrograms", "20 micrograms", "2000 micrograms"]'::jsonb, 1, '✔ 200 micrograms: 1 mg = 1000 micrograms, so 0.2 × 1000 = 200 micrograms. Write ''micrograms'' in full to avoid errors.

Why the other options are wrong:
✘ 20 micrograms: A tenfold error.
✘ 2000 micrograms: A tenfold error.
✘ 0.2 micrograms: No conversion done.'),
('Oncology · Pharmacology & Calculations', 'Convert 0.6 mg to micrograms.', '["600 micrograms", "60 micrograms", "0.6 micrograms", "6000 micrograms"]'::jsonb, 0, '✔ 600 micrograms: 1 mg = 1000 micrograms, so 0.6 × 1000 = 600 micrograms. Write ''micrograms'' in full to avoid errors.

Why the other options are wrong:
✘ 60 micrograms: A tenfold error.
✘ 6000 micrograms: A tenfold error.
✘ 0.6 micrograms: No conversion done.'),
('Oncology · Pharmacology & Calculations', 'Convert 0.1 mg to micrograms.', '["100 micrograms", "1000 micrograms", "10 micrograms", "0.1 micrograms"]'::jsonb, 0, '✔ 100 micrograms: 1 mg = 1000 micrograms, so 0.1 × 1000 = 100 micrograms. Write ''micrograms'' in full to avoid errors.

Why the other options are wrong:
✘ 10 micrograms: A tenfold error.
✘ 1000 micrograms: A tenfold error.
✘ 0.1 micrograms: No conversion done.'),
('Oncology · Pharmacology & Calculations', 'Convert 0.025 mg to micrograms.', '["250 micrograms", "25 micrograms", "2.5 micrograms", "0.03 micrograms"]'::jsonb, 1, '✔ 25 micrograms: 1 mg = 1000 micrograms, so 0.025 × 1000 = 25 micrograms. Write ''micrograms'' in full to avoid errors.

Why the other options are wrong:
✘ 2.5 micrograms: A tenfold error.
✘ 250 micrograms: A tenfold error.
✘ 0.03 micrograms: No conversion done.'),
('Oncology · Pharmacology & Calculations', 'The prescribed dose is 6 mg. Tablets available are dexamethasone 2 mg. How many tablets are needed?', '["4 tablets", "3 tablets", "6 tablets", "12 tablets"]'::jsonb, 1, '✔ 3 tablets: Tablets = dose ÷ strength = 6 ÷ 2 = 3. Never split modified-release or cytotoxic tablets unless advised.

Why the other options are wrong:
✘ 6 tablets: Double the correct number.
✘ 12 tablets: Multiplies instead of dividing.
✘ 4 tablets: One too many.'),
('Oncology · Pharmacology & Calculations', 'The prescribed dose is 200 mg. Tablets available are tramadol 50 mg. How many tablets are needed?', '["8 tablets", "10000 tablets", "5 tablets", "4 tablets"]'::jsonb, 3, '✔ 4 tablets: Tablets = dose ÷ strength = 200 ÷ 50 = 4. Never split modified-release or cytotoxic tablets unless advised.

Why the other options are wrong:
✘ 8 tablets: Double the correct number.
✘ 10000 tablets: Multiplies instead of dividing.
✘ 5 tablets: One too many.'),
('Oncology · Pharmacology & Calculations', 'The prescribed dose is 10 mg. Tablets available are morphine MR 10 mg. How many tablets are needed?', '["1 tablet", "2 tablets", "1 tablets", "100 tablets"]'::jsonb, 0, '✔ 1 tablet: Tablets = dose ÷ strength = 10 ÷ 10 = 1. Never split modified-release or cytotoxic tablets unless advised.

Why the other options are wrong:
✘ 2 tablets: Double the correct number.
✘ 100 tablets: Multiplies instead of dividing.
✘ 1 tablets: Divides the wrong way.'),
('Oncology · Pharmacology & Calculations', 'The prescribed dose is 40 mg. Tablets available are morphine MR 10 mg. How many tablets are needed?', '["400 tablets", "4 tablets", "8 tablets", "5 tablets"]'::jsonb, 1, '✔ 4 tablets: Tablets = dose ÷ strength = 40 ÷ 10 = 4. Never split modified-release or cytotoxic tablets unless advised.

Why the other options are wrong:
✘ 8 tablets: Double the correct number.
✘ 400 tablets: Multiplies instead of dividing.
✘ 5 tablets: One too many.'),
('Oncology · Pharmacology & Calculations', 'The prescribed dose is 7.5 mg. Tablets available are prednisolone 5 mg. How many tablets are needed?', '["37.5 tablets", "3 tablets", "1.5 tablets", "2.5 tablets"]'::jsonb, 2, '✔ 1.5 tablets: Tablets = dose ÷ strength = 7.5 ÷ 5 = 1.5. Never split modified-release or cytotoxic tablets unless advised.

Why the other options are wrong:
✘ 3 tablets: Double the correct number.
✘ 37.5 tablets: Multiplies instead of dividing.
✘ 2.5 tablets: One too many.'),
('Oncology · Pharmacology & Calculations', 'The prescribed dose is 25 mg. Tablets available are amitriptyline 25 mg. How many tablets are needed?', '["625 tablets", "1 tablets", "2 tablets", "1 tablet"]'::jsonb, 3, '✔ 1 tablet: Tablets = dose ÷ strength = 25 ÷ 25 = 1. Never split modified-release or cytotoxic tablets unless advised.

Why the other options are wrong:
✘ 2 tablets: Double the correct number.
✘ 625 tablets: Multiplies instead of dividing.
✘ 1 tablets: Divides the wrong way.'),
('Oncology · Pharmacology & Calculations', 'The prescribed dose is 1500 mg. Tablets available are capecitabine 500 mg. How many tablets are needed?', '["6 tablets", "4 tablets", "750000 tablets", "3 tablets"]'::jsonb, 3, '✔ 3 tablets: Tablets = dose ÷ strength = 1500 ÷ 500 = 3. Never split modified-release or cytotoxic tablets unless advised.

Why the other options are wrong:
✘ 6 tablets: Double the correct number.
✘ 750000 tablets: Multiplies instead of dividing.
✘ 4 tablets: One too many.'),
('Oncology · Pharmacology & Calculations', 'The prescribed dose is 2.5 mg. Tablets available are letrozole 2.5 mg. How many tablets are needed?', '["6.25 tablets", "1 tablets", "1 tablet", "2 tablets"]'::jsonb, 2, '✔ 1 tablet: Tablets = dose ÷ strength = 2.5 ÷ 2.5 = 1. Never split modified-release or cytotoxic tablets unless advised.

Why the other options are wrong:
✘ 2 tablets: Double the correct number.
✘ 6.25 tablets: Multiplies instead of dividing.
✘ 1 tablets: Divides the wrong way.'),
('Oncology · Pharmacology & Calculations', 'The prescribed dose is 5 mg. Tablets available are letrozole 2.5 mg. How many tablets are needed?', '["12.5 tablets", "3 tablets", "2 tablets", "4 tablets"]'::jsonb, 2, '✔ 2 tablets: Tablets = dose ÷ strength = 5 ÷ 2.5 = 2. Never split modified-release or cytotoxic tablets unless advised.

Why the other options are wrong:
✘ 4 tablets: Double the correct number.
✘ 12.5 tablets: Multiplies instead of dividing.
✘ 3 tablets: One too many.'),
('Oncology · Pharmacology & Calculations', 'The prescribed dose is 600 mg. Tablets available are capecitabine 150 mg. How many tablets are needed?', '["4 tablets", "5 tablets", "90000 tablets", "8 tablets"]'::jsonb, 0, '✔ 4 tablets: Tablets = dose ÷ strength = 600 ÷ 150 = 4. Never split modified-release or cytotoxic tablets unless advised.

Why the other options are wrong:
✘ 8 tablets: Double the correct number.
✘ 90000 tablets: Multiplies instead of dividing.
✘ 5 tablets: One too many.'),
('Oncology · Pharmacology & Calculations', 'The prescribed dose is 15 mg. Tablets available are prednisolone 5 mg. How many tablets are needed?', '["6 tablets", "4 tablets", "3 tablets", "75 tablets"]'::jsonb, 2, '✔ 3 tablets: Tablets = dose ÷ strength = 15 ÷ 5 = 3. Never split modified-release or cytotoxic tablets unless advised.

Why the other options are wrong:
✘ 6 tablets: Double the correct number.
✘ 75 tablets: Multiplies instead of dividing.
✘ 4 tablets: One too many.'),
('Oncology · Pharmacology & Calculations', 'The prescribed dose is 10 mg. Tablets available are letrozole 2.5 mg. How many tablets are needed?', '["25 tablets", "8 tablets", "4 tablets", "5 tablets"]'::jsonb, 2, '✔ 4 tablets: Tablets = dose ÷ strength = 10 ÷ 2.5 = 4. Never split modified-release or cytotoxic tablets unless advised.

Why the other options are wrong:
✘ 8 tablets: Double the correct number.
✘ 25 tablets: Multiplies instead of dividing.
✘ 5 tablets: One too many.'),
('Oncology · Pharmacology & Calculations', 'The prescribed dose is 300 mg. Tablets available are capecitabine 150 mg. How many tablets are needed?', '["3 tablets", "45000 tablets", "2 tablets", "4 tablets"]'::jsonb, 2, '✔ 2 tablets: Tablets = dose ÷ strength = 300 ÷ 150 = 2. Never split modified-release or cytotoxic tablets unless advised.

Why the other options are wrong:
✘ 4 tablets: Double the correct number.
✘ 45000 tablets: Multiplies instead of dividing.
✘ 3 tablets: One too many.'),
('Oncology · Pharmacology & Calculations', 'The prescribed dose is 100 mg. Tablets available are tramadol 50 mg. How many tablets are needed?', '["5000 tablets", "3 tablets", "4 tablets", "2 tablets"]'::jsonb, 3, '✔ 2 tablets: Tablets = dose ÷ strength = 100 ÷ 50 = 2. Never split modified-release or cytotoxic tablets unless advised.

Why the other options are wrong:
✘ 4 tablets: Double the correct number.
✘ 5000 tablets: Multiplies instead of dividing.
✘ 3 tablets: One too many.'),
('Oncology · Pharmacology & Calculations', 'The prescribed dose is 3 mg. Tablets available are dexamethasone 2 mg. How many tablets are needed?', '["2.5 tablets", "1.5 tablets", "3 tablets", "6 tablets"]'::jsonb, 1, '✔ 1.5 tablets: Tablets = dose ÷ strength = 3 ÷ 2 = 1.5. Never split modified-release or cytotoxic tablets unless advised.

Why the other options are wrong:
✘ 3 tablets: Double the correct number.
✘ 6 tablets: Multiplies instead of dividing.
✘ 2.5 tablets: One too many.'),
('Oncology · Pharmacology & Calculations', 'A patient takes 100 mg twice daily. What is the total daily dose?', '["100 mg", "300 mg", "200 mg", "50 mg"]'::jsonb, 2, '✔ 200 mg: Total = dose × number of doses = 100 × 2 = 200 mg. Check it does not exceed the maximum daily dose.

Why the other options are wrong:
✘ 100 mg: One dose only.
✘ 300 mg: One dose too many.
✘ 50 mg: Divides instead of multiplying.'),
('Oncology · Pharmacology & Calculations', 'A patient takes 500 mg twice daily. What is the total daily dose?', '["1500 mg", "1000 mg", "500 mg", "250 mg"]'::jsonb, 1, '✔ 1000 mg: Total = dose × number of doses = 500 × 2 = 1000 mg. Check it does not exceed the maximum daily dose.

Why the other options are wrong:
✘ 500 mg: One dose only.
✘ 1500 mg: One dose too many.
✘ 250 mg: Divides instead of multiplying.'),
('Oncology · Pharmacology & Calculations', 'A patient takes 4 mg four times daily. What is the total daily dose?', '["16 mg", "1 mg", "4 mg", "20 mg"]'::jsonb, 0, '✔ 16 mg: Total = dose × number of doses = 4 × 4 = 16 mg. Check it does not exceed the maximum daily dose.

Why the other options are wrong:
✘ 4 mg: One dose only.
✘ 20 mg: One dose too many.
✘ 1 mg: Divides instead of multiplying.'),
('Oncology · Pharmacology & Calculations', 'A patient takes 10 mg twice daily. What is the total daily dose?', '["5 mg", "20 mg", "30 mg", "10 mg"]'::jsonb, 1, '✔ 20 mg: Total = dose × number of doses = 10 × 2 = 20 mg. Check it does not exceed the maximum daily dose.

Why the other options are wrong:
✘ 10 mg: One dose only.
✘ 30 mg: One dose too many.
✘ 5 mg: Divides instead of multiplying.'),
('Oncology · Pharmacology & Calculations', 'A patient takes 16 mg twice daily. What is the total daily dose?', '["16 mg", "48 mg", "8 mg", "32 mg"]'::jsonb, 3, '✔ 32 mg: Total = dose × number of doses = 16 × 2 = 32 mg. Check it does not exceed the maximum daily dose.

Why the other options are wrong:
✘ 16 mg: One dose only.
✘ 48 mg: One dose too many.
✘ 8 mg: Divides instead of multiplying.'),
('Oncology · Pharmacology & Calculations', 'A patient takes 1000 mg twice daily. What is the total daily dose?', '["3000 mg", "2000 mg", "1000 mg", "500 mg"]'::jsonb, 1, '✔ 2000 mg: Total = dose × number of doses = 1000 × 2 = 2000 mg. Check it does not exceed the maximum daily dose.

Why the other options are wrong:
✘ 1000 mg: One dose only.
✘ 3000 mg: One dose too many.
✘ 500 mg: Divides instead of multiplying.'),
('Oncology · Pharmacology & Calculations', 'A patient takes 50 mg twice daily. What is the total daily dose?', '["100 mg", "50 mg", "25 mg", "150 mg"]'::jsonb, 0, '✔ 100 mg: Total = dose × number of doses = 50 × 2 = 100 mg. Check it does not exceed the maximum daily dose.

Why the other options are wrong:
✘ 50 mg: One dose only.
✘ 150 mg: One dose too many.
✘ 25 mg: Divides instead of multiplying.'),
('Oncology · Pharmacology & Calculations', 'A patient takes 1000 mg four times daily. What is the total daily dose?', '["4000 mg", "1000 mg", "250 mg", "5000 mg"]'::jsonb, 0, '✔ 4000 mg: Total = dose × number of doses = 1000 × 4 = 4000 mg. Check it does not exceed the maximum daily dose.

Why the other options are wrong:
✘ 1000 mg: One dose only.
✘ 5000 mg: One dose too many.
✘ 250 mg: Divides instead of multiplying.'),
('Oncology · Pharmacology & Calculations', 'A patient takes 25 mg twice daily. What is the total daily dose?', '["75 mg", "12.5 mg", "50 mg", "25 mg"]'::jsonb, 2, '✔ 50 mg: Total = dose × number of doses = 25 × 2 = 50 mg. Check it does not exceed the maximum daily dose.

Why the other options are wrong:
✘ 25 mg: One dose only.
✘ 75 mg: One dose too many.
✘ 12.5 mg: Divides instead of multiplying.'),
('Oncology · Pharmacology & Calculations', 'A patient takes 100 mg three times daily. What is the total daily dose?', '["300 mg", "100 mg", "400 mg", "33.33 mg"]'::jsonb, 0, '✔ 300 mg: Total = dose × number of doses = 100 × 3 = 300 mg. Check it does not exceed the maximum daily dose.

Why the other options are wrong:
✘ 100 mg: One dose only.
✘ 400 mg: One dose too many.
✘ 33.33 mg: Divides instead of multiplying.'),
('Oncology · Pharmacology & Calculations', 'A patient takes 16 mg three times daily. What is the total daily dose?', '["5.33 mg", "16 mg", "48 mg", "64 mg"]'::jsonb, 2, '✔ 48 mg: Total = dose × number of doses = 16 × 3 = 48 mg. Check it does not exceed the maximum daily dose.

Why the other options are wrong:
✘ 16 mg: One dose only.
✘ 64 mg: One dose too many.
✘ 5.33 mg: Divides instead of multiplying.'),
('Oncology · Pharmacology & Calculations', 'A patient takes 1000 mg three times daily. What is the total daily dose?', '["1000 mg", "333.33 mg", "3000 mg", "4000 mg"]'::jsonb, 2, '✔ 3000 mg: Total = dose × number of doses = 1000 × 3 = 3000 mg. Check it does not exceed the maximum daily dose.

Why the other options are wrong:
✘ 1000 mg: One dose only.
✘ 4000 mg: One dose too many.
✘ 333.33 mg: Divides instead of multiplying.'),
('Oncology · Pharmacology & Calculations', 'A patient takes 100 mg four times daily. What is the total daily dose?', '["500 mg", "400 mg", "100 mg", "25 mg"]'::jsonb, 1, '✔ 400 mg: Total = dose × number of doses = 100 × 4 = 400 mg. Check it does not exceed the maximum daily dose.

Why the other options are wrong:
✘ 100 mg: One dose only.
✘ 500 mg: One dose too many.
✘ 25 mg: Divides instead of multiplying.'),
('Oncology · Pharmacology & Calculations', 'A patient takes 16 mg four times daily. What is the total daily dose?', '["4 mg", "80 mg", "16 mg", "64 mg"]'::jsonb, 3, '✔ 64 mg: Total = dose × number of doses = 16 × 4 = 64 mg. Check it does not exceed the maximum daily dose.

Why the other options are wrong:
✘ 16 mg: One dose only.
✘ 80 mg: One dose too many.
✘ 4 mg: Divides instead of multiplying.'),
('Oncology · Pharmacology & Calculations', 'A patient takes 10 mg three times daily. What is the total daily dose?', '["10 mg", "30 mg", "40 mg", "3.33 mg"]'::jsonb, 1, '✔ 30 mg: Total = dose × number of doses = 10 × 3 = 30 mg. Check it does not exceed the maximum daily dose.

Why the other options are wrong:
✘ 10 mg: One dose only.
✘ 40 mg: One dose too many.
✘ 3.33 mg: Divides instead of multiplying.'),
('Oncology · Pharmacology & Calculations', 'A drug is prescribed at 5 micrograms/kg for a patient weighing 10 kg. What is the dose?', '["500 micrograms", "0.05 micrograms", "50 micrograms", "15 micrograms"]'::jsonb, 2, '✔ 50 micrograms: Dose = 5 × 10 = 50 micrograms.

Why the other options are wrong:
✘ 0.05 micrograms: Converts to mg wrongly but keeps micrograms.
✘ 500 micrograms: A tenfold error.
✘ 15 micrograms: Adds instead of multiplying.'),
('Oncology · Pharmacology & Calculations', 'A drug is prescribed at 0.5 micrograms/kg for a patient weighing 70 kg. What is the dose?', '["35 micrograms", "70.5 micrograms", "350 micrograms", "0.04 micrograms"]'::jsonb, 0, '✔ 35 micrograms: Dose = 0.5 × 70 = 35 micrograms.

Why the other options are wrong:
✘ 0.04 micrograms: Converts to mg wrongly but keeps micrograms.
✘ 350 micrograms: A tenfold error.
✘ 70.5 micrograms: Adds instead of multiplying.'),
('Oncology · Pharmacology & Calculations', 'A drug is prescribed at 10 micrograms/kg for a patient weighing 10 kg. What is the dose?', '["100 micrograms", "20 micrograms", "0.1 micrograms", "1000 micrograms"]'::jsonb, 0, '✔ 100 micrograms: Dose = 10 × 10 = 100 micrograms.

Why the other options are wrong:
✘ 0.1 micrograms: Converts to mg wrongly but keeps micrograms.
✘ 1000 micrograms: A tenfold error.
✘ 20 micrograms: Adds instead of multiplying.'),
('Oncology · Pharmacology & Calculations', 'A drug is prescribed at 5 micrograms/kg for a patient weighing 70 kg. What is the dose?', '["0.35 micrograms", "75 micrograms", "3500 micrograms", "350 micrograms"]'::jsonb, 3, '✔ 350 micrograms: Dose = 5 × 70 = 350 micrograms.

Why the other options are wrong:
✘ 0.35 micrograms: Converts to mg wrongly but keeps micrograms.
✘ 3500 micrograms: A tenfold error.
✘ 75 micrograms: Adds instead of multiplying.'),
('Oncology · Pharmacology & Calculations', 'A drug is prescribed at 0.5 micrograms/kg for a patient weighing 80 kg. What is the dose?', '["40 micrograms", "0.04 micrograms", "400 micrograms", "80.5 micrograms"]'::jsonb, 0, '✔ 40 micrograms: Dose = 0.5 × 80 = 40 micrograms.

Why the other options are wrong:
✘ 0.04 micrograms: Converts to mg wrongly but keeps micrograms.
✘ 400 micrograms: A tenfold error.
✘ 80.5 micrograms: Adds instead of multiplying.'),
('Oncology · Pharmacology & Calculations', 'A drug is prescribed at 0.5 micrograms/kg for a patient weighing 30 kg. What is the dose?', '["30.5 micrograms", "15 micrograms", "150 micrograms", "0.01 micrograms"]'::jsonb, 1, '✔ 15 micrograms: Dose = 0.5 × 30 = 15 micrograms.

Why the other options are wrong:
✘ 0.01 micrograms: Converts to mg wrongly but keeps micrograms.
✘ 150 micrograms: A tenfold error.
✘ 30.5 micrograms: Adds instead of multiplying.'),
('Oncology · Pharmacology & Calculations', 'A drug is prescribed at 10 micrograms/kg for a patient weighing 70 kg. What is the dose?', '["80 micrograms", "700 micrograms", "0.7 micrograms", "7000 micrograms"]'::jsonb, 1, '✔ 700 micrograms: Dose = 10 × 70 = 700 micrograms.

Why the other options are wrong:
✘ 0.7 micrograms: Converts to mg wrongly but keeps micrograms.
✘ 7000 micrograms: A tenfold error.
✘ 80 micrograms: Adds instead of multiplying.'),
('Oncology · Pharmacology & Calculations', 'A drug is prescribed at 1 micrograms/kg for a patient weighing 10 kg. What is the dose?', '["10 micrograms", "0.01 micrograms", "11 micrograms", "100 micrograms"]'::jsonb, 0, '✔ 10 micrograms: Dose = 1 × 10 = 10 micrograms.

Why the other options are wrong:
✘ 0.01 micrograms: Converts to mg wrongly but keeps micrograms.
✘ 100 micrograms: A tenfold error.
✘ 11 micrograms: Adds instead of multiplying.'),
('Oncology · Pharmacology & Calculations', 'A drug is prescribed at 2 micrograms/kg for a patient weighing 50 kg. What is the dose?', '["1000 micrograms", "0.1 micrograms", "52 micrograms", "100 micrograms"]'::jsonb, 3, '✔ 100 micrograms: Dose = 2 × 50 = 100 micrograms.

Why the other options are wrong:
✘ 0.1 micrograms: Converts to mg wrongly but keeps micrograms.
✘ 1000 micrograms: A tenfold error.
✘ 52 micrograms: Adds instead of multiplying.'),
('Oncology · Pharmacology & Calculations', 'A drug is prescribed at 0.5 micrograms/kg for a patient weighing 40 kg. What is the dose?', '["20 micrograms", "40.5 micrograms", "0.02 micrograms", "200 micrograms"]'::jsonb, 0, '✔ 20 micrograms: Dose = 0.5 × 40 = 20 micrograms.

Why the other options are wrong:
✘ 0.02 micrograms: Converts to mg wrongly but keeps micrograms.
✘ 200 micrograms: A tenfold error.
✘ 40.5 micrograms: Adds instead of multiplying.'),
('Oncology · Pharmacology & Calculations', 'A drug is prescribed at 0.5 micrograms/kg for a patient weighing 20 kg. What is the dose?', '["20.5 micrograms", "100 micrograms", "0.01 micrograms", "10 micrograms"]'::jsonb, 3, '✔ 10 micrograms: Dose = 0.5 × 20 = 10 micrograms.

Why the other options are wrong:
✘ 0.01 micrograms: Converts to mg wrongly but keeps micrograms.
✘ 100 micrograms: A tenfold error.
✘ 20.5 micrograms: Adds instead of multiplying.'),
('Oncology · Pharmacology & Calculations', 'A drug is prescribed at 1 micrograms/kg for a patient weighing 60 kg. What is the dose?', '["60 micrograms", "0.06 micrograms", "600 micrograms", "61 micrograms"]'::jsonb, 0, '✔ 60 micrograms: Dose = 1 × 60 = 60 micrograms.

Why the other options are wrong:
✘ 0.06 micrograms: Converts to mg wrongly but keeps micrograms.
✘ 600 micrograms: A tenfold error.
✘ 61 micrograms: Adds instead of multiplying.'),
('Oncology · Pharmacology & Calculations', 'A drug is prescribed at 10 micrograms/kg for a patient weighing 60 kg. What is the dose?', '["0.6 micrograms", "6000 micrograms", "70 micrograms", "600 micrograms"]'::jsonb, 3, '✔ 600 micrograms: Dose = 10 × 60 = 600 micrograms.

Why the other options are wrong:
✘ 0.6 micrograms: Converts to mg wrongly but keeps micrograms.
✘ 6000 micrograms: A tenfold error.
✘ 70 micrograms: Adds instead of multiplying.'),
('Oncology · Pharmacology & Calculations', 'A drug is prescribed at 0.5 micrograms/kg for a patient weighing 60 kg. What is the dose?', '["60.5 micrograms", "0.03 micrograms", "300 micrograms", "30 micrograms"]'::jsonb, 3, '✔ 30 micrograms: Dose = 0.5 × 60 = 30 micrograms.

Why the other options are wrong:
✘ 0.03 micrograms: Converts to mg wrongly but keeps micrograms.
✘ 300 micrograms: A tenfold error.
✘ 60.5 micrograms: Adds instead of multiplying.'),
('Oncology · Pharmacology & Calculations', 'A drug is prescribed at 1 micrograms/kg for a patient weighing 30 kg. What is the dose?', '["300 micrograms", "31 micrograms", "30 micrograms", "0.03 micrograms"]'::jsonb, 2, '✔ 30 micrograms: Dose = 1 × 30 = 30 micrograms.

Why the other options are wrong:
✘ 0.03 micrograms: Converts to mg wrongly but keeps micrograms.
✘ 300 micrograms: A tenfold error.
✘ 31 micrograms: Adds instead of multiplying.'),
('Oncology · Pharmacology & Calculations', 'A 1000 ml bag is running at 100 ml/h and 100 ml has already been infused. How long until it finishes?', '["18 hours", "1 hours", "10 hours", "9 hours"]'::jsonb, 3, '✔ 9 hours: Remaining volume = 1000 − 100 = 900 ml; time = 900 ÷ 100 = 9 hours.

Why the other options are wrong:
✘ 10 hours: Uses the whole bag volume.
✘ 1 hours: Uses the volume already infused.
✘ 18 hours: Double the correct time.'),
('Oncology · Pharmacology & Calculations', 'A 1000 ml bag is running at 100 ml/h and 750 ml has already been infused. How long until it finishes?', '["2.5 hours", "5 hours", "7.5 hours", "10 hours"]'::jsonb, 0, '✔ 2.5 hours: Remaining volume = 1000 − 750 = 250 ml; time = 250 ÷ 100 = 2.5 hours.

Why the other options are wrong:
✘ 10 hours: Uses the whole bag volume.
✘ 7.5 hours: Uses the volume already infused.
✘ 5 hours: Double the correct time.'),
('Oncology · Pharmacology & Calculations', 'A 1000 ml bag is running at 50 ml/h and 250 ml has already been infused. How long until it finishes?', '["15 hours", "20 hours", "30 hours", "5 hours"]'::jsonb, 0, '✔ 15 hours: Remaining volume = 1000 − 250 = 750 ml; time = 750 ÷ 50 = 15 hours.

Why the other options are wrong:
✘ 20 hours: Uses the whole bag volume.
✘ 5 hours: Uses the volume already infused.
✘ 30 hours: Double the correct time.'),
('Oncology · Pharmacology & Calculations', 'A 1000 ml bag is running at 50 ml/h and 200 ml has already been infused. How long until it finishes?', '["4 hours", "32 hours", "20 hours", "16 hours"]'::jsonb, 3, '✔ 16 hours: Remaining volume = 1000 − 200 = 800 ml; time = 800 ÷ 50 = 16 hours.

Why the other options are wrong:
✘ 20 hours: Uses the whole bag volume.
✘ 4 hours: Uses the volume already infused.
✘ 32 hours: Double the correct time.'),
('Oncology · Pharmacology & Calculations', 'A 500 ml bag is running at 250 ml/h and 250 ml has already been infused. How long until it finishes?', '["2 hours", "62.5 hours", "1 hours", "1 hour"]'::jsonb, 3, '✔ 1 hour: Remaining volume = 500 − 250 = 250 ml; time = 250 ÷ 250 = 1 hour.

Why the other options are wrong:
✘ 2 hours: Uses the whole bag volume.
✘ 1 hours: Uses the volume already infused.
✘ 62.5 hours: Not the formula.'),
('Oncology · Pharmacology & Calculations', 'A 500 ml bag is running at 50 ml/h and 200 ml has already been infused. How long until it finishes?', '["12 hours", "10 hours", "4 hours", "6 hours"]'::jsonb, 3, '✔ 6 hours: Remaining volume = 500 − 200 = 300 ml; time = 300 ÷ 50 = 6 hours.

Why the other options are wrong:
✘ 10 hours: Uses the whole bag volume.
✘ 4 hours: Uses the volume already infused.
✘ 12 hours: Double the correct time.'),
('Oncology · Pharmacology & Calculations', 'A 1000 ml bag is running at 50 ml/h and 750 ml has already been infused. How long until it finishes?', '["15 hours", "5 hours", "10 hours", "20 hours"]'::jsonb, 1, '✔ 5 hours: Remaining volume = 1000 − 750 = 250 ml; time = 250 ÷ 50 = 5 hours.

Why the other options are wrong:
✘ 20 hours: Uses the whole bag volume.
✘ 15 hours: Uses the volume already infused.
✘ 10 hours: Double the correct time.'),
('Oncology · Pharmacology & Calculations', 'A 1000 ml bag is running at 100 ml/h and 400 ml has already been infused. How long until it finishes?', '["6 hours", "4 hours", "10 hours", "12 hours"]'::jsonb, 0, '✔ 6 hours: Remaining volume = 1000 − 400 = 600 ml; time = 600 ÷ 100 = 6 hours.

Why the other options are wrong:
✘ 10 hours: Uses the whole bag volume.
✘ 4 hours: Uses the volume already infused.
✘ 12 hours: Double the correct time.'),
('Oncology · Pharmacology & Calculations', 'A 1000 ml bag is running at 100 ml/h and 600 ml has already been infused. How long until it finishes?', '["10 hours", "4 hours", "6 hours", "8 hours"]'::jsonb, 1, '✔ 4 hours: Remaining volume = 1000 − 600 = 400 ml; time = 400 ÷ 100 = 4 hours.

Why the other options are wrong:
✘ 10 hours: Uses the whole bag volume.
✘ 6 hours: Uses the volume already infused.
✘ 8 hours: Double the correct time.'),
('Oncology · Pharmacology & Calculations', 'A 500 ml bag is running at 50 ml/h and 100 ml has already been infused. How long until it finishes?', '["16 hours", "10 hours", "2 hours", "8 hours"]'::jsonb, 3, '✔ 8 hours: Remaining volume = 500 − 100 = 400 ml; time = 400 ÷ 50 = 8 hours.

Why the other options are wrong:
✘ 10 hours: Uses the whole bag volume.
✘ 2 hours: Uses the volume already infused.
✘ 16 hours: Double the correct time.'),
('Oncology · Pharmacology & Calculations', 'A 1000 ml bag is running at 250 ml/h and 250 ml has already been infused. How long until it finishes?', '["4 hours", "1 hours", "3 hours", "6 hours"]'::jsonb, 2, '✔ 3 hours: Remaining volume = 1000 − 250 = 750 ml; time = 750 ÷ 250 = 3 hours.

Why the other options are wrong:
✘ 4 hours: Uses the whole bag volume.
✘ 1 hours: Uses the volume already infused.
✘ 6 hours: Double the correct time.'),
('Oncology · Pharmacology & Calculations', 'A 500 ml bag is running at 100 ml/h and 100 ml has already been infused. How long until it finishes?', '["5 hours", "1 hours", "8 hours", "4 hours"]'::jsonb, 3, '✔ 4 hours: Remaining volume = 500 − 100 = 400 ml; time = 400 ÷ 100 = 4 hours.

Why the other options are wrong:
✘ 5 hours: Uses the whole bag volume.
✘ 1 hours: Uses the volume already infused.
✘ 8 hours: Double the correct time.'),
('Oncology · Pharmacology & Calculations', 'A patient''s total oral morphine need is 120 mg per 24 hours. If converted to modified-release morphine given twice daily, what is each dose?', '["60 mg", "120 mg", "30 mg", "20 mg"]'::jsonb, 0, '✔ 60 mg: Twice-daily MR morphine = total ÷ 2 = 120 ÷ 2 = 60 mg every 12 hours, plus breakthrough doses of about 20 mg.

Why the other options are wrong:
✘ 120 mg: Gives the whole daily dose twice.
✘ 20 mg: That is the breakthrough dose.
✘ 30 mg: Divides by 4.'),
('Oncology · Pharmacology & Calculations', 'A patient''s total oral morphine need is 160 mg per 24 hours. If converted to modified-release morphine given twice daily, what is each dose?', '["160 mg", "40 mg", "80 mg", "26.67 mg"]'::jsonb, 2, '✔ 80 mg: Twice-daily MR morphine = total ÷ 2 = 160 ÷ 2 = 80 mg every 12 hours, plus breakthrough doses of about 26.67 mg.

Why the other options are wrong:
✘ 160 mg: Gives the whole daily dose twice.
✘ 26.67 mg: That is the breakthrough dose.
✘ 40 mg: Divides by 4.'),
('Oncology · Pharmacology & Calculations', 'A patient''s total oral morphine need is 40 mg per 24 hours. If converted to modified-release morphine given twice daily, what is each dose?', '["10 mg", "6.67 mg", "40 mg", "20 mg"]'::jsonb, 3, '✔ 20 mg: Twice-daily MR morphine = total ÷ 2 = 40 ÷ 2 = 20 mg every 12 hours, plus breakthrough doses of about 6.67 mg.

Why the other options are wrong:
✘ 40 mg: Gives the whole daily dose twice.
✘ 6.67 mg: That is the breakthrough dose.
✘ 10 mg: Divides by 4.'),
('Oncology · Pharmacology & Calculations', 'A patient''s total oral morphine need is 80 mg per 24 hours. If converted to modified-release morphine given twice daily, what is each dose?', '["20 mg", "80 mg", "13.33 mg", "40 mg"]'::jsonb, 3, '✔ 40 mg: Twice-daily MR morphine = total ÷ 2 = 80 ÷ 2 = 40 mg every 12 hours, plus breakthrough doses of about 13.33 mg.

Why the other options are wrong:
✘ 80 mg: Gives the whole daily dose twice.
✘ 13.33 mg: That is the breakthrough dose.
✘ 20 mg: Divides by 4.'),
('Oncology · Pharmacology & Calculations', 'A patient''s total oral morphine need is 100 mg per 24 hours. If converted to modified-release morphine given twice daily, what is each dose?', '["16.67 mg", "50 mg", "100 mg", "25 mg"]'::jsonb, 1, '✔ 50 mg: Twice-daily MR morphine = total ÷ 2 = 100 ÷ 2 = 50 mg every 12 hours, plus breakthrough doses of about 16.67 mg.

Why the other options are wrong:
✘ 100 mg: Gives the whole daily dose twice.
✘ 16.67 mg: That is the breakthrough dose.
✘ 25 mg: Divides by 4.'),
('Oncology · Pharmacology & Calculations', 'A patient''s total oral morphine need is 200 mg per 24 hours. If converted to modified-release morphine given twice daily, what is each dose?', '["200 mg", "100 mg", "33.33 mg", "50 mg"]'::jsonb, 1, '✔ 100 mg: Twice-daily MR morphine = total ÷ 2 = 200 ÷ 2 = 100 mg every 12 hours, plus breakthrough doses of about 33.33 mg.

Why the other options are wrong:
✘ 200 mg: Gives the whole daily dose twice.
✘ 33.33 mg: That is the breakthrough dose.
✘ 50 mg: Divides by 4.'),
('Oncology · Pharmacology & Calculations', 'A patient''s total oral morphine need is 30 mg per 24 hours. If converted to modified-release morphine given twice daily, what is each dose?', '["30 mg", "7.5 mg", "15 mg", "5 mg"]'::jsonb, 2, '✔ 15 mg: Twice-daily MR morphine = total ÷ 2 = 30 ÷ 2 = 15 mg every 12 hours, plus breakthrough doses of about 5 mg.

Why the other options are wrong:
✘ 30 mg: Gives the whole daily dose twice.
✘ 5 mg: That is the breakthrough dose.
✘ 7.5 mg: Divides by 4.'),
('Oncology · Pharmacology & Calculations', 'A patient''s total oral morphine need is 20 mg per 24 hours. If converted to modified-release morphine given twice daily, what is each dose?', '["10 mg", "20 mg", "3.33 mg", "5 mg"]'::jsonb, 0, '✔ 10 mg: Twice-daily MR morphine = total ÷ 2 = 20 ÷ 2 = 10 mg every 12 hours, plus breakthrough doses of about 3.33 mg.

Why the other options are wrong:
✘ 20 mg: Gives the whole daily dose twice.
✘ 3.33 mg: That is the breakthrough dose.
✘ 5 mg: Divides by 4.'),
('Oncology · Pharmacology & Calculations', 'A patient''s total oral morphine need is 60 mg per 24 hours. If converted to modified-release morphine given twice daily, what is each dose?', '["60 mg", "10 mg", "30 mg", "15 mg"]'::jsonb, 2, '✔ 30 mg: Twice-daily MR morphine = total ÷ 2 = 60 ÷ 2 = 30 mg every 12 hours, plus breakthrough doses of about 10 mg.

Why the other options are wrong:
✘ 60 mg: Gives the whole daily dose twice.
✘ 10 mg: That is the breakthrough dose.
✘ 15 mg: Divides by 4.');

insert into public.questions (id, topic, source, q, opts, ans_idx, exp, category, category_icon, is_active, is_legacy, programme)
select (select coalesce(max(id), 0) from public.questions) + row_number() over (order by d.n),
       d.category, 'Oncology Nursing Practice Bank 7 (Dec 2026)', d.q, d.opts, d.ans_idx, d.exp, d.category, '', true, false, 'onc'
  from pn_new d
 where not exists (
   select 1 from public.questions y
    where y.programme = 'onc' and y.q = d.q
 );

select count(*) as oncology_questions_batch_7
  from public.questions
 where programme = 'onc' and source = 'Oncology Nursing Practice Bank 7 (Dec 2026)';

commit;
