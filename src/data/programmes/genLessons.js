// General (Basic) Nursing: Learning lessons for the General Nursing site.
// Covers the main areas of the general nursing council examination.

const L = (id, title, summary, minutes, blocks) => ({ id: "gen-" + id, title, summary, minutes, blocks });

export const GEN_MAP_LESSON = L("programme-map", "Your General Nursing & Midwifery programme at a glance",
  "The Basic Nursing curriculum (GNS codes) and the Midwifery section: what each covers and where to study and practise it in this app.", 7, [
  { type: "p", text: "Use this page as a **checklist**. In **Categories** every area has its own question set with the same name. Midwifery has its own **Midwifery Section** on the home page." },
  { type: "table", head: ["Category in this app", "Curriculum courses", "Main content"], rows: [
    ["GNS 110–220 · Anatomy & Physiology", "GNS 110, 120, 210, 220", "Cells, tissues and all body systems"],
    ["GNS 111–221 · Foundation of Nursing", "GNS 111, 121, 211, 221", "Nursing process, vital signs, hygiene, admission/discharge, basic procedures"],
    ["GNS 122–320 · Medical-Surgical Nursing", "GNS 122, 212, 222, 310, 320", "Medical and surgical conditions, pre- and post-operative care"],
    ["GNS 125–223 · Pharmacology", "GNS 125, 214, 223", "Drug groups, calculations, safe administration"],
    ["GNS 124 · Microbiology & Infection Control", "GNS 124", "Micro-organisms, infection prevention, sterilisation"],
    ["GNS 112/227 · Nutrition & Dietetics", "GNS 112, 227", "Nutrients, deficiencies, therapeutic diets"],
    ["GNS 123–313 · Primary Health Care & Community Health", "GNS 123, 213, 225, 313, 323", "PHC, epidemiology, communicable diseases, environmental health, home health care"],
    ["GNS 312/321 · Child Health", "GNS 312, 321 (Reproductive Health III–IV)", "Growth, nutrition, immunisation, IMCI, the sick child"],
    ["GNS 314 · Mental Health Nursing", "GNS 314", "Mental disorders, communication, psychiatric emergencies"],
    ["GNS 315 · Emergency & Disaster Nursing", "GNS 315", "Triage, resuscitation, disaster management"],
    ["GST 310 · Management, Ethics & Professional Practice", "GST 310, GNS 224/311 research", "Ethics, law, management, teaching, research basics, entrepreneurship"],
    ["GST 110–321 · General Studies", "GST 110, 111, 112, 113, 120, 220, 320, 321; GNS 127, 216", "English, physics, chemistry, sociology, psychology, communication, biostatistics, health economics, entrepreneurship (lessons in Curriculum Courses Explained)"],
    ["Midwifery · … (Midwifery Section)", "GNS 215, 226 (Reproductive Health I–II) and midwifery", "Pregnancy, labour, newborn, complications, emergencies, family planning"],
  ] },
  { type: "tip", text: "**How to use it:** read the lesson, do a 20-question Mock Exam in that category, read every explanation, then clear your Wrong Answers the next day." },
]);

