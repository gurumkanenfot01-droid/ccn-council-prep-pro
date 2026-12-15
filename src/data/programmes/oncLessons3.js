// Oncology Nursing — "Oncology Course Notes": the science and professional
// courses of the post-basic programme (cell cycle and pharmacology, genetics
// and immunology, radiation physics, calculations, infection prevention,
// nursing process, special groups, HIV, complementary medicine, management).

const L = (id, title, summary, minutes, blocks) => ({ id: "onc-" + id, title, summary, minutes, blocks });

export const ONC_CELL_CYCLE_LESSON = L("cell-cycle-pharmacology", "The cell cycle and how anticancer drugs work",
  "Phases of the cell cycle, cell-cycle-specific and non-specific drugs, drug classes and mechanisms, the log-kill concept, resistance and dose intensity.", 13, [
  { type: "h", text: "1 · The cell cycle" },
  { type: "table", head: ["Phase", "What happens"], rows: [
    ["G0", "Resting phase — cells not dividing (hard for chemotherapy to kill)"],
    ["G1", "Cell grows, makes proteins and RNA, prepares for DNA synthesis"],
    ["S", "DNA is copied (synthesis)"],
    ["G2", "Prepares for division; checks DNA"],
    ["M", "Mitosis — the cell divides into two"],
  ] },
  { type: "p", text: "Checkpoints (controlled by proteins such as **p53**) stop damaged cells from dividing. Cancer cells lose these brakes. Tumours with many cells actively cycling (high growth fraction) respond best to chemotherapy." },
  { type: "h", text: "2 · Cell-cycle-specific vs non-specific" },
  { type: "key", items: [
    ["Cell-cycle-specific", "Act in one phase — antimetabolites (S phase), vinca alkaloids and taxanes (M phase), bleomycin (G2). Often given by infusion or repeated doses"],
    ["Cell-cycle-non-specific", "Act in any phase, including resting cells — alkylating agents, platinum drugs, anthracyclines. Dose-dependent effect; often given as a bolus"],
  ] },
  { type: "h", text: "3 · Main drug classes" },
  { type: "table", head: ["Class", "How it works", "Examples"], rows: [
    ["Alkylating agents", "Add alkyl groups that cross-link DNA strands", "Cyclophosphamide, ifosfamide, chlorambucil, busulfan"],
    ["Platinum compounds", "Bind DNA forming cross-links", "Cisplatin, carboplatin, oxaliplatin"],
    ["Antimetabolites", "Imitate normal building blocks and block DNA synthesis", "Methotrexate (folate), 5-FU and capecitabine (pyrimidine), cytarabine, 6-mercaptopurine, gemcitabine"],
    ["Antitumour antibiotics", "Insert into DNA (intercalate) and form free radicals", "Doxorubicin, epirubicin, daunorubicin, bleomycin, actinomycin D"],
    ["Plant alkaloids — vincas", "Block microtubule formation (mitotic spindle)", "Vincristine, vinblastine, vinorelbine"],
    ["Plant alkaloids — taxanes", "Stabilise microtubules so cells cannot divide", "Paclitaxel, docetaxel"],
    ["Topoisomerase inhibitors", "Stop DNA unwinding enzymes", "Etoposide (topo II), irinotecan (topo I)"],
    ["Hormonal agents", "Block or reduce hormones that drive growth", "Tamoxifen, letrozole, goserelin, bicalutamide, prednisolone"],
    ["Targeted agents", "Block specific growth signals", "Imatinib, trastuzumab, rituximab, bevacizumab"],
  ] },
  { type: "h", text: "4 · Principles of chemotherapy" },
  { type: "list", items: [
    "**Log-kill hypothesis**: each dose kills a constant fraction (not number) of cells — so repeated cycles are needed",
    "**Combination therapy**: drugs with different mechanisms and non-overlapping toxicity",
    "**Dose intensity**: giving full doses on time improves cure in curable cancers — delays should be justified",
    "**Resistance**: tumour cells pump drugs out (multidrug resistance), repair DNA or mutate the target",
    "**Therapeutic index** is narrow: the effective dose is close to the toxic dose",
  ] },
  { type: "tip", text: "Memory aid: Vincas and taxanes both act on Microtubules in M phase — Vincristine Very neurotoxic; Taxanes cause Tingling too." },
]);

