-- Oncology Nursing: practice questions for the "Oncology Nursing Illustrated II" lessons
-- (55 questions). Each explanation says why the right answer is right and why each wrong option is wrong.
-- Run in the Supabase SQL editor. Safe to run more than once: a question already in the
-- Oncology bank (same wording) is skipped. Only the Oncology Nursing app sees these.
--   Oncology · Common Cancers: 10
--   Oncology · Haematological Cancers & Transplant: 12
--   Oncology · Paediatric Oncology: 7
--   Oncology · Pharmacology & Calculations: 8
--   Oncology · Psychosocial Care, Ethics & Research: 8
--   Oncology · Vascular Access & Nutrition: 10
set lock_timeout = '10s';
begin;
create temporary table pn_new (n serial, category text, q text, opts jsonb, ans_idx int, exp text) on commit drop;
insert into pn_new (category, q, opts, ans_idx, exp) values
('Oncology · Haematological Cancers & Transplant', 'The triad of bone marrow failure in leukaemia is', '["Anaemia, neutropenia and thrombocytopenia", "Fever, jaundice and itching", "High haemoglobin, high platelets and high neutrophils", "Hypertension, oedema and proteinuria"]'::jsonb, 0, '✔ Anaemia, neutropenia and thrombocytopenia: Leukaemic cells crowd out normal red cells, white cells and platelets.

Why the other options are wrong:
✘ Fever, jaundice and itching: These are not the bone marrow failure triad.
✘ Hypertension, oedema and proteinuria: These suggest kidney disease.
✘ High haemoglobin, high platelets and high neutrophils: Normal cells are reduced, not increased.'),
('Oncology · Haematological Cancers & Transplant', 'Auer rods on a blood film suggest', '["Acute myeloid leukaemia", "Chronic lymphocytic leukaemia", "Iron deficiency anaemia", "Hodgkin lymphoma"]'::jsonb, 0, '✔ Acute myeloid leukaemia: Auer rods are needle-like inclusions in myeloid blasts.

Why the other options are wrong:
✘ Chronic lymphocytic leukaemia: CLL shows smudge cells.
✘ Iron deficiency anaemia: Iron deficiency shows small pale cells.
✘ Hodgkin lymphoma: Hodgkin lymphoma shows Reed-Sternberg cells in lymph nodes.'),
('Oncology · Haematological Cancers & Transplant', 'Which oral drug targets the BCR-ABL protein in chronic myeloid leukaemia?', '["Tamoxifen", "Imatinib", "Allopurinol", "Methotrexate"]'::jsonb, 1, '✔ Imatinib: Imatinib is a tyrosine kinase inhibitor that blocks the abnormal BCR-ABL enzyme.

Why the other options are wrong:
✘ Tamoxifen: Tamoxifen is a hormone therapy for breast cancer.
✘ Methotrexate: Methotrexate is an antimetabolite.
✘ Allopurinol: Allopurinol lowers uric acid.'),
('Oncology · Haematological Cancers & Transplant', 'Smudge cells on a blood film in an older adult suggest', '["Malaria", "Chronic lymphocytic leukaemia", "Sickle cell disease", "Acute myeloid leukaemia"]'::jsonb, 1, '✔ Chronic lymphocytic leukaemia: Fragile lymphocytes break when the slide is made.

Why the other options are wrong:
✘ Acute myeloid leukaemia: AML shows Auer rods.
✘ Sickle cell disease: Sickle cells are a different shape.
✘ Malaria: Malaria shows parasites in red cells.'),
('Oncology · Haematological Cancers & Transplant', 'How is the diagnosis of leukaemia confirmed?', '["ECG", "Urine test", "Bone marrow aspiration and trephine biopsy", "Chest X-ray"]'::jsonb, 2, '✔ Bone marrow aspiration and trephine biopsy: The marrow shows the proportion and type of blast cells.

Why the other options are wrong:
✘ Chest X-ray: An X-ray cannot diagnose leukaemia.
✘ Urine test: Urine does not show leukaemia.
✘ ECG: An ECG checks the heart.'),
('Oncology · Haematological Cancers & Transplant', 'Which feature is typical of Hodgkin lymphoma?', '["Bence Jones protein in urine", "Painless lymph node enlargement with Reed-Sternberg cells on biopsy", "White pupil reflex", "Auer rods in the blood"]'::jsonb, 1, '✔ Painless lymph node enlargement with Reed-Sternberg cells on biopsy: Nodes may become painful after drinking alcohol.

Why the other options are wrong:
✘ Auer rods in the blood: These are seen in AML.
✘ Bence Jones protein in urine: This suggests myeloma.
✘ White pupil reflex: This suggests retinoblastoma.'),
('Oncology · Haematological Cancers & Transplant', '"B symptoms" in lymphoma are', '["Bruising, bleeding and bone pain", "Fever, drenching night sweats and weight loss of more than 10%", "Back pain, bladder and bowel problems", "Breathlessness, bradycardia and blue lips"]'::jsonb, 1, '✔ Fever, drenching night sweats and weight loss of more than 10%: They indicate more active disease and affect staging.

Why the other options are wrong:
✘ Bruising, bleeding and bone pain: These are signs of marrow failure.
✘ Back pain, bladder and bowel problems: These suggest cord compression.
✘ Breathlessness, bradycardia and blue lips: These are not B symptoms.'),
('Oncology · Haematological Cancers & Transplant', 'In multiple myeloma, the CRAB features are', '["High calcium, renal failure, anaemia and bone lesions", "Cough, rash, arthritis and bleeding", "Constipation, rectal bleeding, abdominal pain and bloating", "Cyanosis, rigors, ascites and blindness"]'::jsonb, 0, '✔ High calcium, renal failure, anaemia and bone lesions: These are the main organ effects of myeloma.

Why the other options are wrong:
✘ Cough, rash, arthritis and bleeding: These are not CRAB features.
✘ Cyanosis, rigors, ascites and blindness: These are unrelated.
✘ Constipation, rectal bleeding, abdominal pain and bloating: These suggest bowel disease.'),
('Oncology · Haematological Cancers & Transplant', 'Which protein may be found in the urine of a patient with myeloma?', '["Bence Jones protein", "Bilirubin", "Glucose", "Ketones only"]'::jsonb, 0, '✔ Bence Jones protein: It is made of free light chains from abnormal plasma cells.

Why the other options are wrong:
✘ Glucose: Glucose in urine suggests diabetes.
✘ Bilirubin: Bilirubin suggests liver disease.
✘ Ketones only: Ketones suggest starvation or DKA.'),
('Oncology · Haematological Cancers & Transplant', 'An autologous stem cell transplant uses stem cells from', '["An animal donor", "A matched sibling donor", "The patient themselves", "An umbilical cord from another baby"]'::jsonb, 2, '✔ The patient themselves: Cells are collected before high-dose treatment and returned afterwards.

Why the other options are wrong:
✘ A matched sibling donor: That is an allogeneic transplant.
✘ An umbilical cord from another baby: Cord blood transplants are allogeneic.
✘ An animal donor: Animal cells are not used.'),
('Oncology · Haematological Cancers & Transplant', 'Graft-versus-host disease occurs when', '["Cancer cells spread to the graft site", "Donor immune cells attack the recipient''s tissues after allogeneic transplant", "The patient has their own stem cells returned", "The patient''s immune system rejects a kidney"]'::jsonb, 1, '✔ Donor immune cells attack the recipient''s tissues after allogeneic transplant: It mainly affects the skin, gut and liver.

Why the other options are wrong:
✘ The patient''s immune system rejects a kidney: That is organ rejection.
✘ Cancer cells spread to the graft site: This is not GVHD.
✘ The patient has their own stem cells returned: GVHD does not happen with autologous transplant.'),
('Oncology · Haematological Cancers & Transplant', 'During the aplastic phase after stem cell transplant, the main nursing priority is', '["Giving IM injections daily", "Encouraging visitors with colds to visit", "Fresh flowers and plants in the room", "Preventing infection with protective isolation and strict hand hygiene"]'::jsonb, 3, '✔ Preventing infection with protective isolation and strict hand hygiene: The patient has almost no white cells for 2–3 weeks.

Why the other options are wrong:
✘ Encouraging visitors with colds to visit: This exposes the patient to infection.
✘ Giving IM injections daily: Low platelets make IM injections unsafe.
✘ Fresh flowers and plants in the room: These can carry fungi and bacteria.'),
('Oncology · Paediatric Oncology', 'The most common cancer in children is', '["Lung cancer", "Chronic lymphocytic leukaemia", "Acute lymphoblastic leukaemia", "Breast cancer"]'::jsonb, 2, '✔ Acute lymphoblastic leukaemia: ALL peaks at 2–5 years of age and has a good cure rate.

Why the other options are wrong:
✘ Lung cancer: Lung cancer is very rare in children.
✘ Breast cancer: Breast cancer is very rare in children.
✘ Chronic lymphocytic leukaemia: CLL is a disease of older adults.'),
('Oncology · Paediatric Oncology', 'A 6-year-old in Nigeria has a fast-growing swelling of the jaw. The most likely diagnosis is', '["Wilms tumour", "Retinoblastoma", "Burkitt lymphoma", "Dental abscess only"]'::jsonb, 2, '✔ Burkitt lymphoma: Endemic Burkitt lymphoma affects the jaw in children in malaria areas and is linked to EBV.

Why the other options are wrong:
✘ Dental abscess only: An abscess is painful and does not grow this fast with a mass.
✘ Retinoblastoma: Retinoblastoma affects the eye.
✘ Wilms tumour: Wilms tumour is in the kidney.'),
('Oncology · Paediatric Oncology', 'Why is a child with Burkitt lymphoma at high risk of tumour lysis syndrome when chemotherapy starts?', '["The tumour grows fast and many cells die at once", "Burkitt lymphoma causes low potassium", "Chemotherapy does not work on Burkitt lymphoma", "The child is always dehydrated from birth"]'::jsonb, 0, '✔ The tumour grows fast and many cells die at once: Massive cell death releases potassium, phosphate and uric acid.

Why the other options are wrong:
✘ The child is always dehydrated from birth: This is not the cause.
✘ Chemotherapy does not work on Burkitt lymphoma: It is very chemosensitive, which causes the risk.
✘ Burkitt lymphoma causes low potassium: TLS causes high potassium.'),
('Oncology · Paediatric Oncology', 'Why should the abdomen of a child with a suspected Wilms tumour not be palpated repeatedly?', '["Palpation causes hypoglycaemia", "The tumour may rupture and spread cancer cells", "The tumour is in the chest", "It is always too painful to touch"]'::jsonb, 1, '✔ The tumour may rupture and spread cancer cells: Handling is limited and a sign may be placed on the bed.

Why the other options are wrong:
✘ It is always too painful to touch: The mass is often painless.
✘ Palpation causes hypoglycaemia: This is not a risk.
✘ The tumour is in the chest: Wilms tumour is in the kidney.'),
('Oncology · Paediatric Oncology', 'A white pupil reflex (leukocoria) in a young child suggests', '["Retinoblastoma", "Conjunctivitis", "Vitamin A excess", "Normal development"]'::jsonb, 0, '✔ Retinoblastoma: A white reflex in a photograph or on examination needs urgent eye review.

Why the other options are wrong:
✘ Conjunctivitis: Conjunctivitis causes red, sticky eyes.
✘ Normal development: A white reflex is never normal.
✘ Vitamin A excess: This does not cause leukocoria.'),
('Oncology · Paediatric Oncology', 'Which is a late effect of cisplatin given in childhood?', '["Improved fertility", "Hearing loss", "Excessive height", "Hair growth on the palms"]'::jsonb, 1, '✔ Hearing loss: Cisplatin damages the hair cells of the inner ear, so hearing is tested.

Why the other options are wrong:
✘ Hair growth on the palms: This is not a recognised effect.
✘ Excessive height: Treatment more often reduces growth.
✘ Improved fertility: Treatment can reduce fertility.'),
('Oncology · Paediatric Oncology', 'Which approach helps a young child cope with painful procedures during cancer treatment?', '["Telling the child it will not hurt when it will", "Play preparation, a parent present and numbing cream before needles", "Holding the child down without explanation", "Sending the parents away during procedures"]'::jsonb, 1, '✔ Play preparation, a parent present and numbing cream before needles: These reduce fear and pain.

Why the other options are wrong:
✘ Holding the child down without explanation: This increases fear.
✘ Telling the child it will not hurt when it will: Dishonesty damages trust.
✘ Sending the parents away during procedures: Parents usually comfort the child.'),
('Oncology · Common Cancers', 'The main risk factor for lung cancer is', '["Smoking tobacco", "Regular exercise", "Eating fruit", "Drinking cold water"]'::jsonb, 0, '✔ Smoking tobacco: Most lung cancers are caused by smoking; passive smoking also increases risk.

Why the other options are wrong:
✘ Drinking cold water: This is not a risk factor.
✘ Regular exercise: Exercise lowers cancer risk.
✘ Eating fruit: Fruit is protective.'),
('Oncology · Common Cancers', 'Which lung cancer type grows fast and can cause hormone syndromes such as SIADH?', '["Adenocarcinoma of the prostate", "Small cell lung cancer", "Squamous cell carcinoma of the cervix", "Basal cell carcinoma"]'::jsonb, 1, '✔ Small cell lung cancer: It arises from neuroendocrine cells that can release hormones.

Why the other options are wrong:
✘ Basal cell carcinoma: This is a skin cancer.
✘ Squamous cell carcinoma of the cervix: This is a cervical cancer.
✘ Adenocarcinoma of the prostate: This is prostate cancer.'),
('Oncology · Common Cancers', 'Which is a warning sign of colorectal cancer?', '["Change in bowel habit with blood in the stool", "Painless neck lump in a teenager only", "Bleeding after sexual intercourse", "A white pupil reflex"]'::jsonb, 0, '✔ Change in bowel habit with blood in the stool: These need investigation, especially over age 50.

Why the other options are wrong:
✘ A white pupil reflex: This suggests retinoblastoma.
✘ Painless neck lump in a teenager only: This suggests lymphoma.
✘ Bleeding after sexual intercourse: This suggests cervical cancer.'),
('Oncology · Common Cancers', 'A colostomy compared with an ileostomy usually produces', '["Urine", "Liquid output with a high risk of dehydration", "More formed stool and is often on the left side of the abdomen", "No output at all"]'::jsonb, 2, '✔ More formed stool and is often on the left side of the abdomen: Water has been absorbed by the colon before the stoma.

Why the other options are wrong:
✘ Liquid output with a high risk of dehydration: This describes an ileostomy.
✘ Urine: A urostomy drains urine.
✘ No output at all: A working stoma produces output.'),
('Oncology · Common Cancers', 'A new stoma looks dark purple to black. What should the nurse do?', '["Report it urgently because the stoma has a poor blood supply", "Apply ice to the stoma", "Cut the bag smaller to tighten around it", "Record it as normal"]'::jsonb, 0, '✔ Report it urgently because the stoma has a poor blood supply: A healthy stoma is pink-red and moist; dark colour suggests ischaemia or necrosis.

Why the other options are wrong:
✘ Record it as normal: A black stoma is not normal.
✘ Apply ice to the stoma: This would worsen the blood supply.
✘ Cut the bag smaller to tighten around it: This could damage the stoma.'),
('Oncology · Common Cancers', 'How large should the opening of a stoma bag be cut?', '["Size does not matter", "About 2–3 mm larger than the stoma", "Exactly the same size so it is tight", "2 cm larger"]'::jsonb, 1, '✔ About 2–3 mm larger than the stoma: This protects the skin without squeezing the stoma.

Why the other options are wrong:
✘ Exactly the same size so it is tight: A tight bag can injure the stoma.
✘ 2 cm larger: Exposed skin becomes sore from output.
✘ Size does not matter: Correct size protects the skin.'),
('Oncology · Common Cancers', 'Which group has a high risk of prostate cancer?', '["Men under 20", "Young women", "Older Black men", "Children"]'::jsonb, 2, '✔ Older Black men: Prostate cancer is more common and often more aggressive in men of African descent.

Why the other options are wrong:
✘ Young women: Women do not have a prostate.
✘ Children: Prostate cancer is a disease of older men.
✘ Men under 20: It is very rare at this age.'),
('Oncology · Common Cancers', 'Which side effect is common with androgen deprivation therapy for prostate cancer?', '["Increased testosterone and hair growth", "Bladder haemorrhage", "Hearing loss", "Hot flushes and loss of bone density"]'::jsonb, 3, '✔ Hot flushes and loss of bone density: Lowering testosterone causes flushes, weight gain and osteoporosis.

Why the other options are wrong:
✘ Increased testosterone and hair growth: The therapy lowers testosterone.
✘ Hearing loss: This is not a typical effect.
✘ Bladder haemorrhage: This is linked with cyclophosphamide.'),
('Oncology · Common Cancers', 'Which measure best prevents hepatocellular carcinoma in Nigeria?', '["Avoiding all vaccines", "Regular alcohol intake", "Hepatitis B vaccination at birth", "Eating more groundnuts stored damp"]'::jsonb, 2, '✔ Hepatitis B vaccination at birth: Hepatitis B infection is the main cause of liver cancer in Nigeria.

Why the other options are wrong:
✘ Eating more groundnuts stored damp: Damp storage grows aflatoxin-producing mould.
✘ Regular alcohol intake: Alcohol increases liver damage.
✘ Avoiding all vaccines: Vaccination prevents hepatitis B.'),
('Oncology · Common Cancers', 'Which risk factors are most linked to head and neck cancers?', '["High fruit intake", "Regular dental check-ups", "Tobacco and alcohol", "Drinking water"]'::jsonb, 2, '✔ Tobacco and alcohol: Together they greatly increase the risk; HPV also causes some throat cancers.

Why the other options are wrong:
✘ High fruit intake: Fruit is protective.
✘ Regular dental check-ups: These help early detection.
✘ Drinking water: Water is not a risk.'),
('Oncology · Vascular Access & Nutrition', 'Why are vesicant chemotherapy drugs often given through a central venous access device?', '["Central lines never get infected", "Central lines make the drug stronger", "The large vein near the heart dilutes the drug quickly, reducing damage and extravasation risk", "It is quicker to insert than a cannula"]'::jsonb, 2, '✔ The large vein near the heart dilutes the drug quickly, reducing damage and extravasation risk: Small peripheral veins are easily damaged.

Why the other options are wrong:
✘ Central lines make the drug stronger: The drug strength is the same.
✘ Central lines never get infected: Line infection is a real risk.
✘ It is quicker to insert than a cannula: Insertion is more complex.'),
('Oncology · Vascular Access & Nutrition', 'What confirms the tip position of a newly inserted central venous catheter before use?', '["Listening to the chest", "Blood glucose test", "A chest X-ray", "Flushing with 50 ml quickly"]'::jsonb, 2, '✔ A chest X-ray: It shows the tip near the junction of the vena cava and right atrium and excludes pneumothorax.

Why the other options are wrong:
✘ Listening to the chest: This cannot show the tip.
✘ Blood glucose test: This is unrelated.
✘ Flushing with 50 ml quickly: This does not confirm position.'),
('Oncology · Vascular Access & Nutrition', 'Why is a 10 ml or larger syringe used to flush a central line?', '["Size does not matter", "Small syringes hold too much fluid", "Smaller syringes create higher pressure that can rupture the catheter", "Large syringes give the drug faster"]'::jsonb, 2, '✔ Smaller syringes create higher pressure that can rupture the catheter: Larger syringes give lower pressure.

Why the other options are wrong:
✘ Small syringes hold too much fluid: Small syringes hold less.
✘ Large syringes give the drug faster: The aim is safe pressure.
✘ Size does not matter: Pressure depends on syringe size.'),
('Oncology · Vascular Access & Nutrition', 'How is the hub of a central line cleaned before access?', '["Not cleaned if the patient is not febrile", "Wiped once with water", "Scrubbed for about 15 seconds with 2% chlorhexidine in 70% alcohol and allowed to dry", "Blown dry with the mouth"]'::jsonb, 2, '✔ Scrubbed for about 15 seconds with 2% chlorhexidine in 70% alcohol and allowed to dry: Most line infections start at the hub.

Why the other options are wrong:
✘ Wiped once with water: Water does not disinfect.
✘ Not cleaned if the patient is not febrile: Hubs are cleaned every time.
✘ Blown dry with the mouth: This contaminates the hub.'),
('Oncology · Vascular Access & Nutrition', 'A patient has fever and rigors each time the central line is flushed. What is suspected?', '["Central line-associated bloodstream infection", "Hypoglycaemia", "Normal reaction to saline", "Extravasation"]'::jsonb, 0, '✔ Central line-associated bloodstream infection: Flushing releases organisms from the line into the blood.

Why the other options are wrong:
✘ Normal reaction to saline: Saline does not cause rigors.
✘ Extravasation: Extravasation causes local pain and swelling.
✘ Hypoglycaemia: This does not cause rigors with flushing.'),
('Oncology · Vascular Access & Nutrition', 'A central line will not flush. What should the nurse avoid?', '["Checking the clamps and kinks", "Forcing the flush", "Changing the patient''s position", "Reporting it to the team"]'::jsonb, 1, '✔ Forcing the flush: Force can rupture the catheter or push a clot into the circulation.

Why the other options are wrong:
✘ Checking the clamps and kinks: This is the correct first step.
✘ Changing the patient''s position: This can free a line against a vessel wall.
✘ Reporting it to the team: Reporting is correct.'),
('Oncology · Vascular Access & Nutrition', 'What type of needle is used to access an implanted port?', '["A suture needle", "An ordinary hypodermic needle", "A spinal needle", "A non-coring (Huber) needle"]'::jsonb, 3, '✔ A non-coring (Huber) needle: It does not cut out pieces of the port''s silicone septum.

Why the other options are wrong:
✘ An ordinary hypodermic needle: This cores the septum and damages it.
✘ A spinal needle: This is used for lumbar puncture.
✘ A suture needle: This is for surgery.'),
('Oncology · Vascular Access & Nutrition', 'Cancer cachexia is best described as', '["Dehydration only", "Simple weight loss from dieting", "Weight gain from steroids", "Loss of muscle and weight that cannot be fully reversed by normal nutrition"]'::jsonb, 3, '✔ Loss of muscle and weight that cannot be fully reversed by normal nutrition: It is driven by inflammation and tumour chemicals.

Why the other options are wrong:
✘ Simple weight loss from dieting: Cachexia is not intentional.
✘ Weight gain from steroids: This is the opposite.
✘ Dehydration only: Cachexia is loss of muscle and fat.'),
('Oncology · Vascular Access & Nutrition', 'Which advice helps a patient with a metallic taste during chemotherapy?', '["Drink alcohol before meals", "Stop eating until treatment ends", "Eat only very hot spicy food", "Use plastic cutlery and try cold or tart foods"]'::jsonb, 3, '✔ Use plastic cutlery and try cold or tart foods: These reduce the metallic taste.

Why the other options are wrong:
✘ Stop eating until treatment ends: This leads to malnutrition.
✘ Eat only very hot spicy food: This may irritate the mouth.
✘ Drink alcohol before meals: Alcohol irritates the mouth.'),
('Oncology · Vascular Access & Nutrition', 'When is parenteral nutrition (TPN) used for a cancer patient?', '["When the gut cannot be used or cannot absorb enough", "For every patient on chemotherapy", "When the patient is hungry", "To replace a working nasogastric feed"]'::jsonb, 0, '✔ When the gut cannot be used or cannot absorb enough: The enteral route is always preferred if it works.

Why the other options are wrong:
✘ For every patient on chemotherapy: Most patients can eat or use tube feeds.
✘ When the patient is hungry: Hunger is managed with food.
✘ To replace a working nasogastric feed: Enteral feeding is preferred.'),
('Oncology · Pharmacology & Calculations', 'Trastuzumab is used in breast cancer that is', '["Oestrogen receptor positive only", "Any cancer without testing", "HER2 positive", "Triple negative"]'::jsonb, 2, '✔ HER2 positive: It targets the HER2 receptor on cancer cells.

Why the other options are wrong:
✘ Oestrogen receptor positive only: This is treated with hormone therapy.
✘ Triple negative: These lack HER2, so trastuzumab does not work.
✘ Any cancer without testing: Testing for HER2 is required.'),
('Oncology · Pharmacology & Calculations', 'Before and during trastuzumab therapy, which organ''s function must be monitored?', '["The skin only", "The ears", "The heart", "The eyes"]'::jsonb, 2, '✔ The heart: Trastuzumab can cause heart failure, so an echocardiogram is done.

Why the other options are wrong:
✘ The eyes: This is not the main concern.
✘ The ears: Hearing loss is linked with cisplatin.
✘ The skin only: The heart is the main concern.'),
('Oncology · Pharmacology & Calculations', 'Rituximab targets which marker?', '["BCR-ABL", "Oestrogen receptor", "CD20 on B lymphocytes", "HER2"]'::jsonb, 2, '✔ CD20 on B lymphocytes: It is used in B-cell lymphomas and CLL.

Why the other options are wrong:
✘ HER2: This is trastuzumab''s target.
✘ BCR-ABL: This is imatinib''s target.
✘ Oestrogen receptor: This is tamoxifen''s target.'),
('Oncology · Pharmacology & Calculations', 'A patient receiving the first dose of a monoclonal antibody develops fever, chills and low BP. What should the nurse do first?', '["Increase the infusion rate to finish quickly", "Give a second dose at once", "Stop the infusion and assess the patient", "Ignore it as normal"]'::jsonb, 2, '✔ Stop the infusion and assess the patient: An infusion reaction is managed by stopping and treating, then the doctor decides on restarting.

Why the other options are wrong:
✘ Increase the infusion rate to finish quickly: This worsens the reaction.
✘ Ignore it as normal: A reaction needs action.
✘ Give a second dose at once: This is dangerous.'),
('Oncology · Pharmacology & Calculations', 'Bevacizumab blocks the formation of new blood vessels. Which side effect is linked with it?', '["Improved wound healing", "Hair growth", "Low blood pressure only", "High blood pressure and poor wound healing"]'::jsonb, 3, '✔ High blood pressure and poor wound healing: Blocking VEGF affects vessels and healing.

Why the other options are wrong:
✘ Hair growth: This is not a typical effect.
✘ Low blood pressure only: BP usually rises.
✘ Improved wound healing: Healing is delayed.'),
('Oncology · Pharmacology & Calculations', 'Aromatase inhibitors such as letrozole are used in', '["Men with lung cancer", "Premenopausal women without ovarian suppression", "Children with leukaemia", "Postmenopausal women with hormone-receptor-positive breast cancer"]'::jsonb, 3, '✔ Postmenopausal women with hormone-receptor-positive breast cancer: They stop oestrogen being made in fat tissue after menopause.

Why the other options are wrong:
✘ Children with leukaemia: They are not used in leukaemia.
✘ Men with lung cancer: They are not used in lung cancer.
✘ Premenopausal women without ovarian suppression: The ovaries still make oestrogen before menopause.'),
('Oncology · Pharmacology & Calculations', 'Pembrolizumab and nivolumab are examples of', '["Alkylating agents", "Antiemetics", "Opioids", "Immune checkpoint inhibitors"]'::jsonb, 3, '✔ Immune checkpoint inhibitors: They release the brakes on T cells so the immune system attacks cancer.

Why the other options are wrong:
✘ Alkylating agents: These are cytotoxic chemotherapy.
✘ Antiemetics: These treat nausea.
✘ Opioids: These are pain relievers.'),
('Oncology · Pharmacology & Calculations', 'A patient who had immunotherapy two months ago develops severe diarrhoea. What is most important?', '["Report it urgently because it may be immune-related colitis needing steroids", "Give loperamide only and tell no one", "Wait for it to settle by itself over weeks", "Assume it cannot be related to immunotherapy"]'::jsonb, 0, '✔ Report it urgently because it may be immune-related colitis needing steroids: Immune side effects can start months after a dose.

Why the other options are wrong:
✘ Wait for it to settle by itself over weeks: Colitis can become severe.
✘ Give loperamide only and tell no one: The team must assess for colitis.
✘ Assume it cannot be related to immunotherapy: Late effects are typical.'),
('Oncology · Psychosocial Care, Ethics & Research', 'In the SPIKES model, what is the first step?', '["Setting up a private, calm place for the conversation", "Giving the diagnosis straight away", "Asking the family to leave in every case", "Planning the treatment"]'::jsonb, 0, '✔ Setting up a private, calm place for the conversation: A good setting shows respect and allows privacy.

Why the other options are wrong:
✘ Giving the diagnosis straight away: Information comes later, after checking perception.
✘ Planning the treatment: Strategy is the last step.
✘ Asking the family to leave in every case: The patient chooses who is present.'),
('Oncology · Psychosocial Care, Ethics & Research', 'In SPIKES, the "P" step means', '["Finding out what the patient already knows or suspects", "Praying with the patient", "Planning the funeral", "Prescribing medication"]'::jsonb, 0, '✔ Finding out what the patient already knows or suspects: This helps match the information to their understanding.

Why the other options are wrong:
✘ Prescribing medication: This is not part of SPIKES.
✘ Planning the funeral: This is not appropriate.
✘ Praying with the patient: This is not the P step.'),
('Oncology · Psychosocial Care, Ethics & Research', 'When should fertility preservation be discussed with a young adult starting chemotherapy?', '["Never, because cancer comes first", "Only after treatment ends", "Before treatment starts", "Only if the patient asks"]'::jsonb, 2, '✔ Before treatment starts: Sperm, eggs or embryos must be stored before chemotherapy damages them.

Why the other options are wrong:
✘ Only after treatment ends: It may be too late.
✘ Only if the patient asks: Staff should raise it.
✘ Never, because cancer comes first: Fertility matters to quality of life.'),
('Oncology · Psychosocial Care, Ethics & Research', 'Why is contraception advised during chemotherapy?', '["Contraception improves the effect of chemotherapy", "Pregnancy makes chemotherapy stronger", "Chemotherapy drugs can harm a developing baby", "Chemotherapy always causes permanent sterility"]'::jsonb, 2, '✔ Chemotherapy drugs can harm a developing baby: Many cytotoxic drugs cause birth defects.

Why the other options are wrong:
✘ Chemotherapy always causes permanent sterility: Fertility may recover; pregnancy is still possible.
✘ Pregnancy makes chemotherapy stronger: This is not the reason.
✘ Contraception improves the effect of chemotherapy: It has no such effect.'),
('Oncology · Psychosocial Care, Ethics & Research', 'A patient says cancer is a punishment from God and wants to stop treatment for prayer only. What is the best nursing response?', '["Force them to continue treatment", "Ignore the comment", "Tell them their belief is foolish", "Listen with respect, explore their beliefs and fears, and involve their faith leader and the team"]'::jsonb, 3, '✔ Listen with respect, explore their beliefs and fears, and involve their faith leader and the team: Respectful dialogue supports informed choice.

Why the other options are wrong:
✘ Tell them their belief is foolish: This damages trust.
✘ Force them to continue treatment: A competent patient may refuse.
✘ Ignore the comment: Spiritual concerns need attention.'),
('Oncology · Psychosocial Care, Ethics & Research', 'A patient in a cancer clinical trial wants to withdraw. What is correct?', '["They lose the right to hospital treatment", "They must finish the trial once they have signed", "They can withdraw at any time without losing their usual care", "They must pay back the trial costs"]'::jsonb, 2, '✔ They can withdraw at any time without losing their usual care: Participation is voluntary.

Why the other options are wrong:
✘ They must finish the trial once they have signed: Consent can be withdrawn.
✘ They lose the right to hospital treatment: Care continues.
✘ They must pay back the trial costs: This is not allowed.'),
('Oncology · Psychosocial Care, Ethics & Research', 'Which ethical principle is respected when a competent patient''s decision to refuse chemotherapy is accepted?', '["Autonomy", "Beneficence", "Justice", "Non-maleficence"]'::jsonb, 0, '✔ Autonomy: Autonomy is the right to make informed decisions about one''s own care.

Why the other options are wrong:
✘ Beneficence: Beneficence is doing good.
✘ Non-maleficence: This is avoiding harm.
✘ Justice: Justice is fairness.'),
('Oncology · Psychosocial Care, Ethics & Research', 'A patient newly told of cancer says "There must be a mistake with the test." This reflects which stage of grief?', '["Acceptance", "Bargaining", "Denial", "Anger"]'::jsonb, 2, '✔ Denial: Denial is a common first reaction that protects the person from shock.

Why the other options are wrong:
✘ Acceptance: Acceptance comes later.
✘ Bargaining: Bargaining involves making deals.
✘ Anger: Anger shows as blaming or rage.');

insert into public.questions (id, topic, source, q, opts, ans_idx, exp, category, category_icon, is_active, is_legacy, programme)
select (select coalesce(max(id), 0) from public.questions) + row_number() over (order by d.n),
       d.category, 'Oncology Nursing Illustrated II (Dec 2026)', d.q, d.opts, d.ans_idx, d.exp, d.category, '', true, false, 'onc'
  from pn_new d
 where not exists (
   select 1 from public.questions y
    where y.programme = 'onc' and y.q = d.q
 );

select count(*) as new_class_note_questions
  from public.questions
 where programme = 'onc' and source = 'Oncology Nursing Illustrated II (Dec 2026)';

commit;