export const GEN_FOUNDATIONS_LESSON = L("foundations", "Foundations of nursing: the nursing process, vital signs and basic care",
  "The nursing process, admission and discharge, vital signs and normal values, hygiene and pressure area care, elimination, mobility and safety, and last offices.", 16, [
  { type: "h", text: "1 · The nursing process (ADPIE)" },
  { type: "steps", items: [
    "**Assessment:** collect subjective (what the patient says) and objective (what you observe/measure) data",
    "**Nursing diagnosis:** a statement of the patient's problem, e.g. \"Impaired skin integrity related to immobility\"",
    "**Planning:** set priorities (ABC, Maslow) and **SMART goals**, choose interventions",
    "**Implementation:** carry out the care, with rationale, and document",
    "**Evaluation:** were the goals met? Revise the plan if not",
  ] },
  { type: "h", text: "2 · Vital signs (adult normal values)" },
  { type: "table", head: ["Sign", "Normal", "Points"], rows: [
    ["Temperature", "36.5–37.5 °C", "Oral, axillary (≈ 0.5 °C lower), tympanic, rectal (≈ 0.5 °C higher)"],
    ["Pulse", "60–100 /min", "Count a full minute if irregular; tachycardia > 100, bradycardia < 60"],
    ["Respiration", "12–20 /min", "Count without the patient knowing; note depth and rhythm"],
    ["Blood pressure", "≈ 120/80 mmHg", "Hypertension ≥ 140/90; correct cuff size; arm at heart level"],
    ["SpO₂", "95–100%", "88–92% target in COPD if prescribed"],
    ["Pain", "0–10 score", "The fifth vital sign"],
  ] },
  { type: "list", items: [
    "**Pulse sites:** radial (routine), carotid (emergency), apical (infants, irregular rhythm, before digoxin), brachial (infant CPR), femoral, popliteal, dorsalis pedis, posterior tibial.",
    "Abnormal breathing: **Cheyne-Stokes** (cycles of deep breathing and apnoea — dying, brain injury), **Kussmaul** (deep, fast — diabetic ketoacidosis), apnoea, dyspnoea, orthopnoea.",
  ] },
  { type: "h", text: "3 · Hygiene, comfort and pressure areas" },
  { type: "list", items: [
    "Bed bath from **clean to dirty** areas (face first, perineum last); oral care for unconscious patients with the head turned to the side.",
    "**Pressure sores:** risk scales (Waterlow, Braden, Norton); turn at least **2-hourly**; relieve pressure, keep skin clean and dry, nutrition and hydration; inspect sacrum, heels, hips, elbows, occiput.",
    "Stages: 1 non-blanching redness; 2 partial-thickness skin loss; 3 full-thickness loss to fat; 4 down to muscle/bone.",
  ] },
  { type: "h", text: "4 · Elimination, mobility and safety" },
  { type: "list", items: [
    "Fluid balance charts; normal urine output ≈ **0.5 ml/kg/h** (≈ 30 ml/h). Catheterisation with aseptic technique.",
    "Constipation: fluids, fibre, mobility; enemas and suppositories as prescribed (left lateral position).",
    "Complications of immobility: pressure sores, DVT, chest infection, constipation, muscle wasting, contractures, urinary stasis.",
    "Falls prevention, bed rails as assessed, call bell in reach; correct patient identification.",
  ] },
  { type: "h", text: "5 · Admission, discharge and last offices" },
  { type: "list", items: [
    "**Admission:** welcome, orient to the ward, baseline observations, weight, history, care plan, valuables recorded.",
    "**Discharge planning starts on admission:** health education, medicines, follow-up appointment.",
    "**Last offices:** confirm death by a doctor, respect religious and cultural wishes, straighten the body, close eyes, label, inform relatives with privacy and compassion, document.",
  ] },
  { type: "h", text: "Test yourself" },
  { type: "qa", items: [
    ["List the five steps of the nursing process.", "Assessment, nursing diagnosis, planning, implementation and evaluation."],
    ["Name the pulse used in adult cardiac arrest.", "The carotid pulse."],
    ["What breathing pattern is seen in diabetic ketoacidosis?", "Kussmaul breathing: deep, rapid respirations."],
  ] },
]);