export const ONC_GENETICS_IMMUNO_LESSON = L("genetics-immunology", "Cancer genetics, immunology and targeted therapy",
  "Oncogenes and tumour suppressor genes, hereditary cancer syndromes, genetic counselling, the immune system and cancer, monoclonal antibodies and immunotherapy.", 12, [
  { type: "h", text: "1 · Genes and cancer" },
  { type: "list", items: [
    "Most cancers are **sporadic** (mutations acquired during life); about 5–10% are **hereditary**",
    "**Proto-oncogenes** promote normal growth; mutation makes them **oncogenes** (e.g. RAS, HER2, MYC, BCR-ABL)",
    "**Tumour suppressor genes** stop growth or repair DNA (p53, RB, BRCA1/2, APC). The 'two-hit' theory: both copies must be lost",
    "**DNA repair genes** (mismatch repair) — loss causes many mutations (Lynch syndrome)",
  ] },
  { type: "h", text: "2 · Hereditary cancer syndromes" },
  { type: "table", head: ["Syndrome", "Gene", "Cancers"], rows: [
    ["Hereditary breast–ovarian cancer", "BRCA1, BRCA2", "Breast, ovary, prostate, pancreas"],
    ["Lynch syndrome", "Mismatch repair genes", "Colorectal, endometrial, ovarian, stomach"],
    ["Familial adenomatous polyposis", "APC", "Hundreds of colon polyps → colorectal cancer"],
    ["Hereditary retinoblastoma", "RB1", "Retinoblastoma (often both eyes), later sarcomas"],
    ["Li–Fraumeni", "TP53", "Sarcoma, breast, brain, leukaemia at young ages"],
  ] },
  { type: "p", text: "Clues to a hereditary syndrome: cancer at a young age, several relatives with the same or linked cancers, bilateral or multiple cancers, male breast cancer." },
  { type: "h", text: "3 · Genetic counselling — the nurse's role" },
  { type: "list", items: [
    "Take a three-generation family history (pedigree)",
    "Explain the benefits and limits of testing; consent; confidentiality",
    "Prepare for emotional effects and implications for relatives",
    "Support decisions on earlier screening and risk-reducing surgery",
  ] },
  { type: "h", text: "4 · Immunity and cancer" },
  { type: "list", items: [
    "**Immune surveillance**: T cells and NK cells recognise and destroy abnormal cells",
    "Cancers escape by hiding antigens and switching off T cells through checkpoints (PD-1/PD-L1, CTLA-4)",
    "Immunosuppression (HIV, transplant drugs) increases virus-related cancers",
  ] },
  { type: "h", text: "5 · Biological therapies" },
  { type: "table", head: ["Type", "Example", "Nursing points"], rows: [
    ["Monoclonal antibodies (-mab)", "Rituximab (CD20), trastuzumab (HER2), bevacizumab (VEGF)", "First infusion slowly; premedicate; watch for fever, rigors, hypotension"],
    ["Checkpoint inhibitors", "Pembrolizumab, nivolumab, ipilimumab", "Immune-related effects: diarrhoea/colitis, rash, pneumonitis, hepatitis, thyroid and adrenal problems — report early"],
    ["Tyrosine kinase inhibitors (-nib)", "Imatinib, erlotinib", "Oral; adherence, drug interactions, rash, diarrhoea"],
    ["Cytokines", "Interferon, interleukin-2", "Flu-like symptoms, fatigue, capillary leak"],
    ["Cancer vaccines", "HPV and hepatitis B (preventive)", "Prevent virus-linked cancers"],
  ] },
  { type: "tip", text: "Drug name endings: -mab = monoclonal antibody; -nib = small-molecule kinase inhibitor; -platin = platinum; -rubicin = anthracycline; -taxel = taxane." },
]);

