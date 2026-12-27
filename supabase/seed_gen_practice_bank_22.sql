-- General Nursing Practice Bank 22: Pharmacology (GNS 125–223), matched to the new illustrated Pharmacology lessons
-- (54 questions). Each explanation says why the right answer is right and why each wrong option is wrong.
-- Run in the Supabase SQL editor. Safe to run more than once: a question already in that app's bank
-- (same wording) is skipped. All questions go to the General Nursing & Midwifery app (gen);
-- the 'Midwifery · ...' questions are also added to the Midwifery app (mid).
--   GNS 125–223 · Pharmacology: 54
set lock_timeout = '10s';
begin;
create temporary table pn_new (n serial, category text, q text, opts jsonb, ans_idx int, exp text) on commit drop;
insert into pn_new (category, q, opts, ans_idx, exp) values
('GNS 125–223 · Pharmacology', 'The generic name of a drug is', '["Its approved, non-proprietary name, such as paracetamol", "The name given by one manufacturer", "The name of the pharmacy", "Its full chemical formula"]'::jsonb, 0, '✔ Its approved, non-proprietary name, such as paracetamol: Brand names (e.g. Panadol) differ between makers; prescribing by generic name avoids confusion and double dosing.

Why the other options are wrong:
✘ The name given by one manufacturer: That is a brand name.
✘ Its full chemical formula: That is the chemical name.
✘ The name of the pharmacy: Not correct.'),
('GNS 125–223 · Pharmacology', 'Most drug metabolism takes place in the', '["Liver", "Kidneys", "Lungs", "Skin"]'::jsonb, 0, '✔ Liver: Liver disease slows metabolism, so drugs can build up and cause toxicity.

Why the other options are wrong:
✘ Kidneys: The kidneys mainly excrete drugs.
✘ Lungs: Lungs excrete some gases.
✘ Skin: Not the main site.'),
('GNS 125–223 · Pharmacology', 'A patient with kidney failure is at risk of toxicity from drugs such as', '["Only drugs metabolised by the liver", "Gentamicin and digoxin, which are excreted by the kidneys", "Only topical creams", "No drugs at all"]'::jsonb, 1, '✔ Gentamicin and digoxin, which are excreted by the kidneys: Doses are reduced and blood levels monitored.

Why the other options are wrong:
✘ Only drugs metabolised by the liver: Kidney-excreted drugs are the concern.
✘ No drugs at all: Many drugs accumulate.
✘ Only topical creams: Not the main concern.'),
('GNS 125–223 · Pharmacology', 'GTN is given sublingually rather than swallowed because', '["It only works on the tongue", "Swallowed GTN is largely destroyed by first-pass metabolism in the liver", "It is too large to swallow", "It tastes better under the tongue"]'::jsonb, 1, '✔ Swallowed GTN is largely destroyed by first-pass metabolism in the liver: Under the tongue it enters the blood directly and acts in minutes.

Why the other options are wrong:
✘ It tastes better under the tongue: Not the reason.
✘ It is too large to swallow: Not the reason.
✘ It only works on the tongue: It acts on blood vessels.'),
('GNS 125–223 · Pharmacology', 'A loading dose is given to', '["Replace the maintenance dose permanently", "Test for allergy", "Reach a therapeutic blood level quickly for drugs with a long half-life", "Reduce side effects"]'::jsonb, 2, '✔ Reach a therapeutic blood level quickly for drugs with a long half-life: Maintenance doses then keep the level steady.

Why the other options are wrong:
✘ Reduce side effects: Not its purpose.
✘ Test for allergy: Not its purpose.
✘ Replace the maintenance dose permanently: Maintenance doses follow.'),
('GNS 125–223 · Pharmacology', 'A drug that binds to a receptor and blocks it is called', '["A placebo", "An antagonist", "A vaccine", "An agonist"]'::jsonb, 1, '✔ An antagonist: For example, propranolol blocks beta receptors and naloxone blocks opioid receptors.

Why the other options are wrong:
✘ An agonist: An agonist activates the receptor.
✘ A placebo: Not correct.
✘ A vaccine: Not correct.'),
('GNS 125–223 · Pharmacology', 'An example of a drug known to harm the fetus (teratogen) is', '["Paracetamol at normal doses", "Sodium valproate", "Folic acid", "Iron tablets"]'::jsonb, 1, '✔ Sodium valproate: Others include warfarin, ACE inhibitors, isotretinoin and tetracyclines; check pregnancy status before prescribing.

Why the other options are wrong:
✘ Paracetamol at normal doses: Considered safe in pregnancy.
✘ Folic acid: Protective.
✘ Iron tablets: Safe in pregnancy.'),
('GNS 125–223 · Pharmacology', 'Polypharmacy in older people increases the risk of', '["Drug interactions, falls, confusion and adverse reactions", "Better health in all cases", "Lower costs", "Faster drug clearance"]'::jsonb, 0, '✔ Drug interactions, falls, confusion and adverse reactions: Review medicines regularly and stop those no longer needed.

Why the other options are wrong:
✘ Better health in all cases: Not necessarily.
✘ Faster drug clearance: Older people clear drugs more slowly.
✘ Lower costs: Usually higher.'),
('GNS 125–223 · Pharmacology', 'Want 750 mg; tablets are 250 mg. The number of tablets to give is', '["3", "4", "2", "0.3"]'::jsonb, 0, '✔ 3: 750 ÷ 250 = 3 tablets.

Why the other options are wrong:
✘ 2: That gives 500 mg.
✘ 4: That gives 1,000 mg.
✘ 0.3: The ratio was inverted.'),
('GNS 125–223 · Pharmacology', 'Prescribed paracetamol 240 mg; syrup is 120 mg in 5 ml. The volume to give is', '["20 ml", "5 ml", "10 ml", "2.5 ml"]'::jsonb, 2, '✔ 10 ml: 240 ÷ 120 × 5 = 10 ml.

Why the other options are wrong:
✘ 5 ml: That gives 120 mg.
✘ 2.5 ml: That gives 60 mg.
✘ 20 ml: That gives 480 mg.'),
('GNS 125–223 · Pharmacology', 'Prescribed gentamicin 120 mg IV; available as 40 mg/ml. The volume to draw up is', '["4 ml", "3 ml", "0.33 ml", "1.5 ml"]'::jsonb, 1, '✔ 3 ml: 120 ÷ 40 × 1 = 3 ml.

Why the other options are wrong:
✘ 1.5 ml: That gives 60 mg.
✘ 4 ml: That gives 160 mg.
✘ 0.33 ml: The ratio was inverted.'),
('GNS 125–223 · Pharmacology', '0.25 g is equal to', '["2,500 mg", "25 mg", "2.5 mg", "250 mg"]'::jsonb, 3, '✔ 250 mg: 1 g = 1,000 mg, so 0.25 × 1,000 = 250 mg.

Why the other options are wrong:
✘ 25 mg: Decimal error.
✘ 2,500 mg: Decimal error.
✘ 2.5 mg: Decimal error.'),
('GNS 125–223 · Pharmacology', '500 ml of normal saline is to run over 4 hours with a 20 drops/ml set. The drip rate is about', '["125 drops per minute", "84 drops per minute", "42 drops per minute", "20 drops per minute"]'::jsonb, 2, '✔ 42 drops per minute: 500 × 20 ÷ 240 = 41.7, so about 42 drops/min.

Why the other options are wrong:
✘ 125 drops per minute: 125 is the ml/hour rate.
✘ 20 drops per minute: Too slow.
✘ 84 drops per minute: Double.'),
('GNS 125–223 · Pharmacology', '1 litre of fluid is to run over 8 hours by infusion pump. The rate to set is', '["12.5 ml per hour", "250 ml per hour", "125 ml per hour", "80 ml per hour"]'::jsonb, 2, '✔ 125 ml per hour: 1,000 ÷ 8 = 125 ml/h.

Why the other options are wrong:
✘ 80 ml per hour: Too slow.
✘ 250 ml per hour: Would finish in 4 hours.
✘ 12.5 ml per hour: Decimal error.'),
('GNS 125–223 · Pharmacology', '5% dextrose contains', '["5 g of glucose in every 100 ml (50 g per litre)", "5 g per litre", "50 g per 100 ml", "5 mg per ml"]'::jsonb, 0, '✔ 5 g of glucose in every 100 ml (50 g per litre): Percentage solutions show grams per 100 ml.

Why the other options are wrong:
✘ 5 mg per ml: That would be 0.5%.
✘ 50 g per 100 ml: That is 50% dextrose.
✘ 5 g per litre: That would be 0.5%.'),
('GNS 125–223 · Pharmacology', 'Adrenaline 1:1000 contains', '["10 mg in 1 ml", "1 mg in 1 ml", "0.1 mg in 1 ml", "1 mg in 10 ml"]'::jsonb, 1, '✔ 1 mg in 1 ml: 1:1000 means 1 g in 1,000 ml; 1:10,000 is 1 mg in 10 ml, used IV in cardiac arrest.

Why the other options are wrong:
✘ 1 mg in 10 ml: That is 1:10,000.
✘ 10 mg in 1 ml: Too strong.
✘ 0.1 mg in 1 ml: That is 1:10,000.'),
('GNS 125–223 · Pharmacology', 'In handwritten prescriptions, "micrograms" should be written', '["In full, never abbreviated as µg or mcg", "As \"mg\" to save time", "As \"u\"", "As \"µg\" only"]'::jsonb, 0, '✔ In full, never abbreviated as µg or mcg: Abbreviations can be misread as mg, causing a 1,000-fold overdose.

Why the other options are wrong:
✘ As "mg" to save time: Dangerous confusion.
✘ As "µg" only: Can be misread.
✘ As "u": That abbreviation is unsafe and means units.'),
('GNS 125–223 · Pharmacology', 'Before giving any medicine, the nurse should identify the patient by', '["Recognising the face only", "Checking at least two identifiers, such as name and hospital number or date of birth, against the prescription and identity band", "Asking \"Are you Mr Ade?\"", "The bed number only"]'::jsonb, 1, '✔ Checking at least two identifiers, such as name and hospital number or date of birth, against the prescription and identity band: Bed numbers and answering to a name are unreliable.

Why the other options are wrong:
✘ The bed number only: Patients move beds.
✘ Asking "Are you Mr Ade?": Confused patients may say yes.
✘ Recognising the face only: Not reliable.'),
('GNS 125–223 · Pharmacology', 'Modified-release (SR or MR) tablets should not be crushed because', '["Crushing makes them inactive in every case", "Crushing may release the whole dose at once, causing toxicity", "They taste bad when crushed", "They are too hard to crush"]'::jsonb, 1, '✔ Crushing may release the whole dose at once, causing toxicity: Ask the pharmacist for an alternative if the patient cannot swallow.

Why the other options are wrong:
✘ They taste bad when crushed: Not the main reason.
✘ Crushing makes them inactive in every case: The danger is dose dumping.
✘ They are too hard to crush: Not the reason.'),
('GNS 125–223 · Pharmacology', 'The preferred site for IM injection in an infant is the', '["Vastus lateralis (anterolateral thigh)", "Deltoid for all vaccines in newborns", "Forearm", "Dorsogluteal buttock"]'::jsonb, 0, '✔ Vastus lateralis (anterolateral thigh): It is large and free of major nerves and vessels in infants.

Why the other options are wrong:
✘ Dorsogluteal buttock: Risk of sciatic nerve injury.
✘ Deltoid for all vaccines in newborns: Too small.
✘ Forearm: Not an IM site.'),
('GNS 125–223 · Pharmacology', 'The dorsogluteal injection site is avoided because of the risk of injuring the', '["Ulnar nerve", "Sciatic nerve", "Femoral artery only", "Radial nerve"]'::jsonb, 1, '✔ Sciatic nerve: The ventrogluteal site is safer for adults.

Why the other options are wrong:
✘ Radial nerve: In the arm.
✘ Femoral artery only: Not the main risk.
✘ Ulnar nerve: In the arm.'),
('GNS 125–223 · Pharmacology', 'Potassium chloride must never be given as', '["An undiluted IV push (bolus)", "A diluted IV infusion", "Part of maintenance fluids", "An oral tablet"]'::jsonb, 0, '✔ An undiluted IV push (bolus): It can cause fatal cardiac arrest; it is always diluted and infused slowly, preferably by pump.

Why the other options are wrong:
✘ An oral tablet: Oral potassium is used.
✘ A diluted IV infusion: That is the correct way.
✘ Part of maintenance fluids: It is often added appropriately.'),
('GNS 125–223 · Pharmacology', 'Phlebitis at a cannula site presents with', '["Itching all over the body", "A cold, pale limb only", "Pain, redness, warmth and swelling along the vein", "Improved flow of fluids"]'::jsonb, 2, '✔ Pain, redness, warmth and swelling along the vein: Remove the cannula, document and resite if needed.

Why the other options are wrong:
✘ A cold, pale limb only: Not typical.
✘ Itching all over the body: Not phlebitis.
✘ Improved flow of fluids: Not a sign.'),
('GNS 125–223 · Pharmacology', 'Controlled drugs such as morphine must be', '["Stored in a locked cupboard, checked and given by two qualified staff, and recorded in the controlled drug register", "Given without recording", "Checked by the patient alone", "Kept on the bedside table"]'::jsonb, 0, '✔ Stored in a locked cupboard, checked and given by two qualified staff, and recorded in the controlled drug register: Stock is counted regularly and discrepancies reported.

Why the other options are wrong:
✘ Kept on the bedside table: Unsafe.
✘ Given without recording: Illegal.
✘ Checked by the patient alone: Not correct.'),
('GNS 125–223 · Pharmacology', 'After discovering that a patient was given the wrong drug, the first action is to', '["Wait to see if a problem develops before telling anyone", "Assess and monitor the patient, then inform the nurse in charge and doctor", "Hide the error", "Change the records"]'::jsonb, 1, '✔ Assess and monitor the patient, then inform the nurse in charge and doctor: Then document honestly and complete an incident report.

Why the other options are wrong:
✘ Hide the error: Misconduct.
✘ Change the records: Falsification.
✘ Wait to see if a problem develops before telling anyone: Delay endangers the patient.'),
('GNS 125–223 · Pharmacology', 'Antibiotics are not effective for', '["Bacterial meningitis", "Bacterial pneumonia", "Viral infections such as the common cold and influenza", "Urinary tract infection"]'::jsonb, 2, '✔ Viral infections such as the common cold and influenza: Unnecessary antibiotics cause side effects and resistance.

Why the other options are wrong:
✘ Bacterial pneumonia: Antibiotics are the treatment.
✘ Urinary tract infection: Usually bacterial.
✘ Bacterial meningitis: Urgent antibiotics are needed.'),
('GNS 125–223 · Pharmacology', 'A patient allergic to penicillin should not receive', '["Erythromycin", "Metronidazole", "Ciprofloxacin as a penicillin", "Amoxicillin, ampicillin, flucloxacillin or co-amoxiclav"]'::jsonb, 3, '✔ Amoxicillin, ampicillin, flucloxacillin or co-amoxiclav: These are all penicillins; macrolides are common alternatives.

Why the other options are wrong:
✘ Erythromycin: A macrolide alternative.
✘ Ciprofloxacin as a penicillin: It is a quinolone.
✘ Metronidazole: Not a penicillin.'),
('GNS 125–223 · Pharmacology', 'A patient on metronidazole should avoid', '["Walking", "Bread", "Alcohol during treatment and for 48 hours afterwards", "Water"]'::jsonb, 2, '✔ Alcohol during treatment and for 48 hours afterwards: It causes flushing, vomiting and palpitations (disulfiram-like reaction).

Why the other options are wrong:
✘ Water: Not correct.
✘ Bread: Not correct.
✘ Walking: Not correct.'),
('GNS 125–223 · Pharmacology', 'Gentamicin requires monitoring of blood levels and kidney function because it can cause', '["Teeth staining", "Orange urine", "Kidney damage and hearing loss", "Tendon rupture as its main effect"]'::jsonb, 2, '✔ Kidney damage and hearing loss: Aminoglycosides are toxic at high levels.

Why the other options are wrong:
✘ Teeth staining: That is tetracyclines.
✘ Orange urine: That is rifampicin.
✘ Tendon rupture as its main effect: That is quinolones.'),
('GNS 125–223 · Pharmacology', 'Vancomycin given too quickly IV can cause', '["Improved kidney function", "Blue skin", "Red man syndrome, with flushing, rash and low BP", "Hair growth"]'::jsonb, 2, '✔ Red man syndrome, with flushing, rash and low BP: Infuse slowly over at least 60 minutes.

Why the other options are wrong:
✘ Blue skin: Not correct.
✘ Improved kidney function: Not correct.
✘ Hair growth: Not correct.'),
('GNS 125–223 · Pharmacology', 'Antimicrobial stewardship means', '["Giving antibiotics to every patient with fever", "Using the most expensive antibiotic first", "Using the right antimicrobial, dose, route and duration only when needed, and reviewing therapy regularly", "Stopping antibiotics as soon as fever falls in all cases"]'::jsonb, 2, '✔ Using the right antimicrobial, dose, route and duration only when needed, and reviewing therapy regularly: It slows antimicrobial resistance.

Why the other options are wrong:
✘ Giving antibiotics to every patient with fever: Encourages resistance.
✘ Using the most expensive antibiotic first: Not stewardship.
✘ Stopping antibiotics as soon as fever falls in all cases: Duration must follow guidance.'),
('GNS 125–223 · Pharmacology', 'Aciclovir is used to treat', '["Fungal thrush", "Malaria", "Herpes simplex and varicella-zoster (chickenpox, shingles) infections", "Tuberculosis"]'::jsonb, 2, '✔ Herpes simplex and varicella-zoster (chickenpox, shingles) infections: It is an antiviral, not an antibiotic.

Why the other options are wrong:
✘ Malaria: Not an antimalarial.
✘ Tuberculosis: Not a TB drug.
✘ Fungal thrush: Antifungals treat thrush.'),
('GNS 125–223 · Pharmacology', 'Nystatin oral suspension is used to treat', '["Malaria", "Bacterial pneumonia", "Oral candidiasis (thrush)", "Worms"]'::jsonb, 2, '✔ Oral candidiasis (thrush): It is an antifungal; for infants, the mother''s nipples may also need treatment.

Why the other options are wrong:
✘ Bacterial pneumonia: Not effective.
✘ Malaria: Not effective.
✘ Worms: Not effective.'),
('GNS 125–223 · Pharmacology', 'The maximum daily dose of paracetamol for a healthy adult is', '["4 g (e.g. 1 g every 4–6 hours, no more than 4 doses)", "Unlimited", "10 g", "400 mg"]'::jsonb, 0, '✔ 4 g (e.g. 1 g every 4–6 hours, no more than 4 doses): Lower doses are used in liver disease, low body weight and alcohol misuse.

Why the other options are wrong:
✘ 10 g: Toxic.
✘ 400 mg: Too low.
✘ Unlimited: Overdose damages the liver.'),
('GNS 125–223 · Pharmacology', 'The most dangerous side effect of opioids is', '["Diarrhoea", "Respiratory depression", "Increased alertness", "High blood sugar"]'::jsonb, 1, '✔ Respiratory depression: Monitor respiratory rate and sedation; naloxone reverses it.

Why the other options are wrong:
✘ Diarrhoea: Opioids cause constipation.
✘ Increased alertness: They cause drowsiness.
✘ High blood sugar: Not typical.'),
('GNS 125–223 · Pharmacology', 'Patients taking regular opioids should also be prescribed', '["Aspirin", "An antibiotic", "Insulin", "A laxative"]'::jsonb, 3, '✔ A laxative: Constipation is almost universal and does not improve with time.

Why the other options are wrong:
✘ An antibiotic: Not routine.
✘ Insulin: Not routine.
✘ Aspirin: Not routine.'),
('GNS 125–223 · Pharmacology', 'Before giving an antihypertensive such as atenolol, the nurse should check', '["Weight only", "Blood glucose only", "Temperature only", "Pulse and blood pressure, withholding and reporting if the pulse is below 60 or BP is low"]'::jsonb, 3, '✔ Pulse and blood pressure, withholding and reporting if the pulse is below 60 or BP is low: Beta blockers slow the heart.

Why the other options are wrong:
✘ Blood glucose only: Not the main check.
✘ Temperature only: Not the main check.
✘ Weight only: Not the main check.'),
('GNS 125–223 · Pharmacology', 'A common reason patients stop taking ACE inhibitors is', '["Orange urine", "Weight gain", "Hair loss", "A persistent dry cough"]'::jsonb, 3, '✔ A persistent dry cough: An ARB such as losartan can be used instead.

Why the other options are wrong:
✘ Weight gain: Not typical.
✘ Hair loss: Not typical.
✘ Orange urine: Not related.'),
('GNS 125–223 · Pharmacology', 'Spironolactone can cause', '["High potassium (hyperkalaemia), especially with ACE inhibitors or kidney disease", "Low potassium", "Low sodium only", "High blood sugar"]'::jsonb, 0, '✔ High potassium (hyperkalaemia), especially with ACE inhibitors or kidney disease: It is a potassium-sparing diuretic.

Why the other options are wrong:
✘ Low potassium: That is furosemide.
✘ Low sodium only: Not the main concern.
✘ High blood sugar: Not typical.'),
('GNS 125–223 · Pharmacology', 'The blood test used to monitor warfarin therapy is', '["Haemoglobin only", "Urea only", "INR (international normalised ratio)", "Blood glucose"]'::jsonb, 2, '✔ INR (international normalised ratio): The usual target is 2–3; heparin is monitored by APTT.

Why the other options are wrong:
✘ Haemoglobin only: Not specific.
✘ Blood glucose: Not relevant.
✘ Urea only: Not relevant.'),
('GNS 125–223 · Pharmacology', 'Patients taking warfarin should be advised to', '["Stop it before any dental visit without advice", "Drink large amounts of alcohol", "Keep their diet of green leafy vegetables steady, avoid aspirin and NSAIDs unless prescribed, and report bleeding", "Take double doses if they miss one"]'::jsonb, 2, '✔ Keep their diet of green leafy vegetables steady, avoid aspirin and NSAIDs unless prescribed, and report bleeding: Vitamin K in food and many drugs change warfarin''s effect.

Why the other options are wrong:
✘ Take double doses if they miss one: Dangerous.
✘ Drink large amounts of alcohol: Increases bleeding risk.
✘ Stop it before any dental visit without advice: Seek advice first.'),
('GNS 125–223 · Pharmacology', 'Salbutamol is classified as', '["An inhaled steroid", "An antibiotic", "A short-acting beta-2 agonist (reliever)", "A beta blocker"]'::jsonb, 2, '✔ A short-acting beta-2 agonist (reliever): It relaxes bronchial smooth muscle; side effects include tremor and tachycardia.

Why the other options are wrong:
✘ A beta blocker: The opposite action.
✘ An inhaled steroid: Steroids are preventers.
✘ An antibiotic: Not correct.'),
('GNS 125–223 · Pharmacology', 'Omeprazole reduces stomach acid by', '["Neutralising acid like an antacid", "Increasing acid production", "Blocking the proton pump in the stomach lining (a proton pump inhibitor)", "Killing H. pylori alone"]'::jsonb, 2, '✔ Blocking the proton pump in the stomach lining (a proton pump inhibitor): It is used for peptic ulcer, reflux and to protect the stomach with NSAIDs.

Why the other options are wrong:
✘ Neutralising acid like an antacid: That is how antacids work.
✘ Killing H. pylori alone: Antibiotics are also needed.
✘ Increasing acid production: The opposite.'),
('GNS 125–223 · Pharmacology', 'Metoclopramide is used as', '["An antihypertensive", "A laxative only", "An antibiotic", "An antiemetic that also speeds stomach emptying"]'::jsonb, 3, '✔ An antiemetic that also speeds stomach emptying: It can cause extrapyramidal side effects, especially in young women and children.

Why the other options are wrong:
✘ A laxative only: Not its main use.
✘ An antibiotic: Not correct.
✘ An antihypertensive: Not correct.'),
('GNS 125–223 · Pharmacology', 'Antidiarrhoeal drugs such as loperamide are not recommended for young children because', '["They cure diarrhoea too fast", "They contain antibiotics", "They are too expensive", "They do not prevent dehydration and can cause serious complications"]'::jsonb, 3, '✔ They do not prevent dehydration and can cause serious complications: ORS and zinc are the treatment.

Why the other options are wrong:
✘ They are too expensive: Not the main reason.
✘ They cure diarrhoea too fast: Not correct.
✘ They contain antibiotics: Not correct.'),
('GNS 125–223 · Pharmacology', 'Levothyroxine should be taken', '["With iron tablets at night", "Only when tired", "Once a month", "On an empty stomach in the morning, at the same time each day"]'::jsonb, 3, '✔ On an empty stomach in the morning, at the same time each day: Iron and calcium reduce its absorption.

Why the other options are wrong:
✘ With iron tablets at night: Reduces absorption.
✘ Only when tired: Must be taken daily.
✘ Once a month: Daily drug.'),
('GNS 125–223 · Pharmacology', 'A patient taking carbimazole should report immediately', '["Sore throat, mouth ulcers or fever, which may signal agranulocytosis", "Weight gain", "Feeling cold", "Mild headache"]'::jsonb, 0, '✔ Sore throat, mouth ulcers or fever, which may signal agranulocytosis: A blood count is needed urgently.

Why the other options are wrong:
✘ Feeling cold: Not urgent.
✘ Weight gain: Not urgent.
✘ Mild headache: Not the key warning.'),
('GNS 125–223 · Pharmacology', 'Long-term corticosteroid therapy can cause', '["High blood glucose, weight gain, osteoporosis, thin skin, infections and adrenal suppression", "Low blood glucose and weight loss", "Increased immunity", "Improved bone density"]'::jsonb, 0, '✔ High blood glucose, weight gain, osteoporosis, thin skin, infections and adrenal suppression: Steroids must be reduced gradually, not stopped suddenly.

Why the other options are wrong:
✘ Low blood glucose and weight loss: Not typical.
✘ Improved bone density: They thin bones.
✘ Increased immunity: They suppress immunity.'),
('GNS 125–223 · Pharmacology', 'Steroid tablets are best taken', '["In the morning with food", "With alcohol", "Only when pain occurs", "At midnight on an empty stomach"]'::jsonb, 0, '✔ In the morning with food: This matches the natural cortisol rhythm and reduces stomach upset.

Why the other options are wrong:
✘ At midnight on an empty stomach: Not recommended.
✘ Only when pain occurs: Not how steroids are used.
✘ With alcohol: Not advised.'),
('GNS 125–223 · Pharmacology', 'The adult IM dose of adrenaline for anaphylaxis is', '["1 mg of 1:1000 IV push", "5 mg IV push", "0.5 mg (0.5 ml of 1:1000) into the anterolateral thigh, repeated after 5 minutes if needed", "0.05 mg orally"]'::jsonb, 2, '✔ 0.5 mg (0.5 ml of 1:1000) into the anterolateral thigh, repeated after 5 minutes if needed: IV adrenaline 1:1000 must never be given as a bolus.

Why the other options are wrong:
✘ 5 mg IV push: Dangerous.
✘ 0.05 mg orally: Wrong route and dose.
✘ 1 mg of 1:1000 IV push: Dangerous.'),
('GNS 125–223 · Pharmacology', 'During adult cardiac arrest, adrenaline is given', '["Only orally", "Only after 1 hour of CPR", "1 mg IV (10 ml of 1:10,000) every 3–5 minutes", "10 mg every minute"]'::jsonb, 2, '✔ 1 mg IV (10 ml of 1:10,000) every 3–5 minutes: Continue high-quality CPR throughout.

Why the other options are wrong:
✘ 10 mg every minute: Wrong dose.
✘ Only after 1 hour of CPR: Too late.
✘ Only orally: Not in arrest.'),
('GNS 125–223 · Pharmacology', 'The antidote for iron poisoning is', '["Naloxone", "Calcium gluconate", "Atropine", "Desferrioxamine"]'::jsonb, 3, '✔ Desferrioxamine: Iron overdose is dangerous in children who swallow adult tablets.

Why the other options are wrong:
✘ Atropine: For organophosphates.
✘ Naloxone: For opioids.
✘ Calcium gluconate: For magnesium toxicity.'),
('GNS 125–223 · Pharmacology', 'Activated charcoal in poisoning is useful', '["For kerosene ingestion", "For all poisons at any time", "Only for some poisons when given within about 1 hour, in a patient with a protected airway", "To make the patient vomit"]'::jsonb, 2, '✔ Only for some poisons when given within about 1 hour, in a patient with a protected airway: It is not used for kerosene, acids, alkalis, alcohol or iron.

Why the other options are wrong:
✘ For all poisons at any time: Not correct.
✘ For kerosene ingestion: Not used for hydrocarbons.
✘ To make the patient vomit: It does not cause vomiting.'),
('GNS 125–223 · Pharmacology', 'The first priority in managing any poisoned patient is', '["Airway, breathing and circulation (ABC)", "Finding the antidote before checking the patient", "Calling the police", "Making the patient vomit"]'::jsonb, 0, '✔ Airway, breathing and circulation (ABC): Then identify the poison, how much and when, and give specific treatment.

Why the other options are wrong:
✘ Finding the antidote before checking the patient: ABC first.
✘ Making the patient vomit: Usually harmful.
✘ Calling the police: Clinical care first.');

insert into public.questions (id, topic, source, q, opts, ans_idx, exp, category, category_icon, is_active, is_legacy, programme)
select (select coalesce(max(id), 0) from public.questions) + row_number() over (order by d.n),
       d.category, 'General Nursing Practice Bank 22 (Dec 2026)', d.q, d.opts, d.ans_idx, d.exp, d.category, '', true, false, 'gen'
  from pn_new d
 where not exists (
   select 1 from public.questions y
    where y.programme = 'gen' and y.q = d.q
 );

insert into public.questions (id, topic, source, q, opts, ans_idx, exp, category, category_icon, is_active, is_legacy, programme)
select (select coalesce(max(id), 0) from public.questions) + row_number() over (order by d.n),
       d.category, 'General Nursing Practice Bank 22 (Dec 2026)', d.q, d.opts, d.ans_idx, d.exp, d.category, '', true, false, 'mid'
  from pn_new d
 where d.category like 'Midwifery · %' and not exists (
   select 1 from public.questions y
    where y.programme = 'mid' and y.q = d.q
 );

select programme, count(*) as council_qa_questions
  from public.questions
 where programme in ('gen','mid') and source = 'General Nursing Practice Bank 22 (Dec 2026)'
 group by programme order by programme;

commit;
