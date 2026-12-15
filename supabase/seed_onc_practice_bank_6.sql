-- Oncology Nursing: practice questions batch 6 (palliative care, radiotherapy, safe handling, chemotherapy checks, emergencies, screening, specific cancers, professional practice, plus calculations: weight loss %, BMI, corrected calcium, creatinine clearance, dose reduction, cumulative anthracycline dose, concentration, fluid balance)
-- (192 questions). Each explanation says why the right answer is right and why each wrong option is wrong.
-- Run in the Supabase SQL editor. Safe to run more than once: a question already in the
-- Oncology bank (same wording) is skipped. Only the Oncology Nursing app sees these.
--   Oncology · Chemotherapy & Safe Handling: 9
--   Oncology · Common Cancers: 9
--   Oncology · Nursing Process, Management & Infection Control: 5
--   Oncology · Oncologic Emergencies: 5
--   Oncology · Palliative & End-of-Life Care: 19
--   Oncology · Pharmacology & Calculations: 110
--   Oncology · Prevention, Screening & Diagnosis: 10
--   Oncology · Psychosocial Care, Ethics & Research: 6
--   Oncology · Radiotherapy, Surgery & Other Treatments: 12
--   Oncology · Side Effects & Symptom Management: 7
set lock_timeout = '10s';
begin;
create temporary table pn_new (n serial, category text, q text, opts jsonb, ans_idx int, exp text) on commit drop;
insert into pn_new (category, q, opts, ans_idx, exp) values
('Oncology · Palliative & End-of-Life Care', 'The first step in managing any new symptom in palliative care is', '["Careful assessment to find the cause", "Giving a sedative", "Ignoring it as expected", "Increasing morphine"]'::jsonb, 0, '✔ Careful assessment to find the cause: Treatment depends on the cause; for example, nausea from constipation needs a laxative.

Why the other options are wrong:
✘ Giving a sedative: Not the first step.
✘ Increasing morphine: Not always appropriate.
✘ Ignoring it as expected: Symptoms should be treated.'),
('Oncology · Palliative & End-of-Life Care', 'Morphine helps breathlessness in advanced cancer by', '["Reducing the sensation of breathlessness and the respiratory drive", "Opening the airways like salbutamol", "Increasing oxygen levels directly", "Draining pleural fluid"]'::jsonb, 0, '✔ Reducing the sensation of breathlessness and the respiratory drive: Low doses are effective and safe when titrated.

Why the other options are wrong:
✘ Opening the airways like salbutamol: Not its action.
✘ Increasing oxygen levels directly: Not its action.
✘ Draining pleural fluid: Not its action.'),
('Oncology · Palliative & End-of-Life Care', 'Anxiety-related breathlessness in palliative care may be relieved by', '["Leaving the patient alone", "Calm reassurance, breathing techniques, a fan and a short-acting benzodiazepine such as lorazepam as prescribed", "High-flow oxygen for everyone", "Lying flat"]'::jsonb, 1, '✔ Calm reassurance, breathing techniques, a fan and a short-acting benzodiazepine such as lorazepam as prescribed: Breathlessness and anxiety feed each other.

Why the other options are wrong:
✘ Leaving the patient alone: Increases panic.
✘ Lying flat: Worsens breathlessness.
✘ High-flow oxygen for everyone: Only if hypoxic.'),
('Oncology · Palliative & End-of-Life Care', 'In cancer pain, adjuvant analgesics are', '["Antibiotics", "Drugs whose main use is not pain relief but which help certain types of pain", "Placebos", "Stronger opioids only"]'::jsonb, 1, '✔ Drugs whose main use is not pain relief but which help certain types of pain: Examples: amitriptyline, gabapentin, dexamethasone, bisphosphonates.

Why the other options are wrong:
✘ Stronger opioids only: Not the definition.
✘ Placebos: Not correct.
✘ Antibiotics: Not correct.'),
('Oncology · Palliative & End-of-Life Care', 'The WHO step 2 analgesics are', '["Antidepressants only", "Paracetamol alone", "Weak opioids such as codeine and tramadol, with or without non-opioids", "Morphine and fentanyl"]'::jsonb, 2, '✔ Weak opioids such as codeine and tramadol, with or without non-opioids: Step 3 uses strong opioids such as morphine.

Why the other options are wrong:
✘ Morphine and fentanyl: Step 3.
✘ Paracetamol alone: Step 1.
✘ Antidepressants only: Adjuvants.'),
('Oncology · Palliative & End-of-Life Care', 'A palliative patient has bone pain that worsens at night despite regular morphine. A helpful addition is', '["Antibiotics", "An NSAID (if not contraindicated) and referral for palliative radiotherapy", "Bed rest only", "Stopping the morphine"]'::jsonb, 1, '✔ An NSAID (if not contraindicated) and referral for palliative radiotherapy: Bone pain often responds well to these.

Why the other options are wrong:
✘ Stopping the morphine: Leaves pain uncontrolled.
✘ Antibiotics: Not indicated.
✘ Bed rest only: Not enough.'),
('Oncology · Palliative & End-of-Life Care', 'Constipation is assessed in palliative care by asking about', '["Hair loss", "Frequency, consistency, straining, last bowel opening and abdominal discomfort, and examining the abdomen", "Visual acuity", "Hearing"]'::jsonb, 1, '✔ Frequency, consistency, straining, last bowel opening and abdominal discomfort, and examining the abdomen: Rectal examination may be needed if platelets and neutrophils allow.

Why the other options are wrong:
✘ Hair loss: Not related.
✘ Visual acuity: Not related.
✘ Hearing: Not related.'),
('Oncology · Palliative & End-of-Life Care', 'Faecal impaction in a palliative patient may present as', '["Overflow diarrhoea, confusion, abdominal pain and urinary retention", "Improved appetite", "Weight gain only", "Hair growth"]'::jsonb, 0, '✔ Overflow diarrhoea, confusion, abdominal pain and urinary retention: Rectal treatment may be needed.

Why the other options are wrong:
✘ Improved appetite: Not typical.
✘ Hair growth: Not related.
✘ Weight gain only: Not typical.'),
('Oncology · Palliative & End-of-Life Care', 'The purpose of an advance care plan is to', '["Record the patient''s wishes and preferences for future care, including place of care and treatments to avoid", "Replace consent for every procedure", "Plan the hospital budget", "Decide the family''s inheritance"]'::jsonb, 0, '✔ Record the patient''s wishes and preferences for future care, including place of care and treatments to avoid: It guides care if the patient loses capacity.

Why the other options are wrong:
✘ Plan the hospital budget: Not its purpose.
✘ Replace consent for every procedure: Not its purpose.
✘ Decide the family''s inheritance: Not its purpose.'),
('Oncology · Palliative & End-of-Life Care', 'A do-not-attempt-CPR (DNACPR) decision means', '["The patient must be discharged", "No care will be given at all", "CPR will not be attempted if the heart stops, but all other appropriate care continues", "Antibiotics and comfort care are stopped"]'::jsonb, 2, '✔ CPR will not be attempted if the heart stops, but all other appropriate care continues: It does not mean "do not treat".

Why the other options are wrong:
✘ No care will be given at all: Not correct.
✘ Antibiotics and comfort care are stopped: Not correct.
✘ The patient must be discharged: Not correct.'),
('Oncology · Palliative & End-of-Life Care', 'Hope in palliative care should be supported by', '["Removing all hope with blunt statements", "Helping patients focus on achievable goals such as comfort, time with family and meaningful activities", "Avoiding all conversations", "Promising a cure"]'::jsonb, 1, '✔ Helping patients focus on achievable goals such as comfort, time with family and meaningful activities: Hope can change rather than disappear.

Why the other options are wrong:
✘ Promising a cure: Dishonest.
✘ Removing all hope with blunt statements: Harmful.
✘ Avoiding all conversations: Leaves the patient alone.'),
('Oncology · Palliative & End-of-Life Care', 'Restlessness in a dying patient may be caused by', '["Too much mouth care", "Only spiritual causes", "Normal sleep", "Pain, a full bladder, constipation, hypoxia, drugs or emotional distress"]'::jsonb, 3, '✔ Pain, a full bladder, constipation, hypoxia, drugs or emotional distress: Check reversible causes before sedation.

Why the other options are wrong:
✘ Only spiritual causes: Many physical causes.
✘ Too much mouth care: Not a cause.
✘ Normal sleep: Not restlessness.'),
('Oncology · Palliative & End-of-Life Care', 'Urinary retention in a dying patient may be relieved by', '["Fluid restriction only", "Ignoring it", "Catheterisation for comfort", "Laxatives only"]'::jsonb, 2, '✔ Catheterisation for comfort: A full bladder causes restlessness and pain.

Why the other options are wrong:
✘ Fluid restriction only: Does not relieve retention.
✘ Laxatives only: Not the treatment.
✘ Ignoring it: Causes distress.'),
('Oncology · Palliative & End-of-Life Care', 'Pressure area care in the last days of life focuses on', '["Bed rest on a hard surface", "Leaving the patient in one position for days", "Comfort — gentle repositioning, pressure-relieving mattress, and not disturbing the patient unnecessarily", "Two-hourly turning regardless of distress"]'::jsonb, 2, '✔ Comfort — gentle repositioning, pressure-relieving mattress, and not disturbing the patient unnecessarily: Balance turning with comfort.

Why the other options are wrong:
✘ Two-hourly turning regardless of distress: May cause unnecessary discomfort.
✘ Leaving the patient in one position for days: Causes pain and sores.
✘ Bed rest on a hard surface: Causes sores.'),
('Oncology · Palliative & End-of-Life Care', 'When a patient dies, the nurse should give the family', '["Time, privacy, practical information about next steps and bereavement support contacts", "No information", "The bill only", "Immediate instructions to leave the ward"]'::jsonb, 0, '✔ Time, privacy, practical information about next steps and bereavement support contacts: Respect religious and cultural customs.

Why the other options are wrong:
✘ Immediate instructions to leave the ward: Not compassionate.
✘ The bill only: Not appropriate first.
✘ No information: Leaves them unsupported.'),
('Oncology · Palliative & End-of-Life Care', 'A patient receiving palliative chemotherapy asks whether it will cure him. The nurse should', '["Refuse to answer", "Explain honestly that the aim is to control the cancer and symptoms and improve quality of life, not cure, and invite questions", "Tell him to ask the cleaner", "Promise a cure to keep him positive"]'::jsonb, 1, '✔ Explain honestly that the aim is to control the cancer and symptoms and improve quality of life, not cure, and invite questions: Clear goals support informed decisions.

Why the other options are wrong:
✘ Promise a cure to keep him positive: Dishonest.
✘ Refuse to answer: Not supportive.
✘ Tell him to ask the cleaner: Not appropriate.'),
('Oncology · Palliative & End-of-Life Care', 'Palliative care referral is appropriate', '["At any stage when there are complex symptoms or needs, not only at the end of life", "Only in the last 24 hours", "Never for young patients", "Only after death"]'::jsonb, 0, '✔ At any stage when there are complex symptoms or needs, not only at the end of life: Early palliative care improves quality of life.

Why the other options are wrong:
✘ Only in the last 24 hours: Too late.
✘ Only after death: Not correct.
✘ Never for young patients: All ages qualify.'),
('Oncology · Palliative & End-of-Life Care', 'The most common route for giving morphine at home when the patient can swallow is', '["Intrathecal", "Oral (liquid or tablets)", "Intramuscular", "IV infusion"]'::jsonb, 1, '✔ Oral (liquid or tablets): It is simple, effective and cheap.

Why the other options are wrong:
✘ IV infusion: Not needed for most.
✘ Intramuscular: Painful and unnecessary.
✘ Intrathecal: Specialist only.'),
('Oncology · Palliative & End-of-Life Care', 'A home care nurse finds unused morphine after a patient''s death. It should be', '["Sold", "Returned to the pharmacy or destroyed according to controlled drug procedures, and documented", "Kept for future patients", "Thrown into an open bin"]'::jsonb, 1, '✔ Returned to the pharmacy or destroyed according to controlled drug procedures, and documented: Prevents misuse.

Why the other options are wrong:
✘ Kept for future patients: Not allowed.
✘ Sold: Illegal.
✘ Thrown into an open bin: Unsafe.'),
('Oncology · Radiotherapy, Surgery & Other Treatments', 'A planning CT scan for radiotherapy is used to', '["Map the tumour and nearby organs so the beams can be shaped accurately", "Diagnose cancer for the first time", "Measure blood counts", "Deliver the full radiation dose"]'::jsonb, 0, '✔ Map the tumour and nearby organs so the beams can be shaped accurately: It is done in the treatment position.

Why the other options are wrong:
✘ Deliver the full radiation dose: Planning only.
✘ Diagnose cancer for the first time: Diagnosis comes before.
✘ Measure blood counts: Not its purpose.'),
('Oncology · Radiotherapy, Surgery & Other Treatments', 'Tattoo dots placed before radiotherapy are used to', '["Mark allergies", "Align the patient in the same position every day", "Show where to inject chemotherapy", "Decorate the skin"]'::jsonb, 1, '✔ Align the patient in the same position every day: They are tiny permanent marks.

Why the other options are wrong:
✘ Decorate the skin: Not their purpose.
✘ Show where to inject chemotherapy: Not their purpose.
✘ Mark allergies: Not their purpose.'),
('Oncology · Radiotherapy, Surgery & Other Treatments', 'Acute radiotherapy side effects usually appear', '["During treatment or within weeks, in rapidly dividing tissues such as skin, mouth and bowel", "Never", "Only before treatment starts", "Only 10 years later"]'::jsonb, 0, '✔ During treatment or within weeks, in rapidly dividing tissues such as skin, mouth and bowel: Late effects can appear months to years later.

Why the other options are wrong:
✘ Only 10 years later: Those are late effects.
✘ Never: They are common.
✘ Only before treatment starts: Not correct.'),
('Oncology · Radiotherapy, Surgery & Other Treatments', 'Late effects of pelvic radiotherapy may include', '["Hearing loss", "Hair loss on the scalp", "Bowel changes, bladder irritability, vaginal narrowing, infertility and lymphoedema", "Improved fertility"]'::jsonb, 2, '✔ Bowel changes, bladder irritability, vaginal narrowing, infertility and lymphoedema: Long-term follow-up and support are needed.

Why the other options are wrong:
✘ Hair loss on the scalp: Not from pelvic treatment.
✘ Hearing loss: Not typical.
✘ Improved fertility: The opposite.'),
('Oncology · Radiotherapy, Surgery & Other Treatments', 'Radiotherapy to the breast commonly causes', '["Skin redness, tiredness and breast swelling or firmness", "Severe diarrhoea always", "Hearing loss", "Total scalp hair loss"]'::jsonb, 0, '✔ Skin redness, tiredness and breast swelling or firmness: Skin care and support bras help.

Why the other options are wrong:
✘ Total scalp hair loss: Not from breast treatment.
✘ Severe diarrhoea always: Not typical.
✘ Hearing loss: Not typical.'),
('Oncology · Radiotherapy, Surgery & Other Treatments', 'A patient asks whether she can use deodorant during breast radiotherapy. Current advice is', '["Shave with a blade razor daily", "A gentle, non-metallic deodorant on unbroken skin is usually acceptable; stop if the skin breaks", "Use strong antiperspirant with metal salts on broken skin", "Scrub the armpit with alcohol"]'::jsonb, 1, '✔ A gentle, non-metallic deodorant on unbroken skin is usually acceptable; stop if the skin breaks: Follow local guidance.

Why the other options are wrong:
✘ Use strong antiperspirant with metal salts on broken skin: May irritate.
✘ Scrub the armpit with alcohol: Irritates skin.
✘ Shave with a blade razor daily: Use an electric razor if needed.'),
('Oncology · Radiotherapy, Surgery & Other Treatments', 'Radiation enteritis presents with', '["Skin cancer", "Constipation only", "Diarrhoea, cramping and urgency during abdominal or pelvic radiotherapy", "Hair loss"]'::jsonb, 2, '✔ Diarrhoea, cramping and urgency during abdominal or pelvic radiotherapy: Low-residue diet, fluids and loperamide help.

Why the other options are wrong:
✘ Constipation only: Usually diarrhoea.
✘ Hair loss: Not related.
✘ Skin cancer: Not the acute effect.'),
('Oncology · Radiotherapy, Surgery & Other Treatments', 'Radiotherapy may be used with curative intent in', '["Every advanced metastatic cancer", "Diabetes", "Malaria", "Early laryngeal cancer, cervical cancer and prostate cancer"]'::jsonb, 3, '✔ Early laryngeal cancer, cervical cancer and prostate cancer: Often combined with chemotherapy or hormones.

Why the other options are wrong:
✘ Every advanced metastatic cancer: Often palliative there.
✘ Malaria: Not a cancer.
✘ Diabetes: Not a cancer.'),
('Oncology · Radiotherapy, Surgery & Other Treatments', 'The role of the radiographer (radiation therapist) is to', '["Prepare chemotherapy", "Perform surgery", "Position the patient accurately and deliver the prescribed radiotherapy", "Prescribe the radiation dose"]'::jsonb, 2, '✔ Position the patient accurately and deliver the prescribed radiotherapy: They also monitor side effects daily.

Why the other options are wrong:
✘ Prescribe the radiation dose: That is the clinical oncologist.
✘ Perform surgery: Not correct.
✘ Prepare chemotherapy: Not correct.'),
('Oncology · Radiotherapy, Surgery & Other Treatments', 'Brachytherapy for prostate cancer may use', '["External chemotherapy patches", "Oral radiation tablets", "Permanent radioactive seeds implanted in the prostate", "Hot packs"]'::jsonb, 2, '✔ Permanent radioactive seeds implanted in the prostate: Patients avoid close prolonged contact with pregnant women and small children for a period.

Why the other options are wrong:
✘ External chemotherapy patches: Not correct.
✘ Oral radiation tablets: Not correct.
✘ Hot packs: Not correct.'),
('Oncology · Radiotherapy, Surgery & Other Treatments', 'A surgical oncology patient has a drain after axillary clearance. The nurse should', '["Clamp it permanently", "Remove it on the first day always", "Monitor drainage volume and colour, keep the system secure and teach drain care if discharged with it", "Lift the bottle above the wound"]'::jsonb, 2, '✔ Monitor drainage volume and colour, keep the system secure and teach drain care if discharged with it: Drains are removed when output falls.

Why the other options are wrong:
✘ Remove it on the first day always: Depends on output.
✘ Clamp it permanently: Causes seroma.
✘ Lift the bottle above the wound: Causes backflow.'),
('Oncology · Radiotherapy, Surgery & Other Treatments', 'Before cancer surgery, nutritional optimisation is important because', '["It makes surgery longer", "It has no effect", "Malnourished patients have more wound infections, poor healing and longer stays", "It prevents the need for anaesthesia"]'::jsonb, 2, '✔ Malnourished patients have more wound infections, poor healing and longer stays: Supplements before surgery help.

Why the other options are wrong:
✘ It makes surgery longer: Not correct.
✘ It has no effect: It improves outcomes.
✘ It prevents the need for anaesthesia: Not correct.'),
('Oncology · Chemotherapy & Safe Handling', 'The "five rights" plus additional checks for chemotherapy include', '["Only the right bed number", "Only the right patient", "Right patient, drug, dose, route and time, plus right regimen day, cycle, blood results and consent", "Only the right colour bag"]'::jsonb, 2, '✔ Right patient, drug, dose, route and time, plus right regimen day, cycle, blood results and consent: Chemotherapy needs extra checks.

Why the other options are wrong:
✘ Only the right patient: Not enough.
✘ Only the right colour bag: Not enough.
✘ Only the right bed number: Not a safe identifier.'),
('Oncology · Chemotherapy & Safe Handling', 'Why should chemotherapy NOT be checked using the bed number?', '["It is faster", "Bed numbers are always correct", "Patients move beds; identity must be confirmed using name, date of birth and hospital number from the patient and ID band", "Bed numbers are secret"]'::jsonb, 2, '✔ Patients move beds; identity must be confirmed using name, date of birth and hospital number from the patient and ID band: Wrong-patient errors are a serious risk.

Why the other options are wrong:
✘ Bed numbers are always correct: They change.
✘ It is faster: Speed is not safer.
✘ Bed numbers are secret: Not the reason.'),
('Oncology · Chemotherapy & Safe Handling', 'A chemotherapy prescription is unclear. The nurse should', '["Not give the drug and clarify with the prescriber", "Give half until clarified", "Guess the intended dose", "Ask the patient what he had last time and give that"]'::jsonb, 0, '✔ Not give the drug and clarify with the prescriber: Never guess with cytotoxics.

Why the other options are wrong:
✘ Guess the intended dose: Dangerous.
✘ Ask the patient what he had last time and give that: Unsafe.
✘ Give half until clarified: Unsafe.'),
('Oncology · Chemotherapy & Safe Handling', 'Which observation is MOST important during the first 15 minutes of a taxane infusion?', '["Hair loss", "Signs of hypersensitivity such as flushing, chest tightness, wheeze and hypotension", "Neuropathy", "Weight change"]'::jsonb, 1, '✔ Signs of hypersensitivity such as flushing, chest tightness, wheeze and hypotension: Most taxane reactions occur early.

Why the other options are wrong:
✘ Hair loss: Occurs later.
✘ Neuropathy: Occurs later.
✘ Weight change: Not relevant then.'),
('Oncology · Chemotherapy & Safe Handling', 'Gloves used during chemotherapy administration should be', '["Worn for the whole shift", "Reused for the next patient", "Washed and reused", "Changed immediately if torn, punctured or contaminated, and about every 30 minutes"]'::jsonb, 3, '✔ Changed immediately if torn, punctured or contaminated, and about every 30 minutes: Permeability increases with time.

Why the other options are wrong:
✘ Reused for the next patient: Never.
✘ Washed and reused: Never.
✘ Worn for the whole shift: Too long.'),
('Oncology · Chemotherapy & Safe Handling', 'A cytotoxic waste bag is three-quarters full. The nurse should', '["Leave it open overnight", "Press the waste down to fit more", "Empty it into a general bin", "Seal it, label it and replace it"]'::jsonb, 3, '✔ Seal it, label it and replace it: Overfilling increases leaks and injury.

Why the other options are wrong:
✘ Press the waste down to fit more: Risk of exposure and sharps injury.
✘ Empty it into a general bin: Unsafe.
✘ Leave it open overnight: Unsafe.'),
('Oncology · Chemotherapy & Safe Handling', 'A patient''s family member wants to help connect the home chemotherapy pump. The nurse should', '["Ignore the request", "Let them do it without training", "Give them the drug to keep at home", "Explain that only trained staff (or specifically trained patients) connect and disconnect pumps, and teach what to do if it leaks"]'::jsonb, 3, '✔ Explain that only trained staff (or specifically trained patients) connect and disconnect pumps, and teach what to do if it leaks: Safety for the family.

Why the other options are wrong:
✘ Let them do it without training: Unsafe.
✘ Give them the drug to keep at home: Unsafe.
✘ Ignore the request: Explain why instead.'),
('Oncology · Chemotherapy & Safe Handling', 'An oral chemotherapy tablet is found on the floor at home. The carer should', '["Wear gloves to pick it up, place it in a sealed bag and return it to the pharmacy", "Give it to the patient anyway", "Throw it in the toilet", "Leave it for the children"]'::jsonb, 0, '✔ Wear gloves to pick it up, place it in a sealed bag and return it to the pharmacy: Wash hands afterwards.

Why the other options are wrong:
✘ Give it to the patient anyway: Contaminated and unsafe.
✘ Throw it in the toilet: Not recommended.
✘ Leave it for the children: Dangerous.'),
('Oncology · Chemotherapy & Safe Handling', 'Nurses who handle cytotoxics should report', '["Only their holidays", "Nothing", "Pregnancy plans, pregnancy or breastfeeding so that duties can be changed", "Their favourite foods"]'::jsonb, 2, '✔ Pregnancy plans, pregnancy or breastfeeding so that duties can be changed: Protects their reproductive health.

Why the other options are wrong:
✘ Only their holidays: Not the safety issue.
✘ Their favourite foods: Not relevant.
✘ Nothing: Reporting protects them.'),
('Oncology · Oncologic Emergencies', 'A patient presents with stridor and a large thyroid cancer compressing the trachea. The nurse should', '["Send the patient for routine scan without escort", "Give a sedative", "Sit the patient up, give oxygen, call for urgent senior help and prepare airway equipment", "Lay the patient flat for examination"]'::jsonb, 2, '✔ Sit the patient up, give oxygen, call for urgent senior help and prepare airway equipment: Airway obstruction is life-threatening.

Why the other options are wrong:
✘ Lay the patient flat for examination: Worsens obstruction.
✘ Give a sedative: May stop breathing.
✘ Send the patient for routine scan without escort: Unsafe.'),
('Oncology · Oncologic Emergencies', 'Hyperleukocytosis (very high white count) in leukaemia is treated with', '["Fluid restriction", "No treatment", "Hydration, cytoreduction (hydroxyurea or chemotherapy), TLS prevention and sometimes leukapheresis", "Immediate red cell transfusion"]'::jsonb, 2, '✔ Hydration, cytoreduction (hydroxyurea or chemotherapy), TLS prevention and sometimes leukapheresis: Avoid red cell transfusion until counts fall.

Why the other options are wrong:
✘ Immediate red cell transfusion: Increases viscosity.
✘ Fluid restriction: Worsens viscosity and TLS.
✘ No treatment: It is an emergency.'),
('Oncology · Oncologic Emergencies', 'A patient after a lumpectomy has a rapidly enlarging, tense, painful breast and falling BP. This suggests', '["Normal swelling", "Allergy to dressing", "Post-operative haemorrhage (haematoma)", "Lymphoedema of the arm"]'::jsonb, 2, '✔ Post-operative haemorrhage (haematoma): Apply pressure, monitor vital signs and call the surgeon urgently.

Why the other options are wrong:
✘ Normal swelling: Not with falling BP.
✘ Lymphoedema of the arm: Different.
✘ Allergy to dressing: Not typical.'),
('Oncology · Oncologic Emergencies', 'Disseminated intravascular coagulation (DIC) in cancer presents with', '["Hair loss only", "High platelets only", "Normal clotting tests", "Bleeding from multiple sites and clotting at the same time, with low platelets and fibrinogen"]'::jsonb, 3, '✔ Bleeding from multiple sites and clotting at the same time, with low platelets and fibrinogen: Treat the cause and replace blood products.

Why the other options are wrong:
✘ High platelets only: Not typical.
✘ Normal clotting tests: Abnormal in DIC.
✘ Hair loss only: Not typical.'),
('Oncology · Oncologic Emergencies', 'A patient on immunotherapy becomes extremely tired with low BP and low sodium. The nurse suspects', '["Dehydration from heat only", "Allergy to food", "Normal tiredness only", "Adrenal insufficiency (immune-related endocrine toxicity)"]'::jsonb, 3, '✔ Adrenal insufficiency (immune-related endocrine toxicity): Report urgently; steroids may be needed.

Why the other options are wrong:
✘ Normal tiredness only: May be life-threatening.
✘ Dehydration from heat only: Must exclude endocrine causes.
✘ Allergy to food: Not likely.'),
('Oncology · Prevention, Screening & Diagnosis', 'A woman who tests HPV-positive on cervical screening should', '["Be told she has cervical cancer", "Ignore the result", "Have a hysterectomy immediately", "Have further assessment (e.g. VIA or colposcopy) and treatment of any pre-cancer as per the programme"]'::jsonb, 3, '✔ Have further assessment (e.g. VIA or colposcopy) and treatment of any pre-cancer as per the programme: A positive HPV test is not a cancer diagnosis.

Why the other options are wrong:
✘ Be told she has cervical cancer: Not correct.
✘ Ignore the result: Follow-up is needed.
✘ Have a hysterectomy immediately: Not indicated.'),
('Oncology · Prevention, Screening & Diagnosis', 'Thermal ablation for cervical pre-cancer works by', '["Destroying abnormal cells with heat at about 100 °C applied to the cervix", "Removing the uterus", "Freezing the cervix", "Giving chemotherapy"]'::jsonb, 0, '✔ Destroying abnormal cells with heat at about 100 °C applied to the cervix: It is quick, portable and suitable for screen-and-treat.

Why the other options are wrong:
✘ Freezing the cervix: That is cryotherapy.
✘ Removing the uterus: That is hysterectomy.
✘ Giving chemotherapy: Not correct.'),
('Oncology · Prevention, Screening & Diagnosis', 'LEEP (LLETZ) is used to', '["Remove an area of abnormal cervical tissue with a heated wire loop, giving a specimen for histology", "Treat breast lumps", "Collect bone marrow", "Screen for prostate cancer"]'::jsonb, 0, '✔ Remove an area of abnormal cervical tissue with a heated wire loop, giving a specimen for histology: Used for larger or uncertain lesions.

Why the other options are wrong:
✘ Treat breast lumps: Not correct.
✘ Screen for prostate cancer: Not correct.
✘ Collect bone marrow: Not correct.'),
('Oncology · Prevention, Screening & Diagnosis', 'Signs that a breast lump is more likely to be malignant include', '["Hard, irregular, fixed, painless and growing, with skin or nipple changes", "Disappearing after a period", "Painful and cyclical in both breasts", "Soft, smooth, mobile and changing with periods"]'::jsonb, 0, '✔ Hard, irregular, fixed, painless and growing, with skin or nipple changes: All lumps still need triple assessment.

Why the other options are wrong:
✘ Soft, smooth, mobile and changing with periods: More likely benign.
✘ Painful and cyclical in both breasts: Usually benign.
✘ Disappearing after a period: Usually benign.'),
('Oncology · Prevention, Screening & Diagnosis', 'A mammogram finding described as "microcalcifications" may indicate', '["Lung cancer", "Healthy bones only", "Early breast cancer such as ductal carcinoma in situ", "Infection always"]'::jsonb, 2, '✔ Early breast cancer such as ductal carcinoma in situ: A biopsy is usually needed.

Why the other options are wrong:
✘ Healthy bones only: Not correct.
✘ Infection always: Not correct.
✘ Lung cancer: Not correct.'),
('Oncology · Prevention, Screening & Diagnosis', 'CT-guided biopsy is used for', '["Giving chemotherapy", "Taking blood pressure", "Sampling deep lesions such as lung or liver masses that cannot be felt", "Treating infection"]'::jsonb, 2, '✔ Sampling deep lesions such as lung or liver masses that cannot be felt: Check clotting and observe for bleeding or pneumothorax afterwards.

Why the other options are wrong:
✘ Treating infection: Not correct.
✘ Taking blood pressure: Not correct.
✘ Giving chemotherapy: Not correct.'),
('Oncology · Prevention, Screening & Diagnosis', 'After a lung biopsy, the nurse should watch for', '["Hypoglycaemia only", "Constipation", "Hair loss", "Pneumothorax — sudden breathlessness, chest pain and falling SpO₂"]'::jsonb, 3, '✔ Pneumothorax — sudden breathlessness, chest pain and falling SpO₂: A chest X-ray is usually done afterwards.

Why the other options are wrong:
✘ Hair loss: Not related.
✘ Hypoglycaemia only: Not the main risk.
✘ Constipation: Not the main risk.'),
('Oncology · Prevention, Screening & Diagnosis', 'Endoscopic ultrasound (EUS) is particularly useful for', '["Measuring vision", "Screening for cervical cancer", "Staging oesophageal, gastric and pancreatic cancers and taking biopsies", "Checking blood groups"]'::jsonb, 2, '✔ Staging oesophageal, gastric and pancreatic cancers and taking biopsies: It shows the depth of tumour invasion.

Why the other options are wrong:
✘ Screening for cervical cancer: Not correct.
✘ Measuring vision: Not correct.
✘ Checking blood groups: Not correct.'),
('Oncology · Prevention, Screening & Diagnosis', 'Screening programmes must be', '["Linked to timely diagnosis and treatment services for those who test positive", "Done only once in a lifetime for all cancers", "Kept secret from the public", "For people with symptoms only"]'::jsonb, 0, '✔ Linked to timely diagnosis and treatment services for those who test positive: Screening without treatment does not save lives.

Why the other options are wrong:
✘ Done only once in a lifetime for all cancers: Not correct.
✘ For people with symptoms only: Not correct.
✘ Kept secret from the public: Not correct.'),
('Oncology · Prevention, Screening & Diagnosis', 'Teaching testicular self-examination is best done for', '["Men over 80 only", "Women", "Adolescent boys and young men", "Infants only"]'::jsonb, 2, '✔ Adolescent boys and young men: This is the age group most affected by testicular cancer.

Why the other options are wrong:
✘ Men over 80 only: Not the main group.
✘ Women: Not applicable.
✘ Infants only: Not applicable.'),
('Oncology · Common Cancers', 'Cancer of the larynx above the vocal cords may present with', '["Breast lump", "Sore throat, pain referred to the ear and difficulty swallowing", "Leg swelling", "Haematuria"]'::jsonb, 1, '✔ Sore throat, pain referred to the ear and difficulty swallowing: Glottic tumours cause early hoarseness.

Why the other options are wrong:
✘ Haematuria: Not typical.
✘ Leg swelling: Not typical.
✘ Breast lump: Not related.'),
('Oncology · Common Cancers', 'Adenocarcinoma of the lower oesophagus is linked with', '["Long-standing acid reflux, Barrett''s oesophagus and obesity", "Malaria", "HPV of the cervix", "Albinism"]'::jsonb, 0, '✔ Long-standing acid reflux, Barrett''s oesophagus and obesity: Squamous cell type is linked with smoking, alcohol and hot drinks.

Why the other options are wrong:
✘ HPV of the cervix: Not correct.
✘ Albinism: Not correct.
✘ Malaria: Not correct.'),
('Oncology · Common Cancers', 'A patient with pancreatic cancer develops new-onset diabetes. This occurs because', '["Diabetes causes pancreatic cancer in all patients", "It is unrelated", "Chemotherapy always causes diabetes", "The tumour damages insulin-producing islet cells"]'::jsonb, 3, '✔ The tumour damages insulin-producing islet cells: Monitor blood glucose.

Why the other options are wrong:
✘ Chemotherapy always causes diabetes: Not correct.
✘ Diabetes causes pancreatic cancer in all patients: Not correct.
✘ It is unrelated: It can be a presenting sign.'),
('Oncology · Common Cancers', 'Carcinoid tumours may cause flushing, diarrhoea and wheeze because', '["They are allergic reactions to food", "They are infections", "They secrete serotonin and other substances", "They cause hair loss"]'::jsonb, 2, '✔ They secrete serotonin and other substances: Octreotide controls symptoms.

Why the other options are wrong:
✘ They are infections: Not correct.
✘ They are allergic reactions to food: Not correct.
✘ They cause hair loss: Not correct.'),
('Oncology · Common Cancers', 'The commonest presenting sign of bladder cancer in Nigeria in a farmer from an endemic area may be', '["Leukocoria", "Breast lump", "Jaw swelling", "Haematuria with a history of urinary schistosomiasis"]'::jsonb, 3, '✔ Haematuria with a history of urinary schistosomiasis: Squamous cell carcinoma is linked with chronic infection.

Why the other options are wrong:
✘ Breast lump: Not related.
✘ Leukocoria: Not related.
✘ Jaw swelling: Not related.'),
('Oncology · Common Cancers', 'Lymphoedema of the leg after groin node dissection is managed with', '["Skin care, elevation, exercise, compression stockings and prompt treatment of cellulitis", "Long periods of standing still", "Tight bandages applied by the patient without advice", "Ignoring skin cuts"]'::jsonb, 0, '✔ Skin care, elevation, exercise, compression stockings and prompt treatment of cellulitis: Avoid injuries to the limb.

Why the other options are wrong:
✘ Tight bandages applied by the patient without advice: May harm circulation.
✘ Ignoring skin cuts: Risk of cellulitis.
✘ Long periods of standing still: Worsens swelling.'),
('Oncology · Common Cancers', 'Kidney cancer may cause polycythaemia because', '["Patients drink less water", "The tumour can produce erythropoietin", "It causes bleeding", "It is an infection"]'::jsonb, 1, '✔ The tumour can produce erythropoietin: This is a paraneoplastic effect.

Why the other options are wrong:
✘ It causes bleeding: Bleeding lowers Hb.
✘ Patients drink less water: Not the mechanism.
✘ It is an infection: Not correct.'),
('Oncology · Common Cancers', 'Paget''s disease of the breast is', '["Normal breastfeeding change", "An eczema-like change of the nipple and areola associated with underlying breast cancer", "A benign cyst", "A bone disease only"]'::jsonb, 1, '✔ An eczema-like change of the nipple and areola associated with underlying breast cancer: Biopsy any non-healing nipple rash.

Why the other options are wrong:
✘ A bone disease only: Different Paget''s disease.
✘ Normal breastfeeding change: Not correct.
✘ A benign cyst: Not correct.'),
('Oncology · Common Cancers', 'A child with Burkitt lymphoma of the abdomen is at particular risk of', '["Tumour lysis syndrome when treatment starts", "Hair growth", "Cataract", "Hypothermia only"]'::jsonb, 0, '✔ Tumour lysis syndrome when treatment starts: Hydration, allopurinol or rasburicase and frequent blood tests are essential.

Why the other options are wrong:
✘ Hair growth: Not related.
✘ Hypothermia only: Not the main risk.
✘ Cataract: Not the main risk.'),
('Oncology · Side Effects & Symptom Management', 'The grading of chemotherapy-induced diarrhoea depends on', '["Colour of stools only", "Time of day only", "Number of stools above the patient''s baseline per day and effect on daily life", "Patient''s age only"]'::jsonb, 2, '✔ Number of stools above the patient''s baseline per day and effect on daily life: Grade 3 or more often needs admission.

Why the other options are wrong:
✘ Colour of stools only: Not the grading method.
✘ Patient''s age only: Not the grading method.
✘ Time of day only: Not the grading method.'),
('Oncology · Side Effects & Symptom Management', 'A patient with grade 3 diarrhoea after chemotherapy also has a fever. The nurse should', '["Give loperamide and send home", "Restrict fluids", "Advise high-fibre food only", "Treat as possible neutropenic sepsis and dehydration — urgent assessment, fluids, cultures and antibiotics"]'::jsonb, 3, '✔ Treat as possible neutropenic sepsis and dehydration — urgent assessment, fluids, cultures and antibiotics: Do not give loperamide until infection is considered.

Why the other options are wrong:
✘ Give loperamide and send home: Unsafe.
✘ Restrict fluids: Worsens dehydration.
✘ Advise high-fibre food only: Not appropriate.'),
('Oncology · Side Effects & Symptom Management', 'Skin care for a patient with an EGFR-inhibitor rash includes', '["Gentle cleansing, moisturisers, sun protection and prescribed antibiotics or creams for severe rash", "Strong acne creams that dry the skin", "Scratching to relieve it", "Sunbathing"]'::jsonb, 0, '✔ Gentle cleansing, moisturisers, sun protection and prescribed antibiotics or creams for severe rash: Avoid acne treatments that dry the skin.

Why the other options are wrong:
✘ Strong acne creams that dry the skin: Worsen it.
✘ Sunbathing: Worsens it.
✘ Scratching to relieve it: Causes infection.'),
('Oncology · Side Effects & Symptom Management', 'A patient''s platelets are 30 × 10⁹/L and she has heavy menstrual bleeding during chemotherapy. The nurse should', '["Report it; hormonal suppression of menses and platelet support may be needed", "Encourage vigorous exercise", "Ignore it as normal periods", "Give aspirin for cramps"]'::jsonb, 0, '✔ Report it; hormonal suppression of menses and platelet support may be needed: Count pads to estimate loss.

Why the other options are wrong:
✘ Ignore it as normal periods: Risk of significant blood loss.
✘ Give aspirin for cramps: Increases bleeding.
✘ Encourage vigorous exercise: Not helpful.'),
('Oncology · Side Effects & Symptom Management', 'The term "chemo-induced amenorrhoea" means', '["Heavier periods", "Periods stop during or after chemotherapy because of ovarian damage", "Normal puberty", "Pregnancy"]'::jsonb, 1, '✔ Periods stop during or after chemotherapy because of ovarian damage: It may be temporary or permanent.

Why the other options are wrong:
✘ Heavier periods: Not correct.
✘ Pregnancy: Not correct.
✘ Normal puberty: Not correct.'),
('Oncology · Side Effects & Symptom Management', 'Teaching for a patient with low haemoglobin includes', '["Rising slowly from bed, pacing activities, reporting breathlessness or chest pain and eating iron-rich foods", "Avoiding all food", "Running long distances", "Ignoring dizziness"]'::jsonb, 0, '✔ Rising slowly from bed, pacing activities, reporting breathlessness or chest pain and eating iron-rich foods: Transfusion may be needed.

Why the other options are wrong:
✘ Running long distances: Not advised.
✘ Ignoring dizziness: Risk of falls.
✘ Avoiding all food: Worsens nutrition.'),
('Oncology · Side Effects & Symptom Management', 'Steroid-induced psychosis or mood change should be', '["Reported promptly so the dose can be reviewed and treatment given", "Ignored as the patient''s personality", "Hidden from the family", "Treated by doubling the steroid dose"]'::jsonb, 0, '✔ Reported promptly so the dose can be reviewed and treatment given: Explain possible mood effects before starting.

Why the other options are wrong:
✘ Ignored as the patient''s personality: May be dangerous.
✘ Treated by doubling the steroid dose: Worsens it.
✘ Hidden from the family: Families should be informed with consent.'),
('Oncology · Psychosocial Care, Ethics & Research', 'The nurse''s role in obtaining informed consent for chemotherapy is to', '["Persuade the patient to agree", "Check the patient understands the information, answer questions within her knowledge and alert the doctor if understanding is lacking", "Ignore the consent process", "Sign the form on behalf of the patient"]'::jsonb, 1, '✔ Check the patient understands the information, answer questions within her knowledge and alert the doctor if understanding is lacking: The prescriber is responsible for obtaining consent.

Why the other options are wrong:
✘ Sign the form on behalf of the patient: Not allowed.
✘ Persuade the patient to agree: Coercion.
✘ Ignore the consent process: Not appropriate.'),
('Oncology · Psychosocial Care, Ethics & Research', 'A competent adult patient chooses traditional medicine instead of surgery after full information. The nurse should', '["Force the surgery", "Discharge him rudely", "Respect the decision, keep the door open for future treatment and offer symptom support", "Threaten the family"]'::jsonb, 2, '✔ Respect the decision, keep the door open for future treatment and offer symptom support: Autonomy includes the right to refuse.

Why the other options are wrong:
✘ Force the surgery: Assault.
✘ Discharge him rudely: Not professional.
✘ Threaten the family: Unethical.'),
('Oncology · Psychosocial Care, Ethics & Research', 'An example of a vulnerable research participant in oncology is', '["A doctor reading papers", "A child, or an adult who lacks capacity to consent", "A healthy adult nurse volunteer", "A retired professor with capacity"]'::jsonb, 1, '✔ A child, or an adult who lacks capacity to consent: Extra protections and proxy consent rules apply.

Why the other options are wrong:
✘ A healthy adult nurse volunteer: Not usually vulnerable.
✘ A retired professor with capacity: Not inherently vulnerable.
✘ A doctor reading papers: Not a participant.'),
('Oncology · Psychosocial Care, Ethics & Research', 'Coping strategies that help patients during cancer treatment include', '["Hiding all feelings from everyone", "Stopping all treatment out of fear", "Seeking information, problem-solving, social support, faith and relaxation", "Heavy alcohol use"]'::jsonb, 2, '✔ Seeking information, problem-solving, social support, faith and relaxation: Avoidance alone often increases distress later.

Why the other options are wrong:
✘ Hiding all feelings from everyone: Often unhelpful.
✘ Heavy alcohol use: Harmful.
✘ Stopping all treatment out of fear: Harmful without support.'),
('Oncology · Psychosocial Care, Ethics & Research', 'Breaking bad news over the phone should', '["Be done by text message", "Be done while the person is driving", "Be avoided where possible; if unavoidable, ensure the person is in a safe, private place with support", "Be done to a neighbour first"]'::jsonb, 2, '✔ Be avoided where possible; if unavoidable, ensure the person is in a safe, private place with support: Face-to-face is preferred.

Why the other options are wrong:
✘ Be done while the person is driving: Unsafe.
✘ Be done by text message: Inappropriate.
✘ Be done to a neighbour first: Breach of confidentiality.'),
('Oncology · Psychosocial Care, Ethics & Research', 'Nurses can support cancer research by', '["Sharing patient names publicly", "Altering data to show better results", "Recruiting patients ethically, collecting accurate data, reporting side effects and using evidence in practice", "Ignoring protocols"]'::jsonb, 2, '✔ Recruiting patients ethically, collecting accurate data, reporting side effects and using evidence in practice: Nurses can also lead their own studies.

Why the other options are wrong:
✘ Altering data to show better results: Research misconduct.
✘ Sharing patient names publicly: Breach.
✘ Ignoring protocols: Unsafe.'),
('Oncology · Nursing Process, Management & Infection Control', 'Which statement is a correctly written goal?', '["\"Pain\"", "\"Patient will be pain-free forever\"", "\"Give morphine\"", "\"Patient will rate pain as 3/10 or less within 24 hours of starting regular analgesia\""]'::jsonb, 3, '✔ "Patient will rate pain as 3/10 or less within 24 hours of starting regular analgesia": It is specific, measurable and time-bound.

Why the other options are wrong:
✘ "Patient will be pain-free forever": Not realistic.
✘ "Give morphine": An intervention.
✘ "Pain": A problem, not a goal.'),
('Oncology · Nursing Process, Management & Infection Control', 'A chemotherapy unit''s triage line receives a call: a patient has a temperature of 38.2 °C, 8 days after chemotherapy. The correct advice is', '["Take leftover antibiotics at home", "Come to hospital immediately for assessment — this is a possible emergency", "Take paracetamol and call back tomorrow", "Wait until the next clinic appointment"]'::jsonb, 1, '✔ Come to hospital immediately for assessment — this is a possible emergency: Do not advise paracetamol and waiting.

Why the other options are wrong:
✘ Take paracetamol and call back tomorrow: Dangerous delay.
✘ Wait until the next clinic appointment: Dangerous.
✘ Take leftover antibiotics at home: Unsafe.'),
('Oncology · Nursing Process, Management & Infection Control', 'Hand hygiene should be performed', '["Only after lunch", "Only at the start of the shift", "Before touching a patient, before clean/aseptic procedures, after body fluid exposure, after touching a patient and after touching patient surroundings", "Only when hands look dirty"]'::jsonb, 2, '✔ Before touching a patient, before clean/aseptic procedures, after body fluid exposure, after touching a patient and after touching patient surroundings: These are the WHO 5 moments.

Why the other options are wrong:
✘ Only at the start of the shift: Not enough.
✘ Only when hands look dirty: Not enough.
✘ Only after lunch: Not enough.'),
('Oncology · Nursing Process, Management & Infection Control', 'Linen from a patient receiving chemotherapy within 48 hours should be', '["Left on the floor", "Handled with gloves and placed in a bag for contaminated linen per policy", "Mixed with clean linen", "Shaken out on the ward"]'::jsonb, 1, '✔ Handled with gloves and placed in a bag for contaminated linen per policy: Body fluids may contain drug.

Why the other options are wrong:
✘ Shaken out on the ward: Spreads contamination.
✘ Mixed with clean linen: Contaminates clean linen.
✘ Left on the floor: Unsafe.'),
('Oncology · Nursing Process, Management & Infection Control', 'A ward manager notices increasing central line infections. The best first step is to', '["Ignore the trend", "Blame one nurse", "Stop using central lines entirely", "Audit line care practice against the bundle and provide training and feedback"]'::jsonb, 3, '✔ Audit line care practice against the bundle and provide training and feedback: Data-driven improvement reduces infections.

Why the other options are wrong:
✘ Blame one nurse: Not effective.
✘ Stop using central lines entirely: Not practical.
✘ Ignore the trend: Unsafe.'),
('Oncology · Pharmacology & Calculations', 'A patient''s usual weight was 55 kg; she now weighs 45 kg. What is the percentage weight loss?', '["81.8 %", "22.2 %", "18.2 %", "10 %"]'::jsonb, 2, '✔ 18.2 %: Weight loss % = (usual − current) ÷ usual × 100 = 10 ÷ 55 × 100 = 18.2 % — clinically significant (more than 5% in 3–6 months suggests malnutrition risk).

Why the other options are wrong:
✘ 22.2 %: Divides by the current weight instead of the usual weight.
✘ 10 %: Gives kilograms, not a percentage.
✘ 81.8 %: That is the percentage of weight remaining.'),
('Oncology · Pharmacology & Calculations', 'A patient''s usual weight was 64 kg; she now weighs 52 kg. What is the percentage weight loss?', '["12 %", "23.1 %", "18.8 %", "81.2 %"]'::jsonb, 2, '✔ 18.8 %: Weight loss % = (usual − current) ÷ usual × 100 = 12 ÷ 64 × 100 = 18.8 % — clinically significant (more than 5% in 3–6 months suggests malnutrition risk).

Why the other options are wrong:
✘ 23.1 %: Divides by the current weight instead of the usual weight.
✘ 12 %: Gives kilograms, not a percentage.
✘ 81.2 %: That is the percentage of weight remaining.'),
('Oncology · Pharmacology & Calculations', 'A patient''s usual weight was 85 kg; she now weighs 75 kg. What is the percentage weight loss?', '["11.8 %", "13.3 %", "10 %", "88.2 %"]'::jsonb, 0, '✔ 11.8 %: Weight loss % = (usual − current) ÷ usual × 100 = 10 ÷ 85 × 100 = 11.8 % — clinically significant (more than 5% in 3–6 months suggests malnutrition risk).

Why the other options are wrong:
✘ 13.3 %: Divides by the current weight instead of the usual weight.
✘ 10 %: Gives kilograms, not a percentage.
✘ 88.2 %: That is the percentage of weight remaining.'),
('Oncology · Pharmacology & Calculations', 'A patient''s usual weight was 80 kg; she now weighs 75 kg. What is the percentage weight loss?', '["5 %", "6.7 %", "6.2 %", "93.8 %"]'::jsonb, 2, '✔ 6.2 %: Weight loss % = (usual − current) ÷ usual × 100 = 5 ÷ 80 × 100 = 6.2 % — clinically significant (more than 5% in 3–6 months suggests malnutrition risk).

Why the other options are wrong:
✘ 6.7 %: Divides by the current weight instead of the usual weight.
✘ 5 %: Gives kilograms, not a percentage.
✘ 93.8 %: That is the percentage of weight remaining.'),
('Oncology · Pharmacology & Calculations', 'A patient''s usual weight was 90 kg; she now weighs 83 kg. What is the percentage weight loss?', '["92.2 %", "8.4 %", "7 %", "7.8 %"]'::jsonb, 3, '✔ 7.8 %: Weight loss % = (usual − current) ÷ usual × 100 = 7 ÷ 90 × 100 = 7.8 % — clinically significant (more than 5% in 3–6 months suggests malnutrition risk).

Why the other options are wrong:
✘ 8.4 %: Divides by the current weight instead of the usual weight.
✘ 7 %: Gives kilograms, not a percentage.
✘ 92.2 %: That is the percentage of weight remaining.'),
('Oncology · Pharmacology & Calculations', 'A patient''s usual weight was 50 kg; she now weighs 47 kg. What is the percentage weight loss?', '["6.4 %", "94 %", "3 %", "6 %"]'::jsonb, 3, '✔ 6 %: Weight loss % = (usual − current) ÷ usual × 100 = 3 ÷ 50 × 100 = 6 % — clinically significant (more than 5% in 3–6 months suggests malnutrition risk).

Why the other options are wrong:
✘ 6.4 %: Divides by the current weight instead of the usual weight.
✘ 3 %: Gives kilograms, not a percentage.
✘ 94 %: That is the percentage of weight remaining.'),
('Oncology · Pharmacology & Calculations', 'A patient''s usual weight was 80 kg; she now weighs 68 kg. What is the percentage weight loss?', '["85 %", "17.6 %", "12 %", "15 %"]'::jsonb, 3, '✔ 15 %: Weight loss % = (usual − current) ÷ usual × 100 = 12 ÷ 80 × 100 = 15 % — clinically significant (more than 5% in 3–6 months suggests malnutrition risk).

Why the other options are wrong:
✘ 17.6 %: Divides by the current weight instead of the usual weight.
✘ 12 %: Gives kilograms, not a percentage.
✘ 85 %: That is the percentage of weight remaining.'),
('Oncology · Pharmacology & Calculations', 'A patient''s usual weight was 70 kg; she now weighs 61 kg. What is the percentage weight loss?', '["14.8 %", "12.9 %", "9 %", "87.1 %"]'::jsonb, 1, '✔ 12.9 %: Weight loss % = (usual − current) ÷ usual × 100 = 9 ÷ 70 × 100 = 12.9 % — clinically significant (more than 5% in 3–6 months suggests malnutrition risk).

Why the other options are wrong:
✘ 14.8 %: Divides by the current weight instead of the usual weight.
✘ 9 %: Gives kilograms, not a percentage.
✘ 87.1 %: That is the percentage of weight remaining.'),
('Oncology · Pharmacology & Calculations', 'A patient''s usual weight was 72 kg; she now weighs 69 kg. What is the percentage weight loss?', '["4.2 %", "3 %", "95.8 %", "4.3 %"]'::jsonb, 0, '✔ 4.2 %: Weight loss % = (usual − current) ÷ usual × 100 = 3 ÷ 72 × 100 = 4.2 % — below the usual 5% threshold, but should still be monitored.

Why the other options are wrong:
✘ 4.3 %: Divides by the current weight instead of the usual weight.
✘ 3 %: Gives kilograms, not a percentage.
✘ 95.8 %: That is the percentage of weight remaining.'),
('Oncology · Pharmacology & Calculations', 'A patient''s usual weight was 75 kg; she now weighs 66 kg. What is the percentage weight loss?', '["12 %", "88 %", "9 %", "13.6 %"]'::jsonb, 0, '✔ 12 %: Weight loss % = (usual − current) ÷ usual × 100 = 9 ÷ 75 × 100 = 12 % — clinically significant (more than 5% in 3–6 months suggests malnutrition risk).

Why the other options are wrong:
✘ 13.6 %: Divides by the current weight instead of the usual weight.
✘ 9 %: Gives kilograms, not a percentage.
✘ 88 %: That is the percentage of weight remaining.'),
('Oncology · Pharmacology & Calculations', 'A patient''s usual weight was 60 kg; she now weighs 52 kg. What is the percentage weight loss?', '["15.4 %", "86.7 %", "13.3 %", "8 %"]'::jsonb, 2, '✔ 13.3 %: Weight loss % = (usual − current) ÷ usual × 100 = 8 ÷ 60 × 100 = 13.3 % — clinically significant (more than 5% in 3–6 months suggests malnutrition risk).

Why the other options are wrong:
✘ 15.4 %: Divides by the current weight instead of the usual weight.
✘ 8 %: Gives kilograms, not a percentage.
✘ 86.7 %: That is the percentage of weight remaining.'),
('Oncology · Pharmacology & Calculations', 'A patient''s usual weight was 60 kg; she now weighs 55 kg. What is the percentage weight loss?', '["8.3 %", "91.7 %", "5 %", "9.1 %"]'::jsonb, 0, '✔ 8.3 %: Weight loss % = (usual − current) ÷ usual × 100 = 5 ÷ 60 × 100 = 8.3 % — clinically significant (more than 5% in 3–6 months suggests malnutrition risk).

Why the other options are wrong:
✘ 9.1 %: Divides by the current weight instead of the usual weight.
✘ 5 %: Gives kilograms, not a percentage.
✘ 91.7 %: That is the percentage of weight remaining.'),
('Oncology · Pharmacology & Calculations', 'A patient''s usual weight was 80 kg; she now weighs 70 kg. What is the percentage weight loss?', '["12.5 %", "87.5 %", "10 %", "14.3 %"]'::jsonb, 0, '✔ 12.5 %: Weight loss % = (usual − current) ÷ usual × 100 = 10 ÷ 80 × 100 = 12.5 % — clinically significant (more than 5% in 3–6 months suggests malnutrition risk).

Why the other options are wrong:
✘ 14.3 %: Divides by the current weight instead of the usual weight.
✘ 10 %: Gives kilograms, not a percentage.
✘ 87.5 %: That is the percentage of weight remaining.'),
('Oncology · Pharmacology & Calculations', 'A patient''s usual weight was 90 kg; she now weighs 81 kg. What is the percentage weight loss?', '["90 %", "10 %", "9 %", "11.1 %"]'::jsonb, 1, '✔ 10 %: Weight loss % = (usual − current) ÷ usual × 100 = 9 ÷ 90 × 100 = 10 % — clinically significant (more than 5% in 3–6 months suggests malnutrition risk).

Why the other options are wrong:
✘ 11.1 %: Divides by the current weight instead of the usual weight.
✘ 9 %: Gives kilograms, not a percentage.
✘ 90 %: That is the percentage of weight remaining.'),
('Oncology · Pharmacology & Calculations', 'A patient''s usual weight was 50 kg; she now weighs 46 kg. What is the percentage weight loss?', '["4 %", "92 %", "8 %", "8.7 %"]'::jsonb, 2, '✔ 8 %: Weight loss % = (usual − current) ÷ usual × 100 = 4 ÷ 50 × 100 = 8 % — clinically significant (more than 5% in 3–6 months suggests malnutrition risk).

Why the other options are wrong:
✘ 8.7 %: Divides by the current weight instead of the usual weight.
✘ 4 %: Gives kilograms, not a percentage.
✘ 92 %: That is the percentage of weight remaining.'),
('Oncology · Pharmacology & Calculations', 'A patient weighs 80 kg and is 1.50 m tall. What is the BMI?', '["53.3 kg/m²", "71.1 kg/m²", "180 kg/m²", "35.6 kg/m²"]'::jsonb, 3, '✔ 35.6 kg/m²: BMI = weight ÷ height² = 80 ÷ (1.50 × 1.50) = 80 ÷ 2.25 = 35.6 kg/m² — obese (30 or more).

Why the other options are wrong:
✘ 53.3 kg/m²: Divides by height instead of height squared.
✘ 180 kg/m²: Multiplies instead of dividing.
✘ 71.1 kg/m²: Double the correct value.'),
('Oncology · Pharmacology & Calculations', 'A patient weighs 55 kg and is 1.55 m tall. What is the BMI?', '["132.1 kg/m²", "22.9 kg/m²", "45.8 kg/m²", "35.5 kg/m²"]'::jsonb, 1, '✔ 22.9 kg/m²: BMI = weight ÷ height² = 55 ÷ (1.55 × 1.55) = 55 ÷ 2.40 = 22.9 kg/m² — normal (18.5–24.9).

Why the other options are wrong:
✘ 35.5 kg/m²: Divides by height instead of height squared.
✘ 132.1 kg/m²: Multiplies instead of dividing.
✘ 45.8 kg/m²: Double the correct value.'),
('Oncology · Pharmacology & Calculations', 'A patient weighs 70 kg and is 1.70 m tall. What is the BMI?', '["48.4 kg/m²", "41.2 kg/m²", "24.2 kg/m²", "202.3 kg/m²"]'::jsonb, 2, '✔ 24.2 kg/m²: BMI = weight ÷ height² = 70 ÷ (1.70 × 1.70) = 70 ÷ 2.89 = 24.2 kg/m² — normal (18.5–24.9).

Why the other options are wrong:
✘ 41.2 kg/m²: Divides by height instead of height squared.
✘ 202.3 kg/m²: Multiplies instead of dividing.
✘ 48.4 kg/m²: Double the correct value.'),
('Oncology · Pharmacology & Calculations', 'A patient weighs 65 kg and is 1.50 m tall. What is the BMI?', '["28.9 kg/m²", "43.3 kg/m²", "57.8 kg/m²", "146.2 kg/m²"]'::jsonb, 0, '✔ 28.9 kg/m²: BMI = weight ÷ height² = 65 ÷ (1.50 × 1.50) = 65 ÷ 2.25 = 28.9 kg/m² — overweight (25–29.9).

Why the other options are wrong:
✘ 43.3 kg/m²: Divides by height instead of height squared.
✘ 146.2 kg/m²: Multiplies instead of dividing.
✘ 57.8 kg/m²: Double the correct value.'),
('Oncology · Pharmacology & Calculations', 'A patient weighs 40 kg and is 1.80 m tall. What is the BMI?', '["12.3 kg/m²", "129.6 kg/m²", "22.2 kg/m²", "24.7 kg/m²"]'::jsonb, 0, '✔ 12.3 kg/m²: BMI = weight ÷ height² = 40 ÷ (1.80 × 1.80) = 40 ÷ 3.24 = 12.3 kg/m² — underweight (below 18.5).

Why the other options are wrong:
✘ 22.2 kg/m²: Divides by height instead of height squared.
✘ 129.6 kg/m²: Multiplies instead of dividing.
✘ 24.7 kg/m²: Double the correct value.'),
('Oncology · Pharmacology & Calculations', 'A patient weighs 40 kg and is 1.50 m tall. What is the BMI?', '["17.8 kg/m²", "26.7 kg/m²", "35.6 kg/m²", "90 kg/m²"]'::jsonb, 0, '✔ 17.8 kg/m²: BMI = weight ÷ height² = 40 ÷ (1.50 × 1.50) = 40 ÷ 2.25 = 17.8 kg/m² — underweight (below 18.5).

Why the other options are wrong:
✘ 26.7 kg/m²: Divides by height instead of height squared.
✘ 90 kg/m²: Multiplies instead of dividing.
✘ 35.6 kg/m²: Double the correct value.'),
('Oncology · Pharmacology & Calculations', 'A patient weighs 80 kg and is 1.80 m tall. What is the BMI?', '["44.4 kg/m²", "24.7 kg/m²", "49.4 kg/m²", "259.2 kg/m²"]'::jsonb, 1, '✔ 24.7 kg/m²: BMI = weight ÷ height² = 80 ÷ (1.80 × 1.80) = 80 ÷ 3.24 = 24.7 kg/m² — normal (18.5–24.9).

Why the other options are wrong:
✘ 44.4 kg/m²: Divides by height instead of height squared.
✘ 259.2 kg/m²: Multiplies instead of dividing.
✘ 49.4 kg/m²: Double the correct value.'),
('Oncology · Pharmacology & Calculations', 'A patient weighs 50 kg and is 1.70 m tall. What is the BMI?', '["17.3 kg/m²", "144.5 kg/m²", "34.6 kg/m²", "29.4 kg/m²"]'::jsonb, 0, '✔ 17.3 kg/m²: BMI = weight ÷ height² = 50 ÷ (1.70 × 1.70) = 50 ÷ 2.89 = 17.3 kg/m² — underweight (below 18.5).

Why the other options are wrong:
✘ 29.4 kg/m²: Divides by height instead of height squared.
✘ 144.5 kg/m²: Multiplies instead of dividing.
✘ 34.6 kg/m²: Double the correct value.'),
('Oncology · Pharmacology & Calculations', 'A patient weighs 65 kg and is 1.60 m tall. What is the BMI?', '["50.8 kg/m²", "40.6 kg/m²", "166.4 kg/m²", "25.4 kg/m²"]'::jsonb, 3, '✔ 25.4 kg/m²: BMI = weight ÷ height² = 65 ÷ (1.60 × 1.60) = 65 ÷ 2.56 = 25.4 kg/m² — overweight (25–29.9).

Why the other options are wrong:
✘ 40.6 kg/m²: Divides by height instead of height squared.
✘ 166.4 kg/m²: Multiplies instead of dividing.
✘ 50.8 kg/m²: Double the correct value.'),
('Oncology · Pharmacology & Calculations', 'A patient weighs 40 kg and is 1.55 m tall. What is the BMI?', '["25.8 kg/m²", "33.3 kg/m²", "96.1 kg/m²", "16.6 kg/m²"]'::jsonb, 3, '✔ 16.6 kg/m²: BMI = weight ÷ height² = 40 ÷ (1.55 × 1.55) = 40 ÷ 2.40 = 16.6 kg/m² — underweight (below 18.5).

Why the other options are wrong:
✘ 25.8 kg/m²: Divides by height instead of height squared.
✘ 96.1 kg/m²: Multiplies instead of dividing.
✘ 33.3 kg/m²: Double the correct value.'),
('Oncology · Pharmacology & Calculations', 'A patient weighs 50 kg and is 1.60 m tall. What is the BMI?', '["31.2 kg/m²", "39.1 kg/m²", "19.5 kg/m²", "128 kg/m²"]'::jsonb, 2, '✔ 19.5 kg/m²: BMI = weight ÷ height² = 50 ÷ (1.60 × 1.60) = 50 ÷ 2.56 = 19.5 kg/m² — normal (18.5–24.9).

Why the other options are wrong:
✘ 31.2 kg/m²: Divides by height instead of height squared.
✘ 128 kg/m²: Multiplies instead of dividing.
✘ 39.1 kg/m²: Double the correct value.'),
('Oncology · Pharmacology & Calculations', 'A patient weighs 70 kg and is 1.55 m tall. What is the BMI?', '["58.3 kg/m²", "45.2 kg/m²", "29.1 kg/m²", "168.2 kg/m²"]'::jsonb, 2, '✔ 29.1 kg/m²: BMI = weight ÷ height² = 70 ÷ (1.55 × 1.55) = 70 ÷ 2.40 = 29.1 kg/m² — overweight (25–29.9).

Why the other options are wrong:
✘ 45.2 kg/m²: Divides by height instead of height squared.
✘ 168.2 kg/m²: Multiplies instead of dividing.
✘ 58.3 kg/m²: Double the correct value.'),
('Oncology · Pharmacology & Calculations', 'A patient weighs 50 kg and is 1.65 m tall. What is the BMI?', '["36.7 kg/m²", "18.4 kg/m²", "136.1 kg/m²", "30.3 kg/m²"]'::jsonb, 1, '✔ 18.4 kg/m²: BMI = weight ÷ height² = 50 ÷ (1.65 × 1.65) = 50 ÷ 2.72 = 18.4 kg/m² — underweight (below 18.5).

Why the other options are wrong:
✘ 30.3 kg/m²: Divides by height instead of height squared.
✘ 136.1 kg/m²: Multiplies instead of dividing.
✘ 36.7 kg/m²: Double the correct value.'),
('Oncology · Pharmacology & Calculations', 'A patient weighs 80 kg and is 1.65 m tall. What is the BMI?', '["58.8 kg/m²", "217.8 kg/m²", "29.4 kg/m²", "48.5 kg/m²"]'::jsonb, 2, '✔ 29.4 kg/m²: BMI = weight ÷ height² = 80 ÷ (1.65 × 1.65) = 80 ÷ 2.72 = 29.4 kg/m² — overweight (25–29.9).

Why the other options are wrong:
✘ 48.5 kg/m²: Divides by height instead of height squared.
✘ 217.8 kg/m²: Multiplies instead of dividing.
✘ 58.8 kg/m²: Double the correct value.'),
('Oncology · Pharmacology & Calculations', 'A patient weighs 70 kg and is 1.65 m tall. What is the BMI?', '["190.6 kg/m²", "25.7 kg/m²", "42.4 kg/m²", "51.4 kg/m²"]'::jsonb, 1, '✔ 25.7 kg/m²: BMI = weight ÷ height² = 70 ÷ (1.65 × 1.65) = 70 ÷ 2.72 = 25.7 kg/m² — overweight (25–29.9).

Why the other options are wrong:
✘ 42.4 kg/m²: Divides by height instead of height squared.
✘ 190.6 kg/m²: Multiplies instead of dividing.
✘ 51.4 kg/m²: Double the correct value.'),
('Oncology · Pharmacology & Calculations', 'Total calcium is 2.60 mmol/L and albumin is 30 g/L. What is the corrected calcium?', '["4.60 mmol/L", "2.80 mmol/L", "2.60 mmol/L", "2.40 mmol/L"]'::jsonb, 1, '✔ 2.80 mmol/L: Corrected Ca = total Ca + 0.02 × (40 − albumin) = 2.60 + 0.02 × 10 = 2.80 mmol/L — hypercalcaemia (normal 2.2–2.6).

Why the other options are wrong:
✘ 2.60 mmol/L: Uncorrected total calcium.
✘ 2.40 mmol/L: Subtracts the correction instead of adding.
✘ 4.60 mmol/L: Uses 0.2 instead of 0.02.'),
('Oncology · Pharmacology & Calculations', 'Total calcium is 2.30 mmol/L and albumin is 20 g/L. What is the corrected calcium?', '["2.70 mmol/L", "2.30 mmol/L", "6.30 mmol/L", "1.90 mmol/L"]'::jsonb, 0, '✔ 2.70 mmol/L: Corrected Ca = total Ca + 0.02 × (40 − albumin) = 2.30 + 0.02 × 20 = 2.70 mmol/L — hypercalcaemia (normal 2.2–2.6).

Why the other options are wrong:
✘ 2.30 mmol/L: Uncorrected total calcium.
✘ 1.90 mmol/L: Subtracts the correction instead of adding.
✘ 6.30 mmol/L: Uses 0.2 instead of 0.02.'),
('Oncology · Pharmacology & Calculations', 'Total calcium is 2.90 mmol/L and albumin is 22 g/L. What is the corrected calcium?', '["3.26 mmol/L", "2.54 mmol/L", "2.90 mmol/L", "6.50 mmol/L"]'::jsonb, 0, '✔ 3.26 mmol/L: Corrected Ca = total Ca + 0.02 × (40 − albumin) = 2.90 + 0.02 × 18 = 3.26 mmol/L — hypercalcaemia (normal 2.2–2.6).

Why the other options are wrong:
✘ 2.90 mmol/L: Uncorrected total calcium.
✘ 2.54 mmol/L: Subtracts the correction instead of adding.
✘ 6.50 mmol/L: Uses 0.2 instead of 0.02.'),
('Oncology · Pharmacology & Calculations', 'Total calcium is 2.50 mmol/L and albumin is 32 g/L. What is the corrected calcium?', '["2.34 mmol/L", "2.66 mmol/L", "2.50 mmol/L", "4.10 mmol/L"]'::jsonb, 1, '✔ 2.66 mmol/L: Corrected Ca = total Ca + 0.02 × (40 − albumin) = 2.50 + 0.02 × 8 = 2.66 mmol/L — hypercalcaemia (normal 2.2–2.6).

Why the other options are wrong:
✘ 2.50 mmol/L: Uncorrected total calcium.
✘ 2.34 mmol/L: Subtracts the correction instead of adding.
✘ 4.10 mmol/L: Uses 0.2 instead of 0.02.'),
('Oncology · Pharmacology & Calculations', 'Total calcium is 2.60 mmol/L and albumin is 25 g/L. What is the corrected calcium?', '["5.60 mmol/L", "2.90 mmol/L", "2.60 mmol/L", "2.30 mmol/L"]'::jsonb, 1, '✔ 2.90 mmol/L: Corrected Ca = total Ca + 0.02 × (40 − albumin) = 2.60 + 0.02 × 15 = 2.90 mmol/L — hypercalcaemia (normal 2.2–2.6).

Why the other options are wrong:
✘ 2.60 mmol/L: Uncorrected total calcium.
✘ 2.30 mmol/L: Subtracts the correction instead of adding.
✘ 5.60 mmol/L: Uses 0.2 instead of 0.02.'),
('Oncology · Pharmacology & Calculations', 'Total calcium is 3.00 mmol/L and albumin is 22 g/L. What is the corrected calcium?', '["3.00 mmol/L", "2.64 mmol/L", "6.60 mmol/L", "3.36 mmol/L"]'::jsonb, 3, '✔ 3.36 mmol/L: Corrected Ca = total Ca + 0.02 × (40 − albumin) = 3.00 + 0.02 × 18 = 3.36 mmol/L — hypercalcaemia (normal 2.2–2.6).

Why the other options are wrong:
✘ 3.00 mmol/L: Uncorrected total calcium.
✘ 2.64 mmol/L: Subtracts the correction instead of adding.
✘ 6.60 mmol/L: Uses 0.2 instead of 0.02.'),
('Oncology · Pharmacology & Calculations', 'Total calcium is 2.80 mmol/L and albumin is 22 g/L. What is the corrected calcium?', '["3.16 mmol/L", "2.80 mmol/L", "6.40 mmol/L", "2.44 mmol/L"]'::jsonb, 0, '✔ 3.16 mmol/L: Corrected Ca = total Ca + 0.02 × (40 − albumin) = 2.80 + 0.02 × 18 = 3.16 mmol/L — hypercalcaemia (normal 2.2–2.6).

Why the other options are wrong:
✘ 2.80 mmol/L: Uncorrected total calcium.
✘ 2.44 mmol/L: Subtracts the correction instead of adding.
✘ 6.40 mmol/L: Uses 0.2 instead of 0.02.'),
('Oncology · Pharmacology & Calculations', 'Total calcium is 2.90 mmol/L and albumin is 25 g/L. What is the corrected calcium?', '["2.60 mmol/L", "3.20 mmol/L", "2.90 mmol/L", "5.90 mmol/L"]'::jsonb, 1, '✔ 3.20 mmol/L: Corrected Ca = total Ca + 0.02 × (40 − albumin) = 2.90 + 0.02 × 15 = 3.20 mmol/L — hypercalcaemia (normal 2.2–2.6).

Why the other options are wrong:
✘ 2.90 mmol/L: Uncorrected total calcium.
✘ 2.60 mmol/L: Subtracts the correction instead of adding.
✘ 5.90 mmol/L: Uses 0.2 instead of 0.02.'),
('Oncology · Pharmacology & Calculations', 'Total calcium is 2.30 mmol/L and albumin is 32 g/L. What is the corrected calcium?', '["2.14 mmol/L", "2.30 mmol/L", "2.46 mmol/L", "3.90 mmol/L"]'::jsonb, 2, '✔ 2.46 mmol/L: Corrected Ca = total Ca + 0.02 × (40 − albumin) = 2.30 + 0.02 × 8 = 2.46 mmol/L — within the normal range (normal 2.2–2.6).

Why the other options are wrong:
✘ 2.30 mmol/L: Uncorrected total calcium.
✘ 2.14 mmol/L: Subtracts the correction instead of adding.
✘ 3.90 mmol/L: Uses 0.2 instead of 0.02.'),
('Oncology · Pharmacology & Calculations', 'Total calcium is 2.40 mmol/L and albumin is 22 g/L. What is the corrected calcium?', '["2.04 mmol/L", "6.00 mmol/L", "2.40 mmol/L", "2.76 mmol/L"]'::jsonb, 3, '✔ 2.76 mmol/L: Corrected Ca = total Ca + 0.02 × (40 − albumin) = 2.40 + 0.02 × 18 = 2.76 mmol/L — hypercalcaemia (normal 2.2–2.6).

Why the other options are wrong:
✘ 2.40 mmol/L: Uncorrected total calcium.
✘ 2.04 mmol/L: Subtracts the correction instead of adding.
✘ 6.00 mmol/L: Uses 0.2 instead of 0.02.'),
('Oncology · Pharmacology & Calculations', 'Total calcium is 2.50 mmol/L and albumin is 20 g/L. What is the corrected calcium?', '["2.50 mmol/L", "6.50 mmol/L", "2.10 mmol/L", "2.90 mmol/L"]'::jsonb, 3, '✔ 2.90 mmol/L: Corrected Ca = total Ca + 0.02 × (40 − albumin) = 2.50 + 0.02 × 20 = 2.90 mmol/L — hypercalcaemia (normal 2.2–2.6).

Why the other options are wrong:
✘ 2.50 mmol/L: Uncorrected total calcium.
✘ 2.10 mmol/L: Subtracts the correction instead of adding.
✘ 6.50 mmol/L: Uses 0.2 instead of 0.02.'),
('Oncology · Pharmacology & Calculations', 'Total calcium is 2.70 mmol/L and albumin is 22 g/L. What is the corrected calcium?', '["2.34 mmol/L", "6.30 mmol/L", "3.06 mmol/L", "2.70 mmol/L"]'::jsonb, 2, '✔ 3.06 mmol/L: Corrected Ca = total Ca + 0.02 × (40 − albumin) = 2.70 + 0.02 × 18 = 3.06 mmol/L — hypercalcaemia (normal 2.2–2.6).

Why the other options are wrong:
✘ 2.70 mmol/L: Uncorrected total calcium.
✘ 2.34 mmol/L: Subtracts the correction instead of adding.
✘ 6.30 mmol/L: Uses 0.2 instead of 0.02.'),
('Oncology · Pharmacology & Calculations', 'Total calcium is 3.00 mmol/L and albumin is 35 g/L. What is the corrected calcium?', '["2.90 mmol/L", "4.00 mmol/L", "3.10 mmol/L", "3.00 mmol/L"]'::jsonb, 2, '✔ 3.10 mmol/L: Corrected Ca = total Ca + 0.02 × (40 − albumin) = 3.00 + 0.02 × 5 = 3.10 mmol/L — hypercalcaemia (normal 2.2–2.6).

Why the other options are wrong:
✘ 3.00 mmol/L: Uncorrected total calcium.
✘ 2.90 mmol/L: Subtracts the correction instead of adding.
✘ 4.00 mmol/L: Uses 0.2 instead of 0.02.'),
('Oncology · Pharmacology & Calculations', 'Total calcium is 3.00 mmol/L and albumin is 20 g/L. What is the corrected calcium?', '["3.40 mmol/L", "7.00 mmol/L", "2.60 mmol/L", "3.00 mmol/L"]'::jsonb, 0, '✔ 3.40 mmol/L: Corrected Ca = total Ca + 0.02 × (40 − albumin) = 3.00 + 0.02 × 20 = 3.40 mmol/L — hypercalcaemia (normal 2.2–2.6).

Why the other options are wrong:
✘ 3.00 mmol/L: Uncorrected total calcium.
✘ 2.60 mmol/L: Subtracts the correction instead of adding.
✘ 7.00 mmol/L: Uses 0.2 instead of 0.02.'),
('Oncology · Pharmacology & Calculations', 'Total calcium is 2.60 mmol/L and albumin is 28 g/L. What is the corrected calcium?', '["2.60 mmol/L", "5.00 mmol/L", "2.84 mmol/L", "2.36 mmol/L"]'::jsonb, 2, '✔ 2.84 mmol/L: Corrected Ca = total Ca + 0.02 × (40 − albumin) = 2.60 + 0.02 × 12 = 2.84 mmol/L — hypercalcaemia (normal 2.2–2.6).

Why the other options are wrong:
✘ 2.60 mmol/L: Uncorrected total calcium.
✘ 2.36 mmol/L: Subtracts the correction instead of adding.
✘ 5.00 mmol/L: Uses 0.2 instead of 0.02.'),
('Oncology · Pharmacology & Calculations', 'Using the Cockcroft–Gault formula, estimate creatinine clearance for a 75-year-old man weighing 65 kg with serum creatinine 90 µmol/L.', '["191 ml/min", "47 ml/min", "58 ml/min", "115 ml/min"]'::jsonb, 2, '✔ 58 ml/min: CrCl = (140 − age) × weight × 1.23 ÷ creatinine = 65 × 65 × 1.23 ÷ 90 ≈ 58 ml/min. (1.23 is the constant for a man.)

Why the other options are wrong:
✘ 47 ml/min: Forgets the sex constant.
✘ 191 ml/min: Adds age instead of subtracting.
✘ 115 ml/min: Double the correct value.'),
('Oncology · Pharmacology & Calculations', 'Using the Cockcroft–Gault formula, estimate creatinine clearance for a 30-year-old man weighing 55 kg with serum creatinine 100 µmol/L.', '["149 ml/min", "115 ml/min", "74 ml/min", "6 ml/min"]'::jsonb, 2, '✔ 74 ml/min: CrCl = (140 − age) × weight × 1.23 ÷ creatinine = 110 × 55 × 1.23 ÷ 100 ≈ 74 ml/min. (1.23 is the constant for a man.)

Why the other options are wrong:
✘ 6 ml/min: Forgets the sex constant.
✘ 115 ml/min: Adds age instead of subtracting.
✘ 149 ml/min: Double the correct value.'),
('Oncology · Pharmacology & Calculations', 'Using the Cockcroft–Gault formula, estimate creatinine clearance for a 40-year-old woman weighing 55 kg with serum creatinine 100 µmol/L.', '["103 ml/min", "114 ml/min", "55 ml/min", "57 ml/min"]'::jsonb, 3, '✔ 57 ml/min: CrCl = (140 − age) × weight × 1.04 ÷ creatinine = 100 × 55 × 1.04 ÷ 100 ≈ 57 ml/min. (1.04 is the constant for a woman.)

Why the other options are wrong:
✘ 55 ml/min: Forgets the sex constant.
✘ 103 ml/min: Adds age instead of subtracting.
✘ 114 ml/min: Double the correct value.'),
('Oncology · Pharmacology & Calculations', 'Using the Cockcroft–Gault formula, estimate creatinine clearance for a 45-year-old man weighing 65 kg with serum creatinine 100 µmol/L.', '["152 ml/min", "76 ml/min", "62 ml/min", "148 ml/min"]'::jsonb, 1, '✔ 76 ml/min: CrCl = (140 − age) × weight × 1.23 ÷ creatinine = 95 × 65 × 1.23 ÷ 100 ≈ 76 ml/min. (1.23 is the constant for a man.)

Why the other options are wrong:
✘ 62 ml/min: Forgets the sex constant.
✘ 148 ml/min: Adds age instead of subtracting.
✘ 152 ml/min: Double the correct value.'),
('Oncology · Pharmacology & Calculations', 'Using the Cockcroft–Gault formula, estimate creatinine clearance for a 65-year-old man weighing 65 kg with serum creatinine 60 µmol/L.', '["81 ml/min", "273 ml/min", "1 ml/min", "2 ml/min"]'::jsonb, 2, '✔ 1 ml/min: CrCl = (140 − age) × weight × 1.23 ÷ creatinine = 75 × 65 × 1.23 ÷ 60 ≈ 1 ml/min. (1.23 is the constant for a man.)

Why the other options are wrong:
✘ 81 ml/min: Forgets the sex constant.
✘ 273 ml/min: Adds age instead of subtracting.
✘ 2 ml/min: Double the correct value.'),
('Oncology · Pharmacology & Calculations', 'Using the Cockcroft–Gault formula, estimate creatinine clearance for a 65-year-old man weighing 55 kg with serum creatinine 100 µmol/L.', '["139 ml/min", "51 ml/min", "41 ml/min", "101 ml/min"]'::jsonb, 1, '✔ 51 ml/min: CrCl = (140 − age) × weight × 1.23 ÷ creatinine = 75 × 55 × 1.23 ÷ 100 ≈ 51 ml/min. (1.23 is the constant for a man.)

Why the other options are wrong:
✘ 41 ml/min: Forgets the sex constant.
✘ 139 ml/min: Adds age instead of subtracting.
✘ 101 ml/min: Double the correct value.'),
('Oncology · Pharmacology & Calculations', 'Using the Cockcroft–Gault formula, estimate creatinine clearance for a 75-year-old man weighing 65 kg with serum creatinine 70 µmol/L.', '["74 ml/min", "148 ml/min", "6 ml/min", "246 ml/min"]'::jsonb, 0, '✔ 74 ml/min: CrCl = (140 − age) × weight × 1.23 ÷ creatinine = 65 × 65 × 1.23 ÷ 70 ≈ 74 ml/min. (1.23 is the constant for a man.)

Why the other options are wrong:
✘ 6 ml/min: Forgets the sex constant.
✘ 246 ml/min: Adds age instead of subtracting.
✘ 148 ml/min: Double the correct value.'),
('Oncology · Pharmacology & Calculations', 'Using the Cockcroft–Gault formula, estimate creatinine clearance for a 70-year-old woman weighing 55 kg with serum creatinine 120 µmol/L.', '["67 ml/min", "33 ml/min", "1 ml/min", "32 ml/min"]'::jsonb, 1, '✔ 33 ml/min: CrCl = (140 − age) × weight × 1.04 ÷ creatinine = 70 × 55 × 1.04 ÷ 120 ≈ 33 ml/min. (1.04 is the constant for a woman.)

Why the other options are wrong:
✘ 32 ml/min: Forgets the sex constant.
✘ 1 ml/min: Adds age instead of subtracting.
✘ 67 ml/min: Double the correct value.'),
('Oncology · Pharmacology & Calculations', 'Using the Cockcroft–Gault formula, estimate creatinine clearance for a 45-year-old woman weighing 50 kg with serum creatinine 100 µmol/L.', '["48 ml/min", "96 ml/min", "99 ml/min", "49 ml/min"]'::jsonb, 3, '✔ 49 ml/min: CrCl = (140 − age) × weight × 1.04 ÷ creatinine = 95 × 50 × 1.04 ÷ 100 ≈ 49 ml/min. (1.04 is the constant for a woman.)

Why the other options are wrong:
✘ 48 ml/min: Forgets the sex constant.
✘ 96 ml/min: Adds age instead of subtracting.
✘ 99 ml/min: Double the correct value.'),
('Oncology · Pharmacology & Calculations', 'Using the Cockcroft–Gault formula, estimate creatinine clearance for a 55-year-old man weighing 70 kg with serum creatinine 150 µmol/L.', '["112 ml/min", "49 ml/min", "4 ml/min", "98 ml/min"]'::jsonb, 1, '✔ 49 ml/min: CrCl = (140 − age) × weight × 1.23 ÷ creatinine = 85 × 70 × 1.23 ÷ 150 ≈ 49 ml/min. (1.23 is the constant for a man.)

Why the other options are wrong:
✘ 4 ml/min: Forgets the sex constant.
✘ 112 ml/min: Adds age instead of subtracting.
✘ 98 ml/min: Double the correct value.'),
('Oncology · Pharmacology & Calculations', 'Using the Cockcroft–Gault formula, estimate creatinine clearance for a 45-year-old man weighing 75 kg with serum creatinine 90 µmol/L.', '["97 ml/min", "79 ml/min", "195 ml/min", "19 ml/min"]'::jsonb, 0, '✔ 97 ml/min: CrCl = (140 − age) × weight × 1.23 ÷ creatinine = 95 × 75 × 1.23 ÷ 90 ≈ 97 ml/min. (1.23 is the constant for a man.)

Why the other options are wrong:
✘ 79 ml/min: Forgets the sex constant.
✘ 19 ml/min: Adds age instead of subtracting.
✘ 195 ml/min: Double the correct value.'),
('Oncology · Pharmacology & Calculations', 'Using the Cockcroft–Gault formula, estimate creatinine clearance for a 50-year-old woman weighing 60 kg with serum creatinine 120 µmol/L.', '["47 ml/min", "45 ml/min", "94 ml/min", "99 ml/min"]'::jsonb, 0, '✔ 47 ml/min: CrCl = (140 − age) × weight × 1.04 ÷ creatinine = 90 × 60 × 1.04 ÷ 120 ≈ 47 ml/min. (1.04 is the constant for a woman.)

Why the other options are wrong:
✘ 45 ml/min: Forgets the sex constant.
✘ 99 ml/min: Adds age instead of subtracting.
✘ 94 ml/min: Double the correct value.'),
('Oncology · Pharmacology & Calculations', 'Using the Cockcroft–Gault formula, estimate creatinine clearance for a 65-year-old woman weighing 50 kg with serum creatinine 80 µmol/L.', '["133 ml/min", "98 ml/min", "49 ml/min", "47 ml/min"]'::jsonb, 2, '✔ 49 ml/min: CrCl = (140 − age) × weight × 1.04 ÷ creatinine = 75 × 50 × 1.04 ÷ 80 ≈ 49 ml/min. (1.04 is the constant for a woman.)

Why the other options are wrong:
✘ 47 ml/min: Forgets the sex constant.
✘ 133 ml/min: Adds age instead of subtracting.
✘ 98 ml/min: Double the correct value.'),
('Oncology · Pharmacology & Calculations', 'Using the Cockcroft–Gault formula, estimate creatinine clearance for a 75-year-old woman weighing 60 kg with serum creatinine 60 µmol/L.', '["68 ml/min", "65 ml/min", "224 ml/min", "135 ml/min"]'::jsonb, 0, '✔ 68 ml/min: CrCl = (140 − age) × weight × 1.04 ÷ creatinine = 65 × 60 × 1.04 ÷ 60 ≈ 68 ml/min. (1.04 is the constant for a woman.)

Why the other options are wrong:
✘ 65 ml/min: Forgets the sex constant.
✘ 224 ml/min: Adds age instead of subtracting.
✘ 135 ml/min: Double the correct value.'),
('Oncology · Pharmacology & Calculations', 'Using the Cockcroft–Gault formula, estimate creatinine clearance for a 75-year-old man weighing 60 kg with serum creatinine 90 µmol/L.', '["107 ml/min", "43 ml/min", "53 ml/min", "176 ml/min"]'::jsonb, 2, '✔ 53 ml/min: CrCl = (140 − age) × weight × 1.23 ÷ creatinine = 65 × 60 × 1.23 ÷ 90 ≈ 53 ml/min. (1.23 is the constant for a man.)

Why the other options are wrong:
✘ 43 ml/min: Forgets the sex constant.
✘ 176 ml/min: Adds age instead of subtracting.
✘ 107 ml/min: Double the correct value.'),
('Oncology · Pharmacology & Calculations', 'After severe toxicity, a drug with a full dose of 600 mg is reduced to 80% of the dose. What is the new dose?', '["520 mg", "600 mg", "480 mg", "120 mg"]'::jsonb, 2, '✔ 480 mg: New dose = 600 × 80% = 600 × 0.8 = 480 mg. Dose reductions are prescribed, not decided by the nurse.

Why the other options are wrong:
✘ 520 mg: Subtracts the percentage number as milligrams.
✘ 120 mg: Gives the amount removed, not the new dose.
✘ 600 mg: No reduction applied.'),
('Oncology · Pharmacology & Calculations', 'After severe toxicity, a drug with a full dose of 600 mg is reduced to 75% of the dose. What is the new dose?', '["150 mg", "450 mg", "525 mg", "600 mg"]'::jsonb, 1, '✔ 450 mg: New dose = 600 × 75% = 600 × 0.75 = 450 mg. Dose reductions are prescribed, not decided by the nurse.

Why the other options are wrong:
✘ 525 mg: Subtracts the percentage number as milligrams.
✘ 150 mg: Gives the amount removed, not the new dose.
✘ 600 mg: No reduction applied.'),
('Oncology · Pharmacology & Calculations', 'After severe toxicity, a drug with a full dose of 250 mg is reduced to 75% of the dose. What is the new dose?', '["250 mg", "62.5 mg", "175 mg", "187.5 mg"]'::jsonb, 3, '✔ 187.5 mg: New dose = 250 × 75% = 250 × 0.75 = 187.5 mg. Dose reductions are prescribed, not decided by the nurse.

Why the other options are wrong:
✘ 175 mg: Subtracts the percentage number as milligrams.
✘ 62.5 mg: Gives the amount removed, not the new dose.
✘ 250 mg: No reduction applied.'),
('Oncology · Pharmacology & Calculations', 'After severe toxicity, a drug with a full dose of 150 mg is reduced to 90% of the dose. What is the new dose?', '["60 mg", "135 mg", "15 mg", "150 mg"]'::jsonb, 1, '✔ 135 mg: New dose = 150 × 90% = 150 × 0.9 = 135 mg. Dose reductions are prescribed, not decided by the nurse.

Why the other options are wrong:
✘ 60 mg: Subtracts the percentage number as milligrams.
✘ 15 mg: Gives the amount removed, not the new dose.
✘ 150 mg: No reduction applied.'),
('Oncology · Pharmacology & Calculations', 'After severe toxicity, a drug with a full dose of 600 mg is reduced to 90% of the dose. What is the new dose?', '["60 mg", "510 mg", "540 mg", "600 mg"]'::jsonb, 2, '✔ 540 mg: New dose = 600 × 90% = 600 × 0.9 = 540 mg. Dose reductions are prescribed, not decided by the nurse.

Why the other options are wrong:
✘ 510 mg: Subtracts the percentage number as milligrams.
✘ 60 mg: Gives the amount removed, not the new dose.
✘ 600 mg: No reduction applied.'),
('Oncology · Pharmacology & Calculations', 'After severe toxicity, a drug with a full dose of 750 mg is reduced to 90% of the dose. What is the new dose?', '["675 mg", "750 mg", "75 mg", "660 mg"]'::jsonb, 0, '✔ 675 mg: New dose = 750 × 90% = 750 × 0.9 = 675 mg. Dose reductions are prescribed, not decided by the nurse.

Why the other options are wrong:
✘ 660 mg: Subtracts the percentage number as milligrams.
✘ 75 mg: Gives the amount removed, not the new dose.
✘ 750 mg: No reduction applied.'),
('Oncology · Pharmacology & Calculations', 'After severe toxicity, a drug with a full dose of 250 mg is reduced to 80% of the dose. What is the new dose?', '["200 mg", "250 mg", "170 mg", "50 mg"]'::jsonb, 0, '✔ 200 mg: New dose = 250 × 80% = 250 × 0.8 = 200 mg. Dose reductions are prescribed, not decided by the nurse.

Why the other options are wrong:
✘ 170 mg: Subtracts the percentage number as milligrams.
✘ 50 mg: Gives the amount removed, not the new dose.
✘ 250 mg: No reduction applied.'),
('Oncology · Pharmacology & Calculations', 'After severe toxicity, a drug with a full dose of 200 mg is reduced to 90% of the dose. What is the new dose?', '["110 mg", "200 mg", "20 mg", "180 mg"]'::jsonb, 3, '✔ 180 mg: New dose = 200 × 90% = 200 × 0.9 = 180 mg. Dose reductions are prescribed, not decided by the nurse.

Why the other options are wrong:
✘ 110 mg: Subtracts the percentage number as milligrams.
✘ 20 mg: Gives the amount removed, not the new dose.
✘ 200 mg: No reduction applied.'),
('Oncology · Pharmacology & Calculations', 'After severe toxicity, a drug with a full dose of 150 mg is reduced to 50% of the dose. What is the new dose?', '["75 mg", "100 mg", "150 mg", "7.5 mg"]'::jsonb, 0, '✔ 75 mg: New dose = 150 × 50% = 150 × 0.5 = 75 mg. Dose reductions are prescribed, not decided by the nurse.

Why the other options are wrong:
✘ 100 mg: Subtracts the percentage number as milligrams.
✘ 150 mg: No reduction applied.
✘ 7.5 mg: A tenfold error.'),
('Oncology · Pharmacology & Calculations', 'After severe toxicity, a drug with a full dose of 750 mg is reduced to 50% of the dose. What is the new dose?', '["37.5 mg", "375 mg", "750 mg", "700 mg"]'::jsonb, 1, '✔ 375 mg: New dose = 750 × 50% = 750 × 0.5 = 375 mg. Dose reductions are prescribed, not decided by the nurse.

Why the other options are wrong:
✘ 700 mg: Subtracts the percentage number as milligrams.
✘ 750 mg: No reduction applied.
✘ 37.5 mg: A tenfold error.'),
('Oncology · Pharmacology & Calculations', 'After severe toxicity, a drug with a full dose of 300 mg is reduced to 50% of the dose. What is the new dose?', '["15 mg", "150 mg", "250 mg", "300 mg"]'::jsonb, 1, '✔ 150 mg: New dose = 300 × 50% = 300 × 0.5 = 150 mg. Dose reductions are prescribed, not decided by the nurse.

Why the other options are wrong:
✘ 250 mg: Subtracts the percentage number as milligrams.
✘ 300 mg: No reduction applied.
✘ 15 mg: A tenfold error.'),
('Oncology · Pharmacology & Calculations', 'After severe toxicity, a drug with a full dose of 120 mg is reduced to 80% of the dose. What is the new dose?', '["96 mg", "40 mg", "120 mg", "24 mg"]'::jsonb, 0, '✔ 96 mg: New dose = 120 × 80% = 120 × 0.8 = 96 mg. Dose reductions are prescribed, not decided by the nurse.

Why the other options are wrong:
✘ 40 mg: Subtracts the percentage number as milligrams.
✘ 24 mg: Gives the amount removed, not the new dose.
✘ 120 mg: No reduction applied.'),
('Oncology · Pharmacology & Calculations', 'After severe toxicity, a drug with a full dose of 100 mg is reduced to 80% of the dose. What is the new dose?', '["100 mg", "20 mg", "8 mg", "80 mg"]'::jsonb, 3, '✔ 80 mg: New dose = 100 × 80% = 100 × 0.8 = 80 mg. Dose reductions are prescribed, not decided by the nurse.

Why the other options are wrong:
✘ 20 mg: Subtracts the percentage number as milligrams.
✘ 100 mg: No reduction applied.
✘ 8 mg: A tenfold error.'),
('Oncology · Pharmacology & Calculations', 'After severe toxicity, a drug with a full dose of 150 mg is reduced to 75% of the dose. What is the new dose?', '["112.5 mg", "150 mg", "75 mg", "37.5 mg"]'::jsonb, 0, '✔ 112.5 mg: New dose = 150 × 75% = 150 × 0.75 = 112.5 mg. Dose reductions are prescribed, not decided by the nurse.

Why the other options are wrong:
✘ 75 mg: Subtracts the percentage number as milligrams.
✘ 37.5 mg: Gives the amount removed, not the new dose.
✘ 150 mg: No reduction applied.'),
('Oncology · Pharmacology & Calculations', 'After severe toxicity, a drug with a full dose of 250 mg is reduced to 90% of the dose. What is the new dose?', '["250 mg", "25 mg", "160 mg", "225 mg"]'::jsonb, 3, '✔ 225 mg: New dose = 250 × 90% = 250 × 0.9 = 225 mg. Dose reductions are prescribed, not decided by the nurse.

Why the other options are wrong:
✘ 160 mg: Subtracts the percentage number as milligrams.
✘ 25 mg: Gives the amount removed, not the new dose.
✘ 250 mg: No reduction applied.'),
('Oncology · Pharmacology & Calculations', 'A patient receives doxorubicin 75 mg/m² every 3 weeks for 6 cycles. What is the cumulative dose?', '["450 mg/m²", "75 mg/m²", "1350 mg/m²", "81 mg/m²"]'::jsonb, 0, '✔ 450 mg/m²: Cumulative dose = 75 × 6 = 450 mg/m², at or above the commonly quoted lifetime limit of about 450–550 mg/m² for heart toxicity. Record every dose.

Why the other options are wrong:
✘ 75 mg/m²: That is only one cycle.
✘ 1350 mg/m²: Multiplies by the weeks as well.
✘ 81 mg/m²: Adds instead of multiplying.'),
('Oncology · Pharmacology & Calculations', 'A patient receives doxorubicin 60 mg/m² every 3 weeks for 4 cycles. What is the cumulative dose?', '["60 mg/m²", "720 mg/m²", "64 mg/m²", "240 mg/m²"]'::jsonb, 3, '✔ 240 mg/m²: Cumulative dose = 60 × 4 = 240 mg/m², below the commonly quoted lifetime limit of about 450–550 mg/m² for heart toxicity. Record every dose.

Why the other options are wrong:
✘ 60 mg/m²: That is only one cycle.
✘ 720 mg/m²: Multiplies by the weeks as well.
✘ 64 mg/m²: Adds instead of multiplying.'),
('Oncology · Pharmacology & Calculations', 'A patient receives doxorubicin 75 mg/m² every 3 weeks for 4 cycles. What is the cumulative dose?', '["79 mg/m²", "75 mg/m²", "900 mg/m²", "300 mg/m²"]'::jsonb, 3, '✔ 300 mg/m²: Cumulative dose = 75 × 4 = 300 mg/m², below the commonly quoted lifetime limit of about 450–550 mg/m² for heart toxicity. Record every dose.

Why the other options are wrong:
✘ 75 mg/m²: That is only one cycle.
✘ 900 mg/m²: Multiplies by the weeks as well.
✘ 79 mg/m²: Adds instead of multiplying.'),
('Oncology · Pharmacology & Calculations', 'A patient receives doxorubicin 60 mg/m² every 3 weeks for 6 cycles. What is the cumulative dose?', '["1080 mg/m²", "66 mg/m²", "360 mg/m²", "60 mg/m²"]'::jsonb, 2, '✔ 360 mg/m²: Cumulative dose = 60 × 6 = 360 mg/m², below the commonly quoted lifetime limit of about 450–550 mg/m² for heart toxicity. Record every dose.

Why the other options are wrong:
✘ 60 mg/m²: That is only one cycle.
✘ 1080 mg/m²: Multiplies by the weeks as well.
✘ 66 mg/m²: Adds instead of multiplying.'),
('Oncology · Pharmacology & Calculations', 'A patient receives doxorubicin 75 mg/m² every 3 weeks for 8 cycles. What is the cumulative dose?', '["83 mg/m²", "1800 mg/m²", "75 mg/m²", "600 mg/m²"]'::jsonb, 3, '✔ 600 mg/m²: Cumulative dose = 75 × 8 = 600 mg/m², at or above the commonly quoted lifetime limit of about 450–550 mg/m² for heart toxicity. Record every dose.

Why the other options are wrong:
✘ 75 mg/m²: That is only one cycle.
✘ 1800 mg/m²: Multiplies by the weeks as well.
✘ 83 mg/m²: Adds instead of multiplying.'),
('Oncology · Pharmacology & Calculations', 'A patient receives doxorubicin 50 mg/m² every 3 weeks for 6 cycles. What is the cumulative dose?', '["300 mg/m²", "56 mg/m²", "900 mg/m²", "50 mg/m²"]'::jsonb, 0, '✔ 300 mg/m²: Cumulative dose = 50 × 6 = 300 mg/m², below the commonly quoted lifetime limit of about 450–550 mg/m² for heart toxicity. Record every dose.

Why the other options are wrong:
✘ 50 mg/m²: That is only one cycle.
✘ 900 mg/m²: Multiplies by the weeks as well.
✘ 56 mg/m²: Adds instead of multiplying.'),
('Oncology · Pharmacology & Calculations', 'A patient receives doxorubicin 50 mg/m² every 3 weeks for 4 cycles. What is the cumulative dose?', '["200 mg/m²", "50 mg/m²", "54 mg/m²", "600 mg/m²"]'::jsonb, 0, '✔ 200 mg/m²: Cumulative dose = 50 × 4 = 200 mg/m², below the commonly quoted lifetime limit of about 450–550 mg/m² for heart toxicity. Record every dose.

Why the other options are wrong:
✘ 50 mg/m²: That is only one cycle.
✘ 600 mg/m²: Multiplies by the weeks as well.
✘ 54 mg/m²: Adds instead of multiplying.'),
('Oncology · Pharmacology & Calculations', 'A patient receives doxorubicin 60 mg/m² every 3 weeks for 8 cycles. What is the cumulative dose?', '["1440 mg/m²", "68 mg/m²", "60 mg/m²", "480 mg/m²"]'::jsonb, 3, '✔ 480 mg/m²: Cumulative dose = 60 × 8 = 480 mg/m², at or above the commonly quoted lifetime limit of about 450–550 mg/m² for heart toxicity. Record every dose.

Why the other options are wrong:
✘ 60 mg/m²: That is only one cycle.
✘ 1440 mg/m²: Multiplies by the weeks as well.
✘ 68 mg/m²: Adds instead of multiplying.'),
('Oncology · Pharmacology & Calculations', '150 mg of a drug is diluted in 50 ml. What is the final concentration?', '["0.33 mg/ml", "30 mg/ml", "7500 mg/ml", "3 mg/ml"]'::jsonb, 3, '✔ 3 mg/ml: Concentration = amount ÷ volume = 150 ÷ 50 = 3 mg/ml.

Why the other options are wrong:
✘ 0.33 mg/ml: Divides the wrong way.
✘ 7500 mg/ml: Multiplies instead of dividing.
✘ 30 mg/ml: A tenfold error.'),
('Oncology · Pharmacology & Calculations', '200 mg of a drug is diluted in 50 ml. What is the final concentration?', '["40 mg/ml", "0.25 mg/ml", "10000 mg/ml", "4 mg/ml"]'::jsonb, 3, '✔ 4 mg/ml: Concentration = amount ÷ volume = 200 ÷ 50 = 4 mg/ml.

Why the other options are wrong:
✘ 0.25 mg/ml: Divides the wrong way.
✘ 10000 mg/ml: Multiplies instead of dividing.
✘ 40 mg/ml: A tenfold error.'),
('Oncology · Pharmacology & Calculations', '250 mg of a drug is diluted in 250 ml. What is the final concentration?', '["10 mg/ml", "1 mg/ml", "250 mg/ml", "62500 mg/ml"]'::jsonb, 1, '✔ 1 mg/ml: Concentration = amount ÷ volume = 250 ÷ 250 = 1 mg/ml.

Why the other options are wrong:
✘ 62500 mg/ml: Multiplies instead of dividing.
✘ 10 mg/ml: A tenfold error.
✘ 250 mg/ml: Ignores the volume.'),
('Oncology · Pharmacology & Calculations', '500 mg of a drug is diluted in 50 ml. What is the final concentration?', '["10 mg/ml", "25000 mg/ml", "0.1 mg/ml", "100 mg/ml"]'::jsonb, 0, '✔ 10 mg/ml: Concentration = amount ÷ volume = 500 ÷ 50 = 10 mg/ml.

Why the other options are wrong:
✘ 0.1 mg/ml: Divides the wrong way.
✘ 25000 mg/ml: Multiplies instead of dividing.
✘ 100 mg/ml: A tenfold error.'),
('Oncology · Pharmacology & Calculations', '500 mg of a drug is diluted in 500 ml. What is the final concentration?', '["250000 mg/ml", "1 mg/ml", "10 mg/ml", "500 mg/ml"]'::jsonb, 1, '✔ 1 mg/ml: Concentration = amount ÷ volume = 500 ÷ 500 = 1 mg/ml.

Why the other options are wrong:
✘ 250000 mg/ml: Multiplies instead of dividing.
✘ 10 mg/ml: A tenfold error.
✘ 500 mg/ml: Ignores the volume.'),
('Oncology · Pharmacology & Calculations', '250 mg of a drug is diluted in 500 ml. What is the final concentration?', '["5 mg/ml", "2 mg/ml", "125000 mg/ml", "0.5 mg/ml"]'::jsonb, 3, '✔ 0.5 mg/ml: Concentration = amount ÷ volume = 250 ÷ 500 = 0.5 mg/ml.

Why the other options are wrong:
✘ 2 mg/ml: Divides the wrong way.
✘ 125000 mg/ml: Multiplies instead of dividing.
✘ 5 mg/ml: A tenfold error.'),
('Oncology · Pharmacology & Calculations', '1000 mg of a drug is diluted in 50 ml. What is the final concentration?', '["0.05 mg/ml", "50000 mg/ml", "20 mg/ml", "200 mg/ml"]'::jsonb, 2, '✔ 20 mg/ml: Concentration = amount ÷ volume = 1000 ÷ 50 = 20 mg/ml.

Why the other options are wrong:
✘ 0.05 mg/ml: Divides the wrong way.
✘ 50000 mg/ml: Multiplies instead of dividing.
✘ 200 mg/ml: A tenfold error.'),
('Oncology · Pharmacology & Calculations', '100 mg of a drug is diluted in 50 ml. What is the final concentration?', '["0.5 mg/ml", "5000 mg/ml", "20 mg/ml", "2 mg/ml"]'::jsonb, 3, '✔ 2 mg/ml: Concentration = amount ÷ volume = 100 ÷ 50 = 2 mg/ml.

Why the other options are wrong:
✘ 0.5 mg/ml: Divides the wrong way.
✘ 5000 mg/ml: Multiplies instead of dividing.
✘ 20 mg/ml: A tenfold error.'),
('Oncology · Pharmacology & Calculations', '150 mg of a drug is diluted in 100 ml. What is the final concentration?', '["1.5 mg/ml", "0.67 mg/ml", "15 mg/ml", "15000 mg/ml"]'::jsonb, 0, '✔ 1.5 mg/ml: Concentration = amount ÷ volume = 150 ÷ 100 = 1.5 mg/ml.

Why the other options are wrong:
✘ 0.67 mg/ml: Divides the wrong way.
✘ 15000 mg/ml: Multiplies instead of dividing.
✘ 15 mg/ml: A tenfold error.'),
('Oncology · Pharmacology & Calculations', '300 mg of a drug is diluted in 100 ml. What is the final concentration?', '["0.33 mg/ml", "30 mg/ml", "3 mg/ml", "30000 mg/ml"]'::jsonb, 2, '✔ 3 mg/ml: Concentration = amount ÷ volume = 300 ÷ 100 = 3 mg/ml.

Why the other options are wrong:
✘ 0.33 mg/ml: Divides the wrong way.
✘ 30000 mg/ml: Multiplies instead of dividing.
✘ 30 mg/ml: A tenfold error.'),
('Oncology · Pharmacology & Calculations', '300 mg of a drug is diluted in 250 ml. What is the final concentration?', '["12 mg/ml", "75000 mg/ml", "0.83 mg/ml", "1.2 mg/ml"]'::jsonb, 3, '✔ 1.2 mg/ml: Concentration = amount ÷ volume = 300 ÷ 250 = 1.2 mg/ml.

Why the other options are wrong:
✘ 0.83 mg/ml: Divides the wrong way.
✘ 75000 mg/ml: Multiplies instead of dividing.
✘ 12 mg/ml: A tenfold error.'),
('Oncology · Pharmacology & Calculations', '500 mg of a drug is diluted in 100 ml. What is the final concentration?', '["50 mg/ml", "0.2 mg/ml", "50000 mg/ml", "5 mg/ml"]'::jsonb, 3, '✔ 5 mg/ml: Concentration = amount ÷ volume = 500 ÷ 100 = 5 mg/ml.

Why the other options are wrong:
✘ 0.2 mg/ml: Divides the wrong way.
✘ 50000 mg/ml: Multiplies instead of dividing.
✘ 50 mg/ml: A tenfold error.'),
('Oncology · Pharmacology & Calculations', 'In 24 hours a patient received 1000 ml IV fluid and drank 800 ml. He passed 1200 ml of urine. What is the fluid balance?', '["-200 ml", "+600 ml", "+3000 ml", "-600 ml"]'::jsonb, 1, '✔ +600 ml: Balance = input − output = (1000 + 800) − (1200) = +600 ml — positive (more in than out). Accurate balance matters in hydration for cisplatin and TLS.

Why the other options are wrong:
✘ +3000 ml: Adds output instead of subtracting.
✘ -200 ml: Ignores oral intake and other losses.
✘ -600 ml: Subtracts input from output.'),
('Oncology · Pharmacology & Calculations', 'In 24 hours a patient received 1000 ml IV fluid and drank 300 ml. He passed 1500 ml of urine. What is the fluid balance?', '["+2800 ml", "-200 ml", "-500 ml", "+200 ml"]'::jsonb, 1, '✔ -200 ml: Balance = input − output = (1000 + 300) − (1500) = -200 ml — negative (more out than in). Accurate balance matters in hydration for cisplatin and TLS.

Why the other options are wrong:
✘ +2800 ml: Adds output instead of subtracting.
✘ -500 ml: Ignores oral intake and other losses.
✘ +200 ml: Subtracts input from output.'),
('Oncology · Pharmacology & Calculations', 'In 24 hours a patient received 2000 ml IV fluid and drank 300 ml. He passed 2500 ml of urine and vomited 300 ml. What is the fluid balance?', '["+5100 ml", "-200 ml", "-500 ml", "+500 ml"]'::jsonb, 2, '✔ -500 ml: Balance = input − output = (2000 + 300) − (2500 + 300) = -500 ml — negative (more out than in). Accurate balance matters in hydration for cisplatin and TLS.

Why the other options are wrong:
✘ +5100 ml: Adds output instead of subtracting.
✘ +500 ml: Subtracts input from output.
✘ -200 ml: Forgets the vomit.'),
('Oncology · Pharmacology & Calculations', 'In 24 hours a patient received 2500 ml IV fluid and drank 800 ml. He passed 800 ml of urine and vomited 500 ml. What is the fluid balance?', '["+2000 ml", "+4600 ml", "+1700 ml", "-2000 ml"]'::jsonb, 0, '✔ +2000 ml: Balance = input − output = (2500 + 800) − (800 + 500) = +2000 ml — positive (more in than out). Accurate balance matters in hydration for cisplatin and TLS.

Why the other options are wrong:
✘ +4600 ml: Adds output instead of subtracting.
✘ +1700 ml: Ignores oral intake and other losses.
✘ -2000 ml: Subtracts input from output.'),
('Oncology · Pharmacology & Calculations', 'In 24 hours a patient received 3000 ml IV fluid and drank 300 ml. He passed 1200 ml of urine. What is the fluid balance?', '["+4500 ml", "+1800 ml", "+2100 ml", "-2100 ml"]'::jsonb, 2, '✔ +2100 ml: Balance = input − output = (3000 + 300) − (1200) = +2100 ml — positive (more in than out). Accurate balance matters in hydration for cisplatin and TLS.

Why the other options are wrong:
✘ +4500 ml: Adds output instead of subtracting.
✘ +1800 ml: Ignores oral intake and other losses.
✘ -2100 ml: Subtracts input from output.'),
('Oncology · Pharmacology & Calculations', 'In 24 hours a patient received 3000 ml IV fluid and drank 800 ml. He passed 800 ml of urine. What is the fluid balance?', '["-3000 ml", "+3000 ml", "+4600 ml", "+2200 ml"]'::jsonb, 1, '✔ +3000 ml: Balance = input − output = (3000 + 800) − (800) = +3000 ml — positive (more in than out). Accurate balance matters in hydration for cisplatin and TLS.

Why the other options are wrong:
✘ +4600 ml: Adds output instead of subtracting.
✘ +2200 ml: Ignores oral intake and other losses.
✘ -3000 ml: Subtracts input from output.'),
('Oncology · Pharmacology & Calculations', 'In 24 hours a patient received 1500 ml IV fluid and drank 300 ml. He passed 1500 ml of urine and vomited 200 ml. What is the fluid balance?', '["-100 ml", "0 ml", "+3500 ml", "+100 ml"]'::jsonb, 3, '✔ +100 ml: Balance = input − output = (1500 + 300) − (1500 + 200) = +100 ml — positive (more in than out). Accurate balance matters in hydration for cisplatin and TLS.

Why the other options are wrong:
✘ +3500 ml: Adds output instead of subtracting.
✘ 0 ml: Ignores oral intake and other losses.
✘ -100 ml: Subtracts input from output.'),
('Oncology · Pharmacology & Calculations', 'In 24 hours a patient received 2000 ml IV fluid and drank 500 ml. He passed 800 ml of urine and vomited 300 ml. What is the fluid balance?', '["+3600 ml", "+1400 ml", "+1200 ml", "-1400 ml"]'::jsonb, 1, '✔ +1400 ml: Balance = input − output = (2000 + 500) − (800 + 300) = +1400 ml — positive (more in than out). Accurate balance matters in hydration for cisplatin and TLS.

Why the other options are wrong:
✘ +3600 ml: Adds output instead of subtracting.
✘ +1200 ml: Ignores oral intake and other losses.
✘ -1400 ml: Subtracts input from output.'),
('Oncology · Pharmacology & Calculations', 'In 24 hours a patient received 2500 ml IV fluid and drank 500 ml. He passed 800 ml of urine. What is the fluid balance?', '["+1700 ml", "-2200 ml", "+2200 ml", "+3800 ml"]'::jsonb, 2, '✔ +2200 ml: Balance = input − output = (2500 + 500) − (800) = +2200 ml — positive (more in than out). Accurate balance matters in hydration for cisplatin and TLS.

Why the other options are wrong:
✘ +3800 ml: Adds output instead of subtracting.
✘ +1700 ml: Ignores oral intake and other losses.
✘ -2200 ml: Subtracts input from output.'),
('Oncology · Pharmacology & Calculations', 'In 24 hours a patient received 1000 ml IV fluid and drank 300 ml. He passed 2000 ml of urine and vomited 200 ml. What is the fluid balance?', '["-900 ml", "+3500 ml", "-1000 ml", "+900 ml"]'::jsonb, 0, '✔ -900 ml: Balance = input − output = (1000 + 300) − (2000 + 200) = -900 ml — negative (more out than in). Accurate balance matters in hydration for cisplatin and TLS.

Why the other options are wrong:
✘ +3500 ml: Adds output instead of subtracting.
✘ -1000 ml: Ignores oral intake and other losses.
✘ +900 ml: Subtracts input from output.'),
('Oncology · Pharmacology & Calculations', 'In 24 hours a patient received 2000 ml IV fluid and drank 500 ml. He passed 800 ml of urine and vomited 500 ml. What is the fluid balance?', '["-1200 ml", "+1200 ml", "+3800 ml", "+1700 ml"]'::jsonb, 1, '✔ +1200 ml: Balance = input − output = (2000 + 500) − (800 + 500) = +1200 ml — positive (more in than out). Accurate balance matters in hydration for cisplatin and TLS.

Why the other options are wrong:
✘ +3800 ml: Adds output instead of subtracting.
✘ -1200 ml: Subtracts input from output.
✘ +1700 ml: Forgets the vomit.'),
('Oncology · Pharmacology & Calculations', 'In 24 hours a patient received 2000 ml IV fluid and drank 300 ml. He passed 2500 ml of urine. What is the fluid balance?', '["+200 ml", "+4800 ml", "-500 ml", "-200 ml"]'::jsonb, 3, '✔ -200 ml: Balance = input − output = (2000 + 300) − (2500) = -200 ml — negative (more out than in). Accurate balance matters in hydration for cisplatin and TLS.

Why the other options are wrong:
✘ +4800 ml: Adds output instead of subtracting.
✘ -500 ml: Ignores oral intake and other losses.
✘ +200 ml: Subtracts input from output.'),
('Oncology · Pharmacology & Calculations', 'In 24 hours a patient received 2000 ml IV fluid and drank 1000 ml. He passed 800 ml of urine and vomited 300 ml. What is the fluid balance?', '["+1200 ml", "-1900 ml", "+1900 ml", "+4100 ml"]'::jsonb, 2, '✔ +1900 ml: Balance = input − output = (2000 + 1000) − (800 + 300) = +1900 ml — positive (more in than out). Accurate balance matters in hydration for cisplatin and TLS.

Why the other options are wrong:
✘ +4100 ml: Adds output instead of subtracting.
✘ +1200 ml: Ignores oral intake and other losses.
✘ -1900 ml: Subtracts input from output.'),
('Oncology · Pharmacology & Calculations', 'In 24 hours a patient received 1500 ml IV fluid and drank 800 ml. He passed 2500 ml of urine and vomited 200 ml. What is the fluid balance?', '["-400 ml", "+400 ml", "-1000 ml", "+5000 ml"]'::jsonb, 0, '✔ -400 ml: Balance = input − output = (1500 + 800) − (2500 + 200) = -400 ml — negative (more out than in). Accurate balance matters in hydration for cisplatin and TLS.

Why the other options are wrong:
✘ +5000 ml: Adds output instead of subtracting.
✘ -1000 ml: Ignores oral intake and other losses.
✘ +400 ml: Subtracts input from output.'),
('Oncology · Pharmacology & Calculations', 'In 24 hours a patient received 3000 ml IV fluid and drank 500 ml. He passed 1500 ml of urine and vomited 200 ml. What is the fluid balance?', '["+1500 ml", "+5200 ml", "+1800 ml", "-1800 ml"]'::jsonb, 2, '✔ +1800 ml: Balance = input − output = (3000 + 500) − (1500 + 200) = +1800 ml — positive (more in than out). Accurate balance matters in hydration for cisplatin and TLS.

Why the other options are wrong:
✘ +5200 ml: Adds output instead of subtracting.
✘ +1500 ml: Ignores oral intake and other losses.
✘ -1800 ml: Subtracts input from output.');

insert into public.questions (id, topic, source, q, opts, ans_idx, exp, category, category_icon, is_active, is_legacy, programme)
select (select coalesce(max(id), 0) from public.questions) + row_number() over (order by d.n),
       d.category, 'Oncology Nursing Practice Bank 6 (Dec 2026)', d.q, d.opts, d.ans_idx, d.exp, d.category, '', true, false, 'onc'
  from pn_new d
 where not exists (
   select 1 from public.questions y
    where y.programme = 'onc' and y.q = d.q
 );

select count(*) as oncology_questions_batch_6
  from public.questions
 where programme = 'onc' and source = 'Oncology Nursing Practice Bank 6 (Dec 2026)';

commit;