export const GEN_INFECTION_LESSON = L("infection-control", "Microbiology, infection control and sterilisation",
  "Types of micro-organisms, the chain of infection, standard precautions and hand hygiene, isolation, waste and sharps, cleaning, disinfection and sterilisation.", 12, [
  { type: "table", head: ["Organism", "Examples"], rows: [
    ["Bacteria", "Staphylococcus, Streptococcus, E. coli, Mycobacterium tuberculosis, Salmonella typhi"],
    ["Viruses", "HIV, hepatitis B and C, measles, polio, influenza"],
    ["Fungi", "Candida, tinea (ringworm)"],
    ["Protozoa", "Plasmodium (malaria), Entamoeba, Trypanosoma"],
    ["Helminths", "Ascaris, hookworm, tapeworm, Schistosoma"],
  ] },
  { type: "h", text: "Chain of infection" },
  { type: "steps", items: [
    "Infectious agent", "Reservoir (people, animals, water, equipment)", "Portal of exit (blood, secretions, faeces)",
    "Mode of transmission (contact, droplet, airborne, vector, food/water)", "Portal of entry", "Susceptible host",
  ] },
  { type: "tip", text: "Break **any link** and infection stops. **Hand hygiene** is the single most important measure." },
  { type: "list", items: [
    "**WHO 5 moments of hand hygiene:** before patient contact, before an aseptic task, after body fluid exposure risk, after patient contact, after touching patient surroundings.",
    "**Standard precautions** for every patient: hand hygiene, PPE as needed, safe sharps, respiratory hygiene, cleaning, waste management, safe injection practice.",
    "**Isolation:** contact (MRSA, diarrhoea), droplet (meningococcus, influenza), airborne (TB, measles, chickenpox — N95 mask, single room).",
    "**Sharps:** never re-cap; sharps box at the point of use, not over 3/4 full. Needlestick: bleed, wash, report, PEP within 72 hours (ideally within hours).",
    "**Waste colour codes** (common practice): yellow — infectious; black — general; red/puncture-proof — sharps (follow local policy).",
  ] },
  { type: "table", head: ["Process", "Meaning", "Examples"], rows: [
    ["Cleaning", "Removes dirt and organic matter", "Detergent and water — always first"],
    ["Disinfection", "Kills most organisms but not all spores", "Chlorine 0.5%, alcohol, glutaraldehyde, boiling"],
    ["Sterilisation", "Kills all organisms including spores", "Autoclave 121 °C/15 min or 134 °C/3 min, dry heat 160 °C/2 h, ethylene oxide"],
  ] },
  { type: "h", text: "Test yourself" },
  { type: "qa", items: [
    ["Name the six links in the chain of infection.", "Infectious agent, reservoir, portal of exit, mode of transmission, portal of entry, susceptible host."],
    ["Which precautions are needed for pulmonary TB?", "Airborne precautions: single room, N95 respirator, cough hygiene."],
  ] },
]);

