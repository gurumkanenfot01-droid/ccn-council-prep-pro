-- General Nursing practice bank 4: case-based questions on med-surg emergencies and priorities, midwifery, newborn, community, pharmacology, procedures, mental health, child health (IMCI), ethics and law, emergencies, infection, nutrition and vital-statistics calculations
-- (345 questions). Each explanation says why the right answer is right and why each wrong option is wrong.
-- Run in the Supabase SQL editor. Safe to run more than once: a question already in that app's bank
-- (same wording) is skipped. All questions go to the General Nursing & Midwifery app (gen);
-- the 'Midwifery · ...' questions are also added to the Midwifery app (mid).
--   GNS 110–220 · Anatomy & Physiology: 13
--   GNS 111–221 · Foundation of Nursing: 35
--   GNS 112/227 · Nutrition & Dietetics: 6
--   GNS 122–320 · Medical-Surgical Nursing: 112
--   GNS 123–313 · Primary Health Care & Community Health: 24
--   GNS 124 · Microbiology & Infection Control: 7
--   GNS 125–223 · Pharmacology: 20
--   GNS 312/321 · Child Health: 19
--   GNS 314 · Mental Health Nursing: 12
--   GNS 315 · Emergency & Disaster Nursing: 8
--   GST 110–321 · General Studies: 10
--   GST 310 · Management, Ethics & Professional Practice: 15
--   Midwifery · Antenatal Care: 20
--   Midwifery · Care of the Newborn: 13
--   Midwifery · Family Planning & Reproductive Health: 5
--   Midwifery · Labour & Delivery: 16
--   Midwifery · Puerperium & Breastfeeding: 10
set lock_timeout = '10s';
begin;
create temporary table pn_new (n serial, category text, q text, opts jsonb, ans_idx int, exp text) on commit drop;
insert into pn_new (category, q, opts, ans_idx, exp) values
('GNS 122–320 · Medical-Surgical Nursing', 'Mr Bello, 62, has crushing chest pain for 30 minutes. After calling for help, the nurse''s next priority is to', '["Give oxygen if saturation is low, record a 12-lead ECG and give aspirin as per protocol", "Send him to walk to the X-ray department", "Wait for the pain to settle before acting", "Give a large meal to settle him"]'::jsonb, 0, '✔ Give oxygen if saturation is low, record a 12-lead ECG and give aspirin as per protocol: Early ECG identifies STEMI for urgent reperfusion.

Why the other options are wrong:
✘ Send him to walk to the X-ray department: Exertion increases cardiac workload.
✘ Give a large meal to settle him: Not appropriate.
✘ Wait for the pain to settle before acting: Delay increases heart muscle loss.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A patient with acute MI suddenly becomes unresponsive with no pulse, and the monitor shows ventricular fibrillation. The first action is', '["Call the arrest team, start CPR and defibrillate as soon as possible", "Give oral aspirin", "Record a 12-lead ECG first", "Wait for the doctor before CPR"]'::jsonb, 0, '✔ Call the arrest team, start CPR and defibrillate as soon as possible: Defibrillation is the definitive treatment for VF.

Why the other options are wrong:
✘ Give oral aspirin: Not for cardiac arrest.
✘ Record a 12-lead ECG first: Delays treatment.
✘ Wait for the doctor before CPR: Delay reduces survival.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Mrs Okoro with heart failure gains 3 kg in two days and has worsening ankle swelling. The nurse should first', '["Encourage her to drink more", "Assess breathing, lung sounds and vital signs, and report the fluid gain", "Ignore it as normal", "Increase salt in the diet"]'::jsonb, 1, '✔ Assess breathing, lung sounds and vital signs, and report the fluid gain: Diuretic adjustment may be needed.

Why the other options are wrong:
✘ Encourage her to drink more: Worsens overload.
✘ Increase salt in the diet: Worsens overload.
✘ Ignore it as normal: Rapid gain is a warning.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A patient on digoxin has a pulse of 48 and complains of nausea and seeing yellow halos. The nurse should', '["Encourage a high-potassium drink only", "Withhold the dose and report possible digoxin toxicity", "Double the next dose", "Give the dose and an antiemetic"]'::jsonb, 1, '✔ Withhold the dose and report possible digoxin toxicity: Check digoxin level and potassium.

Why the other options are wrong:
✘ Give the dose and an antiemetic: Worsens toxicity.
✘ Double the next dose: Dangerous.
✘ Encourage a high-potassium drink only: Must report and withhold.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A hypertensive patient''s BP is 210/130 with headache and blurred vision. The nurse recognises', '["Anxiety only", "A reason to give a double dose of all drugs without orders", "A hypertensive emergency needing urgent medical treatment and close monitoring", "Normal reading for a hypertensive"]'::jsonb, 2, '✔ A hypertensive emergency needing urgent medical treatment and close monitoring: BP is lowered gradually to avoid stroke or kidney injury.

Why the other options are wrong:
✘ Normal reading for a hypertensive: It is dangerously high.
✘ A reason to give a double dose of all drugs without orders: Must be prescribed.
✘ Anxiety only: Must treat as emergency.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A patient after cardiac surgery has a chest drain that suddenly drains 300 ml of fresh blood in an hour. The nurse should', '["Empty the bottle and say nothing", "Report immediately and monitor for shock and tamponade", "Milk the drain vigorously without orders", "Clamp the drain"]'::jsonb, 1, '✔ Report immediately and monitor for shock and tamponade: Excess drainage may need return to theatre.

Why the other options are wrong:
✘ Clamp the drain: Blood may accumulate around the heart.
✘ Empty the bottle and say nothing: Must report.
✘ Milk the drain vigorously without orders: Follow protocol and report.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A patient with a DVT on heparin develops black stools. The nurse should', '["Continue heparin and ignore", "Report possible GI bleeding and check observations and haemoglobin", "Give iron to explain the stools", "Massage the leg"]'::jsonb, 1, '✔ Report possible GI bleeding and check observations and haemoglobin: Anticoagulants increase bleeding risk.

Why the other options are wrong:
✘ Continue heparin and ignore: Bleeding may worsen.
✘ Give iron to explain the stools: Iron is not prescribed here.
✘ Massage the leg: Can dislodge clot.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A patient with suspected pulmonary embolism is breathless and hypoxic. The nurse''s first action is to', '["Sit the patient up and give high-flow oxygen, then call for urgent review", "Encourage walking to improve breathing", "Give a sedative", "Lay the patient flat"]'::jsonb, 0, '✔ Sit the patient up and give high-flow oxygen, then call for urgent review: Anticoagulation or thrombolysis follows.

Why the other options are wrong:
✘ Encourage walking to improve breathing: Worsens.
✘ Lay the patient flat: Worsens breathing.
✘ Give a sedative: Depresses breathing.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A patient with acute asthma is drowsy, has a quiet chest and saturation of 88% despite nebulisers. This indicates', '["Life-threatening asthma needing immediate senior help and possible ventilation", "Sleep from relief", "Improvement", "Need to stop oxygen"]'::jsonb, 0, '✔ Life-threatening asthma needing immediate senior help and possible ventilation: Exhaustion precedes arrest.

Why the other options are wrong:
✘ Improvement: These are danger signs.
✘ Sleep from relief: Drowsiness is ominous here.
✘ Need to stop oxygen: Oxygen is needed.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A patient with pneumonia has a temperature of 39 °C, RR 30, BP 88/50 and confusion. This suggests', '["Normal pneumonia recovery", "Mild infection for oral antibiotics at home", "Sepsis with organ dysfunction needing urgent antibiotics and fluids", "Anxiety"]'::jsonb, 2, '✔ Sepsis with organ dysfunction needing urgent antibiotics and fluids: Escalate immediately.

Why the other options are wrong:
✘ Mild infection for oral antibiotics at home: Too severe.
✘ Anxiety: Not consistent.
✘ Normal pneumonia recovery: Not consistent.'),
('GNS 122–320 · Medical-Surgical Nursing', 'After a nurse inserts a chest drain dressing, she notices continuous bubbling in the water seal chamber. This suggests', '["The drain is blocked", "An air leak from the lung or the system", "Normal for every drain forever", "The lung has fully expanded"]'::jsonb, 1, '✔ An air leak from the lung or the system: Check connections; if from the lung, report and monitor.

Why the other options are wrong:
✘ The lung has fully expanded: Bubbling would stop.
✘ The drain is blocked: No bubbling or swinging then.
✘ Normal for every drain forever: Persistent bubbling needs assessment.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A patient with COPD exacerbation is prescribed controlled oxygen. The device of choice is', '["No oxygen at all", "Non-rebreather mask at 15 L/min", "Simple face mask at 1 L/min", "A Venturi mask delivering a fixed percentage (e.g. 24–28%)"]'::jsonb, 3, '✔ A Venturi mask delivering a fixed percentage (e.g. 24–28%): It gives precise concentrations.

Why the other options are wrong:
✘ Non-rebreather mask at 15 L/min: Too much oxygen for CO2 retainers.
✘ No oxygen at all: Hypoxia is dangerous.
✘ Simple face mask at 1 L/min: Too low a flow for a face mask, causing CO2 rebreathing.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A patient with a tracheostomy suddenly cannot breathe, and the suction catheter will not pass. The nurse should', '["Wait for the doctor without acting", "Deflate and re-inflate the cuff repeatedly only", "Call for help, remove the inner tube and, if still blocked, follow the emergency tracheostomy algorithm, giving oxygen to face and stoma", "Feed the patient"]'::jsonb, 2, '✔ Call for help, remove the inner tube and, if still blocked, follow the emergency tracheostomy algorithm, giving oxygen to face and stoma: A blocked tube kills quickly.

Why the other options are wrong:
✘ Wait for the doctor without acting: Delay is dangerous.
✘ Feed the patient: Irrelevant.
✘ Deflate and re-inflate the cuff repeatedly only: Not the priority.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A patient on a ventilator has a high-pressure alarm. A common cause is', '["A full urinary bag", "Normal breathing", "Secretions, coughing, biting the tube or kinked tubing", "Disconnection of the circuit"]'::jsonb, 2, '✔ Secretions, coughing, biting the tube or kinked tubing: Check the patient first, then the circuit.

Why the other options are wrong:
✘ Disconnection of the circuit: Causes a low-pressure alarm.
✘ Normal breathing: Not an alarm cause.
✘ A full urinary bag: Unrelated.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A patient on a ventilator has a low-pressure alarm. The nurse first checks for', '["Disconnection or a leak in the circuit or cuff", "A full stomach", "Biting the tube", "Secretions only"]'::jsonb, 0, '✔ Disconnection or a leak in the circuit or cuff: Reconnect and ventilate manually if needed.

Why the other options are wrong:
✘ Secretions only: Usually high-pressure.
✘ Biting the tube: High-pressure.
✘ A full stomach: Not the cause.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Mrs Ade has a pleural effusion and is going for thoracentesis. After the procedure the nurse should watch for', '["Hearing loss", "Pneumothorax, bleeding and re-expansion pulmonary oedema", "Hyperglycaemia", "Constipation only"]'::jsonb, 1, '✔ Pneumothorax, bleeding and re-expansion pulmonary oedema: Check breathing, saturation and chest X-ray as ordered.

Why the other options are wrong:
✘ Constipation only: Not the concern.
✘ Hearing loss: Not related.
✘ Hyperglycaemia: Not related.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A patient on anti-TB treatment develops jaundice and vomiting. The nurse should', '["Report urgently, as drug-induced hepatitis is suspected, and expect drugs to be withheld", "Continue drugs and give antiemetic only", "Assume it is malaria", "Double the dose"]'::jsonb, 0, '✔ Report urgently, as drug-induced hepatitis is suspected, and expect drugs to be withheld: Liver function tests are done.

Why the other options are wrong:
✘ Continue drugs and give antiemetic only: Risks liver failure.
✘ Double the dose: Dangerous.
✘ Assume it is malaria: Must consider drug hepatitis.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A patient with a nosebleed has blood running down the throat despite pinching for 15 minutes. The nurse should', '["Send the patient home", "Call for help, keep the patient sitting forward, and prepare for nasal packing", "Tilt the head back", "Lay the patient flat on the back"]'::jsonb, 1, '✔ Call for help, keep the patient sitting forward, and prepare for nasal packing: Check pulse and BP.

Why the other options are wrong:
✘ Lay the patient flat on the back: Blood is swallowed or aspirated.
✘ Tilt the head back: Same problem.
✘ Send the patient home: Bleeding is not controlled.'),
('GNS 122–320 · Medical-Surgical Nursing', 'An elderly patient with pneumonia who is drowsy and coughing weakly is at risk of', '["Diarrhoea only", "Aspiration and respiratory failure", "Hypertension only", "Weight gain"]'::jsonb, 1, '✔ Aspiration and respiratory failure: Position upright, suction if needed and monitor closely.

Why the other options are wrong:
✘ Hypertension only: Not the main risk.
✘ Diarrhoea only: Not the main risk.
✘ Weight gain: Not the main risk.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A patient with angina asks why he must carry GTN. The nurse explains it', '["Relieves angina quickly when taken under the tongue at the start of pain, and can be used before exertion", "Is taken once a week", "Should be swallowed with food", "Cures heart disease permanently"]'::jsonb, 0, '✔ Relieves angina quickly when taken under the tongue at the start of pain, and can be used before exertion: Seek emergency help if pain persists.

Why the other options are wrong:
✘ Cures heart disease permanently: It relieves symptoms only.
✘ Is taken once a week: Taken when needed.
✘ Should be swallowed with food: Sublingual.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A patient with heart failure on furosemide should have', '["Weekly weight only", "Daily weight, fluid balance and potassium monitoring", "No monitoring", "Unlimited salt"]'::jsonb, 1, '✔ Daily weight, fluid balance and potassium monitoring: Diuretics cause fluid and electrolyte shifts.

Why the other options are wrong:
✘ Unlimited salt: Worsens failure.
✘ No monitoring: Unsafe.
✘ Weekly weight only: Daily is needed.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A patient on warfarin has an INR of 6 with no bleeding. The nurse should', '["Withhold warfarin and inform the prescriber, who may give vitamin K", "Give aspirin", "Ignore it", "Give the usual dose"]'::jsonb, 0, '✔ Withhold warfarin and inform the prescriber, who may give vitamin K: High INR raises bleeding risk.

Why the other options are wrong:
✘ Give the usual dose: Risks bleeding.
✘ Give aspirin: Increases bleeding.
✘ Ignore it: Must act.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A post-operative patient''s oxygen saturation falls to 89% and respiratory rate rises to 28. The nurse''s first action is to', '["Remove the oxygen probe", "Give more opioid for comfort", "Sit the patient up, give oxygen and assess airway, breathing and circulation, then escalate", "Wait for the next set of observations"]'::jsonb, 2, '✔ Sit the patient up, give oxygen and assess airway, breathing and circulation, then escalate: Causes include atelectasis, PE or opioid effect.

Why the other options are wrong:
✘ Give more opioid for comfort: May depress breathing.
✘ Remove the oxygen probe: Ignores the problem.
✘ Wait for the next set of observations: Delay is unsafe.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A patient receiving IV fluids rapidly develops pink frothy sputum and crackles. The nurse should first', '["Stop or slow the infusion, sit the patient upright, give oxygen and call the doctor", "Lay the patient flat", "Give oral fluids", "Increase the infusion rate"]'::jsonb, 0, '✔ Stop or slow the infusion, sit the patient upright, give oxygen and call the doctor: Furosemide may be prescribed.

Why the other options are wrong:
✘ Increase the infusion rate: Worsens overload.
✘ Lay the patient flat: Worsens breathing.
✘ Give oral fluids: Worsens overload.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A patient with rheumatic heart disease is to have a tooth extracted. The nurse should check', '["Nothing, as it is minor", "Whether prophylaxis is required by local guidance and that rheumatic fever prophylaxis continues", "Only the colour of the teeth", "That aspirin is doubled"]'::jsonb, 1, '✔ Whether prophylaxis is required by local guidance and that rheumatic fever prophylaxis continues: Damaged valves are at risk of endocarditis.

Why the other options are wrong:
✘ Only the colour of the teeth: Not relevant.
✘ That aspirin is doubled: Not appropriate.
✘ Nothing, as it is minor: Valve disease matters.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A patient with peripheral arterial disease has a sudden cold, pale, pulseless, painful leg. This is', '["DVT", "Normal claudication", "Acute limb ischaemia, a surgical emergency", "A sprain"]'::jsonb, 2, '✔ Acute limb ischaemia, a surgical emergency: Report immediately; time matters to save the limb.

Why the other options are wrong:
✘ Normal claudication: Claudication is exercise-related and resolves with rest.
✘ A sprain: Not consistent.
✘ DVT: DVT causes a warm swollen leg.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Mr Musa with cirrhosis vomits a large amount of bright red blood. The nurse''s priority is', '["Give oral fluids", "Give a laxative first", "Encourage him to walk to the toilet", "Protect the airway, call for help, insert large IV lines and prepare for blood transfusion"]'::jsonb, 3, '✔ Protect the airway, call for help, insert large IV lines and prepare for blood transfusion: Variceal bleeding can be massive.

Why the other options are wrong:
✘ Give oral fluids: Risk of aspiration.
✘ Encourage him to walk to the toilet: Risk of collapse.
✘ Give a laxative first: Not the priority.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A patient with hepatic encephalopathy becomes more confused with a flapping tremor. The nurse expects to give', '["Diuretics in high doses", "Sedatives freely", "Lactulose to produce 2–3 soft stools a day, and to look for triggers such as bleeding or infection", "A high-protein meal immediately"]'::jsonb, 2, '✔ Lactulose to produce 2–3 soft stools a day, and to look for triggers such as bleeding or infection: These reduce ammonia.

Why the other options are wrong:
✘ A high-protein meal immediately: Can worsen ammonia load.
✘ Sedatives freely: Worsen encephalopathy.
✘ Diuretics in high doses: Can worsen it.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A patient with acute pancreatitis is in severe pain and vomiting. Nursing care includes', '["A fatty meal to stimulate digestion", "Withholding analgesia", "Nil by mouth initially as ordered, IV fluids, analgesia, and monitoring for shock and glucose changes", "Alcohol to relax"]'::jsonb, 2, '✔ Nil by mouth initially as ordered, IV fluids, analgesia, and monitoring for shock and glucose changes: Early feeding is started when tolerated.

Why the other options are wrong:
✘ A fatty meal to stimulate digestion: Worsens pancreatitis.
✘ Withholding analgesia: Pain must be treated.
✘ Alcohol to relax: A cause of pancreatitis.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A patient after bowel surgery has no bowel sounds, a distended abdomen and vomiting on day 3. The nurse should', '["Give a strong laxative", "Give a large meal", "Keep the patient nil by mouth, insert or check the NG tube on free drainage and report", "Ignore it"]'::jsonb, 2, '✔ Keep the patient nil by mouth, insert or check the NG tube on free drainage and report: Paralytic ileus is likely.

Why the other options are wrong:
✘ Give a large meal: Worsens.
✘ Give a strong laxative: Not for ileus.
✘ Ignore it: Must be managed.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A patient with an ileostomy has very high output and feels dizzy. The nurse suspects', '["Constipation", "Overhydration", "Dehydration and electrolyte loss", "Normal function"]'::jsonb, 2, '✔ Dehydration and electrolyte loss: Replace fluids and salt and report.

Why the other options are wrong:
✘ Constipation: Not consistent.
✘ Overhydration: Opposite.
✘ Normal function: Dizziness is not normal.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A patient with a stoma notices the stoma has turned dark purple-black. The nurse should', '["Clean with bleach", "Apply a tighter bag", "Report immediately, as it suggests ischaemia", "Ignore it"]'::jsonb, 2, '✔ Report immediately, as it suggests ischaemia: The stoma may need surgery.

Why the other options are wrong:
✘ Apply a tighter bag: Worsens ischaemia.
✘ Ignore it: It is a serious sign.
✘ Clean with bleach: Harmful.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A patient with acute kidney injury has a potassium of 6.8 mmol/L. The nurse should', '["Give potassium supplements", "Give a banana", "Put the patient on a cardiac monitor and report urgently", "Ignore until the morning"]'::jsonb, 2, '✔ Put the patient on a cardiac monitor and report urgently: Emergency treatment lowers potassium.

Why the other options are wrong:
✘ Give a banana: High in potassium.
✘ Give potassium supplements: Dangerous.
✘ Ignore until the morning: Can cause arrest.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A patient on haemodialysis complains of cramps and dizziness near the end of the session. This is commonly due to', '["Hypotension from rapid fluid removal", "Overhydration", "Hyperglycaemia", "Infection always"]'::jsonb, 0, '✔ Hypotension from rapid fluid removal: Slow the fluid removal and lay the patient flat.

Why the other options are wrong:
✘ Hyperglycaemia: Not usual.
✘ Infection always: Not the usual cause.
✘ Overhydration: Opposite.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A patient with an AV fistula reports that he cannot feel the usual buzz (thrill). The nurse should', '["Take BP on that arm to check", "Report urgently, as the fistula may have clotted", "Wait for the next dialysis", "Massage firmly"]'::jsonb, 1, '✔ Report urgently, as the fistula may have clotted: Prompt treatment may save it.

Why the other options are wrong:
✘ Take BP on that arm to check: Damages the fistula.
✘ Wait for the next dialysis: Delay may lose the fistula.
✘ Massage firmly: Not appropriate.'),
('GNS 122–320 · Medical-Surgical Nursing', 'After transurethral prostatectomy, the urine in the catheter becomes dark red with clots and output falls. The nurse should', '["Ignore it", "Clamp the catheter", "Stop all irrigation", "Increase the bladder irrigation as per protocol, check for blockage and report"]'::jsonb, 3, '✔ Increase the bladder irrigation as per protocol, check for blockage and report: Clots can block the catheter and cause bladder distension.

Why the other options are wrong:
✘ Clamp the catheter: Worsens retention.
✘ Stop all irrigation: Clots form.
✘ Ignore it: Must act.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A patient with renal colic is restless and in severe pain. The nurse should', '["Discard all urine", "Restrict all fluids", "Tell him to lie still", "Give prescribed analgesia, strain the urine for stones and encourage fluids as ordered"]'::jsonb, 3, '✔ Give prescribed analgesia, strain the urine for stones and encourage fluids as ordered: NSAIDs are often used.

Why the other options are wrong:
✘ Restrict all fluids: Not advised.
✘ Tell him to lie still: Patients cannot keep still with colic.
✘ Discard all urine: Stones should be caught.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A diabetic patient on insulin is found sweaty and confused with a glucose of 2.4 mmol/L and cannot swallow. The nurse should', '["Wait for him to wake up", "Give oral sugar water forcibly", "Give insulin", "Give IV glucose (e.g. 10% dextrose) or IM glucagon as per protocol, then recheck"]'::jsonb, 3, '✔ Give IV glucose (e.g. 10% dextrose) or IM glucagon as per protocol, then recheck: Do not give oral food when unsafe to swallow.

Why the other options are wrong:
✘ Give oral sugar water forcibly: Risk of aspiration.
✘ Give insulin: Worsens.
✘ Wait for him to wake up: Dangerous.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A patient with DKA is receiving an insulin infusion. As glucose falls, the nurse expects to', '["Add dextrose to the IV fluids while continuing insulin, and monitor potassium", "Stop insulin when glucose is normal", "Stop all fluids", "Give potassium only if very high"]'::jsonb, 0, '✔ Add dextrose to the IV fluids while continuing insulin, and monitor potassium: Insulin is needed to clear ketones.

Why the other options are wrong:
✘ Stop insulin when glucose is normal: Ketones persist.
✘ Stop all fluids: Patient is dehydrated.
✘ Give potassium only if very high: Potassium usually needs replacing.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A patient after thyroidectomy has increasing neck swelling and difficulty breathing. The nurse should', '["Apply a tight neck bandage", "Give a sedative", "Call for urgent help and, if trained and per protocol, release the wound clips or sutures to relieve the haematoma", "Lay the patient flat"]'::jsonb, 2, '✔ Call for urgent help and, if trained and per protocol, release the wound clips or sutures to relieve the haematoma: Haematoma can compress the airway.

Why the other options are wrong:
✘ Apply a tight neck bandage: Worsens compression.
✘ Lay the patient flat: Worsens breathing.
✘ Give a sedative: Depresses breathing.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A patient on long-term steroids is going for surgery. The nurse should ensure that', '["Nothing is changed", "Steroids are doubled forever", "Steroid cover (extra hydrocortisone) is prescribed around surgery", "Steroids are stopped 1 week before"]'::jsonb, 2, '✔ Steroid cover (extra hydrocortisone) is prescribed around surgery: The adrenals may not respond to stress.

Why the other options are wrong:
✘ Steroids are stopped 1 week before: Risk of adrenal crisis.
✘ Steroids are doubled forever: Not needed.
✘ Nothing is changed: Stress cover is needed.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A patient with diabetes insipidus after head injury passes 6 litres of dilute urine a day. The nurse should', '["Ignore the urine volume", "Give furosemide", "Monitor fluid balance, weight and sodium closely and give fluids and desmopressin as prescribed", "Restrict fluids"]'::jsonb, 2, '✔ Monitor fluid balance, weight and sodium closely and give fluids and desmopressin as prescribed: Risk of severe dehydration.

Why the other options are wrong:
✘ Restrict fluids: Causes dehydration.
✘ Ignore the urine volume: Must monitor.
✘ Give furosemide: Worsens.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A patient with a peptic ulcer suddenly develops severe abdominal pain and rigidity. The nurse should', '["Give antacid and observe for a day", "Give an enema", "Keep nil by mouth, call the surgeon, and prepare for possible perforation repair", "Give a meal"]'::jsonb, 2, '✔ Keep nil by mouth, call the surgeon, and prepare for possible perforation repair: Check vital signs for shock.

Why the other options are wrong:
✘ Give antacid and observe for a day: Delay is dangerous.
✘ Give a meal: Contraindicated.
✘ Give an enema: Contraindicated.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A patient after cholecystectomy with a T-tube has bile drainage of 800 ml in 24 hours on day 3. The nurse should', '["Raise the bag above the abdomen", "Clamp the tube without orders", "Ignore it", "Report it, as drainage is higher than expected and may indicate distal obstruction"]'::jsonb, 3, '✔ Report it, as drainage is higher than expected and may indicate distal obstruction: Usual drainage falls over days.

Why the other options are wrong:
✘ Clamp the tube without orders: Not without orders.
✘ Ignore it: Must report.
✘ Raise the bag above the abdomen: Causes backflow.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A patient with jaundice complains of severe itching. Nursing care includes', '["Wool clothes", "Strong soaps", "Hot baths", "Keeping nails short, cool clothing, emollients and prescribed antipruritics"]'::jsonb, 3, '✔ Keeping nails short, cool clothing, emollients and prescribed antipruritics: Scratching can damage the skin.

Why the other options are wrong:
✘ Hot baths: Worsen itching.
✘ Wool clothes: Irritating.
✘ Strong soaps: Irritating.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A patient with ascites has difficulty breathing. The best position is', '["Flat supine", "Prone", "Head-down tilt", "Semi-Fowler''s or high Fowler''s"]'::jsonb, 3, '✔ Semi-Fowler''s or high Fowler''s: This reduces pressure on the diaphragm.

Why the other options are wrong:
✘ Flat supine: Worsens breathing.
✘ Prone: Uncomfortable and restrictive.
✘ Head-down tilt: Worsens breathing.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A patient with gastroenteritis has had 10 watery stools today, a dry mouth and low urine output. The nurse should', '["Assess for dehydration, start oral or IV rehydration as ordered and monitor fluid balance", "Give antidiarrhoeal to everyone", "Restrict fluids to stop diarrhoea", "Ignore it"]'::jsonb, 0, '✔ Assess for dehydration, start oral or IV rehydration as ordered and monitor fluid balance: Isolate if infectious.

Why the other options are wrong:
✘ Restrict fluids to stop diarrhoea: Worsens dehydration.
✘ Give antidiarrhoeal to everyone: Not appropriate in all cases.
✘ Ignore it: Dehydration can be serious.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A patient with suspected appendicitis asks for a hot water bottle on his abdomen. The nurse should', '["Decline, as heat may increase inflammation and risk rupture, and give prescribed analgesia instead", "Give it to him", "Tell him to drink lots of water before surgery", "Give an enema too"]'::jsonb, 0, '✔ Decline, as heat may increase inflammation and risk rupture, and give prescribed analgesia instead: Monitor for worsening.

Why the other options are wrong:
✘ Give it to him: Not advised.
✘ Give an enema too: Contraindicated.
✘ Tell him to drink lots of water before surgery: Usually nil by mouth.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A patient with nephrotic syndrome has massive oedema. Nursing care includes', '["Daily weight, fluid balance, skin care, and diet as prescribed with controlled salt", "Ignoring the skin", "Unlimited fluids without monitoring", "High salt intake"]'::jsonb, 0, '✔ Daily weight, fluid balance, skin care, and diet as prescribed with controlled salt: Steroids are often used.

Why the other options are wrong:
✘ High salt intake: Worsens oedema.
✘ Unlimited fluids without monitoring: Not advised.
✘ Ignoring the skin: Oedematous skin breaks down easily.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A patient in chronic kidney disease asks why he must avoid oranges and bananas. The nurse explains they are', '["Harmful to the eyes", "High in sugar only", "High in potassium, which builds up when kidneys fail", "High in fat"]'::jsonb, 2, '✔ High in potassium, which builds up when kidneys fail: High potassium affects the heart.

Why the other options are wrong:
✘ High in sugar only: Not the main reason.
✘ High in fat: Not true.
✘ Harmful to the eyes: Not true.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A patient with Addison''s disease develops vomiting, abdominal pain and BP 80/40. The nurse suspects', '["Normal reaction", "Hypertension", "Adrenal crisis needing IV hydrocortisone and fluids urgently", "Food poisoning only"]'::jsonb, 2, '✔ Adrenal crisis needing IV hydrocortisone and fluids urgently: It can be fatal.

Why the other options are wrong:
✘ Food poisoning only: Must treat as crisis.
✘ Hypertension: BP is low.
✘ Normal reaction: Not normal.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A patient with a head injury has a GCS that falls from 14 to 10 over an hour. The nurse should', '["Give a sedative to calm him", "Sit him in a chair", "Record it and wait for the ward round", "Report immediately as a neurological deterioration and protect the airway"]'::jsonb, 3, '✔ Report immediately as a neurological deterioration and protect the airway: A drop of 2 or more points is significant.

Why the other options are wrong:
✘ Record it and wait for the ward round: Delay is dangerous.
✘ Give a sedative to calm him: Masks deterioration.
✘ Sit him in a chair: Not appropriate.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A patient who had a stroke 2 hours ago may be eligible for', '["Only rest at home", "Thrombolysis without a CT scan", "Thrombolysis if an ischaemic stroke is confirmed by CT within the time window", "Aspirin before CT always"]'::jsonb, 2, '✔ Thrombolysis if an ischaemic stroke is confirmed by CT within the time window: Time is brain.

Why the other options are wrong:
✘ Thrombolysis without a CT scan: Bleeding must be excluded first.
✘ Only rest at home: Needs urgent care.
✘ Aspirin before CT always: CT first to exclude haemorrhage.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A stroke patient has not had a swallow assessment and asks for water. The nurse should', '["Keep him nil by mouth until the swallow screen is done, and give mouth care", "Give a full glass of water", "Refuse mouth care", "Give tea through a straw"]'::jsonb, 0, '✔ Keep him nil by mouth until the swallow screen is done, and give mouth care: Aspiration pneumonia is a major risk.

Why the other options are wrong:
✘ Give a full glass of water: Risk of aspiration.
✘ Give tea through a straw: Still unsafe.
✘ Refuse mouth care: Mouth care is still needed.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A patient with a spinal cord injury at T6 suddenly develops a pounding headache and BP 200/110. The nurse should', '["Lay him flat", "Ignore it", "Sit him up, look for and remove the trigger such as a blocked catheter, and report", "Give fluids rapidly"]'::jsonb, 2, '✔ Sit him up, look for and remove the trigger such as a blocked catheter, and report: This is autonomic dysreflexia.

Why the other options are wrong:
✘ Lay him flat: Raises BP further.
✘ Ignore it: Can cause stroke.
✘ Give fluids rapidly: Not the treatment.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A patient having a tonic-clonic seizure in bed should be', '["Left alone", "Protected from injury, side rails padded, nothing put in the mouth, timed, and turned to the side afterwards", "Given oral medication during the fit", "Restrained firmly"]'::jsonb, 1, '✔ Protected from injury, side rails padded, nothing put in the mouth, timed, and turned to the side afterwards: Give oxygen and prescribed drugs if prolonged.

Why the other options are wrong:
✘ Restrained firmly: Causes injury.
✘ Given oral medication during the fit: Risk of aspiration.
✘ Left alone: Needs observation.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A patient with meningitis is admitted. The nurse should immediately', '["Start droplet isolation as per protocol and give prescribed antibiotics without delay", "Encourage visitors freely", "Wait for lumbar puncture results before antibiotics", "Put the patient in a bright noisy area"]'::jsonb, 0, '✔ Start droplet isolation as per protocol and give prescribed antibiotics without delay: Bacterial meningitis is an emergency.

Why the other options are wrong:
✘ Wait for lumbar puncture results before antibiotics: Delay increases death.
✘ Put the patient in a bright noisy area: Photophobia and irritability.
✘ Encourage visitors freely: Infection risk.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A patient with Parkinson''s disease needs his levodopa on time because', '["It cures the disease if given early", "It works only at night", "It does not matter when it is given", "Delays cause rapid return of stiffness and immobility"]'::jsonb, 3, '✔ Delays cause rapid return of stiffness and immobility: Give doses at the prescribed times.

Why the other options are wrong:
✘ It does not matter when it is given: Timing matters.
✘ It cures the disease if given early: It relieves symptoms.
✘ It works only at night: Not true.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A patient with myasthenia gravis has increasing weakness, difficulty swallowing and breathlessness. This may be', '["Improvement", "Normal tiredness", "Myasthenic crisis needing urgent respiratory support", "Anxiety only"]'::jsonb, 2, '✔ Myasthenic crisis needing urgent respiratory support: Monitor vital capacity.

Why the other options are wrong:
✘ Normal tiredness: Not normal.
✘ Improvement: Worsening.
✘ Anxiety only: Must treat as emergency.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A patient with a fractured neck of femur is elderly and in pain. Pre-operative care includes', '["No analgesia", "Weeks of bed rest before surgery", "Walking on the leg", "Analgesia, assessment of skin and pressure areas, fluids and early surgery"]'::jsonb, 3, '✔ Analgesia, assessment of skin and pressure areas, fluids and early surgery: Delayed surgery increases complications.

Why the other options are wrong:
✘ Weeks of bed rest before surgery: Increases complications.
✘ No analgesia: Pain must be treated.
✘ Walking on the leg: Not possible.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A patient in traction complains of numbness in the foot. The nurse should', '["Check neurovascular status and report, as the traction may be compressing a nerve", "Remove all traction without orders", "Add more weight", "Ignore it"]'::jsonb, 0, '✔ Check neurovascular status and report, as the traction may be compressing a nerve: Peroneal nerve compression causes foot drop.

Why the other options are wrong:
✘ Add more weight: Worsens.
✘ Ignore it: Must assess.
✘ Remove all traction without orders: Not without orders.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A patient with an above-knee amputation should be positioned to prevent', '["Weight gain", "Hip flexion contracture, by lying prone for periods and avoiding pillows under the stump", "Bleeding only", "Hair growth"]'::jsonb, 1, '✔ Hip flexion contracture, by lying prone for periods and avoiding pillows under the stump: Contractures hinder prosthesis fitting.

Why the other options are wrong:
✘ Bleeding only: Contractures are the concern here.
✘ Weight gain: Not the concern.
✘ Hair growth: Not relevant.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A patient after amputation reports pain in the missing foot. This is', '["A sign of infection always", "Phantom limb pain, which is real and should be treated", "Lying to get drugs", "Imaginary and should be ignored"]'::jsonb, 1, '✔ Phantom limb pain, which is real and should be treated: Medication and therapies help.

Why the other options are wrong:
✘ Imaginary and should be ignored: It is real.
✘ A sign of infection always: Not necessarily.
✘ Lying to get drugs: Not true.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A patient with sickle cell crisis has chest pain, fever and low oxygen saturation. This suggests', '["Acute chest syndrome, an emergency", "A simple cold", "Normal crisis pain only", "Anxiety"]'::jsonb, 0, '✔ Acute chest syndrome, an emergency: Give oxygen, analgesia, fluids and antibiotics; may need transfusion.

Why the other options are wrong:
✘ A simple cold: Too serious.
✘ Anxiety: Must treat as emergency.
✘ Normal crisis pain only: Chest involvement is dangerous.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A patient receiving chemotherapy has a temperature of 38.4 °C and a neutrophil count of 0.3. The nurse should', '["Give paracetamol and wait", "Encourage visitors", "Treat it as neutropenic sepsis, taking cultures and start IV antibiotics within one hour", "Wait for the next day''s bloods"]'::jsonb, 2, '✔ Treat it as neutropenic sepsis, taking cultures and start IV antibiotics within one hour: Delay can be fatal.

Why the other options are wrong:
✘ Give paracetamol and wait: Masks fever and delays treatment.
✘ Wait for the next day''s bloods: Too late.
✘ Encourage visitors: Infection risk.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A patient with leukaemia has a platelet count of 8. Nursing care includes', '["Vigorous physiotherapy", "Shaving with a razor", "Aspirin for pain", "Bleeding precautions such as a soft toothbrush, avoiding IM injections and rectal temperatures, and watching for bleeding"]'::jsonb, 3, '✔ Bleeding precautions such as a soft toothbrush, avoiding IM injections and rectal temperatures, and watching for bleeding: Platelet transfusion may be needed.

Why the other options are wrong:
✘ Vigorous physiotherapy: Risk of bleeding.
✘ Shaving with a razor: Use electric shaver.
✘ Aspirin for pain: Increases bleeding.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A patient receiving a platelet transfusion should have it', '["Given promptly through a fresh standard giving set, not refrigerated", "Stored in the fridge first", "Mixed with dextrose", "Given over 12 hours"]'::jsonb, 0, '✔ Given promptly through a fresh standard giving set, not refrigerated: Platelets are stored at room temperature with agitation.

Why the other options are wrong:
✘ Stored in the fridge first: Damages platelets.
✘ Given over 12 hours: Too slow.
✘ Mixed with dextrose: Not appropriate.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A patient with spinal metastases develops back pain, leg weakness and urinary retention. The nurse suspects', '["Spinal cord compression, an oncological emergency", "Constipation only", "Muscle strain only", "Normal effect of cancer"]'::jsonb, 0, '✔ Spinal cord compression, an oncological emergency: Urgent steroids, MRI and treatment preserve function.

Why the other options are wrong:
✘ Muscle strain only: Must exclude compression.
✘ Normal effect of cancer: Must act urgently.
✘ Constipation only: Not the main concern.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A cancer patient has confusion, constipation, thirst and vomiting. The nurse should suspect', '["Hypoglycaemia only", "Hypercalcaemia of malignancy", "Dehydration only", "Normal progression"]'::jsonb, 1, '✔ Hypercalcaemia of malignancy: Check calcium; IV fluids and bisphosphonates are used.

Why the other options are wrong:
✘ Hypoglycaemia only: Different picture.
✘ Normal progression: Treatable cause.
✘ Dehydration only: Hypercalcaemia must be considered.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Superior vena cava obstruction presents with', '["Swelling of the face, neck and arms, distended neck veins and breathlessness", "Low blood pressure only", "Swelling of the legs only", "Itchy scalp"]'::jsonb, 0, '✔ Swelling of the face, neck and arms, distended neck veins and breathlessness: Often due to lung cancer or lymphoma.

Why the other options are wrong:
✘ Swelling of the legs only: Not typical.
✘ Itchy scalp: Not typical.
✘ Low blood pressure only: Not typical.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A patient with severe pain at the end of life is afraid morphine will kill him. The nurse explains that', '["Correctly titrated morphine relieves pain and does not hasten death", "Morphine always causes addiction in the dying", "Morphine is never used in cancer", "He should avoid analgesia"]'::jsonb, 0, '✔ Correctly titrated morphine relieves pain and does not hasten death: Side effects are monitored and managed.

Why the other options are wrong:
✘ Morphine always causes addiction in the dying: Not a concern in palliative care.
✘ He should avoid analgesia: Pain should be relieved.
✘ Morphine is never used in cancer: It is a mainstay.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A patient in the last days of life has noisy breathing from secretions. Nursing care includes', '["Giving large volumes of IV fluid", "Repositioning, mouth care, and anticholinergic drugs as prescribed, while reassuring the family", "Telling the family nothing", "Deep suctioning every 10 minutes"]'::jsonb, 1, '✔ Repositioning, mouth care, and anticholinergic drugs as prescribed, while reassuring the family: Deep suction is usually avoided.

Why the other options are wrong:
✘ Deep suctioning every 10 minutes: Distressing and often ineffective.
✘ Giving large volumes of IV fluid: May worsen secretions.
✘ Telling the family nothing: Explanation helps.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A patient with a brain tumour has headache worse in the morning and vomiting. This suggests', '["Migraine only", "Food poisoning", "Raised intracranial pressure", "Normal"]'::jsonb, 2, '✔ Raised intracranial pressure: Report; steroids may reduce swelling.

Why the other options are wrong:
✘ Migraine only: Must consider raised ICP.
✘ Food poisoning: Not consistent.
✘ Normal: Not normal.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A patient after craniotomy has clear fluid draining from the wound. The nurse should', '["Remove the dressing and leave it open", "Report it as possible CSF leak, use aseptic technique, and avoid pressure on the site", "Ignore it", "Pack the wound tightly"]'::jsonb, 1, '✔ Report it as possible CSF leak, use aseptic technique, and avoid pressure on the site: Risk of meningitis.

Why the other options are wrong:
✘ Ignore it: Must report.
✘ Pack the wound tightly: Not appropriate.
✘ Remove the dressing and leave it open: Infection risk.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A patient with Guillain–Barré syndrome has a falling vital capacity. The nurse should', '["Encourage walking", "Give a sedative", "Report urgently, as he may need ventilation", "Ignore it"]'::jsonb, 2, '✔ Report urgently, as he may need ventilation: Respiratory failure can develop quickly.

Why the other options are wrong:
✘ Encourage walking: Not safe.
✘ Ignore it: Dangerous.
✘ Give a sedative: Depresses breathing.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A patient with osteomyelitis needs', '["Massage of the limb", "One dose of antibiotic", "Long courses of IV then oral antibiotics, rest of the limb and pain control", "No treatment"]'::jsonb, 2, '✔ Long courses of IV then oral antibiotics, rest of the limb and pain control: Surgery may remove dead bone.

Why the other options are wrong:
✘ One dose of antibiotic: Not enough.
✘ Massage of the limb: Not appropriate.
✘ No treatment: It worsens.'),
('Midwifery · Antenatal Care', 'A woman at 34 weeks has BP 160/110, headache and 3+ proteinuria. The midwife''s first action is to', '["Give ergometrine", "Send her home to rest", "Call for help, keep her lying on her side, and prepare magnesium sulphate and antihypertensives as prescribed", "Ask her to come back next week"]'::jsonb, 2, '✔ Call for help, keep her lying on her side, and prepare magnesium sulphate and antihypertensives as prescribed: She has severe pre-eclampsia.

Why the other options are wrong:
✘ Send her home to rest: Dangerous.
✘ Give ergometrine: Contraindicated.
✘ Ask her to come back next week: Dangerous delay.'),
('Midwifery · Antenatal Care', 'A woman at 30 weeks reports reduced fetal movements since yesterday. The midwife should', '["Book a routine visit next month", "Tell her it is normal and wait a week", "Advise drinking cold water and not worrying", "Assess her the same day, listening to the fetal heart and arranging CTG or ultrasound"]'::jsonb, 3, '✔ Assess her the same day, listening to the fetal heart and arranging CTG or ultrasound: Reduced movements can precede stillbirth.

Why the other options are wrong:
✘ Tell her it is normal and wait a week: Dangerous.
✘ Advise drinking cold water and not worrying: Not adequate.
✘ Book a routine visit next month: Too late.'),
('Midwifery · Antenatal Care', 'A woman at 32 weeks has painless bright red bleeding. The midwife should NOT', '["Listen to the fetal heart", "Perform a vaginal examination", "Check vital signs", "Insert an IV line"]'::jsonb, 1, '✔ Perform a vaginal examination: Placenta praevia must be excluded first.

Why the other options are wrong:
✘ Check vital signs: Should be done.
✘ Insert an IV line: Should be done.
✘ Listen to the fetal heart: Should be done.'),
('Midwifery · Antenatal Care', 'A woman at 36 weeks has severe abdominal pain, a hard tender uterus and no fetal heart heard. The likely diagnosis is', '["Constipation", "Placenta praevia", "Placental abruption", "Normal labour"]'::jsonb, 2, '✔ Placental abruption: Resuscitate, check clotting, and plan delivery.

Why the other options are wrong:
✘ Placenta praevia: Usually painless with a soft uterus.
✘ Normal labour: Not consistent.
✘ Constipation: Not consistent.'),
('Midwifery · Antenatal Care', 'A pregnant woman with haemoglobin 7 g/dl at 28 weeks should', '["Stop eating", "Be investigated for the cause and treated (e.g. iron, antimalarial, deworming), with referral if severe", "Be given nothing", "Be reassured it is normal"]'::jsonb, 1, '✔ Be investigated for the cause and treated (e.g. iron, antimalarial, deworming), with referral if severe: Severe anaemia risks heart failure and PPH.

Why the other options are wrong:
✘ Be reassured it is normal: It is not.
✘ Be given nothing: Must treat.
✘ Stop eating: Not appropriate.'),
('Midwifery · Antenatal Care', 'A woman at 26 weeks has a positive syphilis test. The midwife ensures', '["Nothing is done", "Only the partner is treated", "Treatment waits until after delivery", "She and her partner are treated with benzathine penicillin and followed up"]'::jsonb, 3, '✔ She and her partner are treated with benzathine penicillin and followed up: Prevents congenital syphilis.

Why the other options are wrong:
✘ Only the partner is treated: Both must be treated.
✘ Treatment waits until after delivery: Too late for the baby.
✘ Nothing is done: Must treat.'),
('Midwifery · Antenatal Care', 'A woman who tests HIV-positive at booking should be', '["Advised not to tell anyone and given no treatment", "Told to stop antenatal care", "Counselled, started on ART as soon as possible, and linked to care", "Started on ART only after delivery"]'::jsonb, 2, '✔ Counselled, started on ART as soon as possible, and linked to care: Early ART reduces mother-to-child transmission.

Why the other options are wrong:
✘ Told to stop antenatal care: Harmful.
✘ Started on ART only after delivery: Too late.
✘ Advised not to tell anyone and given no treatment: Harmful.'),
('Midwifery · Antenatal Care', 'A pregnant woman with a blood glucose of 11 mmol/L two hours after a glucose drink at 26 weeks has', '["Hypoglycaemia", "Normal results", "Gestational diabetes", "Anaemia"]'::jsonb, 2, '✔ Gestational diabetes: Diet, exercise and sometimes insulin or metformin are used.

Why the other options are wrong:
✘ Normal results: Above the threshold.
✘ Hypoglycaemia: Opposite.
✘ Anaemia: Unrelated.'),
('Midwifery · Antenatal Care', 'A woman with sickle cell disease is pregnant. She needs', '["Shared care with specialists, folic acid, malaria prophylaxis, hydration and close monitoring", "Iron supplements routinely in high doses", "No extra care", "Restricted fluids"]'::jsonb, 0, '✔ Shared care with specialists, folic acid, malaria prophylaxis, hydration and close monitoring: Pregnancy increases crises and complications.

Why the other options are wrong:
✘ Iron supplements routinely in high doses: Not routine.
✘ No extra care: High risk.
✘ Restricted fluids: Increases crises.'),
('Midwifery · Antenatal Care', 'A woman at 37 weeks with a breech presentation asks about options. The midwife explains', '["Nothing can be done", "Breech babies cannot be born safely at all", "External cephalic version may be offered, or planned caesarean or vaginal breech birth with skilled staff", "She must push the baby round herself"]'::jsonb, 2, '✔ External cephalic version may be offered, or planned caesarean or vaginal breech birth with skilled staff: Options are discussed.

Why the other options are wrong:
✘ Breech babies cannot be born safely at all: Options exist.
✘ Nothing can be done: Not true.
✘ She must push the baby round herself: Not possible.'),
('Midwifery · Antenatal Care', 'A woman at 40 weeks complains of sudden gush of clear fluid but no contractions. The midwife should', '["Ignore the fluid", "Perform several VEs to check progress", "Send her home without assessment", "Confirm rupture of membranes, check fetal heart, temperature and for cord prolapse, avoiding unnecessary VE"]'::jsonb, 3, '✔ Confirm rupture of membranes, check fetal heart, temperature and for cord prolapse, avoiding unnecessary VE: Induction may be offered.

Why the other options are wrong:
✘ Perform several VEs to check progress: Increases infection.
✘ Send her home without assessment: Unsafe.
✘ Ignore the fluid: Must assess.'),
('Midwifery · Labour & Delivery', 'A woman in labour has a fetal heart rate of 90 that does not recover after contractions. The midwife should', '["Continue as normal", "Let her sleep", "Increase oxytocin", "Call for help, turn her to the left side, stop oxytocin if running, give fluids and prepare for urgent delivery"]'::jsonb, 3, '✔ Call for help, turn her to the left side, stop oxytocin if running, give fluids and prepare for urgent delivery: This is fetal distress.

Why the other options are wrong:
✘ Continue as normal: Dangerous.
✘ Increase oxytocin: Worsens distress.
✘ Let her sleep: Not appropriate.'),
('Midwifery · Labour & Delivery', 'A primigravida''s cervical dilatation line crosses the action line on the partograph. The midwife should', '["Ask her to push at 6 cm", "Wait another 12 hours", "Give fundal pressure", "Inform the doctor for review and decide on augmentation or caesarean section"]'::jsonb, 3, '✔ Inform the doctor for review and decide on augmentation or caesarean section: Labour is prolonged.

Why the other options are wrong:
✘ Wait another 12 hours: Dangerous.
✘ Give fundal pressure: Dangerous.
✘ Ask her to push at 6 cm: Harmful.'),
('Midwifery · Labour & Delivery', 'A woman in the second stage has been pushing for 2 hours (primigravida) with no descent. The midwife should', '["Apply fundal pressure", "Call for medical review for possible assisted delivery or caesarean", "Let her push for another 4 hours", "Give ergometrine"]'::jsonb, 1, '✔ Call for medical review for possible assisted delivery or caesarean: Prolonged second stage risks mother and baby.

Why the other options are wrong:
✘ Apply fundal pressure: Dangerous.
✘ Let her push for another 4 hours: Too long.
✘ Give ergometrine: Contraindicated before delivery.'),
('Midwifery · Labour & Delivery', 'After delivery of the head, the shoulders do not deliver with gentle traction and the head retracts against the perineum ("turtle sign"). The midwife should', '["Call for help and perform McRoberts manoeuvre with suprapubic pressure", "Apply fundal pressure", "Wait for the next contraction only", "Pull hard on the head"]'::jsonb, 0, '✔ Call for help and perform McRoberts manoeuvre with suprapubic pressure: This is shoulder dystocia.

Why the other options are wrong:
✘ Pull hard on the head: Brachial plexus injury.
✘ Apply fundal pressure: Worsens impaction.
✘ Wait for the next contraction only: Delay causes hypoxia.'),
('Midwifery · Labour & Delivery', 'Immediately after delivery, the midwife finds the uterus soft and the woman bleeding heavily. The first action is to', '["Massage the uterus to make it contract and call for help", "Pack the vagina only", "Give oral paracetamol", "Wait for 1 hour"]'::jsonb, 0, '✔ Massage the uterus to make it contract and call for help: Then give uterotonics and follow the PPH protocol.

Why the other options are wrong:
✘ Wait for 1 hour: Dangerous.
✘ Give oral paracetamol: Not treatment.
✘ Pack the vagina only: Not first.'),
('Midwifery · Labour & Delivery', 'A woman delivered 30 minutes ago and the placenta has not come out, with little bleeding. The midwife should', '["Pull the cord hard", "Give a laxative", "Empty the bladder, give oxytocin if not given, try controlled cord traction, and call for help if still retained", "Leave it for 24 hours"]'::jsonb, 2, '✔ Empty the bladder, give oxytocin if not given, try controlled cord traction, and call for help if still retained: Manual removal may be needed.

Why the other options are wrong:
✘ Pull the cord hard: Can invert the uterus.
✘ Leave it for 24 hours: Dangerous.
✘ Give a laxative: Irrelevant.'),
('Midwifery · Labour & Delivery', 'A woman in labour at 7 cm has a sudden fit. The midwife should first', '["Call for help, protect her airway on her left side and give magnesium sulphate as per protocol", "Ask her to push", "Put a spoon in her mouth", "Leave her alone to finish the fit"]'::jsonb, 0, '✔ Call for help, protect her airway on her left side and give magnesium sulphate as per protocol: Eclampsia.

Why the other options are wrong:
✘ Leave her alone to finish the fit: Must protect.
✘ Put a spoon in her mouth: Harmful.
✘ Ask her to push: Not appropriate.'),
('Midwifery · Labour & Delivery', 'A woman with a previous caesarean section in labour suddenly has severe pain, the contractions stop and the fetal heart is lost. The midwife suspects', '["Uterine rupture", "False labour", "Placenta praevia", "Normal labour"]'::jsonb, 0, '✔ Uterine rupture: Resuscitate and prepare for emergency laparotomy.

Why the other options are wrong:
✘ Normal labour: Not consistent.
✘ Placenta praevia: Not consistent.
✘ False labour: Not consistent.'),
('Midwifery · Labour & Delivery', 'The cord is seen at the vulva after membranes rupture at 5 cm. The midwife should', '["Wait and observe", "Call for help, avoid handling the cord, position the woman knee-chest or exaggerated Sims, and push the presenting part up off the cord until caesarean", "Ask the woman to push", "Push the cord back in firmly"]'::jsonb, 1, '✔ Call for help, avoid handling the cord, position the woman knee-chest or exaggerated Sims, and push the presenting part up off the cord until caesarean: Cord prolapse.

Why the other options are wrong:
✘ Push the cord back in firmly: Causes spasm.
✘ Ask the woman to push: Not fully dilated.
✘ Wait and observe: Fetal death risk.'),
('Midwifery · Labour & Delivery', 'A woman in labour asks to walk around and eat a light snack. The midwife should', '["Refuse all fluids", "Tie her to the bed", "Encourage upright positions and allow light food and fluids if she is low risk", "Insist she lies flat in bed"]'::jsonb, 2, '✔ Encourage upright positions and allow light food and fluids if she is low risk: This supports progress and comfort.

Why the other options are wrong:
✘ Insist she lies flat in bed: Not necessary.
✘ Refuse all fluids: Not necessary for low-risk women.
✘ Tie her to the bed: Disrespectful.'),
('Midwifery · Labour & Delivery', 'A woman in labour has a temperature of 38.5 °C and offensive liquor. The midwife suspects', '["Normal labour", "Hypothermia", "Dehydration only", "Chorioamnionitis, needing antibiotics and review"]'::jsonb, 3, '✔ Chorioamnionitis, needing antibiotics and review: It risks maternal and neonatal sepsis.

Why the other options are wrong:
✘ Normal labour: Not consistent.
✘ Dehydration only: Must exclude infection.
✘ Hypothermia: Opposite.'),
('Midwifery · Labour & Delivery', 'After birth, a third-degree tear is found. The midwife should', '["Repair it in the room without skill", "Arrange repair in theatre by an experienced operator, with antibiotics and laxatives", "Tell the woman to sit in hot salt water immediately", "Leave it unrepaired"]'::jsonb, 1, '✔ Arrange repair in theatre by an experienced operator, with antibiotics and laxatives: Poor repair causes incontinence.

Why the other options are wrong:
✘ Leave it unrepaired: Causes incontinence.
✘ Repair it in the room without skill: Should be by experienced staff.
✘ Tell the woman to sit in hot salt water immediately: Not the management.'),
('Midwifery · Puerperium & Breastfeeding', 'On day 4 after delivery, a woman has fever, lower abdominal pain, a tender uterus and foul lochia. The midwife suspects', '["Constipation", "Normal lochia", "Endometritis (puerperal sepsis) needing antibiotics and review", "Breast engorgement"]'::jsonb, 2, '✔ Endometritis (puerperal sepsis) needing antibiotics and review: Early treatment prevents septic shock.

Why the other options are wrong:
✘ Normal lochia: Not normal.
✘ Breast engorgement: Different signs.
✘ Constipation: Not consistent.'),
('Midwifery · Puerperium & Breastfeeding', 'A breastfeeding mother has a red, hot, painful wedge-shaped area on one breast and fever. The midwife advises', '["Continue breastfeeding or expressing from that breast, rest, fluids and analgesia, and see a doctor for antibiotics if not better", "Stop breastfeeding immediately", "Apply nothing and ignore", "Bind the breast tightly"]'::jsonb, 0, '✔ Continue breastfeeding or expressing from that breast, rest, fluids and analgesia, and see a doctor for antibiotics if not better: Emptying the breast is essential.

Why the other options are wrong:
✘ Stop breastfeeding immediately: Worsens stasis.
✘ Bind the breast tightly: Worsens blockage.
✘ Apply nothing and ignore: Needs care.'),
('Midwifery · Puerperium & Breastfeeding', 'A mother on day 10 is tearful, cannot sleep even when the baby sleeps, and feels hopeless. The midwife should', '["Screen for postnatal depression and refer for support and treatment", "Advise her to stop breastfeeding", "Tell her all mothers feel like this and leave it", "Ignore it"]'::jsonb, 0, '✔ Screen for postnatal depression and refer for support and treatment: Ask about thoughts of self-harm.

Why the other options are wrong:
✘ Tell her all mothers feel like this and leave it: Misses depression.
✘ Advise her to stop breastfeeding: Not the treatment.
✘ Ignore it: Risky.'),
('Midwifery · Puerperium & Breastfeeding', 'A mother 5 days after birth hears voices telling her the baby is evil. The midwife must', '["Treat it as a psychiatric emergency, ensure the safety of mother and baby, and get urgent psychiatric help", "Leave the baby alone with her", "Ignore the voices", "Reassure and send her home"]'::jsonb, 0, '✔ Treat it as a psychiatric emergency, ensure the safety of mother and baby, and get urgent psychiatric help: Puerperal psychosis.

Why the other options are wrong:
✘ Leave the baby alone with her: Risk to baby.
✘ Reassure and send her home: Dangerous.
✘ Ignore the voices: Dangerous.'),
('Midwifery · Puerperium & Breastfeeding', 'A mother 2 weeks after caesarean has a painful, swollen calf. The midwife suspects', '["Normal tiredness", "Deep vein thrombosis, needing urgent assessment", "Breast problem", "Muscle strain only"]'::jsonb, 1, '✔ Deep vein thrombosis, needing urgent assessment: The postpartum period has high clot risk.

Why the other options are wrong:
✘ Normal tiredness: Must assess.
✘ Muscle strain only: Must exclude DVT.
✘ Breast problem: Not related.'),
('Midwifery · Puerperium & Breastfeeding', 'A mother says her baby feeds every 2–3 hours, has 6 or more wet nappies a day and is gaining weight. The midwife tells her', '["Breastfeeding is going well", "She must feed only every 6 hours", "The baby is dehydrated", "She must add formula"]'::jsonb, 0, '✔ Breastfeeding is going well: These are signs of adequate intake.

Why the other options are wrong:
✘ She must add formula: Not needed.
✘ She must feed only every 6 hours: Not needed.
✘ The baby is dehydrated: Not consistent.'),
('Midwifery · Puerperium & Breastfeeding', 'A mother complains of very sore cracked nipples. The midwife''s first step is to', '["Use a feeding bottle instead", "Advise stopping breastfeeding", "Apply alcohol to the nipples", "Observe a feed and correct the baby''s positioning and attachment"]'::jsonb, 3, '✔ Observe a feed and correct the baby''s positioning and attachment: Poor attachment is the usual cause.

Why the other options are wrong:
✘ Advise stopping breastfeeding: Unnecessary.
✘ Apply alcohol to the nipples: Irritating.
✘ Use a feeding bottle instead: Undermines breastfeeding.'),
('Midwifery · Puerperium & Breastfeeding', 'A mother with HIV on ART asks how to feed her baby. Under current WHO guidance in settings like Nigeria, she is advised to', '["Mix breast milk and formula from birth", "Stop ART during breastfeeding", "Never breastfeed under any circumstances", "Breastfeed exclusively for 6 months while staying on ART and continue to 12–24 months with complementary foods"]'::jsonb, 3, '✔ Breastfeed exclusively for 6 months while staying on ART and continue to 12–24 months with complementary foods: ART makes transmission very low.

Why the other options are wrong:
✘ Mix breast milk and formula from birth: Mixed feeding increases risk.
✘ Never breastfeed under any circumstances: Not current guidance where formula is not safe and sustainable.
✘ Stop ART during breastfeeding: Increases risk.'),
('Midwifery · Puerperium & Breastfeeding', 'On day 3, a mother''s breasts are hard, swollen and painful, and the baby struggles to latch. The midwife advises', '["Stopping feeds for a day", "Tight bandages", "Expressing a little milk to soften the areola before feeds and feeding frequently", "Drinking less water"]'::jsonb, 2, '✔ Expressing a little milk to soften the areola before feeds and feeding frequently: This relieves engorgement.

Why the other options are wrong:
✘ Stopping feeds for a day: Worsens engorgement.
✘ Drinking less water: Not helpful.
✘ Tight bandages: Worsen engorgement.'),
('Midwifery · Puerperium & Breastfeeding', 'A mother asks when she can resume sexual intercourse after birth. The midwife advises', '["Only after the baby is one year old", "Never again", "When she feels physically and emotionally ready, usually after bleeding stops and the perineum heals, and to use contraception", "The same day as delivery"]'::jsonb, 2, '✔ When she feels physically and emotionally ready, usually after bleeding stops and the perineum heals, and to use contraception: Fertility can return before periods.

Why the other options are wrong:
✘ Never again: Not appropriate.
✘ The same day as delivery: Not advisable.
✘ Only after the baby is one year old: Not necessary.'),
('Midwifery · Care of the Newborn', 'A baby is born floppy, blue and not breathing. After drying and stimulation there is no breathing. The midwife should', '["Bathe the baby", "Start bag-and-mask ventilation within one minute of birth", "Wait for 5 minutes", "Hold the baby upside down"]'::jsonb, 1, '✔ Start bag-and-mask ventilation within one minute of birth: Ventilation is the key step in newborn resuscitation.

Why the other options are wrong:
✘ Hold the baby upside down: Not recommended.
✘ Wait for 5 minutes: Dangerous.
✘ Bathe the baby: Delays resuscitation.'),
('Midwifery · Care of the Newborn', 'A newborn develops jaundice at 12 hours of age. The midwife should', '["Stop breastfeeding", "Put the baby in direct sunlight", "Report urgently and arrange bilirubin testing", "Reassure the mother it is normal"]'::jsonb, 2, '✔ Report urgently and arrange bilirubin testing: Jaundice in the first 24 hours is pathological.

Why the other options are wrong:
✘ Reassure the mother it is normal: It is not.
✘ Put the baby in direct sunlight: Not safe treatment.
✘ Stop breastfeeding: Not appropriate.'),
('Midwifery · Care of the Newborn', 'A 3-day-old baby is lethargic, feeding poorly and has a temperature of 35.2 °C. The midwife suspects', '["Overfeeding", "Neonatal sepsis or hypothermia, needing warming and urgent referral", "A normal sleepy baby", "Teething"]'::jsonb, 1, '✔ Neonatal sepsis or hypothermia, needing warming and urgent referral: Low temperature can be a sign of sepsis.

Why the other options are wrong:
✘ A normal sleepy baby: Not normal.
✘ Overfeeding: Not consistent.
✘ Teething: Not relevant.'),
('Midwifery · Care of the Newborn', 'A newborn of a diabetic mother is jittery at 2 hours of age. The midwife should', '["Wrap tightly and leave", "Check the blood glucose and feed the baby, treating hypoglycaemia as per protocol", "Ignore it", "Give water only"]'::jsonb, 1, '✔ Check the blood glucose and feed the baby, treating hypoglycaemia as per protocol: These babies are at high risk.

Why the other options are wrong:
✘ Ignore it: Risky.
✘ Give water only: Not appropriate.
✘ Wrap tightly and leave: Not enough.'),
('Midwifery · Care of the Newborn', 'A newborn has a swelling on the head that appeared after 24 hours, is confined to one bone and does not cross the suture. This is', '["A cephalhaematoma", "Caput succedaneum", "Moulding", "Hydrocephalus"]'::jsonb, 0, '✔ A cephalhaematoma: It resolves over weeks; watch for jaundice.

Why the other options are wrong:
✘ Caput succedaneum: Present at birth and crosses sutures.
✘ Hydrocephalus: Different.
✘ Moulding: Different.'),
('Midwifery · Care of the Newborn', 'A preterm baby of 1.6 kg is stable. The best way to keep the baby warm is', '["Kangaroo mother care with skin-to-skin contact", "Bathing the baby twice daily", "Leaving the baby uncovered in a cot", "Hot water bottles directly against the skin"]'::jsonb, 0, '✔ Kangaroo mother care with skin-to-skin contact: It reduces deaths in LBW babies.

Why the other options are wrong:
✘ Leaving the baby uncovered in a cot: Risk of hypothermia.
✘ Bathing the baby twice daily: Causes heat loss.
✘ Hot water bottles directly against the skin: Risk of burns.'),
('Midwifery · Care of the Newborn', 'A mother asks why her baby girl has a small amount of vaginal bleeding on day 4. The midwife explains it is', '["Due to injury", "Pseudomenstruation from withdrawal of maternal hormones, and harmless", "A sign of serious disease always", "Caused by breastfeeding"]'::jsonb, 1, '✔ Pseudomenstruation from withdrawal of maternal hormones, and harmless: It settles within days.

Why the other options are wrong:
✘ A sign of serious disease always: Usually normal.
✘ Due to injury: Not usually.
✘ Caused by breastfeeding: Not the cause.'),
('Midwifery · Care of the Newborn', 'A newborn has not passed urine after 30 hours. The midwife should', '["Restrict feeds", "Check feeding and hydration, examine the baby and report for assessment", "Ignore it until a week", "Give water by bottle"]'::jsonb, 1, '✔ Check feeding and hydration, examine the baby and report for assessment: Urinary tract abnormalities must be excluded.

Why the other options are wrong:
✘ Ignore it until a week: Too late.
✘ Give water by bottle: Not appropriate.
✘ Restrict feeds: Worsens.'),
('Midwifery · Care of the Newborn', 'A baby born to a mother with active untreated TB should', '["Be separated permanently from the mother", "Receive nothing", "Not be breastfed", "Be assessed, given preventive therapy (e.g. isoniazid) as per guidelines, and BCG later per protocol"]'::jsonb, 3, '✔ Be assessed, given preventive therapy (e.g. isoniazid) as per guidelines, and BCG later per protocol: The mother is treated and can usually breastfeed.

Why the other options are wrong:
✘ Be separated permanently from the mother: Not usually needed.
✘ Receive nothing: At risk.
✘ Not be breastfed: Breastfeeding usually continues.'),
('Midwifery · Care of the Newborn', 'A baby born to a hepatitis B surface antigen-positive mother should receive', '["Hepatitis B vaccine within 24 hours of birth (and immunoglobulin where available)", "Nothing until 6 weeks", "Formula feeds only", "Only BCG"]'::jsonb, 0, '✔ Hepatitis B vaccine within 24 hours of birth (and immunoglobulin where available): This prevents most transmission.

Why the other options are wrong:
✘ Nothing until 6 weeks: Too late.
✘ Only BCG: Not protective against HBV.
✘ Formula feeds only: Breastfeeding is fine after vaccination.'),
('Midwifery · Family Planning & Reproductive Health', 'A breastfeeding mother at 6 weeks postpartum asks for a hormonal method. A suitable choice is', '["No method, as she cannot get pregnant", "A progestogen-only method such as the progestogen-only pill, injectable or implant", "The combined pill", "Emergency pills daily"]'::jsonb, 1, '✔ A progestogen-only method such as the progestogen-only pill, injectable or implant: These do not affect milk supply.

Why the other options are wrong:
✘ The combined pill: Oestrogen may reduce milk and is avoided early postpartum.
✘ No method, as she cannot get pregnant: She can.
✘ Emergency pills daily: Not for regular use.'),
('Midwifery · Family Planning & Reproductive Health', 'A woman on Depo-Provera asks why her periods have stopped. The midwife explains', '["She has cancer", "She is definitely pregnant", "Amenorrhoea is a common and harmless effect of the injection", "She must stop all contraception"]'::jsonb, 2, '✔ Amenorrhoea is a common and harmless effect of the injection: It is not a sign of illness.

Why the other options are wrong:
✘ She is definitely pregnant: Usually not; test if doubtful.
✘ She has cancer: Not the cause.
✘ She must stop all contraception: Not necessary.'),
('Midwifery · Family Planning & Reproductive Health', 'A woman with an implant has irregular spotting and asks to remove it. The midwife should', '["Tell her it is dangerous", "Remove it without discussing alternatives", "Refuse removal", "Counsel her that irregular bleeding is common, offer treatment options, and remove it if she wishes"]'::jsonb, 3, '✔ Counsel her that irregular bleeding is common, offer treatment options, and remove it if she wishes: Respect her choice.

Why the other options are wrong:
✘ Refuse removal: Coercive.
✘ Tell her it is dangerous: Not true.
✘ Remove it without discussing alternatives: Counsel first.'),
('Midwifery · Family Planning & Reproductive Health', 'A 16-year-old asks for contraception. The midwife should', '["Refuse and report her to her parents automatically", "Give misinformation to scare her", "Scold her", "Provide confidential, non-judgemental counselling and services according to law and policy"]'::jsonb, 3, '✔ Provide confidential, non-judgemental counselling and services according to law and policy: Assess maturity and safeguarding needs.

Why the other options are wrong:
✘ Refuse and report her to her parents automatically: Discourages care.
✘ Scold her: Unprofessional.
✘ Give misinformation to scare her: Unethical.'),
('Midwifery · Family Planning & Reproductive Health', 'A couple using the calendar method had an unplanned pregnancy. The midwife explains that', '["They must have done nothing wrong ever", "It protects from STIs", "The method fails more often when cycles are irregular or not followed strictly", "The method never fails"]'::jsonb, 2, '✔ The method fails more often when cycles are irregular or not followed strictly: Other methods may suit them better.

Why the other options are wrong:
✘ The method never fails: It has a high failure rate.
✘ They must have done nothing wrong ever: Not necessarily.
✘ It protects from STIs: It does not.'),
('GNS 123–313 · Primary Health Care & Community Health', 'A child of 10 weeks comes for immunisation and missed the 6-week visit. The nurse should', '["Wait until 6 months", "Skip the missed doses", "Give the 6-week vaccines now and schedule the next doses at least 4 weeks later", "Restart all vaccines from birth"]'::jsonb, 2, '✔ Give the 6-week vaccines now and schedule the next doses at least 4 weeks later: Do not restart the schedule.

Why the other options are wrong:
✘ Restart all vaccines from birth: Not needed.
✘ Wait until 6 months: Leaves the child unprotected.
✘ Skip the missed doses: The child needs them.'),
('GNS 123–313 · Primary Health Care & Community Health', 'A 2-year-old has never been vaccinated. The nurse should', '["Start catch-up immunisation according to the national schedule", "Wait for an outbreak", "Give only BCG and stop", "Refuse because it is too late"]'::jsonb, 0, '✔ Start catch-up immunisation according to the national schedule: It is never too late for many vaccines.

Why the other options are wrong:
✘ Refuse because it is too late: Catch-up is possible.
✘ Give only BCG and stop: Needs full catch-up.
✘ Wait for an outbreak: Leaves the child at risk.'),
('GNS 123–313 · Primary Health Care & Community Health', 'During a measles outbreak, the community nurse should', '["Close the clinic", "Ignore it", "Isolate cases, give vitamin A, vaccinate susceptible contacts and report to surveillance", "Give antibiotics to all children"]'::jsonb, 2, '✔ Isolate cases, give vitamin A, vaccinate susceptible contacts and report to surveillance: Outbreak response limits spread.

Why the other options are wrong:
✘ Close the clinic: Services are needed.
✘ Give antibiotics to all children: Not appropriate.
✘ Ignore it: Outbreaks spread rapidly.'),
('GNS 123–313 · Primary Health Care & Community Health', 'Several people in a village develop profuse watery diarrhoea after drinking from the same stream. The nurse should', '["Advise them to keep using the stream", "Wait for more cases", "Report a suspected cholera outbreak, start ORS and treatment, and advise safe water and sanitation", "Give antidiarrhoeal drugs only"]'::jsonb, 2, '✔ Report a suspected cholera outbreak, start ORS and treatment, and advise safe water and sanitation: Rapid response saves lives.

Why the other options are wrong:
✘ Wait for more cases: Delay spreads the outbreak.
✘ Advise them to keep using the stream: Unsafe.
✘ Give antidiarrhoeal drugs only: Rehydration is key.'),
('GNS 123–313 · Primary Health Care & Community Health', 'A family of a TB patient asks if they are at risk. The nurse should', '["Give them all full TB treatment without testing", "Isolate them all in hospital", "Screen household contacts for TB and give preventive therapy to eligible children and people with HIV", "Tell them they are not at risk"]'::jsonb, 2, '✔ Screen household contacts for TB and give preventive therapy to eligible children and people with HIV: Contacts are at high risk.

Why the other options are wrong:
✘ Tell them they are not at risk: They are at risk.
✘ Isolate them all in hospital: Not necessary.
✘ Give them all full TB treatment without testing: Not appropriate.'),
('GNS 123–313 · Primary Health Care & Community Health', 'A man is bitten by a stray dog that ran away. The nurse should', '["Close the wound tightly immediately", "Do nothing if the wound is small", "Wait to see if the dog gets sick", "Wash the wound thoroughly, give tetanus cover and start rabies post-exposure vaccination (with immunoglobulin for severe bites)"]'::jsonb, 3, '✔ Wash the wound thoroughly, give tetanus cover and start rabies post-exposure vaccination (with immunoglobulin for severe bites): The dog cannot be observed.

Why the other options are wrong:
✘ Wait to see if the dog gets sick: The dog is gone.
✘ Close the wound tightly immediately: Not recommended first.
✘ Do nothing if the wound is small: Rabies risk.'),
('GNS 123–313 · Primary Health Care & Community Health', 'A school asks the nurse to help control head lice. The best approach is', '["Ignore it", "Teach detection and treatment, treat all affected children and contacts at once, and avoid stigmatising pupils", "Shave all children''s heads", "Expel infested children"]'::jsonb, 1, '✔ Teach detection and treatment, treat all affected children and contacts at once, and avoid stigmatising pupils: Exclusion is usually unnecessary.

Why the other options are wrong:
✘ Shave all children''s heads: Inappropriate.
✘ Expel infested children: Stigmatising.
✘ Ignore it: Spreads.'),
('GNS 123–313 · Primary Health Care & Community Health', 'A factory worker complains of hearing loss. The occupational health nurse should', '["Tell him to work longer", "Ignore it", "Assess noise exposure, arrange a hearing test, and ensure ear protection and noise control", "Give antibiotics"]'::jsonb, 2, '✔ Assess noise exposure, arrange a hearing test, and ensure ear protection and noise control: Noise-induced loss is permanent.

Why the other options are wrong:
✘ Tell him to work longer: Worsens.
✘ Ignore it: Preventable.
✘ Give antibiotics: Not infective.'),
('GNS 123–313 · Primary Health Care & Community Health', 'A woman in the community has a BP of 150/95 on two occasions. The nurse should', '["Give her a relative''s tablets", "Refer for diagnosis and treatment and give lifestyle advice", "Tell her it is normal for her age", "Ignore it"]'::jsonb, 1, '✔ Refer for diagnosis and treatment and give lifestyle advice: Early treatment prevents stroke.

Why the other options are wrong:
✘ Tell her it is normal for her age: Not normal.
✘ Give her a relative''s tablets: Unsafe.
✘ Ignore it: Risky.'),
('GNS 123–313 · Primary Health Care & Community Health', 'At a home visit, the nurse finds a baby with fast breathing and chest indrawing. The nurse should', '["Give the first dose of antibiotic if available and refer urgently", "Give cough syrup only", "Advise herbal steam only", "Come back next week"]'::jsonb, 0, '✔ Give the first dose of antibiotic if available and refer urgently: Severe pneumonia needs hospital care.

Why the other options are wrong:
✘ Advise herbal steam only: Not enough.
✘ Come back next week: Dangerous delay.
✘ Give cough syrup only: Not treatment.'),
('GNS 123–313 · Primary Health Care & Community Health', 'During a health talk, a mother says she gives her baby water in hot weather. The nurse explains', '["Tea is best", "Breast milk contains enough water for babies under 6 months, even in hot weather", "Sugar water is better", "Water is essential from birth"]'::jsonb, 1, '✔ Breast milk contains enough water for babies under 6 months, even in hot weather: Extra water can cause infection and reduce breastfeeding.

Why the other options are wrong:
✘ Water is essential from birth: Not true for breastfed babies.
✘ Sugar water is better: Not recommended.
✘ Tea is best: Not recommended.'),
('GNS 123–313 · Primary Health Care & Community Health', 'A community has a high rate of home deliveries without skilled attendants. An appropriate strategy is', '["Ignoring the problem", "Punishing women who deliver at home", "Closing the health centre", "Community education, birth preparedness, transport plans and linking TBAs to facilities"]'::jsonb, 3, '✔ Community education, birth preparedness, transport plans and linking TBAs to facilities: Reduces maternal and newborn deaths.

Why the other options are wrong:
✘ Ignoring the problem: Not appropriate.
✘ Punishing women who deliver at home: Harmful.
✘ Closing the health centre: Worsens access.'),
('GNS 125–223 · Pharmacology', 'A patient taking metronidazole wants to drink beer at a party. The nurse advises', '["Only spirits are a problem", "Avoid alcohol during the course and for 48 hours after", "It is fine to drink", "Double the dose before drinking"]'::jsonb, 1, '✔ Avoid alcohol during the course and for 48 hours after: A disulfiram-like reaction can occur.

Why the other options are wrong:
✘ It is fine to drink: Not safe.
✘ Only spirits are a problem: All alcohol.
✘ Double the dose before drinking: Not appropriate.'),
('GNS 125–223 · Pharmacology', 'A patient on a combined pill is started on rifampicin. The nurse advises', '["Using extra contraception (e.g. condoms) because rifampicin reduces the pill''s effect", "No change is needed", "Take two pills a day without advice", "Stop rifampicin"]'::jsonb, 0, '✔ Using extra contraception (e.g. condoms) because rifampicin reduces the pill''s effect: Discuss a non-hormonal or injectable method.

Why the other options are wrong:
✘ No change is needed: Pill may fail.
✘ Stop rifampicin: TB treatment must continue.
✘ Take two pills a day without advice: Not the advice.'),
('GNS 125–223 · Pharmacology', 'A patient on lithium has diarrhoea, vomiting and a coarse tremor. The nurse should', '["Withhold the next dose, check the lithium level and report", "Give the dose with food", "Ignore it", "Encourage salt restriction"]'::jsonb, 0, '✔ Withhold the next dose, check the lithium level and report: These suggest toxicity.

Why the other options are wrong:
✘ Give the dose with food: Worsens toxicity.
✘ Encourage salt restriction: Raises lithium.
✘ Ignore it: Dangerous.'),
('GNS 125–223 · Pharmacology', 'A patient on gentamicin complains of ringing in the ears. The nurse should', '["Ignore it", "Advise louder music", "Report it and check gentamicin levels", "Give the next dose early"]'::jsonb, 2, '✔ Report it and check gentamicin levels: Ototoxicity may become permanent.

Why the other options are wrong:
✘ Give the next dose early: Worsens.
✘ Ignore it: Risk of deafness.
✘ Advise louder music: Irrelevant.'),
('GNS 125–223 · Pharmacology', 'A patient receiving IV vancomycin develops flushing of the face and neck during the infusion. The nurse should', '["Stop or slow the infusion and report; \"red man syndrome\" is related to infusion rate", "Speed up the infusion", "Ignore it", "Give it IM instead"]'::jsonb, 0, '✔ Stop or slow the infusion and report; "red man syndrome" is related to infusion rate: Give over at least 60 minutes.

Why the other options are wrong:
✘ Speed up the infusion: Worsens.
✘ Ignore it: Must manage.
✘ Give it IM instead: Not appropriate.'),
('GNS 125–223 · Pharmacology', 'A patient on clozapine reports sore throat and fever. The nurse should', '["Ignore it", "Give paracetamol and continue", "Report urgently and arrange a full blood count", "Double the dose"]'::jsonb, 2, '✔ Report urgently and arrange a full blood count: Possible agranulocytosis.

Why the other options are wrong:
✘ Give paracetamol and continue: Risky.
✘ Double the dose: Dangerous.
✘ Ignore it: Dangerous.'),
('GNS 125–223 · Pharmacology', 'A patient on haloperidol develops a stiff neck and eyes rolling upwards. This is', '["A seizure", "Allergy to food", "An acute dystonic reaction treated with an anticholinergic such as procyclidine", "Normal effect"]'::jsonb, 2, '✔ An acute dystonic reaction treated with an anticholinergic such as procyclidine: It is frightening but treatable.

Why the other options are wrong:
✘ A seizure: Not typical.
✘ Normal effect: Needs treatment.
✘ Allergy to food: Not consistent.'),
('GNS 125–223 · Pharmacology', 'A patient on enalapril develops swelling of the lips and tongue. The nurse should', '["Ignore it", "Stop the drug, call for help and manage the airway, as this is angioedema", "Give the next dose", "Apply ice and continue"]'::jsonb, 1, '✔ Stop the drug, call for help and manage the airway, as this is angioedema: It can obstruct the airway.

Why the other options are wrong:
✘ Give the next dose: Dangerous.
✘ Ignore it: Dangerous.
✘ Apply ice and continue: Must stop and get help.'),
('GNS 125–223 · Pharmacology', 'A patient on a statin reports unexplained muscle pain and weakness. The nurse should', '["Double the dose", "Ignore it", "Tell him to exercise more", "Report it, as statins can rarely cause muscle damage (myopathy)"]'::jsonb, 3, '✔ Report it, as statins can rarely cause muscle damage (myopathy): Creatine kinase may be checked.

Why the other options are wrong:
✘ Tell him to exercise more: Not the response.
✘ Ignore it: May be serious.
✘ Double the dose: Not appropriate.'),
('GNS 125–223 · Pharmacology', 'A patient asks whether he can crush his modified-release tablet. The nurse explains', '["Yes, always", "Modified-release tablets should not be crushed, as this releases the whole dose at once", "Only with hot water", "Crush and inject it"]'::jsonb, 1, '✔ Modified-release tablets should not be crushed, as this releases the whole dose at once: Ask the pharmacist about alternatives.

Why the other options are wrong:
✘ Yes, always: Can cause overdose.
✘ Only with hot water: Still unsafe.
✘ Crush and inject it: Never.'),
('GNS 125–223 · Pharmacology', 'A patient on prednisolone for months asks to stop it suddenly. The nurse explains', '["Double it first then stop", "He can stop immediately", "It must be tapered gradually under medical advice to avoid adrenal crisis", "Stopping has no effect"]'::jsonb, 2, '✔ It must be tapered gradually under medical advice to avoid adrenal crisis: The adrenals need time to recover.

Why the other options are wrong:
✘ He can stop immediately: Dangerous.
✘ Double it first then stop: Not appropriate.
✘ Stopping has no effect: Not true.'),
('GNS 125–223 · Pharmacology', 'A patient on insulin skips lunch but takes his usual dose. He is at risk of', '["Hypoglycaemia", "Nothing", "Weight gain immediately", "Hyperglycaemia only"]'::jsonb, 0, '✔ Hypoglycaemia: Doses should match meals.

Why the other options are wrong:
✘ Hyperglycaemia only: Opposite.
✘ Weight gain immediately: Not the risk.
✘ Nothing: Risk exists.'),
('GNS 111–221 · Foundation of Nursing', 'Before inserting a nasogastric tube, the length to insert is estimated by measuring from the', '["Tip of the nose to the earlobe, then to the xiphisternum (NEX)", "Ear to the shoulder only", "Mouth to the umbilicus", "Chin to the knee"]'::jsonb, 0, '✔ Tip of the nose to the earlobe, then to the xiphisternum (NEX): This approximates the distance to the stomach.

Why the other options are wrong:
✘ Mouth to the umbilicus: Too long.
✘ Chin to the knee: Not the method.
✘ Ear to the shoulder only: Too short.'),
('GNS 111–221 · Foundation of Nursing', 'During NG tube insertion, the patient is asked to', '["Talk continuously", "Hold his breath for a minute", "Tilt the head far back", "Swallow (sips of water if allowed) as the tube passes the throat, with the head slightly flexed"]'::jsonb, 3, '✔ Swallow (sips of water if allowed) as the tube passes the throat, with the head slightly flexed: Swallowing guides the tube into the oesophagus.

Why the other options are wrong:
✘ Talk continuously: Not helpful.
✘ Tilt the head far back: Opens the airway, risking tracheal placement.
✘ Hold his breath for a minute: Not needed.'),
('GNS 111–221 · Foundation of Nursing', 'If a patient coughs violently and becomes cyanosed during NG insertion, the nurse should', '["Withdraw the tube immediately", "Push the tube further", "Inject water to check", "Continue quickly"]'::jsonb, 0, '✔ Withdraw the tube immediately: It may be in the airway.

Why the other options are wrong:
✘ Push the tube further: Dangerous.
✘ Inject water to check: Dangerous.
✘ Continue quickly: Dangerous.'),
('GNS 111–221 · Foundation of Nursing', 'When catheterising a female patient, the nurse cleans the labia', '["Not at all", "From front to back, using a new swab for each stroke", "In circles with one swab", "From back to front"]'::jsonb, 1, '✔ From front to back, using a new swab for each stroke: This avoids bringing bowel organisms to the urethra.

Why the other options are wrong:
✘ From back to front: Contaminates the urethra.
✘ In circles with one swab: Spreads organisms.
✘ Not at all: Cleaning is required.'),
('GNS 111–221 · Foundation of Nursing', 'During male catheterisation, the penis is held', '["Folded to the side", "Upright at about 90° to the body to straighten the urethra", "Pointing downwards throughout", "Without any support"]'::jsonb, 1, '✔ Upright at about 90° to the body to straighten the urethra: Then lowered as the catheter passes into the bladder.

Why the other options are wrong:
✘ Pointing downwards throughout: Makes insertion harder.
✘ Without any support: Not correct.
✘ Folded to the side: Not correct.'),
('GNS 111–221 · Foundation of Nursing', 'The catheter balloon is inflated only when', '["Urine is flowing, showing the catheter is in the bladder", "As soon as the tip enters the urethra", "Never", "Before insertion"]'::jsonb, 0, '✔ Urine is flowing, showing the catheter is in the bladder: Inflating in the urethra causes trauma.

Why the other options are wrong:
✘ As soon as the tip enters the urethra: Causes trauma.
✘ Before insertion: Cannot be inserted.
✘ Never: Needed to retain the catheter.'),
('GNS 111–221 · Foundation of Nursing', 'An intramuscular injection into the ventrogluteal site is given by locating the', '["Middle of the buttock", "Upper outer quadrant of the buttock only by guessing", "Back of the knee", "Greater trochanter, anterior superior iliac spine and iliac crest with the hand (V method)"]'::jsonb, 3, '✔ Greater trochanter, anterior superior iliac spine and iliac crest with the hand (V method): It avoids major nerves and vessels.

Why the other options are wrong:
✘ Upper outer quadrant of the buttock only by guessing: The dorsogluteal site risks sciatic injury.
✘ Middle of the buttock: Risk of sciatic nerve injury.
✘ Back of the knee: Not an IM site.'),
('GNS 111–221 · Foundation of Nursing', 'The maximum volume usually given into the deltoid muscle is about', '["1 ml", "20 ml", "10 ml", "5 ml"]'::jsonb, 0, '✔ 1 ml: It is a small muscle; larger volumes go in the ventrogluteal or vastus lateralis.

Why the other options are wrong:
✘ 10 ml: Too much.
✘ 5 ml: Too much for deltoid.
✘ 20 ml: Far too much.'),
('GNS 111–221 · Foundation of Nursing', 'A subcutaneous injection in a thin patient is best given at an angle of', '["5°", "180°", "10°", "45°"]'::jsonb, 3, '✔ 45°: In patients with more fat, 90° may be used with short needles.

Why the other options are wrong:
✘ 10°: Intradermal.
✘ 180°: Not an angle used.
✘ 5°: Not used.'),
('GNS 111–221 · Foundation of Nursing', 'Before an IM injection, aspiration is', '["Not routinely required for most sites with modern guidance, but local policy should be followed", "Always forbidden", "Required for intradermal injections", "Done after the injection"]'::jsonb, 0, '✔ Not routinely required for most sites with modern guidance, but local policy should be followed: It is still advised for some drugs and sites such as dorsogluteal.

Why the other options are wrong:
✘ Always forbidden: Not true.
✘ Required for intradermal injections: Not used.
✘ Done after the injection: Not correct.'),
('GNS 111–221 · Foundation of Nursing', 'After giving an injection, a needle should be', '["Recapped with two hands", "Left on the bed", "Reused for the next patient", "Discarded immediately into a sharps container without recapping"]'::jsonb, 3, '✔ Discarded immediately into a sharps container without recapping: Recapping causes injuries.

Why the other options are wrong:
✘ Recapped with two hands: Dangerous.
✘ Left on the bed: Dangerous.
✘ Reused for the next patient: Never.'),
('GNS 111–221 · Foundation of Nursing', 'An aseptic non-touch technique for a dressing means', '["Reusing dressings", "Washing hands is unnecessary", "Using bare hands on the wound", "Key parts and the wound are not touched by anything non-sterile"]'::jsonb, 3, '✔ Key parts and the wound are not touched by anything non-sterile: It prevents contamination.

Why the other options are wrong:
✘ Washing hands is unnecessary: Hand hygiene is essential.
✘ Using bare hands on the wound: Not aseptic.
✘ Reusing dressings: Not aseptic.'),
('GNS 111–221 · Foundation of Nursing', 'A wound swab for culture is taken', '["From the skin far from the wound", "After applying antiseptic", "After cleaning off surface debris with saline, by rotating the swab over the wound bed", "From dried pus on the dressing"]'::jsonb, 2, '✔ After cleaning off surface debris with saline, by rotating the swab over the wound bed: This collects organisms from the tissue rather than surface contaminants.

Why the other options are wrong:
✘ From dried pus on the dressing: Contaminated.
✘ From the skin far from the wound: Not representative.
✘ After applying antiseptic: Kills organisms.'),
('GNS 111–221 · Foundation of Nursing', 'A throat swab is taken by', '["Asking the patient to spit", "Swabbing the lips only", "Swabbing the teeth", "Depressing the tongue and swabbing the tonsils and posterior pharynx without touching the tongue or cheeks"]'::jsonb, 3, '✔ Depressing the tongue and swabbing the tonsils and posterior pharynx without touching the tongue or cheeks: Contact with the mouth contaminates it.

Why the other options are wrong:
✘ Swabbing the teeth: Not the site.
✘ Swabbing the lips only: Not the site.
✘ Asking the patient to spit: That is a saliva sample.'),
('GNS 111–221 · Foundation of Nursing', 'When taking a blood sample, the tourniquet should be released', '["Before removing the needle, and within about one minute of applying it", "After 10 minutes", "Never", "After removing the needle"]'::jsonb, 0, '✔ Before removing the needle, and within about one minute of applying it: Prolonged use alters results.

Why the other options are wrong:
✘ After removing the needle: Causes bleeding into tissues.
✘ Never: Must be released.
✘ After 10 minutes: Too long.'),
('GNS 111–221 · Foundation of Nursing', 'Blood glucose from a finger-prick is most accurate when the nurse', '["Uses the side of the fingertip, wipes away the first drop if per protocol, and lets blood form without squeezing hard", "Squeezes the finger hard", "Uses alcohol and pricks while wet", "Uses the pad centre every time"]'::jsonb, 0, '✔ Uses the side of the fingertip, wipes away the first drop if per protocol, and lets blood form without squeezing hard: Squeezing dilutes with tissue fluid.

Why the other options are wrong:
✘ Squeezes the finger hard: Gives false readings.
✘ Uses the pad centre every time: More painful.
✘ Uses alcohol and pricks while wet: Alcohol affects the reading.'),
('GNS 111–221 · Foundation of Nursing', 'The correct way to give eye ointment is to', '["Squeeze it onto the cornea", "Rub it in with a finger", "Apply it to the eyelashes", "Apply a thin line along the inside of the lower lid from inner to outer canthus"]'::jsonb, 3, '✔ Apply a thin line along the inside of the lower lid from inner to outer canthus: Avoid touching the eye.

Why the other options are wrong:
✘ Apply it to the eyelashes: Not effective.
✘ Squeeze it onto the cornea: Uncomfortable.
✘ Rub it in with a finger: Not hygienic.'),
('GNS 111–221 · Foundation of Nursing', 'Rectal suppositories are inserted', '["With the patient standing", "Into the vagina", "Only 1 mm inside", "With the patient on the left side, about 2–4 cm past the anal sphincter, alongside the rectal wall"]'::jsonb, 3, '✔ With the patient on the left side, about 2–4 cm past the anal sphincter, alongside the rectal wall: They must contact the mucosa, not sit in stool.

Why the other options are wrong:
✘ With the patient standing: Difficult.
✘ Only 1 mm inside: Will be expelled.
✘ Into the vagina: Different route.'),
('GNS 111–221 · Foundation of Nursing', 'A vaginal pessary is best inserted', '["Into the rectum", "In the morning before walking", "Orally", "At bedtime with the patient lying down"]'::jsonb, 3, '✔ At bedtime with the patient lying down: This helps retention.

Why the other options are wrong:
✘ In the morning before walking: More likely to fall out.
✘ Orally: Not the route.
✘ Into the rectum: Not the route.'),
('GNS 111–221 · Foundation of Nursing', 'When transferring a patient using a slide sheet, the nurse should', '["Drag the patient by the arms", "Have enough staff, explain to the patient, and use the sheet to slide rather than lift", "Skip explanation", "Lift the patient alone"]'::jsonb, 1, '✔ Have enough staff, explain to the patient, and use the sheet to slide rather than lift: Reduces injury to staff and patient.

Why the other options are wrong:
✘ Lift the patient alone: Unsafe.
✘ Drag the patient by the arms: Unsafe.
✘ Skip explanation: Patient cooperation helps.'),
('GNS 111–221 · Foundation of Nursing', 'Fluid balance charts should record', '["All intake (oral, IV, NG) and all output (urine, vomit, drains, stools if measurable)", "Only urine", "Only oral fluids", "Nothing at night"]'::jsonb, 0, '✔ All intake (oral, IV, NG) and all output (urine, vomit, drains, stools if measurable): Totals are balanced every 24 hours.

Why the other options are wrong:
✘ Only oral fluids: Incomplete.
✘ Only urine: Incomplete.
✘ Nothing at night: Must be continuous.'),
('GNS 111–221 · Foundation of Nursing', 'An apical pulse is counted by placing the stethoscope at the', '["Right second intercostal space only", "Fifth intercostal space in the left midclavicular line for a full minute", "Wrist", "Neck"]'::jsonb, 1, '✔ Fifth intercostal space in the left midclavicular line for a full minute: Used for infants and before digoxin.

Why the other options are wrong:
✘ Right second intercostal space only: That is the aortic area.
✘ Wrist: Radial pulse.
✘ Neck: Carotid pulse.'),
('GNS 111–221 · Foundation of Nursing', 'Postural (orthostatic) hypotension is checked by', '["Measuring temperature", "Measuring once sitting only", "Measuring the pulse only", "Measuring BP lying and then after standing for 1–3 minutes"]'::jsonb, 3, '✔ Measuring BP lying and then after standing for 1–3 minutes: A fall of 20 systolic or 10 diastolic is significant.

Why the other options are wrong:
✘ Measuring once sitting only: Not enough.
✘ Measuring the pulse only: Need BP.
✘ Measuring temperature: Not relevant.'),
('GNS 314 · Mental Health Nursing', 'A patient says, "I have nothing to live for and have saved up my tablets." The nurse''s best response is to', '["Change the subject to something cheerful", "Promise to keep it secret", "Ask directly about plans to end his life, remove the means, ensure close observation and report", "Leave him alone to rest"]'::jsonb, 2, '✔ Ask directly about plans to end his life, remove the means, ensure close observation and report: This is high risk.

Why the other options are wrong:
✘ Change the subject to something cheerful: Misses the risk.
✘ Promise to keep it secret: Safety comes first.
✘ Leave him alone to rest: Dangerous.'),
('GNS 314 · Mental Health Nursing', 'A patient with schizophrenia refuses food, saying it is poisoned. The nurse should', '["Force-feed him", "Tell him he is being silly", "Put medication in his food secretly", "Offer sealed or packaged food, eat in the same area, and avoid arguing about the belief"]'::jsonb, 3, '✔ Offer sealed or packaged food, eat in the same area, and avoid arguing about the belief: This builds trust and ensures nutrition.

Why the other options are wrong:
✘ Force-feed him: Traumatic.
✘ Tell him he is being silly: Damages trust.
✘ Put medication in his food secretly: Confirms suspicion and is unethical without due process.'),
('GNS 314 · Mental Health Nursing', 'A manic patient is talking loudly, interrupting others and has not slept for two nights. The nurse should', '["Provide a quiet, low-stimulus environment, set calm limits and offer high-energy snacks and rest periods", "Involve him in competitive games", "Leave him in a noisy dayroom", "Argue with him"]'::jsonb, 0, '✔ Provide a quiet, low-stimulus environment, set calm limits and offer high-energy snacks and rest periods: Medication as prescribed.

Why the other options are wrong:
✘ Involve him in competitive games: Overstimulates.
✘ Argue with him: Escalates.
✘ Leave him in a noisy dayroom: Overstimulates.'),
('GNS 314 · Mental Health Nursing', 'An anxious patient is hyperventilating with tingling fingers. The nurse should', '["Give oxygen at high flow as first action", "Shout at the patient to calm down", "Stay calm, reassure and coach slow breathing", "Leave the patient"]'::jsonb, 2, '✔ Stay calm, reassure and coach slow breathing: Hyperventilation lowers CO2 causing tingling.

Why the other options are wrong:
✘ Give oxygen at high flow as first action: Not the main need if saturation is normal.
✘ Leave the patient: Increases fear.
✘ Shout at the patient to calm down: Increases anxiety.'),
('GNS 314 · Mental Health Nursing', 'A patient withdrawing from alcohol on day 2 is sweating, shaking and seeing insects on the wall. The nurse should', '["Ignore it", "Restrain and leave in a dark room", "Give alcohol", "Report, give prescribed benzodiazepines and thiamine, and nurse in a calm well-lit room"]'::jsonb, 3, '✔ Report, give prescribed benzodiazepines and thiamine, and nurse in a calm well-lit room: Delirium tremens may be developing.

Why the other options are wrong:
✘ Give alcohol: Not treatment.
✘ Restrain and leave in a dark room: Worsens.
✘ Ignore it: Can be fatal.'),
('GNS 314 · Mental Health Nursing', 'A patient with dementia keeps trying to leave the ward to "go to work". The nurse should', '["Sedate immediately without assessment", "Insist loudly that he has no job", "Lock him in a room alone", "Use calm distraction and validation, ensure safety and supervision"]'::jsonb, 3, '✔ Use calm distraction and validation, ensure safety and supervision: Arguing increases distress.

Why the other options are wrong:
✘ Insist loudly that he has no job: Distressing.
✘ Lock him in a room alone: Not appropriate.
✘ Sedate immediately without assessment: Not first-line.'),
('GNS 314 · Mental Health Nursing', 'A patient with depression says, "Nobody cares about me." The best therapeutic response is', '["\"Why would you think that?\"", "\"You feel that nobody cares about you. Tell me more about that.\"", "\"Of course people care. Cheer up.\"", "\"Let''s talk about the weather.\""]'::jsonb, 1, '✔ "You feel that nobody cares about you. Tell me more about that.": Reflecting feelings invites discussion.

Why the other options are wrong:
✘ "Of course people care. Cheer up.": Dismisses feelings.
✘ "Why would you think that?": "Why" questions can feel judgemental.
✘ "Let''s talk about the weather.": Changes the subject.'),
('GNS 314 · Mental Health Nursing', 'A patient on an antipsychotic is restless, pacing and cannot sit still. This side effect is', '["Tardive dyskinesia", "Akathisia", "Acute dystonia", "Parkinsonism"]'::jsonb, 1, '✔ Akathisia: Report; dose change or medication may help.

Why the other options are wrong:
✘ Tardive dyskinesia: Involuntary mouth and tongue movements after long-term use.
✘ Acute dystonia: Muscle spasms.
✘ Parkinsonism: Tremor and rigidity.'),
('GNS 314 · Mental Health Nursing', 'A patient on long-term antipsychotics develops lip-smacking and tongue movements. This is', '["Akathisia", "Hypoglycaemia", "Tardive dyskinesia", "Normal chewing"]'::jsonb, 2, '✔ Tardive dyskinesia: It may be irreversible; regular monitoring is needed.

Why the other options are wrong:
✘ Akathisia: Restlessness.
✘ Normal chewing: Not normal.
✘ Hypoglycaemia: Not consistent.'),
('GNS 314 · Mental Health Nursing', 'A teenager has cut her wrists superficially and says she wanted relief from distress. The nurse should', '["Treat the wounds, assess suicide risk and emotional needs non-judgementally, and refer for support", "Call her attention-seeking", "Ignore it", "Scold her"]'::jsonb, 0, '✔ Treat the wounds, assess suicide risk and emotional needs non-judgementally, and refer for support: Self-harm signals distress.

Why the other options are wrong:
✘ Call her attention-seeking: Unhelpful and stigmatising.
✘ Ignore it: Risk of escalation.
✘ Scold her: Harmful.'),
('GNS 314 · Mental Health Nursing', 'A patient after a road accident has flashbacks and avoids cars months later. The nurse should', '["Tell him to forget it", "Force him to ride in cars daily", "Recognise possible PTSD and refer for trauma-focused therapy", "Ignore it"]'::jsonb, 2, '✔ Recognise possible PTSD and refer for trauma-focused therapy: Effective treatments exist.

Why the other options are wrong:
✘ Tell him to forget it: Unhelpful.
✘ Force him to ride in cars daily: Not therapeutic alone.
✘ Ignore it: Symptoms may persist.'),
('GNS 314 · Mental Health Nursing', 'A patient with OCD washes his hands until they bleed. Nursing care includes', '["Ignoring the damaged skin", "Protecting the skin, allowing some ritual time initially while gradually reducing it with therapy, and supporting CBT", "Forbidding all handwashing immediately", "Laughing at the behaviour"]'::jsonb, 1, '✔ Protecting the skin, allowing some ritual time initially while gradually reducing it with therapy, and supporting CBT: Stopping rituals abruptly raises anxiety.

Why the other options are wrong:
✘ Forbidding all handwashing immediately: Raises severe anxiety.
✘ Laughing at the behaviour: Harmful.
✘ Ignoring the damaged skin: Skin needs care.'),
('GNS 312/321 · Child Health', 'A 2-year-old with diarrhoea has sunken eyes, drinks eagerly and skin pinch goes back slowly. IMCI classifies this as', '["Dysentery", "No dehydration", "Severe dehydration", "Some dehydration, treated with Plan B ORS in the clinic"]'::jsonb, 3, '✔ Some dehydration, treated with Plan B ORS in the clinic: Reassess after 4 hours.

Why the other options are wrong:
✘ Severe dehydration: Needs lethargy or inability to drink, and very slow skin pinch.
✘ No dehydration: Signs are present.
✘ Dysentery: Needs blood in stool.'),
('GNS 312/321 · Child Health', 'A 9-month-old is lethargic, unable to drink and has a very slow skin pinch after diarrhoea. The nurse should', '["Give ORS at home and review in a week", "Start IV fluids (Plan C) urgently or refer immediately with ORS sips on the way", "Give antidiarrhoeal syrup", "Stop breastfeeding"]'::jsonb, 1, '✔ Start IV fluids (Plan C) urgently or refer immediately with ORS sips on the way: Severe dehydration.

Why the other options are wrong:
✘ Give ORS at home and review in a week: Too dangerous.
✘ Give antidiarrhoeal syrup: Not appropriate.
✘ Stop breastfeeding: Not appropriate.'),
('GNS 312/321 · Child Health', 'A 3-year-old has fever and a positive malaria RDT with no danger signs. The nurse should', '["Give antibiotics only", "Give nothing", "Give an oral ACT such as artemether-lumefantrine and advise on fluids and return signs", "Give IV artesunate"]'::jsonb, 2, '✔ Give an oral ACT such as artemether-lumefantrine and advise on fluids and return signs: Uncomplicated malaria.

Why the other options are wrong:
✘ Give IV artesunate: For severe malaria.
✘ Give antibiotics only: Not for malaria.
✘ Give nothing: Must treat.'),
('GNS 312/321 · Child Health', 'A child with severe malaria is being referred. Before referral, the nurse should give', '["A pre-referral dose of rectal artesunate or IM artesunate as per protocol", "Nothing", "Cough syrup", "Oral chloroquine"]'::jsonb, 0, '✔ A pre-referral dose of rectal artesunate or IM artesunate as per protocol: It reduces deaths during transfer.

Why the other options are wrong:
✘ Nothing: Pre-referral treatment saves lives.
✘ Cough syrup: Not useful.
✘ Oral chloroquine: Not recommended.'),
('GNS 312/321 · Child Health', 'A child with measles has a cough and fast breathing. The nurse should look for', '["Gout", "Pneumonia, the commonest serious complication", "Kidney stones", "Cataract"]'::jsonb, 1, '✔ Pneumonia, the commonest serious complication: Give antibiotics and vitamin A.

Why the other options are wrong:
✘ Kidney stones: Not related.
✘ Gout: Not related.
✘ Cataract: Not related.'),
('GNS 312/321 · Child Health', 'A child has a convulsion with fever of 39.5 °C. After the fit stops, the nurse should', '["Send home without assessment", "Put the child in cold water", "Give oral medication while drowsy", "Place the child in the recovery position, reduce fever, check glucose and look for the cause such as malaria or meningitis"]'::jsonb, 3, '✔ Place the child in the recovery position, reduce fever, check glucose and look for the cause such as malaria or meningitis: Investigate the cause.

Why the other options are wrong:
✘ Put the child in cold water: Causes shivering.
✘ Give oral medication while drowsy: Aspiration risk.
✘ Send home without assessment: Must assess.'),
('GNS 312/321 · Child Health', 'A child with sickle cell disease comes with sudden pallor and a rapidly enlarging spleen. The nurse suspects', '["Malaria only", "Constipation", "Splenic sequestration crisis needing urgent transfusion", "Normal pain crisis"]'::jsonb, 2, '✔ Splenic sequestration crisis needing urgent transfusion: It can cause shock and death.

Why the other options are wrong:
✘ Normal pain crisis: More dangerous.
✘ Malaria only: Must consider sequestration.
✘ Constipation: Not consistent.'),
('GNS 312/321 · Child Health', 'A 6-week-old baby has projectile vomiting after every feed and is hungry. The nurse suspects', '["Pyloric stenosis", "Teething", "Overfeeding only", "Normal posseting"]'::jsonb, 0, '✔ Pyloric stenosis: Refer for ultrasound and surgery.

Why the other options are wrong:
✘ Normal posseting: Not projectile.
✘ Overfeeding only: Must exclude stenosis.
✘ Teething: Not relevant.'),
('GNS 312/321 · Child Health', 'A child swallowed kerosene and is coughing. The nurse should', '["Give palm oil", "Induce vomiting", "Not induce vomiting, keep the child upright, and refer for observation of breathing", "Give milk to vomit"]'::jsonb, 2, '✔ Not induce vomiting, keep the child upright, and refer for observation of breathing: Aspiration pneumonitis is the danger.

Why the other options are wrong:
✘ Induce vomiting: Increases aspiration.
✘ Give palm oil: Not recommended.
✘ Give milk to vomit: Not recommended.'),
('GNS 312/321 · Child Health', 'A toddler has a barking cough and stridor at rest. The nurse should', '["Separate the child from parents", "Keep the child calm in a parent''s arms, give oxygen if needed and steroids as prescribed, and avoid examining the throat roughly", "Give cough syrup and send home", "Make the child lie flat and examine the throat with a spatula"]'::jsonb, 1, '✔ Keep the child calm in a parent''s arms, give oxygen if needed and steroids as prescribed, and avoid examining the throat roughly: Croup can worsen with distress.

Why the other options are wrong:
✘ Make the child lie flat and examine the throat with a spatula: May worsen.
✘ Give cough syrup and send home: Stridor at rest needs treatment.
✘ Separate the child from parents: Increases distress.'),
('GNS 312/321 · Child Health', 'A child''s MUAC is 11 cm with bilateral pitting oedema of the feet. The nurse classifies', '["Complicated severe acute malnutrition needing inpatient care", "Obesity", "Moderate malnutrition", "Normal nutrition"]'::jsonb, 0, '✔ Complicated severe acute malnutrition needing inpatient care: Oedema indicates kwashiorkor.

Why the other options are wrong:
✘ Normal nutrition: MUAC is low.
✘ Moderate malnutrition: Oedema makes it severe.
✘ Obesity: Not consistent.'),
('GNS 312/321 · Child Health', 'A child with a cough for 3 weeks, weight loss and night sweats should be assessed for', '["Teething", "Common cold", "Allergy only", "Tuberculosis"]'::jsonb, 3, '✔ Tuberculosis: Contact history and tests guide diagnosis.

Why the other options are wrong:
✘ Common cold: Not 3 weeks with weight loss.
✘ Teething: Not relevant.
✘ Allergy only: Must exclude TB.'),
('GST 310 · Management, Ethics & Professional Practice', 'A nurse sees a colleague taking hospital drugs home. The appropriate action is to', '["Take some too", "Ignore it to keep friendship", "Post it on social media", "Report it to the nurse manager according to policy"]'::jsonb, 3, '✔ Report it to the nurse manager according to policy: Patient safety and integrity come first.

Why the other options are wrong:
✘ Ignore it to keep friendship: Allows harm.
✘ Take some too: Theft.
✘ Post it on social media: Unprofessional.'),
('GST 310 · Management, Ethics & Professional Practice', 'A nurse suspects a colleague is working under the influence of alcohol. She should', '["Ensure patient safety and report to the person in charge immediately", "Do nothing", "Confront her loudly in front of patients", "Allow her to continue"]'::jsonb, 0, '✔ Ensure patient safety and report to the person in charge immediately: The colleague may also need support.

Why the other options are wrong:
✘ Allow her to continue: Unsafe.
✘ Confront her loudly in front of patients: Unprofessional.
✘ Do nothing: Unsafe.'),
('GST 310 · Management, Ethics & Professional Practice', 'A relative phones asking for a patient''s diagnosis. The nurse should', '["Give results but not the diagnosis", "Give full details", "Hang up rudely", "Not disclose information without the patient''s consent and confirm the caller''s identity"]'::jsonb, 3, '✔ Not disclose information without the patient''s consent and confirm the caller''s identity: Confidentiality applies.

Why the other options are wrong:
✘ Give full details: Breach.
✘ Give results but not the diagnosis: Still a breach.
✘ Hang up rudely: Unprofessional.'),
('GST 310 · Management, Ethics & Professional Practice', 'A patient asks the nurse not to tell anyone she is HIV-positive, including her husband. The nurse should', '["Tell her husband immediately without counselling", "Refuse to care for her", "Announce it on the ward", "Respect confidentiality, counsel her about disclosure and partner protection, and follow legal guidance"]'::jsonb, 3, '✔ Respect confidentiality, counsel her about disclosure and partner protection, and follow legal guidance: Disclosure decisions involve the team and law.

Why the other options are wrong:
✘ Tell her husband immediately without counselling: Breach.
✘ Announce it on the ward: Gross breach.
✘ Refuse to care for her: Discriminatory.'),
('GST 310 · Management, Ethics & Professional Practice', 'A doctor asks a nurse to sign a consent form as witness for a patient who has not been told about the operation. The nurse should', '["Ask the relative to sign instead", "Forge the patient''s signature", "Refuse to witness until the patient has been properly informed", "Sign anyway"]'::jsonb, 2, '✔ Refuse to witness until the patient has been properly informed: A witness confirms valid consent.

Why the other options are wrong:
✘ Sign anyway: Invalid consent.
✘ Forge the patient''s signature: Illegal.
✘ Ask the relative to sign instead: Not valid for a competent adult.'),
('GST 310 · Management, Ethics & Professional Practice', 'An unconscious accident victim needs emergency surgery and no relatives are present. Treatment proceeds under', '["Patient refusal", "The doctrine of necessity (implied consent in an emergency)", "Battery law", "Hospital fees policy"]'::jsonb, 1, '✔ The doctrine of necessity (implied consent in an emergency): Treatment in the patient''s best interest is lawful.

Why the other options are wrong:
✘ Battery law: Not applicable when acting in good faith in emergency.
✘ Patient refusal: Patient cannot refuse while unconscious.
✘ Hospital fees policy: Not relevant.'),
('GST 310 · Management, Ethics & Professional Practice', 'A competent adult refuses an amputation that may save his life. The nurse should', '["Force him to have surgery", "Discharge him without care", "Ensure he understands the consequences, document, inform the team, and respect his decision", "Sedate him and proceed"]'::jsonb, 2, '✔ Ensure he understands the consequences, document, inform the team, and respect his decision: Autonomy applies.

Why the other options are wrong:
✘ Force him to have surgery: Battery.
✘ Sedate him and proceed: Illegal.
✘ Discharge him without care: Care continues.'),
('GST 310 · Management, Ethics & Professional Practice', 'A nurse is asked to give a drug she has never given before and is unsure about. She should', '["Refuse all drugs that day", "Give it quickly to save time", "Look it up, ask the pharmacist or senior nurse, and only give it when she knows its use, dose and effects", "Ask the patient how to give it"]'::jsonb, 2, '✔ Look it up, ask the pharmacist or senior nurse, and only give it when she knows its use, dose and effects: Accountability requires knowledge.

Why the other options are wrong:
✘ Give it quickly to save time: Unsafe.
✘ Ask the patient how to give it: Not appropriate.
✘ Refuse all drugs that day: Not appropriate.'),
('GST 310 · Management, Ethics & Professional Practice', 'The ward is short-staffed and the nurse feels care is unsafe. She should', '["Skip all observations", "Escalate in writing and verbally to the manager, prioritise care and document", "Walk out of the ward", "Say nothing"]'::jsonb, 1, '✔ Escalate in writing and verbally to the manager, prioritise care and document: This is a professional duty.

Why the other options are wrong:
✘ Walk out of the ward: Abandonment.
✘ Say nothing: Unsafe.
✘ Skip all observations: Unsafe.'),
('GST 310 · Management, Ethics & Professional Practice', 'A patient gives the nurse an expensive gift. She should', '["Politely decline or follow the hospital''s gifts policy and declare it", "Accept and keep it secretly", "Ask for more", "Give extra care only to this patient"]'::jsonb, 0, '✔ Politely decline or follow the hospital''s gifts policy and declare it: Gifts may create obligations.

Why the other options are wrong:
✘ Accept and keep it secretly: Breach.
✘ Ask for more: Unethical.
✘ Give extra care only to this patient: Unfair.'),
('GST 310 · Management, Ethics & Professional Practice', 'A student nurse is asked to perform a procedure she has not been taught. She should', '["Pretend she is trained", "Leave the ward", "Explain she has not been trained and ask to be supervised or taught first", "Do it alone anyway"]'::jsonb, 2, '✔ Explain she has not been trained and ask to be supervised or taught first: Students practise under supervision.

Why the other options are wrong:
✘ Do it alone anyway: Unsafe.
✘ Pretend she is trained: Dishonest.
✘ Leave the ward: Not appropriate.'),
('GST 310 · Management, Ethics & Professional Practice', 'Two nurses disagree loudly at the nurses'' station. The manager should', '["Speak to them privately, listen to both, and work toward a solution", "Punish one without hearing her", "Ignore it", "Shout at both in front of patients"]'::jsonb, 0, '✔ Speak to them privately, listen to both, and work toward a solution: Conflict is resolved away from patients.

Why the other options are wrong:
✘ Shout at both in front of patients: Unprofessional.
✘ Ignore it: Conflict grows.
✘ Punish one without hearing her: Unfair.'),
('GST 310 · Management, Ethics & Professional Practice', 'An error led to a patient fall. In a just culture, the manager should', '["Support staff, investigate system causes and learn, while addressing reckless behaviour fairly", "Blame the nurse publicly", "Hide the incident", "Sack all staff on duty"]'::jsonb, 0, '✔ Support staff, investigate system causes and learn, while addressing reckless behaviour fairly: Blame discourages reporting.

Why the other options are wrong:
✘ Blame the nurse publicly: Discourages reporting.
✘ Hide the incident: Unethical.
✘ Sack all staff on duty: Unfair.'),
('GST 310 · Management, Ethics & Professional Practice', 'A new nurse joins the ward. Good orientation includes', '["Introduction to staff, policies, equipment, emergency procedures and a mentor", "Putting her in charge on day one", "Hiding policies", "Leaving her to learn alone"]'::jsonb, 0, '✔ Introduction to staff, policies, equipment, emergency procedures and a mentor: Supports safe practice.

Why the other options are wrong:
✘ Leaving her to learn alone: Unsafe.
✘ Putting her in charge on day one: Unsafe.
✘ Hiding policies: Unhelpful.'),
('GST 310 · Management, Ethics & Professional Practice', 'When delegating a task to a health assistant, the nurse must ensure', '["The task is within the assistant''s competence, instructions are clear and she supervises the outcome", "The assistant can refuse to report back", "No supervision is needed", "The task requires nursing judgement such as assessment"]'::jsonb, 0, '✔ The task is within the assistant''s competence, instructions are clear and she supervises the outcome: The nurse remains accountable.

Why the other options are wrong:
✘ The task requires nursing judgement such as assessment: Cannot be delegated.
✘ No supervision is needed: Supervision required.
✘ The assistant can refuse to report back: Reporting is needed.'),
('GNS 315 · Emergency & Disaster Nursing', 'At a bus crash, a man is screaming with a deformed leg, while another is silent and not breathing after airway opening. Using START triage the nurse', '["Leaves without triaging", "Spends 30 minutes on CPR at the scene for the non-breathing casualty", "Tags the silent non-breathing casualty black (after airway opening) and the screaming man after other priorities as appropriate", "Treats the loudest first always"]'::jsonb, 2, '✔ Tags the silent non-breathing casualty black (after airway opening) and the screaming man after other priorities as appropriate: Resources go to those who can be saved.

Why the other options are wrong:
✘ Spends 30 minutes on CPR at the scene for the non-breathing casualty: Not in mass casualty triage.
✘ Treats the loudest first always: Loudness is not urgency.
✘ Leaves without triaging: Not appropriate.'),
('GNS 315 · Emergency & Disaster Nursing', 'A patient arrives with a stab wound to the chest, falling BP and distended neck veins. The nurse suspects', '["Cardiac tamponade or tension pneumothorax, needing immediate medical intervention", "Anxiety", "Asthma", "Simple bruise"]'::jsonb, 0, '✔ Cardiac tamponade or tension pneumothorax, needing immediate medical intervention: Both are life-threatening.

Why the other options are wrong:
✘ Simple bruise: Too serious.
✘ Anxiety: Not consistent.
✘ Asthma: Not consistent.'),
('GNS 315 · Emergency & Disaster Nursing', 'A burns patient has a hoarse voice and soot around the nose. The nurse should', '["Give high-flow oxygen and alert the anaesthetist early for airway assessment", "Apply ice to the neck", "Give oral fluids freely", "Wait until he cannot speak"]'::jsonb, 0, '✔ Give high-flow oxygen and alert the anaesthetist early for airway assessment: Airway swelling can be rapid.

Why the other options are wrong:
✘ Wait until he cannot speak: Too late.
✘ Give oral fluids freely: Not the priority.
✘ Apply ice to the neck: Not appropriate.'),
('GNS 315 · Emergency & Disaster Nursing', 'A patient with a suspected overdose of an unknown drug is drowsy. The nurse''s first priority is', '["Leave to sleep it off", "Induce vomiting", "Airway, breathing and circulation, then glucose check and history", "Give coffee"]'::jsonb, 2, '✔ Airway, breathing and circulation, then glucose check and history: Identify the substance later.

Why the other options are wrong:
✘ Induce vomiting: Not recommended routinely.
✘ Give coffee: Not treatment.
✘ Leave to sleep it off: Unsafe.'),
('GNS 315 · Emergency & Disaster Nursing', 'A man collapses in the clinic waiting area. He is unresponsive and not breathing normally. The nurse should', '["Check his blood pressure first", "Shout for help, ask for the AED and start chest compressions", "Wait for a doctor", "Give water"]'::jsonb, 1, '✔ Shout for help, ask for the AED and start chest compressions: Early CPR and defibrillation save lives.

Why the other options are wrong:
✘ Check his blood pressure first: Delays CPR.
✘ Give water: Unsafe.
✘ Wait for a doctor: Delay.'),
('GNS 315 · Emergency & Disaster Nursing', 'A child is pulled from a pool and is breathing but drowsy. The nurse should', '["Place in recovery position, give oxygen, keep warm and arrange hospital assessment", "Send home immediately", "Ignore the drowsiness", "Give food"]'::jsonb, 0, '✔ Place in recovery position, give oxygen, keep warm and arrange hospital assessment: Secondary drowning complications can develop.

Why the other options are wrong:
✘ Send home immediately: Unsafe.
✘ Give food: Aspiration risk.
✘ Ignore the drowsiness: Unsafe.'),
('GNS 315 · Emergency & Disaster Nursing', 'A farmer sprayed with insecticide has excessive sweating, drooling and small pupils. The nurse should first', '["Remove contaminated clothing, wash the skin while wearing protection, support breathing and prepare atropine", "Wait for symptoms to pass", "Handle him without gloves", "Give milk"]'::jsonb, 0, '✔ Remove contaminated clothing, wash the skin while wearing protection, support breathing and prepare atropine: Organophosphate poisoning.

Why the other options are wrong:
✘ Give milk: Not treatment.
✘ Wait for symptoms to pass: Dangerous.
✘ Handle him without gloves: Staff exposure risk.'),
('GNS 315 · Emergency & Disaster Nursing', 'During a flood disaster, a priority public health measure is', '["Encouraging people to drink flood water", "Providing safe water and sanitation to prevent cholera and other outbreaks", "Vaccinating against yellow fever only", "Building new hospitals immediately"]'::jsonb, 1, '✔ Providing safe water and sanitation to prevent cholera and other outbreaks: Also shelter and food.

Why the other options are wrong:
✘ Building new hospitals immediately: Not the first priority.
✘ Vaccinating against yellow fever only: Not the first priority.
✘ Encouraging people to drink flood water: Dangerous.'),
('GNS 110–220 · Anatomy & Physiology', 'A patient with damage to the left hemisphere''s motor cortex will have weakness on the', '["Left side", "Face only on the left", "Both sides equally", "Right side of the body"]'::jsonb, 3, '✔ Right side of the body: Motor fibres cross in the medulla (pyramidal decussation).

Why the other options are wrong:
✘ Left side: Opposite.
✘ Both sides equally: Not typical.
✘ Face only on the left: Not typical.'),
('GNS 110–220 · Anatomy & Physiology', 'Injury to the radial nerve at the arm causes', '["Wrist drop", "Claw hand", "Facial droop", "Foot drop"]'::jsonb, 0, '✔ Wrist drop: The radial nerve supplies the wrist extensors.

Why the other options are wrong:
✘ Foot drop: Common peroneal nerve.
✘ Claw hand: Ulnar nerve.
✘ Facial droop: Facial nerve.'),
('GNS 110–220 · Anatomy & Physiology', 'Injury to the ulnar nerve may cause', '["Ptosis", "Wrist drop", "Loss of smell", "Claw hand and loss of sensation in the little finger"]'::jsonb, 3, '✔ Claw hand and loss of sensation in the little finger: It supplies small hand muscles.

Why the other options are wrong:
✘ Wrist drop: Radial nerve.
✘ Loss of smell: Olfactory nerve.
✘ Ptosis: Oculomotor or sympathetic nerves.'),
('GNS 110–220 · Anatomy & Physiology', 'Carpal tunnel syndrome is compression of the', '["Sciatic nerve", "Facial nerve", "Median nerve at the wrist", "Ulnar nerve"]'::jsonb, 2, '✔ Median nerve at the wrist: It causes tingling in the thumb, index and middle fingers.

Why the other options are wrong:
✘ Ulnar nerve: Affects little finger side.
✘ Sciatic nerve: In the leg.
✘ Facial nerve: In the face.'),
('GNS 110–220 · Anatomy & Physiology', 'The sciatic nerve can be injured by an IM injection given into the', '["Deltoid muscle", "Lower inner quadrant of the buttock", "Vastus lateralis", "Abdomen"]'::jsonb, 1, '✔ Lower inner quadrant of the buttock: That is why the ventrogluteal site is preferred.

Why the other options are wrong:
✘ Deltoid muscle: Not near the sciatic.
✘ Vastus lateralis: Away from sciatic.
✘ Abdomen: Not near the sciatic.'),
('GNS 110–220 · Anatomy & Physiology', 'The brachial artery is used for', '["Taking cerebrospinal fluid", "Inserting a urinary catheter", "Measuring blood pressure with a cuff at the elbow", "Counting the apical pulse"]'::jsonb, 2, '✔ Measuring blood pressure with a cuff at the elbow: It lies in the antecubital fossa.

Why the other options are wrong:
✘ Counting the apical pulse: Not the brachial.
✘ Taking cerebrospinal fluid: Not relevant.
✘ Inserting a urinary catheter: Not relevant.'),
('GNS 110–220 · Anatomy & Physiology', 'The femoral pulse is felt', '["In the groin, midway between the anterior superior iliac spine and the pubic symphysis", "At the wrist", "On top of the foot", "Behind the knee"]'::jsonb, 0, '✔ In the groin, midway between the anterior superior iliac spine and the pubic symphysis: Used in emergencies.

Why the other options are wrong:
✘ Behind the knee: Popliteal.
✘ On top of the foot: Dorsalis pedis.
✘ At the wrist: Radial.'),
('GNS 110–220 · Anatomy & Physiology', 'The jugular venous pressure reflects', '["Bladder pressure", "Pressure in the right atrium", "Brain pressure", "Pressure in the left ventricle only"]'::jsonb, 1, '✔ Pressure in the right atrium: Raised JVP suggests fluid overload or right heart failure.

Why the other options are wrong:
✘ Pressure in the left ventricle only: Not directly.
✘ Brain pressure: Not relevant.
✘ Bladder pressure: Not relevant.'),
('GNS 110–220 · Anatomy & Physiology', 'Hypoxia stimulates the kidneys to release erythropoietin, so people living at high altitude have', '["Higher red cell counts", "Fewer platelets only", "Lower red cell counts", "No change"]'::jsonb, 0, '✔ Higher red cell counts: It increases oxygen-carrying capacity.

Why the other options are wrong:
✘ Lower red cell counts: Opposite.
✘ No change: There is a change.
✘ Fewer platelets only: Not the main change.'),
('GNS 110–220 · Anatomy & Physiology', 'Patients who have had a total gastrectomy need lifelong', '["Vitamin B12 injections", "Vitamin C injections", "Iron injections only", "Insulin"]'::jsonb, 0, '✔ Vitamin B12 injections: They lose intrinsic factor.

Why the other options are wrong:
✘ Insulin: Not necessarily.
✘ Iron injections only: Iron may be needed but B12 is essential.
✘ Vitamin C injections: Not needed.'),
('GNS 110–220 · Anatomy & Physiology', 'Removal of the terminal ileum can cause', '["Hypercalcaemia", "Improved fat absorption", "Vitamin B12 and bile salt malabsorption", "Iron overload"]'::jsonb, 2, '✔ Vitamin B12 and bile salt malabsorption: These are absorbed there.

Why the other options are wrong:
✘ Iron overload: Not related.
✘ Hypercalcaemia: Not related.
✘ Improved fat absorption: Opposite.'),
('GNS 110–220 · Anatomy & Physiology', 'Damage to the thyroid during surgery may remove the parathyroid glands, causing', '["Hyperglycaemia", "Hypocalcaemia", "Anaemia", "Hypernatraemia"]'::jsonb, 1, '✔ Hypocalcaemia: The parathyroids control calcium.

Why the other options are wrong:
✘ Hyperglycaemia: Not related.
✘ Hypernatraemia: Not related.
✘ Anaemia: Not related.'),
('GNS 110–220 · Anatomy & Physiology', 'A patient with a high spinal cord injury above C4 may need ventilation because', '["The heart stops", "The phrenic nerve (C3–C5) supplies the diaphragm", "The lungs are damaged directly", "The kidneys fail"]'::jsonb, 1, '✔ The phrenic nerve (C3–C5) supplies the diaphragm: Injury above this level stops diaphragm action.

Why the other options are wrong:
✘ The lungs are damaged directly: Not the reason.
✘ The heart stops: Not the reason.
✘ The kidneys fail: Not the reason.'),
('GNS 124 · Microbiology & Infection Control', 'A patient with MRSA in a ward should be managed with', '["Discharge without care", "No precautions", "Contact precautions, ideally a single room, dedicated equipment and strict hand hygiene", "Airborne precautions only"]'::jsonb, 2, '✔ Contact precautions, ideally a single room, dedicated equipment and strict hand hygiene: Decolonisation may be used.

Why the other options are wrong:
✘ No precautions: Spreads to others.
✘ Airborne precautions only: Not airborne.
✘ Discharge without care: Care continues.'),
('GNS 124 · Microbiology & Infection Control', 'After a needlestick injury from a patient with unknown status, the nurse should', '["Wait a month to report", "Let it bleed, wash with soap and water, report immediately, and have risk assessment for PEP and hepatitis B", "Ignore it", "Squeeze and suck the wound"]'::jsonb, 1, '✔ Let it bleed, wash with soap and water, report immediately, and have risk assessment for PEP and hepatitis B: Follow the exposure protocol.

Why the other options are wrong:
✘ Ignore it: Risky.
✘ Wait a month to report: PEP must start early.
✘ Squeeze and suck the wound: Not recommended.'),
('GNS 124 · Microbiology & Infection Control', 'A urine sample left on the ward for 6 hours before reaching the lab may show', '["Falsely high bacterial counts", "Accurate results", "Blood only", "No bacteria at all"]'::jsonb, 0, '✔ Falsely high bacterial counts: Bacteria multiply at room temperature.

Why the other options are wrong:
✘ Accurate results: Not reliable.
✘ No bacteria at all: Not the effect.
✘ Blood only: Not the effect.'),
('GNS 124 · Microbiology & Infection Control', 'Blood culture bottles are inoculated', '["With blood from the patient''s dressing", "Without cleaning", "After antibiotics as routine", "After cleaning the bottle tops and the skin, with the correct blood volume"]'::jsonb, 3, '✔ After cleaning the bottle tops and the skin, with the correct blood volume: Contamination gives false positives.

Why the other options are wrong:
✘ With blood from the patient''s dressing: Not appropriate.
✘ Without cleaning: Contamination.
✘ After antibiotics as routine: Ideally before.'),
('GNS 124 · Microbiology & Infection Control', 'A patient with diarrhoea after antibiotics has a positive C. difficile test. The nurse should', '["Isolate with contact precautions, use soap and water for hand hygiene, and clean with chlorine-based products", "Allow sharing of toilets", "Give antidiarrhoeal drugs routinely", "Use alcohol rub only"]'::jsonb, 0, '✔ Isolate with contact precautions, use soap and water for hand hygiene, and clean with chlorine-based products: Spores resist alcohol.

Why the other options are wrong:
✘ Use alcohol rub only: Ineffective against spores.
✘ Allow sharing of toilets: Spreads infection.
✘ Give antidiarrhoeal drugs routinely: Not recommended.'),
('GNS 124 · Microbiology & Infection Control', 'Linen soiled with blood from an infectious patient should be', '["Washed in the patient''s sink", "Placed in a labelled leak-proof (alginate or designated) bag at the bedside", "Put with clean linen", "Shaken out on the floor"]'::jsonb, 1, '✔ Placed in a labelled leak-proof (alginate or designated) bag at the bedside: Not shaken or sorted on the ward.

Why the other options are wrong:
✘ Shaken out on the floor: Spreads organisms.
✘ Washed in the patient''s sink: Not appropriate.
✘ Put with clean linen: Contamination.'),
('GNS 124 · Microbiology & Infection Control', 'A health worker with a cold sore (herpes labialis) should', '["Pick at the sore", "Kiss patients'' hands", "Avoid caring for newborns, burns and immunocompromised patients until healed, and practise hand hygiene", "Continue caring for all patients without precautions"]'::jsonb, 2, '✔ Avoid caring for newborns, burns and immunocompromised patients until healed, and practise hand hygiene: Herpes can be dangerous for them.

Why the other options are wrong:
✘ Kiss patients'' hands: Spreads infection.
✘ Continue caring for all patients without precautions: Risk to vulnerable patients.
✘ Pick at the sore: Spreads virus.'),
('GNS 112/227 · Nutrition & Dietetics', 'A patient after major burns needs a diet that is', '["Low in calories", "Low in protein", "Clear fluids only for weeks", "High in energy, protein, vitamins and minerals"]'::jsonb, 3, '✔ High in energy, protein, vitamins and minerals: Metabolic demand is greatly increased.

Why the other options are wrong:
✘ Low in protein: Delays healing.
✘ Clear fluids only for weeks: Not enough nutrition.
✘ Low in calories: Not enough energy.'),
('GNS 112/227 · Nutrition & Dietetics', 'A patient with chronic kidney disease on dialysis usually needs', '["Unlimited fluid", "Adequate protein (dialysis removes some), with potassium, phosphate, salt and fluid control", "Unlimited potassium", "No protein at all"]'::jsonb, 1, '✔ Adequate protein (dialysis removes some), with potassium, phosphate, salt and fluid control: Diet changes once dialysis starts.

Why the other options are wrong:
✘ No protein at all: Leads to malnutrition.
✘ Unlimited potassium: Dangerous.
✘ Unlimited fluid: Dangerous.'),
('GNS 112/227 · Nutrition & Dietetics', 'A diabetic patient asks if he can eat fruit. The nurse advises', '["Only dried fruit in large amounts", "No fruit ever", "Unlimited fruit juice", "Whole fruit in sensible portions as part of a balanced diet, spread through the day"]'::jsonb, 3, '✔ Whole fruit in sensible portions as part of a balanced diet, spread through the day: Fruit juice raises glucose faster.

Why the other options are wrong:
✘ No fruit ever: Not necessary.
✘ Unlimited fruit juice: Raises glucose sharply.
✘ Only dried fruit in large amounts: High sugar.'),
('GNS 112/227 · Nutrition & Dietetics', 'An elderly patient who is losing weight and eating little should be', '["Ignored, as old people eat less", "Given only water", "Put on a weight-loss diet", "Screened for malnutrition (e.g. MUST) and given food support, snacks and supplements as needed"]'::jsonb, 3, '✔ Screened for malnutrition (e.g. MUST) and given food support, snacks and supplements as needed: Malnutrition delays recovery.

Why the other options are wrong:
✘ Ignored, as old people eat less: Must be addressed.
✘ Given only water: Not enough.
✘ Put on a weight-loss diet: Harmful.'),
('GNS 112/227 · Nutrition & Dietetics', 'A patient who has been starved for 10 days is started on full feeds and develops confusion and arrhythmia. The nurse suspects', '["Normal response", "Hypercalcaemia", "Refeeding syndrome with low phosphate, potassium and magnesium", "Overhydration only"]'::jsonb, 2, '✔ Refeeding syndrome with low phosphate, potassium and magnesium: Feeds should be started slowly with electrolyte monitoring.

Why the other options are wrong:
✘ Overhydration only: Not the main cause.
✘ Hypercalcaemia: Not typical.
✘ Normal response: Not normal.'),
('GNS 112/227 · Nutrition & Dietetics', 'A woman planning pregnancy asks about folic acid. The nurse advises taking it', '["Only after the baby is born", "Only in the third trimester", "From at least 1–3 months before conception until 12 weeks of pregnancy", "Never"]'::jsonb, 2, '✔ From at least 1–3 months before conception until 12 weeks of pregnancy: It reduces neural tube defects.

Why the other options are wrong:
✘ Only after the baby is born: Too late.
✘ Only in the third trimester: Too late.
✘ Never: Recommended.'),
('GNS 122–320 · Medical-Surgical Nursing', 'On the morning of surgery, the nurse finds the patient has eaten breakfast. She should', '["Send him to theatre without telling anyone", "Give a laxative", "Induce vomiting", "Inform the surgeon and anaesthetist, as surgery may need to be delayed"]'::jsonb, 3, '✔ Inform the surgeon and anaesthetist, as surgery may need to be delayed: Aspiration risk under anaesthesia.

Why the other options are wrong:
✘ Send him to theatre without telling anyone: Unsafe.
✘ Induce vomiting: Not appropriate.
✘ Give a laxative: Not relevant.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A patient due for surgery tells the nurse he is not sure what operation he is having, though he signed the form. The nurse should', '["Explain the surgery herself in detail and proceed", "Ignore it", "Inform the surgeon so the patient can be properly informed before surgery", "Reassure him and send him to theatre"]'::jsonb, 2, '✔ Inform the surgeon so the patient can be properly informed before surgery: Consent must be informed.

Why the other options are wrong:
✘ Reassure him and send him to theatre: Consent may be invalid.
✘ Explain the surgery herself in detail and proceed: The surgeon is responsible for consent discussion.
✘ Ignore it: Unsafe.'),
('GNS 122–320 · Medical-Surgical Nursing', 'In recovery, a patient''s oxygen saturation is 86% with snoring respirations. The nurse should first', '["Sit him up in a chair", "Perform a jaw thrust or chin lift and give oxygen", "Give more opioid", "Wait for him to wake"]'::jsonb, 1, '✔ Perform a jaw thrust or chin lift and give oxygen: The airway is partially obstructed.

Why the other options are wrong:
✘ Sit him up in a chair: Unsafe while drowsy.
✘ Give more opioid: Worsens breathing.
✘ Wait for him to wake: Dangerous.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A post-operative patient has not passed urine for 10 hours, and the bladder is palpable. After simple measures fail, the nurse should', '["Give a laxative", "Restrict fluids further", "Inform the doctor and catheterise as prescribed", "Wait another day"]'::jsonb, 2, '✔ Inform the doctor and catheterise as prescribed: Retention needs relief.

Why the other options are wrong:
✘ Restrict fluids further: Not helpful.
✘ Wait another day: Bladder damage risk.
✘ Give a laxative: Not relevant.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A patient on day 6 after surgery has a red, hot, swollen wound with pus. The nurse should', '["Apply a tighter dressing", "Close the wound with tape", "Ignore it", "Take a wound swab, report, and expect antibiotics and possible drainage"]'::jsonb, 3, '✔ Take a wound swab, report, and expect antibiotics and possible drainage: Surgical site infection.

Why the other options are wrong:
✘ Apply a tighter dressing: Not treatment.
✘ Ignore it: Worsens.
✘ Close the wound with tape: Not appropriate.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A patient after abdominal surgery says "something gave way" after coughing, and there is pink fluid on the dressing. The nurse suspects', '["Constipation", "Urinary leak", "Normal healing", "Impending wound dehiscence"]'::jsonb, 3, '✔ Impending wound dehiscence: Lay flat with knees flexed and report urgently.

Why the other options are wrong:
✘ Normal healing: Not normal.
✘ Urinary leak: Not consistent.
✘ Constipation: Not consistent.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A patient with a cataract operation yesterday has severe eye pain and nausea. The nurse should', '["Give antiemetic and wait", "Remove the eye shield and rub the eye", "Ignore it", "Report urgently, as raised pressure or infection is possible"]'::jsonb, 3, '✔ Report urgently, as raised pressure or infection is possible: Severe pain is not expected.

Why the other options are wrong:
✘ Give antiemetic and wait: Delay can cost sight.
✘ Remove the eye shield and rub the eye: Harmful.
✘ Ignore it: Dangerous.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A child after tonsillectomy is vomiting fresh blood. The nurse should', '["Position the child on the side, call for urgent help and monitor pulse and BP", "Give a hot drink", "Ignore it as old blood", "Lay the child flat on the back"]'::jsonb, 0, '✔ Position the child on the side, call for urgent help and monitor pulse and BP: Post-tonsillectomy bleeding can be severe.

Why the other options are wrong:
✘ Give a hot drink: Worsens bleeding.
✘ Lay the child flat on the back: Aspiration.
✘ Ignore it as old blood: Fresh blood is serious.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A patient with severe eczema on the hands is a nurse. She should', '["Use strong soap more often", "Get treatment, use emollients, and avoid work tasks that worsen it until advised by occupational health", "Ignore it", "Stop washing hands"]'::jsonb, 1, '✔ Get treatment, use emollients, and avoid work tasks that worsen it until advised by occupational health: Broken skin increases infection risk.

Why the other options are wrong:
✘ Use strong soap more often: Worsens.
✘ Ignore it: Risk to herself and patients.
✘ Stop washing hands: Not appropriate.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A patient with burns to 30% of the body has urine output of 15 ml/hour (70 kg adult). The nurse should', '["Reduce fluids", "Ignore it", "Give a diuretic without orders", "Report and expect the fluid rate to be increased"]'::jsonb, 3, '✔ Report and expect the fluid rate to be increased: Target is at least 0.5 ml/kg/hour (35 ml).

Why the other options are wrong:
✘ Reduce fluids: Worsens.
✘ Ignore it: Kidney injury risk.
✘ Give a diuretic without orders: Not appropriate.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A patient with cellulitis of the leg has the red area spreading beyond the marked border. The nurse should', '["Massage the leg", "Ignore it", "Apply ice for hours", "Report, as the antibiotics may need changing, and check for sepsis"]'::jsonb, 3, '✔ Report, as the antibiotics may need changing, and check for sepsis: Spreading infection is serious.

Why the other options are wrong:
✘ Massage the leg: Spreads infection.
✘ Apply ice for hours: Not treatment.
✘ Ignore it: Risky.'),
('GNS 111–221 · Foundation of Nursing', 'Mrs Eze says, "I''m worried about my operation." A suitable nursing diagnosis is', '["Appendicitis", "Anxiety related to the upcoming surgery as evidenced by her statement", "Doctor to explain", "Needs surgery"]'::jsonb, 1, '✔ Anxiety related to the upcoming surgery as evidenced by her statement: It follows the PES format.

Why the other options are wrong:
✘ Appendicitis: Medical diagnosis.
✘ Needs surgery: Not a nursing diagnosis.
✘ Doctor to explain: Not a diagnosis.'),
('GNS 111–221 · Foundation of Nursing', 'A care plan intervention for impaired physical mobility is', '["Fracture of femur", "Impaired mobility", "Patient will walk", "Turn the patient every 2 hours and assist with range-of-motion exercises"]'::jsonb, 3, '✔ Turn the patient every 2 hours and assist with range-of-motion exercises: It is specific and achievable.

Why the other options are wrong:
✘ Patient will walk: That is a goal.
✘ Impaired mobility: That is the diagnosis.
✘ Fracture of femur: Medical diagnosis.'),
('GNS 111–221 · Foundation of Nursing', 'When evaluating care, the nurse finds the goal "patient will be pain-free" was not met. She should', '["Blame the patient", "Reassess the patient and revise the plan", "Delete the goal", "Stop all care"]'::jsonb, 1, '✔ Reassess the patient and revise the plan: Evaluation feeds back into assessment.

Why the other options are wrong:
✘ Delete the goal: Not appropriate.
✘ Blame the patient: Not appropriate.
✘ Stop all care: Not appropriate.'),
('GNS 111–221 · Foundation of Nursing', 'Prioritising nursing diagnoses, which comes first?', '["Risk for constipation", "Knowledge deficit about diet", "Ineffective airway clearance", "Disturbed body image"]'::jsonb, 2, '✔ Ineffective airway clearance: Airway problems come before others.

Why the other options are wrong:
✘ Knowledge deficit about diet: Lower priority.
✘ Risk for constipation: Lower priority.
✘ Disturbed body image: Lower priority.'),
('GNS 111–221 · Foundation of Nursing', 'A nurse collects data from a patient''s old records. This is', '["A primary source", "Evaluation", "A nursing diagnosis", "A secondary source of data"]'::jsonb, 3, '✔ A secondary source of data: The patient is the primary source.

Why the other options are wrong:
✘ A primary source: The patient is primary.
✘ A nursing diagnosis: Not a diagnosis.
✘ Evaluation: Not evaluation.'),
('GNS 111–221 · Foundation of Nursing', 'A nurse sees the patient grimacing and guarding his abdomen. This is', '["A medical diagnosis", "A goal", "Objective data", "Subjective data"]'::jsonb, 2, '✔ Objective data: It is observed by the nurse.

Why the other options are wrong:
✘ Subjective data: That is what the patient says.
✘ A medical diagnosis: Not a diagnosis.
✘ A goal: Not a goal.'),
('GNS 111–221 · Foundation of Nursing', 'A "risk" nursing diagnosis, such as risk for infection, has', '["No related factors", "Signs of active infection", "Risk factors but no current signs and symptoms", "A medical cause only"]'::jsonb, 2, '✔ Risk factors but no current signs and symptoms: It guides prevention.

Why the other options are wrong:
✘ Signs of active infection: That is an actual diagnosis.
✘ No related factors: Risk factors are listed.
✘ A medical cause only: Not the format.'),
('GNS 111–221 · Foundation of Nursing', 'A patient is discharged and the nurse calls him at home to check progress. This is part of', '["Triage", "Admission", "Follow-up and evaluation of care", "Diagnosis"]'::jsonb, 2, '✔ Follow-up and evaluation of care: It supports continuity.

Why the other options are wrong:
✘ Admission: Not admission.
✘ Diagnosis: Not diagnosis.
✘ Triage: Not triage.'),
('GNS 123–313 · Primary Health Care & Community Health', 'A town of 50,000 people had 2,000 live births in a year. The crude birth rate is', '["25 per 1000", "40 per 1000 population", "400 per 1000", "4 per 1000"]'::jsonb, 1, '✔ 40 per 1000 population: 2000 ÷ 50,000 × 1000 = 40.

Why the other options are wrong:
✘ 4 per 1000: Calculation error.
✘ 400 per 1000: Calculation error.
✘ 25 per 1000: Not the answer.'),
('GNS 123–313 · Primary Health Care & Community Health', 'In a year there were 2,000 live births and 120 infant deaths. The infant mortality rate is', '["60 per 1000 live births", "600 per 1000", "6 per 1000", "12 per 1000"]'::jsonb, 0, '✔ 60 per 1000 live births: 120 ÷ 2000 × 1000 = 60.

Why the other options are wrong:
✘ 6 per 1000: Calculation error.
✘ 600 per 1000: Calculation error.
✘ 12 per 1000: Not the answer.'),
('GNS 123–313 · Primary Health Care & Community Health', 'In a district with 20,000 live births, 60 women died from pregnancy-related causes. The maternal mortality ratio is', '["3 per 100,000", "3000 per 100,000", "30 per 1000", "300 per 100,000 live births"]'::jsonb, 3, '✔ 300 per 100,000 live births: 60 ÷ 20,000 × 100,000 = 300.

Why the other options are wrong:
✘ 3 per 100,000: Calculation error.
✘ 30 per 1000: Wrong denominator.
✘ 3000 per 100,000: Calculation error.'),
('GNS 123–313 · Primary Health Care & Community Health', 'Of 200 people with cholera, 10 died. The case fatality rate is', '["5%", "50%", "0.5%", "20%"]'::jsonb, 0, '✔ 5%: 10 ÷ 200 × 100 = 5%.

Why the other options are wrong:
✘ 20%: Calculation error.
✘ 0.5%: Calculation error.
✘ 50%: Calculation error.'),
('GNS 123–313 · Primary Health Care & Community Health', 'A school of 500 pupils has 50 pupils with scabies on a survey day. The prevalence is', '["5%", "50%", "1%", "10%"]'::jsonb, 3, '✔ 10%: 50 ÷ 500 × 100.

Why the other options are wrong:
✘ 50%: Calculation error.
✘ 1%: Calculation error.
✘ 5%: Calculation error.'),
('GNS 123–313 · Primary Health Care & Community Health', 'Immunisation coverage for measles is 70% in a community. The nurse should', '["Be satisfied", "Plan outreach and defaulter tracing to raise coverage towards 95%", "Only immunise adults", "Stop immunising"]'::jsonb, 1, '✔ Plan outreach and defaulter tracing to raise coverage towards 95%: High coverage is needed for herd immunity against measles.

Why the other options are wrong:
✘ Be satisfied: Too low.
✘ Stop immunising: Harmful.
✘ Only immunise adults: Children are the target.'),
('GNS 123–313 · Primary Health Care & Community Health', 'A community health nurse planning a programme should first', '["Buy drugs without assessing needs", "Copy another community''s plan exactly", "Carry out a community diagnosis to identify priority needs and resources", "Wait for an epidemic"]'::jsonb, 2, '✔ Carry out a community diagnosis to identify priority needs and resources: Plans are based on evidence.

Why the other options are wrong:
✘ Buy drugs without assessing needs: Wasteful.
✘ Copy another community''s plan exactly: May not fit.
✘ Wait for an epidemic: Reactive.'),
('GNS 123–313 · Primary Health Care & Community Health', 'A community has many children with diarrhoea. The root cause found is open defecation. The best long-term intervention is', '["Giving antibiotics to all children monthly", "Community-led total sanitation to build and use latrines, with handwashing promotion", "Closing schools", "Distributing sweets"]'::jsonb, 1, '✔ Community-led total sanitation to build and use latrines, with handwashing promotion: It prevents faecal–oral spread.

Why the other options are wrong:
✘ Giving antibiotics to all children monthly: Not appropriate.
✘ Closing schools: Not sustainable.
✘ Distributing sweets: Not helpful.'),
('GST 110–321 · General Studies', 'A nurse wants to compare the average length of stay before and after a new protocol. A suitable statistic is', '["The mode of patient names", "The total cost of the hospital", "The colour of charts", "The mean (or median if data are skewed) for each period"]'::jsonb, 3, '✔ The mean (or median if data are skewed) for each period: Then a statistical test compares them.

Why the other options are wrong:
✘ The mode of patient names: Not meaningful.
✘ The total cost of the hospital: Not the measure.
✘ The colour of charts: Irrelevant.'),
('GST 110–321 · General Studies', 'In a survey, 30 of 120 nurses report burnout. The percentage is', '["30%", "4%", "25%", "40%"]'::jsonb, 2, '✔ 25%: 30 ÷ 120 × 100.

Why the other options are wrong:
✘ 30%: Not correct.
✘ 40%: Not correct.
✘ 4%: Not correct.'),
('GST 110–321 · General Studies', 'A nurse researcher interviews 10 mothers about their experience of stillbirth until no new themes appear. This point is called', '["Randomisation", "Data saturation", "Statistical significance", "Bias"]'::jsonb, 1, '✔ Data saturation: Common in qualitative research.

Why the other options are wrong:
✘ Statistical significance: Quantitative concept.
✘ Randomisation: Not relevant.
✘ Bias: Not the term.'),
('GST 110–321 · General Studies', 'A nurse emails a patient list to her personal account to work at home. This is', '["Good time management", "Normal practice", "A breach of data protection and confidentiality", "Required by law"]'::jsonb, 2, '✔ A breach of data protection and confidentiality: Patient data must stay on secure approved systems.

Why the other options are wrong:
✘ Good time management: Not acceptable.
✘ Normal practice: Not acceptable.
✘ Required by law: Not true.'),
('GST 110–321 · General Studies', 'A patient''s family wants to record a video of a procedure on the ward. The nurse should', '["Check policy, protect other patients'' privacy and obtain consent", "Ignore the request", "Allow recording of all patients", "Post it online herself"]'::jsonb, 0, '✔ Check policy, protect other patients'' privacy and obtain consent: Recording in clinical areas has privacy risks.

Why the other options are wrong:
✘ Allow recording of all patients: Breaches privacy.
✘ Post it online herself: Breach.
✘ Ignore the request: Should be addressed.'),
('GST 110–321 · General Studies', 'When a sentence says "The patient, along with his relatives, was informed", the verb is singular because', '["The subject is \"the patient\"; phrases like \"along with\" do not change the number", "Relatives is singular", "It is a mistake", "Verbs are always singular"]'::jsonb, 0, '✔ The subject is "the patient"; phrases like "along with" do not change the number: "And" would make it plural.

Why the other options are wrong:
✘ Relatives is singular: It is plural.
✘ It is a mistake: It is correct.
✘ Verbs are always singular: Not true.'),
('GST 110–321 · General Studies', 'The phrase "nil by mouth" is abbreviated as', '["NBM (or NPO, from Latin nil per os)", "STAT", "PRN", "BD"]'::jsonb, 0, '✔ NBM (or NPO, from Latin nil per os): The patient should not eat or drink.

Why the other options are wrong:
✘ PRN: As needed.
✘ STAT: Immediately.
✘ BD: Twice daily.'),
('Midwifery · Labour & Delivery', 'A multigravida at 9 cm says she wants to push and the head is visible. The midwife should', '["Give ergometrine now", "Tell her to stop pushing for an hour", "Prepare for delivery and guard the perineum", "Send her to the toilet alone"]'::jsonb, 2, '✔ Prepare for delivery and guard the perineum: Full dilatation is near; a VE can confirm.

Why the other options are wrong:
✘ Tell her to stop pushing for an hour: Not appropriate.
✘ Send her to the toilet alone: Unsafe.
✘ Give ergometrine now: Contraindicated before birth.'),
('Midwifery · Labour & Delivery', 'During controlled cord traction, the midwife''s other hand should', '["Push the fundus downwards hard", "Rest on the mother''s chest", "Support the uterus above the pubis (countertraction) to prevent inversion", "Hold the baby''s head"]'::jsonb, 2, '✔ Support the uterus above the pubis (countertraction) to prevent inversion: Traction is only with a contraction.

Why the other options are wrong:
✘ Push the fundus downwards hard: Risk of inversion.
✘ Rest on the mother''s chest: Not helpful.
✘ Hold the baby''s head: Not relevant.'),
('Midwifery · Labour & Delivery', 'A woman has a low-lying placenta at 20 weeks on scan. The midwife explains', '["She must have a caesarean today", "She should have frequent VEs", "A repeat scan at about 32 weeks is needed, as the placenta often moves up", "It cannot change"]'::jsonb, 2, '✔ A repeat scan at about 32 weeks is needed, as the placenta often moves up: Most resolve.

Why the other options are wrong:
✘ She must have a caesarean today: Not necessary.
✘ It cannot change: It often changes.
✘ She should have frequent VEs: Contraindicated if praevia persists.'),
('Midwifery · Labour & Delivery', 'An HIV-positive woman with a high viral load near term should be', '["Told to stop ART", "Given artificial rupture of membranes early routinely", "Delivered at home without ART", "Counselled about elective caesarean and given ART, with infant prophylaxis"]'::jsonb, 3, '✔ Counselled about elective caesarean and given ART, with infant prophylaxis: Viral load guides mode of delivery.

Why the other options are wrong:
✘ Told to stop ART: Increases transmission.
✘ Delivered at home without ART: Risky.
✘ Given artificial rupture of membranes early routinely: Increases transmission risk.'),
('Midwifery · Care of the Newborn', 'A baby is pink, crying, with heart rate over 100, active movement, grimacing to suction, but blue hands and feet. The Apgar score is', '["5", "7", "10", "9"]'::jsonb, 3, '✔ 9: Colour scores 1; all other signs score 2.

Why the other options are wrong:
✘ 10: Acrocyanosis scores 1 for colour.
✘ 5: Too low.
✘ 7: Not the score.'),
('Midwifery · Care of the Newborn', 'A baby has a heart rate of 80, weak cry, some flexion, grimace and is pale. The Apgar score is', '["10", "4", "8", "2"]'::jsonb, 1, '✔ 4: Heart 1, breathing (weak cry) 1, tone 1, reflex 1, colour 0.

Why the other options are wrong:
✘ 8: Too high.
✘ 2: Too low.
✘ 10: Not consistent.'),
('Midwifery · Care of the Newborn', 'A newborn''s Apgar is 3 at 1 minute. The midwife should', '["Bathe the baby", "Hand the baby to the mother and leave", "Continue resuscitation steps and reassess, calling for help", "Wait until 5 minutes to act"]'::jsonb, 2, '✔ Continue resuscitation steps and reassess, calling for help: A low score needs active support.

Why the other options are wrong:
✘ Wait until 5 minutes to act: Delay is harmful.
✘ Bathe the baby: Not appropriate.
✘ Hand the baby to the mother and leave: Unsafe.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A patient newly diagnosed with HIV is anxious about telling his partner. The nurse should', '["Offer counselling, support disclosure planning and offer partner testing services", "Tell him to hide it forever", "Refuse further care", "Disclose to the partner without consent immediately"]'::jsonb, 0, '✔ Offer counselling, support disclosure planning and offer partner testing services: Supports health of both partners.

Why the other options are wrong:
✘ Disclose to the partner without consent immediately: Breach without due process.
✘ Tell him to hide it forever: Risks partner''s health.
✘ Refuse further care: Unethical.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A patient on ART has a high viral load after a year of treatment. The nurse should first', '["Assume the drug is fake", "Double all doses", "Assess adherence and barriers such as side effects or missed doses", "Stop ART"]'::jsonb, 2, '✔ Assess adherence and barriers such as side effects or missed doses: Poor adherence is the commonest cause.

Why the other options are wrong:
✘ Stop ART: Harmful.
✘ Assume the drug is fake: Not the first step.
✘ Double all doses: Not appropriate.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A patient with HIV and a CD4 count of 80 has headache and fever. The nurse should report urgently because of the risk of', '["Cryptococcal meningitis and other opportunistic infections", "Dehydration only", "Common cold", "Migraine only"]'::jsonb, 0, '✔ Cryptococcal meningitis and other opportunistic infections: Early diagnosis improves survival.

Why the other options are wrong:
✘ Common cold: Too simplistic.
✘ Migraine only: Must exclude infection.
✘ Dehydration only: Must exclude infection.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A TB patient on treatment for 2 weeks asks if he can return to work in an office. The nurse advises', '["He becomes less infectious after about 2 weeks of effective treatment, but follow local advice and keep taking all doses", "He can stop treatment once he feels better", "He must never work again", "He was never infectious"]'::jsonb, 0, '✔ He becomes less infectious after about 2 weeks of effective treatment, but follow local advice and keep taking all doses: Adherence prevents relapse and resistance.

Why the other options are wrong:
✘ He must never work again: Not true.
✘ He can stop treatment once he feels better: Not true.
✘ He was never infectious: Not true.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A patient with TB misses several doses. The nurse should', '["Ignore the missed doses", "Give all missed doses at once", "Find out why, address barriers, and restart according to programme guidelines", "Scold him and discharge him"]'::jsonb, 2, '✔ Find out why, address barriers, and restart according to programme guidelines: Default leads to resistance.

Why the other options are wrong:
✘ Scold him and discharge him: Not helpful.
✘ Ignore the missed doses: Risky.
✘ Give all missed doses at once: Not appropriate.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A patient with Lassa fever is admitted. Staff caring for him should', '["Share equipment with other wards", "Allow unrestricted visitors", "Use full PPE, isolate the patient, safely manage body fluids and monitor exposed staff", "Use no gloves"]'::jsonb, 2, '✔ Use full PPE, isolate the patient, safely manage body fluids and monitor exposed staff: Ribavirin is given early.

Why the other options are wrong:
✘ Use no gloves: Unsafe.
✘ Allow unrestricted visitors: Unsafe.
✘ Share equipment with other wards: Unsafe.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A patient with suspected typhoid has fever and abdominal pain that becomes sudden and severe with a rigid abdomen. The nurse suspects', '["Food allergy", "Normal typhoid course", "Constipation", "Typhoid perforation"]'::jsonb, 3, '✔ Typhoid perforation: Urgent surgical review.

Why the other options are wrong:
✘ Normal typhoid course: Not normal.
✘ Constipation: Not consistent.
✘ Food allergy: Not consistent.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A patient with malaria has a temperature of 40 °C, is confused and has dark urine. This suggests', '["Dehydration only", "Severe malaria (possible cerebral malaria and haemoglobinuria) needing IV artesunate", "Uncomplicated malaria for home treatment", "Viral flu"]'::jsonb, 1, '✔ Severe malaria (possible cerebral malaria and haemoglobinuria) needing IV artesunate: Monitor glucose and urine output.

Why the other options are wrong:
✘ Uncomplicated malaria for home treatment: Too severe.
✘ Viral flu: Must treat as malaria.
✘ Dehydration only: Must treat malaria.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A patient with tetanus has spasms triggered by noise and light. Nursing care includes', '["A bright noisy ward", "A quiet, dim room, minimal handling, sedation and airway support as prescribed", "Feeding by mouth during spasms", "Frequent unnecessary procedures"]'::jsonb, 1, '✔ A quiet, dim room, minimal handling, sedation and airway support as prescribed: Stimuli provoke spasms.

Why the other options are wrong:
✘ A bright noisy ward: Provokes spasms.
✘ Frequent unnecessary procedures: Provokes spasms.
✘ Feeding by mouth during spasms: Aspiration risk.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A patient with chickenpox in a general ward should be', '["Isolated with airborne and contact precautions, away from pregnant and immunocompromised people", "Placed next to a pregnant woman", "Nursed with no precautions", "Allowed to share toys with children"]'::jsonb, 0, '✔ Isolated with airborne and contact precautions, away from pregnant and immunocompromised people: It is highly infectious.

Why the other options are wrong:
✘ Nursed with no precautions: Spreads.
✘ Placed next to a pregnant woman: Dangerous.
✘ Allowed to share toys with children: Spreads.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A patient with hepatitis B asks how to protect his family. The nurse advises', '["Family must not eat with him", "Household contacts should be tested and vaccinated, and razors and toothbrushes not shared", "Share razors freely", "Nothing can be done"]'::jsonb, 1, '✔ Household contacts should be tested and vaccinated, and razors and toothbrushes not shared: Sexual partners should use condoms until vaccinated.

Why the other options are wrong:
✘ Family must not eat with him: Not spread by food.
✘ Nothing can be done: Vaccination protects.
✘ Share razors freely: Spreads.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A patient with scabies is itching after treatment. The nurse explains', '["It is a new allergy", "Apply cream every hour", "Treatment has definitely failed", "Itching may continue for 2–4 weeks after successful treatment; reapply only if advised"]'::jsonb, 3, '✔ Itching may continue for 2–4 weeks after successful treatment; reapply only if advised: Contacts must also be treated.

Why the other options are wrong:
✘ Treatment has definitely failed: Not necessarily.
✘ Apply cream every hour: Not appropriate.
✘ It is a new allergy: Not usually.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A patient with leprosy has numb feet. The nurse teaches', '["Walking barefoot to toughen the feet", "Nothing can help", "Soaking feet in very hot water", "Daily foot inspection, protective footwear and care to avoid burns and injuries"]'::jsonb, 3, '✔ Daily foot inspection, protective footwear and care to avoid burns and injuries: Loss of sensation leads to ulcers.

Why the other options are wrong:
✘ Walking barefoot to toughen the feet: Leads to injury.
✘ Soaking feet in very hot water: Burns.
✘ Nothing can help: Self-care prevents disability.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A patient after a dog bite develops fear of water, agitation and difficulty swallowing. The nurse suspects', '["Food poisoning", "Rabies, which is almost always fatal once symptoms appear", "Tetanus only", "Simple anxiety"]'::jsonb, 1, '✔ Rabies, which is almost always fatal once symptoms appear: Palliative care and staff protection are needed.

Why the other options are wrong:
✘ Simple anxiety: Not consistent.
✘ Tetanus only: Hydrophobia suggests rabies.
✘ Food poisoning: Not consistent.'),
('GNS 125–223 · Pharmacology', 'A patient prescribed IV amoxicillin says he had a rash with penicillin before. The nurse should', '["Give it, since it is a different name", "Withhold the drug and inform the prescriber, as amoxicillin is a penicillin", "Give it with an antihistamine without telling anyone", "Give half the dose"]'::jsonb, 1, '✔ Withhold the drug and inform the prescriber, as amoxicillin is a penicillin: Record the allergy clearly.

Why the other options are wrong:
✘ Give it, since it is a different name: Same class.
✘ Give half the dose: Still risky.
✘ Give it with an antihistamine without telling anyone: Unsafe.'),
('GNS 125–223 · Pharmacology', 'A patient asks why he must take his antihypertensive even though he feels well. The nurse explains', '["High blood pressure usually has no symptoms but still damages the heart, brain and kidneys", "He can stop when he feels well", "The drug cures hypertension in a month", "Symptoms always warn of high BP"]'::jsonb, 0, '✔ High blood pressure usually has no symptoms but still damages the heart, brain and kidneys: Treatment prevents complications.

Why the other options are wrong:
✘ He can stop when he feels well: Not true.
✘ The drug cures hypertension in a month: Usually lifelong.
✘ Symptoms always warn of high BP: Often silent.'),
('GNS 125–223 · Pharmacology', 'A nurse is about to give oral morphine and finds the patient''s respiratory rate is 8 and he is very drowsy. She should', '["Withhold the dose, assess and report; naloxone may be needed", "Leave him to sleep", "Give double to help him sleep", "Give the dose as scheduled"]'::jsonb, 0, '✔ Withhold the dose, assess and report; naloxone may be needed: Opioid toxicity.

Why the other options are wrong:
✘ Give the dose as scheduled: Dangerous.
✘ Give double to help him sleep: Dangerous.
✘ Leave him to sleep: Monitor closely.'),
('GNS 125–223 · Pharmacology', 'A patient on metformin is going for a CT with IV contrast. The nurse should', '["Check the prescriber''s instructions about withholding metformin and kidney function", "Double metformin", "Ignore it", "Stop it permanently"]'::jsonb, 0, '✔ Check the prescriber''s instructions about withholding metformin and kidney function: Risk of lactic acidosis.

Why the other options are wrong:
✘ Double metformin: Not appropriate.
✘ Ignore it: Risky.
✘ Stop it permanently: Usually restarted later.'),
('GNS 125–223 · Pharmacology', 'A patient takes ibuprofen regularly for arthritis and now has dark stools. The nurse should', '["Give iron to explain the stools", "Increase the dose for pain", "Ignore it", "Report possible GI bleeding and withhold NSAIDs pending review"]'::jsonb, 3, '✔ Report possible GI bleeding and withhold NSAIDs pending review: NSAIDs cause ulcers.

Why the other options are wrong:
✘ Increase the dose for pain: Worsens.
✘ Ignore it: Risky.
✘ Give iron to explain the stools: Not prescribed.'),
('GNS 125–223 · Pharmacology', 'A patient asks if he can take herbal remedies with his warfarin. The nurse advises', '["To check with the doctor or pharmacist first, as many herbs affect bleeding or INR", "All herbs are safe", "Stop warfarin and use herbs", "Take more warfarin with herbs"]'::jsonb, 0, '✔ To check with the doctor or pharmacist first, as many herbs affect bleeding or INR: Interactions are common.

Why the other options are wrong:
✘ All herbs are safe: Not true.
✘ Stop warfarin and use herbs: Dangerous.
✘ Take more warfarin with herbs: Not appropriate.'),
('GNS 125–223 · Pharmacology', 'A child is prescribed paracetamol syrup. The parent asks about extra cold remedies. The nurse warns', '["Give adult tablets instead", "All remedies are safe together", "Paracetamol overdose is harmless", "Many cold remedies also contain paracetamol, risking overdose"]'::jsonb, 3, '✔ Many cold remedies also contain paracetamol, risking overdose: Check labels and give one product at a time.

Why the other options are wrong:
✘ All remedies are safe together: Not true.
✘ Paracetamol overdose is harmless: It causes liver failure.
✘ Give adult tablets instead: Not appropriate.'),
('GNS 125–223 · Pharmacology', 'A patient is to receive a blood transfusion and IV antibiotic at the same time through one cannula. The nurse should', '["Mix them in one syringe", "Inject the drug into the blood bag", "Not give drugs through the blood line; use a separate line or give the drug before or after", "Skip the antibiotic"]'::jsonb, 2, '✔ Not give drugs through the blood line; use a separate line or give the drug before or after: Mixing can cause reactions.

Why the other options are wrong:
✘ Inject the drug into the blood bag: Never.
✘ Mix them in one syringe: Never.
✘ Skip the antibiotic: Not appropriate.'),
('GNS 312/321 · Child Health', 'A 4-month-old cannot hold her head up when pulled to sit. The nurse should', '["Start walking exercises", "Give vitamins only", "Reassure that all babies are different and do nothing", "Refer for developmental assessment, as head control is usually present by 3–4 months"]'::jsonb, 3, '✔ Refer for developmental assessment, as head control is usually present by 3–4 months: Early intervention helps.

Why the other options are wrong:
✘ Reassure that all babies are different and do nothing: Needs assessment.
✘ Start walking exercises: Not appropriate.
✘ Give vitamins only: Not enough.'),
('GNS 312/321 · Child Health', 'A child''s growth chart shows weight dropping across two centile lines over three months. The nurse should', '["Put the child on a diet", "Stop breastfeeding", "Assess feeding, illness and social factors and refer if needed", "Ignore it"]'::jsonb, 2, '✔ Assess feeding, illness and social factors and refer if needed: This is growth faltering.

Why the other options are wrong:
✘ Ignore it: Significant.
✘ Put the child on a diet: Harmful.
✘ Stop breastfeeding: Not appropriate.'),
('GNS 312/321 · Child Health', 'A 5-year-old is admitted for surgery and is frightened. The nurse should', '["Lie that nothing will hurt", "Keep parents away", "Use simple honest explanations, play and dolls to show what will happen, and involve parents", "Use medical jargon"]'::jsonb, 2, '✔ Use simple honest explanations, play and dolls to show what will happen, and involve parents: This reduces fear.

Why the other options are wrong:
✘ Lie that nothing will hurt: Destroys trust.
✘ Keep parents away: Increases anxiety.
✘ Use medical jargon: Confusing.'),
('GNS 312/321 · Child Health', 'A child has bruises of different ages on the back and buttocks and an unclear story. The nurse should', '["Send the child home without reporting", "Ignore it as normal play", "Accuse the parents angrily", "Document carefully and follow child protection procedures by reporting concerns"]'::jsonb, 3, '✔ Document carefully and follow child protection procedures by reporting concerns: The child''s safety comes first.

Why the other options are wrong:
✘ Ignore it as normal play: Unusual sites suggest abuse.
✘ Accuse the parents angrily: Unprofessional.
✘ Send the child home without reporting: Unsafe.'),
('GNS 312/321 · Child Health', 'A child with type 1 diabetes at school becomes pale, sweaty and confused before lunch. The teacher should first', '["Give a fast-acting sugar drink or glucose tablets, then a snack", "Give insulin", "Send the child home alone", "Wait for lunch"]'::jsonb, 0, '✔ Give a fast-acting sugar drink or glucose tablets, then a snack: Hypoglycaemia.

Why the other options are wrong:
✘ Give insulin: Worsens.
✘ Send the child home alone: Unsafe.
✘ Wait for lunch: Dangerous.'),
('GNS 312/321 · Child Health', 'An infant with a fever of 38.5 °C at 2 months old should be', '["Assessed urgently, as fever in young infants may indicate serious infection", "Given paracetamol at home and observed for a week", "Ignored", "Bathed in cold water"]'::jsonb, 0, '✔ Assessed urgently, as fever in young infants may indicate serious infection: Young infants show few signs.

Why the other options are wrong:
✘ Given paracetamol at home and observed for a week: Too risky.
✘ Bathed in cold water: Not recommended.
✘ Ignored: Dangerous.'),
('GNS 312/321 · Child Health', 'A child with asthma uses the reliever inhaler more than 3 times a week. The nurse should', '["Refer for review of preventer treatment and inhaler technique", "Use cough syrup instead", "Stop all inhalers", "Tell the parents this is normal"]'::jsonb, 0, '✔ Refer for review of preventer treatment and inhaler technique: Poor control needs a step-up.

Why the other options are wrong:
✘ Tell the parents this is normal: Not good control.
✘ Stop all inhalers: Dangerous.
✘ Use cough syrup instead: Not effective.'),
('GNS 123–313 · Primary Health Care & Community Health', 'A mother says she will not vaccinate because vaccines cause illness. The nurse should', '["Vaccinate the child without consent", "Refuse all other services", "Shout at her", "Listen to concerns, give accurate information about benefits and risks, and respect her right while encouraging vaccination"]'::jsonb, 3, '✔ Listen to concerns, give accurate information about benefits and risks, and respect her right while encouraging vaccination: Trust improves uptake.

Why the other options are wrong:
✘ Shout at her: Counterproductive.
✘ Vaccinate the child without consent: Unethical.
✘ Refuse all other services: Unethical.'),
('GNS 123–313 · Primary Health Care & Community Health', 'A village has a new case of acute flaccid paralysis in a child. The nurse must', '["Ignore it", "Treat as malaria only", "Report immediately and collect two stool samples 24 hours apart within 14 days of onset", "Wait for more cases"]'::jsonb, 2, '✔ Report immediately and collect two stool samples 24 hours apart within 14 days of onset: Part of polio surveillance.

Why the other options are wrong:
✘ Wait for more cases: Delay.
✘ Treat as malaria only: Must investigate.
✘ Ignore it: Must report.'),
('GNS 123–313 · Primary Health Care & Community Health', 'A pregnant woman in the community has not attended antenatal care. On a home visit, the nurse should', '["Report her to the police", "Ignore her", "Scold her", "Explain the benefits, address barriers such as cost or transport, and help her book"]'::jsonb, 3, '✔ Explain the benefits, address barriers such as cost or transport, and help her book: ANC reduces deaths.

Why the other options are wrong:
✘ Scold her: Counterproductive.
✘ Ignore her: Missed opportunity.
✘ Report her to the police: Inappropriate.'),
('GNS 123–313 · Primary Health Care & Community Health', 'A diabetic elderly man in the community has a foot ulcer. The nurse should', '["Tell him to walk barefoot to dry it", "Ignore it", "Assess the wound and circulation, clean and dress it, and refer for medical review", "Apply herbs and leave it"]'::jsonb, 2, '✔ Assess the wound and circulation, clean and dress it, and refer for medical review: Diabetic ulcers can become serious quickly.

Why the other options are wrong:
✘ Apply herbs and leave it: Risky.
✘ Tell him to walk barefoot to dry it: Harmful.
✘ Ignore it: Risk of amputation.'),
('GNS 111–221 · Foundation of Nursing', 'A confused elderly patient keeps pulling at her IV line. The nurse should first', '["Assess the cause of confusion, secure and hide the line, and consider whether it is still needed", "Ignore it", "Tie her hands immediately", "Remove all treatment"]'::jsonb, 0, '✔ Assess the cause of confusion, secure and hide the line, and consider whether it is still needed: Restraint is a last resort.

Why the other options are wrong:
✘ Tie her hands immediately: Last resort.
✘ Remove all treatment: Not appropriate.
✘ Ignore it: The line may come out.'),
('GNS 111–221 · Foundation of Nursing', 'A patient''s call bell is out of reach and he falls trying to reach the toilet. Prevention would have included', '["Keeping the call bell and personal items within reach and checking on him regularly", "Turning off the lights", "Restraining him", "Raising the bed height"]'::jsonb, 0, '✔ Keeping the call bell and personal items within reach and checking on him regularly: Basic fall prevention.

Why the other options are wrong:
✘ Restraining him: Not preventive best practice.
✘ Raising the bed height: Increases risk.
✘ Turning off the lights: Increases risk.'),
('GNS 111–221 · Foundation of Nursing', 'A patient with limited English needs consent for a procedure. The nurse should', '["Ask him to sign anyway", "Arrange a trained interpreter so the patient understands before signing", "Use his child to translate medical details", "Skip consent"]'::jsonb, 1, '✔ Arrange a trained interpreter so the patient understands before signing: Consent must be informed.

Why the other options are wrong:
✘ Ask him to sign anyway: Invalid.
✘ Use his child to translate medical details: Not ideal.
✘ Skip consent: Not lawful.'),
('GNS 111–221 · Foundation of Nursing', 'A nurse notices that a patient''s wristband has the wrong date of birth. She should', '["Remove the band altogether", "Write over it with a pen", "Ignore it", "Correct the identification through the proper procedure before giving any care that needs ID checks"]'::jsonb, 3, '✔ Correct the identification through the proper procedure before giving any care that needs ID checks: Accurate ID prevents errors.

Why the other options are wrong:
✘ Ignore it: Risk of errors.
✘ Write over it with a pen: Not correct procedure.
✘ Remove the band altogether: Patients must be identified.'),
('GST 110–321 · General Studies', 'A nurse is writing a report and uses "the patient complained of pain" rather than "I think he is lying about pain". This shows', '["Poor grammar", "Bias", "Objective, professional writing", "Plagiarism"]'::jsonb, 2, '✔ Objective, professional writing: Records should be factual.

Why the other options are wrong:
✘ Poor grammar: It is correct.
✘ Bias: It avoids bias.
✘ Plagiarism: Not relevant.'),
('GST 110–321 · General Studies', 'A health worker shares a fake cure for Lassa fever on WhatsApp. This is an example of', '["Health misinformation that can cause harm", "Good health education", "Research dissemination", "Evidence-based practice"]'::jsonb, 0, '✔ Health misinformation that can cause harm: Share only verified information from trusted sources.

Why the other options are wrong:
✘ Good health education: Not true.
✘ Evidence-based practice: Not true.
✘ Research dissemination: Not true.'),
('GST 110–321 · General Studies', 'A nurse receives an email asking her to "verify" her bank PIN by clicking a link. She should', '["Forward it to colleagues", "Not click or reply, and report it as phishing", "Reply with her PIN", "Click to check"]'::jsonb, 1, '✔ Not click or reply, and report it as phishing: Banks never ask for a PIN by email.

Why the other options are wrong:
✘ Reply with her PIN: Fraud risk.
✘ Forward it to colleagues: Spreads the scam.
✘ Click to check: Risky.'),
('Midwifery · Antenatal Care', 'Leopold''s first manoeuvre (fundal palpation) determines', '["Which fetal pole (head or breech) occupies the fundus", "Cervical dilatation", "The fetal heart rate", "Maternal blood pressure"]'::jsonb, 0, '✔ Which fetal pole (head or breech) occupies the fundus: The head feels hard and round; the breech is broader and softer.

Why the other options are wrong:
✘ The fetal heart rate: Auscultation does this.
✘ Cervical dilatation: VE does this.
✘ Maternal blood pressure: Not palpation.'),
('Midwifery · Antenatal Care', 'Lateral palpation in an abdominal examination identifies', '["The placenta", "The presenting part''s engagement only", "The cervix", "The position of the fetal back and limbs"]'::jsonb, 3, '✔ The position of the fetal back and limbs: The back feels smooth and continuous.

Why the other options are wrong:
✘ The presenting part''s engagement only: Pelvic palpation does this.
✘ The placenta: Not palpable.
✘ The cervix: VE does this.'),
('Midwifery · Antenatal Care', 'Symphysis-fundal height in centimetres after 24 weeks roughly equals', '["Twice the weeks", "Half the weeks of gestation", "The mother''s age", "The number of weeks of gestation (±2 cm)"]'::jsonb, 3, '✔ The number of weeks of gestation (±2 cm): Larger or smaller measurements need investigation.

Why the other options are wrong:
✘ Half the weeks of gestation: Not correct.
✘ The mother''s age: Not related.
✘ Twice the weeks: Not correct.'),
('Midwifery · Antenatal Care', 'A fundal height much greater than dates may indicate', '["Wrong dates, twins, polyhydramnios, macrosomia or fibroids", "Growth restriction", "Normal pregnancy always", "Oligohydramnios"]'::jsonb, 0, '✔ Wrong dates, twins, polyhydramnios, macrosomia or fibroids: Ultrasound helps.

Why the other options are wrong:
✘ Growth restriction: Causes smaller fundal height.
✘ Oligohydramnios: Smaller.
✘ Normal pregnancy always: Needs investigation.'),
('Midwifery · Antenatal Care', 'Fetal heart sounds are best heard with a Pinard stethoscope over the', '["Mother''s heart", "Fetal limbs", "Mother''s umbilicus always", "Fetal back (anterior shoulder)"]'::jsonb, 3, '✔ Fetal back (anterior shoulder): Position the stethoscope according to the lie and presentation.

Why the other options are wrong:
✘ Fetal limbs: Sounds are muffled.
✘ Mother''s umbilicus always: Depends on position.
✘ Mother''s heart: Not the fetus.'),
('Midwifery · Antenatal Care', 'Minor disorders of pregnancy include', '["Uterine rupture", "Eclampsia", "Placental abruption", "Nausea, heartburn, backache, constipation, leg cramps and varicose veins"]'::jsonb, 3, '✔ Nausea, heartburn, backache, constipation, leg cramps and varicose veins: They are common and managed with advice.

Why the other options are wrong:
✘ Eclampsia: Serious complication.
✘ Placental abruption: Serious complication.
✘ Uterine rupture: Serious complication.'),
('Midwifery · Antenatal Care', 'Leg cramps in pregnancy are relieved by', '["Stopping all fluids", "Stretching the calf muscles with the foot dorsiflexed and regular exercise", "Bed rest all day", "Pointing the toes forcefully"]'::jsonb, 1, '✔ Stretching the calf muscles with the foot dorsiflexed and regular exercise: Severe calf pain with swelling suggests DVT.

Why the other options are wrong:
✘ Pointing the toes forcefully: Worsens cramp.
✘ Bed rest all day: Not helpful.
✘ Stopping all fluids: Not helpful.'),
('Midwifery · Antenatal Care', 'Danger signs in pregnancy that women should report immediately include', '["Increased appetite", "Vaginal bleeding, severe headache, blurred vision, fits, fever, reduced fetal movements and leaking fluid", "Mild ankle swelling in the evening", "Mild backache in late pregnancy"]'::jsonb, 1, '✔ Vaginal bleeding, severe headache, blurred vision, fits, fever, reduced fetal movements and leaking fluid: Birth preparedness plans include these.

Why the other options are wrong:
✘ Mild backache in late pregnancy: Common.
✘ Increased appetite: Common.
✘ Mild ankle swelling in the evening: Common.'),
('Midwifery · Antenatal Care', 'Birth preparedness and complication readiness includes planning for', '["A skilled attendant, place of birth, transport, money, blood donors and recognising danger signs", "Delivery alone at home", "Nothing in advance", "Only the baby''s name"]'::jsonb, 0, '✔ A skilled attendant, place of birth, transport, money, blood donors and recognising danger signs: It reduces delays.

Why the other options are wrong:
✘ Only the baby''s name: Not enough.
✘ Delivery alone at home: Unsafe.
✘ Nothing in advance: Increases delays.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Hypovolaemic shock in an adult is first treated with', '["Vasodilators", "Stopping the bleeding and fluid resuscitation (warm crystalloid, then blood if needed)", "Diuretics", "Fluid restriction"]'::jsonb, 1, '✔ Stopping the bleeding and fluid resuscitation (warm crystalloid, then blood if needed): Oxygen and close monitoring.

Why the other options are wrong:
✘ Diuretics: Worsens.
✘ Vasodilators: Worsens.
✘ Fluid restriction: Worsens.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A patient''s urine output falls below 0.5 ml/kg/h for several hours after surgery. The nurse should', '["Give furosemide without orders", "Check the catheter, assess fluid status and report", "Ignore it", "Remove the catheter"]'::jsonb, 1, '✔ Check the catheter, assess fluid status and report: Early action prevents kidney injury.

Why the other options are wrong:
✘ Give furosemide without orders: Not appropriate.
✘ Ignore it: Risky.
✘ Remove the catheter: Not appropriate.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Before giving a blood transfusion, baseline observations should be recorded because', '["Blood is always safe", "It speeds the transfusion", "Changes during transfusion can then be detected as reactions", "It is optional paperwork"]'::jsonb, 2, '✔ Changes during transfusion can then be detected as reactions: Observe closely in the first 15 minutes.

Why the other options are wrong:
✘ It is optional paperwork: Required for safety.
✘ It speeds the transfusion: Not the reason.
✘ Blood is always safe: Reactions occur.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A unit of red cells should usually be completed within', '["1 week", "4 hours of removal from the fridge", "30 minutes always", "24 hours"]'::jsonb, 1, '✔ 4 hours of removal from the fridge: Longer increases bacterial growth.

Why the other options are wrong:
✘ 24 hours: Too long.
✘ 30 minutes always: Too fast for most patients.
✘ 1 week: Not appropriate.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Transfusion-associated circulatory overload is most likely in', '["Nobody", "Patients with low blood volume only", "Young healthy adults only", "Elderly patients and those with heart or kidney failure"]'::jsonb, 3, '✔ Elderly patients and those with heart or kidney failure: Transfuse slowly and monitor.

Why the other options are wrong:
✘ Young healthy adults only: Less likely.
✘ Patients with low blood volume only: Less likely.
✘ Nobody: It occurs.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A patient with severe anaemia and heart failure needs blood. The nurse expects', '["Saline bolus first always", "No monitoring", "Slow transfusion, possibly with a diuretic as prescribed", "Rapid transfusion of several units"]'::jsonb, 2, '✔ Slow transfusion, possibly with a diuretic as prescribed: Avoids fluid overload.

Why the other options are wrong:
✘ Rapid transfusion of several units: Risk of overload.
✘ No monitoring: Unsafe.
✘ Saline bolus first always: Can worsen overload.'),
('GNS 122–320 · Medical-Surgical Nursing', 'An elderly patient on several drugs becomes dizzy and falls. The nurse should consider', '["Adding more sedatives", "Ignoring medication", "Bed rest forever", "Medication review for drugs causing low BP, sedation or hypoglycaemia"]'::jsonb, 3, '✔ Medication review for drugs causing low BP, sedation or hypoglycaemia: Polypharmacy is common in older people.

Why the other options are wrong:
✘ Adding more sedatives: Worsens.
✘ Ignoring medication: Missed cause.
✘ Bed rest forever: Harmful.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A patient with a pressure ulcer on the heel needs', '["A tight bandage only", "Massage of the reddened area", "Pressure relief (offloading the heel), wound care, nutrition and regular reassessment", "Ignoring it"]'::jsonb, 2, '✔ Pressure relief (offloading the heel), wound care, nutrition and regular reassessment: Heels are very vulnerable.

Why the other options are wrong:
✘ Massage of the reddened area: Causes damage.
✘ A tight bandage only: Increases pressure.
✘ Ignoring it: Worsens.'),
('GNS 122–320 · Medical-Surgical Nursing', 'The Waterlow score is used to', '["Assess pressure ulcer risk", "Assess fall risk", "Measure consciousness", "Calculate burns area"]'::jsonb, 0, '✔ Assess pressure ulcer risk: Higher scores mean higher risk.

Why the other options are wrong:
✘ Measure consciousness: GCS.
✘ Assess fall risk: Different tools.
✘ Calculate burns area: Rule of nines.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A patient with a nasogastric feed is found lying flat. The nurse should', '["Keep him flat", "Increase the feed rate", "Remove the tube", "Raise the head of the bed to at least 30–45° during and after feeds"]'::jsonb, 3, '✔ Raise the head of the bed to at least 30–45° during and after feeds: This reduces aspiration.

Why the other options are wrong:
✘ Keep him flat: Aspiration risk.
✘ Increase the feed rate: Not relevant.
✘ Remove the tube: Not needed.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Constipation in a patient on opioids is best prevented by', '["Stopping all pain relief", "Restricting fluids", "Waiting until there is no stool for a week", "Regular laxatives, fluids, fibre and mobility as able"]'::jsonb, 3, '✔ Regular laxatives, fluids, fibre and mobility as able: Opioids slow the gut.

Why the other options are wrong:
✘ Waiting until there is no stool for a week: Too late.
✘ Stopping all pain relief: Leaves pain untreated.
✘ Restricting fluids: Worsens.');

insert into public.questions (id, topic, source, q, opts, ans_idx, exp, category, category_icon, is_active, is_legacy, programme)
select (select coalesce(max(id), 0) from public.questions) + row_number() over (order by d.n),
       d.category, 'General Nursing Practice Bank 4 (Dec 2026)', d.q, d.opts, d.ans_idx, d.exp, d.category, '', true, false, 'gen'
  from pn_new d
 where not exists (
   select 1 from public.questions y
    where y.programme = 'gen' and y.q = d.q
 );

insert into public.questions (id, topic, source, q, opts, ans_idx, exp, category, category_icon, is_active, is_legacy, programme)
select (select coalesce(max(id), 0) from public.questions) + row_number() over (order by d.n),
       d.category, 'General Nursing Practice Bank 4 (Dec 2026)', d.q, d.opts, d.ans_idx, d.exp, d.category, '', true, false, 'mid'
  from pn_new d
 where d.category like 'Midwifery · %' and not exists (
   select 1 from public.questions y
    where y.programme = 'mid' and y.q = d.q
 );

select programme, count(*) as council_qa_questions
  from public.questions
 where programme in ('gen','mid') and source = 'General Nursing Practice Bank 4 (Dec 2026)'
 group by programme order by programme;

commit;
