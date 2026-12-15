-- Oncology Nursing: practice questions batch 2 (breast, gynaecological, urological, GI, blood and childhood cancers, transplant, vascular access, nutrition, psychosocial care, ethics and research, plus scenario questions)
-- (120 questions). Each explanation says why the right answer is right and why each wrong option is wrong.
-- Run in the Supabase SQL editor. Safe to run more than once: a question already in the
-- Oncology bank (same wording) is skipped. Only the Oncology Nursing app sees these.
--   Oncology · Cancer Biology & Epidemiology: 5
--   Oncology · Chemotherapy & Safe Handling: 7
--   Oncology · Common Cancers: 37
--   Oncology · Haematological Cancers & Transplant: 12
--   Oncology · Oncologic Emergencies: 4
--   Oncology · Paediatric Oncology: 10
--   Oncology · Palliative & End-of-Life Care: 6
--   Oncology · Prevention, Screening & Diagnosis: 5
--   Oncology · Psychosocial Care, Ethics & Research: 14
--   Oncology · Radiotherapy, Surgery & Other Treatments: 5
--   Oncology · Side Effects & Symptom Management: 5
--   Oncology · Vascular Access & Nutrition: 10
set lock_timeout = '10s';
begin;
create temporary table pn_new (n serial, category text, q text, opts jsonb, ans_idx int, exp text) on commit drop;
insert into pn_new (category, q, opts, ans_idx, exp) values
('Oncology · Common Cancers', 'Triple assessment of a breast lump consists of', '["Clinical examination, imaging (ultrasound or mammography) and tissue biopsy", "Blood count, chest X-ray and urine test", "Mammography repeated three times", "History, temperature and weight"]'::jsonb, 0, '✔ Clinical examination, imaging (ultrasound or mammography) and tissue biopsy: All three together give the most accurate diagnosis.

Why the other options are wrong:
✘ Blood count, chest X-ray and urine test: Not the triple assessment.
✘ History, temperature and weight: Not diagnostic.
✘ Mammography repeated three times: Imaging alone cannot confirm cancer.'),
('Oncology · Common Cancers', 'A breast cancer that is negative for oestrogen, progesterone and HER2 receptors is called', '["Triple-negative breast cancer", "Hormone-sensitive breast cancer", "HER2-positive breast cancer", "Carcinoma in situ"]'::jsonb, 0, '✔ Triple-negative breast cancer: It is more aggressive, common in young African women and treated mainly with chemotherapy, because hormonal and HER2 drugs do not work.

Why the other options are wrong:
✘ Hormone-sensitive breast cancer: That is ER/PR positive.
✘ HER2-positive breast cancer: That over-expresses HER2.
✘ Carcinoma in situ: Describes invasion, not receptors.'),
('Oncology · Common Cancers', 'The most common site of breast cancer within the breast is the', '["Lower inner quadrant", "Upper outer quadrant", "Lower outer quadrant", "Nipple only"]'::jsonb, 1, '✔ Upper outer quadrant: It contains the most glandular tissue, including the axillary tail.

Why the other options are wrong:
✘ Lower inner quadrant: Less common.
✘ Nipple only: Less common.
✘ Lower outer quadrant: Less common.'),
('Oncology · Common Cancers', 'After a mastectomy, the patient should start arm exercises', '["Only if lymphoedema develops", "Gently from the first day, increasing as advised once drains are removed", "Never, to protect the wound", "Only after 6 months"]'::jsonb, 1, '✔ Gently from the first day, increasing as advised once drains are removed: Early exercise prevents frozen shoulder and helps lymph drainage.

Why the other options are wrong:
✘ Only after 6 months: Causes stiffness.
✘ Never, to protect the wound: Causes stiffness and lymphoedema.
✘ Only if lymphoedema develops: Exercise is preventive.'),
('Oncology · Common Cancers', 'Which drug is preferred for hormone receptor-positive breast cancer in a PREMENOPAUSAL woman?', '["Imatinib", "Trastuzumab", "Tamoxifen", "Letrozole alone"]'::jsonb, 2, '✔ Tamoxifen: Aromatase inhibitors work only after menopause because premenopausal oestrogen comes mainly from the ovaries.

Why the other options are wrong:
✘ Letrozole alone: For postmenopausal women.
✘ Trastuzumab: For HER2-positive tumours.
✘ Imatinib: For CML.'),
('Oncology · Common Cancers', 'Women with a BRCA1 or BRCA2 mutation have a raised risk of', '["Leukaemia only", "Breast and ovarian cancer", "Retinoblastoma", "Liver and bladder cancer only"]'::jsonb, 1, '✔ Breast and ovarian cancer: They may be offered earlier screening and risk-reducing surgery.

Why the other options are wrong:
✘ Liver and bladder cancer only: Not the main risks.
✘ Leukaemia only: Not the main risk.
✘ Retinoblastoma: Linked to the RB gene.'),
('Oncology · Common Cancers', 'Persistent infection with which HPV types causes most cervical cancers?', '["Types 6 and 11", "Types 16 and 18", "Hepatitis B", "HIV-1"]'::jsonb, 1, '✔ Types 16 and 18: The HPV vaccine protects against these and others.

Why the other options are wrong:
✘ Types 6 and 11: Cause genital warts.
✘ Hepatitis B: A different virus.
✘ HIV-1: A different virus, though it increases risk.'),
('Oncology · Common Cancers', 'The usual treatment for locally advanced (stage IIB–IVA) cervical cancer is', '["Chemoradiation with weekly cisplatin followed by brachytherapy", "Radical hysterectomy alone", "Hormone therapy", "Antibiotics"]'::jsonb, 0, '✔ Chemoradiation with weekly cisplatin followed by brachytherapy: Surgery is used for early-stage disease.

Why the other options are wrong:
✘ Radical hysterectomy alone: For early disease.
✘ Antibiotics: Not a cancer treatment.
✘ Hormone therapy: Not effective for cervical cancer.'),
('Oncology · Common Cancers', 'During intracavitary brachytherapy for cervical cancer, the patient should', '["Remain on flat bed rest with a urinary catheter so the applicators do not move", "Have a bath twice a day", "Walk around the ward freely", "Receive unlimited visitors including children"]'::jsonb, 0, '✔ Remain on flat bed rest with a urinary catheter so the applicators do not move: Log roll for pressure care; low-residue diet; no pregnant staff or child visitors.

Why the other options are wrong:
✘ Walk around the ward freely: May displace the source.
✘ Have a bath twice a day: Not possible with applicators.
✘ Receive unlimited visitors including children: Radiation risk.'),
('Oncology · Common Cancers', 'After pelvic radiotherapy, vaginal dilators are advised to', '["Increase fertility", "Treat infection", "Prevent narrowing and adhesions of the vagina", "Stop bleeding"]'::jsonb, 2, '✔ Prevent narrowing and adhesions of the vagina: They allow comfortable examinations and intercourse in future.

Why the other options are wrong:
✘ Treat infection: Not their role.
✘ Stop bleeding: Not their role.
✘ Increase fertility: Not their role.'),
('Oncology · Common Cancers', 'A woman of 55 has bloating, early fullness, ascites and a raised CA-125. The most likely diagnosis is', '["Peptic ulcer", "Ovarian cancer", "Normal menopause", "Cervical cancer"]'::jsonb, 1, '✔ Ovarian cancer: It is often called the "silent killer" because symptoms are vague and appear late.

Why the other options are wrong:
✘ Cervical cancer: Presents with bleeding.
✘ Peptic ulcer: Not with ascites and CA-125.
✘ Normal menopause: Not normal.'),
('Oncology · Common Cancers', 'The tumour marker followed after evacuation of a hydatidiform mole is', '["AFP", "PSA", "CA 15-3", "β-hCG"]'::jsonb, 3, '✔ β-hCG: A rising or plateauing level suggests persistent trophoblastic disease or choriocarcinoma.

Why the other options are wrong:
✘ PSA: For prostate.
✘ AFP: For liver and germ cell tumours.
✘ CA 15-3: For breast.'),
('Oncology · Common Cancers', 'A woman passes grape-like vesicles with heavy bleeding at 12 weeks; the uterus is larger than dates and β-hCG is very high. This is', '["Threatened abortion", "Normal twin pregnancy", "Hydatidiform (molar) pregnancy", "Ectopic pregnancy"]'::jsonb, 2, '✔ Hydatidiform (molar) pregnancy: Treat by suction evacuation and β-hCG follow-up; she should avoid pregnancy during follow-up.

Why the other options are wrong:
✘ Threatened abortion: No vesicles; uterus matches dates.
✘ Ectopic pregnancy: Uterus is small.
✘ Normal twin pregnancy: No vesicles.'),
('Oncology · Common Cancers', 'Choriocarcinoma usually responds very well to', '["No treatment", "Antibiotics", "Chemotherapy such as methotrexate", "Surgery alone in all cases"]'::jsonb, 2, '✔ Chemotherapy such as methotrexate: It is one of the most curable cancers, monitored with β-hCG.

Why the other options are wrong:
✘ Surgery alone in all cases: Chemotherapy is the main treatment.
✘ Antibiotics: Not a cancer treatment.
✘ No treatment: It is fatal if untreated.'),
('Oncology · Common Cancers', 'Painless haematuria in a 60-year-old smoker should be investigated for', '["Bladder cancer", "Cervical cancer", "Malaria", "Normal ageing"]'::jsonb, 0, '✔ Bladder cancer: Investigations include urine cytology, cystoscopy and CT urogram.

Why the other options are wrong:
✘ Normal ageing: Haematuria is never normal.
✘ Malaria: Not a cause.
✘ Cervical cancer: A different organ.'),
('Oncology · Common Cancers', 'In Nigeria, chronic Schistosoma haematobium infection is linked with which type of bladder cancer?', '["Melanoma", "Squamous cell carcinoma", "Lymphoma", "Adenocarcinoma of the prostate"]'::jsonb, 1, '✔ Squamous cell carcinoma: Elsewhere most bladder cancers are urothelial (transitional cell) carcinomas.

Why the other options are wrong:
✘ Adenocarcinoma of the prostate: Different organ.
✘ Melanoma: Different cancer.
✘ Lymphoma: Different cancer.'),
('Oncology · Common Cancers', 'After a cystectomy with ileal conduit, the stoma will drain', '["Urine continuously", "Formed stool", "Bile", "Nothing until the bowel works"]'::jsonb, 0, '✔ Urine continuously: The patient uses a bag with a drainage tap and a night drainage bag, and should drink plenty of fluids.

Why the other options are wrong:
✘ Formed stool: That is a colostomy.
✘ Nothing until the bowel works: A urostomy drains from the start.
✘ Bile: Not correct.'),
('Oncology · Common Cancers', 'The usual first treatment for a suspected testicular cancer is', '["Hormone therapy", "Inguinal orchidectomy", "Antibiotics for 3 months", "Scrotal needle biopsy"]'::jsonb, 1, '✔ Inguinal orchidectomy: Chemotherapy (e.g. BEP) follows for many patients; cure rates are very high.

Why the other options are wrong:
✘ Scrotal needle biopsy: Can spread tumour; avoided.
✘ Antibiotics for 3 months: Delays diagnosis.
✘ Hormone therapy: Not used.'),
('Oncology · Common Cancers', 'Tumour markers used in testicular cancer are', '["CEA only", "AFP, β-hCG and LDH", "PSA and CA-125", "Haemoglobin only"]'::jsonb, 1, '✔ AFP, β-hCG and LDH: They help diagnosis, staging and follow-up.

Why the other options are wrong:
✘ PSA and CA-125: For prostate and ovary.
✘ CEA only: For colorectal cancer.
✘ Haemoglobin only: Not a tumour marker.'),
('Oncology · Common Cancers', 'A common problem after radical prostatectomy is', '["Urinary incontinence and erectile dysfunction", "Hearing loss", "Breast enlargement only", "Hair loss"]'::jsonb, 0, '✔ Urinary incontinence and erectile dysfunction: Teach pelvic floor exercises and offer counselling and treatment options.

Why the other options are wrong:
✘ Hair loss: Not from surgery.
✘ Hearing loss: Not related.
✘ Breast enlargement only: More linked with hormone therapy.'),
('Oncology · Common Cancers', 'Bilateral orchidectomy is used in advanced prostate cancer to', '["Improve fertility", "Remove the main source of testosterone, which fuels prostate cancer growth", "Prevent bladder infection", "Remove the prostate tumour directly"]'::jsonb, 1, '✔ Remove the main source of testosterone, which fuels prostate cancer growth: Drug alternatives are LHRH agonists such as goserelin.

Why the other options are wrong:
✘ Remove the prostate tumour directly: The prostate is not removed.
✘ Prevent bladder infection: Not its purpose.
✘ Improve fertility: It causes infertility.'),
('Oncology · Common Cancers', 'Progressive difficulty swallowing, first solids then liquids, with weight loss suggests', '["Oesophageal cancer", "Peptic ulcer", "Achalasia only, without investigation", "Tonsillitis"]'::jsonb, 0, '✔ Oesophageal cancer: Risks include smoking, alcohol and very hot drinks. Stents can relieve dysphagia in advanced disease.

Why the other options are wrong:
✘ Tonsillitis: Acute and painful.
✘ Peptic ulcer: Does not usually cause progressive dysphagia.
✘ Achalasia only, without investigation: Cancer must be excluded.'),
('Oncology · Common Cancers', 'Sweating, palpitations, faintness and diarrhoea 20 minutes after meals following gastrectomy describe', '["Hypoglycaemia from insulin", "Peptic ulcer", "Early dumping syndrome", "Food allergy"]'::jsonb, 2, '✔ Early dumping syndrome: Advise small, frequent, dry meals, protein rather than sugar, fluids between meals and lying down after eating.

Why the other options are wrong:
✘ Peptic ulcer: Different picture.
✘ Hypoglycaemia from insulin: Not the cause here.
✘ Food allergy: Not the cause.'),
('Oncology · Common Cancers', 'After a total gastrectomy, lifelong injections of which vitamin are needed?', '["Vitamin B12", "Vitamin K", "Vitamin A", "Vitamin C"]'::jsonb, 0, '✔ Vitamin B12: Intrinsic factor from the stomach is needed to absorb B12; without it pernicious anaemia develops.

Why the other options are wrong:
✘ Vitamin C: Absorbed normally.
✘ Vitamin K: Not the main issue.
✘ Vitamin A: Not the main issue.'),
('Oncology · Common Cancers', 'Which stoma produces liquid output and carries the greatest risk of dehydration?', '["Transverse colostomy only", "Ileostomy", "Sigmoid colostomy", "Urostomy"]'::jsonb, 1, '✔ Ileostomy: Patients need extra fluids and salt and a drainable bag.

Why the other options are wrong:
✘ Sigmoid colostomy: Produces formed stool.
✘ Urostomy: Drains urine.
✘ Transverse colostomy only: Output is semi-formed.'),
('Oncology · Common Cancers', 'A new stoma looks dark purple to black. The nurse should', '["Wait for 1 week", "Record it as normal", "Report immediately because it suggests poor blood supply (ischaemia/necrosis)", "Apply a tight bag to support it"]'::jsonb, 2, '✔ Report immediately because it suggests poor blood supply (ischaemia/necrosis): A healthy stoma is pink or red and moist.

Why the other options are wrong:
✘ Record it as normal: It is not normal.
✘ Apply a tight bag to support it: May worsen ischaemia.
✘ Wait for 1 week: Delay can be dangerous.'),
('Oncology · Common Cancers', 'When fitting a stoma bag, the opening should be cut', '["2 cm larger than the stoma", "Without measuring", "Smaller than the stoma", "About 2–3 mm larger than the measured stoma"]'::jsonb, 3, '✔ About 2–3 mm larger than the measured stoma: Too small damages the stoma; too large lets output burn the skin.

Why the other options are wrong:
✘ 2 cm larger than the stoma: Exposes skin to output.
✘ Smaller than the stoma: Constricts it.
✘ Without measuring: Leads to leaks and skin damage.'),
('Oncology · Common Cancers', 'Painless progressive jaundice with itching and a palpable gallbladder (Courvoisier''s sign) suggests', '["Malaria", "Hepatitis A", "Carcinoma of the head of the pancreas", "Gallstones"]'::jsonb, 2, '✔ Carcinoma of the head of the pancreas: Biliary stenting relieves jaundice and itching.

Why the other options are wrong:
✘ Gallstones: Usually a shrunken gallbladder and pain.
✘ Hepatitis A: Usually short and painful.
✘ Malaria: Not typical.'),
('Oncology · Common Cancers', 'Abdominoperineal resection for a low rectal cancer results in', '["A temporary ileostomy only", "No stoma", "A permanent end colostomy", "A urostomy"]'::jsonb, 2, '✔ A permanent end colostomy: The rectum and anus are removed.

Why the other options are wrong:
✘ A temporary ileostomy only: Not correct.
✘ No stoma: A stoma is needed.
✘ A urostomy: That is for urine.'),
('Oncology · Common Cancers', 'A patient with HCC from chronic hepatitis B develops confusion, flapping tremor and drowsiness. The nurse suspects', '["Normal sleepiness", "Hypercalcaemia only", "Hepatic encephalopathy", "Opioid allergy"]'::jsonb, 2, '✔ Hepatic encephalopathy: Treat precipitating causes, give lactulose and avoid sedatives.

Why the other options are wrong:
✘ Hypercalcaemia only: Different picture.
✘ Normal sleepiness: A serious complication.
✘ Opioid allergy: Not the cause.'),
('Oncology · Common Cancers', 'The best way to prevent most hepatocellular carcinoma in Nigeria is', '["Avoiding all fruit", "Taking antibiotics yearly", "Hepatitis B vaccination at birth and safe storage of grains to avoid aflatoxin", "Avoiding exercise"]'::jsonb, 2, '✔ Hepatitis B vaccination at birth and safe storage of grains to avoid aflatoxin: Screening of chronic carriers also helps early detection.

Why the other options are wrong:
✘ Avoiding all fruit: Not related.
✘ Taking antibiotics yearly: Not preventive.
✘ Avoiding exercise: Not related.'),
('Oncology · Common Cancers', 'Head and neck cancer risk is greatly increased by', '["Wearing glasses", "Drinking water", "Tobacco (smoked or chewed) and alcohol together", "Breastfeeding"]'::jsonb, 2, '✔ Tobacco (smoked or chewed) and alcohol together: HPV is linked with oropharyngeal cancer and EBV with nasopharyngeal cancer.

Why the other options are wrong:
✘ Drinking water: Not a risk.
✘ Breastfeeding: Not a risk.
✘ Wearing glasses: Not a risk.'),
('Oncology · Common Cancers', 'After a total laryngectomy, in an emergency the patient must be given oxygen', '["Via nasal cannula", "Via a face mask over the mouth and nose", "Via the neck stoma, because the airway is no longer connected to the mouth and nose", "Never"]'::jsonb, 2, '✔ Via the neck stoma, because the airway is no longer connected to the mouth and nose: These patients are "neck breathers" and should carry an alert card.

Why the other options are wrong:
✘ Via a face mask over the mouth and nose: Gas will not reach the lungs.
✘ Via nasal cannula: Not connected to the lungs.
✘ Never: Oxygen is given through the stoma.'),
('Oncology · Common Cancers', 'A Marjolin ulcer is', '["A squamous cell carcinoma developing in a chronic ulcer or old burn scar", "A type of leukaemia", "A benign mouth ulcer", "A pressure sore"]'::jsonb, 0, '✔ A squamous cell carcinoma developing in a chronic ulcer or old burn scar: Any long-standing ulcer that changes should be biopsied.

Why the other options are wrong:
✘ A benign mouth ulcer: Not correct.
✘ A pressure sore: Can become one only if malignant change occurs.
✘ A type of leukaemia: Not correct.'),
('Oncology · Common Cancers', 'In Africans, melanoma most often occurs on the', '["Face only", "Soles of the feet, palms and nail beds (acral melanoma)", "Scalp only", "Back only"]'::jsonb, 1, '✔ Soles of the feet, palms and nail beds (acral melanoma): Examine these areas; refer any new or changing pigmented lesion.

Why the other options are wrong:
✘ Face only: Less common site in Africans.
✘ Scalp only: Less common.
✘ Back only: Less common in Africans.'),
('Oncology · Common Cancers', 'Small-cell lung cancer is associated with', '["Sun exposure", "Very slow growth and no spread", "HPV infection", "Rapid spread and paraneoplastic syndromes such as SIADH"]'::jsonb, 3, '✔ Rapid spread and paraneoplastic syndromes such as SIADH: It is very chemo-sensitive but often relapses.

Why the other options are wrong:
✘ Very slow growth and no spread: Not correct.
✘ HPV infection: Not the main link.
✘ Sun exposure: Not the link.'),
('Oncology · Common Cancers', 'After chest drain insertion for a malignant pleural effusion, the nurse should', '["Empty the bottle by opening it on the ward", "Lift the bottle above the chest during transfer", "Clamp the drain routinely for transport", "Monitor drainage, swinging and bubbling, keep the bottle below chest level, and give analgesia"]'::jsonb, 3, '✔ Monitor drainage, swinging and bubbling, keep the bottle below chest level, and give analgesia: Draining too fast can cause re-expansion pulmonary oedema; pleurodesis may follow.

Why the other options are wrong:
✘ Lift the bottle above the chest during transfer: Causes backflow.
✘ Clamp the drain routinely for transport: Can cause tension pneumothorax if air is leaking.
✘ Empty the bottle by opening it on the ward: Breaks the closed system.'),
('Oncology · Haematological Cancers & Transplant', 'The CRAB features of multiple myeloma are', '["Cyanosis, rhinitis, asthma and burns", "Cough, rash, arthritis and bleeding", "Cramps, rigors, alopecia and bradycardia", "High calcium, renal failure, anaemia and bone lesions"]'::jsonb, 3, '✔ High calcium, renal failure, anaemia and bone lesions: Diagnosis includes serum protein electrophoresis (paraprotein) and urine Bence Jones protein.

Why the other options are wrong:
✘ Cough, rash, arthritis and bleeding: Not CRAB.
✘ Cramps, rigors, alopecia and bradycardia: Not CRAB.
✘ Cyanosis, rhinitis, asthma and burns: Not CRAB.'),
('Oncology · Haematological Cancers & Transplant', 'In acute lymphoblastic leukaemia, intrathecal methotrexate is given to', '["Prevent or treat leukaemia in the central nervous system", "Treat headache", "Prevent hair loss", "Treat anaemia"]'::jsonb, 0, '✔ Prevent or treat leukaemia in the central nervous system: Drugs given IV reach the CSF poorly. Vincristine must NEVER be given by this route.

Why the other options are wrong:
✘ Treat headache: Not its purpose.
✘ Prevent hair loss: Not its purpose.
✘ Treat anaemia: Not its purpose.'),
('Oncology · Haematological Cancers & Transplant', 'Gum hypertrophy (swollen gums) is a typical feature of', '["Hodgkin lymphoma", "Prostate cancer", "Acute myeloid leukaemia (especially monocytic types)", "Breast cancer"]'::jsonb, 2, '✔ Acute myeloid leukaemia (especially monocytic types): Leukaemic cells infiltrate the gums; gentle mouth care is needed.

Why the other options are wrong:
✘ Hodgkin lymphoma: Not typical.
✘ Breast cancer: Not related.
✘ Prostate cancer: Not related.'),
('Oncology · Haematological Cancers & Transplant', 'Pain in lymph nodes after drinking alcohol is a rare but classic feature of', '["Cervical cancer", "CML", "Hodgkin lymphoma", "Multiple myeloma"]'::jsonb, 2, '✔ Hodgkin lymphoma: Other features are painless nodes, itching and B symptoms (fever, night sweats, weight loss).

Why the other options are wrong:
✘ Multiple myeloma: Not typical.
✘ CML: Not typical.
✘ Cervical cancer: Not related.'),
('Oncology · Haematological Cancers & Transplant', 'Platelet transfusion is usually given prophylactically when the platelet count is below', '["150 × 10⁹/L", "Platelets are never transfused", "10 × 10⁹/L in a stable patient (higher if bleeding, febrile or before procedures)", "300 × 10⁹/L"]'::jsonb, 2, '✔ 10 × 10⁹/L in a stable patient (higher if bleeding, febrile or before procedures): Platelets are stored at room temperature and given promptly.

Why the other options are wrong:
✘ 300 × 10⁹/L: Normal range.
✘ 150 × 10⁹/L: Lower limit of normal.
✘ Platelets are never transfused: They are commonly needed.'),
('Oncology · Haematological Cancers & Transplant', 'Platelets for transfusion should be', '["Stored in the fridge like red cells", "Warmed in hot water", "Stored at room temperature with agitation and never refrigerated", "Frozen until use"]'::jsonb, 2, '✔ Stored at room temperature with agitation and never refrigerated: Cold storage damages platelets.

Why the other options are wrong:
✘ Stored in the fridge like red cells: Damages platelets.
✘ Frozen until use: Not how platelets are stored.
✘ Warmed in hot water: Not appropriate.'),
('Oncology · Haematological Cancers & Transplant', 'Irradiated blood products are given to stem cell transplant recipients to prevent', '["Febrile reactions only", "Iron overload", "Malaria transmission only", "Transfusion-associated graft-versus-host disease"]'::jsonb, 3, '✔ Transfusion-associated graft-versus-host disease: Irradiation inactivates donor lymphocytes.

Why the other options are wrong:
✘ Iron overload: Not prevented by irradiation.
✘ Malaria transmission only: Not the main purpose.
✘ Febrile reactions only: Not the main purpose.'),
('Oncology · Haematological Cancers & Transplant', 'An autologous stem cell transplant uses', '["Stem cells from a matched unrelated donor", "Animal stem cells", "Stem cells from an identical twin only", "The patient''s own stem cells, collected before high-dose chemotherapy"]'::jsonb, 3, '✔ The patient''s own stem cells, collected before high-dose chemotherapy: There is no risk of graft-versus-host disease.

Why the other options are wrong:
✘ Stem cells from an identical twin only: That is syngeneic.
✘ Stem cells from a matched unrelated donor: That is allogeneic.
✘ Animal stem cells: Not used.'),
('Oncology · Haematological Cancers & Transplant', 'After an allogeneic stem cell transplant, a skin rash on the palms and soles, diarrhoea and jaundice suggest', '["Normal engraftment", "Chickenpox only", "Tumour lysis syndrome", "Graft-versus-host disease"]'::jsonb, 3, '✔ Graft-versus-host disease: Donor immune cells attack the patient''s tissues; it is treated with steroids and immunosuppressants.

Why the other options are wrong:
✘ Normal engraftment: Not normal.
✘ Chickenpox only: Must exclude GVHD.
✘ Tumour lysis syndrome: Different picture.'),
('Oncology · Haematological Cancers & Transplant', 'Engraftment after stem cell infusion is shown by', '["Recovery of the neutrophil count, usually about 10–21 days after infusion", "A fall in platelets", "Hair regrowth on day 1", "Weight gain on day 2"]'::jsonb, 0, '✔ Recovery of the neutrophil count, usually about 10–21 days after infusion: Until then the patient is profoundly neutropenic.

Why the other options are wrong:
✘ Hair regrowth on day 1: Not a sign of engraftment.
✘ A fall in platelets: The opposite.
✘ Weight gain on day 2: Not a sign.'),
('Oncology · Haematological Cancers & Transplant', 'Food advice for a patient in protective isolation after transplant is to', '["Eat freshly cooked food, boiled or bottled water and washed, peeled fruit, avoiding raw eggs, unpasteurised milk and street food", "Eat raw salads and sushi daily", "Stop eating altogether", "Eat leftovers kept for several days"]'::jsonb, 0, '✔ Eat freshly cooked food, boiled or bottled water and washed, peeled fruit, avoiding raw eggs, unpasteurised milk and street food: These reduce food-borne infection.

Why the other options are wrong:
✘ Eat raw salads and sushi daily: High infection risk.
✘ Eat leftovers kept for several days: Risk of bacterial growth.
✘ Stop eating altogether: Malnutrition worsens outcomes.'),
('Oncology · Haematological Cancers & Transplant', 'The Philadelphia chromosome is the hallmark of', '["Chronic myeloid leukaemia", "Breast cancer", "Retinoblastoma", "Hodgkin lymphoma"]'::jsonb, 0, '✔ Chronic myeloid leukaemia: It produces the BCR-ABL protein targeted by imatinib.

Why the other options are wrong:
✘ Hodgkin lymphoma: Has Reed–Sternberg cells.
✘ Retinoblastoma: Linked to RB gene.
✘ Breast cancer: Not related.'),
('Oncology · Paediatric Oncology', 'The commonest cancer of childhood is', '["Lung cancer", "Breast cancer", "Acute lymphoblastic leukaemia", "Prostate cancer"]'::jsonb, 2, '✔ Acute lymphoblastic leukaemia: Peak age is 2–5 years. Cure rates are high where full treatment is available.

Why the other options are wrong:
✘ Breast cancer: An adult cancer.
✘ Prostate cancer: An adult cancer.
✘ Lung cancer: Rare in children.'),
('Oncology · Paediatric Oncology', 'A nurse caring for a child with a suspected Wilms tumour should', '["Apply a tight abdominal binder", "Encourage rough play", "Avoid repeated palpation of the abdomen and place a \"do not palpate\" sign on the bed", "Palpate the abdomen every hour"]'::jsonb, 2, '✔ Avoid repeated palpation of the abdomen and place a "do not palpate" sign on the bed: Palpation can rupture the capsule and spread tumour.

Why the other options are wrong:
✘ Palpate the abdomen every hour: Dangerous.
✘ Encourage rough play: Risk of rupture.
✘ Apply a tight abdominal binder: Not appropriate.'),
('Oncology · Paediatric Oncology', 'An abdominal mass that CROSSES the midline with bruising around the eyes in a toddler suggests', '["Constipation", "Normal liver", "Wilms tumour", "Neuroblastoma"]'::jsonb, 3, '✔ Neuroblastoma: Wilms tumour usually does not cross the midline.

Why the other options are wrong:
✘ Wilms tumour: Usually confined to one side.
✘ Constipation: Not with periorbital bruising.
✘ Normal liver: Not normal.'),
('Oncology · Paediatric Oncology', 'Early morning headache with vomiting and an unsteady walk in a child suggests', '["Malaria only", "Migraine only, needing no review", "A brain tumour with raised intracranial pressure", "Normal growth"]'::jsonb, 2, '✔ A brain tumour with raised intracranial pressure: Refer urgently for imaging.

Why the other options are wrong:
✘ Migraine only, needing no review: Must be investigated.
✘ Malaria only: Does not explain the pattern.
✘ Normal growth: Not normal.'),
('Oncology · Paediatric Oncology', 'Persistent pain and swelling around the knee in a 14-year-old that wakes him at night should be investigated for', '["Osteosarcoma", "Normal growing pains", "Sickle cell crisis only", "Rickets"]'::jsonb, 0, '✔ Osteosarcoma: Do not dismiss as "growing pains" or sports injury when persistent.

Why the other options are wrong:
✘ Normal growing pains: Growing pains do not cause swelling.
✘ Rickets: Different picture.
✘ Sickle cell crisis only: Must consider bone tumour.'),
('Oncology · Paediatric Oncology', 'Live vaccines such as measles and yellow fever are usually avoided in children receiving chemotherapy because', '["The vaccines cure cancer", "They are too expensive", "Their weakened immunity may let the vaccine virus cause disease", "Children with cancer never need vaccines"]'::jsonb, 2, '✔ Their weakened immunity may let the vaccine virus cause disease: Household contacts should be vaccinated to protect them; exposure to measles or chickenpox must be reported.

Why the other options are wrong:
✘ The vaccines cure cancer: Not true.
✘ They are too expensive: Not the reason.
✘ Children with cancer never need vaccines: They need catch-up after treatment.'),
('Oncology · Paediatric Oncology', 'The most effective way to reduce a child''s fear of needle procedures is', '["Doing procedures at night while asleep without warning", "Preparation through play, local anaesthetic cream, distraction and parental presence", "Telling the child it will not hurt at all", "Holding the child down without explanation"]'::jsonb, 1, '✔ Preparation through play, local anaesthetic cream, distraction and parental presence: These reduce distress and build trust.

Why the other options are wrong:
✘ Holding the child down without explanation: Increases fear.
✘ Telling the child it will not hurt at all: False reassurance breaks trust.
✘ Doing procedures at night while asleep without warning: Increases anxiety.'),
('Oncology · Paediatric Oncology', 'A major cause of poor survival from childhood cancer in Nigeria is', '["Late presentation and abandonment of treatment due to cost, distance and beliefs", "Over-treatment", "Too many hospitals", "Children not getting cancer"]'::jsonb, 0, '✔ Late presentation and abandonment of treatment due to cost, distance and beliefs: Nurses can support families with information, social welfare and charity links.

Why the other options are wrong:
✘ Too many hospitals: Not the problem.
✘ Children not getting cancer: Children do get cancer.
✘ Over-treatment: Not the main issue.'),
('Oncology · Paediatric Oncology', 'A late effect of doxorubicin in survivors of childhood cancer is', '["Better hearing", "Stronger bones", "Improved growth", "Heart damage (cardiomyopathy)"]'::jsonb, 3, '✔ Heart damage (cardiomyopathy): Survivors need long-term follow-up, including heart checks.

Why the other options are wrong:
✘ Improved growth: Not a late effect.
✘ Better hearing: Cisplatin causes hearing loss.
✘ Stronger bones: Not a late effect.'),
('Oncology · Paediatric Oncology', 'Siblings of a child with cancer often feel', '["Happy about the extra attention", "Nothing, because they are not sick", "Neglected, jealous, guilty or frightened, and need attention and honest information too", "Responsible for treatment decisions"]'::jsonb, 2, '✔ Neglected, jealous, guilty or frightened, and need attention and honest information too: Family-centred care includes siblings.

Why the other options are wrong:
✘ Nothing, because they are not sick: They are affected.
✘ Happy about the extra attention: Usually they feel left out.
✘ Responsible for treatment decisions: Not appropriate.'),
('Oncology · Vascular Access & Nutrition', 'Before accessing a central venous catheter hub, it should be', '["Blown on to dry it", "Wiped once with water", "Left uncleaned if it looks clean", "Scrubbed with 2% chlorhexidine in 70% alcohol for 15–30 seconds and allowed to dry"]'::jsonb, 3, '✔ Scrubbed with 2% chlorhexidine in 70% alcohol for 15–30 seconds and allowed to dry: "Scrub the hub" prevents catheter-related bloodstream infection.

Why the other options are wrong:
✘ Wiped once with water: Not adequate.
✘ Blown on to dry it: Contaminates it.
✘ Left uncleaned if it looks clean: Organisms are invisible.'),
('Oncology · Vascular Access & Nutrition', 'Central lines are flushed with a 10 ml or larger syringe because', '["Smaller syringes create higher pressure that can rupture the catheter", "Small syringes cannot hold saline", "Small syringes are too expensive", "Large syringes give more drug"]'::jsonb, 0, '✔ Smaller syringes create higher pressure that can rupture the catheter: Use a push–pause technique.

Why the other options are wrong:
✘ Small syringes are too expensive: Not the reason.
✘ Large syringes give more drug: Not the reason.
✘ Small syringes cannot hold saline: Not true.'),
('Oncology · Vascular Access & Nutrition', 'Fever and rigors that start immediately after flushing a central line suggest', '["Air embolism only", "Catheter-related bloodstream infection", "Normal reaction to saline", "Allergy to the dressing"]'::jsonb, 1, '✔ Catheter-related bloodstream infection: Take cultures from the line and a peripheral vein and inform the doctor; the line may need removal.

Why the other options are wrong:
✘ Normal reaction to saline: Not normal.
✘ Air embolism only: Different signs.
✘ Allergy to the dressing: Not typical.'),
('Oncology · Vascular Access & Nutrition', 'Sudden breathlessness, chest pain and hypotension after a central line was disconnected suggest air embolism. The FIRST action is to', '["Remove the catheter and send the patient home", "Clamp the catheter, lay the patient on the left side head-down, give oxygen and call for help", "Give oral analgesia only", "Sit the patient upright and flush the line"]'::jsonb, 1, '✔ Clamp the catheter, lay the patient on the left side head-down, give oxygen and call for help: This traps air in the right atrium away from the pulmonary artery.

Why the other options are wrong:
✘ Sit the patient upright and flush the line: Worsens the embolism.
✘ Remove the catheter and send the patient home: Dangerous.
✘ Give oral analgesia only: Inadequate.'),
('Oncology · Vascular Access & Nutrition', 'Swelling of the arm and neck with distended veins on the same side as a PICC suggests', '["Catheter-related venous thrombosis", "Normal healing", "Infection of the skin only", "Lymphoedema only"]'::jsonb, 0, '✔ Catheter-related venous thrombosis: Report; a Doppler scan and anticoagulation may be needed.

Why the other options are wrong:
✘ Normal healing: Not normal.
✘ Lymphoedema only: Must exclude thrombosis.
✘ Infection of the skin only: Different signs.'),
('Oncology · Vascular Access & Nutrition', 'A central line will not flush. The nurse should FIRST', '["Use a 2 ml syringe to push harder", "Remove the line immediately without review", "Check for closed clamps, kinks and patient position, and never force the flush", "Cut the catheter"]'::jsonb, 2, '✔ Check for closed clamps, kinks and patient position, and never force the flush: Forcing can rupture the catheter or dislodge a clot.

Why the other options are wrong:
✘ Use a 2 ml syringe to push harder: Dangerous pressure.
✘ Cut the catheter: Never.
✘ Remove the line immediately without review: Check simple causes first.'),
('Oncology · Vascular Access & Nutrition', 'Up to what percentage of some cancer patients become malnourished?', '["Less than 1%", "Exactly 10%", "None, because cancer increases appetite", "About 80% (e.g. upper GI and head and neck cancers)"]'::jsonb, 3, '✔ About 80% (e.g. upper GI and head and neck cancers): Malnutrition reduces tolerance to treatment and survival, so screen at diagnosis.

Why the other options are wrong:
✘ Less than 1%: Far too low.
✘ Exactly 10%: Too low for high-risk groups.
✘ None, because cancer increases appetite: Appetite usually falls.'),
('Oncology · Vascular Access & Nutrition', 'A practical way to increase the energy and protein of a patient''s local diet is to', '["Add groundnut paste, eggs, milk powder, fish or beans to meals and give small frequent snacks", "Give only water between meals", "Remove all fat from the diet", "Reduce meals to once a day"]'::jsonb, 0, '✔ Add groundnut paste, eggs, milk powder, fish or beans to meals and give small frequent snacks: Fortifying familiar foods is affordable and acceptable.

Why the other options are wrong:
✘ Give only water between meals: Adds no energy.
✘ Reduce meals to once a day: Lowers intake.
✘ Remove all fat from the diet: Fat is energy-dense.'),
('Oncology · Vascular Access & Nutrition', 'Parenteral nutrition is used in cancer patients when', '["The gut cannot be used or absorb adequately (e.g. complete bowel obstruction, severe intestinal failure)", "As routine for all patients", "The patient can eat normally", "Only to give chemotherapy"]'::jsonb, 0, '✔ The gut cannot be used or absorb adequately (e.g. complete bowel obstruction, severe intestinal failure): If the gut works, enteral feeding is preferred.

Why the other options are wrong:
✘ The patient can eat normally: Not needed.
✘ Only to give chemotherapy: Not its use.
✘ As routine for all patients: Not indicated.'),
('Oncology · Vascular Access & Nutrition', 'In the final days of life, the nutritional goal is', '["Maximum weight gain", "Comfort and pleasure — small tastes, mouth care and sips as wanted", "Strict calorie counting", "Tube feeding for every patient"]'::jsonb, 1, '✔ Comfort and pleasure — small tastes, mouth care and sips as wanted: Forcing food or fluids can cause distress.

Why the other options are wrong:
✘ Maximum weight gain: Not realistic or helpful.
✘ Tube feeding for every patient: Not usually beneficial.
✘ Strict calorie counting: Not appropriate.'),
('Oncology · Psychosocial Care, Ethics & Research', 'A distress thermometer score of 4 or more out of 10 indicates', '["Significant distress needing further assessment and support", "The cancer has spread", "No distress", "The patient needs a sedative immediately"]'::jsonb, 0, '✔ Significant distress needing further assessment and support: Screening helps identify anxiety, depression and practical problems.

Why the other options are wrong:
✘ No distress: Scores of 4 or more are significant.
✘ The patient needs a sedative immediately: Assessment comes first.
✘ The cancer has spread: It measures distress, not disease.'),
('Oncology · Psychosocial Care, Ethics & Research', 'The family asks the nurse not to tell the patient she has cancer. The BEST response is to', '["Explore the family''s fears, explain the patient''s right to information, and find out what the patient wants to know", "Agree and lie to the patient", "Refuse to discuss it with anyone", "Tell the patient immediately without discussion"]'::jsonb, 0, '✔ Explore the family''s fears, explain the patient''s right to information, and find out what the patient wants to know: This handles collusion while respecting autonomy.

Why the other options are wrong:
✘ Agree and lie to the patient: Breaks trust and autonomy.
✘ Tell the patient immediately without discussion: Ignores family concerns.
✘ Refuse to discuss it with anyone: Unhelpful.'),
('Oncology · Psychosocial Care, Ethics & Research', '"I can see this news is very hard for you" is an example of', '["Closed questioning", "Acknowledging emotion (empathy)", "Changing the subject", "False reassurance"]'::jsonb, 1, '✔ Acknowledging emotion (empathy): It shows understanding and invites the patient to share feelings.

Why the other options are wrong:
✘ False reassurance: That would be "Don''t worry, you''ll be fine."
✘ Closed questioning: It is a statement of empathy.
✘ Changing the subject: It stays with the feeling.'),
('Oncology · Psychosocial Care, Ethics & Research', 'Survivorship care for people who have finished cancer treatment includes', '["No further contact with health services", "Continuing chemotherapy for life", "Follow-up for recurrence and late effects, rehabilitation, healthy lifestyle advice and support to return to work", "Avoiding all exercise"]'::jsonb, 2, '✔ Follow-up for recurrence and late effects, rehabilitation, healthy lifestyle advice and support to return to work: A written survivorship care plan helps.

Why the other options are wrong:
✘ No further contact with health services: Survivors need follow-up.
✘ Continuing chemotherapy for life: Not routine.
✘ Avoiding all exercise: Exercise is beneficial.'),
('Oncology · Psychosocial Care, Ethics & Research', 'The number of NEW cancer cases in a population in a year is the', '["Survival rate", "Incidence", "Prevalence", "Mortality rate"]'::jsonb, 1, '✔ Incidence: Prevalence is all people living with the disease at a point in time.

Why the other options are wrong:
✘ Prevalence: Includes existing cases.
✘ Mortality rate: Counts deaths.
✘ Survival rate: Counts people alive after diagnosis.'),
('Oncology · Psychosocial Care, Ethics & Research', 'A population-based cancer registry', '["Records only cases in one private clinic", "Treats patients", "Records all cancer cases occurring in a defined population", "Sells cancer drugs"]'::jsonb, 2, '✔ Records all cancer cases occurring in a defined population: It gives incidence data for planning; Nigeria has registries such as Ibadan and Abuja.

Why the other options are wrong:
✘ Records only cases in one private clinic: That is hospital-based.
✘ Sells cancer drugs: Not its role.
✘ Treats patients: It collects data.'),
('Oncology · Psychosocial Care, Ethics & Research', 'A phase III clinical trial', '["Monitors a drug after it is licensed", "Tests the first dose in humans", "Compares a new treatment with the standard treatment in a large, often randomised, group", "Tests drugs only in animals"]'::jsonb, 2, '✔ Compares a new treatment with the standard treatment in a large, often randomised, group: Phase I tests safety and dose; phase II tests activity.

Why the other options are wrong:
✘ Tests the first dose in humans: That is phase I.
✘ Monitors a drug after it is licensed: That is phase IV.
✘ Tests drugs only in animals: That is preclinical.'),
('Oncology · Psychosocial Care, Ethics & Research', 'A patient in a clinical trial wants to withdraw. The nurse should explain that', '["Withdrawal means he will be discharged without treatment", "He must complete the trial", "He can withdraw at any time without losing his right to standard care", "He must pay a fine"]'::jsonb, 2, '✔ He can withdraw at any time without losing his right to standard care: Voluntary participation is a basic ethical principle.

Why the other options are wrong:
✘ He must complete the trial: Not true.
✘ Withdrawal means he will be discharged without treatment: Not true.
✘ He must pay a fine: Not true.'),
('Oncology · Psychosocial Care, Ethics & Research', 'Giving a patient treatment that offers no realistic benefit and causes harm violates the principle of', '["Fidelity", "Autonomy", "Justice", "Non-maleficence (do no harm)"]'::jsonb, 3, '✔ Non-maleficence (do no harm): Futile treatment should be discussed honestly with the patient and family.

Why the other options are wrong:
✘ Autonomy: Relates to the patient''s choice.
✘ Justice: Relates to fairness.
✘ Fidelity: Relates to keeping promises.'),
('Oncology · Psychosocial Care, Ethics & Research', 'Fair allocation of scarce radiotherapy slots and cancer drugs relates to the ethical principle of', '["Beneficence only", "Justice", "Autonomy", "Veracity"]'::jsonb, 1, '✔ Justice: Decisions should be based on need and benefit, not wealth or status.

Why the other options are wrong:
✘ Autonomy: Relates to self-determination.
✘ Veracity: Relates to truth-telling.
✘ Beneficence only: Doing good, but fairness is justice.'),
('Oncology · Psychosocial Care, Ethics & Research', 'The Nigerian agency established to coordinate cancer research and treatment is the', '["NPHCDA", "NAFDAC", "National Institute for Cancer Research and Treatment (NICRAT)", "NMCN"]'::jsonb, 2, '✔ National Institute for Cancer Research and Treatment (NICRAT): It supports cancer control, research and care across the country.

Why the other options are wrong:
✘ NAFDAC: Regulates food and drugs.
✘ NMCN: Regulates nursing and midwifery.
✘ NPHCDA: Coordinates primary health care.'),
('Oncology · Psychosocial Care, Ethics & Research', 'The nurse who guides a patient through diagnosis, appointments and treatment across services is acting as a', '["Radiographer", "Nurse navigator (coordinator of care)", "Pharmacist", "Researcher only"]'::jsonb, 1, '✔ Nurse navigator (coordinator of care): Navigation reduces delays and missed appointments.

Why the other options are wrong:
✘ Researcher only: Different role.
✘ Pharmacist: Different profession.
✘ Radiographer: Different profession.'),
('Oncology · Psychosocial Care, Ethics & Research', 'Body image changes after cancer surgery are best supported by', '["Discharging before discussing it", "Covering all mirrors permanently", "Telling the patient not to worry about appearance", "Allowing the patient to look at the wound when ready, listening, involving the partner if wished, and offering prostheses and support groups"]'::jsonb, 3, '✔ Allowing the patient to look at the wound when ready, listening, involving the partner if wished, and offering prostheses and support groups: This promotes adjustment.

Why the other options are wrong:
✘ Covering all mirrors permanently: Delays adjustment.
✘ Telling the patient not to worry about appearance: Dismissive.
✘ Discharging before discussing it: Leaves needs unmet.'),
('Oncology · Psychosocial Care, Ethics & Research', 'Many Nigerian patients present late with cancer mainly because of', '["Over-screening", "Cancer always being painless and invisible", "Fear, cost, stigma, distance from services and seeking traditional or spiritual remedies first", "Too many cancer centres"]'::jsonb, 2, '✔ Fear, cost, stigma, distance from services and seeking traditional or spiritual remedies first: Community education and accessible screening help earlier diagnosis.

Why the other options are wrong:
✘ Cancer always being painless and invisible: Not the main reason.
✘ Too many cancer centres: There are too few.
✘ Over-screening: Screening coverage is low.'),
('Oncology · Chemotherapy & Safe Handling', 'A patient''s BSA is 1.6 m² and the prescribed dose is 75 mg/m². The correct dose is', '["46.9 mg", "75 mg", "120 mg", "1200 mg"]'::jsonb, 2, '✔ 120 mg: 1.6 × 75 = 120 mg. A second nurse should independently check every chemotherapy calculation.

Why the other options are wrong:
✘ 75 mg: That ignores BSA.
✘ 46.9 mg: That divides instead of multiplies.
✘ 1200 mg: A tenfold error.'),
('Oncology · Chemotherapy & Safe Handling', 'Before cycle 3, a patient''s neutrophil count is 0.8 × 10⁹/L. The nurse should', '["Withhold the chemotherapy and inform the prescriber", "Give the chemotherapy as planned", "Give half the dose without asking", "Give an antibiotic and proceed"]'::jsonb, 0, '✔ Withhold the chemotherapy and inform the prescriber: Treatment is usually delayed until counts recover above the protocol limit.

Why the other options are wrong:
✘ Give the chemotherapy as planned: Risks severe neutropenic sepsis.
✘ Give half the dose without asking: Dose changes are a prescriber decision.
✘ Give an antibiotic and proceed: Not the correct action.'),
('Oncology · Chemotherapy & Safe Handling', 'Which drug turns urine red-orange for a day or two after administration?', '["Vincristine", "Cisplatin", "Doxorubicin", "Ondansetron"]'::jsonb, 2, '✔ Doxorubicin: Warn the patient so they are not alarmed; it is not blood.

Why the other options are wrong:
✘ Cisplatin: Does not discolour urine.
✘ Vincristine: Does not discolour urine.
✘ Ondansetron: Does not discolour urine.'),
('Oncology · Chemotherapy & Safe Handling', 'During a paclitaxel infusion the patient becomes flushed, wheezy and hypotensive within 5 minutes. This is most likely', '["Tumour lysis syndrome", "Normal reaction to be ignored", "Extravasation", "A hypersensitivity (anaphylactic) reaction"]'::jsonb, 3, '✔ A hypersensitivity (anaphylactic) reaction: Stop the infusion, call for help, give adrenaline 0.5 mg IM for anaphylaxis, oxygen and fluids. Premedication reduces the risk.

Why the other options are wrong:
✘ Normal reaction to be ignored: An emergency.
✘ Extravasation: Local signs at the cannula.
✘ Tumour lysis syndrome: Different timing and signs.'),
('Oncology · Chemotherapy & Safe Handling', 'A pregnant nurse on the oncology ward should', '["Prepare cytotoxics without gloves", "Continue all duties unchanged", "Handle cytotoxic spills alone", "Not prepare or administer cytotoxic drugs"]'::jsonb, 3, '✔ Not prepare or administer cytotoxic drugs: Exposure may harm the fetus; reallocate duties.

Why the other options are wrong:
✘ Prepare cytotoxics without gloves: Unsafe for anyone.
✘ Handle cytotoxic spills alone: Unsafe.
✘ Continue all duties unchanged: Exposure should be avoided.'),
('Oncology · Chemotherapy & Safe Handling', 'Oxaliplatin commonly causes', '["Lung fibrosis", "Red urine", "Haemorrhagic cystitis", "Cold-induced tingling and throat discomfort, so patients should avoid cold drinks and cold objects for a few days"]'::jsonb, 3, '✔ Cold-induced tingling and throat discomfort, so patients should avoid cold drinks and cold objects for a few days: Peripheral neuropathy can become cumulative.

Why the other options are wrong:
✘ Red urine: That is doxorubicin.
✘ Haemorrhagic cystitis: That is cyclophosphamide.
✘ Lung fibrosis: That is bleomycin.'),
('Oncology · Chemotherapy & Safe Handling', 'Capecitabine is an oral chemotherapy. Patient teaching should include', '["Double the dose if a dose is missed", "Take it with or after food exactly as scheduled, handle with gloves or clean hands, and report diarrhoea or sore palms and soles promptly", "Crush and share tablets with family", "Stop it without telling anyone if side effects occur"]'::jsonb, 1, '✔ Take it with or after food exactly as scheduled, handle with gloves or clean hands, and report diarrhoea or sore palms and soles promptly: Oral chemotherapy is as toxic as IV chemotherapy.

Why the other options are wrong:
✘ Double the dose if a dose is missed: Never double doses.
✘ Crush and share tablets with family: Unsafe.
✘ Stop it without telling anyone if side effects occur: Report to the team.'),
('Oncology · Side Effects & Symptom Management', 'The highly emetogenic drug cisplatin needs which antiemetic combination?', '["A 5-HT3 antagonist (ondansetron), dexamethasone and an NK1 antagonist (aprepitant)", "No antiemetics", "Metoclopramide alone", "Paracetamol only"]'::jsonb, 0, '✔ A 5-HT3 antagonist (ondansetron), dexamethasone and an NK1 antagonist (aprepitant): This also prevents delayed vomiting.

Why the other options are wrong:
✘ Paracetamol only: Not an antiemetic.
✘ No antiemetics: Vomiting would be severe.
✘ Metoclopramide alone: Not enough for highly emetogenic drugs.'),
('Oncology · Side Effects & Symptom Management', 'Filgrastim (G-CSF) is given after chemotherapy to', '["Stimulate the bone marrow to produce neutrophils and shorten neutropenia", "Kill cancer cells", "Raise platelets", "Prevent vomiting"]'::jsonb, 0, '✔ Stimulate the bone marrow to produce neutrophils and shorten neutropenia: A common side effect is bone pain.

Why the other options are wrong:
✘ Prevent vomiting: That is an antiemetic.
✘ Raise platelets: Not its main action.
✘ Kill cancer cells: It is supportive.'),
('Oncology · Side Effects & Symptom Management', 'A patient on chemotherapy has a platelet count of 8 × 10⁹/L and a nosebleed. The nurse should', '["Tilt the head back and lie flat", "Pack the nose and discharge home", "Sit the patient forward, pinch the soft part of the nose, apply ice, inform the doctor and prepare for platelet transfusion", "Give aspirin for pain"]'::jsonb, 2, '✔ Sit the patient forward, pinch the soft part of the nose, apply ice, inform the doctor and prepare for platelet transfusion: Avoid nose blowing and aspirin.

Why the other options are wrong:
✘ Tilt the head back and lie flat: Blood is swallowed or inhaled.
✘ Give aspirin for pain: Worsens bleeding.
✘ Pack the nose and discharge home: Needs assessment and transfusion.'),
('Oncology · Side Effects & Symptom Management', 'Scalp cooling during some chemotherapy aims to', '["Reduce hair loss by reducing blood flow to the scalp during the infusion", "Speed up the infusion", "Prevent nausea", "Treat fever"]'::jsonb, 0, '✔ Reduce hair loss by reducing blood flow to the scalp during the infusion: It is not used in blood cancers because cancer cells may be in the scalp.

Why the other options are wrong:
✘ Treat fever: Not its purpose.
✘ Prevent nausea: Not its purpose.
✘ Speed up the infusion: Not its purpose.'),
('Oncology · Side Effects & Symptom Management', 'A patient after head and neck radiotherapy has a very dry mouth. Advice includes', '["Frequent sips of water, saliva substitutes, sugar-free gum, fluoride toothpaste and regular dental review", "Avoiding all fluids", "Alcohol mouthwash", "Sugary sweets to stimulate saliva"]'::jsonb, 0, '✔ Frequent sips of water, saliva substitutes, sugar-free gum, fluoride toothpaste and regular dental review: Xerostomia increases dental decay.

Why the other options are wrong:
✘ Sugary sweets to stimulate saliva: Causes tooth decay.
✘ Alcohol mouthwash: Dries the mouth further.
✘ Avoiding all fluids: Worsens dryness.'),
('Oncology · Oncologic Emergencies', 'A patient with lymphoma is 24 hours into chemotherapy. Potassium is 6.8 mmol/L, phosphate is high and urine output is falling. The PRIORITY is', '["Wait until tomorrow''s bloods", "Cardiac monitoring and urgent medical review for tumour lysis syndrome (fluids, treatment of hyperkalaemia, possible dialysis)", "Restrict all fluids", "Give a potassium supplement"]'::jsonb, 1, '✔ Cardiac monitoring and urgent medical review for tumour lysis syndrome (fluids, treatment of hyperkalaemia, possible dialysis): High potassium can cause fatal arrhythmias.

Why the other options are wrong:
✘ Give a potassium supplement: Potassium is already dangerously high.
✘ Restrict all fluids: Hydration is needed unless overloaded.
✘ Wait until tomorrow''s bloods: Dangerous delay.'),
('Oncology · Oncologic Emergencies', 'A patient with known bone metastases has calcium 3.4 mmol/L. The FIRST treatment is', '["Thiazide diuretic", "Fluid restriction", "IV normal saline rehydration, then a bisphosphonate such as zoledronic acid", "Calcium supplements"]'::jsonb, 2, '✔ IV normal saline rehydration, then a bisphosphonate such as zoledronic acid: Dehydration from polyuria worsens hypercalcaemia.

Why the other options are wrong:
✘ Calcium supplements: Worsens it.
✘ Thiazide diuretic: Raises calcium.
✘ Fluid restriction: Worsens it.'),
('Oncology · Oncologic Emergencies', 'When metastatic spinal cord compression is suspected, the patient should be', '["Encouraged to walk to prevent stiffness", "Discharged with analgesia", "Given physiotherapy before imaging", "Nursed flat with spinal alignment until stability is known, given dexamethasone as prescribed and sent for MRI within 24 hours"]'::jsonb, 3, '✔ Nursed flat with spinal alignment until stability is known, given dexamethasone as prescribed and sent for MRI within 24 hours: Early treatment preserves walking.

Why the other options are wrong:
✘ Encouraged to walk to prevent stiffness: May worsen an unstable spine.
✘ Given physiotherapy before imaging: Imaging first.
✘ Discharged with analgesia: An emergency.'),
('Oncology · Oncologic Emergencies', 'Facial swelling worse in the morning, distended chest wall veins and breathlessness in a lung cancer patient — the nurse should position the patient', '["Head down", "Sitting upright, and give oxygen and prescribed steroids", "Prone", "Flat with legs raised"]'::jsonb, 1, '✔ Sitting upright, and give oxygen and prescribed steroids: This reduces venous pressure in the head and neck; definitive treatment is a stent or radiotherapy.

Why the other options are wrong:
✘ Flat with legs raised: Increases swelling.
✘ Head down: Worsens symptoms.
✘ Prone: Not helpful.'),
('Oncology · Palliative & End-of-Life Care', 'A patient takes modified-release morphine 30 mg twice daily. The correct oral breakthrough dose is about', '["30 mg", "60 mg", "10 mg", "1 mg"]'::jsonb, 2, '✔ 10 mg: The total 24-hour dose is 60 mg; one-sixth is 10 mg.

Why the other options are wrong:
✘ 60 mg: That is the full daily dose.
✘ 1 mg: Far too low.
✘ 30 mg: Half the daily dose — too high.'),
('Oncology · Palliative & End-of-Life Care', 'A patient receiving 60 mg oral morphine in 24 hours can no longer swallow. The equivalent subcutaneous morphine over 24 hours is about', '["30 mg", "60 mg", "6 mg", "120 mg"]'::jsonb, 0, '✔ 30 mg: Subcutaneous morphine is about twice as potent as oral, so halve the dose.

Why the other options are wrong:
✘ 60 mg: Ignores the conversion.
✘ 120 mg: Doubles instead of halves.
✘ 6 mg: Tenfold error.'),
('Oncology · Palliative & End-of-Life Care', 'Signs of opioid toxicity include', '["Drowsiness, pinpoint pupils, myoclonic jerks, hallucinations and slow breathing", "High fever and rash", "Dilated pupils and diarrhoea", "Increased appetite"]'::jsonb, 0, '✔ Drowsiness, pinpoint pupils, myoclonic jerks, hallucinations and slow breathing: Review the dose, kidney function and other drugs; naloxone for respiratory depression.

Why the other options are wrong:
✘ Dilated pupils and diarrhoea: Suggest opioid withdrawal.
✘ High fever and rash: Not typical.
✘ Increased appetite: Not typical.'),
('Oncology · Palliative & End-of-Life Care', 'Smell from a fungating breast wound can be reduced by', '["Gentle cleansing, topical metronidazole gel and charcoal dressings", "Leaving the wound uncovered", "Applying perfume to the wound", "Scrubbing with antiseptic daily"]'::jsonb, 0, '✔ Gentle cleansing, topical metronidazole gel and charcoal dressings: Also support body image and social confidence.

Why the other options are wrong:
✘ Leaving the wound uncovered: Worsens smell and distress.
✘ Scrubbing with antiseptic daily: Painful and causes bleeding.
✘ Applying perfume to the wound: Irritates and does not treat the cause.'),
('Oncology · Palliative & End-of-Life Care', 'Hyoscine butylbromide is preferred to hyoscine hydrobromide for secretions in the dying because it', '["Is an opioid", "Does not cross into the brain, so causes less sedation and confusion", "Increases secretions", "Cures the infection"]'::jsonb, 1, '✔ Does not cross into the brain, so causes less sedation and confusion: It is given subcutaneously or by syringe driver.

Why the other options are wrong:
✘ Is an opioid: It is an antimuscarinic.
✘ Cures the infection: Not an antibiotic.
✘ Increases secretions: It reduces them.'),
('Oncology · Palliative & End-of-Life Care', 'In Nigeria, euthanasia and physician-assisted suicide are', '["Illegal, while good palliative care and withdrawal of futile treatment are acceptable", "A routine part of palliative care", "Allowed for any cancer patient", "Legal on request of relatives"]'::jsonb, 0, '✔ Illegal, while good palliative care and withdrawal of futile treatment are acceptable: Palliative care neither hastens nor postpones death.

Why the other options are wrong:
✘ Legal on request of relatives: Not legal.
✘ A routine part of palliative care: Not part of palliative care.
✘ Allowed for any cancer patient: Not legal.'),
('Oncology · Prevention, Screening & Diagnosis', 'In VIA screening, a positive result is shown by', '["Yellow discharge only", "A pink, normal-looking cervix", "Bleeding on touch only", "A dense, well-defined acetowhite area at the transformation zone after acetic acid is applied"]'::jsonb, 3, '✔ A dense, well-defined acetowhite area at the transformation zone after acetic acid is applied: Eligible lesions may be treated at the same visit (screen-and-treat).

Why the other options are wrong:
✘ A pink, normal-looking cervix: That is negative.
✘ Bleeding on touch only: Not the VIA criterion.
✘ Yellow discharge only: Suggests infection.'),
('Oncology · Prevention, Screening & Diagnosis', 'The main advantage of the "screen-and-treat" approach for cervical cancer prevention in Nigeria is', '["It needs no trained staff", "It replaces HPV vaccination", "It diagnoses breast cancer too", "Women are treated at the same visit, reducing loss to follow-up"]'::jsonb, 3, '✔ Women are treated at the same visit, reducing loss to follow-up: Many women cannot return for results and treatment later.

Why the other options are wrong:
✘ It needs no trained staff: Training is required.
✘ It diagnoses breast cancer too: It is for the cervix only.
✘ It replaces HPV vaccination: Both are needed.'),
('Oncology · Prevention, Screening & Diagnosis', 'Which HPV vaccination schedule is recommended by WHO for girls aged 9–14?', '["Five doses over 5 years", "Only for boys", "One or two doses", "Only after first pregnancy"]'::jsonb, 2, '✔ One or two doses: WHO now accepts a single-dose schedule; Nigeria introduced a single dose in 2023.

Why the other options are wrong:
✘ Five doses over 5 years: Not recommended.
✘ Only after first pregnancy: Best before sexual debut.
✘ Only for boys: Girls are the primary target.'),
('Oncology · Prevention, Screening & Diagnosis', 'A core needle biopsy is preferred to FNAC for a breast lump because it', '["Avoids the need for imaging", "Is always painless with no needle", "Gives tissue architecture, distinguishes invasive cancer and allows receptor testing", "Removes the whole tumour"]'::jsonb, 2, '✔ Gives tissue architecture, distinguishes invasive cancer and allows receptor testing: FNAC gives cells only.

Why the other options are wrong:
✘ Is always painless with no needle: It uses a needle.
✘ Removes the whole tumour: That is excision.
✘ Avoids the need for imaging: Imaging is still part of triple assessment.'),
('Oncology · Prevention, Screening & Diagnosis', 'Sentinel lymph node biopsy in breast cancer is used to', '["Measure tumour markers", "Check the first draining node for spread so that patients without spread avoid full axillary clearance", "Treat the cancer completely", "Remove all axillary nodes routinely"]'::jsonb, 1, '✔ Check the first draining node for spread so that patients without spread avoid full axillary clearance: Less surgery means less lymphoedema.

Why the other options are wrong:
✘ Remove all axillary nodes routinely: That is axillary clearance.
✘ Treat the cancer completely: It is a staging procedure.
✘ Measure tumour markers: Not its role.'),
('Oncology · Cancer Biology & Epidemiology', 'A 5-year survival rate of 40% means', '["40% of tumours shrink in 5 years", "Every patient lives for 40 months", "40% of patients are alive 5 years after diagnosis", "40% of the population will get cancer in 5 years"]'::jsonb, 2, '✔ 40% of patients are alive 5 years after diagnosis: It is a key measure of how well cancer is detected and treated.

Why the other options are wrong:
✘ 40% of the population will get cancer in 5 years: That would be risk/incidence.
✘ Every patient lives for 40 months: Not the meaning.
✘ 40% of tumours shrink in 5 years: Not the meaning.'),
('Oncology · Cancer Biology & Epidemiology', 'Cancer cells that have lost the normal "contact inhibition" will', '["Die immediately", "Keep dividing and pile up even when they touch neighbouring cells", "Stop dividing permanently", "Turn into normal cells"]'::jsonb, 1, '✔ Keep dividing and pile up even when they touch neighbouring cells: Normal cells stop dividing when they touch.

Why the other options are wrong:
✘ Stop dividing permanently: The opposite.
✘ Die immediately: Not correct.
✘ Turn into normal cells: Not correct.'),
('Oncology · Cancer Biology & Epidemiology', 'Dysplasia means', '["Spread of cancer to bone", "Abnormal, disorganised cell growth that can progress to cancer (pre-cancer)", "Normal healing", "Complete absence of an organ"]'::jsonb, 1, '✔ Abnormal, disorganised cell growth that can progress to cancer (pre-cancer): For example, cervical intraepithelial neoplasia (CIN).

Why the other options are wrong:
✘ Normal healing: Not the meaning.
✘ Complete absence of an organ: That is agenesis.
✘ Spread of cancer to bone: That is metastasis.'),
('Oncology · Cancer Biology & Epidemiology', 'Which practice is MOST likely to increase aflatoxin-related liver cancer risk?', '["Storing maize and groundnuts in damp conditions where mould grows", "Eating fresh vegetables", "Drying grains well in the sun before storage", "Drinking boiled water"]'::jsonb, 0, '✔ Storing maize and groundnuts in damp conditions where mould grows: Dry storage and discarding mouldy grains reduce exposure.

Why the other options are wrong:
✘ Eating fresh vegetables: Protective.
✘ Drinking boiled water: Not related.
✘ Drying grains well in the sun before storage: Reduces mould.'),
('Oncology · Cancer Biology & Epidemiology', 'Obesity increases the risk of which cancers?', '["Postmenopausal breast, endometrial, colorectal, kidney and oesophageal adenocarcinoma", "None, obesity is protective", "Retinoblastoma and Wilms tumour", "Only skin cancer"]'::jsonb, 0, '✔ Postmenopausal breast, endometrial, colorectal, kidney and oesophageal adenocarcinoma: Healthy weight is an important prevention message.

Why the other options are wrong:
✘ Retinoblastoma and Wilms tumour: Childhood genetic cancers.
✘ None, obesity is protective: Not true.
✘ Only skin cancer: Not the main link.'),
('Oncology · Radiotherapy, Surgery & Other Treatments', 'Radiation-induced skin reaction with moist desquamation is managed by', '["Exposing to strong sunlight", "Gentle cleansing, non-adherent dressings, avoiding friction and reporting signs of infection", "Rubbing with alcohol", "Applying adhesive plaster directly"]'::jsonb, 1, '✔ Gentle cleansing, non-adherent dressings, avoiding friction and reporting signs of infection: Avoid adhesive tape and perfumed products.

Why the other options are wrong:
✘ Rubbing with alcohol: Painful and drying.
✘ Exposing to strong sunlight: Worsens damage.
✘ Applying adhesive plaster directly: Damages skin when removed.'),
('Oncology · Radiotherapy, Surgery & Other Treatments', 'Total body irradiation is mainly used', '["For pain in a single bone", "As conditioning before a stem cell transplant", "To treat skin rashes", "As a screening test"]'::jsonb, 1, '✔ As conditioning before a stem cell transplant: It destroys the marrow and suppresses immunity to allow engraftment.

Why the other options are wrong:
✘ To treat skin rashes: Not its use.
✘ As a screening test: Not its use.
✘ For pain in a single bone: Local radiotherapy is used.'),
('Oncology · Radiotherapy, Surgery & Other Treatments', 'The patient asks whether he will be radioactive after external beam radiotherapy. The nurse answers that', '["He must stay away from children for 6 months", "He must sleep alone for a year", "He should not touch anyone", "He is not radioactive and can safely be with family, including children"]'::jsonb, 3, '✔ He is not radioactive and can safely be with family, including children: Only patients with implanted or unsealed sources need precautions.

Why the other options are wrong:
✘ He must stay away from children for 6 months: Not needed after external beam.
✘ He must sleep alone for a year: Not needed.
✘ He should not touch anyone: Not needed.'),
('Oncology · Radiotherapy, Surgery & Other Treatments', 'Patients receiving radioactive iodine (I-131) for thyroid cancer need precautions because', '["Their body fluids are radioactive for several days, so they are isolated and handle urine, sweat and saliva carefully", "They are infectious", "No precautions are needed", "They are given external beam only"]'::jsonb, 0, '✔ Their body fluids are radioactive for several days, so they are isolated and handle urine, sweat and saliva carefully: Avoid close contact with pregnant women and children.

Why the other options are wrong:
✘ They are infectious: Not infectious.
✘ They are given external beam only: I-131 is an unsealed source.
✘ No precautions are needed: Unsealed sources need precautions.'),
('Oncology · Radiotherapy, Surgery & Other Treatments', 'Prophylactic (risk-reducing) mastectomy or oophorectomy may be offered to women with', '["A family history of hypertension", "A known BRCA mutation", "Breast pain only", "Normal mammograms"]'::jsonb, 1, '✔ A known BRCA mutation: It greatly reduces breast and ovarian cancer risk.

Why the other options are wrong:
✘ Breast pain only: Not an indication.
✘ A family history of hypertension: Not relevant.
✘ Normal mammograms: Not an indication.');

insert into public.questions (id, topic, source, q, opts, ans_idx, exp, category, category_icon, is_active, is_legacy, programme)
select (select coalesce(max(id), 0) from public.questions) + row_number() over (order by d.n),
       d.category, 'Oncology Nursing Practice Bank 2 (Dec 2026)', d.q, d.opts, d.ans_idx, d.exp, d.category, '', true, false, 'onc'
  from pn_new d
 where not exists (
   select 1 from public.questions y
    where y.programme = 'onc' and y.q = d.q
 );

select count(*) as oncology_questions_batch_2
  from public.questions
 where programme = 'onc' and source = 'Oncology Nursing Practice Bank 2 (Dec 2026)';

commit;