export const GEN_MEDSURG_LESSON = L("medical-surgical", "Medical-surgical nursing: the common conditions",
  "Hypertension, heart failure and MI; asthma, pneumonia and TB; peptic ulcer, liver cirrhosis and intestinal obstruction; diabetes; kidney failure; stroke and head injury; fractures; anaemia and sickle cell disease.", 20, [
  { type: "p", text: "For each condition learn: **definition, causes, signs, investigations, management, nursing care, complications and health education**." },
  { type: "table", head: ["Condition", "Key signs", "Key nursing care"], rows: [
    ["Hypertension", "Often none; headache, dizziness", "Regular BP, drugs, salt reduction, weight, no smoking, adherence"],
    ["Heart failure", "Breathlessness, orthopnoea, oedema, raised JVP", "Sit up, O₂, diuretics, daily weight, fluid and salt restriction"],
    ["Myocardial infarction", "Crushing central chest pain > 20 min, sweating", "MONA (morphine, oxygen if hypoxic, nitrates, aspirin), ECG, rest, urgent referral"],
    ["Asthma", "Wheeze, breathlessness, cough", "Sit up, O₂, salbutamol nebuliser, steroids, inhaler technique"],
    ["Pneumonia", "Fever, productive cough, pleuritic pain", "Antibiotics, O₂, fluids, physiotherapy, deep breathing"],
    ["Pulmonary TB", "Cough > 2 weeks, night sweats, weight loss, haemoptysis", "DOTS (RHZE), sputum AFB/GeneXpert, isolation, contact tracing"],
    ["Peptic ulcer", "Epigastric pain related to food", "PPIs, H. pylori eradication, avoid NSAIDs, alcohol, smoking"],
    ["Liver cirrhosis", "Jaundice, ascites, bleeding, confusion", "Low salt, measure girth, watch for encephalopathy and bleeding"],
    ["Diabetes mellitus", "Polyuria, polydipsia, weight loss", "Glucose monitoring, diet, drugs/insulin, foot care, hypo treatment"],
    ["Chronic kidney disease", "Oedema, oliguria, fatigue, high K⁺", "Fluid and protein restriction, monitor weight, dialysis"],
    ["Stroke", "Sudden weakness one side, speech loss, facial droop", "FAST, airway, swallow test before feeding, positioning, rehabilitation"],
    ["Head injury", "Reduced GCS, vomiting, unequal pupils", "ABC, cervical spine, GCS and pupils, head up 30°"],
    ["Fracture", "Pain, deformity, swelling, loss of function", "Immobilise, analgesia, neurovascular checks (5 Ps), cast care"],
    ["Sickle cell crisis", "Severe bone pain, fever", "Fluids, analgesia, oxygen if hypoxic, warmth, treat infection, folic acid"],
  ] },
  { type: "h", text: "Hypoglycaemia vs hyperglycaemia" },
  { type: "table", head: ["", "Hypoglycaemia", "Hyperglycaemia / DKA"], rows: [
    ["Onset", "Sudden", "Gradual (days)"],
    ["Skin", "Cold, clammy, sweating", "Hot, dry"],
    ["Breath", "Normal", "Fruity (acetone), Kussmaul breathing"],
    ["Glucose", "< 4 mmol/L", "High (> 11), ketones"],
    ["Treatment", "15–20 g fast sugar if conscious; IV dextrose or glucagon if not", "IV fluids, insulin, potassium monitoring"],
  ] },
  { type: "h", text: "Pre- and post-operative care" },
  { type: "list", items: [
    "**Pre-op:** consent, fasting (food 6 h, clear fluids 2 h), identity band, remove jewellery and prostheses, empty bladder, premedication, checklist.",
    "**Post-op:** airway first, observations every 15 min initially, pain, wound and drains, fluid balance, early mobilisation, deep breathing.",
    "Complications: haemorrhage (primary, reactionary, secondary), shock, chest infection, DVT/PE, urinary retention, wound infection and dehiscence, paralytic ileus.",
  ] },
  { type: "h", text: "Test yourself" },
  { type: "qa", items: [
    ["Give the immediate management of a conscious patient with hypoglycaemia.", "Give 15–20 g of fast-acting sugar (e.g. glucose drink), recheck in 15 minutes, then a longer-acting carbohydrate."],
    ["What does FAST stand for in stroke?", "Face drooping, Arm weakness, Speech difficulty, Time to call for help."],
    ["Name the four drugs for pulmonary TB in the intensive phase.", "Rifampicin, isoniazid, pyrazinamide and ethambutol (RHZE)."],
  ] },
]);

export const GEN_PHARM_LESSON = L("pharmacology", "Pharmacology and safe drug administration",
  "Routes and the rights of drug administration, drug calculations, common drug groups with their side effects and nursing care, controlled drugs and anaphylaxis.", 14, [
  { type: "h", text: "1 · The rights of drug administration" },
  { type: "list", items: [
    "Right **patient**, **drug**, **dose**, **route**, **time**, **documentation**, plus right reason, right response and the patient's right to refuse.",
    "Check allergies first; check the label three times; never give a drug you did not prepare; record immediately after giving.",
  ] },
  { type: "h", text: "2 · Calculations" },
  { type: "list", items: [
    "**Tablets/liquid:** dose = what you want ÷ what you have × volume. E.g. 500 mg prescribed, stock 250 mg in 5 ml → 500 ÷ 250 × 5 = **10 ml**.",
    "**Drip rate (drops/min)** = volume (ml) × drop factor ÷ time (minutes). Giving set: **20 drops/ml** (adult), **60** (paediatric burette), **15** for blood.",
    "Example: 1 litre over 8 h with a 20-drop set → 1000 × 20 ÷ 480 ≈ **42 drops/min**.",
    "Use the **Calculators** tab to practise.",
  ] },
  { type: "h", text: "3 · Drug groups" },
  { type: "table", head: ["Group", "Examples", "Key side effects / nursing points"], rows: [
    ["Analgesics", "Paracetamol, ibuprofen, morphine", "Paracetamol liver toxicity in overdose; NSAIDs gastric bleeding, kidney; opioids respiratory depression, constipation"],
    ["Antibiotics", "Amoxicillin, ceftriaxone, gentamicin, metronidazole", "Allergy check; gentamicin ear and kidney toxicity; metronidazole no alcohol"],
    ["Antihypertensives", "Amlodipine, lisinopril, methyldopa (pregnancy)", "Postural hypotension; ACE inhibitor dry cough"],
    ["Diuretics", "Furosemide, hydrochlorothiazide", "Low potassium, dehydration; give in the morning"],
    ["Cardiac", "Digoxin", "Check apical pulse; withhold if < 60; nausea, visual changes = toxicity"],
    ["Anticoagulants", "Heparin, warfarin", "Bleeding; antidotes protamine and vitamin K; INR for warfarin"],
    ["Antidiabetics", "Insulin, metformin, glibenclamide", "Hypoglycaemia; metformin GI upset"],
    ["Antimalarials", "Artemether-lumefantrine, artesunate", "Take ACTs with fatty food; full course"],
    ["Steroids", "Prednisolone, hydrocortisone", "Do not stop suddenly; raised glucose, infection, ulcers"],
  ] },
  { type: "warn", text: "**Anaphylaxis:** airway swelling, wheeze, hypotension, rash. Stop the drug, call for help, **adrenaline 0.5 mg IM (1:1000)** in adults, oxygen, fluids, then antihistamine and hydrocortisone." },
  { type: "h", text: "Test yourself" },
  { type: "qa", items: [
    ["Calculate the volume for 250 mg when stock is 125 mg/5 ml.", "250 ÷ 125 × 5 = 10 ml."],
    ["Before giving digoxin, what must the nurse check?", "The apical pulse for a full minute; withhold and report if below 60 per minute."],
  ] },
]);

