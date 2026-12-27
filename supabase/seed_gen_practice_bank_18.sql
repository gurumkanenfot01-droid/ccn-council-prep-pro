-- General Nursing Practice Bank 18: Medical-Surgical by body system (heart and circulation, breathing, kidneys and urinary tract)
-- (73 questions). Each explanation says why the right answer is right and why each wrong option is wrong.
-- Run in the Supabase SQL editor. Safe to run more than once: a question already in that app's bank
-- (same wording) is skipped. All questions go to the General Nursing & Midwifery app (gen);
-- the 'Midwifery · ...' questions are also added to the Midwifery app (mid).
--   GNS 122–320 · Medical-Surgical Nursing: 73
set lock_timeout = '10s';
begin;
create temporary table pn_new (n serial, category text, q text, opts jsonb, ans_idx int, exp text) on commit drop;
insert into pn_new (category, q, opts, ans_idx, exp) values
('GNS 122–320 · Medical-Surgical Nursing', 'The chamber of the heart with the thickest muscular wall is the', '["Left ventricle", "Right atrium", "Left atrium", "Right ventricle"]'::jsonb, 0, '✔ Left ventricle: It pumps blood to the whole body against high pressure; hypertension makes it thicken further (left ventricular hypertrophy).

Why the other options are wrong:
✘ Right atrium: The atria have thin walls.
✘ Right ventricle: It pumps only to the lungs at low pressure.
✘ Left atrium: Thin-walled receiving chamber.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Blood pressure is determined mainly by', '["Cardiac output and peripheral vascular resistance", "Body temperature only", "Respiratory rate only", "Blood sugar level"]'::jsonb, 0, '✔ Cardiac output and peripheral vascular resistance: Anything that increases the heart''s output or narrows arteries raises BP.

Why the other options are wrong:
✘ Body temperature only: Not the main determinant.
✘ Respiratory rate only: Not the main determinant.
✘ Blood sugar level: Not the main determinant.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Hypertension in an adult is diagnosed when blood pressure is', '["120/80 mmHg once", "140/90 mmHg or more on at least two separate occasions", "Any reading above 100/60", "130/85 mmHg once"]'::jsonb, 1, '✔ 140/90 mmHg or more on at least two separate occasions: A single high reading may be due to anxiety, pain or a wrong cuff size.

Why the other options are wrong:
✘ 120/80 mmHg once: That is normal.
✘ 130/85 mmHg once: That is high-normal at most.
✘ Any reading above 100/60: That is normal.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Using a blood pressure cuff that is too small for the patient''s arm will', '["Measure the pulse instead", "Give a falsely high reading", "Have no effect", "Give a falsely low reading"]'::jsonb, 1, '✔ Give a falsely high reading: The bladder should encircle about 80% of the arm; a large cuff is needed for big arms.

Why the other options are wrong:
✘ Give a falsely low reading: A too-large cuff gives a falsely low reading.
✘ Have no effect: Cuff size strongly affects accuracy.
✘ Measure the pulse instead: Not correct.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Most adult hypertension is', '["Always due to pregnancy", "Caused by infection", "Primary (essential), with no single identifiable cause", "Secondary to kidney disease in all cases"]'::jsonb, 2, '✔ Primary (essential), with no single identifiable cause: About 90–95% is primary; secondary hypertension has a definite cause such as kidney disease.

Why the other options are wrong:
✘ Secondary to kidney disease in all cases: Only a small proportion.
✘ Caused by infection: Not the usual cause.
✘ Always due to pregnancy: Only some cases.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Secondary hypertension should be suspected in', '["Any patient with a normal BP", "A young patient with high BP or hypertension that is very hard to control", "Patients who exercise regularly", "An 80-year-old with mild hypertension only"]'::jsonb, 1, '✔ A young patient with high BP or hypertension that is very hard to control: Causes include kidney disease, adrenal and thyroid disorders and drugs such as oral contraceptives and steroids.

Why the other options are wrong:
✘ An 80-year-old with mild hypertension only: Most are primary.
✘ Any patient with a normal BP: Not applicable.
✘ Patients who exercise regularly: Not an indication.'),
('GNS 122–320 · Medical-Surgical Nursing', 'The target organs damaged by long-standing hypertension are', '["Skin and hair only", "Brain, heart, kidneys and eyes", "Muscles and bones only", "Pancreas and spleen"]'::jsonb, 1, '✔ Brain, heart, kidneys and eyes: Leading to stroke, heart failure and MI, chronic kidney disease, and retinopathy.

Why the other options are wrong:
✘ Skin and hair only: Not target organs.
✘ Muscles and bones only: Not target organs.
✘ Pancreas and spleen: Not the classic target organs.'),
('GNS 122–320 · Medical-Surgical Nursing', 'The recommended maximum daily salt intake for adults with hypertension is about', '["5 g (one level teaspoon)", "25 g", "There is no limit", "15 g"]'::jsonb, 0, '✔ 5 g (one level teaspoon): Hidden sources include seasoning cubes, salted fish, processed meats and snacks.

Why the other options are wrong:
✘ 25 g: Far too high.
✘ 15 g: Too high.
✘ There is no limit: Salt raises BP.'),
('GNS 122–320 · Medical-Surgical Nursing', 'First-line antihypertensive drugs for Black African adults are usually', '["A calcium-channel blocker such as amlodipine or a thiazide diuretic", "Antibiotics", "Aspirin only", "Insulin"]'::jsonb, 0, '✔ A calcium-channel blocker such as amlodipine or a thiazide diuretic: These work better than ACE inhibitors alone in Black patients; combinations are often needed.

Why the other options are wrong:
✘ Aspirin only: Aspirin is not an antihypertensive.
✘ Antibiotics: Not antihypertensive.
✘ Insulin: Not antihypertensive.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A common side effect of amlodipine is', '["Low blood sugar", "Dry cough", "Ankle swelling, headache and flushing", "Bronchospasm"]'::jsonb, 2, '✔ Ankle swelling, headache and flushing: It is caused by dilation of small arteries; it is not due to heart failure.

Why the other options are wrong:
✘ Dry cough: That is typical of ACE inhibitors.
✘ Bronchospasm: That is a beta blocker risk.
✘ Low blood sugar: Not typical.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A patient on antihypertensives should be taught to rise slowly from lying because of', '["Hypoglycaemia", "Postural (orthostatic) hypotension causing dizziness and falls", "Fluid overload", "Hypertensive crisis on standing"]'::jsonb, 1, '✔ Postural (orthostatic) hypotension causing dizziness and falls: Sit on the edge of the bed for a minute before standing.

Why the other options are wrong:
✘ Hypertensive crisis on standing: Not the risk.
✘ Hypoglycaemia: Not the main risk.
✘ Fluid overload: Not related.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A hypertensive emergency differs from severe hypertension because it involves', '["Any headache", "BP of 150/95 without symptoms", "Normal BP after treatment", "Very high BP with acute target-organ damage such as encephalopathy, pulmonary oedema, chest pain or kidney injury"]'::jsonb, 3, '✔ Very high BP with acute target-organ damage such as encephalopathy, pulmonary oedema, chest pain or kidney injury: It needs IV treatment in hospital with gradual BP lowering.

Why the other options are wrong:
✘ BP of 150/95 without symptoms: That is grade 1 hypertension.
✘ Any headache: Headache alone is not an emergency.
✘ Normal BP after treatment: Not an emergency.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Right-sided heart failure mainly causes', '["Pink frothy sputum", "Wheezing only", "Peripheral oedema, raised jugular venous pressure, hepatomegaly and ascites", "Orthopnoea only"]'::jsonb, 2, '✔ Peripheral oedema, raised jugular venous pressure, hepatomegaly and ascites: Fluid backs up into the systemic veins.

Why the other options are wrong:
✘ Pink frothy sputum: A sign of left failure and pulmonary oedema.
✘ Orthopnoea only: A left-sided sign.
✘ Wheezing only: Not typical.'),
('GNS 122–320 · Medical-Surgical Nursing', 'The best single measure of fluid balance in heart failure at home is', '["Checking temperature", "Measuring height", "Daily weight at the same time, on the same scale, after voiding and before breakfast", "Counting the pulse once a week"]'::jsonb, 2, '✔ Daily weight at the same time, on the same scale, after voiding and before breakfast: A gain of more than 2 kg in 3 days suggests fluid retention and should be reported.

Why the other options are wrong:
✘ Counting the pulse once a week: Not a fluid measure.
✘ Measuring height: Not useful.
✘ Checking temperature: Not a fluid measure.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Furosemide is best given', '["In the morning, with monitoring of BP, urine output and potassium", "With a high-salt meal", "Only when the patient is dehydrated", "At bedtime to prevent night swelling"]'::jsonb, 0, '✔ In the morning, with monitoring of BP, urine output and potassium: Giving it late causes night-time urination; it can cause low potassium and dehydration.

Why the other options are wrong:
✘ At bedtime to prevent night swelling: Causes nocturia.
✘ Only when the patient is dehydrated: Worsens dehydration.
✘ With a high-salt meal: Salt opposes its effect.'),
('GNS 122–320 · Medical-Surgical Nursing', 'NYHA class IV heart failure means', '["Symptoms only with heavy exertion", "Symptoms at rest, with any activity worsening them", "Recovered heart function", "No symptoms at all"]'::jsonb, 1, '✔ Symptoms at rest, with any activity worsening them: Class I has no limitation; class II symptoms with ordinary activity; class III with less than ordinary activity.

Why the other options are wrong:
✘ No symptoms at all: That is class I.
✘ Symptoms only with heavy exertion: Closer to class I–II.
✘ Recovered heart function: Not the meaning.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Peripartum cardiomyopathy presents with', '["Heart failure in late pregnancy or within months after delivery in a woman with no previous heart disease", "Chest pain only in men", "A normal heart scan", "Heart failure only in children"]'::jsonb, 0, '✔ Heart failure in late pregnancy or within months after delivery in a woman with no previous heart disease: It is relatively common in northern Nigeria; symptoms are breathlessness, cough and swelling.

Why the other options are wrong:
✘ Chest pain only in men: It affects women around childbirth.
✘ Heart failure only in children: Not the definition.
✘ A normal heart scan: The left ventricle is weak on scan.'),
('GNS 122–320 · Medical-Surgical Nursing', 'The immediate position for a patient with acute pulmonary oedema is', '["Trendelenburg", "Sitting upright with legs hanging down", "Prone", "Lying flat with legs raised"]'::jsonb, 1, '✔ Sitting upright with legs hanging down: This reduces venous return to the heart and makes breathing easier; give oxygen and prepare IV furosemide.

Why the other options are wrong:
✘ Lying flat with legs raised: Increases venous return and worsens oedema.
✘ Prone: Not appropriate.
✘ Trendelenburg: Worsens breathing.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Stable angina differs from myocardial infarction because stable angina', '["Causes raised troponin", "Is brought on by exertion and relieved within minutes by rest or GTN, without heart muscle death", "Always lasts more than an hour", "Never responds to GTN"]'::jsonb, 1, '✔ Is brought on by exertion and relieved within minutes by rest or GTN, without heart muscle death: MI pain lasts longer than 20 minutes, is not relieved by rest or GTN, and causes muscle damage with raised troponin.

Why the other options are wrong:
✘ Always lasts more than an hour: Not typical.
✘ Causes raised troponin: Troponin rises in MI.
✘ Never responds to GTN: It responds to GTN.'),
('GNS 122–320 · Medical-Surgical Nursing', 'The main underlying cause of coronary artery disease is', '["Atherosclerosis, the build-up of fatty plaques in the artery walls", "Rheumatic fever", "Anaemia alone", "Viral infection of the heart"]'::jsonb, 0, '✔ Atherosclerosis, the build-up of fatty plaques in the artery walls: Risk factors include smoking, hypertension, diabetes, high cholesterol, obesity and inactivity.

Why the other options are wrong:
✘ Viral infection of the heart: That is myocarditis.
✘ Rheumatic fever: That affects heart valves.
✘ Anaemia alone: Anaemia can worsen angina but is not the main cause.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Classic symptoms of myocardial infarction include', '["Pain that disappears after 1 minute of rest", "Crushing central chest pain for more than 20 minutes spreading to the arm, jaw or back, with sweating, nausea and breathlessness", "Burning pain relieved by antacids", "Sharp pain only when pressing on the ribs"]'::jsonb, 1, '✔ Crushing central chest pain for more than 20 minutes spreading to the arm, jaw or back, with sweating, nausea and breathlessness: Women, older adults and diabetics may have atypical or painless MI.

Why the other options are wrong:
✘ Sharp pain only when pressing on the ribs: Suggests musculoskeletal pain.
✘ Burning pain relieved by antacids: Suggests indigestion.
✘ Pain that disappears after 1 minute of rest: Suggests angina.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A patient with chest pain should have a 12-lead ECG', '["Within 10 minutes of arrival", "Only if the pain lasts 24 hours", "Only after the troponin result", "The next morning"]'::jsonb, 0, '✔ Within 10 minutes of arrival: Early ECG identifies STEMI, which needs immediate reperfusion.

Why the other options are wrong:
✘ The next morning: Too late.
✘ Only if the pain lasts 24 hours: Too late.
✘ Only after the troponin result: ECG comes first.'),
('GNS 122–320 · Medical-Surgical Nursing', 'The cardiac biomarker most used to confirm myocardial damage is', '["Bilirubin", "Haemoglobin", "Troponin", "Amylase"]'::jsonb, 2, '✔ Troponin: It rises within a few hours of muscle damage and stays raised for days.

Why the other options are wrong:
✘ Haemoglobin: Not a cardiac marker.
✘ Bilirubin: Not a cardiac marker.
✘ Amylase: Amylase is for pancreatitis.'),
('GNS 122–320 · Medical-Surgical Nursing', 'In suspected acute coronary syndrome, aspirin is given as', '["300 mg chewed, unless allergic", "1 g orally as a painkiller", "Only after discharge", "75 mg IV"]'::jsonb, 0, '✔ 300 mg chewed, unless allergic: It reduces further clot formation and lowers death rates.

Why the other options are wrong:
✘ 75 mg IV: Wrong dose and route.
✘ 1 g orally as a painkiller: Not the regimen.
✘ Only after discharge: Give immediately.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Oxygen in acute coronary syndrome should be given', '["Only after discharge", "Only if SpO₂ is below 94%", "At 15 L/min to every patient", "Never"]'::jsonb, 1, '✔ Only if SpO₂ is below 94%: Routine high oxygen in patients with normal saturation may harm.

Why the other options are wrong:
✘ At 15 L/min to every patient: Not recommended routinely.
✘ Never: Hypoxic patients need oxygen.
✘ Only after discharge: Not appropriate.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Glyceryl trinitrate (GTN) should not be given when', '["The patient is male", "The patient has chest pain with normal BP", "Systolic BP is below 90 mmHg, or the patient has taken a PDE-5 inhibitor such as sildenafil recently", "The patient is anxious"]'::jsonb, 2, '✔ Systolic BP is below 90 mmHg, or the patient has taken a PDE-5 inhibitor such as sildenafil recently: It lowers BP further and can cause collapse.

Why the other options are wrong:
✘ The patient has chest pain with normal BP: That is when it is used.
✘ The patient is anxious: Not a contraindication.
✘ The patient is male: Not a contraindication.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Thrombolysis (e.g. streptokinase) for STEMI is most effective when given', '["After 48 hours", "Only if the ECG is normal", "Only after a week of rest", "As early as possible, ideally within 30 minutes of arrival and within 12 hours of symptom onset"]'::jsonb, 3, '✔ As early as possible, ideally within 30 minutes of arrival and within 12 hours of symptom onset: Delay means more heart muscle dies.

Why the other options are wrong:
✘ After 48 hours: Too late for benefit.
✘ Only after a week of rest: Too late.
✘ Only if the ECG is normal: It is for STEMI.'),
('GNS 122–320 · Medical-Surgical Nursing', 'After thrombolysis, the nurse should watch closely for', '["Hair loss", "Increased appetite", "Bleeding from gums, urine, puncture sites or signs of brain haemorrhage, and allergic reactions", "Low blood sugar only"]'::jsonb, 2, '✔ Bleeding from gums, urine, puncture sites or signs of brain haemorrhage, and allergic reactions: Thrombolytics break down clots everywhere in the body.

Why the other options are wrong:
✘ Low blood sugar only: Not the main risk.
✘ Increased appetite: Not relevant.
✘ Hair loss: Not relevant.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Cardiac rehabilitation after a heart attack includes', '["Strict bed rest for 3 months", "Stopping all medicines after discharge", "Gradual exercise, stopping smoking, healthy diet, BP and diabetes control, taking medicines and emotional support", "Heavy lifting immediately"]'::jsonb, 2, '✔ Gradual exercise, stopping smoking, healthy diet, BP and diabetes control, taking medicines and emotional support: It reduces future heart attacks and death.

Why the other options are wrong:
✘ Strict bed rest for 3 months: Prolonged bed rest causes harm.
✘ Stopping all medicines after discharge: Medicines must continue.
✘ Heavy lifting immediately: Activity increases gradually.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Pneumonia is inflammation of the', '["Trachea only", "Pleura only", "Lung tissue (alveoli), which fill with fluid and inflammatory cells", "Larynx"]'::jsonb, 2, '✔ Lung tissue (alveoli), which fill with fluid and inflammatory cells: The commonest bacterial cause of community-acquired pneumonia is Streptococcus pneumoniae.

Why the other options are wrong:
✘ Pleura only: That is pleurisy.
✘ Trachea only: That is tracheitis.
✘ Larynx: That is laryngitis.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Signs of pneumonia include', '["Slow breathing and low temperature only", "Itching and rash", "Fever, cough with sputum, breathlessness, pleuritic chest pain, fast breathing and crackles", "Increased appetite"]'::jsonb, 2, '✔ Fever, cough with sputum, breathlessness, pleuritic chest pain, fast breathing and crackles: Older people may present only with confusion.

Why the other options are wrong:
✘ Slow breathing and low temperature only: Not typical.
✘ Itching and rash: Not typical.
✘ Increased appetite: Not typical.'),
('GNS 122–320 · Medical-Surgical Nursing', 'In the CURB-65 score, the "U" stands for', '["Ulcer", "Urine output", "Urea above 7 mmol/l", "Unconsciousness"]'::jsonb, 2, '✔ Urea above 7 mmol/l: The others are Confusion, Respiratory rate ≥30, low Blood pressure and age ≥65; higher scores mean more severe pneumonia.

Why the other options are wrong:
✘ Urine output: Not CURB-65.
✘ Unconsciousness: Confusion is "C".
✘ Ulcer: Not part of the score.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A patient with pneumonia should be positioned', '["Head down", "Flat on the back all day", "Sitting upright and encouraged to deep-breathe, cough and mobilise", "Prone without monitoring"]'::jsonb, 2, '✔ Sitting upright and encouraged to deep-breathe, cough and mobilise: This improves lung expansion and clearance of secretions.

Why the other options are wrong:
✘ Flat on the back all day: Reduces lung expansion.
✘ Head down: Not appropriate.
✘ Prone without monitoring: Not routine.'),
('GNS 122–320 · Medical-Surgical Nursing', 'The main symptom that should trigger TB screening is', '["A cough lasting 2 weeks or more", "A sore throat for 2 days", "A cough lasting 1 day", "Sneezing only"]'::jsonb, 0, '✔ A cough lasting 2 weeks or more: Other symptoms include fever, night sweats, weight loss and haemoptysis.

Why the other options are wrong:
✘ A cough lasting 1 day: Too short.
✘ Sneezing only: Not typical.
✘ A sore throat for 2 days: Not typical.'),
('GNS 122–320 · Medical-Surgical Nursing', 'The recommended first test for pulmonary TB in Nigeria is', '["Widal test", "GeneXpert (Xpert MTB/RIF) on sputum", "Full blood count only", "Malaria RDT"]'::jsonb, 1, '✔ GeneXpert (Xpert MTB/RIF) on sputum: It detects TB DNA within hours and identifies rifampicin resistance.

Why the other options are wrong:
✘ Widal test: For typhoid.
✘ Full blood count only: Not diagnostic.
✘ Malaria RDT: For malaria.'),
('GNS 122–320 · Medical-Surgical Nursing', 'The standard treatment for drug-sensitive pulmonary TB is', '["Only when symptoms are severe", "2 weeks of amoxicillin", "1 month of isoniazid alone", "2 months of rifampicin, isoniazid, pyrazinamide and ethambutol, then 4 months of rifampicin and isoniazid"]'::jsonb, 3, '✔ 2 months of rifampicin, isoniazid, pyrazinamide and ethambutol, then 4 months of rifampicin and isoniazid: Treatment is given daily under DOTS for 6 months.

Why the other options are wrong:
✘ 2 weeks of amoxicillin: Not effective.
✘ 1 month of isoniazid alone: Monotherapy causes resistance.
✘ Only when symptoms are severe: All TB must be treated.'),
('GNS 122–320 · Medical-Surgical Nursing', 'The TB drug that requires regular checking of visual acuity and colour vision is', '["Pyrazinamide", "Isoniazid", "Rifampicin", "Ethambutol"]'::jsonb, 3, '✔ Ethambutol: It can cause optic neuritis; stop it if vision changes.

Why the other options are wrong:
✘ Isoniazid: Causes peripheral neuropathy.
✘ Rifampicin: Causes orange secretions and liver effects.
✘ Pyrazinamide: Causes joint pain and liver effects.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Household contacts of a person with infectious TB, especially children under 5, should', '["Avoid the patient forever", "Be ignored if they look well", "Take antibiotics for 1 week", "Be screened for TB and given TB preventive therapy if active TB is excluded"]'::jsonb, 3, '✔ Be screened for TB and given TB preventive therapy if active TB is excluded: Contact tracing stops spread and protects vulnerable people.

Why the other options are wrong:
✘ Be ignored if they look well: Latent infection is common.
✘ Take antibiotics for 1 week: Not adequate.
✘ Avoid the patient forever: Patients become non-infectious on treatment.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A key feature that distinguishes asthma from COPD is that in asthma', '["Airway narrowing is largely reversible and symptoms vary, often starting in childhood", "Symptoms are always permanent", "Smoking is the only cause", "Only older adults are affected"]'::jsonb, 0, '✔ Airway narrowing is largely reversible and symptoms vary, often starting in childhood: COPD usually starts after 40 in smokers or those exposed to smoke, with daily symptoms that are not fully reversible.

Why the other options are wrong:
✘ Symptoms are always permanent: Asthma symptoms vary.
✘ Smoking is the only cause: Asthma has many triggers.
✘ Only older adults are affected: Asthma affects all ages.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A sign of life-threatening asthma is', '["Mild wheeze while talking normally", "Peak flow 90% of best", "A silent chest, SpO₂ below 92%, cyanosis, exhaustion or confusion", "Cough at night only"]'::jsonb, 2, '✔ A silent chest, SpO₂ below 92%, cyanosis, exhaustion or confusion: Very little air is moving; call for urgent help and treat immediately.

Why the other options are wrong:
✘ Mild wheeze while talking normally: Mild to moderate.
✘ Cough at night only: Suggests poor control.
✘ Peak flow 90% of best: Near normal.'),
('GNS 122–320 · Medical-Surgical Nursing', 'In a severe asthma attack the target oxygen saturation is', '["100% always using a non-rebreather for hours", "70–80%", "94–98%", "88–92%"]'::jsonb, 2, '✔ 94–98%: Oxygen is given with nebulised salbutamol and steroids.

Why the other options are wrong:
✘ 88–92%: That is the target for COPD with CO₂ retention.
✘ 70–80%: Dangerously low.
✘ 100% always using a non-rebreather for hours: Target range is used.'),
('GNS 122–320 · Medical-Surgical Nursing', 'For a patient with COPD at risk of CO₂ retention, the target SpO₂ is', '["75%", "Oxygen is never given in COPD", "88–92%, often using a Venturi mask at 24–28%", "98–100%"]'::jsonb, 2, '✔ 88–92%, often using a Venturi mask at 24–28%: Too much oxygen may raise CO₂ and cause drowsiness.

Why the other options are wrong:
✘ 98–100%: Too high for this group.
✘ 75%: Dangerously low.
✘ Oxygen is never given in COPD: Oxygen is given to the target range.'),
('GNS 122–320 · Medical-Surgical Nursing', 'The main risk factor for COPD in Nigerian women who have never smoked is', '["Drinking cold water", "Wearing tight clothes", "Long-term exposure to smoke from cooking with firewood or charcoal indoors", "Eating spicy food"]'::jsonb, 2, '✔ Long-term exposure to smoke from cooking with firewood or charcoal indoors: Improved cookstoves and ventilation reduce the risk.

Why the other options are wrong:
✘ Drinking cold water: Not a risk factor.
✘ Eating spicy food: Not a risk factor.
✘ Wearing tight clothes: Not a risk factor.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Pursed-lip breathing helps a patient with COPD by', '["Curing COPD", "Increasing CO₂ retention", "Stopping cough completely", "Keeping the airways open longer during expiration, reducing air trapping and breathlessness"]'::jsonb, 3, '✔ Keeping the airways open longer during expiration, reducing air trapping and breathlessness: Patients breathe in through the nose and out slowly through pursed lips.

Why the other options are wrong:
✘ Increasing CO₂ retention: It helps remove CO₂.
✘ Stopping cough completely: Not its effect.
✘ Curing COPD: It is a symptom-control technique.'),
('GNS 122–320 · Medical-Surgical Nursing', 'When using a metered-dose inhaler with a spacer, the patient should', '["Breathe out hard into the spacer after pressing", "Never shake the inhaler", "Press several puffs at once into the spacer", "Shake the inhaler, press once into the spacer and take slow breaths (or 4–5 normal breaths) from the spacer"]'::jsonb, 3, '✔ Shake the inhaler, press once into the spacer and take slow breaths (or 4–5 normal breaths) from the spacer: A spacer increases lung delivery and reduces mouth deposition.

Why the other options are wrong:
✘ Press several puffs at once into the spacer: One puff at a time.
✘ Breathe out hard into the spacer after pressing: Breathe in from it.
✘ Never shake the inhaler: Most inhalers must be shaken.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Patients using inhaled corticosteroids should rinse their mouth afterwards to prevent', '["Tooth growth", "Bronchospasm", "Hypertension", "Oral thrush (candidiasis) and hoarse voice"]'::jsonb, 3, '✔ Oral thrush (candidiasis) and hoarse voice: A spacer also reduces this.

Why the other options are wrong:
✘ Tooth growth: Not relevant.
✘ Bronchospasm: Not the reason.
✘ Hypertension: Not the reason.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A reliever inhaler such as salbutamol works by', '["Relaxing bronchial smooth muscle quickly through beta-2 receptor stimulation", "Killing bacteria", "Reducing airway inflammation over weeks", "Thinning blood"]'::jsonb, 0, '✔ Relaxing bronchial smooth muscle quickly through beta-2 receptor stimulation: Side effects include tremor, palpitations and low potassium.

Why the other options are wrong:
✘ Reducing airway inflammation over weeks: That is a preventer (inhaled steroid).
✘ Killing bacteria: Not an antibiotic.
✘ Thinning blood: Not its action.'),
('GNS 122–320 · Medical-Surgical Nursing', 'UTIs are more common in women because', '["The urethra is shorter and closer to the anus", "Women drink more water", "The female bladder is larger", "Women have more kidneys"]'::jsonb, 0, '✔ The urethra is shorter and closer to the anus: Bacteria such as E. coli reach the bladder more easily.

Why the other options are wrong:
✘ Women drink more water: Water protects against UTI.
✘ Women have more kidneys: Not true.
✘ The female bladder is larger: Not the reason.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Symptoms of acute pyelonephritis include', '["Fever, rigors, loin pain, nausea and vomiting, often with urinary symptoms", "Chest pain only", "Hearing loss", "Only mild burning on passing urine"]'::jsonb, 0, '✔ Fever, rigors, loin pain, nausea and vomiting, often with urinary symptoms: It is more serious than cystitis and may need IV antibiotics.

Why the other options are wrong:
✘ Only mild burning on passing urine: That suggests cystitis.
✘ Hearing loss: Not related.
✘ Chest pain only: Not typical.'),
('GNS 122–320 · Medical-Surgical Nursing', 'The correct way to collect a midstream urine specimen is to', '["Leave the sample on the ward for 24 hours before sending", "Collect the first drops of urine", "Clean the genital area, pass the first part of the urine into the toilet, collect the middle part in a sterile container and finish in the toilet", "Collect urine from the bedpan"]'::jsonb, 2, '✔ Clean the genital area, pass the first part of the urine into the toilet, collect the middle part in a sterile container and finish in the toilet: This reduces contamination from skin bacteria.

Why the other options are wrong:
✘ Collect the first drops of urine: Most contaminated.
✘ Collect urine from the bedpan: Contaminated.
✘ Leave the sample on the ward for 24 hours before sending: Bacteria multiply.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A common cause of acute urinary retention in elderly men is', '["High urine output", "Cystitis in women only", "Benign prostatic hyperplasia", "Drinking too little coffee"]'::jsonb, 2, '✔ Benign prostatic hyperplasia: The enlarged prostate narrows the urethra; constipation and anticholinergic drugs can trigger retention.

Why the other options are wrong:
✘ Drinking too little coffee: Not a cause.
✘ Cystitis in women only: Retention in men is usually prostatic.
✘ High urine output: Retention means inability to empty.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Symptoms of benign prostatic hyperplasia include', '["Painless jaundice", "Loss of vision", "Increased hair growth", "Poor stream, hesitancy, dribbling, frequency and nocturia"]'::jsonb, 3, '✔ Poor stream, hesitancy, dribbling, frequency and nocturia: Treated with drugs such as tamsulosin or surgery such as TURP.

Why the other options are wrong:
✘ Increased hair growth: Not related.
✘ Painless jaundice: Not related.
✘ Loss of vision: Not related.'),
('GNS 122–320 · Medical-Surgical Nursing', 'After transurethral resection of the prostate (TURP), continuous bladder irrigation is used to', '["Give antibiotics directly to the kidneys", "Feed the patient", "Prevent blood clots blocking the catheter", "Reduce blood pressure"]'::jsonb, 2, '✔ Prevent blood clots blocking the catheter: Monitor input and output carefully and the colour of drainage.

Why the other options are wrong:
✘ Feed the patient: Not its purpose.
✘ Give antibiotics directly to the kidneys: Not its purpose.
✘ Reduce blood pressure: Not its purpose.'),
('GNS 122–320 · Medical-Surgical Nursing', 'To prevent catheter-associated urinary tract infection, the drainage bag should be', '["Kept below the level of the bladder, off the floor, as a closed system", "Disconnected daily for cleaning", "Held above the bladder during transport", "Placed on the floor"]'::jsonb, 0, '✔ Kept below the level of the bladder, off the floor, as a closed system: Raising the bag allows backflow; disconnecting breaks the closed system.

Why the other options are wrong:
✘ Disconnected daily for cleaning: Breaks the closed system.
✘ Placed on the floor: Contamination risk.
✘ Held above the bladder during transport: Causes backflow.'),
('GNS 122–320 · Medical-Surgical Nursing', 'The most important measure to reduce catheter-associated infection is', '["Changing the catheter every day", "Routine bladder washouts", "Removing the catheter as soon as it is no longer needed", "Giving antibiotics to all catheterised patients"]'::jsonb, 2, '✔ Removing the catheter as soon as it is no longer needed: Infection risk increases with each day of catheterisation.

Why the other options are wrong:
✘ Changing the catheter every day: Increases trauma and infection.
✘ Routine bladder washouts: Not recommended routinely.
✘ Giving antibiotics to all catheterised patients: Increases resistance.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A catheterised patient has had no urine output for 2 hours. The nurse should first', '["Ignore it until the morning", "Check the tubing for kinks or clamps and the bag position, and check for bladder distension", "Remove the catheter immediately", "Give a diuretic"]'::jsonb, 1, '✔ Check the tubing for kinks or clamps and the bag position, and check for bladder distension: Mechanical problems are common; report if output remains absent.

Why the other options are wrong:
✘ Give a diuretic: Check the catheter first.
✘ Remove the catheter immediately: Not the first step.
✘ Ignore it until the morning: Must be assessed.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Acute kidney injury is suggested by a urine output of less than', '["0.5 ml/kg/hour for 6 hours", "5 ml/kg/hour", "3 ml/kg/hour", "2 litres per day"]'::jsonb, 0, '✔ 0.5 ml/kg/hour for 6 hours: About 30 ml/hour in a 60 kg adult; together with a rising creatinine it defines AKI.

Why the other options are wrong:
✘ 3 ml/kg/hour: That is high output.
✘ 2 litres per day: That is normal.
✘ 5 ml/kg/hour: Very high output.'),
('GNS 122–320 · Medical-Surgical Nursing', 'The commonest type of acute kidney injury is', '["Renal tumours", "Congenital absence of kidneys", "Post-renal in all cases", "Pre-renal, caused by reduced blood flow to the kidneys from dehydration, bleeding, sepsis or heart failure"]'::jsonb, 3, '✔ Pre-renal, caused by reduced blood flow to the kidneys from dehydration, bleeding, sepsis or heart failure: It is reversible if perfusion is restored early.

Why the other options are wrong:
✘ Post-renal in all cases: Less common.
✘ Renal tumours: Uncommon cause of AKI.
✘ Congenital absence of kidneys: Not a cause of AKI in adults.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A post-renal cause of acute kidney injury is', '["Gentamicin toxicity", "Severe dehydration", "Obstruction of urine outflow, for example by an enlarged prostate or kidney stones", "Septic shock"]'::jsonb, 2, '✔ Obstruction of urine outflow, for example by an enlarged prostate or kidney stones: It is treated by relieving the obstruction, such as catheterisation.

Why the other options are wrong:
✘ Severe dehydration: That is pre-renal.
✘ Gentamicin toxicity: That is renal (intrinsic).
✘ Septic shock: That is pre-renal.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Drugs that commonly damage the kidneys include', '["Oral rehydration salts", "Paracetamol at normal doses", "Vitamin C at normal doses", "NSAIDs, aminoglycosides such as gentamicin, and some herbal remedies"]'::jsonb, 3, '✔ NSAIDs, aminoglycosides such as gentamicin, and some herbal remedies: Avoid them in dehydration and kidney disease and monitor kidney function.

Why the other options are wrong:
✘ Paracetamol at normal doses: Safe for the kidneys at normal doses.
✘ Oral rehydration salts: Protective in dehydration.
✘ Vitamin C at normal doses: Not nephrotoxic at normal doses.'),
('GNS 122–320 · Medical-Surgical Nursing', 'An early ECG sign of hyperkalaemia is', '["Tall, peaked T waves", "U waves", "ST elevation in leads II, III, aVF only", "A normal ECG always"]'::jsonb, 0, '✔ Tall, peaked T waves: Later the QRS widens and dangerous arrhythmias or cardiac arrest can occur.

Why the other options are wrong:
✘ ST elevation in leads II, III, aVF only: Suggests inferior MI.
✘ A normal ECG always: ECG changes often occur.
✘ U waves: Suggest hypokalaemia.'),
('GNS 122–320 · Medical-Surgical Nursing', 'The first drug given to protect the heart in severe hyperkalaemia is', '["Furosemide alone as first step", "Calcium gluconate 10% IV", "Potassium chloride", "Paracetamol"]'::jsonb, 1, '✔ Calcium gluconate 10% IV: It stabilises the heart muscle; insulin with glucose then moves potassium into cells.

Why the other options are wrong:
✘ Potassium chloride: Would worsen hyperkalaemia.
✘ Furosemide alone as first step: Not the first step for heart protection.
✘ Paracetamol: Not relevant.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Insulin is given with glucose in hyperkalaemia because insulin', '["Stops the heart beating fast", "Moves potassium from the blood into the cells; glucose prevents hypoglycaemia", "Is an antibiotic", "Removes potassium in the urine"]'::jsonb, 1, '✔ Moves potassium from the blood into the cells; glucose prevents hypoglycaemia: Check blood glucose regularly after treatment.

Why the other options are wrong:
✘ Removes potassium in the urine: Not its mechanism.
✘ Stops the heart beating fast: Not its mechanism.
✘ Is an antibiotic: Not correct.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Chronic kidney disease is defined as kidney damage or reduced function lasting more than', '["3 months", "1 day", "10 years", "1 week"]'::jsonb, 0, '✔ 3 months: Staging is based on eGFR and albuminuria.

Why the other options are wrong:
✘ 1 day: That would be acute.
✘ 1 week: Too short.
✘ 10 years: Not required.'),
('GNS 122–320 · Medical-Surgical Nursing', 'The leading causes of chronic kidney disease in Nigeria are', '["Malaria alone", "Appendicitis", "Hypertension, diabetes and chronic glomerulonephritis", "Asthma"]'::jsonb, 2, '✔ Hypertension, diabetes and chronic glomerulonephritis: Many patients present late with end-stage disease.

Why the other options are wrong:
✘ Malaria alone: Not the leading cause of CKD.
✘ Asthma: Not a cause.
✘ Appendicitis: Not a cause.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Stage 5 chronic kidney disease (kidney failure) is an eGFR of less than', '["90", "60", "45", "15 ml/min/1.73 m²"]'::jsonb, 3, '✔ 15 ml/min/1.73 m²: Patients usually need dialysis or a kidney transplant.

Why the other options are wrong:
✘ 90: G1 is 90 or more.
✘ 60: G3a starts below 60.
✘ 45: G3b starts below 45.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Anaemia in chronic kidney disease is mainly caused by', '["Reduced production of erythropoietin by the damaged kidneys", "Too much iron", "High blood sugar", "Excess vitamin B12"]'::jsonb, 0, '✔ Reduced production of erythropoietin by the damaged kidneys: Treatment includes iron and erythropoietin injections.

Why the other options are wrong:
✘ Too much iron: Not the cause.
✘ Excess vitamin B12: Not the cause.
✘ High blood sugar: Not the main cause.'),
('GNS 122–320 · Medical-Surgical Nursing', 'The diet for a patient with advanced CKD not on dialysis usually restricts', '["Salt, potassium and phosphate, with moderate protein", "Fluids to zero", "Nothing at all", "Only carbohydrates"]'::jsonb, 0, '✔ Salt, potassium and phosphate, with moderate protein: This reduces fluid overload, hyperkalaemia and bone disease.

Why the other options are wrong:
✘ Nothing at all: Restrictions are usually needed.
✘ Only carbohydrates: Not the focus.
✘ Fluids to zero: Fluid is restricted to what is prescribed, not zero.'),
('GNS 122–320 · Medical-Surgical Nursing', 'For a patient with an arteriovenous fistula for haemodialysis, the nurse should', '["Take blood pressure on the fistula arm only", "Avoid BP measurement, injections and cannulas on the fistula arm, and check the thrill and bruit daily", "Use the fistula arm for IV drips", "Apply a tight bandage over the fistula"]'::jsonb, 1, '✔ Avoid BP measurement, injections and cannulas on the fistula arm, and check the thrill and bruit daily: Protecting the fistula keeps the patient''s dialysis access working.

Why the other options are wrong:
✘ Take blood pressure on the fistula arm only: Can damage the fistula.
✘ Apply a tight bandage over the fistula: Can block it.
✘ Use the fistula arm for IV drips: Not allowed.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Cloudy fluid draining from a peritoneal dialysis catheter suggests', '["Peritonitis, which must be reported for culture and antibiotics", "High blood pressure", "Normal dialysis", "Dehydration"]'::jsonb, 0, '✔ Peritonitis, which must be reported for culture and antibiotics: Aseptic technique during exchanges prevents it.

Why the other options are wrong:
✘ Normal dialysis: The effluent should be clear.
✘ Dehydration: Not the cause of cloudy fluid.
✘ High blood pressure: Not related.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Acute post-streptococcal glomerulonephritis typically presents with', '["Cola-coloured urine, facial swelling, hypertension and reduced urine output 1–3 weeks after a throat or skin infection", "Massive proteinuria with very low albumin only", "Polyuria and thirst", "Painful kidney stones"]'::jsonb, 0, '✔ Cola-coloured urine, facial swelling, hypertension and reduced urine output 1–3 weeks after a throat or skin infection: It is a nephritic syndrome, common in children.

Why the other options are wrong:
✘ Massive proteinuria with very low albumin only: That suggests nephrotic syndrome.
✘ Painful kidney stones: Not typical.
✘ Polyuria and thirst: Not typical.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Nursing care of a child with nephrotic syndrome includes', '["Stopping steroids abruptly", "Daily weight, fluid balance, urine testing for protein, BP checks, skin care and watching for infection on steroids", "No monitoring needed", "Unlimited salt intake"]'::jsonb, 1, '✔ Daily weight, fluid balance, urine testing for protein, BP checks, skin care and watching for infection on steroids: Oedematous skin breaks down easily and steroids reduce immunity.

Why the other options are wrong:
✘ Unlimited salt intake: Salt worsens oedema.
✘ Stopping steroids abruptly: Must be tapered.
✘ No monitoring needed: Close monitoring is needed.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Uraemia in kidney failure can cause', '["Improved appetite and energy", "Low blood pressure only", "Nausea, vomiting, itching, confusion, hiccups and pericarditis", "Excessive urine output always"]'::jsonb, 2, '✔ Nausea, vomiting, itching, confusion, hiccups and pericarditis: Toxins accumulate when the kidneys fail; dialysis removes them.

Why the other options are wrong:
✘ Improved appetite and energy: Not typical.
✘ Low blood pressure only: Not typical.
✘ Excessive urine output always: Often reduced output.');

insert into public.questions (id, topic, source, q, opts, ans_idx, exp, category, category_icon, is_active, is_legacy, programme)
select (select coalesce(max(id), 0) from public.questions) + row_number() over (order by d.n),
       d.category, 'General Nursing Practice Bank 18 (Dec 2026)', d.q, d.opts, d.ans_idx, d.exp, d.category, '', true, false, 'gen'
  from pn_new d
 where not exists (
   select 1 from public.questions y
    where y.programme = 'gen' and y.q = d.q
 );

insert into public.questions (id, topic, source, q, opts, ans_idx, exp, category, category_icon, is_active, is_legacy, programme)
select (select coalesce(max(id), 0) from public.questions) + row_number() over (order by d.n),
       d.category, 'General Nursing Practice Bank 18 (Dec 2026)', d.q, d.opts, d.ans_idx, d.exp, d.category, '', true, false, 'mid'
  from pn_new d
 where d.category like 'Midwifery · %' and not exists (
   select 1 from public.questions y
    where y.programme = 'mid' and y.q = d.q
 );

select programme, count(*) as council_qa_questions
  from public.questions
 where programme in ('gen','mid') and source = 'General Nursing Practice Bank 18 (Dec 2026)'
 group by programme order by programme;

commit;