export const ONC_RADIATION_PHYSICS_LESSON = L("radiation-physics-protection", "Radiation physics, radiobiology and protection",
  "Types of radiation, units of dose, the four Rs of radiobiology, treatment planning, sealed and unsealed sources, and radiation protection for staff, patients and families.", 12, [
  { type: "h", text: "1 · Types of radiation used" },
  { type: "list", items: [
    "**Photons** (X-rays from a linear accelerator; gamma rays from cobalt-60) — penetrate deep",
    "**Electrons** — shallow; used for skin and superficial tumours",
    "**Protons** — deposit most energy at a set depth (Bragg peak); spare tissues beyond",
    "Radiation is **ionising**: it knocks electrons out of atoms, damaging DNA directly or via free radicals from water",
  ] },
  { type: "h", text: "2 · Units" },
  { type: "key", items: [
    ["Gray (Gy)", "Absorbed dose — 1 joule per kg of tissue. Treatment is prescribed in Gy (e.g. 50 Gy in 25 fractions)"],
    ["Sievert (Sv)", "Effective dose for radiation protection, adjusting for type of radiation and organ"],
    ["Fraction", "Each daily treatment dose (commonly 1.8–2 Gy)"],
    ["Half-life", "Time for radioactivity of a source to fall by half (iodine-131 about 8 days)"],
  ] },
  { type: "h", text: "3 · The four Rs of radiobiology" },
  { type: "table", head: ["R", "Meaning", "Why fractionation helps"], rows: [
    ["Repair", "Normal cells repair sublethal damage better than cancer cells", "Time between fractions lets normal tissue recover"],
    ["Redistribution", "Cells move into sensitive phases (G2/M)", "Later fractions catch them"],
    ["Repopulation", "Surviving cells divide between fractions", "Avoid gaps in treatment"],
    ["Reoxygenation", "Hypoxic tumour cells become oxygenated and more sensitive", "Correct anaemia; stop smoking"],
  ] },
  { type: "tip", text: "Anaemic, hypoxic tumours respond less well to radiotherapy — check Hb and encourage stopping smoking during treatment." },
  { type: "h", text: "4 · The treatment pathway" },
  { type: "steps", items: [
    "Consultation and consent",
    "Simulation/planning CT with immobilisation (masks, moulds) and skin marks or tattoos",
    "Planning by oncologist and physicist to maximise tumour dose and spare organs",
    "Daily treatment on the linear accelerator (minutes), usually Monday–Friday",
    "Weekly review of side effects; follow-up after completion",
  ] },
  { type: "h", text: "5 · Sources and protection" },
  { type: "table", head: ["Source", "Example", "Precautions"], rows: [
    ["External beam", "Linear accelerator, cobalt-60 unit", "Patient is NOT radioactive"],
    ["Sealed source (brachytherapy)", "Caesium/iridium in cervix applicators, seeds in prostate", "Radioactive only while source is in place; time, distance, shielding; dosimeter badges"],
    ["Unsealed source", "Iodine-131 for thyroid cancer, radium-223 for bone metastases", "Body fluids radioactive; single room with own toilet, disposable utensils, limited contact, especially pregnant women and children"],
  ] },
  { type: "list", items: [
    "**ALARA**: keep exposure As Low As Reasonably Achievable",
    "Staff wear **dosimeter badges**; pregnant staff do not care for patients with sources",
    "Inverse square law: doubling the distance reduces exposure to one quarter",
  ] },
]);