export const GEN_MCH_LESSON = L("maternal-child", "Maternal and child health for general nurses",
  "Antenatal care basics, signs of labour and danger signs in pregnancy, newborn care and APGAR, breastfeeding, immunisation schedule, growth monitoring and IMCI danger signs.", 13, [
  { type: "list", items: [
    "**Antenatal care:** at least 8 contacts (WHO); booking tests: Hb, blood group, HIV, syphilis, hepatitis B, urine; tetanus toxoid; iron and folic acid; IPTp (SP) for malaria; insecticide-treated nets.",
    "**Danger signs in pregnancy:** vaginal bleeding, severe headache/blurred vision, convulsions, fever, severe abdominal pain, reduced fetal movements, leaking liquor, swelling of face and hands.",
    "**Normal labour** stages: 1st (dilatation to 10 cm), 2nd (birth of the baby), 3rd (placenta), 4th (first hour after).",
  ] },
  { type: "table", head: ["APGAR", "0", "1", "2"], rows: [
    ["Appearance (colour)", "Blue/pale", "Body pink, limbs blue", "All pink"],
    ["Pulse", "Absent", "< 100", "≥ 100"],
    ["Grimace", "None", "Grimace", "Cry/cough"],
    ["Activity (tone)", "Limp", "Some flexion", "Active"],
    ["Respiration", "Absent", "Weak/irregular", "Good cry"],
  ] },
  { type: "list", items: [
    "Score at 1 and 5 minutes: **7–10 normal**, 4–6 moderate depression, 0–3 severe (resuscitate).",
    "**Newborn care:** dry and keep warm (skin-to-skin), clear airway if needed, cord care (clean and dry, chlorhexidine where policy), **breastfeed within 1 hour**, vitamin K, eye prophylaxis, BCG/OPV0/Hep B at birth.",
    "**Exclusive breastfeeding for 6 months**, then complementary feeding with continued breastfeeding to 2 years.",
  ] },
  { type: "table", head: ["Age", "Vaccines (Nigeria NPI, common schedule)"], rows: [
    ["Birth", "BCG, OPV 0, Hepatitis B 0"],
    ["6 weeks", "Penta 1, OPV 1, PCV 1, Rota 1, IPV"],
    ["10 weeks", "Penta 2, OPV 2, PCV 2, Rota 2"],
    ["14 weeks", "Penta 3, OPV 3, PCV 3, IPV"],
    ["9 months", "Measles 1, Yellow fever, Men A (where applicable), Vitamin A"],
    ["15 months", "Measles 2"],
  ] },
  { type: "warn", text: "**IMCI general danger signs** (child 2 months–5 years): unable to drink or breastfeed, vomits everything, convulsions, lethargic or unconscious. Any one needs **urgent referral**." },
  { type: "list", items: [
    "**ORS and zinc** for diarrhoea (zinc for 10–14 days); assess dehydration (sunken eyes, skin pinch).",
    "Growth monitoring on the road-to-health chart; MUAC < 11.5 cm = severe acute malnutrition.",
  ] },
  { type: "h", text: "Test yourself" },
  { type: "qa", items: [
    ["Which vaccines are given at birth?", "BCG, OPV 0 and Hepatitis B birth dose."],
    ["List the IMCI general danger signs.", "Unable to drink or breastfeed, vomits everything, convulsions, lethargic or unconscious."],
  ] },
]);

