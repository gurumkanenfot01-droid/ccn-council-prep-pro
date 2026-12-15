-- Oncology Nursing: practice questions batch 8 (cancers in depth, chemotherapy care, side effects, immunotherapy emergencies, palliative care, ethics and research, care planning, children's and blood cancers, transplant, central lines and nutrition, safe handling, epidemiology)
-- (141 questions). Each explanation says why the right answer is right and why each wrong option is wrong.
-- Run in the Supabase SQL editor. Safe to run more than once: a question already in the
-- Oncology bank (same wording) is skipped. Only the Oncology Nursing app sees these.
--   Oncology · Cancer Biology & Epidemiology: 10
--   Oncology · Chemotherapy & Safe Handling: 12
--   Oncology · Common Cancers: 24
--   Oncology · Haematological Cancers & Transplant: 8
--   Oncology · Nursing Process, Management & Infection Control: 9
--   Oncology · Oncologic Emergencies: 9
--   Oncology · Paediatric Oncology: 9
--   Oncology · Palliative & End-of-Life Care: 11
--   Oncology · Pharmacology & Calculations: 6
--   Oncology · Prevention, Screening & Diagnosis: 10
--   Oncology · Psychosocial Care, Ethics & Research: 10
--   Oncology · Radiotherapy, Surgery & Other Treatments: 6
--   Oncology · Side Effects & Symptom Management: 11
--   Oncology · Vascular Access & Nutrition: 6
set lock_timeout = '10s';
begin;
create temporary table pn_new (n serial, category text, q text, opts jsonb, ans_idx int, exp text) on commit drop;
insert into pn_new (category, q, opts, ans_idx, exp) values
('Oncology · Common Cancers', 'Ductal carcinoma in situ (DCIS) of the breast means', '["Cancer cells confined within the milk ducts without invasion through the basement membrane", "Cancer that has spread to the liver", "Infection of the ducts", "A benign cyst"]'::jsonb, 0, '✔ Cancer cells confined within the milk ducts without invasion through the basement membrane: It is often found on mammography and is highly curable.

Why the other options are wrong:
✘ Cancer that has spread to the liver: That is metastatic disease.
✘ A benign cyst: DCIS is non-invasive cancer.
✘ Infection of the ducts: That is mastitis.'),
('Oncology · Common Cancers', 'The breast cancer patient''s lymph node status is important because', '["Node involvement is one of the strongest predictors of prognosis and guides chemotherapy and radiotherapy", "It determines hair colour", "It is never relevant", "It replaces receptor testing"]'::jsonb, 0, '✔ Node involvement is one of the strongest predictors of prognosis and guides chemotherapy and radiotherapy: It is assessed by sentinel node biopsy or axillary surgery.

Why the other options are wrong:
✘ It determines hair colour: Not relevant.
✘ It is never relevant: It is very relevant.
✘ It replaces receptor testing: Both are needed.'),
('Oncology · Common Cancers', 'A woman with HER2-positive breast cancer on trastuzumab reports breathlessness and ankle swelling. The nurse should', '["Tell her it is normal tiredness", "Report it urgently as possible heart failure, which needs an echocardiogram", "Give a laxative", "Increase the trastuzumab dose"]'::jsonb, 1, '✔ Report it urgently as possible heart failure, which needs an echocardiogram: Trastuzumab can reduce heart function.

Why the other options are wrong:
✘ Tell her it is normal tiredness: Must be assessed.
✘ Increase the trastuzumab dose: Not appropriate.
✘ Give a laxative: Not relevant.'),
('Oncology · Common Cancers', 'The FIGO staging system is used for', '["Leukaemia", "Gynaecological cancers such as cervix, ovary and endometrium", "Prostate cancer grading", "Lymphoma"]'::jsonb, 1, '✔ Gynaecological cancers such as cervix, ovary and endometrium: Stage guides surgery versus chemoradiation.

Why the other options are wrong:
✘ Lymphoma: Uses Ann Arbor/Lugano.
✘ Prostate cancer grading: Uses Gleason.
✘ Leukaemia: Uses different classifications.'),
('Oncology · Common Cancers', 'Common side effects of pelvic chemoradiation for cervical cancer include', '["Weight gain only", "Hearing improvement", "Diarrhoea, cystitis, fatigue, low blood counts and nausea", "Hair loss on the scalp"]'::jsonb, 2, '✔ Diarrhoea, cystitis, fatigue, low blood counts and nausea: Hydration, antiemetics and skin and perineal care help.

Why the other options are wrong:
✘ Hair loss on the scalp: Not from pelvic radiotherapy.
✘ Hearing improvement: Not correct.
✘ Weight gain only: Not typical.'),
('Oncology · Common Cancers', 'Ascites, a pelvic mass and omental "cake" on CT in a woman with raised CA-125 suggest', '["Fibroids only", "Advanced ovarian cancer", "Appendicitis", "Pregnancy"]'::jsonb, 1, '✔ Advanced ovarian cancer: Diagnosis is confirmed by biopsy or at surgery.

Why the other options are wrong:
✘ Pregnancy: Not this picture.
✘ Fibroids only: Not with omental cake.
✘ Appendicitis: Not this picture.'),
('Oncology · Common Cancers', 'Prostate cancer in a man with a PSA of 250 ng/ml and back pain is most likely', '["Confined to the prostate only", "Metastatic, usually to bone", "Benign enlargement only", "Prostatitis only"]'::jsonb, 1, '✔ Metastatic, usually to bone: A bone scan is needed; hormone therapy is the mainstay.

Why the other options are wrong:
✘ Confined to the prostate only: Very high PSA suggests spread.
✘ Benign enlargement only: PSA this high is not typical.
✘ Prostatitis only: Not usually this high.'),
('Oncology · Common Cancers', 'Seminoma is a type of', '["Testicular germ cell tumour that is very sensitive to radiotherapy and chemotherapy", "Skin cancer", "Leukaemia", "Bladder cancer"]'::jsonb, 0, '✔ Testicular germ cell tumour that is very sensitive to radiotherapy and chemotherapy: Cure rates are very high.

Why the other options are wrong:
✘ Skin cancer: Not correct.
✘ Bladder cancer: Not correct.
✘ Leukaemia: Not correct.'),
('Oncology · Common Cancers', 'A patient with renal cell carcinoma may present with a varicocele on the left side because', '["The tumour can obstruct the left renal vein, into which the left testicular vein drains", "Of tight clothing only", "The tumour spreads to the hair", "Of hernia only"]'::jsonb, 0, '✔ The tumour can obstruct the left renal vein, into which the left testicular vein drains: A new left varicocele in an adult needs investigation.

Why the other options are wrong:
✘ The tumour spreads to the hair: Not correct.
✘ Of tight clothing only: Not the cause here.
✘ Of hernia only: Not the cause here.'),
('Oncology · Common Cancers', 'Neoadjuvant chemoradiotherapy before surgery is commonly used in', '["Fibroadenoma", "Basal cell carcinoma", "Locally advanced rectal cancer", "Early thyroid cancer"]'::jsonb, 2, '✔ Locally advanced rectal cancer: It shrinks the tumour and reduces local recurrence.

Why the other options are wrong:
✘ Basal cell carcinoma: Not used.
✘ Early thyroid cancer: Not used.
✘ Fibroadenoma: Benign.'),
('Oncology · Common Cancers', 'Following a colostomy, the patient should be advised that', '["Fruit is banned forever", "Most normal foods can be eaten; gas-producing foods may increase wind, and fluids prevent constipation", "Water must be restricted", "Only liquids can ever be eaten"]'::jsonb, 1, '✔ Most normal foods can be eaten; gas-producing foods may increase wind, and fluids prevent constipation: Diet is adjusted individually.

Why the other options are wrong:
✘ Only liquids can ever be eaten: Not correct.
✘ Fruit is banned forever: Not correct.
✘ Water must be restricted: Can cause constipation.'),
('Oncology · Common Cancers', 'A patient with a liver tumour and cirrhosis is at risk of bleeding because', '["Liver disease thickens blood", "Liver tumours cause high platelets", "Bleeding is unrelated to the liver", "The liver makes clotting factors and portal hypertension causes varices"]'::jsonb, 3, '✔ The liver makes clotting factors and portal hypertension causes varices: Check clotting before procedures.

Why the other options are wrong:
✘ Liver tumours cause high platelets: Not usually.
✘ Liver disease thickens blood: Not correct.
✘ Bleeding is unrelated to the liver: Not correct.'),
('Oncology · Common Cancers', 'Oral cancer is strongly linked with chewing', '["Sugar-free gum", "Kola nut alone, proven as a major cause", "Tobacco and betel quid (areca nut)", "Bread"]'::jsonb, 2, '✔ Tobacco and betel quid (areca nut): These cause leukoplakia and submucous fibrosis.

Why the other options are wrong:
✘ Sugar-free gum: Not linked.
✘ Bread: Not linked.
✘ Kola nut alone, proven as a major cause: Evidence is limited compared with tobacco and areca.'),
('Oncology · Common Cancers', 'After a hemiglossectomy for tongue cancer, a key nursing priority is', '["Avoiding mouth care", "Lying flat at all times", "Airway protection, swallowing assessment and safe nutrition, often via a feeding tube", "Encouraging solid food immediately"]'::jsonb, 2, '✔ Airway protection, swallowing assessment and safe nutrition, often via a feeding tube: Speech therapy supports speech and swallowing.

Why the other options are wrong:
✘ Encouraging solid food immediately: Risk of aspiration.
✘ Lying flat at all times: Increases aspiration.
✘ Avoiding mouth care: Mouth care prevents infection.'),
('Oncology · Common Cancers', 'Lung cancer patients with malignant pleural effusion may have pleurodesis to', '["Stick the pleural layers together so fluid cannot re-accumulate", "Drain the bladder", "Deliver chemotherapy to the brain", "Remove the lung"]'::jsonb, 0, '✔ Stick the pleural layers together so fluid cannot re-accumulate: Talc is commonly used; it causes pain and fever.

Why the other options are wrong:
✘ Remove the lung: That is pneumonectomy.
✘ Deliver chemotherapy to the brain: Not correct.
✘ Drain the bladder: Not correct.'),
('Oncology · Common Cancers', 'A skin cancer on the face is often treated with', '["Herbal paste that burns the skin", "Surgical excision with clear margins, or radiotherapy where surgery is difficult", "Ignoring it", "Antibiotics only"]'::jsonb, 1, '✔ Surgical excision with clear margins, or radiotherapy where surgery is difficult: Early treatment gives excellent results.

Why the other options are wrong:
✘ Antibiotics only: Not effective.
✘ Herbal paste that burns the skin: Dangerous.
✘ Ignoring it: Can destroy local tissue.'),
('Oncology · Common Cancers', 'The CD4 count is relevant in a patient with Kaposi sarcoma because', '["Low CD4 indicates severe immune suppression and influences treatment and prognosis", "It measures tumour size", "It is a tumour marker for breast cancer", "It counts red cells"]'::jsonb, 0, '✔ Low CD4 indicates severe immune suppression and influences treatment and prognosis: ART raises CD4 and often shrinks lesions.

Why the other options are wrong:
✘ It measures tumour size: Not correct.
✘ It counts red cells: Not correct.
✘ It is a tumour marker for breast cancer: Not correct.'),
('Oncology · Common Cancers', 'Childhood Hodgkin lymphoma treatment aims to minimise long-term effects by', '["Using only antibiotics", "Adjusting chemotherapy and radiotherapy according to response on PET scans", "Avoiding all treatment", "Giving the maximum possible radiation to all"]'::jsonb, 1, '✔ Adjusting chemotherapy and radiotherapy according to response on PET scans: This reduces late heart, lung and fertility damage and second cancers.

Why the other options are wrong:
✘ Giving the maximum possible radiation to all: Increases late effects.
✘ Avoiding all treatment: The disease is fatal untreated.
✘ Using only antibiotics: Not effective.'),
('Oncology · Prevention, Screening & Diagnosis', 'Cervical cancer can largely be prevented because', '["It is always hereditary", "It has a long pre-cancerous phase that can be detected and treated, and its main cause (HPV) can be prevented by vaccination", "It only occurs in old age", "It has no warning signs ever"]'::jsonb, 1, '✔ It has a long pre-cancerous phase that can be detected and treated, and its main cause (HPV) can be prevented by vaccination: This is why WHO aims for elimination.

Why the other options are wrong:
✘ It only occurs in old age: Not correct.
✘ It is always hereditary: Not correct.
✘ It has no warning signs ever: Screening detects pre-cancer.'),
('Oncology · Prevention, Screening & Diagnosis', 'The breast clinical examination should include', '["Inspection in different positions, palpation of all quadrants, nipple, axilla and supraclavicular area", "Only the painful side", "Only the armpit", "Only the nipple"]'::jsonb, 0, '✔ Inspection in different positions, palpation of all quadrants, nipple, axilla and supraclavicular area: Both breasts are examined.

Why the other options are wrong:
✘ Only the nipple: Incomplete.
✘ Only the painful side: Both sides.
✘ Only the armpit: Incomplete.'),
('Oncology · Prevention, Screening & Diagnosis', 'Breast cancer early detection programmes in low-resource settings rely mostly on', '["Waiting for symptoms of spread", "Breast awareness and clinical breast examination, with referral pathways to diagnostic centres", "Blood tests only", "Mammography every month for all women"]'::jsonb, 1, '✔ Breast awareness and clinical breast examination, with referral pathways to diagnostic centres: Mammography is limited in availability.

Why the other options are wrong:
✘ Mammography every month for all women: Not feasible or recommended.
✘ Blood tests only: Not reliable.
✘ Waiting for symptoms of spread: Too late.'),
('Oncology · Prevention, Screening & Diagnosis', 'The best initial imaging for a palpable breast lump in a 30-year-old woman is', '["Breast ultrasound", "Bone scan", "MRI of the brain", "Chest X-ray"]'::jsonb, 0, '✔ Breast ultrasound: Dense young breast tissue makes mammography less useful.

Why the other options are wrong:
✘ Chest X-ray: Not appropriate.
✘ Bone scan: Not appropriate.
✘ MRI of the brain: Not appropriate.'),
('Oncology · Prevention, Screening & Diagnosis', 'A biopsy shows "adenocarcinoma of unknown primary" in the liver. Further tests aim to', '["Treat it as a liver infection", "Prove the cancer is benign", "Find the original site using imaging, endoscopy and immunohistochemistry, because treatment depends on it", "Avoid any further testing always"]'::jsonb, 2, '✔ Find the original site using imaging, endoscopy and immunohistochemistry, because treatment depends on it: Some primaries are never found.

Why the other options are wrong:
✘ Prove the cancer is benign: It is malignant.
✘ Treat it as a liver infection: Not correct.
✘ Avoid any further testing always: Tests guide treatment if patient is fit.'),
('Oncology · Cancer Biology & Epidemiology', 'Smoking causes cancer through', '["Carcinogens in tobacco smoke that damage DNA in many organs", "Vitamin overdose", "Infection with HPV only", "Only bad breath"]'::jsonb, 0, '✔ Carcinogens in tobacco smoke that damage DNA in many organs: Stopping smoking at any age reduces risk.

Why the other options are wrong:
✘ Only bad breath: Not the mechanism.
✘ Vitamin overdose: Not correct.
✘ Infection with HPV only: Not the main mechanism.'),
('Oncology · Cancer Biology & Epidemiology', 'Second-hand (passive) smoking increases the risk of', '["Better lung function", "Lung cancer and heart disease in non-smokers", "Nothing at all", "Only hair loss"]'::jsonb, 1, '✔ Lung cancer and heart disease in non-smokers: Smoke-free homes and public places protect others.

Why the other options are wrong:
✘ Nothing at all: Not correct.
✘ Only hair loss: Not correct.
✘ Better lung function: Not correct.'),
('Oncology · Cancer Biology & Epidemiology', 'Physical activity reduces the risk of', '["None", "All cancers to zero", "Colon, breast and endometrial cancers", "Only skin cancer"]'::jsonb, 2, '✔ Colon, breast and endometrial cancers: Aim for at least 150 minutes of moderate activity per week.

Why the other options are wrong:
✘ All cancers to zero: Reduces, not eliminates.
✘ Only skin cancer: Not the main effect.
✘ None: It is protective.'),
('Oncology · Cancer Biology & Epidemiology', 'Epigenetic changes in cancer are', '["Mutations in the DNA sequence", "Changes in blood groups", "Infections of genes", "Changes in gene activity without changes in DNA sequence, such as DNA methylation"]'::jsonb, 3, '✔ Changes in gene activity without changes in DNA sequence, such as DNA methylation: Some drugs target these changes.

Why the other options are wrong:
✘ Mutations in the DNA sequence: Those are genetic changes.
✘ Infections of genes: Not correct.
✘ Changes in blood groups: Not correct.'),
('Oncology · Chemotherapy & Safe Handling', 'The patient''s weight has dropped 8% since the last cycle. Before chemotherapy the nurse should', '["Cancel treatment permanently", "Double the dose to compensate", "Recalculate the BSA and inform the prescriber, as the dose may need adjustment", "Give the same dose without comment"]'::jsonb, 2, '✔ Recalculate the BSA and inform the prescriber, as the dose may need adjustment: Many units recalculate if weight changes by 5–10%.

Why the other options are wrong:
✘ Give the same dose without comment: May overdose.
✘ Double the dose to compensate: Dangerous.
✘ Cancel treatment permanently: Not the nurse''s decision.'),
('Oncology · Chemotherapy & Safe Handling', 'Antiemetics should be given before chemotherapy because', '["They make chemotherapy work better", "They reduce hair loss", "Preventing nausea is more effective than treating it once it starts", "They are required by law"]'::jsonb, 2, '✔ Preventing nausea is more effective than treating it once it starts: Timing as per protocol, often 30–60 minutes before.

Why the other options are wrong:
✘ They make chemotherapy work better: Not correct.
✘ They reduce hair loss: Not correct.
✘ They are required by law: Not the reason.'),
('Oncology · Chemotherapy & Safe Handling', 'A patient receiving chemotherapy in the day unit says, "I feel strange, my throat feels tight." The nurse should FIRST', '["Tell her to relax and continue", "Finish the bag quickly", "Stop the infusion and assess airway, breathing and circulation", "Leave to find the doctor without stopping the infusion"]'::jsonb, 2, '✔ Stop the infusion and assess airway, breathing and circulation: Throat tightness may be early anaphylaxis.

Why the other options are wrong:
✘ Finish the bag quickly: Dangerous.
✘ Tell her to relax and continue: Dangerous.
✘ Leave to find the doctor without stopping the infusion: Stop the infusion first.'),
('Oncology · Chemotherapy & Safe Handling', 'Chemotherapy administration documentation should include', '["Only the patient''s name", "Only the nurse''s signature", "Drug, dose, route, time started and finished, site, batch, checks performed, reactions and patient education", "Nothing if the patient was fine"]'::jsonb, 2, '✔ Drug, dose, route, time started and finished, site, batch, checks performed, reactions and patient education: It is a legal record.

Why the other options are wrong:
✘ Only the patient''s name: Incomplete.
✘ Only the nurse''s signature: Incomplete.
✘ Nothing if the patient was fine: Always document.'),
('Oncology · Chemotherapy & Safe Handling', 'Which drug must be protected from light during infusion?', '["Paracetamol IV", "Normal saline", "Dacarbazine", "Glucose 5%"]'::jsonb, 2, '✔ Dacarbazine: Light breaks down the drug and increases vein pain; use light-protective covers.

Why the other options are wrong:
✘ Normal saline: Not needed.
✘ Glucose 5%: Not needed.
✘ Paracetamol IV: Not needed.'),
('Oncology · Chemotherapy & Safe Handling', 'A patient asks why he must drink 2–3 litres of fluid daily after cyclophosphamide. The nurse explains that', '["Fluids cure the cancer faster", "Fluids increase hair growth", "Fluids dilute toxic metabolites in the bladder and reduce the risk of haemorrhagic cystitis", "It prevents nausea completely"]'::jsonb, 2, '✔ Fluids dilute toxic metabolites in the bladder and reduce the risk of haemorrhagic cystitis: Empty the bladder frequently, including at night.

Why the other options are wrong:
✘ Fluids increase hair growth: Not correct.
✘ Fluids cure the cancer faster: Not correct.
✘ It prevents nausea completely: Not the reason.'),
('Oncology · Chemotherapy & Safe Handling', 'Pregnancy testing before chemotherapy is done for women of childbearing age because', '["Many cytotoxic drugs can harm the fetus, especially in the first trimester", "It is a hospital fee requirement", "Pregnancy makes chemotherapy unnecessary", "It is a tumour marker"]'::jsonb, 0, '✔ Many cytotoxic drugs can harm the fetus, especially in the first trimester: Contraception is advised during treatment.

Why the other options are wrong:
✘ Pregnancy makes chemotherapy unnecessary: Not correct.
✘ It is a tumour marker: Not in this context.
✘ It is a hospital fee requirement: Not the reason.'),
('Oncology · Side Effects & Symptom Management', 'A patient on oxaliplatin feels throat tightness when drinking cold water. This is', '["Anaphylaxis needing adrenaline always", "Cold-induced laryngopharyngeal dysaesthesia, a known oxaliplatin effect", "Tonsillitis", "Thyroid cancer"]'::jsonb, 1, '✔ Cold-induced laryngopharyngeal dysaesthesia, a known oxaliplatin effect: Advise warm drinks for several days after treatment; it is not an allergy.

Why the other options are wrong:
✘ Anaphylaxis needing adrenaline always: Assess, but this is typical oxaliplatin neurotoxicity.
✘ Tonsillitis: Not the cause.
✘ Thyroid cancer: Not the cause.'),
('Oncology · Side Effects & Symptom Management', 'Taste and smell changes may cause food aversion. A useful strategy is', '["Eating only spicy food", "Eating hot strong-smelling food during the infusion", "Fasting for a week", "Eating cold or room-temperature food, which has less smell, and avoiding favourite foods on chemotherapy days"]'::jsonb, 3, '✔ Eating cold or room-temperature food, which has less smell, and avoiding favourite foods on chemotherapy days: This prevents learned aversions.

Why the other options are wrong:
✘ Eating hot strong-smelling food during the infusion: May cause aversion.
✘ Fasting for a week: Leads to malnutrition.
✘ Eating only spicy food: May irritate the mouth.'),
('Oncology · Side Effects & Symptom Management', 'A patient with severe fatigue and Hb 7.2 g/dl, breathless on minimal exertion, will most likely need', '["Platelets", "Iron tablets only and discharge", "More exercise", "A red cell transfusion as prescribed"]'::jsonb, 3, '✔ A red cell transfusion as prescribed: Symptomatic anaemia impairs quality of life and treatment tolerance.

Why the other options are wrong:
✘ Iron tablets only and discharge: Too slow for symptomatic anaemia.
✘ More exercise: Not appropriate now.
✘ Platelets: Not indicated for anaemia.'),
('Oncology · Side Effects & Symptom Management', 'Radiation dermatitis grade 1 (faint redness) is best managed with', '["Scrubbing the area", "Steroid injections", "Stopping radiotherapy immediately", "Gentle washing and a plain moisturiser as recommended by the unit"]'::jsonb, 3, '✔ Gentle washing and a plain moisturiser as recommended by the unit: Avoid perfumes and friction.

Why the other options are wrong:
✘ Steroid injections: Not needed.
✘ Stopping radiotherapy immediately: Not needed for grade 1.
✘ Scrubbing the area: Worsens it.'),
('Oncology · Side Effects & Symptom Management', 'A patient with lymphoedema of the arm develops a hot, red, swollen arm and fever. This suggests', '["Cellulitis, which needs prompt antibiotics", "Normal lymphoedema", "Allergy to the sleeve only", "Cancer recurrence only"]'::jsonb, 0, '✔ Cellulitis, which needs prompt antibiotics: Lymphoedema increases the risk of infection.

Why the other options are wrong:
✘ Normal lymphoedema: Not with fever and redness.
✘ Allergy to the sleeve only: Must exclude infection.
✘ Cancer recurrence only: Infection is likely.'),
('Oncology · Side Effects & Symptom Management', 'Hair regrowth after chemotherapy may be', '["Never possible", "Only on the face", "A different colour or texture (curly or thinner) at first", "Always identical immediately"]'::jsonb, 2, '✔ A different colour or texture (curly or thinner) at first: Changes often settle with time.

Why the other options are wrong:
✘ Never possible: Usually regrows.
✘ Always identical immediately: Not always.
✘ Only on the face: Not correct.'),
('Oncology · Side Effects & Symptom Management', 'Sexual dysfunction after chemotherapy in men may include', '["Breast cancer always", "No changes ever", "Erectile difficulties, reduced libido and infertility", "Increased fertility always"]'::jsonb, 2, '✔ Erectile difficulties, reduced libido and infertility: Discuss sperm banking before treatment and refer for support.

Why the other options are wrong:
✘ Increased fertility always: Not correct.
✘ No changes ever: Changes are common.
✘ Breast cancer always: Not correct.'),
('Oncology · Oncologic Emergencies', 'A patient receiving high-dose IL-2 or some immunotherapies may develop capillary leak syndrome, which presents with', '["Hair growth", "Normal observations", "Weight gain, oedema, low blood pressure and low albumin", "Weight loss and high BP"]'::jsonb, 2, '✔ Weight gain, oedema, low blood pressure and low albumin: Monitor weight, fluid balance and BP closely.

Why the other options are wrong:
✘ Weight loss and high BP: Opposite.
✘ Hair growth: Not correct.
✘ Normal observations: Not this syndrome.'),
('Oncology · Oncologic Emergencies', 'Cytokine release syndrome after CAR-T or bispecific antibody therapy presents with', '["Constipation only", "Improved energy", "Fever, low blood pressure and low oxygen levels within days of treatment", "Hair loss only"]'::jsonb, 2, '✔ Fever, low blood pressure and low oxygen levels within days of treatment: It is graded and treated with tocilizumab and steroids.

Why the other options are wrong:
✘ Constipation only: Not typical.
✘ Hair loss only: Not typical.
✘ Improved energy: Not typical.'),
('Oncology · Oncologic Emergencies', 'A patient with a central line suddenly develops chest pain, breathlessness and a "mill-wheel" murmur during a line change. This suggests', '["Allergy to dressing", "Normal flushing sensation", "Anxiety only", "Air embolism"]'::jsonb, 3, '✔ Air embolism: Clamp, left lateral head-down, oxygen and emergency help.

Why the other options are wrong:
✘ Normal flushing sensation: Not normal.
✘ Anxiety only: Must act as an emergency.
✘ Allergy to dressing: Not correct.'),
('Oncology · Oncologic Emergencies', 'Hypokalaemia (low potassium) in an oncology patient may result from', '["Kidney failure", "Excess bananas", "Tumour lysis syndrome", "Vomiting, diarrhoea, steroids, diuretics or some drugs (e.g. cisplatin, amphotericin)"]'::jsonb, 3, '✔ Vomiting, diarrhoea, steroids, diuretics or some drugs (e.g. cisplatin, amphotericin): It can cause weakness and arrhythmias.

Why the other options are wrong:
✘ Tumour lysis syndrome: Causes high potassium.
✘ Kidney failure: Usually high potassium.
✘ Excess bananas: Raises potassium.'),
('Oncology · Oncologic Emergencies', 'A patient with hypercalcaemia should be encouraged to', '["Drink very little", "Stay in bed for weeks", "Take calcium supplements", "Drink plenty of fluids if able and mobilise as tolerated"]'::jsonb, 3, '✔ Drink plenty of fluids if able and mobilise as tolerated: Immobility increases bone calcium release.

Why the other options are wrong:
✘ Drink very little: Worsens dehydration.
✘ Stay in bed for weeks: Increases calcium.
✘ Take calcium supplements: Worsens it.'),
('Oncology · Oncologic Emergencies', 'Obstructive uropathy from pelvic tumours presents with', '["Reduced urine output, rising creatinine and loin pain", "Hair loss", "Excess urine output only", "Normal kidney function"]'::jsonb, 0, '✔ Reduced urine output, rising creatinine and loin pain: Nephrostomy or ureteric stents relieve the obstruction.

Why the other options are wrong:
✘ Excess urine output only: Not typical.
✘ Hair loss: Not related.
✘ Normal kidney function: Not correct.'),
('Oncology · Pharmacology & Calculations', 'Which statement about chemotherapy dosing in obese patients is CORRECT?', '["Most guidelines recommend using actual body weight to calculate BSA for curative treatment", "Always cap BSA at 1.5 m²", "Obese patients do not need chemotherapy", "Use ideal body weight in all cases"]'::jsonb, 0, '✔ Most guidelines recommend using actual body weight to calculate BSA for curative treatment: Arbitrary dose capping can reduce cure rates.

Why the other options are wrong:
✘ Always cap BSA at 1.5 m²: Not recommended routinely.
✘ Use ideal body weight in all cases: Not the usual recommendation.
✘ Obese patients do not need chemotherapy: Not correct.'),
('Oncology · Pharmacology & Calculations', 'An anthracycline lifetime cumulative dose is tracked because', '["Cardiotoxicity risk rises sharply above the limit", "It is not important", "It decreases nausea", "It increases hair growth"]'::jsonb, 0, '✔ Cardiotoxicity risk rises sharply above the limit: Record every dose in the patient''s record.

Why the other options are wrong:
✘ It increases hair growth: Not correct.
✘ It decreases nausea: Not correct.
✘ It is not important: It is very important.'),
('Oncology · Pharmacology & Calculations', '"Dose-dense" chemotherapy means', '["Giving drugs only at night", "Giving larger tablets", "Giving cycles closer together (e.g. every 2 weeks instead of 3), often with G-CSF support", "Stopping treatment early"]'::jsonb, 2, '✔ Giving cycles closer together (e.g. every 2 weeks instead of 3), often with G-CSF support: It can improve outcomes in some cancers.

Why the other options are wrong:
✘ Giving larger tablets: Not correct.
✘ Stopping treatment early: Not correct.
✘ Giving drugs only at night: Not correct.'),
('Oncology · Pharmacology & Calculations', 'The abbreviation "AUC" in carboplatin dosing stands for', '["Average unit cost", "Active urine concentration", "Area under the (concentration–time) curve, a measure of drug exposure", "Amount used per cycle"]'::jsonb, 2, '✔ Area under the (concentration–time) curve, a measure of drug exposure: The Calvert formula uses target AUC and GFR.

Why the other options are wrong:
✘ Amount used per cycle: Not correct.
✘ Active urine concentration: Not correct.
✘ Average unit cost: Not correct.'),
('Oncology · Pharmacology & Calculations', 'Tamoxifen''s effectiveness may be reduced by strong inhibitors of the enzyme CYP2D6, such as', '["Saline", "Vitamin K", "Paracetamol", "Some antidepressants (fluoxetine, paroxetine)"]'::jsonb, 3, '✔ Some antidepressants (fluoxetine, paroxetine): Check interactions; alternatives such as venlafaxine are used for hot flushes.

Why the other options are wrong:
✘ Paracetamol: No major interaction.
✘ Saline: No interaction.
✘ Vitamin K: Not relevant.'),
('Oncology · Pharmacology & Calculations', 'Imatinib should be taken', '["On an empty stomach lying flat", "Only when feeling unwell", "With food and a large glass of water, at the same time daily", "Crushed into hot drinks without advice"]'::jsonb, 2, '✔ With food and a large glass of water, at the same time daily: This reduces stomach upset; avoid grapefruit juice.

Why the other options are wrong:
✘ Only when feeling unwell: Must be taken daily.
✘ On an empty stomach lying flat: Causes irritation.
✘ Crushed into hot drinks without advice: Not advised.'),
('Oncology · Palliative & End-of-Life Care', 'Hyoscine butylbromide for respiratory secretions works best when', '["Started early, as soon as secretions are noticed", "Given only after secretions are very loud for hours", "Used with deep suction every hour", "Given orally to an unconscious patient"]'::jsonb, 0, '✔ Started early, as soon as secretions are noticed: It reduces new secretions but does not remove existing ones.

Why the other options are wrong:
✘ Given only after secretions are very loud for hours: Less effective late.
✘ Given orally to an unconscious patient: Cannot swallow.
✘ Used with deep suction every hour: Suction is distressing.'),
('Oncology · Palliative & End-of-Life Care', 'Hiccups, itch, nausea and drowsiness in a palliative patient with rising urea suggest', '["Hypoglycaemia only", "Normal ageing", "Uraemia (kidney failure)", "Hair loss"]'::jsonb, 2, '✔ Uraemia (kidney failure): Review drugs that accumulate, especially morphine.

Why the other options are wrong:
✘ Hypoglycaemia only: Different picture.
✘ Normal ageing: Not normal.
✘ Hair loss: Not related.'),
('Oncology · Palliative & End-of-Life Care', 'In palliative care, oxygen is MOST helpful when', '["The patient is dying peacefully with normal saturations", "The patient is hypoxic (low SpO₂)", "The patient is anxious with normal saturations only", "Every patient is given it routinely"]'::jsonb, 1, '✔ The patient is hypoxic (low SpO₂): For breathlessness without hypoxia, a fan and positioning work as well.

Why the other options are wrong:
✘ Every patient is given it routinely: Not always helpful.
✘ The patient is anxious with normal saturations only: A fan and reassurance are preferred.
✘ The patient is dying peacefully with normal saturations: Not necessary.'),
('Oncology · Palliative & End-of-Life Care', 'Mouth ulcers in a palliative patient that make eating painful may be relieved by', '["Topical anaesthetic gels or mouthwashes before meals, treating infection and soft bland food", "Ignoring them", "Spicy foods", "Alcohol rinses"]'::jsonb, 0, '✔ Topical anaesthetic gels or mouthwashes before meals, treating infection and soft bland food: Comfort is the goal.

Why the other options are wrong:
✘ Spicy foods: Worsen pain.
✘ Alcohol rinses: Sting and dry.
✘ Ignoring them: Reduce intake.'),
('Oncology · Palliative & End-of-Life Care', 'A patient asks for a "good death". In palliative care this usually includes', '["Dying alone", "Uncontrolled pain", "Maximum medical intervention in ICU for everyone", "Freedom from distressing symptoms, dignity, being with loved ones in the preferred place, and spiritual peace"]'::jsonb, 3, '✔ Freedom from distressing symptoms, dignity, being with loved ones in the preferred place, and spiritual peace: Ask each patient what it means to them.

Why the other options are wrong:
✘ Maximum medical intervention in ICU for everyone: Not what most patients want.
✘ Dying alone: Not usually wanted.
✘ Uncontrolled pain: Not acceptable.'),
('Oncology · Palliative & End-of-Life Care', 'Bereavement follow-up after a patient''s death may include', '["No contact ever again", "Sending the final hospital bill only", "A phone call or visit, information on grief, and referral for complicated grief", "Telling the family to forget the death quickly"]'::jsonb, 2, '✔ A phone call or visit, information on grief, and referral for complicated grief: Families appreciate continued contact.

Why the other options are wrong:
✘ Sending the final hospital bill only: Not supportive.
✘ No contact ever again: Misses support needs.
✘ Telling the family to forget the death quickly: Not helpful.'),
('Oncology · Palliative & End-of-Life Care', 'Palliative care for patients with heart failure, kidney failure or HIV is', '["Only for cancer patients", "Not allowed", "Only for children", "Equally appropriate as for cancer, based on need"]'::jsonb, 3, '✔ Equally appropriate as for cancer, based on need: Palliative care is for any life-limiting illness.

Why the other options are wrong:
✘ Not allowed: It is appropriate.
✘ Only for cancer patients: Not correct.
✘ Only for children: Not correct.'),
('Oncology · Palliative & End-of-Life Care', 'A nurse feels very sad after the death of a patient she cared for for months. This is', '["A normal response; she should seek support through debriefing and colleagues", "Rare among oncology nurses", "Unprofessional and must be hidden", "A sign she should leave nursing"]'::jsonb, 0, '✔ A normal response; she should seek support through debriefing and colleagues: Self-care prevents burnout.

Why the other options are wrong:
✘ Unprofessional and must be hidden: Normal human response.
✘ A sign she should leave nursing: Not correct.
✘ Rare among oncology nurses: Common.'),
('Oncology · Psychosocial Care, Ethics & Research', 'A woman delays breast cancer treatment because her husband has not given permission. The nurse should', '["Ignore her concerns", "Explain her right to decide about her own body, involve the husband if she wishes, and support her decision-making", "Refuse treatment until the husband signs", "Threaten her"]'::jsonb, 1, '✔ Explain her right to decide about her own body, involve the husband if she wishes, and support her decision-making: Autonomy belongs to the patient.

Why the other options are wrong:
✘ Refuse treatment until the husband signs: Not legally required for a competent adult.
✘ Ignore her concerns: Not supportive.
✘ Threaten her: Unethical.'),
('Oncology · Psychosocial Care, Ethics & Research', 'Adolescent and young adult (AYA) cancer patients have special needs including', '["Retirement planning", "Fertility, education, career, relationships and peer support", "No special needs", "Only toys"]'::jsonb, 1, '✔ Fertility, education, career, relationships and peer support: Dedicated AYA services help.

Why the other options are wrong:
✘ Only toys: Younger children.
✘ Retirement planning: Not relevant.
✘ No special needs: They have specific needs.'),
('Oncology · Psychosocial Care, Ethics & Research', 'A survivorship care plan should include', '["A treatment summary, possible late effects, follow-up schedule and healthy lifestyle advice", "Only the hospital bill", "Nothing in writing", "Only the next chemotherapy date"]'::jsonb, 0, '✔ A treatment summary, possible late effects, follow-up schedule and healthy lifestyle advice: It is shared with the patient and primary care.

Why the other options are wrong:
✘ Only the hospital bill: Not enough.
✘ Only the next chemotherapy date: Treatment has ended.
✘ Nothing in writing: Written plans help.'),
('Oncology · Psychosocial Care, Ethics & Research', 'Fear of cancer recurrence is', '["Rare", "Proof the cancer has returned", "Common in survivors and may cause anxiety around scans and new symptoms (\"scanxiety\")", "A sign of mental illness in all cases"]'::jsonb, 2, '✔ Common in survivors and may cause anxiety around scans and new symptoms ("scanxiety"): Support and clear follow-up plans help.

Why the other options are wrong:
✘ Rare: It is common.
✘ A sign of mental illness in all cases: Usually a normal reaction.
✘ Proof the cancer has returned: Not correct.'),
('Oncology · Psychosocial Care, Ethics & Research', 'In research, "informed consent" requires participants to', '["Pay to participate", "Agree because the doctor insists", "Not be told about risks", "Understand the study, its risks and benefits, and agree freely without coercion"]'::jsonb, 3, '✔ Understand the study, its risks and benefits, and agree freely without coercion: They can withdraw at any time.

Why the other options are wrong:
✘ Pay to participate: Not required.
✘ Agree because the doctor insists: Coercion.
✘ Not be told about risks: Unethical.'),
('Oncology · Psychosocial Care, Ethics & Research', 'A literature review in nursing research is used to', '["Summarise what is already known and identify gaps for the study", "Collect blood samples", "Replace ethics approval", "Give treatment"]'::jsonb, 0, '✔ Summarise what is already known and identify gaps for the study: It guides the research question and methods.

Why the other options are wrong:
✘ Collect blood samples: Not correct.
✘ Give treatment: Not correct.
✘ Replace ethics approval: Not correct.'),
('Oncology · Psychosocial Care, Ethics & Research', 'Evidence-based oncology nursing combines', '["The best research evidence, clinical expertise and patient preferences", "The cheapest option only", "Tradition only", "Personal opinion only"]'::jsonb, 0, '✔ The best research evidence, clinical expertise and patient preferences: All three guide decisions.

Why the other options are wrong:
✘ Tradition only: Not evidence-based.
✘ Personal opinion only: Not evidence-based.
✘ The cheapest option only: Not evidence-based.'),
('Oncology · Nursing Process, Management & Infection Control', 'An example of OBJECTIVE data is', '["\"I feel anxious\"", "Temperature 38.7 °C and platelet count 22 × 10⁹/L", "\"I am tired\"", "\"My mouth hurts\""]'::jsonb, 1, '✔ Temperature 38.7 °C and platelet count 22 × 10⁹/L: Objective data are measured or observed.

Why the other options are wrong:
✘ "I feel anxious": Subjective.
✘ "My mouth hurts": Subjective.
✘ "I am tired": Subjective.'),
('Oncology · Nursing Process, Management & Infection Control', 'A nursing diagnosis for a patient at risk of falls due to neuropathy and anaemia is', '["Risk for injury (falls) related to peripheral neuropathy and fatigue", "Fall", "Neuropathy", "Give a walking frame"]'::jsonb, 0, '✔ Risk for injury (falls) related to peripheral neuropathy and fatigue: Interventions include assistive devices and safe environment.

Why the other options are wrong:
✘ Neuropathy: A medical description.
✘ Give a walking frame: An intervention.
✘ Fall: Not a full diagnosis.'),
('Oncology · Nursing Process, Management & Infection Control', 'Intervention for "Risk for injury related to peripheral neuropathy" includes', '["Non-slip footwear, clear walkways, night lighting and checking water temperature", "Walking barefoot on wet floors", "Removing the call bell", "Hot water bottles on numb feet"]'::jsonb, 0, '✔ Non-slip footwear, clear walkways, night lighting and checking water temperature: Prevents falls and burns.

Why the other options are wrong:
✘ Walking barefoot on wet floors: Unsafe.
✘ Hot water bottles on numb feet: Burn risk.
✘ Removing the call bell: Unsafe.'),
('Oncology · Nursing Process, Management & Infection Control', 'The oncology ward should report a cluster of patients with the same multidrug-resistant organism to', '["The media first", "The infection prevention and control team", "Patients'' employers", "Nobody"]'::jsonb, 1, '✔ The infection prevention and control team: Early action prevents outbreaks.

Why the other options are wrong:
✘ Nobody: Unsafe.
✘ The media first: Not appropriate.
✘ Patients'' employers: Breach.'),
('Oncology · Nursing Process, Management & Infection Control', 'Isolation rooms for patients with infections such as MRSA require', '["No precautions", "Sharing equipment freely", "Contact precautions — gloves, aprons, dedicated equipment and hand hygiene", "Only masks"]'::jsonb, 2, '✔ Contact precautions — gloves, aprons, dedicated equipment and hand hygiene: Protects other vulnerable patients.

Why the other options are wrong:
✘ No precautions: Spreads infection.
✘ Sharing equipment freely: Spreads infection.
✘ Only masks: Not sufficient for contact spread.'),
('Oncology · Nursing Process, Management & Infection Control', 'A chemotherapy nurse educator plans training. The best way to confirm competence is', '["Years of service alone", "Supervised practice with a competency assessment, plus written knowledge checks", "Signing an attendance sheet only", "Watching a video once"]'::jsonb, 1, '✔ Supervised practice with a competency assessment, plus written knowledge checks: Competence is shown, not assumed.

Why the other options are wrong:
✘ Signing an attendance sheet only: Not proof.
✘ Watching a video once: Not enough.
✘ Years of service alone: Not proof.'),
('Oncology · Prevention, Screening & Diagnosis', 'Self-sampling for HPV testing can increase screening uptake because', '["It treats HPV", "It diagnoses breast cancer", "Women can collect a vaginal sample privately, reducing embarrassment and travel barriers", "It replaces vaccination"]'::jsonb, 2, '✔ Women can collect a vaginal sample privately, reducing embarrassment and travel barriers: Positive results still need follow-up.

Why the other options are wrong:
✘ It treats HPV: It does not treat.
✘ It replaces vaccination: Both are needed.
✘ It diagnoses breast cancer: Not correct.'),
('Oncology · Prevention, Screening & Diagnosis', 'A nurse doing community cancer education should begin by', '["Telling people their beliefs are foolish", "Giving the same lecture everywhere without adaptation", "Assessing the community''s knowledge, beliefs and languages", "Selling products"]'::jsonb, 2, '✔ Assessing the community''s knowledge, beliefs and languages: This tailors the message.

Why the other options are wrong:
✘ Giving the same lecture everywhere without adaptation: Less effective.
✘ Telling people their beliefs are foolish: Alienates.
✘ Selling products: Unethical.'),
('Oncology · Prevention, Screening & Diagnosis', 'Early warning signs of childhood cancer can be remembered by health workers as', '["Normal colds", "Teething pain only", "Persistent unexplained fever, pallor, bruising, lumps, white eye reflex, bone pain, headache with vomiting and weight loss", "Mild nappy rash"]'::jsonb, 2, '✔ Persistent unexplained fever, pallor, bruising, lumps, white eye reflex, bone pain, headache with vomiting and weight loss: Prompt referral saves lives.

Why the other options are wrong:
✘ Teething pain only: Not a cancer sign.
✘ Normal colds: Not specific.
✘ Mild nappy rash: Not a cancer sign.'),
('Oncology · Radiotherapy, Surgery & Other Treatments', 'CAR-T cell therapy is', '["A surgical stent", "A type of chemotherapy tablet", "A radiotherapy machine", "A treatment where a patient''s own T cells are genetically modified to attack cancer cells, then infused back"]'::jsonb, 3, '✔ A treatment where a patient''s own T cells are genetically modified to attack cancer cells, then infused back: It is used in some leukaemias and lymphomas.

Why the other options are wrong:
✘ A type of chemotherapy tablet: Not correct.
✘ A radiotherapy machine: Not correct.
✘ A surgical stent: Not correct.'),
('Oncology · Radiotherapy, Surgery & Other Treatments', 'Hormone therapy for prostate cancer can cause bone thinning, so patients should be advised to', '["Smoke more", "Take calcium and vitamin D as advised, exercise and have bone density checks", "Avoid all exercise", "Drink more alcohol"]'::jsonb, 1, '✔ Take calcium and vitamin D as advised, exercise and have bone density checks: Bisphosphonates may be prescribed.

Why the other options are wrong:
✘ Avoid all exercise: Weakens bones.
✘ Drink more alcohol: Weakens bones.
✘ Smoke more: Weakens bones.'),
('Oncology · Radiotherapy, Surgery & Other Treatments', 'A patient after mastectomy with immediate implant reconstruction should report', '["Hair regrowth", "Mild tiredness only", "Increasing swelling, redness, fever or fluid leakage from the wound", "Normal appetite"]'::jsonb, 2, '✔ Increasing swelling, redness, fever or fluid leakage from the wound: These suggest infection or implant problems.

Why the other options are wrong:
✘ Mild tiredness only: Common, less urgent.
✘ Normal appetite: Not a problem.
✘ Hair regrowth: Not related.'),
('Oncology · Radiotherapy, Surgery & Other Treatments', 'Total laryngectomy patients must be protected from', '["Sunlight", "Water entering the stoma during washing and swimming", "Eating", "Speaking"]'::jsonb, 1, '✔ Water entering the stoma during washing and swimming: Water can enter the lungs directly.

Why the other options are wrong:
✘ Speaking: They can learn to speak with aids.
✘ Eating: They can eat once healed.
✘ Sunlight: Not a special risk.'),
('Oncology · Paediatric Oncology', 'Doses of chemotherapy for infants under about 1 year are often', '["Guessed by the nurse", "The same as adult doses", "Doubled", "Calculated by weight (mg/kg) rather than BSA, and sometimes reduced"]'::jsonb, 3, '✔ Calculated by weight (mg/kg) rather than BSA, and sometimes reduced: Infants handle drugs differently; follow protocol exactly.

Why the other options are wrong:
✘ The same as adult doses: Dangerous.
✘ Doubled: Dangerous.
✘ Guessed by the nurse: Never.'),
('Oncology · Paediatric Oncology', 'A child with ALL in induction has a high white count. The nurse prepares for', '["Surgery", "Fluid restriction", "Tumour lysis prevention — IV hydration, allopurinol or rasburicase and frequent electrolyte checks", "Discharge home immediately"]'::jsonb, 2, '✔ Tumour lysis prevention — IV hydration, allopurinol or rasburicase and frequent electrolyte checks: High tumour burden raises TLS risk.

Why the other options are wrong:
✘ Fluid restriction: Increases TLS risk.
✘ Discharge home immediately: Unsafe.
✘ Surgery: Not the treatment.'),
('Oncology · Paediatric Oncology', 'Signs of central nervous system involvement in childhood leukaemia include', '["Nappy rash", "Knee pain only", "Headache, vomiting, cranial nerve palsies or seizures", "Hair loss"]'::jsonb, 2, '✔ Headache, vomiting, cranial nerve palsies or seizures: Lumbar puncture checks the CSF.

Why the other options are wrong:
✘ Knee pain only: Not CNS.
✘ Nappy rash: Not CNS.
✘ Hair loss: Not CNS.'),
('Oncology · Paediatric Oncology', 'Nutrition support for a child on chemotherapy aims to', '["Maintain growth and weight using small frequent favourite foods, supplements and tube feeding if needed", "Restrict calories", "Feed only water", "Ignore weight changes"]'::jsonb, 0, '✔ Maintain growth and weight using small frequent favourite foods, supplements and tube feeding if needed: Track weight and height regularly.

Why the other options are wrong:
✘ Restrict calories: Harmful.
✘ Feed only water: Harmful.
✘ Ignore weight changes: Misses malnutrition.'),
('Oncology · Paediatric Oncology', 'A toddler with retinoblastoma in one eye should also have', '["Glasses only", "No further eye checks", "Regular examination of the other eye and genetic counselling for the family", "Hearing aids"]'::jsonb, 2, '✔ Regular examination of the other eye and genetic counselling for the family: Hereditary disease may be bilateral.

Why the other options are wrong:
✘ No further eye checks: Risk of missing disease.
✘ Glasses only: Not treatment.
✘ Hearing aids: Not relevant.'),
('Oncology · Paediatric Oncology', 'Parents can help a child cope with a procedure by', '["Lying that nothing will happen", "Leaving the room crying loudly", "Threatening the child", "Staying close, holding the child comfortably, using distraction and praising the child"]'::jsonb, 3, '✔ Staying close, holding the child comfortably, using distraction and praising the child: A calm parent reduces the child''s fear.

Why the other options are wrong:
✘ Leaving the room crying loudly: Increases fear.
✘ Threatening the child: Increases fear.
✘ Lying that nothing will happen: Breaks trust.'),
('Oncology · Paediatric Oncology', 'Late effects clinics for childhood cancer survivors monitor', '["Only dental health", "Only immunisation", "Nothing after 1 year", "Growth, fertility, heart, hearing, learning, thyroid function and second cancers"]'::jsonb, 3, '✔ Growth, fertility, heart, hearing, learning, thyroid function and second cancers: Risks depend on treatment received.

Why the other options are wrong:
✘ Only dental health: Too narrow.
✘ Nothing after 1 year: Follow-up is lifelong.
✘ Only immunisation: Too narrow.'),
('Oncology · Haematological Cancers & Transplant', 'AML induction chemotherapy (e.g. "7+3") includes', '["Radiotherapy only", "Tamoxifen for 7 years", "Surgery for 3 days", "Cytarabine for 7 days and an anthracycline for 3 days"]'::jsonb, 3, '✔ Cytarabine for 7 days and an anthracycline for 3 days: Profound neutropenia follows.

Why the other options are wrong:
✘ Tamoxifen for 7 years: Not correct.
✘ Surgery for 3 days: Not correct.
✘ Radiotherapy only: Not correct.'),
('Oncology · Haematological Cancers & Transplant', 'In leukaemia, a platelet count of 8 × 10⁹/L and new headache should prompt', '["Paracetamol and sleep only", "Urgent medical review for possible intracranial bleeding", "Aspirin", "Discharge"]'::jsonb, 1, '✔ Urgent medical review for possible intracranial bleeding: Platelet transfusion and imaging may be needed.

Why the other options are wrong:
✘ Paracetamol and sleep only: May miss a bleed.
✘ Aspirin: Worsens bleeding.
✘ Discharge: Unsafe.'),
('Oncology · Haematological Cancers & Transplant', 'Granulocyte colony-stimulating factor (G-CSF) may cause', '["Bone pain and, rarely, splenic enlargement", "Hearing loss", "Red urine", "Hair growth"]'::jsonb, 0, '✔ Bone pain and, rarely, splenic enlargement: Paracetamol or antihistamines may ease bone pain.

Why the other options are wrong:
✘ Hair growth: Not correct.
✘ Hearing loss: Not correct.
✘ Red urine: Not correct.'),
('Oncology · Haematological Cancers & Transplant', 'Engraftment syndrome after stem cell transplant presents with', '["Fever, skin rash and fluid retention around the time neutrophils recover", "Normal observations", "Constipation only", "Hair loss only"]'::jsonb, 0, '✔ Fever, skin rash and fluid retention around the time neutrophils recover: It is treated with steroids.

Why the other options are wrong:
✘ Hair loss only: Not typical.
✘ Constipation only: Not typical.
✘ Normal observations: Not typical.'),
('Oncology · Haematological Cancers & Transplant', 'Patients with myeloma are at increased risk of infection because', '["They have too many antibodies that work normally", "They are never immunosuppressed", "Abnormal plasma cells crowd out normal antibody production", "Myeloma causes high white cells"]'::jsonb, 2, '✔ Abnormal plasma cells crowd out normal antibody production: Vaccination and prompt treatment of infection are important.

Why the other options are wrong:
✘ They have too many antibodies that work normally: The paraprotein is not protective.
✘ Myeloma causes high white cells: Not typically.
✘ They are never immunosuppressed: They often are.'),
('Oncology · Haematological Cancers & Transplant', 'Burkitt lymphoma is treated with', '["Intensive short-course chemotherapy with CNS prophylaxis and TLS prevention", "Antibiotics", "Hormone therapy", "Surgery alone"]'::jsonb, 0, '✔ Intensive short-course chemotherapy with CNS prophylaxis and TLS prevention: It is highly curable even in resource-limited settings.

Why the other options are wrong:
✘ Surgery alone: Not adequate.
✘ Hormone therapy: Not effective.
✘ Antibiotics: Not effective.'),
('Oncology · Vascular Access & Nutrition', 'Hickman line exit sites should be inspected', '["At least daily and at every access", "Only by the surgeon", "Never if the patient feels well", "Once a month"]'::jsonb, 0, '✔ At least daily and at every access: Look for redness, swelling, pus or tenderness.

Why the other options are wrong:
✘ Once a month: Too infrequent.
✘ Never if the patient feels well: Signs can be subtle.
✘ Only by the surgeon: Nurses inspect routinely.'),
('Oncology · Vascular Access & Nutrition', 'When a central catheter is not needed any more it should be', '["Clamped and forgotten", "Removed promptly to reduce infection and thrombosis risk", "Cut and left inside", "Left in place indefinitely \"just in case\""]'::jsonb, 1, '✔ Removed promptly to reduce infection and thrombosis risk: Review line necessity daily.

Why the other options are wrong:
✘ Left in place indefinitely "just in case": Increases risk.
✘ Cut and left inside: Dangerous.
✘ Clamped and forgotten: Risk of complications.'),
('Oncology · Vascular Access & Nutrition', 'Patients with mucositis may need nutritional support with', '["No food for weeks", "Acidic juices only", "Soft, moist, high-energy foods, supplements, and tube feeding or parenteral nutrition if severe", "Dry crackers and spicy snacks"]'::jsonb, 2, '✔ Soft, moist, high-energy foods, supplements, and tube feeding or parenteral nutrition if severe: Pain control before meals helps.

Why the other options are wrong:
✘ Dry crackers and spicy snacks: Painful.
✘ No food for weeks: Leads to malnutrition.
✘ Acidic juices only: Painful.'),
('Oncology · Vascular Access & Nutrition', 'The gut should be used for feeding whenever it works because enteral nutrition', '["Causes more line infections", "Cannot provide protein", "Is always contraindicated in cancer", "Maintains gut integrity, has fewer infections and is cheaper than parenteral nutrition"]'::jsonb, 3, '✔ Maintains gut integrity, has fewer infections and is cheaper than parenteral nutrition: "If the gut works, use it."

Why the other options are wrong:
✘ Causes more line infections: PN has more line infections.
✘ Is always contraindicated in cancer: Not correct.
✘ Cannot provide protein: It can.'),
('Oncology · Chemotherapy & Safe Handling', 'Nurses handling cytotoxic drugs should avoid', '["Wearing gloves", "Eating, drinking, chewing gum or applying cosmetics in drug preparation and administration areas", "Using spill kits", "Washing hands"]'::jsonb, 1, '✔ Eating, drinking, chewing gum or applying cosmetics in drug preparation and administration areas: These increase ingestion risk.

Why the other options are wrong:
✘ Washing hands: Essential.
✘ Wearing gloves: Essential.
✘ Using spill kits: Essential when needed.'),
('Oncology · Chemotherapy & Safe Handling', 'A pump alarm shows "occlusion downstream" during a vesicant infusion. The nurse should', '["Flush forcefully", "Silence the alarm and increase the pressure", "Check the cannula site for extravasation, the line for kinks and the patient''s arm position", "Ignore it until the end of shift"]'::jsonb, 2, '✔ Check the cannula site for extravasation, the line for kinks and the patient''s arm position: Never simply restart without checking the site.

Why the other options are wrong:
✘ Silence the alarm and increase the pressure: Dangerous.
✘ Ignore it until the end of shift: Dangerous.
✘ Flush forcefully: Dangerous.'),
('Oncology · Chemotherapy & Safe Handling', 'Oral cytotoxic drugs dispensed for home use should be', '["Kept in their original labelled containers, away from children and pets, and returned unused to pharmacy", "Stored loose in a shared pill box with other family medicines", "Thrown into household rubbish", "Left on the kitchen table"]'::jsonb, 0, '✔ Kept in their original labelled containers, away from children and pets, and returned unused to pharmacy: Safe storage prevents accidental exposure.

Why the other options are wrong:
✘ Stored loose in a shared pill box with other family medicines: Risk of mix-ups.
✘ Left on the kitchen table: Risk to children.
✘ Thrown into household rubbish: Unsafe disposal.'),
('Oncology · Cancer Biology & Epidemiology', 'Cancer incidence increases with age mainly because', '["DNA damage accumulates over time and repair becomes less efficient", "Children cannot get cancer", "Older people eat less", "Cancer is contagious with age"]'::jsonb, 0, '✔ DNA damage accumulates over time and repair becomes less efficient: Most cancers occur after 50.

Why the other options are wrong:
✘ Older people eat less: Not the main reason.
✘ Children cannot get cancer: They can.
✘ Cancer is contagious with age: Not correct.'),
('Oncology · Cancer Biology & Epidemiology', 'Ionising radiation exposure from atomic bombs and nuclear accidents increased', '["Leukaemia and thyroid cancer", "Only skin warts", "Only infections", "No cancers"]'::jsonb, 0, '✔ Leukaemia and thyroid cancer: This shows radiation as a carcinogen.

Why the other options are wrong:
✘ Only skin warts: Not correct.
✘ No cancers: Not correct.
✘ Only infections: Not correct.'),
('Oncology · Cancer Biology & Epidemiology', 'A cancer cluster investigation aims to determine whether', '["Patients can be grouped in one ward", "More cancer cases than expected occur in an area or group and whether there is a common cause", "Cancer is contagious", "Chemotherapy drugs work together"]'::jsonb, 1, '✔ More cancer cases than expected occur in an area or group and whether there is a common cause: Many apparent clusters occur by chance.

Why the other options are wrong:
✘ Patients can be grouped in one ward: Not correct.
✘ Chemotherapy drugs work together: Not correct.
✘ Cancer is contagious: It is not.'),
('Oncology · Cancer Biology & Epidemiology', 'Mortality-to-incidence ratio is high in Nigeria for many cancers because', '["Many patients present late and access to effective treatment is limited", "There are too many oncologists", "Treatment is too early", "Cancers are less aggressive in Nigeria"]'::jsonb, 0, '✔ Many patients present late and access to effective treatment is limited: Improving early detection and treatment lowers it.

Why the other options are wrong:
✘ Cancers are less aggressive in Nigeria: Not correct.
✘ There are too many oncologists: There are too few.
✘ Treatment is too early: Not correct.'),
('Oncology · Common Cancers', 'A 50-year-old man with chronic hepatitis B has a rising AFP and a new 3 cm liver nodule on ultrasound. The most likely diagnosis is', '["Gallstone", "Liver abscess always", "Normal regeneration", "Hepatocellular carcinoma"]'::jsonb, 3, '✔ Hepatocellular carcinoma: Small HCC found on surveillance may be curable by resection or ablation.

Why the other options are wrong:
✘ Liver abscess always: Different clinical picture.
✘ Normal regeneration: Not with rising AFP.
✘ Gallstone: Different organ.'),
('Oncology · Common Cancers', 'The commonest site of distant spread of colorectal cancer is', '["The eye", "The testis", "The skin", "The liver"]'::jsonb, 3, '✔ The liver: Some patients with limited liver metastases can be cured by surgery.

Why the other options are wrong:
✘ The eye: Rare.
✘ The skin: Rare.
✘ The testis: Rare.'),
('Oncology · Common Cancers', 'Dysphagia, hoarseness and weight loss in a heavy drinker and smoker suggest cancer of the', '["Bladder", "Kidney", "Hypopharynx or larynx (head and neck)", "Breast"]'::jsonb, 2, '✔ Hypopharynx or larynx (head and neck): Refer urgently for ENT endoscopy.

Why the other options are wrong:
✘ Bladder: Not related.
✘ Breast: Not related.
✘ Kidney: Not related.'),
('Oncology · Common Cancers', 'Erythroplakia in the mouth is', '["Normal gum colour", "Always harmless", "A red patch with a high risk of cancer", "A sign of good oral hygiene"]'::jsonb, 2, '✔ A red patch with a high risk of cancer: It should be biopsied urgently.

Why the other options are wrong:
✘ Always harmless: High risk.
✘ A sign of good oral hygiene: Not correct.
✘ Normal gum colour: Not correct.'),
('Oncology · Common Cancers', 'In women, the commonest cancer causing death worldwide is', '["Basal cell carcinoma", "Breast cancer", "Testicular cancer", "Prostate cancer"]'::jsonb, 1, '✔ Breast cancer: In Nigeria, breast and cervical cancers cause the most cancer deaths in women.

Why the other options are wrong:
✘ Prostate cancer: Men only.
✘ Testicular cancer: Men only.
✘ Basal cell carcinoma: Rarely fatal.'),
('Oncology · Common Cancers', 'The Hodgkin lymphoma subtype most common in young adults is', '["Adenocarcinoma", "Seminoma", "Nodular sclerosis", "Burkitt type"]'::jsonb, 2, '✔ Nodular sclerosis: It often presents with a mediastinal mass.

Why the other options are wrong:
✘ Burkitt type: Non-Hodgkin.
✘ Seminoma: Testicular.
✘ Adenocarcinoma: Not a lymphoma.'),
('Oncology · Side Effects & Symptom Management', 'The best time to give an antiemetic for anticipated morning nausea from oral chemotherapy is', '["At bedtime the day before only", "About 30–60 minutes before the chemotherapy dose", "After vomiting has started", "Never"]'::jsonb, 1, '✔ About 30–60 minutes before the chemotherapy dose: Prevention works better than rescue.

Why the other options are wrong:
✘ After vomiting has started: Less effective.
✘ At bedtime the day before only: May not cover the dose.
✘ Never: Antiemetics help.'),
('Oncology · Side Effects & Symptom Management', 'Dexamethasone given for several days with chemotherapy may cause', '["Hearing loss", "High blood sugar, insomnia, indigestion and mood changes", "Low blood sugar only", "Hair loss only"]'::jsonb, 1, '✔ High blood sugar, insomnia, indigestion and mood changes: Monitor glucose and give in the morning with food.

Why the other options are wrong:
✘ Low blood sugar only: Usually raises glucose.
✘ Hair loss only: Not typical.
✘ Hearing loss: Not typical.'),
('Oncology · Side Effects & Symptom Management', 'Chemotherapy-related nail infection (paronychia) should be managed by', '["Warm soaks, avoiding trauma and reporting for antibiotic treatment if pus or spreading redness appears", "Biting the nails short", "Painting with nail glue", "Ignoring pus"]'::jsonb, 0, '✔ Warm soaks, avoiding trauma and reporting for antibiotic treatment if pus or spreading redness appears: Common with EGFR inhibitors and taxanes.

Why the other options are wrong:
✘ Biting the nails short: Increases infection.
✘ Ignoring pus: Risk of spreading infection.
✘ Painting with nail glue: Not appropriate.'),
('Oncology · Side Effects & Symptom Management', 'Lethargy, nausea and constipation in a patient with bone metastases should prompt checking', '["Serum calcium", "Eye pressure", "Hair count", "Hearing"]'::jsonb, 0, '✔ Serum calcium: Hypercalcaemia is common and treatable.

Why the other options are wrong:
✘ Hair count: Not relevant.
✘ Eye pressure: Not relevant.
✘ Hearing: Not relevant.'),
('Oncology · Oncologic Emergencies', 'A patient with lymphoma presents with facial swelling and stridor. The nurse should', '["Give a sleeping tablet", "Sit the patient upright, give oxygen, call the emergency team and avoid sedation", "Lay the patient flat for CT immediately without escort", "Encourage walking"]'::jsonb, 1, '✔ Sit the patient upright, give oxygen, call the emergency team and avoid sedation: Airway and SVC compression can be fatal.

Why the other options are wrong:
✘ Lay the patient flat for CT immediately without escort: Dangerous.
✘ Give a sleeping tablet: Dangerous.
✘ Encourage walking: Not appropriate.'),
('Oncology · Oncologic Emergencies', 'A patient on chemotherapy with sudden severe headache and vomiting has platelets of 5 × 10⁹/L. The nurse suspects', '["Dehydration only", "Intracranial haemorrhage", "Migraine only", "Food poisoning"]'::jsonb, 1, '✔ Intracranial haemorrhage: Urgent CT, platelet transfusion and medical review.

Why the other options are wrong:
✘ Migraine only: Must exclude bleeding.
✘ Food poisoning: Not the priority.
✘ Dehydration only: Not the priority.'),
('Oncology · Oncologic Emergencies', 'The first-line vasopressor support in septic shock after fluids is usually', '["Oral paracetamol", "Furosemide", "Ondansetron", "Noradrenaline, given in a critical care setting"]'::jsonb, 3, '✔ Noradrenaline, given in a critical care setting: Early escalation to ICU is needed.

Why the other options are wrong:
✘ Oral paracetamol: Not a vasopressor.
✘ Furosemide: Not a vasopressor.
✘ Ondansetron: Not a vasopressor.'),
('Oncology · Palliative & End-of-Life Care', 'In palliative care, the "total pain" of a patient worried about school fees for his children includes', '["Social pain", "Only physical pain", "Incident pain", "Neuropathic pain"]'::jsonb, 0, '✔ Social pain: Addressing financial and family worries can reduce overall suffering.

Why the other options are wrong:
✘ Only physical pain: Not complete.
✘ Neuropathic pain: Different type.
✘ Incident pain: Different type.'),
('Oncology · Palliative & End-of-Life Care', 'When a patient prefers to die at home, the nurse should ensure', '["No medicines are sent home", "Symptom medicines, equipment, carer teaching and a 24-hour contact are in place", "The family manages alone without support", "The patient is readmitted every night"]'::jsonb, 1, '✔ Symptom medicines, equipment, carer teaching and a 24-hour contact are in place: Good planning prevents crisis admissions.

Why the other options are wrong:
✘ The family manages alone without support: Unsafe.
✘ No medicines are sent home: Symptoms will be uncontrolled.
✘ The patient is readmitted every night: Not the plan.'),
('Oncology · Palliative & End-of-Life Care', 'The palliative care approach to nutrition near the end of life is to', '["Insert feeding tubes in all patients", "Force feed to gain weight", "Offer favourite foods and drinks for pleasure without pressure, and focus on mouth care", "Remove all food from the room"]'::jsonb, 2, '✔ Offer favourite foods and drinks for pleasure without pressure, and focus on mouth care: Appetite naturally declines.

Why the other options are wrong:
✘ Force feed to gain weight: Causes distress.
✘ Insert feeding tubes in all patients: Rarely beneficial at this stage.
✘ Remove all food from the room: Not compassionate.'),
('Oncology · Psychosocial Care, Ethics & Research', 'An interpreter should be used when', '["Only for minor matters", "Only if the patient pays", "Never, as relatives can always translate", "The patient does not understand the language used by staff, especially for consent and bad news"]'::jsonb, 3, '✔ The patient does not understand the language used by staff, especially for consent and bad news: Avoid using children as interpreters.

Why the other options are wrong:
✘ Never, as relatives can always translate: Relatives may filter information.
✘ Only for minor matters: Important matters need accurate interpretation.
✘ Only if the patient pays: Not ethical.'),
('Oncology · Psychosocial Care, Ethics & Research', 'A patient with cancer feels useless because he cannot work. The nurse can help by', '["Telling him to stop complaining", "Suggesting he hide his illness", "Avoiding the subject", "Listening, helping him find roles he can still fulfil, and linking with social and financial support"]'::jsonb, 3, '✔ Listening, helping him find roles he can still fulfil, and linking with social and financial support: This restores dignity and purpose.

Why the other options are wrong:
✘ Telling him to stop complaining: Not supportive.
✘ Avoiding the subject: Misses needs.
✘ Suggesting he hide his illness: Not helpful.'),
('Oncology · Psychosocial Care, Ethics & Research', 'Quantitative research uses', '["No data", "Only opinion", "Numerical data and statistical analysis to test hypotheses", "Only stories and themes"]'::jsonb, 2, '✔ Numerical data and statistical analysis to test hypotheses: Examples are surveys and trials.

Why the other options are wrong:
✘ Only stories and themes: That is qualitative.
✘ No data: Not correct.
✘ Only opinion: Not research.'),
('Oncology · Nursing Process, Management & Infection Control', 'Discharge planning for a chemotherapy patient should start', '["After readmission", "Never", "On admission or at the first treatment visit", "Only on the day of discharge"]'::jsonb, 2, '✔ On admission or at the first treatment visit: Early planning improves safety at home.

Why the other options are wrong:
✘ Only on the day of discharge: Too late.
✘ After readmission: Too late.
✘ Never: Essential.'),
('Oncology · Nursing Process, Management & Infection Control', 'Patient education is most effective when', '["It is tailored, given in small amounts, uses teach-back and written materials in the patient''s language", "Given while the patient is in severe pain", "Only given to relatives", "Given all at once in medical jargon"]'::jsonb, 0, '✔ It is tailored, given in small amounts, uses teach-back and written materials in the patient''s language: Check understanding.

Why the other options are wrong:
✘ Given all at once in medical jargon: Not effective.
✘ Only given to relatives: The patient needs it too.
✘ Given while the patient is in severe pain: Poor learning.'),
('Oncology · Nursing Process, Management & Infection Control', 'A nurse discovers a fridge temperature log showing the drug fridge was at 15 °C overnight. The nurse should', '["Use the drugs as normal", "Hide the log", "Quarantine affected drugs, inform pharmacy and follow the cold chain incident procedure", "Throw all drugs away without telling anyone"]'::jsonb, 2, '✔ Quarantine affected drugs, inform pharmacy and follow the cold chain incident procedure: Some drugs lose potency or become unsafe.

Why the other options are wrong:
✘ Use the drugs as normal: May be ineffective or unsafe.
✘ Throw all drugs away without telling anyone: Must report.
✘ Hide the log: Unethical.'),
('Oncology · Haematological Cancers & Transplant', 'Leukaemia patients often have gum bleeding and petechiae because', '["They eat too much vitamin K", "They brush too hard only", "Leukaemia cells crowd out platelet production in the marrow", "Their blood is too thick"]'::jsonb, 2, '✔ Leukaemia cells crowd out platelet production in the marrow: Platelet transfusion and bleeding precautions are needed.

Why the other options are wrong:
✘ They brush too hard only: Not the main cause.
✘ They eat too much vitamin K: Not correct.
✘ Their blood is too thick: Not the cause.'),
('Oncology · Haematological Cancers & Transplant', 'Patients who received ATG or alemtuzumab are at particular risk of', '["Hypercalcaemia", "High platelets", "Viral infections such as CMV because of profound T-cell depletion", "Hair growth"]'::jsonb, 2, '✔ Viral infections such as CMV because of profound T-cell depletion: Monitor and give prophylaxis.

Why the other options are wrong:
✘ Hair growth: Not correct.
✘ High platelets: Not correct.
✘ Hypercalcaemia: Not correct.'),
('Oncology · Paediatric Oncology', 'A child with cancer should receive inactivated influenza vaccine', '["Only the live nasal spray during chemotherapy", "Only after age 80", "Never", "Yes, usually annually, as advised by the oncology team"]'::jsonb, 3, '✔ Yes, usually annually, as advised by the oncology team: Household contacts should also be vaccinated.

Why the other options are wrong:
✘ Never: It is recommended.
✘ Only the live nasal spray during chemotherapy: Live vaccines are avoided.
✘ Only after age 80: Not relevant.'),
('Oncology · Paediatric Oncology', 'The most common cause of death in children with cancer during treatment in many low-income settings is', '["Excess vaccination", "Infection, especially during neutropenia", "Hair loss", "Over-nutrition"]'::jsonb, 1, '✔ Infection, especially during neutropenia: Supportive care saves lives.

Why the other options are wrong:
✘ Hair loss: Not fatal.
✘ Over-nutrition: Not correct.
✘ Excess vaccination: Not correct.'),
('Oncology · Vascular Access & Nutrition', 'A PICC dressing that is wet or lifting should be', '["Left until the next weekly change", "Covered with tape on top", "Changed promptly using aseptic technique", "Removed and left open"]'::jsonb, 2, '✔ Changed promptly using aseptic technique: A broken dressing increases infection risk.

Why the other options are wrong:
✘ Left until the next weekly change: Unsafe.
✘ Covered with tape on top: Not adequate.
✘ Removed and left open: Unsafe.'),
('Oncology · Vascular Access & Nutrition', 'Patients with cancer cachexia may benefit from', '["Only vitamin C", "Combined nutrition, exercise and symptom control, and sometimes appetite stimulants", "Bed rest and fasting", "Avoiding protein"]'::jsonb, 1, '✔ Combined nutrition, exercise and symptom control, and sometimes appetite stimulants: Nutrition alone often does not reverse cachexia.

Why the other options are wrong:
✘ Bed rest and fasting: Worsens muscle loss.
✘ Only vitamin C: Not enough.
✘ Avoiding protein: Harmful.'),
('Oncology · Radiotherapy, Surgery & Other Treatments', 'A patient asks if radiotherapy will make her lose hair on her head when her breast is treated. The nurse explains that', '["Radiotherapy only causes hair loss in the area being treated, so scalp hair is not affected", "She will grow extra hair", "All hair will fall out", "Hair loss will be permanent everywhere"]'::jsonb, 0, '✔ Radiotherapy only causes hair loss in the area being treated, so scalp hair is not affected: Underarm hair on the treated side may thin.

Why the other options are wrong:
✘ All hair will fall out: Not correct.
✘ Hair loss will be permanent everywhere: Not correct.
✘ She will grow extra hair: Not correct.'),
('Oncology · Radiotherapy, Surgery & Other Treatments', 'Brachytherapy offers an advantage over external beam because it', '["Cures all cancers", "Delivers a high dose directly to the tumour with rapid fall-off, sparing surrounding tissue", "Needs no radiation protection", "Treats the whole body"]'::jsonb, 1, '✔ Delivers a high dose directly to the tumour with rapid fall-off, sparing surrounding tissue: It is used for cervix, prostate and other cancers.

Why the other options are wrong:
✘ Treats the whole body: Not correct.
✘ Needs no radiation protection: Precautions are needed.
✘ Cures all cancers: Not correct.'),
('Oncology · Chemotherapy & Safe Handling', 'Hazardous drug exposure can occur through', '["Only through injections into staff", "Looking at the bag", "Hearing alarms", "Skin contact, inhalation of aerosols, ingestion from contaminated hands and needlestick injuries"]'::jsonb, 3, '✔ Skin contact, inhalation of aerosols, ingestion from contaminated hands and needlestick injuries: PPE and safe systems reduce all routes.

Why the other options are wrong:
✘ Only through injections into staff: Not the only route.
✘ Looking at the bag: Not a route.
✘ Hearing alarms: Not a route.'),
('Oncology · Chemotherapy & Safe Handling', 'After any cytotoxic exposure incident, staff should', '["Continue without washing", "Report it, record it in their health record and receive occupational health advice", "Keep it secret", "Blame the patient"]'::jsonb, 1, '✔ Report it, record it in their health record and receive occupational health advice: Records help monitor long-term risk.

Why the other options are wrong:
✘ Keep it secret: Unsafe.
✘ Continue without washing: Unsafe.
✘ Blame the patient: Not appropriate.'),
('Oncology · Prevention, Screening & Diagnosis', 'A woman aged 32 had a normal VIA screen. Her friend says she no longer needs vaccination information for her daughter. The nurse should explain', '["HPV vaccination for her 9–14-year-old daughter is still recommended because it prevents infection before exposure", "Screening the mother protects the daughter", "Girls never get HPV", "Vaccination is only for women over 30"]'::jsonb, 0, '✔ HPV vaccination for her 9–14-year-old daughter is still recommended because it prevents infection before exposure: Screening and vaccination work together.

Why the other options are wrong:
✘ Screening the mother protects the daughter: Not correct.
✘ Vaccination is only for women over 30: Not correct.
✘ Girls never get HPV: Not correct.'),
('Oncology · Prevention, Screening & Diagnosis', 'A suspicious mole should be assessed using', '["The ABCDE rule — Asymmetry, Border, Colour, Diameter over 6 mm and Evolution", "The AVPU scale", "The APGAR score", "The Glasgow Coma Scale"]'::jsonb, 0, '✔ The ABCDE rule — Asymmetry, Border, Colour, Diameter over 6 mm and Evolution: Refer changing moles for biopsy.

Why the other options are wrong:
✘ The AVPU scale: For consciousness.
✘ The Glasgow Coma Scale: For consciousness.
✘ The APGAR score: For newborns.'),
('Oncology · Cancer Biology & Epidemiology', 'Cancer cells that spread to a lymph node and grow there form a', '["Primary lymphoma always", "Abscess", "Lymph node metastasis", "Benign lymphoid swelling"]'::jsonb, 2, '✔ Lymph node metastasis: It changes the N stage.

Why the other options are wrong:
✘ Benign lymphoid swelling: Not correct.
✘ Primary lymphoma always: Not correct.
✘ Abscess: Not correct.'),
('Oncology · Cancer Biology & Epidemiology', 'The term "malignant" means', '["Able to invade surrounding tissues and spread to distant sites", "Harmless", "Infectious", "Inherited"]'::jsonb, 0, '✔ Able to invade surrounding tissues and spread to distant sites: Benign tumours do not spread.

Why the other options are wrong:
✘ Harmless: That is benign.
✘ Infectious: Not correct.
✘ Inherited: Not correct.');

insert into public.questions (id, topic, source, q, opts, ans_idx, exp, category, category_icon, is_active, is_legacy, programme)
select (select coalesce(max(id), 0) from public.questions) + row_number() over (order by d.n),
       d.category, 'Oncology Nursing Practice Bank 8 (Dec 2026)', d.q, d.opts, d.ans_idx, d.exp, d.category, '', true, false, 'onc'
  from pn_new d
 where not exists (
   select 1 from public.questions y
    where y.programme = 'onc' and y.q = d.q
 );

select count(*) as oncology_questions_batch_8
  from public.questions
 where programme = 'onc' and source = 'Oncology Nursing Practice Bank 8 (Dec 2026)';

commit;
