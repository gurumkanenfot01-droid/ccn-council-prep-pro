-- Oncology Nursing: practice questions batch 4 (drug-specific questions, clinical scenarios, emergencies, palliative care, ethics and research, plus a dose-calculation bank: BSA, mg/kg, Calvert, pump and drip rates, opioid conversions, ANC, volumes)
-- (338 questions). Each explanation says why the right answer is right and why each wrong option is wrong.
-- Run in the Supabase SQL editor. Safe to run more than once: a question already in the
-- Oncology bank (same wording) is skipped. Only the Oncology Nursing app sees these.
--   Oncology · Cancer Biology & Epidemiology: 6
--   Oncology · Chemotherapy & Safe Handling: 10
--   Oncology · Common Cancers: 26
--   Oncology · Haematological Cancers & Transplant: 8
--   Oncology · Nursing Process, Management & Infection Control: 9
--   Oncology · Oncologic Emergencies: 13
--   Oncology · Paediatric Oncology: 8
--   Oncology · Palliative & End-of-Life Care: 18
--   Oncology · Pharmacology & Calculations: 180
--   Oncology · Prevention, Screening & Diagnosis: 11
--   Oncology · Psychosocial Care, Ethics & Research: 17
--   Oncology · Radiotherapy, Surgery & Other Treatments: 11
--   Oncology · Side Effects & Symptom Management: 17
--   Oncology · Vascular Access & Nutrition: 4
set lock_timeout = '10s';
begin;
create temporary table pn_new (n serial, category text, q text, opts jsonb, ans_idx int, exp text) on commit drop;
insert into pn_new (category, q, opts, ans_idx, exp) values
('Oncology · Pharmacology & Calculations', 'Epirubicin and daunorubicin belong to the same class as', '["Doxorubicin (anthracyclines)", "Vincristine (vinca alkaloids)", "Methotrexate (antimetabolites)", "Cisplatin (platinum compounds)"]'::jsonb, 0, '✔ Doxorubicin (anthracyclines): All are vesicants with cumulative cardiotoxicity; total lifetime doses are recorded.

Why the other options are wrong:
✘ Vincristine (vinca alkaloids): Different class.
✘ Cisplatin (platinum compounds): Different class.
✘ Methotrexate (antimetabolites): Different class.'),
('Oncology · Pharmacology & Calculations', 'Cytarabine (Ara-C) is mainly used in', '["Acute myeloid leukaemia", "Breast cancer as first line", "Prostate cancer", "Hypercalcaemia"]'::jsonb, 0, '✔ Acute myeloid leukaemia: High doses can cause conjunctivitis (prevented with steroid eye drops) and cerebellar toxicity.

Why the other options are wrong:
✘ Breast cancer as first line: Not its main use.
✘ Prostate cancer: Not used.
✘ Hypercalcaemia: Not a chemotherapy indication.'),
('Oncology · Pharmacology & Calculations', 'Patients on high-dose cytarabine should have steroid eye drops because', '["It causes glaucoma in all patients", "The drug can cause chemical conjunctivitis", "Eye drops increase its effect", "It turns the eyes yellow"]'::jsonb, 1, '✔ The drug can cause chemical conjunctivitis: Also check for unsteadiness and slurred speech (cerebellar toxicity) before each dose.

Why the other options are wrong:
✘ It causes glaucoma in all patients: Not correct.
✘ It turns the eyes yellow: Not correct.
✘ Eye drops increase its effect: Not correct.'),
('Oncology · Pharmacology & Calculations', '6-mercaptopurine, used in ALL maintenance, interacts dangerously with', '["Ondansetron", "Allopurinol, which blocks its breakdown and greatly increases toxicity", "Folic acid", "Paracetamol"]'::jsonb, 1, '✔ Allopurinol, which blocks its breakdown and greatly increases toxicity: The 6-MP dose must be reduced if allopurinol is needed.

Why the other options are wrong:
✘ Paracetamol: No major interaction.
✘ Folic acid: Not the key interaction.
✘ Ondansetron: Not the key interaction.'),
('Oncology · Pharmacology & Calculations', 'Dacarbazine is a component of ABVD and is also used in', '["Leukaemia maintenance", "Thyroid cancer", "Malignant melanoma", "Prostate cancer"]'::jsonb, 2, '✔ Malignant melanoma: It is highly emetogenic and an irritant; protect from light.

Why the other options are wrong:
✘ Prostate cancer: Not used.
✘ Thyroid cancer: Not used.
✘ Leukaemia maintenance: Not used.'),
('Oncology · Pharmacology & Calculations', 'Temozolomide, an oral alkylating agent, is used mainly for', '["Liver cancer", "Brain tumours such as glioblastoma", "Bladder cancer", "Breast cancer"]'::jsonb, 1, '✔ Brain tumours such as glioblastoma: It is given with radiotherapy then as monthly courses; monitor blood counts.

Why the other options are wrong:
✘ Breast cancer: Not its main use.
✘ Liver cancer: Not its main use.
✘ Bladder cancer: Not its main use.'),
('Oncology · Pharmacology & Calculations', 'Busulfan, given before some stem cell transplants, can cause', '["Hair growth", "Seizures, so anticonvulsant prophylaxis is given", "Red urine", "Hand–foot syndrome"]'::jsonb, 1, '✔ Seizures, so anticonvulsant prophylaxis is given: It also causes profound marrow suppression and veno-occlusive disease.

Why the other options are wrong:
✘ Hair growth: Not correct.
✘ Red urine: That is doxorubicin.
✘ Hand–foot syndrome: That is capecitabine.'),
('Oncology · Pharmacology & Calculations', 'Melphalan is commonly used in', '["Multiple myeloma, including high-dose before autologous transplant", "Testicular cancer", "Retinoblastoma only", "Colorectal cancer"]'::jsonb, 0, '✔ Multiple myeloma, including high-dose before autologous transplant: Causes severe mucositis and marrow suppression.

Why the other options are wrong:
✘ Testicular cancer: Uses BEP.
✘ Colorectal cancer: Uses FOLFOX.
✘ Retinoblastoma only: Not its main use.'),
('Oncology · Pharmacology & Calculations', 'Chlorambucil is an oral alkylating agent used in', '["Chronic lymphocytic leukaemia and some low-grade lymphomas", "Breast cancer surgery", "Acute myeloid leukaemia induction", "Nausea control"]'::jsonb, 0, '✔ Chronic lymphocytic leukaemia and some low-grade lymphomas: Teach safe handling of oral cytotoxics.

Why the other options are wrong:
✘ Acute myeloid leukaemia induction: Not its role.
✘ Breast cancer surgery: Not a surgical drug.
✘ Nausea control: Not an antiemetic.'),
('Oncology · Pharmacology & Calculations', 'Actinomycin D (dactinomycin) is used in childhood cancers such as', '["Hepatitis B", "Adult prostate cancer", "Wilms tumour and rhabdomyosarcoma", "Breast cancer in adults"]'::jsonb, 2, '✔ Wilms tumour and rhabdomyosarcoma: It is a vesicant and can cause radiation recall.

Why the other options are wrong:
✘ Adult prostate cancer: Not used.
✘ Breast cancer in adults: Not usual.
✘ Hepatitis B: Not a cancer.'),
('Oncology · Pharmacology & Calculations', 'Mitomycin C is instilled into the bladder (intravesically) to', '["Prevent kidney stones", "Reduce recurrence of superficial bladder cancer after TURBT", "Treat prostate enlargement", "Treat urinary tract infection"]'::jsonb, 1, '✔ Reduce recurrence of superficial bladder cancer after TURBT: The patient holds the drug in the bladder for about 1–2 hours, then voids; toilets are flushed twice.

Why the other options are wrong:
✘ Treat urinary tract infection: Not an antibiotic in this use.
✘ Prevent kidney stones: Not its role.
✘ Treat prostate enlargement: Not its role.'),
('Oncology · Pharmacology & Calculations', 'Intravesical BCG for bladder cancer works by', '["Directly poisoning DNA like cisplatin", "Killing all bacteria in the urine", "Blocking testosterone", "Stimulating a local immune reaction in the bladder lining"]'::jsonb, 3, '✔ Stimulating a local immune reaction in the bladder lining: Precautions are needed as BCG is a live organism; watch for fever and cystitis.

Why the other options are wrong:
✘ Killing all bacteria in the urine: Not its role.
✘ Directly poisoning DNA like cisplatin: Not its mechanism.
✘ Blocking testosterone: Not its mechanism.'),
('Oncology · Pharmacology & Calculations', 'Irinotecan can cause EARLY diarrhoea with sweating and cramps during infusion, which is treated with', '["Loperamide only", "Antibiotics", "Atropine, because it is a cholinergic reaction", "Ondansetron"]'::jsonb, 2, '✔ Atropine, because it is a cholinergic reaction: Delayed diarrhoea (after 24 hours) is treated with high-dose loperamide.

Why the other options are wrong:
✘ Loperamide only: That is for delayed diarrhoea.
✘ Ondansetron: Treats nausea.
✘ Antibiotics: Not for cholinergic symptoms.'),
('Oncology · Pharmacology & Calculations', 'Docetaxel commonly causes', '["Haemorrhagic cystitis", "Hearing loss only", "Fluid retention, neutropenia, nail changes and neuropathy", "Red urine"]'::jsonb, 2, '✔ Fluid retention, neutropenia, nail changes and neuropathy: Dexamethasone premedication reduces fluid retention and hypersensitivity.

Why the other options are wrong:
✘ Red urine: Doxorubicin.
✘ Hearing loss only: Cisplatin.
✘ Haemorrhagic cystitis: Cyclophosphamide/ifosfamide.'),
('Oncology · Pharmacology & Calculations', 'Vinorelbine, a vinca alkaloid, is used in', '["Breast and lung cancer", "Choriocarcinoma only", "Myeloma only", "Prostate cancer only"]'::jsonb, 0, '✔ Breast and lung cancer: It is a vesicant and causes neutropenia and constipation.

Why the other options are wrong:
✘ Prostate cancer only: Not its main use.
✘ Myeloma only: Not its main use.
✘ Choriocarcinoma only: Not its main use.'),
('Oncology · Pharmacology & Calculations', 'Ifosfamide can cause confusion and drowsiness (encephalopathy). The treatment that may be used is', '["Giving vincristine", "Stopping the infusion and giving methylene blue as prescribed", "Ignoring it as tiredness", "Increasing the infusion rate"]'::jsonb, 1, '✔ Stopping the infusion and giving methylene blue as prescribed: Report any confusion during treatment.

Why the other options are wrong:
✘ Increasing the infusion rate: Worsens toxicity.
✘ Giving vincristine: Not related.
✘ Ignoring it as tiredness: May progress to coma.'),
('Oncology · Pharmacology & Calculations', 'Pemetrexed requires pre-treatment with', '["Folic acid and vitamin B12 injections, plus dexamethasone", "Vitamin K", "Insulin", "Iron infusion"]'::jsonb, 0, '✔ Folic acid and vitamin B12 injections, plus dexamethasone: These reduce marrow toxicity and skin rash.

Why the other options are wrong:
✘ Vitamin K: Not required.
✘ Iron infusion: Not required.
✘ Insulin: Not required.'),
('Oncology · Pharmacology & Calculations', 'Bevacizumab blocks VEGF. A key nursing check before each dose is', '["Eye pressure only", "Blood pressure and urine protein, and avoiding it close to surgery", "Hair count", "Hearing test"]'::jsonb, 1, '✔ Blood pressure and urine protein, and avoiding it close to surgery: It can cause hypertension, proteinuria, bleeding, poor wound healing and bowel perforation.

Why the other options are wrong:
✘ Hearing test: Not the key check.
✘ Hair count: Not relevant.
✘ Eye pressure only: Not the key check.'),
('Oncology · Pharmacology & Calculations', 'Cetuximab (anti-EGFR) often causes', '["Haemorrhagic cystitis", "An acne-like rash, which may indicate response", "Red urine", "Hearing loss"]'::jsonb, 1, '✔ An acne-like rash, which may indicate response: Advise moisturisers, sun protection and report severe rash.

Why the other options are wrong:
✘ Red urine: Not correct.
✘ Haemorrhagic cystitis: Not correct.
✘ Hearing loss: Not correct.'),
('Oncology · Pharmacology & Calculations', 'Abiraterone for advanced prostate cancer is taken with', '["Prednisolone, to prevent mineralocorticoid side effects such as low potassium and hypertension", "Oestrogen patches always", "Vitamin A", "Testosterone"]'::jsonb, 0, '✔ Prednisolone, to prevent mineralocorticoid side effects such as low potassium and hypertension: Monitor BP, potassium and liver function.

Why the other options are wrong:
✘ Testosterone: Would fuel the cancer.
✘ Oestrogen patches always: Not the companion drug.
✘ Vitamin A: Not required.'),
('Oncology · Pharmacology & Calculations', 'Denosumab, used for bone metastases, may cause', '["Red urine", "Low calcium and, rarely, osteonecrosis of the jaw", "Hair loss", "High calcium"]'::jsonb, 1, '✔ Low calcium and, rarely, osteonecrosis of the jaw: Give calcium and vitamin D and check teeth before starting.

Why the other options are wrong:
✘ High calcium: It lowers calcium.
✘ Hair loss: Not typical.
✘ Red urine: Not correct.'),
('Oncology · Pharmacology & Calculations', 'Anastrozole is contraindicated in', '["Premenopausal women unless ovarian function is suppressed", "Women who have had a mastectomy", "Women over 60", "Postmenopausal women with ER-positive breast cancer"]'::jsonb, 0, '✔ Premenopausal women unless ovarian function is suppressed: Aromatase inhibitors cannot stop ovarian oestrogen production.

Why the other options are wrong:
✘ Postmenopausal women with ER-positive breast cancer: This is its main use.
✘ Women who have had a mastectomy: Not a contraindication.
✘ Women over 60: Not a contraindication.'),
('Oncology · Pharmacology & Calculations', 'Mesna is given orally or IV with ifosfamide at specific times because', '["It treats neutropenia", "It is an antiemetic", "Its protection of the bladder must overlap the time toxic metabolites (acrolein) are in the urine", "It makes ifosfamide stronger"]'::jsonb, 2, '✔ Its protection of the bladder must overlap the time toxic metabolites (acrolein) are in the urine: Missed doses risk haemorrhagic cystitis.

Why the other options are wrong:
✘ It is an antiemetic: Not its role.
✘ It treats neutropenia: Not its role.
✘ It makes ifosfamide stronger: It does not affect anticancer effect.'),
('Oncology · Pharmacology & Calculations', 'A drug label says "Cytotoxic — handle with care". Which action is UNSAFE?', '["Crushing the tablets in an open mortar on the ward", "Using a dedicated tablet counter", "Washing hands after handling", "Wearing gloves when handling tablets"]'::jsonb, 0, '✔ Crushing the tablets in an open mortar on the ward: Crushing releases powder that can be inhaled; seek a liquid form or advice.

Why the other options are wrong:
✘ Wearing gloves when handling tablets: Safe.
✘ Using a dedicated tablet counter: Safe.
✘ Washing hands after handling: Safe.'),
('Oncology · Side Effects & Symptom Management', 'Neutropenic patients are advised to avoid', '["Brushing teeth with a soft brush", "Gardening, cleaning bird cages or animal litter, and crowded places during the nadir", "Washing their hands", "Drinking boiled water"]'::jsonb, 1, '✔ Gardening, cleaning bird cages or animal litter, and crowded places during the nadir: These expose them to fungi and bacteria.

Why the other options are wrong:
✘ Washing their hands: Hand hygiene is essential.
✘ Drinking boiled water: Safe.
✘ Brushing teeth with a soft brush: Safe and helpful.'),
('Oncology · Side Effects & Symptom Management', 'A patient with severe thrombocytopenia needs an injection of a drug that is available IM or SC. The nurse should', '["Give it IM in both buttocks", "Give it IM deeply with a large needle", "Ask for an alternative route (oral or IV) and avoid IM injection", "Give it IM and massage firmly"]'::jsonb, 2, '✔ Ask for an alternative route (oral or IV) and avoid IM injection: IM injections can cause haematomas when platelets are low.

Why the other options are wrong:
✘ Give it IM deeply with a large needle: Risk of haematoma.
✘ Give it IM and massage firmly: Increases bleeding.
✘ Give it IM in both buttocks: Increases bleeding risk.'),
('Oncology · Side Effects & Symptom Management', 'Signs of chemotherapy-related cardiotoxicity the nurse should report include', '["Increased appetite", "Clear urine", "Hair regrowth", "Breathlessness on lying flat, ankle swelling, palpitations and reduced exercise tolerance"]'::jsonb, 3, '✔ Breathlessness on lying flat, ankle swelling, palpitations and reduced exercise tolerance: These suggest heart failure; check weight and heart function.

Why the other options are wrong:
✘ Increased appetite: Not cardiac.
✘ Hair regrowth: Not cardiac.
✘ Clear urine: Not cardiac.'),
('Oncology · Side Effects & Symptom Management', 'Hearing loss and ringing in the ears during treatment suggest toxicity from', '["Ondansetron", "Doxorubicin", "Cisplatin", "Vincristine"]'::jsonb, 2, '✔ Cisplatin: Report tinnitus; audiometry may be needed, especially in children.

Why the other options are wrong:
✘ Vincristine: Neuropathy, not ototoxicity mainly.
✘ Doxorubicin: Cardiotoxicity.
✘ Ondansetron: Not ototoxic.'),
('Oncology · Side Effects & Symptom Management', 'Haemorrhagic cystitis presents with', '["Black stools only", "Skin rash only", "Blood in the urine, painful frequent urination and clots", "Hearing loss"]'::jsonb, 2, '✔ Blood in the urine, painful frequent urination and clots: Encourage high fluid intake, frequent voiding and give mesna as prescribed.

Why the other options are wrong:
✘ Black stools only: That is GI bleeding.
✘ Skin rash only: Not cystitis.
✘ Hearing loss: Not cystitis.'),
('Oncology · Side Effects & Symptom Management', 'Constipation is a typical side effect of vincristine because', '["It causes dehydration from diarrhoea", "It blocks bile production", "It damages the autonomic nerves of the gut (autonomic neuropathy)", "It increases dietary fibre"]'::jsonb, 2, '✔ It damages the autonomic nerves of the gut (autonomic neuropathy): Give prophylactic laxatives; severe cases can cause paralytic ileus.

Why the other options are wrong:
✘ It blocks bile production: Not the mechanism.
✘ It causes dehydration from diarrhoea: Opposite effect.
✘ It increases dietary fibre: Not correct.'),
('Oncology · Side Effects & Symptom Management', 'A patient''s skin turns dark along veins used for chemotherapy. This is', '["Extravasation always", "DVT always", "Serpentine hyperpigmentation, often from 5-FU, and usually harmless", "Allergy requiring stopping treatment"]'::jsonb, 2, '✔ Serpentine hyperpigmentation, often from 5-FU, and usually harmless: Explain to reduce anxiety.

Why the other options are wrong:
✘ Extravasation always: Not usually.
✘ DVT always: Different signs.
✘ Allergy requiring stopping treatment: Not usually.'),
('Oncology · Side Effects & Symptom Management', 'A patient asks how to cope with chemotherapy-related taste changes (metallic taste). Advice includes', '["Stopping eating altogether", "Using metal cutlery more often", "Using plastic cutlery, sucking sugar-free mints, and flavouring food with herbs, lemon or spices if the mouth is not sore", "Avoiding all fluids"]'::jsonb, 2, '✔ Using plastic cutlery, sucking sugar-free mints, and flavouring food with herbs, lemon or spices if the mouth is not sore: Good mouth care also helps.

Why the other options are wrong:
✘ Using metal cutlery more often: Worsens metallic taste.
✘ Avoiding all fluids: Worsens dry mouth.
✘ Stopping eating altogether: Leads to malnutrition.'),
('Oncology · Side Effects & Symptom Management', 'The main nursing aim with alopecia is to', '["Shave everyone''s head without consent", "Hide the risk from the patient", "Prepare the patient before it happens and support body image with information, scarves, wigs and gentle hair care", "Tell them it will never grow back"]'::jsonb, 2, '✔ Prepare the patient before it happens and support body image with information, scarves, wigs and gentle hair care: Hair usually regrows after treatment.

Why the other options are wrong:
✘ Hide the risk from the patient: Patients should be informed.
✘ Shave everyone''s head without consent: Must be the patient''s choice.
✘ Tell them it will never grow back: Usually not true.'),
('Oncology · Side Effects & Symptom Management', 'Mild nausea in a patient on palliative care caused by constipation is best treated by', '["Treating the constipation", "Ignoring it", "Increasing the opioid dose", "Giving a stronger antiemetic only"]'::jsonb, 0, '✔ Treating the constipation: Always look for the cause of nausea before choosing an antiemetic.

Why the other options are wrong:
✘ Increasing the opioid dose: Worsens constipation.
✘ Giving a stronger antiemetic only: Does not treat the cause.
✘ Ignoring it: Causes distress.'),
('Oncology · Common Cancers', 'Mrs R, 42, has a 6 cm breast mass with skin ulceration and matted axillary nodes but no distant spread. The usual first treatment is', '["Immediate discharge with herbs", "Neoadjuvant chemotherapy to shrink the tumour before surgery", "Hormone therapy alone in all cases", "Observation for 6 months"]'::jsonb, 1, '✔ Neoadjuvant chemotherapy to shrink the tumour before surgery: Locally advanced breast cancer is common in Nigeria; surgery and radiotherapy follow.

Why the other options are wrong:
✘ Immediate discharge with herbs: Not appropriate.
✘ Hormone therapy alone in all cases: Depends on receptors and fitness.
✘ Observation for 6 months: Delay worsens outcome.'),
('Oncology · Common Cancers', 'Seroma after mastectomy is', '["A blood clot in the leg", "A type of breast cancer", "Lymphoedema of the arm", "A collection of serous fluid under the skin flap after drain removal"]'::jsonb, 3, '✔ A collection of serous fluid under the skin flap after drain removal: It may need aspiration; watch for signs of infection.

Why the other options are wrong:
✘ A type of breast cancer: Not correct.
✘ Lymphoedema of the arm: Different.
✘ A blood clot in the leg: Different.'),
('Oncology · Common Cancers', 'Breast reconstruction after mastectomy can be done', '["Only in men", "Only 20 years after surgery", "Never after radiotherapy in any case", "At the same time as mastectomy (immediate) or later (delayed), using implants or the patient''s own tissue"]'::jsonb, 3, '✔ At the same time as mastectomy (immediate) or later (delayed), using implants or the patient''s own tissue: Discuss options before surgery.

Why the other options are wrong:
✘ Only 20 years after surgery: Not correct.
✘ Never after radiotherapy in any case: Possible though more complex.
✘ Only in men: Not correct.'),
('Oncology · Common Cancers', 'Male breast cancer often presents late because', '["Men have no breast tissue", "It never spreads", "It is always painful early", "Men are unaware they can get breast cancer and may ignore a lump behind the nipple"]'::jsonb, 3, '✔ Men are unaware they can get breast cancer and may ignore a lump behind the nipple: Any male breast lump should be assessed.

Why the other options are wrong:
✘ It never spreads: It can spread.
✘ It is always painful early: Usually painless.
✘ Men have no breast tissue: Men have some breast tissue.'),
('Oncology · Common Cancers', 'A woman with advanced cervical cancer develops continuous leakage of urine from the vagina. This suggests', '["A vesicovaginal fistula from tumour invasion or radiotherapy", "Normal menstruation", "Urinary tract infection only", "Pregnancy"]'::jsonb, 0, '✔ A vesicovaginal fistula from tumour invasion or radiotherapy: Provide skin care, pads and dignity, and refer for assessment.

Why the other options are wrong:
✘ Normal menstruation: Not correct.
✘ Urinary tract infection only: Not the main problem.
✘ Pregnancy: Not correct.'),
('Oncology · Common Cancers', 'Bilateral leg swelling, back pain and reduced urine output in advanced cervical cancer may indicate', '["Normal ageing", "Dehydration only", "Pelvic spread compressing veins and the ureters (obstructive kidney failure)", "Malaria"]'::jsonb, 2, '✔ Pelvic spread compressing veins and the ureters (obstructive kidney failure): Ureteric stents or nephrostomy may relieve obstruction.

Why the other options are wrong:
✘ Normal ageing: Not correct.
✘ Malaria: Not correct.
✘ Dehydration only: Not the full picture.'),
('Oncology · Common Cancers', 'Which symptom is a "red flag" for colorectal cancer requiring urgent referral?', '["Passing wind", "Constipation for one day while travelling", "Rectal bleeding with change in bowel habit in a person over 40, or unexplained iron-deficiency anaemia", "A single episode of diarrhoea after street food"]'::jsonb, 2, '✔ Rectal bleeding with change in bowel habit in a person over 40, or unexplained iron-deficiency anaemia: Early colonoscopy improves outcomes.

Why the other options are wrong:
✘ A single episode of diarrhoea after street food: Usually infection.
✘ Constipation for one day while travelling: Not a red flag.
✘ Passing wind: Normal.'),
('Oncology · Common Cancers', 'A patient with HCC has gross ascites, jaundice and confusion. Care is mainly', '["High-protein IV feeding only", "Strenuous exercise", "Palliative care with symptom control, paracentesis for comfort, lactulose for confusion and family support", "Major liver resection immediately"]'::jsonb, 2, '✔ Palliative care with symptom control, paracentesis for comfort, lactulose for confusion and family support: Advanced HCC has a poor prognosis.

Why the other options are wrong:
✘ Major liver resection immediately: Not suitable at this stage.
✘ High-protein IV feeding only: Not the focus.
✘ Strenuous exercise: Not appropriate.'),
('Oncology · Common Cancers', 'Hoarseness lasting more than 3 weeks in a smoker should be investigated for', '["Common cold", "Malaria", "Laryngeal cancer", "Normal ageing"]'::jsonb, 2, '✔ Laryngeal cancer: Laryngoscopy is needed; stopping smoking is essential.

Why the other options are wrong:
✘ Common cold: Should settle quickly.
✘ Normal ageing: Not normal.
✘ Malaria: Not related.'),
('Oncology · Common Cancers', 'A patient after neck dissection for oral cancer is at risk of airway obstruction from', '["Hearing loss", "Hair loss", "Dry skin only", "Swelling and haematoma in the neck"]'::jsonb, 3, '✔ Swelling and haematoma in the neck: Monitor breathing and neck swelling closely; keep suction and tracheostomy equipment ready.

Why the other options are wrong:
✘ Hair loss: Not related.
✘ Dry skin only: Not the main risk.
✘ Hearing loss: Not the main risk.'),
('Oncology · Common Cancers', 'Leukoplakia in the mouth is', '["A fungal infection that wipes off", "A normal tooth stain", "Always harmless", "A white patch that may be pre-malignant, especially in smokers and tobacco chewers"]'::jsonb, 3, '✔ A white patch that may be pre-malignant, especially in smokers and tobacco chewers: It should be biopsied if persistent.

Why the other options are wrong:
✘ Always harmless: Can be pre-cancerous.
✘ A fungal infection that wipes off: That is candida.
✘ A normal tooth stain: Not correct.'),
('Oncology · Common Cancers', 'Finger clubbing with a chronic cough and weight loss in a smoker suggests', '["Normal ageing", "Iron overload", "Skin cancer", "Lung cancer"]'::jsonb, 3, '✔ Lung cancer: Clubbing is also seen in other chronic lung and heart diseases.

Why the other options are wrong:
✘ Normal ageing: Not normal.
✘ Iron overload: Not typical.
✘ Skin cancer: Not typical.'),
('Oncology · Common Cancers', 'A Pancoast tumour at the lung apex may cause', '["Shoulder and arm pain and Horner''s syndrome (drooping eyelid, small pupil, reduced sweating)", "Hearing loss", "Ankle swelling only", "Red urine"]'::jsonb, 0, '✔ Shoulder and arm pain and Horner''s syndrome (drooping eyelid, small pupil, reduced sweating): It invades nerves at the thoracic inlet.

Why the other options are wrong:
✘ Ankle swelling only: Not typical.
✘ Hearing loss: Not typical.
✘ Red urine: Not typical.'),
('Oncology · Common Cancers', 'Kaposi sarcoma lesions in the mouth need', '["Gentle mouth care, analgesia, soft diet and treatment with ART and chemotherapy", "Vigorous scrubbing", "Hot spicy food", "No care"]'::jsonb, 0, '✔ Gentle mouth care, analgesia, soft diet and treatment with ART and chemotherapy: They can bleed and make eating painful.

Why the other options are wrong:
✘ Vigorous scrubbing: Causes bleeding.
✘ No care: Causes pain and poor nutrition.
✘ Hot spicy food: Worsens pain.'),
('Oncology · Common Cancers', 'Thyroid cancer is often treated with surgery followed by', '["Radioactive iodine and lifelong thyroxine replacement (also suppresses TSH)", "Nothing further", "Tamoxifen", "Bleomycin"]'::jsonb, 0, '✔ Radioactive iodine and lifelong thyroxine replacement (also suppresses TSH): Thyroglobulin is used as a tumour marker after treatment.

Why the other options are wrong:
✘ Bleomycin: Not standard.
✘ Tamoxifen: Not used.
✘ Nothing further: Follow-up is needed.'),
('Oncology · Common Cancers', 'The commonest primary malignant bone tumour in adolescents is', '["Wilms tumour", "Multiple myeloma", "Osteosarcoma", "Retinoblastoma"]'::jsonb, 2, '✔ Osteosarcoma: It often occurs around the knee during the growth spurt.

Why the other options are wrong:
✘ Multiple myeloma: A blood cancer of older adults.
✘ Retinoblastoma: An eye tumour.
✘ Wilms tumour: A kidney tumour.'),
('Oncology · Common Cancers', 'Rhabdomyosarcoma is a childhood cancer of', '["The bone marrow", "The kidney", "Skeletal muscle cells, often in the head and neck, bladder or limbs", "The retina"]'::jsonb, 2, '✔ Skeletal muscle cells, often in the head and neck, bladder or limbs: It is treated with chemotherapy, surgery and radiotherapy.

Why the other options are wrong:
✘ The retina: That is retinoblastoma.
✘ The kidney: That is Wilms tumour.
✘ The bone marrow: That is leukaemia.'),
('Oncology · Common Cancers', 'A woman with a breast cancer history now has new back pain and a high calcium. The most likely explanation is', '["Kidney stones from diet only", "Pregnancy", "Simple muscle strain", "Bone metastases with hypercalcaemia"]'::jsonb, 3, '✔ Bone metastases with hypercalcaemia: Arrange imaging and treat calcium; watch for spinal cord compression.

Why the other options are wrong:
✘ Simple muscle strain: Must not be assumed.
✘ Kidney stones from diet only: Less likely.
✘ Pregnancy: Not likely.'),
('Oncology · Oncologic Emergencies', 'Neutropenic sepsis can present WITHOUT fever in', '["Only children", "All patients equally", "Older adults and patients on steroids — they may show only confusion, low BP or feeling unwell", "No one, fever is always present"]'::jsonb, 2, '✔ Older adults and patients on steroids — they may show only confusion, low BP or feeling unwell: Treat any unwell patient after chemotherapy as possible sepsis.

Why the other options are wrong:
✘ All patients equally: Fever is usually present but not always.
✘ Only children: Not only children.
✘ No one, fever is always present: Not true.'),
('Oncology · Oncologic Emergencies', 'The sepsis six actions in the first hour include', '["Oxygen, blood cultures, IV antibiotics, IV fluids, measure lactate and monitor urine output", "Paracetamol only and wait", "Discharge with oral antibiotics in all cases", "Chest X-ray first, antibiotics tomorrow"]'::jsonb, 0, '✔ Oxygen, blood cultures, IV antibiotics, IV fluids, measure lactate and monitor urine output: These improve survival.

Why the other options are wrong:
✘ Paracetamol only and wait: Inadequate.
✘ Chest X-ray first, antibiotics tomorrow: Dangerous delay.
✘ Discharge with oral antibiotics in all cases: Unsafe for high-risk patients.'),
('Oncology · Oncologic Emergencies', 'In tumour lysis syndrome, the ECG may show', '["Always normal", "Only sinus bradycardia from cold", "Tall peaked T waves from hyperkalaemia", "ST elevation from a heart attack only"]'::jsonb, 2, '✔ Tall peaked T waves from hyperkalaemia: Arrhythmia can be fatal; calcium gluconate protects the heart.

Why the other options are wrong:
✘ Always normal: Not true.
✘ Only sinus bradycardia from cold: Not the typical change.
✘ ST elevation from a heart attack only: Not the typical change.'),
('Oncology · Oncologic Emergencies', 'Calcium gluconate is given in severe hyperkalaemia to', '["Relieve pain", "Stabilise the heart muscle membrane and prevent arrhythmias", "Treat hypercalcaemia", "Lower the potassium level directly"]'::jsonb, 1, '✔ Stabilise the heart muscle membrane and prevent arrhythmias: It does not lower potassium; insulin–glucose and other treatments shift or remove potassium.

Why the other options are wrong:
✘ Lower the potassium level directly: It does not lower potassium.
✘ Treat hypercalcaemia: It would worsen it.
✘ Relieve pain: Not its purpose.'),
('Oncology · Oncologic Emergencies', 'Rasburicase is contraindicated in patients with', '["G6PD deficiency, because it can cause severe haemolysis", "Breast cancer", "Hypertension", "Diabetes"]'::jsonb, 0, '✔ G6PD deficiency, because it can cause severe haemolysis: Screen high-risk patients; G6PD deficiency is common in Nigeria.

Why the other options are wrong:
✘ Hypertension: Not a contraindication.
✘ Diabetes: Not a contraindication.
✘ Breast cancer: Not a contraindication.'),
('Oncology · Oncologic Emergencies', 'A patient with a brain tumour has a generalised seizure. The FIRST nursing action is to', '["Put a spoon in the mouth", "Pour water in the mouth", "Restrain the limbs firmly", "Protect from injury, time the seizure, and turn to the recovery position once it stops; give the prescribed anticonvulsant if it lasts more than 5 minutes"]'::jsonb, 3, '✔ Protect from injury, time the seizure, and turn to the recovery position once it stops; give the prescribed anticonvulsant if it lasts more than 5 minutes: Check airway and oxygen.

Why the other options are wrong:
✘ Restrain the limbs firmly: Causes injury.
✘ Put a spoon in the mouth: Causes injury.
✘ Pour water in the mouth: Risk of aspiration.'),
('Oncology · Oncologic Emergencies', 'Massive haemoptysis in a lung cancer patient receiving palliative care is managed by', '["Using white towels to monitor blood loss", "Leaving the patient alone to find help without calling", "Staying with the patient, positioning on the side of the bleeding lung, using dark towels and giving prescribed midazolam to reduce distress", "Lying the patient flat on the back"]'::jsonb, 2, '✔ Staying with the patient, positioning on the side of the bleeding lung, using dark towels and giving prescribed midazolam to reduce distress: Prepare the family where this risk is known.

Why the other options are wrong:
✘ Leaving the patient alone to find help without calling: Stay and call for help.
✘ Using white towels to monitor blood loss: Dark towels reduce distress.
✘ Lying the patient flat on the back: Risk of choking.'),
('Oncology · Oncologic Emergencies', 'Malignant pericardial effusion with tamponade causes pulsus paradoxus, which is', '["A very slow pulse", "A rise in pulse during sleep", "Irregular pulse in atrial fibrillation", "A fall in systolic blood pressure of more than 10 mmHg on inspiration"]'::jsonb, 3, '✔ A fall in systolic blood pressure of more than 10 mmHg on inspiration: It is a sign of cardiac compression.

Why the other options are wrong:
✘ A rise in pulse during sleep: Not correct.
✘ A very slow pulse: Not correct.
✘ Irregular pulse in atrial fibrillation: Not correct.'),
('Oncology · Palliative & End-of-Life Care', 'Oral morphine solution 10 mg every 4 hours equals a total daily dose of', '["60 mg", "240 mg", "40 mg", "10 mg"]'::jsonb, 0, '✔ 60 mg: Six doses × 10 mg = 60 mg; it may be converted to modified-release 30 mg twice daily.

Why the other options are wrong:
✘ 40 mg: Four doses only.
✘ 10 mg: Single dose only.
✘ 240 mg: Not correct.'),
('Oncology · Palliative & End-of-Life Care', 'A patient''s pain is "breakthrough" when', '["The pain is completely absent", "It flares above a background that is otherwise controlled by regular analgesia", "The patient has no regular analgesia", "It occurs only after death"]'::jsonb, 1, '✔ It flares above a background that is otherwise controlled by regular analgesia: Treat with as-needed immediate-release doses.

Why the other options are wrong:
✘ The patient has no regular analgesia: That is uncontrolled pain.
✘ The pain is completely absent: Not breakthrough.
✘ It occurs only after death: Not correct.'),
('Oncology · Palliative & End-of-Life Care', 'Incident pain, such as pain on moving or dressing changes, is best managed by', '["Avoiding all movement for ever", "Giving a breakthrough dose 20–30 minutes before the activity", "Doubling the regular dose permanently", "Waiting until after the activity"]'::jsonb, 1, '✔ Giving a breakthrough dose 20–30 minutes before the activity: Pre-emptive analgesia improves comfort.

Why the other options are wrong:
✘ Waiting until after the activity: Pain is already present.
✘ Avoiding all movement for ever: Causes complications.
✘ Doubling the regular dose permanently: May cause toxicity at rest.'),
('Oncology · Palliative & End-of-Life Care', 'The "double effect" principle in palliative care means', '["Giving drugs intended to relieve suffering is ethical even if a possible, unintended effect is to shorten life", "Giving two drugs at once always", "Treating two patients together", "Doubling every dose"]'::jsonb, 0, '✔ Giving drugs intended to relieve suffering is ethical even if a possible, unintended effect is to shorten life: Correctly titrated opioids rarely shorten life.

Why the other options are wrong:
✘ Giving two drugs at once always: Not the meaning.
✘ Doubling every dose: Not the meaning.
✘ Treating two patients together: Not the meaning.'),
('Oncology · Palliative & End-of-Life Care', 'In Nigeria, the main barrier to good cancer pain control is', '["Too much morphine available", "Nurses are not allowed to assess pain", "Poor availability of oral morphine and fear of opioids among staff, patients and families", "Patients feel no pain"]'::jsonb, 2, '✔ Poor availability of oral morphine and fear of opioids among staff, patients and families: Advocacy, training and supply systems help.

Why the other options are wrong:
✘ Too much morphine available: Not the problem.
✘ Patients feel no pain: Pain is common.
✘ Nurses are not allowed to assess pain: Nurses should assess pain.'),
('Oncology · Palliative & End-of-Life Care', 'A palliative patient is unable to take oral medicines. Which route is usually preferred?', '["Intramuscular every hour", "Rectal for all drugs", "No medicines at all", "Subcutaneous (injections or syringe driver)"]'::jsonb, 3, '✔ Subcutaneous (injections or syringe driver): It is simple, comfortable and can be used at home.

Why the other options are wrong:
✘ Intramuscular every hour: Painful.
✘ Rectal for all drugs: Not always suitable.
✘ No medicines at all: Symptoms still need treatment.'),
('Oncology · Palliative & End-of-Life Care', 'Terminal (palliative) sedation is', '["Proportionate use of sedatives to relieve refractory suffering at the end of life, after team and family discussion", "Euthanasia", "Withholding all symptom control", "Giving sedatives to all patients on admission"]'::jsonb, 0, '✔ Proportionate use of sedatives to relieve refractory suffering at the end of life, after team and family discussion: It is not euthanasia.

Why the other options are wrong:
✘ Euthanasia: Different intent.
✘ Giving sedatives to all patients on admission: Not appropriate.
✘ Withholding all symptom control: Not correct.'),
('Oncology · Palliative & End-of-Life Care', 'Fungating wounds often bleed because', '["Tumour tissue is fragile with abnormal blood vessels", "Dressings are too soft", "Patients scratch them deliberately", "They are always infected with malaria"]'::jsonb, 0, '✔ Tumour tissue is fragile with abnormal blood vessels: Use non-adherent dressings and gentle removal.

Why the other options are wrong:
✘ Patients scratch them deliberately: Not the main reason.
✘ They are always infected with malaria: Not correct.
✘ Dressings are too soft: Soft dressings are preferred.'),
('Oncology · Palliative & End-of-Life Care', 'Dignity therapy in palliative care helps patients', '["Choose their chemotherapy drugs", "Reflect on and record what matters most to them to leave for loved ones", "Plan their surgery", "Calculate their morphine doses"]'::jsonb, 1, '✔ Reflect on and record what matters most to them to leave for loved ones: It can reduce distress and give meaning.

Why the other options are wrong:
✘ Choose their chemotherapy drugs: Not its focus.
✘ Calculate their morphine doses: Not its focus.
✘ Plan their surgery: Not its focus.'),
('Oncology · Radiotherapy, Surgery & Other Treatments', 'Radiation-induced fatigue typically', '["Builds up during the course and may last weeks to months after it ends", "Is cured by sleeping all day", "Occurs only on the first day", "Means the treatment has failed"]'::jsonb, 0, '✔ Builds up during the course and may last weeks to months after it ends: Encourage gentle activity and rest balance.

Why the other options are wrong:
✘ Occurs only on the first day: Usually cumulative.
✘ Means the treatment has failed: Not related to response.
✘ Is cured by sleeping all day: Too much rest worsens fatigue.'),
('Oncology · Radiotherapy, Surgery & Other Treatments', 'A patient having radiotherapy to the brain may experience', '["Hair loss in the treated area, headache, nausea and fatigue", "Hair loss all over the body", "No side effects ever", "Improved memory"]'::jsonb, 0, '✔ Hair loss in the treated area, headache, nausea and fatigue: Steroids may reduce swelling.

Why the other options are wrong:
✘ Hair loss all over the body: Only in the treated field.
✘ Improved memory: Not typical.
✘ No side effects ever: Side effects are common.'),
('Oncology · Radiotherapy, Surgery & Other Treatments', 'Stereotactic radiotherapy (radiosurgery) delivers', '["Surgery with a knife", "Very high, precise doses to small targets in a few sessions", "Chemotherapy into the brain", "Low doses to the whole body"]'::jsonb, 1, '✔ Very high, precise doses to small targets in a few sessions: Used for small brain metastases and early lung cancers.

Why the other options are wrong:
✘ Low doses to the whole body: That is total body irradiation.
✘ Surgery with a knife: It is radiotherapy.
✘ Chemotherapy into the brain: Not correct.'),
('Oncology · Radiotherapy, Surgery & Other Treatments', 'Osteoradionecrosis of the jaw after head and neck radiotherapy is reduced by', '["Removing all teeth after radiotherapy", "Smoking more", "Dental treatment before radiotherapy and avoiding extractions afterwards if possible", "Hot drinks"]'::jsonb, 2, '✔ Dental treatment before radiotherapy and avoiding extractions afterwards if possible: Good oral hygiene and fluoride are essential.

Why the other options are wrong:
✘ Removing all teeth after radiotherapy: Increases risk.
✘ Smoking more: Worsens healing.
✘ Hot drinks: Not protective.'),
('Oncology · Radiotherapy, Surgery & Other Treatments', 'Laparoscopic (keyhole) cancer surgery compared with open surgery usually gives', '["No need for anaesthesia", "Less pain, smaller wounds and faster recovery", "Larger wounds", "More blood loss always"]'::jsonb, 1, '✔ Less pain, smaller wounds and faster recovery: Cancer outcomes are similar in suitable patients.

Why the other options are wrong:
✘ Larger wounds: Not correct.
✘ More blood loss always: Usually less.
✘ No need for anaesthesia: General anaesthesia is needed.'),
('Oncology · Radiotherapy, Surgery & Other Treatments', 'Enhanced recovery after cancer surgery includes', '["Prolonged bed rest", "Avoiding analgesia", "Pre-operative carbohydrate drinks, early mobilisation, early oral feeding and good pain control", "Nil by mouth for a week"]'::jsonb, 2, '✔ Pre-operative carbohydrate drinks, early mobilisation, early oral feeding and good pain control: These reduce complications and length of stay.

Why the other options are wrong:
✘ Prolonged bed rest: Increases complications.
✘ Nil by mouth for a week: Delays recovery.
✘ Avoiding analgesia: Pain delays mobilisation.'),
('Oncology · Radiotherapy, Surgery & Other Treatments', 'A neobladder after cystectomy means', '["A kidney transplant", "A urostomy bag", "A new bladder made from bowel and joined to the urethra so the patient voids without a stoma", "A colostomy"]'::jsonb, 2, '✔ A new bladder made from bowel and joined to the urethra so the patient voids without a stoma: Patients learn timed voiding and may need self-catheterisation.

Why the other options are wrong:
✘ A urostomy bag: That is an ileal conduit.
✘ A kidney transplant: Not correct.
✘ A colostomy: Not correct.'),
('Oncology · Radiotherapy, Surgery & Other Treatments', 'Radiofrequency ablation is used for', '["Cervical screening", "Treating bone fractures", "Destroying small liver tumours with heat", "Blood transfusion"]'::jsonb, 2, '✔ Destroying small liver tumours with heat: It is an option for small HCC or metastases.

Why the other options are wrong:
✘ Treating bone fractures: Not its use.
✘ Cervical screening: Not its use.
✘ Blood transfusion: Not its use.'),
('Oncology · Prevention, Screening & Diagnosis', 'A positive faecal occult blood test means', '["The patient has malaria", "The patient definitely has cancer", "No further action is needed", "Blood was detected in the stool and colonoscopy is needed to find the cause"]'::jsonb, 3, '✔ Blood was detected in the stool and colonoscopy is needed to find the cause: It may be due to polyps, cancer, haemorrhoids or other causes.

Why the other options are wrong:
✘ The patient definitely has cancer: Not necessarily.
✘ No further action is needed: Further tests are needed.
✘ The patient has malaria: Not related.'),
('Oncology · Prevention, Screening & Diagnosis', 'Colposcopy is', '["A blood test for HPV", "Magnified examination of the cervix after an abnormal screening result, with biopsy of abnormal areas", "Examination of the colon", "An ultrasound of the breast"]'::jsonb, 1, '✔ Magnified examination of the cervix after an abnormal screening result, with biopsy of abnormal areas: It guides treatment of pre-cancer.

Why the other options are wrong:
✘ Examination of the colon: That is colonoscopy.
✘ An ultrasound of the breast: Not correct.
✘ A blood test for HPV: Not correct.'),
('Oncology · Prevention, Screening & Diagnosis', 'PET-CT scanning shows', '["Hearing levels", "Only bone fractures", "Metabolically active tissue such as cancer using a radioactive glucose tracer", "Blood groups"]'::jsonb, 2, '✔ Metabolically active tissue such as cancer using a radioactive glucose tracer: Used for staging lymphoma and other cancers.

Why the other options are wrong:
✘ Only bone fractures: Not its main use.
✘ Blood groups: Not correct.
✘ Hearing levels: Not correct.'),
('Oncology · Prevention, Screening & Diagnosis', 'Before an MRI scan the nurse must check', '["That the patient is wearing jewellery", "For metal implants, pacemakers, aneurysm clips and metal fragments, and remove metal objects", "That the patient has eaten a large meal", "Only the patient''s blood group"]'::jsonb, 1, '✔ For metal implants, pacemakers, aneurysm clips and metal fragments, and remove metal objects: The strong magnet can move metal and harm the patient.

Why the other options are wrong:
✘ Only the patient''s blood group: Not the main check.
✘ That the patient has eaten a large meal: Not required.
✘ That the patient is wearing jewellery: Must be removed.'),
('Oncology · Prevention, Screening & Diagnosis', 'Excessive delay between first symptoms and diagnosis is called', '["Cachexia", "Remission", "Metastasis", "Patient delay or system delay, depending on where it occurs"]'::jsonb, 3, '✔ Patient delay or system delay, depending on where it occurs: Both contribute to late-stage presentation.

Why the other options are wrong:
✘ Remission: Not correct.
✘ Metastasis: Not correct.
✘ Cachexia: Not correct.'),
('Oncology · Prevention, Screening & Diagnosis', 'Community health education about cancer is MOST effective when it', '["Frightens people with death images only", "Uses only medical jargon", "Uses local languages, trusted community and religious leaders, survivors'' stories and clear actions to take", "Is given once in a big city hospital only"]'::jsonb, 2, '✔ Uses local languages, trusted community and religious leaders, survivors'' stories and clear actions to take: This overcomes fear and myths.

Why the other options are wrong:
✘ Uses only medical jargon: Not understood.
✘ Is given once in a big city hospital only: Limited reach.
✘ Frightens people with death images only: May increase avoidance.'),
('Oncology · Cancer Biology & Epidemiology', 'Apoptosis is', '["Cell death from injury with inflammation", "Uncontrolled cell growth", "Programmed cell death that removes damaged cells", "Spread of cancer"]'::jsonb, 2, '✔ Programmed cell death that removes damaged cells: Cancer cells often avoid apoptosis, for example through loss of p53.

Why the other options are wrong:
✘ Uncontrolled cell growth: That is neoplasia.
✘ Cell death from injury with inflammation: That is necrosis.
✘ Spread of cancer: That is metastasis.'),
('Oncology · Cancer Biology & Epidemiology', 'Telomerase activity in cancer cells allows them to', '["Divide indefinitely (become \"immortal\")", "Die faster", "Stop dividing", "Become benign"]'::jsonb, 0, '✔ Divide indefinitely (become "immortal"): Normal cells stop dividing as telomeres shorten.

Why the other options are wrong:
✘ Die faster: Opposite.
✘ Stop dividing: Opposite.
✘ Become benign: Not correct.'),
('Oncology · Cancer Biology & Epidemiology', 'A neoplasm is', '["An infection", "Always malignant", "An abnormal mass of tissue growing in an uncoordinated way, benign or malignant", "A normal organ"]'::jsonb, 2, '✔ An abnormal mass of tissue growing in an uncoordinated way, benign or malignant: "Neoplasia" means new growth.

Why the other options are wrong:
✘ Always malignant: Can be benign.
✘ An infection: Not correct.
✘ A normal organ: Not correct.'),
('Oncology · Cancer Biology & Epidemiology', 'Initiation, promotion and progression describe', '["Phases of clinical trials", "Stages of wound healing", "Stages of grief", "The stages of carcinogenesis"]'::jsonb, 3, '✔ The stages of carcinogenesis: Initiation is DNA damage; promotion encourages growth of initiated cells; progression leads to invasion.

Why the other options are wrong:
✘ Stages of wound healing: Not correct.
✘ Stages of grief: Not correct.
✘ Phases of clinical trials: Not correct.'),
('Oncology · Cancer Biology & Epidemiology', 'The age-standardised incidence rate is used to', '["Count deaths only", "Calculate drug doses", "Measure survival of individuals", "Compare cancer rates between populations with different age structures"]'::jsonb, 3, '✔ Compare cancer rates between populations with different age structures: It removes the effect of age differences.

Why the other options are wrong:
✘ Count deaths only: That is mortality.
✘ Measure survival of individuals: Not correct.
✘ Calculate drug doses: Not correct.'),
('Oncology · Cancer Biology & Epidemiology', 'The leading cause of cancer deaths worldwide is', '["Testicular cancer", "Skin cancer", "Thyroid cancer", "Lung cancer"]'::jsonb, 3, '✔ Lung cancer: Smoking is the main cause. In Nigeria, breast, cervical, liver and prostate cancers are leading causes of death.

Why the other options are wrong:
✘ Skin cancer: Not leading.
✘ Thyroid cancer: Not leading.
✘ Testicular cancer: Not leading.'),
('Oncology · Psychosocial Care, Ethics & Research', 'A patient with cancer says, "Why me? I have done nothing wrong." The nurse''s best response is', '["\"Everyone dies of something.\"", "To listen, acknowledge his feelings and allow him to express his anger and fears", "\"It must be your lifestyle.\"", "Leave the room quickly"]'::jsonb, 1, '✔ To listen, acknowledge his feelings and allow him to express his anger and fears: This is a normal reaction; avoid arguing or blaming.

Why the other options are wrong:
✘ "Everyone dies of something.": Dismissive.
✘ "It must be your lifestyle.": Blaming.
✘ Leave the room quickly: Avoidance.'),
('Oncology · Psychosocial Care, Ethics & Research', 'Signs that a cancer patient may be clinically depressed include', '["Persistent low mood, loss of interest, hopelessness, guilt and thoughts of death for more than 2 weeks", "Asking many questions about treatment", "Wanting family present", "Occasional sadness after bad news"]'::jsonb, 0, '✔ Persistent low mood, loss of interest, hopelessness, guilt and thoughts of death for more than 2 weeks: Refer for assessment and treatment; ask directly about suicidal thoughts.

Why the other options are wrong:
✘ Occasional sadness after bad news: Normal reaction.
✘ Asking many questions about treatment: Usually healthy coping.
✘ Wanting family present: Normal.'),
('Oncology · Psychosocial Care, Ethics & Research', 'Asking directly about suicidal thoughts in a depressed cancer patient', '["Does not increase the risk and allows the nurse to keep the patient safe", "Should never be done", "Is illegal", "Puts the idea into the patient''s head"]'::jsonb, 0, '✔ Does not increase the risk and allows the nurse to keep the patient safe: Report any plans immediately.

Why the other options are wrong:
✘ Puts the idea into the patient''s head: A myth.
✘ Is illegal: Not correct.
✘ Should never be done: Should be done when concerned.'),
('Oncology · Psychosocial Care, Ethics & Research', 'The informed consent process for chemotherapy is valid only if the patient', '["Signs without reading", "Is unconscious", "Has capacity, receives adequate information and gives consent voluntarily", "Is pressured by the family"]'::jsonb, 2, '✔ Has capacity, receives adequate information and gives consent voluntarily: Consent can be withdrawn at any time.

Why the other options are wrong:
✘ Signs without reading: Not informed.
✘ Is pressured by the family: Not voluntary.
✘ Is unconscious: No capacity.'),
('Oncology · Psychosocial Care, Ethics & Research', 'Confidentiality means the nurse may share a patient''s diagnosis with', '["The healthcare team involved in care and others only with the patient''s consent (or as required by law)", "The patient''s employer", "Church members for prayers without consent", "Anyone who asks"]'::jsonb, 0, '✔ The healthcare team involved in care and others only with the patient''s consent (or as required by law): Relatives do not have an automatic right to information.

Why the other options are wrong:
✘ Anyone who asks: Breach of confidentiality.
✘ Church members for prayers without consent: Breach.
✘ The patient''s employer: Breach without consent.'),
('Oncology · Psychosocial Care, Ethics & Research', 'An oncology nurse who notices patients repeatedly missing radiotherapy because of transport costs should', '["Advocate for the patients by involving social workers, support groups and management to find solutions", "Do nothing because it is not clinical", "Blame the patients", "Discharge them from the clinic"]'::jsonb, 0, '✔ Advocate for the patients by involving social workers, support groups and management to find solutions: Advocacy is a key nursing role.

Why the other options are wrong:
✘ Discharge them from the clinic: Not appropriate.
✘ Blame the patients: Not helpful.
✘ Do nothing because it is not clinical: Social barriers affect outcomes.'),
('Oncology · Psychosocial Care, Ethics & Research', 'In research, a cohort study', '["Reviews published studies only", "Follows a group of people over time to see who develops a disease and why", "Studies only one patient", "Randomly assigns treatments"]'::jsonb, 1, '✔ Follows a group of people over time to see who develops a disease and why: Example: following smokers and non-smokers for lung cancer.

Why the other options are wrong:
✘ Randomly assigns treatments: That is a randomised controlled trial.
✘ Studies only one patient: That is a case report.
✘ Reviews published studies only: That is a systematic review.'),
('Oncology · Psychosocial Care, Ethics & Research', 'A case-control study of cervical cancer compares', '["Two chemotherapy drugs randomly", "Cancer rates in two countries only", "Women with cervical cancer (cases) with women without it (controls) to identify past exposures", "The same woman before and after treatment"]'::jsonb, 2, '✔ Women with cervical cancer (cases) with women without it (controls) to identify past exposures: It is efficient for studying rare diseases.

Why the other options are wrong:
✘ The same woman before and after treatment: Not case-control.
✘ Two chemotherapy drugs randomly: That is an RCT.
✘ Cancer rates in two countries only: That is ecological.'),
('Oncology · Psychosocial Care, Ethics & Research', 'The highest level of evidence for a nursing intervention usually comes from', '["Expert opinion", "Tradition", "A single case report", "Systematic reviews and meta-analyses of randomised controlled trials"]'::jsonb, 3, '✔ Systematic reviews and meta-analyses of randomised controlled trials: Expert opinion is the lowest level.

Why the other options are wrong:
✘ Expert opinion: The lowest level.
✘ A single case report: Low level.
✘ Tradition: Not evidence.'),
('Oncology · Paediatric Oncology', 'Retinoblastoma is treated with', '["Antibiotic eye drops", "Chemotherapy, focal treatments (laser, cryotherapy) and enucleation (eye removal) for advanced disease", "No treatment, it disappears", "Glasses only"]'::jsonb, 1, '✔ Chemotherapy, focal treatments (laser, cryotherapy) and enucleation (eye removal) for advanced disease: Early detection can save sight and life.

Why the other options are wrong:
✘ Glasses only: Not treatment.
✘ Antibiotic eye drops: Not treatment.
✘ No treatment, it disappears: It is fatal untreated.'),
('Oncology · Paediatric Oncology', 'After enucleation for retinoblastoma, parents should be taught', '["That the child will never go to school", "That follow-up is not needed", "Socket and prosthesis care, and to watch the other eye and attend follow-up", "To keep the socket dry forever without cleaning"]'::jsonb, 2, '✔ Socket and prosthesis care, and to watch the other eye and attend follow-up: Hereditary cases may affect the other eye.

Why the other options are wrong:
✘ That follow-up is not needed: Follow-up is essential.
✘ To keep the socket dry forever without cleaning: Cleaning is needed.
✘ That the child will never go to school: Children attend school.'),
('Oncology · Paediatric Oncology', 'A child with leukaemia has a low platelet count. Which activity should be avoided?', '["Contact sports and climbing", "Reading books", "Watching television", "Drawing"]'::jsonb, 0, '✔ Contact sports and climbing: These risk injury and bleeding; quiet play is encouraged.

Why the other options are wrong:
✘ Reading books: Safe.
✘ Drawing: Safe.
✘ Watching television: Safe.'),
('Oncology · Paediatric Oncology', 'Burkitt lymphoma in Nigeria most commonly presents as', '["A rapidly growing jaw swelling in a child of 4–10 years", "Painless haematuria in an elderly man", "A slow-growing breast lump in an adult", "A white pupil in a newborn"]'::jsonb, 0, '✔ A rapidly growing jaw swelling in a child of 4–10 years: Very fast growth means urgent referral and TLS precautions.

Why the other options are wrong:
✘ A slow-growing breast lump in an adult: Not typical.
✘ Painless haematuria in an elderly man: Not typical.
✘ A white pupil in a newborn: Retinoblastoma.'),
('Oncology · Haematological Cancers & Transplant', 'A blood film showing many blast cells suggests', '["Acute leukaemia", "Iron-deficiency anaemia only", "Malaria only", "Normal blood"]'::jsonb, 0, '✔ Acute leukaemia: Confirm by bone marrow examination and immunophenotyping.

Why the other options are wrong:
✘ Iron-deficiency anaemia only: Not with blasts.
✘ Normal blood: Blasts are not normal in blood.
✘ Malaria only: Blasts are not malaria.'),
('Oncology · Haematological Cancers & Transplant', 'Leucocyte-depleted blood products are used in oncology to', '["Increase infection risk", "Reduce febrile reactions, CMV transmission and alloimmunisation", "Replace platelets", "Increase white cells in the patient"]'::jsonb, 1, '✔ Reduce febrile reactions, CMV transmission and alloimmunisation: Irradiation is different and prevents GVHD.

Why the other options are wrong:
✘ Increase infection risk: Not correct.
✘ Increase white cells in the patient: Not correct.
✘ Replace platelets: Not correct.'),
('Oncology · Haematological Cancers & Transplant', 'An acute haemolytic transfusion reaction is most often caused by', '["ABO incompatibility from identification errors", "Warming blood correctly", "Using a filter giving set", "Slow infusion rate"]'::jsonb, 0, '✔ ABO incompatibility from identification errors: Strict bedside checking prevents it.

Why the other options are wrong:
✘ Slow infusion rate: Not the cause.
✘ Warming blood correctly: Not the cause.
✘ Using a filter giving set: Not the cause.'),
('Oncology · Haematological Cancers & Transplant', 'Signs of an acute haemolytic transfusion reaction include', '["Increased appetite", "Slow improvement of energy over weeks", "Mild itching after 3 days only", "Fever, rigors, back or loin pain, hypotension, dark urine and anxiety soon after starting"]'::jsonb, 3, '✔ Fever, rigors, back or loin pain, hypotension, dark urine and anxiety soon after starting: Stop the transfusion immediately and call the doctor.

Why the other options are wrong:
✘ Slow improvement of energy over weeks: Not a reaction.
✘ Mild itching after 3 days only: Not typical.
✘ Increased appetite: Not a reaction.'),
('Oncology · Vascular Access & Nutrition', 'A skin-tunnelled catheter has a red, tender track along the tunnel. This suggests', '["Normal healing", "Allergy to saline", "Thrombosis only", "Tunnel infection, which usually requires removal of the catheter"]'::jsonb, 3, '✔ Tunnel infection, which usually requires removal of the catheter: Take swabs and cultures and inform the doctor.

Why the other options are wrong:
✘ Normal healing: Not normal.
✘ Thrombosis only: Different signs.
✘ Allergy to saline: Not correct.'),
('Oncology · Vascular Access & Nutrition', 'Implanted ports not in use should be flushed about every', '["Every hour", "Never", "4 weeks (or per local policy)", "Once a year"]'::jsonb, 2, '✔ 4 weeks (or per local policy): Regular flushing maintains patency.

Why the other options are wrong:
✘ Every hour: Not needed.
✘ Once a year: Too infrequent.
✘ Never: Risk of blockage.'),
('Oncology · Vascular Access & Nutrition', 'High-calorie oral supplements are best taken', '["Mixed with alcohol", "Instead of all food", "Between meals, chilled, in small amounts", "Only at midnight"]'::jsonb, 2, '✔ Between meals, chilled, in small amounts: This avoids spoiling appetite for meals.

Why the other options are wrong:
✘ Instead of all food: Food should continue where possible.
✘ Only at midnight: Not necessary.
✘ Mixed with alcohol: Not advised.'),
('Oncology · Vascular Access & Nutrition', 'A patient after oesophagectomy should be fed', '["Only carbonated drinks", "Initially through a jejunostomy or NG tube, then gradually orally as the anastomosis heals", "Lying flat after meals", "A large meal on the first day"]'::jsonb, 1, '✔ Initially through a jejunostomy or NG tube, then gradually orally as the anastomosis heals: Sit upright for meals and for 30 minutes afterwards.

Why the other options are wrong:
✘ A large meal on the first day: Risk of leak.
✘ Lying flat after meals: Increases reflux.
✘ Only carbonated drinks: Not appropriate.'),
('Oncology · Chemotherapy & Safe Handling', 'A nurse notices the chemotherapy bag label shows the right patient but a dose 10 times the prescription. The nurse should', '["Throw it away and say nothing", "Give one-tenth of the bag by guessing", "Not give it, quarantine the bag, inform the prescriber and pharmacy, and report the incident", "Give it because pharmacy prepared it"]'::jsonb, 2, '✔ Not give it, quarantine the bag, inform the prescriber and pharmacy, and report the incident: Independent checks exist to catch exactly this error.

Why the other options are wrong:
✘ Give it because pharmacy prepared it: Dangerous.
✘ Give one-tenth of the bag by guessing: Unsafe practice.
✘ Throw it away and say nothing: The error must be reported.'),
('Oncology · Chemotherapy & Safe Handling', 'When priming an IV line for a cytotoxic infusion, the safest practice is to', '["Expel air from a cytotoxic syringe into the air", "Prime the line with a compatible non-drug fluid (or in pharmacy) before the drug bag is attached", "Prime the line with the cytotoxic drug at the bedside into the sink", "Prime with the patient''s blood"]'::jsonb, 1, '✔ Prime the line with a compatible non-drug fluid (or in pharmacy) before the drug bag is attached: This avoids spraying drug into the air.

Why the other options are wrong:
✘ Prime the line with the cytotoxic drug at the bedside into the sink: Releases drug into the environment.
✘ Expel air from a cytotoxic syringe into the air: Creates aerosols.
✘ Prime with the patient''s blood: Not correct.'),
('Oncology · Chemotherapy & Safe Handling', 'A cytotoxic drug splashes into a nurse''s eye. The FIRST action is to', '["Apply a dry pad and continue working", "Irrigate the eye immediately with plenty of water or saline for at least 15 minutes", "Rub the eye", "Wait until the end of the shift"]'::jsonb, 1, '✔ Irrigate the eye immediately with plenty of water or saline for at least 15 minutes: Then seek medical review and report the incident.

Why the other options are wrong:
✘ Rub the eye: Spreads the drug.
✘ Wait until the end of the shift: Delays treatment.
✘ Apply a dry pad and continue working: Inadequate.'),
('Oncology · Chemotherapy & Safe Handling', 'Which patient factor increases the risk of extravasation?', '["Fragile veins from age, previous chemotherapy or many cannulations", "Being young and active with good veins", "Having a large forearm vein with a new cannula", "Having a well-placed implanted port with good blood return"]'::jsonb, 0, '✔ Fragile veins from age, previous chemotherapy or many cannulations: Other factors include confusion, poor communication and lymphoedema.

Why the other options are wrong:
✘ Being young and active with good veins: Lower risk.
✘ Having a well-placed implanted port with good blood return: Lower risk.
✘ Having a large forearm vein with a new cannula: Lower risk.'),
('Oncology · Chemotherapy & Safe Handling', 'Chemotherapy should be given into a limb affected by lymphoedema', '["Never, if another site is available", "Only for vesicants", "Always, because the veins are bigger", "Only at night"]'::jsonb, 0, '✔ Never, if another site is available: Lymphoedema impairs drainage and increases infection and extravasation damage.

Why the other options are wrong:
✘ Always, because the veins are bigger: Not correct.
✘ Only for vesicants: Particularly avoided for vesicants.
✘ Only at night: Not relevant.'),
('Oncology · Chemotherapy & Safe Handling', 'Two nurses check a chemotherapy prescription. The SECOND nurse should', '["Check only the patient''s name", "Perform an independent check, calculating the dose herself without being told the first answer", "Simply sign after the first nurse", "Check only if the first nurse is new"]'::jsonb, 1, '✔ Perform an independent check, calculating the dose herself without being told the first answer: This prevents confirmation bias.

Why the other options are wrong:
✘ Simply sign after the first nurse: Not an independent check.
✘ Check only the patient''s name: Incomplete.
✘ Check only if the first nurse is new: Always required.'),
('Oncology · Chemotherapy & Safe Handling', 'A patient receiving oral capecitabine misses a dose. The correct advice is to', '["Take the missed dose at midnight with the next", "Skip the missed dose and take the next dose at the usual time — never double up", "Take two doses together next time", "Stop the course completely"]'::jsonb, 1, '✔ Skip the missed dose and take the next dose at the usual time — never double up: Report frequent missed doses to the team.

Why the other options are wrong:
✘ Take two doses together next time: Risk of toxicity.
✘ Stop the course completely: Not without advice.
✘ Take the missed dose at midnight with the next: Risk of toxicity.'),
('Oncology · Chemotherapy & Safe Handling', 'Which waste can go into the general waste bin on the oncology ward?', '["Gloves used to give chemotherapy", "Empty chemotherapy bags and lines", "Pads soiled within 48 hours of chemotherapy", "Uncontaminated paper and packaging that never touched cytotoxic drugs or body fluids"]'::jsonb, 3, '✔ Uncontaminated paper and packaging that never touched cytotoxic drugs or body fluids: Anything contaminated goes into cytotoxic waste.

Why the other options are wrong:
✘ Gloves used to give chemotherapy: Cytotoxic waste.
✘ Empty chemotherapy bags and lines: Cytotoxic waste.
✘ Pads soiled within 48 hours of chemotherapy: Treated as contaminated.'),
('Oncology · Chemotherapy & Safe Handling', 'A patient''s urine spills on the floor 24 hours after cyclophosphamide. The nurse should', '["Wear gloves and apron, absorb and clean the spill, and dispose of waste as cytotoxic", "Leave it to dry", "Mop it into the general ward mop bucket and reuse the water", "Use bare hands to wipe it"]'::jsonb, 0, '✔ Wear gloves and apron, absorb and clean the spill, and dispose of waste as cytotoxic: Body fluids contain active drug for about 48 hours.

Why the other options are wrong:
✘ Leave it to dry: Spreads contamination.
✘ Use bare hands to wipe it: Unsafe.
✘ Mop it into the general ward mop bucket and reuse the water: Spreads contamination.'),
('Oncology · Chemotherapy & Safe Handling', 'Hypersensitivity reactions to carboplatin are more likely', '["Never", "After several cycles (often the 6th or later)", "Only with the first dose", "Only in children"]'::jsonb, 1, '✔ After several cycles (often the 6th or later): Stay alert even if earlier cycles were uneventful.

Why the other options are wrong:
✘ Only with the first dose: Carboplatin reactions often occur after many cycles.
✘ Never: They do occur.
✘ Only in children: Not correct.'),
('Oncology · Oncologic Emergencies', 'A patient with lung cancer has headache, confusion and sodium 118 mmol/L. The nurse should', '["Correct sodium as fast as possible", "Give large amounts of water", "Restrict fluids as prescribed, monitor neurological status and electrolytes, and take seizure precautions", "Ignore it as fatigue"]'::jsonb, 2, '✔ Restrict fluids as prescribed, monitor neurological status and electrolytes, and take seizure precautions: Sodium must be corrected slowly to avoid brain injury.

Why the other options are wrong:
✘ Give large amounts of water: Worsens hyponatraemia.
✘ Correct sodium as fast as possible: Rapid correction can cause osmotic demyelination.
✘ Ignore it as fatigue: Can cause seizures and coma.'),
('Oncology · Oncologic Emergencies', 'Which group has the HIGHEST risk of febrile neutropenia complications?', '["Patients after a skin biopsy", "Patients with healed early-stage skin cancer", "Patients on hormone therapy only", "Patients with acute leukaemia or after stem cell transplant with prolonged severe neutropenia"]'::jsonb, 3, '✔ Patients with acute leukaemia or after stem cell transplant with prolonged severe neutropenia: They need inpatient IV antibiotics.

Why the other options are wrong:
✘ Patients on hormone therapy only: Low risk.
✘ Patients after a skin biopsy: Low risk.
✘ Patients with healed early-stage skin cancer: Low risk.'),
('Oncology · Oncologic Emergencies', 'A patient after chemotherapy has chest pain during a 5-FU infusion. The nurse should FIRST', '["Increase the infusion rate", "Ignore it as indigestion", "Give a laxative", "Stop the infusion, record an ECG and vital signs and call the doctor"]'::jsonb, 3, '✔ Stop the infusion, record an ECG and vital signs and call the doctor: 5-FU can cause coronary artery spasm.

Why the other options are wrong:
✘ Increase the infusion rate: Worsens it.
✘ Give a laxative: Not relevant.
✘ Ignore it as indigestion: May be cardiac.'),
('Oncology · Oncologic Emergencies', 'A patient with a large mediastinal lymphoma mass lies flat for a scan and becomes severely breathless. The most likely cause is', '["Hypoglycaemia", "Allergy to the scanner", "Compression of the airway or superior vena cava by the mass when lying flat", "Normal anxiety only"]'::jsonb, 2, '✔ Compression of the airway or superior vena cava by the mass when lying flat: Sit the patient up immediately and call for help; sedation and anaesthesia are dangerous.

Why the other options are wrong:
✘ Normal anxiety only: A potentially fatal complication.
✘ Hypoglycaemia: Not typical.
✘ Allergy to the scanner: Not correct.'),
('Oncology · Oncologic Emergencies', 'Neutropenic enterocolitis (typhlitis) presents with', '["Ear pain", "Painless haematuria", "Fever, right lower abdominal pain, distension and diarrhoea in a neutropenic patient", "Hair loss and itching"]'::jsonb, 2, '✔ Fever, right lower abdominal pain, distension and diarrhoea in a neutropenic patient: It is a surgical emergency needing antibiotics, bowel rest and review.

Why the other options are wrong:
✘ Hair loss and itching: Not typical.
✘ Ear pain: Not typical.
✘ Painless haematuria: Not typical.'),
('Oncology · Side Effects & Symptom Management', 'A patient with grade 4 mucositis cannot swallow saliva. The priority is', '["Analgesia (often an opioid infusion), oral suction, IV fluids and nutrition support, and infection checks", "Give oral tablets only", "Use a hard toothbrush", "Encourage a normal diet"]'::jsonb, 0, '✔ Analgesia (often an opioid infusion), oral suction, IV fluids and nutrition support, and infection checks: Severe mucositis is very painful and can block the airway.

Why the other options are wrong:
✘ Encourage a normal diet: Not possible.
✘ Use a hard toothbrush: Causes injury.
✘ Give oral tablets only: Cannot swallow.'),
('Oncology · Side Effects & Symptom Management', 'Delayed nausea and vomiting after cisplatin most commonly occurs', '["Only in the first hour", "Never after cisplatin", "From day 2 to day 5 after treatment", "Only before treatment"]'::jsonb, 2, '✔ From day 2 to day 5 after treatment: Continue antiemetics (e.g. dexamethasone and aprepitant) at home.

Why the other options are wrong:
✘ Only in the first hour: That is acute.
✘ Only before treatment: That is anticipatory.
✘ Never after cisplatin: It is common.'),
('Oncology · Side Effects & Symptom Management', 'Ginger may help mild nausea, but in patients with low platelets large amounts should be avoided because', '["It cures cancer", "It causes neutropenia", "It may increase bleeding risk", "It causes hair loss"]'::jsonb, 2, '✔ It may increase bleeding risk: Ask about all supplements.

Why the other options are wrong:
✘ It causes neutropenia: Not correct.
✘ It cures cancer: Not correct.
✘ It causes hair loss: Not correct.'),
('Oncology · Side Effects & Symptom Management', 'The "nadir" for platelets after carboplatin is usually around', '["Never — carboplatin does not affect platelets", "3 months", "Day 14–21", "Day 1"]'::jsonb, 2, '✔ Day 14–21: Carboplatin is particularly toxic to platelets; check counts before the next cycle.

Why the other options are wrong:
✘ Day 1: Too early.
✘ 3 months: Too late.
✘ Never — carboplatin does not affect platelets: It commonly does.'),
('Oncology · Side Effects & Symptom Management', 'Fertility after chemotherapy in women is most affected by', '["Paracetamol", "Saline flushes", "Ondansetron", "Increasing age and alkylating agents (e.g. cyclophosphamide)"]'::jsonb, 3, '✔ Increasing age and alkylating agents (e.g. cyclophosphamide): Discuss fertility preservation before treatment.

Why the other options are wrong:
✘ Ondansetron: Not relevant.
✘ Paracetamol: Not relevant.
✘ Saline flushes: Not relevant.'),
('Oncology · Side Effects & Symptom Management', 'A patient''s lips and mouth are dry and cracked during radiotherapy. The nurse recommends', '["Hot spicy foods", "Lip balm, frequent water sips, saline rinses and avoiding alcohol and tobacco", "Alcohol mouthwash", "Smoking to relax"]'::jsonb, 1, '✔ Lip balm, frequent water sips, saline rinses and avoiding alcohol and tobacco: These soothe and protect the mucosa.

Why the other options are wrong:
✘ Alcohol mouthwash: Dries further.
✘ Smoking to relax: Worsens damage.
✘ Hot spicy foods: Worsens pain.'),
('Oncology · Side Effects & Symptom Management', 'A patient on dexamethasone complains of heartburn and stomach pain. The nurse should', '["Give it on an empty stomach", "Double the dose", "Ensure the dose is taken with food and report symptoms, as a gastric protector may be needed", "Stop it suddenly without advice"]'::jsonb, 2, '✔ Ensure the dose is taken with food and report symptoms, as a gastric protector may be needed: Steroids can cause peptic ulceration.

Why the other options are wrong:
✘ Give it on an empty stomach: Worsens irritation.
✘ Double the dose: Worsens effects.
✘ Stop it suddenly without advice: Can be dangerous.'),
('Oncology · Common Cancers', 'Thyroid cancer most often presents as', '["Haematuria", "A painless lump in the front of the neck that moves on swallowing", "Severe headache only", "Leg swelling"]'::jsonb, 1, '✔ A painless lump in the front of the neck that moves on swallowing: FNAC and ultrasound assess thyroid nodules.

Why the other options are wrong:
✘ Severe headache only: Not typical.
✘ Haematuria: Not typical.
✘ Leg swelling: Not typical.'),
('Oncology · Common Cancers', 'Cholangiocarcinoma (bile duct cancer) typically presents with', '["Painless obstructive jaundice, itching, pale stools and dark urine", "Hoarseness only", "Haematuria only", "Breast lump"]'::jsonb, 0, '✔ Painless obstructive jaundice, itching, pale stools and dark urine: Biliary stenting relieves symptoms.

Why the other options are wrong:
✘ Haematuria only: Not typical.
✘ Breast lump: Not related.
✘ Hoarseness only: Not typical.'),
('Oncology · Common Cancers', 'In Nigeria, a non-healing ulcer on the shin of a man with a long-standing chronic leg ulcer should raise suspicion of', '["Malaria", "Marjolin ulcer (squamous cell carcinoma)", "Normal healing", "Simple bruise"]'::jsonb, 1, '✔ Marjolin ulcer (squamous cell carcinoma): Raised rolled edges, bleeding and rapid growth need biopsy.

Why the other options are wrong:
✘ Simple bruise: Not typical.
✘ Normal healing: Not normal after years.
✘ Malaria: Not related.'),
('Oncology · Common Cancers', 'A middle-aged woman has postmenopausal bleeding and obesity. Which investigation comes first?', '["Mammogram", "Chest X-ray only", "No investigation needed", "Transvaginal ultrasound for endometrial thickness, followed by endometrial biopsy if thickened"]'::jsonb, 3, '✔ Transvaginal ultrasound for endometrial thickness, followed by endometrial biopsy if thickened: This screens for endometrial cancer.

Why the other options are wrong:
✘ Mammogram: A different organ.
✘ Chest X-ray only: Not the first test.
✘ No investigation needed: Postmenopausal bleeding must be investigated.'),
('Oncology · Common Cancers', 'Cancer of the vulva most commonly presents with', '["Haematuria", "Chronic itching, a lump or ulcer of the vulva in an older woman", "Heavy periods in a teenager", "Breast pain"]'::jsonb, 1, '✔ Chronic itching, a lump or ulcer of the vulva in an older woman: Biopsy any persistent vulval lesion.

Why the other options are wrong:
✘ Heavy periods in a teenager: Not typical.
✘ Haematuria: Not typical.
✘ Breast pain: Not typical.'),
('Oncology · Common Cancers', 'The most important risk factor for cancer of the penis is', '["Poor hygiene in uncircumcised men and HPV infection", "Circumcision", "Wearing loose clothing", "Eating vegetables"]'::jsonb, 0, '✔ Poor hygiene in uncircumcised men and HPV infection: Circumcision and hygiene are protective.

Why the other options are wrong:
✘ Circumcision: Protective.
✘ Eating vegetables: Not a risk.
✘ Wearing loose clothing: Not a risk.'),
('Oncology · Common Cancers', 'Chronic lymphocytic leukaemia most commonly affects', '["Older adults, often found on a routine blood count with lymphocytosis", "Infants", "Pregnant women only", "Teenagers only"]'::jsonb, 0, '✔ Older adults, often found on a routine blood count with lymphocytosis: Many patients are watched without treatment at first.

Why the other options are wrong:
✘ Infants: Not typical.
✘ Teenagers only: Not typical.
✘ Pregnant women only: Not typical.'),
('Oncology · Common Cancers', 'Non-Hodgkin lymphoma is more common in people living with HIV because', '["ART causes lymphoma", "It is spread by mosquitoes", "Immune suppression allows virus-driven (e.g. EBV) lymphocyte proliferation", "HIV directly turns all cells cancerous"]'::jsonb, 2, '✔ Immune suppression allows virus-driven (e.g. EBV) lymphocyte proliferation: ART reduces the risk.

Why the other options are wrong:
✘ HIV directly turns all cells cancerous: Not correct.
✘ ART causes lymphoma: ART reduces risk.
✘ It is spread by mosquitoes: Not correct.'),
('Oncology · Prevention, Screening & Diagnosis', 'The ideal time to give HPV vaccine is', '["Before sexual debut, at ages 9–14", "After first childbirth", "Only after age 45", "Only after a positive Pap smear"]'::jsonb, 0, '✔ Before sexual debut, at ages 9–14: It is most effective before any HPV exposure.

Why the other options are wrong:
✘ After first childbirth: Less effective.
✘ Only after age 45: Less effective.
✘ Only after a positive Pap smear: Not the aim.'),
('Oncology · Prevention, Screening & Diagnosis', 'A woman with a negative VIA screen should be advised to', '["Start chemotherapy", "Never be screened again", "Return for repeat screening according to the programme interval, and report symptoms such as abnormal bleeding", "Have a hysterectomy"]'::jsonb, 2, '✔ Return for repeat screening according to the programme interval, and report symptoms such as abnormal bleeding: Screening is repeated, not one-off.

Why the other options are wrong:
✘ Never be screened again: Screening must be repeated.
✘ Have a hysterectomy: Not indicated.
✘ Start chemotherapy: Not indicated.'),
('Oncology · Prevention, Screening & Diagnosis', 'Which statement about screening is TRUE?', '["Screening tests diagnose cancer", "Screening always prevents death", "Screening tests are for people without symptoms; people with symptoms need diagnostic tests", "Screening is only for people with symptoms"]'::jsonb, 2, '✔ Screening tests are for people without symptoms; people with symptoms need diagnostic tests: Symptomatic patients should not wait for screening.

Why the other options are wrong:
✘ Screening tests diagnose cancer: They identify who needs diagnostic tests.
✘ Screening is only for people with symptoms: The reverse.
✘ Screening always prevents death: It reduces but does not eliminate risk.'),
('Oncology · Prevention, Screening & Diagnosis', 'A biopsy specimen for histology is usually placed in', '["An empty dry container", "10% formalin in a labelled container", "Normal saline for histology in all cases", "The patient''s drinking water"]'::jsonb, 1, '✔ 10% formalin in a labelled container: This preserves tissue; label with patient details, site and date.

Why the other options are wrong:
✘ Normal saline for histology in all cases: Used for some special tests, not routine histology.
✘ An empty dry container: Tissue degrades.
✘ The patient''s drinking water: Not correct.'),
('Oncology · Prevention, Screening & Diagnosis', 'A frozen section during surgery is used to', '["Treat infection", "Freeze the patient", "Store the tumour for years", "Give a rapid diagnosis or check margins while the patient is still on the table"]'::jsonb, 3, '✔ Give a rapid diagnosis or check margins while the patient is still on the table: It guides the extent of surgery.

Why the other options are wrong:
✘ Store the tumour for years: Not its purpose.
✘ Freeze the patient: Not correct.
✘ Treat infection: Not correct.'),
('Oncology · Palliative & End-of-Life Care', 'A patient with advanced cancer stops eating and drinking in the last days. The family wants a drip. The nurse explains that', '["A drip will cure the cancer", "Reduced intake is a natural part of dying and IV fluids may cause swelling and secretions; mouth care relieves thirst", "Not giving fluids is always illegal", "The patient must be force-fed"]'::jsonb, 1, '✔ Reduced intake is a natural part of dying and IV fluids may cause swelling and secretions; mouth care relieves thirst: Decisions are individual and discussed with the team.

Why the other options are wrong:
✘ A drip will cure the cancer: Not true.
✘ Not giving fluids is always illegal: Not correct.
✘ The patient must be force-fed: Not appropriate.'),
('Oncology · Palliative & End-of-Life Care', 'Cheyne–Stokes breathing in a dying patient is', '["Caused by too much oxygen", "A sign of recovery", "A pattern of deep breaths alternating with periods of no breathing", "An allergic reaction"]'::jsonb, 2, '✔ A pattern of deep breaths alternating with periods of no breathing: Explain to the family that it is common near death and not usually distressing to the patient.

Why the other options are wrong:
✘ A sign of recovery: Not correct.
✘ Caused by too much oxygen: Not correct.
✘ An allergic reaction: Not correct.'),
('Oncology · Palliative & End-of-Life Care', 'The best place of death is', '["Where the patient prefers, when it can be safely supported (home, hospice or hospital)", "Wherever is cheapest for the hospital", "Always the hospital corridor", "Always the ICU"]'::jsonb, 0, '✔ Where the patient prefers, when it can be safely supported (home, hospice or hospital): Ask about preferences early.

Why the other options are wrong:
✘ Always the ICU: Not appropriate for most.
✘ Always the hospital corridor: Not appropriate.
✘ Wherever is cheapest for the hospital: Not patient-centred.'),
('Oncology · Palliative & End-of-Life Care', 'A child dying of cancer asks the nurse, "Am I going to die?" The nurse should', '["Find out what the child understands and fears, involve the parents, and answer honestly in age-appropriate words", "Refuse to talk", "Change the subject", "Say \"Of course not\""]'::jsonb, 0, '✔ Find out what the child understands and fears, involve the parents, and answer honestly in age-appropriate words: Children often know more than adults think.

Why the other options are wrong:
✘ Change the subject: Leaves the child alone with fears.
✘ Say "Of course not": False reassurance.
✘ Refuse to talk: Not caring.'),
('Oncology · Palliative & End-of-Life Care', 'Paracetamol in palliative care is useful because', '["It causes constipation", "It replaces morphine in severe pain", "It has no ceiling dose", "It adds to opioid analgesia and treats fever with few side effects"]'::jsonb, 3, '✔ It adds to opioid analgesia and treats fever with few side effects: Watch the maximum daily dose, especially in liver disease.

Why the other options are wrong:
✘ It causes constipation: Not typical.
✘ It has no ceiling dose: It does have a maximum daily dose.
✘ It replaces morphine in severe pain: Not enough alone.'),
('Oncology · Palliative & End-of-Life Care', 'NSAIDs should be used with caution in cancer patients with', '["Low platelets, kidney impairment or peptic ulcer", "Bone pain only", "Normal kidney function", "Fever only"]'::jsonb, 0, '✔ Low platelets, kidney impairment or peptic ulcer: They can cause bleeding and kidney injury.

Why the other options are wrong:
✘ Bone pain only: NSAIDs help bone pain.
✘ Normal kidney function: Usually safe with care.
✘ Fever only: Not a contraindication.'),
('Oncology · Palliative & End-of-Life Care', 'Methadone in cancer pain is', '["An antibiotic", "A strong opioid with long and variable half-life, used by specialists for difficult pain", "Safe to titrate quickly by anyone", "A weak antiemetic"]'::jsonb, 1, '✔ A strong opioid with long and variable half-life, used by specialists for difficult pain: Dose titration is slow and needs expertise.

Why the other options are wrong:
✘ A weak antiemetic: Not correct.
✘ Safe to titrate quickly by anyone: Accumulation risk.
✘ An antibiotic: Not correct.'),
('Oncology · Palliative & End-of-Life Care', 'Spiritual distress at the end of life may appear as', '["Normal blood results", "Feelings of meaninglessness, guilt, anger at God or fear of what happens after death", "Only physical pain", "Increased appetite"]'::jsonb, 1, '✔ Feelings of meaninglessness, guilt, anger at God or fear of what happens after death: Offer presence, listening and chaplaincy if wished.

Why the other options are wrong:
✘ Only physical pain: Spiritual distress is different.
✘ Increased appetite: Not typical.
✘ Normal blood results: Not relevant.'),
('Oncology · Palliative & End-of-Life Care', 'Palliative care for children with cancer includes', '["Symptom control, play, schooling where possible, family support and sibling care", "Stopping all comfort care", "Only after death", "Only for adults"]'::jsonb, 0, '✔ Symptom control, play, schooling where possible, family support and sibling care: It can be given alongside curative treatment.

Why the other options are wrong:
✘ Stopping all comfort care: Not correct.
✘ Only for adults: Children also need it.
✘ Only after death: Not correct.'),
('Oncology · Psychosocial Care, Ethics & Research', 'The stigma of cancer in some communities may lead patients to', '["Join clinical trials more often", "Seek care earlier", "Have no emotional effects", "Hide their diagnosis, avoid hospitals and seek only spiritual or herbal help"]'::jsonb, 3, '✔ Hide their diagnosis, avoid hospitals and seek only spiritual or herbal help: Sensitive education and support groups reduce stigma.

Why the other options are wrong:
✘ Seek care earlier: Stigma usually delays care.
✘ Join clinical trials more often: Not usually.
✘ Have no emotional effects: Stigma causes distress.'),
('Oncology · Psychosocial Care, Ethics & Research', 'Cancer support groups help patients by', '["Sharing experiences, reducing isolation and giving practical tips from survivors", "Increasing stigma", "Replacing all treatment", "Prescribing drugs"]'::jsonb, 0, '✔ Sharing experiences, reducing isolation and giving practical tips from survivors: They complement professional care.

Why the other options are wrong:
✘ Replacing all treatment: Not correct.
✘ Prescribing drugs: Not their role.
✘ Increasing stigma: They reduce stigma.'),
('Oncology · Psychosocial Care, Ethics & Research', 'A patient''s employer telephones the ward asking about the patient''s cancer diagnosis. The nurse should', '["Ask the employer to come and read the notes", "Confirm only the diagnosis", "Give full details because the employer pays the bills", "Politely decline to give information without the patient''s consent"]'::jsonb, 3, '✔ Politely decline to give information without the patient''s consent: Confidentiality must be maintained.

Why the other options are wrong:
✘ Give full details because the employer pays the bills: Breach.
✘ Confirm only the diagnosis: Still a breach.
✘ Ask the employer to come and read the notes: Breach.'),
('Oncology · Psychosocial Care, Ethics & Research', 'An oncology nurse refuses to give chemotherapy to a patient who has not consented. This shows', '["Respect for autonomy and the legal requirement for consent", "Lack of teamwork", "Negligence", "Disobedience to be punished"]'::jsonb, 0, '✔ Respect for autonomy and the legal requirement for consent: Giving treatment without consent may be assault.

Why the other options are wrong:
✘ Lack of teamwork: It is correct practice.
✘ Negligence: It prevents wrongdoing.
✘ Disobedience to be punished: Not correct.'),
('Oncology · Psychosocial Care, Ethics & Research', 'Fidelity in nursing ethics means', '["Telling the truth", "Fair distribution of resources", "Doing no harm", "Keeping promises and being faithful to commitments to patients"]'::jsonb, 3, '✔ Keeping promises and being faithful to commitments to patients: Example: returning when you said you would.

Why the other options are wrong:
✘ Telling the truth: That is veracity.
✘ Fair distribution of resources: That is justice.
✘ Doing no harm: That is non-maleficence.'),
('Oncology · Psychosocial Care, Ethics & Research', 'In a randomised controlled trial, randomisation is used to', '["Hide side effects", "Choose the healthiest patients for the new drug", "Allow patients to choose their group", "Make the groups similar so that differences in outcome are due to the treatment"]'::jsonb, 3, '✔ Make the groups similar so that differences in outcome are due to the treatment: It reduces selection bias.

Why the other options are wrong:
✘ Choose the healthiest patients for the new drug: That introduces bias.
✘ Allow patients to choose their group: Not random.
✘ Hide side effects: Not its purpose.'),
('Oncology · Psychosocial Care, Ethics & Research', 'Blinding in a clinical trial means', '["Results are never published", "Ethics approval is not needed", "Participants and/or researchers do not know who receives which treatment", "Patients cannot see during the study"]'::jsonb, 2, '✔ Participants and/or researchers do not know who receives which treatment: It reduces bias in reporting outcomes.

Why the other options are wrong:
✘ Patients cannot see during the study: Not the meaning.
✘ Results are never published: Not the meaning.
✘ Ethics approval is not needed: Not correct.'),
('Oncology · Psychosocial Care, Ethics & Research', 'Quality of life in cancer care is best measured by', '["Number of visitors", "Hospital bills", "Tumour size alone", "Validated patient-reported questionnaires covering physical, emotional, social and functional wellbeing"]'::jsonb, 3, '✔ Validated patient-reported questionnaires covering physical, emotional, social and functional wellbeing: The patient''s own view matters most.

Why the other options are wrong:
✘ Tumour size alone: Not quality of life.
✘ Hospital bills: Not quality of life.
✘ Number of visitors: Not a valid measure.'),
('Oncology · Nursing Process, Management & Infection Control', 'The FIRST step of the nursing process for a newly admitted oncology patient is', '["Assessment", "Planning", "Evaluation", "Implementation"]'::jsonb, 0, '✔ Assessment: Then diagnosis, planning, implementation and evaluation.

Why the other options are wrong:
✘ Implementation: Comes later.
✘ Evaluation: Comes last.
✘ Planning: Comes after diagnosis.'),
('Oncology · Nursing Process, Management & Infection Control', 'Evaluation of a care plan for pain is shown by', '["The patient''s pain score falling to the agreed goal and improved sleep and activity", "Giving morphine every 4 hours", "Measuring the patient''s height", "Writing the care plan"]'::jsonb, 0, '✔ The patient''s pain score falling to the agreed goal and improved sleep and activity: Evaluation compares outcomes with goals.

Why the other options are wrong:
✘ Giving morphine every 4 hours: That is an intervention.
✘ Writing the care plan: That is planning.
✘ Measuring the patient''s height: Not relevant.'),
('Oncology · Nursing Process, Management & Infection Control', 'A nursing intervention for the diagnosis "Risk of bleeding related to thrombocytopenia" is', '["Giving aspirin for headache", "Taking rectal temperatures", "Encouraging contact sports", "Avoiding IM injections and using a soft toothbrush"]'::jsonb, 3, '✔ Avoiding IM injections and using a soft toothbrush: Others: monitor for bruising and bleeding, platelet transfusion as prescribed.

Why the other options are wrong:
✘ Encouraging contact sports: Increases risk.
✘ Giving aspirin for headache: Increases risk.
✘ Taking rectal temperatures: Risk of mucosal bleeding.'),
('Oncology · Nursing Process, Management & Infection Control', 'Which of these patients should be placed in a single room FIRST if only one is available?', '["A stable patient on hormone therapy", "A patient waiting for discharge", "A patient attending for a dressing change only", "A patient with severe neutropenia after induction chemotherapy for leukaemia"]'::jsonb, 3, '✔ A patient with severe neutropenia after induction chemotherapy for leukaemia: Protective isolation is most important here.

Why the other options are wrong:
✘ A stable patient on hormone therapy: Lower priority.
✘ A patient attending for a dressing change only: Lower priority.
✘ A patient waiting for discharge: Lower priority.'),
('Oncology · Nursing Process, Management & Infection Control', 'Handover of an oncology patient using SBAR includes', '["Signs, Bed, Allergy and Room only", "Sleep, Bath, Appetite and Rest only", "Surgery, Blood, Analgesia and Radiotherapy only", "Situation, Background, Assessment and Recommendation"]'::jsonb, 3, '✔ Situation, Background, Assessment and Recommendation: Structured handover improves safety.

Why the other options are wrong:
✘ Sleep, Bath, Appetite and Rest only: Not SBAR.
✘ Surgery, Blood, Analgesia and Radiotherapy only: Not SBAR.
✘ Signs, Bed, Allergy and Room only: Not SBAR.'),
('Oncology · Nursing Process, Management & Infection Control', 'A root cause analysis after a chemotherapy error aims to', '["Hide the error from the patient", "Find system weaknesses and prevent recurrence, rather than blame individuals", "Close the unit permanently", "Punish the nurse involved"]'::jsonb, 1, '✔ Find system weaknesses and prevent recurrence, rather than blame individuals: A just culture encourages reporting.

Why the other options are wrong:
✘ Punish the nurse involved: Not the aim.
✘ Hide the error from the patient: Duty of candour requires openness.
✘ Close the unit permanently: Not the aim.'),
('Oncology · Nursing Process, Management & Infection Control', 'The duty of candour means', '["Being open and honest with patients when something goes wrong with their care, and apologising", "Blaming the patient", "Hiding mistakes to avoid complaints", "Only telling the doctor"]'::jsonb, 0, '✔ Being open and honest with patients when something goes wrong with their care, and apologising: It builds trust and is part of professional ethics.

Why the other options are wrong:
✘ Hiding mistakes to avoid complaints: The opposite.
✘ Blaming the patient: Not correct.
✘ Only telling the doctor: Patients must be informed.'),
('Oncology · Nursing Process, Management & Infection Control', 'Food for a severely neutropenic patient should be', '["Kept warm for many hours before serving", "Freshly cooked and served hot, with boiled or bottled water", "Raw fish and salads", "From open street stalls"]'::jsonb, 1, '✔ Freshly cooked and served hot, with boiled or bottled water: Avoid street food, raw eggs, unpasteurised dairy and unwashed salads.

Why the other options are wrong:
✘ Kept warm for many hours before serving: Bacteria multiply.
✘ Raw fish and salads: High infection risk.
✘ From open street stalls: High risk.'),
('Oncology · Nursing Process, Management & Infection Control', 'Personal protective equipment for caring for a patient with C. difficile diarrhoea on an oncology ward includes', '["A mask only", "Alcohol gel only", "No precautions", "Gloves and apron, with soap-and-water handwashing (alcohol gel does not kill spores)"]'::jsonb, 3, '✔ Gloves and apron, with soap-and-water handwashing (alcohol gel does not kill spores): Isolate the patient and clean with chlorine-based products.

Why the other options are wrong:
✘ Alcohol gel only: Does not kill spores.
✘ No precautions: Spreads infection.
✘ A mask only: Not sufficient.'),
('Oncology · Paediatric Oncology', 'A parent asks why her child with leukaemia needs a lumbar puncture repeatedly. The nurse explains that it is to', '["Measure blood sugar", "Remove excess fluid from the brain in all cases", "Check for leukaemia cells in the spinal fluid and give chemotherapy into the fluid to prevent spread to the brain", "Test hearing"]'::jsonb, 2, '✔ Check for leukaemia cells in the spinal fluid and give chemotherapy into the fluid to prevent spread to the brain: Sedation and positioning help the child cope.

Why the other options are wrong:
✘ Measure blood sugar: Not correct.
✘ Remove excess fluid from the brain in all cases: Not correct.
✘ Test hearing: Not correct.'),
('Oncology · Paediatric Oncology', 'After a lumbar puncture, the child should', '["Run immediately to play football", "Be given aspirin", "Fast for 24 hours", "Be observed for headache, leakage or bleeding at the site and encouraged to drink"]'::jsonb, 3, '✔ Be observed for headache, leakage or bleeding at the site and encouraged to drink: Lying flat is sometimes advised as per local policy.

Why the other options are wrong:
✘ Run immediately to play football: Not advised.
✘ Be given aspirin: Bleeding risk.
✘ Fast for 24 hours: Not needed.'),
('Oncology · Paediatric Oncology', 'Neutropenic children should avoid', '["Contact with people with infections and crowded places during low counts", "Hand washing", "Playing quietly at home", "Eating cooked food"]'::jsonb, 0, '✔ Contact with people with infections and crowded places during low counts: School may continue with precautions when counts are safe.

Why the other options are wrong:
✘ Hand washing: Essential.
✘ Eating cooked food: Safe.
✘ Playing quietly at home: Safe.'),
('Oncology · Paediatric Oncology', 'Steroids in childhood leukaemia treatment commonly cause', '["Hair growth on the palms", "Red urine", "Increased appetite, weight gain, mood swings and high blood sugar", "Hearing loss"]'::jsonb, 2, '✔ Increased appetite, weight gain, mood swings and high blood sugar: Prepare families for these changes.

Why the other options are wrong:
✘ Hair growth on the palms: Not correct.
✘ Hearing loss: Not typical.
✘ Red urine: Not correct.'),
('Oncology · Haematological Cancers & Transplant', 'Hodgkin lymphoma patients may need irradiated blood products because', '["It speeds transfusion", "They need more platelets always", "Irradiation adds iron", "Their immune defects increase the risk of transfusion-associated graft-versus-host disease"]'::jsonb, 3, '✔ Their immune defects increase the risk of transfusion-associated graft-versus-host disease: Check special requirements on every transfusion.

Why the other options are wrong:
✘ Irradiation adds iron: Not correct.
✘ They need more platelets always: Not the reason.
✘ It speeds transfusion: Not the reason.'),
('Oncology · Haematological Cancers & Transplant', 'Tumour lysis syndrome prophylaxis is especially important in', '["Thyroid nodule", "Basal cell carcinoma", "Early breast cancer on tamoxifen", "Burkitt lymphoma and acute leukaemia with high white cell counts"]'::jsonb, 3, '✔ Burkitt lymphoma and acute leukaemia with high white cell counts: These tumours break down rapidly with treatment.

Why the other options are wrong:
✘ Basal cell carcinoma: Very low risk.
✘ Early breast cancer on tamoxifen: Very low risk.
✘ Thyroid nodule: Very low risk.'),
('Oncology · Haematological Cancers & Transplant', 'Hyperviscosity in myeloma or Waldenström''s disease is treated urgently with', '["Fluid restriction", "Plasmapheresis (plasma exchange) to remove the abnormal protein", "Blood transfusion first", "Oral iron"]'::jsonb, 1, '✔ Plasmapheresis (plasma exchange) to remove the abnormal protein: Symptoms include visual disturbance, bleeding and confusion.

Why the other options are wrong:
✘ Blood transfusion first: Worsens viscosity.
✘ Fluid restriction: Worsens viscosity.
✘ Oral iron: Not relevant.'),
('Oncology · Haematological Cancers & Transplant', 'Stem cell mobilisation for autologous transplant uses', '["Surgery on the hip only", "G-CSF (filgrastim) with or without chemotherapy to release stem cells into the blood for collection", "Radiotherapy to the chest", "Antibiotics"]'::jsonb, 1, '✔ G-CSF (filgrastim) with or without chemotherapy to release stem cells into the blood for collection: Collection is by apheresis.

Why the other options are wrong:
✘ Surgery on the hip only: Bone marrow harvest is an older method.
✘ Radiotherapy to the chest: Not correct.
✘ Antibiotics: Not correct.'),
('Oncology · Radiotherapy, Surgery & Other Treatments', 'Patients receiving radiotherapy should avoid swimming in chlorinated pools during treatment because', '["They will make the water radioactive", "It is illegal", "Chlorine can irritate and dry radiation-damaged skin", "It cures the cancer faster"]'::jsonb, 2, '✔ Chlorine can irritate and dry radiation-damaged skin: Advise gentle skin care until the reaction settles.

Why the other options are wrong:
✘ They will make the water radioactive: Not correct.
✘ It cures the cancer faster: Not correct.
✘ It is illegal: Not correct.'),
('Oncology · Radiotherapy, Surgery & Other Treatments', 'A palliative single fraction of radiotherapy is MOST useful for', '["Painful bone metastasis", "Curing early breast cancer alone", "Screening for cervical cancer", "Treating malaria"]'::jsonb, 0, '✔ Painful bone metastasis: Pain relief often begins within 2–4 weeks.

Why the other options are wrong:
✘ Curing early breast cancer alone: Curative regimens use many fractions.
✘ Screening for cervical cancer: Not a screening tool.
✘ Treating malaria: Not related.'),
('Oncology · Radiotherapy, Surgery & Other Treatments', 'Hormone therapy for breast cancer with tamoxifen is usually continued for', '["1 week", "1 month", "5 to 10 years", "Only during chemotherapy"]'::jsonb, 2, '✔ 5 to 10 years: Adherence is important; report abnormal vaginal bleeding and leg swelling.

Why the other options are wrong:
✘ 1 week: Too short.
✘ 1 month: Too short.
✘ Only during chemotherapy: It continues long after.'),
('Oncology · Pharmacology & Calculations', 'A patient with a BSA of 1.8 m² is prescribed 5-fluorouracil 400 mg/m². What is the dose?', '["222.22 mg", "720 mg", "400 mg", "7200 mg"]'::jsonb, 1, '✔ 720 mg: Dose = BSA × dose per m² = 1.8 × 400 = 720 mg. A second nurse must independently check the calculation.

Why the other options are wrong:
✘ 400 mg: This ignores the BSA.
✘ 7200 mg: A tenfold error.
✘ 222.22 mg: Divides instead of multiplying.'),
('Oncology · Pharmacology & Calculations', 'A patient with a BSA of 1.85 m² is prescribed cisplatin 75 mg/m². What is the dose?', '["40.54 mg", "1387.5 mg", "75 mg", "138.75 mg"]'::jsonb, 3, '✔ 138.75 mg: Dose = BSA × dose per m² = 1.85 × 75 = 138.75 mg. A second nurse must independently check the calculation.

Why the other options are wrong:
✘ 75 mg: This ignores the BSA.
✘ 1387.5 mg: A tenfold error.
✘ 40.54 mg: Divides instead of multiplying.'),
('Oncology · Pharmacology & Calculations', 'A patient with a BSA of 2.0 m² is prescribed 5-fluorouracil 600 mg/m². What is the dose?', '["600 mg", "1200 mg", "12000 mg", "300 mg"]'::jsonb, 1, '✔ 1200 mg: Dose = BSA × dose per m² = 2.0 × 600 = 1200 mg. A second nurse must independently check the calculation.

Why the other options are wrong:
✘ 600 mg: This ignores the BSA.
✘ 12000 mg: A tenfold error.
✘ 300 mg: Divides instead of multiplying.'),
('Oncology · Pharmacology & Calculations', 'A patient with a BSA of 1.5 m² is prescribed paclitaxel 80 mg/m². What is the dose?', '["1200 mg", "53.33 mg", "120 mg", "80 mg"]'::jsonb, 2, '✔ 120 mg: Dose = BSA × dose per m² = 1.5 × 80 = 120 mg. A second nurse must independently check the calculation.

Why the other options are wrong:
✘ 80 mg: This ignores the BSA.
✘ 1200 mg: A tenfold error.
✘ 53.33 mg: Divides instead of multiplying.'),
('Oncology · Pharmacology & Calculations', 'A patient with a BSA of 1.5 m² is prescribed oxaliplatin 130 mg/m². What is the dose?', '["195 mg", "130 mg", "1950 mg", "86.67 mg"]'::jsonb, 0, '✔ 195 mg: Dose = BSA × dose per m² = 1.5 × 130 = 195 mg. A second nurse must independently check the calculation.

Why the other options are wrong:
✘ 130 mg: This ignores the BSA.
✘ 1950 mg: A tenfold error.
✘ 86.67 mg: Divides instead of multiplying.'),
('Oncology · Pharmacology & Calculations', 'A patient with a BSA of 1.4 m² is prescribed oxaliplatin 130 mg/m². What is the dose?', '["1820 mg", "182 mg", "130 mg", "92.86 mg"]'::jsonb, 1, '✔ 182 mg: Dose = BSA × dose per m² = 1.4 × 130 = 182 mg. A second nurse must independently check the calculation.

Why the other options are wrong:
✘ 130 mg: This ignores the BSA.
✘ 1820 mg: A tenfold error.
✘ 92.86 mg: Divides instead of multiplying.'),
('Oncology · Pharmacology & Calculations', 'A patient with a BSA of 1.85 m² is prescribed docetaxel 100 mg/m². What is the dose?', '["54.05 mg", "100 mg", "1850 mg", "185 mg"]'::jsonb, 3, '✔ 185 mg: Dose = BSA × dose per m² = 1.85 × 100 = 185 mg. A second nurse must independently check the calculation.

Why the other options are wrong:
✘ 100 mg: This ignores the BSA.
✘ 1850 mg: A tenfold error.
✘ 54.05 mg: Divides instead of multiplying.'),
('Oncology · Pharmacology & Calculations', 'A patient with a BSA of 1.85 m² is prescribed cyclophosphamide 750 mg/m². What is the dose?', '["13875 mg", "405.41 mg", "1387.5 mg", "750 mg"]'::jsonb, 2, '✔ 1387.5 mg: Dose = BSA × dose per m² = 1.85 × 750 = 1387.5 mg. A second nurse must independently check the calculation.

Why the other options are wrong:
✘ 750 mg: This ignores the BSA.
✘ 13875 mg: A tenfold error.
✘ 405.41 mg: Divides instead of multiplying.'),
('Oncology · Pharmacology & Calculations', 'A patient with a BSA of 1.8 m² is prescribed irinotecan 350 mg/m². What is the dose?', '["630 mg", "194.44 mg", "6300 mg", "350 mg"]'::jsonb, 0, '✔ 630 mg: Dose = BSA × dose per m² = 1.8 × 350 = 630 mg. A second nurse must independently check the calculation.

Why the other options are wrong:
✘ 350 mg: This ignores the BSA.
✘ 6300 mg: A tenfold error.
✘ 194.44 mg: Divides instead of multiplying.'),
('Oncology · Pharmacology & Calculations', 'A patient with a BSA of 1.8 m² is prescribed irinotecan 180 mg/m². What is the dose?', '["3240 mg", "180 mg", "324 mg", "100 mg"]'::jsonb, 2, '✔ 324 mg: Dose = BSA × dose per m² = 1.8 × 180 = 324 mg. A second nurse must independently check the calculation.

Why the other options are wrong:
✘ 180 mg: This ignores the BSA.
✘ 3240 mg: A tenfold error.
✘ 100 mg: Divides instead of multiplying.'),
('Oncology · Pharmacology & Calculations', 'A patient with a BSA of 1.5 m² is prescribed 5-fluorouracil 500 mg/m². What is the dose?', '["333.33 mg", "750 mg", "7500 mg", "500 mg"]'::jsonb, 1, '✔ 750 mg: Dose = BSA × dose per m² = 1.5 × 500 = 750 mg. A second nurse must independently check the calculation.

Why the other options are wrong:
✘ 500 mg: This ignores the BSA.
✘ 7500 mg: A tenfold error.
✘ 333.33 mg: Divides instead of multiplying.'),
('Oncology · Pharmacology & Calculations', 'A patient with a BSA of 2.1 m² is prescribed oxaliplatin 85 mg/m². What is the dose?', '["178.5 mg", "40.48 mg", "1785 mg", "85 mg"]'::jsonb, 0, '✔ 178.5 mg: Dose = BSA × dose per m² = 2.1 × 85 = 178.5 mg. A second nurse must independently check the calculation.

Why the other options are wrong:
✘ 85 mg: This ignores the BSA.
✘ 1785 mg: A tenfold error.
✘ 40.48 mg: Divides instead of multiplying.'),
('Oncology · Pharmacology & Calculations', 'A patient with a BSA of 1.65 m² is prescribed irinotecan 180 mg/m². What is the dose?', '["2970 mg", "180 mg", "109.09 mg", "297 mg"]'::jsonb, 3, '✔ 297 mg: Dose = BSA × dose per m² = 1.65 × 180 = 297 mg. A second nurse must independently check the calculation.

Why the other options are wrong:
✘ 180 mg: This ignores the BSA.
✘ 2970 mg: A tenfold error.
✘ 109.09 mg: Divides instead of multiplying.'),
('Oncology · Pharmacology & Calculations', 'A patient with a BSA of 2.0 m² is prescribed gemcitabine 1250 mg/m². What is the dose?', '["25000 mg", "1250 mg", "625 mg", "2500 mg"]'::jsonb, 3, '✔ 2500 mg: Dose = BSA × dose per m² = 2.0 × 1250 = 2500 mg. A second nurse must independently check the calculation.

Why the other options are wrong:
✘ 1250 mg: This ignores the BSA.
✘ 25000 mg: A tenfold error.
✘ 625 mg: Divides instead of multiplying.'),
('Oncology · Pharmacology & Calculations', 'A patient with a BSA of 1.8 m² is prescribed paclitaxel 175 mg/m². What is the dose?', '["315 mg", "97.22 mg", "3150 mg", "175 mg"]'::jsonb, 0, '✔ 315 mg: Dose = BSA × dose per m² = 1.8 × 175 = 315 mg. A second nurse must independently check the calculation.

Why the other options are wrong:
✘ 175 mg: This ignores the BSA.
✘ 3150 mg: A tenfold error.
✘ 97.22 mg: Divides instead of multiplying.'),
('Oncology · Pharmacology & Calculations', 'A patient with a BSA of 1.75 m² is prescribed 5-fluorouracil 400 mg/m². What is the dose?', '["7000 mg", "400 mg", "228.57 mg", "700 mg"]'::jsonb, 3, '✔ 700 mg: Dose = BSA × dose per m² = 1.75 × 400 = 700 mg. A second nurse must independently check the calculation.

Why the other options are wrong:
✘ 400 mg: This ignores the BSA.
✘ 7000 mg: A tenfold error.
✘ 228.57 mg: Divides instead of multiplying.'),
('Oncology · Pharmacology & Calculations', 'A patient with a BSA of 1.85 m² is prescribed oxaliplatin 85 mg/m². What is the dose?', '["85 mg", "45.95 mg", "1572.5 mg", "157.25 mg"]'::jsonb, 3, '✔ 157.25 mg: Dose = BSA × dose per m² = 1.85 × 85 = 157.25 mg. A second nurse must independently check the calculation.

Why the other options are wrong:
✘ 85 mg: This ignores the BSA.
✘ 1572.5 mg: A tenfold error.
✘ 45.95 mg: Divides instead of multiplying.'),
('Oncology · Pharmacology & Calculations', 'A patient with a BSA of 1.6 m² is prescribed docetaxel 100 mg/m². What is the dose?', '["62.5 mg", "1600 mg", "160 mg", "100 mg"]'::jsonb, 2, '✔ 160 mg: Dose = BSA × dose per m² = 1.6 × 100 = 160 mg. A second nurse must independently check the calculation.

Why the other options are wrong:
✘ 100 mg: This ignores the BSA.
✘ 1600 mg: A tenfold error.
✘ 62.5 mg: Divides instead of multiplying.'),
('Oncology · Pharmacology & Calculations', 'A patient with a BSA of 1.5 m² is prescribed paclitaxel 135 mg/m². What is the dose?', '["2025 mg", "202.5 mg", "135 mg", "90 mg"]'::jsonb, 1, '✔ 202.5 mg: Dose = BSA × dose per m² = 1.5 × 135 = 202.5 mg. A second nurse must independently check the calculation.

Why the other options are wrong:
✘ 135 mg: This ignores the BSA.
✘ 2025 mg: A tenfold error.
✘ 90 mg: Divides instead of multiplying.'),
('Oncology · Pharmacology & Calculations', 'A patient with a BSA of 1.8 m² is prescribed etoposide 120 mg/m². What is the dose?', '["120 mg", "66.67 mg", "216 mg", "2160 mg"]'::jsonb, 2, '✔ 216 mg: Dose = BSA × dose per m² = 1.8 × 120 = 216 mg. A second nurse must independently check the calculation.

Why the other options are wrong:
✘ 120 mg: This ignores the BSA.
✘ 2160 mg: A tenfold error.
✘ 66.67 mg: Divides instead of multiplying.'),
('Oncology · Pharmacology & Calculations', 'A patient with a BSA of 1.8 m² is prescribed cyclophosphamide 750 mg/m². What is the dose?', '["416.67 mg", "750 mg", "1350 mg", "13500 mg"]'::jsonb, 2, '✔ 1350 mg: Dose = BSA × dose per m² = 1.8 × 750 = 1350 mg. A second nurse must independently check the calculation.

Why the other options are wrong:
✘ 750 mg: This ignores the BSA.
✘ 13500 mg: A tenfold error.
✘ 416.67 mg: Divides instead of multiplying.'),
('Oncology · Pharmacology & Calculations', 'A patient with a BSA of 2.0 m² is prescribed cyclophosphamide 500 mg/m². What is the dose?', '["250 mg", "1000 mg", "500 mg", "10000 mg"]'::jsonb, 1, '✔ 1000 mg: Dose = BSA × dose per m² = 2.0 × 500 = 1000 mg. A second nurse must independently check the calculation.

Why the other options are wrong:
✘ 500 mg: This ignores the BSA.
✘ 10000 mg: A tenfold error.
✘ 250 mg: Divides instead of multiplying.'),
('Oncology · Pharmacology & Calculations', 'A patient with a BSA of 2.1 m² is prescribed 5-fluorouracil 500 mg/m². What is the dose?', '["1050 mg", "500 mg", "10500 mg", "238.1 mg"]'::jsonb, 0, '✔ 1050 mg: Dose = BSA × dose per m² = 2.1 × 500 = 1050 mg. A second nurse must independently check the calculation.

Why the other options are wrong:
✘ 500 mg: This ignores the BSA.
✘ 10500 mg: A tenfold error.
✘ 238.1 mg: Divides instead of multiplying.'),
('Oncology · Pharmacology & Calculations', 'A patient with a BSA of 1.5 m² is prescribed doxorubicin 60 mg/m². What is the dose?', '["900 mg", "40 mg", "90 mg", "60 mg"]'::jsonb, 2, '✔ 90 mg: Dose = BSA × dose per m² = 1.5 × 60 = 90 mg. A second nurse must independently check the calculation.

Why the other options are wrong:
✘ 60 mg: This ignores the BSA.
✘ 900 mg: A tenfold error.
✘ 40 mg: Divides instead of multiplying.'),
('Oncology · Pharmacology & Calculations', 'A patient with a BSA of 1.8 m² is prescribed gemcitabine 1250 mg/m². What is the dose?', '["2250 mg", "694.44 mg", "22500 mg", "1250 mg"]'::jsonb, 0, '✔ 2250 mg: Dose = BSA × dose per m² = 1.8 × 1250 = 2250 mg. A second nurse must independently check the calculation.

Why the other options are wrong:
✘ 1250 mg: This ignores the BSA.
✘ 22500 mg: A tenfold error.
✘ 694.44 mg: Divides instead of multiplying.'),
('Oncology · Pharmacology & Calculations', 'A child weighing 8 kg is prescribed a drug at 1.5 mg/kg. What is the dose?', '["12 mg", "1.5 mg", "120 mg", "5.33 mg"]'::jsonb, 0, '✔ 12 mg: Dose = weight × dose per kg = 8 × 1.5 = 12 mg. Paediatric doses are always double-checked.

Why the other options are wrong:
✘ 1.5 mg: This ignores the weight.
✘ 120 mg: A tenfold error.
✘ 5.33 mg: Divides instead of multiplying.'),
('Oncology · Pharmacology & Calculations', 'A child weighing 12 kg is prescribed a drug at 0.05 mg/kg. What is the dose?', '["0.6 mg", "6 mg", "240 mg", "0.05 mg"]'::jsonb, 0, '✔ 0.6 mg: Dose = weight × dose per kg = 12 × 0.05 = 0.6 mg. Paediatric doses are always double-checked.

Why the other options are wrong:
✘ 0.05 mg: This ignores the weight.
✘ 6 mg: A tenfold error.
✘ 240 mg: Divides instead of multiplying.'),
('Oncology · Pharmacology & Calculations', 'A child weighing 35 kg is prescribed a drug at 1.5 mg/kg. What is the dose?', '["52.5 mg", "23.33 mg", "525 mg", "1.5 mg"]'::jsonb, 0, '✔ 52.5 mg: Dose = weight × dose per kg = 35 × 1.5 = 52.5 mg. Paediatric doses are always double-checked.

Why the other options are wrong:
✘ 1.5 mg: This ignores the weight.
✘ 525 mg: A tenfold error.
✘ 23.33 mg: Divides instead of multiplying.'),
('Oncology · Pharmacology & Calculations', 'A child weighing 25 kg is prescribed a drug at 10 mg/kg. What is the dose?', '["2.5 mg", "10 mg", "250 mg", "2500 mg"]'::jsonb, 2, '✔ 250 mg: Dose = weight × dose per kg = 25 × 10 = 250 mg. Paediatric doses are always double-checked.

Why the other options are wrong:
✘ 10 mg: This ignores the weight.
✘ 2500 mg: A tenfold error.
✘ 2.5 mg: Divides instead of multiplying.'),
('Oncology · Pharmacology & Calculations', 'A child weighing 22 kg is prescribed a drug at 1 mg/kg. What is the dose?', '["22 mg", "220 mg", "23 mg", "1 mg"]'::jsonb, 0, '✔ 22 mg: Dose = weight × dose per kg = 22 × 1 = 22 mg. Paediatric doses are always double-checked.

Why the other options are wrong:
✘ 1 mg: This ignores the weight.
✘ 220 mg: A tenfold error.
✘ 23 mg: Adds instead of multiplying.'),
('Oncology · Pharmacology & Calculations', 'A child weighing 15 kg is prescribed a drug at 0.15 mg/kg. What is the dose?', '["2.25 mg", "100 mg", "22.5 mg", "0.15 mg"]'::jsonb, 0, '✔ 2.25 mg: Dose = weight × dose per kg = 15 × 0.15 = 2.25 mg. Paediatric doses are always double-checked.

Why the other options are wrong:
✘ 0.15 mg: This ignores the weight.
✘ 22.5 mg: A tenfold error.
✘ 100 mg: Divides instead of multiplying.'),
('Oncology · Pharmacology & Calculations', 'A child weighing 20 kg is prescribed a drug at 0.5 mg/kg. What is the dose?', '["40 mg", "0.5 mg", "10 mg", "100 mg"]'::jsonb, 2, '✔ 10 mg: Dose = weight × dose per kg = 20 × 0.5 = 10 mg. Paediatric doses are always double-checked.

Why the other options are wrong:
✘ 0.5 mg: This ignores the weight.
✘ 100 mg: A tenfold error.
✘ 40 mg: Divides instead of multiplying.'),
('Oncology · Pharmacology & Calculations', 'A child weighing 16 kg is prescribed a drug at 0.2 mg/kg. What is the dose?', '["0.2 mg", "3.2 mg", "80 mg", "32 mg"]'::jsonb, 1, '✔ 3.2 mg: Dose = weight × dose per kg = 16 × 0.2 = 3.2 mg. Paediatric doses are always double-checked.

Why the other options are wrong:
✘ 0.2 mg: This ignores the weight.
✘ 32 mg: A tenfold error.
✘ 80 mg: Divides instead of multiplying.'),
('Oncology · Pharmacology & Calculations', 'A child weighing 15 kg is prescribed a drug at 0.1 mg/kg. What is the dose?', '["1.5 mg", "0.1 mg", "150 mg", "15 mg"]'::jsonb, 0, '✔ 1.5 mg: Dose = weight × dose per kg = 15 × 0.1 = 1.5 mg. Paediatric doses are always double-checked.

Why the other options are wrong:
✘ 0.1 mg: This ignores the weight.
✘ 15 mg: A tenfold error.
✘ 150 mg: Divides instead of multiplying.'),
('Oncology · Pharmacology & Calculations', 'A child weighing 25 kg is prescribed a drug at 2 mg/kg. What is the dose?', '["50 mg", "500 mg", "12.5 mg", "2 mg"]'::jsonb, 0, '✔ 50 mg: Dose = weight × dose per kg = 25 × 2 = 50 mg. Paediatric doses are always double-checked.

Why the other options are wrong:
✘ 2 mg: This ignores the weight.
✘ 500 mg: A tenfold error.
✘ 12.5 mg: Divides instead of multiplying.'),
('Oncology · Pharmacology & Calculations', 'A child weighing 8 kg is prescribed a drug at 10 mg/kg. What is the dose?', '["0.8 mg", "80 mg", "800 mg", "10 mg"]'::jsonb, 1, '✔ 80 mg: Dose = weight × dose per kg = 8 × 10 = 80 mg. Paediatric doses are always double-checked.

Why the other options are wrong:
✘ 10 mg: This ignores the weight.
✘ 800 mg: A tenfold error.
✘ 0.8 mg: Divides instead of multiplying.'),
('Oncology · Pharmacology & Calculations', 'A child weighing 30 kg is prescribed a drug at 0.5 mg/kg. What is the dose?', '["0.5 mg", "60 mg", "150 mg", "15 mg"]'::jsonb, 3, '✔ 15 mg: Dose = weight × dose per kg = 30 × 0.5 = 15 mg. Paediatric doses are always double-checked.

Why the other options are wrong:
✘ 0.5 mg: This ignores the weight.
✘ 150 mg: A tenfold error.
✘ 60 mg: Divides instead of multiplying.'),
('Oncology · Pharmacology & Calculations', 'A child weighing 12 kg is prescribed a drug at 10 mg/kg. What is the dose?', '["120 mg", "1200 mg", "1.2 mg", "10 mg"]'::jsonb, 0, '✔ 120 mg: Dose = weight × dose per kg = 12 × 10 = 120 mg. Paediatric doses are always double-checked.

Why the other options are wrong:
✘ 10 mg: This ignores the weight.
✘ 1200 mg: A tenfold error.
✘ 1.2 mg: Divides instead of multiplying.'),
('Oncology · Pharmacology & Calculations', 'A child weighing 40 kg is prescribed a drug at 2.5 mg/kg. What is the dose?', '["16 mg", "2.5 mg", "1000 mg", "100 mg"]'::jsonb, 3, '✔ 100 mg: Dose = weight × dose per kg = 40 × 2.5 = 100 mg. Paediatric doses are always double-checked.

Why the other options are wrong:
✘ 2.5 mg: This ignores the weight.
✘ 1000 mg: A tenfold error.
✘ 16 mg: Divides instead of multiplying.'),
('Oncology · Pharmacology & Calculations', 'A child weighing 20 kg is prescribed a drug at 1.5 mg/kg. What is the dose?', '["300 mg", "13.33 mg", "30 mg", "1.5 mg"]'::jsonb, 2, '✔ 30 mg: Dose = weight × dose per kg = 20 × 1.5 = 30 mg. Paediatric doses are always double-checked.

Why the other options are wrong:
✘ 1.5 mg: This ignores the weight.
✘ 300 mg: A tenfold error.
✘ 13.33 mg: Divides instead of multiplying.'),
('Oncology · Pharmacology & Calculations', 'Carboplatin is prescribed at AUC 5. The GFR is 95 ml/min. Using the Calvert formula, what is the dose?', '["475 mg", "600 mg", "125 mg", "350 mg"]'::jsonb, 1, '✔ 600 mg: Dose = AUC × (GFR + 25) = 5 × (95 + 25) = 5 × 120 = 600 mg.

Why the other options are wrong:
✘ 475 mg: Forgets to add 25 to the GFR.
✘ 125 mg: Adds instead of multiplying.
✘ 350 mg: Subtracts 25 instead of adding.'),
('Oncology · Pharmacology & Calculations', 'Carboplatin is prescribed at AUC 6. The GFR is 45 ml/min. Using the Calvert formula, what is the dose?', '["76 mg", "120 mg", "420 mg", "270 mg"]'::jsonb, 2, '✔ 420 mg: Dose = AUC × (GFR + 25) = 6 × (45 + 25) = 6 × 70 = 420 mg.

Why the other options are wrong:
✘ 270 mg: Forgets to add 25 to the GFR.
✘ 76 mg: Adds instead of multiplying.
✘ 120 mg: Subtracts 25 instead of adding.'),
('Oncology · Pharmacology & Calculations', 'Carboplatin is prescribed at AUC 4. The GFR is 70 ml/min. Using the Calvert formula, what is the dose?', '["380 mg", "180 mg", "99 mg", "280 mg"]'::jsonb, 0, '✔ 380 mg: Dose = AUC × (GFR + 25) = 4 × (70 + 25) = 4 × 95 = 380 mg.

Why the other options are wrong:
✘ 280 mg: Forgets to add 25 to the GFR.
✘ 99 mg: Adds instead of multiplying.
✘ 180 mg: Subtracts 25 instead of adding.'),
('Oncology · Pharmacology & Calculations', 'Carboplatin is prescribed at AUC 6. The GFR is 40 ml/min. Using the Calvert formula, what is the dose?', '["90 mg", "390 mg", "71 mg", "240 mg"]'::jsonb, 1, '✔ 390 mg: Dose = AUC × (GFR + 25) = 6 × (40 + 25) = 6 × 65 = 390 mg.

Why the other options are wrong:
✘ 240 mg: Forgets to add 25 to the GFR.
✘ 71 mg: Adds instead of multiplying.
✘ 90 mg: Subtracts 25 instead of adding.'),
('Oncology · Pharmacology & Calculations', 'Carboplatin is prescribed at AUC 5. The GFR is 90 ml/min. Using the Calvert formula, what is the dose?', '["575 mg", "325 mg", "450 mg", "120 mg"]'::jsonb, 0, '✔ 575 mg: Dose = AUC × (GFR + 25) = 5 × (90 + 25) = 5 × 115 = 575 mg.

Why the other options are wrong:
✘ 450 mg: Forgets to add 25 to the GFR.
✘ 120 mg: Adds instead of multiplying.
✘ 325 mg: Subtracts 25 instead of adding.'),
('Oncology · Pharmacology & Calculations', 'Carboplatin is prescribed at AUC 4. The GFR is 90 ml/min. Using the Calvert formula, what is the dose?', '["460 mg", "260 mg", "119 mg", "360 mg"]'::jsonb, 0, '✔ 460 mg: Dose = AUC × (GFR + 25) = 4 × (90 + 25) = 4 × 115 = 460 mg.

Why the other options are wrong:
✘ 360 mg: Forgets to add 25 to the GFR.
✘ 119 mg: Adds instead of multiplying.
✘ 260 mg: Subtracts 25 instead of adding.'),
('Oncology · Pharmacology & Calculations', 'Carboplatin is prescribed at AUC 4. The GFR is 55 ml/min. Using the Calvert formula, what is the dose?', '["84 mg", "120 mg", "320 mg", "220 mg"]'::jsonb, 2, '✔ 320 mg: Dose = AUC × (GFR + 25) = 4 × (55 + 25) = 4 × 80 = 320 mg.

Why the other options are wrong:
✘ 220 mg: Forgets to add 25 to the GFR.
✘ 84 mg: Adds instead of multiplying.
✘ 120 mg: Subtracts 25 instead of adding.'),
('Oncology · Pharmacology & Calculations', 'Carboplatin is prescribed at AUC 6. The GFR is 90 ml/min. Using the Calvert formula, what is the dose?', '["540 mg", "690 mg", "390 mg", "121 mg"]'::jsonb, 1, '✔ 690 mg: Dose = AUC × (GFR + 25) = 6 × (90 + 25) = 6 × 115 = 690 mg.

Why the other options are wrong:
✘ 540 mg: Forgets to add 25 to the GFR.
✘ 121 mg: Adds instead of multiplying.
✘ 390 mg: Subtracts 25 instead of adding.'),
('Oncology · Pharmacology & Calculations', 'Carboplatin is prescribed at AUC 4. The GFR is 75 ml/min. Using the Calvert formula, what is the dose?', '["104 mg", "400 mg", "300 mg", "200 mg"]'::jsonb, 1, '✔ 400 mg: Dose = AUC × (GFR + 25) = 4 × (75 + 25) = 4 × 100 = 400 mg.

Why the other options are wrong:
✘ 300 mg: Forgets to add 25 to the GFR.
✘ 104 mg: Adds instead of multiplying.
✘ 200 mg: Subtracts 25 instead of adding.'),
('Oncology · Pharmacology & Calculations', 'Carboplatin is prescribed at AUC 6. The GFR is 50 ml/min. Using the Calvert formula, what is the dose?', '["150 mg", "300 mg", "450 mg", "81 mg"]'::jsonb, 2, '✔ 450 mg: Dose = AUC × (GFR + 25) = 6 × (50 + 25) = 6 × 75 = 450 mg.

Why the other options are wrong:
✘ 300 mg: Forgets to add 25 to the GFR.
✘ 81 mg: Adds instead of multiplying.
✘ 150 mg: Subtracts 25 instead of adding.'),
('Oncology · Pharmacology & Calculations', 'Carboplatin is prescribed at AUC 5. The GFR is 65 ml/min. Using the Calvert formula, what is the dose?', '["95 mg", "450 mg", "325 mg", "200 mg"]'::jsonb, 1, '✔ 450 mg: Dose = AUC × (GFR + 25) = 5 × (65 + 25) = 5 × 90 = 450 mg.

Why the other options are wrong:
✘ 325 mg: Forgets to add 25 to the GFR.
✘ 95 mg: Adds instead of multiplying.
✘ 200 mg: Subtracts 25 instead of adding.'),
('Oncology · Pharmacology & Calculations', 'Carboplatin is prescribed at AUC 6. The GFR is 110 ml/min. Using the Calvert formula, what is the dose?', '["810 mg", "660 mg", "510 mg", "141 mg"]'::jsonb, 0, '✔ 810 mg: Dose = AUC × (GFR + 25) = 6 × (110 + 25) = 6 × 135 = 810 mg.

Why the other options are wrong:
✘ 660 mg: Forgets to add 25 to the GFR.
✘ 141 mg: Adds instead of multiplying.
✘ 510 mg: Subtracts 25 instead of adding.'),
('Oncology · Pharmacology & Calculations', 'Carboplatin is prescribed at AUC 4. The GFR is 120 ml/min. Using the Calvert formula, what is the dose?', '["480 mg", "149 mg", "380 mg", "580 mg"]'::jsonb, 3, '✔ 580 mg: Dose = AUC × (GFR + 25) = 4 × (120 + 25) = 4 × 145 = 580 mg.

Why the other options are wrong:
✘ 480 mg: Forgets to add 25 to the GFR.
✘ 149 mg: Adds instead of multiplying.
✘ 380 mg: Subtracts 25 instead of adding.'),
('Oncology · Pharmacology & Calculations', 'Carboplatin is prescribed at AUC 4. The GFR is 110 ml/min. Using the Calvert formula, what is the dose?', '["540 mg", "139 mg", "340 mg", "440 mg"]'::jsonb, 0, '✔ 540 mg: Dose = AUC × (GFR + 25) = 4 × (110 + 25) = 4 × 135 = 540 mg.

Why the other options are wrong:
✘ 440 mg: Forgets to add 25 to the GFR.
✘ 139 mg: Adds instead of multiplying.
✘ 340 mg: Subtracts 25 instead of adding.'),
('Oncology · Pharmacology & Calculations', 'Carboplatin is prescribed at AUC 6. The GFR is 65 ml/min. Using the Calvert formula, what is the dose?', '["96 mg", "540 mg", "240 mg", "390 mg"]'::jsonb, 1, '✔ 540 mg: Dose = AUC × (GFR + 25) = 6 × (65 + 25) = 6 × 90 = 540 mg.

Why the other options are wrong:
✘ 390 mg: Forgets to add 25 to the GFR.
✘ 96 mg: Adds instead of multiplying.
✘ 240 mg: Subtracts 25 instead of adding.'),
('Oncology · Pharmacology & Calculations', '100 ml of fluid is to be infused over 2 hours by volumetric pump. What rate should be set?', '["100 ml/h", "200 ml/h", "50 ml/h", "0.83 ml/h"]'::jsonb, 2, '✔ 50 ml/h: Rate = volume ÷ time in hours = 100 ÷ 2 = 50 ml/h.

Why the other options are wrong:
✘ 200 ml/h: Multiplies instead of dividing.
✘ 0.83 ml/h: Divides by minutes instead of hours.
✘ 100 ml/h: Ignores the time.'),
('Oncology · Pharmacology & Calculations', '1000 ml of fluid is to be infused over 8 hours by volumetric pump. What rate should be set?', '["1000 ml/h", "8000 ml/h", "2.08 ml/h", "125 ml/h"]'::jsonb, 3, '✔ 125 ml/h: Rate = volume ÷ time in hours = 1000 ÷ 8 = 125 ml/h.

Why the other options are wrong:
✘ 8000 ml/h: Multiplies instead of dividing.
✘ 2.08 ml/h: Divides by minutes instead of hours.
✘ 1000 ml/h: Ignores the time.'),
('Oncology · Pharmacology & Calculations', '500 ml of fluid is to be infused over 4 hours by volumetric pump. What rate should be set?', '["500 ml/h", "125 ml/h", "2.08 ml/h", "2000 ml/h"]'::jsonb, 1, '✔ 125 ml/h: Rate = volume ÷ time in hours = 500 ÷ 4 = 125 ml/h.

Why the other options are wrong:
✘ 2000 ml/h: Multiplies instead of dividing.
✘ 2.08 ml/h: Divides by minutes instead of hours.
✘ 500 ml/h: Ignores the time.'),
('Oncology · Pharmacology & Calculations', '100 ml of fluid is to be infused over 30 minutes by volumetric pump. What rate should be set?', '["100 ml/h", "50 ml/h", "3.33 ml/h", "200 ml/h"]'::jsonb, 3, '✔ 200 ml/h: Rate = volume ÷ time in hours = 100 ÷ 0.5 = 200 ml/h.

Why the other options are wrong:
✘ 50 ml/h: Multiplies instead of dividing.
✘ 3.33 ml/h: Divides by minutes instead of hours.
✘ 100 ml/h: Ignores the time.'),
('Oncology · Pharmacology & Calculations', '1000 ml of fluid is to be infused over 4 hours by volumetric pump. What rate should be set?', '["4000 ml/h", "4.17 ml/h", "1000 ml/h", "250 ml/h"]'::jsonb, 3, '✔ 250 ml/h: Rate = volume ÷ time in hours = 1000 ÷ 4 = 250 ml/h.

Why the other options are wrong:
✘ 4000 ml/h: Multiplies instead of dividing.
✘ 4.17 ml/h: Divides by minutes instead of hours.
✘ 1000 ml/h: Ignores the time.'),
('Oncology · Pharmacology & Calculations', '150 ml of fluid is to be infused over 6 hours by volumetric pump. What rate should be set?', '["150 ml/h", "0.42 ml/h", "25 ml/h", "900 ml/h"]'::jsonb, 2, '✔ 25 ml/h: Rate = volume ÷ time in hours = 150 ÷ 6 = 25 ml/h.

Why the other options are wrong:
✘ 900 ml/h: Multiplies instead of dividing.
✘ 0.42 ml/h: Divides by minutes instead of hours.
✘ 150 ml/h: Ignores the time.'),
('Oncology · Pharmacology & Calculations', '500 ml of fluid is to be infused over 8 hours by volumetric pump. What rate should be set?', '["4000 ml/h", "1.04 ml/h", "62.5 ml/h", "500 ml/h"]'::jsonb, 2, '✔ 62.5 ml/h: Rate = volume ÷ time in hours = 500 ÷ 8 = 62.5 ml/h.

Why the other options are wrong:
✘ 4000 ml/h: Multiplies instead of dividing.
✘ 1.04 ml/h: Divides by minutes instead of hours.
✘ 500 ml/h: Ignores the time.'),
('Oncology · Pharmacology & Calculations', '500 ml of fluid is to be infused over 30 minutes by volumetric pump. What rate should be set?', '["250 ml/h", "500 ml/h", "16.67 ml/h", "1000 ml/h"]'::jsonb, 3, '✔ 1000 ml/h: Rate = volume ÷ time in hours = 500 ÷ 0.5 = 1000 ml/h.

Why the other options are wrong:
✘ 250 ml/h: Multiplies instead of dividing.
✘ 16.67 ml/h: Divides by minutes instead of hours.
✘ 500 ml/h: Ignores the time.'),
('Oncology · Pharmacology & Calculations', '100 ml of fluid is to be infused over 8 hours by volumetric pump. What rate should be set?', '["0.21 ml/h", "100 ml/h", "12.5 ml/h", "800 ml/h"]'::jsonb, 2, '✔ 12.5 ml/h: Rate = volume ÷ time in hours = 100 ÷ 8 = 12.5 ml/h.

Why the other options are wrong:
✘ 800 ml/h: Multiplies instead of dividing.
✘ 0.21 ml/h: Divides by minutes instead of hours.
✘ 100 ml/h: Ignores the time.'),
('Oncology · Pharmacology & Calculations', '1000 ml of fluid is to be infused over 2 hours by volumetric pump. What rate should be set?', '["2000 ml/h", "500 ml/h", "8.33 ml/h", "1000 ml/h"]'::jsonb, 1, '✔ 500 ml/h: Rate = volume ÷ time in hours = 1000 ÷ 2 = 500 ml/h.

Why the other options are wrong:
✘ 2000 ml/h: Multiplies instead of dividing.
✘ 8.33 ml/h: Divides by minutes instead of hours.
✘ 1000 ml/h: Ignores the time.'),
('Oncology · Pharmacology & Calculations', '100 ml of fluid is to be infused over 4 hours by volumetric pump. What rate should be set?', '["100 ml/h", "400 ml/h", "25 ml/h", "0.42 ml/h"]'::jsonb, 2, '✔ 25 ml/h: Rate = volume ÷ time in hours = 100 ÷ 4 = 25 ml/h.

Why the other options are wrong:
✘ 400 ml/h: Multiplies instead of dividing.
✘ 0.42 ml/h: Divides by minutes instead of hours.
✘ 100 ml/h: Ignores the time.'),
('Oncology · Pharmacology & Calculations', '150 ml of fluid is to be infused over 2 hours by volumetric pump. What rate should be set?', '["300 ml/h", "150 ml/h", "1.25 ml/h", "75 ml/h"]'::jsonb, 3, '✔ 75 ml/h: Rate = volume ÷ time in hours = 150 ÷ 2 = 75 ml/h.

Why the other options are wrong:
✘ 300 ml/h: Multiplies instead of dividing.
✘ 1.25 ml/h: Divides by minutes instead of hours.
✘ 150 ml/h: Ignores the time.'),
('Oncology · Pharmacology & Calculations', '250 ml is to run over 3 hours using a paediatric burette (60 drops/ml). What is the drip rate?', '["167 drops/min", "250 drops/min", "5000 drops/min", "83 drops/min"]'::jsonb, 3, '✔ 83 drops/min: Drops/min = volume × drop factor ÷ time in minutes = 250 × 60 ÷ 180 = 83.3, about 83 drops/min.

Why the other options are wrong:
✘ 5000 drops/min: Uses hours instead of minutes.
✘ 250 drops/min: Forgets to divide by the number of hours.
✘ 167 drops/min: Double the correct rate.'),
('Oncology · Pharmacology & Calculations', '250 ml is to run over 12 hours using a paediatric burette (60 drops/ml). What is the drip rate?', '["1250 drops/min", "250 drops/min", "42 drops/min", "21 drops/min"]'::jsonb, 3, '✔ 21 drops/min: Drops/min = volume × drop factor ÷ time in minutes = 250 × 60 ÷ 720 = 20.8, about 21 drops/min.

Why the other options are wrong:
✘ 1250 drops/min: Uses hours instead of minutes.
✘ 250 drops/min: Forgets to divide by the number of hours.
✘ 42 drops/min: Double the correct rate.'),
('Oncology · Pharmacology & Calculations', '500 ml is to run over 3 hours using a standard giving set (20 drops/ml). What is the drip rate?', '["56 drops/min", "167 drops/min", "111 drops/min", "3333 drops/min"]'::jsonb, 0, '✔ 56 drops/min: Drops/min = volume × drop factor ÷ time in minutes = 500 × 20 ÷ 180 = 55.6, about 56 drops/min.

Why the other options are wrong:
✘ 167 drops/min: This is ml/h, not drops/min.
✘ 3333 drops/min: Uses hours instead of minutes.
✘ 111 drops/min: Double the correct rate.'),
('Oncology · Pharmacology & Calculations', '500 ml is to run over 12 hours using a standard giving set (20 drops/ml). What is the drip rate?', '["42 drops/min", "14 drops/min", "833 drops/min", "167 drops/min"]'::jsonb, 1, '✔ 14 drops/min: Drops/min = volume × drop factor ÷ time in minutes = 500 × 20 ÷ 720 = 13.9, about 14 drops/min.

Why the other options are wrong:
✘ 42 drops/min: This is ml/h, not drops/min.
✘ 833 drops/min: Uses hours instead of minutes.
✘ 167 drops/min: Forgets to divide by the number of hours.'),
('Oncology · Pharmacology & Calculations', '500 ml is to run over 6 hours using a blood giving set (15 drops/ml). What is the drip rate?', '["83 drops/min", "1250 drops/min", "125 drops/min", "21 drops/min"]'::jsonb, 3, '✔ 21 drops/min: Drops/min = volume × drop factor ÷ time in minutes = 500 × 15 ÷ 360 = 20.8, about 21 drops/min.

Why the other options are wrong:
✘ 83 drops/min: This is ml/h, not drops/min.
✘ 1250 drops/min: Uses hours instead of minutes.
✘ 125 drops/min: Forgets to divide by the number of hours.'),
('Oncology · Pharmacology & Calculations', '1000 ml is to run over 12 hours using a blood giving set (15 drops/ml). What is the drip rate?', '["83 drops/min", "250 drops/min", "1250 drops/min", "21 drops/min"]'::jsonb, 3, '✔ 21 drops/min: Drops/min = volume × drop factor ÷ time in minutes = 1000 × 15 ÷ 720 = 20.8, about 21 drops/min.

Why the other options are wrong:
✘ 83 drops/min: This is ml/h, not drops/min.
✘ 1250 drops/min: Uses hours instead of minutes.
✘ 250 drops/min: Forgets to divide by the number of hours.'),
('Oncology · Pharmacology & Calculations', '250 ml is to run over 6 hours using a standard giving set (20 drops/ml). What is the drip rate?', '["42 drops/min", "14 drops/min", "83 drops/min", "833 drops/min"]'::jsonb, 1, '✔ 14 drops/min: Drops/min = volume × drop factor ÷ time in minutes = 250 × 20 ÷ 360 = 13.9, about 14 drops/min.

Why the other options are wrong:
✘ 42 drops/min: This is ml/h, not drops/min.
✘ 833 drops/min: Uses hours instead of minutes.
✘ 83 drops/min: Forgets to divide by the number of hours.'),
('Oncology · Pharmacology & Calculations', '250 ml is to run over 6 hours using a paediatric burette (60 drops/ml). What is the drip rate?', '["83 drops/min", "250 drops/min", "2500 drops/min", "42 drops/min"]'::jsonb, 3, '✔ 42 drops/min: Drops/min = volume × drop factor ÷ time in minutes = 250 × 60 ÷ 360 = 41.7, about 42 drops/min.

Why the other options are wrong:
✘ 2500 drops/min: Uses hours instead of minutes.
✘ 250 drops/min: Forgets to divide by the number of hours.
✘ 83 drops/min: Double the correct rate.'),
('Oncology · Pharmacology & Calculations', '250 ml is to run over 2 hours using a blood giving set (15 drops/ml). What is the drip rate?', '["1875 drops/min", "31 drops/min", "125 drops/min", "62 drops/min"]'::jsonb, 1, '✔ 31 drops/min: Drops/min = volume × drop factor ÷ time in minutes = 250 × 15 ÷ 120 = 31.2, about 31 drops/min.

Why the other options are wrong:
✘ 125 drops/min: This is ml/h, not drops/min.
✘ 1875 drops/min: Uses hours instead of minutes.
✘ 62 drops/min: Forgets to divide by the number of hours.'),
('Oncology · Pharmacology & Calculations', '250 ml is to run over 2 hours using a standard giving set (20 drops/ml). What is the drip rate?', '["2500 drops/min", "125 drops/min", "42 drops/min", "83 drops/min"]'::jsonb, 2, '✔ 42 drops/min: Drops/min = volume × drop factor ÷ time in minutes = 250 × 20 ÷ 120 = 41.7, about 42 drops/min.

Why the other options are wrong:
✘ 125 drops/min: This is ml/h, not drops/min.
✘ 2500 drops/min: Uses hours instead of minutes.
✘ 83 drops/min: Forgets to divide by the number of hours.'),
('Oncology · Pharmacology & Calculations', '1000 ml is to run over 4 hours using a standard giving set (20 drops/ml). What is the drip rate?', '["250 drops/min", "333 drops/min", "5000 drops/min", "83 drops/min"]'::jsonb, 3, '✔ 83 drops/min: Drops/min = volume × drop factor ÷ time in minutes = 1000 × 20 ÷ 240 = 83.3, about 83 drops/min.

Why the other options are wrong:
✘ 250 drops/min: This is ml/h, not drops/min.
✘ 5000 drops/min: Uses hours instead of minutes.
✘ 333 drops/min: Forgets to divide by the number of hours.'),
('Oncology · Pharmacology & Calculations', '250 ml is to run over 8 hours using a paediatric burette (60 drops/ml). What is the drip rate?', '["250 drops/min", "62 drops/min", "31 drops/min", "1875 drops/min"]'::jsonb, 2, '✔ 31 drops/min: Drops/min = volume × drop factor ÷ time in minutes = 250 × 60 ÷ 480 = 31.2, about 31 drops/min.

Why the other options are wrong:
✘ 1875 drops/min: Uses hours instead of minutes.
✘ 250 drops/min: Forgets to divide by the number of hours.
✘ 62 drops/min: Double the correct rate.'),
('Oncology · Pharmacology & Calculations', '1000 ml is to run over 8 hours using a standard giving set (20 drops/ml). What is the drip rate?', '["2500 drops/min", "125 drops/min", "42 drops/min", "333 drops/min"]'::jsonb, 2, '✔ 42 drops/min: Drops/min = volume × drop factor ÷ time in minutes = 1000 × 20 ÷ 480 = 41.7, about 42 drops/min.

Why the other options are wrong:
✘ 125 drops/min: This is ml/h, not drops/min.
✘ 2500 drops/min: Uses hours instead of minutes.
✘ 333 drops/min: Forgets to divide by the number of hours.'),
('Oncology · Pharmacology & Calculations', '500 ml is to run over 3 hours using a blood giving set (15 drops/ml). What is the drip rate?', '["125 drops/min", "167 drops/min", "42 drops/min", "2500 drops/min"]'::jsonb, 2, '✔ 42 drops/min: Drops/min = volume × drop factor ÷ time in minutes = 500 × 15 ÷ 180 = 41.7, about 42 drops/min.

Why the other options are wrong:
✘ 167 drops/min: This is ml/h, not drops/min.
✘ 2500 drops/min: Uses hours instead of minutes.
✘ 125 drops/min: Forgets to divide by the number of hours.'),
('Oncology · Pharmacology & Calculations', '1000 ml is to run over 1 hour using a blood giving set (15 drops/ml). What is the drip rate?', '["500 drops/min", "250 drops/min", "15000 drops/min", "1000 drops/min"]'::jsonb, 1, '✔ 250 drops/min: Drops/min = volume × drop factor ÷ time in minutes = 1000 × 15 ÷ 60 = 250.0, about 250 drops/min.

Why the other options are wrong:
✘ 1000 drops/min: This is ml/h, not drops/min.
✘ 15000 drops/min: Uses hours instead of minutes.
✘ 500 drops/min: Double the correct rate.'),
('Oncology · Pharmacology & Calculations', 'A patient takes a total of 72 mg of oral morphine in 24 hours. What is the usual oral breakthrough dose?', '["12 mg", "36 mg", "72 mg", "3 mg"]'::jsonb, 0, '✔ 12 mg: Breakthrough dose ≈ one-sixth of the 24-hour dose = 72 ÷ 6 = 12 mg.

Why the other options are wrong:
✘ 72 mg: That is the whole daily dose.
✘ 36 mg: Half the daily dose is far too much.
✘ 3 mg: Divides by hours, not 6.'),
('Oncology · Pharmacology & Calculations', 'A patient takes a total of 150 mg of oral morphine in 24 hours. What is the usual oral breakthrough dose?', '["150 mg", "6.25 mg", "75 mg", "25 mg"]'::jsonb, 3, '✔ 25 mg: Breakthrough dose ≈ one-sixth of the 24-hour dose = 150 ÷ 6 = 25 mg.

Why the other options are wrong:
✘ 150 mg: That is the whole daily dose.
✘ 75 mg: Half the daily dose is far too much.
✘ 6.25 mg: Divides by hours, not 6.'),
('Oncology · Pharmacology & Calculations', 'A patient takes a total of 240 mg of oral morphine in 24 hours. What is the usual oral breakthrough dose?', '["40 mg", "10 mg", "120 mg", "240 mg"]'::jsonb, 0, '✔ 40 mg: Breakthrough dose ≈ one-sixth of the 24-hour dose = 240 ÷ 6 = 40 mg.

Why the other options are wrong:
✘ 240 mg: That is the whole daily dose.
✘ 120 mg: Half the daily dose is far too much.
✘ 10 mg: Divides by hours, not 6.'),
('Oncology · Pharmacology & Calculations', 'A patient takes a total of 48 mg of oral morphine in 24 hours. What is the usual oral breakthrough dose?', '["2 mg", "48 mg", "24 mg", "8 mg"]'::jsonb, 3, '✔ 8 mg: Breakthrough dose ≈ one-sixth of the 24-hour dose = 48 ÷ 6 = 8 mg.

Why the other options are wrong:
✘ 48 mg: That is the whole daily dose.
✘ 24 mg: Half the daily dose is far too much.
✘ 2 mg: Divides by hours, not 6.'),
('Oncology · Pharmacology & Calculations', 'A patient takes a total of 30 mg of oral morphine in 24 hours. What is the usual oral breakthrough dose?', '["30 mg", "5 mg", "1.25 mg", "15 mg"]'::jsonb, 1, '✔ 5 mg: Breakthrough dose ≈ one-sixth of the 24-hour dose = 30 ÷ 6 = 5 mg.

Why the other options are wrong:
✘ 30 mg: That is the whole daily dose.
✘ 15 mg: Half the daily dose is far too much.
✘ 1.25 mg: Divides by hours, not 6.'),
('Oncology · Pharmacology & Calculations', 'A patient takes a total of 120 mg of oral morphine in 24 hours. What is the usual oral breakthrough dose?', '["120 mg", "60 mg", "20 mg", "5 mg"]'::jsonb, 2, '✔ 20 mg: Breakthrough dose ≈ one-sixth of the 24-hour dose = 120 ÷ 6 = 20 mg.

Why the other options are wrong:
✘ 120 mg: That is the whole daily dose.
✘ 60 mg: Half the daily dose is far too much.
✘ 5 mg: Divides by hours, not 6.'),
('Oncology · Pharmacology & Calculations', 'A patient takes a total of 90 mg of oral morphine in 24 hours. What is the usual oral breakthrough dose?', '["90 mg", "15 mg", "45 mg", "3.75 mg"]'::jsonb, 1, '✔ 15 mg: Breakthrough dose ≈ one-sixth of the 24-hour dose = 90 ÷ 6 = 15 mg.

Why the other options are wrong:
✘ 90 mg: That is the whole daily dose.
✘ 45 mg: Half the daily dose is far too much.
✘ 3.75 mg: Divides by hours, not 6.'),
('Oncology · Pharmacology & Calculations', 'A patient takes a total of 180 mg of oral morphine in 24 hours. What is the usual oral breakthrough dose?', '["180 mg", "90 mg", "7.5 mg", "30 mg"]'::jsonb, 3, '✔ 30 mg: Breakthrough dose ≈ one-sixth of the 24-hour dose = 180 ÷ 6 = 30 mg.

Why the other options are wrong:
✘ 180 mg: That is the whole daily dose.
✘ 90 mg: Half the daily dose is far too much.
✘ 7.5 mg: Divides by hours, not 6.'),
('Oncology · Pharmacology & Calculations', 'A patient takes a total of 60 mg of oral morphine in 24 hours. What is the usual oral breakthrough dose?', '["60 mg", "2.5 mg", "10 mg", "30 mg"]'::jsonb, 2, '✔ 10 mg: Breakthrough dose ≈ one-sixth of the 24-hour dose = 60 ÷ 6 = 10 mg.

Why the other options are wrong:
✘ 60 mg: That is the whole daily dose.
✘ 30 mg: Half the daily dose is far too much.
✘ 2.5 mg: Divides by hours, not 6.'),
('Oncology · Pharmacology & Calculations', 'A patient takes a total of 40 mg of oral morphine in 24 hours. What is the usual oral breakthrough dose?', '["20 mg", "6.67 mg", "40 mg", "1.67 mg"]'::jsonb, 1, '✔ 6.67 mg: Breakthrough dose ≈ one-sixth of the 24-hour dose = 40 ÷ 6 = 6.67 mg.

Why the other options are wrong:
✘ 40 mg: That is the whole daily dose.
✘ 20 mg: Half the daily dose is far too much.
✘ 1.67 mg: Divides by hours, not 6.'),
('Oncology · Pharmacology & Calculations', 'A patient on 200 mg oral morphine per 24 hours can no longer swallow. What is the approximate subcutaneous morphine dose over 24 hours?', '["200 mg", "400 mg", "100 mg", "33.33 mg"]'::jsonb, 2, '✔ 100 mg: SC morphine is about twice as potent as oral, so divide by 2: 200 ÷ 2 = 100 mg over 24 hours (by syringe driver).

Why the other options are wrong:
✘ 200 mg: Ignores the conversion.
✘ 400 mg: Doubles instead of halving.
✘ 33.33 mg: That is a breakthrough dose.'),
('Oncology · Pharmacology & Calculations', 'A patient on 40 mg oral morphine per 24 hours can no longer swallow. What is the approximate subcutaneous morphine dose over 24 hours?', '["20 mg", "6.67 mg", "40 mg", "80 mg"]'::jsonb, 0, '✔ 20 mg: SC morphine is about twice as potent as oral, so divide by 2: 40 ÷ 2 = 20 mg over 24 hours (by syringe driver).

Why the other options are wrong:
✘ 40 mg: Ignores the conversion.
✘ 80 mg: Doubles instead of halving.
✘ 6.67 mg: That is a breakthrough dose.'),
('Oncology · Pharmacology & Calculations', 'A patient on 20 mg oral morphine per 24 hours can no longer swallow. What is the approximate subcutaneous morphine dose over 24 hours?', '["10 mg", "20 mg", "40 mg", "3.33 mg"]'::jsonb, 0, '✔ 10 mg: SC morphine is about twice as potent as oral, so divide by 2: 20 ÷ 2 = 10 mg over 24 hours (by syringe driver).

Why the other options are wrong:
✘ 20 mg: Ignores the conversion.
✘ 40 mg: Doubles instead of halving.
✘ 3.33 mg: That is a breakthrough dose.'),
('Oncology · Pharmacology & Calculations', 'A patient on 100 mg oral morphine per 24 hours can no longer swallow. What is the approximate subcutaneous morphine dose over 24 hours?', '["50 mg", "200 mg", "100 mg", "16.67 mg"]'::jsonb, 0, '✔ 50 mg: SC morphine is about twice as potent as oral, so divide by 2: 100 ÷ 2 = 50 mg over 24 hours (by syringe driver).

Why the other options are wrong:
✘ 100 mg: Ignores the conversion.
✘ 200 mg: Doubles instead of halving.
✘ 16.67 mg: That is a breakthrough dose.'),
('Oncology · Pharmacology & Calculations', 'A patient on 30 mg oral morphine per 24 hours can no longer swallow. What is the approximate subcutaneous morphine dose over 24 hours?', '["5 mg", "30 mg", "15 mg", "60 mg"]'::jsonb, 2, '✔ 15 mg: SC morphine is about twice as potent as oral, so divide by 2: 30 ÷ 2 = 15 mg over 24 hours (by syringe driver).

Why the other options are wrong:
✘ 30 mg: Ignores the conversion.
✘ 60 mg: Doubles instead of halving.
✘ 5 mg: That is a breakthrough dose.'),
('Oncology · Pharmacology & Calculations', 'A patient on 60 mg oral morphine per 24 hours can no longer swallow. What is the approximate subcutaneous morphine dose over 24 hours?', '["60 mg", "120 mg", "30 mg", "10 mg"]'::jsonb, 2, '✔ 30 mg: SC morphine is about twice as potent as oral, so divide by 2: 60 ÷ 2 = 30 mg over 24 hours (by syringe driver).

Why the other options are wrong:
✘ 60 mg: Ignores the conversion.
✘ 120 mg: Doubles instead of halving.
✘ 10 mg: That is a breakthrough dose.'),
('Oncology · Pharmacology & Calculations', 'A patient on 90 mg oral morphine per 24 hours can no longer swallow. What is the approximate subcutaneous morphine dose over 24 hours?', '["90 mg", "15 mg", "45 mg", "180 mg"]'::jsonb, 2, '✔ 45 mg: SC morphine is about twice as potent as oral, so divide by 2: 90 ÷ 2 = 45 mg over 24 hours (by syringe driver).

Why the other options are wrong:
✘ 90 mg: Ignores the conversion.
✘ 180 mg: Doubles instead of halving.
✘ 15 mg: That is a breakthrough dose.'),
('Oncology · Pharmacology & Calculations', 'A patient on 50 mg oral morphine per 24 hours can no longer swallow. What is the approximate subcutaneous morphine dose over 24 hours?', '["50 mg", "8.33 mg", "100 mg", "25 mg"]'::jsonb, 3, '✔ 25 mg: SC morphine is about twice as potent as oral, so divide by 2: 50 ÷ 2 = 25 mg over 24 hours (by syringe driver).

Why the other options are wrong:
✘ 50 mg: Ignores the conversion.
✘ 100 mg: Doubles instead of halving.
✘ 8.33 mg: That is a breakthrough dose.'),
('Oncology · Pharmacology & Calculations', 'A patient on 80 mg oral morphine per 24 hours can no longer swallow. What is the approximate subcutaneous morphine dose over 24 hours?', '["160 mg", "13.33 mg", "80 mg", "40 mg"]'::jsonb, 3, '✔ 40 mg: SC morphine is about twice as potent as oral, so divide by 2: 80 ÷ 2 = 40 mg over 24 hours (by syringe driver).

Why the other options are wrong:
✘ 80 mg: Ignores the conversion.
✘ 160 mg: Doubles instead of halving.
✘ 13.33 mg: That is a breakthrough dose.'),
('Oncology · Pharmacology & Calculations', 'A patient on 160 mg oral morphine per 24 hours can no longer swallow. What is the approximate subcutaneous morphine dose over 24 hours?', '["26.67 mg", "80 mg", "160 mg", "320 mg"]'::jsonb, 1, '✔ 80 mg: SC morphine is about twice as potent as oral, so divide by 2: 160 ÷ 2 = 80 mg over 24 hours (by syringe driver).

Why the other options are wrong:
✘ 160 mg: Ignores the conversion.
✘ 320 mg: Doubles instead of halving.
✘ 26.67 mg: That is a breakthrough dose.'),
('Oncology · Pharmacology & Calculations', 'A patient takes codeine 30 mg four times a day. What is the approximate equivalent daily dose of oral morphine?', '["3 mg", "60 mg", "12 mg", "120 mg"]'::jsonb, 2, '✔ 12 mg: Total codeine = 30 × 4 = 120 mg. Codeine is about one-tenth as potent as morphine: 120 ÷ 10 = 12 mg oral morphine per day.

Why the other options are wrong:
✘ 120 mg: Ignores the conversion.
✘ 3 mg: Converts only one dose.
✘ 60 mg: Uses the SC conversion wrongly.'),
('Oncology · Pharmacology & Calculations', 'A patient takes codeine 30 mg three times a day. What is the approximate equivalent daily dose of oral morphine?', '["9 mg", "3 mg", "45 mg", "90 mg"]'::jsonb, 0, '✔ 9 mg: Total codeine = 30 × 3 = 90 mg. Codeine is about one-tenth as potent as morphine: 90 ÷ 10 = 9 mg oral morphine per day.

Why the other options are wrong:
✘ 90 mg: Ignores the conversion.
✘ 3 mg: Converts only one dose.
✘ 45 mg: Uses the SC conversion wrongly.'),
('Oncology · Pharmacology & Calculations', 'A patient takes codeine 60 mg three times a day. What is the approximate equivalent daily dose of oral morphine?', '["6 mg", "90 mg", "18 mg", "180 mg"]'::jsonb, 2, '✔ 18 mg: Total codeine = 60 × 3 = 180 mg. Codeine is about one-tenth as potent as morphine: 180 ÷ 10 = 18 mg oral morphine per day.

Why the other options are wrong:
✘ 180 mg: Ignores the conversion.
✘ 6 mg: Converts only one dose.
✘ 90 mg: Uses the SC conversion wrongly.'),
('Oncology · Pharmacology & Calculations', 'A patient takes codeine 60 mg four times a day. What is the approximate equivalent daily dose of oral morphine?', '["24 mg", "120 mg", "240 mg", "6 mg"]'::jsonb, 0, '✔ 24 mg: Total codeine = 60 × 4 = 240 mg. Codeine is about one-tenth as potent as morphine: 240 ÷ 10 = 24 mg oral morphine per day.

Why the other options are wrong:
✘ 240 mg: Ignores the conversion.
✘ 6 mg: Converts only one dose.
✘ 120 mg: Uses the SC conversion wrongly.'),
('Oncology · Pharmacology & Calculations', 'WCC is 1.5 × 10⁹/L with 70% neutrophils. What is the absolute neutrophil count (ANC)?', '["1.05 × 10⁹/L", "105.0 × 10⁹/L", "2.20 × 10⁹/L", "1.50 × 10⁹/L"]'::jsonb, 0, '✔ 1.05 × 10⁹/L: ANC = WCC × (% neutrophils + % bands) = 1.5 × 0.70 = 1.05 × 10⁹/L — mild neutropenia (1.0–1.5).

Why the other options are wrong:
✘ 2.20 × 10⁹/L: Adds instead of multiplying.
✘ 105.0 × 10⁹/L: Forgets to convert the percentage.
✘ 1.50 × 10⁹/L: That is the total white count.'),
('Oncology · Pharmacology & Calculations', 'WCC is 2.4 × 10⁹/L with 70% neutrophils. What is the absolute neutrophil count (ANC)?', '["168.0 × 10⁹/L", "2.40 × 10⁹/L", "1.68 × 10⁹/L", "3.10 × 10⁹/L"]'::jsonb, 2, '✔ 1.68 × 10⁹/L: ANC = WCC × (% neutrophils + % bands) = 2.4 × 0.70 = 1.68 × 10⁹/L — not neutropenic by the usual threshold of 1.5.

Why the other options are wrong:
✘ 3.10 × 10⁹/L: Adds instead of multiplying.
✘ 168.0 × 10⁹/L: Forgets to convert the percentage.
✘ 2.40 × 10⁹/L: That is the total white count.'),
('Oncology · Pharmacology & Calculations', 'WCC is 2.0 × 10⁹/L with 70% neutrophils and 5% band forms. What is the absolute neutrophil count (ANC)?', '["2.00 × 10⁹/L", "150.0 × 10⁹/L", "1.50 × 10⁹/L", "2.75 × 10⁹/L"]'::jsonb, 2, '✔ 1.50 × 10⁹/L: ANC = WCC × (% neutrophils + % bands) = 2.0 × 0.75 = 1.50 × 10⁹/L — not neutropenic by the usual threshold of 1.5.

Why the other options are wrong:
✘ 2.75 × 10⁹/L: Adds instead of multiplying.
✘ 150.0 × 10⁹/L: Forgets to convert the percentage.
✘ 2.00 × 10⁹/L: That is the total white count.'),
('Oncology · Pharmacology & Calculations', 'WCC is 3.5 × 10⁹/L with 70% neutrophils and 5% band forms. What is the absolute neutrophil count (ANC)?', '["3.50 × 10⁹/L", "4.25 × 10⁹/L", "262.5 × 10⁹/L", "2.62 × 10⁹/L"]'::jsonb, 3, '✔ 2.62 × 10⁹/L: ANC = WCC × (% neutrophils + % bands) = 3.5 × 0.75 = 2.62 × 10⁹/L — not neutropenic by the usual threshold of 1.5.

Why the other options are wrong:
✘ 4.25 × 10⁹/L: Adds instead of multiplying.
✘ 262.5 × 10⁹/L: Forgets to convert the percentage.
✘ 3.50 × 10⁹/L: That is the total white count.'),
('Oncology · Pharmacology & Calculations', 'WCC is 2.5 × 10⁹/L with 50% neutrophils and 5% band forms. What is the absolute neutrophil count (ANC)?', '["2.50 × 10⁹/L", "1.38 × 10⁹/L", "3.05 × 10⁹/L", "137.5 × 10⁹/L"]'::jsonb, 1, '✔ 1.38 × 10⁹/L: ANC = WCC × (% neutrophils + % bands) = 2.5 × 0.55 = 1.38 × 10⁹/L — mild neutropenia (1.0–1.5).

Why the other options are wrong:
✘ 3.05 × 10⁹/L: Adds instead of multiplying.
✘ 137.5 × 10⁹/L: Forgets to convert the percentage.
✘ 2.50 × 10⁹/L: That is the total white count.'),
('Oncology · Pharmacology & Calculations', 'WCC is 1.2 × 10⁹/L with 30% neutrophils and 5% band forms. What is the absolute neutrophil count (ANC)?', '["1.55 × 10⁹/L", "0.42 × 10⁹/L", "1.20 × 10⁹/L", "42.0 × 10⁹/L"]'::jsonb, 1, '✔ 0.42 × 10⁹/L: ANC = WCC × (% neutrophils + % bands) = 1.2 × 0.35 = 0.42 × 10⁹/L — severe neutropenia (below 0.5).

Why the other options are wrong:
✘ 1.55 × 10⁹/L: Adds instead of multiplying.
✘ 42.0 × 10⁹/L: Forgets to convert the percentage.
✘ 1.20 × 10⁹/L: That is the total white count.'),
('Oncology · Pharmacology & Calculations', 'WCC is 1.2 × 10⁹/L with 25% neutrophils. What is the absolute neutrophil count (ANC)?', '["0.30 × 10⁹/L", "30.0 × 10⁹/L", "1.45 × 10⁹/L", "1.20 × 10⁹/L"]'::jsonb, 0, '✔ 0.30 × 10⁹/L: ANC = WCC × (% neutrophils + % bands) = 1.2 × 0.25 = 0.30 × 10⁹/L — severe neutropenia (below 0.5).

Why the other options are wrong:
✘ 1.45 × 10⁹/L: Adds instead of multiplying.
✘ 30.0 × 10⁹/L: Forgets to convert the percentage.
✘ 1.20 × 10⁹/L: That is the total white count.'),
('Oncology · Pharmacology & Calculations', 'WCC is 5.0 × 10⁹/L with 30% neutrophils. What is the absolute neutrophil count (ANC)?', '["5.30 × 10⁹/L", "1.50 × 10⁹/L", "5.00 × 10⁹/L", "150.0 × 10⁹/L"]'::jsonb, 1, '✔ 1.50 × 10⁹/L: ANC = WCC × (% neutrophils + % bands) = 5.0 × 0.30 = 1.50 × 10⁹/L — not neutropenic by the usual threshold of 1.5.

Why the other options are wrong:
✘ 5.30 × 10⁹/L: Adds instead of multiplying.
✘ 150.0 × 10⁹/L: Forgets to convert the percentage.
✘ 5.00 × 10⁹/L: That is the total white count.'),
('Oncology · Pharmacology & Calculations', 'WCC is 2.5 × 10⁹/L with 20% neutrophils. What is the absolute neutrophil count (ANC)?', '["2.50 × 10⁹/L", "50.0 × 10⁹/L", "2.70 × 10⁹/L", "0.50 × 10⁹/L"]'::jsonb, 3, '✔ 0.50 × 10⁹/L: ANC = WCC × (% neutrophils + % bands) = 2.5 × 0.20 = 0.50 × 10⁹/L — moderate neutropenia (0.5–1.0).

Why the other options are wrong:
✘ 2.70 × 10⁹/L: Adds instead of multiplying.
✘ 50.0 × 10⁹/L: Forgets to convert the percentage.
✘ 2.50 × 10⁹/L: That is the total white count.'),
('Oncology · Pharmacology & Calculations', 'WCC is 4.0 × 10⁹/L with 20% neutrophils and 10% band forms. What is the absolute neutrophil count (ANC)?', '["4.30 × 10⁹/L", "4.00 × 10⁹/L", "120.0 × 10⁹/L", "1.20 × 10⁹/L"]'::jsonb, 3, '✔ 1.20 × 10⁹/L: ANC = WCC × (% neutrophils + % bands) = 4.0 × 0.30 = 1.20 × 10⁹/L — mild neutropenia (1.0–1.5).

Why the other options are wrong:
✘ 4.30 × 10⁹/L: Adds instead of multiplying.
✘ 120.0 × 10⁹/L: Forgets to convert the percentage.
✘ 4.00 × 10⁹/L: That is the total white count.'),
('Oncology · Pharmacology & Calculations', 'WCC is 4.0 × 10⁹/L with 60% neutrophils. What is the absolute neutrophil count (ANC)?', '["4.00 × 10⁹/L", "2.40 × 10⁹/L", "240.0 × 10⁹/L", "4.60 × 10⁹/L"]'::jsonb, 1, '✔ 2.40 × 10⁹/L: ANC = WCC × (% neutrophils + % bands) = 4.0 × 0.60 = 2.40 × 10⁹/L — not neutropenic by the usual threshold of 1.5.

Why the other options are wrong:
✘ 4.60 × 10⁹/L: Adds instead of multiplying.
✘ 240.0 × 10⁹/L: Forgets to convert the percentage.
✘ 4.00 × 10⁹/L: That is the total white count.'),
('Oncology · Pharmacology & Calculations', 'WCC is 2.0 × 10⁹/L with 40% neutrophils. What is the absolute neutrophil count (ANC)?', '["2.40 × 10⁹/L", "0.80 × 10⁹/L", "2.00 × 10⁹/L", "80.0 × 10⁹/L"]'::jsonb, 1, '✔ 0.80 × 10⁹/L: ANC = WCC × (% neutrophils + % bands) = 2.0 × 0.40 = 0.80 × 10⁹/L — moderate neutropenia (0.5–1.0).

Why the other options are wrong:
✘ 2.40 × 10⁹/L: Adds instead of multiplying.
✘ 80.0 × 10⁹/L: Forgets to convert the percentage.
✘ 2.00 × 10⁹/L: That is the total white count.'),
('Oncology · Pharmacology & Calculations', 'WCC is 3.5 × 10⁹/L with 40% neutrophils. What is the absolute neutrophil count (ANC)?', '["1.40 × 10⁹/L", "3.90 × 10⁹/L", "140.0 × 10⁹/L", "3.50 × 10⁹/L"]'::jsonb, 0, '✔ 1.40 × 10⁹/L: ANC = WCC × (% neutrophils + % bands) = 3.5 × 0.40 = 1.40 × 10⁹/L — mild neutropenia (1.0–1.5).

Why the other options are wrong:
✘ 3.90 × 10⁹/L: Adds instead of multiplying.
✘ 140.0 × 10⁹/L: Forgets to convert the percentage.
✘ 3.50 × 10⁹/L: That is the total white count.'),
('Oncology · Pharmacology & Calculations', 'WCC is 2.4 × 10⁹/L with 40% neutrophils and 5% band forms. What is the absolute neutrophil count (ANC)?', '["1.08 × 10⁹/L", "2.40 × 10⁹/L", "108.0 × 10⁹/L", "2.85 × 10⁹/L"]'::jsonb, 0, '✔ 1.08 × 10⁹/L: ANC = WCC × (% neutrophils + % bands) = 2.4 × 0.45 = 1.08 × 10⁹/L — mild neutropenia (1.0–1.5).

Why the other options are wrong:
✘ 2.85 × 10⁹/L: Adds instead of multiplying.
✘ 108.0 × 10⁹/L: Forgets to convert the percentage.
✘ 2.40 × 10⁹/L: That is the total white count.'),
('Oncology · Pharmacology & Calculations', 'WCC is 5.0 × 10⁹/L with 25% neutrophils and 10% band forms. What is the absolute neutrophil count (ANC)?', '["1.75 × 10⁹/L", "5.35 × 10⁹/L", "175.0 × 10⁹/L", "5.00 × 10⁹/L"]'::jsonb, 0, '✔ 1.75 × 10⁹/L: ANC = WCC × (% neutrophils + % bands) = 5.0 × 0.35 = 1.75 × 10⁹/L — not neutropenic by the usual threshold of 1.5.

Why the other options are wrong:
✘ 5.35 × 10⁹/L: Adds instead of multiplying.
✘ 175.0 × 10⁹/L: Forgets to convert the percentage.
✘ 5.00 × 10⁹/L: That is the total white count.'),
('Oncology · Pharmacology & Calculations', 'A drug is supplied as 5 mg/ml. The dose is 25 mg. What volume should be drawn up?', '["50 ml", "125 ml", "25 ml", "5 ml"]'::jsonb, 3, '✔ 5 ml: Volume = dose ÷ concentration = 25 ÷ 5 = 5 ml.

Why the other options are wrong:
✘ 125 ml: Multiplies instead of dividing.
✘ 25 ml: Confuses mg with ml.
✘ 50 ml: A tenfold error.'),
('Oncology · Pharmacology & Calculations', 'A drug is supplied as 2 mg/ml. The dose is 5 mg. What volume should be drawn up?', '["2.5 ml", "10 ml", "5 ml", "25 ml"]'::jsonb, 0, '✔ 2.5 ml: Volume = dose ÷ concentration = 5 ÷ 2 = 2.5 ml.

Why the other options are wrong:
✘ 10 ml: Multiplies instead of dividing.
✘ 5 ml: Confuses mg with ml.
✘ 25 ml: A tenfold error.'),
('Oncology · Pharmacology & Calculations', 'A drug is supplied as 10 mg/ml. The dose is 200 mg. What volume should be drawn up?', '["0.05 ml", "2000 ml", "200 ml", "20 ml"]'::jsonb, 3, '✔ 20 ml: Volume = dose ÷ concentration = 200 ÷ 10 = 20 ml.

Why the other options are wrong:
✘ 2000 ml: Multiplies instead of dividing.
✘ 200 ml: Confuses mg with ml.
✘ 0.05 ml: Divides the wrong way.'),
('Oncology · Pharmacology & Calculations', 'A drug is supplied as 10 mg/ml. The dose is 150 mg. What volume should be drawn up?', '["150 ml", "1500 ml", "15 ml", "0.07 ml"]'::jsonb, 2, '✔ 15 ml: Volume = dose ÷ concentration = 150 ÷ 10 = 15 ml.

Why the other options are wrong:
✘ 1500 ml: Multiplies instead of dividing.
✘ 150 ml: Confuses mg with ml.
✘ 0.07 ml: Divides the wrong way.'),
('Oncology · Pharmacology & Calculations', 'A drug is supplied as 20 mg/ml. The dose is 60 mg. What volume should be drawn up?', '["60 ml", "30 ml", "1200 ml", "3 ml"]'::jsonb, 3, '✔ 3 ml: Volume = dose ÷ concentration = 60 ÷ 20 = 3 ml.

Why the other options are wrong:
✘ 1200 ml: Multiplies instead of dividing.
✘ 60 ml: Confuses mg with ml.
✘ 30 ml: A tenfold error.'),
('Oncology · Pharmacology & Calculations', 'A drug is supplied as 50 mg/ml. The dose is 500 mg. What volume should be drawn up?', '["500 ml", "100 ml", "10 ml", "25000 ml"]'::jsonb, 2, '✔ 10 ml: Volume = dose ÷ concentration = 500 ÷ 50 = 10 ml.

Why the other options are wrong:
✘ 25000 ml: Multiplies instead of dividing.
✘ 500 ml: Confuses mg with ml.
✘ 100 ml: A tenfold error.'),
('Oncology · Pharmacology & Calculations', 'A drug is supplied as 20 mg/ml. The dose is 240 mg. What volume should be drawn up?', '["4800 ml", "240 ml", "12 ml", "120 ml"]'::jsonb, 2, '✔ 12 ml: Volume = dose ÷ concentration = 240 ÷ 20 = 12 ml.

Why the other options are wrong:
✘ 4800 ml: Multiplies instead of dividing.
✘ 240 ml: Confuses mg with ml.
✘ 120 ml: A tenfold error.'),
('Oncology · Pharmacology & Calculations', 'A drug is supplied as 5 mg/ml. The dose is 15 mg. What volume should be drawn up?', '["30 ml", "75 ml", "15 ml", "3 ml"]'::jsonb, 3, '✔ 3 ml: Volume = dose ÷ concentration = 15 ÷ 5 = 3 ml.

Why the other options are wrong:
✘ 75 ml: Multiplies instead of dividing.
✘ 15 ml: Confuses mg with ml.
✘ 30 ml: A tenfold error.'),
('Oncology · Pharmacology & Calculations', 'A drug is supplied as 10 mg/ml. The dose is 20 mg. What volume should be drawn up?', '["2 ml", "200 ml", "20 ml", "0.5 ml"]'::jsonb, 0, '✔ 2 ml: Volume = dose ÷ concentration = 20 ÷ 10 = 2 ml.

Why the other options are wrong:
✘ 200 ml: Multiplies instead of dividing.
✘ 20 ml: Confuses mg with ml.
✘ 0.5 ml: Divides the wrong way.'),
('Oncology · Pharmacology & Calculations', 'A drug is supplied as 20 mg/ml. The dose is 200 mg. What volume should be drawn up?', '["10 ml", "4000 ml", "100 ml", "200 ml"]'::jsonb, 0, '✔ 10 ml: Volume = dose ÷ concentration = 200 ÷ 20 = 10 ml.

Why the other options are wrong:
✘ 4000 ml: Multiplies instead of dividing.
✘ 200 ml: Confuses mg with ml.
✘ 100 ml: A tenfold error.'),
('Oncology · Pharmacology & Calculations', 'A drug is supplied as 5 mg/ml. The dose is 30 mg. What volume should be drawn up?', '["6 ml", "60 ml", "30 ml", "150 ml"]'::jsonb, 0, '✔ 6 ml: Volume = dose ÷ concentration = 30 ÷ 5 = 6 ml.

Why the other options are wrong:
✘ 150 ml: Multiplies instead of dividing.
✘ 30 ml: Confuses mg with ml.
✘ 60 ml: A tenfold error.'),
('Oncology · Pharmacology & Calculations', 'A drug is supplied as 20 mg/ml. The dose is 160 mg. What volume should be drawn up?', '["160 ml", "80 ml", "3200 ml", "8 ml"]'::jsonb, 3, '✔ 8 ml: Volume = dose ÷ concentration = 160 ÷ 20 = 8 ml.

Why the other options are wrong:
✘ 3200 ml: Multiplies instead of dividing.
✘ 160 ml: Confuses mg with ml.
✘ 80 ml: A tenfold error.'),
('Oncology · Pharmacology & Calculations', 'A drug is supplied as 5 mg/ml. The dose is 100 mg. What volume should be drawn up?', '["200 ml", "100 ml", "20 ml", "500 ml"]'::jsonb, 2, '✔ 20 ml: Volume = dose ÷ concentration = 100 ÷ 5 = 20 ml.

Why the other options are wrong:
✘ 500 ml: Multiplies instead of dividing.
✘ 100 ml: Confuses mg with ml.
✘ 200 ml: A tenfold error.'),
('Oncology · Pharmacology & Calculations', 'A drug is supplied as 2 mg/ml. The dose is 6 mg. What volume should be drawn up?', '["30 ml", "6 ml", "12 ml", "3 ml"]'::jsonb, 3, '✔ 3 ml: Volume = dose ÷ concentration = 6 ÷ 2 = 3 ml.

Why the other options are wrong:
✘ 12 ml: Multiplies instead of dividing.
✘ 6 ml: Confuses mg with ml.
✘ 30 ml: A tenfold error.'),
('Oncology · Pharmacology & Calculations', 'A drug is supplied as 10 mg/ml. The dose is 40 mg. What volume should be drawn up?', '["40 ml", "0.25 ml", "4 ml", "400 ml"]'::jsonb, 2, '✔ 4 ml: Volume = dose ÷ concentration = 40 ÷ 10 = 4 ml.

Why the other options are wrong:
✘ 400 ml: Multiplies instead of dividing.
✘ 40 ml: Confuses mg with ml.
✘ 0.25 ml: Divides the wrong way.'),
('Oncology · Pharmacology & Calculations', 'Using the Mosteller formula, what is the BSA of a patient 175 cm tall weighing 50 kg?', '["1.56 m²", "2.25 m²", "2.43 m²", "4.93 m²"]'::jsonb, 0, '✔ 1.56 m²: BSA = √(height × weight ÷ 3600) = √(175 × 50 ÷ 3600) = √2.43 = 1.56 m².

Why the other options are wrong:
✘ 2.43 m²: Forgets the square root.
✘ 4.93 m²: Divides by 360 instead of 3600.
✘ 2.25 m²: Not the formula.'),
('Oncology · Pharmacology & Calculations', 'Using the Mosteller formula, what is the BSA of a patient 150 cm tall weighing 80 kg?', '["1.83 m²", "2.30 m²", "3.33 m²", "5.77 m²"]'::jsonb, 0, '✔ 1.83 m²: BSA = √(height × weight ÷ 3600) = √(150 × 80 ÷ 3600) = √3.33 = 1.83 m².

Why the other options are wrong:
✘ 3.33 m²: Forgets the square root.
✘ 5.77 m²: Divides by 360 instead of 3600.
✘ 2.30 m²: Not the formula.'),
('Oncology · Pharmacology & Calculations', 'Using the Mosteller formula, what is the BSA of a patient 180 cm tall weighing 50 kg?', '["2.50 m²", "1.58 m²", "5.00 m²", "2.30 m²"]'::jsonb, 1, '✔ 1.58 m²: BSA = √(height × weight ÷ 3600) = √(180 × 50 ÷ 3600) = √2.50 = 1.58 m².

Why the other options are wrong:
✘ 2.50 m²: Forgets the square root.
✘ 5.00 m²: Divides by 360 instead of 3600.
✘ 2.30 m²: Not the formula.'),
('Oncology · Pharmacology & Calculations', 'Using the Mosteller formula, what is the BSA of a patient 150 cm tall weighing 100 kg?', '["2.50 m²", "6.45 m²", "4.17 m²", "2.04 m²"]'::jsonb, 3, '✔ 2.04 m²: BSA = √(height × weight ÷ 3600) = √(150 × 100 ÷ 3600) = √4.17 = 2.04 m².

Why the other options are wrong:
✘ 4.17 m²: Forgets the square root.
✘ 6.45 m²: Divides by 360 instead of 3600.
✘ 2.50 m²: Not the formula.'),
('Oncology · Pharmacology & Calculations', 'Using the Mosteller formula, what is the BSA of a patient 160 cm tall weighing 80 kg?', '["3.56 m²", "5.96 m²", "1.89 m²", "2.40 m²"]'::jsonb, 2, '✔ 1.89 m²: BSA = √(height × weight ÷ 3600) = √(160 × 80 ÷ 3600) = √3.56 = 1.89 m².

Why the other options are wrong:
✘ 3.56 m²: Forgets the square root.
✘ 5.96 m²: Divides by 360 instead of 3600.
✘ 2.40 m²: Not the formula.'),
('Oncology · Pharmacology & Calculations', 'Using the Mosteller formula, what is the BSA of a patient 170 cm tall weighing 75 kg?', '["1.88 m²", "3.54 m²", "2.45 m²", "5.95 m²"]'::jsonb, 0, '✔ 1.88 m²: BSA = √(height × weight ÷ 3600) = √(170 × 75 ÷ 3600) = √3.54 = 1.88 m².

Why the other options are wrong:
✘ 3.54 m²: Forgets the square root.
✘ 5.95 m²: Divides by 360 instead of 3600.
✘ 2.45 m²: Not the formula.'),
('Oncology · Pharmacology & Calculations', 'Using the Mosteller formula, what is the BSA of a patient 180 cm tall weighing 60 kg?', '["5.48 m²", "1.73 m²", "3.00 m²", "2.40 m²"]'::jsonb, 1, '✔ 1.73 m²: BSA = √(height × weight ÷ 3600) = √(180 × 60 ÷ 3600) = √3.00 = 1.73 m².

Why the other options are wrong:
✘ 3.00 m²: Forgets the square root.
✘ 5.48 m²: Divides by 360 instead of 3600.
✘ 2.40 m²: Not the formula.'),
('Oncology · Pharmacology & Calculations', 'Using the Mosteller formula, what is the BSA of a patient 165 cm tall weighing 55 kg?', '["1.59 m²", "5.02 m²", "2.52 m²", "2.20 m²"]'::jsonb, 0, '✔ 1.59 m²: BSA = √(height × weight ÷ 3600) = √(165 × 55 ÷ 3600) = √2.52 = 1.59 m².

Why the other options are wrong:
✘ 2.52 m²: Forgets the square root.
✘ 5.02 m²: Divides by 360 instead of 3600.
✘ 2.20 m²: Not the formula.'),
('Oncology · Pharmacology & Calculations', 'Using the Mosteller formula, what is the BSA of a patient 180 cm tall weighing 75 kg?', '["6.12 m²", "3.75 m²", "2.55 m²", "1.94 m²"]'::jsonb, 3, '✔ 1.94 m²: BSA = √(height × weight ÷ 3600) = √(180 × 75 ÷ 3600) = √3.75 = 1.94 m².

Why the other options are wrong:
✘ 3.75 m²: Forgets the square root.
✘ 6.12 m²: Divides by 360 instead of 3600.
✘ 2.55 m²: Not the formula.'),
('Oncology · Pharmacology & Calculations', 'Using the Mosteller formula, what is the BSA of a patient 185 cm tall weighing 90 kg?', '["2.75 m²", "4.62 m²", "6.80 m²", "2.15 m²"]'::jsonb, 3, '✔ 2.15 m²: BSA = √(height × weight ÷ 3600) = √(185 × 90 ÷ 3600) = √4.62 = 2.15 m².

Why the other options are wrong:
✘ 4.62 m²: Forgets the square root.
✘ 6.80 m²: Divides by 360 instead of 3600.
✘ 2.75 m²: Not the formula.'),
('Oncology · Pharmacology & Calculations', 'Using the Mosteller formula, what is the BSA of a patient 155 cm tall weighing 45 kg?', '["1.39 m²", "1.94 m²", "2.00 m²", "4.40 m²"]'::jsonb, 0, '✔ 1.39 m²: BSA = √(height × weight ÷ 3600) = √(155 × 45 ÷ 3600) = √1.94 = 1.39 m².

Why the other options are wrong:
✘ 1.94 m²: Forgets the square root.
✘ 4.40 m²: Divides by 360 instead of 3600.
✘ 2.00 m²: Not the formula.'),
('Oncology · Pharmacology & Calculations', 'Using the Mosteller formula, what is the BSA of a patient 160 cm tall weighing 70 kg?', '["2.30 m²", "3.11 m²", "5.58 m²", "1.76 m²"]'::jsonb, 3, '✔ 1.76 m²: BSA = √(height × weight ÷ 3600) = √(160 × 70 ÷ 3600) = √3.11 = 1.76 m².

Why the other options are wrong:
✘ 3.11 m²: Forgets the square root.
✘ 5.58 m²: Divides by 360 instead of 3600.
✘ 2.30 m²: Not the formula.'),
('Oncology · Pharmacology & Calculations', '1000 ml is running at 50 ml/h. How long will the infusion take?', '["40 hours", "0.05 hours", "50 hours", "20 hours"]'::jsonb, 3, '✔ 20 hours: Time = volume ÷ rate = 1000 ÷ 50 = 20 hours.

Why the other options are wrong:
✘ 0.05 hours: Divides the wrong way.
✘ 50 hours: Not the formula.
✘ 40 hours: Double the correct time.'),
('Oncology · Pharmacology & Calculations', '250 ml is running at 125 ml/h. How long will the infusion take?', '["4 hours", "2 hours", "31.25 hours", "0.5 hours"]'::jsonb, 1, '✔ 2 hours: Time = volume ÷ rate = 250 ÷ 125 = 2 hours.

Why the other options are wrong:
✘ 0.5 hours: Divides the wrong way.
✘ 31.25 hours: Not the formula.
✘ 4 hours: Double the correct time.'),
('Oncology · Pharmacology & Calculations', '250 ml is running at 250 ml/h. How long will the infusion take?', '["2 hours", "1 hours", "0.5 hours", "62.5 hours"]'::jsonb, 1, '✔ 1 hours: Time = volume ÷ rate = 250 ÷ 250 = 1 hours.

Why the other options are wrong:
✘ 62.5 hours: Not the formula.
✘ 2 hours: Double the correct time.
✘ 0.5 hours: Half the correct time.'),
('Oncology · Pharmacology & Calculations', '500 ml is running at 50 ml/h. How long will the infusion take?', '["10 hours", "25 hours", "20 hours", "0.1 hours"]'::jsonb, 0, '✔ 10 hours: Time = volume ÷ rate = 500 ÷ 50 = 10 hours.

Why the other options are wrong:
✘ 0.1 hours: Divides the wrong way.
✘ 25 hours: Not the formula.
✘ 20 hours: Double the correct time.'),
('Oncology · Pharmacology & Calculations', '1000 ml is running at 250 ml/h. How long will the infusion take?', '["250 hours", "4 hours", "0.25 hours", "8 hours"]'::jsonb, 1, '✔ 4 hours: Time = volume ÷ rate = 1000 ÷ 250 = 4 hours.

Why the other options are wrong:
✘ 0.25 hours: Divides the wrong way.
✘ 250 hours: Not the formula.
✘ 8 hours: Double the correct time.'),
('Oncology · Pharmacology & Calculations', '500 ml is running at 100 ml/h. How long will the infusion take?', '["0.2 hours", "5 hours", "50 hours", "10 hours"]'::jsonb, 1, '✔ 5 hours: Time = volume ÷ rate = 500 ÷ 100 = 5 hours.

Why the other options are wrong:
✘ 0.2 hours: Divides the wrong way.
✘ 50 hours: Not the formula.
✘ 10 hours: Double the correct time.'),
('Oncology · Pharmacology & Calculations', '500 ml is running at 250 ml/h. How long will the infusion take?', '["4 hours", "125 hours", "2 hours", "0.5 hours"]'::jsonb, 2, '✔ 2 hours: Time = volume ÷ rate = 500 ÷ 250 = 2 hours.

Why the other options are wrong:
✘ 0.5 hours: Divides the wrong way.
✘ 125 hours: Not the formula.
✘ 4 hours: Double the correct time.'),
('Oncology · Pharmacology & Calculations', '500 ml is running at 125 ml/h. How long will the infusion take?', '["8 hours", "4 hours", "62.5 hours", "0.25 hours"]'::jsonb, 1, '✔ 4 hours: Time = volume ÷ rate = 500 ÷ 125 = 4 hours.

Why the other options are wrong:
✘ 0.25 hours: Divides the wrong way.
✘ 62.5 hours: Not the formula.
✘ 8 hours: Double the correct time.');

insert into public.questions (id, topic, source, q, opts, ans_idx, exp, category, category_icon, is_active, is_legacy, programme)
select (select coalesce(max(id), 0) from public.questions) + row_number() over (order by d.n),
       d.category, 'Oncology Nursing Practice Bank 4 (Dec 2026)', d.q, d.opts, d.ans_idx, d.exp, d.category, '', true, false, 'onc'
  from pn_new d
 where not exists (
   select 1 from public.questions y
    where y.programme = 'onc' and y.q = d.q
 );

select count(*) as oncology_questions_batch_4
  from public.questions
 where programme = 'onc' and source = 'Oncology Nursing Practice Bank 4 (Dec 2026)';

commit;