export const ONC_CALCULATIONS_LESSON = L("oncology-calculations", "Drug calculations in oncology",
  "Body surface area, dose per m² and per kg, carboplatin (Calvert) dosing, infusion and drip rates, opioid conversions and dose-banding — with worked examples.", 12, [
  { type: "warn", text: "Every chemotherapy calculation is independently checked by two qualified staff. If your answer differs from the prescription by more than 5–10%, stop and query." },
  { type: "h", text: "1 · Body surface area (BSA)" },
  { type: "p", text: "**Mosteller formula**: BSA (m²) = √[height (cm) × weight (kg) ÷ 3600]. Average adult BSA is about 1.7 m²." },
  { type: "qa", items: [
    ["Height 160 cm, weight 64 kg. BSA?", "160 × 64 = 10,240; ÷ 3600 = 2.84; √2.84 ≈ 1.69 m²"],
    ["BSA 1.8 m², drug 60 mg/m². Dose?", "1.8 × 60 = 108 mg"],
    ["Child 20 kg, drug 0.05 mg/kg. Dose?", "20 × 0.05 = 1 mg"],
  ] },
  { type: "h", text: "2 · Carboplatin — Calvert formula" },
  { type: "p", text: "Dose (mg) = **target AUC × (GFR + 25)**. GFR is estimated from creatinine clearance." },
  { type: "qa", items: [
    ["AUC 5, GFR 75 ml/min. Dose?", "5 × (75 + 25) = 5 × 100 = 500 mg"],
  ] },
  { type: "h", text: "3 · Infusion rates" },
  { type: "key", items: [
    ["Pump rate (ml/h)", "Volume (ml) ÷ time (h)"],
    ["Drip rate (drops/min)", "Volume (ml) × drop factor ÷ time (min)"],
    ["Drop factors", "Standard giving set 20 drops/ml; blood set 15 drops/ml; paediatric burette 60 drops/ml"],
  ] },
  { type: "qa", items: [
    ["1000 ml saline over 4 hours on a pump?", "1000 ÷ 4 = 250 ml/h"],
    ["500 ml over 2 hours with a 20 drops/ml set?", "500 × 20 ÷ 120 = 83 drops/min"],
    ["Paclitaxel 300 mg in 500 ml over 3 hours?", "500 ÷ 3 ≈ 167 ml/h"],
  ] },
  { type: "h", text: "4 · Opioid conversions (approximate)" },
  { type: "table", head: ["From", "To", "Rule"], rows: [
    ["Oral morphine", "SC morphine", "Divide by 2"],
    ["Oral codeine", "Oral morphine", "Divide by 10 (60 mg codeine ≈ 6 mg morphine)"],
    ["Oral tramadol", "Oral morphine", "Divide by 10"],
    ["Total 24-h morphine", "Breakthrough dose", "Divide by 6"],
  ] },
  { type: "qa", items: [
    ["Codeine 60 mg four times daily — equivalent oral morphine per day?", "240 mg codeine ÷ 10 = 24 mg oral morphine per day"],
    ["Oral morphine 40 mg/24 h — SC syringe driver dose?", "40 ÷ 2 = 20 mg SC over 24 hours"],
    ["MR morphine 60 mg twice daily — breakthrough dose?", "120 ÷ 6 = 20 mg oral morphine as needed"],
  ] },
  { type: "h", text: "5 · Dose adjustments" },
  { type: "list", items: [
    "Dose reductions (e.g. to 80%) after severe toxicity or low counts — prescriber decision",
    "Kidney impairment: cisplatin, carboplatin, methotrexate need adjusting",
    "Liver impairment: doxorubicin, taxanes, vincas need adjusting",
    "Obese patients: most guidelines now use actual body weight for BSA",
  ] },
]);