export const GEN_COMMUNITY_LESSON = L("community", "Community health nursing and primary health care",
  "Primary health care principles and components, levels of prevention, epidemiology terms, common communicable diseases, environmental health and health education.", 12, [
  { type: "list", items: [
    "**Primary health care (Alma-Ata 1978):** essential care that is accessible, acceptable, affordable, with community participation.",
    "**Principles:** equity, community participation, intersectoral collaboration, appropriate technology, focus on prevention.",
    "**Components (8 elements):** health education, food and nutrition, safe water and sanitation, maternal and child health including family planning, immunisation, prevention and control of endemic diseases, treatment of common diseases and injuries, essential drugs (plus mental and dental health in some lists).",
  ] },
  { type: "table", head: ["Level of prevention", "Aim", "Example"], rows: [
    ["Primary", "Prevent disease occurring", "Immunisation, health education, clean water, nets"],
    ["Secondary", "Early detection and treatment", "Screening (BP, cervical, sputum), prompt treatment"],
    ["Tertiary", "Reduce disability, rehabilitate", "Physiotherapy after stroke, leprosy rehabilitation"],
  ] },
  { type: "list", items: [
    "**Incidence** = new cases in a period; **prevalence** = all existing cases at a time. **Endemic** (always present), **epidemic** (more than expected), **pandemic** (worldwide).",
    "**Malaria:** Anopheles mosquito; prevention with ITNs, IPTp, environmental sanitation; test (RDT) and treat with ACT.",
    "**Cholera:** profuse rice-water stools — ORS and IV fluids, safe water, hygiene, notify.",
    "**Lassa fever:** rodents (Mastomys); barrier nursing, ribavirin, notify; avoid rodent contact with food.",
    "**Cerebrospinal meningitis:** neck stiffness, fever, headache; dry season in the meningitis belt; vaccination.",
    "**Water purification:** boiling, chlorination, filtration; sanitation with latrines and refuse disposal.",
    "**Health education:** assess needs, plan, use simple language and demonstrations, evaluate.",
  ] },
  { type: "h", text: "Test yourself" },
  { type: "qa", items: [
    ["Define primary prevention and give an example.", "Measures that stop disease from occurring, e.g. immunisation or use of insecticide-treated nets."],
    ["What is the difference between incidence and prevalence?", "Incidence counts new cases in a period; prevalence counts all existing cases at a point in time."],
  ] },
]);

