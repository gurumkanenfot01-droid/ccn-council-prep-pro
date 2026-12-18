-- General Nursing practice bank 8: NMCN regulation and professional practice, neglected tropical diseases, infections and complications in pregnancy, induction of labour, surgical conditions, malaria and controlled drugs, child fluids, substance misuse, hormones, research ethics, iCCM, health days, first aid and new vaccines
-- (97 questions). Each explanation says why the right answer is right and why each wrong option is wrong.
-- Run in the Supabase SQL editor. Safe to run more than once: a question already in that app's bank
-- (same wording) is skipped. All questions go to the General Nursing & Midwifery app (gen);
-- the 'Midwifery · ...' questions are also added to the Midwifery app (mid).
--   GNS 110–220 · Anatomy & Physiology: 4
--   GNS 111–221 · Foundation of Nursing: 5
--   GNS 112/227 · Nutrition & Dietetics: 3
--   GNS 122–320 · Medical-Surgical Nursing: 18
--   GNS 123–313 · Primary Health Care & Community Health: 15
--   GNS 124 · Microbiology & Infection Control: 5
--   GNS 125–223 · Pharmacology: 5
--   GNS 312/321 · Child Health: 3
--   GNS 314 · Mental Health Nursing: 3
--   GNS 315 · Emergency & Disaster Nursing: 4
--   GST 110–321 · General Studies: 2
--   GST 310 · Management, Ethics & Professional Practice: 10
--   Midwifery · Complications of Pregnancy: 11
--   Midwifery · Labour & Delivery: 4
--   Midwifery · Obstetric Emergencies: 4
--   Midwifery · Puerperium & Breastfeeding: 1
set lock_timeout = '10s';
begin;
create temporary table pn_new (n serial, category text, q text, opts jsonb, ans_idx int, exp text) on commit drop;
insert into pn_new (category, q, opts, ans_idx, exp) values
('GST 310 · Management, Ethics & Professional Practice', 'The Nursing and Midwifery Council of Nigeria (NMCN) was established by law to', '["Regulate nursing and midwifery education, registration, licensing and professional conduct", "Employ all nurses in Nigeria", "Set doctors'' salaries", "Run private hospitals"]'::jsonb, 0, '✔ Regulate nursing and midwifery education, registration, licensing and professional conduct: It sets standards and keeps the register.

Why the other options are wrong:
✘ Employ all nurses in Nigeria: Employers hire nurses.
✘ Run private hospitals: Not its role.
✘ Set doctors'' salaries: Not its role.'),
('GST 310 · Management, Ethics & Professional Practice', 'A registered nurse in Nigeria must renew the practising licence', '["Periodically as required by the NMCN, meeting continuing professional development requirements", "Never after first registration", "Only when changing jobs", "Only if asked by a patient"]'::jsonb, 0, '✔ Periodically as required by the NMCN, meeting continuing professional development requirements: Practising with an expired licence is illegal.

Why the other options are wrong:
✘ Never after first registration: Renewal is required.
✘ Only when changing jobs: Not the rule.
✘ Only if asked by a patient: Not the rule.'),
('GST 310 · Management, Ethics & Professional Practice', 'Professional misconduct by a nurse includes', '["Attending CPD courses", "Neglect of patients, falsifying records, abuse, practising under the influence and breach of confidentiality", "Asking for clarification of an order", "Reporting unsafe practice"]'::jsonb, 1, '✔ Neglect of patients, falsifying records, abuse, practising under the influence and breach of confidentiality: These can lead to suspension or removal from the register.

Why the other options are wrong:
✘ Attending CPD courses: Professional development.
✘ Reporting unsafe practice: A duty.
✘ Asking for clarification of an order: Good practice.'),
('GST 310 · Management, Ethics & Professional Practice', 'Nursing education in Nigeria is offered at levels including', '["Only abroad", "Schools of nursing and midwifery (diploma), and university BNSc, MSc and PhD programmes", "Only on-the-job training without exams", "Only primary school"]'::jsonb, 1, '✔ Schools of nursing and midwifery (diploma), and university BNSc, MSc and PhD programmes: Post-basic specialty programmes also exist.

Why the other options are wrong:
✘ Only primary school: Not the case.
✘ Only on-the-job training without exams: Not the case.
✘ Only abroad: Not the case.'),
('GST 310 · Management, Ethics & Professional Practice', 'Post-basic specialty nursing programmes (e.g. critical care, perioperative) prepare nurses to', '["Become doctors", "Work without registration", "Practise at an advanced level in a specialty after initial registration", "Replace general nursing training"]'::jsonb, 2, '✔ Practise at an advanced level in a specialty after initial registration: They end with council examinations.

Why the other options are wrong:
✘ Replace general nursing training: They build on it.
✘ Work without registration: Registration is required.
✘ Become doctors: Not the purpose.'),
('GST 310 · Management, Ethics & Professional Practice', 'The first school of nursing training in Nigeria developed in the colonial era mainly in', '["Military camps only", "Mission and government hospitals", "Private homes", "Universities only"]'::jsonb, 1, '✔ Mission and government hospitals: Formal regulation followed with the Nursing Council.

Why the other options are wrong:
✘ Universities only: Universities came later.
✘ Military camps only: Not mainly.
✘ Private homes: Not the case.'),
('GST 310 · Management, Ethics & Professional Practice', 'Professional indemnity for nurses means', '["A pay rise", "Insurance or cover that protects against claims arising from professional practice", "A holiday entitlement", "Free uniforms"]'::jsonb, 1, '✔ Insurance or cover that protects against claims arising from professional practice: Employers and associations may provide it.

Why the other options are wrong:
✘ A pay rise: Not the meaning.
✘ A holiday entitlement: Not the meaning.
✘ Free uniforms: Not the meaning.'),
('GST 310 · Management, Ethics & Professional Practice', 'Whistleblowing in health care means', '["Raising concerns about wrongdoing or unsafe practice through proper channels", "Gossiping about colleagues", "Hiding errors", "Blowing whistles in the ward"]'::jsonb, 0, '✔ Raising concerns about wrongdoing or unsafe practice through proper channels: Whistleblowers should be protected.

Why the other options are wrong:
✘ Gossiping about colleagues: Not whistleblowing.
✘ Blowing whistles in the ward: Not the meaning.
✘ Hiding errors: Opposite.'),
('GST 310 · Management, Ethics & Professional Practice', 'The scope of nursing practice defines', '["The activities a nurse is educated, competent and authorised to perform", "The nurse''s salary", "The size of the hospital", "The number of patients only"]'::jsonb, 0, '✔ The activities a nurse is educated, competent and authorised to perform: Acting outside it is unsafe and may be illegal.

Why the other options are wrong:
✘ The size of the hospital: Not the meaning.
✘ The nurse''s salary: Not the meaning.
✘ The number of patients only: Not the meaning.'),
('GST 310 · Management, Ethics & Professional Practice', 'A nurse asked to perform a task outside her scope of practice should', '["Pretend to be trained", "Do it anyway to please the doctor", "Decline politely, explain why, and seek the appropriate professional", "Ask the patient to do it"]'::jsonb, 2, '✔ Decline politely, explain why, and seek the appropriate professional: Patient safety comes first.

Why the other options are wrong:
✘ Do it anyway to please the doctor: Unsafe.
✘ Ask the patient to do it: Unsafe.
✘ Pretend to be trained: Dishonest.'),
('GNS 123–313 · Primary Health Care & Community Health', 'Neglected tropical diseases in Nigeria include', '["Influenza only", "Onchocerciasis, lymphatic filariasis, schistosomiasis, trachoma, leprosy and soil-transmitted helminths", "Breast cancer", "Hypertension and diabetes"]'::jsonb, 1, '✔ Onchocerciasis, lymphatic filariasis, schistosomiasis, trachoma, leprosy and soil-transmitted helminths: Mass drug administration targets many of them.

Why the other options are wrong:
✘ Hypertension and diabetes: Non-communicable.
✘ Influenza only: Not an NTD.
✘ Breast cancer: Not an NTD.'),
('GNS 123–313 · Primary Health Care & Community Health', 'Lymphatic filariasis is spread by', '["Tsetse flies", "Contaminated food", "Snails in water", "Mosquitoes carrying Wuchereria bancrofti"]'::jsonb, 3, '✔ Mosquitoes carrying Wuchereria bancrofti: It causes elephantiasis and hydrocele; albendazole with ivermectin is used in mass treatment.

Why the other options are wrong:
✘ Contaminated food: Not the route.
✘ Tsetse flies: Sleeping sickness.
✘ Snails in water: Schistosomiasis.'),
('GNS 123–313 · Primary Health Care & Community Health', 'Leg care for people with lymphoedema from filariasis includes', '["Never washing the leg", "Ignoring wounds", "Daily washing and drying, treating skin entry lesions, exercise and elevation", "Tight bandages left on for weeks"]'::jsonb, 2, '✔ Daily washing and drying, treating skin entry lesions, exercise and elevation: Reduces acute attacks.

Why the other options are wrong:
✘ Never washing the leg: Increases infection.
✘ Tight bandages left on for weeks: Harmful.
✘ Ignoring wounds: Increases infection.'),
('GNS 123–313 · Primary Health Care & Community Health', 'Buruli ulcer is caused by', '["A virus", "Streptococcus pyogenes", "Mycobacterium ulcerans, producing painless skin ulcers, often in children near wetlands", "Plasmodium falciparum"]'::jsonb, 2, '✔ Mycobacterium ulcerans, producing painless skin ulcers, often in children near wetlands: Early antibiotics and wound care prevent disability.

Why the other options are wrong:
✘ Plasmodium falciparum: Malaria.
✘ Streptococcus pyogenes: Not the cause.
✘ A virus: It is bacterial.'),
('GNS 123–313 · Primary Health Care & Community Health', 'Yaws is caused by', '["Treponema pallidum subspecies pertenue, spread by skin contact in children", "Hookworm", "Candida", "Herpes simplex"]'::jsonb, 0, '✔ Treponema pallidum subspecies pertenue, spread by skin contact in children: A single dose of azithromycin cures it.

Why the other options are wrong:
✘ Herpes simplex: Not the cause.
✘ Candida: Not the cause.
✘ Hookworm: Not the cause.'),
('GNS 123–313 · Primary Health Care & Community Health', 'Schistosomiasis is treated in communities with', '["Antibiotics", "Praziquantel through mass drug administration, plus safe water and sanitation", "Vitamin A", "Chloroquine"]'::jsonb, 1, '✔ Praziquantel through mass drug administration, plus safe water and sanitation: School children are often targeted.

Why the other options are wrong:
✘ Chloroquine: Not effective.
✘ Antibiotics: Not effective.
✘ Vitamin A: Not effective.'),
('GNS 123–313 · Primary Health Care & Community Health', 'Leprosy is treated with', '["Multidrug therapy (rifampicin, dapsone and clofazimine) free of charge", "Antimalarials only", "Isolation for life", "Surgery only"]'::jsonb, 0, '✔ Multidrug therapy (rifampicin, dapsone and clofazimine) free of charge: Early treatment prevents disability.

Why the other options are wrong:
✘ Antimalarials only: Not effective.
✘ Surgery only: Not curative.
✘ Isolation for life: Not needed; MDT makes patients non-infectious quickly.'),
('GNS 123–313 · Primary Health Care & Community Health', 'Trachoma control uses the SAFE strategy, where F stands for', '["Family planning", "Facial cleanliness", "Food supplementation", "Fluoride"]'::jsonb, 1, '✔ Facial cleanliness: Washing children''s faces reduces spread by flies and hands.

Why the other options are wrong:
✘ Fluoride: Not part.
✘ Food supplementation: Not part.
✘ Family planning: Not part.'),
('GNS 123–313 · Primary Health Care & Community Health', 'Soil-transmitted helminth infection in children is controlled by', '["Eating soil", "Regular deworming with albendazole or mebendazole, latrines, handwashing and wearing shoes", "Walking barefoot", "Avoiding latrines"]'::jsonb, 1, '✔ Regular deworming with albendazole or mebendazole, latrines, handwashing and wearing shoes: Reduces anaemia and poor growth.

Why the other options are wrong:
✘ Walking barefoot: Increases hookworm.
✘ Eating soil: Increases infection.
✘ Avoiding latrines: Increases spread.'),
('Midwifery · Complications of Pregnancy', 'Urinary tract infection in pregnancy is important because untreated bacteriuria can lead to', '["Pyelonephritis and preterm labour", "Post-term pregnancy", "Twins", "Larger babies"]'::jsonb, 0, '✔ Pyelonephritis and preterm labour: Screening and treatment are part of antenatal care.

Why the other options are wrong:
✘ Larger babies: Not related.
✘ Post-term pregnancy: Not related.
✘ Twins: Not related.'),
('Midwifery · Complications of Pregnancy', 'A pregnant woman with fever, loin pain and vomiting most likely has', '["Constipation only", "Acute pyelonephritis needing admission and IV antibiotics", "Heartburn", "Normal pregnancy discomfort"]'::jsonb, 1, '✔ Acute pyelonephritis needing admission and IV antibiotics: It can cause sepsis and preterm labour.

Why the other options are wrong:
✘ Normal pregnancy discomfort: Not normal.
✘ Heartburn: Not consistent.
✘ Constipation only: Not consistent.'),
('Midwifery · Complications of Pregnancy', 'Asymptomatic bacteriuria in pregnancy should be', '["Treated with a pregnancy-safe antibiotic according to culture", "Treated with tetracycline", "Treated with ciprofloxacin routinely", "Ignored because there are no symptoms"]'::jsonb, 0, '✔ Treated with a pregnancy-safe antibiotic according to culture: Even without symptoms.

Why the other options are wrong:
✘ Ignored because there are no symptoms: Risky.
✘ Treated with tetracycline: Unsafe in pregnancy.
✘ Treated with ciprofloxacin routinely: Usually avoided in pregnancy.'),
('Midwifery · Complications of Pregnancy', 'Severe malaria in pregnancy is treated with', '["Nothing until delivery", "Oral chloroquine", "IV artesunate in all trimesters", "Antibiotics only"]'::jsonb, 2, '✔ IV artesunate in all trimesters: It is life-saving for mother and baby.

Why the other options are wrong:
✘ Oral chloroquine: Not effective.
✘ Nothing until delivery: Dangerous.
✘ Antibiotics only: Not effective.'),
('Midwifery · Complications of Pregnancy', 'Uncomplicated malaria in the first trimester is treated according to WHO guidance with', '["Artemether-lumefantrine (an ACT)", "Doxycycline", "No treatment", "Primaquine"]'::jsonb, 0, '✔ Artemether-lumefantrine (an ACT): WHO now recommends ACTs in the first trimester too.

Why the other options are wrong:
✘ Primaquine: Contraindicated in pregnancy.
✘ Doxycycline: Avoided in pregnancy.
✘ No treatment: Dangerous.'),
('Midwifery · Complications of Pregnancy', 'Severe anaemia in late pregnancy (Hb under 7 g/dl) may require', '["Fluid restriction", "Blood transfusion and delivery in a facility with blood available", "Home delivery", "Only dietary advice"]'::jsonb, 1, '✔ Blood transfusion and delivery in a facility with blood available: PPH would be poorly tolerated.

Why the other options are wrong:
✘ Home delivery: Risky.
✘ Only dietary advice: Not enough.
✘ Fluid restriction: Not the treatment.'),
('Midwifery · Complications of Pregnancy', 'Hepatitis B in pregnancy is managed by', '["Stopping breastfeeding always", "Avoiding all antenatal care", "Testing, antiviral therapy if viral load is high, and vaccinating the baby at birth", "Not vaccinating the baby"]'::jsonb, 2, '✔ Testing, antiviral therapy if viral load is high, and vaccinating the baby at birth: Prevents transmission.

Why the other options are wrong:
✘ Avoiding all antenatal care: Harmful.
✘ Not vaccinating the baby: Increases transmission.
✘ Stopping breastfeeding always: Breastfeeding is allowed after vaccination.'),
('Midwifery · Complications of Pregnancy', 'Thyroid disease in pregnancy matters because untreated hypothyroidism may cause', '["Larger babies only", "Twins", "Nothing", "Miscarriage, pre-eclampsia and impaired fetal brain development"]'::jsonb, 3, '✔ Miscarriage, pre-eclampsia and impaired fetal brain development: Levothyroxine doses often increase in pregnancy.

Why the other options are wrong:
✘ Larger babies only: Not the main risk.
✘ Nothing: It matters.
✘ Twins: Not related.'),
('Midwifery · Complications of Pregnancy', 'Cholestasis of pregnancy presents with', '["Headache only", "Fever and cough", "Severe itching of palms and soles without rash, in late pregnancy, with raised bile acids", "Painful bleeding"]'::jsonb, 2, '✔ Severe itching of palms and soles without rash, in late pregnancy, with raised bile acids: It increases stillbirth risk.

Why the other options are wrong:
✘ Painful bleeding: Not typical.
✘ Fever and cough: Not typical.
✘ Headache only: Not typical.'),
('Midwifery · Complications of Pregnancy', 'Intrauterine growth restriction may be caused by', '["Excess maternal weight gain only", "Normal pregnancy always", "Pre-eclampsia, smoking, malnutrition, infections and placental insufficiency", "Maternal diabetes only"]'::jsonb, 2, '✔ Pre-eclampsia, smoking, malnutrition, infections and placental insufficiency: Serial growth scans monitor it.

Why the other options are wrong:
✘ Excess maternal weight gain only: Not the usual cause.
✘ Normal pregnancy always: Not normal.
✘ Maternal diabetes only: Diabetes more often causes macrosomia.'),
('Midwifery · Complications of Pregnancy', 'Intrauterine fetal death may be suspected when there are', '["Normal fetal heart", "Strong movements", "No fetal movements and no fetal heart sounds, confirmed by ultrasound", "Normal growth"]'::jsonb, 2, '✔ No fetal movements and no fetal heart sounds, confirmed by ultrasound: Sensitive support and delivery planning are needed.

Why the other options are wrong:
✘ Strong movements: Not suspicious.
✘ Normal fetal heart: Not suspicious.
✘ Normal growth: Not suspicious.'),
('Midwifery · Obstetric Emergencies', 'Septic shock in a postpartum woman is managed first by', '["Oral antibiotics at home", "Waiting for culture results before treatment", "Calling for help, oxygen, IV fluids, blood cultures and IV antibiotics within an hour", "Fluid restriction"]'::jsonb, 2, '✔ Calling for help, oxygen, IV fluids, blood cultures and IV antibiotics within an hour: Find and control the source.

Why the other options are wrong:
✘ Oral antibiotics at home: Too weak.
✘ Waiting for culture results before treatment: Delay is fatal.
✘ Fluid restriction: Worsens shock.'),
('Midwifery · Obstetric Emergencies', 'A ruptured ectopic pregnancy with shock needs', '["Pain relief only", "Methotrexate injection and discharge", "Resuscitation and immediate surgery", "Bed rest at home"]'::jsonb, 2, '✔ Resuscitation and immediate surgery: Internal bleeding can be fatal.

Why the other options are wrong:
✘ Methotrexate injection and discharge: For stable unruptured cases only.
✘ Bed rest at home: Dangerous.
✘ Pain relief only: Not enough.'),
('Midwifery · Obstetric Emergencies', 'Signs of an incomplete abortion include', '["No bleeding at all", "Closed cervix with a live fetus", "Bleeding, cramping pain and an open cervix with some products remaining", "Normal pregnancy"]'::jsonb, 2, '✔ Bleeding, cramping pain and an open cervix with some products remaining: Treated by MVA or misoprostol.

Why the other options are wrong:
✘ Closed cervix with a live fetus: Threatened abortion.
✘ No bleeding at all: Not incomplete.
✘ Normal pregnancy: Not consistent.'),
('Midwifery · Obstetric Emergencies', 'Septic abortion presents with', '["Fever, foul discharge, abdominal pain and possibly shock after an abortion", "Increased appetite", "Normal temperature and no pain", "Itchy skin only"]'::jsonb, 0, '✔ Fever, foul discharge, abdominal pain and possibly shock after an abortion: Needs antibiotics and evacuation urgently.

Why the other options are wrong:
✘ Normal temperature and no pain: Not septic.
✘ Itchy skin only: Not typical.
✘ Increased appetite: Not typical.'),
('Midwifery · Labour & Delivery', 'Induction of labour may be indicated for', '["Convenience alone without a medical reason", "Post-term pregnancy, pre-eclampsia, prelabour rupture of membranes and some medical conditions", "Placenta praevia", "Transverse lie"]'::jsonb, 1, '✔ Post-term pregnancy, pre-eclampsia, prelabour rupture of membranes and some medical conditions: Benefits must outweigh risks.

Why the other options are wrong:
✘ Convenience alone without a medical reason: Not recommended.
✘ Placenta praevia: Contraindicated.
✘ Transverse lie: Contraindicated.'),
('Midwifery · Labour & Delivery', 'The Bishop score assesses', '["Maternal blood pressure", "Fetal heart rate", "Newborn condition", "The readiness of the cervix for induction (dilatation, effacement, station, consistency, position)"]'::jsonb, 3, '✔ The readiness of the cervix for induction (dilatation, effacement, station, consistency, position): A low score needs ripening first.

Why the other options are wrong:
✘ Fetal heart rate: Different.
✘ Newborn condition: Apgar.
✘ Maternal blood pressure: Different.'),
('Midwifery · Labour & Delivery', 'Artificial rupture of membranes (amniotomy) should be done', '["Without explanation", "With a high floating head routinely", "In placenta praevia", "With the head well applied to the cervix, checking for cord prolapse and noting liquor colour"]'::jsonb, 3, '✔ With the head well applied to the cervix, checking for cord prolapse and noting liquor colour: Listen to the fetal heart after.

Why the other options are wrong:
✘ With a high floating head routinely: Risk of cord prolapse.
✘ In placenta praevia: Contraindicated.
✘ Without explanation: Consent is needed.'),
('Midwifery · Labour & Delivery', 'Mechanical methods of cervical ripening include', '["Walking only", "Fundal pressure", "Enemas", "A Foley catheter balloon placed through the cervix"]'::jsonb, 3, '✔ A Foley catheter balloon placed through the cervix: An alternative to prostaglandins.

Why the other options are wrong:
✘ Fundal pressure: Not ripening.
✘ Enemas: Not ripening.
✘ Walking only: Not a ripening method.'),
('Midwifery · Puerperium & Breastfeeding', 'Lactation suppression after stillbirth may be supported by', '["A well-fitting bra, cold compresses, analgesia and avoiding stimulation, with medication if needed", "Frequent breast expression", "Tight binding with no support", "Ignoring her grief"]'::jsonb, 0, '✔ A well-fitting bra, cold compresses, analgesia and avoiding stimulation, with medication if needed: Emotional support is essential.

Why the other options are wrong:
✘ Frequent breast expression: Stimulates milk.
✘ Tight binding with no support: Painful and not recommended alone.
✘ Ignoring her grief: Unsupportive.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A breast abscess in a breastfeeding mother is treated by', '["Stopping breastfeeding forever", "Ignoring it", "Drainage (needle aspiration or incision) and antibiotics, while continuing to feed from the other breast and expressing the affected one", "Applying herbs only"]'::jsonb, 2, '✔ Drainage (needle aspiration or incision) and antibiotics, while continuing to feed from the other breast and expressing the affected one: Breastfeeding can usually continue.

Why the other options are wrong:
✘ Stopping breastfeeding forever: Not necessary.
✘ Applying herbs only: Not effective.
✘ Ignoring it: Worsens.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A solitary thyroid nodule is investigated with', '["No investigation ever", "Urine test only", "Thyroid function tests, ultrasound and fine-needle aspiration", "Chest X-ray only"]'::jsonb, 2, '✔ Thyroid function tests, ultrasound and fine-needle aspiration: To exclude cancer.

Why the other options are wrong:
✘ Chest X-ray only: Not enough.
✘ Urine test only: Not relevant.
✘ No investigation ever: Needs assessment.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Burn contractures are prevented by', '["Avoiding all movement", "Tight bandages for months", "Positioning in extension, splints, early physiotherapy and pressure garments", "Keeping joints flexed for comfort"]'::jsonb, 2, '✔ Positioning in extension, splints, early physiotherapy and pressure garments: Contractures limit movement.

Why the other options are wrong:
✘ Keeping joints flexed for comfort: Causes contracture.
✘ Avoiding all movement: Causes stiffness.
✘ Tight bandages for months: Harmful.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Pressure garments after burns are worn to', '["Keep the patient warm only", "Replace skin grafts", "Reduce hypertrophic scarring", "Treat infection"]'::jsonb, 2, '✔ Reduce hypertrophic scarring: Worn about 23 hours a day for months.

Why the other options are wrong:
✘ Keep the patient warm only: Not the purpose.
✘ Treat infection: Not the purpose.
✘ Replace skin grafts: Not the purpose.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A sebaceous (epidermoid) cyst is', '["A fat lump without punctum", "A cancer always", "A fluid-filled testis swelling", "A smooth skin lump, often with a central punctum, that may become infected"]'::jsonb, 3, '✔ A smooth skin lump, often with a central punctum, that may become infected: Removed if troublesome.

Why the other options are wrong:
✘ A cancer always: Usually benign.
✘ A fluid-filled testis swelling: Hydrocele.
✘ A fat lump without punctum: Lipoma.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Gangrene of the toes in a diabetic with poor circulation is called', '["A fungal nail infection only", "Eczema", "A normal finding", "Dry or wet gangrene depending on infection; wet gangrene is an emergency"]'::jsonb, 3, '✔ Dry or wet gangrene depending on infection; wet gangrene is an emergency: Amputation may be needed.

Why the other options are wrong:
✘ A normal finding: Not normal.
✘ A fungal nail infection only: Not consistent.
✘ Eczema: Not consistent.'),
('GNS 122–320 · Medical-Surgical Nursing', 'The commonest cause of intestinal obstruction in adults in many settings is', '["Eating vegetables", "Drinking water", "Asthma", "Adhesions from previous surgery, and hernias"]'::jsonb, 3, '✔ Adhesions from previous surgery, and hernias: Tumours are common in older adults.

Why the other options are wrong:
✘ Eating vegetables: Not a cause.
✘ Drinking water: Not a cause.
✘ Asthma: Not a cause.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Sigmoid volvulus presents with', '["Massive abdominal distension, colicky pain and absolute constipation, often in older men", "Jaundice", "Diarrhoea with blood only", "Chest pain"]'::jsonb, 0, '✔ Massive abdominal distension, colicky pain and absolute constipation, often in older men: Decompression or surgery is needed.

Why the other options are wrong:
✘ Diarrhoea with blood only: Not typical.
✘ Jaundice: Not typical.
✘ Chest pain: Not typical.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Typhoid ileal perforation is suspected when a typhoid patient develops', '["Sudden worsening abdominal pain, rigidity and shock in the second or third week", "Improved appetite", "Mild cough", "A rash only"]'::jsonb, 0, '✔ Sudden worsening abdominal pain, rigidity and shock in the second or third week: Needs urgent surgery.

Why the other options are wrong:
✘ Improved appetite: Not consistent.
✘ A rash only: Not consistent.
✘ Mild cough: Not consistent.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Hepatitis B carriers should avoid', '["Alcohol and should have regular liver checks", "Clinic follow-up", "Vaccinating their families", "All exercise"]'::jsonb, 0, '✔ Alcohol and should have regular liver checks: Reduces risk of cirrhosis and liver cancer.

Why the other options are wrong:
✘ All exercise: Not necessary.
✘ Vaccinating their families: Families should be vaccinated.
✘ Clinic follow-up: Follow-up is needed.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Achalasia, oesophageal stricture or cancer can all cause', '["Ankle swelling", "Polyuria", "Dysphagia (difficulty swallowing)", "Hearing loss"]'::jsonb, 2, '✔ Dysphagia (difficulty swallowing): Progressive dysphagia to solids then liquids suggests cancer.

Why the other options are wrong:
✘ Polyuria: Not related.
✘ Hearing loss: Not related.
✘ Ankle swelling: Not related.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Oesophageal cancer is linked to', '["Drinking water", "Regular exercise", "Smoking, alcohol, very hot drinks and chronic reflux (Barrett''s oesophagus)", "High fibre diet"]'::jsonb, 2, '✔ Smoking, alcohol, very hot drinks and chronic reflux (Barrett''s oesophagus): Presents with progressive dysphagia and weight loss.

Why the other options are wrong:
✘ High fibre diet: Protective.
✘ Regular exercise: Not a cause.
✘ Drinking water: Not a cause.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Gastric cancer may present with', '["Hair growth", "Better sleep", "Increased appetite", "Indigestion, weight loss, early fullness, anaemia and vomiting"]'::jsonb, 3, '✔ Indigestion, weight loss, early fullness, anaemia and vomiting: Endoscopy and biopsy confirm.

Why the other options are wrong:
✘ Increased appetite: Not typical.
✘ Hair growth: Not typical.
✘ Better sleep: Not typical.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Liver abscess (amoebic) typically presents with', '["Chest pain only", "Painless jaundice only", "Fever and right upper abdominal pain with a tender enlarged liver", "No symptoms ever"]'::jsonb, 2, '✔ Fever and right upper abdominal pain with a tender enlarged liver: Treated with metronidazole and sometimes drainage.

Why the other options are wrong:
✘ Painless jaundice only: Not typical.
✘ Chest pain only: Not typical.
✘ No symptoms ever: Usually symptomatic.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Splenomegaly in Nigeria is commonly due to', '["Chronic malaria, sickle cell disease (in young children), and haematological diseases", "Eating too much fruit", "Dental caries", "Normal ageing"]'::jsonb, 0, '✔ Chronic malaria, sickle cell disease (in young children), and haematological diseases: Hyperreactive malarial splenomegaly is one cause.

Why the other options are wrong:
✘ Eating too much fruit: Not a cause.
✘ Normal ageing: Not normal.
✘ Dental caries: Not a cause.'),
('GNS 122–320 · Medical-Surgical Nursing', 'After a splenectomy, the patient should be told to', '["Avoid all vaccines", "Ignore fever", "Seek prompt treatment for fever and keep vaccinations and malaria prophylaxis up to date", "Stop all antibiotics forever"]'::jsonb, 2, '✔ Seek prompt treatment for fever and keep vaccinations and malaria prophylaxis up to date: Risk of overwhelming infection.

Why the other options are wrong:
✘ Avoid all vaccines: Increases risk.
✘ Ignore fever: Dangerous.
✘ Stop all antibiotics forever: Prophylaxis may be advised.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Chronic venous insufficiency may lead to', '["Cold blue fingers", "Leg swelling, skin pigmentation, eczema and venous ulcers", "Improved circulation", "Hypertension in the arms"]'::jsonb, 1, '✔ Leg swelling, skin pigmentation, eczema and venous ulcers: Compression and elevation help.

Why the other options are wrong:
✘ Hypertension in the arms: Not related.
✘ Improved circulation: Not true.
✘ Cold blue fingers: Raynaud''s.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A patient with a long bone fracture on traction should have pin sites cared for by', '["Inspecting daily and cleaning according to protocol to prevent infection", "Covering with dirty cloth", "Never looking at them", "Pulling the pins out to clean"]'::jsonb, 0, '✔ Inspecting daily and cleaning according to protocol to prevent infection: Report redness, pus or loosening.

Why the other options are wrong:
✘ Never looking at them: Infection risk.
✘ Pulling the pins out to clean: Never.
✘ Covering with dirty cloth: Infection risk.'),
('GNS 111–221 · Foundation of Nursing', 'A patient in isolation may feel lonely; the nurse can help by', '["Keeping the door closed and ignoring calls", "Telling the patient they are dangerous", "Avoiding the room except for drugs", "Explaining why isolation is needed, visiting regularly, and supporting phone contact with family"]'::jsonb, 3, '✔ Explaining why isolation is needed, visiting regularly, and supporting phone contact with family: Psychological care matters.

Why the other options are wrong:
✘ Avoiding the room except for drugs: Increases distress.
✘ Keeping the door closed and ignoring calls: Unsafe.
✘ Telling the patient they are dangerous: Stigmatising.'),
('GNS 111–221 · Foundation of Nursing', 'An incident of a patient receiving the wrong meal on a diabetic diet should be', '["Hidden from the patient", "Ignored", "Reported, the patient''s glucose checked and the cause addressed", "Blamed on the patient"]'::jsonb, 2, '✔ Reported, the patient''s glucose checked and the cause addressed: Systems should prevent repeats.

Why the other options are wrong:
✘ Ignored: Unsafe.
✘ Hidden from the patient: Dishonest.
✘ Blamed on the patient: Unfair.'),
('GNS 111–221 · Foundation of Nursing', 'Nurses should never document', '["Patient education given", "Vital signs taken", "Allergies", "Care that has not yet been given"]'::jsonb, 3, '✔ Care that has not yet been given: Records must reflect what actually happened.

Why the other options are wrong:
✘ Vital signs taken: Should document.
✘ Patient education given: Should document.
✘ Allergies: Should document.'),
('GNS 111–221 · Foundation of Nursing', 'A good admission weight for drug dosing should be', '["Measured accurately, not guessed", "Skipped if busy", "Estimated by appearance", "Taken from last year''s records"]'::jsonb, 0, '✔ Measured accurately, not guessed: Many doses depend on weight.

Why the other options are wrong:
✘ Estimated by appearance: Inaccurate.
✘ Taken from last year''s records: May be outdated.
✘ Skipped if busy: Unsafe.'),
('GNS 111–221 · Foundation of Nursing', 'Handwashing for 40–60 seconds should cover', '["Only the fingertips", "Palms, backs of hands, between fingers, backs of fingers, thumbs, fingertips and wrists", "Only the palms", "Only the wrists"]'::jsonb, 1, '✔ Palms, backs of hands, between fingers, backs of fingers, thumbs, fingertips and wrists: Thumbs and fingertips are often missed.

Why the other options are wrong:
✘ Only the palms: Incomplete.
✘ Only the fingertips: Incomplete.
✘ Only the wrists: Incomplete.'),
('GNS 125–223 · Pharmacology', 'Chloroquine is no longer first-line for falciparum malaria in Nigeria because of', '["It is illegal", "Widespread resistance", "It treats only viruses", "Its high cost"]'::jsonb, 1, '✔ Widespread resistance: ACTs are now first-line.

Why the other options are wrong:
✘ Its high cost: Not the reason.
✘ It is illegal: Not the reason.
✘ It treats only viruses: Not true.'),
('GNS 125–223 · Pharmacology', 'Artemether-lumefantrine should be taken', '["Twice daily for 3 days with fatty food or milk to improve absorption", "Once only", "For 3 weeks", "On an empty stomach always"]'::jsonb, 0, '✔ Twice daily for 3 days with fatty food or milk to improve absorption: Complete the course.

Why the other options are wrong:
✘ Once only: Not effective.
✘ On an empty stomach always: Absorption is better with fat.
✘ For 3 weeks: Too long.'),
('GNS 125–223 · Pharmacology', 'Co-trimoxazole should be avoided with', '["Paracetamol", "ORS", "Sulfadoxine-pyrimethamine (IPTp) in pregnancy", "Iron"]'::jsonb, 2, '✔ Sulfadoxine-pyrimethamine (IPTp) in pregnancy: Both are sulfa drugs and increase side effects.

Why the other options are wrong:
✘ Paracetamol: Safe together.
✘ Iron: Safe together.
✘ ORS: Safe together.'),
('GNS 125–223 · Pharmacology', 'Tramadol is a', '["Antibiotic", "Antimalarial", "Vitamin", "Weak opioid analgesic that is misused in Nigeria and is a controlled medicine"]'::jsonb, 3, '✔ Weak opioid analgesic that is misused in Nigeria and is a controlled medicine: Can cause seizures and dependence.

Why the other options are wrong:
✘ Antibiotic: Not correct.
✘ Antimalarial: Not correct.
✘ Vitamin: Not correct.'),
('GNS 125–223 · Pharmacology', 'Codeine-containing cough syrups are dangerous when misused because they', '["Cause dependence, sedation and respiratory depression", "Are harmless sweets", "Contain only water", "Cure all coughs"]'::jsonb, 0, '✔ Cause dependence, sedation and respiratory depression: Their sale is restricted in Nigeria.

Why the other options are wrong:
✘ Are harmless sweets: Not true.
✘ Cure all coughs: Not true.
✘ Contain only water: Not true.'),
('GNS 312/321 · Child Health', 'A child weighing 12 kg needs maintenance fluids. Using the Holliday–Segar rule, the daily volume is', '["1100 ml", "2400 ml", "1200 ml", "600 ml"]'::jsonb, 0, '✔ 1100 ml: 100 ml/kg for the first 10 kg (1000) plus 50 ml/kg for the next 2 kg (100).

Why the other options are wrong:
✘ 1200 ml: Uses 100 ml/kg for all.
✘ 600 ml: Too little.
✘ 2400 ml: Too much.'),
('GNS 312/321 · Child Health', 'Children are more vulnerable to dehydration than adults because they', '["Have less body water", "Have a higher body water content and turnover, and higher surface area to weight", "Have larger kidneys", "Never drink"]'::jsonb, 1, '✔ Have a higher body water content and turnover, and higher surface area to weight: They lose fluid quickly.

Why the other options are wrong:
✘ Have less body water: Not true.
✘ Never drink: Not true.
✘ Have larger kidneys: Not the reason.'),
('GNS 312/321 · Child Health', 'A child''s normal systolic blood pressure can be roughly estimated (age 1–10) as', '["90 + (2 × age in years) mmHg", "40 mmHg", "200 mmHg", "Age × 10 mmHg"]'::jsonb, 0, '✔ 90 + (2 × age in years) mmHg: A guide in emergencies.

Why the other options are wrong:
✘ 200 mmHg: Too high.
✘ Age × 10 mmHg: Too low for young ages.
✘ 40 mmHg: Too low.'),
('GNS 314 · Mental Health Nursing', 'Substance misuse among Nigerian youths commonly involves', '["Cannabis, tramadol, codeine syrups and alcohol", "Only coffee", "No substances", "Only prescribed vitamins"]'::jsonb, 0, '✔ Cannabis, tramadol, codeine syrups and alcohol: Prevention and treatment services are needed.

Why the other options are wrong:
✘ Only coffee: Too narrow.
✘ Only prescribed vitamins: Not the issue.
✘ No substances: Misuse is common.'),
('GNS 314 · Mental Health Nursing', 'Motivational interviewing helps people with substance use by', '["Forcing abstinence immediately", "Exploring their own reasons for change in a non-judgemental way", "Ignoring the problem", "Lecturing and threatening"]'::jsonb, 1, '✔ Exploring their own reasons for change in a non-judgemental way: It strengthens readiness to change.

Why the other options are wrong:
✘ Lecturing and threatening: Less effective.
✘ Forcing abstinence immediately: Not the approach.
✘ Ignoring the problem: Not helpful.'),
('GNS 314 · Mental Health Nursing', 'Harm reduction approaches include', '["Punishing users only", "Encouraging more drug use", "Needle and syringe programmes, opioid substitution and naloxone distribution", "Ignoring overdose risk"]'::jsonb, 2, '✔ Needle and syringe programmes, opioid substitution and naloxone distribution: They reduce deaths and infections.

Why the other options are wrong:
✘ Punishing users only: Not harm reduction.
✘ Encouraging more drug use: Not the aim.
✘ Ignoring overdose risk: Not the aim.'),
('GNS 110–220 · Anatomy & Physiology', 'The parathyroid hormone raises blood calcium by', '["Stopping gut absorption", "Releasing calcium from bone, increasing kidney reabsorption and activating vitamin D", "Increasing calcium loss in urine", "Storing calcium in fat"]'::jsonb, 1, '✔ Releasing calcium from bone, increasing kidney reabsorption and activating vitamin D: It is controlled by blood calcium.

Why the other options are wrong:
✘ Increasing calcium loss in urine: Opposite.
✘ Storing calcium in fat: Not correct.
✘ Stopping gut absorption: Opposite.'),
('GNS 110–220 · Anatomy & Physiology', 'The adrenal medulla secretes', '["Cortisol", "Insulin", "Adrenaline and noradrenaline", "Aldosterone"]'::jsonb, 2, '✔ Adrenaline and noradrenaline: Part of the fight-or-flight response.

Why the other options are wrong:
✘ Cortisol: Adrenal cortex.
✘ Aldosterone: Adrenal cortex.
✘ Insulin: Pancreas.'),
('GNS 110–220 · Anatomy & Physiology', 'Glucagon raises blood glucose by', '["Storing glucose in muscle", "Increasing insulin", "Stimulating the liver to break down glycogen and make new glucose", "Blocking digestion"]'::jsonb, 2, '✔ Stimulating the liver to break down glycogen and make new glucose: It is used to treat severe hypoglycaemia.

Why the other options are wrong:
✘ Increasing insulin: Not its action.
✘ Storing glucose in muscle: That is insulin''s effect.
✘ Blocking digestion: Not correct.'),
('GNS 110–220 · Anatomy & Physiology', 'The hormone melatonin from the pineal gland regulates', '["Calcium", "Blood glucose", "Sleep–wake cycles", "Milk production"]'::jsonb, 2, '✔ Sleep–wake cycles: Light suppresses it.

Why the other options are wrong:
✘ Blood glucose: Insulin/glucagon.
✘ Calcium: PTH/calcitonin.
✘ Milk production: Prolactin.'),
('GST 110–321 · General Studies', 'An ethical research consent form should be written', '["Without a right to withdraw", "In complex technical jargon only", "Without mentioning risks", "In simple language the participant understands, explaining purpose, risks, benefits and the right to withdraw"]'::jsonb, 3, '✔ In simple language the participant understands, explaining purpose, risks, benefits and the right to withdraw: Translations are used where needed.

Why the other options are wrong:
✘ In complex technical jargon only: Not understandable.
✘ Without mentioning risks: Not ethical.
✘ Without a right to withdraw: Not ethical.'),
('GST 110–321 · General Studies', 'Anonymity in research means', '["Not collecting any data", "Participants cannot be identified from the data even by the researcher", "Publishing names with results", "Sharing data on social media"]'::jsonb, 1, '✔ Participants cannot be identified from the data even by the researcher: Confidentiality means identities are known but protected.

Why the other options are wrong:
✘ Publishing names with results: Opposite.
✘ Sharing data on social media: Breach.
✘ Not collecting any data: Not the meaning.'),
('GNS 123–313 · Primary Health Care & Community Health', 'The aim of the Integrated Community Case Management (iCCM) strategy is to', '["Replace hospitals entirely", "Close community clinics", "Allow trained community health workers to treat malaria, pneumonia and diarrhoea in children close to home", "Treat only adults"]'::jsonb, 2, '✔ Allow trained community health workers to treat malaria, pneumonia and diarrhoea in children close to home: It reduces child deaths.

Why the other options are wrong:
✘ Close community clinics: Opposite.
✘ Treat only adults: Children are the focus.
✘ Replace hospitals entirely: It complements them.'),
('GNS 123–313 · Primary Health Care & Community Health', 'A household survey finds many children sleeping without nets. The nurse''s best action is to', '["Ignore it", "Educate families on net use and link them to net distribution", "Tell them malaria is unavoidable", "Advise burning leaves at night only"]'::jsonb, 1, '✔ Educate families on net use and link them to net distribution: Nets reduce malaria deaths.

Why the other options are wrong:
✘ Advise burning leaves at night only: Not effective enough.
✘ Tell them malaria is unavoidable: Not true.
✘ Ignore it: Missed opportunity.'),
('GNS 123–313 · Primary Health Care & Community Health', 'World Health Day is celebrated every year on', '["24 March", "1 December", "25 April", "7 April"]'::jsonb, 3, '✔ 7 April: It marks the founding of WHO in 1948.

Why the other options are wrong:
✘ 1 December: World AIDS Day.
✘ 25 April: World Malaria Day.
✘ 24 March: World TB Day.'),
('GNS 123–313 · Primary Health Care & Community Health', 'World AIDS Day is observed on', '["14 November", "7 April", "1 December", "31 May"]'::jsonb, 2, '✔ 1 December: It raises awareness of HIV.

Why the other options are wrong:
✘ 7 April: World Health Day.
✘ 31 May: World No Tobacco Day.
✘ 14 November: World Diabetes Day.'),
('GNS 123–313 · Primary Health Care & Community Health', 'World Breastfeeding Week is held in', '["April", "December", "The first week of August", "June"]'::jsonb, 2, '✔ The first week of August: Promotes breastfeeding.

Why the other options are wrong:
✘ December: Not correct.
✘ April: Not correct.
✘ June: Not correct.'),
('GNS 123–313 · Primary Health Care & Community Health', 'Community mobilisation for health means', '["Engaging community leaders and members to take action on their health problems", "Forcing people to attend clinics", "Only advertising on television", "Ignoring local leaders"]'::jsonb, 0, '✔ Engaging community leaders and members to take action on their health problems: It builds ownership.

Why the other options are wrong:
✘ Forcing people to attend clinics: Not mobilisation.
✘ Only advertising on television: Too narrow.
✘ Ignoring local leaders: Undermines success.'),
('GNS 112/227 · Nutrition & Dietetics', 'Food security exists when', '["Only the rich have food", "Food is locked in a store", "All people at all times have access to enough safe, nutritious food", "Food is imported only"]'::jsonb, 2, '✔ All people at all times have access to enough safe, nutritious food: Insecurity drives malnutrition.

Why the other options are wrong:
✘ Food is locked in a store: Not the meaning.
✘ Only the rich have food: Not food security.
✘ Food is imported only: Not the meaning.'),
('GNS 112/227 · Nutrition & Dietetics', 'The nutrient most needed to prevent neural tube defects is', '["Calcium", "Vitamin C", "Iron alone", "Folic acid"]'::jsonb, 3, '✔ Folic acid: Taken before conception and early in pregnancy.

Why the other options are wrong:
✘ Vitamin C: Not the main one.
✘ Iron alone: Not the main one.
✘ Calcium: Not the main one.'),
('GNS 112/227 · Nutrition & Dietetics', 'Exclusive breastfeeding protects infants from malnutrition because breast milk', '["Contains no nutrients", "Is lower in protein than needed", "Must be supplemented with water", "Provides complete nutrition and protects from infections that cause weight loss"]'::jsonb, 3, '✔ Provides complete nutrition and protects from infections that cause weight loss: Ideal for 6 months.

Why the other options are wrong:
✘ Contains no nutrients: Not true.
✘ Must be supplemented with water: Not needed.
✘ Is lower in protein than needed: It meets needs.'),
('GNS 315 · Emergency & Disaster Nursing', 'A casualty with a deep cut to the wrist spurting bright red blood has', '["No danger", "Venous ooze only", "Capillary bleeding", "Arterial bleeding needing firm direct pressure, elevation and urgent help"]'::jsonb, 3, '✔ Arterial bleeding needing firm direct pressure, elevation and urgent help: It is life-threatening.

Why the other options are wrong:
✘ Venous ooze only: Venous blood flows steadily and is darker.
✘ Capillary bleeding: Minor oozing.
✘ No danger: Dangerous.'),
('GNS 315 · Emergency & Disaster Nursing', 'Venous bleeding is typically', '["Bright red and spurting", "Dark red and flowing steadily", "Clear fluid", "Black and dry"]'::jsonb, 1, '✔ Dark red and flowing steadily: Controlled with direct pressure.

Why the other options are wrong:
✘ Bright red and spurting: Arterial.
✘ Clear fluid: Not blood.
✘ Black and dry: Not active bleeding.'),
('GNS 315 · Emergency & Disaster Nursing', 'A bystander finds a person with a suspected fracture of the forearm. The arm should be', '["Supported in a sling in the position of comfort, and the person taken to hospital", "Massaged", "Left hanging unsupported", "Pulled straight forcefully"]'::jsonb, 0, '✔ Supported in a sling in the position of comfort, and the person taken to hospital: Immobilisation reduces pain.

Why the other options are wrong:
✘ Pulled straight forcefully: Causes damage.
✘ Massaged: Harmful.
✘ Left hanging unsupported: Painful.'),
('GNS 315 · Emergency & Disaster Nursing', 'A child with a nose bleed should', '["Sit up, lean forward and pinch the soft part of the nose for 10 minutes", "Put cotton deep into the nose", "Blow the nose hard", "Lie flat with head back"]'::jsonb, 0, '✔ Sit up, lean forward and pinch the soft part of the nose for 10 minutes: Seek help if it continues.

Why the other options are wrong:
✘ Lie flat with head back: Swallows blood.
✘ Blow the nose hard: Worsens bleeding.
✘ Put cotton deep into the nose: Not first-line.'),
('GNS 124 · Microbiology & Infection Control', 'Cholera vaccine (oral) is used in Nigeria mainly', '["For every newborn routinely", "Never", "During outbreaks and in high-risk areas, alongside water and sanitation measures", "To treat cholera cases"]'::jsonb, 2, '✔ During outbreaks and in high-risk areas, alongside water and sanitation measures: It is not a replacement for safe water.

Why the other options are wrong:
✘ For every newborn routinely: Not routine.
✘ To treat cholera cases: Not a treatment.
✘ Never: It is used in outbreaks.'),
('GNS 124 · Microbiology & Infection Control', 'The meningitis A conjugate vaccine (MenAfriVac) has greatly reduced', '["Meningococcal group A epidemics in the African meningitis belt", "Tuberculosis", "Measles", "Malaria"]'::jsonb, 0, '✔ Meningococcal group A epidemics in the African meningitis belt: Now in routine schedules in many countries.

Why the other options are wrong:
✘ Malaria: Not related.
✘ Measles: Not related.
✘ Tuberculosis: Not related.'),
('GNS 124 · Microbiology & Infection Control', 'Typhoid conjugate vaccine protects against', '["Typhoid fever", "Hepatitis B", "Malaria", "Cholera"]'::jsonb, 0, '✔ Typhoid fever: It is given to children in high-burden areas.

Why the other options are wrong:
✘ Cholera: Different vaccine.
✘ Malaria: Different.
✘ Hepatitis B: Different.'),
('GNS 124 · Microbiology & Infection Control', 'The malaria vaccines RTS,S and R21 are given to', '["As a replacement for nets", "Young children in areas with moderate to high malaria transmission, in several doses", "Newborns at birth only", "Adults only"]'::jsonb, 1, '✔ Young children in areas with moderate to high malaria transmission, in several doses: They reduce severe malaria and deaths.

Why the other options are wrong:
✘ Adults only: Children are the target.
✘ Newborns at birth only: Not the schedule.
✘ As a replacement for nets: Nets are still needed.'),
('GNS 124 · Microbiology & Infection Control', 'HPV vaccine was introduced in Nigeria to prevent', '["Measles", "Polio", "Cervical cancer", "Hepatitis"]'::jsonb, 2, '✔ Cervical cancer: Given to girls aged 9–14 years.

Why the other options are wrong:
✘ Hepatitis: Different.
✘ Measles: Different.
✘ Polio: Different.');

insert into public.questions (id, topic, source, q, opts, ans_idx, exp, category, category_icon, is_active, is_legacy, programme)
select (select coalesce(max(id), 0) from public.questions) + row_number() over (order by d.n),
       d.category, 'General Nursing Practice Bank 8 (Dec 2026)', d.q, d.opts, d.ans_idx, d.exp, d.category, '', true, false, 'gen'
  from pn_new d
 where not exists (
   select 1 from public.questions y
    where y.programme = 'gen' and y.q = d.q
 );

insert into public.questions (id, topic, source, q, opts, ans_idx, exp, category, category_icon, is_active, is_legacy, programme)
select (select coalesce(max(id), 0) from public.questions) + row_number() over (order by d.n),
       d.category, 'General Nursing Practice Bank 8 (Dec 2026)', d.q, d.opts, d.ans_idx, d.exp, d.category, '', true, false, 'mid'
  from pn_new d
 where d.category like 'Midwifery · %' and not exists (
   select 1 from public.questions y
    where y.programme = 'mid' and y.q = d.q
 );

select programme, count(*) as council_qa_questions
  from public.questions
 where programme in ('gen','mid') and source = 'General Nursing Practice Bank 8 (Dec 2026)'
 group by programme order by programme;

commit;
