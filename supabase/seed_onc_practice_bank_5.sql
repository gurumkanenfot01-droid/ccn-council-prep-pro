-- Oncology Nursing: practice questions batch 5 (cancer biology, central lines and nutrition, care planning and management, children's and blood cancers, supportive drugs, side effects, emergencies, screening, ethics and research, clinical scenarios)
-- (151 questions). Each explanation says why the right answer is right and why each wrong option is wrong.
-- Run in the Supabase SQL editor. Safe to run more than once: a question already in the
-- Oncology bank (same wording) is skipped. Only the Oncology Nursing app sees these.
--   Oncology · Cancer Biology & Epidemiology: 15
--   Oncology · Chemotherapy & Safe Handling: 4
--   Oncology · Common Cancers: 18
--   Oncology · Haematological Cancers & Transplant: 12
--   Oncology · Nursing Process, Management & Infection Control: 14
--   Oncology · Oncologic Emergencies: 10
--   Oncology · Paediatric Oncology: 12
--   Oncology · Palliative & End-of-Life Care: 4
--   Oncology · Pharmacology & Calculations: 18
--   Oncology · Prevention, Screening & Diagnosis: 8
--   Oncology · Psychosocial Care, Ethics & Research: 10
--   Oncology · Radiotherapy, Surgery & Other Treatments: 3
--   Oncology · Side Effects & Symptom Management: 14
--   Oncology · Vascular Access & Nutrition: 9
set lock_timeout = '10s';
begin;
create temporary table pn_new (n serial, category text, q text, opts jsonb, ans_idx int, exp text) on commit drop;
insert into pn_new (category, q, opts, ans_idx, exp) values
('Oncology · Cancer Biology & Epidemiology', 'Hypertrophy means', '["An increase in the size of cells, making an organ larger", "An increase in the number of cells", "Uncontrolled malignant growth", "Change to another cell type"]'::jsonb, 0, '✔ An increase in the size of cells, making an organ larger: Example: heart muscle in hypertension. It is not cancer.

Why the other options are wrong:
✘ An increase in the number of cells: That is hyperplasia.
✘ Change to another cell type: That is metaplasia.
✘ Uncontrolled malignant growth: That is neoplasia.'),
('Oncology · Cancer Biology & Epidemiology', 'A benign tumour of glandular epithelium is called', '["An adenoma", "An adenocarcinoma", "A lipoma", "A sarcoma"]'::jsonb, 0, '✔ An adenoma: Some, such as colon adenomas (polyps), can become adenocarcinomas.

Why the other options are wrong:
✘ An adenocarcinoma: The malignant version.
✘ A lipoma: A benign fat tumour.
✘ A sarcoma: A malignant connective tissue tumour.'),
('Oncology · Cancer Biology & Epidemiology', 'A lipoma is', '["A malignant tumour of fat", "A benign tumour of fat cells", "A cancer of the liver", "A cancer of the lymph nodes"]'::jsonb, 1, '✔ A benign tumour of fat cells: It is soft, mobile and usually harmless.

Why the other options are wrong:
✘ A malignant tumour of fat: That is liposarcoma.
✘ A cancer of the lymph nodes: That is lymphoma.
✘ A cancer of the liver: That is hepatoma.'),
('Oncology · Cancer Biology & Epidemiology', 'A malignant tumour of fat tissue is called', '["Leiomyoma", "Liposarcoma", "Lymphoma", "Lipoma"]'::jsonb, 1, '✔ Liposarcoma: Sarcomas arise in connective tissues such as fat, muscle and bone.

Why the other options are wrong:
✘ Lipoma: Benign.
✘ Lymphoma: Lymphoid tissue.
✘ Leiomyoma: Benign smooth muscle tumour (e.g. fibroid).'),
('Oncology · Cancer Biology & Epidemiology', 'Uterine fibroids are benign tumours called', '["Melanomas", "Lymphomas", "Leiomyomas (smooth muscle tumours)", "Carcinomas"]'::jsonb, 2, '✔ Leiomyomas (smooth muscle tumours): Malignant change to leiomyosarcoma is rare.

Why the other options are wrong:
✘ Carcinomas: Malignant epithelial tumours.
✘ Lymphomas: Lymphoid tumours.
✘ Melanomas: Pigment cell tumours.'),
('Oncology · Cancer Biology & Epidemiology', 'Seeding of tumour cells along a biopsy needle track or surgical wound is called', '["Haematogenous spread", "Implantation spread", "Apoptosis", "Lymphatic spread"]'::jsonb, 1, '✔ Implantation spread: Careful technique reduces this risk.

Why the other options are wrong:
✘ Lymphatic spread: Through lymph vessels.
✘ Haematogenous spread: Through blood.
✘ Apoptosis: Programmed cell death.'),
('Oncology · Cancer Biology & Epidemiology', 'Haematogenous spread of cancer commonly goes to', '["The hair", "The lungs, liver, bone and brain", "The nails only", "The teeth"]'::jsonb, 1, '✔ The lungs, liver, bone and brain: These organs have rich blood supplies.

Why the other options are wrong:
✘ The hair: Not a site.
✘ The nails only: Not typical.
✘ The teeth: Not typical.'),
('Oncology · Cancer Biology & Epidemiology', 'The doubling time of a tumour means', '["The time taken for the tumour to double in size or cell number", "The time between chemotherapy cycles", "The age at which cancer appears", "The time to double the dose"]'::jsonb, 0, '✔ The time taken for the tumour to double in size or cell number: Fast-growing tumours with short doubling times often respond to chemotherapy.

Why the other options are wrong:
✘ The time between chemotherapy cycles: Not the meaning.
✘ The time to double the dose: Not the meaning.
✘ The age at which cancer appears: Not the meaning.'),
('Oncology · Cancer Biology & Epidemiology', 'A tumour about 1 cm in diameter contains roughly', '["One billion (10⁹) cells", "1,000 cells", "100 cells", "One cell"]'::jsonb, 0, '✔ One billion (10⁹) cells: By the time a tumour can be felt, it has already undergone many doublings.

Why the other options are wrong:
✘ 100 cells: Far too few.
✘ 1,000 cells: Far too few.
✘ One cell: Not correct.'),
('Oncology · Cancer Biology & Epidemiology', 'Ultraviolet radiation from the sun causes skin cancer mainly by', '["Thinning the blood", "Causing infection", "Damaging DNA in skin cells", "Blocking hormones"]'::jsonb, 2, '✔ Damaging DNA in skin cells: People with albinism lack protective melanin and are at very high risk.

Why the other options are wrong:
✘ Causing infection: Not the mechanism.
✘ Blocking hormones: Not the mechanism.
✘ Thinning the blood: Not the mechanism.'),
('Oncology · Cancer Biology & Epidemiology', 'Which dietary factor is associated with a LOWER risk of colorectal cancer?', '["Heavy alcohol use", "High fibre intake from whole grains, vegetables, fruit and legumes", "Low fibre diet", "Large amounts of processed meat"]'::jsonb, 1, '✔ High fibre intake from whole grains, vegetables, fruit and legumes: Processed and red meats raise the risk.

Why the other options are wrong:
✘ Large amounts of processed meat: Raises risk.
✘ Heavy alcohol use: Raises risk.
✘ Low fibre diet: Raises risk.'),
('Oncology · Cancer Biology & Epidemiology', 'Indoor air pollution from burning wood and charcoal for cooking is linked with', '["Retinoblastoma", "Breast cancer only", "Wilms tumour", "Lung and other respiratory cancers"]'::jsonb, 3, '✔ Lung and other respiratory cancers: Better ventilation and cleaner fuels reduce exposure.

Why the other options are wrong:
✘ Breast cancer only: Not the main link.
✘ Retinoblastoma: Genetic.
✘ Wilms tumour: Not linked.'),
('Oncology · Cancer Biology & Epidemiology', 'Benzene exposure in petrol and chemical industries is linked with', '["Cervical cancer", "Melanoma of the sole", "Leukaemia", "Retinoblastoma"]'::jsonb, 2, '✔ Leukaemia: Workers should use protective equipment and good ventilation.

Why the other options are wrong:
✘ Cervical cancer: Not linked.
✘ Retinoblastoma: Not linked.
✘ Melanoma of the sole: Not linked.'),
('Oncology · Cancer Biology & Epidemiology', 'Hormone replacement therapy (combined) for a long time slightly increases the risk of', '["Kaposi sarcoma", "Retinoblastoma", "Breast cancer", "Testicular cancer"]'::jsonb, 2, '✔ Breast cancer: Use the lowest effective dose for the shortest time and review regularly.

Why the other options are wrong:
✘ Testicular cancer: Not relevant.
✘ Retinoblastoma: Not relevant.
✘ Kaposi sarcoma: Not relevant.'),
('Oncology · Cancer Biology & Epidemiology', 'Breastfeeding reduces a woman''s risk of', '["Breast and ovarian cancer", "Prostate cancer", "Leukaemia only", "Lung cancer from smoking"]'::jsonb, 0, '✔ Breast and ovarian cancer: Longer total breastfeeding gives more protection.

Why the other options are wrong:
✘ Lung cancer from smoking: Not the main effect.
✘ Leukaemia only: Not the main effect.
✘ Prostate cancer: Not relevant.'),
('Oncology · Vascular Access & Nutrition', 'When measuring a PICC''s external length, an increase compared with insertion suggests', '["The arm has shortened", "The catheter has migrated out and the tip may no longer be central", "Infection only", "Normal growth of the catheter"]'::jsonb, 1, '✔ The catheter has migrated out and the tip may no longer be central: Do not use it for vesicants until position is confirmed; report.

Why the other options are wrong:
✘ Normal growth of the catheter: Catheters do not grow.
✘ The arm has shortened: Not correct.
✘ Infection only: Not indicated by length.'),
('Oncology · Vascular Access & Nutrition', 'A "pinch-off" sign with a chest port means', '["The catheter is compressed between the clavicle and first rib, causing intermittent occlusion that changes with arm position", "Normal port function", "Infection at the port", "Skin pinching during access"]'::jsonb, 0, '✔ The catheter is compressed between the clavicle and first rib, causing intermittent occlusion that changes with arm position: It can lead to catheter fracture; report for imaging.

Why the other options are wrong:
✘ Normal port function: Not normal.
✘ Skin pinching during access: Not the meaning.
✘ Infection at the port: Different problem.'),
('Oncology · Vascular Access & Nutrition', 'The correct order when collecting blood from a central line for culture is', '["Use the first sample after a heparin lock for clotting tests", "Draw cultures first from the line without discarding (or as per policy), and take a peripheral culture too", "Take only peripheral blood ever", "Flush the line with antibiotic first"]'::jsonb, 1, '✔ Draw cultures first from the line without discarding (or as per policy), and take a peripheral culture too: Comparing cultures helps diagnose line infection.

Why the other options are wrong:
✘ Flush the line with antibiotic first: Gives false-negative cultures.
✘ Take only peripheral blood ever: Both are useful.
✘ Use the first sample after a heparin lock for clotting tests: Gives false results.'),
('Oncology · Vascular Access & Nutrition', 'A heparin lock may be avoided in a patient with', '["Breast cancer", "Heparin-induced thrombocytopenia or heparin allergy", "Normal clotting", "Nausea"]'::jsonb, 1, '✔ Heparin-induced thrombocytopenia or heparin allergy: Use saline or another locking solution as per policy.

Why the other options are wrong:
✘ Normal clotting: No reason to avoid.
✘ Breast cancer: Not a contraindication.
✘ Nausea: Not a contraindication.'),
('Oncology · Vascular Access & Nutrition', 'Signs of dehydration in a patient with a high-output ileostomy include', '["Thirst, dark urine, low urine output, dizziness and output over 1.5–2 litres a day", "Increased energy", "Excessive urine output", "Weight gain and oedema"]'::jsonb, 0, '✔ Thirst, dark urine, low urine output, dizziness and output over 1.5–2 litres a day: Give oral rehydration solution and report.

Why the other options are wrong:
✘ Weight gain and oedema: Opposite.
✘ Increased energy: Not typical.
✘ Excessive urine output: Urine falls.'),
('Oncology · Vascular Access & Nutrition', 'For a patient with cancer cachexia, the main nutritional aim in early disease is', '["To eat only fruit", "To maintain weight and muscle with energy- and protein-rich intake and treat symptoms that reduce eating", "To fast during chemotherapy", "To lose weight deliberately"]'::jsonb, 1, '✔ To maintain weight and muscle with energy- and protein-rich intake and treat symptoms that reduce eating: Exercise helps preserve muscle.

Why the other options are wrong:
✘ To lose weight deliberately: Harmful.
✘ To fast during chemotherapy: Not recommended.
✘ To eat only fruit: Not enough protein or energy.'),
('Oncology · Vascular Access & Nutrition', 'A patient with head and neck cancer has lost 12% of body weight and cannot swallow safely. The best feeding route is', '["Enteral feeding through a nasogastric or gastrostomy tube", "Parenteral nutrition as first choice", "No feeding", "Oral feeding only, encouraging larger meals"]'::jsonb, 0, '✔ Enteral feeding through a nasogastric or gastrostomy tube: The gut works, so enteral is preferred to parenteral.

Why the other options are wrong:
✘ Oral feeding only, encouraging larger meals: Unsafe swallow.
✘ Parenteral nutrition as first choice: Only if the gut cannot be used.
✘ No feeding: Leads to malnutrition.'),
('Oncology · Vascular Access & Nutrition', 'The "MUST" tool is used to', '["Calculate BSA", "Grade mucositis", "Screen adults for malnutrition risk using BMI, weight loss and acute illness", "Assess pain"]'::jsonb, 2, '✔ Screen adults for malnutrition risk using BMI, weight loss and acute illness: High scores need dietitian referral.

Why the other options are wrong:
✘ Grade mucositis: Not its use.
✘ Calculate BSA: Not its use.
✘ Assess pain: Not its use.'),
('Oncology · Vascular Access & Nutrition', 'Zinc deficiency in cancer patients may cause', '["Taste changes, poor wound healing and skin problems", "Increased appetite only", "High platelets", "Hair growth"]'::jsonb, 0, '✔ Taste changes, poor wound healing and skin problems: Address nutrition broadly.

Why the other options are wrong:
✘ Hair growth: Not typical.
✘ Increased appetite only: Not typical.
✘ High platelets: Not typical.'),
('Oncology · Nursing Process, Management & Infection Control', 'An example of SUBJECTIVE data in oncology assessment is', '["Weight 54 kg", "\"I feel very tired and my mouth is sore\"", "Temperature 38.4 °C", "Platelet count 20 × 10⁹/L"]'::jsonb, 1, '✔ "I feel very tired and my mouth is sore": Subjective data are what the patient reports.

Why the other options are wrong:
✘ Temperature 38.4 °C: Objective.
✘ Platelet count 20 × 10⁹/L: Objective.
✘ Weight 54 kg: Objective.'),
('Oncology · Nursing Process, Management & Infection Control', 'Which is an example of a nursing-sensitive quality indicator in oncology?', '["Price of chemotherapy drugs", "Number of radiotherapy machines in the country", "Rate of patients with a documented pain assessment and reassessment", "National cancer incidence"]'::jsonb, 2, '✔ Rate of patients with a documented pain assessment and reassessment: It reflects nursing care quality.

Why the other options are wrong:
✘ Number of radiotherapy machines in the country: Not nursing-sensitive.
✘ National cancer incidence: Not nursing-sensitive.
✘ Price of chemotherapy drugs: Not nursing-sensitive.'),
('Oncology · Nursing Process, Management & Infection Control', 'A newly qualified nurse on an oncology unit should give chemotherapy only after', '["Watching once", "Being asked by a relative", "Reading the drug label", "Completing training and being assessed as competent"]'::jsonb, 3, '✔ Completing training and being assessed as competent: This protects patients and staff.

Why the other options are wrong:
✘ Watching once: Not enough.
✘ Reading the drug label: Not enough.
✘ Being asked by a relative: Not appropriate.'),
('Oncology · Nursing Process, Management & Infection Control', 'Clinical audit in a chemotherapy unit means', '["Research on new drugs", "Punishing staff", "Measuring practice against agreed standards, making changes and re-measuring", "Counting the money spent only"]'::jsonb, 2, '✔ Measuring practice against agreed standards, making changes and re-measuring: For example, auditing door-to-antibiotic times.

Why the other options are wrong:
✘ Counting the money spent only: Not audit.
✘ Punishing staff: Not audit.
✘ Research on new drugs: That is research.'),
('Oncology · Nursing Process, Management & Infection Control', 'Burnout in oncology nurses may show as', '["Increased enthusiasm every day", "Better sleep", "Emotional exhaustion, detachment from patients and reduced sense of accomplishment", "More time for hobbies"]'::jsonb, 2, '✔ Emotional exhaustion, detachment from patients and reduced sense of accomplishment: Supervision, debriefing and self-care help.

Why the other options are wrong:
✘ Increased enthusiasm every day: Not burnout.
✘ Better sleep: Not typical.
✘ More time for hobbies: Not typical.'),
('Oncology · Nursing Process, Management & Infection Control', 'Standard precautions apply to', '["Only patients receiving chemotherapy", "Only patients with known HIV", "All patients at all times, regardless of diagnosis", "Only in theatre"]'::jsonb, 2, '✔ All patients at all times, regardless of diagnosis: They include hand hygiene, PPE, safe sharps and waste handling.

Why the other options are wrong:
✘ Only patients with known HIV: Applies to all.
✘ Only patients receiving chemotherapy: Applies to all.
✘ Only in theatre: Applies everywhere.'),
('Oncology · Nursing Process, Management & Infection Control', 'Sharps injury from a needle used on a patient should be followed by', '["Sucking the wound", "Ignoring it if the patient looks well", "Encouraging bleeding, washing with soap and water, reporting and seeking post-exposure assessment urgently", "Waiting a week before reporting"]'::jsonb, 2, '✔ Encouraging bleeding, washing with soap and water, reporting and seeking post-exposure assessment urgently: HIV PEP works best within hours.

Why the other options are wrong:
✘ Sucking the wound: Not advised.
✘ Ignoring it if the patient looks well: Risk cannot be judged by appearance.
✘ Waiting a week before reporting: Too late for PEP.'),
('Oncology · Paediatric Oncology', 'A child receiving vincristine complains of jaw pain. This is', '["Unrelated to treatment", "Always a dental abscess", "A recognised neurotoxic side effect of vincristine", "A sign of Burkitt lymphoma recurrence only"]'::jsonb, 2, '✔ A recognised neurotoxic side effect of vincristine: Give analgesia and report; it usually settles.

Why the other options are wrong:
✘ Always a dental abscess: Consider vincristine first.
✘ A sign of Burkitt lymphoma recurrence only: Not necessarily.
✘ Unrelated to treatment: It is a known effect.'),
('Oncology · Paediatric Oncology', 'Foot drop and difficulty walking in a child on vincristine suggest', '["Malaria", "Normal tiredness", "Peripheral neuropathy", "Growth spurt"]'::jsonb, 2, '✔ Peripheral neuropathy: Report; dose modification and physiotherapy may be needed.

Why the other options are wrong:
✘ Normal tiredness: Must be assessed.
✘ Malaria: Not typical.
✘ Growth spurt: Not correct.'),
('Oncology · Paediatric Oncology', 'The nurse uses the FLACC scale for', '["Assessing pain in young or non-verbal children using face, legs, activity, cry and consolability", "Measuring growth", "Calculating chemotherapy doses", "Assessing mucositis"]'::jsonb, 0, '✔ Assessing pain in young or non-verbal children using face, legs, activity, cry and consolability: Each scores 0–2, total 0–10.

Why the other options are wrong:
✘ Calculating chemotherapy doses: Not its use.
✘ Assessing mucositis: Not its use.
✘ Measuring growth: Not its use.'),
('Oncology · Paediatric Oncology', 'Children with cancer should receive which vaccine catch-up after treatment?', '["None ever again", "The routine vaccines missed or lost, as advised by the oncology team, usually 3–6 months after chemotherapy ends", "Live vaccines during chemotherapy", "Only yellow fever during induction"]'::jsonb, 1, '✔ The routine vaccines missed or lost, as advised by the oncology team, usually 3–6 months after chemotherapy ends: Immunity may need rebuilding.

Why the other options are wrong:
✘ None ever again: Catch-up is needed.
✘ Live vaccines during chemotherapy: Contraindicated.
✘ Only yellow fever during induction: Contraindicated.'),
('Oncology · Paediatric Oncology', 'An adolescent with cancer may be particularly concerned about', '["Retirement", "Nothing, adolescents cope like adults always", "Only toys and games", "Body image, peer acceptance, independence and fertility"]'::jsonb, 3, '✔ Body image, peer acceptance, independence and fertility: Teenage and young adult care addresses these needs.

Why the other options are wrong:
✘ Nothing, adolescents cope like adults always: They have specific needs.
✘ Only toys and games: More relevant to young children.
✘ Retirement: Not relevant.'),
('Oncology · Haematological Cancers & Transplant', 'The induction phase of leukaemia treatment aims to', '["Provide end-of-life care", "Prevent hair loss", "Collect stem cells only", "Achieve complete remission by clearing leukaemia cells from the blood and marrow"]'::jsonb, 3, '✔ Achieve complete remission by clearing leukaemia cells from the blood and marrow: It is followed by consolidation and maintenance.

Why the other options are wrong:
✘ Prevent hair loss: Not its aim.
✘ Collect stem cells only: Not its aim.
✘ Provide end-of-life care: Not its aim.'),
('Oncology · Haematological Cancers & Transplant', 'Complete remission in acute leukaemia means', '["The spleen has been removed", "The patient is permanently cured", "No blood tests are needed again", "Normal blood counts and fewer than 5% blasts in the bone marrow, with no other signs of disease"]'::jsonb, 3, '✔ Normal blood counts and fewer than 5% blasts in the bone marrow, with no other signs of disease: Treatment continues to prevent relapse.

Why the other options are wrong:
✘ The patient is permanently cured: Relapse can occur.
✘ No blood tests are needed again: Follow-up continues.
✘ The spleen has been removed: Not the meaning.'),
('Oncology · Haematological Cancers & Transplant', 'Acute promyelocytic leukaemia (APL) is an emergency because', '["It causes severe bleeding from DIC early on", "It never responds to treatment", "It causes hair growth", "It is contagious"]'::jsonb, 0, '✔ It causes severe bleeding from DIC early on: Treatment with all-trans retinoic acid (ATRA) starts as soon as it is suspected.

Why the other options are wrong:
✘ It never responds to treatment: It is highly curable.
✘ It causes hair growth: Not correct.
✘ It is contagious: Not correct.'),
('Oncology · Haematological Cancers & Transplant', 'Differentiation syndrome during ATRA treatment for APL presents with', '["Hair loss only", "Improved breathing", "Fever, breathlessness, weight gain, fluid around the lungs and low BP", "Increased appetite only"]'::jsonb, 2, '✔ Fever, breathlessness, weight gain, fluid around the lungs and low BP: Report immediately; steroids are given.

Why the other options are wrong:
✘ Hair loss only: Not typical.
✘ Increased appetite only: Not typical.
✘ Improved breathing: Opposite.'),
('Oncology · Haematological Cancers & Transplant', 'Monoclonal gammopathy of undetermined significance (MGUS) is', '["An infection", "A type of leukaemia", "A pre-malignant condition with a small paraprotein that can progress to myeloma", "Advanced myeloma needing urgent chemotherapy"]'::jsonb, 2, '✔ A pre-malignant condition with a small paraprotein that can progress to myeloma: It is monitored without treatment.

Why the other options are wrong:
✘ Advanced myeloma needing urgent chemotherapy: Not correct.
✘ A type of leukaemia: Not correct.
✘ An infection: Not correct.'),
('Oncology · Haematological Cancers & Transplant', 'Polycythaemia vera, a myeloproliferative cancer, causes', '["Low platelets always", "No symptoms ever", "Too many red cells, thick blood, headache, itching after bathing and clot risk", "Too few red cells"]'::jsonb, 2, '✔ Too many red cells, thick blood, headache, itching after bathing and clot risk: Treatment includes venesection and aspirin.

Why the other options are wrong:
✘ Too few red cells: Opposite.
✘ Low platelets always: Not typical.
✘ No symptoms ever: Symptoms are common.'),
('Oncology · Chemotherapy & Safe Handling', 'Cytotoxic drugs being transported between pharmacy and ward should be', '["Carried in open hands through the hospital", "Carried by patients'' relatives", "In sealed, labelled, leak-proof containers carried by trained staff with a spill kit available", "Sent through the general mail"]'::jsonb, 2, '✔ In sealed, labelled, leak-proof containers carried by trained staff with a spill kit available: This prevents spills in public areas.

Why the other options are wrong:
✘ Carried in open hands through the hospital: Risk of spills.
✘ Sent through the general mail: Unsafe.
✘ Carried by patients'' relatives: Unsafe.'),
('Oncology · Chemotherapy & Safe Handling', 'After chemotherapy given at home, linen soiled with body fluids within 48 hours should be', '["Burned in the street", "Washed by hand without gloves", "Mixed with the family''s laundry in cold water", "Washed separately on a hot cycle, handled with gloves"]'::jsonb, 3, '✔ Washed separately on a hot cycle, handled with gloves: Protects family members.

Why the other options are wrong:
✘ Washed by hand without gloves: Unsafe.
✘ Mixed with the family''s laundry in cold water: Spreads contamination.
✘ Burned in the street: Not necessary.'),
('Oncology · Chemotherapy & Safe Handling', 'Which is a vesicant that requires a WARM compress after extravasation?', '["Epirubicin", "Daunorubicin", "Doxorubicin", "Vinblastine"]'::jsonb, 3, '✔ Vinblastine: Warmth disperses vinca alkaloids; hyaluronidase may be given.

Why the other options are wrong:
✘ Doxorubicin: Requires cold.
✘ Epirubicin: Requires cold.
✘ Daunorubicin: Requires cold.'),
('Oncology · Chemotherapy & Safe Handling', 'The safest IV site for a peripheral vesicant infusion is', '["The back of the hand", "The antecubital fossa", "A vein in a lymphoedematous arm", "A large vein in the forearm, away from joints, inserted on the same day"]'::jsonb, 3, '✔ A large vein in the forearm, away from joints, inserted on the same day: Avoid the hand, wrist and antecubital fossa.

Why the other options are wrong:
✘ The back of the hand: Little tissue protects tendons.
✘ The antecubital fossa: Extravasation may go unnoticed and damage nerves.
✘ A vein in a lymphoedematous arm: Avoid.'),
('Oncology · Common Cancers', 'A 58-year-old man has dysphagia, weight loss and a history of heavy smoking and drinking very hot tea. The investigation of choice is', '["Upper GI endoscopy with biopsy", "Urine test", "Chest X-ray only", "Mammogram"]'::jsonb, 0, '✔ Upper GI endoscopy with biopsy: It allows direct view and tissue diagnosis of oesophageal cancer.

Why the other options are wrong:
✘ Chest X-ray only: Cannot diagnose.
✘ Urine test: Not relevant.
✘ Mammogram: Not relevant.'),
('Oncology · Common Cancers', 'A patient with colorectal cancer and liver metastases is having palliative chemotherapy. Which marker is most useful to monitor response?', '["CEA", "PSA", "β-hCG", "CA-125"]'::jsonb, 0, '✔ CEA: A falling CEA suggests response; a rising CEA suggests progression.

Why the other options are wrong:
✘ PSA: Prostate.
✘ CA-125: Ovary.
✘ β-hCG: GTD/germ cell.'),
('Oncology · Common Cancers', 'A 25-year-old woman with a breast lump and a mother who died of breast cancer at 38 should be referred for', '["Triple assessment and genetic counselling", "Mammography only at age 70", "Antibiotics only", "Reassurance only"]'::jsonb, 0, '✔ Triple assessment and genetic counselling: Early-onset family history suggests a BRCA mutation.

Why the other options are wrong:
✘ Reassurance only: Inappropriate.
✘ Antibiotics only: Not indicated.
✘ Mammography only at age 70: Too late.'),
('Oncology · Common Cancers', 'A man with prostate cancer on hormone therapy has new difficulty passing urine and leg weakness. The nurse suspects', '["Side effect of a laxative", "Simple urinary tract infection", "Metastatic spinal cord compression", "Normal ageing"]'::jsonb, 2, '✔ Metastatic spinal cord compression: Urinary retention and leg weakness are late signs — urgent action is needed.

Why the other options are wrong:
✘ Simple urinary tract infection: Must exclude MSCC.
✘ Normal ageing: Not normal.
✘ Side effect of a laxative: Not correct.'),
('Oncology · Common Cancers', 'A patient with lung cancer and bone metastases has severe hip pain on weight bearing. The nurse should be alert to', '["Dehydration only", "Gout only", "An impending pathological fracture", "Normal muscle stiffness"]'::jsonb, 2, '✔ An impending pathological fracture: X-ray, limit weight-bearing and refer for orthopaedic assessment and radiotherapy.

Why the other options are wrong:
✘ Normal muscle stiffness: Not to be assumed.
✘ Gout only: Unlikely.
✘ Dehydration only: Not the cause.'),
('Oncology · Common Cancers', 'A pathological fracture is', '["A fracture that heals faster", "A type of skin cancer", "A fracture from a major road accident in healthy bone", "A fracture through bone weakened by disease, such as metastasis, with little or no trauma"]'::jsonb, 3, '✔ A fracture through bone weakened by disease, such as metastasis, with little or no trauma: Common in breast, prostate, lung, kidney and myeloma.

Why the other options are wrong:
✘ A fracture from a major road accident in healthy bone: That is traumatic.
✘ A fracture that heals faster: Usually slower.
✘ A type of skin cancer: Not correct.'),
('Oncology · Common Cancers', 'Gestational trophoblastic disease is followed up with serial β-hCG because', '["It checks kidney function", "β-hCG measures tumour size directly on X-ray", "Persistent or rising β-hCG indicates persistent disease needing chemotherapy", "It measures blood count"]'::jsonb, 2, '✔ Persistent or rising β-hCG indicates persistent disease needing chemotherapy: Pregnancy must be avoided during follow-up so results are reliable.

Why the other options are wrong:
✘ β-hCG measures tumour size directly on X-ray: It is a blood marker.
✘ It checks kidney function: Not correct.
✘ It measures blood count: Not correct.'),
('Oncology · Common Cancers', 'A woman of 65 has itching, a lump and an ulcer on the vulva for months. She has been treating it with creams. The nurse should', '["Advise urgent referral for examination and biopsy", "Advise more cream for a year", "Advise douching", "Reassure her it is normal ageing"]'::jsonb, 0, '✔ Advise urgent referral for examination and biopsy: Vulval cancer is often missed when treated as infection.

Why the other options are wrong:
✘ Advise more cream for a year: Delays diagnosis.
✘ Reassure her it is normal ageing: Not normal.
✘ Advise douching: Not appropriate.'),
('Oncology · Common Cancers', 'A man has a painless swelling of one testis. The nurse advises', '["Waiting until it becomes painful", "Applying hot compresses for a month", "Prompt medical review with scrotal ultrasound", "Herbal remedies only"]'::jsonb, 2, '✔ Prompt medical review with scrotal ultrasound: Testicular cancer is highly curable when found early.

Why the other options are wrong:
✘ Waiting until it becomes painful: Delays diagnosis.
✘ Applying hot compresses for a month: Delays diagnosis.
✘ Herbal remedies only: Delays diagnosis.'),
('Oncology · Common Cancers', 'Skin cancer in a person with albinism most commonly appears on', '["Under the nails only", "Sun-exposed areas such as the face, neck, shoulders and arms", "Inside the stomach", "The soles only"]'::jsonb, 1, '✔ Sun-exposed areas such as the face, neck, shoulders and arms: Regular skin checks and sun protection are essential.

Why the other options are wrong:
✘ The soles only: Acral melanoma is different.
✘ Inside the stomach: Not skin cancer.
✘ Under the nails only: Not the commonest site.'),
('Oncology · Common Cancers', 'Hepatocellular carcinoma in Nigeria often occurs in younger adults because of', '["Early-life hepatitis B infection and aflatoxin exposure", "Sun exposure", "Old age only", "Excessive fruit intake"]'::jsonb, 0, '✔ Early-life hepatitis B infection and aflatoxin exposure: Birth-dose vaccination is the key prevention.

Why the other options are wrong:
✘ Old age only: Occurs in younger adults too.
✘ Excessive fruit intake: Not correct.
✘ Sun exposure: Not correct.'),
('Oncology · Common Cancers', 'Painless enlarged cervical lymph nodes in a young adult with night sweats should be investigated with', '["Throat swab only", "Hair analysis", "Antibiotics for 6 months without review", "Excision biopsy of a lymph node"]'::jsonb, 3, '✔ Excision biopsy of a lymph node: It allows full histology to diagnose lymphoma.

Why the other options are wrong:
✘ Antibiotics for 6 months without review: Delays diagnosis.
✘ Throat swab only: Not adequate.
✘ Hair analysis: Not relevant.'),
('Oncology · Oncologic Emergencies', 'A patient with a central line, 10 days after chemotherapy, has rigors after the line is flushed and BP 85/45. Priority actions are', '["Give oral paracetamol and observe for 4 hours", "Continue flushing the line to clear it", "Call for help, ABC, IV fluids, cultures from the line and a peripheral vein, and broad-spectrum antibiotics within 1 hour", "Remove the line and send the patient home"]'::jsonb, 2, '✔ Call for help, ABC, IV fluids, cultures from the line and a peripheral vein, and broad-spectrum antibiotics within 1 hour: This is likely line-related neutropenic sepsis.

Why the other options are wrong:
✘ Continue flushing the line to clear it: May push more bacteria in.
✘ Give oral paracetamol and observe for 4 hours: Dangerous.
✘ Remove the line and send the patient home: Unsafe.'),
('Oncology · Oncologic Emergencies', 'A patient has hypercalcaemia and is on digoxin. The nurse should be particularly alert to', '["Hypoglycaemia", "Hair loss", "Skin rash", "Cardiac arrhythmias, because high calcium increases digoxin toxicity"]'::jsonb, 3, '✔ Cardiac arrhythmias, because high calcium increases digoxin toxicity: Monitor ECG and digoxin levels.

Why the other options are wrong:
✘ Hair loss: Not related.
✘ Hypoglycaemia: Not related.
✘ Skin rash: Not related.'),
('Oncology · Oncologic Emergencies', 'The safest position for a patient with suspected SVC obstruction while waiting for treatment is', '["Sitting upright with the head raised", "Prone", "Lying flat", "Trendelenburg (head down)"]'::jsonb, 0, '✔ Sitting upright with the head raised: Avoid lying flat and avoid IV cannulas in the arms if possible.

Why the other options are wrong:
✘ Lying flat: Worsens symptoms.
✘ Trendelenburg (head down): Worsens symptoms.
✘ Prone: Not appropriate.'),
('Oncology · Oncologic Emergencies', 'A patient with known brain metastases suddenly becomes drowsy with a slow pulse and high blood pressure. This suggests', '["Hypoglycaemia only", "Raised intracranial pressure (Cushing''s response)", "Normal sleep", "Dehydration only"]'::jsonb, 1, '✔ Raised intracranial pressure (Cushing''s response): Inform the doctor urgently; dexamethasone and other measures may be needed.

Why the other options are wrong:
✘ Normal sleep: Not normal.
✘ Hypoglycaemia only: Must also consider ICP.
✘ Dehydration only: Not this pattern.'),
('Oncology · Oncologic Emergencies', 'Hypoglycaemia in a cancer patient may be caused by', '["Radiotherapy to the hand", "Large tumours producing insulin-like growth factor, liver metastases, poor intake or insulinoma", "Hair loss", "Excess sugar intake only"]'::jsonb, 1, '✔ Large tumours producing insulin-like growth factor, liver metastases, poor intake or insulinoma: Check blood glucose in any drowsy patient.

Why the other options are wrong:
✘ Excess sugar intake only: Not the usual cause.
✘ Radiotherapy to the hand: Not related.
✘ Hair loss: Not related.'),
('Oncology · Side Effects & Symptom Management', 'A patient on capecitabine has painful, red, peeling palms and soles that stop daily activities. This is', '["Grade 3 hand–foot syndrome, needing treatment interruption and medical review", "Normal and needing no action", "Allergy to soap", "Fungal infection only"]'::jsonb, 0, '✔ Grade 3 hand–foot syndrome, needing treatment interruption and medical review: Teach early reporting of milder symptoms.

Why the other options are wrong:
✘ Normal and needing no action: Severe toxicity.
✘ Fungal infection only: Not the likely cause.
✘ Allergy to soap: Not the likely cause.'),
('Oncology · Side Effects & Symptom Management', 'A patient who had anthracyclines years ago now has breathlessness and ankle swelling. The nurse should suspect', '["Normal ageing only", "Asthma only", "Late cardiotoxicity (heart failure)", "Simple weight gain"]'::jsonb, 2, '✔ Late cardiotoxicity (heart failure): Survivors need long-term heart checks.

Why the other options are wrong:
✘ Normal ageing only: Must be investigated.
✘ Simple weight gain: Not the full picture.
✘ Asthma only: Different picture.'),
('Oncology · Side Effects & Symptom Management', 'Excessive daytime sleepiness weeks after cranial radiotherapy in a child is called', '["Tumour recurrence always", "Epilepsy always", "Meningitis always", "Somnolence syndrome"]'::jsonb, 3, '✔ Somnolence syndrome: It usually resolves; reassure the family.

Why the other options are wrong:
✘ Tumour recurrence always: Not always.
✘ Epilepsy always: Not typical.
✘ Meningitis always: Not typical.'),
('Oncology · Side Effects & Symptom Management', 'The most important teaching point for a patient with peripheral neuropathy is', '["To protect feet from injury — check feet daily, wear well-fitting shoes and test water temperature with an elbow", "To walk barefoot for better feeling", "To ignore it as it always disappears in days", "To use very hot water to improve circulation"]'::jsonb, 0, '✔ To protect feet from injury — check feet daily, wear well-fitting shoes and test water temperature with an elbow: Numb feet can be burned or cut without noticing.

Why the other options are wrong:
✘ To walk barefoot for better feeling: Risk of injury.
✘ To use very hot water to improve circulation: Risk of burns.
✘ To ignore it as it always disappears in days: Often persists.'),
('Oncology · Side Effects & Symptom Management', 'A patient after mastectomy is afraid to look at her chest. The nurse should', '["Respect her pace, offer to be with her when she is ready, and provide information and support", "Tell her it looks fine and leave", "Force her to look immediately", "Cover all mirrors and never discuss it"]'::jsonb, 0, '✔ Respect her pace, offer to be with her when she is ready, and provide information and support: Forcing or avoiding the subject are both unhelpful.

Why the other options are wrong:
✘ Force her to look immediately: May increase distress.
✘ Cover all mirrors and never discuss it: Delays adjustment.
✘ Tell her it looks fine and leave: Avoids her feelings.'),
('Oncology · Prevention, Screening & Diagnosis', 'Which group should be prioritised for HPV vaccination in Nigeria''s national programme?', '["Women over 60", "Girls aged 9–14 years", "Pregnant women", "Boys over 50"]'::jsonb, 1, '✔ Girls aged 9–14 years: Vaccination before sexual debut gives the best protection.

Why the other options are wrong:
✘ Women over 60: Not the priority.
✘ Boys over 50: Not the priority.
✘ Pregnant women: Not given in pregnancy.'),
('Oncology · Prevention, Screening & Diagnosis', 'The Nigerian community health worker can best support early detection of breast cancer by', '["Teaching breast awareness, doing clinical breast examination if trained and referring women with lumps promptly", "Advising women never to touch their breasts", "Treating lumps with herbs", "Waiting until the lump ulcerates"]'::jsonb, 0, '✔ Teaching breast awareness, doing clinical breast examination if trained and referring women with lumps promptly: Early referral improves survival.

Why the other options are wrong:
✘ Treating lumps with herbs: Delays diagnosis.
✘ Waiting until the lump ulcerates: Too late.
✘ Advising women never to touch their breasts: Discourages awareness.'),
('Oncology · Prevention, Screening & Diagnosis', 'A patient asks why she needs a biopsy when the scan already shows a mass. The nurse explains that', '["Only examining the tissue under a microscope can confirm whether it is cancer and what type, to plan treatment", "Biopsies are only for research", "Biopsy will cure the cancer", "The scan is always wrong"]'::jsonb, 0, '✔ Only examining the tissue under a microscope can confirm whether it is cancer and what type, to plan treatment: Scans cannot confirm cell type.

Why the other options are wrong:
✘ Biopsies are only for research: Not true.
✘ The scan is always wrong: Not true.
✘ Biopsy will cure the cancer: It is diagnostic.'),
('Oncology · Prevention, Screening & Diagnosis', 'A sentinel event in a cancer clinic, such as giving chemotherapy to the wrong patient, should lead to', '["Changing the records", "Immediate patient care, disclosure, reporting and investigation to prevent recurrence", "Blaming the patient", "Hiding the error"]'::jsonb, 1, '✔ Immediate patient care, disclosure, reporting and investigation to prevent recurrence: Patient safety systems depend on reporting.

Why the other options are wrong:
✘ Hiding the error: Unethical.
✘ Changing the records: Misconduct.
✘ Blaming the patient: Not appropriate.'),
('Oncology · Radiotherapy, Surgery & Other Treatments', 'Radiotherapy to the abdomen often causes nausea. Advice includes', '["Eating a heavy meal just before treatment", "Stopping all fluids", "Taking prescribed antiemetics before treatment, small light meals and avoiding fatty food", "Lying flat immediately after large meals"]'::jsonb, 2, '✔ Taking prescribed antiemetics before treatment, small light meals and avoiding fatty food: Report if unable to keep fluids down.

Why the other options are wrong:
✘ Eating a heavy meal just before treatment: Worsens nausea.
✘ Stopping all fluids: Dehydration.
✘ Lying flat immediately after large meals: Worsens nausea.'),
('Oncology · Radiotherapy, Surgery & Other Treatments', 'Wound care after cancer surgery in a patient who had preoperative radiotherapy needs extra attention because', '["No care is needed", "Irradiated tissue heals more slowly and is more prone to infection and breakdown", "Radiotherapy makes wounds heal faster", "The wound is radioactive"]'::jsonb, 1, '✔ Irradiated tissue heals more slowly and is more prone to infection and breakdown: Monitor closely.

Why the other options are wrong:
✘ Radiotherapy makes wounds heal faster: Opposite.
✘ The wound is radioactive: Not correct.
✘ No care is needed: More care needed.'),
('Oncology · Radiotherapy, Surgery & Other Treatments', 'Hormone therapy injections (goserelin) for breast or prostate cancer are given', '["Orally every day", "Into the tumour directly", "Subcutaneously into the abdomen every 4 or 12 weeks depending on the preparation", "Intrathecally"]'::jsonb, 2, '✔ Subcutaneously into the abdomen every 4 or 12 weeks depending on the preparation: The implant is injected with a large needle; local anaesthetic may be used.

Why the other options are wrong:
✘ Orally every day: Not goserelin.
✘ Intrathecally: Never.
✘ Into the tumour directly: Not correct.'),
('Oncology · Palliative & End-of-Life Care', 'A patient on a syringe driver has a red, hard, sore infusion site. The nurse should', '["Massage the site firmly", "Increase the rate to finish faster", "Re-site the cannula, check drug compatibility and dilution, and inform the prescriber if it recurs", "Leave it until the syringe finishes"]'::jsonb, 2, '✔ Re-site the cannula, check drug compatibility and dilution, and inform the prescriber if it recurs: Irritant drugs or concentrations can cause site reactions.

Why the other options are wrong:
✘ Increase the rate to finish faster: Worsens reaction.
✘ Massage the site firmly: Not helpful.
✘ Leave it until the syringe finishes: Causes poor absorption and pain.'),
('Oncology · Palliative & End-of-Life Care', 'The commonest symptoms in the last days of life include', '["Rising urine output", "Increased appetite and energy", "Pain, breathlessness, agitation, nausea and respiratory secretions", "Improved mobility"]'::jsonb, 2, '✔ Pain, breathlessness, agitation, nausea and respiratory secretions: Anticipatory medicines address these.

Why the other options are wrong:
✘ Increased appetite and energy: Not typical.
✘ Rising urine output: Usually falls.
✘ Improved mobility: Usually reduced.'),
('Oncology · Palliative & End-of-Life Care', 'The most appropriate response to a family member who says "Please do everything" for a dying patient is to', '["Promise a cure", "Start CPR immediately without discussion", "Ignore the request", "Explore what \"everything\" means to them, explain what treatments can and cannot achieve, and reassure that comfort care will continue"]'::jsonb, 3, '✔ Explore what "everything" means to them, explain what treatments can and cannot achieve, and reassure that comfort care will continue: Shared decisions reduce conflict.

Why the other options are wrong:
✘ Start CPR immediately without discussion: Not appropriate.
✘ Ignore the request: Not supportive.
✘ Promise a cure: Dishonest.'),
('Oncology · Palliative & End-of-Life Care', 'Good mouth care in palliative care helps prevent', '["Hair loss", "Discomfort, thrush, bad breath and difficulty eating and speaking", "Cancer spread", "Need for analgesia always"]'::jsonb, 1, '✔ Discomfort, thrush, bad breath and difficulty eating and speaking: It is a key comfort measure.

Why the other options are wrong:
✘ Cancer spread: Not related.
✘ Need for analgesia always: Not correct.
✘ Hair loss: Not related.'),
('Oncology · Psychosocial Care, Ethics & Research', 'A patient refuses blood transfusion for religious reasons while having chemotherapy. The nurse should', '["Argue until the patient agrees", "Give the transfusion secretly", "Respect the informed refusal, document it, and discuss alternatives such as iron, erythropoietin and bleeding prevention", "Discharge the patient from care"]'::jsonb, 2, '✔ Respect the informed refusal, document it, and discuss alternatives such as iron, erythropoietin and bleeding prevention: Autonomy must be respected for competent adults.

Why the other options are wrong:
✘ Give the transfusion secretly: Unethical and illegal.
✘ Discharge the patient from care: Not appropriate.
✘ Argue until the patient agrees: Coercion.'),
('Oncology · Psychosocial Care, Ethics & Research', 'Sexual health counselling after gynaecological cancer treatment should include', '["Discussing it only with her husband without her consent", "Information about vaginal dryness, dilators, lubricants, timing of resuming intercourse and emotional effects, with the partner if wished", "Avoiding the subject", "Telling her sex is forbidden forever"]'::jsonb, 1, '✔ Information about vaginal dryness, dilators, lubricants, timing of resuming intercourse and emotional effects, with the partner if wished: Many patients are too embarrassed to ask.

Why the other options are wrong:
✘ Telling her sex is forbidden forever: Usually not true.
✘ Avoiding the subject: Leaves needs unmet.
✘ Discussing it only with her husband without her consent: Breach of confidentiality.'),
('Oncology · Psychosocial Care, Ethics & Research', 'Informed consent for entering a cancer clinical trial must include', '["That refusal stops all treatment", "A promise of cure", "Payment conditions only", "Purpose, procedures, risks, benefits, alternatives, voluntary participation and the right to withdraw"]'::jsonb, 3, '✔ Purpose, procedures, risks, benefits, alternatives, voluntary participation and the right to withdraw: Written information and time to decide are given.

Why the other options are wrong:
✘ A promise of cure: Not allowed.
✘ Payment conditions only: Not enough.
✘ That refusal stops all treatment: Not true.'),
('Oncology · Psychosocial Care, Ethics & Research', 'A nurse researcher wants to use patient records for a study. The FIRST requirement is', '["Publishing names in the report", "Permission from a relative only", "Ethical approval and protection of confidentiality (anonymised data, consent where required)", "Nothing, records belong to the nurse"]'::jsonb, 2, '✔ Ethical approval and protection of confidentiality (anonymised data, consent where required): Research must protect participants.

Why the other options are wrong:
✘ Permission from a relative only: Not sufficient.
✘ Nothing, records belong to the nurse: Not correct.
✘ Publishing names in the report: Breach.'),
('Oncology · Pharmacology & Calculations', 'The main dose-limiting toxicity of most cytotoxic chemotherapy is', '["Taste change", "Hair loss", "Bone marrow suppression", "Weight gain"]'::jsonb, 2, '✔ Bone marrow suppression: Blood counts are checked before every cycle.

Why the other options are wrong:
✘ Hair loss: Distressing but not dose-limiting.
✘ Taste change: Not dose-limiting.
✘ Weight gain: Not typical.'),
('Oncology · Pharmacology & Calculations', 'Which chemotherapy drug causes the LEAST bone marrow suppression?', '["Vincristine", "Carboplatin", "Cyclophosphamide", "Doxorubicin"]'::jsonb, 0, '✔ Vincristine: Its main toxicity is neuropathy, which is why it is useful in combinations.

Why the other options are wrong:
✘ Carboplatin: Marked effect on platelets.
✘ Cyclophosphamide: Marrow suppressive.
✘ Doxorubicin: Marrow suppressive.'),
('Oncology · Pharmacology & Calculations', 'An antiemetic given as a patch behind the ear for nausea is', '["Morphine", "Ondansetron", "Hyoscine hydrobromide (scopolamine)", "Dexamethasone"]'::jsonb, 2, '✔ Hyoscine hydrobromide (scopolamine): It can cause dry mouth and drowsiness.

Why the other options are wrong:
✘ Ondansetron: Given orally or IV.
✘ Morphine: An analgesic.
✘ Dexamethasone: Given orally or IV.'),
('Oncology · Pharmacology & Calculations', 'Metoclopramide is most useful for nausea caused by', '["Anxiety only", "Complete bowel obstruction", "Raised intracranial pressure", "Slow stomach emptying (gastric stasis)"]'::jsonb, 3, '✔ Slow stomach emptying (gastric stasis): It is a prokinetic; avoid in complete bowel obstruction.

Why the other options are wrong:
✘ Complete bowel obstruction: Contraindicated.
✘ Raised intracranial pressure: Cyclizine or dexamethasone preferred.
✘ Anxiety only: Lorazepam preferred.'),
('Oncology · Pharmacology & Calculations', 'Haloperidol in low doses is a good antiemetic for nausea caused by', '["Motion sickness only", "Anticipatory nausea only", "Gastric stasis", "Chemical causes such as opioids, hypercalcaemia or kidney failure"]'::jsonb, 3, '✔ Chemical causes such as opioids, hypercalcaemia or kidney failure: It acts on the chemoreceptor trigger zone.

Why the other options are wrong:
✘ Motion sickness only: Not its main role.
✘ Gastric stasis: Metoclopramide is preferred.
✘ Anticipatory nausea only: Lorazepam is preferred.'),
('Oncology · Pharmacology & Calculations', 'Levomepromazine is used in palliative care as', '["A diuretic", "An antibiotic", "A laxative", "A broad-spectrum antiemetic and sedative"]'::jsonb, 3, '✔ A broad-spectrum antiemetic and sedative: It is useful when other antiemetics fail and in terminal agitation.

Why the other options are wrong:
✘ An antibiotic: Not correct.
✘ A laxative: Not correct.
✘ A diuretic: Not correct.'),
('Oncology · Pharmacology & Calculations', 'Octreotide in malignant bowel obstruction helps by', '["Increasing bowel movement", "Reducing gut secretions and therefore vomiting volume", "Killing bacteria", "Treating pain directly"]'::jsonb, 1, '✔ Reducing gut secretions and therefore vomiting volume: It is given subcutaneously or in a syringe driver.

Why the other options are wrong:
✘ Increasing bowel movement: Not its action.
✘ Killing bacteria: Not its action.
✘ Treating pain directly: Not its main action.'),
('Oncology · Pharmacology & Calculations', 'Gabapentin is used in cancer care mainly for', '["Neuropathic pain", "Constipation", "Infection", "Nausea"]'::jsonb, 0, '✔ Neuropathic pain: Start low and increase slowly; side effects include drowsiness and dizziness.

Why the other options are wrong:
✘ Nausea: Not its main role.
✘ Constipation: Not its role.
✘ Infection: Not its role.'),
('Oncology · Pharmacology & Calculations', 'Amitriptyline for neuropathic pain is usually given', '["In a low dose at night", "Only in the morning to keep awake", "Only by IV infusion", "In high doses every hour"]'::jsonb, 0, '✔ In a low dose at night: It can cause drowsiness, dry mouth and constipation.

Why the other options are wrong:
✘ In high doses every hour: Not appropriate.
✘ Only by IV infusion: Oral.
✘ Only in the morning to keep awake: It causes drowsiness.'),
('Oncology · Pharmacology & Calculations', 'Lactulose is preferred in patients with', '["Bowel obstruction", "Low platelets only", "Hepatic encephalopathy, as it reduces ammonia absorption", "Diarrhoea"]'::jsonb, 2, '✔ Hepatic encephalopathy, as it reduces ammonia absorption: It is also an osmotic laxative.

Why the other options are wrong:
✘ Bowel obstruction: Contraindicated.
✘ Diarrhoea: Worsens diarrhoea.
✘ Low platelets only: Not the reason.'),
('Oncology · Pharmacology & Calculations', 'Senna is a', '["Stimulant laxative that increases bowel movement", "Antiemetic", "Antidiarrhoeal", "Bulk-forming laxative"]'::jsonb, 0, '✔ Stimulant laxative that increases bowel movement: Often combined with a softener for opioid constipation.

Why the other options are wrong:
✘ Bulk-forming laxative: That is ispaghula.
✘ Antidiarrhoeal: Opposite.
✘ Antiemetic: Not correct.'),
('Oncology · Pharmacology & Calculations', 'Loperamide is contraindicated in', '["Neutropenic enterocolitis and infective diarrhoea such as C. difficile until treated", "Breast cancer", "Opioid-free patients", "Chemotherapy-induced diarrhoea in general"]'::jsonb, 0, '✔ Neutropenic enterocolitis and infective diarrhoea such as C. difficile until treated: Slowing the bowel can worsen infection.

Why the other options are wrong:
✘ Chemotherapy-induced diarrhoea in general: Commonly used there.
✘ Opioid-free patients: Not a contraindication.
✘ Breast cancer: Not a contraindication.'),
('Oncology · Pharmacology & Calculations', 'Erythropoietin (EPO) in cancer anaemia', '["Has no side effects", "Stimulates red cell production but increases the risk of blood clots", "Cures the cancer", "Raises platelets only"]'::jsonb, 1, '✔ Stimulates red cell production but increases the risk of blood clots: It is used selectively; check iron status.

Why the other options are wrong:
✘ Raises platelets only: Not its action.
✘ Cures the cancer: Not correct.
✘ Has no side effects: Clot risk exists.'),
('Oncology · Pharmacology & Calculations', 'Tranexamic acid is used in cancer patients to', '["Treat infection", "Prevent vomiting", "Reduce bleeding by preventing clot breakdown", "Thin the blood"]'::jsonb, 2, '✔ Reduce bleeding by preventing clot breakdown: Useful for fungating wounds, haematuria (with care) and haemoptysis.

Why the other options are wrong:
✘ Thin the blood: Opposite effect.
✘ Treat infection: Not correct.
✘ Prevent vomiting: Not correct.'),
('Oncology · Pharmacology & Calculations', 'Low-molecular-weight heparin (e.g. enoxaparin) is used in cancer patients to', '["Treat neutropenia", "Treat nausea", "Increase platelets", "Prevent and treat venous thromboembolism"]'::jsonb, 3, '✔ Prevent and treat venous thromboembolism: Check platelets and kidney function; give by SC injection.

Why the other options are wrong:
✘ Treat neutropenia: Not correct.
✘ Increase platelets: Not correct.
✘ Treat nausea: Not correct.'),
('Oncology · Pharmacology & Calculations', 'Cancer patients have a high risk of venous thromboembolism because', '["Chemotherapy never affects clotting", "Tumours release procoagulant factors, and surgery, immobility, central lines and some drugs add risk", "Only children get clots", "Cancer always thins the blood"]'::jsonb, 1, '✔ Tumours release procoagulant factors, and surgery, immobility, central lines and some drugs add risk: Encourage mobility and give prophylaxis when prescribed.

Why the other options are wrong:
✘ Cancer always thins the blood: Not correct.
✘ Chemotherapy never affects clotting: It can increase risk.
✘ Only children get clots: Adults are at high risk.'),
('Oncology · Pharmacology & Calculations', 'Allopurinol works by', '["Killing tumour cells", "Breaking down existing uric acid quickly", "Blocking xanthine oxidase, reducing uric acid production", "Increasing potassium excretion"]'::jsonb, 2, '✔ Blocking xanthine oxidase, reducing uric acid production: Rasburicase instead breaks down uric acid already formed.

Why the other options are wrong:
✘ Breaking down existing uric acid quickly: That is rasburicase.
✘ Increasing potassium excretion: Not correct.
✘ Killing tumour cells: Not correct.'),
('Oncology · Pharmacology & Calculations', 'Prochlorperazine and similar phenothiazine antiemetics may cause', '["Extrapyramidal side effects such as restlessness and abnormal movements, especially in young people", "Hair growth", "Hearing improvement", "High platelets"]'::jsonb, 0, '✔ Extrapyramidal side effects such as restlessness and abnormal movements, especially in young people: Report and stop if they occur.

Why the other options are wrong:
✘ Hair growth: Not correct.
✘ High platelets: Not correct.
✘ Hearing improvement: Not correct.'),
('Oncology · Side Effects & Symptom Management', 'Oral thrush in a patient on chemotherapy appears as', '["White plaques on the tongue and cheeks that can be wiped off leaving a red base", "Painless white patch that cannot be removed", "Purple nodules", "Yellow teeth only"]'::jsonb, 0, '✔ White plaques on the tongue and cheeks that can be wiped off leaving a red base: Treat with nystatin or fluconazole and good mouth care.

Why the other options are wrong:
✘ Purple nodules: Kaposi sarcoma.
✘ Painless white patch that cannot be removed: Consider leukoplakia.
✘ Yellow teeth only: Not thrush.'),
('Oncology · Side Effects & Symptom Management', 'Pruritus (itching) in a cancer patient may be caused by', '["Jaundice, lymphoma, kidney failure, opioids or skin reactions", "Good hydration", "Exercise", "Normal blood results"]'::jsonb, 0, '✔ Jaundice, lymphoma, kidney failure, opioids or skin reactions: Treat the cause; emollients and antihistamines help.

Why the other options are wrong:
✘ Good hydration: Not a cause.
✘ Normal blood results: Not a cause.
✘ Exercise: Not a cause.'),
('Oncology · Side Effects & Symptom Management', 'Cool baths, emollients and keeping nails short help a patient with', '["Neutropenic fever", "Itching", "Hypercalcaemia", "Bowel obstruction"]'::jsonb, 1, '✔ Itching: Avoid hot water and perfumed soaps.

Why the other options are wrong:
✘ Neutropenic fever: Needs antibiotics.
✘ Bowel obstruction: Not relevant.
✘ Hypercalcaemia: Not relevant.'),
('Oncology · Side Effects & Symptom Management', 'Insomnia in a cancer patient is best managed first by', '["Assessing causes (pain, anxiety, steroids, night sweats) and improving sleep habits", "Encouraging caffeine at night", "Ignoring it", "Giving sleeping tablets to everyone immediately"]'::jsonb, 0, '✔ Assessing causes (pain, anxiety, steroids, night sweats) and improving sleep habits: Short-term hypnotics may be added.

Why the other options are wrong:
✘ Giving sleeping tablets to everyone immediately: Not first step.
✘ Encouraging caffeine at night: Worsens insomnia.
✘ Ignoring it: Affects quality of life.'),
('Oncology · Side Effects & Symptom Management', 'Night sweats in a patient with lymphoma may be eased by', '["Hot drinks at bedtime", "Heavy blankets", "Restricting fluids", "Light cotton bedding, cool room, changes of clothing and treating the cause"]'::jsonb, 3, '✔ Light cotton bedding, cool room, changes of clothing and treating the cause: Record them as B symptoms.

Why the other options are wrong:
✘ Heavy blankets: Worsen sweating.
✘ Restricting fluids: Causes dehydration.
✘ Hot drinks at bedtime: May worsen sweating.'),
('Oncology · Side Effects & Symptom Management', 'Hiccups, nausea and confusion in a cancer patient may all be caused by', '["Hair loss", "Normal sleep", "Vitamin C excess", "Hypercalcaemia or uraemia"]'::jsonb, 3, '✔ Hypercalcaemia or uraemia: Check blood chemistry.

Why the other options are wrong:
✘ Hair loss: Not related.
✘ Vitamin C excess: Not likely.
✘ Normal sleep: Not related.'),
('Oncology · Side Effects & Symptom Management', 'Ascites causes', '["Weight loss only", "Improved appetite", "Abdominal distension, discomfort, breathlessness, early fullness and leg swelling", "Hair growth"]'::jsonb, 2, '✔ Abdominal distension, discomfort, breathlessness, early fullness and leg swelling: Treatment includes paracentesis and diuretics in some cases.

Why the other options are wrong:
✘ Weight loss only: Weight often increases from fluid.
✘ Hair growth: Not related.
✘ Improved appetite: Usually reduced.'),
('Oncology · Side Effects & Symptom Management', 'A patient after head and neck radiotherapy has difficulty swallowing. The nurse should', '["Encourage rushing meals", "Give large dry tablets", "Refer for swallowing assessment (speech and language therapy) and adjust diet consistency", "Lie the patient flat to eat"]'::jsonb, 2, '✔ Refer for swallowing assessment (speech and language therapy) and adjust diet consistency: Prevents aspiration pneumonia.

Why the other options are wrong:
✘ Give large dry tablets: Risk of choking.
✘ Lie the patient flat to eat: Increases aspiration.
✘ Encourage rushing meals: Increases aspiration.'),
('Oncology · Side Effects & Symptom Management', 'Muscle wasting and weakness in a patient on long-term dexamethasone is called', '["Alopecia", "Steroid myopathy", "Mucositis", "Peripheral neuropathy"]'::jsonb, 1, '✔ Steroid myopathy: Use the lowest effective dose and encourage exercise.

Why the other options are wrong:
✘ Peripheral neuropathy: Nerve damage, different.
✘ Mucositis: Mouth problem.
✘ Alopecia: Hair loss.'),
('Oncology · Nursing Process, Management & Infection Control', 'A nursing diagnosis for a patient with alopecia is', '["Chemotherapy", "Give a wig", "Disturbed body image related to hair loss secondary to chemotherapy", "Alopecia"]'::jsonb, 2, '✔ Disturbed body image related to hair loss secondary to chemotherapy: Goals focus on adjustment and coping.

Why the other options are wrong:
✘ Alopecia: Medical description.
✘ Give a wig: Intervention.
✘ Chemotherapy: Treatment.'),
('Oncology · Nursing Process, Management & Infection Control', 'An outcome criterion for "Imbalanced nutrition: less than body requirements" is', '["Dietitian referral", "Weight maintained within 5% of admission weight over 2 weeks", "The patient eats better", "Weigh the patient"]'::jsonb, 1, '✔ Weight maintained within 5% of admission weight over 2 weeks: Measurable and time-bound.

Why the other options are wrong:
✘ The patient eats better: Not measurable.
✘ Dietitian referral: Intervention.
✘ Weigh the patient: Intervention.'),
('Oncology · Nursing Process, Management & Infection Control', 'Priority-setting using Maslow''s hierarchy places first', '["Belonging", "Physiological needs such as airway, breathing, circulation and pain", "Self-esteem", "Self-actualisation"]'::jsonb, 1, '✔ Physiological needs such as airway, breathing, circulation and pain: Then safety, belonging, esteem and self-actualisation.

Why the other options are wrong:
✘ Self-esteem: Higher level.
✘ Self-actualisation: Highest level.
✘ Belonging: Middle level.'),
('Oncology · Nursing Process, Management & Infection Control', 'Which patient should the oncology nurse see FIRST at the start of a shift?', '["A patient with a new temperature of 38.6 °C after chemotherapy", "A patient asking for a newspaper", "A stable patient asleep comfortably", "A patient due for routine weight measurement"]'::jsonb, 0, '✔ A patient with a new temperature of 38.6 °C after chemotherapy: Possible neutropenic sepsis is time-critical.

Why the other options are wrong:
✘ A patient asking for a newspaper: Not urgent.
✘ A patient due for routine weight measurement: Not urgent.
✘ A stable patient asleep comfortably: Not urgent.'),
('Oncology · Nursing Process, Management & Infection Control', 'Delegating tasks to a healthcare assistant in oncology must NOT include', '["Administering chemotherapy or assessing a deteriorating patient", "Making beds", "Helping a patient wash", "Measuring routine weight"]'::jsonb, 0, '✔ Administering chemotherapy or assessing a deteriorating patient: These require registered, trained nurses.

Why the other options are wrong:
✘ Helping a patient wash: Can be delegated.
✘ Making beds: Can be delegated.
✘ Measuring routine weight: Can be delegated with training.'),
('Oncology · Nursing Process, Management & Infection Control', 'Cleaning of equipment shared between oncology patients should be done', '["Only when visibly dirty", "Between every patient with appropriate disinfectant", "Once a month", "Never"]'::jsonb, 1, '✔ Between every patient with appropriate disinfectant: Prevents cross-infection in vulnerable patients.

Why the other options are wrong:
✘ Once a month: Too infrequent.
✘ Only when visibly dirty: Organisms are invisible.
✘ Never: Unsafe.'),
('Oncology · Nursing Process, Management & Infection Control', 'Visitors to a patient in protective isolation should', '["Visit while having a cold", "Be healthy, wash hands on entry and exit, and follow the unit''s PPE guidance", "Bring plants and flowers", "Sit on the patient''s bed with outdoor clothes freely"]'::jsonb, 1, '✔ Be healthy, wash hands on entry and exit, and follow the unit''s PPE guidance: Limit numbers; children with infections should not visit.

Why the other options are wrong:
✘ Bring plants and flowers: Not allowed.
✘ Sit on the patient''s bed with outdoor clothes freely: Increases contamination.
✘ Visit while having a cold: Risky.'),
('Oncology · Paediatric Oncology', 'The most common solid tumour outside the brain in infants and young children is', '["Breast cancer", "Prostate cancer", "Lung cancer", "Neuroblastoma"]'::jsonb, 3, '✔ Neuroblastoma: It arises from nerve tissue, often the adrenal gland.

Why the other options are wrong:
✘ Breast cancer: Not in children.
✘ Prostate cancer: Not in children.
✘ Lung cancer: Rare in children.'),
('Oncology · Paediatric Oncology', 'Raised urinary catecholamines (VMA, HVA) suggest', '["Neuroblastoma", "Wilms tumour", "ALL", "Retinoblastoma"]'::jsonb, 0, '✔ Neuroblastoma: They are used for diagnosis and follow-up.

Why the other options are wrong:
✘ Wilms tumour: Not typical.
✘ Retinoblastoma: Not typical.
✘ ALL: Not typical.'),
('Oncology · Paediatric Oncology', 'A child with Wilms tumour may have high blood pressure because', '["Wilms tumour is a heart tumour", "The tumour can produce renin", "The child is anxious only", "Of excessive salt only"]'::jsonb, 1, '✔ The tumour can produce renin: Monitor BP regularly.

Why the other options are wrong:
✘ The child is anxious only: Not the main reason.
✘ Wilms tumour is a heart tumour: Not correct.
✘ Of excessive salt only: Not the main reason.'),
('Oncology · Paediatric Oncology', 'Medulloblastoma, a childhood brain tumour, commonly arises in the', '["Eye", "Kidney", "Cerebellum (posterior fossa), causing unsteady walk and raised intracranial pressure", "Bone marrow"]'::jsonb, 2, '✔ Cerebellum (posterior fossa), causing unsteady walk and raised intracranial pressure: Treatment includes surgery, radiotherapy and chemotherapy.

Why the other options are wrong:
✘ Kidney: Not correct.
✘ Eye: Not correct.
✘ Bone marrow: Not correct.'),
('Oncology · Paediatric Oncology', 'Ewing sarcoma typically affects', '["The kidney in toddlers", "The skin in elderly people", "The retina in infants", "Bones such as the pelvis, femur and ribs in children and adolescents, with pain, swelling and sometimes fever"]'::jsonb, 3, '✔ Bones such as the pelvis, femur and ribs in children and adolescents, with pain, swelling and sometimes fever: It can mimic infection.

Why the other options are wrong:
✘ The retina in infants: Retinoblastoma.
✘ The kidney in toddlers: Wilms tumour.
✘ The skin in elderly people: Not typical.'),
('Oncology · Paediatric Oncology', 'Treatment abandonment in childhood cancer can be reduced by', '["Blaming the parents", "Giving fewer explanations", "Charging higher fees", "Financial support, transport help, clear communication, family accommodation and tracking missed appointments"]'::jsonb, 3, '✔ Financial support, transport help, clear communication, family accommodation and tracking missed appointments: Social support is part of cure.

Why the other options are wrong:
✘ Blaming the parents: Increases abandonment.
✘ Charging higher fees: Increases abandonment.
✘ Giving fewer explanations: Increases misunderstanding.'),
('Oncology · Paediatric Oncology', 'Mouth care for a young child on chemotherapy is best done with', '["A hard toothbrush", "Nothing until ulcers appear", "A soft toothbrush or foam swab and non-alcohol mouthwash appropriate for age, after meals and at bedtime", "Alcohol mouthwash"]'::jsonb, 2, '✔ A soft toothbrush or foam swab and non-alcohol mouthwash appropriate for age, after meals and at bedtime: Make it part of a fun routine.

Why the other options are wrong:
✘ Alcohol mouthwash: Painful and drying.
✘ A hard toothbrush: Causes bleeding.
✘ Nothing until ulcers appear: Prevention is better.'),
('Oncology · Haematological Cancers & Transplant', 'Blood transfusion should normally be completed within', '["30 minutes always", "12 hours", "4 hours of removal from the blood fridge", "24 hours"]'::jsonb, 2, '✔ 4 hours of removal from the blood fridge: Longer times increase bacterial growth.

Why the other options are wrong:
✘ 24 hours: Too long.
✘ 30 minutes always: Too fast for most patients.
✘ 12 hours: Too long.'),
('Oncology · Haematological Cancers & Transplant', 'Transfusion-associated circulatory overload (TACO) presents with', '["Breathlessness, raised BP, crackles and raised JVP during or after transfusion", "Skin rash only", "Hypoglycaemia", "Hair loss"]'::jsonb, 0, '✔ Breathlessness, raised BP, crackles and raised JVP during or after transfusion: Slow or stop the transfusion; diuretics may be given.

Why the other options are wrong:
✘ Hair loss: Not related.
✘ Hypoglycaemia: Not related.
✘ Skin rash only: Not typical.'),
('Oncology · Haematological Cancers & Transplant', 'An iron overload risk exists in patients who receive', '["A single platelet transfusion", "Antibiotics", "Many red cell transfusions over time (e.g. myelodysplasia, thalassaemia)", "Saline only"]'::jsonb, 2, '✔ Many red cell transfusions over time (e.g. myelodysplasia, thalassaemia): Ferritin is monitored; chelation may be needed.

Why the other options are wrong:
✘ A single platelet transfusion: Very low risk.
✘ Saline only: No iron.
✘ Antibiotics: Not related.'),
('Oncology · Haematological Cancers & Transplant', 'Myelodysplastic syndrome is', '["An infection", "A type of skin cancer", "A group of bone marrow disorders with ineffective blood cell production that can progress to AML", "A kidney disease"]'::jsonb, 2, '✔ A group of bone marrow disorders with ineffective blood cell production that can progress to AML: Patients often need transfusions.

Why the other options are wrong:
✘ A type of skin cancer: Not correct.
✘ An infection: Not correct.
✘ A kidney disease: Not correct.'),
('Oncology · Haematological Cancers & Transplant', 'Allogeneic stem cell transplant recipients take immunosuppressants such as ciclosporin to', '["Treat pain", "Increase blood counts directly", "Prevent and treat graft-versus-host disease", "Treat nausea"]'::jsonb, 2, '✔ Prevent and treat graft-versus-host disease: Monitor drug levels, kidney function and BP.

Why the other options are wrong:
✘ Treat nausea: Not correct.
✘ Increase blood counts directly: Not correct.
✘ Treat pain: Not correct.'),
('Oncology · Haematological Cancers & Transplant', 'Cytomegalovirus (CMV) monitoring after transplant is important because', '["CMV prevents GVHD", "CMV only affects healthy people", "CMV causes hair growth", "CMV reactivation can cause pneumonia, colitis and graft failure in immunosuppressed patients"]'::jsonb, 3, '✔ CMV reactivation can cause pneumonia, colitis and graft failure in immunosuppressed patients: Antivirals are given pre-emptively.

Why the other options are wrong:
✘ CMV causes hair growth: Not correct.
✘ CMV prevents GVHD: Not correct.
✘ CMV only affects healthy people: Not correct.'),
('Oncology · Oncologic Emergencies', 'A patient with lymphoma has a WCC of 1.0, temperature 39 °C and a red, painful perianal area. The nurse should', '["Observe for 24 hours before treatment", "Treat as neutropenic sepsis (cultures, IV antibiotics within 1 hour), avoid rectal examination and report the perianal infection", "Give an enema", "Take a rectal temperature"]'::jsonb, 1, '✔ Treat as neutropenic sepsis (cultures, IV antibiotics within 1 hour), avoid rectal examination and report the perianal infection: Perianal infections are common and serious in neutropenia.

Why the other options are wrong:
✘ Give an enema: Contraindicated.
✘ Take a rectal temperature: Contraindicated.
✘ Observe for 24 hours before treatment: Dangerous.'),
('Oncology · Oncologic Emergencies', 'Spinal cord compression at the level of the cauda equina may present with', '["Arm weakness only", "Visual loss only", "Saddle numbness, bladder or bowel dysfunction and leg weakness", "Hearing loss only"]'::jsonb, 2, '✔ Saddle numbness, bladder or bowel dysfunction and leg weakness: This is an emergency needing urgent MRI.

Why the other options are wrong:
✘ Arm weakness only: Higher level.
✘ Visual loss only: Not typical.
✘ Hearing loss only: Not typical.'),
('Oncology · Oncologic Emergencies', 'In hyperkalaemia from tumour lysis, which treatment shifts potassium into cells?', '["Banana-rich diet", "IV insulin with glucose (and salbutamol nebulisers)", "Potassium chloride infusion", "Furosemide alone as first step"]'::jsonb, 1, '✔ IV insulin with glucose (and salbutamol nebulisers): Calcium gluconate protects the heart; dialysis removes potassium.

Why the other options are wrong:
✘ Potassium chloride infusion: Worsens it.
✘ Banana-rich diet: Worsens it.
✘ Furosemide alone as first step: Not the immediate shift treatment.'),
('Oncology · Oncologic Emergencies', 'An anaphylactic reaction during chemotherapy is treated first with', '["Adrenaline 0.5 mg (0.5 ml of 1:1000) IM into the outer thigh, repeated after 5 minutes if needed", "Paracetamol", "Oral antihistamine only", "IV adrenaline 1 mg bolus on the ward routinely"]'::jsonb, 0, '✔ Adrenaline 0.5 mg (0.5 ml of 1:1000) IM into the outer thigh, repeated after 5 minutes if needed: Then oxygen, fluids, antihistamine and steroid.

Why the other options are wrong:
✘ Oral antihistamine only: Too slow.
✘ IV adrenaline 1 mg bolus on the ward routinely: For cardiac arrest, not first-line anaphylaxis.
✘ Paracetamol: Not effective.'),
('Oncology · Oncologic Emergencies', 'A bowel perforation in a patient on bevacizumab presents with', '["Hair loss", "Sudden severe abdominal pain, rigid abdomen and signs of shock", "Improved appetite", "Mild constipation only"]'::jsonb, 1, '✔ Sudden severe abdominal pain, rigid abdomen and signs of shock: Stop the drug and seek urgent surgical review.

Why the other options are wrong:
✘ Mild constipation only: Not typical.
✘ Improved appetite: Not typical.
✘ Hair loss: Not related.'),
('Oncology · Prevention, Screening & Diagnosis', 'Lynch syndrome carriers are offered', '["No screening ever", "Only skin checks", "Only chest X-rays", "Regular colonoscopy from a young age (often 25) and consideration of risk-reducing gynaecological surgery"]'::jsonb, 3, '✔ Regular colonoscopy from a young age (often 25) and consideration of risk-reducing gynaecological surgery: Early detection prevents deaths.

Why the other options are wrong:
✘ No screening ever: High risk needs screening.
✘ Only skin checks: Not the main concern.
✘ Only chest X-rays: Not the main concern.'),
('Oncology · Prevention, Screening & Diagnosis', 'Human T-lymphotropic virus type 1 (HTLV-1), present in parts of West Africa, is linked with', '["Breast cancer", "Adult T-cell leukaemia/lymphoma", "Retinoblastoma", "Cervical cancer"]'::jsonb, 1, '✔ Adult T-cell leukaemia/lymphoma: Screening of blood donors helps prevent transmission.

Why the other options are wrong:
✘ Retinoblastoma: Not linked.
✘ Breast cancer: Not linked.
✘ Cervical cancer: Linked to HPV.'),
('Oncology · Prevention, Screening & Diagnosis', 'The "two-week wait" or urgent referral concept for suspected cancer aims to', '["Ensure people with red-flag symptoms are seen by a specialist quickly", "Delay all referrals by 2 weeks", "Screen healthy people every 2 weeks", "Only refer after 2 years of symptoms"]'::jsonb, 0, '✔ Ensure people with red-flag symptoms are seen by a specialist quickly: Earlier diagnosis improves outcomes.

Why the other options are wrong:
✘ Delay all referrals by 2 weeks: Not correct.
✘ Only refer after 2 years of symptoms: Not correct.
✘ Screen healthy people every 2 weeks: Not correct.'),
('Oncology · Prevention, Screening & Diagnosis', 'The most important first step in diagnosing a suspected childhood cancer in a clinic is', '["Recognising warning signs early and referring promptly to a specialist centre", "Waiting several months to see if it improves", "Prescribing antibiotics for all lumps", "Treating with herbs first"]'::jsonb, 0, '✔ Recognising warning signs early and referring promptly to a specialist centre: Delays reduce survival.

Why the other options are wrong:
✘ Waiting several months to see if it improves: Dangerous delay.
✘ Treating with herbs first: Delays diagnosis.
✘ Prescribing antibiotics for all lumps: Delays diagnosis.'),
('Oncology · Psychosocial Care, Ethics & Research', 'Anticipatory grief is', '["Lack of any feelings", "Grief about money only", "Grief felt before a death occurs, by the patient or family, when death is expected", "Grief only after death"]'::jsonb, 2, '✔ Grief felt before a death occurs, by the patient or family, when death is expected: Support and open communication help.

Why the other options are wrong:
✘ Grief only after death: That is bereavement.
✘ Lack of any feelings: Not correct.
✘ Grief about money only: Not the meaning.'),
('Oncology · Psychosocial Care, Ethics & Research', 'Caregiver burden in families of cancer patients can be reduced by', '["Teaching practical skills, sharing tasks, respite care and emotional support", "Leaving one family member to do everything", "Not involving the family", "Telling carers to hide their feelings"]'::jsonb, 0, '✔ Teaching practical skills, sharing tasks, respite care and emotional support: Carers'' health matters too.

Why the other options are wrong:
✘ Leaving one family member to do everything: Increases burden.
✘ Not involving the family: Not supportive.
✘ Telling carers to hide their feelings: Increases stress.'),
('Oncology · Psychosocial Care, Ethics & Research', 'Cultural competence in oncology nursing means', '["Refusing care to other cultures", "Treating all patients identically regardless of background", "Respecting and adapting care to patients'' beliefs, language, diet and practices while ensuring safety", "Imposing the nurse''s beliefs"]'::jsonb, 2, '✔ Respecting and adapting care to patients'' beliefs, language, diet and practices while ensuring safety: It improves trust and adherence.

Why the other options are wrong:
✘ Treating all patients identically regardless of background: Ignores important needs.
✘ Imposing the nurse''s beliefs: Disrespectful.
✘ Refusing care to other cultures: Discriminatory.'),
('Oncology · Psychosocial Care, Ethics & Research', 'A patient asks the nurse to pray with her before surgery. The nurse may', '["Laugh at the request", "Refuse all spiritual discussion", "Respectfully support her request if comfortable, or arrange for a chaplain or imam", "Report her to the doctor as confused"]'::jsonb, 2, '✔ Respectfully support her request if comfortable, or arrange for a chaplain or imam: Spiritual care is part of holistic nursing.

Why the other options are wrong:
✘ Laugh at the request: Disrespectful.
✘ Report her to the doctor as confused: Not appropriate.
✘ Refuse all spiritual discussion: Misses holistic care.'),
('Oncology · Psychosocial Care, Ethics & Research', 'In qualitative cancer research, data are commonly collected through', '["Randomised drug trials only", "In-depth interviews and focus groups exploring patients'' experiences", "Blood tests only", "Counting tumours only"]'::jsonb, 1, '✔ In-depth interviews and focus groups exploring patients'' experiences: Findings are presented as themes.

Why the other options are wrong:
✘ Blood tests only: Quantitative.
✘ Randomised drug trials only: Quantitative.
✘ Counting tumours only: Quantitative.'),
('Oncology · Psychosocial Care, Ethics & Research', 'The p-value in a study tells us', '["The patient''s pain level", "The price of the drug", "The percentage of patients cured", "How likely the observed result could have occurred by chance if there were no real effect"]'::jsonb, 3, '✔ How likely the observed result could have occurred by chance if there were no real effect: p < 0.05 is often called statistically significant.

Why the other options are wrong:
✘ The percentage of patients cured: Not correct.
✘ The price of the drug: Not correct.
✘ The patient''s pain level: Not correct.'),
('Oncology · Common Cancers', 'Gallbladder cancer is associated with', '["Hair dye only", "Long-standing gallstones", "Sunburn", "Asthma"]'::jsonb, 1, '✔ Long-standing gallstones: It often presents late with jaundice and weight loss.

Why the other options are wrong:
✘ Hair dye only: Not the main link.
✘ Sunburn: Not linked.
✘ Asthma: Not linked.'),
('Oncology · Common Cancers', 'The main symptom of advanced stomach cancer obstructing the outlet (pylorus) is', '["Hair loss", "Diarrhoea only", "Vomiting of undigested food hours after eating, with weight loss", "Earache"]'::jsonb, 2, '✔ Vomiting of undigested food hours after eating, with weight loss: A stent or bypass may relieve obstruction.

Why the other options are wrong:
✘ Diarrhoea only: Not typical.
✘ Hair loss: Not related.
✘ Earache: Not related.'),
('Oncology · Common Cancers', 'Brain metastases most commonly come from', '["Lung cancer, breast cancer and melanoma", "Fibroids", "Thyroid nodules", "Basal cell carcinoma"]'::jsonb, 0, '✔ Lung cancer, breast cancer and melanoma: Symptoms include headache, seizures and focal weakness.

Why the other options are wrong:
✘ Basal cell carcinoma: Rarely spreads.
✘ Thyroid nodules: Not common.
✘ Fibroids: Benign.'),
('Oncology · Common Cancers', 'Squamous cell carcinoma of the cervix spreads mainly by', '["Direct local spread to the vagina, parametrium, bladder and rectum, and to pelvic lymph nodes", "Through the air", "Only through the bloodstream to bone first", "Not at all"]'::jsonb, 0, '✔ Direct local spread to the vagina, parametrium, bladder and rectum, and to pelvic lymph nodes: Distant spread occurs later.

Why the other options are wrong:
✘ Only through the bloodstream to bone first: Not the main route.
✘ Not at all: It spreads.
✘ Through the air: Not correct.'),
('Oncology · Common Cancers', 'Peau d''orange of the breast is caused by', '["Normal ageing of skin", "Fungal infection", "Sun damage", "Blocked skin lymphatics causing oedema around hair follicles"]'::jsonb, 3, '✔ Blocked skin lymphatics causing oedema around hair follicles: It is a sign of locally advanced or inflammatory breast cancer.

Why the other options are wrong:
✘ Normal ageing of skin: Not correct.
✘ Sun damage: Not correct.
✘ Fungal infection: Not correct.'),
('Oncology · Common Cancers', 'Common sites of metastasis from breast cancer are', '["Bone, lung, liver and brain", "Hair and nails", "Teeth only", "Spleen only"]'::jsonb, 0, '✔ Bone, lung, liver and brain: Follow-up asks about bone pain, cough, jaundice and headache.

Why the other options are wrong:
✘ Hair and nails: Not correct.
✘ Teeth only: Not correct.
✘ Spleen only: Rare.');

insert into public.questions (id, topic, source, q, opts, ans_idx, exp, category, category_icon, is_active, is_legacy, programme)
select (select coalesce(max(id), 0) from public.questions) + row_number() over (order by d.n),
       d.category, 'Oncology Nursing Practice Bank 5 (Dec 2026)', d.q, d.opts, d.ans_idx, d.exp, d.category, '', true, false, 'onc'
  from pn_new d
 where not exists (
   select 1 from public.questions y
    where y.programme = 'onc' and y.q = d.q
 );

select count(*) as oncology_questions_batch_5
  from public.questions
 where programme = 'onc' and source = 'Oncology Nursing Practice Bank 5 (Dec 2026)';

commit;
