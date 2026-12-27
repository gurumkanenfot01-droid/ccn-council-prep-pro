// Ward drug guide: common drugs on Nigerian wards, written for nursing students.
// Doses are usual adult doses for revision only; always follow the prescription,
// the hospital protocol and the current national formulary.
// [name, class, uses, usualAdultDose, keySideEffects, nursingCare]
const D = (name, cls, uses, dose, side, care) => ({ name, cls, uses, dose, side, care });

export const DRUG_GROUPS = [
  { id: "analgesics", label: "Pain relief", icon: "💊", drugs: [
    D("Paracetamol", "Non-opioid analgesic, antipyretic", "Mild to moderate pain, fever", "0.5–1 g every 4–6 h, max 4 g in 24 h (lower in liver disease or under 50 kg)", "Liver damage in overdose", "Check other products for hidden paracetamol; record time of each dose; antidote in overdose is N-acetylcysteine."),
    D("Ibuprofen", "NSAID", "Pain, inflammation, fever", "200–400 mg every 6–8 h with food", "Stomach ulcers and bleeding, kidney injury, worsens asthma", "Give with food; avoid in peptic ulcer, kidney disease, late pregnancy and dehydration."),
    D("Diclofenac", "NSAID", "Pain after surgery, musculoskeletal pain, renal colic", "50 mg 8-hourly orally or 75 mg deep IM once or twice daily", "GI bleeding, kidney injury, heart risk", "Deep IM into the gluteal muscle; check for asthma and ulcer history."),
    D("Morphine", "Strong opioid", "Severe pain, myocardial infarction, palliative care, breathlessness at end of life", "2.5–10 mg IV/SC/oral 4-hourly as prescribed, titrated", "Respiratory depression, sedation, constipation, nausea, itching", "Controlled drug: double check and record in the register; monitor respiratory rate and sedation; give a laxative; naloxone is the antidote."),
    D("Pentazocine", "Opioid (mixed agonist-antagonist)", "Moderate to severe pain", "30–60 mg IM/IV every 3–4 h", "Hallucinations, dependence, sedation", "Commonly misused: controlled storage and records; rotate injection sites."),
    D("Tramadol", "Weak opioid", "Moderate pain", "50–100 mg every 4–6 h, max 400 mg/day", "Nausea, dizziness, seizures, dependence", "Avoid with epilepsy and some antidepressants; watch for misuse."),
  ] },
  { id: "antibiotics", label: "Antibiotics and anti-infectives", icon: "🦠", drugs: [
    D("Amoxicillin", "Penicillin antibiotic", "Chest, ear, urinary and dental infections", "500 mg 8-hourly orally", "Rash, diarrhoea, allergy/anaphylaxis", "Always ask about penicillin allergy before the first dose."),
    D("Amoxicillin-clavulanate (Augmentin)", "Penicillin with beta-lactamase inhibitor", "Chest, skin, urinary infections, bites", "625 mg 8-hourly orally or 1.2 g IV 8-hourly", "Diarrhoea, liver upset, allergy", "Check penicillin allergy; give at the start of meals."),
    D("Ceftriaxone", "3rd-generation cephalosporin", "Meningitis, pneumonia, sepsis, typhoid, gonorrhoea", "1–2 g IV/IM once daily (2 g 12-hourly in meningitis)", "Allergy, diarrhoea, biliary sludge", "Do not mix with calcium-containing fluids (e.g. Ringer's lactate); check allergy."),
    D("Metronidazole", "Nitroimidazole antibiotic", "Anaerobic and abdominal infections, amoebiasis, giardiasis, bacterial vaginosis, trichomoniasis", "400 mg 8-hourly orally or 500 mg IV 8-hourly", "Metallic taste, nausea, dark urine", "No alcohol during treatment and 48 hours after (severe vomiting reaction)."),
    D("Ciprofloxacin", "Fluoroquinolone", "Urinary infection, typhoid, gastroenteritis", "500 mg 12-hourly orally", "Tendon rupture, QT prolongation, seizures", "Avoid in children and pregnancy where possible; do not give with antacids or milk at the same time."),
    D("Gentamicin", "Aminoglycoside", "Severe Gram-negative infection, sepsis (with other antibiotics), neonatal sepsis", "5–7 mg/kg IV once daily (adjust for kidney function)", "Kidney damage, deafness", "Monitor kidney function and drug levels; report tinnitus or reduced urine output."),
    D("Cotrimoxazole", "Sulfonamide combination", "Urinary infection, PCP prophylaxis in HIV", "960 mg 12-hourly; prophylaxis 960 mg once daily", "Rash (Stevens-Johnson), bone marrow suppression", "Encourage fluids; stop and report any rash."),
    D("Artemether-lumefantrine (Coartem)", "Artemisinin combination therapy", "Uncomplicated malaria", "4 tablets at 0, 8, 24, 36, 48 and 60 h (adult)", "Headache, dizziness, GI upset", "Give with fatty food or milk to improve absorption; complete the full course."),
    D("Artesunate", "Artemisinin", "Severe malaria (first line)", "2.4 mg/kg IV/IM at 0, 12 and 24 h, then daily until able to take oral ACT", "Delayed haemolysis", "Reconstitute as directed and give immediately; check blood glucose; follow with a full ACT course."),
    D("Fluconazole", "Azole antifungal", "Oral and vaginal thrush, cryptococcal meningitis", "150 mg single dose (vaginal); 50–200 mg daily (oral)", "Liver upset, drug interactions", "Check interactions (warfarin, some statins)."),
  ] },
  { id: "cardio", label: "Heart and blood pressure", icon: "❤️", drugs: [
    D("Amlodipine", "Calcium channel blocker", "Hypertension, angina", "5–10 mg once daily", "Ankle swelling, flushing, headache", "Check BP before giving; ankle oedema is common and not a sign of heart failure."),
    D("Lisinopril", "ACE inhibitor", "Hypertension, heart failure, after MI, diabetic kidney disease", "2.5–40 mg once daily", "Dry cough, high potassium, angioedema, first-dose low BP", "Give first dose at night; monitor kidney function and potassium; contraindicated in pregnancy."),
    D("Furosemide", "Loop diuretic", "Oedema, heart failure, pulmonary oedema", "20–80 mg orally or IV (40 mg IV in acute pulmonary oedema)", "Low potassium, dehydration, low BP, ototoxicity if given fast IV", "Give in the morning; daily weight, fluid chart and potassium; give IV slowly."),
    D("Hydrochlorothiazide", "Thiazide diuretic", "Hypertension", "12.5–25 mg once daily", "Low potassium and sodium, high glucose and uric acid", "Morning dose; monitor electrolytes."),
    D("Methyldopa", "Central alpha-agonist", "Hypertension in pregnancy", "250 mg 8–12-hourly, up to 3 g/day", "Drowsiness, depression, positive Coombs test", "Safe in pregnancy; warn about drowsiness."),
    D("Nifedipine", "Calcium channel blocker", "Hypertension (including severe in pregnancy), preterm labour (tocolysis)", "10–20 mg modified release 12-hourly", "Headache, flushing, low BP", "Do not crush modified-release tablets; monitor BP and fetal heart."),
    D("Labetalol", "Alpha and beta blocker", "Severe hypertension in pregnancy", "20 mg IV slowly, repeated; or 100–200 mg orally 12-hourly", "Low BP, bradycardia, bronchospasm", "Avoid in asthma; monitor BP every 15 min during IV use."),
    D("Digoxin", "Cardiac glycoside", "Atrial fibrillation, heart failure", "62.5–250 micrograms once daily", "Toxicity: nausea, yellow-green vision, arrhythmias", "Check apical pulse for a full minute: withhold and report if below 60; check potassium (low potassium increases toxicity)."),
    D("Aspirin (low dose)", "Antiplatelet", "Prevention after MI and stroke; pre-eclampsia prevention (from 12 weeks)", "75–150 mg once daily; 300 mg loading in acute MI", "GI bleeding, bruising", "Give after food; not for children under 16 (Reye's syndrome)."),
    D("Enoxaparin", "Low-molecular-weight heparin", "Prevention and treatment of DVT/PE", "40 mg SC daily (prophylaxis); 1 mg/kg 12-hourly or 1.5 mg/kg daily (treatment)", "Bleeding, bruising, low platelets", "Inject into the abdomen, do not expel the air bubble, do not rub; check platelets."),
    D("Warfarin", "Oral anticoagulant (vitamin K antagonist)", "AF, DVT/PE, mechanical heart valves", "Dose by INR (target usually 2–3)", "Bleeding", "Regular INR checks; avoid big changes in green vegetables; vitamin K reverses it; many interactions."),
  ] },
  { id: "endocrine", label: "Diabetes and hormones", icon: "🩸", drugs: [
    D("Insulin (soluble/regular, Actrapid)", "Short-acting insulin", "Diabetes, DKA, hyperkalaemia (with glucose)", "Dose by prescription and sliding scale; IV infusion in DKA (0.1 unit/kg/h)", "Hypoglycaemia, lipodystrophy", "Use an insulin syringe; check glucose before giving; rotate sites; give 15–30 min before meals."),
    D("Metformin", "Biguanide", "Type 2 diabetes, PCOS, gestational diabetes", "500 mg once to twice daily with meals, up to 2 g/day", "GI upset, lactic acidosis (rare)", "Give with meals; withhold before contrast dye and surgery and in kidney failure."),
    D("Glibenclamide", "Sulfonylurea", "Type 2 diabetes", "2.5–15 mg daily with breakfast", "Hypoglycaemia (long-lasting), weight gain", "Risk of prolonged hypoglycaemia in older people and kidney disease; teach signs of hypoglycaemia."),
    D("Hydrocortisone", "Corticosteroid", "Anaphylaxis, asthma attack, adrenal crisis", "100–200 mg IV", "High glucose, infection risk, fluid retention", "Monitor glucose; in long courses do not stop suddenly."),
    D("Dexamethasone", "Corticosteroid", "Fetal lung maturity in preterm labour, cerebral oedema, nausea with chemotherapy", "12 mg IM 24 h apart × 2 (antenatal steroids)", "High glucose, insomnia, infection", "Monitor blood glucose, especially in diabetics."),
  ] },
  { id: "resp_gi", label: "Breathing and stomach", icon: "🫁", drugs: [
    D("Salbutamol", "Short-acting beta-2 agonist", "Asthma, COPD, hyperkalaemia", "100–200 micrograms inhaled as needed; 2.5–5 mg nebulised", "Tremor, fast heart rate, low potassium", "Teach inhaler technique and spacer use; monitor pulse and potassium with frequent nebs."),
    D("Aminophylline", "Methylxanthine bronchodilator", "Severe asthma not responding to other treatment", "5 mg/kg loading over 20 min (omit if on theophylline), then infusion", "Arrhythmias, seizures, vomiting", "Narrow safety margin: infusion pump, ECG monitoring, levels."),
    D("Prednisolone", "Oral corticosteroid", "Asthma attacks, inflammatory conditions", "40–50 mg daily for 5 days (asthma)", "High glucose, mood changes, infection", "Give in the morning with food."),
    D("Omeprazole", "Proton pump inhibitor", "Peptic ulcer, reflux, H. pylori (with antibiotics), prevention with NSAIDs", "20–40 mg once daily before breakfast", "Headache, low magnesium with long use", "Give 30–60 minutes before breakfast."),
    D("Metoclopramide", "Dopamine antagonist antiemetic", "Nausea and vomiting, slow gastric emptying", "10 mg up to 3 times daily (max 5 days)", "Restlessness, dystonic reactions (especially young women)", "Give IV slowly over at least 3 minutes; avoid in bowel obstruction."),
    D("Promethazine", "Antihistamine antiemetic", "Nausea, allergy, sedation", "25 mg orally/IM", "Drowsiness, tissue injury if given IV", "Deep IM preferred; warn about drowsiness."),
    D("Oral rehydration salts (ORS)", "Electrolyte replacement", "Diarrhoea and dehydration", "Give after each loose stool: under 2 years 50–100 ml, 2–10 years 100–200 ml", "Vomiting if given too fast", "Give small, frequent sips; add zinc 10–20 mg daily for 10–14 days in children."),
  ] },
  { id: "obstetric", label: "Obstetric and emergency", icon: "🤰", drugs: [
    D("Oxytocin", "Uterotonic hormone", "Induction and augmentation of labour, active management of the third stage, PPH", "10 IU IM after birth; infusion per protocol for induction", "Uterine hyperstimulation, water intoxication, low BP if given fast IV", "Infusion pump; monitor contractions and fetal heart every 15–30 min; store cold."),
    D("Misoprostol", "Prostaglandin E1", "PPH prevention and treatment, induction, miscarriage", "600 micrograms orally (PPH prevention); 800 micrograms sublingual (PPH treatment)", "Shivering, fever, diarrhoea", "Do not use for induction with a uterine scar without senior advice."),
    D("Ergometrine", "Ergot alkaloid uterotonic", "PPH", "0.2–0.5 mg IM", "High BP, vomiting", "Contraindicated in hypertension and pre-eclampsia."),
    D("Magnesium sulphate", "Anticonvulsant", "Prevention and treatment of eclamptic fits", "Pritchard: 4 g IV slowly + 10 g IM loading, then 5 g IM 4-hourly", "Toxicity: loss of reflexes, slow breathing, low urine output", "Before each dose check patellar reflex present, RR 16 or more and urine at least 30 ml/h (100 ml in 4 h). Antidote: calcium gluconate 10% 10 ml IV slowly."),
    D("Tranexamic acid", "Antifibrinolytic", "PPH, trauma bleeding, heavy periods", "1 g IV over 10 min within 3 h of bleeding; repeat after 30 min if bleeding continues", "Nausea, clot risk", "Give early; slow IV injection."),
    D("Adrenaline (epinephrine)", "Sympathomimetic", "Anaphylaxis, cardiac arrest", "Anaphylaxis 0.5 mg IM (0.5 ml of 1:1000); arrest 1 mg IV (10 ml of 1:10 000) every 3–5 min", "Fast heart rate, arrhythmias, high BP", "Check the strength carefully: 1:1000 for IM, 1:10 000 for IV in arrest."),
    D("Vitamin K (phytomenadione)", "Vitamin", "Prevention of haemorrhagic disease of the newborn; warfarin reversal", "Newborn 1 mg IM at birth (0.5 mg if preterm)", "Injection site reaction", "Give into the anterolateral thigh with parental consent."),
    D("Diazepam", "Benzodiazepine", "Status epilepticus, febrile convulsions, alcohol withdrawal, sedation", "10 mg IV slowly or rectally (adult); 0.5 mg/kg rectally (child)", "Respiratory depression, sedation", "Oxygen and airway support ready; flumazenil reverses it."),
  ] },
];

export const ALL_DRUGS = DRUG_GROUPS.flatMap(g => g.drugs.map(d => ({ ...d, group: g.id, groupLabel: g.label })));
