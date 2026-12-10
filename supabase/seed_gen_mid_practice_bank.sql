-- General Nursing & Midwifery: starter practice question bank (Basic Nursing curriculum GNS codes + Midwifery section)
-- (211 questions). Each explanation says why the right answer is right and why each wrong option is wrong.
-- It also adds 14 Study Notes cards.
-- Run in the Supabase SQL editor (after supabase/schema_programmes.sql, which is already done). Safe to run more than once: a question already in the
-- General Nursing & Midwifery bank (same wording) is skipped. Only the General Nursing & Midwifery app sees these.
--   GNS 110–220 · Anatomy & Physiology: 8
--   GNS 111–221 · Foundation of Nursing: 20
--   GNS 112/227 · Nutrition & Dietetics: 6
--   GNS 122–320 · Medical-Surgical Nursing: 24
--   GNS 123–313 · Primary Health Care & Community Health: 8
--   GNS 124 · Microbiology & Infection Control: 11
--   GNS 125–223 · Pharmacology: 14
--   GNS 312/321 · Child Health: 7
--   GNS 314 · Mental Health Nursing: 6
--   GNS 315 · Emergency & Disaster Nursing: 7
--   GST 310 · Management, Ethics & Professional Practice: 6
--   Midwifery · Antenatal Care: 12
--   Midwifery · Care of the Newborn: 10
--   Midwifery · Complications of Pregnancy: 12
--   Midwifery · Drugs in Midwifery: 6
--   Midwifery · Family Planning & Reproductive Health: 7
--   Midwifery · Labour & Delivery: 11
--   Midwifery · Obstetric Emergencies: 12
--   Midwifery · Professional Practice: 4
--   Midwifery · Puerperium & Breastfeeding: 8
--   Midwifery · Reproductive Anatomy & Physiology: 12
set lock_timeout = '10s';
begin;
create temporary table pn_new (n serial, category text, q text, opts jsonb, ans_idx int, exp text) on commit drop;
insert into pn_new (category, q, opts, ans_idx, exp) values
('GNS 111–221 · Foundation of Nursing', 'The first step of the nursing process is:', '["Assessment", "Planning", "Evaluation", "Implementation"]'::jsonb, 0, '✔ Assessment: All care depends on accurate data, so the nurse first collects subjective and objective information.

Why the other options are wrong:
✘ Planning: Planning needs a diagnosis, which needs assessment first.
✘ Implementation: Care cannot be given safely before the problem is known.
✘ Evaluation: Evaluation is the last step, judging whether goals were met.'),
('GNS 111–221 · Foundation of Nursing', '"Impaired skin integrity related to immobility" is an example of a:', '["Nursing diagnosis", "Medical diagnosis", "Nursing goal", "Nursing intervention"]'::jsonb, 0, '✔ Nursing diagnosis: It states the patient''s problem and its cause, which the nurse can treat.

Why the other options are wrong:
✘ Medical diagnosis: A medical diagnosis names a disease, e.g. "stroke".
✘ Nursing goal: A goal states the expected outcome, e.g. "skin intact in 7 days".
✘ Nursing intervention: An intervention is an action, e.g. "turn 2-hourly".'),
('GNS 111–221 · Foundation of Nursing', 'A goal that is Specific, Measurable, Achievable, Realistic and Time-bound is called:', '["A nursing diagnosis", "A SMART goal", "An assessment tool", "A standing order"]'::jsonb, 1, '✔ A SMART goal: SMART goals can be evaluated clearly.

Why the other options are wrong:
✘ A nursing diagnosis: A diagnosis is a problem statement.
✘ A standing order: Standing orders are pre-written medical instructions.
✘ An assessment tool: Not a goal.'),
('GNS 111–221 · Foundation of Nursing', 'The normal adult pulse rate at rest is:', '["120–160 beats per minute", "60–100 beats per minute", "100–140 beats per minute", "40–60 beats per minute"]'::jsonb, 1, '✔ 60–100 beats per minute: Below 60 is bradycardia and above 100 is tachycardia.

Why the other options are wrong:
✘ 40–60 beats per minute: This is bradycardia in most adults.
✘ 100–140 beats per minute: This is tachycardia.
✘ 120–160 beats per minute: This is the normal newborn range.'),
('GNS 111–221 · Foundation of Nursing', 'The normal adult respiratory rate is:', '["40–60 breaths per minute", "4–8 breaths per minute", "12–20 breaths per minute", "30–40 breaths per minute"]'::jsonb, 2, '✔ 12–20 breaths per minute: Rates outside this range may signal illness.

Why the other options are wrong:
✘ 30–40 breaths per minute: This is normal for infants, not adults.
✘ 4–8 breaths per minute: Dangerously slow (bradypnoea).
✘ 40–60 breaths per minute: Normal for newborns.'),
('GNS 111–221 · Foundation of Nursing', 'Respirations should be counted:', '["Only when the patient is asleep", "For a full minute without the patient knowing", "While asking the patient to breathe deeply", "For 10 seconds and multiplied by 6"]'::jsonb, 1, '✔ For a full minute without the patient knowing: Patients change their breathing when aware it is being counted.

Why the other options are wrong:
✘ For 10 seconds and multiplied by 6: Too short and inaccurate.
✘ Only when the patient is asleep: They can be counted any time if discreet.
✘ While asking the patient to breathe deeply: This alters the rate.'),
('GNS 111–221 · Foundation of Nursing', 'The pulse checked before giving digoxin is the:', '["Radial pulse for 15 seconds", "Apical pulse for a full minute", "Femoral pulse", "Dorsalis pedis pulse"]'::jsonb, 1, '✔ Apical pulse for a full minute: Digoxin slows the heart; withhold and report if below 60.

Why the other options are wrong:
✘ Radial pulse for 15 seconds: Too short and less accurate with irregular rhythm.
✘ Femoral pulse: Not routine for digoxin.
✘ Dorsalis pedis pulse: Used for limb circulation, not digoxin.'),
('GNS 111–221 · Foundation of Nursing', 'The pulse used to check circulation during adult cardiopulmonary resuscitation is the:', '["Carotid pulse", "Radial pulse", "Temporal pulse", "Dorsalis pedis pulse"]'::jsonb, 0, '✔ Carotid pulse: It is central and persists when peripheral pulses are lost.

Why the other options are wrong:
✘ Radial pulse: It may be absent in shock even when the heart beats.
✘ Dorsalis pedis pulse: Too peripheral.
✘ Temporal pulse: Not reliable.'),
('GNS 111–221 · Foundation of Nursing', 'Cheyne-Stokes respiration is:', '["Cycles of increasing then decreasing breathing with periods of apnoea", "Difficulty breathing lying flat", "Deep rapid breathing in diabetic ketoacidosis", "Absence of breathing"]'::jsonb, 0, '✔ Cycles of increasing then decreasing breathing with periods of apnoea: Seen in dying patients, heart failure and brain injury.

Why the other options are wrong:
✘ Deep rapid breathing in diabetic ketoacidosis: That is Kussmaul breathing.
✘ Difficulty breathing lying flat: That is orthopnoea.
✘ Absence of breathing: That is apnoea alone.'),
('GNS 111–221 · Foundation of Nursing', 'Kussmaul breathing is typically seen in:', '["Normal sleep", "Opioid overdose", "Diabetic ketoacidosis", "Asthma"]'::jsonb, 2, '✔ Diabetic ketoacidosis: Deep rapid breathing blows off CO₂ to compensate for metabolic acidosis.

Why the other options are wrong:
✘ Opioid overdose: Opioids cause slow shallow breathing.
✘ Asthma: Asthma causes wheeze and prolonged expiration.
✘ Normal sleep: Sleep breathing is regular and quiet.'),
('GNS 111–221 · Foundation of Nursing', 'Orthopnoea means:', '["Slow breathing", "Difficulty breathing when lying flat, relieved by sitting up", "Painful breathing", "Fast breathing"]'::jsonb, 1, '✔ Difficulty breathing when lying flat, relieved by sitting up: Common in heart failure as fluid redistributes into the lungs when lying.

Why the other options are wrong:
✘ Fast breathing: That is tachypnoea.
✘ Slow breathing: That is bradypnoea.
✘ Painful breathing: That is pleuritic pain.'),
('GNS 111–221 · Foundation of Nursing', 'The blood pressure cuff bladder that is too small for the arm gives a reading that is:', '["Always accurate", "Falsely low", "Impossible to obtain", "Falsely high"]'::jsonb, 3, '✔ Falsely high: A small cuff needs more pressure to compress the artery.

Why the other options are wrong:
✘ Falsely low: A large cuff gives falsely low readings.
✘ Always accurate: Cuff size affects accuracy.
✘ Impossible to obtain: A reading can be obtained but is wrong.'),
('GNS 111–221 · Foundation of Nursing', 'During a bed bath, the correct order is to wash:', '["Perineum first and face last", "Any order the nurse prefers", "From clean areas to dirty areas, face first and perineum last", "Feet first to save water"]'::jsonb, 2, '✔ From clean areas to dirty areas, face first and perineum last: Prevents carrying bacteria to clean areas.

Why the other options are wrong:
✘ Perineum first and face last: This moves organisms to the face.
✘ Feet first to save water: Not the principle.
✘ Any order the nurse prefers: The clean-to-dirty principle applies.'),
('GNS 111–221 · Foundation of Nursing', 'The minimum frequency of turning an immobile patient at risk of pressure sores is usually:', '["Only when the patient asks", "Once a day", "Every 2 hours", "Every 8 hours"]'::jsonb, 2, '✔ Every 2 hours: Relieving pressure regularly restores blood flow to tissues.

Why the other options are wrong:
✘ Every 8 hours: Too long; tissue damage can occur in a few hours.
✘ Once a day: Far too infrequent.
✘ Only when the patient asks: Immobile patients may not feel or ask.'),
('GNS 111–221 · Foundation of Nursing', 'A stage 2 pressure ulcer is:', '["Partial-thickness skin loss, like a blister or shallow open sore", "Full-thickness loss to subcutaneous fat", "Full-thickness loss exposing bone", "Non-blanching redness of intact skin"]'::jsonb, 0, '✔ Partial-thickness skin loss, like a blister or shallow open sore: Stage 1 is non-blanching redness; stage 3 reaches fat; stage 4 reaches muscle or bone.

Why the other options are wrong:
✘ Non-blanching redness of intact skin: That is stage 1.
✘ Full-thickness loss exposing bone: That is stage 4.
✘ Full-thickness loss to subcutaneous fat: That is stage 3.'),
('GNS 111–221 · Foundation of Nursing', 'Which is a complication of prolonged immobility?', '["Increased muscle strength", "Deep vein thrombosis", "Improved lung expansion", "Diarrhoea"]'::jsonb, 1, '✔ Deep vein thrombosis: Reduced muscle pump slows venous blood flow, encouraging clots.

Why the other options are wrong:
✘ Diarrhoea: Immobility causes constipation.
✘ Increased muscle strength: Muscles waste with immobility.
✘ Improved lung expansion: Lung expansion is reduced, causing chest infection.'),
('GNS 111–221 · Foundation of Nursing', 'For an enema, the patient is positioned in the:', '["Left lateral position", "Right lateral position", "Sitting upright", "Prone position"]'::jsonb, 0, '✔ Left lateral position: This follows the natural curve of the rectum and sigmoid colon.

Why the other options are wrong:
✘ Right lateral position: Fluid flows less easily into the sigmoid colon.
✘ Prone position: Not suitable.
✘ Sitting upright: Fluid will not be retained.'),
('GNS 111–221 · Foundation of Nursing', 'The normal minimum adult urine output is about:', '["2 ml/kg/hour as a minimum", "0.5 ml/kg/hour (about 30 ml/hour)", "300 ml/hour", "5 ml/hour"]'::jsonb, 1, '✔ 0.5 ml/kg/hour (about 30 ml/hour): Less suggests poor perfusion or kidney problems.

Why the other options are wrong:
✘ 5 ml/hour: Far too low — oliguria.
✘ 300 ml/hour: That is polyuria.
✘ 2 ml/kg/hour as a minimum: This is above the minimum.'),
('GNS 111–221 · Foundation of Nursing', 'Last offices should be carried out:', '["Without telling the family", "After death is confirmed, respecting the person''s religious and cultural wishes", "Before death is confirmed to save time", "Ignoring cultural practices"]'::jsonb, 1, '✔ After death is confirmed, respecting the person''s religious and cultural wishes: Dignity and family wishes continue after death.

Why the other options are wrong:
✘ Before death is confirmed to save time: Death must be confirmed first.
✘ Without telling the family: Relatives must be informed with compassion.
✘ Ignoring cultural practices: Culture and religion must be respected.'),
('GNS 111–221 · Foundation of Nursing', 'Discharge planning should start:', '["On admission", "After the patient complains", "Only for elderly patients", "On the day of discharge"]'::jsonb, 0, '✔ On admission: Early planning allows education, support and follow-up to be arranged.

Why the other options are wrong:
✘ On the day of discharge: Too late to prepare the patient and family.
✘ After the patient complains: Planning is proactive.
✘ Only for elderly patients: All patients need discharge planning.'),
('GNS 124 · Microbiology & Infection Control', 'The single most important measure to prevent hospital-acquired infection is:', '["Keeping windows closed", "Hand hygiene", "Giving every patient antibiotics", "Wearing a mask at all times"]'::jsonb, 1, '✔ Hand hygiene: Hands carry most organisms between patients.

Why the other options are wrong:
✘ Wearing a mask at all times: Masks are for specific situations.
✘ Giving every patient antibiotics: This causes resistance.
✘ Keeping windows closed: Not the main measure.'),
('GNS 124 · Microbiology & Infection Control', 'Which is NOT one of the WHO 5 moments of hand hygiene?', '["Before entering the hospital car park", "After body fluid exposure risk", "After touching patient surroundings", "Before touching a patient"]'::jsonb, 0, '✔ Before entering the hospital car park: The five moments are before patient contact, before aseptic tasks, after body fluid exposure risk, after patient contact, and after touching patient surroundings.

Why the other options are wrong:
✘ Before touching a patient: This is moment 1.
✘ After body fluid exposure risk: This is moment 3.
✘ After touching patient surroundings: This is moment 5.'),
('GNS 124 · Microbiology & Infection Control', 'Pulmonary tuberculosis requires which type of isolation precautions?', '["No precautions", "Contact precautions only", "Airborne precautions with an N95 respirator", "Food handling precautions only"]'::jsonb, 2, '✔ Airborne precautions with an N95 respirator: TB spreads by tiny droplet nuclei that stay in the air.

Why the other options are wrong:
✘ Contact precautions only: Contact precautions are for MRSA and diarrhoea.
✘ No precautions: TB is infectious.
✘ Food handling precautions only: Not the route of spread.'),
('GNS 124 · Microbiology & Infection Control', 'Sterilisation differs from disinfection because it:', '["Kills all micro-organisms including spores", "Uses only cold water", "Kills only viruses", "Only removes visible dirt"]'::jsonb, 0, '✔ Kills all micro-organisms including spores: Disinfection kills most organisms but not all spores.

Why the other options are wrong:
✘ Only removes visible dirt: That is cleaning.
✘ Uses only cold water: Not a sterilisation method.
✘ Kills only viruses: Sterilisation kills all organisms.'),
('GNS 124 · Microbiology & Infection Control', 'Which should be done first when decontaminating equipment?', '["Storing it immediately", "Cleaning with detergent and water", "Autoclaving with blood still on it", "Soaking in alcohol without cleaning"]'::jsonb, 1, '✔ Cleaning with detergent and water: Dirt and organic matter protect organisms from disinfectants and steam.

Why the other options are wrong:
✘ Autoclaving with blood still on it: Blood prevents effective sterilisation.
✘ Soaking in alcohol without cleaning: Alcohol does not remove dirt.
✘ Storing it immediately: It must be cleaned and processed.'),
('GNS 124 · Microbiology & Infection Control', 'An autoclave cycle that sterilises is:', '["Room temperature for 1 hour", "60 °C for 10 minutes", "121 °C for 15 minutes or 134 °C for 3 minutes", "Boiling at 100 °C for 1 minute"]'::jsonb, 2, '✔ 121 °C for 15 minutes or 134 °C for 3 minutes: Moist heat under pressure kills spores.

Why the other options are wrong:
✘ 60 °C for 10 minutes: Too low to sterilise.
✘ Boiling at 100 °C for 1 minute: Boiling disinfects but does not reliably sterilise.
✘ Room temperature for 1 hour: Not sterilisation.'),
('GNS 124 · Microbiology & Infection Control', 'After a needlestick injury, the first action is to:', '["Suck the wound", "Scrub with bleach", "Ignore it if the patient looks healthy", "Encourage bleeding and wash with soap and running water"]'::jsonb, 3, '✔ Encourage bleeding and wash with soap and running water: This reduces the number of organisms entering the body; then report and start PEP if needed.

Why the other options are wrong:
✘ Suck the wound: Increases risk to the mouth.
✘ Ignore it if the patient looks healthy: Infection status cannot be judged by appearance.
✘ Scrub with bleach: Bleach damages skin.'),
('GNS 124 · Microbiology & Infection Control', 'HIV post-exposure prophylaxis should ideally be started:', '["Never; it does not work", "Only if the source is confirmed positive after a month", "As soon as possible, within hours and no later than 72 hours", "After one week"]'::jsonb, 2, '✔ As soon as possible, within hours and no later than 72 hours: Earlier PEP is more effective.

Why the other options are wrong:
✘ After one week: Too late.
✘ Only if the source is confirmed positive after a month: Too late.
✘ Never; it does not work: PEP reduces infection risk.'),
('GNS 124 · Microbiology & Infection Control', 'Used needles should be:', '["Recapped with two hands", "Bent and broken before disposal", "Placed directly in a sharps container without recapping", "Placed in the general waste bin"]'::jsonb, 2, '✔ Placed directly in a sharps container without recapping: Recapping causes needlestick injuries.

Why the other options are wrong:
✘ Recapped with two hands: Dangerous.
✘ Bent and broken before disposal: Increases injury risk.
✘ Placed in the general waste bin: Endangers cleaners and others.'),
('GNS 124 · Microbiology & Infection Control', 'Plasmodium, the cause of malaria, is a:', '["Virus", "Bacterium", "Protozoan", "Fungus"]'::jsonb, 2, '✔ Protozoan: A single-celled parasite transmitted by the female Anopheles mosquito.

Why the other options are wrong:
✘ Bacterium: Bacteria include Staphylococcus and E. coli.
✘ Virus: Viruses include HIV and measles.
✘ Fungus: Fungi include Candida.'),
('GNS 124 · Microbiology & Infection Control', 'The vector of malaria is the:', '["Male Anopheles mosquito", "Aedes mosquito", "Female Anopheles mosquito", "Tsetse fly"]'::jsonb, 2, '✔ Female Anopheles mosquito: Only females take blood meals and transmit Plasmodium.

Why the other options are wrong:
✘ Male Anopheles mosquito: Males do not bite.
✘ Aedes mosquito: Aedes spreads yellow fever and dengue.
✘ Tsetse fly: The tsetse fly spreads sleeping sickness.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A conscious diabetic patient becomes sweaty, shaky and confused with blood glucose 2.8 mmol/L. The first action is to:', '["Give nothing by mouth and call the doctor only", "Give insulin", "Give 15–20 g of fast-acting sugar by mouth", "Wait and recheck in an hour"]'::jsonb, 2, '✔ Give 15–20 g of fast-acting sugar by mouth: This raises glucose quickly; recheck in 15 minutes then give a longer-acting carbohydrate.

Why the other options are wrong:
✘ Give insulin: Insulin lowers glucose further.
✘ Wait and recheck in an hour: Hypoglycaemia can progress to fits and coma.
✘ Give nothing by mouth and call the doctor only: A conscious patient should get sugar immediately.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Which sign suggests diabetic ketoacidosis rather than hypoglycaemia?', '["Sudden onset over minutes", "Cold clammy sweating skin", "Fruity (acetone) breath with deep rapid breathing", "Tremor and hunger"]'::jsonb, 2, '✔ Fruity (acetone) breath with deep rapid breathing: Ketones cause the smell and acidosis causes Kussmaul breathing.

Why the other options are wrong:
✘ Cold clammy sweating skin: Typical of hypoglycaemia.
✘ Sudden onset over minutes: Hypoglycaemia is sudden; DKA develops over hours to days.
✘ Tremor and hunger: Typical of hypoglycaemia.'),
('GNS 122–320 · Medical-Surgical Nursing', 'The classic triad of symptoms of diabetes mellitus is:', '["Polyuria, polydipsia and polyphagia", "Jaundice, ascites and itching", "Fever, rash and joint pain", "Bradycardia, hypertension and headache"]'::jsonb, 0, '✔ Polyuria, polydipsia and polyphagia: High glucose causes osmotic diuresis, thirst and hunger.

Why the other options are wrong:
✘ Fever, rash and joint pain: Not typical.
✘ Bradycardia, hypertension and headache: Not typical.
✘ Jaundice, ascites and itching: Features of liver disease.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A patient with heart failure should be nursed in which position?', '["Flat on the back", "Upright (high Fowler''s) with legs down", "Head down", "Prone"]'::jsonb, 1, '✔ Upright (high Fowler''s) with legs down: This reduces venous return and fluid in the lungs, easing breathing.

Why the other options are wrong:
✘ Flat on the back: Worsens breathlessness.
✘ Head down: Increases lung congestion.
✘ Prone: Restricts breathing.'),
('GNS 122–320 · Medical-Surgical Nursing', 'The best daily measure of fluid retention in heart or kidney failure is:', '["Height", "Temperature", "Pulse only", "Daily weight"]'::jsonb, 3, '✔ Daily weight: 1 kg weight gain is about 1 litre of retained fluid.

Why the other options are wrong:
✘ Temperature: Not related to fluid balance.
✘ Pulse only: Not specific.
✘ Height: Height does not change.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Typical pain of myocardial infarction is:', '["Pain lasting seconds only", "Sharp pain that worsens on pressing the chest wall", "Burning pain relieved by antacids", "Crushing central chest pain lasting more than 20 minutes, not relieved by rest"]'::jsonb, 3, '✔ Crushing central chest pain lasting more than 20 minutes, not relieved by rest: It may spread to the arm, neck or jaw and comes with sweating and nausea.

Why the other options are wrong:
✘ Sharp pain that worsens on pressing the chest wall: Suggests musculoskeletal pain.
✘ Burning pain relieved by antacids: Suggests indigestion.
✘ Pain lasting seconds only: Not typical of MI.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Immediate drugs for a suspected myocardial infarction include:', '["Diuretics only", "Insulin and potassium", "Antibiotics", "Aspirin, nitrates, morphine and oxygen if hypoxic (MONA)"]'::jsonb, 3, '✔ Aspirin, nitrates, morphine and oxygen if hypoxic (MONA): These reduce clotting, pain and cardiac workload.

Why the other options are wrong:
✘ Insulin and potassium: Not first-line for MI.
✘ Antibiotics: MI is not an infection.
✘ Diuretics only: Not first-line unless heart failure.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A cough for more than 2 weeks with night sweats and weight loss suggests:', '["Pulmonary tuberculosis", "Common cold", "Acute asthma", "Peptic ulcer"]'::jsonb, 0, '✔ Pulmonary tuberculosis: These are classic TB symptoms; test sputum (GeneXpert/AFB).

Why the other options are wrong:
✘ Common cold: Colds resolve within days.
✘ Acute asthma: Asthma causes wheeze, not weight loss and night sweats.
✘ Peptic ulcer: Not a respiratory disease.'),
('GNS 122–320 · Medical-Surgical Nursing', 'TB treatment in the intensive phase uses:', '["Amoxicillin only", "Metronidazole and fluconazole", "Rifampicin, isoniazid, pyrazinamide and ethambutol", "Artemether-lumefantrine"]'::jsonb, 2, '✔ Rifampicin, isoniazid, pyrazinamide and ethambutol: Four drugs for 2 months, then rifampicin and isoniazid for 4 months (DOTS).

Why the other options are wrong:
✘ Amoxicillin only: Not effective for TB.
✘ Artemether-lumefantrine: That treats malaria.
✘ Metronidazole and fluconazole: Not TB drugs.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Rifampicin commonly causes:', '["Green skin", "Blue urine", "Orange-red discolouration of urine, sweat and tears", "Black stools"]'::jsonb, 2, '✔ Orange-red discolouration of urine, sweat and tears: Harmless but patients should be warned; it also reduces the effect of contraceptive pills.

Why the other options are wrong:
✘ Black stools: Iron causes black stools.
✘ Blue urine: Methylene blue causes blue urine.
✘ Green skin: Not a known effect.'),
('GNS 122–320 · Medical-Surgical Nursing', 'During an acute asthma attack the patient should be positioned:', '["Prone", "Head down", "Sitting upright, leaning slightly forward", "Flat on the back"]'::jsonb, 2, '✔ Sitting upright, leaning slightly forward: This helps the breathing muscles work.

Why the other options are wrong:
✘ Flat on the back: Worsens breathing.
✘ Prone: Restricts chest movement.
✘ Head down: Worsens breathing.'),
('GNS 122–320 · Medical-Surgical Nursing', 'The drug given by nebuliser to relieve bronchospasm in acute asthma is:', '["Propranolol", "Furosemide", "Salbutamol", "Morphine"]'::jsonb, 2, '✔ Salbutamol: A short-acting beta-2 agonist that relaxes bronchial muscle.

Why the other options are wrong:
✘ Propranolol: Beta-blockers can worsen asthma.
✘ Morphine: Depresses breathing.
✘ Furosemide: A diuretic.'),
('GNS 122–320 · Medical-Surgical Nursing', 'FAST in stroke stands for:', '["Fluids, Analgesia, Sedation, Turning", "Fever, Anaemia, Sepsis, Trauma", "Food, Activity, Sleep, Toilet", "Face, Arms, Speech, Time"]'::jsonb, 3, '✔ Face, Arms, Speech, Time: Facial droop, arm weakness, speech difficulty — time to call for help.

Why the other options are wrong:
✘ Fever, Anaemia, Sepsis, Trauma: Not stroke signs.
✘ Food, Activity, Sleep, Toilet: Not stroke signs.
✘ Fluids, Analgesia, Sedation, Turning: Not stroke signs.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Before giving oral fluids to a patient after a stroke, the nurse must:', '["Lie the patient flat", "Give food immediately", "Give a large glass of water to test them", "Perform a swallowing assessment"]'::jsonb, 3, '✔ Perform a swallowing assessment: Many stroke patients cannot swallow safely and may aspirate.

Why the other options are wrong:
✘ Give a large glass of water to test them: Dangerous if swallowing is impaired.
✘ Lie the patient flat: Increases aspiration risk.
✘ Give food immediately: Swallowing must be assessed first.'),
('GNS 122–320 · Medical-Surgical Nursing', 'After a head injury, which finding is most worrying?', '["Mild headache with normal GCS", "A small scalp abrasion", "Hunger", "Falling GCS with unequal pupils"]'::jsonb, 3, '✔ Falling GCS with unequal pupils: Suggests rising intracranial pressure and brain compression.

Why the other options are wrong:
✘ Mild headache with normal GCS: Common after minor injury.
✘ A small scalp abrasion: Minor.
✘ Hunger: Not a danger sign.'),
('GNS 122–320 · Medical-Surgical Nursing', 'The 5 Ps used to check circulation after a fracture or cast are:', '["Pain, pallor, pulselessness, paraesthesia and paralysis", "Plaster, padding, pins, pain and position", "Pressure, pulse, position, pain and pus", "Protein, potassium, phosphate, platelets and pH"]'::jsonb, 0, '✔ Pain, pallor, pulselessness, paraesthesia and paralysis: These signal compartment syndrome or impaired circulation.

Why the other options are wrong:
✘ Pressure, pulse, position, pain and pus: Not the standard list.
✘ Plaster, padding, pins, pain and position: Not the list.
✘ Protein, potassium, phosphate, platelets and pH: Laboratory values.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Management of a sickle cell crisis includes:', '["Fluids, analgesia, warmth, oxygen if hypoxic and treating infection", "Fluid restriction", "Withholding pain relief", "Cold compresses"]'::jsonb, 0, '✔ Fluids, analgesia, warmth, oxygen if hypoxic and treating infection: Dehydration, cold and infection trigger sickling.

Why the other options are wrong:
✘ Fluid restriction: Dehydration worsens sickling.
✘ Cold compresses: Cold triggers sickling.
✘ Withholding pain relief: Pain is severe and must be treated.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Patients with sickle cell disease take folic acid daily because:', '["Continuous red cell breakdown increases the need for folate to make new cells", "It thins the blood", "It prevents malaria", "It cures sickle cell disease"]'::jsonb, 0, '✔ Continuous red cell breakdown increases the need for folate to make new cells: Folate supports red cell production.

Why the other options are wrong:
✘ It cures sickle cell disease: There is no cure from folate.
✘ It prevents malaria: It does not.
✘ It thins the blood: It does not.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Reactionary haemorrhage after surgery occurs:', '["Years after surgery", "During the operation", "Within 24 hours, often as blood pressure rises or a ligature slips", "7–10 days later from infection"]'::jsonb, 2, '✔ Within 24 hours, often as blood pressure rises or a ligature slips: Primary is during surgery; secondary is days later from infection.

Why the other options are wrong:
✘ During the operation: That is primary haemorrhage.
✘ 7–10 days later from infection: That is secondary haemorrhage.
✘ Years after surgery: Not a surgical haemorrhage.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Early ambulation after surgery helps prevent:', '["Appetite", "Pain relief", "Deep vein thrombosis and chest infection", "Wound healing"]'::jsonb, 2, '✔ Deep vein thrombosis and chest infection: Movement improves circulation and breathing.

Why the other options are wrong:
✘ Wound healing: Ambulation supports, not prevents, healing.
✘ Pain relief: Not prevented.
✘ Appetite: Not prevented.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Paralytic ileus after abdominal surgery presents with:', '["Severe headache", "Jaundice", "Diarrhoea and hyperactive bowel sounds", "Abdominal distension, absent bowel sounds and vomiting"]'::jsonb, 3, '✔ Abdominal distension, absent bowel sounds and vomiting: The bowel temporarily stops moving; nil by mouth and NG drainage help.

Why the other options are wrong:
✘ Diarrhoea and hyperactive bowel sounds: Not ileus.
✘ Severe headache: Not ileus.
✘ Jaundice: Not ileus.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A patient with liver cirrhosis and ascites should have:', '["Unlimited fluids and protein in encephalopathy", "A high-salt diet", "A low-salt diet, daily weight and abdominal girth measurement", "No monitoring"]'::jsonb, 2, '✔ A low-salt diet, daily weight and abdominal girth measurement: Salt causes fluid retention; girth and weight track ascites.

Why the other options are wrong:
✘ A high-salt diet: Worsens ascites.
✘ Unlimited fluids and protein in encephalopathy: Protein and fluids may need control.
✘ No monitoring: Monitoring is essential.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A patient with peptic ulcer disease should avoid:', '["NSAIDs, smoking and alcohol", "Proton pump inhibitors", "Antibiotics for H. pylori", "Small regular meals"]'::jsonb, 0, '✔ NSAIDs, smoking and alcohol: They damage the gastric lining.

Why the other options are wrong:
✘ Proton pump inhibitors: These treat ulcers.
✘ Small regular meals: These are recommended.
✘ Antibiotics for H. pylori: These cure many ulcers.'),
('GNS 122–320 · Medical-Surgical Nursing', 'In chronic kidney disease, the electrolyte that can rise dangerously and cause arrhythmia is:', '["Sodium only", "Calcium rises always", "Potassium", "Glucose"]'::jsonb, 2, '✔ Potassium: The kidneys cannot excrete it; diet is restricted and levels monitored.

Why the other options are wrong:
✘ Sodium only: Sodium may also change, but potassium causes arrhythmia.
✘ Calcium rises always: Calcium often falls.
✘ Glucose: Not an electrolyte.'),
('GNS 125–223 · Pharmacology', 'A prescription is for 500 mg of amoxicillin syrup; stock is 250 mg in 5 ml. The volume to give is:', '["20 ml", "10 ml", "2.5 ml", "5 ml"]'::jsonb, 1, '✔ 10 ml: 500 ÷ 250 × 5 = 10 ml.

Why the other options are wrong:
✘ 5 ml: That gives only 250 mg.
✘ 2.5 ml: That gives 125 mg.
✘ 20 ml: That gives 1000 mg.'),
('GNS 125–223 · Pharmacology', '1 litre of saline is to run over 8 hours with a giving set of 20 drops/ml. The drip rate is about:', '["42 drops per minute", "8 drops per minute", "20 drops per minute", "125 drops per minute"]'::jsonb, 0, '✔ 42 drops per minute: 1000 × 20 ÷ 480 = 41.7.

Why the other options are wrong:
✘ 20 drops per minute: Too slow.
✘ 125 drops per minute: This is the ml/hour rate, not drops/min.
✘ 8 drops per minute: Far too slow.'),
('GNS 125–223 · Pharmacology', 'Which is one of the "rights" of medication administration?', '["Right nurse''s preference", "Right price", "Right colour of tablet", "Right route"]'::jsonb, 3, '✔ Right route: The rights include patient, drug, dose, route, time and documentation.

Why the other options are wrong:
✘ Right colour of tablet: Colour is not a recognised right.
✘ Right nurse''s preference: Not a right.
✘ Right price: Not a right.'),
('GNS 125–223 · Pharmacology', 'The antidote to heparin is:', '["Naloxone", "Vitamin K", "Protamine sulphate", "Atropine"]'::jsonb, 2, '✔ Protamine sulphate: It binds heparin and neutralises it.

Why the other options are wrong:
✘ Vitamin K: Vitamin K reverses warfarin.
✘ Naloxone: Reverses opioids.
✘ Atropine: Treats bradycardia.'),
('GNS 125–223 · Pharmacology', 'The antidote to warfarin is:', '["Flumazenil", "Protamine sulphate", "Calcium gluconate", "Vitamin K (with clotting factors in serious bleeding)"]'::jsonb, 3, '✔ Vitamin K (with clotting factors in serious bleeding): Warfarin blocks vitamin K-dependent clotting factors.

Why the other options are wrong:
✘ Protamine sulphate: Reverses heparin.
✘ Flumazenil: Reverses benzodiazepines.
✘ Calcium gluconate: Reverses magnesium toxicity.'),
('GNS 125–223 · Pharmacology', 'Patients on metronidazole should avoid:', '["Alcohol", "Milk always", "Water", "Bread"]'::jsonb, 0, '✔ Alcohol: It causes a disulfiram-like reaction: flushing, vomiting and palpitations.

Why the other options are wrong:
✘ Water: Fluids are allowed.
✘ Bread: No interaction.
✘ Milk always: Not the main concern.'),
('GNS 125–223 · Pharmacology', 'Furosemide commonly causes:', '["Weight gain", "Low potassium (hypokalaemia) and dehydration", "High potassium", "Constipation only"]'::jsonb, 1, '✔ Low potassium (hypokalaemia) and dehydration: It increases loss of water, sodium and potassium; give in the morning.

Why the other options are wrong:
✘ High potassium: Loop diuretics lower potassium.
✘ Weight gain: It causes weight loss from fluid.
✘ Constipation only: Not the main effect.'),
('GNS 125–223 · Pharmacology', 'Gentamicin can damage the:', '["Liver mainly", "Ears and kidneys", "Eyes only", "Teeth"]'::jsonb, 1, '✔ Ears and kidneys: Aminoglycosides are ototoxic and nephrotoxic; monitor levels and renal function.

Why the other options are wrong:
✘ Teeth: Tetracyclines stain teeth.
✘ Liver mainly: Not the main toxicity.
✘ Eyes only: Not the main toxicity.'),
('GNS 125–223 · Pharmacology', 'The first drug in adult anaphylaxis is:', '["Adrenaline 0.5 mg IM (1:1000)", "Paracetamol", "Hydrocortisone alone", "Chlorpheniramine alone"]'::jsonb, 0, '✔ Adrenaline 0.5 mg IM (1:1000): It reverses airway swelling, bronchospasm and hypotension; repeat after 5 minutes if needed.

Why the other options are wrong:
✘ Paracetamol: No role.
✘ Chlorpheniramine alone: Antihistamines are second-line.
✘ Hydrocortisone alone: Steroids act too slowly to be first-line.'),
('GNS 125–223 · Pharmacology', 'Steroids such as prednisolone taken long term must not be stopped suddenly because:', '["The patient will gain weight", "It always causes a rash", "It can cause adrenal crisis", "It causes diarrhoea"]'::jsonb, 2, '✔ It can cause adrenal crisis: The body''s own cortisol production is suppressed; doses are tapered.

Why the other options are wrong:
✘ The patient will gain weight: Not the reason.
✘ It causes diarrhoea: Not the reason.
✘ It always causes a rash: Not the reason.'),
('GNS 125–223 · Pharmacology', 'Artemether-lumefantrine is best absorbed when taken:', '["On an empty stomach", "Only at night", "With alcohol", "With fatty food or milk"]'::jsonb, 3, '✔ With fatty food or milk: Lumefantrine absorption increases with fat.

Why the other options are wrong:
✘ On an empty stomach: Absorption is reduced.
✘ Only at night: Timing is twice daily for 3 days.
✘ With alcohol: Not recommended.'),
('GNS 125–223 · Pharmacology', 'Morphine overdose is reversed with:', '["Naloxone", "Flumazenil", "Adrenaline", "Atropine"]'::jsonb, 0, '✔ Naloxone: An opioid antagonist that reverses respiratory depression; repeat doses may be needed.

Why the other options are wrong:
✘ Flumazenil: Reverses benzodiazepines.
✘ Atropine: Treats bradycardia.
✘ Adrenaline: For anaphylaxis and arrest.'),
('GNS 125–223 · Pharmacology', 'An intradermal injection (e.g. Mantoux test) is given at an angle of about:', '["10–15° with the bevel up", "60°", "90°", "45°"]'::jsonb, 0, '✔ 10–15° with the bevel up: The drug forms a small bleb in the dermis.

Why the other options are wrong:
✘ 90°: That is for intramuscular injections.
✘ 45°: That is for some subcutaneous injections.
✘ 60°: Not standard.'),
('GNS 125–223 · Pharmacology', 'Which site is safest for intramuscular injection in adults to avoid the sciatic nerve?', '["Upper inner quadrant of the buttock", "Ventrogluteal site", "Inner thigh", "Lower buttock"]'::jsonb, 1, '✔ Ventrogluteal site: It has few major nerves and vessels.

Why the other options are wrong:
✘ Upper inner quadrant of the buttock: The sciatic nerve lies nearby.
✘ Lower buttock: Risk of sciatic nerve injury.
✘ Inner thigh: Large vessels and nerves.'),
('GNS 312/321 · Child Health', 'Which vaccines are given at birth in the Nigerian routine schedule?', '["BCG, OPV 0 and Hepatitis B birth dose", "Tetanus toxoid", "Measles and yellow fever", "Pentavalent 1 and PCV 1"]'::jsonb, 0, '✔ BCG, OPV 0 and Hepatitis B birth dose: These protect early against TB, polio and hepatitis B.

Why the other options are wrong:
✘ Measles and yellow fever: Given at 9 months.
✘ Pentavalent 1 and PCV 1: Given at 6 weeks.
✘ Tetanus toxoid: Given to women of child-bearing age/pregnancy.'),
('GNS 312/321 · Child Health', 'The first dose of measles vaccine is given at:', '["9 months", "Birth", "5 years", "6 weeks"]'::jsonb, 0, '✔ 9 months: Maternal antibodies interfere earlier; second dose at 15 months.

Why the other options are wrong:
✘ Birth: Too early.
✘ 6 weeks: Too early.
✘ 5 years: Too late.'),
('GNS 312/321 · Child Health', 'BCG vaccine is given:', '["Orally", "Intradermally into the left upper arm", "Subcutaneously into the abdomen", "Intramuscularly into the thigh"]'::jsonb, 1, '✔ Intradermally into the left upper arm: It protects against severe childhood TB.

Why the other options are wrong:
✘ Intramuscularly into the thigh: Wrong route.
✘ Orally: OPV is oral.
✘ Subcutaneously into the abdomen: Wrong route and site.'),
('GNS 312/321 · Child Health', 'Exclusive breastfeeding is recommended for the first:', '["6 weeks", "2 years", "6 months", "3 days"]'::jsonb, 2, '✔ 6 months: Breast milk alone meets all needs and protects against infections.

Why the other options are wrong:
✘ 6 weeks: Too short.
✘ 2 years: Breastfeeding continues to 2 years with other foods.
✘ 3 days: Far too short.'),
('GNS 312/321 · Child Health', 'Which is an IMCI general danger sign in a child?', '["Teething", "Unable to drink or breastfeed", "Mild cough without fast breathing", "Runny nose"]'::jsonb, 1, '✔ Unable to drink or breastfeed: Any general danger sign needs urgent referral.

Why the other options are wrong:
✘ Mild cough without fast breathing: Not a danger sign.
✘ Runny nose: Not a danger sign.
✘ Teething: Not a danger sign.'),
('GNS 312/321 · Child Health', 'Zinc for a child with diarrhoea is given for:', '["1 day", "Only if the child has a fever", "10–14 days", "6 months"]'::jsonb, 2, '✔ 10–14 days: It shortens the episode and reduces future episodes; give with ORS.

Why the other options are wrong:
✘ 1 day: Too short.
✘ 6 months: Too long.
✘ Only if the child has a fever: Zinc is for all diarrhoea in children.'),
('GNS 312/321 · Child Health', 'A MUAC of less than 11.5 cm in a child aged 6–59 months indicates:', '["Obesity", "Normal nutrition", "Severe acute malnutrition", "Moderate malnutrition only"]'::jsonb, 2, '✔ Severe acute malnutrition: MUAC is a quick screening tool; refer for treatment.

Why the other options are wrong:
✘ Normal nutrition: Normal is above 12.5 cm.
✘ Obesity: Not shown by low MUAC.
✘ Moderate malnutrition only: Moderate is 11.5–12.5 cm.'),
('GNS 123–313 · Primary Health Care & Community Health', 'The Alma-Ata declaration on primary health care was made in:', '["2000", "1948", "1978", "1990"]'::jsonb, 2, '✔ 1978: It called for "Health for All" through primary health care.

Why the other options are wrong:
✘ 1948: The year WHO was founded.
✘ 2000: The Millennium Development Goals year.
✘ 1990: Not the Alma-Ata year.'),
('GNS 123–313 · Primary Health Care & Community Health', 'Immunisation is an example of:', '["Rehabilitation", "Secondary prevention", "Tertiary prevention", "Primary prevention"]'::jsonb, 3, '✔ Primary prevention: It prevents disease from occurring.

Why the other options are wrong:
✘ Secondary prevention: Secondary is early detection and treatment.
✘ Tertiary prevention: Tertiary reduces disability.
✘ Rehabilitation: A tertiary measure.'),
('GNS 123–313 · Primary Health Care & Community Health', 'Screening women for cervical cancer is:', '["Not prevention", "Secondary prevention", "Primary prevention", "Tertiary prevention"]'::jsonb, 1, '✔ Secondary prevention: It detects disease early so it can be treated.

Why the other options are wrong:
✘ Primary prevention: HPV vaccination is primary.
✘ Tertiary prevention: Rehabilitation is tertiary.
✘ Not prevention: Screening is a preventive strategy.'),
('GNS 123–313 · Primary Health Care & Community Health', 'The number of new cases of a disease in a population during a given period is the:', '["Case fatality rate", "Prevalence", "Incidence", "Mortality rate"]'::jsonb, 2, '✔ Incidence: Prevalence counts all existing cases at a time.

Why the other options are wrong:
✘ Prevalence: Includes old and new cases.
✘ Mortality rate: Counts deaths.
✘ Case fatality rate: Proportion of cases who die.'),
('GNS 123–313 · Primary Health Care & Community Health', 'A disease constantly present in a population at a usual level is:', '["Sporadic", "Endemic", "Pandemic", "Epidemic"]'::jsonb, 1, '✔ Endemic: Epidemic is more than expected; pandemic is worldwide.

Why the other options are wrong:
✘ Epidemic: Above the expected level.
✘ Pandemic: Across countries/continents.
✘ Sporadic: Occasional scattered cases.'),
('GNS 123–313 · Primary Health Care & Community Health', 'Lassa fever is transmitted mainly by:', '["Eating well-cooked meat", "Mosquito bites", "Tsetse flies", "Contact with urine or droppings of infected rats (Mastomys)"]'::jsonb, 3, '✔ Contact with urine or droppings of infected rats (Mastomys): Also person-to-person through body fluids; barrier nursing is required.

Why the other options are wrong:
✘ Mosquito bites: Mosquitoes spread malaria and yellow fever.
✘ Tsetse flies: Spread sleeping sickness.
✘ Eating well-cooked meat: Not a route.'),
('GNS 123–313 · Primary Health Care & Community Health', 'The typical stool in cholera is described as:', '["Bloody mucoid stool", "Black tarry stool", "Profuse, watery \"rice-water\" stool", "Pale fatty stool"]'::jsonb, 2, '✔ Profuse, watery "rice-water" stool: Rapid fluid loss causes severe dehydration; ORS and IV fluids are life-saving.

Why the other options are wrong:
✘ Black tarry stool: Suggests upper GI bleeding.
✘ Pale fatty stool: Suggests malabsorption.
✘ Bloody mucoid stool: Suggests dysentery.'),
('GNS 123–313 · Primary Health Care & Community Health', 'A simple method of making water safe at home is:', '["Storing it in the sun uncovered", "Adding sugar", "Boiling it for at least one minute", "Leaving it overnight"]'::jsonb, 2, '✔ Boiling it for at least one minute: Boiling kills most disease-causing organisms.

Why the other options are wrong:
✘ Adding sugar: Does not purify water.
✘ Storing it in the sun uncovered: Can contaminate water.
✘ Leaving it overnight: Does not kill organisms.'),
('GNS 314 · Mental Health Nursing', 'Hearing voices that others cannot hear is an example of:', '["An auditory hallucination", "A delusion", "An illusion", "Insight"]'::jsonb, 0, '✔ An auditory hallucination: A perception without an external stimulus, common in schizophrenia.

Why the other options are wrong:
✘ A delusion: A delusion is a fixed false belief.
✘ An illusion: An illusion is misinterpretation of a real stimulus.
✘ Insight: Insight is awareness of one''s illness.'),
('GNS 314 · Mental Health Nursing', 'A fixed false belief not shared by the person''s culture is a:', '["Phobia", "Hallucination", "Delusion", "Obsession"]'::jsonb, 2, '✔ Delusion: E.g. believing one is being poisoned; it is not changed by reason.

Why the other options are wrong:
✘ Hallucination: That is a false perception.
✘ Phobia: An irrational fear.
✘ Obsession: A recurrent unwanted thought.'),
('GNS 314 · Mental Health Nursing', 'Which is a sign of lithium toxicity?', '["Fine tremor alone", "Weight gain only", "Improved mood", "Coarse tremor, vomiting and confusion"]'::jsonb, 3, '✔ Coarse tremor, vomiting and confusion: Lithium has a narrow therapeutic range; stop and check levels.

Why the other options are wrong:
✘ Weight gain only: Common side effect, not toxicity.
✘ Improved mood: The intended effect.
✘ Fine tremor alone: A fine tremor can occur at normal levels.'),
('GNS 314 · Mental Health Nursing', 'When a patient talks about suicide, the nurse should:', '["Change the subject to avoid upsetting them", "Leave them alone to calm down", "Promise to keep it secret", "Ask directly about plans and means and ensure safety"]'::jsonb, 3, '✔ Ask directly about plans and means and ensure safety: Asking does not increase risk and allows proper assessment.

Why the other options are wrong:
✘ Change the subject to avoid upsetting them: Misses the chance to assess risk.
✘ Promise to keep it secret: Safety overrides confidentiality.
✘ Leave them alone to calm down: High-risk patients must not be left alone.'),
('GNS 314 · Mental Health Nursing', 'Acute dystonia from haloperidol is treated with:', '["Lithium", "More haloperidol", "Diazepam only as first choice", "An anticholinergic such as procyclidine"]'::jsonb, 3, '✔ An anticholinergic such as procyclidine: It relieves the muscle spasm quickly.

Why the other options are wrong:
✘ More haloperidol: Worsens it.
✘ Diazepam only as first choice: Anticholinergics are first-line.
✘ Lithium: Not a treatment.'),
('GNS 314 · Mental Health Nursing', 'Delirium tremens is associated with:', '["Opioid overdose", "Alcohol withdrawal", "Lithium therapy", "Schizophrenia"]'::jsonb, 1, '✔ Alcohol withdrawal: Tremor, confusion, hallucinations and fits occur 2–4 days after stopping heavy drinking; it is an emergency.

Why the other options are wrong:
✘ Opioid overdose: Causes respiratory depression.
✘ Lithium therapy: Not related.
✘ Schizophrenia: Not related.'),
('GNS 112/227 · Nutrition & Dietetics', 'Night blindness is caused by deficiency of:', '["Vitamin A", "Vitamin D", "Vitamin K", "Vitamin C"]'::jsonb, 0, '✔ Vitamin A: Vitamin A is needed for the light-sensitive pigment in the retina.

Why the other options are wrong:
✘ Vitamin C: Causes scurvy.
✘ Vitamin D: Causes rickets.
✘ Vitamin K: Causes bleeding.'),
('GNS 112/227 · Nutrition & Dietetics', 'Bleeding gums and poor wound healing suggest deficiency of:', '["Vitamin C", "Iron", "Iodine", "Vitamin A"]'::jsonb, 0, '✔ Vitamin C: It is needed for collagen formation (scurvy).

Why the other options are wrong:
✘ Vitamin A: Causes eye problems.
✘ Iodine: Causes goitre.
✘ Iron: Causes anaemia.'),
('GNS 112/227 · Nutrition & Dietetics', 'Rickets in children is caused by deficiency of:', '["Vitamin B12", "Protein only", "Vitamin D", "Vitamin K"]'::jsonb, 2, '✔ Vitamin D: Vitamin D is needed for calcium absorption and bone mineralisation.

Why the other options are wrong:
✘ Vitamin B12: Causes pernicious anaemia.
✘ Vitamin K: Causes bleeding.
✘ Protein only: Causes kwashiorkor.'),
('GNS 112/227 · Nutrition & Dietetics', 'Kwashiorkor is mainly due to deficiency of:', '["Protein", "Vitamin C", "Water", "Fat"]'::jsonb, 0, '✔ Protein: Features include oedema, skin and hair changes and an enlarged liver.

Why the other options are wrong:
✘ Fat: Not the main cause.
✘ Water: Causes dehydration.
✘ Vitamin C: Causes scurvy.'),
('GNS 112/227 · Nutrition & Dietetics', 'Goitre is commonly caused by lack of:', '["Iodine", "Zinc", "Calcium", "Iron"]'::jsonb, 0, '✔ Iodine: Iodine is needed to make thyroid hormones; iodised salt prevents it.

Why the other options are wrong:
✘ Iron: Causes anaemia.
✘ Calcium: Affects bones.
✘ Zinc: Affects growth and immunity.'),
('GNS 112/227 · Nutrition & Dietetics', 'A patient with hypertension should be advised to reduce:', '["Physical activity", "Salt intake", "Water intake to none", "Fruit and vegetables"]'::jsonb, 1, '✔ Salt intake: Salt increases fluid volume and blood pressure.

Why the other options are wrong:
✘ Fruit and vegetables: These are encouraged.
✘ Water intake to none: Not recommended.
✘ Physical activity: Exercise is encouraged.'),
('GNS 110–220 · Anatomy & Physiology', 'The natural pacemaker of the heart is the:', '["Bundle of His", "Purkinje fibres", "Sinoatrial (SA) node", "Atrioventricular node"]'::jsonb, 2, '✔ Sinoatrial (SA) node: It sets the normal heart rhythm (sinus rhythm).

Why the other options are wrong:
✘ Atrioventricular node: It delays the impulse between atria and ventricles.
✘ Bundle of His: Conducts impulses to the ventricles.
✘ Purkinje fibres: Spread impulses through the ventricles.'),
('GNS 110–220 · Anatomy & Physiology', 'The functional unit of the kidney is the:', '["Neuron", "Hepatocyte", "Alveolus", "Nephron"]'::jsonb, 3, '✔ Nephron: Each kidney has about one million nephrons that filter blood and form urine.

Why the other options are wrong:
✘ Neuron: The unit of the nervous system.
✘ Alveolus: The unit of gas exchange in the lung.
✘ Hepatocyte: A liver cell.'),
('GNS 110–220 · Anatomy & Physiology', 'The universal donor blood group is:', '["A positive", "O Rhesus negative", "B negative", "AB positive"]'::jsonb, 1, '✔ O Rhesus negative: Its red cells have no A, B or D antigens.

Why the other options are wrong:
✘ AB positive: That is the universal recipient.
✘ A positive: Not universal.
✘ B negative: Not universal.'),
('GNS 110–220 · Anatomy & Physiology', 'The normal lifespan of a red blood cell is about:', '["24 hours", "12 days", "120 days", "1 year"]'::jsonb, 2, '✔ 120 days: Old cells are removed by the spleen and liver.

Why the other options are wrong:
✘ 12 days: Too short.
✘ 1 year: Too long.
✘ 24 hours: Too short.'),
('GNS 110–220 · Anatomy & Physiology', 'Insulin is produced by the:', '["Beta cells of the islets of Langerhans in the pancreas", "Alpha cells of the pancreas", "Thyroid gland", "Adrenal cortex"]'::jsonb, 0, '✔ Beta cells of the islets of Langerhans in the pancreas: Alpha cells make glucagon.

Why the other options are wrong:
✘ Alpha cells of the pancreas: Make glucagon.
✘ Adrenal cortex: Makes cortisol and aldosterone.
✘ Thyroid gland: Makes thyroxine.'),
('GNS 110–220 · Anatomy & Physiology', 'The main muscle of breathing is the:', '["Diaphragm", "Sternocleidomastoid", "Biceps", "Trapezius"]'::jsonb, 0, '✔ Diaphragm: It contracts and flattens on inspiration; supplied by the phrenic nerve (C3–C5).

Why the other options are wrong:
✘ Biceps: An arm muscle.
✘ Sternocleidomastoid: An accessory muscle.
✘ Trapezius: Not a main breathing muscle.'),
('GNS 110–220 · Anatomy & Physiology', 'The number of bones in the adult human skeleton is:', '["206", "106", "212", "300"]'::jsonb, 0, '✔ 206: 80 axial and 126 appendicular.

Why the other options are wrong:
✘ 106: Too few.
✘ 300: About the number in a newborn.
✘ 212: Not correct.'),
('GNS 110–220 · Anatomy & Physiology', 'Which hormone helps the kidneys reabsorb water?', '["Insulin", "Antidiuretic hormone (ADH)", "Glucagon", "Thyroxine"]'::jsonb, 1, '✔ Antidiuretic hormone (ADH): Released by the posterior pituitary; lack causes diabetes insipidus.

Why the other options are wrong:
✘ Insulin: Controls glucose.
✘ Thyroxine: Controls metabolism.
✘ Glucagon: Raises glucose.'),
('GST 310 · Management, Ethics & Professional Practice', 'The ethical principle of "doing no harm" is:', '["Non-maleficence", "Autonomy", "Justice", "Beneficence"]'::jsonb, 0, '✔ Non-maleficence: Beneficence means doing good.

Why the other options are wrong:
✘ Beneficence: Doing good.
✘ Autonomy: Respecting the patient''s choices.
✘ Justice: Fairness.'),
('GST 310 · Management, Ethics & Professional Practice', 'Respecting a competent patient''s right to refuse treatment reflects:', '["Fidelity", "Paternalism", "Veracity", "Autonomy"]'::jsonb, 3, '✔ Autonomy: Competent adults may make decisions about their own care.

Why the other options are wrong:
✘ Paternalism: Overriding choices "for their own good".
✘ Veracity: Truth-telling.
✘ Fidelity: Keeping promises.'),
('GST 310 · Management, Ethics & Professional Practice', 'The body that registers and regulates nurses and midwives in Nigeria is the:', '["National Health Insurance Authority", "Medical and Dental Council of Nigeria", "NAFDAC", "Nursing and Midwifery Council of Nigeria (NMCN)"]'::jsonb, 3, '✔ Nursing and Midwifery Council of Nigeria (NMCN): It registers, sets standards and disciplines nurses and midwives.

Why the other options are wrong:
✘ National Health Insurance Authority: Manages health insurance.
✘ NAFDAC: Regulates food and drugs.
✘ Medical and Dental Council of Nigeria: Regulates doctors and dentists.'),
('GST 310 · Management, Ethics & Professional Practice', 'The leadership style best suited to an emergency such as a cardiac arrest is:', '["Laissez-faire", "No leader", "Autocratic", "Democratic voting"]'::jsonb, 2, '✔ Autocratic: Quick decisions and clear commands are needed.

Why the other options are wrong:
✘ Laissez-faire: Too little direction for an emergency.
✘ Democratic voting: Too slow in an emergency.
✘ No leader: Chaos would follow.'),
('GST 310 · Management, Ethics & Professional Practice', 'When a nurse delegates a task, accountability for the delegation:', '["Disappears", "Passes entirely to the helper", "Remains with the delegating nurse", "Belongs to the patient"]'::jsonb, 2, '✔ Remains with the delegating nurse: The nurse must delegate appropriately and supervise.

Why the other options are wrong:
✘ Passes entirely to the helper: The delegator remains accountable for the decision.
✘ Belongs to the patient: Not the patient''s responsibility.
✘ Disappears: Accountability remains.'),
('GST 310 · Management, Ethics & Professional Practice', 'In research, a p-value less than 0.05 usually means the result is:', '["Invalid", "Statistically significant", "Always clinically important", "Not significant"]'::jsonb, 1, '✔ Statistically significant: The result is unlikely to be due to chance alone.

Why the other options are wrong:
✘ Not significant: The opposite.
✘ Always clinically important: Statistical and clinical significance differ.
✘ Invalid: Not the meaning.'),
('Midwifery · Care of the Newborn', 'An APGAR score of 8 at 5 minutes indicates:', '["Death", "The baby needs immediate intubation", "A baby in good condition", "Severe asphyxia"]'::jsonb, 2, '✔ A baby in good condition: 7–10 is normal; 4–6 moderate depression; 0–3 severe depression.

Why the other options are wrong:
✘ Severe asphyxia: That is 0–3.
✘ The baby needs immediate intubation: Not with a score of 8.
✘ Death: Not related.'),
('Midwifery · Antenatal Care', 'A danger sign in pregnancy that needs urgent attention is:', '["Increased appetite", "Severe headache with blurred vision", "Mild morning sickness in the first trimester", "Mild backache"]'::jsonb, 1, '✔ Severe headache with blurred vision: Suggests severe pre-eclampsia.

Why the other options are wrong:
✘ Mild morning sickness in the first trimester: Common and usually harmless.
✘ Increased appetite: Normal.
✘ Mild backache: A minor disorder.'),
('Midwifery · Reproductive Anatomy & Physiology', 'The pelvis best suited for childbirth is the:', '["Anthropoid pelvis", "Gynaecoid pelvis", "Android pelvis", "Platypelloid pelvis"]'::jsonb, 1, '✔ Gynaecoid pelvis: It has a round inlet and wide outlet, giving the most room for the fetal head.

Why the other options are wrong:
✘ Android pelvis: Heart-shaped inlet, narrow, more common in men; causes difficult labour.
✘ Platypelloid pelvis: Flat; the head may not engage.
✘ Anthropoid pelvis: Long oval inlet; associated with occipito-posterior positions.'),
('Midwifery · Reproductive Anatomy & Physiology', 'The widest diameter of the pelvic inlet is the:', '["Transverse diameter (about 13 cm)", "Antero-posterior diameter (about 11 cm)", "Diagonal conjugate (about 8 cm)", "Oblique diameter (about 9 cm)"]'::jsonb, 0, '✔ Transverse diameter (about 13 cm): At the inlet the transverse is widest, so the head usually enters in the transverse or oblique.

Why the other options are wrong:
✘ Antero-posterior diameter (about 11 cm): This is the narrowest at the inlet.
✘ Oblique diameter (about 9 cm): The oblique is about 12 cm.
✘ Diagonal conjugate (about 8 cm): The diagonal conjugate is about 12–13 cm.'),
('Midwifery · Reproductive Anatomy & Physiology', 'At the pelvic outlet, the widest diameter is the:', '["Antero-posterior (about 13 cm)", "Oblique (about 15 cm)", "Transverse (about 13 cm)", "True conjugate"]'::jsonb, 0, '✔ Antero-posterior (about 13 cm): This is why the head rotates so the occiput comes under the symphysis (internal rotation).

Why the other options are wrong:
✘ Transverse (about 13 cm): At the outlet the transverse is about 11 cm.
✘ Oblique (about 15 cm): Not correct.
✘ True conjugate: The true conjugate belongs to the inlet.'),
('Midwifery · Reproductive Anatomy & Physiology', 'The presenting diameter in a well-flexed vertex presentation is the:', '["Occipitofrontal (11.5 cm)", "Suboccipitobregmatic (9.5 cm)", "Mentovertical (13.5 cm)", "Submentobregmatic (9.5 cm)"]'::jsonb, 1, '✔ Suboccipitobregmatic (9.5 cm): Good flexion presents the smallest diameter, making delivery easier.

Why the other options are wrong:
✘ Mentovertical (13.5 cm): This is a brow presentation and cannot deliver vaginally at term.
✘ Occipitofrontal (11.5 cm): This is a deflexed (OP) head.
✘ Submentobregmatic (9.5 cm): This is a face presentation.'),
('Midwifery · Reproductive Anatomy & Physiology', 'The posterior fontanelle closes at about:', '["Before birth", "6 weeks after birth", "18 months", "5 years"]'::jsonb, 1, '✔ 6 weeks after birth: It is small and triangular; the anterior fontanelle closes at about 18 months.

Why the other options are wrong:
✘ 18 months: That is the anterior fontanelle.
✘ 5 years: Too late.
✘ Before birth: It is open at birth.'),
('Midwifery · Reproductive Anatomy & Physiology', 'Caput succedaneum differs from cephalhaematoma because caput:', '["Is bleeding under the periosteum", "Never crosses suture lines", "Appears only after 3 days", "Is oedema of the scalp that crosses suture lines and disappears within days"]'::jsonb, 3, '✔ Is oedema of the scalp that crosses suture lines and disappears within days: Cephalhaematoma is bleeding under the periosteum that does not cross sutures and lasts weeks.

Why the other options are wrong:
✘ Is bleeding under the periosteum: That is cephalhaematoma.
✘ Never crosses suture lines: That describes cephalhaematoma.
✘ Appears only after 3 days: Caput is present at birth.'),
('Midwifery · Reproductive Anatomy & Physiology', 'Fertilisation normally takes place in the:', '["Ampulla of the fallopian tube", "Uterine cavity", "Cervix", "Ovary"]'::jsonb, 0, '✔ Ampulla of the fallopian tube: The ovum meets sperm there; the zygote travels to the uterus and implants about day 6–7.

Why the other options are wrong:
✘ Uterine cavity: Implantation, not fertilisation, occurs there.
✘ Ovary: The ovum is released from the ovary.
✘ Cervix: Sperm pass through the cervix.'),
('Midwifery · Reproductive Anatomy & Physiology', 'Ovulation in a regular 28-day cycle occurs at about:', '["Day 28", "Day 14, triggered by the LH surge", "Day 1", "Day 5"]'::jsonb, 1, '✔ Day 14, triggered by the LH surge: Ovulation follows the luteinising hormone surge.

Why the other options are wrong:
✘ Day 1: That is the first day of menstruation.
✘ Day 28: That is the end of the cycle.
✘ Day 5: That is near the end of menstruation.'),
('Midwifery · Reproductive Anatomy & Physiology', 'The umbilical cord normally contains:', '["One artery and one vein", "Two veins and one artery", "Two arteries and one vein", "Three arteries"]'::jsonb, 2, '✔ Two arteries and one vein: The arteries carry deoxygenated blood from the fetus; the vein carries oxygenated blood to the fetus.

Why the other options are wrong:
✘ Two veins and one artery: The reverse of normal.
✘ One artery and one vein: A single umbilical artery is an abnormality linked with other anomalies.
✘ Three arteries: Not normal.'),
('Midwifery · Reproductive Anatomy & Physiology', 'In fetal circulation, the foramen ovale allows blood to pass from:', '["The pulmonary artery to the aorta", "The umbilical vein to the inferior vena cava", "The left ventricle to the right ventricle", "The right atrium to the left atrium"]'::jsonb, 3, '✔ The right atrium to the left atrium: This bypasses the non-functioning lungs; it closes after birth.

Why the other options are wrong:
✘ The left ventricle to the right ventricle: That would be a ventricular septal defect.
✘ The pulmonary artery to the aorta: That is the ductus arteriosus.
✘ The umbilical vein to the inferior vena cava: That is the ductus venosus.'),
('Midwifery · Reproductive Anatomy & Physiology', 'The placenta at term weighs about:', '["50 g", "1.5 kg", "3 kg", "500 g (about one-sixth of the baby''s weight)"]'::jsonb, 3, '✔ 500 g (about one-sixth of the baby''s weight): It is about 20 cm in diameter and 2.5 cm thick.

Why the other options are wrong:
✘ 50 g: Far too light.
✘ 3 kg: Far too heavy.
✘ 1.5 kg: Too heavy.'),
('Midwifery · Reproductive Anatomy & Physiology', 'The hormone detected by pregnancy tests is:', '["Prolactin", "Insulin", "Human chorionic gonadotrophin (hCG)", "Oxytocin"]'::jsonb, 2, '✔ Human chorionic gonadotrophin (hCG): It is produced by the trophoblast and maintains the corpus luteum.

Why the other options are wrong:
✘ Oxytocin: Causes contractions.
✘ Prolactin: Causes milk production.
✘ Insulin: Controls glucose.'),
('Midwifery · Antenatal Care', 'Using Naegele''s rule, the EDD for a woman whose LMP began on 10 March is:', '["3 December", "17 November", "17 December", "10 December"]'::jsonb, 2, '✔ 17 December: Add 7 days, subtract 3 months (then add 1 year if needed).

Why the other options are wrong:
✘ 10 December: Forgot to add 7 days.
✘ 3 December: Subtracted the days instead of adding.
✘ 17 November: Subtracted 4 months.'),
('Midwifery · Antenatal Care', 'Which is a positive (certain) sign of pregnancy?', '["Fetal heart sounds heard by the examiner", "Positive urine hCG test", "Morning sickness", "Amenorrhoea"]'::jsonb, 0, '✔ Fetal heart sounds heard by the examiner: Positive signs come from the fetus itself; others are presumptive or probable.

Why the other options are wrong:
✘ Amenorrhoea: Presumptive; it has many causes.
✘ Morning sickness: Presumptive.
✘ Positive urine hCG test: Probable; can be positive in molar pregnancy and some tumours.'),
('Midwifery · Antenatal Care', 'The fundus reaches the level of the umbilicus at about:', '["12 weeks", "40 weeks", "20–22 weeks", "36 weeks"]'::jsonb, 2, '✔ 20–22 weeks: It reaches the xiphisternum at about 36 weeks.

Why the other options are wrong:
✘ 12 weeks: At 12 weeks it is just palpable above the symphysis.
✘ 36 weeks: At 36 weeks it reaches the xiphisternum.
✘ 40 weeks: At term it may drop slightly after engagement.'),
('Midwifery · Antenatal Care', 'The normal fetal heart rate is:', '["180–220 beats per minute", "60–100 beats per minute", "110–160 beats per minute", "40–60 beats per minute"]'::jsonb, 2, '✔ 110–160 beats per minute: Persistent rates outside this range suggest fetal distress.

Why the other options are wrong:
✘ 60–100 beats per minute: This is the adult range.
✘ 180–220 beats per minute: Too fast; fetal tachycardia.
✘ 40–60 beats per minute: Severe bradycardia.'),
('Midwifery · Antenatal Care', 'Engagement means that:', '["The cervix is fully dilated", "The membranes have ruptured", "The widest presenting diameter has passed through the pelvic brim", "The baby is ready to be delivered immediately"]'::jsonb, 2, '✔ The widest presenting diameter has passed through the pelvic brim: On abdominal palpation, 2/5 or less of the head is palpable.

Why the other options are wrong:
✘ The baby is ready to be delivered immediately: Not the meaning.
✘ The membranes have ruptured: Unrelated.
✘ The cervix is fully dilated: Unrelated.'),
('Midwifery · Antenatal Care', '"Lie" in obstetric examination refers to:', '["The relationship of fetal parts to each other", "The relationship of the denominator to the pelvis", "The part of the fetus lowest in the uterus", "The relationship of the long axis of the fetus to the long axis of the mother"]'::jsonb, 3, '✔ The relationship of the long axis of the fetus to the long axis of the mother: It may be longitudinal, transverse or oblique.

Why the other options are wrong:
✘ The part of the fetus lowest in the uterus: That is presentation.
✘ The relationship of fetal parts to each other: That is attitude.
✘ The relationship of the denominator to the pelvis: That is position.'),
('Midwifery · Antenatal Care', 'In malaria-endemic areas, IPTp with sulfadoxine-pyrimethamine is given:', '["Only if the woman has fever", "From 13 weeks, at least monthly until delivery", "Only in the first trimester", "Once at delivery"]'::jsonb, 1, '✔ From 13 weeks, at least monthly until delivery: It reduces maternal anaemia, placental malaria and low birth weight.

Why the other options are wrong:
✘ Only in the first trimester: SP is started after the first trimester.
✘ Once at delivery: Too late.
✘ Only if the woman has fever: It is preventive, given routinely.'),
('Midwifery · Antenatal Care', 'Supine hypotension in late pregnancy is prevented by:', '["Lying flat on the back", "Head-down position", "Left lateral tilt or lying on the left side", "Standing for long periods"]'::jsonb, 2, '✔ Left lateral tilt or lying on the left side: This moves the uterus off the inferior vena cava and aorta.

Why the other options are wrong:
✘ Lying flat on the back: This causes it.
✘ Head-down position: Does not relieve compression.
✘ Standing for long periods: Not the remedy.'),
('Midwifery · Antenatal Care', 'Heartburn in pregnancy is best managed by advising:', '["Lying flat after meals", "Small frequent meals and avoiding lying down soon after eating", "Large meals at bedtime", "Stopping all fluids"]'::jsonb, 1, '✔ Small frequent meals and avoiding lying down soon after eating: Progesterone relaxes the oesophageal sphincter; these measures reduce reflux.

Why the other options are wrong:
✘ Large meals at bedtime: Worsens reflux.
✘ Lying flat after meals: Worsens reflux.
✘ Stopping all fluids: Not helpful.'),
('Midwifery · Antenatal Care', 'The minimum number of antenatal contacts recommended by WHO is:', '["8", "20", "1", "4"]'::jsonb, 0, '✔ 8: More contacts improve detection of problems and outcomes.

Why the other options are wrong:
✘ 1: Far too few.
✘ 4: The older recommendation.
✘ 20: Not the recommendation.'),
('Midwifery · Antenatal Care', 'Booking tests at the first antenatal visit include:', '["Liver biopsy", "Haemoglobin, blood group and rhesus, HIV, syphilis and urinalysis", "Chest X-ray for all women", "Only an ultrasound scan"]'::jsonb, 1, '✔ Haemoglobin, blood group and rhesus, HIV, syphilis and urinalysis: These detect anaemia, Rh risk and infections that can be treated.

Why the other options are wrong:
✘ Only an ultrasound scan: Not sufficient.
✘ Chest X-ray for all women: Not routine in pregnancy.
✘ Liver biopsy: Not a routine test.'),
('Midwifery · Labour & Delivery', 'True labour is distinguished from false labour by:', '["Irregular contractions relieved by rest", "Pain only in the lower abdomen", "Fetal movements", "Progressive cervical dilatation with regular contractions"]'::jsonb, 3, '✔ Progressive cervical dilatation with regular contractions: False labour contractions are irregular and do not dilate the cervix.

Why the other options are wrong:
✘ Irregular contractions relieved by rest: Typical of false labour.
✘ Pain only in the lower abdomen: Not distinguishing.
✘ Fetal movements: Not distinguishing.'),
('Midwifery · Labour & Delivery', 'The active phase of the first stage of labour starts at about:', '["10 cm", "5 cm cervical dilatation (4 cm on older partographs)", "1 cm", "Rupture of membranes"]'::jsonb, 1, '✔ 5 cm cervical dilatation (4 cm on older partographs): Progress is then expected at about 1 cm per hour.

Why the other options are wrong:
✘ 1 cm: That is the latent phase.
✘ 10 cm: That is full dilatation (start of the second stage).
✘ Rupture of membranes: Not the definition.'),
('Midwifery · Labour & Delivery', 'The second stage of labour ends with:', '["The birth of the baby", "Full dilatation of the cervix", "The first breastfeed", "Delivery of the placenta"]'::jsonb, 0, '✔ The birth of the baby: The third stage ends with delivery of the placenta and membranes.

Why the other options are wrong:
✘ Full dilatation of the cervix: That marks the start of the second stage.
✘ Delivery of the placenta: That ends the third stage.
✘ The first breastfeed: Not a stage marker.'),
('Midwifery · Labour & Delivery', 'During the active first stage, the fetal heart should be auscultated:', '["Every 30 minutes (every 5–15 minutes in the second stage)", "Once at admission only", "Only if the mother asks", "Every 4 hours"]'::jsonb, 0, '✔ Every 30 minutes (every 5–15 minutes in the second stage): Regular checks detect fetal distress.

Why the other options are wrong:
✘ Once at admission only: Not enough.
✘ Every 4 hours: Too infrequent.
✘ Only if the mother asks: Monitoring is routine.'),
('Midwifery · Labour & Delivery', 'On a partograph, crossing the action line means:', '["The baby must be delivered by vacuum at once", "The partograph should be stopped", "Labour is prolonged and intervention or referral is needed", "Labour is progressing normally"]'::jsonb, 2, '✔ Labour is prolonged and intervention or referral is needed: The action line is 4 hours to the right of the alert line.

Why the other options are wrong:
✘ Labour is progressing normally: Normal labour stays on or left of the alert line.
✘ The baby must be delivered by vacuum at once: The cause must be assessed; action may vary.
✘ The partograph should be stopped: Recording continues.'),
('Midwifery · Labour & Delivery', '"M" recorded for liquor on the partograph means:', '["Meconium-stained liquor", "Membranes intact", "Moulding", "Maternal fever"]'::jsonb, 0, '✔ Meconium-stained liquor: It may indicate fetal distress; monitor closely.

Why the other options are wrong:
✘ Membranes intact: That is "I".
✘ Moulding: Moulding is recorded separately (0, +, ++, +++).
✘ Maternal fever: Not the meaning.'),
('Midwifery · Labour & Delivery', 'The cardinal movements of labour begin with:', '["Expulsion", "External rotation", "Descent and flexion, followed by internal rotation", "Restitution"]'::jsonb, 2, '✔ Descent and flexion, followed by internal rotation: Then extension, restitution, external rotation and expulsion.

Why the other options are wrong:
✘ External rotation: Comes after the head is born.
✘ Restitution: Comes after extension.
✘ Expulsion: The final movement.'),
('Midwifery · Labour & Delivery', 'Active management of the third stage of labour includes:', '["Waiting 2 hours for the placenta without drugs", "Giving ergometrine before the baby is born", "Oxytocin 10 IU IM within 1 minute of birth, controlled cord traction and uterine massage", "Fundal pressure to push out the placenta"]'::jsonb, 2, '✔ Oxytocin 10 IU IM within 1 minute of birth, controlled cord traction and uterine massage: This reduces postpartum haemorrhage.

Why the other options are wrong:
✘ Waiting 2 hours for the placenta without drugs: That is expectant management with higher PPH risk.
✘ Fundal pressure to push out the placenta: Dangerous: can invert the uterus.
✘ Giving ergometrine before the baby is born: Dangerous; could trap the baby.'),
('Midwifery · Labour & Delivery', 'Before giving oxytocin in the third stage, the midwife must:', '["Clamp the cord immediately in all cases", "Exclude a second baby by palpating the abdomen", "Wait for the placenta to deliver", "Give an enema"]'::jsonb, 1, '✔ Exclude a second baby by palpating the abdomen: Oxytocin could trap an undiagnosed twin.

Why the other options are wrong:
✘ Wait for the placenta to deliver: Oxytocin is given before.
✘ Clamp the cord immediately in all cases: Delayed clamping is preferred.
✘ Give an enema: Not needed.'),
('Midwifery · Labour & Delivery', 'A tear involving the anal sphincter is a:', '["Fourth-degree tear", "Second-degree tear", "First-degree tear", "Third-degree tear"]'::jsonb, 3, '✔ Third-degree tear: 1st: skin; 2nd: perineal muscles; 3rd: anal sphincter; 4th: rectal mucosa too.

Why the other options are wrong:
✘ First-degree tear: Skin/mucosa only.
✘ Second-degree tear: Perineal muscles.
✘ Fourth-degree tear: Includes the rectal mucosa.'),
('Midwifery · Labour & Delivery', 'Delayed cord clamping (1–3 minutes) in a well baby:', '["Causes postpartum haemorrhage", "Improves the baby''s iron stores", "Is harmful to all babies", "Must be done for 30 minutes"]'::jsonb, 1, '✔ Improves the baby''s iron stores: More placental blood transfers to the baby.

Why the other options are wrong:
✘ Causes postpartum haemorrhage: It does not increase PPH.
✘ Is harmful to all babies: It is recommended for well babies.
✘ Must be done for 30 minutes: 1–3 minutes is recommended.'),
('Midwifery · Puerperium & Breastfeeding', 'The puerperium lasts about:', '["6 months", "6 days", "6 weeks after delivery", "24 hours"]'::jsonb, 2, '✔ 6 weeks after delivery: The reproductive organs return to the non-pregnant state.

Why the other options are wrong:
✘ 6 days: Too short.
✘ 6 months: Too long.
✘ 24 hours: Too short.'),
('Midwifery · Puerperium & Breastfeeding', 'Lochia rubra lasts about:', '["Days 1–3", "Only on the day of delivery", "Days 10–20", "6 weeks"]'::jsonb, 0, '✔ Days 1–3: Then lochia serosa (to about day 10) and lochia alba (to about 6 weeks).

Why the other options are wrong:
✘ 6 weeks: That is the end of lochia alba.
✘ Days 10–20: Not rubra.
✘ Only on the day of delivery: Lasts about 3 days.'),
('Midwifery · Puerperium & Breastfeeding', 'Offensive lochia with fever after delivery suggests:', '["Puerperal infection", "Postnatal blues", "Normal involution", "Breast engorgement"]'::jsonb, 0, '✔ Puerperal infection: Needs antibiotics, fluids and assessment for retained products.

Why the other options are wrong:
✘ Normal involution: Normal lochia is not offensive.
✘ Breast engorgement: Breast problems do not affect lochia.
✘ Postnatal blues: Not related.'),
('Midwifery · Puerperium & Breastfeeding', 'After delivery, the fundus usually descends about:', '["5 cm per day", "It does not change for 6 weeks", "It rises daily", "1 cm (one finger-breadth) per day"]'::jsonb, 3, '✔ 1 cm (one finger-breadth) per day: It is no longer palpable abdominally by about day 10–14.

Why the other options are wrong:
✘ 5 cm per day: Too fast.
✘ It rises daily: It descends (involution).
✘ It does not change for 6 weeks: It descends steadily.'),
('Midwifery · Puerperium & Breastfeeding', 'A sign of good attachment at the breast is:', '["The baby''s chin touches the breast with more areola visible above the mouth than below", "The baby sucks only the nipple", "Clicking sounds during feeding", "The cheeks are sucked in"]'::jsonb, 0, '✔ The baby''s chin touches the breast with more areola visible above the mouth than below: The mouth is wide open and the lower lip turned out.

Why the other options are wrong:
✘ The baby sucks only the nipple: Causes sore nipples and poor milk transfer.
✘ Clicking sounds during feeding: Suggests poor attachment.
✘ The cheeks are sucked in: Suggests poor attachment.'),
('Midwifery · Puerperium & Breastfeeding', 'Colostrum is valuable because it:', '["Causes jaundice", "Is rich in antibodies and protects the newborn from infection", "Contains no protein", "Should be discarded"]'::jsonb, 1, '✔ Is rich in antibodies and protects the newborn from infection: It is the baby''s "first immunisation".

Why the other options are wrong:
✘ Should be discarded: It should be given.
✘ Contains no protein: It is rich in protein.
✘ Causes jaundice: It helps clear meconium and bilirubin.'),
('Midwifery · Puerperium & Breastfeeding', 'A breastfeeding mother with mastitis should be advised to:', '["Give formula only from now on", "Continue breastfeeding from the affected breast and take prescribed antibiotics", "Stop breastfeeding completely", "Apply ice and avoid feeding"]'::jsonb, 1, '✔ Continue breastfeeding from the affected breast and take prescribed antibiotics: Emptying the breast helps recovery; milk is safe for the baby.

Why the other options are wrong:
✘ Stop breastfeeding completely: Stasis worsens mastitis.
✘ Apply ice and avoid feeding: Not correct.
✘ Give formula only from now on: Unnecessary.'),
('Midwifery · Puerperium & Breastfeeding', 'Postnatal "blues" typically:', '["Occur around days 3–5 and pass within about 2 weeks", "Last for a year", "Never occur", "Include hallucinations"]'::jsonb, 0, '✔ Occur around days 3–5 and pass within about 2 weeks: Persistent low mood suggests postnatal depression.

Why the other options are wrong:
✘ Last for a year: That suggests depression.
✘ Include hallucinations: That suggests puerperal psychosis, an emergency.
✘ Never occur: They are common.'),
('Midwifery · Care of the Newborn', 'The first step in caring for a newborn who is not crying at birth is to:', '["Suction deeply for 2 minutes", "Hold the baby upside down and slap the back", "Give oxygen through a nasal tube immediately", "Dry thoroughly and keep warm while stimulating"]'::jsonb, 3, '✔ Dry thoroughly and keep warm while stimulating: Drying stimulates breathing; many babies need no more.

Why the other options are wrong:
✘ Hold the baby upside down and slap the back: Harmful and outdated.
✘ Suction deeply for 2 minutes: Routine deep suction is harmful.
✘ Give oxygen through a nasal tube immediately: Ventilation, not oxygen alone, is needed if not breathing.'),
('Midwifery · Care of the Newborn', 'In Helping Babies Breathe, ventilation should begin within:', '["The golden minute after birth", "30 seconds before birth", "5 minutes", "10 minutes"]'::jsonb, 0, '✔ The golden minute after birth: Starting ventilation early reduces death and brain injury.

Why the other options are wrong:
✘ 5 minutes: Too late.
✘ 10 minutes: Far too late.
✘ 30 seconds before birth: Not possible.'),
('Midwifery · Care of the Newborn', 'The ventilation rate for a newborn with bag and mask is:', '["5 breaths per minute", "100 breaths per minute", "12 breaths per minute", "About 40 breaths per minute"]'::jsonb, 3, '✔ About 40 breaths per minute: Watch for chest rise with each breath.

Why the other options are wrong:
✘ 12 breaths per minute: The adult rate.
✘ 100 breaths per minute: Far too fast.
✘ 5 breaths per minute: Far too slow.'),
('Midwifery · Care of the Newborn', 'Normal birth weight is:', '["2.5–4 kg", "1–2 kg", "5–6 kg", "0.5–1 kg"]'::jsonb, 0, '✔ 2.5–4 kg: Below 2.5 kg is low birth weight.

Why the other options are wrong:
✘ 1–2 kg: Low birth weight.
✘ 5–6 kg: Macrosomia.
✘ 0.5–1 kg: Extremely low birth weight.'),
('Midwifery · Care of the Newborn', 'Jaundice appearing in the first 24 hours of life is:', '["Always physiological", "Treated by stopping breastfeeding", "Not important", "Pathological and needs urgent assessment"]'::jsonb, 3, '✔ Pathological and needs urgent assessment: Often due to haemolysis (ABO or Rh incompatibility); physiological jaundice starts after 24 hours.

Why the other options are wrong:
✘ Always physiological: Early jaundice is never assumed normal.
✘ Treated by stopping breastfeeding: Breastfeeding should continue.
✘ Not important: It can cause kernicterus.'),
('Midwifery · Care of the Newborn', 'Vitamin K is given to newborns to prevent:', '["Neonatal sepsis", "Jaundice", "Hypoglycaemia", "Haemorrhagic disease of the newborn"]'::jsonb, 3, '✔ Haemorrhagic disease of the newborn: Newborns have low vitamin K stores.

Why the other options are wrong:
✘ Jaundice: Not prevented by vitamin K.
✘ Hypoglycaemia: Not related.
✘ Neonatal sepsis: Not related.'),
('Midwifery · Care of the Newborn', 'Kangaroo mother care involves:', '["Feeding formula only", "Separating mother and baby", "Continuous skin-to-skin contact with the baby upright on the mother''s chest, with frequent breastfeeding", "Keeping the baby in a cold room"]'::jsonb, 2, '✔ Continuous skin-to-skin contact with the baby upright on the mother''s chest, with frequent breastfeeding: It keeps stable low birth weight babies warm and improves survival.

Why the other options are wrong:
✘ Keeping the baby in a cold room: Babies need warmth.
✘ Feeding formula only: Breastfeeding is encouraged.
✘ Separating mother and baby: The opposite.'),
('Midwifery · Care of the Newborn', 'Signs of neonatal sepsis include:', '["Passing meconium in the first day", "Pink colour and active movements", "Vigorous crying and good feeding", "Poor feeding, lethargy, temperature instability and fast breathing"]'::jsonb, 3, '✔ Poor feeding, lethargy, temperature instability and fast breathing: Any of these needs urgent assessment and antibiotics.

Why the other options are wrong:
✘ Vigorous crying and good feeding: Signs of health.
✘ Pink colour and active movements: Normal.
✘ Passing meconium in the first day: Normal.'),
('Midwifery · Care of the Newborn', 'Ophthalmia neonatorum is:', '["Eye infection with discharge in the first 28 days, often from gonococcus or chlamydia", "Jaundice of the eyes", "A congenital cataract", "Normal tearing"]'::jsonb, 0, '✔ Eye infection with discharge in the first 28 days, often from gonococcus or chlamydia: Prevented by eye prophylaxis and treating maternal infection.

Why the other options are wrong:
✘ Normal tearing: Not an infection.
✘ A congenital cataract: Different condition.
✘ Jaundice of the eyes: That is scleral icterus.'),
('Midwifery · Complications of Pregnancy', 'In a threatened abortion:', '["There is bleeding but the cervical os is closed and the pregnancy may continue", "The cervix is open and products are passing", "The fetus is dead but retained", "All products have been passed"]'::jsonb, 0, '✔ There is bleeding but the cervical os is closed and the pregnancy may continue: Rest and follow-up; an open os means inevitable abortion.

Why the other options are wrong:
✘ The cervix is open and products are passing: That is inevitable or incomplete abortion.
✘ All products have been passed: That is complete abortion.
✘ The fetus is dead but retained: That is missed abortion.'),
('Midwifery · Complications of Pregnancy', 'Painless, bright red, recurrent vaginal bleeding in the third trimester suggests:', '["Normal show", "Cervical cancer only", "Placental abruption", "Placenta praevia"]'::jsonb, 3, '✔ Placenta praevia: The placenta lies in the lower segment; vaginal examination is contraindicated.

Why the other options are wrong:
✘ Placental abruption: Usually painful with a hard, tender uterus.
✘ Normal show: Show is small, blood-stained mucus.
✘ Cervical cancer only: Unlikely in this pattern.'),
('Midwifery · Complications of Pregnancy', 'In suspected placenta praevia, the midwife must NOT:', '["Check maternal pulse and BP", "Refer to a hospital with theatre facilities", "Set up an IV line", "Perform a digital vaginal examination"]'::jsonb, 3, '✔ Perform a digital vaginal examination: It may provoke torrential bleeding.

Why the other options are wrong:
✘ Check maternal pulse and BP: Essential.
✘ Set up an IV line: Essential.
✘ Refer to a hospital with theatre facilities: Essential.'),
('Midwifery · Complications of Pregnancy', 'Placental abruption typically presents with:', '["No effect on the fetus", "Painless bright red bleeding", "A soft non-tender uterus", "Abdominal pain, a hard tender uterus and shock out of proportion to visible bleeding"]'::jsonb, 3, '✔ Abdominal pain, a hard tender uterus and shock out of proportion to visible bleeding: Bleeding may be concealed behind the placenta; DIC can occur.

Why the other options are wrong:
✘ Painless bright red bleeding: Suggests praevia.
✘ A soft non-tender uterus: Suggests praevia.
✘ No effect on the fetus: Fetal distress or death is common.'),
('Midwifery · Complications of Pregnancy', 'Pre-eclampsia is defined as:', '["Convulsions in pregnancy", "Hypertension (≥ 140/90) after 20 weeks with proteinuria or organ involvement", "Low blood pressure in pregnancy", "Hypertension before 20 weeks"]'::jsonb, 1, '✔ Hypertension (≥ 140/90) after 20 weeks with proteinuria or organ involvement: It can progress to eclampsia, HELLP and placental problems.

Why the other options are wrong:
✘ Hypertension before 20 weeks: Suggests chronic hypertension.
✘ Convulsions in pregnancy: That is eclampsia.
✘ Low blood pressure in pregnancy: Not pre-eclampsia.'),
('Midwifery · Complications of Pregnancy', 'The drug of choice to prevent and treat eclamptic fits is:', '["Magnesium sulphate", "Oxytocin", "Diazepam", "Paracetamol"]'::jsonb, 0, '✔ Magnesium sulphate: It is more effective than diazepam or phenytoin.

Why the other options are wrong:
✘ Diazepam: Less effective than magnesium sulphate.
✘ Oxytocin: Contracts the uterus.
✘ Paracetamol: No anticonvulsant effect.'),
('Midwifery · Complications of Pregnancy', 'Before each maintenance dose of magnesium sulphate, the midwife checks that:', '["The woman is asleep", "Knee reflexes are present, respiratory rate is at least 16/min and urine output is at least 30 ml/h", "Blood glucose is high", "The fetal heart is above 180"]'::jsonb, 1, '✔ Knee reflexes are present, respiratory rate is at least 16/min and urine output is at least 30 ml/h: Loss of reflexes and slow breathing signal toxicity.

Why the other options are wrong:
✘ The woman is asleep: Not a safety check.
✘ Blood glucose is high: Not relevant.
✘ The fetal heart is above 180: Not the check.'),
('Midwifery · Complications of Pregnancy', 'Anaemia in pregnancy is defined (WHO) as haemoglobin below:', '["13 g/dl", "15 g/dl", "8 g/dl only", "11 g/dl"]'::jsonb, 3, '✔ 11 g/dl: Prevent with iron, folic acid, deworming and malaria prevention.

Why the other options are wrong:
✘ 15 g/dl: Normal level.
✘ 8 g/dl only: That is severe anaemia.
✘ 13 g/dl: Within normal range.'),
('Midwifery · Complications of Pregnancy', 'A rhesus-negative mother who delivers a rhesus-positive baby should receive anti-D within:', '["2 weeks", "1 year", "72 hours of delivery", "It is never needed"]'::jsonb, 2, '✔ 72 hours of delivery: It prevents her forming antibodies that would harm future babies.

Why the other options are wrong:
✘ 2 weeks: Too late.
✘ 1 year: Far too late.
✘ It is never needed: It is needed.'),
('Midwifery · Complications of Pregnancy', 'For PMTCT, an HIV-positive pregnant woman should:', '["Stop all treatment during pregnancy", "Avoid antenatal care", "Never breastfeed under any circumstances", "Take lifelong antiretroviral therapy, with infant prophylaxis after birth"]'::jsonb, 3, '✔ Take lifelong antiretroviral therapy, with infant prophylaxis after birth: This greatly reduces transmission to the baby.

Why the other options are wrong:
✘ Stop all treatment during pregnancy: Increases transmission.
✘ Avoid antenatal care: Care is essential.
✘ Never breastfeed under any circumstances: Feeding is counselled; breastfeeding on ART may be advised.'),
('Midwifery · Complications of Pregnancy', 'Hyperemesis gravidarum is:', '["Severe persistent vomiting in pregnancy causing dehydration and weight loss", "Normal mild morning sickness", "Diarrhoea in pregnancy", "Heartburn in late pregnancy"]'::jsonb, 0, '✔ Severe persistent vomiting in pregnancy causing dehydration and weight loss: Needs IV fluids, antiemetics and electrolyte correction.

Why the other options are wrong:
✘ Normal mild morning sickness: Mild nausea is normal; hyperemesis is severe.
✘ Heartburn in late pregnancy: Different condition.
✘ Diarrhoea in pregnancy: Different condition.'),
('Midwifery · Complications of Pregnancy', 'A uterus larger than dates with grape-like vesicles passed vaginally suggests:', '["Twin pregnancy only", "Ectopic pregnancy", "Hydatidiform mole", "Placenta praevia"]'::jsonb, 2, '✔ Hydatidiform mole: Abnormal trophoblast; very high hCG; treated by suction evacuation and hCG follow-up.

Why the other options are wrong:
✘ Twin pregnancy only: Twins are larger than dates but do not pass vesicles.
✘ Placenta praevia: Not related.
✘ Ectopic pregnancy: Ectopic is outside the uterus.'),
('Midwifery · Obstetric Emergencies', 'Primary postpartum haemorrhage after vaginal birth is blood loss of:', '["Any bleeding at all", "500 ml after 6 weeks", "100 ml within 24 hours", "500 ml or more within 24 hours"]'::jsonb, 3, '✔ 500 ml or more within 24 hours: 1000 ml or more after caesarean section.

Why the other options are wrong:
✘ 100 ml within 24 hours: Normal loss.
✘ 500 ml after 6 weeks: Secondary PPH occurs between 24 hours and 6 weeks.
✘ Any bleeding at all: Some bleeding is normal.'),
('Midwifery · Obstetric Emergencies', 'The commonest cause of postpartum haemorrhage is:', '["Vaginal tears always", "Clotting disorders", "Retained placenta always", "Uterine atony (poor tone)"]'::jsonb, 3, '✔ Uterine atony (poor tone): The first action is to rub up the uterus and give oxytocics.

Why the other options are wrong:
✘ Clotting disorders: Less common.
✘ Retained placenta always: A cause, but less common than atony.
✘ Vaginal tears always: Trauma is a cause but less common.'),
('Midwifery · Obstetric Emergencies', 'The first action for PPH due to a soft uterus is to:', '["Lie her flat and wait", "Call for help and massage the uterus (rub up a contraction)", "Give the woman something to eat", "Perform a vaginal examination for 10 minutes"]'::jsonb, 1, '✔ Call for help and massage the uterus (rub up a contraction): Then oxytocics, empty the bladder, IV fluids and find the cause.

Why the other options are wrong:
✘ Give the woman something to eat: Not appropriate.
✘ Lie her flat and wait: Delay is dangerous.
✘ Perform a vaginal examination for 10 minutes: Uterine massage comes first.'),
('Midwifery · Obstetric Emergencies', 'Tranexamic acid for PPH should be given:', '["Orally after 24 hours", "1 g IV within 3 hours of birth", "Only after hysterectomy", "Never in PPH"]'::jsonb, 1, '✔ 1 g IV within 3 hours of birth: Earlier treatment reduces deaths from bleeding.

Why the other options are wrong:
✘ Orally after 24 hours: Too late and wrong route.
✘ Only after hysterectomy: Too late.
✘ Never in PPH: It is recommended.'),
('Midwifery · Obstetric Emergencies', 'Ergometrine should be avoided in a woman with:', '["Anaemia", "A first pregnancy", "Pre-eclampsia or hypertension", "Breastfeeding plans"]'::jsonb, 2, '✔ Pre-eclampsia or hypertension: It causes vasoconstriction and can raise BP dangerously.

Why the other options are wrong:
✘ Anaemia: Not a contraindication.
✘ Breastfeeding plans: Not the main contraindication.
✘ A first pregnancy: Not a contraindication.'),
('Midwifery · Obstetric Emergencies', 'When the umbilical cord prolapses, the midwife should immediately:', '["Call for help and relieve pressure on the cord (knee-chest position, push the presenting part up)", "Push the cord back into the uterus forcefully", "Ask the mother to push hard immediately in all cases", "Wait to see if it returns"]'::jsonb, 0, '✔ Call for help and relieve pressure on the cord (knee-chest position, push the presenting part up): Then arrange urgent delivery.

Why the other options are wrong:
✘ Push the cord back into the uterus forcefully: Handling causes spasm and does not solve the problem.
✘ Ask the mother to push hard immediately in all cases: Only if fully dilated and delivery imminent.
✘ Wait to see if it returns: Delay causes fetal death.'),
('Midwifery · Obstetric Emergencies', 'The first manoeuvre for shoulder dystocia is usually:', '["Fundal pressure", "Pulling hard on the baby''s head", "McRoberts manoeuvre with suprapubic pressure", "Caesarean without trying manoeuvres"]'::jsonb, 2, '✔ McRoberts manoeuvre with suprapubic pressure: Flexing the mother''s legs widens the pelvic outlet.

Why the other options are wrong:
✘ Fundal pressure: Fundal pressure worsens impaction and can rupture the uterus.
✘ Pulling hard on the baby''s head: Causes brachial plexus injury.
✘ Caesarean without trying manoeuvres: Manoeuvres are tried first.'),
('Midwifery · Obstetric Emergencies', 'Signs of obstructed labour include:', '["Engaged head with 1 cm/hour dilatation", "Severe moulding, a large caput, Bandl''s ring and maternal exhaustion", "Steady progress on the partograph", "Soft relaxed uterus between contractions with good descent"]'::jsonb, 1, '✔ Severe moulding, a large caput, Bandl''s ring and maternal exhaustion: Urgent referral is needed to prevent uterine rupture and fistula.

Why the other options are wrong:
✘ Steady progress on the partograph: Normal labour.
✘ Soft relaxed uterus between contractions with good descent: Normal.
✘ Engaged head with 1 cm/hour dilatation: Normal progress.'),
('Midwifery · Obstetric Emergencies', 'A sudden cessation of contractions with severe pain and shock in a labouring woman with a previous caesarean scar suggests:', '["Postnatal blues", "Placenta praevia", "Normal second stage", "Ruptured uterus"]'::jsonb, 3, '✔ Ruptured uterus: Fetal parts may be felt easily; resuscitate and prepare for laparotomy.

Why the other options are wrong:
✘ Normal second stage: Contractions continue in normal labour.
✘ Placenta praevia: Not typical.
✘ Postnatal blues: Not related.'),
('Midwifery · Obstetric Emergencies', 'The placenta is considered retained if it has not delivered:', '["5 minutes after birth", "30 minutes after birth with active management", "6 hours after birth", "24 hours after birth"]'::jsonb, 1, '✔ 30 minutes after birth with active management: Empty the bladder, give oxytocin and arrange manual removal if needed.

Why the other options are wrong:
✘ 5 minutes after birth: Too early.
✘ 6 hours after birth: Too long to wait.
✘ 24 hours after birth: Far too long.'),
('Midwifery · Obstetric Emergencies', 'The 4 Ts of postpartum haemorrhage are:', '["Twins, Toxaemia, Transfusion and Treatment", "Tone, Temperature, Tissue and Time", "Tone, Trauma, Tissue and Thrombin", "Temperature, Tachycardia, Tears and Time"]'::jsonb, 2, '✔ Tone, Trauma, Tissue and Thrombin: They help find the cause.

Why the other options are wrong:
✘ Temperature, Tachycardia, Tears and Time: Not the 4 Ts.
✘ Twins, Toxaemia, Transfusion and Treatment: Not the 4 Ts.
✘ Tone, Temperature, Tissue and Time: Not the 4 Ts.'),
('Midwifery · Obstetric Emergencies', 'A brow presentation at term usually requires:', '["Caesarean section", "Normal vaginal delivery", "Vacuum extraction", "Waiting for labour to progress indefinitely"]'::jsonb, 0, '✔ Caesarean section: The mentovertical diameter (13.5 cm) is too large to pass through the pelvis.

Why the other options are wrong:
✘ Normal vaginal delivery: Usually impossible at term.
✘ Vacuum extraction: Not suitable for brow.
✘ Waiting for labour to progress indefinitely: Obstruction would follow.'),
('Midwifery · Family Planning & Reproductive Health', 'The lactational amenorrhoea method (LAM) is reliable only if:', '["The baby is older than 1 year", "The mother breastfeeds exclusively, her periods have not returned and the baby is under 6 months", "The mother gives occasional formula feeds", "Periods have returned"]'::jsonb, 1, '✔ The mother breastfeeds exclusively, her periods have not returned and the baby is under 6 months: If any condition changes, another method is needed.

Why the other options are wrong:
✘ The mother gives occasional formula feeds: Reduces effectiveness.
✘ The baby is older than 1 year: Not reliable then.
✘ Periods have returned: Ovulation may have resumed.'),
('Midwifery · Family Planning & Reproductive Health', 'The combined oral contraceptive pill is NOT suitable for:', '["A woman with acne", "A healthy non-smoking woman aged 25", "A woman wanting regular periods", "A breastfeeding woman less than 6 months after birth"]'::jsonb, 3, '✔ A breastfeeding woman less than 6 months after birth: Oestrogen can reduce milk supply; progestogen-only methods are preferred.

Why the other options are wrong:
✘ A healthy non-smoking woman aged 25: A suitable candidate.
✘ A woman wanting regular periods: The pill may help.
✘ A woman with acne: The pill may help acne.'),
('Midwifery · Family Planning & Reproductive Health', 'Emergency contraceptive pills (levonorgestrel) should be taken:', '["Two weeks after intercourse", "Daily as regular contraception", "As soon as possible within 72 hours of unprotected intercourse", "Only after a missed period"]'::jsonb, 2, '✔ As soon as possible within 72 hours of unprotected intercourse: The sooner, the more effective.

Why the other options are wrong:
✘ Only after a missed period: Too late; that suggests pregnancy.
✘ Two weeks after intercourse: Too late.
✘ Daily as regular contraception: Not designed for regular use.'),
('Midwifery · Family Planning & Reproductive Health', 'A copper IUD can also be used as emergency contraception if inserted within:', '["5 days of unprotected intercourse", "It cannot be used as emergency contraception", "5 weeks", "5 hours only"]'::jsonb, 0, '✔ 5 days of unprotected intercourse: It is the most effective emergency method.

Why the other options are wrong:
✘ 5 hours only: It works up to 5 days.
✘ 5 weeks: Too late.
✘ It cannot be used as emergency contraception: It can.'),
('Midwifery · Family Planning & Reproductive Health', 'Which method also protects against sexually transmitted infections?', '["Injectable contraception", "Copper IUD", "Condoms", "Implant"]'::jsonb, 2, '✔ Condoms: Barrier methods reduce transmission of HIV and other STIs.

Why the other options are wrong:
✘ Copper IUD: No STI protection.
✘ Injectable contraception: No STI protection.
✘ Implant: No STI protection.'),
('Midwifery · Family Planning & Reproductive Health', 'GATHER in family planning counselling stands for:', '["Gather, Analyse, Tell, Help, End, Repeat", "Greet, Ask, Tell, Help, Explain, Return", "Group, Advise, Test, Hold, Educate, Record", "Give, Assess, Treat, Heal, Evaluate, Refer"]'::jsonb, 1, '✔ Greet, Ask, Tell, Help, Explain, Return: A structured approach to counselling clients.

Why the other options are wrong:
✘ Give, Assess, Treat, Heal, Evaluate, Refer: Not the acronym.
✘ Group, Advise, Test, Hold, Educate, Record: Not the acronym.
✘ Gather, Analyse, Tell, Help, End, Repeat: Not the acronym.'),
('Midwifery · Family Planning & Reproductive Health', 'Infertility is defined as failure to conceive after:', '["1 year of regular unprotected intercourse", "One miscarriage", "10 years", "1 month"]'::jsonb, 0, '✔ 1 year of regular unprotected intercourse: Both partners should be investigated.

Why the other options are wrong:
✘ 1 month: Too short.
✘ 10 years: Too long.
✘ One miscarriage: Not the definition.'),
('Midwifery · Drugs in Midwifery', 'The dose of oxytocin for active management of the third stage is:', '["1 IU orally", "100 IU IV push", "10 mg IM", "10 IU intramuscularly within 1 minute of birth"]'::jsonb, 3, '✔ 10 IU intramuscularly within 1 minute of birth: It reduces PPH.

Why the other options are wrong:
✘ 100 IU IV push: Dangerous overdose and wrong route.
✘ 1 IU orally: Oxytocin is not given orally.
✘ 10 mg IM: Oxytocin is measured in units.'),
('Midwifery · Drugs in Midwifery', 'The antidote to magnesium sulphate toxicity is:', '["Vitamin K", "Naloxone", "Atropine", "Calcium gluconate 10%, 10 ml slowly IV"]'::jsonb, 3, '✔ Calcium gluconate 10%, 10 ml slowly IV: Calcium reverses magnesium''s effects on muscles and breathing.

Why the other options are wrong:
✘ Naloxone: Reverses opioids.
✘ Vitamin K: Reverses warfarin.
✘ Atropine: Treats bradycardia.'),
('Midwifery · Drugs in Midwifery', 'Which antihypertensive is contraindicated in pregnancy?', '["ACE inhibitors (e.g. lisinopril)", "Labetalol", "Nifedipine", "Methyldopa"]'::jsonb, 0, '✔ ACE inhibitors (e.g. lisinopril): They harm fetal kidneys and development.

Why the other options are wrong:
✘ Methyldopa: Safe and commonly used.
✘ Nifedipine: Used in pregnancy.
✘ Labetalol: Used in pregnancy.'),
('Midwifery · Drugs in Midwifery', 'Dexamethasone is given to a woman in preterm labour at 24–34 weeks to:', '["Treat malaria", "Stop contractions permanently", "Increase breast milk", "Mature the fetal lungs"]'::jsonb, 3, '✔ Mature the fetal lungs: It reduces respiratory distress syndrome and newborn deaths.

Why the other options are wrong:
✘ Stop contractions permanently: It does not stop labour.
✘ Treat malaria: Not an antimalarial.
✘ Increase breast milk: Not its purpose.'),
('Midwifery · Drugs in Midwifery', 'Misoprostol for PPH is given at a dose of about:', '["6 grams", "60 milligrams IV", "6 micrograms", "600–800 micrograms"]'::jsonb, 3, '✔ 600–800 micrograms: Given orally or sublingually when oxytocin is unavailable or as added treatment.

Why the other options are wrong:
✘ 6 grams: Far too high.
✘ 6 micrograms: Far too low.
✘ 60 milligrams IV: Wrong dose and route.'),
('Midwifery · Drugs in Midwifery', 'Iron tablets in pregnancy commonly cause:', '["Weight loss", "Blue skin", "Black stools and constipation", "Red urine"]'::jsonb, 2, '✔ Black stools and constipation: Warn the woman so she continues taking them; vitamin C helps absorption.

Why the other options are wrong:
✘ Red urine: Not typical.
✘ Blue skin: Not typical.
✘ Weight loss: Not typical.'),
('Midwifery · Professional Practice', 'The commonest cause of maternal death in Nigeria is:', '["Breast engorgement", "Haemorrhage, especially postpartum haemorrhage", "Malaria in all cases", "Twins"]'::jsonb, 1, '✔ Haemorrhage, especially postpartum haemorrhage: Followed by hypertensive disorders, sepsis, unsafe abortion and obstructed labour.

Why the other options are wrong:
✘ Malaria in all cases: A contributor, not the commonest direct cause.
✘ Breast engorgement: Not a cause of death.
✘ Twins: Not a direct cause.'),
('Midwifery · Professional Practice', 'The "three delays" model explains maternal deaths as delays in:', '["Booking, scanning and delivering", "Paying, travelling and waiting for relatives", "Deciding to seek care, reaching a facility and receiving care at the facility", "Eating, sleeping and resting"]'::jsonb, 2, '✔ Deciding to seek care, reaching a facility and receiving care at the facility: Each delay can be targeted to save lives.

Why the other options are wrong:
✘ Booking, scanning and delivering: Not the model.
✘ Eating, sleeping and resting: Not the model.
✘ Paying, travelling and waiting for relatives: Not the model.'),
('Midwifery · Professional Practice', 'Respectful maternity care includes:', '["Procedures without consent", "Shouting at women to push harder", "Privacy, consent, dignity and a companion of choice in labour", "Detaining women who cannot pay"]'::jsonb, 2, '✔ Privacy, consent, dignity and a companion of choice in labour: Women must be free from abuse and detention.

Why the other options are wrong:
✘ Shouting at women to push harder: Disrespectful.
✘ Detaining women who cannot pay: A violation of rights.
✘ Procedures without consent: Not acceptable.'),
('Midwifery · Professional Practice', 'A maternal death is death during pregnancy or within:', '["7 days of delivery only", "42 days of the end of pregnancy, from pregnancy-related causes", "1 year after birth", "24 hours of delivery only"]'::jsonb, 1, '✔ 42 days of the end of pregnancy, from pregnancy-related causes: Accidental causes are excluded.

Why the other options are wrong:
✘ 1 year after birth: That is late maternal death.
✘ 24 hours of delivery only: Too narrow.
✘ 7 days of delivery only: Too narrow.'),
('GNS 315 · Emergency & Disaster Nursing', 'Triage in a mass casualty incident means:', '["Sorting casualties by urgency to give the greatest good to the greatest number", "Treating patients in order of arrival", "Treating only the most famous people first", "Transferring everyone at once"]'::jsonb, 0, '✔ Sorting casualties by urgency to give the greatest good to the greatest number: Victims are tagged (e.g. red immediate, yellow delayed, green minor, black dead/expectant).

Why the other options are wrong:
✘ Treating patients in order of arrival: Not effective in disasters.
✘ Treating only the most famous people first: Not ethical triage.
✘ Transferring everyone at once: Overwhelms hospitals.'),
('GNS 315 · Emergency & Disaster Nursing', 'In START triage, a casualty who can walk is usually tagged:', '["Black (expectant)", "Yellow (delayed)", "Green (minor)", "Red (immediate)"]'::jsonb, 2, '✔ Green (minor): Walking wounded can wait.

Why the other options are wrong:
✘ Red (immediate): Red is for life-threatening but salvageable problems.
✘ Black (expectant): Black is dead or not expected to survive.
✘ Yellow (delayed): Yellow is for serious but stable injuries.'),
('GNS 315 · Emergency & Disaster Nursing', 'The first priority in managing any emergency patient is:', '["Airway with cervical spine protection", "Cleaning wounds", "Treating the most painful injury", "Taking a full history"]'::jsonb, 0, '✔ Airway with cervical spine protection: ABCDE: airway, breathing, circulation, disability, exposure.

Why the other options are wrong:
✘ Taking a full history: Comes after stabilisation.
✘ Treating the most painful injury: Life threats come first.
✘ Cleaning wounds: Not the first priority.'),
('GNS 315 · Emergency & Disaster Nursing', 'In adult CPR, chest compressions are given at a rate of:', '["100–120 per minute, depth 5–6 cm, ratio 30:2", "60 per minute", "200 per minute", "15:2 for adults with one rescuer"]'::jsonb, 0, '✔ 100–120 per minute, depth 5–6 cm, ratio 30:2: Allow full recoil and minimise interruptions.

Why the other options are wrong:
✘ 60 per minute: Too slow.
✘ 200 per minute: Too fast.
✘ 15:2 for adults with one rescuer: Adults use 30:2.'),
('GNS 315 · Emergency & Disaster Nursing', 'An automated external defibrillator (AED) is used to:', '["Analyse the heart rhythm and deliver a shock for ventricular fibrillation or pulseless VT", "Give oxygen", "Treat asystole with shocks", "Measure blood pressure"]'::jsonb, 0, '✔ Analyse the heart rhythm and deliver a shock for ventricular fibrillation or pulseless VT: Early defibrillation greatly improves survival.

Why the other options are wrong:
✘ Measure blood pressure: Not its purpose.
✘ Give oxygen: Not its purpose.
✘ Treat asystole with shocks: Asystole is not shockable.'),
('GNS 315 · Emergency & Disaster Nursing', 'Disaster preparedness includes:', '["Planning, training, stockpiling supplies and drills before a disaster occurs", "Ignoring early warnings", "Only rebuilding after the event", "Waiting until the disaster to plan"]'::jsonb, 0, '✔ Planning, training, stockpiling supplies and drills before a disaster occurs: Preparedness reduces deaths and confusion.

Why the other options are wrong:
✘ Waiting until the disaster to plan: Too late.
✘ Only rebuilding after the event: That is recovery.
✘ Ignoring early warnings: Warnings must be acted on.'),
('GNS 315 · Emergency & Disaster Nursing', 'Psychological first aid after a disaster aims to:', '["Tell survivors to forget what happened", "Force survivors to describe every detail at once", "Provide comfort, safety and practical support, and link survivors to services", "Prescribe sedatives to everyone"]'::jsonb, 2, '✔ Provide comfort, safety and practical support, and link survivors to services: It reduces distress and promotes coping.

Why the other options are wrong:
✘ Force survivors to describe every detail at once: May worsen trauma.
✘ Prescribe sedatives to everyone: Not appropriate.
✘ Tell survivors to forget what happened: Not supportive.');

insert into public.questions (id, topic, source, q, opts, ans_idx, exp, category, category_icon, is_active, is_legacy, programme)
select (select coalesce(max(id), 0) from public.questions) + row_number() over (order by d.n),
       d.category, 'General Nursing & Midwifery Practice Bank', d.q, d.opts, d.ans_idx, d.exp, d.category, '', true, false, 'gen'
  from pn_new d
 where not exists (
   select 1 from public.questions y
    where y.programme = 'gen' and y.q = d.q
 );

-- Study Notes: 14 revision cards.
insert into public.study_notes (banner, bullets, sort_order, programme)
values
('GNS 111–221: FOUNDATION OF NURSING', '["Nursing process: Assessment, Diagnosis, Planning (SMART), Implementation, Evaluation.", "Vital signs: T 36.5–37.5 °C, P 60–100, R 12–20, BP ≈ 120/80, SpO₂ 95–100%.", "Carotid pulse in arrest; apical pulse before digoxin; count respirations unobtrusively for 1 minute.", "Cheyne-Stokes = cycles with apnoea; Kussmaul = deep fast (DKA); orthopnoea = breathless lying flat.", "Turn 2-hourly; pressure ulcer stages 1–4; bed bath clean to dirty.", "Urine ≥ 0.5 ml/kg/h; enema in left lateral; discharge planning starts on admission."]'::jsonb, 1, 'gen'),
('GNS 124: MICROBIOLOGY & INFECTION CONTROL', '["Chain of infection: agent, reservoir, exit, transmission, entry, susceptible host.", "Hand hygiene is the single most important measure (WHO 5 moments).", "Airborne (TB, measles): N95 + single room; droplet; contact (MRSA, diarrhoea).", "Cleaning first → disinfection (most organisms) → sterilisation (all, incl. spores).", "Autoclave 121 °C 15 min or 134 °C 3 min.", "Needlestick: bleed, wash, report, PEP within 72 h; never recap."]'::jsonb, 2, 'gen'),
('GNS 122–320: MEDICAL-SURGICAL NURSING (1)', '["Hypoglycaemia: sudden, sweaty, < 4 mmol/L → 15–20 g fast sugar. DKA: gradual, Kussmaul, fruity breath.", "Heart failure: sit up, O₂, diuretics, daily weight (1 kg ≈ 1 L).", "MI: crushing chest pain > 20 min — aspirin, nitrates, morphine, O₂ if hypoxic.", "Asthma: sit up, salbutamol nebuliser, steroids.", "TB: cough > 2 weeks, night sweats, weight loss; RHZE 2 months then RH 4 months; rifampicin turns urine orange."]'::jsonb, 3, 'gen'),
('GNS 122–320: MEDICAL-SURGICAL NURSING (2)', '["Stroke FAST; swallow test before oral intake.", "Head injury: falling GCS + unequal pupils = danger; head up 30°.", "Fractures: 5 Ps (pain, pallor, pulselessness, paraesthesia, paralysis).", "Sickle cell crisis: fluids, analgesia, warmth, O₂ if hypoxic, treat infection; daily folic acid.", "Post-op bleeding: primary (in theatre), reactionary (< 24 h), secondary (7–10 days, infection).", "CKD: watch potassium; cirrhosis: low salt, girth and weight."]'::jsonb, 4, 'gen'),
('GNS 125–223: PHARMACOLOGY', '["Rights: patient, drug, dose, route, time, documentation (+ reason, response, refuse).", "Dose = want ÷ have × volume. Drops/min = volume × drop factor ÷ minutes (adult set 20 drops/ml).", "Antidotes: heparin → protamine; warfarin → vitamin K; opioids → naloxone; benzodiazepines → flumazenil.", "Gentamicin: ear and kidney toxicity. Metronidazole: no alcohol. Furosemide: low potassium.", "Anaphylaxis: adrenaline 0.5 mg IM (1:1000) in adults.", "Injection angles: IM 90°, SC 45–90°, ID 10–15° bevel up."]'::jsonb, 5, 'gen'),
('GNS 110–220: ANATOMY & PHYSIOLOGY', '["SA node = pacemaker; cardiac output ≈ 5 L/min.", "Nephron = kidney unit; GFR ≈ 125 ml/min; ADH reabsorbs water.", "RBC life 120 days; O− universal donor, AB+ universal recipient.", "Insulin from beta cells; glucagon from alpha cells.", "Diaphragm (phrenic nerve C3–C5) = main breathing muscle.", "206 bones (80 axial, 126 appendicular)."]'::jsonb, 6, 'gen'),
('GNS 123–313: PRIMARY HEALTH CARE & COMMUNITY', '["Alma-Ata 1978: Health for All through PHC.", "Prevention: primary (immunisation), secondary (screening), tertiary (rehabilitation).", "Incidence = new cases; prevalence = all cases. Endemic, epidemic, pandemic.", "Malaria: female Anopheles; ITNs, IPTp, test and treat with ACT.", "Cholera: rice-water stools → ORS/IV fluids. Lassa: Mastomys rats → barrier nursing.", "Boil water at least 1 minute."]'::jsonb, 7, 'gen'),
('GNS 312/321: CHILD HEALTH', '["Birth: BCG (ID, left arm), OPV0, Hep B0. 6, 10, 14 weeks: Penta, OPV, PCV, Rota, IPV. 9 months: measles, yellow fever.", "Exclusive breastfeeding 6 months; continue to 2 years.", "IMCI danger signs: can''t drink/breastfeed, vomits everything, convulsions, lethargic/unconscious → refer.", "Diarrhoea: ORS + zinc 10–14 days.", "MUAC < 11.5 cm = severe acute malnutrition."]'::jsonb, 8, 'gen'),
('GNS 314: MENTAL HEALTH NURSING', '["Hallucination = false perception; delusion = fixed false belief.", "Suicide: ask directly, remove means, never leave a high-risk patient alone.", "Lithium toxicity: coarse tremor, vomiting, confusion.", "Acute dystonia from antipsychotics → anticholinergic (procyclidine).", "Delirium tremens: alcohol withdrawal emergency."]'::jsonb, 9, 'gen'),
('GNS 112/227: NUTRITION & DIETETICS', '["Vit A → night blindness; Vit C → scurvy; Vit D → rickets; Vit K → bleeding; iodine → goitre.", "Kwashiorkor = protein deficiency with oedema; marasmus = energy deficiency.", "Low salt in hypertension and heart failure; controlled protein, low K⁺ in CKD.", "High protein and energy for burns and wounds."]'::jsonb, 10, 'gen'),
('GNS 315: EMERGENCY & DISASTER NURSING', '["ABCDE with cervical spine protection.", "Triage: red immediate, yellow delayed, green walking wounded, black dead/expectant.", "CPR: 100–120/min, 5–6 cm, 30:2; early AED for VF/pulseless VT.", "Preparedness: plans, drills, supplies; psychological first aid after disasters."]'::jsonb, 11, 'gen'),
('GST 310: MANAGEMENT, ETHICS & PROFESSIONAL PRACTICE', '["Ethics: autonomy, beneficence, non-maleficence, justice, veracity, fidelity, confidentiality.", "Consent: informed, voluntary, competent. Negligence: duty, breach, harm, causation.", "NMCN registers and regulates nurses and midwives.", "Management: planning, organising, staffing, directing, controlling. Autocratic style in emergencies.", "Delegation: accountability stays with the delegator. p < 0.05 = significant."]'::jsonb, 12, 'gen'),
('MIDWIFERY: ANATOMY, ANTENATAL CARE & LABOUR', '["Gynaecoid pelvis; inlet widest transverse (13 cm), outlet widest AP (13 cm).", "Flexed vertex: suboccipitobregmatic 9.5 cm; brow mentovertical 13.5 cm (caesarean).", "Naegele: LMP + 7 days − 3 months + 1 year. Fundus at umbilicus ≈ 20–22 weeks. FHR 110–160.", "8 ANC contacts; IPTp-SP from 13 weeks; iron + folic acid; left tilt.", "Active phase ≈ 1 cm/h; action line = intervene. AMTSL: oxytocin 10 IU IM, CCT, uterine massage."]'::jsonb, 13, 'gen'),
('MIDWIFERY: NEWBORN, PUERPERIUM & EMERGENCIES', '["APGAR 7–10 normal; golden minute — ventilate at 40/min if not breathing.", "Jaundice < 24 h = pathological; vitamin K 1 mg IM; kangaroo mother care.", "Lochia rubra (1–3 days), serosa (to ≈ 10), alba (to 6 weeks); fundus falls 1 cm/day.", "PPH ≥ 500 ml: rub up uterus, oxytocin, bladder, TXA 1 g within 3 h; 4 Ts.", "Eclampsia: MgSO₄ (reflexes, RR ≥ 16, urine ≥ 30 ml/h; antidote calcium gluconate). No VE in placenta praevia.", "Cord prolapse: knee-chest, push presenting part up. Shoulder dystocia: McRoberts + suprapubic pressure."]'::jsonb, 14, 'gen')
on conflict (banner) do update
  set bullets = excluded.bullets, sort_order = excluded.sort_order, programme = excluded.programme;

select (select count(*) from public.questions where programme = 'gen' and source = 'General Nursing & Midwifery Practice Bank') as gen_mid_questions,
       (select count(*) from public.study_notes where programme = 'gen') as gen_mid_notes;

commit;