export const ONC_INFECTION_LESSON = L("infection-prevention-oncology", "Infection prevention and control in oncology",
  "Why cancer patients are at risk, standard and protective precautions, neutropenic diet, line care bundles, vaccination, common infections and antimicrobial stewardship.", 11, [
  { type: "h", text: "1 · Why cancer patients get infections" },
  { type: "list", items: [
    "Neutropenia from chemotherapy and marrow infiltration",
    "Broken barriers: mucositis, central lines, surgery, radiotherapy skin reactions",
    "Lymphocyte defects (steroids, lymphoma, transplant)",
    "Malnutrition, obstruction (urine, bile, airway), splenectomy",
  ] },
  { type: "h", text: "2 · Precautions" },
  { type: "list", items: [
    "**Hand hygiene** (WHO 5 moments) is the single most important measure",
    "Single room for severe neutropenia; door closed; HEPA filtration for transplant",
    "Staff and visitors with infections (colds, diarrhoea, chickenpox, shingles) must not visit",
    "No plants or flowers; clean equipment between patients",
    "Daily bathing with mild soap; oral care; perianal hygiene",
    "Avoid rectal thermometers, suppositories, enemas and IM injections in neutropenia",
  ] },
  { type: "h", text: "3 · Central line care bundle" },
  { type: "list", items: [
    "Insertion with maximal barrier precautions",
    "Daily review: is the line still needed?",
    "Scrub the hub; ANTT; chlorhexidine site cleaning; intact transparent dressing",
    "Record and act on any signs of infection",
  ] },
  { type: "h", text: "4 · Common infections" },
  { type: "table", head: ["Infection", "Clues", "Notes"], rows: [
    ["Bacterial sepsis (Gram-negative)", "Fever, rigors, hypotension", "Neutropenic sepsis — antibiotics within 1 hour"],
    ["Line infection (staphylococci)", "Fever after flushing, red exit site", "Cultures from line and periphery"],
    ["Oral candidiasis", "White plaques", "Nystatin, fluconazole"],
    ["Invasive fungal (Aspergillus)", "Persistent fever, cough, chest pain during prolonged neutropenia", "CT chest; antifungals"],
    ["Herpes simplex / zoster", "Painful vesicles, mouth ulcers, dermatomal rash", "Aciclovir; isolate zoster"],
    ["Pneumocystis pneumonia", "Dry cough, breathlessness, low SpO₂ on steroids/transplant", "Prevent with co-trimoxazole"],
    ["Tuberculosis", "Cough, fever, night sweats, weight loss (mimics cancer)", "Screen in Nigeria; isolate if smear-positive"],
  ] },
  { type: "h", text: "5 · Vaccination and stewardship" },
  { type: "list", items: [
    "Inactivated vaccines (influenza, pneumococcal) are safe; avoid **live** vaccines (yellow fever, oral polio, measles, BCG) during treatment",
    "Vaccinate household contacts (except oral polio)",
    "Antimicrobial stewardship: cultures before antibiotics, review at 48–72 hours, narrow or stop when possible",
  ] },
]);

export const ONC_NURSING_PROCESS_LESSON = L("oncology-nursing-process", "The nursing process in oncology: care plans",
  "Assessment tools and nursing diagnoses for common oncology problems, with goals, interventions and evaluation — ready-made care plans for exams.", 13, [
  { type: "h", text: "1 · Assessment tools" },
  { type: "key", items: [
    ["Performance status", "ECOG 0–4 or Karnofsky 0–100%"],
    ["Pain", "Numeric 0–10, faces scale, Brief Pain Inventory"],
    ["Mucositis", "WHO oral mucositis grade 0–4"],
    ["Toxicity", "CTCAE grading 1–5 (mild → death)"],
    ["Nutrition", "Weight loss %, BMI, MUAC, MUST/PG-SGA screening"],
    ["Distress", "Distress thermometer 0–10"],
    ["Pressure areas", "Braden or Waterlow score"],
  ] },
  { type: "h", text: "2 · Sample care plans" },
  { type: "table", head: ["Nursing diagnosis", "Goal", "Interventions", "Evaluation"], rows: [
    ["Risk of infection related to neutropenia after chemotherapy", "Patient remains free of infection", "Hand hygiene, protective isolation, temperature 4-hourly, mouth and skin care, safe food, teach fever action", "Afebrile, no signs of infection, neutrophils recover"],
    ["Acute pain related to bone metastases", "Pain ≤ 3/10 within 24 h", "Assess with scale, regular analgesia by WHO ladder, breakthrough doses, positioning, non-drug methods, reassess", "Patient reports pain ≤ 3/10, sleeps well"],
    ["Imbalanced nutrition: less than body requirements related to nausea and mucositis", "Maintain weight within 5%", "Antiemetics before meals, mouth care, small frequent high-protein meals, supplements, weigh twice weekly, dietitian", "Weight stable, eats > 75% of meals"],
    ["Impaired oral mucous membrane related to chemotherapy", "Mucositis grade reduced; able to eat and drink", "Assess daily, saline mouthwashes, soft brush, analgesia, treat thrush", "Grade improving, intake adequate"],
    ["Fatigue related to anaemia and treatment", "Able to perform priority activities", "Check Hb, plan rest and activity, gentle exercise, energy conservation", "Completes self-care with less fatigue"],
    ["Disturbed body image related to mastectomy/alopecia", "Verbalises feelings, begins to adapt", "Listen, provide information, prosthesis/wig, involve partner, support group", "Looks at wound, participates in self-care"],
    ["Anxiety related to diagnosis and treatment", "Reports reduced anxiety", "Explain procedures, encourage questions, relaxation, involve family, refer counselling", "Calmer, asks questions, sleeps"],
    ["Risk of bleeding related to thrombocytopenia", "No bleeding episodes", "Bleeding precautions, avoid IM injections and aspirin, soft brush, observe for petechiae, transfuse as prescribed", "No bleeding; platelets recover"],
  ] },
  { type: "tip", text: "Exam format: write the nursing diagnosis as 'Problem related to cause as evidenced by signs'. Goals must be SMART — Specific, Measurable, Achievable, Realistic and Time-bound." },
  { type: "h", text: "3 · CTCAE toxicity grades" },
  { type: "table", head: ["Grade", "Meaning"], rows: [
    ["1", "Mild — no intervention needed"],
    ["2", "Moderate — minimal intervention; limits some activities"],
    ["3", "Severe — hospital care needed; limits self-care"],
    ["4", "Life-threatening — urgent intervention"],
    ["5", "Death related to the adverse event"],
  ] },
]);

