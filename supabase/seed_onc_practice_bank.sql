-- Oncology Nursing: practice question bank (cancer biology, screening, chemotherapy, radiotherapy, side effects, emergencies, common cancers, palliative care)
-- (160 questions). Each explanation says why the right answer is right and why each wrong option is wrong.
-- Run in the Supabase SQL editor. Safe to run more than once: a question already in the
-- Oncology bank (same wording) is skipped. Only the Oncology Nursing app sees these.
--   Oncology · Cancer Biology & Epidemiology: 20
--   Oncology · Chemotherapy & Safe Handling: 22
--   Oncology · Common Cancers: 23
--   Oncology · Oncologic Emergencies: 15
--   Oncology · Palliative & End-of-Life Care: 20
--   Oncology · Prevention, Screening & Diagnosis: 20
--   Oncology · Radiotherapy, Surgery & Other Treatments: 19
--   Oncology · Side Effects & Symptom Management: 21
set lock_timeout = '10s';
begin;
create temporary table pn_new (n serial, category text, q text, opts jsonb, ans_idx int, exp text) on commit drop;
insert into pn_new (category, q, opts, ans_idx, exp) values
('Oncology · Cancer Biology & Epidemiology', 'Cancer is best defined as', '["Uncontrolled growth of abnormal cells that can invade nearby tissue and spread to distant sites", "Any swelling in the body", "Normal ageing of tissues", "An infection caused by bacteria"]'::jsonb, 0, '✔ Uncontrolled growth of abnormal cells that can invade nearby tissue and spread to distant sites: Invasion and metastasis distinguish malignant from benign tumours.

Why the other options are wrong:
✘ Any swelling in the body: Many swellings are inflammatory or benign.
✘ An infection caused by bacteria: Cancer is a disease of abnormal cell growth, although some infections can trigger it.
✘ Normal ageing of tissues: Ageing raises risk but is not cancer itself.'),
('Oncology · Cancer Biology & Epidemiology', 'Which feature is typical of a BENIGN tumour?', '["It is encapsulated, grows slowly and does not metastasise", "It invades surrounding tissue", "It spreads through blood and lymph", "Its cells are poorly differentiated"]'::jsonb, 0, '✔ It is encapsulated, grows slowly and does not metastasise: Benign tumours can still cause harm by pressure (e.g. in the skull).

Why the other options are wrong:
✘ It invades surrounding tissue: A malignant feature.
✘ It spreads through blood and lymph: A malignant feature.
✘ Its cells are poorly differentiated: A malignant feature.'),
('Oncology · Cancer Biology & Epidemiology', 'A malignant tumour arising from epithelial tissue is called a', '["Sarcoma", "Carcinoma", "Leukaemia", "Lymphoma"]'::jsonb, 1, '✔ Carcinoma: Most adult cancers (breast, lung, colon, cervix) are carcinomas.

Why the other options are wrong:
✘ Sarcoma: Arises from connective tissue such as bone or muscle.
✘ Lymphoma: Arises from lymphoid tissue.
✘ Leukaemia: Arises from blood-forming cells in the bone marrow.'),
('Oncology · Cancer Biology & Epidemiology', 'A malignant tumour of bone is an example of a', '["Melanoma", "Sarcoma", "Adenoma", "Carcinoma"]'::jsonb, 1, '✔ Sarcoma: Sarcomas arise from mesenchymal (connective) tissue, e.g. osteosarcoma.

Why the other options are wrong:
✘ Carcinoma: Epithelial origin.
✘ Adenoma: A benign glandular tumour.
✘ Melanoma: Arises from pigment cells.'),
('Oncology · Cancer Biology & Epidemiology', 'Genes that normally stop cell division and whose loss allows cancer to develop are called', '["Enzymes", "Antigens", "Tumour suppressor genes (e.g. p53, BRCA1)", "Oncogenes"]'::jsonb, 2, '✔ Tumour suppressor genes (e.g. p53, BRCA1): Both copies usually need to be damaged before control is lost.

Why the other options are wrong:
✘ Oncogenes: Mutated growth-promoting genes that act like a stuck accelerator.
✘ Antigens: Not genes.
✘ Enzymes: Not genes.'),
('Oncology · Cancer Biology & Epidemiology', 'The commonest cancer among women in Nigeria is', '["Ovarian cancer", "Breast cancer", "Skin cancer", "Lung cancer"]'::jsonb, 1, '✔ Breast cancer: Cervical cancer is second. Many women present late, at stage III or IV.

Why the other options are wrong:
✘ Lung cancer: Less common in Nigerian women.
✘ Ovarian cancer: Less common.
✘ Skin cancer: Less common.'),
('Oncology · Cancer Biology & Epidemiology', 'The commonest cancer among men in Nigeria is', '["Breast cancer", "Prostate cancer", "Cervical cancer", "Thyroid cancer"]'::jsonb, 1, '✔ Prostate cancer: Liver cancer (linked to hepatitis B and C) and colorectal cancer are also common.

Why the other options are wrong:
✘ Breast cancer: Rare in men.
✘ Cervical cancer: Occurs only in women.
✘ Thyroid cancer: Less common.'),
('Oncology · Cancer Biology & Epidemiology', 'Which infection is linked with liver cancer (hepatocellular carcinoma)?', '["Hepatitis B virus", "Human papillomavirus", "Epstein–Barr virus", "Helicobacter pylori"]'::jsonb, 0, '✔ Hepatitis B virus: Hepatitis B vaccination at birth is a cancer-prevention measure; aflatoxin in mouldy grains adds to the risk.

Why the other options are wrong:
✘ Human papillomavirus: Linked with cervical and anogenital cancers.
✘ Helicobacter pylori: Linked with stomach cancer.
✘ Epstein–Barr virus: Linked with Burkitt lymphoma and nasopharyngeal cancer.'),
('Oncology · Cancer Biology & Epidemiology', 'Burkitt lymphoma, common in children in malaria areas, is linked with', '["Epstein–Barr virus", "HIV only", "Hepatitis B virus", "Schistosoma haematobium"]'::jsonb, 0, '✔ Epstein–Barr virus: It often presents as a fast-growing jaw or abdominal mass and responds well to chemotherapy.

Why the other options are wrong:
✘ Hepatitis B virus: Linked with liver cancer.
✘ HIV only: HIV raises lymphoma risk but EBV is the classic link.
✘ Schistosoma haematobium: Linked with bladder cancer.'),
('Oncology · Cancer Biology & Epidemiology', 'Chronic infection with Schistosoma haematobium increases the risk of', '["Prostate cancer", "Breast cancer", "Squamous cell carcinoma of the bladder", "Leukaemia"]'::jsonb, 2, '✔ Squamous cell carcinoma of the bladder: Treat schistosomiasis with praziquantel and avoid infected water.

Why the other options are wrong:
✘ Breast cancer: Not related.
✘ Leukaemia: Not related.
✘ Prostate cancer: Not related.'),
('Oncology · Cancer Biology & Epidemiology', 'Kaposi sarcoma is most strongly associated with', '["Alcohol", "HIV infection with human herpesvirus 8", "Sunlight", "Smoking"]'::jsonb, 1, '✔ HIV infection with human herpesvirus 8: It presents as purple skin and mouth lesions; antiretroviral therapy is the cornerstone of treatment.

Why the other options are wrong:
✘ Smoking: Not the main link.
✘ Alcohol: Not the main link.
✘ Sunlight: Linked with skin cancers such as melanoma.'),
('Oncology · Cancer Biology & Epidemiology', 'In TNM staging, the letter N describes', '["Distant metastasis", "Size of the primary tumour", "Number of chemotherapy cycles", "Spread to regional lymph nodes"]'::jsonb, 3, '✔ Spread to regional lymph nodes: T is the size/extent of the primary tumour and M is distant metastasis.

Why the other options are wrong:
✘ Size of the primary tumour: That is T.
✘ Distant metastasis: That is M.
✘ Number of chemotherapy cycles: Not part of staging.'),
('Oncology · Cancer Biology & Epidemiology', 'Grading of a tumour describes', '["How far the cancer has spread", "The number of tumours", "How abnormal (poorly differentiated) the cells look under the microscope", "The patient''s age"]'::jsonb, 2, '✔ How abnormal (poorly differentiated) the cells look under the microscope: High-grade tumours grow faster. Staging describes how far the cancer has spread.

Why the other options are wrong:
✘ How far the cancer has spread: That is staging.
✘ The patient''s age: Not grading.
✘ The number of tumours: Not grading.'),
('Oncology · Cancer Biology & Epidemiology', 'Which is a CAUTION warning sign of cancer?', '["Mild headache after a long day", "Hunger before meals", "A sore that does not heal", "A common cold lasting 3 days"]'::jsonb, 2, '✔ A sore that does not heal: CAUTION: Change in bowel or bladder habit, A sore that does not heal, Unusual bleeding or discharge, Thickening or lump, Indigestion or difficulty swallowing, Obvious change in a wart or mole, Nagging cough or hoarseness.

Why the other options are wrong:
✘ A common cold lasting 3 days: Self-limiting.
✘ Hunger before meals: Normal.
✘ Mild headache after a long day: Usually benign.'),
('Oncology · Cancer Biology & Epidemiology', 'The most important preventable cause of cancer worldwide is', '["Tobacco use", "Physical activity", "Drinking water", "Mobile phone use"]'::jsonb, 0, '✔ Tobacco use: It causes cancers of the lung, mouth, throat, oesophagus, bladder, cervix and more.

Why the other options are wrong:
✘ Mobile phone use: No proven link.
✘ Drinking water: Safe water is not a cause.
✘ Physical activity: Protective, not a cause.'),
('Oncology · Cancer Biology & Epidemiology', 'Metastasis most commonly occurs through', '["The air", "Lymphatic and blood vessels", "Urine only", "Skin contact with others"]'::jsonb, 1, '✔ Lymphatic and blood vessels: Breast cancer often spreads to bone, lung, liver and brain; prostate cancer to bone.

Why the other options are wrong:
✘ Skin contact with others: Cancer is not contagious this way.
✘ The air: Not a route.
✘ Urine only: Not a usual route.'),
('Oncology · Cancer Biology & Epidemiology', 'The Nigerian national cancer control plan emphasises', '["Prevention, early detection, treatment, palliative care and cancer registration", "Treatment in private hospitals only", "Traditional medicine as first-line treatment", "Only surgery"]'::jsonb, 0, '✔ Prevention, early detection, treatment, palliative care and cancer registration: Population-based registries provide data for planning.

Why the other options are wrong:
✘ Treatment in private hospitals only: Not the plan.
✘ Only surgery: Too narrow.
✘ Traditional medicine as first-line treatment: Not the plan.'),
('Oncology · Prevention, Screening & Diagnosis', 'Vaccination of girls aged 9–14 years against HPV is an example of', '["Palliative care", "Primary prevention of cervical cancer", "Tertiary prevention", "Secondary prevention"]'::jsonb, 1, '✔ Primary prevention of cervical cancer: Primary prevention stops cancer from developing. Nigeria introduced HPV vaccine into routine immunisation in 2023.

Why the other options are wrong:
✘ Secondary prevention: Screening to detect early disease.
✘ Tertiary prevention: Limiting disability after disease.
✘ Palliative care: Care for incurable disease.'),
('Oncology · Prevention, Screening & Diagnosis', 'Screening tests such as mammography and VIA are examples of', '["Tertiary prevention", "Secondary prevention (early detection)", "Primary prevention", "Curative treatment"]'::jsonb, 1, '✔ Secondary prevention (early detection): They find disease early when treatment is more successful.

Why the other options are wrong:
✘ Primary prevention: Prevents disease from starting.
✘ Tertiary prevention: Rehabilitation after disease.
✘ Curative treatment: Screening does not treat.'),
('Oncology · Prevention, Screening & Diagnosis', 'The best time for breast self-examination in a menstruating woman is', '["About a week after the start of menstruation, when the breasts are least tender and lumpy", "Just before menstruation", "Only once a year", "During menstruation"]'::jsonb, 0, '✔ About a week after the start of menstruation, when the breasts are least tender and lumpy: Postmenopausal women choose the same date each month.

Why the other options are wrong:
✘ During menstruation: Breasts may be tender and swollen.
✘ Just before menstruation: Breasts are lumpy and tender.
✘ Only once a year: Monthly breast awareness is advised.'),
('Oncology · Prevention, Screening & Diagnosis', 'The definitive way to confirm a diagnosis of cancer is', '["Clinical examination alone", "Biopsy with histological examination", "Full blood count", "Ultrasound scan"]'::jsonb, 1, '✔ Biopsy with histological examination: Imaging and tumour markers support the diagnosis but cannot confirm it.

Why the other options are wrong:
✘ Ultrasound scan: Shows a mass but not its cells.
✘ Full blood count: Not diagnostic of solid tumours.
✘ Clinical examination alone: Not conclusive.'),
('Oncology · Prevention, Screening & Diagnosis', 'Which tumour marker is used to monitor prostate cancer?', '["Prostate-specific antigen (PSA)", "Alpha-fetoprotein", "CEA only for breast cancer", "CA-125"]'::jsonb, 0, '✔ Prostate-specific antigen (PSA): A raised PSA needs further assessment because infection and benign enlargement can also raise it.

Why the other options are wrong:
✘ CA-125: Used for ovarian cancer.
✘ Alpha-fetoprotein: Used for liver and germ-cell tumours.
✘ CEA only for breast cancer: CEA is mainly used for colorectal cancer.'),
('Oncology · Prevention, Screening & Diagnosis', 'CA-125 is mainly used in the monitoring of', '["Liver cancer", "Prostate cancer", "Ovarian cancer", "Colorectal cancer"]'::jsonb, 2, '✔ Ovarian cancer: It is non-specific and can rise in endometriosis and pelvic inflammation.

Why the other options are wrong:
✘ Prostate cancer: Uses PSA.
✘ Liver cancer: Uses AFP.
✘ Colorectal cancer: Uses CEA.'),
('Oncology · Prevention, Screening & Diagnosis', 'Alpha-fetoprotein (AFP) is raised in', '["Hepatocellular carcinoma and some germ-cell tumours", "Cervical cancer", "Leukaemia", "Breast cancer"]'::jsonb, 0, '✔ Hepatocellular carcinoma and some germ-cell tumours: It is used with ultrasound to screen high-risk people with chronic hepatitis B.

Why the other options are wrong:
✘ Breast cancer: Not typical.
✘ Cervical cancer: Not typical.
✘ Leukaemia: Not typical.'),
('Oncology · Prevention, Screening & Diagnosis', 'Fine-needle aspiration cytology (FNAC) is commonly used to', '["Measure tumour markers", "Sample cells from a palpable lump such as a breast or thyroid nodule", "Treat cancer", "Remove the whole tumour"]'::jsonb, 1, '✔ Sample cells from a palpable lump such as a breast or thyroid nodule: It is quick and done in the clinic; a core biopsy gives tissue architecture.

Why the other options are wrong:
✘ Treat cancer: It is diagnostic.
✘ Remove the whole tumour: That is excision.
✘ Measure tumour markers: That is a blood test.'),
('Oncology · Prevention, Screening & Diagnosis', 'Screening for colorectal cancer may use', '["Urine dipstick", "Chest X-ray", "Faecal occult blood test or colonoscopy", "Pap smear"]'::jsonb, 2, '✔ Faecal occult blood test or colonoscopy: Polyps found at colonoscopy can be removed before they become cancer.

Why the other options are wrong:
✘ Chest X-ray: Not for bowel cancer.
✘ Pap smear: For cervical cancer.
✘ Urine dipstick: Not for bowel cancer.'),
('Oncology · Prevention, Screening & Diagnosis', 'Which advice reduces cancer risk?', '["Eat more processed and smoked meat", "Use skin-lightening creams with mercury", "Store grains in damp conditions", "Avoid tobacco, limit alcohol, eat fruit, vegetables and fibre, stay active and keep a healthy weight"]'::jsonb, 3, '✔ Avoid tobacco, limit alcohol, eat fruit, vegetables and fibre, stay active and keep a healthy weight: These lifestyle measures prevent many cancers.

Why the other options are wrong:
✘ Eat more processed and smoked meat: Increases colorectal cancer risk.
✘ Store grains in damp conditions: Encourages aflatoxin, which causes liver cancer.
✘ Use skin-lightening creams with mercury: Harmful to skin and kidneys.'),
('Oncology · Prevention, Screening & Diagnosis', 'A patient asks the nurse to explain what "remission" means. The best answer is', '["Treatment has failed", "The cancer is definitely cured", "The signs and symptoms of cancer have reduced or disappeared, although cancer may return", "The cancer has spread"]'::jsonb, 2, '✔ The signs and symptoms of cancer have reduced or disappeared, although cancer may return: Complete remission means no detectable disease; partial means it has shrunk.

Why the other options are wrong:
✘ The cancer has spread: That is progression or metastasis.
✘ The cancer is definitely cured: Not the same as cure.
✘ Treatment has failed: The opposite.'),
('Oncology · Prevention, Screening & Diagnosis', 'The ECOG performance status scale is used to', '["Stage the cancer", "Grade the cells", "Grade how well a patient can carry out daily activities (0 fully active to 4 completely disabled)", "Measure pain"]'::jsonb, 2, '✔ Grade how well a patient can carry out daily activities (0 fully active to 4 completely disabled): It helps decide whether a patient can tolerate chemotherapy.

Why the other options are wrong:
✘ Stage the cancer: That is TNM.
✘ Grade the cells: That is histological grading.
✘ Measure pain: Use a pain scale.'),
('Oncology · Prevention, Screening & Diagnosis', 'Before a patient has a CT scan with contrast, the nurse should check', '["Visual acuity", "Hearing test results", "Allergy to contrast, kidney function and fasting instructions", "Bone density"]'::jsonb, 2, '✔ Allergy to contrast, kidney function and fasting instructions: Contrast can cause allergic reactions and kidney injury.

Why the other options are wrong:
✘ Hearing test results: Not relevant.
✘ Visual acuity: Not relevant.
✘ Bone density: Not relevant.'),
('Oncology · Prevention, Screening & Diagnosis', 'Breaking bad news about a cancer diagnosis is best done using', '["A telephone call to the patient at work", "Telling only the relatives and hiding it from the patient", "A structured approach such as SPIKES in a private setting, finding out what the patient knows and wants to know", "Using complicated medical words"]'::jsonb, 2, '✔ A structured approach such as SPIKES in a private setting, finding out what the patient knows and wants to know: SPIKES: Setting, Perception, Invitation, Knowledge, Emotions, Strategy/summary.

Why the other options are wrong:
✘ A telephone call to the patient at work: Should be face-to-face and private.
✘ Telling only the relatives and hiding it from the patient: The patient has a right to information.
✘ Using complicated medical words: Use clear simple language.'),
('Oncology · Chemotherapy & Safe Handling', 'Chemotherapy drugs mainly damage', '["Only nerve cells", "Only cancer cells", "Rapidly dividing cells, both cancerous and normal", "Only slowly growing cells"]'::jsonb, 2, '✔ Rapidly dividing cells, both cancerous and normal: Normal fast-dividing cells in bone marrow, gut lining and hair follicles cause the common side effects.

Why the other options are wrong:
✘ Only cancer cells: They also affect healthy cells.
✘ Only slowly growing cells: Fast-dividing cells are most affected.
✘ Only nerve cells: Not mainly.'),
('Oncology · Chemotherapy & Safe Handling', 'Chemotherapy given after surgery to destroy any remaining microscopic cancer is called', '["Palliative chemotherapy", "Neoadjuvant chemotherapy", "Adjuvant chemotherapy", "Prophylactic surgery"]'::jsonb, 2, '✔ Adjuvant chemotherapy: Neoadjuvant is given before surgery to shrink the tumour; palliative aims to control symptoms.

Why the other options are wrong:
✘ Neoadjuvant chemotherapy: Given before surgery.
✘ Palliative chemotherapy: Aims to relieve symptoms.
✘ Prophylactic surgery: Not chemotherapy.'),
('Oncology · Chemotherapy & Safe Handling', 'The body surface area (BSA) is used in oncology mainly to', '["Calculate chemotherapy doses", "Stage the cancer", "Measure tumour size", "Assess nutrition only"]'::jsonb, 0, '✔ Calculate chemotherapy doses: BSA is calculated from height and weight; always check the dose with a second nurse.

Why the other options are wrong:
✘ Measure tumour size: Not its use.
✘ Assess nutrition only: Not mainly.
✘ Stage the cancer: Not its use.'),
('Oncology · Chemotherapy & Safe Handling', 'Before each cycle of chemotherapy, which blood result must be checked?', '["Blood group only", "Full blood count, especially neutrophils and platelets", "Serum cholesterol", "Blood glucose only"]'::jsonb, 1, '✔ Full blood count, especially neutrophils and platelets: Chemotherapy is usually delayed if neutrophils are below about 1.0–1.5 × 10⁹/L or platelets below about 100 × 10⁹/L.

Why the other options are wrong:
✘ Blood group only: Not enough.
✘ Serum cholesterol: Not routinely needed.
✘ Blood glucose only: Not enough.'),
('Oncology · Chemotherapy & Safe Handling', 'The neutrophil count usually reaches its lowest point (nadir) after chemotherapy at about', '["The same day", "1 hour", "6 months", "7–14 days"]'::jsonb, 3, '✔ 7–14 days: This is when infection risk is highest; teach patients to report fever at once.

Why the other options are wrong:
✘ 1 hour: Too early.
✘ 6 months: Too late.
✘ The same day: Too early.'),
('Oncology · Chemotherapy & Safe Handling', 'A drug that causes severe tissue damage if it leaks out of the vein is called', '["A diuretic", "An irritant only", "An antiemetic", "A vesicant (e.g. doxorubicin, vincristine)"]'::jsonb, 3, '✔ A vesicant (e.g. doxorubicin, vincristine): Vesicants are given through a free-flowing line or central line with frequent checks for blood return.

Why the other options are wrong:
✘ An irritant only: Causes pain but not tissue necrosis.
✘ An antiemetic: Prevents vomiting.
✘ A diuretic: Increases urine.'),
('Oncology · Chemotherapy & Safe Handling', 'During a vesicant infusion the patient complains of burning and swelling at the cannula site. The FIRST action is to', '["Remove the cannula and apply a tight bandage", "Flush the line with saline under pressure", "Increase the infusion rate to finish quickly", "Stop the infusion immediately, leave the cannula in place and aspirate any drug"]'::jsonb, 3, '✔ Stop the infusion immediately, leave the cannula in place and aspirate any drug: Then follow the extravasation protocol (antidote, cold or warm compress depending on the drug), mark the area, inform the doctor and document.

Why the other options are wrong:
✘ Flush the line with saline under pressure: Pushes more drug into the tissue.
✘ Increase the infusion rate to finish quickly: Increases damage.
✘ Remove the cannula and apply a tight bandage: Lose the chance to aspirate the drug.'),
('Oncology · Chemotherapy & Safe Handling', 'Cisplatin can cause damage to the', '["Kidneys and hearing (nephrotoxicity and ototoxicity)", "Hair only", "Skin colour only", "Teeth"]'::jsonb, 0, '✔ Kidneys and hearing (nephrotoxicity and ototoxicity): Give pre- and post-hydration, monitor urine output, creatinine, magnesium and hearing.

Why the other options are wrong:
✘ Hair only: Not its main toxicity.
✘ Skin colour only: Not its main toxicity.
✘ Teeth: Not its toxicity.'),
('Oncology · Chemotherapy & Safe Handling', 'Doxorubicin''s important dose-limiting long-term toxicity is', '["Hearing loss", "Peripheral neuropathy", "Cardiotoxicity (heart failure)", "Haemorrhagic cystitis"]'::jsonb, 2, '✔ Cardiotoxicity (heart failure): A cumulative lifetime dose limit applies; check heart function (echo) before and during treatment. It also turns urine red for 1–2 days.

Why the other options are wrong:
✘ Hearing loss: Linked with cisplatin.
✘ Haemorrhagic cystitis: Linked with cyclophosphamide.
✘ Peripheral neuropathy: Linked with vincristine.'),
('Oncology · Chemotherapy & Safe Handling', 'Mesna is given with cyclophosphamide or ifosfamide to prevent', '["Heart failure", "Hearing loss", "Haemorrhagic cystitis", "Hair loss"]'::jsonb, 2, '✔ Haemorrhagic cystitis: Encourage high fluid intake and frequent voiding as well.

Why the other options are wrong:
✘ Hair loss: Mesna does not prevent this.
✘ Hearing loss: Not its role.
✘ Heart failure: Not its role.'),
('Oncology · Chemotherapy & Safe Handling', 'Vincristine must NEVER be given by which route?', '["Through a central line", "Through a peripheral cannula", "Intrathecal (into the spinal fluid), because it is fatal", "Intravenous"]'::jsonb, 2, '✔ Intrathecal (into the spinal fluid), because it is fatal: It is given IV only, usually as a small bag infusion, and labelled "For intravenous use only — fatal if given by other routes".

Why the other options are wrong:
✘ Intravenous: Its correct route.
✘ Through a central line: Acceptable for IV use.
✘ Through a peripheral cannula: Acceptable with checks.'),
('Oncology · Chemotherapy & Safe Handling', 'Peripheral neuropathy (tingling and numbness of fingers and toes) is a common side effect of', '["Mesna", "Folic acid", "Vincristine, paclitaxel and oxaliplatin", "Ondansetron"]'::jsonb, 2, '✔ Vincristine, paclitaxel and oxaliplatin: Assess before each dose; protect hands and feet from injury and cold (oxaliplatin).

Why the other options are wrong:
✘ Mesna: Not a cause.
✘ Ondansetron: Not a cause.
✘ Folic acid: Not a cause.'),
('Oncology · Chemotherapy & Safe Handling', 'Methotrexate toxicity is reduced by giving', '["Protamine", "Vitamin K", "Naloxone", "Folinic acid (leucovorin rescue)"]'::jsonb, 3, '✔ Folinic acid (leucovorin rescue): Timing is crucial. Also keep urine alkaline and avoid NSAIDs and co-trimoxazole, which slow excretion.

Why the other options are wrong:
✘ Vitamin K: Reverses warfarin.
✘ Naloxone: Reverses opioids.
✘ Protamine: Reverses heparin.'),
('Oncology · Chemotherapy & Safe Handling', 'When preparing cytotoxic drugs, the nurse should', '["Expel air from the syringe into the room", "Allow pregnant staff to prepare them routinely", "Prepare them on an open ward table without gloves", "Use a biological safety cabinet with gown, double chemotherapy gloves, eye protection and a closed system where available"]'::jsonb, 3, '✔ Use a biological safety cabinet with gown, double chemotherapy gloves, eye protection and a closed system where available: Cytotoxics can be absorbed through skin and inhaled.

Why the other options are wrong:
✘ Prepare them on an open ward table without gloves: Unsafe exposure.
✘ Expel air from the syringe into the room: Creates aerosols.
✘ Allow pregnant staff to prepare them routinely: Pregnant staff should avoid handling.'),
('Oncology · Chemotherapy & Safe Handling', 'A cytotoxic drug spills on the floor. The nurse should', '["Wipe it with a dry cloth without gloves", "Leave it for the cleaner to mop", "Pour water on it and leave it to dry", "Use the cytotoxic spill kit wearing full PPE, contain from the outside in, and dispose of waste in labelled cytotoxic bins"]'::jsonb, 3, '✔ Use the cytotoxic spill kit wearing full PPE, contain from the outside in, and dispose of waste in labelled cytotoxic bins: Then clean the area and report the incident.

Why the other options are wrong:
✘ Wipe it with a dry cloth without gloves: Unsafe exposure.
✘ Leave it for the cleaner to mop: Spreads contamination.
✘ Pour water on it and leave it to dry: Spreads the drug.'),
('Oncology · Chemotherapy & Safe Handling', 'For 48 hours after chemotherapy, the patient''s body fluids should be handled', '["With gloves and apron, and the toilet flushed twice with the lid down", "Only by the patient''s children", "Without any precautions", "By boiling them"]'::jsonb, 0, '✔ With gloves and apron, and the toilet flushed twice with the lid down: Excreta may contain active drug.

Why the other options are wrong:
✘ Without any precautions: Fluids may contain drug.
✘ Only by the patient''s children: Children should not be exposed.
✘ By boiling them: Not required.'),
('Oncology · Chemotherapy & Safe Handling', 'A patient asks why he must sign consent before chemotherapy. The nurse explains that', '["He has a right to know the aims, benefits, risks, side effects and alternatives before agreeing", "Signing guarantees a cure", "Consent removes the nurse''s responsibility", "Consent is needed only for surgery"]'::jsonb, 0, '✔ He has a right to know the aims, benefits, risks, side effects and alternatives before agreeing: Informed consent respects autonomy.

Why the other options are wrong:
✘ Signing guarantees a cure: No treatment guarantees cure.
✘ Consent is needed only for surgery: Required for chemotherapy too.
✘ Consent removes the nurse''s responsibility: It does not.'),
('Oncology · Chemotherapy & Safe Handling', 'Hair loss from chemotherapy is usually', '["Temporary, with regrowth starting a few weeks after treatment ends", "A sign that treatment has failed", "Painful in all patients", "Permanent in all cases"]'::jsonb, 0, '✔ Temporary, with regrowth starting a few weeks after treatment ends: Prepare the patient beforehand; offer scarves or wigs and gentle hair care.

Why the other options are wrong:
✘ Permanent in all cases: Usually reversible.
✘ Painful in all patients: Usually painless, though the scalp may tingle.
✘ A sign that treatment has failed: Not related to response.'),
('Oncology · Radiotherapy, Surgery & Other Treatments', 'External beam radiotherapy works mainly by', '["Cutting out the tumour", "Making the patient radioactive", "Damaging the DNA of cancer cells so they cannot divide", "Boosting the immune system"]'::jsonb, 2, '✔ Damaging the DNA of cancer cells so they cannot divide: It is given in fractions to allow normal tissue to recover between doses.

Why the other options are wrong:
✘ Making the patient radioactive: External beam does not make the patient radioactive.
✘ Boosting the immune system: Not its mechanism.
✘ Cutting out the tumour: That is surgery.'),
('Oncology · Radiotherapy, Surgery & Other Treatments', 'Skin care for a patient receiving radiotherapy includes', '["Apply adhesive tape to the treated skin", "Scrub the area to remove the marks", "Wash gently with lukewarm water and mild soap, pat dry, wear loose cotton clothing and avoid sun, heat and perfumed creams on the area", "Apply hot water bottles to the area"]'::jsonb, 2, '✔ Wash gently with lukewarm water and mild soap, pat dry, wear loose cotton clothing and avoid sun, heat and perfumed creams on the area: Do not wash off skin markings.

Why the other options are wrong:
✘ Apply hot water bottles to the area: Causes burns.
✘ Scrub the area to remove the marks: Marks guide treatment.
✘ Apply adhesive tape to the treated skin: Damages fragile skin.'),
('Oncology · Radiotherapy, Surgery & Other Treatments', 'A patient with a sealed radioactive implant (brachytherapy) is nursed using the principles of', '["Barrier nursing only", "Reverse barrier only", "Isolation for infection control", "Time, distance and shielding"]'::jsonb, 3, '✔ Time, distance and shielding: Limit time near the patient, keep maximum distance and use lead shields; pregnant staff and children should not visit.

Why the other options are wrong:
✘ Isolation for infection control: Radiation protection, not infection.
✘ Barrier nursing only: Not the principle.
✘ Reverse barrier only: Not the principle.'),
('Oncology · Radiotherapy, Surgery & Other Treatments', 'A dislodged radioactive source found in the bed should be', '["Thrown in the general waste bin", "Picked up with bare hands and returned to the doctor", "Picked up with long-handled forceps and placed in the lead container, then reported", "Left until the patient is discharged"]'::jsonb, 2, '✔ Picked up with long-handled forceps and placed in the lead container, then reported: Never touch it with hands.

Why the other options are wrong:
✘ Picked up with bare hands and returned to the doctor: Dangerous exposure.
✘ Thrown in the general waste bin: Dangerous.
✘ Left until the patient is discharged: Prolongs exposure.'),
('Oncology · Radiotherapy, Surgery & Other Treatments', 'A common late effect of radiotherapy to the head and neck is', '["Dry mouth (xerostomia) and dental decay", "Hair growth on the face", "Improved taste", "Increased appetite"]'::jsonb, 0, '✔ Dry mouth (xerostomia) and dental decay: Dental check before treatment, fluoride, frequent sips of water and saliva substitutes help.

Why the other options are wrong:
✘ Hair growth on the face: Not typical.
✘ Increased appetite: Not typical.
✘ Improved taste: Taste usually worsens.'),
('Oncology · Radiotherapy, Surgery & Other Treatments', 'Tamoxifen is used in the treatment of', '["Prostate cancer as first choice", "Leukaemia", "Hormone (oestrogen) receptor-positive breast cancer", "Liver cancer"]'::jsonb, 2, '✔ Hormone (oestrogen) receptor-positive breast cancer: It blocks oestrogen receptors. Side effects include hot flushes and a small risk of DVT and endometrial cancer.

Why the other options are wrong:
✘ Prostate cancer as first choice: Uses androgen deprivation.
✘ Leukaemia: Not its use.
✘ Liver cancer: Not its use.'),
('Oncology · Radiotherapy, Surgery & Other Treatments', 'Trastuzumab (Herceptin) is effective only in breast cancers that', '["Occur in men only", "Are HER2-positive", "Have spread to bone only", "Are oestrogen-receptor positive only"]'::jsonb, 1, '✔ Are HER2-positive: It is a targeted monoclonal antibody; monitor heart function.

Why the other options are wrong:
✘ Are oestrogen-receptor positive only: That is for hormone therapy.
✘ Have spread to bone only: Not the selection criterion.
✘ Occur in men only: Not the criterion.'),
('Oncology · Radiotherapy, Surgery & Other Treatments', 'Imatinib transformed the treatment of', '["Chronic myeloid leukaemia (Philadelphia chromosome positive)", "Breast cancer", "Cervical cancer", "Prostate cancer"]'::jsonb, 0, '✔ Chronic myeloid leukaemia (Philadelphia chromosome positive): It is an oral tyrosine kinase inhibitor taken daily.

Why the other options are wrong:
✘ Cervical cancer: Not its use.
✘ Prostate cancer: Not its use.
✘ Breast cancer: Not its use.'),
('Oncology · Radiotherapy, Surgery & Other Treatments', 'After a modified radical mastectomy with axillary clearance, the nurse should teach the patient to', '["Carry heavy loads with the affected arm", "Allow cannulation on that arm freely", "Keep the arm completely still for 3 months", "Avoid injections, BP measurements and blood tests on the affected arm and do arm exercises"]'::jsonb, 3, '✔ Avoid injections, BP measurements and blood tests on the affected arm and do arm exercises: This reduces lymphoedema and stiffness.

Why the other options are wrong:
✘ Keep the arm completely still for 3 months: Causes stiffness.
✘ Carry heavy loads with the affected arm: Increases lymphoedema risk.
✘ Allow cannulation on that arm freely: Increases risk of infection and lymphoedema.'),
('Oncology · Radiotherapy, Surgery & Other Treatments', 'After a laryngectomy, the patient breathes through a', '["Mouth as before", "Nasal cannula only", "Permanent tracheal stoma", "Gastrostomy tube"]'::jsonb, 2, '✔ Permanent tracheal stoma: Keep it covered with a stoma bib, humidify the air and teach alternative communication.

Why the other options are wrong:
✘ Nasal cannula only: The airway is no longer connected to the nose.
✘ Mouth as before: The upper airway is separated.
✘ Gastrostomy tube: That is for feeding.'),
('Oncology · Radiotherapy, Surgery & Other Treatments', 'Bone marrow (stem cell) transplant patients are nursed in protective isolation because', '["They are radioactive", "They are infectious to others", "They need complete silence", "Their immune system is severely suppressed and they are at very high risk of infection"]'::jsonb, 3, '✔ Their immune system is severely suppressed and they are at very high risk of infection: Strict hand hygiene, filtered air and food safety are essential.

Why the other options are wrong:
✘ They are infectious to others: Not usually.
✘ They are radioactive: Not radioactive.
✘ They need complete silence: Not the reason.'),
('Oncology · Radiotherapy, Surgery & Other Treatments', 'Immunotherapy drugs such as checkpoint inhibitors can cause', '["Immune-related side effects such as colitis, pneumonitis, hepatitis and thyroid problems", "Radioactivity", "No side effects at all", "Only hair loss"]'::jsonb, 0, '✔ Immune-related side effects such as colitis, pneumonitis, hepatitis and thyroid problems: Report new diarrhoea or breathlessness early; steroids are used to treat them.

Why the other options are wrong:
✘ No side effects at all: They have important side effects.
✘ Only hair loss: Not typical.
✘ Radioactivity: Not radioactive.'),
('Oncology · Radiotherapy, Surgery & Other Treatments', 'Which goal describes curative cancer treatment?', '["To delay diagnosis", "To eliminate all cancer so the patient lives free of disease", "To relieve pain only", "To make the tumour larger before surgery"]'::jsonb, 1, '✔ To eliminate all cancer so the patient lives free of disease: Palliative treatment aims to control symptoms and improve quality of life.

Why the other options are wrong:
✘ To relieve pain only: That is palliative.
✘ To delay diagnosis: Not a goal.
✘ To make the tumour larger before surgery: Not a goal.'),
('Oncology · Side Effects & Symptom Management', 'A patient on chemotherapy has a temperature of 38.3 °C and a neutrophil count of 0.4 × 10⁹/L. The nurse recognises', '["Malaria needing only oral treatment at home", "Febrile neutropenia, a medical emergency needing IV broad-spectrum antibiotics within 1 hour", "Dehydration only", "A normal reaction that needs only paracetamol"]'::jsonb, 1, '✔ Febrile neutropenia, a medical emergency needing IV broad-spectrum antibiotics within 1 hour: Take blood cultures first but do not delay antibiotics. Sepsis can kill quickly in neutropenic patients.

Why the other options are wrong:
✘ A normal reaction that needs only paracetamol: Dangerous delay.
✘ Malaria needing only oral treatment at home: Must be treated as neutropenic sepsis first.
✘ Dehydration only: Fever with neutropenia means infection until proven otherwise.'),
('Oncology · Side Effects & Symptom Management', 'Which action is APPROPRIATE for a neutropenic patient?', '["Strict hand hygiene, a single room if possible and avoiding raw or undercooked food", "Rectal temperatures and suppositories", "Visitors with colds allowed freely", "Fresh flowers and potted plants in the room"]'::jsonb, 0, '✔ Strict hand hygiene, a single room if possible and avoiding raw or undercooked food: These reduce exposure to infection.

Why the other options are wrong:
✘ Rectal temperatures and suppositories: Can cause mucosal injury and infection.
✘ Fresh flowers and potted plants in the room: May carry fungi and bacteria.
✘ Visitors with colds allowed freely: Increases infection risk.'),
('Oncology · Side Effects & Symptom Management', 'A patient with a platelet count of 15 × 10⁹/L should be taught to', '["Use dental floss vigorously", "Blow the nose forcefully", "Use a soft toothbrush and electric razor and avoid aspirin, NSAIDs and IM injections", "Take aspirin for pain"]'::jsonb, 2, '✔ Use a soft toothbrush and electric razor and avoid aspirin, NSAIDs and IM injections: These reduce bleeding risk. Report nosebleeds, bruising, black stools or blood in urine.

Why the other options are wrong:
✘ Use dental floss vigorously: May cause gum bleeding.
✘ Take aspirin for pain: Impairs platelet function.
✘ Blow the nose forcefully: Can cause nosebleeds.'),
('Oncology · Side Effects & Symptom Management', 'The serotonin (5-HT3) antagonist commonly used to prevent chemotherapy-induced nausea is', '["Morphine", "Furosemide", "Atropine", "Ondansetron"]'::jsonb, 3, '✔ Ondansetron: It is often combined with dexamethasone, and with aprepitant for highly emetogenic drugs such as cisplatin.

Why the other options are wrong:
✘ Morphine: An analgesic that can cause nausea.
✘ Furosemide: A diuretic.
✘ Atropine: An anticholinergic, not first-line here.'),
('Oncology · Side Effects & Symptom Management', 'Anticipatory nausea and vomiting before chemotherapy starts is best managed with', '["Good antiemetic control from the first cycle, relaxation techniques and a short-acting anxiolytic such as lorazepam", "Stopping all antiemetics", "Giving more chemotherapy", "Telling the patient it is imaginary"]'::jsonb, 0, '✔ Good antiemetic control from the first cycle, relaxation techniques and a short-acting anxiolytic such as lorazepam: It is a learned response to previous bad experiences.

Why the other options are wrong:
✘ Stopping all antiemetics: Worsens the problem.
✘ Telling the patient it is imaginary: Dismissive and unhelpful.
✘ Giving more chemotherapy: Does not help.'),
('Oncology · Side Effects & Symptom Management', 'Mouth care for a patient with chemotherapy-induced mucositis includes', '["Soft toothbrush, frequent saline or bicarbonate mouthwashes, avoiding alcohol-based mouthwash and spicy food, and analgesia", "Hot spicy food to stimulate appetite", "Alcohol-based mouthwash several times a day", "Hard toothbrush to remove debris"]'::jsonb, 0, '✔ Soft toothbrush, frequent saline or bicarbonate mouthwashes, avoiding alcohol-based mouthwash and spicy food, and analgesia: Check for oral thrush and treat it.

Why the other options are wrong:
✘ Alcohol-based mouthwash several times a day: Dries and irritates the mucosa.
✘ Hard toothbrush to remove debris: Causes trauma.
✘ Hot spicy food to stimulate appetite: Worsens pain.'),
('Oncology · Side Effects & Symptom Management', 'Cancer-related fatigue is best managed by', '["Strict bed rest all day", "Treating causes (anaemia, pain, depression), balancing rest with gentle exercise and planning activities", "Giving sleeping tablets to everyone", "Ignoring it as unimportant"]'::jsonb, 1, '✔ Treating causes (anaemia, pain, depression), balancing rest with gentle exercise and planning activities: Exercise reduces fatigue in many patients.

Why the other options are wrong:
✘ Strict bed rest all day: Worsens deconditioning and fatigue.
✘ Ignoring it as unimportant: It is the commonest and distressing symptom.
✘ Giving sleeping tablets to everyone: Not the main management.'),
('Oncology · Side Effects & Symptom Management', 'A patient with cancer has lost 10% of body weight in 3 months with muscle wasting. This is called', '["Cancer cachexia", "Mucositis", "Obesity", "Lymphoedema"]'::jsonb, 0, '✔ Cancer cachexia: Offer small frequent energy- and protein-rich meals, oral supplements and dietitian review.

Why the other options are wrong:
✘ Obesity: The opposite.
✘ Lymphoedema: Swelling from lymph obstruction.
✘ Mucositis: Mouth inflammation.'),
('Oncology · Side Effects & Symptom Management', 'Hand–foot syndrome (palmar-plantar erythrodysaesthesia) is a side effect of', '["Capecitabine and 5-fluorouracil", "Ondansetron", "Mesna", "Tamoxifen"]'::jsonb, 0, '✔ Capecitabine and 5-fluorouracil: Advise emollients, avoiding heat and friction, and report blistering so the dose can be adjusted.

Why the other options are wrong:
✘ Ondansetron: Not a cause.
✘ Tamoxifen: Not typical.
✘ Mesna: Not a cause.'),
('Oncology · Side Effects & Symptom Management', 'Lymphoedema of the arm after breast cancer treatment is managed with', '["Tight jewellery on the affected arm", "Skin care, exercises, elevation, manual lymphatic drainage and compression sleeves", "Avoiding all arm movement", "Diuretics as the main treatment"]'::jsonb, 1, '✔ Skin care, exercises, elevation, manual lymphatic drainage and compression sleeves: Treat any cellulitis early with antibiotics.

Why the other options are wrong:
✘ Diuretics as the main treatment: They do not help lymphoedema.
✘ Tight jewellery on the affected arm: Worsens swelling.
✘ Avoiding all arm movement: Movement helps lymph flow.'),
('Oncology · Side Effects & Symptom Management', 'Diarrhoea after irinotecan that starts more than 24 hours after the dose should be treated', '["By waiting for 1 week", "With laxatives", "Promptly with high-dose loperamide and fluids, reporting if it persists", "By stopping all fluids"]'::jsonb, 2, '✔ Promptly with high-dose loperamide and fluids, reporting if it persists: Delayed diarrhoea can cause severe dehydration.

Why the other options are wrong:
✘ By waiting for 1 week: Dangerous.
✘ With laxatives: Worsens diarrhoea.
✘ By stopping all fluids: Worsens dehydration.'),
('Oncology · Side Effects & Symptom Management', 'A young man about to start chemotherapy that may cause infertility should be offered', '["Advice to conceive during chemotherapy", "Sperm banking before treatment starts", "Nothing, because fertility is never affected", "Testosterone injections"]'::jsonb, 1, '✔ Sperm banking before treatment starts: Women may be offered egg or embryo freezing. Discuss fertility before treatment.

Why the other options are wrong:
✘ Nothing, because fertility is never affected: Many cytotoxic drugs cause infertility.
✘ Testosterone injections: Not protective.
✘ Advice to conceive during chemotherapy: Chemotherapy can harm the fetus; contraception is needed.'),
('Oncology · Side Effects & Symptom Management', 'Body image concerns after cancer surgery or hair loss are best supported by', '["Telling the patient not to worry about appearance", "Discouraging visits from family", "Listening, giving information, involving the partner, linking with support groups and offering prostheses or wigs", "Avoiding the subject altogether"]'::jsonb, 2, '✔ Listening, giving information, involving the partner, linking with support groups and offering prostheses or wigs: Psychological support improves quality of life.

Why the other options are wrong:
✘ Telling the patient not to worry about appearance: Dismissive.
✘ Avoiding the subject altogether: Leaves the patient alone with fears.
✘ Discouraging visits from family: Isolates the patient.'),
('Oncology · Oncologic Emergencies', 'A patient with leukaemia starting chemotherapy develops high potassium, uric acid and phosphate with low calcium and rising creatinine. This is', '["Febrile neutropenia", "Hypercalcaemia of malignancy", "Tumour lysis syndrome", "Superior vena cava obstruction"]'::jsonb, 2, '✔ Tumour lysis syndrome: Prevent it with IV hydration, allopurinol or rasburicase, and frequent electrolyte checks. Monitor cardiac rhythm.

Why the other options are wrong:
✘ Hypercalcaemia of malignancy: Calcium is low here.
✘ Febrile neutropenia: Defined by fever and low neutrophils.
✘ Superior vena cava obstruction: A mechanical obstruction.'),
('Oncology · Oncologic Emergencies', 'Which patient is at highest risk of tumour lysis syndrome?', '["A patient after a breast biopsy", "A patient with a small, slow-growing skin cancer", "A patient with Burkitt lymphoma or acute leukaemia with a high white cell count starting chemotherapy", "A patient on hormonal therapy for breast cancer"]'::jsonb, 2, '✔ A patient with Burkitt lymphoma or acute leukaemia with a high white cell count starting chemotherapy: Fast-growing, chemo-sensitive tumours release large amounts of cell contents.

Why the other options are wrong:
✘ A patient with a small, slow-growing skin cancer: Low risk.
✘ A patient after a breast biopsy: Low risk.
✘ A patient on hormonal therapy for breast cancer: Low risk.'),
('Oncology · Oncologic Emergencies', 'A patient with breast cancer and bone metastases is confused, constipated, thirsty and passing a lot of urine. The likely cause is', '["Normal effects of ageing", "Hypoglycaemia", "Hyponatraemia only", "Hypercalcaemia of malignancy"]'::jsonb, 3, '✔ Hypercalcaemia of malignancy: Treat with IV normal saline hydration and bisphosphonates (zoledronic acid), and monitor calcium and kidney function.

Why the other options are wrong:
✘ Hypoglycaemia: Does not cause polyuria and constipation.
✘ Hyponatraemia only: Different picture.
✘ Normal effects of ageing: An emergency.'),
('Oncology · Oncologic Emergencies', 'Swelling of the face, neck and arms with distended neck veins and breathlessness in a patient with lung cancer suggests', '["Normal obesity", "Superior vena cava obstruction", "Anaphylaxis to food", "Heart attack only"]'::jsonb, 1, '✔ Superior vena cava obstruction: Sit the patient upright, give oxygen, steroids as prescribed, and prepare for stenting or radiotherapy.

Why the other options are wrong:
✘ Anaphylaxis to food: Different history.
✘ Heart attack only: Different picture.
✘ Normal obesity: An emergency.'),
('Oncology · Oncologic Emergencies', 'A patient with prostate cancer and bone metastases reports new back pain and weakness of the legs. The nurse suspects', '["Peripheral neuropathy from diet", "Simple muscle strain", "Metastatic spinal cord compression", "Constipation"]'::jsonb, 2, '✔ Metastatic spinal cord compression: Lie flat, give high-dose dexamethasone as prescribed and arrange urgent MRI; delay can cause permanent paralysis.

Why the other options are wrong:
✘ Simple muscle strain: Never assume this in cancer with bone spread.
✘ Constipation: Does not cause leg weakness.
✘ Peripheral neuropathy from diet: Not the likely cause.'),
('Oncology · Oncologic Emergencies', 'An early sign of metastatic spinal cord compression is', '["Earache", "Back pain, worse on lying down, coughing or straining", "Weight gain", "Hair loss"]'::jsonb, 1, '✔ Back pain, worse on lying down, coughing or straining: Weakness, numbness and bladder or bowel problems are later signs.

Why the other options are wrong:
✘ Hair loss: Not related.
✘ Weight gain: Not related.
✘ Earache: Not related.'),
('Oncology · Oncologic Emergencies', 'A patient with lung cancer has low serum sodium, confusion and concentrated urine. The likely cause is', '["Tumour lysis only", "Diabetes insipidus", "Hypercalcaemia", "Syndrome of inappropriate antidiuretic hormone (SIADH)"]'::jsonb, 3, '✔ Syndrome of inappropriate antidiuretic hormone (SIADH): Small-cell lung cancer can secrete ADH. Treat with fluid restriction and treating the cancer.

Why the other options are wrong:
✘ Diabetes insipidus: Produces dilute urine and high sodium.
✘ Hypercalcaemia: Different electrolyte.
✘ Tumour lysis only: Different electrolyte picture.'),
('Oncology · Oncologic Emergencies', 'Beck''s triad (low BP, distended neck veins, muffled heart sounds) in a patient with cancer suggests', '["Normal recovery after chemotherapy", "Pneumonia", "Malignant pericardial effusion with cardiac tamponade", "Hyperkalaemia"]'::jsonb, 2, '✔ Malignant pericardial effusion with cardiac tamponade: Urgent pericardiocentesis is needed.

Why the other options are wrong:
✘ Pneumonia: Different signs.
✘ Hyperkalaemia: Different signs.
✘ Normal recovery after chemotherapy: An emergency.'),
('Oncology · Oncologic Emergencies', 'During the first infusion of a monoclonal antibody (e.g. rituximab) the patient develops fever, rigors, flushing and wheezing. The nurse should FIRST', '["Leave the patient alone and recheck in an hour", "Increase the rate to finish quickly", "Stop the infusion, keep the line open with saline, check vital signs and call the doctor", "Remove the cannula immediately"]'::jsonb, 2, '✔ Stop the infusion, keep the line open with saline, check vital signs and call the doctor: Give prescribed antihistamine, steroid, oxygen or adrenaline for anaphylaxis. Premedication reduces these reactions.

Why the other options are wrong:
✘ Increase the rate to finish quickly: Worsens the reaction.
✘ Leave the patient alone and recheck in an hour: Dangerous.
✘ Remove the cannula immediately: IV access is needed for emergency drugs.'),
('Oncology · Common Cancers', 'The commonest presenting complaint of breast cancer is', '["A painless lump in the breast", "Severe breast pain on both sides before periods", "Fever with a red hot breast during breastfeeding", "Milk secretion after childbirth"]'::jsonb, 0, '✔ A painless lump in the breast: Other signs are skin dimpling, peau d''orange, nipple retraction or discharge and a lump in the armpit.

Why the other options are wrong:
✘ Severe breast pain on both sides before periods: Usually cyclical benign change.
✘ Fever with a red hot breast during breastfeeding: Usually mastitis or abscess.
✘ Milk secretion after childbirth: Normal lactation.'),
('Oncology · Common Cancers', 'The most important risk factor for cervical cancer is', '["Being nulliparous", "Breastfeeding", "Persistent infection with high-risk HPV", "Eating vegetables"]'::jsonb, 2, '✔ Persistent infection with high-risk HPV: Early sexual activity, multiple partners, smoking and HIV increase the risk.

Why the other options are wrong:
✘ Breastfeeding: Not a risk factor.
✘ Being nulliparous: Not the main factor.
✘ Eating vegetables: Protective, not a cause.'),
('Oncology · Common Cancers', 'A man of 68 has difficulty starting urine, a poor stream, nocturia and bone pain in the back. The nurse should suspect', '["Normal ageing that needs no investigation", "Urinary tract infection only", "Kidney stones only", "Prostate cancer with bone metastases"]'::jsonb, 3, '✔ Prostate cancer with bone metastases: Investigations include PSA, digital rectal examination and prostate biopsy.

Why the other options are wrong:
✘ Urinary tract infection only: Does not explain bone pain.
✘ Kidney stones only: Different picture.
✘ Normal ageing that needs no investigation: Must be investigated.'),
('Oncology · Common Cancers', 'A change in bowel habit, rectal bleeding and iron-deficiency anaemia in a 55-year-old suggest', '["Haemorrhoids only, without investigation", "Malaria", "Peptic ulcer", "Colorectal cancer"]'::jsonb, 3, '✔ Colorectal cancer: Investigate with colonoscopy and biopsy; patients may need a stoma.

Why the other options are wrong:
✘ Haemorrhoids only, without investigation: Must exclude cancer.
✘ Peptic ulcer: Different symptoms.
✘ Malaria: Not related.'),
('Oncology · Common Cancers', 'A child presents with pallor, fever, bruising, bone pain and enlarged lymph nodes. The likely diagnosis is', '["Sickle cell crisis only", "Iron-deficiency anaemia only", "Malaria only", "Acute lymphoblastic leukaemia"]'::jsonb, 3, '✔ Acute lymphoblastic leukaemia: It is the commonest childhood cancer; diagnosis is by blood film and bone marrow examination.

Why the other options are wrong:
✘ Iron-deficiency anaemia only: Does not explain bruising and bone pain.
✘ Malaria only: Must not miss leukaemia.
✘ Sickle cell crisis only: Possible but leukaemia must be excluded.'),
('Oncology · Common Cancers', 'A white reflex in the pupil (leukocoria) of a young child suggests', '["Conjunctivitis", "Retinoblastoma", "Normal eye", "Measles"]'::jsonb, 1, '✔ Retinoblastoma: Early referral can save the eye and the child''s life.

Why the other options are wrong:
✘ Conjunctivitis: Causes red eyes and discharge.
✘ Normal eye: Not normal.
✘ Measles: Not typical.'),
('Oncology · Common Cancers', 'A painless, fast-growing abdominal mass in a child aged 3, which does not cross the midline, suggests', '["Wilms tumour (nephroblastoma)", "Hepatitis", "Normal kidney", "Constipation"]'::jsonb, 0, '✔ Wilms tumour (nephroblastoma): Avoid repeated palpation of the abdomen, which may rupture the tumour.

Why the other options are wrong:
✘ Constipation: Not typical.
✘ Hepatitis: Different picture.
✘ Normal kidney: Abnormal mass.'),
('Oncology · Common Cancers', 'Hodgkin lymphoma typically presents with', '["Painless enlarged lymph nodes, often in the neck, with fever, night sweats and weight loss (B symptoms)", "Skin blisters", "Bone pain only", "Painful nodes only during malaria"]'::jsonb, 0, '✔ Painless enlarged lymph nodes, often in the neck, with fever, night sweats and weight loss (B symptoms): Reed–Sternberg cells are seen on biopsy.

Why the other options are wrong:
✘ Painful nodes only during malaria: Not typical.
✘ Bone pain only: Not typical.
✘ Skin blisters: Not typical.'),
('Oncology · Common Cancers', 'The main risk factors for oesophageal cancer include', '["Drinking plenty of water", "Regular exercise", "Smoking, heavy alcohol use and very hot drinks", "Eating fruit"]'::jsonb, 2, '✔ Smoking, heavy alcohol use and very hot drinks: It presents with progressive difficulty swallowing, first solids then liquids.

Why the other options are wrong:
✘ Drinking plenty of water: Not a risk.
✘ Eating fruit: Protective.
✘ Regular exercise: Protective.'),
('Oncology · Common Cancers', 'Multiple myeloma commonly presents with', '["Bone pain, anaemia, kidney problems and high calcium in an older adult", "Postmenopausal bleeding", "Leukocoria", "A breast lump"]'::jsonb, 0, '✔ Bone pain, anaemia, kidney problems and high calcium in an older adult: Protein electrophoresis shows a paraprotein; X-rays show lytic bone lesions.

Why the other options are wrong:
✘ A breast lump: Different cancer.
✘ Leukocoria: Retinoblastoma.
✘ Postmenopausal bleeding: Endometrial cancer.'),
('Oncology · Common Cancers', 'Which cancer is a common AIDS-defining illness?', '["Invasive cervical cancer", "Thyroid cancer", "Breast cancer", "Prostate cancer"]'::jsonb, 0, '✔ Invasive cervical cancer: Kaposi sarcoma and non-Hodgkin lymphoma are the others. Women with HIV need more frequent cervical screening.

Why the other options are wrong:
✘ Prostate cancer: Not AIDS-defining.
✘ Breast cancer: Not AIDS-defining.
✘ Thyroid cancer: Not AIDS-defining.'),
('Oncology · Palliative & End-of-Life Care', 'According to WHO, palliative care', '["Ignores the family", "Improves the quality of life of patients and families facing life-threatening illness by preventing and relieving suffering", "Hastens death", "Is only for the last few hours of life"]'::jsonb, 1, '✔ Improves the quality of life of patients and families facing life-threatening illness by preventing and relieving suffering: It begins early alongside curative treatment, not only in the last days.

Why the other options are wrong:
✘ Is only for the last few hours of life: It starts at diagnosis when needed.
✘ Hastens death: It neither hastens nor postpones death.
✘ Ignores the family: It supports the family too.'),
('Oncology · Palliative & End-of-Life Care', 'Step 1 of the WHO analgesic ladder for cancer pain uses', '["Codeine only", "No analgesia", "Non-opioids such as paracetamol or NSAIDs, with or without adjuvants", "Morphine only"]'::jsonb, 2, '✔ Non-opioids such as paracetamol or NSAIDs, with or without adjuvants: Step 2 adds a weak opioid (codeine, tramadol); step 3 uses strong opioids (morphine).

Why the other options are wrong:
✘ Morphine only: Step 3.
✘ Codeine only: Step 2.
✘ No analgesia: Pain must be treated.'),
('Oncology · Palliative & End-of-Life Care', 'For constant cancer pain, analgesia should be given', '["Only when the pain becomes severe", "Once a week", "Only by injection", "Regularly by the clock, by mouth where possible, with breakthrough doses available"]'::jsonb, 3, '✔ Regularly by the clock, by mouth where possible, with breakthrough doses available: "By the mouth, by the clock, by the ladder, for the individual."

Why the other options are wrong:
✘ Only when the pain becomes severe: Leads to poorly controlled pain.
✘ Only by injection: The oral route is preferred.
✘ Once a week: Too infrequent.'),
('Oncology · Palliative & End-of-Life Care', 'When a patient starts regular morphine, which drug should almost always be prescribed with it?', '["A diuretic", "A laxative", "Vitamin C", "An antibiotic"]'::jsonb, 1, '✔ A laxative: Constipation is a near-universal side effect that does not wear off. An antiemetic may be needed for the first few days.

Why the other options are wrong:
✘ An antibiotic: Not routine.
✘ A diuretic: Not routine.
✘ Vitamin C: Not routine.'),
('Oncology · Palliative & End-of-Life Care', 'The breakthrough dose of oral morphine is usually', '["Never given", "Equal to the 24-hour dose", "About one-sixth (1/10 to 1/6) of the total 24-hour dose", "One-hundredth of the daily dose"]'::jsonb, 2, '✔ About one-sixth (1/10 to 1/6) of the total 24-hour dose: Frequent breakthrough use means the regular dose should be increased.

Why the other options are wrong:
✘ Equal to the 24-hour dose: Too much.
✘ One-hundredth of the daily dose: Too little.
✘ Never given: Breakthrough pain needs treatment.'),
('Oncology · Palliative & End-of-Life Care', 'The antidote for opioid overdose with respiratory depression is', '["Naloxone", "Flumazenil", "Vitamin K", "Atropine"]'::jsonb, 0, '✔ Naloxone: In palliative care give small titrated doses to reverse breathing problems without reversing all pain relief.

Why the other options are wrong:
✘ Flumazenil: Reverses benzodiazepines.
✘ Atropine: For bradycardia.
✘ Vitamin K: Reverses warfarin.'),
('Oncology · Palliative & End-of-Life Care', 'Neuropathic cancer pain (burning, shooting) responds best to adding', '["Adjuvants such as amitriptyline, gabapentin or pregabalin", "Antibiotics", "Antacids", "Iron tablets"]'::jsonb, 0, '✔ Adjuvants such as amitriptyline, gabapentin or pregabalin: Steroids help pain from nerve compression or swelling.

Why the other options are wrong:
✘ Antacids: Not for nerve pain.
✘ Antibiotics: Not analgesics.
✘ Iron tablets: Not analgesics.'),
('Oncology · Palliative & End-of-Life Care', 'A family worries that morphine will make their dying father addicted. The nurse explains that', '["Addiction is very rare when morphine is used for cancer pain, and good pain control is the priority", "Morphine should be stopped to avoid addiction", "Morphine always shortens life", "All patients on morphine become addicted"]'::jsonb, 0, '✔ Addiction is very rare when morphine is used for cancer pain, and good pain control is the priority: Tolerance and physical dependence are different from addiction.

Why the other options are wrong:
✘ Morphine should be stopped to avoid addiction: Leaves him in pain.
✘ All patients on morphine become addicted: Not true.
✘ Morphine always shortens life: Correctly titrated it does not.'),
('Oncology · Palliative & End-of-Life Care', 'Noisy breathing ("death rattle") in a dying patient is best managed by', '["Frequent deep suctioning", "Repositioning on the side, explaining to the family and giving an anticholinergic such as hyoscine butylbromide", "Telling the family the patient is choking", "Starting large IV fluids"]'::jsonb, 1, '✔ Repositioning on the side, explaining to the family and giving an anticholinergic such as hyoscine butylbromide: Deep suctioning is distressing and rarely helps.

Why the other options are wrong:
✘ Frequent deep suctioning: Distressing and rarely helps.
✘ Starting large IV fluids: May increase secretions.
✘ Telling the family the patient is choking: Increases distress; the patient is usually unaware.'),
('Oncology · Palliative & End-of-Life Care', 'A syringe driver in palliative care is used to', '["Give a continuous subcutaneous infusion of drugs over 24 hours when the patient cannot swallow", "Give enteral feeds", "Measure blood pressure", "Give blood transfusions"]'::jsonb, 0, '✔ Give a continuous subcutaneous infusion of drugs over 24 hours when the patient cannot swallow: Common drugs include morphine, midazolam, haloperidol and hyoscine.

Why the other options are wrong:
✘ Give blood transfusions: Not its use.
✘ Give enteral feeds: Not its use.
✘ Measure blood pressure: Not its use.'),
('Oncology · Palliative & End-of-Life Care', 'Signs that death is approaching include', '["Warm pink hands and feet", "Increased appetite and activity", "Rising urine output", "Increasing drowsiness, reduced intake, cool mottled peripheries, changes in breathing pattern and reduced urine output"]'::jsonb, 3, '✔ Increasing drowsiness, reduced intake, cool mottled peripheries, changes in breathing pattern and reduced urine output: Focus on comfort, mouth care and family support.

Why the other options are wrong:
✘ Increased appetite and activity: Not typical.
✘ Rising urine output: Usually falls.
✘ Warm pink hands and feet: Peripheries become cool.'),
('Oncology · Palliative & End-of-Life Care', 'A dying patient asks the nurse whether she is going to die. The BEST response is', '["\"Don''t talk like that; you will be fine.\"", "\"Ask the doctor; I don''t know.\"", "Change the subject quickly", "To sit down, ask what she understands and what worries her, and respond honestly and gently"]'::jsonb, 3, '✔ To sit down, ask what she understands and what worries her, and respond honestly and gently: This opens a conversation about her fears and wishes.

Why the other options are wrong:
✘ "Don''t talk like that; you will be fine.": False reassurance closes the conversation.
✘ Change the subject quickly: Avoidance leaves her alone.
✘ "Ask the doctor; I don''t know.": The nurse should explore first, then involve the team.'),
('Oncology · Palliative & End-of-Life Care', 'Holistic palliative care addresses', '["Physical pain only", "The patient but not the family", "Physical, psychological, social and spiritual needs of the patient and family", "Spiritual needs only"]'::jsonb, 2, '✔ Physical, psychological, social and spiritual needs of the patient and family: Total pain includes all these dimensions (Cicely Saunders).

Why the other options are wrong:
✘ Physical pain only: Too narrow.
✘ Spiritual needs only: Too narrow.
✘ The patient but not the family: Families are included.'),
('Oncology · Palliative & End-of-Life Care', 'Bereavement support for the family should', '["Ignore cultural and religious rites", "Stop at the moment of death", "Continue after the death, recognising grief reactions and identifying complicated grief", "Discourage crying"]'::jsonb, 2, '✔ Continue after the death, recognising grief reactions and identifying complicated grief: Kübler-Ross stages are denial, anger, bargaining, depression and acceptance.

Why the other options are wrong:
✘ Stop at the moment of death: Families still need support.
✘ Discourage crying: Crying is a normal reaction.
✘ Ignore cultural and religious rites: Respect them.'),
('Oncology · Palliative & End-of-Life Care', 'Nurses working in oncology can reduce burnout (compassion fatigue) by', '["Hiding feelings from colleagues", "Peer support, debriefing after difficult deaths, reasonable workloads and self-care", "Avoiding all contact with dying patients", "Working extra shifts without breaks"]'::jsonb, 1, '✔ Peer support, debriefing after difficult deaths, reasonable workloads and self-care: Supporting staff improves patient care.

Why the other options are wrong:
✘ Working extra shifts without breaks: Worsens burnout.
✘ Avoiding all contact with dying patients: Not possible or caring.
✘ Hiding feelings from colleagues: Increases stress.'),
('Oncology · Common Cancers', 'The commonest site of distant spread of prostate cancer is', '["The eye", "The skin", "Bone, especially the spine and pelvis", "The brain"]'::jsonb, 2, '✔ Bone, especially the spine and pelvis: Bone metastases cause pain, fractures, hypercalcaemia and spinal cord compression.

Why the other options are wrong:
✘ The brain: Less common.
✘ The skin: Rare.
✘ The eye: Rare.'),
('Oncology · Common Cancers', 'Androgen deprivation therapy for prostate cancer commonly causes', '["Increased muscle mass", "Hot flushes, loss of libido, erectile dysfunction and bone thinning", "Excess hair growth on the scalp", "Raised testosterone"]'::jsonb, 1, '✔ Hot flushes, loss of libido, erectile dysfunction and bone thinning: Encourage exercise, calcium and vitamin D.

Why the other options are wrong:
✘ Excess hair growth on the scalp: Not typical.
✘ Increased muscle mass: Muscle mass falls.
✘ Raised testosterone: Testosterone is suppressed.'),
('Oncology · Common Cancers', 'The usual first symptom of lung cancer in a smoker is', '["Increased appetite", "A persistent cough or a change in a long-standing cough, sometimes with blood-stained sputum", "Itching of the skin only", "Painful joints only"]'::jsonb, 1, '✔ A persistent cough or a change in a long-standing cough, sometimes with blood-stained sputum: Also breathlessness, chest pain, weight loss and hoarseness.

Why the other options are wrong:
✘ Itching of the skin only: Not typical.
✘ Painful joints only: Not typical.
✘ Increased appetite: Weight loss is typical.'),
('Oncology · Common Cancers', 'Painless progressive jaundice with weight loss and a palpable gallbladder in an older adult suggests', '["Cancer of the head of the pancreas", "Viral hepatitis A", "Malaria", "Gallstones with acute cholecystitis"]'::jsonb, 0, '✔ Cancer of the head of the pancreas: Itching from bile salts is common; manage with skin care and antihistamines.

Why the other options are wrong:
✘ Viral hepatitis A: Usually painful liver and short illness.
✘ Gallstones with acute cholecystitis: Usually painful.
✘ Malaria: Not typical.'),
('Oncology · Common Cancers', 'A woman of 60 reports vaginal bleeding two years after her menopause. The nurse should suspect', '["Endometrial cancer until proven otherwise", "Pregnancy", "Normal menstruation", "Dysmenorrhoea"]'::jsonb, 0, '✔ Endometrial cancer until proven otherwise: Investigate with transvaginal ultrasound and endometrial biopsy. Obesity and unopposed oestrogen are risk factors.

Why the other options are wrong:
✘ Normal menstruation: Menses have stopped.
✘ Pregnancy: Very unlikely.
✘ Dysmenorrhoea: Painful periods.'),
('Oncology · Common Cancers', 'Ovarian cancer is often diagnosed late because', '["It is visible on the skin", "Early symptoms such as bloating, early fullness and abdominal discomfort are vague", "It always causes severe pain early", "It only affects young girls"]'::jsonb, 1, '✔ Early symptoms such as bloating, early fullness and abdominal discomfort are vague: Persistent bloating in women over 50 should be investigated.

Why the other options are wrong:
✘ It always causes severe pain early: Usually silent early.
✘ It is visible on the skin: Not true.
✘ It only affects young girls: Mostly older women.'),
('Oncology · Common Cancers', 'A testicular lump in a young man aged 20–35 should be', '["Massaged daily", "Referred urgently, as testicular cancer is common in this age group and highly curable", "Ignored if painless", "Treated with antibiotics only without review"]'::jsonb, 1, '✔ Referred urgently, as testicular cancer is common in this age group and highly curable: Teach testicular self-examination monthly after a warm bath.

Why the other options are wrong:
✘ Ignored if painless: Painless lumps are typical of cancer.
✘ Treated with antibiotics only without review: May miss cancer.
✘ Massaged daily: Not appropriate.'),
('Oncology · Common Cancers', 'A mole that has become asymmetrical, with irregular borders, multiple colours, diameter over 6 mm and is changing suggests', '["A normal freckle", "A wart", "Acne", "Malignant melanoma"]'::jsonb, 3, '✔ Malignant melanoma: The ABCDE rule. In Africans, melanoma often appears on the soles and palms.

Why the other options are wrong:
✘ A normal freckle: Freckles are uniform and small.
✘ A wart: Different appearance.
✘ Acne: Different appearance.'),
('Oncology · Common Cancers', 'People with albinism in Nigeria are at very high risk of', '["Skin cancer (squamous and basal cell carcinoma) from sun exposure", "Leukaemia only", "Retinoblastoma", "Prostate cancer only"]'::jsonb, 0, '✔ Skin cancer (squamous and basal cell carcinoma) from sun exposure: Teach sun protection: hats, long sleeves, sunscreen and regular skin checks.

Why the other options are wrong:
✘ Leukaemia only: Not the main risk.
✘ Prostate cancer only: Not the main risk.
✘ Retinoblastoma: Not linked.'),
('Oncology · Common Cancers', 'The classic triad of chronic myeloid leukaemia includes', '["Leukocoria", "A very high white cell count, massive splenomegaly and the Philadelphia chromosome", "Low white cells and small spleen", "Painless jaundice"]'::jsonb, 1, '✔ A very high white cell count, massive splenomegaly and the Philadelphia chromosome: It is treated with imatinib.

Why the other options are wrong:
✘ Low white cells and small spleen: Not CML.
✘ Leukocoria: Retinoblastoma.
✘ Painless jaundice: Pancreatic cancer.'),
('Oncology · Common Cancers', 'Nasopharyngeal carcinoma may present with', '["Haematuria", "Breast lump", "Nosebleeds, nasal blockage, a neck lump and one-sided deafness", "Leg ulcers"]'::jsonb, 2, '✔ Nosebleeds, nasal blockage, a neck lump and one-sided deafness: Linked with Epstein–Barr virus and salted fish.

Why the other options are wrong:
✘ Breast lump: Different cancer.
✘ Haematuria: Different cancer.
✘ Leg ulcers: Not typical.'),
('Oncology · Common Cancers', 'The treatment that offers the best cure for early-stage solid tumours is usually', '["Antibiotics", "Waiting until symptoms are severe", "Herbal medicine alone", "Surgery to remove the tumour with clear margins, often combined with other treatments"]'::jsonb, 3, '✔ Surgery to remove the tumour with clear margins, often combined with other treatments: Early detection makes curative surgery possible.

Why the other options are wrong:
✘ Herbal medicine alone: Not proven.
✘ Antibiotics: Do not treat cancer.
✘ Waiting until symptoms are severe: Reduces chance of cure.'),
('Oncology · Oncologic Emergencies', 'The commonest cause of hypercalcaemia in hospitalised cancer patients is', '["Too much milk in the diet", "Dehydration alone", "Vitamin C deficiency", "Bone metastases and tumour-produced PTH-related protein"]'::jsonb, 3, '✔ Bone metastases and tumour-produced PTH-related protein: Common in breast, lung, myeloma and kidney cancers.

Why the other options are wrong:
✘ Too much milk in the diet: Rarely a cause.
✘ Vitamin C deficiency: Not a cause.
✘ Dehydration alone: Worsens but does not cause it.'),
('Oncology · Oncologic Emergencies', 'A leukaemia patient with a very high white cell count develops headache, blurred vision and breathlessness. This suggests', '["Iron deficiency", "Simple anxiety", "Leukostasis (hyperviscosity) — an emergency needing urgent hydration and cytoreduction", "Normal effects of chemotherapy"]'::jsonb, 2, '✔ Leukostasis (hyperviscosity) — an emergency needing urgent hydration and cytoreduction: Avoid blood transfusion until the white count falls, as it increases viscosity.

Why the other options are wrong:
✘ Normal effects of chemotherapy: An emergency.
✘ Iron deficiency: Not this picture.
✘ Simple anxiety: Not this picture.'),
('Oncology · Oncologic Emergencies', 'In a patient at risk of tumour lysis syndrome, which drug is given before chemotherapy to prevent high uric acid?', '["Furosemide alone", "Potassium supplements", "Allopurinol (or rasburicase in high-risk patients)", "Aspirin"]'::jsonb, 2, '✔ Allopurinol (or rasburicase in high-risk patients): Combine with IV hydration aiming for a high urine output.

Why the other options are wrong:
✘ Aspirin: Not preventive.
✘ Furosemide alone: Not the main prevention.
✘ Potassium supplements: Potassium is already rising.'),
('Oncology · Oncologic Emergencies', 'A cancer patient on chemotherapy suddenly develops a painful, swollen calf. The nurse should suspect', '["Deep vein thrombosis, because cancer and chemotherapy increase clotting", "Hand–foot syndrome", "Mucositis", "Normal muscle pain from walking"]'::jsonb, 0, '✔ Deep vein thrombosis, because cancer and chemotherapy increase clotting: Report at once; check for breathlessness or chest pain (pulmonary embolism).

Why the other options are wrong:
✘ Normal muscle pain from walking: Must exclude DVT.
✘ Mucositis: A mouth problem.
✘ Hand–foot syndrome: Affects palms and soles.'),
('Oncology · Oncologic Emergencies', 'Bleeding from a fungating tumour that will not stop is managed with', '["Leaving the wound open without dressing", "White towels to see blood clearly", "Pressure, haemostatic or adrenaline-soaked dressings, tranexamic acid and dark towels to reduce distress", "Vigorous scrubbing of the wound"]'::jsonb, 2, '✔ Pressure, haemostatic or adrenaline-soaked dressings, tranexamic acid and dark towels to reduce distress: Palliative radiotherapy may help.

Why the other options are wrong:
✘ Leaving the wound open without dressing: Increases bleeding and distress.
✘ Vigorous scrubbing of the wound: Worsens bleeding.
✘ White towels to see blood clearly: Dark towels reduce distress for patient and family.'),
('Oncology · Oncologic Emergencies', 'Malignant bowel obstruction in a palliative patient presents with', '["Diarrhoea only", "Increased appetite", "Colicky abdominal pain, vomiting, distension and constipation", "Skin rash"]'::jsonb, 2, '✔ Colicky abdominal pain, vomiting, distension and constipation: Management may include nil by mouth, drip and suck, antiemetics, octreotide and steroids.

Why the other options are wrong:
✘ Increased appetite: Not typical.
✘ Diarrhoea only: Not the main picture.
✘ Skin rash: Not typical.'),
('Oncology · Side Effects & Symptom Management', 'Chemotherapy-induced anaemia causes', '["Bleeding gums only", "Weight gain only", "Fatigue, breathlessness on exertion, pallor and dizziness", "Increased energy"]'::jsonb, 2, '✔ Fatigue, breathlessness on exertion, pallor and dizziness: Treat with transfusion when indicated; check Hb before each cycle.

Why the other options are wrong:
✘ Increased energy: Opposite.
✘ Weight gain only: Not typical.
✘ Bleeding gums only: A sign of low platelets.'),
('Oncology · Side Effects & Symptom Management', 'Which mouth problem is common in immunosuppressed cancer patients?', '["Gum enlargement only", "Tooth growth", "Excess saliva only", "Oral candidiasis (thrush) with white plaques that can be wiped off"]'::jsonb, 3, '✔ Oral candidiasis (thrush) with white plaques that can be wiped off: Treat with nystatin or fluconazole and keep the mouth clean.

Why the other options are wrong:
✘ Excess saliva only: Dry mouth is more common.
✘ Gum enlargement only: Not typical.
✘ Tooth growth: Not relevant.'),
('Oncology · Side Effects & Symptom Management', 'Constipation in a cancer patient on opioids is best prevented by', '["Giving more opioid", "A regular stimulant laxative plus softener, fluids and mobility", "Waiting until no stool for 7 days", "Stopping all fluids"]'::jsonb, 1, '✔ A regular stimulant laxative plus softener, fluids and mobility: Constipation from opioids does not improve with time.

Why the other options are wrong:
✘ Waiting until no stool for 7 days: Leads to severe constipation.
✘ Stopping all fluids: Worsens it.
✘ Giving more opioid: Worsens it.'),
('Oncology · Side Effects & Symptom Management', 'A patient on chemotherapy reports a dry cough and increasing breathlessness after bleomycin. The nurse suspects', '["Simple cold", "Normal effect that needs no report", "Pulmonary toxicity (pneumonitis/fibrosis)", "Anaemia only"]'::jsonb, 2, '✔ Pulmonary toxicity (pneumonitis/fibrosis): Report at once. Bleomycin has a lifetime dose limit and high oxygen concentrations can worsen the damage.

Why the other options are wrong:
✘ Simple cold: Must exclude lung toxicity.
✘ Normal effect that needs no report: Must be reported.
✘ Anaemia only: Different cause.'),
('Oncology · Side Effects & Symptom Management', 'Taste changes and loss of appetite during chemotherapy can be helped by', '["Avoiding all fluids", "Small frequent meals, favourite foods, plastic cutlery for metallic taste, and good mouth care", "Forcing large meals 3 times a day", "Eating only very hot spicy food"]'::jsonb, 1, '✔ Small frequent meals, favourite foods, plastic cutlery for metallic taste, and good mouth care: A dietitian can advise supplements.

Why the other options are wrong:
✘ Forcing large meals 3 times a day: Often worsens nausea.
✘ Avoiding all fluids: Leads to dehydration.
✘ Eating only very hot spicy food: May hurt the mouth.'),
('Oncology · Side Effects & Symptom Management', 'Sexual concerns during cancer treatment should be', '["Discussed openly and privately, with advice on contraception, fatigue and body changes", "Answered by saying sex is forbidden", "Ignored by the nurse", "Discussed only with relatives"]'::jsonb, 0, '✔ Discussed openly and privately, with advice on contraception, fatigue and body changes: Many patients want information but are embarrassed to ask.

Why the other options are wrong:
✘ Ignored by the nurse: Leaves needs unmet.
✘ Discussed only with relatives: Breaches privacy.
✘ Answered by saying sex is forbidden: Not accurate in most cases.'),
('Oncology · Side Effects & Symptom Management', 'Psychological distress in cancer patients should be', '["Hidden from the doctor", "Screened regularly (e.g. distress thermometer) and referred for counselling or psychiatric care as needed", "Treated only with sleeping tablets", "Accepted as normal and not treated"]'::jsonb, 1, '✔ Screened regularly (e.g. distress thermometer) and referred for counselling or psychiatric care as needed: Depression is common and treatable.

Why the other options are wrong:
✘ Accepted as normal and not treated: Treatable conditions are missed.
✘ Treated only with sleeping tablets: Not adequate.
✘ Hidden from the doctor: Should be shared with the team.'),
('Oncology · Side Effects & Symptom Management', 'Peripherally inserted central catheters (PICC) and ports are used in chemotherapy because they', '["Never get infected", "Never need flushing", "Can be cared for without hand hygiene", "Allow safe delivery of vesicants and repeated blood sampling without repeated cannulation"]'::jsonb, 3, '✔ Allow safe delivery of vesicants and repeated blood sampling without repeated cannulation: They need aseptic care and regular flushing to prevent infection and blockage.

Why the other options are wrong:
✘ Never get infected: They can cause line infection.
✘ Never need flushing: They need flushing to stay patent.
✘ Can be cared for without hand hygiene: Asepsis is essential.'),
('Oncology · Prevention, Screening & Diagnosis', 'The WHO recommended age to start cervical screening in women in the general population is', '["70 years", "30 years (25 years for women living with HIV)", "10 years", "Only after symptoms appear"]'::jsonb, 1, '✔ 30 years (25 years for women living with HIV): Repeat every 5–10 years with HPV testing, or 3 years with VIA/cytology.

Why the other options are wrong:
✘ 10 years: Too young.
✘ 70 years: Too late.
✘ Only after symptoms appear: Screening is for women without symptoms.'),
('Oncology · Prevention, Screening & Diagnosis', 'Clinical breast examination by a trained nurse is important in Nigeria because', '["Mammography is not widely available and early detection of lumps improves survival", "It replaces biopsy", "It prevents cancer from developing", "It is only for men"]'::jsonb, 0, '✔ Mammography is not widely available and early detection of lumps improves survival: Combine with breast awareness education.

Why the other options are wrong:
✘ It replaces biopsy: It cannot confirm cancer.
✘ It is only for men: Mainly women.
✘ It prevents cancer from developing: It detects, not prevents.'),
('Oncology · Prevention, Screening & Diagnosis', 'A positive family history of breast and ovarian cancer at a young age may suggest', '["An inherited BRCA1 or BRCA2 mutation", "Infection with HPV", "Lack of exercise only", "Hepatitis B"]'::jsonb, 0, '✔ An inherited BRCA1 or BRCA2 mutation: Genetic counselling and earlier screening may be offered.

Why the other options are wrong:
✘ Infection with HPV: Not the link.
✘ Hepatitis B: Not the link.
✘ Lack of exercise only: Not the main factor.'),
('Oncology · Prevention, Screening & Diagnosis', 'A bone scan in a patient with cancer is done to', '["Diagnose fractures from falls only", "Check calcium level", "Look for bone metastases", "Measure bone marrow white cells"]'::jsonb, 2, '✔ Look for bone metastases: Common in breast, prostate, lung, kidney and thyroid cancers.

Why the other options are wrong:
✘ Measure bone marrow white cells: That needs marrow aspiration.
✘ Diagnose fractures from falls only: Not its main oncology use.
✘ Check calcium level: That is a blood test.'),
('Oncology · Prevention, Screening & Diagnosis', 'A bone marrow aspirate and trephine is needed to diagnose', '["Leukaemia and assess marrow involvement in lymphoma and myeloma", "Breast cancer", "Cervical cancer", "Skin cancer"]'::jsonb, 0, '✔ Leukaemia and assess marrow involvement in lymphoma and myeloma: Done usually from the posterior iliac crest; apply pressure afterwards.

Why the other options are wrong:
✘ Breast cancer: Diagnosed by breast biopsy.
✘ Cervical cancer: Diagnosed by cervical biopsy.
✘ Skin cancer: Diagnosed by skin biopsy.'),
('Oncology · Prevention, Screening & Diagnosis', 'Which group should be offered regular liver ultrasound and AFP screening?', '["People with migraine", "All healthy children", "People with chronic hepatitis B or liver cirrhosis", "Pregnant women only"]'::jsonb, 2, '✔ People with chronic hepatitis B or liver cirrhosis: They have a high risk of hepatocellular carcinoma.

Why the other options are wrong:
✘ All healthy children: Not indicated.
✘ Pregnant women only: Not the target group.
✘ People with migraine: Not a risk group.'),
('Oncology · Radiotherapy, Surgery & Other Treatments', 'Radiation pneumonitis or oesophagitis is most likely after radiotherapy to the', '["Legs", "Hands", "Chest", "Scalp only"]'::jsonb, 2, '✔ Chest: Oesophagitis causes painful swallowing; give soft food and analgesics.

Why the other options are wrong:
✘ Legs: Different site.
✘ Scalp only: Different site.
✘ Hands: Different site.'),
('Oncology · Radiotherapy, Surgery & Other Treatments', 'A patient receiving pelvic radiotherapy may develop', '["Increased hearing", "Diarrhoea, cystitis symptoms and vaginal dryness or narrowing", "Hair loss on the scalp", "Improved bowel control"]'::jsonb, 1, '✔ Diarrhoea, cystitis symptoms and vaginal dryness or narrowing: Advise fluids, low-residue diet during treatment and vaginal dilators later.

Why the other options are wrong:
✘ Hair loss on the scalp: Hair loss happens only in the treated area.
✘ Increased hearing: Not related.
✘ Improved bowel control: Diarrhoea is common.'),
('Oncology · Radiotherapy, Surgery & Other Treatments', 'The aim of palliative radiotherapy is to', '["Replace analgesics completely in all cases", "Make the patient radioactive", "Cure all cancers", "Relieve symptoms such as bone pain, bleeding or compression"]'::jsonb, 3, '✔ Relieve symptoms such as bone pain, bleeding or compression: Often given as one or a few fractions.

Why the other options are wrong:
✘ Cure all cancers: The aim is symptom relief.
✘ Make the patient radioactive: External beam does not.
✘ Replace analgesics completely in all cases: Analgesics are still usually needed.'),
('Oncology · Radiotherapy, Surgery & Other Treatments', 'After a stoma is formed for colorectal cancer, the nurse should', '["Expect a black stoma as normal", "Check the stoma is pink and moist, measure it, teach bag changing and refer to a stoma care nurse", "Leave the patient to learn alone", "Advise no fluids"]'::jsonb, 1, '✔ Check the stoma is pink and moist, measure it, teach bag changing and refer to a stoma care nurse: A dark or black stoma suggests poor blood supply.

Why the other options are wrong:
✘ Expect a black stoma as normal: A sign of ischaemia.
✘ Leave the patient to learn alone: Teaching is essential.
✘ Advise no fluids: Patients with ileostomy need extra fluids.'),
('Oncology · Radiotherapy, Surgery & Other Treatments', 'Hormone therapy with aromatase inhibitors (e.g. letrozole) is used in', '["Men with lung cancer", "Children with leukaemia", "Postmenopausal women with hormone receptor-positive breast cancer", "Hormone receptor-negative tumours"]'::jsonb, 2, '✔ Postmenopausal women with hormone receptor-positive breast cancer: Side effects include joint pain and bone loss.

Why the other options are wrong:
✘ Children with leukaemia: Not used.
✘ Men with lung cancer: Not used.
✘ Hormone receptor-negative tumours: Not effective.'),
('Oncology · Radiotherapy, Surgery & Other Treatments', 'Bisphosphonates such as zoledronic acid are given to cancer patients to', '["Reduce bone complications from metastases and treat hypercalcaemia", "Increase blood counts", "Prevent vomiting", "Treat infection"]'::jsonb, 0, '✔ Reduce bone complications from metastases and treat hypercalcaemia: Check dental health first, as osteonecrosis of the jaw is a rare risk.

Why the other options are wrong:
✘ Treat infection: Not antibiotics.
✘ Prevent vomiting: Not antiemetics.
✘ Increase blood counts: Not their action.'),
('Oncology · Cancer Biology & Epidemiology', 'Carcinoma in situ means', '["Cancer cells are present but have not invaded beyond the basement membrane", "An infection of the skin", "Cancer that has spread to the liver", "A benign tumour"]'::jsonb, 0, '✔ Cancer cells are present but have not invaded beyond the basement membrane: It is curable by local treatment because it has not spread.

Why the other options are wrong:
✘ Cancer that has spread to the liver: That is metastatic disease.
✘ A benign tumour: In situ disease is malignant.
✘ An infection of the skin: Not the meaning.'),
('Oncology · Cancer Biology & Epidemiology', 'The cancer cell feature that allows new blood vessels to grow to feed the tumour is', '["Apoptosis", "Haemolysis", "Phagocytosis", "Angiogenesis"]'::jsonb, 3, '✔ Angiogenesis: Some targeted drugs (e.g. bevacizumab) block it.

Why the other options are wrong:
✘ Apoptosis: Programmed cell death, which cancer cells evade.
✘ Phagocytosis: Engulfing of particles by white cells.
✘ Haemolysis: Destruction of red cells.'),
('Oncology · Cancer Biology & Epidemiology', 'Occupational exposure to asbestos increases the risk of', '["Mesothelioma and lung cancer", "Cervical cancer", "Leukaemia only", "Retinoblastoma"]'::jsonb, 0, '✔ Mesothelioma and lung cancer: Smoking multiplies the risk.

Why the other options are wrong:
✘ Cervical cancer: Not related.
✘ Leukaemia only: Not the main link.
✘ Retinoblastoma: Not related.'),
('Oncology · Palliative & End-of-Life Care', 'In the last days of life, mouth care is important because', '["It replaces analgesia", "The mouth becomes dry from mouth-breathing and reduced intake", "It speeds up death", "The patient must eat full meals"]'::jsonb, 1, '✔ The mouth becomes dry from mouth-breathing and reduced intake: Moisten with water swabs and apply lip balm regularly.

Why the other options are wrong:
✘ The patient must eat full meals: Intake naturally falls.
✘ It speeds up death: It provides comfort only.
✘ It replaces analgesia: Different purpose.'),
('Oncology · Palliative & End-of-Life Care', 'Terminal restlessness and agitation in a dying patient may be treated with', '["Large IV fluids", "Checking for reversible causes (pain, full bladder, constipation) and giving midazolam as prescribed", "Physical restraints as first choice", "Ignoring it"]'::jsonb, 1, '✔ Checking for reversible causes (pain, full bladder, constipation) and giving midazolam as prescribed: Calm surroundings and family presence also help.

Why the other options are wrong:
✘ Physical restraints as first choice: Distressing and unsafe.
✘ Ignoring it: Distressing for patient and family.
✘ Large IV fluids: Not helpful.'),
('Oncology · Palliative & End-of-Life Care', 'An advance directive allows a patient to', '["State their wishes about future treatment in case they lose the ability to decide", "Choose their nurse''s salary", "Make relatives'' decisions binding without the patient''s view", "Force doctors to give futile treatment"]'::jsonb, 0, '✔ State their wishes about future treatment in case they lose the ability to decide: Discuss goals of care early with the patient and family.

Why the other options are wrong:
✘ Choose their nurse''s salary: Not related.
✘ Force doctors to give futile treatment: Not its purpose.
✘ Make relatives'' decisions binding without the patient''s view: The patient''s own wishes come first.'),
('Oncology · Palliative & End-of-Life Care', 'Breathlessness in advanced cancer can be relieved by', '["Closing windows and doors", "Lying flat", "Giving oxygen to all patients regardless of saturation", "Sitting upright, a fan on the face, relaxation, low-dose oral morphine and treating causes such as effusions"]'::jsonb, 3, '✔ Sitting upright, a fan on the face, relaxation, low-dose oral morphine and treating causes such as effusions: Oxygen helps only if the patient is hypoxic.

Why the other options are wrong:
✘ Lying flat: Worsens breathlessness.
✘ Closing windows and doors: A cool draught helps.
✘ Giving oxygen to all patients regardless of saturation: Not always helpful.'),
('Oncology · Palliative & End-of-Life Care', 'Spiritual care at the end of life includes', '["Respecting beliefs, inviting the patient''s religious leader if wished and allowing rites and prayers", "Ignoring the patient''s beliefs", "Imposing the nurse''s own religion", "Forbidding prayers on the ward"]'::jsonb, 0, '✔ Respecting beliefs, inviting the patient''s religious leader if wished and allowing rites and prayers: Spiritual distress can worsen pain and anxiety.

Why the other options are wrong:
✘ Imposing the nurse''s own religion: Disrespectful.
✘ Forbidding prayers on the ward: Not appropriate.
✘ Ignoring the patient''s beliefs: Misses part of holistic care.'),
('Oncology · Chemotherapy & Safe Handling', 'Before giving chemotherapy, two qualified staff should independently check', '["Nothing if the pharmacy prepared it", "Only the bag colour", "Only the patient''s name", "Patient identity, drug, dose, route, rate, expiry, BSA calculation and blood results"]'::jsonb, 3, '✔ Patient identity, drug, dose, route, rate, expiry, BSA calculation and blood results: Chemotherapy errors can be fatal.

Why the other options are wrong:
✘ Only the patient''s name: Not enough.
✘ Only the bag colour: Not enough.
✘ Nothing if the pharmacy prepared it: Bedside checks are still required.'),
('Oncology · Chemotherapy & Safe Handling', 'Cytotoxic waste such as empty chemotherapy bags and used gloves should go into', '["Labelled cytotoxic (purple or as per local policy) waste bins for high-temperature incineration", "The general waste bin", "The sink", "The patient''s locker"]'::jsonb, 0, '✔ Labelled cytotoxic (purple or as per local policy) waste bins for high-temperature incineration: Never in general waste.

Why the other options are wrong:
✘ The general waste bin: Unsafe.
✘ The sink: Contaminates water.
✘ The patient''s locker: Unsafe.'),
('Oncology · Chemotherapy & Safe Handling', 'Oral chemotherapy tablets (e.g. capecitabine) should be handled by carers', '["Crushed into food without gloves", "Stored loosely in the kitchen", "Shared with other patients", "With gloves, without crushing, and stored away from children"]'::jsonb, 3, '✔ With gloves, without crushing, and stored away from children: They are as toxic as IV chemotherapy.

Why the other options are wrong:
✘ Crushed into food without gloves: Exposes the carer.
✘ Stored loosely in the kitchen: Risk to children.
✘ Shared with other patients: Never share.'),
('Oncology · Chemotherapy & Safe Handling', 'Combination chemotherapy is used because', '["It replaces surgery in every cancer", "It always avoids all side effects", "It is cheaper than a single drug in all cases", "Drugs with different actions kill more cancer cells, reduce resistance and spread out toxicities"]'::jsonb, 3, '✔ Drugs with different actions kill more cancer cells, reduce resistance and spread out toxicities: Examples are CHOP for lymphoma and AC-T for breast cancer.

Why the other options are wrong:
✘ It always avoids all side effects: Side effects still occur.
✘ It is cheaper than a single drug in all cases: Not the reason.
✘ It replaces surgery in every cancer: Not true.');

insert into public.questions (id, topic, source, q, opts, ans_idx, exp, category, category_icon, is_active, is_legacy, programme)
select (select coalesce(max(id), 0) from public.questions) + row_number() over (order by d.n),
       d.category, 'Oncology Nursing Practice Bank (Dec 2026)', d.q, d.opts, d.ans_idx, d.exp, d.category, '', true, false, 'onc'
  from pn_new d
 where not exists (
   select 1 from public.questions y
    where y.programme = 'onc' and y.q = d.q
 );

select count(*) as oncology_questions
  from public.questions
 where programme = 'onc' and source = 'Oncology Nursing Practice Bank (Dec 2026)';

commit;
