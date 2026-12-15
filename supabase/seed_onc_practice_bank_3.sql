-- Oncology Nursing: practice questions batch 3 (pharmacology and calculations, cell cycle, genetics and immunology, radiation physics, lab values, infection control, nursing process and management, special groups, complementary medicine, regimens, emergencies, palliative care and specific cancers)
-- (166 questions). Each explanation says why the right answer is right and why each wrong option is wrong.
-- Run in the Supabase SQL editor. Safe to run more than once: a question already in the
-- Oncology bank (same wording) is skipped. Only the Oncology Nursing app sees these.
--   Oncology · Cancer Biology & Epidemiology: 14
--   Oncology · Chemotherapy & Safe Handling: 10
--   Oncology · Common Cancers: 18
--   Oncology · Haematological Cancers & Transplant: 4
--   Oncology · Nursing Process, Management & Infection Control: 18
--   Oncology · Oncologic Emergencies: 6
--   Oncology · Paediatric Oncology: 5
--   Oncology · Palliative & End-of-Life Care: 14
--   Oncology · Pharmacology & Calculations: 25
--   Oncology · Prevention, Screening & Diagnosis: 10
--   Oncology · Psychosocial Care, Ethics & Research: 12
--   Oncology · Radiotherapy, Surgery & Other Treatments: 14
--   Oncology · Side Effects & Symptom Management: 12
--   Oncology · Vascular Access & Nutrition: 4
set lock_timeout = '10s';
begin;
create temporary table pn_new (n serial, category text, q text, opts jsonb, ans_idx int, exp text) on commit drop;
insert into pn_new (category, q, opts, ans_idx, exp) values
('Oncology · Pharmacology & Calculations', 'DNA is copied during which phase of the cell cycle?', '["S phase (synthesis)", "G0 phase", "G1 phase only", "M phase"]'::jsonb, 0, '✔ S phase (synthesis): Antimetabolites such as methotrexate and 5-FU act mainly in S phase.

Why the other options are wrong:
✘ G0 phase: Resting phase.
✘ M phase: Mitosis, when the cell divides.
✘ G1 phase only: Growth before DNA synthesis.'),
('Oncology · Pharmacology & Calculations', 'Cells in the G0 phase are', '["Resting and not dividing, so most chemotherapy kills them poorly", "Dividing rapidly", "Copying DNA", "Dead cells"]'::jsonb, 0, '✔ Resting and not dividing, so most chemotherapy kills them poorly: This is one reason tumours can regrow after treatment.

Why the other options are wrong:
✘ Dividing rapidly: That is M phase.
✘ Copying DNA: That is S phase.
✘ Dead cells: They are alive but resting.'),
('Oncology · Pharmacology & Calculations', 'Vincristine and paclitaxel both act on', '["DNA synthesis in S phase", "Microtubules during mitosis (M phase)", "Topoisomerase I", "Hormone receptors"]'::jsonb, 1, '✔ Microtubules during mitosis (M phase): Vincas stop microtubules forming; taxanes freeze them. Both cause peripheral neuropathy.

Why the other options are wrong:
✘ DNA synthesis in S phase: That is antimetabolites.
✘ Hormone receptors: That is hormonal therapy.
✘ Topoisomerase I: That is irinotecan.'),
('Oncology · Pharmacology & Calculations', 'Cyclophosphamide belongs to which class?', '["Monoclonal antibodies", "Alkylating agents", "Taxanes", "Antimetabolites"]'::jsonb, 1, '✔ Alkylating agents: They cross-link DNA and act in any phase of the cell cycle (cell-cycle-non-specific).

Why the other options are wrong:
✘ Antimetabolites: e.g. methotrexate, 5-FU.
✘ Taxanes: e.g. paclitaxel.
✘ Monoclonal antibodies: e.g. rituximab.'),
('Oncology · Pharmacology & Calculations', 'Methotrexate works by blocking', '["HER2 receptors", "Oestrogen receptors", "Dihydrofolate reductase, so cells cannot make folate needed for DNA", "Microtubules"]'::jsonb, 2, '✔ Dihydrofolate reductase, so cells cannot make folate needed for DNA: Folinic acid "rescue" bypasses this block in normal cells.

Why the other options are wrong:
✘ Microtubules: That is vincas and taxanes.
✘ Oestrogen receptors: That is tamoxifen.
✘ HER2 receptors: That is trastuzumab.'),
('Oncology · Pharmacology & Calculations', 'Etoposide works by inhibiting', '["BCR-ABL kinase", "Topoisomerase II, an enzyme that unwinds DNA", "CD20", "Dihydrofolate reductase"]'::jsonb, 1, '✔ Topoisomerase II, an enzyme that unwinds DNA: Irinotecan inhibits topoisomerase I.

Why the other options are wrong:
✘ Dihydrofolate reductase: That is methotrexate.
✘ BCR-ABL kinase: That is imatinib.
✘ CD20: That is rituximab.'),
('Oncology · Pharmacology & Calculations', 'The log-kill hypothesis states that each dose of chemotherapy kills', '["All tumour cells at once", "A constant fraction of tumour cells, not a constant number", "A fixed number of cells each time", "Only resting cells"]'::jsonb, 1, '✔ A constant fraction of tumour cells, not a constant number: So several cycles are needed to reduce the tumour to zero.

Why the other options are wrong:
✘ All tumour cells at once: Not correct.
✘ A fixed number of cells each time: Not correct.
✘ Only resting cells: Not correct.'),
('Oncology · Pharmacology & Calculations', 'A drug name ending in "-mab" is a', '["Monoclonal antibody", "Kinase inhibitor", "Anthracycline", "Platinum drug"]'::jsonb, 0, '✔ Monoclonal antibody: For example rituximab, trastuzumab, bevacizumab, pembrolizumab.

Why the other options are wrong:
✘ Kinase inhibitor: These end in "-nib".
✘ Platinum drug: These end in "-platin".
✘ Anthracycline: These end in "-rubicin".'),
('Oncology · Pharmacology & Calculations', 'Imatinib, erlotinib and similar drugs ending in "-nib" are', '["Small-molecule tyrosine kinase inhibitors taken orally", "Alkylating agents", "Monoclonal antibodies given IV", "Antiemetics"]'::jsonb, 0, '✔ Small-molecule tyrosine kinase inhibitors taken orally: Adherence and drug interactions are key nursing concerns.

Why the other options are wrong:
✘ Monoclonal antibodies given IV: Those end in "-mab".
✘ Alkylating agents: Different class.
✘ Antiemetics: Different class.'),
('Oncology · Pharmacology & Calculations', 'Using the Mosteller formula, a patient 170 cm tall weighing 68 kg has a BSA of about', '["68 m²", "3.2 m²", "1.8 m²", "0.9 m²"]'::jsonb, 2, '✔ 1.8 m²: √(170 × 68 ÷ 3600) = √3.21 ≈ 1.79 m².

Why the other options are wrong:
✘ 3.2 m²: That is before taking the square root.
✘ 0.9 m²: Too low.
✘ 68 m²: Confuses weight with BSA.'),
('Oncology · Pharmacology & Calculations', 'Carboplatin is prescribed at AUC 6 and the GFR is 50 ml/min. Using the Calvert formula the dose is', '["3000 mg", "450 mg", "56 mg", "300 mg"]'::jsonb, 1, '✔ 450 mg: Dose = AUC × (GFR + 25) = 6 × 75 = 450 mg.

Why the other options are wrong:
✘ 300 mg: Forgets the +25.
✘ 3000 mg: Multiplies wrongly.
✘ 56 mg: Adds instead of multiplying.'),
('Oncology · Pharmacology & Calculations', '250 ml of a chemotherapy infusion is to run over 30 minutes on a pump. The rate is', '["250 ml/h", "125 ml/h", "8.3 ml/h", "500 ml/h"]'::jsonb, 3, '✔ 500 ml/h: 250 ml ÷ 0.5 h = 500 ml/h.

Why the other options are wrong:
✘ 125 ml/h: That would take 2 hours.
✘ 250 ml/h: That would take 1 hour.
✘ 8.3 ml/h: Divides by minutes wrongly.'),
('Oncology · Pharmacology & Calculations', '1 litre of normal saline is to run over 8 hours with a giving set of 20 drops/ml. The drip rate is about', '["125 drops per minute", "83 drops per minute", "42 drops per minute", "20 drops per minute"]'::jsonb, 2, '✔ 42 drops per minute: 1000 × 20 ÷ 480 = 41.7 drops/min.

Why the other options are wrong:
✘ 125 drops per minute: That is the ml/h rate.
✘ 20 drops per minute: Too slow.
✘ 83 drops per minute: That would run in 4 hours.'),
('Oncology · Pharmacology & Calculations', 'A child weighs 15 kg. The prescribed dose is 2 mg/kg. The dose is', '["300 mg", "17 mg", "30 mg", "7.5 mg"]'::jsonb, 2, '✔ 30 mg: 15 × 2 = 30 mg. Paediatric doses must always be double-checked.

Why the other options are wrong:
✘ 7.5 mg: Divides instead of multiplies.
✘ 17 mg: Adds instead of multiplies.
✘ 300 mg: Tenfold error.'),
('Oncology · Pharmacology & Calculations', 'A patient takes codeine 60 mg four times a day. The approximate equivalent total daily dose of oral morphine is', '["24 mg", "60 mg", "2.4 mg", "240 mg"]'::jsonb, 0, '✔ 24 mg: Codeine is about one-tenth as potent as morphine: 240 mg ÷ 10 = 24 mg.

Why the other options are wrong:
✘ 240 mg: Ignores the conversion.
✘ 2.4 mg: Divides twice.
✘ 60 mg: Not the conversion.'),
('Oncology · Pharmacology & Calculations', 'The absolute neutrophil count (ANC) for WCC 3.0 × 10⁹/L with 30% neutrophils and no band forms is', '["9.0 × 10⁹/L", "0.9 × 10⁹/L", "30 × 10⁹/L", "3.3 × 10⁹/L"]'::jsonb, 1, '✔ 0.9 × 10⁹/L: ANC = 3.0 × 0.30 = 0.9 × 10⁹/L — the patient is neutropenic.

Why the other options are wrong:
✘ 3.3 × 10⁹/L: Adds instead of multiplies.
✘ 9.0 × 10⁹/L: Decimal error.
✘ 30 × 10⁹/L: Not correct.'),
('Oncology · Pharmacology & Calculations', 'Low serum magnesium after chemotherapy is most typical of', '["Cisplatin", "Vincristine", "Ondansetron", "Tamoxifen"]'::jsonb, 0, '✔ Cisplatin: It causes renal magnesium wasting; supplements are added to the hydration.

Why the other options are wrong:
✘ Vincristine: Not typical.
✘ Tamoxifen: Not typical.
✘ Ondansetron: Not typical.'),
('Oncology · Pharmacology & Calculations', 'A raised alkaline phosphatase with normal liver enzymes in a cancer patient may suggest', '["Normal effect of food", "Bone metastases", "Anaemia only", "Hypoglycaemia"]'::jsonb, 1, '✔ Bone metastases: ALP comes from both liver and bone; a bone scan may be needed.

Why the other options are wrong:
✘ Hypoglycaemia: Not related.
✘ Anaemia only: Not related.
✘ Normal effect of food: Not the explanation.'),
('Oncology · Pharmacology & Calculations', 'Which drugs need dose reduction in KIDNEY impairment?', '["Ondansetron only", "Cisplatin, carboplatin and methotrexate", "Vincristine and paclitaxel only", "Tamoxifen only"]'::jsonb, 1, '✔ Cisplatin, carboplatin and methotrexate: They are cleared by the kidneys; check creatinine clearance before each dose.

Why the other options are wrong:
✘ Vincristine and paclitaxel only: These are mainly liver-cleared.
✘ Ondansetron only: Not the main concern.
✘ Tamoxifen only: Not the main concern.'),
('Oncology · Pharmacology & Calculations', 'Which drugs commonly need dose reduction in LIVER impairment (raised bilirubin)?', '["Doxorubicin, vincristine and taxanes", "Methotrexate only", "Mesna only", "Cisplatin and carboplatin"]'::jsonb, 0, '✔ Doxorubicin, vincristine and taxanes: These are mainly metabolised by the liver.

Why the other options are wrong:
✘ Cisplatin and carboplatin: Mainly kidney-cleared.
✘ Methotrexate only: Mainly kidney-cleared.
✘ Mesna only: Not the main concern.'),
('Oncology · Pharmacology & Calculations', 'Ritonavir-boosted antiretroviral therapy can increase the toxicity of vincristine because it', '["Destroys vincristine in the bag", "Inhibits the liver enzymes (CYP3A4) that break vincristine down", "Has no interactions", "Increases kidney excretion"]'::jsonb, 1, '✔ Inhibits the liver enzymes (CYP3A4) that break vincristine down: Check interactions with the pharmacist and monitor neuropathy.

Why the other options are wrong:
✘ Increases kidney excretion: Not the mechanism.
✘ Has no interactions: Many interactions exist.
✘ Destroys vincristine in the bag: Not correct.'),
('Oncology · Pharmacology & Calculations', 'Folinic acid (leucovorin) given with 5-fluorouracil', '["Enhances the effect of 5-FU", "Prevents hair loss", "Treats nausea", "Reverses all 5-FU toxicity"]'::jsonb, 0, '✔ Enhances the effect of 5-FU: With methotrexate, by contrast, folinic acid is a rescue agent that protects normal cells.

Why the other options are wrong:
✘ Reverses all 5-FU toxicity: Not with 5-FU.
✘ Prevents hair loss: Not its role.
✘ Treats nausea: Not its role.'),
('Oncology · Pharmacology & Calculations', 'The therapeutic index of most chemotherapy drugs is', '["Irrelevant", "Very wide", "Narrow — the effective dose is close to the toxic dose", "Always the same for all patients"]'::jsonb, 2, '✔ Narrow — the effective dose is close to the toxic dose: That is why careful calculation, checks and monitoring are essential.

Why the other options are wrong:
✘ Very wide: Not true for chemotherapy.
✘ Irrelevant: Very relevant.
✘ Always the same for all patients: Varies.'),
('Oncology · Pharmacology & Calculations', 'Prednisolone is part of many lymphoma and leukaemia regimens because it', '["Kills lymphoid cells and also reduces nausea and inflammation", "Is an alkylating agent", "Prevents hair loss", "Raises platelet counts only"]'::jsonb, 0, '✔ Kills lymphoid cells and also reduces nausea and inflammation: Watch blood glucose, mood and infection.

Why the other options are wrong:
✘ Raises platelet counts only: Not its main role.
✘ Is an alkylating agent: It is a corticosteroid.
✘ Prevents hair loss: Not its role.'),
('Oncology · Pharmacology & Calculations', 'The CTCAE system is used to', '["Measure pain", "Grade the severity of side effects from 1 (mild) to 5 (death)", "Stage the cancer", "Calculate BSA"]'::jsonb, 1, '✔ Grade the severity of side effects from 1 (mild) to 5 (death): Grades guide dose delays and reductions.

Why the other options are wrong:
✘ Stage the cancer: That is TNM.
✘ Calculate BSA: Not its purpose.
✘ Measure pain: Use a pain scale.'),
('Oncology · Cancer Biology & Epidemiology', 'Hereditary cancers account for about what proportion of all cancers?', '["None", "90%", "5–10%", "50%"]'::jsonb, 2, '✔ 5–10%: Most cancers are sporadic, caused by mutations acquired during life.

Why the other options are wrong:
✘ 90%: Too high.
✘ 50%: Too high.
✘ None: Some cancers are hereditary.'),
('Oncology · Cancer Biology & Epidemiology', 'Lynch syndrome increases the risk mainly of', '["Skin cancer", "Retinoblastoma", "Leukaemia", "Colorectal and endometrial cancers"]'::jsonb, 3, '✔ Colorectal and endometrial cancers: It is caused by mismatch repair gene mutations.

Why the other options are wrong:
✘ Skin cancer: Not the main risk.
✘ Leukaemia: Not the main risk.
✘ Retinoblastoma: Linked to RB1.'),
('Oncology · Cancer Biology & Epidemiology', 'Familial adenomatous polyposis (FAP) leads to', '["No cancer risk", "Liver cancer only", "Hundreds of colon polyps and almost certain colorectal cancer without surgery", "Breast cancer only"]'::jsonb, 2, '✔ Hundreds of colon polyps and almost certain colorectal cancer without surgery: It is caused by APC mutations; prophylactic colectomy is offered.

Why the other options are wrong:
✘ Breast cancer only: Not the main risk.
✘ Liver cancer only: Not the main risk.
✘ No cancer risk: Very high risk.'),
('Oncology · Cancer Biology & Epidemiology', 'Which family history feature suggests a hereditary cancer syndrome?', '["One elderly grandparent with prostate cancer at 85", "A relative with a broken leg", "Several relatives with linked cancers at a young age, or male breast cancer", "Relatives with malaria"]'::jsonb, 2, '✔ Several relatives with linked cancers at a young age, or male breast cancer: Refer for genetic counselling.

Why the other options are wrong:
✘ One elderly grandparent with prostate cancer at 85: Usually sporadic.
✘ A relative with a broken leg: Not relevant.
✘ Relatives with malaria: Not relevant.'),
('Oncology · Cancer Biology & Epidemiology', 'The "two-hit hypothesis" refers to', '["Two primary tumours", "Two doses of chemotherapy", "Both copies of a tumour suppressor gene being inactivated before cancer develops", "Two cancer screenings"]'::jsonb, 2, '✔ Both copies of a tumour suppressor gene being inactivated before cancer develops: In hereditary cases the first hit is inherited.

Why the other options are wrong:
✘ Two doses of chemotherapy: Not the meaning.
✘ Two primary tumours: Not the meaning.
✘ Two cancer screenings: Not the meaning.'),
('Oncology · Cancer Biology & Epidemiology', 'Immune checkpoint inhibitors work by', '["Killing all dividing cells directly", "Blocking oestrogen", "Releasing the brakes (PD-1, PD-L1, CTLA-4) that tumours use to switch off T cells", "Delivering radiation"]'::jsonb, 2, '✔ Releasing the brakes (PD-1, PD-L1, CTLA-4) that tumours use to switch off T cells: The immune system can then attack the cancer, but may also attack normal organs.

Why the other options are wrong:
✘ Killing all dividing cells directly: That is chemotherapy.
✘ Blocking oestrogen: That is hormonal therapy.
✘ Delivering radiation: That is radiotherapy.'),
('Oncology · Cancer Biology & Epidemiology', 'A patient on pembrolizumab develops 7 watery stools a day. The nurse should', '["Give loperamide and wait a week", "Advise more fruit only", "Report urgently as possible immune-related colitis, which may need steroids", "Ignore it as expected"]'::jsonb, 2, '✔ Report urgently as possible immune-related colitis, which may need steroids: Do not treat simply as ordinary diarrhoea.

Why the other options are wrong:
✘ Advise more fruit only: Inadequate.
✘ Ignore it as expected: Can be life-threatening.
✘ Give loperamide and wait a week: Dangerous delay.'),
('Oncology · Radiotherapy, Surgery & Other Treatments', 'The unit of absorbed radiation dose prescribed in radiotherapy is the', '["Milligram", "Sievert only", "Gray (Gy)", "Becquerel"]'::jsonb, 2, '✔ Gray (Gy): One gray is one joule absorbed per kilogram of tissue.

Why the other options are wrong:
✘ Sievert only: Used for radiation protection dose.
✘ Milligram: A unit of mass.
✘ Becquerel: A unit of radioactivity of a source.'),
('Oncology · Radiotherapy, Surgery & Other Treatments', 'Radiotherapy is divided into many small daily fractions mainly so that', '["Normal tissues can repair between doses while cancer cells are progressively killed", "It is cheaper", "The machine can rest", "Patients can choose the dose"]'::jsonb, 0, '✔ Normal tissues can repair between doses while cancer cells are progressively killed: This is the basis of the four Rs of radiobiology.

Why the other options are wrong:
✘ The machine can rest: Not the reason.
✘ Patients can choose the dose: Not the reason.
✘ It is cheaper: Not the reason.'),
('Oncology · Radiotherapy, Surgery & Other Treatments', 'Anaemia should be corrected during radiotherapy because', '["Blood blocks the radiation beam", "Hypoxic tumour cells are more resistant to radiation", "Anaemia makes the patient radioactive", "It shortens treatment to one day"]'::jsonb, 1, '✔ Hypoxic tumour cells are more resistant to radiation: Oxygen makes radiation damage permanent.

Why the other options are wrong:
✘ Blood blocks the radiation beam: Not correct.
✘ Anaemia makes the patient radioactive: Not correct.
✘ It shortens treatment to one day: Not correct.'),
('Oncology · Radiotherapy, Surgery & Other Treatments', 'According to the inverse square law, doubling your distance from a radiation source reduces your exposure to', '["Double", "One half", "Zero", "One quarter"]'::jsonb, 3, '✔ One quarter: Distance is a powerful protection measure.

Why the other options are wrong:
✘ One half: Not correct.
✘ Zero: Not correct.
✘ Double: It decreases.'),
('Oncology · Radiotherapy, Surgery & Other Treatments', 'ALARA in radiation protection means', '["Avoid Lead At Radiation Areas", "Always Leave All Radiation Alone", "A Level Above Radiation Allowance", "As Low As Reasonably Achievable"]'::jsonb, 3, '✔ As Low As Reasonably Achievable: All exposures should be minimised using time, distance and shielding.

Why the other options are wrong:
✘ Always Leave All Radiation Alone: Not correct.
✘ A Level Above Radiation Allowance: Not correct.
✘ Avoid Lead At Radiation Areas: Not correct.'),
('Oncology · Radiotherapy, Surgery & Other Treatments', 'A patient receiving iodine-131 for thyroid cancer should be nursed', '["With a lead apron on the patient at all times", "In an open ward with children nearby", "Without any precautions", "In a single room with own toilet, with limited visits and careful handling of urine, sweat and saliva"]'::jsonb, 3, '✔ In a single room with own toilet, with limited visits and careful handling of urine, sweat and saliva: The body fluids are radioactive for several days.

Why the other options are wrong:
✘ In an open ward with children nearby: Unsafe.
✘ Without any precautions: Precautions are needed for unsealed sources.
✘ With a lead apron on the patient at all times: Not the main measure.'),
('Oncology · Radiotherapy, Surgery & Other Treatments', 'Staff working with radiation sources wear a dosimeter badge to', '["Measure their cumulative radiation exposure", "Protect them from radiation", "Identify their ward", "Open radiation room doors"]'::jsonb, 0, '✔ Measure their cumulative radiation exposure: Results are reviewed to keep doses within safe limits.

Why the other options are wrong:
✘ Protect them from radiation: It only measures.
✘ Identify their ward: Not its purpose.
✘ Open radiation room doors: Not its purpose.'),
('Oncology · Radiotherapy, Surgery & Other Treatments', 'Immobilisation masks or moulds are used in radiotherapy to', '["Make the patient radioactive", "Deliver oxygen", "Keep the patient in exactly the same position for every treatment", "Prevent infection"]'::jsonb, 2, '✔ Keep the patient in exactly the same position for every treatment: Accuracy protects normal tissues.

Why the other options are wrong:
✘ Make the patient radioactive: Not correct.
✘ Prevent infection: Not their purpose.
✘ Deliver oxygen: Not their purpose.'),
('Oncology · Side Effects & Symptom Management', 'The CTCAE grade for a side effect that is severe and needs hospital care but is not immediately life-threatening is', '["Grade 0", "Grade 5", "Grade 3", "Grade 1"]'::jsonb, 2, '✔ Grade 3: Grade 1 mild, 2 moderate, 3 severe, 4 life-threatening, 5 death.

Why the other options are wrong:
✘ Grade 1: Mild.
✘ Grade 5: Death.
✘ Grade 0: No toxicity.'),
('Oncology · Side Effects & Symptom Management', 'Steroid-induced hyperglycaemia during chemotherapy is best detected by', '["Waiting for coma", "Urine colour only", "Monitoring capillary blood glucose, especially in the afternoon and evening, and asking about thirst and polyuria", "Checking only weight"]'::jsonb, 2, '✔ Monitoring capillary blood glucose, especially in the afternoon and evening, and asking about thirst and polyuria: Dexamethasone commonly raises glucose.

Why the other options are wrong:
✘ Checking only weight: Does not detect it.
✘ Waiting for coma: Dangerous.
✘ Urine colour only: Not reliable.'),
('Oncology · Side Effects & Symptom Management', 'Cyclophosphamide and vincristine can both cause', '["High platelets", "High potassium only", "Low sodium through SIADH", "Excess hair growth"]'::jsonb, 2, '✔ Low sodium through SIADH: Check electrolytes if confusion develops.

Why the other options are wrong:
✘ High platelets: Not typical.
✘ Excess hair growth: Not typical.
✘ High potassium only: Not the shared effect.'),
('Oncology · Side Effects & Symptom Management', 'Insomnia and agitation from dexamethasone can be reduced by', '["Stopping it suddenly without advice", "Giving all doses at midnight", "Doubling the dose", "Giving the dose in the morning (or the last dose before about 2 pm)"]'::jsonb, 3, '✔ Giving the dose in the morning (or the last dose before about 2 pm): Late doses disturb sleep.

Why the other options are wrong:
✘ Giving all doses at midnight: Worsens insomnia.
✘ Doubling the dose: Worsens effects.
✘ Stopping it suddenly without advice: Risky after prolonged use.'),
('Oncology · Nursing Process, Management & Infection Control', 'The single most important measure to prevent infection in neutropenic patients is', '["Antibiotics for all visitors", "Keeping windows closed", "Wearing masks only", "Hand hygiene by staff, patients and visitors"]'::jsonb, 3, '✔ Hand hygiene by staff, patients and visitors: Most infections come from the patient''s own flora and from hands.

Why the other options are wrong:
✘ Wearing masks only: Less effective alone.
✘ Antibiotics for all visitors: Not appropriate.
✘ Keeping windows closed: Not the main measure.'),
('Oncology · Nursing Process, Management & Infection Control', 'Which vaccine must be AVOIDED in a patient on chemotherapy?', '["Inactivated influenza vaccine", "Pneumococcal vaccine", "Hepatitis B vaccine", "Yellow fever (a live vaccine)"]'::jsonb, 3, '✔ Yellow fever (a live vaccine): Live vaccines can cause disease in immunosuppressed patients. Inactivated vaccines such as influenza are safe.

Why the other options are wrong:
✘ Inactivated influenza vaccine: Safe and recommended.
✘ Pneumococcal vaccine: Safe and recommended.
✘ Hepatitis B vaccine: Safe.'),
('Oncology · Nursing Process, Management & Infection Control', 'A patient on prolonged high-dose steroids and chemotherapy develops a dry cough and low oxygen saturation. Which infection is prevented with co-trimoxazole?', '["Pneumocystis jirovecii pneumonia (PCP)", "Tetanus", "Malaria", "Measles"]'::jsonb, 0, '✔ Pneumocystis jirovecii pneumonia (PCP): Co-trimoxazole prophylaxis is given to high-risk patients (e.g. transplant, prolonged steroids, HIV).

Why the other options are wrong:
✘ Malaria: Not prevented by co-trimoxazole in this context.
✘ Tetanus: Prevented by vaccination.
✘ Measles: Prevented by vaccination.'),
('Oncology · Nursing Process, Management & Infection Control', 'Persistent fever, cough and pleuritic chest pain despite antibiotics during prolonged neutropenia suggest', '["Invasive fungal infection such as Aspergillus", "Normal recovery", "Hypercalcaemia", "Allergy to paracetamol"]'::jsonb, 0, '✔ Invasive fungal infection such as Aspergillus: A CT chest and antifungal therapy are needed.

Why the other options are wrong:
✘ Normal recovery: Not normal.
✘ Allergy to paracetamol: Not the likely cause.
✘ Hypercalcaemia: Different picture.'),
('Oncology · Nursing Process, Management & Infection Control', 'A patient with shingles (herpes zoster) is on the oncology ward. The nurse should', '["Isolate the patient and keep staff who are not immune to chickenpox, and immunosuppressed patients, away", "Stop all his treatment permanently", "Take no precautions", "Nurse him beside a transplant patient"]'::jsonb, 0, '✔ Isolate the patient and keep staff who are not immune to chickenpox, and immunosuppressed patients, away: Zoster can spread chickenpox to non-immune people; treat with aciclovir.

Why the other options are wrong:
✘ Nurse him beside a transplant patient: Dangerous.
✘ Take no precautions: Precautions are needed.
✘ Stop all his treatment permanently: Not required.'),
('Oncology · Nursing Process, Management & Infection Control', 'Antimicrobial stewardship in oncology means', '["Using antibiotics to treat viral colds", "Never giving antibiotics to cancer patients", "Taking cultures before antibiotics, reviewing at 48–72 hours and narrowing or stopping when possible", "Giving broad-spectrum antibiotics forever"]'::jsonb, 2, '✔ Taking cultures before antibiotics, reviewing at 48–72 hours and narrowing or stopping when possible: This reduces resistance and side effects without delaying life-saving treatment.

Why the other options are wrong:
✘ Never giving antibiotics to cancer patients: Dangerous.
✘ Giving broad-spectrum antibiotics forever: Promotes resistance.
✘ Using antibiotics to treat viral colds: Inappropriate.'),
('Oncology · Nursing Process, Management & Infection Control', 'A correctly written nursing diagnosis is', '["\"Patient is fine\"", "\"Give antibiotics\"", "\"Risk of infection related to neutropenia secondary to chemotherapy\"", "\"Neutropenia\""]'::jsonb, 2, '✔ "Risk of infection related to neutropenia secondary to chemotherapy": Problem related to cause; for actual problems add "as evidenced by" signs.

Why the other options are wrong:
✘ "Neutropenia": That is a medical diagnosis.
✘ "Give antibiotics": That is an intervention.
✘ "Patient is fine": Not a diagnosis.'),
('Oncology · Nursing Process, Management & Infection Control', 'A SMART goal for a patient with mucositis is', '["\"Mouth care will be given\"", "\"The patient will never have pain again\"", "\"The patient will feel better\"", "\"The patient will drink at least 2 litres of fluid daily and report mouth pain ≤ 3/10 within 3 days\""]'::jsonb, 3, '✔ "The patient will drink at least 2 litres of fluid daily and report mouth pain ≤ 3/10 within 3 days": Specific, measurable, achievable, realistic and time-bound.

Why the other options are wrong:
✘ "The patient will feel better": Not measurable.
✘ "Mouth care will be given": An intervention, not a goal.
✘ "The patient will never have pain again": Not realistic.'),
('Oncology · Nursing Process, Management & Infection Control', 'An ECOG performance status of 3 means the patient is', '["Completely bedbound and disabled", "Fully active", "In bed or chair more than 50% of waking hours and capable of only limited self-care", "Dead"]'::jsonb, 2, '✔ In bed or chair more than 50% of waking hours and capable of only limited self-care: Many intensive treatments are unsuitable at this level.

Why the other options are wrong:
✘ Fully active: ECOG 0.
✘ Completely bedbound and disabled: ECOG 4.
✘ Dead: ECOG 5.'),
('Oncology · Nursing Process, Management & Infection Control', 'A Karnofsky score of 100% means', '["Normal, with no complaints or evidence of disease", "Completely disabled", "Needs hospital care", "Dead"]'::jsonb, 0, '✔ Normal, with no complaints or evidence of disease: Lower scores show increasing dependence.

Why the other options are wrong:
✘ Completely disabled: Lower score.
✘ Dead: That is 0%.
✘ Needs hospital care: Lower score.'),
('Oncology · Nursing Process, Management & Infection Control', 'Which item MUST be immediately available wherever chemotherapy is given?', '["A television", "A microwave", "An anaphylaxis kit with adrenaline, oxygen and suction, and an extravasation kit", "Only a thermometer"]'::jsonb, 2, '✔ An anaphylaxis kit with adrenaline, oxygen and suction, and an extravasation kit: Reactions can occur within minutes.

Why the other options are wrong:
✘ A television: Not essential.
✘ A microwave: Not essential.
✘ Only a thermometer: Not enough.'),
('Oncology · Nursing Process, Management & Infection Control', 'A nurse gives the wrong dose of chemotherapy but the patient shows no harm. The nurse should', '["Blame the pharmacy without reporting", "Inform the prescriber, monitor the patient, and report the incident honestly through the reporting system", "Change the documentation to match", "Say nothing because there was no harm"]'::jsonb, 1, '✔ Inform the prescriber, monitor the patient, and report the incident honestly through the reporting system: Open reporting allows learning and patient safety.

Why the other options are wrong:
✘ Say nothing because there was no harm: Unsafe and unethical.
✘ Change the documentation to match: Falsifying records is misconduct.
✘ Blame the pharmacy without reporting: Not appropriate.'),
('Oncology · Nursing Process, Management & Infection Control', 'The target door-to-antibiotic time for febrile neutropenia is', '["Within 60 minutes of arrival", "When cultures return", "Within 24 hours", "Within 6 hours"]'::jsonb, 0, '✔ Within 60 minutes of arrival: It is a key quality indicator for oncology units.

Why the other options are wrong:
✘ Within 24 hours: Too late.
✘ Within 6 hours: Too late.
✘ When cultures return: Far too late.'),
('Oncology · Nursing Process, Management & Infection Control', 'The multidisciplinary team (MDT) meeting in oncology is mainly for', '["Billing patients", "Replacing patient consent", "Social gathering of staff", "Agreeing the best treatment plan for each patient using the expertise of all professions"]'::jsonb, 3, '✔ Agreeing the best treatment plan for each patient using the expertise of all professions: The nurse represents the patient''s wishes and needs.

Why the other options are wrong:
✘ Social gathering of staff: Not its purpose.
✘ Billing patients: Not its purpose.
✘ Replacing patient consent: The patient still decides.'),
('Oncology · Nursing Process, Management & Infection Control', 'World Cancer Day is observed on', '["7 April", "1 December", "4 February", "24 March"]'::jsonb, 2, '✔ 4 February: It raises awareness of cancer prevention, detection and treatment.

Why the other options are wrong:
✘ 1 December: World AIDS Day.
✘ 7 April: World Health Day.
✘ 24 March: World TB Day.'),
('Oncology · Nursing Process, Management & Infection Control', 'Breast Cancer Awareness Month is', '["May", "December", "July", "October"]'::jsonb, 3, '✔ October: Campaigns promote breast awareness and screening.

Why the other options are wrong:
✘ December: Not correct.
✘ May: Not correct.
✘ July: Not correct.'),
('Oncology · Nursing Process, Management & Infection Control', 'Staff in a chemotherapy unit are protected from long-term exposure by', '["Training, PPE, closed systems, safety cabinets, spill kits and health surveillance", "Sharing PPE between staff", "Working without gloves to feel the syringe better", "Eating in the preparation room"]'::jsonb, 0, '✔ Training, PPE, closed systems, safety cabinets, spill kits and health surveillance: Exposure is linked with reproductive harm.

Why the other options are wrong:
✘ Working without gloves to feel the syringe better: Unsafe.
✘ Eating in the preparation room: Unsafe.
✘ Sharing PPE between staff: Unsafe.'),
('Oncology · Nursing Process, Management & Infection Control', 'A distress thermometer, pain score and ECOG score at each visit are examples of', '["Nursing diagnoses", "Standardised assessment tools used in the nursing process", "Treatments", "Discharge criteria only"]'::jsonb, 1, '✔ Standardised assessment tools used in the nursing process: They give objective data to plan and evaluate care.

Why the other options are wrong:
✘ Treatments: They are assessments.
✘ Nursing diagnoses: They support the diagnosis.
✘ Discharge criteria only: They are used throughout care.'),
('Oncology · Psychosocial Care, Ethics & Research', 'PLISSIT is a model used to', '["Stage cancer", "Discuss sexuality step by step — Permission, Limited Information, Specific Suggestions, Intensive Therapy", "Grade mucositis", "Calculate drug doses"]'::jsonb, 1, '✔ Discuss sexuality step by step — Permission, Limited Information, Specific Suggestions, Intensive Therapy: Most patients need only the first stages from the nurse.

Why the other options are wrong:
✘ Calculate drug doses: Not its use.
✘ Stage cancer: Not its use.
✘ Grade mucositis: Not its use.'),
('Oncology · Psychosocial Care, Ethics & Research', 'Patients receiving chemotherapy are advised to use condoms for about 48 hours after treatment because', '["Drug may be present in semen and vaginal fluid", "Chemotherapy causes STIs", "It is a legal requirement", "Condoms make chemotherapy work better"]'::jsonb, 0, '✔ Drug may be present in semen and vaginal fluid: Effective contraception is also needed throughout treatment.

Why the other options are wrong:
✘ Chemotherapy causes STIs: Not correct.
✘ Condoms make chemotherapy work better: Not correct.
✘ It is a legal requirement: It is a safety advice.'),
('Oncology · Psychosocial Care, Ethics & Research', 'In a pregnant woman with cancer, chemotherapy is usually avoided during', '["The third trimester only", "Labour only", "The first trimester, when the organs are forming", "The whole pregnancy in all cases"]'::jsonb, 2, '✔ The first trimester, when the organs are forming: Many regimens can be given in the second and third trimesters.

Why the other options are wrong:
✘ The third trimester only: Not the main period of concern.
✘ The whole pregnancy in all cases: Many drugs can be used later.
✘ Labour only: Not the main concern.'),
('Oncology · Psychosocial Care, Ethics & Research', 'Delivery in a pregnant woman receiving chemotherapy is planned about 2–3 weeks after the last dose to', '["Make labour faster", "Avoid breastfeeding", "Increase fetal size", "Allow the mother''s and baby''s blood counts to recover"]'::jsonb, 3, '✔ Allow the mother''s and baby''s blood counts to recover: Reduces bleeding and infection risk at birth.

Why the other options are wrong:
✘ Make labour faster: Not the reason.
✘ Avoid breastfeeding: Not the reason.
✘ Increase fetal size: Not the reason.'),
('Oncology · Psychosocial Care, Ethics & Research', 'For an older adult with cancer, treatment decisions should be based on', '["Fitness, function, frailty, comorbidities, cognition and the patient''s wishes — not age alone", "Age alone", "Cost alone", "The relatives'' wishes only"]'::jsonb, 0, '✔ Fitness, function, frailty, comorbidities, cognition and the patient''s wishes — not age alone: A geriatric assessment helps.

Why the other options are wrong:
✘ Age alone: Many fit older people benefit from treatment.
✘ The relatives'' wishes only: The patient decides.
✘ Cost alone: Not ethical as the only factor.'),
('Oncology · Psychosocial Care, Ethics & Research', 'A patient with HIV starting chemotherapy should', '["Continue antiretroviral therapy, with interactions checked by the pharmacist", "Double the ART dose", "Stop ART during chemotherapy", "Never receive chemotherapy"]'::jsonb, 0, '✔ Continue antiretroviral therapy, with interactions checked by the pharmacist: Stopping ART worsens immunity and outcomes.

Why the other options are wrong:
✘ Stop ART during chemotherapy: Harmful.
✘ Never receive chemotherapy: Many are treated successfully.
✘ Double the ART dose: Not appropriate.'),
('Oncology · Psychosocial Care, Ethics & Research', 'A patient asks about a herbal mixture she is taking with her chemotherapy. The BEST response is to', '["Laugh at her beliefs", "Ask without judgement what it contains, record it and inform the doctor and pharmacist about possible interactions", "Ignore it", "Tell her to stop chemotherapy and use only herbs"]'::jsonb, 1, '✔ Ask without judgement what it contains, record it and inform the doctor and pharmacist about possible interactions: Encourage her to continue effective treatment.

Why the other options are wrong:
✘ Laugh at her beliefs: Damages trust.
✘ Tell her to stop chemotherapy and use only herbs: Dangerous.
✘ Ignore it: Interactions may be harmful.'),
('Oncology · Psychosocial Care, Ethics & Research', 'Which herbal products may increase bleeding risk in a patient with low platelets?', '["Garlic, ginger (in large amounts) and ginkgo", "Plain bread", "Water", "Rice"]'::jsonb, 0, '✔ Garlic, ginger (in large amounts) and ginkgo: They affect platelet function; ask about all herbal use.

Why the other options are wrong:
✘ Water: Not harmful.
✘ Rice: Not harmful.
✘ Plain bread: Not harmful.'),
('Oncology · Psychosocial Care, Ethics & Research', 'An evidence-based complementary therapy that can reduce anxiety and nausea is', '["Relaxation and guided imagery", "Stopping all medicines", "Fasting for 30 days", "Black salve applied to tumours"]'::jsonb, 0, '✔ Relaxation and guided imagery: These support but do not replace standard treatment.

Why the other options are wrong:
✘ Stopping all medicines: Dangerous.
✘ Black salve applied to tumours: Causes burns and delays treatment.
✘ Fasting for 30 days: Causes malnutrition.'),
('Oncology · Psychosocial Care, Ethics & Research', 'Using herbal treatment INSTEAD of proven cancer treatment is called', '["Integrative medicine", "Alternative medicine", "Palliative care", "Complementary medicine"]'::jsonb, 1, '✔ Alternative medicine: It is dangerous when it delays effective treatment.

Why the other options are wrong:
✘ Complementary medicine: Used alongside treatment.
✘ Integrative medicine: Combines evidence-based approaches with standard care.
✘ Palliative care: Relieves suffering alongside treatment.'),
('Oncology · Psychosocial Care, Ethics & Research', 'The nurse respects the patient''s decision to refuse chemotherapy after full information. This reflects the principle of', '["Justice", "Non-maleficence", "Autonomy", "Paternalism"]'::jsonb, 2, '✔ Autonomy: Competent adults may refuse treatment; continue to offer support and symptom care.

Why the other options are wrong:
✘ Justice: Relates to fairness.
✘ Non-maleficence: Relates to avoiding harm.
✘ Paternalism: Overriding the patient''s wishes.'),
('Oncology · Psychosocial Care, Ethics & Research', 'Telling a patient the truth about her diagnosis when she wants to know reflects', '["Collusion", "Veracity (truthfulness)", "Fidelity only", "Justice"]'::jsonb, 1, '✔ Veracity (truthfulness): Honest communication builds trust and allows informed decisions.

Why the other options are wrong:
✘ Fidelity only: Keeping promises.
✘ Justice: Fairness.
✘ Collusion: Hiding the truth.'),
('Oncology · Paediatric Oncology', 'Hereditary retinoblastoma usually presents', '["Only in adults", "As a skin rash", "Earlier and often in both eyes", "As bone pain"]'::jsonb, 2, '✔ Earlier and often in both eyes: It is caused by RB1 mutations; siblings and children should be screened.

Why the other options are wrong:
✘ Only in adults: Mostly young children.
✘ As bone pain: Not typical.
✘ As a skin rash: Not typical.'),
('Oncology · Paediatric Oncology', 'A child on chemotherapy is exposed to chickenpox at school. The nurse should', '["Give the live chickenpox vaccine at once", "Do nothing because chickenpox is mild", "Inform the oncology team urgently, as the child may need varicella-zoster immunoglobulin or antivirals", "Send the child back to school immediately"]'::jsonb, 2, '✔ Inform the oncology team urgently, as the child may need varicella-zoster immunoglobulin or antivirals: Chickenpox can be fatal in immunosuppressed children.

Why the other options are wrong:
✘ Do nothing because chickenpox is mild: Dangerous in immunosuppressed children.
✘ Give the live chickenpox vaccine at once: Live vaccines are contraindicated.
✘ Send the child back to school immediately: Needs assessment first.'),
('Oncology · Paediatric Oncology', 'Maintenance therapy for childhood ALL commonly includes', '["Surgery only", "A single dose of chemotherapy only", "Daily oral 6-mercaptopurine and weekly oral methotrexate for about 2 years", "Antibiotics only"]'::jsonb, 2, '✔ Daily oral 6-mercaptopurine and weekly oral methotrexate for about 2 years: Adherence at home is essential; teach carers safe handling.

Why the other options are wrong:
✘ A single dose of chemotherapy only: Not enough.
✘ Surgery only: Leukaemia is not treated by surgery.
✘ Antibiotics only: Not a cancer treatment.'),
('Oncology · Paediatric Oncology', 'Before cranial radiotherapy in a child, parents should be told about possible late effects such as', '["No late effects ever", "Improved memory", "Faster growth", "Learning difficulties, growth hormone deficiency and hearing problems"]'::jsonb, 3, '✔ Learning difficulties, growth hormone deficiency and hearing problems: Long-term follow-up is essential.

Why the other options are wrong:
✘ Improved memory: Not a late effect.
✘ Faster growth: Growth may be reduced.
✘ No late effects ever: Late effects are common.'),
('Oncology · Paediatric Oncology', 'A suitable way to give oral chemotherapy to a young child who refuses tablets is', '["Skip doses whenever the child refuses", "Ask the pharmacist about a liquid form or a safe method, and use praise and routine; never crush cytotoxic tablets without advice", "Force the tablets in while holding the nose", "Crush and mix into the whole family''s meal"]'::jsonb, 1, '✔ Ask the pharmacist about a liquid form or a safe method, and use praise and routine; never crush cytotoxic tablets without advice: Crushing can expose carers to the drug.

Why the other options are wrong:
✘ Force the tablets in while holding the nose: Unsafe and traumatic.
✘ Crush and mix into the whole family''s meal: Unsafe.
✘ Skip doses whenever the child refuses: Reduces cure.'),
('Oncology · Haematological Cancers & Transplant', 'A patient has had a splenectomy for a haematological cancer. Lifelong advice includes', '["Only avoid sunlight", "No further vaccines", "Vaccination against pneumococcus, meningococcus and Haemophilus influenzae, and urgent treatment of any fever", "Avoid all antibiotics"]'::jsonb, 2, '✔ Vaccination against pneumococcus, meningococcus and Haemophilus influenzae, and urgent treatment of any fever: The spleen protects against encapsulated bacteria.

Why the other options are wrong:
✘ No further vaccines: Vaccination is essential.
✘ Avoid all antibiotics: Antibiotics may be lifesaving.
✘ Only avoid sunlight: Not the key advice.'),
('Oncology · Haematological Cancers & Transplant', 'Hepatitis B reactivation is a risk during treatment with', '["Vitamin supplements", "Rituximab and other strong immunosuppression", "Ondansetron", "Paracetamol"]'::jsonb, 1, '✔ Rituximab and other strong immunosuppression: Screen for hepatitis B before starting and give antiviral prophylaxis if positive.

Why the other options are wrong:
✘ Paracetamol: Not a risk.
✘ Ondansetron: Not a risk.
✘ Vitamin supplements: Not a risk.'),
('Oncology · Haematological Cancers & Transplant', 'Veno-occlusive disease after stem cell transplant presents with', '["Rash only on the scalp", "Weight loss and hair growth", "Hearing loss", "Weight gain, painful enlarged liver and jaundice"]'::jsonb, 3, '✔ Weight gain, painful enlarged liver and jaundice: Monitor weight and fluid balance daily.

Why the other options are wrong:
✘ Weight loss and hair growth: Not typical.
✘ Hearing loss: Not typical.
✘ Rash only on the scalp: Not typical.'),
('Oncology · Haematological Cancers & Transplant', 'Before giving a stem cell infusion, the patient is commonly premedicated and observed because', '["It is given by mouth", "Stem cells are radioactive", "The preservative (DMSO) can cause nausea, flushing, a garlic-like smell and reactions", "The cells are infectious"]'::jsonb, 2, '✔ The preservative (DMSO) can cause nausea, flushing, a garlic-like smell and reactions: Monitor vital signs closely during infusion.

Why the other options are wrong:
✘ Stem cells are radioactive: Not correct.
✘ The cells are infectious: Not correct.
✘ It is given by mouth: It is given IV.'),
('Oncology · Oncologic Emergencies', 'The most common organisms causing bacteraemia in central-line-related infection are', '["Viruses only", "Malaria parasites", "Gram-positive skin organisms such as coagulase-negative staphylococci and Staphylococcus aureus", "Worms"]'::jsonb, 2, '✔ Gram-positive skin organisms such as coagulase-negative staphylococci and Staphylococcus aureus: Good line care reduces these infections.

Why the other options are wrong:
✘ Malaria parasites: Not bacteria.
✘ Viruses only: Not usually.
✘ Worms: Not relevant.'),
('Oncology · Oncologic Emergencies', 'Which oncology patient is MOST urgent to see first?', '["A patient 9 days after chemotherapy with temperature 38.5 °C, pulse 118 and BP 88/50", "A patient asking about wig fitting", "A patient with mild nausea after breakfast", "A patient waiting for discharge letters"]'::jsonb, 0, '✔ A patient 9 days after chemotherapy with temperature 38.5 °C, pulse 118 and BP 88/50: This is neutropenic sepsis with shock — immediate antibiotics and fluids.

Why the other options are wrong:
✘ A patient asking about wig fitting: Important but not urgent.
✘ A patient with mild nausea after breakfast: Less urgent.
✘ A patient waiting for discharge letters: Not urgent.'),
('Oncology · Oncologic Emergencies', 'Corrected calcium is calculated because', '["Calcium rises after meals", "Calcium is never measured accurately", "Total calcium falls with low albumin, which can hide true hypercalcaemia", "It replaces potassium measurement"]'::jsonb, 2, '✔ Total calcium falls with low albumin, which can hide true hypercalcaemia: Corrected Ca = total Ca + 0.02 × (40 − albumin g/L).

Why the other options are wrong:
✘ Calcium is never measured accurately: Not the reason.
✘ Calcium rises after meals: Not the reason.
✘ It replaces potassium measurement: Not related.'),
('Oncology · Oncologic Emergencies', 'A patient with myeloma becomes confused with calcium 3.6 mmol/L and creatinine rising. Nursing care includes', '["Sedating the patient heavily", "Restricting fluids", "Calcium-rich diet", "IV fluids with strict fluid balance, monitoring urine output and conscious level, and giving the prescribed bisphosphonate"]'::jsonb, 3, '✔ IV fluids with strict fluid balance, monitoring urine output and conscious level, and giving the prescribed bisphosphonate: Confusion improves as calcium falls.

Why the other options are wrong:
✘ Restricting fluids: Worsens hypercalcaemia and kidney function.
✘ Calcium-rich diet: Worsens it.
✘ Sedating the patient heavily: Hides deterioration.'),
('Oncology · Oncologic Emergencies', 'The most common primary cancers causing metastatic spinal cord compression are', '["Skin warts", "Thyroid nodules only", "Retinoblastoma only", "Breast, prostate and lung cancers, and myeloma"]'::jsonb, 3, '✔ Breast, prostate and lung cancers, and myeloma: These frequently spread to bone.

Why the other options are wrong:
✘ Skin warts: Not cancers.
✘ Retinoblastoma only: Rare cause.
✘ Thyroid nodules only: Not common causes.'),
('Oncology · Oncologic Emergencies', 'A patient on high-dose methotrexate has delayed excretion and rising creatinine. The nurse anticipates', '["Giving co-trimoxazole", "Giving NSAIDs for pain", "Restricting all fluids", "Increased folinic acid rescue, IV hydration with urine alkalinisation and close monitoring of methotrexate levels"]'::jsonb, 3, '✔ Increased folinic acid rescue, IV hydration with urine alkalinisation and close monitoring of methotrexate levels: Glucarpidase may be used in severe toxicity.

Why the other options are wrong:
✘ Giving NSAIDs for pain: They reduce methotrexate excretion.
✘ Restricting all fluids: Worsens kidney injury.
✘ Giving co-trimoxazole: Increases toxicity.'),
('Oncology · Palliative & End-of-Life Care', 'The Liverpool Care Pathway was replaced in many countries by individualised end-of-life care because', '["Patients should not receive comfort care", "Care must be personalised, reviewed regularly and discussed with the patient and family", "All dying patients need ICU", "Families should not be involved"]'::jsonb, 1, '✔ Care must be personalised, reviewed regularly and discussed with the patient and family: Fixed pathways were sometimes applied without good communication.

Why the other options are wrong:
✘ Patients should not receive comfort care: Comfort care continues.
✘ All dying patients need ICU: Not appropriate.
✘ Families should not be involved: Families should be involved.'),
('Oncology · Palliative & End-of-Life Care', 'Anticipatory ("just in case") medicines prescribed for the last days of life usually cover', '["Pain, agitation, respiratory secretions, nausea and breathlessness", "Only vitamins", "Only chemotherapy", "Only antibiotics"]'::jsonb, 0, '✔ Pain, agitation, respiratory secretions, nausea and breathlessness: Prescribing them in advance avoids delays at home or at night.

Why the other options are wrong:
✘ Only antibiotics: Not the focus.
✘ Only vitamins: Not the focus.
✘ Only chemotherapy: Not the focus.'),
('Oncology · Palliative & End-of-Life Care', 'A patient on regular morphine becomes drowsy and develops jerking movements, and kidney function has worsened. The likely problem is', '["Morphine toxicity from accumulation of metabolites in kidney failure", "Under-dosing of morphine", "Morphine allergy", "Normal dying process"]'::jsonb, 0, '✔ Morphine toxicity from accumulation of metabolites in kidney failure: Reduce the dose or switch to an opioid less dependent on the kidneys, as advised.

Why the other options are wrong:
✘ Normal dying process: Needs review first.
✘ Morphine allergy: Not typical.
✘ Under-dosing of morphine: The opposite.'),
('Oncology · Palliative & End-of-Life Care', 'The best position for a breathless palliative patient is usually', '["Flat on the back", "Prone without support", "Sitting upright, leaning forward and supported, with a fan blowing towards the face", "Head down"]'::jsonb, 2, '✔ Sitting upright, leaning forward and supported, with a fan blowing towards the face: This improves breathing mechanics and the sensation of breathlessness.

Why the other options are wrong:
✘ Flat on the back: Worsens breathlessness.
✘ Head down: Worsens breathlessness.
✘ Prone without support: Not comfortable.'),
('Oncology · Palliative & End-of-Life Care', 'Mouth care in a dying patient who cannot swallow includes', '["Moistening the mouth with water swabs or sprays every 1–2 hours and applying lip balm", "Alcohol mouthwash hourly", "Leaving the mouth dry", "Forcing large drinks"]'::jsonb, 0, '✔ Moistening the mouth with water swabs or sprays every 1–2 hours and applying lip balm: Thirst is relieved better by mouth care than by IV fluids.

Why the other options are wrong:
✘ Forcing large drinks: Risk of choking.
✘ Leaving the mouth dry: Uncomfortable.
✘ Alcohol mouthwash hourly: Dries and stings.'),
('Oncology · Palliative & End-of-Life Care', 'Hiccups in advanced cancer that do not settle may be treated with', '["Treating the cause and drugs such as metoclopramide, baclofen or chlorpromazine as prescribed", "Antibiotics", "Morphine only", "Frightening the patient"]'::jsonb, 0, '✔ Treating the cause and drugs such as metoclopramide, baclofen or chlorpromazine as prescribed: Persistent hiccups are exhausting.

Why the other options are wrong:
✘ Frightening the patient: Not appropriate.
✘ Morphine only: Not first-line for hiccups.
✘ Antibiotics: Not indicated.'),
('Oncology · Palliative & End-of-Life Care', 'The WHO describes palliative care as applicable', '["Only in hospitals", "Early in the course of illness, together with treatments intended to prolong life", "Only for elderly patients", "Only after all treatment has stopped"]'::jsonb, 1, '✔ Early in the course of illness, together with treatments intended to prolong life: It is not only for the last days.

Why the other options are wrong:
✘ Only after all treatment has stopped: Not the WHO view.
✘ Only for elderly patients: For all ages, including children.
✘ Only in hospitals: Also at home and in the community.'),
('Oncology · Palliative & End-of-Life Care', 'Ascites in advanced ovarian cancer causing tight, painful abdomen and breathlessness is relieved by', '["Laxatives", "Bed rest flat", "Abdominal paracentesis, monitoring BP and pulse during drainage", "Fluid restriction alone"]'::jsonb, 2, '✔ Abdominal paracentesis, monitoring BP and pulse during drainage: Ascites often re-accumulates; an indwelling drain may be used.

Why the other options are wrong:
✘ Fluid restriction alone: Not effective for malignant ascites.
✘ Laxatives: Not the treatment.
✘ Bed rest flat: Worsens breathlessness.'),
('Oncology · Prevention, Screening & Diagnosis', 'An excision biopsy differs from an incision biopsy because it', '["Removes only part of the lump", "Is done only on blood", "Uses only a needle for cells", "Removes the whole lump for examination"]'::jsonb, 3, '✔ Removes the whole lump for examination: An incision biopsy removes only part.

Why the other options are wrong:
✘ Removes only part of the lump: That is incision.
✘ Uses only a needle for cells: That is FNAC.
✘ Is done only on blood: Not correct.'),
('Oncology · Prevention, Screening & Diagnosis', 'Before a bone marrow aspiration, the nurse should', '["Stop all analgesia", "Explain the procedure, obtain consent, check platelets and clotting, and position the patient on the side", "Shave the whole back", "Give a heavy meal immediately before"]'::jsonb, 1, '✔ Explain the procedure, obtain consent, check platelets and clotting, and position the patient on the side: Apply pressure after the procedure and watch for bleeding.

Why the other options are wrong:
✘ Give a heavy meal immediately before: Not relevant.
✘ Stop all analgesia: Pain relief is helpful.
✘ Shave the whole back: Not needed.'),
('Oncology · Prevention, Screening & Diagnosis', 'The best time to give a woman information about breast awareness is', '["Only to women over 80", "Only after she finds a lump", "At every routine contact (clinic, antenatal, family planning)", "Never, because it causes fear"]'::jsonb, 2, '✔ At every routine contact (clinic, antenatal, family planning): Repeated messages improve early presentation.

Why the other options are wrong:
✘ Only after she finds a lump: Misses prevention.
✘ Never, because it causes fear: Education reduces fear.
✘ Only to women over 80: Women of all ages benefit.'),
('Oncology · Prevention, Screening & Diagnosis', 'Chest X-ray, ultrasound and CT scan after a cancer diagnosis are mainly used for', '["Staging — finding out how far the cancer has spread", "Confirming the cell type", "Measuring blood counts", "Treating the cancer"]'::jsonb, 0, '✔ Staging — finding out how far the cancer has spread: Staging guides treatment.

Why the other options are wrong:
✘ Confirming the cell type: That needs biopsy.
✘ Treating the cancer: They are diagnostic.
✘ Measuring blood counts: Not their role.'),
('Oncology · Prevention, Screening & Diagnosis', 'PSA testing in a man without symptoms should be offered', '["After counselling about the benefits and harms (false positives, overdiagnosis)", "Only to women", "Without discussion to every man daily", "Never"]'::jsonb, 0, '✔ After counselling about the benefits and harms (false positives, overdiagnosis): Shared decision-making is recommended.

Why the other options are wrong:
✘ Without discussion to every man daily: Not appropriate.
✘ Only to women: PSA is for men.
✘ Never: It can be offered with counselling.'),
('Oncology · Prevention, Screening & Diagnosis', 'A Pap smear (cervical cytology) detects', '["Abnormal cervical cells (dyskaryosis) before cancer develops", "HIV infection", "Breast cancer", "Ovarian cancer reliably"]'::jsonb, 0, '✔ Abnormal cervical cells (dyskaryosis) before cancer develops: Abnormal results lead to colposcopy.

Why the other options are wrong:
✘ HIV infection: Not detected by cytology.
✘ Ovarian cancer reliably: Not reliable for ovary.
✘ Breast cancer: Different organ.'),
('Oncology · Common Cancers', 'A patient after thyroidectomy for thyroid cancer complains of tingling around the lips and fingers. The nurse suspects', '["Normal recovery", "Low calcium from damage to the parathyroid glands", "High potassium", "Allergy to the dressing"]'::jsonb, 1, '✔ Low calcium from damage to the parathyroid glands: Check calcium and look for Chvostek''s and Trousseau''s signs; give calcium as prescribed.

Why the other options are wrong:
✘ Normal recovery: Must be checked.
✘ Allergy to the dressing: Not typical.
✘ High potassium: Not typical.'),
('Oncology · Common Cancers', 'Hoarseness after thyroidectomy may indicate', '["Damage to the recurrent laryngeal nerve", "Hypercalcaemia", "Anaemia", "Normal after all surgery and needing no review"]'::jsonb, 0, '✔ Damage to the recurrent laryngeal nerve: Report and assess; bilateral damage can obstruct the airway.

Why the other options are wrong:
✘ Normal after all surgery and needing no review: Should be assessed.
✘ Hypercalcaemia: Not typical.
✘ Anaemia: Not related.'),
('Oncology · Common Cancers', 'A brain tumour patient develops headache, vomiting and falling consciousness. The nurse should', '["Leave the patient to sleep", "Lay the patient flat with legs raised", "Give large IV fluid boluses", "Recognise raised intracranial pressure, nurse head up 30°, monitor GCS and pupils, and inform the doctor urgently"]'::jsonb, 3, '✔ Recognise raised intracranial pressure, nurse head up 30°, monitor GCS and pupils, and inform the doctor urgently: Dexamethasone reduces tumour swelling.

Why the other options are wrong:
✘ Lay the patient flat with legs raised: Raises ICP.
✘ Give large IV fluid boluses: May worsen cerebral oedema.
✘ Leave the patient to sleep: Deterioration may be missed.'),
('Oncology · Common Cancers', 'Dexamethasone is given to patients with brain metastases to', '["Cure the cancer", "Raise platelets", "Prevent hair loss", "Reduce swelling (oedema) around the tumour and relieve headache"]'::jsonb, 3, '✔ Reduce swelling (oedema) around the tumour and relieve headache: Taper gradually and monitor glucose.

Why the other options are wrong:
✘ Cure the cancer: It treats swelling, not the cancer.
✘ Prevent hair loss: Not its role.
✘ Raise platelets: Not its role.'),
('Oncology · Common Cancers', 'Osteosarcoma treatment usually includes', '["Antibiotics only", "Observation only", "Chemotherapy before and after limb-sparing surgery or amputation", "Hormone therapy only"]'::jsonb, 2, '✔ Chemotherapy before and after limb-sparing surgery or amputation: Prepare for body image change, prostheses and rehabilitation.

Why the other options are wrong:
✘ Antibiotics only: Not a cancer treatment.
✘ Hormone therapy only: Not effective.
✘ Observation only: It is aggressive.'),
('Oncology · Common Cancers', 'After an above-knee amputation for sarcoma, the patient feels pain in the missing leg. This is', '["Malingering", "Imagination to be ignored", "Phantom limb pain", "Wound infection only"]'::jsonb, 2, '✔ Phantom limb pain: It is real pain; gabapentin, amitriptyline and mirror therapy may help.

Why the other options are wrong:
✘ Imagination to be ignored: It is real.
✘ Wound infection only: Different signs.
✘ Malingering: Not appropriate.'),
('Oncology · Common Cancers', 'Gastric cancer is linked with which infection?', '["Schistosomiasis", "Helicobacter pylori", "HPV", "Hepatitis B"]'::jsonb, 1, '✔ Helicobacter pylori: Eradication therapy reduces risk; smoked and salted foods also increase risk.

Why the other options are wrong:
✘ Hepatitis B: Liver cancer.
✘ HPV: Cervical cancer.
✘ Schistosomiasis: Bladder cancer.'),
('Oncology · Common Cancers', 'Bone metastases from which cancer often appear dense (sclerotic) on X-ray?', '["Thyroid cancer", "Kidney cancer", "Prostate cancer", "Myeloma"]'::jsonb, 2, '✔ Prostate cancer: Most other cancers cause lytic (destructive) bone lesions.

Why the other options are wrong:
✘ Myeloma: Causes lytic lesions.
✘ Kidney cancer: Usually lytic.
✘ Thyroid cancer: Usually lytic.'),
('Oncology · Common Cancers', 'A woman of 30 has a smooth, mobile, painless breast lump that moves easily ("breast mouse"). The most likely diagnosis is', '["Breast abscess", "Fibroadenoma (benign)", "Inflammatory breast cancer", "Paget''s disease of the nipple"]'::jsonb, 1, '✔ Fibroadenoma (benign): It still needs triple assessment to exclude cancer.

Why the other options are wrong:
✘ Inflammatory breast cancer: Presents with red, swollen breast.
✘ Breast abscess: Painful and hot.
✘ Paget''s disease of the nipple: Eczema-like nipple change.'),
('Oncology · Common Cancers', 'Red, swollen, warm breast with peau d''orange in a woman who is not breastfeeding and does not respond to antibiotics suggests', '["Fibroadenoma", "Inflammatory breast cancer", "Normal lactation", "Simple bruise"]'::jsonb, 1, '✔ Inflammatory breast cancer: It is aggressive and needs urgent biopsy and treatment.

Why the other options are wrong:
✘ Normal lactation: She is not breastfeeding.
✘ Simple bruise: Not this picture.
✘ Fibroadenoma: Benign, smooth lump.'),
('Oncology · Common Cancers', 'Eczema-like change of the nipple that does not heal may be', '["Paget''s disease of the nipple, associated with underlying breast cancer", "Normal skin dryness", "Mastitis only", "Fibroadenoma"]'::jsonb, 0, '✔ Paget''s disease of the nipple, associated with underlying breast cancer: Biopsy is needed.

Why the other options are wrong:
✘ Normal skin dryness: Must be investigated if persistent.
✘ Fibroadenoma: A lump, not nipple change.
✘ Mastitis only: Different picture.'),
('Oncology · Vascular Access & Nutrition', 'Total parenteral nutrition through a central line requires', '["A dedicated lumen, strict asepsis, daily blood glucose and electrolyte monitoring and regular weight", "No monitoring", "Sharing the lumen with all other drugs", "Giving it through a peripheral cannula in all cases"]'::jsonb, 0, '✔ A dedicated lumen, strict asepsis, daily blood glucose and electrolyte monitoring and regular weight: Line infection and hyperglycaemia are common risks.

Why the other options are wrong:
✘ Sharing the lumen with all other drugs: Increases infection and incompatibility.
✘ No monitoring: Monitoring is essential.
✘ Giving it through a peripheral cannula in all cases: Usually needs central access.'),
('Oncology · Vascular Access & Nutrition', 'Refeeding syndrome in a severely malnourished cancer patient starting feeds causes', '["Weight loss", "Low phosphate, potassium and magnesium with fluid shifts that can cause heart failure", "High sugar only", "Hair growth"]'::jsonb, 1, '✔ Low phosphate, potassium and magnesium with fluid shifts that can cause heart failure: Start feeds slowly with thiamine and monitor electrolytes.

Why the other options are wrong:
✘ High sugar only: Not the main danger.
✘ Weight loss: The opposite.
✘ Hair growth: Not related.'),
('Oncology · Vascular Access & Nutrition', 'Mid-upper arm circumference (MUAC) is useful in oncology patients with ascites or oedema because', '["It measures BP", "Weight can be falsely high from fluid, while MUAC reflects muscle and fat stores", "It measures tumour size", "It replaces blood tests completely"]'::jsonb, 1, '✔ Weight can be falsely high from fluid, while MUAC reflects muscle and fat stores: It is quick and cheap.

Why the other options are wrong:
✘ It measures tumour size: Not its purpose.
✘ It replaces blood tests completely: It does not.
✘ It measures BP: Not its purpose.'),
('Oncology · Vascular Access & Nutrition', 'Before starting a feed through a nasogastric tube, the nurse confirms the position by', '["Listening for air with a stethoscope only", "Asking the patient to cough only", "Looking at the tube colour", "Checking aspirate pH (≤ 5.5) or by X-ray, and checking the external length mark"]'::jsonb, 3, '✔ Checking aspirate pH (≤ 5.5) or by X-ray, and checking the external length mark: Never rely on the "whoosh" test.

Why the other options are wrong:
✘ Listening for air with a stethoscope only: Unreliable.
✘ Asking the patient to cough only: Unreliable.
✘ Looking at the tube colour: Unreliable.'),
('Oncology · Chemotherapy & Safe Handling', 'Which regimen is commonly used for Hodgkin lymphoma?', '["ABVD (doxorubicin, bleomycin, vinblastine, dacarbazine)", "CHOP", "FOLFOX", "BEP"]'::jsonb, 0, '✔ ABVD (doxorubicin, bleomycin, vinblastine, dacarbazine): Monitor lung function (bleomycin) and heart (doxorubicin).

Why the other options are wrong:
✘ CHOP: Used for non-Hodgkin lymphoma.
✘ BEP: Used for testicular cancer.
✘ FOLFOX: Used for colorectal cancer.'),
('Oncology · Chemotherapy & Safe Handling', 'CHOP chemotherapy for non-Hodgkin lymphoma contains', '["Methotrexate only", "Cyclophosphamide, doxorubicin (hydroxydaunorubicin), vincristine (Oncovin) and prednisolone", "Cisplatin, etoposide and bleomycin", "Tamoxifen and letrozole"]'::jsonb, 1, '✔ Cyclophosphamide, doxorubicin (hydroxydaunorubicin), vincristine (Oncovin) and prednisolone: Rituximab is often added (R-CHOP) for CD20-positive lymphoma.

Why the other options are wrong:
✘ Cisplatin, etoposide and bleomycin: That is BEP.
✘ Methotrexate only: Not CHOP.
✘ Tamoxifen and letrozole: Hormonal agents.'),
('Oncology · Chemotherapy & Safe Handling', 'FOLFOX, used in colorectal cancer, contains', '["Vincristine and prednisolone only", "Doxorubicin and cyclophosphamide", "Folinic acid, 5-fluorouracil and oxaliplatin", "Trastuzumab alone"]'::jsonb, 2, '✔ Folinic acid, 5-fluorouracil and oxaliplatin: 5-FU is often given as a 46-hour infusion through a portable pump.

Why the other options are wrong:
✘ Doxorubicin and cyclophosphamide: That is AC.
✘ Vincristine and prednisolone only: Not FOLFOX.
✘ Trastuzumab alone: Not FOLFOX.'),
('Oncology · Chemotherapy & Safe Handling', 'A patient is going home with a portable elastomeric pump (5-FU "baby bottle"). Teaching should include', '["Squeeze it to make it run faster", "Disconnect it at home whenever convenient", "Put it in the fridge overnight", "Keep it close to body temperature, do not let the line kink, check the balloon is shrinking, and know the spill and emergency contact procedures"]'::jsonb, 3, '✔ Keep it close to body temperature, do not let the line kink, check the balloon is shrinking, and know the spill and emergency contact procedures: The pump is disconnected at the unit when empty.

Why the other options are wrong:
✘ Put it in the fridge overnight: Changes the flow rate.
✘ Squeeze it to make it run faster: Unsafe.
✘ Disconnect it at home whenever convenient: Must be disconnected safely by trained staff unless taught.'),
('Oncology · Chemotherapy & Safe Handling', 'An irritant (rather than a vesicant) chemotherapy drug, if it leaks, causes', '["Severe blistering and necrosis always", "Hair loss at the site only", "No effect at all", "Pain, inflammation and phlebitis but not usually tissue necrosis"]'::jsonb, 3, '✔ Pain, inflammation and phlebitis but not usually tissue necrosis: Examples include oxaliplatin and etoposide (at standard concentrations).

Why the other options are wrong:
✘ Severe blistering and necrosis always: That describes vesicants.
✘ No effect at all: Irritants do cause effects.
✘ Hair loss at the site only: Not correct.'),
('Oncology · Chemotherapy & Safe Handling', 'Intrathecal chemotherapy must be given', '["By any nurse without training", "Mixed with vincristine", "Only by trained, authorised staff, at a separate time and place from IV vinca alkaloids, with strict checks", "At the same time as all IV drugs for convenience"]'::jsonb, 2, '✔ Only by trained, authorised staff, at a separate time and place from IV vinca alkaloids, with strict checks: This prevents the fatal error of giving vincristine intrathecally.

Why the other options are wrong:
✘ At the same time as all IV drugs for convenience: Increases risk of error.
✘ By any nurse without training: Unsafe.
✘ Mixed with vincristine: Fatal.'),
('Oncology · Chemotherapy & Safe Handling', 'Asparaginase, used in childhood ALL, can cause', '["Red urine", "Hearing loss", "Allergic reactions, pancreatitis, clotting problems and high blood sugar", "Hair growth"]'::jsonb, 2, '✔ Allergic reactions, pancreatitis, clotting problems and high blood sugar: Observe closely after each dose.

Why the other options are wrong:
✘ Hair growth: Not typical.
✘ Red urine: That is doxorubicin.
✘ Hearing loss: That is cisplatin.'),
('Oncology · Chemotherapy & Safe Handling', 'Bleomycin can cause a sudden high fever and rigors soon after the first doses because of', '["An idiosyncratic febrile reaction, so a small test dose may be given first in lymphoma", "Extravasation", "Neutropenic sepsis at once", "Malaria"]'::jsonb, 0, '✔ An idiosyncratic febrile reaction, so a small test dose may be given first in lymphoma: Also watch for lung toxicity.

Why the other options are wrong:
✘ Malaria: Not the cause.
✘ Neutropenic sepsis at once: Too early for neutropenia.
✘ Extravasation: Not the cause.'),
('Oncology · Chemotherapy & Safe Handling', 'Gemcitabine is commonly used for', '["Retinoblastoma only", "Nausea", "Pancreatic, lung and bladder cancers", "Hypercalcaemia"]'::jsonb, 2, '✔ Pancreatic, lung and bladder cancers: Side effects include myelosuppression, flu-like symptoms and rash.

Why the other options are wrong:
✘ Retinoblastoma only: Not its main use.
✘ Hypercalcaemia: Not a chemotherapy indication.
✘ Nausea: Not an antiemetic.'),
('Oncology · Chemotherapy & Safe Handling', 'Hydroxyurea (hydroxycarbamide) taken orally is used to', '["Prevent vomiting", "Treat bacterial infections", "Lower very high white cell counts in some leukaemias and treat sickle cell disease", "Raise the platelet count"]'::jsonb, 2, '✔ Lower very high white cell counts in some leukaemias and treat sickle cell disease: Monitor blood counts regularly.

Why the other options are wrong:
✘ Treat bacterial infections: Not an antibiotic.
✘ Prevent vomiting: Not an antiemetic.
✘ Raise the platelet count: It lowers counts.'),
('Oncology · Side Effects & Symptom Management', 'Pain, tingling and numbness in a "glove and stocking" distribution after chemotherapy is', '["Cystitis", "Alopecia", "Peripheral neuropathy", "Mucositis"]'::jsonb, 2, '✔ Peripheral neuropathy: Assess function (buttons, writing, walking); doses may need reduction.

Why the other options are wrong:
✘ Mucositis: Mouth problem.
✘ Alopecia: Hair loss.
✘ Cystitis: Bladder problem.'),
('Oncology · Side Effects & Symptom Management', 'Chemotherapy-induced cognitive changes ("chemo brain") are best managed by', '["Stopping all activity", "Giving sedatives", "Telling the patient it is imaginary", "Using lists, routines, calendars, adequate rest and gentle exercise, and reassuring that it often improves"]'::jsonb, 3, '✔ Using lists, routines, calendars, adequate rest and gentle exercise, and reassuring that it often improves: Exclude other causes such as anaemia, depression or brain metastases.

Why the other options are wrong:
✘ Telling the patient it is imaginary: Dismissive.
✘ Stopping all activity: Not helpful.
✘ Giving sedatives: May worsen it.'),
('Oncology · Side Effects & Symptom Management', 'Early menopause after chemotherapy causes', '["Hair growth on the scalp", "Hot flushes, vaginal dryness, mood changes and bone loss", "Increased fertility", "Heavier periods"]'::jsonb, 1, '✔ Hot flushes, vaginal dryness, mood changes and bone loss: Offer advice, lubricants, bone health measures and fertility counselling.

Why the other options are wrong:
✘ Increased fertility: The opposite.
✘ Heavier periods: Periods stop.
✘ Hair growth on the scalp: Not related.'),
('Oncology · Side Effects & Symptom Management', 'Nail changes during chemotherapy (taxanes) are reduced by', '["Biting nails", "Applying nail glue to the cuticles", "Keeping nails short and clean, wearing gloves for chores and frozen gloves during infusion where available", "Ignoring them"]'::jsonb, 2, '✔ Keeping nails short and clean, wearing gloves for chores and frozen gloves during infusion where available: Report painful or infected nail beds.

Why the other options are wrong:
✘ Biting nails: Increases infection.
✘ Applying nail glue to the cuticles: Not advised.
✘ Ignoring them: They can become infected.'),
('Oncology · Side Effects & Symptom Management', 'Photosensitivity is a side effect of some chemotherapy (e.g. 5-FU). Advice includes', '["Using tanning lamps", "Avoid strong sun, wear protective clothing and hats, and use sunscreen", "Sunbathing to improve skin", "No advice is needed"]'::jsonb, 1, '✔ Avoid strong sun, wear protective clothing and hats, and use sunscreen: Skin can burn easily.

Why the other options are wrong:
✘ Sunbathing to improve skin: Causes burns.
✘ Using tanning lamps: Causes burns.
✘ No advice is needed: Burns can occur.'),
('Oncology · Side Effects & Symptom Management', 'Radiation recall is', '["Inflammation of skin previously treated with radiotherapy, triggered later by some chemotherapy drugs", "A radiation leak", "Remembering radiotherapy appointments", "Return of the tumour"]'::jsonb, 0, '✔ Inflammation of skin previously treated with radiotherapy, triggered later by some chemotherapy drugs: It appears as redness in the old radiation field; report it.

Why the other options are wrong:
✘ Remembering radiotherapy appointments: Not the meaning.
✘ Return of the tumour: Not the meaning.
✘ A radiation leak: Not the meaning.'),
('Oncology · Side Effects & Symptom Management', 'A patient is drowsy, constipated and confused on opioids. To prevent constipation from the start, the best combination is', '["No laxative until 7 days without stool", "A stimulant laxative (e.g. senna or bisacodyl) plus a softener (e.g. docusate or lactulose)", "Loperamide", "A bulk-forming laxative only"]'::jsonb, 1, '✔ A stimulant laxative (e.g. senna or bisacodyl) plus a softener (e.g. docusate or lactulose): Bulk-forming laxatives alone are unsuitable for opioid constipation.

Why the other options are wrong:
✘ A bulk-forming laxative only: Can worsen it in immobile patients.
✘ Loperamide: Causes constipation.
✘ No laxative until 7 days without stool: Too late.'),
('Oncology · Side Effects & Symptom Management', 'Anorexia in a patient with advanced cancer may be improved by', '["Large meals three times daily", "Forcing food", "Withholding all food", "Small attractive meals, treating nausea and mouth problems, and short courses of corticosteroids or progestogens as prescribed"]'::jsonb, 3, '✔ Small attractive meals, treating nausea and mouth problems, and short courses of corticosteroids or progestogens as prescribed: Accept reduced intake near the end of life.

Why the other options are wrong:
✘ Large meals three times daily: Often overwhelming.
✘ Forcing food: Causes distress.
✘ Withholding all food: Not appropriate.'),
('Oncology · Radiotherapy, Surgery & Other Treatments', 'Hyperfractionation in radiotherapy means', '["Stopping treatment early", "Giving smaller doses more than once a day", "Giving one huge dose only", "Giving radiation by mouth"]'::jsonb, 1, '✔ Giving smaller doses more than once a day: It aims to improve tumour control while protecting late-responding tissues.

Why the other options are wrong:
✘ Giving one huge dose only: That is single-fraction.
✘ Stopping treatment early: Not the meaning.
✘ Giving radiation by mouth: Not correct.'),
('Oncology · Radiotherapy, Surgery & Other Treatments', 'A single fraction of 8 Gy is commonly used for', '["Pain from bone metastases", "Curing breast cancer", "Treating infection", "Screening for cancer"]'::jsonb, 0, '✔ Pain from bone metastases: It relieves pain in most patients with only one visit.

Why the other options are wrong:
✘ Curing breast cancer: Curative treatment uses many fractions.
✘ Screening for cancer: Not a screening tool.
✘ Treating infection: Not an infection treatment.'),
('Oncology · Radiotherapy, Surgery & Other Treatments', 'Before head and neck radiotherapy, patients should have', '["A dental assessment and treatment of decayed teeth", "All teeth removed in every case", "A hearing aid fitted", "No mouth care"]'::jsonb, 0, '✔ A dental assessment and treatment of decayed teeth: Radiotherapy damages saliva glands and bone (osteoradionecrosis after extractions).

Why the other options are wrong:
✘ All teeth removed in every case: Only diseased teeth.
✘ No mouth care: Mouth care is essential.
✘ A hearing aid fitted: Not routine.'),
('Oncology · Radiotherapy, Surgery & Other Treatments', 'A patient having pelvic radiotherapy reports burning on passing urine and frequency. The nurse should', '["Ignore it as normal", "Stop radiotherapy without informing anyone", "Encourage fluids, test urine to exclude infection, and report for treatment of radiation cystitis or UTI", "Restrict fluids"]'::jsonb, 2, '✔ Encourage fluids, test urine to exclude infection, and report for treatment of radiation cystitis or UTI: Avoid caffeine and alcohol.

Why the other options are wrong:
✘ Restrict fluids: Worsens symptoms.
✘ Ignore it as normal: Needs assessment.
✘ Stop radiotherapy without informing anyone: The team decides.'),
('Oncology · Radiotherapy, Surgery & Other Treatments', 'Cryotherapy as a cancer-related treatment means', '["Destroying abnormal tissue by freezing (e.g. cervical pre-cancer)", "Cooling the patient for fever only", "Radiotherapy with ice", "Chemotherapy in cold bags"]'::jsonb, 0, '✔ Destroying abnormal tissue by freezing (e.g. cervical pre-cancer): It is used in screen-and-treat programmes.

Why the other options are wrong:
✘ Cooling the patient for fever only: Not the meaning here.
✘ Radiotherapy with ice: Not correct.
✘ Chemotherapy in cold bags: Not correct.'),
('Oncology · Radiotherapy, Surgery & Other Treatments', 'Debulking surgery in ovarian cancer aims to', '["Insert a central line", "Remove only a small biopsy", "Remove as much tumour as possible so chemotherapy works better", "Prevent cancer in healthy women"]'::jsonb, 2, '✔ Remove as much tumour as possible so chemotherapy works better: Outcome is better when no visible tumour remains.

Why the other options are wrong:
✘ Remove only a small biopsy: That is a biopsy.
✘ Prevent cancer in healthy women: That is prophylactic surgery.
✘ Insert a central line: Not its purpose.'),
('Oncology · Common Cancers', 'Nasopharyngeal carcinoma is especially linked with', '["HPV 16 only", "Asbestos", "Epstein–Barr virus and salted fish", "Hepatitis B"]'::jsonb, 2, '✔ Epstein–Barr virus and salted fish: It may present with neck lumps, nosebleeds and blocked ear.

Why the other options are wrong:
✘ HPV 16 only: More linked to oropharynx and cervix.
✘ Hepatitis B: Liver cancer.
✘ Asbestos: Mesothelioma.'),
('Oncology · Common Cancers', 'Mesothelioma affects', '["The skin", "The pleura (lining of the lungs) and is linked with asbestos exposure", "The bladder", "The cervix"]'::jsonb, 1, '✔ The pleura (lining of the lungs) and is linked with asbestos exposure: It often presents with breathlessness from pleural effusion and chest pain.

Why the other options are wrong:
✘ The bladder: Not correct.
✘ The skin: Not correct.
✘ The cervix: Not correct.'),
('Oncology · Common Cancers', 'Penile cancer risk is reduced by', '["Sun exposure", "Avoiding vegetables", "Prolonged antibiotic use", "Circumcision, good hygiene, HPV vaccination and not smoking"]'::jsonb, 3, '✔ Circumcision, good hygiene, HPV vaccination and not smoking: It is rare where circumcision is common.

Why the other options are wrong:
✘ Prolonged antibiotic use: Not protective.
✘ Avoiding vegetables: Not related.
✘ Sun exposure: Not related.'),
('Oncology · Common Cancers', 'The commonest presenting symptom of kidney cancer in adults is', '["Hair loss", "Haematuria", "Earache", "Leg ulcer"]'::jsonb, 1, '✔ Haematuria: The classic triad (haematuria, loin pain, mass) appears late.

Why the other options are wrong:
✘ Hair loss: Not related.
✘ Earache: Not related.
✘ Leg ulcer: Not related.'),
('Oncology · Common Cancers', 'A man with prostate cancer on goserelin injections should be warned about a possible "flare" when starting because', '["It causes an allergic rash in all men", "Goserelin cures immediately", "Testosterone rises briefly at first, which may worsen bone pain or urinary symptoms", "It makes him radioactive"]'::jsonb, 2, '✔ Testosterone rises briefly at first, which may worsen bone pain or urinary symptoms: An anti-androgen is often given for the first weeks.

Why the other options are wrong:
✘ Goserelin cures immediately: Not correct.
✘ It causes an allergic rash in all men: Not typical.
✘ It makes him radioactive: Not correct.'),
('Oncology · Common Cancers', 'Liver metastases most commonly come from', '["Colorectal cancer (via the portal vein), as well as breast, lung, stomach and pancreas", "Skin warts", "Basal cell carcinoma", "Retinoblastoma only"]'::jsonb, 0, '✔ Colorectal cancer (via the portal vein), as well as breast, lung, stomach and pancreas: They may cause jaundice, pain and raised liver enzymes.

Why the other options are wrong:
✘ Retinoblastoma only: Rare.
✘ Basal cell carcinoma: Rarely spreads.
✘ Skin warts: Not cancer.'),
('Oncology · Common Cancers', 'Hepatoblastoma is a liver cancer of', '["Young children (under 3 years)", "Teenagers with acne", "Elderly adults only", "Pregnant women only"]'::jsonb, 0, '✔ Young children (under 3 years): It presents with a large abdominal mass and raised AFP.

Why the other options are wrong:
✘ Elderly adults only: Hepatocellular carcinoma is commoner in adults.
✘ Pregnant women only: Not correct.
✘ Teenagers with acne: Not correct.'),
('Oncology · Cancer Biology & Epidemiology', 'Metaplasia means', '["Spread of cancer to bone", "Increase in cell size", "Death of cells", "Change of one mature cell type into another (e.g. columnar to squamous in Barrett''s oesophagus)"]'::jsonb, 3, '✔ Change of one mature cell type into another (e.g. columnar to squamous in Barrett''s oesophagus): It can precede dysplasia and cancer.

Why the other options are wrong:
✘ Spread of cancer to bone: That is metastasis.
✘ Death of cells: That is necrosis or apoptosis.
✘ Increase in cell size: That is hypertrophy.'),
('Oncology · Cancer Biology & Epidemiology', 'Hyperplasia means', '["An increase in the number of cells in a tissue", "Increase in cell size only", "Abnormal cell appearance", "Programmed cell death"]'::jsonb, 0, '✔ An increase in the number of cells in a tissue: It can be normal (pregnancy) or abnormal (endometrial hyperplasia, which can precede cancer).

Why the other options are wrong:
✘ Increase in cell size only: That is hypertrophy.
✘ Abnormal cell appearance: That is dysplasia.
✘ Programmed cell death: That is apoptosis.'),
('Oncology · Cancer Biology & Epidemiology', 'Anaplasia describes cancer cells that', '["Have died", "Have lost all differentiation and look primitive", "Are benign", "Look exactly like normal cells"]'::jsonb, 1, '✔ Have lost all differentiation and look primitive: Anaplastic tumours are usually high grade and aggressive.

Why the other options are wrong:
✘ Look exactly like normal cells: Well differentiated.
✘ Are benign: Not correct.
✘ Have died: Not correct.'),
('Oncology · Cancer Biology & Epidemiology', 'Paraneoplastic syndromes are', '["Infections in cancer patients", "Effects of substances (hormones, antibodies) produced by the tumour, at sites away from the tumour", "Direct spread to nearby organs", "Side effects of chemotherapy"]'::jsonb, 1, '✔ Effects of substances (hormones, antibodies) produced by the tumour, at sites away from the tumour: Examples: SIADH and Cushing syndrome in small-cell lung cancer, hypercalcaemia from PTH-related protein.

Why the other options are wrong:
✘ Direct spread to nearby organs: That is local invasion.
✘ Side effects of chemotherapy: Different.
✘ Infections in cancer patients: Different.'),
('Oncology · Cancer Biology & Epidemiology', 'The commonest route of spread for carcinomas is through', '["Lymphatics to regional lymph nodes", "The air", "Sweat", "Skin contact between people"]'::jsonb, 0, '✔ Lymphatics to regional lymph nodes: Sarcomas more often spread through the blood.

Why the other options are wrong:
✘ The air: Not a route.
✘ Skin contact between people: Cancer is not contagious.
✘ Sweat: Not a route.'),
('Oncology · Cancer Biology & Epidemiology', 'Transcoelomic spread of cancer means spread', '["Through lymph only", "Through the blood", "Through the skin", "Across body cavities such as the peritoneum (e.g. ovarian cancer seeding the abdomen)"]'::jsonb, 3, '✔ Across body cavities such as the peritoneum (e.g. ovarian cancer seeding the abdomen): It causes ascites and peritoneal deposits.

Why the other options are wrong:
✘ Through the blood: That is haematogenous.
✘ Through lymph only: That is lymphatic.
✘ Through the skin: Not correct.'),
('Oncology · Cancer Biology & Epidemiology', 'Krukenberg tumours of the ovary are', '["Metastases to the ovaries, usually from stomach cancer", "Breast tumours", "Benign ovarian cysts", "Primary ovarian cancers"]'::jsonb, 0, '✔ Metastases to the ovaries, usually from stomach cancer: They are often bilateral.

Why the other options are wrong:
✘ Benign ovarian cysts: Not correct.
✘ Primary ovarian cancers: They are secondary.
✘ Breast tumours: Not correct.'),
('Oncology · Palliative & End-of-Life Care', 'Hospice care is', '["Only for children", "A type of surgery", "Intensive curative treatment", "A philosophy and service of comfort-focused care for people with advanced illness and their families, at home or in a unit"]'::jsonb, 3, '✔ A philosophy and service of comfort-focused care for people with advanced illness and their families, at home or in a unit: It includes symptom control, psychosocial and spiritual support.

Why the other options are wrong:
✘ Intensive curative treatment: The opposite focus.
✘ A type of surgery: Not correct.
✘ Only for children: All ages.'),
('Oncology · Palliative & End-of-Life Care', 'Last offices (care after death) include', '["Respecting religious and cultural wishes, washing and positioning the body, removing devices as policy, labelling and supporting the family", "Leaving the body without care until the morning", "Ignoring the family''s cultural wishes", "Taking photographs for the ward"]'::jsonb, 0, '✔ Respecting religious and cultural wishes, washing and positioning the body, removing devices as policy, labelling and supporting the family: Confirm death and document according to policy.

Why the other options are wrong:
✘ Leaving the body without care until the morning: Not respectful.
✘ Ignoring the family''s cultural wishes: Not respectful.
✘ Taking photographs for the ward: Breach of dignity.'),
('Oncology · Palliative & End-of-Life Care', 'Children can be involved in palliative conversations about a dying parent by', '["Sending them away and saying nothing", "Telling them the parent is just sleeping", "Never mentioning the parent again", "Using honest, age-appropriate words and allowing them to ask questions and say goodbye"]'::jsonb, 3, '✔ Using honest, age-appropriate words and allowing them to ask questions and say goodbye: Avoiding the truth can increase fear and confusion.

Why the other options are wrong:
✘ Sending them away and saying nothing: Increases distress.
✘ Telling them the parent is just sleeping: Confusing and frightening.
✘ Never mentioning the parent again: Harmful.'),
('Oncology · Palliative & End-of-Life Care', 'Complicated grief is suspected when', '["A son feels sad on anniversaries", "A widow cries at the funeral", "The family prays together", "Intense grief persists beyond about 12 months and severely impairs daily life"]'::jsonb, 3, '✔ Intense grief persists beyond about 12 months and severely impairs daily life: Refer for specialist bereavement support.

Why the other options are wrong:
✘ A widow cries at the funeral: Normal grief.
✘ The family prays together: Normal.
✘ A son feels sad on anniversaries: Normal.'),
('Oncology · Palliative & End-of-Life Care', 'Opioid rotation means', '["Stopping opioids suddenly", "Doubling the dose daily", "Switching from one opioid to another (e.g. morphine to oxycodone or fentanyl) because of side effects or poor pain control", "Giving opioids in a circle around the ward"]'::jsonb, 2, '✔ Switching from one opioid to another (e.g. morphine to oxycodone or fentanyl) because of side effects or poor pain control: Use equianalgesic conversion and reduce the dose for incomplete cross-tolerance.

Why the other options are wrong:
✘ Giving opioids in a circle around the ward: Not correct.
✘ Stopping opioids suddenly: Causes withdrawal.
✘ Doubling the dose daily: Not correct.'),
('Oncology · Palliative & End-of-Life Care', 'Fentanyl patches are suitable for', '["Cutting in half to reduce the dose", "Opioid-naive patients with mild pain", "Acute severe pain needing rapid titration", "Stable pain in patients who cannot swallow, not for rapidly changing pain"]'::jsonb, 3, '✔ Stable pain in patients who cannot swallow, not for rapidly changing pain: The patch takes 12–24 hours to work; heat increases absorption.

Why the other options are wrong:
✘ Acute severe pain needing rapid titration: Too slow.
✘ Opioid-naive patients with mild pain: Too strong.
✘ Cutting in half to reduce the dose: Not allowed for many patches.'),
('Oncology · Prevention, Screening & Diagnosis', 'Bowel surveillance (sigmoidoscopy or colonoscopy) for children with familial adenomatous polyposis usually starts at', '["Around 10–12 years of age", "Only after symptoms", "Never", "70 years"]'::jsonb, 0, '✔ Around 10–12 years of age: Polyps begin early; regular surveillance and planned colectomy are needed.

Why the other options are wrong:
✘ 70 years: Far too late.
✘ Never: Needed.
✘ Only after symptoms: Too late.'),
('Oncology · Prevention, Screening & Diagnosis', 'Mammography is less sensitive in young women because', '["Their breast tissue is denser, hiding lumps", "Young women do not get breast cancer", "It is painful only in young women", "The machine does not work on young women"]'::jsonb, 0, '✔ Their breast tissue is denser, hiding lumps: Ultrasound is preferred under about 35–40 years.

Why the other options are wrong:
✘ Young women do not get breast cancer: They can.
✘ The machine does not work on young women: Not correct.
✘ It is painful only in young women: Not the reason.'),
('Oncology · Prevention, Screening & Diagnosis', 'The most effective strategy to eliminate cervical cancer (WHO 90-70-90 targets) is', '["Screening only once in life at 70", "Antibiotics for all women", "90% of women having hysterectomy", "90% of girls HPV-vaccinated by 15, 70% of women screened by 35 and 45, and 90% of those with disease treated"]'::jsonb, 3, '✔ 90% of girls HPV-vaccinated by 15, 70% of women screened by 35 and 45, and 90% of those with disease treated: Countries should reach these by 2030.

Why the other options are wrong:
✘ 90% of women having hysterectomy: Not the target.
✘ Screening only once in life at 70: Not the target.
✘ Antibiotics for all women: Not relevant.'),
('Oncology · Prevention, Screening & Diagnosis', 'Hepatitis B birth-dose vaccine should be given', '["At 5 years", "Only if the baby is sick", "Only to adults", "Within 24 hours of birth"]'::jsonb, 3, '✔ Within 24 hours of birth: It prevents mother-to-child transmission and later liver cancer.

Why the other options are wrong:
✘ At 5 years: Too late for birth-dose prevention.
✘ Only to adults: Infants are the priority.
✘ Only if the baby is sick: All newborns.');

insert into public.questions (id, topic, source, q, opts, ans_idx, exp, category, category_icon, is_active, is_legacy, programme)
select (select coalesce(max(id), 0) from public.questions) + row_number() over (order by d.n),
       d.category, 'Oncology Nursing Practice Bank 3 (Dec 2026)', d.q, d.opts, d.ans_idx, d.exp, d.category, '', true, false, 'onc'
  from pn_new d
 where not exists (
   select 1 from public.questions y
    where y.programme = 'onc' and y.q = d.q
 );

select count(*) as oncology_questions_batch_3
  from public.questions
 where programme = 'onc' and source = 'Oncology Nursing Practice Bank 3 (Dec 2026)';

commit;