export const ONC_SPECIAL_GROUPS_LESSON = L("special-groups", "Cancer in special groups: older adults, pregnancy and HIV",
  "Geriatric oncology and frailty, cancer during pregnancy, HIV-associated cancers and drug interactions, sexuality and fertility.", 11, [
  { type: "h", text: "1 · Older adults" },
  { type: "list", items: [
    "Most cancers occur over age 65; reduced kidney and marrow reserve, more side effects",
    "Assess **frailty**, function, cognition, nutrition, polypharmacy and social support (geriatric assessment) — not age alone",
    "Watch for falls, confusion, dehydration, drug interactions",
    "Involve family and carers; consider goals of care",
  ] },
  { type: "h", text: "2 · Cancer in pregnancy" },
  { type: "list", items: [
    "Commonest: breast, cervical, lymphoma, melanoma",
    "Surgery is possible in any trimester (second is safest)",
    "Chemotherapy is avoided in the **first trimester** (organ formation); many drugs can be given in the 2nd and 3rd trimesters",
    "Radiotherapy to the pelvis is avoided; methotrexate, tamoxifen and trastuzumab are avoided",
    "Joint care with obstetricians; plan delivery 2–3 weeks after the last chemotherapy so counts recover",
    "Breastfeeding is not allowed during chemotherapy",
  ] },
  { type: "h", text: "3 · HIV and cancer" },
  { type: "list", items: [
    "AIDS-defining: Kaposi sarcoma, non-Hodgkin lymphoma, invasive cervical cancer",
    "Non-AIDS-defining cancers also rise: Hodgkin lymphoma, anal, liver, lung",
    "**ART must continue** during chemotherapy — check drug interactions (e.g. ritonavir boosts levels of vincristine and taxanes)",
    "Co-trimoxazole prophylaxis; screen for TB and hepatitis B",
    "Cervical screening for women living with HIV from age 25, more often",
  ] },
  { type: "h", text: "4 · Sexuality and fertility" },
  { type: "list", items: [
    "Discuss sexuality openly using a model such as PLISSIT (Permission, Limited Information, Specific Suggestions, Intensive Therapy)",
    "Problems: low desire, vaginal dryness and narrowing, erectile dysfunction, body image, fatigue",
    "Use condoms for 48 hours after chemotherapy (drug in body fluids) and effective contraception during treatment",
    "Fertility preservation before treatment: sperm banking, egg/embryo freezing, ovarian shielding",
  ] },
]);

