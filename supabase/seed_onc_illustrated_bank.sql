-- Oncology Nursing: practice questions for the "Oncology Nursing Illustrated" lessons
-- (73 questions). Each explanation says why the right answer is right and why each wrong option is wrong.
-- Run in the Supabase SQL editor. Safe to run more than once: a question already in the
-- Oncology bank (same wording) is skipped. Only the Oncology Nursing app sees these.
--   Oncology · Cancer Biology & Epidemiology: 8
--   Oncology · Chemotherapy & Safe Handling: 15
--   Oncology · Common Cancers: 10
--   Oncology · Oncologic Emergencies: 11
--   Oncology · Palliative & End-of-Life Care: 3
--   Oncology · Prevention, Screening & Diagnosis: 8
--   Oncology · Radiotherapy, Surgery & Other Treatments: 9
--   Oncology · Side Effects & Symptom Management: 9
set lock_timeout = '10s';
begin;
create temporary table pn_new (n serial, category text, q text, opts jsonb, ans_idx int, exp text) on commit drop;
insert into pn_new (category, q, opts, ans_idx, exp) values
('Oncology · Cancer Biology & Epidemiology', 'A tumour arising from connective tissue such as bone or muscle is called a', '["Sarcoma", "Carcinoma", "Leukaemia", "Lymphoma"]'::jsonb, 0, '✔ Sarcoma: Sarcomas arise from mesenchymal (connective) tissue such as bone, cartilage, fat and muscle.

Why the other options are wrong:
✘ Carcinoma: Carcinomas arise from epithelial tissue.
✘ Lymphoma: Lymphomas arise from lymphoid tissue.
✘ Leukaemia: Leukaemias arise from blood-forming cells in the bone marrow.'),
('Oncology · Cancer Biology & Epidemiology', 'Which feature distinguishes a malignant tumour from a benign one?', '["It invades nearby tissue and can metastasise", "It is surrounded by a capsule", "It grows slowly", "Its cells look like normal tissue"]'::jsonb, 0, '✔ It invades nearby tissue and can metastasise: Invasion and spread are the defining features of malignancy.

Why the other options are wrong:
✘ It is surrounded by a capsule: Encapsulation is typical of benign tumours.
✘ It grows slowly: Slow growth is more typical of benign tumours.
✘ Its cells look like normal tissue: Well-differentiated cells resembling normal tissue suggest a benign or low-grade tumour.'),
('Oncology · Cancer Biology & Epidemiology', 'Aflatoxin, found in mouldy groundnuts and grains, is mainly linked with cancer of the', '["Breast", "Liver", "Skin", "Cervix"]'::jsonb, 1, '✔ Liver: Aflatoxin, especially together with hepatitis B, greatly raises the risk of hepatocellular carcinoma.

Why the other options are wrong:
✘ Breast: Aflatoxin is not a recognised breast carcinogen.
✘ Cervix: Cervical cancer is caused mainly by HPV.
✘ Skin: Skin cancer is linked mainly with UV light.'),
('Oncology · Cancer Biology & Epidemiology', 'Which infection is linked with Kaposi sarcoma?', '["Schistosoma haematobium", "HIV with human herpesvirus 8", "Helicobacter pylori", "Hepatitis B only"]'::jsonb, 1, '✔ HIV with human herpesvirus 8: Kaposi sarcoma is caused by HHV-8 and is much more common with the immune suppression of HIV.

Why the other options are wrong:
✘ Hepatitis B only: Hepatitis B is linked with liver cancer.
✘ Helicobacter pylori: H. pylori is linked with stomach cancer and MALT lymphoma.
✘ Schistosoma haematobium: This parasite is linked with bladder cancer.'),
('Oncology · Cancer Biology & Epidemiology', 'Programmed cell death that cancer cells avoid is called', '["Mitosis", "Metastasis", "Apoptosis", "Angiogenesis"]'::jsonb, 2, '✔ Apoptosis: Apoptosis normally removes damaged cells; cancer cells switch it off.

Why the other options are wrong:
✘ Angiogenesis: Angiogenesis is the formation of new blood vessels.
✘ Metastasis: Metastasis is spread to distant sites.
✘ Mitosis: Mitosis is cell division.'),
('Oncology · Cancer Biology & Epidemiology', 'Why must a tumour develop its own blood supply (angiogenesis) to grow?', '["To prevent metastasis", "Beyond about 1–2 mm cells cannot get enough oxygen and nutrients by diffusion", "So it can be seen on X-ray", "To produce more red blood cells"]'::jsonb, 1, '✔ Beyond about 1–2 mm cells cannot get enough oxygen and nutrients by diffusion: New vessels feed the growing tumour, which is why anti-angiogenic drugs are used.

Why the other options are wrong:
✘ To produce more red blood cells: Tumour vessels do not make blood cells.
✘ To prevent metastasis: New vessels actually help spread.
✘ So it can be seen on X-ray: Visibility on imaging is not the reason.'),
('Oncology · Cancer Biology & Epidemiology', 'Which phase of the cell cycle is the resting phase?', '["G1", "G0", "S", "M"]'::jsonb, 1, '✔ G0: In G0 cells are not dividing, which makes them less sensitive to chemotherapy.

Why the other options are wrong:
✘ G1: In G1 the cell grows in preparation for DNA synthesis.
✘ S: In S phase DNA is copied.
✘ M: M phase is mitosis.'),
('Oncology · Cancer Biology & Epidemiology', 'Methotrexate and 5-fluorouracil mainly act in which phase of the cell cycle?', '["S phase", "M phase", "They are phase non-specific", "G0 phase"]'::jsonb, 0, '✔ S phase: Antimetabolites block DNA building, so they act when DNA is being copied.

Why the other options are wrong:
✘ M phase: Vinca alkaloids act in M phase.
✘ G0 phase: Resting cells are least affected by chemotherapy.
✘ They are phase non-specific: Alkylating agents are phase non-specific, not antimetabolites.'),
('Oncology · Prevention, Screening & Diagnosis', 'In the CAUTION warning signs of cancer, what does the letter "U" stand for?', '["Unusual bleeding or discharge", "Urinary infection", "Unexplained weight gain", "Ulcer in the stomach"]'::jsonb, 0, '✔ Unusual bleeding or discharge: CAUTION is Change in bowel or bladder habits, A sore that does not heal, Unusual bleeding or discharge, Thickening or lump, Indigestion, Obvious change in a mole, Nagging cough.

Why the other options are wrong:
✘ Unexplained weight gain: Weight loss, not gain, is the warning sign added to CAUTION.
✘ Urinary infection: Urinary infection is not one of the signs.
✘ Ulcer in the stomach: A non-healing sore is the A, not the U.'),
('Oncology · Prevention, Screening & Diagnosis', 'What test confirms a diagnosis of cancer?', '["Full blood count", "Chest X-ray", "Biopsy with histological examination", "A raised tumour marker alone"]'::jsonb, 2, '✔ Biopsy with histological examination: Only tissue examination shows that the cells are malignant and the type and grade.

Why the other options are wrong:
✘ Chest X-ray: An X-ray shows a shadow but not the cell type.
✘ A raised tumour marker alone: Tumour markers can be raised in benign conditions.
✘ Full blood count: A blood count does not diagnose solid cancers.'),
('Oncology · Prevention, Screening & Diagnosis', 'Which tumour marker is used to monitor ovarian cancer?', '["AFP", "CA-125", "CEA", "PSA"]'::jsonb, 1, '✔ CA-125: CA-125 is raised in most epithelial ovarian cancers and is used to follow treatment.

Why the other options are wrong:
✘ PSA: PSA is used in prostate cancer.
✘ AFP: AFP is used in liver and germ cell tumours.
✘ CEA: CEA is used mainly in bowel cancer.'),
('Oncology · Prevention, Screening & Diagnosis', 'In TNM staging, what does N0 mean?', '["No distant metastasis", "No primary tumour", "Non-invasive cancer", "No spread to regional lymph nodes"]'::jsonb, 3, '✔ No spread to regional lymph nodes: N describes lymph node involvement and 0 means none.

Why the other options are wrong:
✘ No primary tumour: T0 means no evidence of primary tumour.
✘ No distant metastasis: M0 means no distant spread.
✘ Non-invasive cancer: Non-invasive cancer is Tis (in situ).'),
('Oncology · Prevention, Screening & Diagnosis', 'A cancer with distant metastasis to the liver is usually classified as', '["Stage 0", "Stage II", "Stage IV", "Stage I"]'::jsonb, 2, '✔ Stage IV: Distant metastasis (M1) usually puts a cancer in stage IV.

Why the other options are wrong:
✘ Stage 0: Stage 0 is carcinoma in situ.
✘ Stage I: Stage I is a small localised tumour.
✘ Stage II: Stage II is larger or with limited node spread, without distant metastasis.'),
('Oncology · Prevention, Screening & Diagnosis', 'What is the difference between grading and staging of a tumour?', '["Grade is only used in children", "Grade describes size; stage describes the cell type", "Grade describes how abnormal the cells look; stage describes how far the cancer has spread", "They mean the same thing"]'::jsonb, 2, '✔ Grade describes how abnormal the cells look; stage describes how far the cancer has spread: Grade (G1–G4) comes from the microscope; stage comes from TNM.

Why the other options are wrong:
✘ They mean the same thing: They describe different features.
✘ Grade describes size; stage describes the cell type: Size is part of staging; cell type is histology.
✘ Grade is only used in children: Grading is used for all ages.'),
('Oncology · Prevention, Screening & Diagnosis', 'A patient who is capable of only limited self-care and is in bed or chair more than half of waking hours has an ECOG performance status of', '["3", "4", "1", "0"]'::jsonb, 0, '✔ 3: ECOG 3 is limited self-care, confined to bed or chair more than 50% of the day.

Why the other options are wrong:
✘ 0: ECOG 0 is fully active.
✘ 1: ECOG 1 is restricted in strenuous activity but walking and able to do light work.
✘ 4: ECOG 4 is completely disabled and bedbound.'),
('Oncology · Prevention, Screening & Diagnosis', 'VIA, used to screen for cervical cancer, involves', '["A mammogram of the pelvis", "Applying dilute acetic acid to the cervix and looking for white areas", "Inserting a camera into the uterus", "Taking a blood sample for HPV antibodies"]'::jsonb, 1, '✔ Applying dilute acetic acid to the cervix and looking for white areas: Abnormal cells turn white with acetic acid, so they can be seen and treated at once.

Why the other options are wrong:
✘ Taking a blood sample for HPV antibodies: VIA is a visual test, not a blood test.
✘ A mammogram of the pelvis: Mammography is for the breast.
✘ Inserting a camera into the uterus: That is hysteroscopy.'),
('Oncology · Chemotherapy & Safe Handling', 'Chemotherapy given before surgery to shrink a tumour is called', '["Neoadjuvant chemotherapy", "Adjuvant chemotherapy", "Maintenance chemotherapy", "Palliative chemotherapy"]'::jsonb, 0, '✔ Neoadjuvant chemotherapy: Neoadjuvant treatment shrinks the tumour so surgery is easier or less extensive.

Why the other options are wrong:
✘ Adjuvant chemotherapy: Adjuvant chemotherapy is given after surgery.
✘ Palliative chemotherapy: Palliative treatment aims to relieve symptoms.
✘ Maintenance chemotherapy: Maintenance treatment is given after remission to keep the disease controlled.'),
('Oncology · Chemotherapy & Safe Handling', 'Which drug is given with cyclophosphamide or ifosfamide to prevent haemorrhagic cystitis?', '["Allopurinol", "Mesna", "Dexrazoxane", "Folinic acid"]'::jsonb, 1, '✔ Mesna: Mesna binds the toxic breakdown product acrolein in the bladder; good fluid intake also helps.

Why the other options are wrong:
✘ Folinic acid: Folinic acid rescues normal cells after methotrexate.
✘ Dexrazoxane: Dexrazoxane protects against anthracycline extravasation and heart damage.
✘ Allopurinol: Allopurinol prevents high uric acid in tumour lysis.'),
('Oncology · Chemotherapy & Safe Handling', 'Folinic acid (leucovorin) rescue is given after high-dose', '["Doxorubicin", "Methotrexate", "Cisplatin", "Vincristine"]'::jsonb, 1, '✔ Methotrexate: Folinic acid bypasses methotrexate''s block of folate, protecting normal cells.

Why the other options are wrong:
✘ Cisplatin: Cisplatin needs hydration to protect the kidneys.
✘ Doxorubicin: Doxorubicin has no rescue drug of this kind.
✘ Vincristine: Vincristine has no folinic acid rescue.'),
('Oncology · Chemotherapy & Safe Handling', 'Which chemotherapy drug is known for causing damage to the heart muscle?', '["Doxorubicin", "Vincristine", "Cisplatin", "Bleomycin"]'::jsonb, 0, '✔ Doxorubicin: Anthracyclines such as doxorubicin cause dose-related cardiomyopathy, so heart function is checked.

Why the other options are wrong:
✘ Bleomycin: Bleomycin causes lung fibrosis.
✘ Vincristine: Vincristine causes nerve damage.
✘ Cisplatin: Cisplatin damages the kidneys and hearing.'),
('Oncology · Chemotherapy & Safe Handling', 'A patient receiving bleomycin should be monitored especially for', '["Hearing loss", "Lung fibrosis", "Red urine", "Haemorrhagic cystitis"]'::jsonb, 1, '✔ Lung fibrosis: Bleomycin can cause pneumonitis and pulmonary fibrosis; high oxygen concentrations worsen it.

Why the other options are wrong:
✘ Haemorrhagic cystitis: This is linked with cyclophosphamide.
✘ Red urine: Red urine is seen with doxorubicin.
✘ Hearing loss: Hearing loss is seen with cisplatin.'),
('Oncology · Chemotherapy & Safe Handling', 'Which side effect is typical of vincristine?', '["Peripheral neuropathy and constipation", "Hearing loss", "Haemorrhagic cystitis", "Severe lung fibrosis"]'::jsonb, 0, '✔ Peripheral neuropathy and constipation: Vincristine damages nerves, causing tingling, numbness and a slow bowel.

Why the other options are wrong:
✘ Severe lung fibrosis: That is bleomycin.
✘ Hearing loss: That is cisplatin.
✘ Haemorrhagic cystitis: That is cyclophosphamide.'),
('Oncology · Chemotherapy & Safe Handling', 'Before giving a cycle of chemotherapy, which blood result most commonly causes the dose to be delayed?', '["A normal platelet count", "A high haemoglobin", "A low neutrophil count", "A low blood glucose of 5 mmol/L"]'::jsonb, 2, '✔ A low neutrophil count: Neutrophils below about 1.0–1.5 × 10⁹/L mean a high risk of infection, so treatment is usually delayed.

Why the other options are wrong:
✘ A high haemoglobin: A high haemoglobin is not a reason to delay chemotherapy.
✘ A normal platelet count: Normal platelets allow treatment.
✘ A low blood glucose of 5 mmol/L: 5 mmol/L is normal.'),
('Oncology · Chemotherapy & Safe Handling', 'Which body measurement is used to calculate most chemotherapy doses?', '["Body surface area from height and weight", "Blood pressure", "Waist circumference", "Head circumference"]'::jsonb, 0, '✔ Body surface area from height and weight: Most cytotoxic doses are given per square metre of body surface area.

Why the other options are wrong:
✘ Head circumference: This is used in infants for growth, not drug doses.
✘ Blood pressure: BP does not determine chemotherapy dose.
✘ Waist circumference: Waist size is not used for dosing.'),
('Oncology · Chemotherapy & Safe Handling', 'What personal protective equipment is worn when giving cytotoxic drugs?', '["Ordinary cotton gown and no gloves", "Chemotherapy-tested gloves and a long-sleeved impermeable gown", "A surgical mask only", "No protection is needed for IV drugs"]'::jsonb, 1, '✔ Chemotherapy-tested gloves and a long-sleeved impermeable gown: These protect the skin from absorption; eye protection is added when splashing is possible.

Why the other options are wrong:
✘ A surgical mask only: A mask alone does not protect the skin.
✘ No protection is needed for IV drugs: Staff exposure can occur from leaks and spills.
✘ Ordinary cotton gown and no gloves: Cotton absorbs the drug.'),
('Oncology · Chemotherapy & Safe Handling', 'How long are a patient''s body fluids usually treated as contaminated after most chemotherapy?', '["They are never contaminated", "1 hour", "About 48 hours, and up to 7 days for some drugs", "1 month"]'::jsonb, 2, '✔ About 48 hours, and up to 7 days for some drugs: Drugs are excreted in urine, stool and vomit, so gloves are used and the toilet is double flushed.

Why the other options are wrong:
✘ 1 hour: Excretion continues much longer than an hour.
✘ 1 month: One month is longer than needed for most drugs.
✘ They are never contaminated: Cytotoxic drugs are excreted in body fluids.'),
('Oncology · Chemotherapy & Safe Handling', 'Which staff member should not prepare or give cytotoxic drugs?', '["A nurse trained in chemotherapy", "A nurse wearing full PPE", "A pharmacist working in a safety cabinet", "A pregnant nurse"]'::jsonb, 3, '✔ A pregnant nurse: Cytotoxic drugs may harm the developing baby, so pregnant and breastfeeding staff avoid handling them.

Why the other options are wrong:
✘ A nurse trained in chemotherapy: Trained nurses are the right staff to give them.
✘ A pharmacist working in a safety cabinet: Pharmacy preparation in a cabinet is safe practice.
✘ A nurse wearing full PPE: PPE is required; it is not a reason to stop a nurse.'),
('Oncology · Chemotherapy & Safe Handling', 'What is the first action if a cytotoxic drug spills on the floor?', '["Wash it into the sink", "Leave it to dry", "Secure the area and use the cytotoxic spill kit with protective equipment", "Wipe it up with a dry paper towel without gloves"]'::jsonb, 2, '✔ Secure the area and use the cytotoxic spill kit with protective equipment: Contain and absorb the spill, clean from the outside in, dispose of it as cytotoxic waste and report.

Why the other options are wrong:
✘ Wipe it up with a dry paper towel without gloves: Bare hands absorb the drug.
✘ Leave it to dry: Dried drug can spread as dust.
✘ Wash it into the sink: This spreads contamination.'),
('Oncology · Chemotherapy & Safe Handling', 'Which colour of bin lid is usually used for cytotoxic waste?', '["Yellow only", "Black", "Purple", "Blue"]'::jsonb, 2, '✔ Purple: Purple-lidded containers identify cytotoxic and cytostatic waste for high-temperature incineration.

Why the other options are wrong:
✘ Yellow only: Yellow is for other clinical waste needing incineration.
✘ Black: Black is for general domestic waste.
✘ Blue: Blue is commonly used for pharmaceutical (non-cytotoxic) waste.'),
('Oncology · Chemotherapy & Safe Handling', 'A patient receiving doxorubicin through a cannula complains of burning and swelling at the site. What is the first action?', '["Remove the cannula and apply pressure", "Increase the infusion rate to finish quickly", "Stop the infusion immediately and leave the cannula in place", "Flush the cannula with saline"]'::jsonb, 2, '✔ Stop the infusion immediately and leave the cannula in place: Leaving the cannula allows aspiration of the drug before removal.

Why the other options are wrong:
✘ Increase the infusion rate to finish quickly: More drug would cause more tissue damage.
✘ Remove the cannula and apply pressure: Removing it first prevents aspiration of the drug.
✘ Flush the cannula with saline: Flushing pushes more drug into the tissue.'),
('Oncology · Chemotherapy & Safe Handling', 'Which compress is applied after extravasation of a vinca alkaloid such as vincristine?', '["A cold compress", "An ice bath for the whole arm", "A warm compress", "No compress is ever used"]'::jsonb, 2, '✔ A warm compress: Warmth increases blood flow and spreads the drug, reducing local damage for vinca alkaloids.

Why the other options are wrong:
✘ A cold compress: Cold is used for most other vesicants such as anthracyclines.
✘ An ice bath for the whole arm: This is not recommended.
✘ No compress is ever used: Compresses are part of standard management.'),
('Oncology · Radiotherapy, Surgery & Other Treatments', 'Why is radiotherapy given in many small daily doses (fractions)?', '["To avoid needing consent each day", "Because the machine cannot give a large dose", "So that normal tissue can recover between treatments while cancer cells are damaged", "To make the patient radioactive for longer"]'::jsonb, 2, '✔ So that normal tissue can recover between treatments while cancer cells are damaged: Normal cells repair radiation damage better than cancer cells.

Why the other options are wrong:
✘ Because the machine cannot give a large dose: The aim is biological, not technical.
✘ To make the patient radioactive for longer: External beam radiotherapy does not make the patient radioactive.
✘ To avoid needing consent each day: Consent is given once for the course.'),
('Oncology · Radiotherapy, Surgery & Other Treatments', 'A patient having external beam radiotherapy asks whether they are a danger to their grandchildren. The correct answer is', '["Yes, but only at night", "Yes, avoid all contact for a month", "No, external beam radiotherapy does not make you radioactive", "Only if the grandchildren touch the skin marks"]'::jsonb, 2, '✔ No, external beam radiotherapy does not make you radioactive: The radiation stops when the machine is switched off.

Why the other options are wrong:
✘ Yes, avoid all contact for a month: This is not needed for external beam treatment.
✘ Yes, but only at night: The patient is never radioactive after external beam treatment.
✘ Only if the grandchildren touch the skin marks: The marks are ink and are not radioactive.'),
('Oncology · Radiotherapy, Surgery & Other Treatments', 'What are the three principles of protection from radiation?', '["Time, distance and shielding", "Heat, cold and light", "Speed, silence and safety", "Gloves, gown and mask"]'::jsonb, 0, '✔ Time, distance and shielding: Spend less time near the source, stay further away and use lead shields.

Why the other options are wrong:
✘ Speed, silence and safety: These are not the principles of radiation protection.
✘ Gloves, gown and mask: PPE does not block ionising radiation.
✘ Heat, cold and light: These are not relevant to radiation protection.'),
('Oncology · Radiotherapy, Surgery & Other Treatments', 'A brachytherapy source has fallen out onto the bed. What should the nurse do?', '["Pick it up with gloved hands and put it in the bin", "Pick it up with long-handled forceps, place it in the lead container and inform the radiation team", "Leave it and close the door for the night", "Wrap it in a towel and give it to the patient"]'::jsonb, 1, '✔ Pick it up with long-handled forceps, place it in the lead container and inform the radiation team: Distance and shielding protect staff; the source is never touched by hand.

Why the other options are wrong:
✘ Pick it up with gloved hands and put it in the bin: Gloves do not protect against radiation and the source must not go in a bin.
✘ Leave it and close the door for the night: It must be secured and reported at once.
✘ Wrap it in a towel and give it to the patient: This exposes the patient and others.'),
('Oncology · Radiotherapy, Surgery & Other Treatments', 'Which skin care advice is correct during radiotherapy?', '["Shave the area with a blade daily", "Apply perfumed lotion every morning", "Use a hot water bottle to soothe the area", "Wash gently with lukewarm water and mild soap, and pat dry"]'::jsonb, 3, '✔ Wash gently with lukewarm water and mild soap, and pat dry: Gentle care protects the treated skin; marks are not washed off.

Why the other options are wrong:
✘ Apply perfumed lotion every morning: Perfumes irritate treated skin.
✘ Use a hot water bottle to soothe the area: Heat damages the treated skin.
✘ Shave the area with a blade daily: Blades cause cuts; an electric razor is safer if needed.'),
('Oncology · Radiotherapy, Surgery & Other Treatments', 'What is the commonest general side effect of radiotherapy?', '["Hearing loss", "Hair loss all over the body", "Diarrhoea in every patient", "Fatigue"]'::jsonb, 3, '✔ Fatigue: Tiredness builds up during treatment and can last weeks after.

Why the other options are wrong:
✘ Hair loss all over the body: Hair loss happens only in the treated area.
✘ Diarrhoea in every patient: Diarrhoea occurs only when the abdomen or pelvis is treated.
✘ Hearing loss: Hearing loss is not a general effect.'),
('Oncology · Radiotherapy, Surgery & Other Treatments', 'Tamoxifen is used in breast cancer that is', '["Only in men with prostate cancer", "HER2 positive only", "Receptor negative", "Oestrogen-receptor positive"]'::jsonb, 3, '✔ Oestrogen-receptor positive: Tamoxifen blocks oestrogen receptors on cancer cells, slowing their growth.

Why the other options are wrong:
✘ HER2 positive only: HER2-positive cancer is treated with trastuzumab.
✘ Receptor negative: Hormone therapy does not work without hormone receptors.
✘ Only in men with prostate cancer: Tamoxifen is used for breast cancer.'),
('Oncology · Radiotherapy, Surgery & Other Treatments', 'Which side effect should a patient taking tamoxifen report?', '["Calf pain and swelling or abnormal vaginal bleeding", "Increased appetite", "Mild hot flushes only", "Dark hair growth"]'::jsonb, 0, '✔ Calf pain and swelling or abnormal vaginal bleeding: Tamoxifen raises the risk of blood clots and endometrial cancer.

Why the other options are wrong:
✘ Increased appetite: This is not a serious tamoxifen side effect.
✘ Mild hot flushes only: Hot flushes are common and expected.
✘ Dark hair growth: This is not a recognised side effect.'),
('Oncology · Radiotherapy, Surgery & Other Treatments', 'Immune checkpoint inhibitors may cause which type of side effect?', '["Only hair loss", "Haemorrhagic cystitis", "Immune-related inflammation such as colitis, pneumonitis, hepatitis or thyroid problems", "Tumour lysis in every patient"]'::jsonb, 2, '✔ Immune-related inflammation such as colitis, pneumonitis, hepatitis or thyroid problems: They release the brakes on the immune system, which can attack normal organs.

Why the other options are wrong:
✘ Only hair loss: Hair loss is uncommon with checkpoint inhibitors.
✘ Tumour lysis in every patient: This is not their typical effect.
✘ Haemorrhagic cystitis: That is linked with cyclophosphamide.'),
('Oncology · Oncologic Emergencies', 'Neutropenic sepsis is suspected in a patient after chemotherapy with a temperature of at least', '["37 °C", "36 °C", "38 °C, or if the patient is unwell even without fever", "40 °C only"]'::jsonb, 2, '✔ 38 °C, or if the patient is unwell even without fever: Fever of 38 °C or more, or any signs of sepsis, in a patient after chemotherapy must be treated as neutropenic sepsis.

Why the other options are wrong:
✘ 40 °C only: Waiting for a high fever delays treatment.
✘ 36 °C: 36 °C is normal.
✘ 37 °C: 37 °C is within the normal range.'),
('Oncology · Oncologic Emergencies', 'Within what time should IV antibiotics be given in suspected neutropenic sepsis?', '["After the neutrophil count is known", "Only if the blood culture is positive", "Within 1 hour of arrival", "Within 24 hours"]'::jsonb, 2, '✔ Within 1 hour of arrival: Delays increase mortality; antibiotics are not delayed for the blood count.

Why the other options are wrong:
✘ Within 24 hours: This is far too late.
✘ After the neutrophil count is known: Treatment should start before results return.
✘ Only if the blood culture is positive: Cultures take days; waiting is dangerous.'),
('Oncology · Oncologic Emergencies', 'Which care is appropriate for a neutropenic patient?', '["Rectal temperature measurement", "Encouraging raw undercooked food", "Strict hand hygiene and avoiding rectal temperatures and suppositories", "Putting fresh flowers in the room"]'::jsonb, 2, '✔ Strict hand hygiene and avoiding rectal temperatures and suppositories: These reduce infection and mucosal injury.

Why the other options are wrong:
✘ Rectal temperature measurement: Rectal procedures can cause bleeding and infection.
✘ Putting fresh flowers in the room: Flowers and stagnant water can harbour organisms.
✘ Encouraging raw undercooked food: Safe, well-cooked food is advised.'),
('Oncology · Oncologic Emergencies', 'A patient with known breast cancer develops new back pain and leg weakness. What is the most likely emergency?', '["SVC obstruction", "Hypercalcaemia", "Tumour lysis syndrome", "Metastatic spinal cord compression"]'::jsonb, 3, '✔ Metastatic spinal cord compression: Breast, lung and prostate cancers often spread to the spine; weakness means cord pressure.

Why the other options are wrong:
✘ Hypercalcaemia: Hypercalcaemia causes confusion and constipation, not leg weakness.
✘ Tumour lysis syndrome: TLS follows treatment of fast-growing cancers.
✘ SVC obstruction: SVC obstruction causes swelling of the face and arms.'),
('Oncology · Oncologic Emergencies', 'What is the immediate management of suspected spinal cord compression?', '["Give oral antibiotics", "Wait a week to see if it improves", "Encourage walking to keep the legs strong", "Flat bed rest with spinal alignment, high-dose dexamethasone and urgent MRI"]'::jsonb, 3, '✔ Flat bed rest with spinal alignment, high-dose dexamethasone and urgent MRI: Steroids reduce swelling; MRI within 24 hours guides radiotherapy or surgery.

Why the other options are wrong:
✘ Encourage walking to keep the legs strong: Movement may worsen an unstable spine.
✘ Give oral antibiotics: Infection is not the main problem.
✘ Wait a week to see if it improves: Delay leads to permanent paralysis.'),
('Oncology · Oncologic Emergencies', '"Bones, stones, groans and moans" describes which oncological emergency?', '["Tumour lysis syndrome", "Neutropenic sepsis", "Spinal cord compression", "Hypercalcaemia of malignancy"]'::jsonb, 3, '✔ Hypercalcaemia of malignancy: Bone pain, kidney stones, abdominal pain and confusion are caused by high calcium.

Why the other options are wrong:
✘ Tumour lysis syndrome: TLS causes high potassium and low calcium.
✘ Neutropenic sepsis: Neutropenic sepsis causes fever and shock.
✘ Spinal cord compression: SCC causes back pain and weakness.'),
('Oncology · Oncologic Emergencies', 'The first treatment for hypercalcaemia of malignancy is', '["IV 0.9% sodium chloride, then a bisphosphonate", "Fluid restriction", "Calcium supplements", "Thiazide diuretics"]'::jsonb, 0, '✔ IV 0.9% sodium chloride, then a bisphosphonate: Saline rehydrates and helps the kidneys excrete calcium; bisphosphonates stop bone breakdown.

Why the other options are wrong:
✘ Calcium supplements: Calcium would make it worse.
✘ Fluid restriction: Patients are dehydrated and need fluids.
✘ Thiazide diuretics: Thiazides raise calcium.'),
('Oncology · Oncologic Emergencies', 'Which pattern of blood results is typical of tumour lysis syndrome?', '["High potassium, phosphate and uric acid with low calcium", "Low potassium and high calcium", "Low uric acid", "Normal electrolytes with high glucose"]'::jsonb, 0, '✔ High potassium, phosphate and uric acid with low calcium: Contents of dying cells are released; phosphate binds calcium.

Why the other options are wrong:
✘ Low potassium and high calcium: This is the opposite pattern.
✘ Normal electrolytes with high glucose: TLS causes electrolyte changes.
✘ Low uric acid: Uric acid rises from broken-down DNA.'),
('Oncology · Oncologic Emergencies', 'Which drugs help prevent tumour lysis syndrome?', '["Allopurinol or rasburicase with IV fluids", "Furosemide alone without fluids", "Calcium-rich diet", "Potassium supplements"]'::jsonb, 0, '✔ Allopurinol or rasburicase with IV fluids: These lower uric acid and protect the kidneys.

Why the other options are wrong:
✘ Potassium supplements: Potassium is already high in TLS.
✘ Calcium-rich diet: Calcium is not the treatment.
✘ Furosemide alone without fluids: Fluids are the key treatment.'),
('Oncology · Oncologic Emergencies', 'A patient with lung cancer has a swollen face and arms, distended neck veins and breathlessness. What is the likely emergency?', '["Neutropenic sepsis", "Spinal cord compression", "Superior vena cava obstruction", "Hypercalcaemia"]'::jsonb, 2, '✔ Superior vena cava obstruction: The tumour presses on the SVC, blocking blood return from the head and arms.

Why the other options are wrong:
✘ Spinal cord compression: SCC causes back pain and leg weakness.
✘ Hypercalcaemia: Hypercalcaemia does not cause face swelling.
✘ Neutropenic sepsis: Sepsis causes fever and shock.'),
('Oncology · Oncologic Emergencies', 'How is a patient with SVC obstruction best positioned?', '["Prone", "Head-down tilt", "Sitting upright with oxygen", "Flat on the back"]'::jsonb, 2, '✔ Sitting upright with oxygen: Sitting up reduces swelling and breathlessness.

Why the other options are wrong:
✘ Flat on the back: Lying flat worsens the swelling and breathing.
✘ Head-down tilt: Head-down increases pressure in the head.
✘ Prone: Prone worsens breathing and access.'),
('Oncology · Side Effects & Symptom Management', 'When is the nadir (lowest blood count) after most chemotherapy?', '["After 3 months", "Only after the last cycle", "On the day of treatment", "About 7–14 days after treatment"]'::jsonb, 3, '✔ About 7–14 days after treatment: The bone marrow is most suppressed at this time, so infection and bleeding risks peak.

Why the other options are wrong:
✘ On the day of treatment: Counts fall over the following days.
✘ After 3 months: Most counts have recovered by 3–4 weeks.
✘ Only after the last cycle: Nadir follows every cycle.'),
('Oncology · Side Effects & Symptom Management', 'Which advice is correct for a patient with a low platelet count after chemotherapy?', '["Floss vigorously every day", "Take aspirin for pain", "Use a soft toothbrush and an electric razor, and avoid IM injections", "Have rectal temperatures taken"]'::jsonb, 2, '✔ Use a soft toothbrush and an electric razor, and avoid IM injections: These reduce the risk of bleeding.

Why the other options are wrong:
✘ Take aspirin for pain: Aspirin increases bleeding.
✘ Floss vigorously every day: Vigorous flossing causes gum bleeding.
✘ Have rectal temperatures taken: Rectal procedures can cause bleeding.'),
('Oncology · Side Effects & Symptom Management', 'Which antiemetic blocks 5-HT3 receptors and is commonly given before chemotherapy?', '["Ondansetron", "Metoclopramide", "Haloperidol", "Cyclizine"]'::jsonb, 0, '✔ Ondansetron: Ondansetron prevents acute chemotherapy-induced nausea and vomiting.

Why the other options are wrong:
✘ Metoclopramide: Metoclopramide is a dopamine blocker.
✘ Cyclizine: Cyclizine is an antihistamine antiemetic.
✘ Haloperidol: Haloperidol is a dopamine blocker.'),
('Oncology · Side Effects & Symptom Management', 'Which mouth care is recommended for mucositis?', '["Alcohol-based mouthwash", "Hot spicy foods to improve appetite", "A soft toothbrush and saline or bicarbonate mouth rinses several times a day", "Stopping all mouth care until healed"]'::jsonb, 2, '✔ A soft toothbrush and saline or bicarbonate mouth rinses several times a day: Gentle cleaning keeps the mouth clean without further injury.

Why the other options are wrong:
✘ Alcohol-based mouthwash: Alcohol dries and stings the mouth.
✘ Hot spicy foods to improve appetite: These irritate ulcers.
✘ Stopping all mouth care until healed: Mouth care is needed more, not less.'),
('Oncology · Side Effects & Symptom Management', 'White patches in the mouth of a patient on chemotherapy are most likely due to', '["Radiation burns of the skin", "Oral thrush (candida)", "Vitamin C excess", "Normal healing"]'::jsonb, 1, '✔ Oral thrush (candida): Immune suppression allows candida overgrowth; treat with nystatin or fluconazole.

Why the other options are wrong:
✘ Normal healing: White plaques suggest infection.
✘ Vitamin C excess: This does not cause white patches.
✘ Radiation burns of the skin: Skin burns are not in the mouth.'),
('Oncology · Side Effects & Symptom Management', 'Which side effect must always be prevented when a patient starts regular morphine?', '["Constipation", "Hypertension", "Diarrhoea", "Hair loss"]'::jsonb, 0, '✔ Constipation: Opioids slow the bowel in almost all patients and tolerance does not develop, so a laxative is prescribed.

Why the other options are wrong:
✘ Diarrhoea: Opioids cause constipation, not diarrhoea.
✘ Hair loss: Morphine does not cause hair loss.
✘ Hypertension: Opioids do not usually cause high BP.'),
('Oncology · Side Effects & Symptom Management', 'Which is a sign of opioid toxicity?', '["Diarrhoea and sweating", "High fever", "Dilated pupils and fast breathing", "Pinpoint pupils, drowsiness and slow breathing"]'::jsonb, 3, '✔ Pinpoint pupils, drowsiness and slow breathing: Excess opioid depresses the brain and breathing; muscle jerks and confusion can also occur.

Why the other options are wrong:
✘ Dilated pupils and fast breathing: These are the opposite of opioid effects.
✘ Diarrhoea and sweating: These are signs of opioid withdrawal.
✘ High fever: Fever is not a sign of opioid toxicity.'),
('Oncology · Side Effects & Symptom Management', 'In the WHO analgesic ladder, a patient with moderate pain not controlled by paracetamol should next be given', '["High-dose IV morphine first", "Stop all analgesia", "A weak opioid such as codeine or tramadol with a non-opioid", "A sleeping tablet only"]'::jsonb, 2, '✔ A weak opioid such as codeine or tramadol with a non-opioid: Step 2 adds a weak opioid to the non-opioid.

Why the other options are wrong:
✘ Stop all analgesia: Pain must be treated.
✘ High-dose IV morphine first: Step 3 is for severe pain.
✘ A sleeping tablet only: Sedation does not treat pain.'),
('Oncology · Side Effects & Symptom Management', 'Alopecia from chemotherapy is best explained to the patient as', '["A sign that the treatment has failed", "Always permanent", "Prevented by washing hair daily", "Usually temporary, with regrowth starting a few weeks after treatment ends"]'::jsonb, 3, '✔ Usually temporary, with regrowth starting a few weeks after treatment ends: Hair follicles recover; the new hair may differ in texture or colour.

Why the other options are wrong:
✘ Always permanent: Most chemotherapy hair loss is temporary.
✘ A sign that the treatment has failed: Hair loss does not show whether treatment works.
✘ Prevented by washing hair daily: Washing does not prevent it.'),
('Oncology · Palliative & End-of-Life Care', 'When should palliative care begin for a patient with advanced cancer?', '["From diagnosis of a life-limiting illness, alongside active treatment", "Only if the family asks", "Only in the last 24 hours of life", "Only after all treatment has stopped"]'::jsonb, 0, '✔ From diagnosis of a life-limiting illness, alongside active treatment: Early palliative care improves quality of life and symptom control.

Why the other options are wrong:
✘ Only in the last 24 hours of life: Palliative care is not only terminal care.
✘ Only after all treatment has stopped: It can be given together with treatment.
✘ Only if the family asks: It is offered according to need.'),
('Oncology · Palliative & End-of-Life Care', 'Which protocol is widely used for breaking bad news?', '["ABCDE", "SPIKES", "SBAR", "PQRST"]'::jsonb, 1, '✔ SPIKES: Setting, Perception, Invitation, Knowledge, Emotions, Strategy and summary.

Why the other options are wrong:
✘ SBAR: SBAR is for handing over clinical information.
✘ ABCDE: ABCDE is for assessing an acutely ill patient.
✘ PQRST: PQRST is for assessing pain.'),
('Oncology · Palliative & End-of-Life Care', 'Which is part of good care in the last days of life?', '["Forcing food and fluids by mouth", "Mouth care, regular repositioning and managing pain, secretions and agitation", "Keeping the family out of the room", "Daily blood tests to monitor electrolytes"]'::jsonb, 1, '✔ Mouth care, regular repositioning and managing pain, secretions and agitation: Comfort measures and family support are the priorities.

Why the other options are wrong:
✘ Daily blood tests to monitor electrolytes: Routine tests usually stop at the end of life.
✘ Forcing food and fluids by mouth: This can cause choking and distress.
✘ Keeping the family out of the room: Family presence is supported.'),
('Oncology · Common Cancers', 'When should a woman do breast self-examination?', '["Monthly, about a week after her period ends", "Daily during the period", "Only if she has pain", "Once a year only"]'::jsonb, 0, '✔ Monthly, about a week after her period ends: The breasts are least lumpy and tender then; postmenopausal women choose a fixed day each month.

Why the other options are wrong:
✘ Daily during the period: Breasts are tender and lumpy during the period.
✘ Once a year only: Monthly examination helps a woman know her normal breasts.
✘ Only if she has pain: Most breast cancers are painless.'),
('Oncology · Common Cancers', 'Which breast lump is most suspicious of cancer?', '["A soft, mobile, smooth lump in a young woman", "A painful red warm area in a breastfeeding mother", "A hard, painless, irregular lump fixed to the skin or chest wall", "A tender lump that changes with the menstrual cycle"]'::jsonb, 2, '✔ A hard, painless, irregular lump fixed to the skin or chest wall: These features suggest an invasive cancer and need urgent triple assessment.

Why the other options are wrong:
✘ A soft, mobile, smooth lump in a young woman: This is typical of a fibroadenoma.
✘ A tender lump that changes with the menstrual cycle: This suggests benign breast change.
✘ A painful red warm area in a breastfeeding mother: This suggests mastitis or abscess.'),
('Oncology · Common Cancers', 'Peau d''orange of the breast skin is caused by', '["A normal ageing change", "Mastitis in all cases", "Over-use of skin cream", "Blocked lymph drainage by cancer causing skin oedema"]'::jsonb, 3, '✔ Blocked lymph drainage by cancer causing skin oedema: The skin swells around the hair follicles, giving an orange-peel look.

Why the other options are wrong:
✘ A normal ageing change: Peau d''orange is never normal.
✘ Mastitis in all cases: It is a warning sign of locally advanced or inflammatory cancer.
✘ Over-use of skin cream: Skin products do not cause it.'),
('Oncology · Common Cancers', 'What is triple assessment for a breast lump?', '["Clinical examination, imaging and biopsy", "Blood count, urine test and X-ray", "Mammogram, MRI and CT only", "Self-examination three times"]'::jsonb, 0, '✔ Clinical examination, imaging and biopsy: Using all three gives the most accurate diagnosis.

Why the other options are wrong:
✘ Blood count, urine test and X-ray: These do not diagnose breast cancer.
✘ Self-examination three times: This is not triple assessment.
✘ Mammogram, MRI and CT only: Imaging alone does not give tissue diagnosis.'),
('Oncology · Common Cancers', 'After a left mastectomy with axillary clearance, which nursing advice is correct?', '["Avoid blood pressure readings, injections and blood samples on the left arm", "Carry heavy bags on the left side to strengthen it", "Keep the left arm still in a sling for 6 weeks", "Use the left arm for all cannulas"]'::jsonb, 0, '✔ Avoid blood pressure readings, injections and blood samples on the left arm: Lymph drainage is reduced, so these increase the risk of lymphoedema and infection.

Why the other options are wrong:
✘ Keep the left arm still in a sling for 6 weeks: Gentle early exercises are encouraged.
✘ Use the left arm for all cannulas: The opposite arm should be used.
✘ Carry heavy bags on the left side to strengthen it: Heavy loads increase lymphoedema risk.'),
('Oncology · Common Cancers', 'Which virus types cause most cervical cancers?', '["HPV 6 and 11", "HPV 16 and 18", "Hepatitis B", "Herpes simplex type 1"]'::jsonb, 1, '✔ HPV 16 and 18: These high-risk HPV types cause about 70% of cervical cancers.

Why the other options are wrong:
✘ HPV 6 and 11: These cause genital warts.
✘ Herpes simplex type 1: HSV-1 does not cause cervical cancer.
✘ Hepatitis B: Hepatitis B causes liver cancer.'),
('Oncology · Common Cancers', 'What is the commonest symptom of cervical cancer?', '["Bleeding after sexual intercourse", "Painful urination only", "Severe headache", "Breast pain"]'::jsonb, 0, '✔ Bleeding after sexual intercourse: Post-coital and irregular bleeding are the key warning signs.

Why the other options are wrong:
✘ Severe headache: Headache is not a symptom of cervical cancer.
✘ Breast pain: Breast pain is unrelated.
✘ Painful urination only: This suggests urinary infection.'),
('Oncology · Common Cancers', 'At what age is HPV vaccination recommended for girls?', '["9–14 years, before sexual activity starts", "Only after age 50", "Only after a positive Pap smear", "At birth"]'::jsonb, 0, '✔ 9–14 years, before sexual activity starts: The vaccine works best before exposure to HPV.

Why the other options are wrong:
✘ Only after age 50: Vaccination is aimed at young people before exposure.
✘ At birth: It is not given at birth.
✘ Only after a positive Pap smear: It prevents infection and is not a treatment.'),
('Oncology · Common Cancers', 'Which is a risk factor for breast cancer?', '["Having children at a young age", "Early menarche and late menopause", "Regular physical activity", "Breastfeeding for many months"]'::jsonb, 1, '✔ Early menarche and late menopause: Longer lifetime exposure to oestrogen increases risk.

Why the other options are wrong:
✘ Breastfeeding for many months: Breastfeeding lowers risk.
✘ Having children at a young age: An early first pregnancy lowers risk.
✘ Regular physical activity: Exercise lowers risk.'),
('Oncology · Common Cancers', 'Which gene mutation strongly increases the risk of breast and ovarian cancer?', '["Sickle cell gene", "Philadelphia chromosome", "BRCA1 or BRCA2", "HLA-B27"]'::jsonb, 2, '✔ BRCA1 or BRCA2: These tumour suppressor gene mutations are inherited and greatly raise the risk.

Why the other options are wrong:
✘ Sickle cell gene: This causes sickle cell disease.
✘ Philadelphia chromosome: This is linked with chronic myeloid leukaemia.
✘ HLA-B27: This is linked with ankylosing spondylitis.');

insert into public.questions (id, topic, source, q, opts, ans_idx, exp, category, category_icon, is_active, is_legacy, programme)
select (select coalesce(max(id), 0) from public.questions) + row_number() over (order by d.n),
       d.category, 'Oncology Nursing Illustrated (Dec 2026)', d.q, d.opts, d.ans_idx, d.exp, d.category, '', true, false, 'onc'
  from pn_new d
 where not exists (
   select 1 from public.questions y
    where y.programme = 'onc' and y.q = d.q
 );

select count(*) as new_class_note_questions
  from public.questions
 where programme = 'onc' and source = 'Oncology Nursing Illustrated (Dec 2026)';

commit;