export const GEN_MENTAL_LESSON = L("mental-health", "Mental health nursing essentials",
  "Therapeutic communication, common disorders (schizophrenia, depression, bipolar disorder, anxiety, substance misuse), suicide risk, psychiatric emergencies and the main drug groups.", 11, [
  { type: "list", items: [
    "**Therapeutic communication:** active listening, open questions, reflection, silence, empathy; avoid false reassurance and giving advice too quickly.",
    "**Schizophrenia:** positive symptoms (hallucinations, delusions, disordered thought) and negative symptoms (withdrawal, flat affect). Antipsychotics (haloperidol, chlorpromazine, risperidone).",
    "**Depression:** low mood, loss of interest, poor sleep and appetite, hopelessness. Antidepressants (fluoxetine, amitriptyline) take 2–4 weeks to work; risk of suicide may rise as energy returns.",
    "**Bipolar disorder:** episodes of mania and depression; lithium (narrow range — tremor, vomiting, confusion are toxicity signs; keep fluids and salt steady).",
    "**Anxiety disorders**, **substance misuse** (alcohol withdrawal: tremor, sweating, hallucinations, fits — delirium tremens is an emergency).",
  ] },
  { type: "warn", text: "Ask directly about **suicide**: it does not put the idea in the person's head. High risk: a plan, means, previous attempt, hopelessness. Remove means, observe closely, never leave alone, refer urgently." },
  { type: "table", head: ["Antipsychotic side effect", "Signs"], rows: [
    ["Extrapyramidal (acute dystonia, parkinsonism, akathisia)", "Muscle spasms, tremor, restlessness — treat dystonia with an anticholinergic (e.g. procyclidine)"],
    ["Tardive dyskinesia", "Late involuntary movements of mouth and tongue"],
    ["Neuroleptic malignant syndrome", "Fever, rigidity, confusion, unstable BP — emergency"],
  ] },
  { type: "h", text: "Test yourself" },
  { type: "qa", items: [
    ["Name two positive symptoms of schizophrenia.", "Hallucinations and delusions (also disordered thinking)."],
    ["Give three signs of lithium toxicity.", "Coarse tremor, vomiting and diarrhoea, confusion or drowsiness."],
  ] },
]);

export const GEN_NUTRITION_LESSON = L("nutrition", "Nutrition and therapeutic diets",
  "Classes of food and their functions, vitamins and minerals with deficiency diseases, malnutrition, and therapeutic diets for common conditions.", 9, [
  { type: "table", head: ["Nutrient", "Function", "Deficiency"], rows: [
    ["Carbohydrate", "Energy", "Weight loss, marasmus"],
    ["Protein", "Growth and repair", "Kwashiorkor (oedema, skin and hair changes)"],
    ["Fat", "Energy, fat-soluble vitamins", "—"],
    ["Vitamin A", "Vision, epithelium", "Night blindness, xerophthalmia"],
    ["Vitamin B1 (thiamine)", "Nerves, energy use", "Beriberi; Wernicke's in alcoholics"],
    ["Vitamin C", "Collagen, healing", "Scurvy (bleeding gums)"],
    ["Vitamin D", "Calcium absorption", "Rickets (children), osteomalacia"],
    ["Vitamin K", "Clotting", "Bleeding (newborn)"],
    ["Iron", "Haemoglobin", "Iron-deficiency anaemia"],
    ["Iodine", "Thyroid hormone", "Goitre, cretinism"],
    ["Folic acid", "Cell division", "Megaloblastic anaemia, neural tube defects"],
  ] },
  { type: "table", head: ["Condition", "Diet"], rows: [
    ["Hypertension, heart failure", "Low salt"], ["Diabetes", "Regular meals, complex carbohydrates, high fibre, limit sugar"],
    ["Chronic kidney disease", "Controlled protein, low potassium and salt, fluid restriction"], ["Liver failure with encephalopathy", "Protein controlled, low salt"],
    ["Peptic ulcer", "Small regular meals, avoid irritants"], ["Constipation", "High fibre and fluids"], ["Burns, wounds", "High protein, high energy"],
  ] },
  { type: "qa", items: [["Which vitamin deficiency causes night blindness?", "Vitamin A."], ["What is kwashiorkor?", "Protein-energy malnutrition with oedema, skin and hair changes and an enlarged liver."]] },
]);