export const ONC_TRADITIONAL_LESSON = L("complementary-traditional", "Complementary, alternative and traditional medicine",
  "Why patients use them, benefits and harms, herb–drug interactions, and how the nurse discusses them respectfully.", 9, [
  { type: "key", items: [
    ["Complementary", "Used alongside standard treatment to help symptoms (massage, relaxation, prayer, music, acupuncture)"],
    ["Alternative", "Used instead of standard treatment — can be dangerous when it delays effective care"],
    ["Integrative", "Evidence-based complementary therapies combined with conventional care"],
  ] },
  { type: "h", text: "1 · Why patients use them" },
  { type: "list", items: [
    "Hope, control, cultural and spiritual beliefs, distrust or cost of hospitals, advice from family",
    "In Nigeria many patients visit herbalists, prayer houses or 'native doctors' before hospital — a major cause of late presentation",
  ] },
  { type: "h", text: "2 · Possible harms" },
  { type: "list", items: [
    "Delay in diagnosis and effective treatment",
    "Herb–drug interactions (e.g. St John's wort lowers levels of many drugs; garlic, ginger and ginkgo increase bleeding risk)",
    "Liver and kidney toxicity from some herbal mixtures",
    "High-dose antioxidants may reduce chemotherapy and radiotherapy effect",
    "Contamination and unknown doses; financial exploitation",
  ] },
  { type: "h", text: "3 · Helpful complementary approaches" },
  { type: "list", items: [
    "Relaxation, breathing exercises, guided imagery — anxiety, nausea",
    "Massage (gentle, avoiding tumour sites and low platelets) — comfort",
    "Exercise and yoga — fatigue",
    "Music, prayer and spiritual support — wellbeing",
    "Ginger — mild nausea",
  ] },
  { type: "h", text: "4 · The nurse's approach" },
  { type: "list", items: [
    "Ask every patient, without judgement, what else they are taking or doing",
    "Record products and tell the doctor and pharmacist",
    "Give balanced information; encourage continuing effective treatment",
    "Respect beliefs; involve religious leaders as allies in encouraging treatment",
  ] },
]);

export const ONC_MANAGEMENT_LESSON = L("oncology-unit-management", "Managing an oncology unit: safety, quality and leadership",
  "Organising a chemotherapy day unit, staffing and competence, documentation, incident reporting, quality indicators, multidisciplinary teams, health education and advocacy.", 11, [
  { type: "h", text: "1 · The chemotherapy day unit" },
  { type: "list", items: [
    "Scheduling by regimen length; pharmacy preparation in advance",
    "Emergency equipment: anaphylaxis kit, oxygen, suction, extravasation kit, spill kit",
    "24-hour telephone triage line for patients after treatment",
    "Written protocols for every regimen; electronic or pre-printed prescriptions",
  ] },
  { type: "h", text: "2 · Staffing and competence" },
  { type: "list", items: [
    "Only nurses trained and assessed as competent give chemotherapy",
    "Annual updates on safe handling, extravasation and anaphylaxis",
    "Rotate staff exposure; health surveillance; pregnant staff excluded from handling",
    "Prevent burnout: debriefs, clinical supervision, reasonable workload",
  ] },
  { type: "h", text: "3 · Documentation and incidents" },
  { type: "list", items: [
    "Record consent, checks, batch numbers, site, times, reactions and teaching",
    "Report incidents (wrong dose, extravasation, spills, near-misses) promptly; no-blame learning culture",
    "Root cause analysis for serious incidents",
  ] },
  { type: "h", text: "4 · Quality indicators" },
  { type: "table", head: ["Indicator", "Target"], rows: [
    ["Door-to-antibiotic time in febrile neutropenia", "≤ 60 minutes"],
    ["Extravasation rate", "As low as possible; all reviewed"],
    ["Chemotherapy errors", "Zero; near-misses reported"],
    ["Central line infection rate", "Per 1000 catheter days, falling"],
    ["Patients with documented pain score", "100%"],
    ["Waiting time from diagnosis to treatment", "Shortest possible (often ≤ 31 days)"],
  ] },
  { type: "h", text: "5 · Teamwork and advocacy" },
  { type: "list", items: [
    "Multidisciplinary team: oncologists, surgeons, radiologists, pathologists, nurses, pharmacists, dietitians, physiotherapists, social workers, palliative care, chaplains",
    "The nurse speaks for the patient's wishes at MDT meetings",
    "Community education campaigns (World Cancer Day 4 February, Breast Cancer Awareness Month October, Cervical Cancer Elimination Day of Action 17 November)",
    "Advocacy for opioid availability, health insurance coverage and more radiotherapy centres",
  ] },
]);

