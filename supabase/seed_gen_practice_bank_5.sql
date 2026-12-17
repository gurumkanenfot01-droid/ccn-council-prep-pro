-- General Nursing practice bank 5: "EXCEPT / NOT" questions across all subjects, gynaecology and urology, midwifery anatomy, labour mechanisms and obstetric emergencies, blood and laboratory tests, community, foundation, mental health, general studies, surgery, ENT and eye
-- (222 questions). Each explanation says why the right answer is right and why each wrong option is wrong.
-- Run in the Supabase SQL editor. Safe to run more than once: a question already in that app's bank
-- (same wording) is skipped. All questions go to the General Nursing & Midwifery app (gen);
-- the 'Midwifery · ...' questions are also added to the Midwifery app (mid).
--   GNS 110–220 · Anatomy & Physiology: 10
--   GNS 111–221 · Foundation of Nursing: 12
--   GNS 112/227 · Nutrition & Dietetics: 3
--   GNS 122–320 · Medical-Surgical Nursing: 92
--   GNS 123–313 · Primary Health Care & Community Health: 16
--   GNS 124 · Microbiology & Infection Control: 5
--   GNS 125–223 · Pharmacology: 7
--   GNS 312/321 · Child Health: 6
--   GNS 314 · Mental Health Nursing: 11
--   GNS 315 · Emergency & Disaster Nursing: 4
--   GST 110–321 · General Studies: 8
--   GST 310 · Management, Ethics & Professional Practice: 4
--   Midwifery · Antenatal Care: 6
--   Midwifery · Care of the Newborn: 4
--   Midwifery · Family Planning & Reproductive Health: 2
--   Midwifery · Labour & Delivery: 14
--   Midwifery · Obstetric Emergencies: 5
--   Midwifery · Puerperium & Breastfeeding: 3
--   Midwifery · Reproductive Anatomy & Physiology: 10
set lock_timeout = '10s';
begin;
create temporary table pn_new (n serial, category text, q text, opts jsonb, ans_idx int, exp text) on commit drop;
insert into pn_new (category, q, opts, ans_idx, exp) values
('GNS 122–320 · Medical-Surgical Nursing', 'All of the following are risk factors for coronary heart disease EXCEPT', '["Regular physical activity", "Smoking", "High LDL cholesterol", "Diabetes mellitus"]'::jsonb, 0, '✔ Regular physical activity: Exercise protects the heart; smoking, diabetes, hypertension and high cholesterol raise risk.

Why the other options are wrong:
✘ Smoking: A major risk factor.
✘ Diabetes mellitus: A major risk factor.
✘ High LDL cholesterol: A major risk factor.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Which is NOT a sign of right-sided heart failure?', '["Pink frothy sputum", "Raised jugular venous pressure", "Ankle oedema", "Enlarged tender liver"]'::jsonb, 0, '✔ Pink frothy sputum: That is pulmonary oedema from left-sided failure.

Why the other options are wrong:
✘ Raised jugular venous pressure: Right-sided sign.
✘ Ankle oedema: Right-sided sign.
✘ Enlarged tender liver: Right-sided sign.'),
('GNS 122–320 · Medical-Surgical Nursing', 'All of these are complications of untreated hypertension EXCEPT', '["Stroke", "Hypothyroidism", "Heart failure", "Chronic kidney disease"]'::jsonb, 1, '✔ Hypothyroidism: Hypertension causes stroke, heart failure, kidney disease and retinopathy.

Why the other options are wrong:
✘ Stroke: Complication.
✘ Chronic kidney disease: Complication.
✘ Heart failure: Complication.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Which is NOT a feature of nephrotic syndrome?', '["Generalised oedema", "Heavy haematuria with hypertension as the main features", "Low serum albumin", "Heavy proteinuria"]'::jsonb, 1, '✔ Heavy haematuria with hypertension as the main features: That fits nephritic syndrome.

Why the other options are wrong:
✘ Heavy proteinuria: Feature.
✘ Low serum albumin: Feature.
✘ Generalised oedema: Feature.'),
('GNS 122–320 · Medical-Surgical Nursing', 'All of the following increase the risk of kidney stones EXCEPT', '["Recurrent UTIs with urea-splitting bacteria", "Hyperparathyroidism", "High fluid intake", "Dehydration"]'::jsonb, 2, '✔ High fluid intake: Dilute urine prevents stones.

Why the other options are wrong:
✘ Dehydration: Risk.
✘ Hyperparathyroidism: Risk.
✘ Recurrent UTIs with urea-splitting bacteria: Risk.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Which is NOT a typical feature of hyperthyroidism?', '["Tremor", "Cold intolerance", "Tachycardia", "Weight loss"]'::jsonb, 1, '✔ Cold intolerance: That is hypothyroidism.

Why the other options are wrong:
✘ Weight loss: Feature.
✘ Tremor: Feature.
✘ Tachycardia: Feature.'),
('GNS 122–320 · Medical-Surgical Nursing', 'All of the following are signs of hypoglycaemia EXCEPT', '["Sweating", "Deep sighing (Kussmaul) breathing", "Tremor", "Confusion"]'::jsonb, 1, '✔ Deep sighing (Kussmaul) breathing: That suggests DKA.

Why the other options are wrong:
✘ Sweating: Sign.
✘ Tremor: Sign.
✘ Confusion: Sign.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Which is NOT a recognised complication of diabetes mellitus?', '["Osteoarthritis as a direct complication", "Retinopathy", "Peripheral neuropathy", "Nephropathy"]'::jsonb, 0, '✔ Osteoarthritis as a direct complication: Diabetes causes retinopathy, nephropathy, neuropathy and vascular disease.

Why the other options are wrong:
✘ Retinopathy: Complication.
✘ Nephropathy: Complication.
✘ Peripheral neuropathy: Complication.'),
('GNS 122–320 · Medical-Surgical Nursing', 'All of these suggest raised intracranial pressure EXCEPT', '["Tachycardia with low blood pressure", "Vomiting", "Headache worse in the morning", "Papilloedema"]'::jsonb, 0, '✔ Tachycardia with low blood pressure: Raised ICP gives bradycardia with rising BP.

Why the other options are wrong:
✘ Headache worse in the morning: Feature.
✘ Vomiting: Feature.
✘ Papilloedema: Feature.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Which is NOT a typical symptom of stroke?', '["Sudden slurred speech", "Sudden facial droop", "Gradual hair loss", "Sudden arm weakness"]'::jsonb, 2, '✔ Gradual hair loss: FAST signs include facial droop, arm weakness and speech difficulty.

Why the other options are wrong:
✘ Sudden facial droop: Symptom.
✘ Sudden arm weakness: Symptom.
✘ Sudden slurred speech: Symptom.'),
('GNS 122–320 · Medical-Surgical Nursing', 'All of the following predispose to pressure ulcers EXCEPT', '["Incontinence", "Frequent repositioning", "Malnutrition", "Immobility"]'::jsonb, 1, '✔ Frequent repositioning: It prevents ulcers.

Why the other options are wrong:
✘ Immobility: Risk.
✘ Incontinence: Risk.
✘ Malnutrition: Risk.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Which is NOT a cause of acute pancreatitis?', '["Alcohol", "Gallstones", "Hypertriglyceridaemia", "Low-fat diet"]'::jsonb, 3, '✔ Low-fat diet: Gallstones, alcohol, trauma, some drugs and high triglycerides cause it.

Why the other options are wrong:
✘ Gallstones: Cause.
✘ Alcohol: Cause.
✘ Hypertriglyceridaemia: Cause.'),
('GNS 122–320 · Medical-Surgical Nursing', 'All of the following are features of peritonitis EXCEPT', '["Guarding", "Fever", "A soft, non-tender abdomen", "Rebound tenderness"]'::jsonb, 2, '✔ A soft, non-tender abdomen: Peritonitis gives rigidity and tenderness.

Why the other options are wrong:
✘ Guarding: Feature.
✘ Rebound tenderness: Feature.
✘ Fever: Feature.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Which is NOT a common cause of upper gastrointestinal bleeding?', '["Mallory–Weiss tear", "Oesophageal varices", "Haemorrhoids", "Peptic ulcer"]'::jsonb, 2, '✔ Haemorrhoids: These cause lower GI (rectal) bleeding.

Why the other options are wrong:
✘ Peptic ulcer: Cause.
✘ Oesophageal varices: Cause.
✘ Mallory–Weiss tear: Cause.'),
('GNS 122–320 · Medical-Surgical Nursing', 'All of these are signs of dehydration in adults EXCEPT', '["Weight gain", "Tachycardia", "Low urine output", "Dry mucous membranes"]'::jsonb, 0, '✔ Weight gain: Weight falls with dehydration.

Why the other options are wrong:
✘ Dry mucous membranes: Sign.
✘ Low urine output: Sign.
✘ Tachycardia: Sign.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Which is NOT a feature of iron deficiency anaemia?', '["Pallor", "Macrocytic red cells", "Koilonychia (spoon-shaped nails)", "Fatigue"]'::jsonb, 1, '✔ Macrocytic red cells: Iron deficiency gives microcytic hypochromic cells.

Why the other options are wrong:
✘ Fatigue: Feature.
✘ Pallor: Feature.
✘ Koilonychia (spoon-shaped nails): Feature.'),
('GNS 122–320 · Medical-Surgical Nursing', 'All of the following are opportunistic infections in advanced HIV EXCEPT', '["Gout", "Tuberculosis", "Cryptococcal meningitis", "Pneumocystis pneumonia"]'::jsonb, 0, '✔ Gout: Not an infection.

Why the other options are wrong:
✘ Tuberculosis: Opportunistic infection.
✘ Pneumocystis pneumonia: Opportunistic infection.
✘ Cryptococcal meningitis: Opportunistic infection.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Which is NOT a method of HIV transmission?', '["Sharing needles", "Sharing cups and plates", "Mother to child", "Unprotected sexual intercourse"]'::jsonb, 1, '✔ Sharing cups and plates: HIV is not spread by casual contact.

Why the other options are wrong:
✘ Unprotected sexual intercourse: Route.
✘ Mother to child: Route.
✘ Sharing needles: Route.'),
('GNS 122–320 · Medical-Surgical Nursing', 'All of the following are side effects of chemotherapy EXCEPT', '["Hair loss", "Increased white cell count", "Nausea and vomiting", "Mucositis"]'::jsonb, 1, '✔ Increased white cell count: Chemotherapy suppresses the bone marrow.

Why the other options are wrong:
✘ Nausea and vomiting: Side effect.
✘ Hair loss: Side effect.
✘ Mucositis: Side effect.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Which is NOT a warning sign of cancer?', '["A cold that clears in a week", "A sore that does not heal", "Change in bowel habit", "A lump in the breast"]'::jsonb, 0, '✔ A cold that clears in a week: CAUTION signs include unusual bleeding, a lump, a non-healing sore and change in a mole.

Why the other options are wrong:
✘ A lump in the breast: Warning sign.
✘ A sore that does not heal: Warning sign.
✘ Change in bowel habit: Warning sign.'),
('GNS 122–320 · Medical-Surgical Nursing', 'All of these are signs of a fracture EXCEPT', '["Loss of function", "Normal function and no pain", "Crepitus", "Deformity"]'::jsonb, 1, '✔ Normal function and no pain: Fractures cause pain, swelling, deformity and loss of function.

Why the other options are wrong:
✘ Deformity: Sign.
✘ Crepitus: Sign.
✘ Loss of function: Sign.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Which is NOT a complication of a fracture?', '["Hyperthyroidism", "Fat embolism", "Malunion", "Compartment syndrome"]'::jsonb, 0, '✔ Hyperthyroidism: Complications include infection, fat embolism, compartment syndrome, malunion and DVT.

Why the other options are wrong:
✘ Compartment syndrome: Complication.
✘ Fat embolism: Complication.
✘ Malunion: Complication.'),
('GNS 122–320 · Medical-Surgical Nursing', 'All of the following are features of rheumatoid arthritis EXCEPT', '["Symmetrical joint involvement", "Morning stiffness for over an hour", "Only one large joint affected after injury", "Swollen finger joints"]'::jsonb, 2, '✔ Only one large joint affected after injury: RA is symmetrical small-joint polyarthritis.

Why the other options are wrong:
✘ Morning stiffness for over an hour: Feature.
✘ Symmetrical joint involvement: Feature.
✘ Swollen finger joints: Feature.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Which is NOT a typical feature of cataract?', '["Severe eye pain with a red eye", "Glare from lights", "Cloudy lens", "Gradual blurred vision"]'::jsonb, 0, '✔ Severe eye pain with a red eye: Cataract causes painless gradual blurred vision.

Why the other options are wrong:
✘ Gradual blurred vision: Feature.
✘ Glare from lights: Feature.
✘ Cloudy lens: Feature.'),
('GNS 122–320 · Medical-Surgical Nursing', 'All of the following are causes of conductive hearing loss EXCEPT', '["Perforated eardrum", "Damage to the cochlear hair cells by noise", "Ear wax impaction", "Otitis media with effusion"]'::jsonb, 1, '✔ Damage to the cochlear hair cells by noise: That is sensorineural.

Why the other options are wrong:
✘ Ear wax impaction: Conductive.
✘ Otitis media with effusion: Conductive.
✘ Perforated eardrum: Conductive.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Which is NOT a feature of a full-thickness burn?', '["White or charred appearance", "Leathery skin", "Severe pain with blistering", "Absent sensation"]'::jsonb, 2, '✔ Severe pain with blistering: That is typical of partial-thickness burns.

Why the other options are wrong:
✘ Leathery skin: Feature.
✘ Absent sensation: Feature.
✘ White or charred appearance: Feature.'),
('GNS 122–320 · Medical-Surgical Nursing', 'All of these are pre-operative preparations EXCEPT', '["Obtaining informed consent", "Checking allergies", "Removing jewellery", "Giving a heavy meal 1 hour before surgery"]'::jsonb, 3, '✔ Giving a heavy meal 1 hour before surgery: Patients fast before anaesthesia.

Why the other options are wrong:
✘ Obtaining informed consent: Preparation.
✘ Removing jewellery: Preparation.
✘ Checking allergies: Preparation.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Which is NOT an early post-operative complication?', '["Urinary retention", "Atelectasis", "Incisional hernia", "Haemorrhage"]'::jsonb, 2, '✔ Incisional hernia: This develops months later.

Why the other options are wrong:
✘ Haemorrhage: Early.
✘ Atelectasis: Early.
✘ Urinary retention: Early.'),
('GNS 122–320 · Medical-Surgical Nursing', 'All of the following help prevent DVT EXCEPT', '["Early mobilisation", "Compression stockings", "Prolonged bed rest", "Low-molecular-weight heparin"]'::jsonb, 2, '✔ Prolonged bed rest: Immobility increases risk.

Why the other options are wrong:
✘ Early mobilisation: Prevents.
✘ Compression stockings: Prevent.
✘ Low-molecular-weight heparin: Prevents.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Which is NOT a feature of COPD?', '["Breathlessness on exertion", "Chronic productive cough", "Fully reversible airway obstruction", "History of smoking"]'::jsonb, 2, '✔ Fully reversible airway obstruction: COPD obstruction is not fully reversible, unlike asthma.

Why the other options are wrong:
✘ Chronic productive cough: Feature.
✘ Breathlessness on exertion: Feature.
✘ History of smoking: Common feature.'),
('Midwifery · Antenatal Care', 'All of the following are presumptive signs of pregnancy EXCEPT', '["Amenorrhoea", "Nausea and vomiting", "Fetal heart sounds heard by Doppler", "Breast tenderness"]'::jsonb, 2, '✔ Fetal heart sounds heard by Doppler: That is a positive sign.

Why the other options are wrong:
✘ Amenorrhoea: Presumptive.
✘ Nausea and vomiting: Presumptive.
✘ Breast tenderness: Presumptive.'),
('Midwifery · Antenatal Care', 'Which is NOT a routine antenatal investigation at booking?', '["HIV test", "Haemoglobin", "Bone marrow aspiration", "Blood group and Rhesus"]'::jsonb, 2, '✔ Bone marrow aspiration: Booking tests include Hb, blood group, HIV, syphilis, hepatitis B and urinalysis.

Why the other options are wrong:
✘ Haemoglobin: Routine.
✘ Blood group and Rhesus: Routine.
✘ HIV test: Routine.'),
('Midwifery · Antenatal Care', 'All of these are risk factors for pre-eclampsia EXCEPT', '["Multiple pregnancy", "First pregnancy", "Previous normal pregnancy with the same partner and normal BP", "Chronic hypertension"]'::jsonb, 2, '✔ Previous normal pregnancy with the same partner and normal BP: Risk factors include first pregnancy, previous pre-eclampsia, twins, diabetes and chronic hypertension.

Why the other options are wrong:
✘ First pregnancy: Risk.
✘ Multiple pregnancy: Risk.
✘ Chronic hypertension: Risk.'),
('Midwifery · Antenatal Care', 'Which is NOT a cause of antepartum haemorrhage?', '["Ectopic pregnancy at 34 weeks", "Cervical lesions", "Placenta praevia", "Placental abruption"]'::jsonb, 0, '✔ Ectopic pregnancy at 34 weeks: Ectopic pregnancy occurs early; APH causes include praevia, abruption and local lesions.

Why the other options are wrong:
✘ Placenta praevia: Cause.
✘ Placental abruption: Cause.
✘ Cervical lesions: Cause.'),
('Midwifery · Antenatal Care', 'All of the following are causes of a uterus larger than dates EXCEPT', '["Twin pregnancy", "Intrauterine growth restriction", "Polyhydramnios", "Fibroids"]'::jsonb, 1, '✔ Intrauterine growth restriction: That makes the uterus smaller.

Why the other options are wrong:
✘ Twin pregnancy: Larger.
✘ Polyhydramnios: Larger.
✘ Fibroids: Larger.'),
('Midwifery · Antenatal Care', 'Which is NOT a danger sign in pregnancy?', '["Convulsions", "Vaginal bleeding", "Severe headache with blurred vision", "Mild morning sickness in the first trimester"]'::jsonb, 3, '✔ Mild morning sickness in the first trimester: Common and normal.

Why the other options are wrong:
✘ Vaginal bleeding: Danger sign.
✘ Severe headache with blurred vision: Danger sign.
✘ Convulsions: Danger sign.'),
('Midwifery · Labour & Delivery', 'All of these are signs of true labour EXCEPT', '["Show", "Regular painful contractions", "Progressive cervical dilatation", "Contractions that stop when walking"]'::jsonb, 3, '✔ Contractions that stop when walking: That suggests false labour.

Why the other options are wrong:
✘ Regular painful contractions: True labour.
✘ Progressive cervical dilatation: True labour.
✘ Show: Often present.'),
('Midwifery · Labour & Delivery', 'Which is NOT recorded on the partograph?', '["Contractions", "Cervical dilatation", "Fetal heart rate", "The baby''s birth weight"]'::jsonb, 3, '✔ The baby''s birth weight: The partograph records labour progress, fetal and maternal condition.

Why the other options are wrong:
✘ Cervical dilatation: Recorded.
✘ Fetal heart rate: Recorded.
✘ Contractions: Recorded.'),
('Midwifery · Labour & Delivery', 'All of the following are causes of prolonged labour EXCEPT', '["Strong efficient contractions with a normal pelvis", "Cephalopelvic disproportion", "Malposition such as occipito-posterior", "Weak contractions"]'::jsonb, 0, '✔ Strong efficient contractions with a normal pelvis: Prolonged labour comes from powers, passage or passenger problems.

Why the other options are wrong:
✘ Cephalopelvic disproportion: Cause.
✘ Malposition such as occipito-posterior: Cause.
✘ Weak contractions: Cause.'),
('Midwifery · Labour & Delivery', 'Which is NOT a component of active management of the third stage?', '["Uterotonic within 1 minute of birth", "Checking uterine tone after delivery", "Fundal pressure to expel the placenta", "Controlled cord traction"]'::jsonb, 2, '✔ Fundal pressure to expel the placenta: Not recommended.

Why the other options are wrong:
✘ Uterotonic within 1 minute of birth: Component.
✘ Controlled cord traction: Component.
✘ Checking uterine tone after delivery: Component.'),
('Midwifery · Labour & Delivery', 'All of these are indications for caesarean section EXCEPT', '["Cord prolapse with a live baby before full dilatation", "Cephalopelvic disproportion", "Normal cephalic presentation with good progress", "Placenta praevia major"]'::jsonb, 2, '✔ Normal cephalic presentation with good progress: No indication.

Why the other options are wrong:
✘ Placenta praevia major: Indication.
✘ Cephalopelvic disproportion: Indication.
✘ Cord prolapse with a live baby before full dilatation: Indication.'),
('Midwifery · Puerperium & Breastfeeding', 'All of the following are signs of puerperal sepsis EXCEPT', '["Offensive lochia", "Tender uterus", "Lochia serosa with no smell on day 6", "Fever"]'::jsonb, 2, '✔ Lochia serosa with no smell on day 6: Normal.

Why the other options are wrong:
✘ Fever: Sign.
✘ Offensive lochia: Sign.
✘ Tender uterus: Sign.'),
('Midwifery · Puerperium & Breastfeeding', 'Which is NOT a benefit of breastfeeding to the mother?', '["Faster uterine involution", "Bonding with the baby", "Increased risk of breast cancer", "Child spacing (LAM)"]'::jsonb, 2, '✔ Increased risk of breast cancer: Breastfeeding reduces breast and ovarian cancer risk.

Why the other options are wrong:
✘ Faster uterine involution: Benefit.
✘ Child spacing (LAM): Benefit.
✘ Bonding with the baby: Benefit.'),
('Midwifery · Puerperium & Breastfeeding', 'All of the following are contraindications to breastfeeding EXCEPT', '["Untreated maternal HIV where safe replacement is available, per guidance", "Galactosaemia in the baby", "Certain maternal drugs such as some cancer drugs", "Mastitis"]'::jsonb, 3, '✔ Mastitis: Breastfeeding should continue.

Why the other options are wrong:
✘ Galactosaemia in the baby: Contraindication.
✘ Certain maternal drugs such as some cancer drugs: Contraindication.
✘ Untreated maternal HIV where safe replacement is available, per guidance: Considered in some settings.'),
('Midwifery · Care of the Newborn', 'Which is NOT part of the Apgar score?', '["Respiratory effort", "Muscle tone", "Heart rate", "Birth weight"]'::jsonb, 3, '✔ Birth weight: Apgar scores heart rate, breathing, tone, reflex and colour.

Why the other options are wrong:
✘ Heart rate: Part.
✘ Respiratory effort: Part.
✘ Muscle tone: Part.'),
('Midwifery · Care of the Newborn', 'All of the following are normal in a newborn EXCEPT', '["Milia", "Acrocyanosis on day 1", "Mongolian spots", "Jaundice in the first 12 hours"]'::jsonb, 3, '✔ Jaundice in the first 12 hours: Pathological.

Why the other options are wrong:
✘ Milia: Normal.
✘ Acrocyanosis on day 1: Normal.
✘ Mongolian spots: Normal.'),
('Midwifery · Care of the Newborn', 'Which is NOT a sign of serious illness in a newborn?', '["Sneezing occasionally", "Convulsions", "Not feeding well", "Fast breathing over 60"]'::jsonb, 0, '✔ Sneezing occasionally: Normal.

Why the other options are wrong:
✘ Not feeding well: Sign.
✘ Convulsions: Sign.
✘ Fast breathing over 60: Sign.'),
('Midwifery · Care of the Newborn', 'All of the following are features of a preterm baby EXCEPT', '["Abundant creases over the whole sole", "Abundant lanugo", "Soft ear cartilage", "Thin translucent skin"]'::jsonb, 0, '✔ Abundant creases over the whole sole: That is a term feature.

Why the other options are wrong:
✘ Abundant lanugo: Preterm.
✘ Thin translucent skin: Preterm.
✘ Soft ear cartilage: Preterm.'),
('Midwifery · Family Planning & Reproductive Health', 'All of these are barrier methods of contraception EXCEPT', '["Progestogen implant", "Diaphragm", "Female condom", "Male condom"]'::jsonb, 0, '✔ Progestogen implant: Hormonal.

Why the other options are wrong:
✘ Male condom: Barrier.
✘ Female condom: Barrier.
✘ Diaphragm: Barrier.'),
('Midwifery · Family Planning & Reproductive Health', 'Which is NOT a requirement for the lactational amenorrhoea method?', '["Baby under 6 months", "Full or nearly full breastfeeding", "The baby is older than 1 year", "No return of periods"]'::jsonb, 2, '✔ The baby is older than 1 year: LAM requires baby under 6 months, full breastfeeding and no periods.

Why the other options are wrong:
✘ Full or nearly full breastfeeding: Required.
✘ No return of periods: Required.
✘ Baby under 6 months: Required.'),
('GNS 312/321 · Child Health', 'All of the following are IMCI general danger signs EXCEPT', '["Convulsions", "Vomits everything", "Mild cough for two days", "Unable to drink or breastfeed"]'::jsonb, 2, '✔ Mild cough for two days: Not a danger sign.

Why the other options are wrong:
✘ Unable to drink or breastfeed: Danger sign.
✘ Vomits everything: Danger sign.
✘ Convulsions: Danger sign.'),
('GNS 312/321 · Child Health', 'Which is NOT a sign of severe dehydration in a child?', '["Not able to drink or drinking poorly", "Skin pinch goes back very slowly", "Lethargic or unconscious", "Drinking eagerly and thirsty"]'::jsonb, 3, '✔ Drinking eagerly and thirsty: That is some dehydration.

Why the other options are wrong:
✘ Lethargic or unconscious: Severe.
✘ Not able to drink or drinking poorly: Severe.
✘ Skin pinch goes back very slowly: Severe.'),
('GNS 312/321 · Child Health', 'All of the following vaccines are given at 6 weeks in Nigeria EXCEPT', '["OPV1", "Pentavalent 1", "Measles", "PCV1"]'::jsonb, 2, '✔ Measles: Given at 9 months.

Why the other options are wrong:
✘ Pentavalent 1: Given at 6 weeks.
✘ OPV1: Given at 6 weeks.
✘ PCV1: Given at 6 weeks.'),
('GNS 312/321 · Child Health', 'Which is NOT a feature of kwashiorkor?', '["Severe wasting with no oedema", "Oedema", "Hair colour changes", "Flaky paint skin"]'::jsonb, 0, '✔ Severe wasting with no oedema: That is marasmus.

Why the other options are wrong:
✘ Oedema: Feature.
✘ Flaky paint skin: Feature.
✘ Hair colour changes: Feature.'),
('GNS 312/321 · Child Health', 'All of these are developmental milestones expected by 12 months EXCEPT', '["Pulling to stand", "Saying \"mama\" or \"dada\" with meaning", "Riding a tricycle", "Pincer grasp"]'::jsonb, 2, '✔ Riding a tricycle: Expected around 3 years.

Why the other options are wrong:
✘ Pulling to stand: Expected.
✘ Saying "mama" or "dada" with meaning: Expected.
✘ Pincer grasp: Expected.'),
('GNS 312/321 · Child Health', 'Which is NOT a common cause of death in children under five in Nigeria?', '["Diarrhoea", "Osteoporosis", "Malaria", "Pneumonia"]'::jsonb, 1, '✔ Osteoporosis: Leading causes include pneumonia, diarrhoea, malaria, neonatal causes and malnutrition.

Why the other options are wrong:
✘ Pneumonia: Cause.
✘ Malaria: Cause.
✘ Diarrhoea: Cause.'),
('GNS 123–313 · Primary Health Care & Community Health', 'All of the following are principles of primary health care EXCEPT', '["Use of expensive imported high technology", "Intersectoral collaboration", "Equity", "Community participation"]'::jsonb, 0, '✔ Use of expensive imported high technology: PHC uses appropriate technology.

Why the other options are wrong:
✘ Equity: Principle.
✘ Community participation: Principle.
✘ Intersectoral collaboration: Principle.'),
('GNS 123–313 · Primary Health Care & Community Health', 'Which is NOT a mosquito-borne disease?', '["Yellow fever", "Lymphatic filariasis", "Malaria", "Typhoid fever"]'::jsonb, 3, '✔ Typhoid fever: Spread by contaminated food and water.

Why the other options are wrong:
✘ Malaria: Mosquito-borne.
✘ Yellow fever: Mosquito-borne.
✘ Lymphatic filariasis: Mosquito-borne.'),
('GNS 123–313 · Primary Health Care & Community Health', 'All of the following are water-borne diseases EXCEPT', '["Typhoid", "Cholera", "Measles", "Hepatitis A"]'::jsonb, 2, '✔ Measles: Airborne.

Why the other options are wrong:
✘ Cholera: Water-borne.
✘ Typhoid: Water-borne.
✘ Hepatitis A: Water-borne.'),
('GNS 123–313 · Primary Health Care & Community Health', 'Which is NOT a live vaccine?', '["Measles", "BCG", "Yellow fever", "Tetanus toxoid"]'::jsonb, 3, '✔ Tetanus toxoid: A toxoid, not live.

Why the other options are wrong:
✘ BCG: Live.
✘ Measles: Live.
✘ Yellow fever: Live.'),
('GNS 123–313 · Primary Health Care & Community Health', 'All of the following are zoonoses EXCEPT', '["Measles", "Anthrax", "Rabies", "Lassa fever"]'::jsonb, 0, '✔ Measles: Humans are the only reservoir.

Why the other options are wrong:
✘ Rabies: Zoonosis.
✘ Lassa fever: Zoonosis.
✘ Anthrax: Zoonosis.'),
('GNS 123–313 · Primary Health Care & Community Health', 'Which is NOT a level of prevention?', '["Secondary prevention", "Quintuple prevention", "Primary prevention", "Tertiary prevention"]'::jsonb, 1, '✔ Quintuple prevention: Levels are primordial, primary, secondary and tertiary.

Why the other options are wrong:
✘ Primary prevention: Level.
✘ Secondary prevention: Level.
✘ Tertiary prevention: Level.'),
('GNS 123–313 · Primary Health Care & Community Health', 'All of these are examples of secondary prevention EXCEPT', '["Blood pressure screening", "Immunisation of infants", "Breast examination for early cancer detection", "Pap smear screening"]'::jsonb, 1, '✔ Immunisation of infants: Primary prevention.

Why the other options are wrong:
✘ Pap smear screening: Secondary.
✘ Blood pressure screening: Secondary.
✘ Breast examination for early cancer detection: Secondary.'),
('GNS 123–313 · Primary Health Care & Community Health', 'Which is NOT a notifiable disease in Nigeria?', '["Common cold", "Cholera", "Measles", "Lassa fever"]'::jsonb, 0, '✔ Common cold: Not notifiable.

Why the other options are wrong:
✘ Cholera: Notifiable.
✘ Lassa fever: Notifiable.
✘ Measles: Notifiable.'),
('GNS 111–221 · Foundation of Nursing', 'All of the following are steps of the nursing process EXCEPT', '["Assessment", "Evaluation", "Prescription of drugs", "Planning"]'::jsonb, 2, '✔ Prescription of drugs: Steps are assessment, diagnosis, planning, implementation and evaluation.

Why the other options are wrong:
✘ Assessment: Step.
✘ Planning: Step.
✘ Evaluation: Step.'),
('GNS 111–221 · Foundation of Nursing', 'Which is NOT one of the vital signs?', '["Pulse", "Temperature", "Respiration", "Blood group"]'::jsonb, 3, '✔ Blood group: Vital signs include temperature, pulse, respiration, blood pressure (and often saturation and pain).

Why the other options are wrong:
✘ Pulse: Vital sign.
✘ Temperature: Vital sign.
✘ Respiration: Vital sign.'),
('GNS 111–221 · Foundation of Nursing', 'All of these are rights of medication administration EXCEPT', '["Right colour of uniform", "Right patient", "Right route", "Right dose"]'::jsonb, 0, '✔ Right colour of uniform: Rights include patient, drug, dose, route, time and documentation.

Why the other options are wrong:
✘ Right patient: Right.
✘ Right dose: Right.
✘ Right route: Right.'),
('GNS 111–221 · Foundation of Nursing', 'Which is NOT an ethical principle in nursing?', '["Favouritism", "Justice", "Autonomy", "Beneficence"]'::jsonb, 0, '✔ Favouritism: Principles include autonomy, beneficence, non-maleficence and justice.

Why the other options are wrong:
✘ Autonomy: Principle.
✘ Beneficence: Principle.
✘ Justice: Principle.'),
('GNS 111–221 · Foundation of Nursing', 'All of the following reduce the risk of falls EXCEPT', '["Good lighting", "A cluttered floor", "Call bell within reach", "Non-slip footwear"]'::jsonb, 1, '✔ A cluttered floor: Increases risk.

Why the other options are wrong:
✘ Good lighting: Reduces risk.
✘ Non-slip footwear: Reduces risk.
✘ Call bell within reach: Reduces risk.'),
('GNS 111–221 · Foundation of Nursing', 'Which is NOT a component of standard precautions?', '["Recapping needles with two hands", "Safe sharps disposal", "Hand hygiene", "Use of PPE"]'::jsonb, 0, '✔ Recapping needles with two hands: Unsafe practice.

Why the other options are wrong:
✘ Hand hygiene: Component.
✘ Use of PPE: Component.
✘ Safe sharps disposal: Component.'),
('GNS 111–221 · Foundation of Nursing', 'All of the following are signs of approaching death EXCEPT', '["Increased appetite and activity", "Changes in breathing", "Reduced consciousness", "Cool mottled extremities"]'::jsonb, 0, '✔ Increased appetite and activity: Not typical.

Why the other options are wrong:
✘ Changes in breathing: Sign.
✘ Cool mottled extremities: Sign.
✘ Reduced consciousness: Sign.'),
('GNS 124 · Microbiology & Infection Control', 'All of the following are Gram-positive organisms EXCEPT', '["Streptococcus pyogenes", "Escherichia coli", "Clostridium tetani", "Staphylococcus aureus"]'::jsonb, 1, '✔ Escherichia coli: Gram-negative.

Why the other options are wrong:
✘ Staphylococcus aureus: Gram-positive.
✘ Streptococcus pyogenes: Gram-positive.
✘ Clostridium tetani: Gram-positive.'),
('GNS 124 · Microbiology & Infection Control', 'Which is NOT a protozoan?', '["Plasmodium falciparum", "Entamoeba histolytica", "Ascaris lumbricoides", "Trichomonas vaginalis"]'::jsonb, 2, '✔ Ascaris lumbricoides: A nematode (worm).

Why the other options are wrong:
✘ Plasmodium falciparum: Protozoan.
✘ Entamoeba histolytica: Protozoan.
✘ Trichomonas vaginalis: Protozoan.'),
('GNS 124 · Microbiology & Infection Control', 'All of the following are methods of sterilisation EXCEPT', '["Ethylene oxide gas", "Washing with soap and water", "Autoclaving", "Dry heat"]'::jsonb, 1, '✔ Washing with soap and water: That is cleaning.

Why the other options are wrong:
✘ Autoclaving: Sterilisation.
✘ Dry heat: Sterilisation.
✘ Ethylene oxide gas: Sterilisation.'),
('GNS 124 · Microbiology & Infection Control', 'Which is NOT a viral infection?', '["Measles", "HIV", "Tuberculosis", "Hepatitis B"]'::jsonb, 2, '✔ Tuberculosis: Bacterial.

Why the other options are wrong:
✘ Measles: Viral.
✘ Hepatitis B: Viral.
✘ HIV: Viral.'),
('GNS 124 · Microbiology & Infection Control', 'All of the following are links in the chain of infection EXCEPT', '["Mode of transmission", "Reservoir", "The nurse''s uniform colour", "Susceptible host"]'::jsonb, 2, '✔ The nurse''s uniform colour: Links are agent, reservoir, portal of exit, mode of transmission, portal of entry and susceptible host.

Why the other options are wrong:
✘ Reservoir: Link.
✘ Mode of transmission: Link.
✘ Susceptible host: Link.'),
('GNS 125–223 · Pharmacology', 'All of the following are antimalarials EXCEPT', '["Artesunate", "Artemether-lumefantrine", "Metronidazole", "Quinine"]'::jsonb, 2, '✔ Metronidazole: Antiprotozoal/antibacterial, not antimalarial.

Why the other options are wrong:
✘ Artemether-lumefantrine: Antimalarial.
✘ Artesunate: Antimalarial.
✘ Quinine: Antimalarial.'),
('GNS 125–223 · Pharmacology', 'Which is NOT a first-line anti-TB drug?', '["Pyrazinamide", "Rifampicin", "Isoniazid", "Amoxicillin"]'::jsonb, 3, '✔ Amoxicillin: Not used for TB.

Why the other options are wrong:
✘ Rifampicin: First-line.
✘ Isoniazid: First-line.
✘ Pyrazinamide: First-line.'),
('GNS 125–223 · Pharmacology', 'All of the following are side effects of opioids EXCEPT', '["Drowsiness", "Diarrhoea", "Respiratory depression", "Nausea"]'::jsonb, 1, '✔ Diarrhoea: Opioids cause constipation.

Why the other options are wrong:
✘ Respiratory depression: Side effect.
✘ Nausea: Side effect.
✘ Drowsiness: Side effect.'),
('GNS 125–223 · Pharmacology', 'Which drug is NOT an antihypertensive?', '["Hydrochlorothiazide", "Amlodipine", "Paracetamol", "Lisinopril"]'::jsonb, 2, '✔ Paracetamol: Analgesic.

Why the other options are wrong:
✘ Amlodipine: Antihypertensive.
✘ Lisinopril: Antihypertensive.
✘ Hydrochlorothiazide: Antihypertensive.'),
('GNS 125–223 · Pharmacology', 'All of the following are oral hypoglycaemic drugs EXCEPT', '["Gliclazide", "Insulin glargine", "Glibenclamide", "Metformin"]'::jsonb, 1, '✔ Insulin glargine: Injected insulin.

Why the other options are wrong:
✘ Metformin: Oral.
✘ Glibenclamide: Oral.
✘ Gliclazide: Oral.'),
('GNS 125–223 · Pharmacology', 'Which is NOT an anticoagulant?', '["Enoxaparin", "Heparin", "Warfarin", "Furosemide"]'::jsonb, 3, '✔ Furosemide: A diuretic.

Why the other options are wrong:
✘ Heparin: Anticoagulant.
✘ Warfarin: Anticoagulant.
✘ Enoxaparin: Anticoagulant.'),
('GNS 125–223 · Pharmacology', 'All of the following require monitoring of blood levels EXCEPT', '["Digoxin", "Lithium", "Paracetamol at normal doses", "Gentamicin"]'::jsonb, 2, '✔ Paracetamol at normal doses: Not routinely monitored.

Why the other options are wrong:
✘ Lithium: Monitored.
✘ Gentamicin: Monitored.
✘ Digoxin: Monitored when toxicity suspected.'),
('GNS 314 · Mental Health Nursing', 'All of the following are symptoms of depression EXCEPT', '["Loss of interest", "Low mood", "Grandiose ideas with reduced need for sleep and high energy", "Poor sleep and appetite"]'::jsonb, 2, '✔ Grandiose ideas with reduced need for sleep and high energy: These suggest mania.

Why the other options are wrong:
✘ Low mood: Symptom.
✘ Loss of interest: Symptom.
✘ Poor sleep and appetite: Symptom.'),
('GNS 314 · Mental Health Nursing', 'Which is NOT a negative symptom of schizophrenia?', '["Auditory hallucinations", "Social withdrawal", "Flat affect", "Poverty of speech"]'::jsonb, 0, '✔ Auditory hallucinations: Positive symptom.

Why the other options are wrong:
✘ Social withdrawal: Negative.
✘ Flat affect: Negative.
✘ Poverty of speech: Negative.'),
('GNS 314 · Mental Health Nursing', 'All of the following are defence mechanisms EXCEPT', '["Projection", "Denial", "Hallucination", "Rationalisation"]'::jsonb, 2, '✔ Hallucination: A perceptual disturbance, not a defence mechanism.

Why the other options are wrong:
✘ Denial: Defence mechanism.
✘ Projection: Defence mechanism.
✘ Rationalisation: Defence mechanism.'),
('GNS 314 · Mental Health Nursing', 'Which is NOT a feature of delirium?', '["Inattention", "Acute onset", "Fluctuating course", "Slow onset over years"]'::jsonb, 3, '✔ Slow onset over years: That fits dementia.

Why the other options are wrong:
✘ Acute onset: Feature.
✘ Fluctuating course: Feature.
✘ Inattention: Feature.'),
('GNS 314 · Mental Health Nursing', 'All of the following are risk factors for suicide EXCEPT', '["Previous suicide attempt", "Substance misuse", "Depression", "Strong social support and access to care"]'::jsonb, 3, '✔ Strong social support and access to care: Protective.

Why the other options are wrong:
✘ Previous suicide attempt: Risk.
✘ Depression: Risk.
✘ Substance misuse: Risk.'),
('GNS 314 · Mental Health Nursing', 'Which is NOT a therapeutic communication technique?', '["Using silence", "Active listening", "Reflecting", "Giving false reassurance"]'::jsonb, 3, '✔ Giving false reassurance: Non-therapeutic.

Why the other options are wrong:
✘ Active listening: Therapeutic.
✘ Reflecting: Therapeutic.
✘ Using silence: Therapeutic.'),
('GST 310 · Management, Ethics & Professional Practice', 'All of the following are functions of management EXCEPT', '["Planning", "Gossiping", "Organising", "Controlling"]'::jsonb, 1, '✔ Gossiping: Functions are planning, organising, staffing, directing and controlling.

Why the other options are wrong:
✘ Planning: Function.
✘ Organising: Function.
✘ Controlling: Function.'),
('GST 310 · Management, Ethics & Professional Practice', 'Which is NOT an element of negligence?', '["The patient''s religion", "Breach of duty", "Harm caused", "Duty of care"]'::jsonb, 0, '✔ The patient''s religion: Elements are duty, breach, causation and harm.

Why the other options are wrong:
✘ Duty of care: Element.
✘ Breach of duty: Element.
✘ Harm caused: Element.'),
('GST 310 · Management, Ethics & Professional Practice', 'All of these are leadership styles EXCEPT', '["Pharmacological", "Laissez-faire", "Democratic", "Autocratic"]'::jsonb, 0, '✔ Pharmacological: Not a leadership style.

Why the other options are wrong:
✘ Autocratic: Style.
✘ Democratic: Style.
✘ Laissez-faire: Style.'),
('GST 310 · Management, Ethics & Professional Practice', 'Which is NOT a requirement for valid consent?', '["Capacity", "Voluntariness", "The patient''s relatives must always sign for a competent adult", "Adequate information"]'::jsonb, 2, '✔ The patient''s relatives must always sign for a competent adult: A competent adult consents for themselves.

Why the other options are wrong:
✘ Capacity: Requirement.
✘ Adequate information: Requirement.
✘ Voluntariness: Requirement.'),
('GNS 110–220 · Anatomy & Physiology', 'All of the following are bones of the upper limb EXCEPT', '["Femur", "Ulna", "Radius", "Humerus"]'::jsonb, 0, '✔ Femur: A bone of the thigh.

Why the other options are wrong:
✘ Humerus: Upper limb.
✘ Radius: Upper limb.
✘ Ulna: Upper limb.'),
('GNS 110–220 · Anatomy & Physiology', 'Which is NOT a function of the kidney?', '["Producing bile", "Producing erythropoietin", "Regulating blood pressure", "Excreting waste"]'::jsonb, 0, '✔ Producing bile: That is the liver.

Why the other options are wrong:
✘ Excreting waste: Function.
✘ Regulating blood pressure: Function.
✘ Producing erythropoietin: Function.'),
('GNS 110–220 · Anatomy & Physiology', 'All of the following are hormones of the anterior pituitary EXCEPT', '["Prolactin", "Oxytocin", "TSH", "Growth hormone"]'::jsonb, 1, '✔ Oxytocin: Released from the posterior pituitary.

Why the other options are wrong:
✘ Growth hormone: Anterior.
✘ TSH: Anterior.
✘ Prolactin: Anterior.'),
('GNS 110–220 · Anatomy & Physiology', 'Which is NOT part of the small intestine?', '["Jejunum", "Ileum", "Caecum", "Duodenum"]'::jsonb, 2, '✔ Caecum: Part of the large intestine.

Why the other options are wrong:
✘ Duodenum: Small intestine.
✘ Jejunum: Small intestine.
✘ Ileum: Small intestine.'),
('GNS 110–220 · Anatomy & Physiology', 'All of the following are functions of blood EXCEPT', '["Transporting oxygen", "Defending against infection", "Clotting", "Producing digestive enzymes"]'::jsonb, 3, '✔ Producing digestive enzymes: Blood transports, protects and regulates.

Why the other options are wrong:
✘ Transporting oxygen: Function.
✘ Clotting: Function.
✘ Defending against infection: Function.'),
('GNS 110–220 · Anatomy & Physiology', 'Which is NOT a part of the brainstem?', '["Pons", "Cerebellum", "Medulla oblongata", "Midbrain"]'::jsonb, 1, '✔ Cerebellum: The brainstem is the midbrain, pons and medulla.

Why the other options are wrong:
✘ Midbrain: Brainstem.
✘ Pons: Brainstem.
✘ Medulla oblongata: Brainstem.'),
('GNS 112/227 · Nutrition & Dietetics', 'All of the following are fat-soluble vitamins EXCEPT', '["Vitamin K", "Vitamin A", "Vitamin C", "Vitamin D"]'::jsonb, 2, '✔ Vitamin C: Water-soluble; the fat-soluble vitamins are A, D, E and K.

Why the other options are wrong:
✘ Vitamin A: Fat-soluble.
✘ Vitamin D: Fat-soluble.
✘ Vitamin K: Fat-soluble.'),
('GNS 112/227 · Nutrition & Dietetics', 'Which is NOT a source of complete (high-quality) protein?', '["Cassava", "Eggs", "Milk", "Fish"]'::jsonb, 0, '✔ Cassava: Very low in protein.

Why the other options are wrong:
✘ Eggs: Complete protein.
✘ Fish: Complete protein.
✘ Milk: Complete protein.'),
('GNS 112/227 · Nutrition & Dietetics', 'All of the following are macronutrients EXCEPT', '["Vitamins", "Proteins", "Carbohydrates", "Fats"]'::jsonb, 0, '✔ Vitamins: Micronutrients.

Why the other options are wrong:
✘ Carbohydrates: Macronutrient.
✘ Proteins: Macronutrient.
✘ Fats: Macronutrient.'),
('GNS 315 · Emergency & Disaster Nursing', 'All of the following are signs of shock EXCEPT', '["Slow strong pulse with warm dry skin in hypovolaemia", "Rapid weak pulse", "Low blood pressure", "Pale clammy skin"]'::jsonb, 0, '✔ Slow strong pulse with warm dry skin in hypovolaemia: Hypovolaemic shock causes fast weak pulse and cold clammy skin.

Why the other options are wrong:
✘ Rapid weak pulse: Sign.
✘ Pale clammy skin: Sign.
✘ Low blood pressure: Sign.'),
('GNS 315 · Emergency & Disaster Nursing', 'Which is NOT appropriate first aid for a burn?', '["Cooling with running water for 20 minutes", "Applying butter or oil", "Covering with cling film", "Removing jewellery"]'::jsonb, 1, '✔ Applying butter or oil: Traps heat and introduces infection.

Why the other options are wrong:
✘ Cooling with running water for 20 minutes: Appropriate.
✘ Removing jewellery: Appropriate.
✘ Covering with cling film: Appropriate.'),
('GNS 315 · Emergency & Disaster Nursing', 'All of the following are phases of the disaster cycle EXCEPT', '["Celebration", "Response", "Recovery", "Preparedness"]'::jsonb, 0, '✔ Celebration: Phases are mitigation, preparedness, response and recovery.

Why the other options are wrong:
✘ Preparedness: Phase.
✘ Response: Phase.
✘ Recovery: Phase.'),
('GNS 315 · Emergency & Disaster Nursing', 'Which is NOT a sign of anaphylaxis?', '["Urticarial rash", "Wheeze", "Swollen lips and tongue", "Slow pulse with high blood pressure"]'::jsonb, 3, '✔ Slow pulse with high blood pressure: Anaphylaxis causes tachycardia and hypotension.

Why the other options are wrong:
✘ Wheeze: Sign.
✘ Swollen lips and tongue: Sign.
✘ Urticarial rash: Sign.'),
('GST 110–321 · General Studies', 'All of the following are input devices EXCEPT', '["Keyboard", "Scanner", "Mouse", "Printer"]'::jsonb, 3, '✔ Printer: Output device.

Why the other options are wrong:
✘ Keyboard: Input.
✘ Mouse: Input.
✘ Scanner: Input.'),
('GST 110–321 · General Studies', 'Which is NOT a measure of central tendency?', '["Mean", "Mode", "Range", "Median"]'::jsonb, 2, '✔ Range: A measure of spread.

Why the other options are wrong:
✘ Mean: Central tendency.
✘ Median: Central tendency.
✘ Mode: Central tendency.'),
('GST 110–321 · General Studies', 'All of the following are ethical principles in research EXCEPT', '["Protection from harm", "Informed consent", "Forcing participation", "Confidentiality"]'::jsonb, 2, '✔ Forcing participation: Participation must be voluntary.

Why the other options are wrong:
✘ Informed consent: Principle.
✘ Confidentiality: Principle.
✘ Protection from harm: Principle.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Endometriosis is', '["A fibroid", "Endometrial-like tissue growing outside the uterus, causing painful periods, pelvic pain and infertility", "Cancer of the cervix", "Infection of the endometrium after delivery"]'::jsonb, 1, '✔ Endometrial-like tissue growing outside the uterus, causing painful periods, pelvic pain and infertility: It responds to hormones each cycle.

Why the other options are wrong:
✘ Infection of the endometrium after delivery: That is endometritis.
✘ Cancer of the cervix: Different.
✘ A fibroid: Different.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Uterovaginal prolapse is most often caused by', '["Too much exercise in childhood", "Infection only", "Weakened pelvic floor support after childbirth and ageing", "Excess oestrogen in young girls"]'::jsonb, 2, '✔ Weakened pelvic floor support after childbirth and ageing: Pelvic floor exercises, pessaries or surgery help.

Why the other options are wrong:
✘ Excess oestrogen in young girls: Not the cause.
✘ Infection only: Not the cause.
✘ Too much exercise in childhood: Not the cause.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Menorrhagia means', '["Painful periods", "Heavy menstrual bleeding", "Absent periods", "Infrequent periods"]'::jsonb, 1, '✔ Heavy menstrual bleeding: It can cause iron deficiency anaemia.

Why the other options are wrong:
✘ Absent periods: Amenorrhoea.
✘ Painful periods: Dysmenorrhoea.
✘ Infrequent periods: Oligomenorrhoea.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Secondary amenorrhoea in a woman of reproductive age should first be investigated with', '["Nothing", "A pregnancy test", "Brain surgery", "A chest X-ray"]'::jsonb, 1, '✔ A pregnancy test: Pregnancy is the commonest cause.

Why the other options are wrong:
✘ Brain surgery: Not first.
✘ A chest X-ray: Not first.
✘ Nothing: Needs investigation.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Polycystic ovary syndrome commonly presents with', '["Irregular periods, excess hair growth, acne and subfertility, often with weight gain", "Heavy regular periods only", "Breast discharge only", "Early menopause only"]'::jsonb, 0, '✔ Irregular periods, excess hair growth, acne and subfertility, often with weight gain: It is linked to insulin resistance.

Why the other options are wrong:
✘ Heavy regular periods only: Not typical.
✘ Early menopause only: Not typical.
✘ Breast discharge only: Not typical.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Bartholin''s abscess presents as', '["A painful swelling at the side of the vaginal opening", "Bleeding from the cervix", "A painless lump in the breast", "A swelling in the groin from hernia"]'::jsonb, 0, '✔ A painful swelling at the side of the vaginal opening: Treated by drainage (marsupialisation) and antibiotics.

Why the other options are wrong:
✘ A painless lump in the breast: Not Bartholin''s.
✘ Bleeding from the cervix: Not Bartholin''s.
✘ A swelling in the groin from hernia: Not Bartholin''s.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Ovarian cancer is often diagnosed late because', '["It is easy to see on the skin", "Early symptoms such as bloating and vague abdominal discomfort are non-specific", "It always causes severe early pain", "It is always found by Pap smear"]'::jsonb, 1, '✔ Early symptoms such as bloating and vague abdominal discomfort are non-specific: Persistent bloating in older women should be investigated.

Why the other options are wrong:
✘ It always causes severe early pain: Not true.
✘ It is easy to see on the skin: Not true.
✘ It is always found by Pap smear: Pap smear screens the cervix.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Postmenopausal bleeding should be', '["Considered a new period", "Investigated promptly to exclude endometrial cancer", "Ignored as normal", "Treated with herbs only"]'::jsonb, 1, '✔ Investigated promptly to exclude endometrial cancer: Any bleeding after menopause is abnormal until proven otherwise.

Why the other options are wrong:
✘ Ignored as normal: Not normal.
✘ Treated with herbs only: Not appropriate.
✘ Considered a new period: Not appropriate.'),
('GNS 122–320 · Medical-Surgical Nursing', 'After a vaginal hysterectomy, the nurse monitors for', '["Hearing loss", "Visual changes", "Hair loss", "Vaginal bleeding, urinary retention and infection"]'::jsonb, 3, '✔ Vaginal bleeding, urinary retention and infection: A vaginal pack and catheter may be in place.

Why the other options are wrong:
✘ Hearing loss: Not relevant.
✘ Visual changes: Not relevant.
✘ Hair loss: Not relevant.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A mammogram is', '["An X-ray of the breast used to screen for and diagnose breast cancer", "An ultrasound of the uterus", "A Pap smear", "A blood test"]'::jsonb, 0, '✔ An X-ray of the breast used to screen for and diagnose breast cancer: Usually offered to women over 40–50.

Why the other options are wrong:
✘ An ultrasound of the uterus: Different.
✘ A blood test: Different.
✘ A Pap smear: Different.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Fibroadenoma of the breast is typically', '["An infection with pus", "A smooth, firm, mobile, painless lump in a young woman (\"breast mouse\")", "A hard fixed lump with skin dimpling in an older woman", "Bloody nipple discharge"]'::jsonb, 1, '✔ A smooth, firm, mobile, painless lump in a young woman ("breast mouse"): It is benign.

Why the other options are wrong:
✘ A hard fixed lump with skin dimpling in an older woman: Suspicious for cancer.
✘ An infection with pus: Abscess.
✘ Bloody nipple discharge: Needs investigation.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Vesicovaginal fistula repair is followed by', '["Fluid restriction", "Immediate removal of the catheter", "Continuous bladder drainage with a catheter for about 2 weeks and high fluid intake", "Heavy lifting"]'::jsonb, 2, '✔ Continuous bladder drainage with a catheter for about 2 weeks and high fluid intake: This protects the repair.

Why the other options are wrong:
✘ Immediate removal of the catheter: Risks breakdown.
✘ Fluid restriction: Concentrated urine and blockage risk.
✘ Heavy lifting: Not advised.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Urethral stricture in men commonly follows', '["Hypertension", "Asthma", "Kidney stones only", "Gonococcal urethritis or urethral injury"]'::jsonb, 3, '✔ Gonococcal urethritis or urethral injury: It causes a poor stream and retention.

Why the other options are wrong:
✘ Kidney stones only: Not the common cause.
✘ Hypertension: Not related.
✘ Asthma: Not related.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Hydrocele is', '["An infection of the testis", "A twisted testis", "A hernia of bowel into the scrotum", "A collection of fluid around the testis causing painless scrotal swelling that transilluminates"]'::jsonb, 3, '✔ A collection of fluid around the testis causing painless scrotal swelling that transilluminates: It is common in infants and often resolves.

Why the other options are wrong:
✘ An infection of the testis: Orchitis.
✘ A hernia of bowel into the scrotum: Inguinal hernia, which does not transilluminate.
✘ A twisted testis: Torsion.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Testicular torsion presents with', '["Itching of the scrotum", "Burning urination only", "Sudden severe testicular pain in a boy or young man, often with vomiting", "Painless swelling over months"]'::jsonb, 2, '✔ Sudden severe testicular pain in a boy or young man, often with vomiting: It is a surgical emergency; the testis can be lost within hours.

Why the other options are wrong:
✘ Painless swelling over months: Not torsion.
✘ Itching of the scrotum: Not torsion.
✘ Burning urination only: Not typical.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Phimosis is', '["Undescended testis", "Urethral opening on the underside", "A tight foreskin that cannot be retracted", "Inflammation of the glans"]'::jsonb, 2, '✔ A tight foreskin that cannot be retracted: Paraphimosis is a retracted foreskin that cannot return.

Why the other options are wrong:
✘ Inflammation of the glans: Balanitis.
✘ Undescended testis: Cryptorchidism.
✘ Urethral opening on the underside: Hypospadias.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Paraphimosis is an emergency because', '["The retracted foreskin constricts the glans, causing swelling and risk of ischaemia", "It causes infertility immediately", "It cures phimosis", "It is always painless"]'::jsonb, 0, '✔ The retracted foreskin constricts the glans, causing swelling and risk of ischaemia: The foreskin must be reduced promptly.

Why the other options are wrong:
✘ It is always painless: It is painful.
✘ It cures phimosis: Not true.
✘ It causes infertility immediately: Not the reason.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Male infertility may be caused by', '["Wearing loose underwear", "Drinking water", "Varicocele, infection (e.g. mumps orchitis), hormonal problems or blocked ducts", "Normal sperm count"]'::jsonb, 2, '✔ Varicocele, infection (e.g. mumps orchitis), hormonal problems or blocked ducts: Semen analysis is the first test.

Why the other options are wrong:
✘ Wearing loose underwear: Not a cause.
✘ Normal sperm count: Not a cause.
✘ Drinking water: Not a cause.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Prostate cancer typically affects', '["Women", "Young boys", "Older men, often with urinary symptoms or bone pain when advanced", "Only smokers"]'::jsonb, 2, '✔ Older men, often with urinary symptoms or bone pain when advanced: PSA and biopsy aid diagnosis.

Why the other options are wrong:
✘ Young boys: Rare.
✘ Women: Women have no prostate.
✘ Only smokers: Not limited.'),
('GNS 122–320 · Medical-Surgical Nursing', 'After circumcision of a baby, the nurse teaches parents to', '["Bandage tightly for days", "Ignore bleeding", "Watch for bleeding, keep the area clean, and check that the baby passes urine", "Apply herbs to the wound"]'::jsonb, 2, '✔ Watch for bleeding, keep the area clean, and check that the baby passes urine: Report bleeding that does not stop.

Why the other options are wrong:
✘ Apply herbs to the wound: Infection risk.
✘ Ignore bleeding: Must watch.
✘ Bandage tightly for days: Risks urinary obstruction.'),
('Midwifery · Reproductive Anatomy & Physiology', 'The length of the normal menstrual cycle is usually', '["60–90 days", "Exactly 30 days in all women", "7 days", "21–35 days, averaging 28 days"]'::jsonb, 3, '✔ 21–35 days, averaging 28 days: Ovulation occurs about 14 days before the next period.

Why the other options are wrong:
✘ 7 days: Too short.
✘ 60–90 days: Too long.
✘ Exactly 30 days in all women: Varies.'),
('Midwifery · Reproductive Anatomy & Physiology', 'The proliferative phase of the menstrual cycle is driven by', '["Insulin", "Oestrogen from developing follicles", "Progesterone", "Prolactin"]'::jsonb, 1, '✔ Oestrogen from developing follicles: The endometrium thickens.

Why the other options are wrong:
✘ Progesterone: Drives the secretory phase.
✘ Prolactin: Not the driver.
✘ Insulin: Not related.'),
('Midwifery · Reproductive Anatomy & Physiology', 'The fallopian tube''s widest part, where fertilisation usually occurs, is the', '["Isthmus", "Interstitial part", "Ampulla", "Fimbriae"]'::jsonb, 2, '✔ Ampulla: The isthmus is narrower and joins the uterus.

Why the other options are wrong:
✘ Isthmus: Narrow part.
✘ Interstitial part: Within the uterine wall.
✘ Fimbriae: Finger-like ends near the ovary.'),
('Midwifery · Reproductive Anatomy & Physiology', 'The pouch of Douglas lies between the', '["Kidney and liver", "Uterus and rectum", "Bladder and uterus", "Ovary and tube"]'::jsonb, 1, '✔ Uterus and rectum: Blood or pus collects there; it can be reached through the posterior fornix.

Why the other options are wrong:
✘ Bladder and uterus: That is the uterovesical pouch.
✘ Kidney and liver: Not the location.
✘ Ovary and tube: Not the location.'),
('Midwifery · Reproductive Anatomy & Physiology', 'The perineal body is important in midwifery because', '["It supports the pelvic floor and is the area that tears or is cut in episiotomy", "It forms the placenta", "It produces hormones", "It contains the ovaries"]'::jsonb, 0, '✔ It supports the pelvic floor and is the area that tears or is cut in episiotomy: Careful repair preserves function.

Why the other options are wrong:
✘ It produces hormones: Not its role.
✘ It contains the ovaries: Not true.
✘ It forms the placenta: Not true.'),
('Midwifery · Reproductive Anatomy & Physiology', 'The levator ani muscle forms most of the', '["Uterine wall", "Pelvic floor", "Diaphragm", "Abdominal wall"]'::jsonb, 1, '✔ Pelvic floor: It supports the pelvic organs.

Why the other options are wrong:
✘ Abdominal wall: Not the location.
✘ Diaphragm: Different.
✘ Uterine wall: Different.'),
('Midwifery · Reproductive Anatomy & Physiology', 'The mature (Graafian) follicle releases the ovum at', '["Menstruation", "Fertilisation", "Implantation", "Ovulation"]'::jsonb, 3, '✔ Ovulation: The empty follicle becomes the corpus luteum.

Why the other options are wrong:
✘ Menstruation: Not ovulation.
✘ Fertilisation: Later.
✘ Implantation: Later.'),
('Midwifery · Reproductive Anatomy & Physiology', 'Implantation of the blastocyst usually occurs about', '["6 weeks after fertilisation", "6–10 days after fertilisation", "1 hour after fertilisation", "At ovulation"]'::jsonb, 1, '✔ 6–10 days after fertilisation: It embeds in the endometrium (decidua).

Why the other options are wrong:
✘ 1 hour after fertilisation: Too early.
✘ 6 weeks after fertilisation: Too late.
✘ At ovulation: Before fertilisation.'),
('Midwifery · Reproductive Anatomy & Physiology', 'The decidua is', '["The endometrium of pregnancy", "The fetal membrane", "The cervix", "The umbilical cord"]'::jsonb, 0, '✔ The endometrium of pregnancy: It is shed after birth as part of the lochia.

Why the other options are wrong:
✘ The fetal membrane: The amnion and chorion are fetal membranes.
✘ The umbilical cord: Different.
✘ The cervix: Different.'),
('Midwifery · Reproductive Anatomy & Physiology', 'Wharton''s jelly protects the', '["Umbilical vessels from compression", "Fetal brain", "Uterus from rupture", "Placenta from infection"]'::jsonb, 0, '✔ Umbilical vessels from compression: It surrounds the cord vessels.

Why the other options are wrong:
✘ Fetal brain: Not its role.
✘ Placenta from infection: Not its role.
✘ Uterus from rupture: Not its role.'),
('Midwifery · Labour & Delivery', 'The cardinal movements of a normal vertex delivery begin with', '["External rotation first", "Expulsion first", "Descent and flexion, followed by internal rotation, extension, restitution, external rotation and expulsion", "Extension first"]'::jsonb, 2, '✔ Descent and flexion, followed by internal rotation, extension, restitution, external rotation and expulsion: This allows the smallest diameters to pass.

Why the other options are wrong:
✘ Extension first: Extension comes when the head reaches the perineum.
✘ External rotation first: Later.
✘ Expulsion first: Last.'),
('Midwifery · Labour & Delivery', 'In a normal left occipito-anterior labour, internal rotation turns the occiput', '["One-eighth of a circle forward to lie under the symphysis pubis", "Three-eighths backwards", "Not at all", "Half a circle"]'::jsonb, 0, '✔ One-eighth of a circle forward to lie under the symphysis pubis: The head then delivers by extension.

Why the other options are wrong:
✘ Three-eighths backwards: Not normal.
✘ Not at all: It rotates.
✘ Half a circle: Too much.'),
('Midwifery · Labour & Delivery', 'The head is born in a vertex presentation by', '["Rotation only", "Flexion", "Extension", "Lateral flexion"]'::jsonb, 2, '✔ Extension: The occiput escapes under the symphysis, then the sinciput, face and chin sweep the perineum.

Why the other options are wrong:
✘ Flexion: That is face presentation.
✘ Lateral flexion: Body.
✘ Rotation only: Not the movement.'),
('Midwifery · Labour & Delivery', 'Restitution after the birth of the head means', '["The placenta separates", "The baby breathes", "The head turns back to realign with the shoulders", "The uterus contracts"]'::jsonb, 2, '✔ The head turns back to realign with the shoulders: It shows the original position of the back.

Why the other options are wrong:
✘ The placenta separates: Different.
✘ The uterus contracts: Different.
✘ The baby breathes: Different.'),
('Midwifery · Labour & Delivery', 'Persistent occipito-posterior position causes', '["No backache", "Prolonged labour with severe backache", "Faster labour", "Face presentation always"]'::jsonb, 1, '✔ Prolonged labour with severe backache: It may need rotation or assisted delivery.

Why the other options are wrong:
✘ Faster labour: Usually slower.
✘ No backache: Backache is typical.
✘ Face presentation always: Not always.'),
('Midwifery · Labour & Delivery', 'A brow presentation in a term baby of normal size usually requires', '["Waiting for a week", "Vacuum extraction", "Normal vaginal delivery", "Caesarean section"]'::jsonb, 3, '✔ Caesarean section: The mento-vertical diameter (13.5 cm) is too large.

Why the other options are wrong:
✘ Normal vaginal delivery: Usually impossible.
✘ Vacuum extraction: Not appropriate.
✘ Waiting for a week: Not appropriate.'),
('Midwifery · Labour & Delivery', 'Transverse lie in labour requires', '["Vaginal delivery with pushing", "Caesarean section (unless version is safely possible)", "Fundal pressure", "Ignoring it"]'::jsonb, 1, '✔ Caesarean section (unless version is safely possible): Vaginal birth is impossible and risks shoulder presentation and rupture.

Why the other options are wrong:
✘ Vaginal delivery with pushing: Impossible.
✘ Fundal pressure: Dangerous.
✘ Ignoring it: Dangerous.'),
('Midwifery · Labour & Delivery', 'Vacuum extraction requires', '["A face presentation", "A cervix of 3 cm", "Full dilatation, ruptured membranes, engaged head and cephalic presentation", "A floating head"]'::jsonb, 2, '✔ Full dilatation, ruptured membranes, engaged head and cephalic presentation: It is not used in face presentation or very preterm babies.

Why the other options are wrong:
✘ A cervix of 3 cm: Not dilated enough.
✘ A face presentation: Contraindicated.
✘ A floating head: Not engaged.'),
('Midwifery · Labour & Delivery', 'After forceps delivery, the newborn is examined for', '["Facial bruising, facial nerve palsy and skull injury", "Hearing loss caused by forceps always", "Clubfoot caused by forceps", "Cleft palate caused by forceps"]'::jsonb, 0, '✔ Facial bruising, facial nerve palsy and skull injury: Explain marks to the parents.

Why the other options are wrong:
✘ Cleft palate caused by forceps: Not caused by forceps.
✘ Clubfoot caused by forceps: Not caused by forceps.
✘ Hearing loss caused by forceps always: Not typical.'),
('Midwifery · Obstetric Emergencies', 'Amniotic fluid embolism presents suddenly with', '["Breathlessness, collapse, hypotension and bleeding from DIC during or soon after labour", "Breast pain", "Mild headache only", "Slow labour only"]'::jsonb, 0, '✔ Breathlessness, collapse, hypotension and bleeding from DIC during or soon after labour: It is rare and often fatal; resuscitate immediately.

Why the other options are wrong:
✘ Mild headache only: Not typical.
✘ Slow labour only: Not typical.
✘ Breast pain: Not typical.'),
('Midwifery · Obstetric Emergencies', 'Maternal collapse in late pregnancy requires manual displacement of the uterus to the left because', '["It speeds labour", "It is a religious custom", "It reduces bleeding from the cervix", "Aortocaval compression by the uterus reduces venous return and cardiac output"]'::jsonb, 3, '✔ Aortocaval compression by the uterus reduces venous return and cardiac output: It improves resuscitation.

Why the other options are wrong:
✘ It speeds labour: Not the reason.
✘ It reduces bleeding from the cervix: Not the reason.
✘ It is a religious custom: Not the reason.'),
('Midwifery · Obstetric Emergencies', 'Perimortem caesarean section in maternal cardiac arrest after 20 weeks should be considered within', '["4 minutes of arrest, aiming to deliver by 5 minutes", "1 hour", "24 hours", "Never"]'::jsonb, 0, '✔ 4 minutes of arrest, aiming to deliver by 5 minutes: It helps maternal resuscitation.

Why the other options are wrong:
✘ 1 hour: Too late.
✘ 24 hours: Far too late.
✘ Never: It is recommended.'),
('Midwifery · Obstetric Emergencies', 'Obstetric shock out of proportion to visible blood loss suggests', '["Anxiety", "Concealed haemorrhage (e.g. abruption) or uterine inversion or rupture", "Dehydration only", "Normal delivery"]'::jsonb, 1, '✔ Concealed haemorrhage (e.g. abruption) or uterine inversion or rupture: Assess urgently.

Why the other options are wrong:
✘ Normal delivery: Not normal.
✘ Dehydration only: Must exclude bleeding.
✘ Anxiety: Not consistent.'),
('Midwifery · Obstetric Emergencies', 'The non-pneumatic anti-shock garment (NASG) is used to', '["Warm the baby", "Stabilise women with PPH and shock while awaiting definitive treatment", "Treat breast engorgement", "Induce labour"]'::jsonb, 1, '✔ Stabilise women with PPH and shock while awaiting definitive treatment: It compresses the lower body and returns blood to vital organs.

Why the other options are wrong:
✘ Treat breast engorgement: Not used.
✘ Induce labour: Not used.
✘ Warm the baby: Not used.'),
('GNS 122–320 · Medical-Surgical Nursing', 'The normal white blood cell count in adults is about', '["4–11 × 10⁹ per litre", "40–110 × 10⁹ per litre", "150–400 × 10⁹ per litre", "0.4–1.1 × 10⁹ per litre"]'::jsonb, 0, '✔ 4–11 × 10⁹ per litre: A high count (leucocytosis) suggests infection or leukaemia; a low count (leucopenia) raises infection risk.

Why the other options are wrong:
✘ 40–110 × 10⁹ per litre: Far too high.
✘ 0.4–1.1 × 10⁹ per litre: Far too low.
✘ 150–400 × 10⁹ per litre: That is the platelet range.'),
('GNS 122–320 · Medical-Surgical Nursing', 'The normal platelet count is about', '["1000–2000 × 10⁹ per litre", "4–11 × 10⁹ per litre", "10–20 × 10⁹ per litre", "150–400 × 10⁹ per litre"]'::jsonb, 3, '✔ 150–400 × 10⁹ per litre: Below 50 increases bleeding risk.

Why the other options are wrong:
✘ 4–11 × 10⁹ per litre: White cell range.
✘ 1000–2000 × 10⁹ per litre: Too high.
✘ 10–20 × 10⁹ per litre: Severe thrombocytopenia.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Packed cell volume (haematocrit) measures', '["The percentage of blood made up of red cells", "Clotting time", "The number of white cells", "Blood glucose"]'::jsonb, 0, '✔ The percentage of blood made up of red cells: It rises in dehydration and falls in anaemia.

Why the other options are wrong:
✘ The number of white cells: Not PCV.
✘ Blood glucose: Not PCV.
✘ Clotting time: Not PCV.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Erythrocyte sedimentation rate (ESR) is raised in', '["Hypoglycaemia", "Normal health only", "Only dehydration", "Inflammation, infection, cancer and pregnancy"]'::jsonb, 3, '✔ Inflammation, infection, cancer and pregnancy: It is non-specific.

Why the other options are wrong:
✘ Only dehydration: Not specific.
✘ Normal health only: It is raised in disease.
✘ Hypoglycaemia: Not related.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Haemoglobin electrophoresis is used to diagnose', '["Sickle cell disease and other haemoglobin disorders", "Malaria", "Diabetes", "Typhoid"]'::jsonb, 0, '✔ Sickle cell disease and other haemoglobin disorders: It shows AA, AS, SS or SC genotype.

Why the other options are wrong:
✘ Malaria: Blood film or RDT.
✘ Diabetes: Glucose tests.
✘ Typhoid: Culture.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Two people with genotype AS planning to marry should receive', '["No information", "Advice that all their children will be SS", "Advice that it does not matter", "Genetic counselling about a 1 in 4 chance of an SS child in each pregnancy"]'::jsonb, 3, '✔ Genetic counselling about a 1 in 4 chance of an SS child in each pregnancy: Premarital genotype testing helps informed choices.

Why the other options are wrong:
✘ No information: They have the right to know.
✘ Advice that all their children will be SS: Not true.
✘ Advice that it does not matter: It matters.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Hydroxyurea in sickle cell disease', '["Is an antibiotic", "Cures the disease", "Causes more crises", "Increases fetal haemoglobin and reduces crises"]'::jsonb, 3, '✔ Increases fetal haemoglobin and reduces crises: Blood counts are monitored.

Why the other options are wrong:
✘ Cures the disease: Not a cure.
✘ Causes more crises: It reduces them.
✘ Is an antibiotic: Not an antibiotic.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Vitamin B12 deficiency can cause', '["Haemolysis only", "Increased platelets", "Megaloblastic anaemia and neurological damage such as numbness and unsteady gait", "Microcytic anaemia"]'::jsonb, 2, '✔ Megaloblastic anaemia and neurological damage such as numbness and unsteady gait: Treated with B12 injections.

Why the other options are wrong:
✘ Microcytic anaemia: Iron deficiency.
✘ Haemolysis only: Not typical.
✘ Increased platelets: Not typical.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Serum creatinine is mainly used to assess', '["Thyroid function", "Blood glucose", "Liver function", "Kidney function"]'::jsonb, 3, '✔ Kidney function: It rises when GFR falls.

Why the other options are wrong:
✘ Liver function: Liver enzymes are used.
✘ Blood glucose: Not creatinine.
✘ Thyroid function: TSH and T4.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Liver function tests include', '["Bilirubin, ALT, AST, ALP and albumin", "TSH", "Troponin", "Creatinine only"]'::jsonb, 0, '✔ Bilirubin, ALT, AST, ALP and albumin: They help assess liver damage and function.

Why the other options are wrong:
✘ Creatinine only: Kidney.
✘ Troponin: Heart.
✘ TSH: Thyroid.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A raised serum urea with normal creatinine may indicate', '["Dehydration or upper GI bleeding", "Kidney failure always", "Normal results", "Hypothyroidism"]'::jsonb, 0, '✔ Dehydration or upper GI bleeding: Blood in the gut is digested to urea.

Why the other options are wrong:
✘ Kidney failure always: Creatinine would also rise.
✘ Hypothyroidism: Not typical.
✘ Normal results: Urea is raised.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Urinalysis showing nitrites and leucocytes suggests', '["Liver disease", "Normal urine", "Diabetes", "Urinary tract infection"]'::jsonb, 3, '✔ Urinary tract infection: Confirm with culture if needed.

Why the other options are wrong:
✘ Diabetes: Glucose would be present.
✘ Liver disease: Bilirubin would be present.
✘ Normal urine: Not normal.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Glucose and ketones in the urine of an ill diabetic suggest', '["Normal results", "Kidney stones", "Urinary infection only", "Diabetic ketoacidosis may be developing"]'::jsonb, 3, '✔ Diabetic ketoacidosis may be developing: Check blood glucose and ketones.

Why the other options are wrong:
✘ Normal results: Not normal.
✘ Urinary infection only: Not the main concern.
✘ Kidney stones: Not related.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Bence Jones protein in urine is associated with', '["Pregnancy", "Diabetes", "UTI", "Multiple myeloma"]'::jsonb, 3, '✔ Multiple myeloma: A cancer of plasma cells.

Why the other options are wrong:
✘ Diabetes: Not related.
✘ UTI: Not related.
✘ Pregnancy: Not related.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Multiple myeloma commonly causes', '["Itchy eyes", "Bone pain, anaemia, kidney problems and high calcium", "Hair growth", "Weight gain only"]'::jsonb, 1, '✔ Bone pain, anaemia, kidney problems and high calcium: It affects older adults.

Why the other options are wrong:
✘ Weight gain only: Not typical.
✘ Itchy eyes: Not typical.
✘ Hair growth: Not typical.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Thalassaemia major patients on regular transfusions need', '["Iron chelation therapy (e.g. desferrioxamine)", "No monitoring", "Iron supplements", "Vitamin K only"]'::jsonb, 0, '✔ Iron chelation therapy (e.g. desferrioxamine): Repeated transfusion causes iron overload.

Why the other options are wrong:
✘ Iron supplements: Worsens overload.
✘ No monitoring: Needs monitoring.
✘ Vitamin K only: Not the issue.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A patient with a splenectomy should receive', '["No vaccines", "Vaccines against pneumococcus, meningococcus and Haemophilus influenzae, and prompt treatment of fever", "Only BCG", "Live vaccines only"]'::jsonb, 1, '✔ Vaccines against pneumococcus, meningococcus and Haemophilus influenzae, and prompt treatment of fever: They are at risk of overwhelming infection.

Why the other options are wrong:
✘ No vaccines: At risk.
✘ Only BCG: Not enough.
✘ Live vaccines only: Not the specific need.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Lymphoedema after cancer treatment is managed by', '["Ignoring it", "Tight jewellery on the arm", "Blood pressure on that arm", "Skin care, compression garments, exercises and manual lymph drainage"]'::jsonb, 3, '✔ Skin care, compression garments, exercises and manual lymph drainage: It is chronic but can be controlled.

Why the other options are wrong:
✘ Tight jewellery on the arm: Worsens.
✘ Blood pressure on that arm: Avoid.
✘ Ignoring it: Worsens.'),
('GNS 122–320 · Medical-Surgical Nursing', 'The antibody test ELISA for HIV is used for', '["Measuring viral load", "Counting CD4 cells", "Screening, with positive results confirmed by another test per national algorithm", "Diagnosing malaria"]'::jsonb, 2, '✔ Screening, with positive results confirmed by another test per national algorithm: Testing follows counselling and consent.

Why the other options are wrong:
✘ Measuring viral load: That is PCR.
✘ Counting CD4 cells: Different test.
✘ Diagnosing malaria: Different test.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Early infant HIV diagnosis uses', '["Antibody tests at birth", "Chest X-ray", "Blood glucose", "DNA PCR testing, because maternal antibodies remain in the baby for up to 18 months"]'::jsonb, 3, '✔ DNA PCR testing, because maternal antibodies remain in the baby for up to 18 months: Antibody tests are unreliable in young infants.

Why the other options are wrong:
✘ Antibody tests at birth: Show maternal antibodies.
✘ Chest X-ray: Not diagnostic.
✘ Blood glucose: Not relevant.'),
('GNS 110–220 · Anatomy & Physiology', 'The normal resting membrane potential of a nerve cell is about', '["−70 mV", "+70 mV", "−700 mV", "0 mV"]'::jsonb, 0, '✔ −70 mV: Depolarisation triggers an action potential.

Why the other options are wrong:
✘ +70 mV: Not resting.
✘ 0 mV: Not resting.
✘ −700 mV: Not realistic.'),
('GNS 110–220 · Anatomy & Physiology', 'The neurotransmitter at the neuromuscular junction is', '["Dopamine", "Adrenaline", "Acetylcholine", "Insulin"]'::jsonb, 2, '✔ Acetylcholine: It triggers skeletal muscle contraction.

Why the other options are wrong:
✘ Dopamine: Brain transmitter.
✘ Insulin: A hormone.
✘ Adrenaline: Sympathetic transmitter.'),
('GNS 110–220 · Anatomy & Physiology', 'Synovial fluid in joints', '["Digests food", "Makes bone", "Carries oxygen in blood", "Lubricates and nourishes the joint cartilage"]'::jsonb, 3, '✔ Lubricates and nourishes the joint cartilage: It reduces friction.

Why the other options are wrong:
✘ Carries oxygen in blood: Not its role.
✘ Makes bone: Not its role.
✘ Digests food: Not its role.'),
('GNS 110–220 · Anatomy & Physiology', 'Vitamin D is activated to its final active form in the', '["Spleen", "Skin only", "Stomach", "Kidney"]'::jsonb, 3, '✔ Kidney: The liver makes the intermediate form.

Why the other options are wrong:
✘ Skin only: Skin makes the precursor.
✘ Stomach: Not the site.
✘ Spleen: Not the site.'),
('GNS 123–313 · Primary Health Care & Community Health', 'The Basic Health Care Provision Fund in Nigeria (from the National Health Act 2014) aims to', '["Build private hospitals", "Fund a basic minimum package of health services, especially through PHC", "Pay doctors'' salaries only", "Fund military hospitals only"]'::jsonb, 1, '✔ Fund a basic minimum package of health services, especially through PHC: It improves access for the poor.

Why the other options are wrong:
✘ Pay doctors'' salaries only: Not its aim.
✘ Build private hospitals: Not its aim.
✘ Fund military hospitals only: Not its aim.'),
('GNS 123–313 · Primary Health Care & Community Health', 'The minimum package of health services at a PHC centre includes', '["Open-heart surgery", "Maternal and child health, immunisation, family planning, treatment of common illnesses, health education and referral", "Organ transplantation", "Radiotherapy"]'::jsonb, 1, '✔ Maternal and child health, immunisation, family planning, treatment of common illnesses, health education and referral: Defined by NPHCDA.

Why the other options are wrong:
✘ Open-heart surgery: Tertiary care.
✘ Organ transplantation: Tertiary care.
✘ Radiotherapy: Tertiary care.'),
('GNS 123–313 · Primary Health Care & Community Health', 'Community-based distribution of family planning commodities means', '["Only hospitals give contraception", "Banning contraception", "Trained community agents provide methods such as condoms and pills in the community", "Selling drugs without training"]'::jsonb, 2, '✔ Trained community agents provide methods such as condoms and pills in the community: It improves access.

Why the other options are wrong:
✘ Only hospitals give contraception: Not the meaning.
✘ Selling drugs without training: Not the meaning.
✘ Banning contraception: Opposite.'),
('GNS 123–313 · Primary Health Care & Community Health', 'Mobile clinics and outreach services are useful for', '["Reaching hard-to-reach communities with immunisation and other services", "Replacing all fixed facilities", "Serving only city centres", "Performing major surgery"]'::jsonb, 0, '✔ Reaching hard-to-reach communities with immunisation and other services: They improve coverage.

Why the other options are wrong:
✘ Replacing all fixed facilities: They complement them.
✘ Serving only city centres: They target remote areas.
✘ Performing major surgery: Not suitable.'),
('GNS 123–313 · Primary Health Care & Community Health', 'A health management information system (HMIS) such as DHIS2 is used to', '["Diagnose individual patients", "Store drugs", "Collect, report and analyse routine health data for planning", "Pay staff salaries only"]'::jsonb, 2, '✔ Collect, report and analyse routine health data for planning: Accurate data guides decisions.

Why the other options are wrong:
✘ Diagnose individual patients: Not its role.
✘ Store drugs: Not its role.
✘ Pay staff salaries only: Not its role.'),
('GNS 123–313 · Primary Health Care & Community Health', 'The Expanded Programme on Immunization cold chain in a health facility requires temperature recording', '["Only when the fridge breaks", "Twice daily, with the records kept and checked", "Once a year", "Never"]'::jsonb, 1, '✔ Twice daily, with the records kept and checked: Out-of-range temperatures must be reported.

Why the other options are wrong:
✘ Once a year: Too infrequent.
✘ Never: Required.
✘ Only when the fridge breaks: Too late.'),
('GNS 123–313 · Primary Health Care & Community Health', 'Supplementary immunisation activities (campaigns) aim to', '["Give antibiotics", "Vaccinate only adults", "Replace routine immunisation", "Reach children missed by routine services and boost population immunity quickly"]'::jsonb, 3, '✔ Reach children missed by routine services and boost population immunity quickly: For example, polio and measles campaigns.

Why the other options are wrong:
✘ Replace routine immunisation: They supplement it.
✘ Vaccinate only adults: Children are the target.
✘ Give antibiotics: Not immunisation.'),
('GNS 123–313 · Primary Health Care & Community Health', 'The main nutrition problems among young children in Nigeria are', '["Only obesity", "Stunting, wasting, underweight and micronutrient deficiencies", "Only vitamin C deficiency", "None"]'::jsonb, 1, '✔ Stunting, wasting, underweight and micronutrient deficiencies: Many children are stunted.

Why the other options are wrong:
✘ Only obesity: Overweight is rising but undernutrition is common.
✘ Only vitamin C deficiency: Not the main problem.
✘ None: Malnutrition is common.'),
('GNS 111–221 · Foundation of Nursing', 'A good admission interview environment is', '["Standing over the patient with arms folded", "With a television loud", "Private, quiet and unhurried, with the nurse sitting at eye level", "A busy corridor"]'::jsonb, 2, '✔ Private, quiet and unhurried, with the nurse sitting at eye level: This encourages open communication.

Why the other options are wrong:
✘ A busy corridor: Lacks privacy.
✘ Standing over the patient with arms folded: Intimidating.
✘ With a television loud: Distracting.'),
('GNS 111–221 · Foundation of Nursing', 'Closed questions are useful to', '["Obtain specific facts quickly, such as \"Do you have any allergies?\"", "Explore feelings in depth", "Avoid getting information", "Start every conversation"]'::jsonb, 0, '✔ Obtain specific facts quickly, such as "Do you have any allergies?": Open questions explore feelings.

Why the other options are wrong:
✘ Explore feelings in depth: Open questions do this.
✘ Avoid getting information: Not the purpose.
✘ Start every conversation: Open questions are better openers.'),
('GNS 111–221 · Foundation of Nursing', 'An open question is', '["\"Did you sleep?\"", "\"How have you been feeling since the operation?\"", "\"Are you in pain?\"", "\"Is your name Ada?\""]'::jsonb, 1, '✔ "How have you been feeling since the operation?": It invites a detailed answer.

Why the other options are wrong:
✘ "Are you in pain?": Closed.
✘ "Did you sleep?": Closed.
✘ "Is your name Ada?": Closed.'),
('GNS 111–221 · Foundation of Nursing', 'Touch as a communication tool should be', '["Used to hurry patients", "Used on all patients regardless of preference", "Never used", "Used appropriately with consent and respect for culture"]'::jsonb, 3, '✔ Used appropriately with consent and respect for culture: It can comfort, but some patients dislike it.

Why the other options are wrong:
✘ Used on all patients regardless of preference: Not respectful.
✘ Never used: It can be therapeutic.
✘ Used to hurry patients: Not appropriate.'),
('GNS 111–221 · Foundation of Nursing', 'A nurse''s uniform and appearance matter because', '["Long nails look professional", "Jewellery protects from germs", "They affect infection control and patients'' confidence", "They are only fashion"]'::jsonb, 2, '✔ They affect infection control and patients'' confidence: Short nails, tied hair and minimal jewellery are standard.

Why the other options are wrong:
✘ They are only fashion: Not the reason.
✘ Long nails look professional: Harbour germs.
✘ Jewellery protects from germs: Harbours germs.'),
('GNS 314 · Mental Health Nursing', 'Stigma reduction for mental illness in the community includes', '["Education, contact with people with lived experience, and inclusive services", "Laughing at patients", "Hiding patients at home", "Chaining patients at prayer camps"]'::jsonb, 0, '✔ Education, contact with people with lived experience, and inclusive services: These change attitudes.

Why the other options are wrong:
✘ Chaining patients at prayer camps: Abusive.
✘ Hiding patients at home: Increases stigma.
✘ Laughing at patients: Harmful.'),
('GNS 314 · Mental Health Nursing', 'The mhGAP programme by WHO helps', '["Ban mental health services", "Only psychiatrists in big hospitals", "Non-specialist health workers identify and manage priority mental, neurological and substance-use conditions", "Treat only physical illness"]'::jsonb, 2, '✔ Non-specialist health workers identify and manage priority mental, neurological and substance-use conditions: It scales up care in primary settings.

Why the other options are wrong:
✘ Only psychiatrists in big hospitals: It targets non-specialists.
✘ Ban mental health services: Opposite.
✘ Treat only physical illness: It covers mental health.'),
('GNS 314 · Mental Health Nursing', 'Postnatal depression screening can use the', '["Braden scale", "Edinburgh Postnatal Depression Scale", "Apgar score", "Glasgow Coma Scale"]'::jsonb, 1, '✔ Edinburgh Postnatal Depression Scale: A simple 10-item questionnaire.

Why the other options are wrong:
✘ Glasgow Coma Scale: Consciousness.
✘ Apgar score: Newborn.
✘ Braden scale: Pressure ulcers.'),
('GNS 314 · Mental Health Nursing', 'A child with intellectual disability needs', '["Early assessment, special education support, family support and health care", "Punishment for slow learning", "Hiding at home", "Exclusion from school"]'::jsonb, 0, '✔ Early assessment, special education support, family support and health care: Strengths are developed.

Why the other options are wrong:
✘ Exclusion from school: Harmful.
✘ Hiding at home: Harmful.
✘ Punishment for slow learning: Harmful.'),
('GNS 314 · Mental Health Nursing', 'Grief that is prolonged and prevents normal functioning for many months is called', '["Anticipatory grief", "Normal grief", "Mania", "Complicated (prolonged) grief"]'::jsonb, 3, '✔ Complicated (prolonged) grief: It may need counselling or therapy.

Why the other options are wrong:
✘ Normal grief: Normal grief eases with time.
✘ Anticipatory grief: Grief before an expected loss.
✘ Mania: Different.'),
('GST 110–321 · General Studies', 'Cloud storage means', '["Printing files", "Storing files on a floppy disk", "Weather forecasting", "Saving files on remote internet servers that can be accessed from different devices"]'::jsonb, 3, '✔ Saving files on remote internet servers that can be accessed from different devices: Patient data must only be stored on approved secure systems.

Why the other options are wrong:
✘ Storing files on a floppy disk: Not cloud.
✘ Printing files: Not cloud.
✘ Weather forecasting: Not the meaning.'),
('GST 110–321 · General Studies', 'Two-factor authentication improves security by', '["Requiring a second proof of identity such as a code sent to the phone, in addition to the password", "Sharing your code with friends", "Removing passwords", "Using two passwords written on paper"]'::jsonb, 0, '✔ Requiring a second proof of identity such as a code sent to the phone, in addition to the password: Never share these codes.

Why the other options are wrong:
✘ Using two passwords written on paper: Not the meaning.
✘ Removing passwords: Less secure.
✘ Sharing your code with friends: Unsafe.'),
('GST 110–321 · General Studies', 'A mean of 70 with a standard deviation of 2 compared with a mean of 70 and SD of 15 shows that the first data set is', '["Larger in mean", "More spread out", "Wrong", "More tightly clustered around the mean"]'::jsonb, 3, '✔ More tightly clustered around the mean: Smaller SD means less spread.

Why the other options are wrong:
✘ More spread out: Opposite.
✘ Larger in mean: The means are equal.
✘ Wrong: Not wrong.'),
('GST 110–321 · General Studies', 'Correlation between two variables means', '["One definitely causes the other", "They are unrelated", "They are identical", "They change together, but this does not prove that one causes the other"]'::jsonb, 3, '✔ They change together, but this does not prove that one causes the other: Correlation is not causation.

Why the other options are wrong:
✘ One definitely causes the other: Not proven.
✘ They are identical: Not the meaning.
✘ They are unrelated: Correlation shows a relationship.'),
('GST 110–321 · General Studies', 'A literature search for evidence-based practice should use', '["Random websites without checking", "Only old textbooks", "Reliable databases and journals, with clear keywords and recent high-quality studies", "Rumours on social media"]'::jsonb, 2, '✔ Reliable databases and journals, with clear keywords and recent high-quality studies: For example, PubMed and the Cochrane Library.

Why the other options are wrong:
✘ Rumours on social media: Not reliable.
✘ Only old textbooks: May be outdated.
✘ Random websites without checking: Unreliable.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A hernia appearing through a previous surgical scar is called', '["A femoral hernia", "An incisional hernia", "An inguinal hernia", "A hiatus hernia"]'::jsonb, 1, '✔ An incisional hernia: Risk factors include wound infection, obesity and coughing.

Why the other options are wrong:
✘ An inguinal hernia: In the groin.
✘ A femoral hernia: Below the inguinal ligament.
✘ A hiatus hernia: Through the diaphragm.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A femoral hernia is more common in', '["Children only", "Nobody", "Women, and has a high risk of strangulation", "Men only"]'::jsonb, 2, '✔ Women, and has a high risk of strangulation: It lies below and lateral to the pubic tubercle.

Why the other options are wrong:
✘ Children only: Not typical.
✘ Men only: Inguinal hernia is commoner in men.
✘ Nobody: It occurs.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Thyroglossal cyst presents as', '["A swelling of the parotid", "A lateral neck lump that does not move", "A midline neck swelling that moves up when the tongue is stuck out", "A lump in the armpit"]'::jsonb, 2, '✔ A midline neck swelling that moves up when the tongue is stuck out: It is a remnant of thyroid development.

Why the other options are wrong:
✘ A lateral neck lump that does not move: Not typical.
✘ A lump in the armpit: Not related.
✘ A swelling of the parotid: Not related.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Goitre means', '["Swelling of the parotid gland", "Enlargement of the thyroid gland", "Enlargement of the liver", "Enlargement of the spleen"]'::jsonb, 1, '✔ Enlargement of the thyroid gland: It may be due to iodine deficiency, Graves'' disease or nodules.

Why the other options are wrong:
✘ Enlargement of the liver: Hepatomegaly.
✘ Enlargement of the spleen: Splenomegaly.
✘ Swelling of the parotid gland: Parotitis.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Mumps causes', '["Painful swelling of the parotid glands, and may cause orchitis in adolescent males", "Swelling of the thyroid", "Skin blisters", "Hearing improvement"]'::jsonb, 0, '✔ Painful swelling of the parotid glands, and may cause orchitis in adolescent males: MMR vaccine prevents it where used.

Why the other options are wrong:
✘ Swelling of the thyroid: Not mumps.
✘ Skin blisters: Not typical.
✘ Hearing improvement: Can cause deafness.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Lipoma is', '["An abscess", "A cyst of the skin with a punctum", "A soft, painless, mobile benign tumour of fat", "A malignant bone tumour"]'::jsonb, 2, '✔ A soft, painless, mobile benign tumour of fat: Usually harmless.

Why the other options are wrong:
✘ A malignant bone tumour: Osteosarcoma.
✘ An abscess: Different.
✘ A cyst of the skin with a punctum: Sebaceous (epidermoid) cyst.'),
('GNS 122–320 · Medical-Surgical Nursing', 'An abscess is treated mainly by', '["Incision and drainage, with antibiotics if spreading infection", "Squeezing hard at home", "Applying heat only forever", "Antibiotics alone in all cases"]'::jsonb, 0, '✔ Incision and drainage, with antibiotics if spreading infection: Pus needs drainage.

Why the other options are wrong:
✘ Antibiotics alone in all cases: Often insufficient.
✘ Applying heat only forever: Not definitive.
✘ Squeezing hard at home: Spreads infection.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Ingrown toenail is prevented by', '["Cutting nails straight across and wearing well-fitting shoes", "Cutting nails in a deep curve", "Tight shoes", "Never cutting nails"]'::jsonb, 0, '✔ Cutting nails straight across and wearing well-fitting shoes: Curved cutting encourages ingrowth.

Why the other options are wrong:
✘ Cutting nails in a deep curve: Encourages ingrowth.
✘ Tight shoes: Cause it.
✘ Never cutting nails: Not practical.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Varicose vein surgery aftercare includes', '["Compression bandages, leg elevation at rest and early walking", "Standing still for hours", "Removing bandages immediately", "Prolonged bed rest"]'::jsonb, 0, '✔ Compression bandages, leg elevation at rest and early walking: This reduces swelling and clots.

Why the other options are wrong:
✘ Prolonged bed rest: Increases clot risk.
✘ Standing still for hours: Worsens.
✘ Removing bandages immediately: Usually kept as advised.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A chest X-ray showing air under the diaphragm on erect film suggests', '["Perforation of a hollow organ such as the stomach or bowel", "Heart failure", "Pneumonia", "Normal lungs"]'::jsonb, 0, '✔ Perforation of a hollow organ such as the stomach or bowel: A surgical emergency.

Why the other options are wrong:
✘ Normal lungs: Not normal.
✘ Pneumonia: Different.
✘ Heart failure: Different.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Cholecystectomy is now most often done', '["Never; gallstones are left", "Through a large chest incision", "Laparoscopically (keyhole surgery), allowing quicker recovery", "Through the mouth"]'::jsonb, 2, '✔ Laparoscopically (keyhole surgery), allowing quicker recovery: Shoulder-tip pain from gas is common afterwards.

Why the other options are wrong:
✘ Through a large chest incision: Not the approach.
✘ Through the mouth: Not possible.
✘ Never; gallstones are left: Symptomatic stones are removed.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Shoulder-tip pain after laparoscopic surgery is usually due to', '["Residual carbon dioxide gas irritating the diaphragm", "Fractured shoulder", "Infection always", "Heart attack always"]'::jsonb, 0, '✔ Residual carbon dioxide gas irritating the diaphragm: It settles within a few days; walking helps.

Why the other options are wrong:
✘ Heart attack always: Must assess, but usually gas.
✘ Fractured shoulder: Not typical.
✘ Infection always: Not typical.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Enhanced recovery after surgery (ERAS) principles include', '["Short fasting, carbohydrate drinks, good pain control, early eating and early mobilisation", "No pain relief", "Bed rest for a week", "Long fasting for days"]'::jsonb, 0, '✔ Short fasting, carbohydrate drinks, good pain control, early eating and early mobilisation: These speed recovery.

Why the other options are wrong:
✘ Long fasting for days: Delays recovery.
✘ Bed rest for a week: Delays recovery.
✘ No pain relief: Delays recovery.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A patient with a newly formed tracheostomy should have at the bedside', '["Food trays only", "A urinary catheter only", "Suction, oxygen, a spare tube of the same and smaller size, and tracheal dilators", "Nothing"]'::jsonb, 2, '✔ Suction, oxygen, a spare tube of the same and smaller size, and tracheal dilators: For emergencies.

Why the other options are wrong:
✘ A urinary catheter only: Not relevant.
✘ Nothing: Unsafe.
✘ Food trays only: Not relevant.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Nasal packing after nasal surgery means the patient should', '["Blow the nose hard", "Breathe through the mouth, receive mouth care, and report bleeding or difficulty breathing", "Lie flat face down", "Remove the packs himself"]'::jsonb, 1, '✔ Breathe through the mouth, receive mouth care, and report bleeding or difficulty breathing: Packs are removed as ordered.

Why the other options are wrong:
✘ Blow the nose hard: Causes bleeding.
✘ Remove the packs himself: Not advised.
✘ Lie flat face down: Not appropriate.'),
('GNS 122–320 · Medical-Surgical Nursing', 'After ear surgery, the patient is advised to', '["Avoid blowing the nose hard, flying and getting water in the ear until cleared", "Swim immediately", "Insert cotton buds deeply", "Blow the nose hard"]'::jsonb, 0, '✔ Avoid blowing the nose hard, flying and getting water in the ear until cleared: Pressure changes disturb healing.

Why the other options are wrong:
✘ Swim immediately: Infection risk.
✘ Blow the nose hard: Disturbs the repair.
✘ Insert cotton buds deeply: Damages the ear.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A patient with severe allergic rhinitis and nasal polyps may also have', '["Asthma and aspirin sensitivity", "Gout", "Cataract", "Diabetes always"]'::jsonb, 0, '✔ Asthma and aspirin sensitivity: These conditions often occur together.

Why the other options are wrong:
✘ Diabetes always: Not linked.
✘ Gout: Not linked.
✘ Cataract: Not linked.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A hordeolum (stye) is', '["Glaucoma", "A painful infection of an eyelash follicle or gland at the lid margin", "A cataract", "A painless lump inside the lid"]'::jsonb, 1, '✔ A painful infection of an eyelash follicle or gland at the lid margin: Warm compresses help it drain.

Why the other options are wrong:
✘ A painless lump inside the lid: That is a chalazion.
✘ A cataract: Different.
✘ Glaucoma: Different.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A chalazion is', '["An acute painful infection of an eyelash", "Retinal detachment", "Bleeding in the eye", "A painless lump in the eyelid from a blocked meibomian gland"]'::jsonb, 3, '✔ A painless lump in the eyelid from a blocked meibomian gland: It often resolves; large ones may be removed.

Why the other options are wrong:
✘ An acute painful infection of an eyelash: That is a stye.
✘ Bleeding in the eye: Subconjunctival haemorrhage.
✘ Retinal detachment: Different.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A subconjunctival haemorrhage (bright red patch on the white of the eye) after coughing', '["Is usually harmless and resolves in 1–2 weeks, but check BP and clotting if recurrent", "Needs surgery", "Is a sign of glaucoma", "Always causes blindness"]'::jsonb, 0, '✔ Is usually harmless and resolves in 1–2 weeks, but check BP and clotting if recurrent: It does not affect vision.

Why the other options are wrong:
✘ Always causes blindness: Not true.
✘ Needs surgery: Not usually.
✘ Is a sign of glaucoma: Not related.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Diabetic patients should have their eyes examined', '["Every 10 years", "Never", "Only when blind", "At least yearly for retinopathy"]'::jsonb, 3, '✔ At least yearly for retinopathy: Early laser or injections prevent blindness.

Why the other options are wrong:
✘ Never: Needed.
✘ Only when blind: Too late.
✘ Every 10 years: Too infrequent.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Sudden painless loss of vision in one eye in an older person may be due to', '["Conjunctivitis", "Ear wax", "Retinal artery or vein occlusion, needing urgent referral", "Normal ageing"]'::jsonb, 2, '✔ Retinal artery or vein occlusion, needing urgent referral: Time matters.

Why the other options are wrong:
✘ Normal ageing: Not normal.
✘ Conjunctivitis: Not consistent.
✘ Ear wax: Not related.');

insert into public.questions (id, topic, source, q, opts, ans_idx, exp, category, category_icon, is_active, is_legacy, programme)
select (select coalesce(max(id), 0) from public.questions) + row_number() over (order by d.n),
       d.category, 'General Nursing Practice Bank 5 (Dec 2026)', d.q, d.opts, d.ans_idx, d.exp, d.category, '', true, false, 'gen'
  from pn_new d
 where not exists (
   select 1 from public.questions y
    where y.programme = 'gen' and y.q = d.q
 );

insert into public.questions (id, topic, source, q, opts, ans_idx, exp, category, category_icon, is_active, is_legacy, programme)
select (select coalesce(max(id), 0) from public.questions) + row_number() over (order by d.n),
       d.category, 'General Nursing Practice Bank 5 (Dec 2026)', d.q, d.opts, d.ans_idx, d.exp, d.category, '', true, false, 'mid'
  from pn_new d
 where d.category like 'Midwifery · %' and not exists (
   select 1 from public.questions y
    where y.programme = 'mid' and y.q = d.q
 );

select programme, count(*) as council_qa_questions
  from public.questions
 where programme in ('gen','mid') and source = 'General Nursing Practice Bank 5 (Dec 2026)'
 group by programme order by programme;

commit;