export const GEN_PROFESSIONAL_LESSON = L("professional", "Professional practice, ethics, law and management",
  "Ethical principles, consent and confidentiality, negligence, the nursing council and code of conduct, documentation, leadership and management functions, and basic research terms.", 10, [
  { type: "table", head: ["Principle", "Meaning"], rows: [
    ["Autonomy", "Respect the patient's right to decide"], ["Beneficence", "Do good"], ["Non-maleficence", "Do no harm"],
    ["Justice", "Fairness in care and resources"], ["Veracity", "Tell the truth"], ["Fidelity", "Keep promises"], ["Confidentiality", "Protect patient information"],
  ] },
  { type: "list", items: [
    "**Valid consent:** informed, voluntary, by a competent person. Treating without consent can be **assault/battery**.",
    "**Negligence:** duty of care, breach, harm, causation. Documentation is legal evidence — \"not written, not done\".",
    "The **Nursing and Midwifery Council of Nigeria (NMCN)** registers nurses, sets standards, approves training and disciplines misconduct.",
    "**Management functions:** planning, organising, staffing, directing, controlling. Leadership styles: autocratic (emergencies), democratic, laissez-faire.",
    "**Delegation:** right task, person, circumstance, communication and supervision — accountability stays with the delegator.",
    "**Research:** hypothesis, variables (independent and dependent), sample, validity and reliability, p < 0.05 = significant, informed consent and ethical approval.",
  ] },
  { type: "qa", items: [["Name four ethical principles.", "Autonomy, beneficence, non-maleficence and justice (also veracity, fidelity, confidentiality)."], ["List the elements of negligence.", "Duty of care, breach of duty, harm, and causation."]] },
]);

export const GEN_ANATOMY_LESSON = L("anatomy-physiology", "Anatomy and physiology: key facts for the examination",
  "The cell and tissues, blood, the heart and circulation, respiration, digestion, the urinary system, the nervous system, endocrine glands, the skeleton and muscles, and the skin.", 16, [
  { type: "table", head: ["System", "Must-know facts"], rows: [
    ["Cell", "Nucleus (DNA), mitochondria (energy/ATP), ribosomes (protein), cell membrane (selective barrier)"],
    ["Blood", "RBC 4.5–5.5 million/mm³ (life 120 days), WBC 4,000–11,000, platelets 150,000–400,000; Hb ≈ 12–16 g/dl; universal donor O−, universal recipient AB+"],
    ["Heart", "4 chambers; SA node is the pacemaker; tricuspid (right) and mitral (left) valves; cardiac output = HR × SV ≈ 5 L/min"],
    ["Respiration", "Gas exchange in alveoli; diaphragm is the main muscle (phrenic nerve C3–C5); surfactant prevents alveolar collapse"],
    ["Digestion", "Saliva amylase; stomach HCl and pepsin; bile emulsifies fat; most absorption in the small intestine; water absorbed in the colon"],
    ["Kidney", "Nephron is the functional unit; GFR ≈ 125 ml/min; ADH and aldosterone control water and sodium; erythropoietin made here"],
    ["Nervous system", "Brain, spinal cord (ends at L1–L2), 12 cranial and 31 pairs of spinal nerves; sympathetic = fight or flight"],
    ["Endocrine", "Pituitary (master gland), thyroid (T3, T4), adrenals (cortisol, adrenaline), pancreas (insulin from beta cells)"],
    ["Skeleton", "206 bones; axial 80, appendicular 126; femur is the longest bone"],
    ["Skin", "Largest organ; epidermis (no blood vessels), dermis, subcutaneous layer; makes vitamin D"],
  ] },
  { type: "qa", items: [
    ["What is the pacemaker of the heart?", "The sinoatrial (SA) node."],
    ["Name the functional unit of the kidney.", "The nephron."],
    ["Which blood group is the universal donor?", "Group O Rhesus negative."],
  ] },
]);

const GEN_CORE = [GEN_FOUNDATIONS_LESSON, GEN_MEDSURG_LESSON, GEN_PHARM_LESSON, GEN_ANATOMY_LESSON, GEN_INFECTION_LESSON, GEN_MCH_LESSON, GEN_COMMUNITY_LESSON, GEN_MENTAL_LESSON, GEN_NUTRITION_LESSON, GEN_PROFESSIONAL_LESSON];

export const GEN_LEARNING_MODULES = [
  { id: "gen-programme", featured: true, title: "General Nursing & Midwifery Programme", icon: "👩‍⚕️", description: "Start here: every subject area and where to practise it.", lessons: [GEN_MAP_LESSON] },
  { id: "gen-core", featured: true, title: "General Nursing Explained", icon: "🧑‍🏫", description: "Foundations, medical-surgical nursing, pharmacology, anatomy, infection control, maternal and child health, community, mental health, nutrition and professional practice — in simple words with exam questions.", lessons: GEN_CORE },
];