export const ONC_LAB_LESSON = L("lab-values-interpretation", "Interpreting blood results in oncology",
  "Full blood count and neutrophil count, absolute neutrophil count calculation, electrolytes in tumour lysis and hypercalcaemia, kidney and liver tests, and tumour markers in practice.", 10, [
  { type: "h", text: "1 · Full blood count" },
  { type: "table", head: ["Test", "Normal (adult, approx.)", "Oncology meaning"], rows: [
    ["Haemoglobin", "Men 13–17, women 12–15 g/dl", "Anaemia from marrow suppression, bleeding, kidney disease"],
    ["White cell count", "4–11 × 10⁹/L", "Very high in leukaemia; low after chemotherapy"],
    ["Neutrophils", "2–7.5 × 10⁹/L", "< 1.0 neutropenia; < 0.5 severe — infection risk"],
    ["Platelets", "150–400 × 10⁹/L", "< 50 bleeding risk with procedures; < 10–20 spontaneous bleeding risk"],
  ] },
  { type: "qa", items: [
    ["WCC 2.0 × 10⁹/L with 40% neutrophils and 5% band forms. ANC?", "ANC = WCC × (% neutrophils + % bands) = 2.0 × 0.45 = 0.9 × 10⁹/L — neutropenic"],
  ] },
  { type: "h", text: "2 · Electrolytes and kidney function" },
  { type: "table", head: ["Test", "Normal", "Watch for"], rows: [
    ["Potassium", "3.5–5.0 mmol/L", "High in tumour lysis and kidney failure — arrhythmias"],
    ["Sodium", "135–145 mmol/L", "Low in SIADH (lung cancer, vincristine, cyclophosphamide)"],
    ["Corrected calcium", "2.2–2.6 mmol/L", "High in bone metastases, myeloma; low in tumour lysis"],
    ["Phosphate", "0.8–1.5 mmol/L", "High in tumour lysis"],
    ["Uric acid", "Varies by lab", "High in tumour lysis"],
    ["Magnesium", "0.7–1.0 mmol/L", "Low after cisplatin"],
    ["Creatinine / eGFR", "Lab range", "Dose adjustment (cisplatin, carboplatin, methotrexate)"],
  ] },
  { type: "h", text: "3 · Liver tests" },
  { type: "list", items: [
    "Bilirubin, ALT, AST, ALP — raised with liver metastases, hepatitis B reactivation and drug toxicity",
    "ALP is also raised with bone metastases",
    "Low albumin = poor nutrition and advanced disease",
  ] },
  { type: "h", text: "4 · Using tumour markers" },
  { type: "list", items: [
    "Best for monitoring a known cancer, not for diagnosis or screening (except PSA with counselling, AFP in high-risk liver patients)",
    "A falling marker shows response; a rising marker suggests relapse",
    "Markers can rise falsely: CA-125 in endometriosis and peritonitis; PSA after infection or catheterisation; CEA in smokers",
  ] },
]);

export const ONC_NOTES_MODULE = {
  id: "onc-course-notes", title: "Oncology Course Notes", icon: "📘",
  description: "The science and professional courses: cell cycle and drug mechanisms, genetics and immunology, radiation physics, calculations, blood results, infection prevention, care plans, special groups, complementary medicine and unit management.",
  lessons: [ONC_CELL_CYCLE_LESSON, ONC_CALCULATIONS_LESSON, ONC_GENETICS_IMMUNO_LESSON, ONC_RADIATION_PHYSICS_LESSON, ONC_LAB_LESSON, ONC_INFECTION_LESSON, ONC_NURSING_PROCESS_LESSON, ONC_SPECIAL_GROUPS_LESSON, ONC_TRADITIONAL_LESSON, ONC_MANAGEMENT_LESSON],
};
