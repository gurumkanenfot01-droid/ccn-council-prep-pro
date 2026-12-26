-- General Nursing Practice Bank 16: clinical scenarios, drug calculations and General Studies across all courses
-- (98 questions). Each explanation says why the right answer is right and why each wrong option is wrong.
-- Run in the Supabase SQL editor. Safe to run more than once: a question already in that app's bank
-- (same wording) is skipped. All questions go to the General Nursing & Midwifery app (gen);
-- the 'Midwifery · ...' questions are also added to the Midwifery app (mid).
--   GNS 111–221 · Foundation of Nursing: 5
--   GNS 112/227 · Nutrition & Dietetics: 3
--   GNS 122–320 · Medical-Surgical Nursing: 16
--   GNS 123–313 · Primary Health Care & Community Health: 3
--   GNS 124 · Microbiology & Infection Control: 3
--   GNS 125–223 · Pharmacology: 3
--   GNS 312/321 · Child Health: 12
--   GNS 314 · Mental Health Nursing: 4
--   GNS 315 · Emergency & Disaster Nursing: 4
--   GST 110–321 · General Studies: 18
--   GST 310 · Management, Ethics & Professional Practice: 4
--   Midwifery · Antenatal Care: 3
--   Midwifery · Care of the Newborn: 2
--   Midwifery · Complications of Pregnancy: 3
--   Midwifery · Family Planning & Reproductive Health: 3
--   Midwifery · Labour & Delivery: 3
--   Midwifery · Obstetric Emergencies: 6
--   Midwifery · Puerperium & Breastfeeding: 3
set lock_timeout = '10s';
begin;
create temporary table pn_new (n serial, category text, q text, opts jsonb, ans_idx int, exp text) on commit drop;
insert into pn_new (category, q, opts, ans_idx, exp) values
('GST 110–321 · General Studies', 'The median of 4, 9, 2, 7 and 5 is', '["5", "7", "9", "5.4"]'::jsonb, 0, '✔ 5: Arrange in order (2, 4, 5, 7, 9) and take the middle value; with an even number of values, the median is the average of the two middle values.

Why the other options are wrong:
✘ 7: 7 is the fourth value after ordering, not the middle one.
✘ 5.4: 5.4 is the mean (27 ÷ 5), not the median.
✘ 9: 9 is the largest value.'),
('GST 110–321 · General Studies', 'The mode of 3, 6, 6, 8, 9, 6 and 3 is', '["6", "3", "9", "41"]'::jsonb, 0, '✔ 6: The mode is the value that occurs most often; 6 appears three times. A data set can have more than one mode or none.

Why the other options are wrong:
✘ 3: 3 appears only twice.
✘ 9: 9 appears once.
✘ 41: 41 is the sum of the values.'),
('GST 110–321 · General Studies', 'A study that follows a group of smokers and non-smokers forward in time to see who develops lung cancer is a', '["Case-control study", "Cohort (prospective) study", "Randomised controlled trial", "Cross-sectional survey"]'::jsonb, 1, '✔ Cohort (prospective) study: Cohort studies start with exposure and look forward for outcomes, giving incidence and relative risk.

Why the other options are wrong:
✘ Case-control study: Case-control studies start with people who have the disease and look back at exposures.
✘ Cross-sectional survey: A cross-sectional survey measures exposure and outcome at one point in time.
✘ Randomised controlled trial: In an RCT the researcher assigns the exposure; people cannot be assigned to smoke.'),
('GST 110–321 · General Studies', 'The strongest single study design for testing whether a treatment works is', '["A cross-sectional survey", "The randomised controlled trial", "Expert opinion", "A case report"]'::jsonb, 1, '✔ The randomised controlled trial: Random allocation balances known and unknown factors between groups, so differences in outcome can be attributed to the treatment; systematic reviews of RCTs rank even higher.

Why the other options are wrong:
✘ A case report: A single case cannot show cause and effect.
✘ Expert opinion: Opinion is the lowest level of evidence.
✘ A cross-sectional survey: It shows associations at one time, not effects of treatment.'),
('GST 110–321 · General Studies', 'Informed consent in nursing research requires that participants', '["Cannot withdraw once enrolled", "Are not told the study''s purpose in any case", "Understand the study''s purpose, risks and benefits, take part voluntarily and can withdraw at any time without penalty", "Are paid large sums so they cannot refuse"]'::jsonb, 2, '✔ Understand the study''s purpose, risks and benefits, take part voluntarily and can withdraw at any time without penalty: Ethics committees review studies to protect participants; vulnerable groups need extra safeguards.

Why the other options are wrong:
✘ Are paid large sums so they cannot refuse: Excessive inducement undermines voluntariness.
✘ Are not told the study''s purpose in any case: Deception is only allowed in limited, approved circumstances.
✘ Cannot withdraw once enrolled: Withdrawal must always be allowed.'),
('GST 110–321 · General Studies', 'Sampling in which every member of the population has an equal chance of being chosen is', '["Purposive sampling", "Simple random sampling", "Snowball sampling", "Convenience sampling"]'::jsonb, 1, '✔ Simple random sampling: It reduces selection bias and allows results to be generalised to the population.

Why the other options are wrong:
✘ Convenience sampling: Picks whoever is easiest to reach, introducing bias.
✘ Purposive sampling: Picks participants deliberately for a characteristic.
✘ Snowball sampling: Participants recruit others they know.'),
('GST 110–321 · General Studies', 'Validity of a research tool refers to', '["Whether it gives the same results each time", "Whether it measures what it is intended to measure", "How cheap it is", "How many questions it has"]'::jsonb, 1, '✔ Whether it measures what it is intended to measure: Reliability is whether it gives consistent results on repeated use; a tool can be reliable but not valid.

Why the other options are wrong:
✘ Whether it gives the same results each time: That is reliability.
✘ How cheap it is: Cost is not validity.
✘ How many questions it has: Length is not validity.'),
('GST 110–321 · General Studies', 'A p-value of less than 0.05 usually means', '["The result would be unlikely to occur by chance alone if there were truly no effect, so it is called statistically significant", "The treatment definitely works in everyone", "The result is clinically important in every case", "The study had 5% of patients"]'::jsonb, 0, '✔ The result would be unlikely to occur by chance alone if there were truly no effect, so it is called statistically significant: Statistical significance does not prove clinical importance; effect size and confidence intervals matter too.

Why the other options are wrong:
✘ The treatment definitely works in everyone: A p-value does not show this.
✘ The study had 5% of patients: Not the meaning.
✘ The result is clinically important in every case: Statistical and clinical significance differ.'),
('GST 110–321 · General Studies', 'In Maslow''s hierarchy, the need that comes immediately after physiological needs is', '["Safety and security", "Esteem", "Self-actualisation", "Love and belonging"]'::jsonb, 0, '✔ Safety and security: The order is physiological, safety, love and belonging, esteem, then self-actualisation; nurses use it to set priorities.

Why the other options are wrong:
✘ Self-actualisation: That is at the top.
✘ Esteem: Esteem comes after love and belonging.
✘ Love and belonging: That follows safety.'),
('GST 110–321 · General Studies', 'According to Erikson, the main psychosocial task of adolescence is', '["Industry versus inferiority", "Trust versus mistrust", "Identity versus role confusion", "Integrity versus despair"]'::jsonb, 2, '✔ Identity versus role confusion: Adolescents explore who they are; support helps them form a stable identity.

Why the other options are wrong:
✘ Trust versus mistrust: That is infancy.
✘ Integrity versus despair: That is old age.
✘ Industry versus inferiority: That is the school-age child.'),
('GST 110–321 · General Studies', 'A barrier to effective communication with patients is', '["Maintaining appropriate eye contact", "Using medical jargon the patient does not understand", "Asking open-ended questions", "Active listening"]'::jsonb, 1, '✔ Using medical jargon the patient does not understand: Use plain language, check understanding (teach-back) and use interpreters when needed.

Why the other options are wrong:
✘ Active listening: That helps communication.
✘ Maintaining appropriate eye contact: That helps communication.
✘ Asking open-ended questions: That helps communication.'),
('GST 110–321 · General Studies', 'Culture is best described as', '["Only the language a person speaks", "A person''s genetic make-up", "The weather in a region", "The shared beliefs, values, customs and behaviours of a group, passed from one generation to the next"]'::jsonb, 3, '✔ The shared beliefs, values, customs and behaviours of a group, passed from one generation to the next: Culturally sensitive care respects patients'' beliefs about illness, food, modesty and death.

Why the other options are wrong:
✘ A person''s genetic make-up: Culture is learned, not inherited genetically.
✘ Only the language a person speaks: Language is one part of culture.
✘ The weather in a region: Not culture.'),
('GST 110–321 · General Studies', 'Ethnocentrism means', '["Respecting all cultures equally", "Living in the city centre", "Judging other cultures by the standards of one''s own culture and believing one''s own is superior", "Studying ethnic groups scientifically"]'::jsonb, 2, '✔ Judging other cultures by the standards of one''s own culture and believing one''s own is superior: It leads to poor, disrespectful care; cultural humility is the goal.

Why the other options are wrong:
✘ Respecting all cultures equally: That is cultural relativism.
✘ Studying ethnic groups scientifically: That is ethnography.
✘ Living in the city centre: Not the meaning.'),
('GST 110–321 · General Studies', 'Strong passwords for hospital computer systems should', '["Be shared with colleagues to save time", "Be written on a note stuck to the monitor", "Be long, mix letters, numbers and symbols, be unique and never be shared", "Be the user''s name or birthday"]'::jsonb, 2, '✔ Be long, mix letters, numbers and symbols, be unique and never be shared: Lock the screen when leaving and log out after use to protect patient data.

Why the other options are wrong:
✘ Be the user''s name or birthday: Easy to guess.
✘ Be written on a note stuck to the monitor: Anyone can see it.
✘ Be shared with colleagues to save time: Every action must be traceable to the user.'),
('GST 110–321 · General Studies', 'The economic term "opportunity cost" means', '["The value of the next best alternative given up when making a choice", "A discount offered by a shop", "A cost that is always zero", "The total cost of a product"]'::jsonb, 0, '✔ The value of the next best alternative given up when making a choice: For example, money spent on new beds cannot be spent on staff training.

Why the other options are wrong:
✘ The total cost of a product: That is price or total cost.
✘ A cost that is always zero: Not true.
✘ A discount offered by a shop: Not the meaning.'),
('GST 110–321 · General Studies', 'Plagiarism in academic writing is', '["Summarising your own work", "Presenting someone else''s words or ideas as your own without acknowledgement", "Reading a textbook", "Quoting a source with a proper reference"]'::jsonb, 1, '✔ Presenting someone else''s words or ideas as your own without acknowledgement: Cite all sources using a referencing style such as APA or Harvard.

Why the other options are wrong:
✘ Quoting a source with a proper reference: That is correct citation.
✘ Summarising your own work: Not plagiarism if properly done.
✘ Reading a textbook: Not plagiarism.'),
('GST 110–321 · General Studies', 'The primary data source in research is', '["Data collected first-hand by the researcher, for example through questionnaires, interviews or observation", "A textbook summary", "Census reports used by a student", "A published systematic review"]'::jsonb, 0, '✔ Data collected first-hand by the researcher, for example through questionnaires, interviews or observation: Secondary data were collected by someone else, such as hospital records or census data.

Why the other options are wrong:
✘ A textbook summary: That is secondary.
✘ A published systematic review: That is secondary.
✘ Census reports used by a student: That is secondary data.'),
('GST 110–321 · General Studies', 'A nurse who writes "patient appears to be lying about pain" in the notes is making', '["A standard pain assessment", "A subjective, judgemental entry that should be avoided; record objective observations and the patient''s own words", "A required part of documentation", "An excellent objective observation"]'::jsonb, 1, '✔ A subjective, judgemental entry that should be avoided; record objective observations and the patient''s own words: Notes must be factual and professional because they are legal documents.

Why the other options are wrong:
✘ An excellent objective observation: It is a judgement.
✘ A required part of documentation: It is unprofessional.
✘ A standard pain assessment: Use a validated pain scale.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Mr. Ade, 58, is 6 hours after a laparotomy. His pulse has risen from 84 to 118, BP has fallen from 130/80 to 92/60, he is pale and his wound drain has filled with fresh blood. The nurse''s first action is to', '["Remove the drain to stop the bleeding", "Call for urgent medical help, lay him flat, give oxygen and prepare IV access and fluids while monitoring closely", "Give him oral paracetamol and recheck in 4 hours", "Sit him up and encourage deep breathing only"]'::jsonb, 1, '✔ Call for urgent medical help, lay him flat, give oxygen and prepare IV access and fluids while monitoring closely: Rising pulse, falling BP and fresh blood in the drain point to reactionary haemorrhage and hypovolaemic shock, which may need return to theatre.

Why the other options are wrong:
✘ Give him oral paracetamol and recheck in 4 hours: Delay in shock is dangerous.
✘ Remove the drain to stop the bleeding: The drain shows the bleeding; removing it hides it.
✘ Sit him up and encourage deep breathing only: Does not treat haemorrhage.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Mrs. Bello, 65, with heart failure, wakes at night breathless and coughing pink frothy sputum. Her SpO2 is 86%. The nurse should first', '["Sit her upright with legs down, give oxygen, call the doctor and prepare IV furosemide", "Give a large IV fluid bolus", "Give a cough syrup and leave her", "Lay her flat to rest"]'::jsonb, 0, '✔ Sit her upright with legs down, give oxygen, call the doctor and prepare IV furosemide: These are signs of acute pulmonary oedema; upright positioning reduces venous return and eases breathing.

Why the other options are wrong:
✘ Lay her flat to rest: Lying flat worsens pulmonary oedema.
✘ Give a large IV fluid bolus: Fluid worsens oedema.
✘ Give a cough syrup and leave her: The cause is fluid in the lungs.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A diabetic patient on insulin is sweaty, shaking and confused before lunch. Capillary glucose is 2.8 mmol/l and he can swallow. The nurse should', '["Give IV glucagon to a conscious patient who can swallow as first choice", "Give 15–20 g of fast-acting glucose (e.g. glucose tablets or 150–200 ml fruit juice), recheck in 15 minutes and then give a carbohydrate snack", "Wait for lunch to arrive", "Give his usual insulin dose before lunch"]'::jsonb, 1, '✔ Give 15–20 g of fast-acting glucose (e.g. glucose tablets or 150–200 ml fruit juice), recheck in 15 minutes and then give a carbohydrate snack: Repeat if still below 4 mmol/l; review the cause (missed meal, too much insulin).

Why the other options are wrong:
✘ Give his usual insulin dose before lunch: Insulin would lower glucose further.
✘ Wait for lunch to arrive: Delay risks seizures.
✘ Give IV glucagon to a conscious patient who can swallow as first choice: Oral glucose is first-line if he can swallow.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Mr. Okon, 70, had a stroke yesterday. Before giving his first oral medication or food, the nurse should', '["Ensure a swallow screen has been done, keeping him nil by mouth until it is passed", "Give tablets crushed in water without assessment", "Lie him flat for meals", "Give him a large glass of water to check swallowing"]'::jsonb, 0, '✔ Ensure a swallow screen has been done, keeping him nil by mouth until it is passed: Dysphagia after stroke is common and causes aspiration pneumonia.

Why the other options are wrong:
✘ Give him a large glass of water to check swallowing: Large volumes risk aspiration; use a structured screen.
✘ Give tablets crushed in water without assessment: Assess swallowing first.
✘ Lie him flat for meals: Patients should sit upright to eat.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A patient on a blood transfusion develops fever, rigors, back pain and low BP 15 minutes after it starts. The nurse should first', '["Give paracetamol and continue the transfusion", "Slow the transfusion and continue", "Stop the transfusion, keep the IV line open with saline, call the doctor and check the patient and blood bag details", "Throw the bag away"]'::jsonb, 2, '✔ Stop the transfusion, keep the IV line open with saline, call the doctor and check the patient and blood bag details: These signs suggest an acute haemolytic reaction, often due to ABO incompatibility; return the bag and send samples.

Why the other options are wrong:
✘ Slow the transfusion and continue: A suspected haemolytic reaction requires stopping.
✘ Give paracetamol and continue the transfusion: Dangerous.
✘ Throw the bag away: The bag must be returned for investigation.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A patient with a urinary catheter has had no urine output for 2 hours and complains of lower abdominal pain. The first nursing action is to', '["Check the catheter and tubing for kinks, blockage or clamping and assess for a full bladder", "Give a diuretic", "Remove the catheter and wait 24 hours", "Give IV fluids rapidly"]'::jsonb, 0, '✔ Check the catheter and tubing for kinks, blockage or clamping and assess for a full bladder: Mechanical obstruction is the commonest cause; a bladder scan helps; flush or replace the catheter if blocked per policy.

Why the other options are wrong:
✘ Give IV fluids rapidly: Check for obstruction first.
✘ Give a diuretic: Not appropriate before checking the catheter.
✘ Remove the catheter and wait 24 hours: Not the first step.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Mrs. Eze, 45, had a thyroidectomy this morning. She now has a hoarse voice, stridor and neck swelling. The nurse should', '["Wait until the next ward round", "Call for emergency help immediately because she may have airway compression from a haematoma; prepare to open the wound per protocol", "Give her warm tea for the hoarseness", "Lie her flat to sleep"]'::jsonb, 1, '✔ Call for emergency help immediately because she may have airway compression from a haematoma; prepare to open the wound per protocol: Post-thyroidectomy haematoma can obstruct the airway rapidly; a stitch cutter should be at the bedside.

Why the other options are wrong:
✘ Give her warm tea for the hoarseness: Ignores airway danger.
✘ Lie her flat to sleep: Worsens airway compromise.
✘ Wait until the next ward round: Airway obstruction needs immediate action.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Two days after thyroidectomy, a patient reports tingling around the mouth and fingers and has muscle cramps. The nurse suspects', '["Normal recovery", "Hypercalcaemia", "Hypocalcaemia from parathyroid gland damage", "Hyperglycaemia"]'::jsonb, 2, '✔ Hypocalcaemia from parathyroid gland damage: Check calcium; Chvostek''s and Trousseau''s signs may be positive; treat with IV calcium gluconate if severe.

Why the other options are wrong:
✘ Hypercalcaemia: Symptoms would include constipation and confusion, not tingling and tetany.
✘ Hyperglycaemia: Not related.
✘ Normal recovery: Tingling and cramps need assessment.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A patient with a plaster cast on the forearm reports severe pain not relieved by analgesia, and the fingers are swollen, cold and numb. The nurse should', '["Give more painkillers and wait", "Tell the patient this is normal", "Lower the arm below the heart", "Elevate the limb, report immediately and prepare to split or loosen the cast"]'::jsonb, 3, '✔ Elevate the limb, report immediately and prepare to split or loosen the cast: These suggest compartment syndrome or a cast that is too tight; delay can cause permanent damage.

Why the other options are wrong:
✘ Give more painkillers and wait: Delay is dangerous.
✘ Lower the arm below the heart: Increases swelling.
✘ Tell the patient this is normal: Not normal.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A patient with cirrhosis becomes confused, has a flapping tremor and is drowsy. The likely cause is', '["Stroke in every case", "Normal ageing", "Hepatic encephalopathy", "Hypoglycaemia only"]'::jsonb, 2, '✔ Hepatic encephalopathy: Ammonia and toxins build up; treat with lactulose, treat triggers such as infection, bleeding or constipation, and avoid sedatives.

Why the other options are wrong:
✘ Hypoglycaemia only: Possible in liver failure but asterixis suggests encephalopathy.
✘ Normal ageing: Not normal.
✘ Stroke in every case: Stroke is possible but this pattern suggests encephalopathy.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A patient vomits fresh blood and has a pulse of 120. The nurse''s priority is to', '["Give an antacid and send the patient home", "Give the patient food to settle the stomach", "Protect the airway, call for help, insert two large IV cannulae, send blood for crossmatch and start fluids", "Lie the patient flat on the back while vomiting"]'::jsonb, 2, '✔ Protect the airway, call for help, insert two large IV cannulae, send blood for crossmatch and start fluids: Upper GI bleeding may need urgent endoscopy; keep the patient nil by mouth.

Why the other options are wrong:
✘ Give an antacid and send the patient home: This is an emergency.
✘ Give the patient food to settle the stomach: Must be nil by mouth.
✘ Lie the patient flat on the back while vomiting: Risk of aspiration; place on the side.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A patient on IV potassium chloride complains of burning at the cannula site. The nurse should', '["Ignore the pain", "Give it as a fast push to finish quickly", "Stop or slow the infusion, check the site for phlebitis or extravasation and follow the potassium infusion policy", "Increase the rate"]'::jsonb, 2, '✔ Stop or slow the infusion, check the site for phlebitis or extravasation and follow the potassium infusion policy: IV potassium must be diluted and infused slowly; never give it as a bolus because it can cause cardiac arrest.

Why the other options are wrong:
✘ Give it as a fast push to finish quickly: Dangerous; can cause cardiac arrest.
✘ Ignore the pain: Pain may signal extravasation.
✘ Increase the rate: Increases harm.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Calculation question. A doctor prescribes 1 litre of normal saline over 8 hours with a giving set of 20 drops/ml. The drip rate is about', '["125 drops per minute", "20 drops per minute", "42 drops per minute", "60 drops per minute"]'::jsonb, 2, '✔ 42 drops per minute: 1,000 ml × 20 ÷ (8 × 60) = 20,000 ÷ 480 ≈ 41.7, so about 42 drops per minute.

Why the other options are wrong:
✘ 125 drops per minute: 125 is the rate in ml/hour, not drops per minute.
✘ 20 drops per minute: That would deliver too little.
✘ 60 drops per minute: Too fast.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Calculation question. Prescription is amoxicillin 500 mg. Stock is suspension 250 mg in 5 ml. The volume to give is', '["20 ml", "5 ml", "10 ml", "2 ml"]'::jsonb, 2, '✔ 10 ml: Volume = (dose wanted ÷ stock strength) × stock volume = (500 ÷ 250) × 5 = 10 ml.

Why the other options are wrong:
✘ 5 ml: That gives 250 mg.
✘ 2 ml: Too little.
✘ 20 ml: That gives 1,000 mg.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Calculation question. Prescription is heparin 5,000 units SC. Stock is 25,000 units in 5 ml. The volume to draw up is', '["0.2 ml", "5 ml", "1 ml", "2.5 ml"]'::jsonb, 2, '✔ 1 ml: (5,000 ÷ 25,000) × 5 = 1 ml. High-alert drugs such as heparin should be double-checked.

Why the other options are wrong:
✘ 5 ml: That gives 25,000 units.
✘ 0.2 ml: That gives 1,000 units.
✘ 2.5 ml: That gives 12,500 units.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Calculation question. Infuse 500 ml over 4 hours using an infusion pump. The rate to set is', '["125 ml per hour", "2,000 ml per hour", "50 ml per hour", "250 ml per hour"]'::jsonb, 0, '✔ 125 ml per hour: 500 ÷ 4 = 125 ml/hour.

Why the other options are wrong:
✘ 50 ml per hour: Too slow.
✘ 250 ml per hour: Would finish in 2 hours.
✘ 2,000 ml per hour: Far too fast.'),
('GNS 312/321 · Child Health', 'Calculation question. Paracetamol for a child is 15 mg/kg per dose. A 12 kg child should receive', '["15 mg", "180 mg per dose", "1,200 mg", "500 mg"]'::jsonb, 1, '✔ 180 mg per dose: 15 × 12 = 180 mg; with 120 mg/5 ml syrup this is 7.5 ml. Do not exceed 4 doses in 24 hours.

Why the other options are wrong:
✘ 15 mg: That ignores body weight.
✘ 1,200 mg: A dangerous overdose.
✘ 500 mg: An adult-type dose; too much.'),
('GNS 312/321 · Child Health', 'A 2-year-old with fever of 39.5 °C has a fit lasting 2 minutes, then becomes sleepy but rousable. The mother asks what to do next time. The nurse advises her to', '["Hold the child down tightly", "Pour cold water over the child", "Put a spoon in the mouth to protect the tongue", "Place the child on the side, protect from injury, not put anything in the mouth, time the fit and seek care if it lasts over 5 minutes"]'::jsonb, 3, '✔ Place the child on the side, protect from injury, not put anything in the mouth, time the fit and seek care if it lasts over 5 minutes: Also explain that febrile convulsions are common and usually harmless, but the cause of fever must be checked.

Why the other options are wrong:
✘ Pour cold water over the child: Dangerous and ineffective.
✘ Put a spoon in the mouth to protect the tongue: Causes injury.
✘ Hold the child down tightly: Can cause injury.'),
('GNS 312/321 · Child Health', 'A 10-month-old has had watery diarrhoea for 2 days. She is lethargic, has very sunken eyes and the skin pinch goes back very slowly. The nurse should', '["Stop breastfeeding", "Send her home with ORS only", "Give antibiotics only", "Classify as severe dehydration and start IV Ringer''s lactate 100 ml/kg (Plan C), giving 30 ml/kg in 1 hour then 70 ml/kg in 5 hours for an infant"]'::jsonb, 3, '✔ Classify as severe dehydration and start IV Ringer''s lactate 100 ml/kg (Plan C), giving 30 ml/kg in 1 hour then 70 ml/kg in 5 hours for an infant: Reassess frequently; give ORS as soon as she can drink.

Why the other options are wrong:
✘ Send her home with ORS only: She needs urgent IV rehydration.
✘ Give antibiotics only: Rehydration is the priority.
✘ Stop breastfeeding: Breastfeeding continues.'),
('GNS 312/321 · Child Health', 'A 5-year-old with sickle cell disease complains of severe pain in the legs and back. The nurse''s first priorities are', '["Restricting fluids", "Waiting until the pain becomes unbearable before giving analgesia", "Cold compresses on the painful areas", "Prompt analgesia (including opioids if needed), hydration, warmth, and checking for infection and fever"]'::jsonb, 3, '✔ Prompt analgesia (including opioids if needed), hydration, warmth, and checking for infection and fever: Pain crises are triggered by dehydration, cold, infection and stress; assess pain regularly.

Why the other options are wrong:
✘ Waiting until the pain becomes unbearable before giving analgesia: Early analgesia is important.
✘ Cold compresses on the painful areas: Cold worsens sickling.
✘ Restricting fluids: Dehydration worsens sickling.'),
('GNS 312/321 · Child Health', 'A 3-year-old with sickle cell disease suddenly becomes pale, weak and breathless, with a rapidly enlarging spleen. The nurse suspects', '["Acute splenic sequestration crisis, needing urgent transfusion", "A simple cold", "Mild dehydration only", "Normal growth"]'::jsonb, 0, '✔ Acute splenic sequestration crisis, needing urgent transfusion: Blood pools in the spleen causing sudden severe anaemia and shock; parents are taught to feel the spleen.

Why the other options are wrong:
✘ A simple cold: Not consistent.
✘ Mild dehydration only: Not consistent.
✘ Normal growth: A rapidly enlarging spleen is an emergency.'),
('GNS 312/321 · Child Health', 'A 4-year-old has a sudden barking cough, hoarse voice and inspiratory stridor at night after a cold. The most likely diagnosis is', '["Asthma", "Pneumonia only", "Croup (laryngotracheobronchitis)", "Epiglottitis only"]'::jsonb, 2, '✔ Croup (laryngotracheobronchitis): Usually viral; keep the child calm and give oral dexamethasone; nebulised adrenaline for severe stridor.

Why the other options are wrong:
✘ Asthma: Asthma causes expiratory wheeze, not barking cough.
✘ Epiglottitis only: Epiglottitis causes drooling, high fever and a toxic child.
✘ Pneumonia only: Pneumonia does not cause barking cough and stridor.'),
('GNS 312/321 · Child Health', 'A child presents with high fever, drooling, difficulty swallowing, sitting forward and soft stridor. The nurse should', '["Send the child home with antibiotics", "Lay the child flat for examination", "Keep the child calm and upright, not examine the throat, and call senior help immediately for airway management", "Use a tongue depressor to look at the throat"]'::jsonb, 2, '✔ Keep the child calm and upright, not examine the throat, and call senior help immediately for airway management: Suspected epiglottitis can obstruct the airway suddenly; Hib vaccination has made it rare.

Why the other options are wrong:
✘ Use a tongue depressor to look at the throat: Can trigger complete obstruction.
✘ Lay the child flat for examination: May worsen obstruction.
✘ Send the child home with antibiotics: This is an emergency.'),
('GNS 312/321 · Child Health', 'An 8-year-old with asthma is breathless, unable to complete sentences, and SpO2 is 90%. The nurse should first', '["Ask the child to lie flat and rest", "Wait to see if it settles alone", "Give oxygen and inhaled salbutamol by spacer or nebuliser and call the doctor", "Give a cough suppressant"]'::jsonb, 2, '✔ Give oxygen and inhaled salbutamol by spacer or nebuliser and call the doctor: This is a severe attack; oral prednisolone is also given, and ipratropium added if poor response.

Why the other options are wrong:
✘ Give a cough suppressant: Not effective.
✘ Ask the child to lie flat and rest: Sitting up helps.
✘ Wait to see if it settles alone: Delay can be fatal.'),
('GNS 312/321 · Child Health', 'A newborn has yellow skin at 18 hours of age. The mother is blood group O positive. The nurse should', '["Reassure the mother that it is normal", "Give water between feeds", "Report it urgently and check serum bilirubin, as early jaundice suggests haemolysis such as ABO incompatibility", "Expose the baby to sunlight at home only"]'::jsonb, 2, '✔ Report it urgently and check serum bilirubin, as early jaundice suggests haemolysis such as ABO incompatibility: Phototherapy or exchange transfusion may be needed.

Why the other options are wrong:
✘ Reassure the mother that it is normal: Jaundice under 24 hours is pathological.
✘ Expose the baby to sunlight at home only: Needs measurement and medical care.
✘ Give water between feeds: Water does not treat jaundice.'),
('GNS 312/321 · Child Health', 'A 6-month-old has a MUAC of 11 cm, good appetite and no medical complications. The appropriate management is', '["No treatment", "Admission for 3 months regardless of appetite", "Ordinary family food only", "Outpatient therapeutic care with ready-to-use therapeutic food (RUTF), amoxicillin and weekly follow-up"]'::jsonb, 3, '✔ Outpatient therapeutic care with ready-to-use therapeutic food (RUTF), amoxicillin and weekly follow-up: Children with SAM but good appetite and no complications can be treated at home (CMAM programme).

Why the other options are wrong:
✘ Admission for 3 months regardless of appetite: Not needed if uncomplicated.
✘ Ordinary family food only: SAM needs therapeutic food.
✘ No treatment: SAM has high mortality without treatment.'),
('GNS 312/321 · Child Health', 'A 2-year-old with SAM is admitted. His temperature is 35 °C and blood glucose is 2.5 mmol/l. The nurse should first', '["Delay feeding until the next morning", "Give a large IV fluid bolus routinely", "Bathe the child in cold water", "Treat hypoglycaemia with 50 ml of 10% glucose or F-75, warm the child (kangaroo or blankets) and start feeds every 2 hours"]'::jsonb, 3, '✔ Treat hypoglycaemia with 50 ml of 10% glucose or F-75, warm the child (kangaroo or blankets) and start feeds every 2 hours: Hypoglycaemia and hypothermia often occur together and signal infection; start antibiotics.

Why the other options are wrong:
✘ Bathe the child in cold water: Worsens hypothermia.
✘ Delay feeding until the next morning: Hypoglycaemia needs urgent treatment.
✘ Give a large IV fluid bolus routinely: Risks heart failure in SAM.'),
('GNS 312/321 · Child Health', 'Calculation question. Amoxicillin is prescribed at 40 mg/kg/day in 2 divided doses for a 10 kg child. Each dose is', '["400 mg", "40 mg", "800 mg", "200 mg"]'::jsonb, 3, '✔ 200 mg: 40 × 10 = 400 mg per day, divided into 2 doses = 200 mg each.

Why the other options are wrong:
✘ 400 mg: That is the total daily dose.
✘ 40 mg: Ignores body weight.
✘ 800 mg: Twice the daily dose.'),
('Midwifery · Obstetric Emergencies', 'Mrs. Musa delivered 20 minutes ago. She suddenly has heavy bleeding, and her uterus is soft and above the umbilicus. Oxytocin was given at delivery. The midwife''s next steps are to', '["Call for help, massage the uterus, give another uterotonic (oxytocin infusion), empty the bladder and start IV fluids", "Give oral iron and discharge", "Wait 30 minutes to see if it settles", "Pull hard on the cord"]'::jsonb, 0, '✔ Call for help, massage the uterus, give another uterotonic (oxytocin infusion), empty the bladder and start IV fluids: Atony is the likely cause; if bleeding continues, use bimanual compression, tranexamic acid and balloon tamponade.

Why the other options are wrong:
✘ Wait 30 minutes to see if it settles: Delay can be fatal.
✘ Give oral iron and discharge: Inappropriate in active PPH.
✘ Pull hard on the cord: The placenta is already delivered; traction risks inversion.'),
('Midwifery · Obstetric Emergencies', 'A woman at 38 weeks has a fit in the antenatal clinic. Her BP is 170/115. After the fit stops, the midwife''s priorities are', '["Place her on her left side, maintain the airway, give oxygen, give magnesium sulphate loading dose, control BP and arrange delivery", "Give her food and water", "Give oxytocin to stop the fit", "Send her home to rest"]'::jsonb, 0, '✔ Place her on her left side, maintain the airway, give oxygen, give magnesium sulphate loading dose, control BP and arrange delivery: Monitor reflexes, respiration and urine output; the baby should be delivered once she is stable.

Why the other options are wrong:
✘ Give her food and water: Risk of aspiration.
✘ Send her home to rest: She needs emergency care.
✘ Give oxytocin to stop the fit: Oxytocin does not stop fits.'),
('Midwifery · Obstetric Emergencies', 'During a vaginal examination after spontaneous rupture of membranes, the midwife feels a pulsating cord in front of the presenting part. She should', '["Call for help, keep her fingers in the vagina to lift the presenting part off the cord, place the woman in knee-chest or exaggerated Sims'' position and arrange immediate delivery", "Wait for full dilatation without action", "Remove her hand and ask the woman to walk", "Push the cord back into the uterus firmly"]'::jsonb, 0, '✔ Call for help, keep her fingers in the vagina to lift the presenting part off the cord, place the woman in knee-chest or exaggerated Sims'' position and arrange immediate delivery: Avoid handling the cord; fill the bladder with 500 ml saline if transfer is needed.

Why the other options are wrong:
✘ Push the cord back into the uterus firmly: Handling causes spasm.
✘ Remove her hand and ask the woman to walk: Increases compression.
✘ Wait for full dilatation without action: Fetal hypoxia may develop.'),
('Midwifery · Obstetric Emergencies', 'The head of a large baby has delivered, but the shoulders do not follow with gentle traction, and the head retracts against the perineum. The midwife should first', '["Ask the mother to push harder while lying flat", "Apply fundal pressure", "Call for help, stop pushing, and perform McRoberts manoeuvre with suprapubic pressure", "Pull hard on the baby''s head"]'::jsonb, 2, '✔ Call for help, stop pushing, and perform McRoberts manoeuvre with suprapubic pressure: Avoid fundal pressure and strong traction on the head; note the time of head delivery.

Why the other options are wrong:
✘ Apply fundal pressure: Worsens impaction and risks uterine rupture.
✘ Pull hard on the baby''s head: Causes brachial plexus injury.
✘ Ask the mother to push harder while lying flat: McRoberts position is needed.'),
('Midwifery · Obstetric Emergencies', 'A woman with a previous caesarean section is in labour. She suddenly complains of severe constant abdominal pain, contractions stop, and the fetal heart cannot be heard. The midwife suspects', '["Simple false labour", "Placenta praevia", "Uterine rupture and arranges an immediate laparotomy, resuscitating with IV fluids", "Normal progress in labour"]'::jsonb, 2, '✔ Uterine rupture and arranges an immediate laparotomy, resuscitating with IV fluids: Previous scars, obstructed labour and oxytocin use are risk factors.

Why the other options are wrong:
✘ Normal progress in labour: Not normal.
✘ Placenta praevia: Usually painless bleeding.
✘ Simple false labour: The signs indicate rupture.'),
('Midwifery · Obstetric Emergencies', 'A baby is born limp, pale and not breathing after drying and stimulation. The midwife should next', '["Wait for the doctor before starting ventilation", "Give the baby a bath to stimulate breathing", "Hold the baby upside down and slap the back", "Clear the airway if needed and start bag-and-mask ventilation within 1 minute of birth"]'::jsonb, 3, '✔ Clear the airway if needed and start bag-and-mask ventilation within 1 minute of birth: Ventilate at 40–60 breaths per minute, checking chest rise, then assess heart rate.

Why the other options are wrong:
✘ Hold the baby upside down and slap the back: Outdated and harmful.
✘ Wait for the doctor before starting ventilation: Delay causes brain damage.
✘ Give the baby a bath to stimulate breathing: Causes heat loss and delays care.'),
('Midwifery · Complications of Pregnancy', 'A woman at 32 weeks complains of severe headache and seeing flashing lights. Her BP is 160/110 and urine protein is 3+. The midwife should', '["Tell her it is normal pregnancy headache", "Advise paracetamol and review in 2 weeks", "Admit her urgently, give magnesium sulphate and antihypertensives, and monitor mother and baby closely", "Encourage her to drink more water only"]'::jsonb, 2, '✔ Admit her urgently, give magnesium sulphate and antihypertensives, and monitor mother and baby closely: This is severe pre-eclampsia with features of impending eclampsia; corticosteroids are given for fetal lung maturity.

Why the other options are wrong:
✘ Advise paracetamol and review in 2 weeks: Dangerous delay.
✘ Tell her it is normal pregnancy headache: Not normal with high BP and proteinuria.
✘ Encourage her to drink more water only: Not treatment.'),
('Midwifery · Complications of Pregnancy', 'A primigravida at 26 weeks has haemoglobin 7.5 g/dl, tiredness and breathlessness on exertion. The appropriate management includes', '["Investigating the cause (iron deficiency, malaria, worms), treating with oral or IV iron, deworming after the first trimester and dietary advice", "Advising no treatment because anaemia is normal in pregnancy", "Stopping folic acid", "Giving a blood transfusion to every anaemic woman immediately"]'::jsonb, 0, '✔ Investigating the cause (iron deficiency, malaria, worms), treating with oral or IV iron, deworming after the first trimester and dietary advice: Severe anaemia near term may need transfusion; malaria prevention is essential.

Why the other options are wrong:
✘ Advising no treatment because anaemia is normal in pregnancy: Hb 7.5 is moderate to severe anaemia.
✘ Giving a blood transfusion to every anaemic woman immediately: Transfusion is reserved for severe cases or near term.
✘ Stopping folic acid: Folic acid should continue.'),
('Midwifery · Complications of Pregnancy', 'A woman at 30 weeks reports a gush of clear fluid from the vagina without contractions. The midwife should', '["Perform repeated digital vaginal examinations", "Send her home immediately without assessment", "Confirm rupture of membranes with a sterile speculum examination, avoid digital examination, check for infection and give antibiotics and steroids per protocol", "Start oxytocin immediately in all cases"]'::jsonb, 2, '✔ Confirm rupture of membranes with a sterile speculum examination, avoid digital examination, check for infection and give antibiotics and steroids per protocol: Digital examination increases infection risk.

Why the other options are wrong:
✘ Perform repeated digital vaginal examinations: Increases infection.
✘ Send her home immediately without assessment: Needs assessment and monitoring.
✘ Start oxytocin immediately in all cases: Expectant management is usual at 30 weeks without infection.'),
('Midwifery · Puerperium & Breastfeeding', 'Day 4 after delivery, a mother has a temperature of 38.6 °C, a tender uterus and foul-smelling lochia. The midwife suspects', '["Normal involution", "Puerperal sepsis (endometritis) and arranges urgent antibiotics and medical review", "Baby blues", "Normal milk coming in"]'::jsonb, 1, '✔ Puerperal sepsis (endometritis) and arranges urgent antibiotics and medical review: Untreated, it can progress to septic shock; check for retained products.

Why the other options are wrong:
✘ Normal milk coming in: Milk coming in does not cause foul lochia.
✘ Baby blues: Not an infection.
✘ Normal involution: A tender uterus with fever is abnormal.'),
('Midwifery · Puerperium & Breastfeeding', 'A breastfeeding mother on day 3 says her nipples are cracked and painful. The most likely cause is', '["Poor attachment of the baby at the breast", "The baby''s teeth", "Too much milk", "Breastfeeding too often"]'::jsonb, 0, '✔ Poor attachment of the baby at the breast: Correcting positioning and attachment is the main treatment; she should continue breastfeeding.

Why the other options are wrong:
✘ Too much milk: Not the usual cause of cracked nipples.
✘ Breastfeeding too often: Frequent feeds are normal.
✘ The baby''s teeth: Newborns rarely have teeth.'),
('Midwifery · Puerperium & Breastfeeding', 'A mother 10 days after birth feels tearful, hopeless, cannot sleep even when the baby sleeps and says she is a bad mother. The midwife should', '["Advise her to stop breastfeeding to sleep more", "Ignore it as she is physically well", "Tell her all mothers feel this way and it will pass", "Assess for postnatal depression, ask about thoughts of self-harm, offer support and refer for mental health care"]'::jsonb, 3, '✔ Assess for postnatal depression, ask about thoughts of self-harm, offer support and refer for mental health care: Baby blues should have resolved by 2 weeks; persistent symptoms need treatment.

Why the other options are wrong:
✘ Tell her all mothers feel this way and it will pass: Dismissing symptoms delays care.
✘ Advise her to stop breastfeeding to sleep more: Not appropriate first advice.
✘ Ignore it as she is physically well: Mental health is part of postnatal care.'),
('Midwifery · Care of the Newborn', 'A term baby, 2 hours old, is breathing at 72 per minute with grunting and chest indrawing. The midwife should', '["Wait until the next feed to reassess", "Give the baby water to drink", "Keep the baby warm, check oxygen saturation and blood glucose, give oxygen if needed and refer urgently for neonatal care", "Bathe the baby to cool down"]'::jsonb, 2, '✔ Keep the baby warm, check oxygen saturation and blood glucose, give oxygen if needed and refer urgently for neonatal care: These are signs of respiratory distress, which may be due to infection, transient tachypnoea or other causes.

Why the other options are wrong:
✘ Give the baby water to drink: Not appropriate.
✘ Wait until the next feed to reassess: Needs urgent review.
✘ Bathe the baby to cool down: Causes hypothermia.'),
('Midwifery · Care of the Newborn', 'A baby born at 34 weeks weighing 1.8 kg is stable. The best way to keep him warm is', '["Bathing him twice a day", "Placing him in a cot near a window with a fan", "Wrapping him in wet towels", "Kangaroo mother care with continuous skin-to-skin contact"]'::jsonb, 3, '✔ Kangaroo mother care with continuous skin-to-skin contact: It provides warmth, supports breastfeeding and reduces infection and death.

Why the other options are wrong:
✘ Placing him in a cot near a window with a fan: Causes heat loss.
✘ Bathing him twice a day: Causes heat loss.
✘ Wrapping him in wet towels: Causes heat loss.'),
('GNS 314 · Mental Health Nursing', 'A patient with schizophrenia says, "The radio is talking to me and telling me I am evil." The best response is', '["\"That must be frightening. I don''t hear the voices, but I''m here with you. What are they saying?\"", "Ignore the comment and walk away", "\"Stop talking nonsense.\"", "\"Yes, the radio is talking to you.\""]'::jsonb, 0, '✔ "That must be frightening. I don''t hear the voices, but I''m here with you. What are they saying?": Acknowledge feelings, present reality gently and assess for command hallucinations that may cause harm.

Why the other options are wrong:
✘ "Stop talking nonsense.": Dismissive and damages trust.
✘ "Yes, the radio is talking to you.": Reinforces the hallucination.
✘ Ignore the comment and walk away: Misses a chance to assess risk.'),
('GNS 314 · Mental Health Nursing', 'A patient admitted for depression suddenly appears calm and cheerful and begins giving away belongings. The nurse should', '["Praise the patient''s generosity and do nothing else", "Recognise these as possible warning signs of suicide, assess risk directly and increase observation", "Reduce observation because the patient has improved", "Discharge the patient immediately"]'::jsonb, 1, '✔ Recognise these as possible warning signs of suicide, assess risk directly and increase observation: A sudden lift in mood can mean a decision to end life has been made.

Why the other options are wrong:
✘ Reduce observation because the patient has improved: May increase risk.
✘ Praise the patient''s generosity and do nothing else: Misses warning signs.
✘ Discharge the patient immediately: Needs risk assessment first.'),
('GNS 314 · Mental Health Nursing', 'A patient started on haloperidol yesterday suddenly develops neck twisting, eyes rolling upward and difficulty speaking. The nurse should', '["Assume the patient is pretending", "Recognise acute dystonia, call the doctor and prepare an anticholinergic such as procyclidine or benzatropine", "Restrain the patient firmly", "Give more haloperidol"]'::jsonb, 1, '✔ Recognise acute dystonia, call the doctor and prepare an anticholinergic such as procyclidine or benzatropine: It is frightening but treatable; reassure the patient.

Why the other options are wrong:
✘ Give more haloperidol: Would worsen it.
✘ Assume the patient is pretending: It is a real side effect.
✘ Restrain the patient firmly: Not the treatment.'),
('GNS 314 · Mental Health Nursing', 'A patient with alcohol dependence, 2 days after admission, becomes confused, sweaty and shaky and sees insects on the walls. The nurse suspects', '["Delirium tremens, a medical emergency needing benzodiazepines, fluids, thiamine and close monitoring", "Normal sleepiness", "Allergy to hospital food", "Schizophrenia relapse only"]'::jsonb, 0, '✔ Delirium tremens, a medical emergency needing benzodiazepines, fluids, thiamine and close monitoring: It can cause seizures and death if untreated.

Why the other options are wrong:
✘ Normal sleepiness: Not consistent.
✘ Schizophrenia relapse only: The timing points to withdrawal.
✘ Allergy to hospital food: Not consistent.'),
('GNS 315 · Emergency & Disaster Nursing', 'At a road traffic accident scene with several casualties, the nurse''s first action is to', '["Start CPR on the first person seen without checking the scene", "Take photographs for social media", "Ensure scene safety and call for help, then triage the casualties", "Move all victims quickly regardless of injuries"]'::jsonb, 2, '✔ Ensure scene safety and call for help, then triage the casualties: Rescuers who become injured add to the casualties; triage directs care to those who need it most.

Why the other options are wrong:
✘ Start CPR on the first person seen without checking the scene: Scene safety and triage come first.
✘ Move all victims quickly regardless of injuries: Risks spinal injury.
✘ Take photographs for social media: Unprofessional and breaches privacy.'),
('GNS 315 · Emergency & Disaster Nursing', 'A man collapses in the waiting area. He is unresponsive and not breathing normally. After calling for help, the nurse should', '["Check his pulse for 2 minutes first", "Give him water to drink", "Wait for the doctor before starting CPR", "Start chest compressions at 100–120 per minute, 5–6 cm deep, with 2 breaths after every 30 compressions, and use an AED as soon as available"]'::jsonb, 3, '✔ Start chest compressions at 100–120 per minute, 5–6 cm deep, with 2 breaths after every 30 compressions, and use an AED as soon as available: Early CPR and defibrillation double or triple survival.

Why the other options are wrong:
✘ Check his pulse for 2 minutes first: Pulse checks should take no more than 10 seconds.
✘ Give him water to drink: He is unresponsive.
✘ Wait for the doctor before starting CPR: Every minute without CPR reduces survival.'),
('GNS 315 · Emergency & Disaster Nursing', 'A child is brought in after swallowing an unknown quantity of kerosene. The nurse should', '["Not induce vomiting, keep the child calm, give oxygen if breathless and observe for chemical pneumonitis", "Make the child vomit with salt water", "Send the child home immediately", "Give palm oil or milk to neutralise it"]'::jsonb, 0, '✔ Not induce vomiting, keep the child calm, give oxygen if breathless and observe for chemical pneumonitis: Vomiting increases aspiration of hydrocarbons into the lungs.

Why the other options are wrong:
✘ Make the child vomit with salt water: Increases aspiration.
✘ Give palm oil or milk to neutralise it: Not effective and may cause vomiting.
✘ Send the child home immediately: Needs observation.'),
('GNS 315 · Emergency & Disaster Nursing', 'A farmer is brought in with pinpoint pupils, excessive salivation, sweating, vomiting and slow pulse after spraying crops. The nurse suspects', '["Organophosphate poisoning and prepares atropine, removes contaminated clothing and washes the skin while wearing PPE", "Heat exhaustion", "Opioid overdose only", "Malaria"]'::jsonb, 0, '✔ Organophosphate poisoning and prepares atropine, removes contaminated clothing and washes the skin while wearing PPE: Atropine is repeated until secretions dry.

Why the other options are wrong:
✘ Opioid overdose only: Salivation and sweating suggest organophosphate.
✘ Malaria: Not consistent.
✘ Heat exhaustion: Pinpoint pupils and salivation suggest organophosphates.'),
('GNS 125–223 · Pharmacology', 'A patient due for digoxin has an apical pulse of 52 per minute. The nurse should', '["Give double the dose", "Withhold the dose, recheck the pulse and inform the doctor", "Give the dose and check the pulse next day", "Give the dose as normal"]'::jsonb, 1, '✔ Withhold the dose, recheck the pulse and inform the doctor: Bradycardia may indicate toxicity; check potassium and digoxin levels.

Why the other options are wrong:
✘ Give double the dose: Dangerous.
✘ Give the dose as normal: A pulse under 60 is a reason to withhold.
✘ Give the dose and check the pulse next day: Unsafe.'),
('GNS 125–223 · Pharmacology', 'A patient on warfarin has an INR of 6.5 and bruising. The nurse expects to', '["Withhold warfarin, inform the doctor and prepare vitamin K as ordered", "Give protamine sulphate", "Continue warfarin at the same dose", "Give aspirin for pain"]'::jsonb, 0, '✔ Withhold warfarin, inform the doctor and prepare vitamin K as ordered: The usual target INR is 2–3; high INR risks serious bleeding.

Why the other options are wrong:
✘ Continue warfarin at the same dose: Unsafe.
✘ Give aspirin for pain: Increases bleeding.
✘ Give protamine sulphate: That reverses heparin, not warfarin.'),
('GNS 125–223 · Pharmacology', 'Ten minutes after IV ceftriaxone begins, a patient develops wheezing, lip swelling and BP 80/50. The nurse should', '["Stop the infusion, call for help, give IM adrenaline 0.5 mg (1:1000) and support airway, breathing and circulation", "Slow the infusion and continue", "Lie the patient flat with no further action", "Give oral antihistamine only and wait"]'::jsonb, 0, '✔ Stop the infusion, call for help, give IM adrenaline 0.5 mg (1:1000) and support airway, breathing and circulation: Record the allergy clearly and report the reaction.

Why the other options are wrong:
✘ Slow the infusion and continue: Anaphylaxis requires stopping.
✘ Give oral antihistamine only and wait: Too slow and inadequate.
✘ Lie the patient flat with no further action: Needs adrenaline.'),
('GNS 123–313 · Primary Health Care & Community Health', 'During a home visit, the community nurse finds a family drinking water from an open stream and several children with diarrhoea. The best health education is', '["Use antibiotics for every diarrhoea episode", "Boil or treat drinking water, store it covered, wash hands with soap and use ORS and zinc for diarrhoea", "Drink stream water only after it rains", "Stop giving the children any fluids"]'::jsonb, 1, '✔ Boil or treat drinking water, store it covered, wash hands with soap and use ORS and zinc for diarrhoea: Also advise latrine use and refer any child with danger signs.

Why the other options are wrong:
✘ Stop giving the children any fluids: Increases dehydration.
✘ Use antibiotics for every diarrhoea episode: Not needed for most watery diarrhoea.
✘ Drink stream water only after it rains: Rain does not make water safe.'),
('GNS 123–313 · Primary Health Care & Community Health', 'Several cases of fever with bleeding are reported in a village. The community nurse should', '["Wait until more people die before reporting", "Treat everyone at home without precautions", "Report immediately to the Disease Surveillance and Notification Officer, use PPE, isolate suspected cases and support contact tracing", "Tell the community to hide cases"]'::jsonb, 2, '✔ Report immediately to the Disease Surveillance and Notification Officer, use PPE, isolate suspected cases and support contact tracing: Viral haemorrhagic fevers such as Lassa need urgent public health response.

Why the other options are wrong:
✘ Wait until more people die before reporting: Early reporting saves lives.
✘ Treat everyone at home without precautions: Risks spread to health workers.
✘ Tell the community to hide cases: Hinders control.'),
('GNS 123–313 · Primary Health Care & Community Health', 'A mother brings her 9-month-old for immunisation, but the child has a mild cold without fever. The nurse should', '["Give double doses next time", "Give the scheduled vaccines, because a mild illness is not a contraindication", "Send the child home and ask her to return in a month", "Refuse all future vaccines"]'::jsonb, 1, '✔ Give the scheduled vaccines, because a mild illness is not a contraindication: Missed opportunities leave children unprotected; only severe illness or specific contraindications delay vaccination.

Why the other options are wrong:
✘ Send the child home and ask her to return in a month: A missed opportunity.
✘ Refuse all future vaccines: Not justified.
✘ Give double doses next time: Not how vaccines work.'),
('GNS 111–221 · Foundation of Nursing', 'An elderly bed-bound patient has a red area over the sacrum that does not blanch when pressed. The nurse should', '["Massage the area firmly to improve circulation", "Ignore it because the skin is not broken", "Recognise a stage 1 pressure ulcer, relieve pressure by repositioning, use a pressure-relieving mattress, keep skin clean and dry and document", "Apply a tight dressing and leave the patient in the same position"]'::jsonb, 2, '✔ Recognise a stage 1 pressure ulcer, relieve pressure by repositioning, use a pressure-relieving mattress, keep skin clean and dry and document: Reassess the skin at every turn and review nutrition and hydration.

Why the other options are wrong:
✘ Massage the area firmly to improve circulation: Massage damages tissue.
✘ Apply a tight dressing and leave the patient in the same position: Pressure must be relieved.
✘ Ignore it because the skin is not broken: Stage 1 must be treated to prevent progression.'),
('GNS 111–221 · Foundation of Nursing', 'While giving morning medicines, the nurse finds the patient''s identity band missing. The nurse should', '["Ask the patient next door to confirm the name", "Give the medicines because the patient is in the right bed", "Not give the medicine until the patient''s identity is confirmed with two identifiers and a new band is applied", "Skip the medicines without telling anyone"]'::jsonb, 2, '✔ Not give the medicine until the patient''s identity is confirmed with two identifiers and a new band is applied: Wrong-patient errors are a major cause of harm.

Why the other options are wrong:
✘ Give the medicines because the patient is in the right bed: Beds can change.
✘ Ask the patient next door to confirm the name: Not a reliable identifier.
✘ Skip the medicines without telling anyone: Missed doses must be reported.'),
('GNS 111–221 · Foundation of Nursing', 'A patient refuses to take a prescribed tablet. The nurse should', '["Force the patient to swallow it", "Hide the tablet in the patient''s food", "Explore the reason, give information, respect the decision, document the refusal and inform the prescriber", "Record it as given"]'::jsonb, 2, '✔ Explore the reason, give information, respect the decision, document the refusal and inform the prescriber: A competent adult may refuse; hiding medicine in food without consent is not acceptable outside specific legal frameworks.

Why the other options are wrong:
✘ Hide the tablet in the patient''s food: Covert administration without legal authority is unethical.
✘ Force the patient to swallow it: That is assault.
✘ Record it as given: Falsifying records is misconduct.'),
('GNS 111–221 · Foundation of Nursing', 'An adult patient''s temperature is 39 °C, pulse 112, respiratory rate 24 and BP 96/60. He is newly confused. Using an early warning score, the nurse should', '["Let him sleep it off", "Give paracetamol and recheck in 4 hours", "Document the observations only", "Escalate urgently for medical review because these signs suggest sepsis"]'::jsonb, 3, '✔ Escalate urgently for medical review because these signs suggest sepsis: Start the sepsis bundle within an hour: oxygen, cultures, IV antibiotics, fluids, lactate and urine output monitoring.

Why the other options are wrong:
✘ Give paracetamol and recheck in 4 hours: Delay increases mortality.
✘ Document the observations only: Abnormal scores must be escalated.
✘ Let him sleep it off: Confusion is a warning sign.'),
('GNS 111–221 · Foundation of Nursing', 'A patient is at high risk of falls. Appropriate nursing actions include', '["Leaving the floor wet after cleaning", "Keeping the bed low, call bell within reach, non-slip footwear, good lighting, regular toileting and reviewing medicines that cause drowsiness", "Restraining the patient to the bed routinely", "Keeping the patient sedated all day"]'::jsonb, 1, '✔ Keeping the bed low, call bell within reach, non-slip footwear, good lighting, regular toileting and reviewing medicines that cause drowsiness: Assess fall risk on admission and after any change.

Why the other options are wrong:
✘ Restraining the patient to the bed routinely: Restraints increase injury and are not a routine measure.
✘ Keeping the patient sedated all day: Sedation increases falls.
✘ Leaving the floor wet after cleaning: Causes slips.'),
('GST 310 · Management, Ethics & Professional Practice', 'A nurse sees a colleague taking hospital drugs home. The most appropriate action is to', '["Post about it on social media", "Ignore it to avoid trouble", "Report it to the nurse in charge or through the hospital''s reporting procedure", "Ask for some of the drugs too"]'::jsonb, 2, '✔ Report it to the nurse in charge or through the hospital''s reporting procedure: Protecting patients and public trust comes before loyalty to a colleague; whistleblowing policies protect the reporter.

Why the other options are wrong:
✘ Ignore it to avoid trouble: Silence allows harm to continue.
✘ Ask for some of the drugs too: Theft and misconduct.
✘ Post about it on social media: Unprofessional and may breach confidentiality.'),
('GST 310 · Management, Ethics & Professional Practice', 'A patient''s relative who is a journalist asks the nurse for details about another patient on the ward. The nurse should', '["Let the journalist read the notes", "Politely decline and not disclose any information", "Give only the diagnosis", "Share the details because the relative is respected"]'::jsonb, 1, '✔ Politely decline and not disclose any information: Confidentiality protects every patient; requests from the media go through the hospital''s communications office.

Why the other options are wrong:
✘ Share the details because the relative is respected: A breach of confidentiality.
✘ Give only the diagnosis: Still a breach.
✘ Let the journalist read the notes: A serious breach.'),
('GST 310 · Management, Ethics & Professional Practice', 'The ward is short-staffed and the nurse in charge is asked to admit more patients than can be safely cared for. The nurse in charge should', '["Leave the ward to protest", "Accept all patients and say nothing", "Refuse all admissions without informing anyone", "Escalate the staffing concern to management in writing, prioritise care by acuity, and document the situation"]'::jsonb, 3, '✔ Escalate the staffing concern to management in writing, prioritise care by acuity, and document the situation: Nurses have a duty to raise concerns about unsafe staffing.

Why the other options are wrong:
✘ Accept all patients and say nothing: Risks patient harm.
✘ Refuse all admissions without informing anyone: Escalation through proper channels is needed.
✘ Leave the ward to protest: Abandons patients.'),
('GST 310 · Management, Ethics & Professional Practice', 'A student nurse is asked to perform a procedure she has never done or been taught. She should', '["Ask the patient to guide her", "Do it anyway to impress the staff", "Explain that she is not yet competent and ask to observe or be supervised", "Watch a video quickly and then do it alone"]'::jsonb, 2, '✔ Explain that she is not yet competent and ask to observe or be supervised: Working beyond competence endangers patients.

Why the other options are wrong:
✘ Do it anyway to impress the staff: Unsafe.
✘ Watch a video quickly and then do it alone: Not adequate preparation.
✘ Ask the patient to guide her: Not appropriate.'),
('GNS 124 · Microbiology & Infection Control', 'A nurse is about to change a wound dressing on a patient with MRSA. The correct precautions are', '["Gloves only and reuse them for the next patient", "No precautions because MRSA only affects the patient", "Hand hygiene, gloves and apron or gown, aseptic technique, dedicated equipment and safe disposal of waste", "Airborne N95 respirator only"]'::jsonb, 2, '✔ Hand hygiene, gloves and apron or gown, aseptic technique, dedicated equipment and safe disposal of waste: Single room or cohort nursing reduces spread; clean hands after removing PPE.

Why the other options are wrong:
✘ No precautions because MRSA only affects the patient: MRSA spreads by contact.
✘ Gloves only and reuse them for the next patient: Gloves must be changed between patients.
✘ Airborne N95 respirator only: MRSA spreads mainly by contact.'),
('GNS 124 · Microbiology & Infection Control', 'A patient with suspected pulmonary tuberculosis is coughing in an open ward. The nurse should', '["Move the patient to a well-ventilated single room, give a surgical mask to the patient, wear an N95 respirator and arrange sputum testing", "Leave the patient in the open ward without masks", "Wear a surgical mask only for staff", "Delay testing until symptoms worsen"]'::jsonb, 0, '✔ Move the patient to a well-ventilated single room, give a surgical mask to the patient, wear an N95 respirator and arrange sputum testing: Airborne precautions continue until the patient is non-infectious on treatment.

Why the other options are wrong:
✘ Leave the patient in the open ward without masks: Exposes other patients.
✘ Wear a surgical mask only for staff: N95 respirators are needed for airborne pathogens.
✘ Delay testing until symptoms worsen: Early diagnosis reduces spread.'),
('GNS 124 · Microbiology & Infection Control', 'A nurse sustains a splash of blood into the eye. The first action is to', '["Ignore it if the eye is not painful", "Rub the eye to remove the blood", "Rinse the eye immediately with plenty of clean water or saline, then report and follow the post-exposure protocol", "Apply antibiotic ointment only"]'::jsonb, 2, '✔ Rinse the eye immediately with plenty of clean water or saline, then report and follow the post-exposure protocol: Assess the source patient''s status for HIV, hepatitis B and C.

Why the other options are wrong:
✘ Rub the eye to remove the blood: Can spread blood into tissue.
✘ Ignore it if the eye is not painful: Risk of infection exists.
✘ Apply antibiotic ointment only: Not the first step.'),
('GNS 112/227 · Nutrition & Dietetics', 'A patient with a newly formed ileostomy has high output and complains of thirst and dizziness. The nurse should', '["Ignore it as normal", "Restrict all fluids", "Encourage large volumes of plain water only", "Monitor fluid balance, encourage oral rehydration solution rather than plain water, check electrolytes and inform the doctor"]'::jsonb, 3, '✔ Monitor fluid balance, encourage oral rehydration solution rather than plain water, check electrolytes and inform the doctor: High-output stomas cause dehydration and low sodium; plain water can worsen sodium loss.

Why the other options are wrong:
✘ Restrict all fluids: Worsens dehydration.
✘ Encourage large volumes of plain water only: Plain water may worsen sodium loss.
✘ Ignore it as normal: Needs assessment.'),
('GNS 112/227 · Nutrition & Dietetics', 'A patient with chronic kidney disease asks which snack is lowest in potassium. The best answer is', '["Banana", "Orange juice", "Dried dates", "Apple"]'::jsonb, 3, '✔ Apple: Bananas, oranges, dried fruit and plantain are high in potassium; apples, pineapple and pawpaw in small portions are lower.

Why the other options are wrong:
✘ Banana: High in potassium.
✘ Dried dates: Very high in potassium.
✘ Orange juice: High in potassium.'),
('GNS 112/227 · Nutrition & Dietetics', 'An elderly patient on the ward is losing weight and leaving most of her meals. The nurse should first', '["Stop offering food", "Remove the food tray quickly when she is slow", "Assume she is just not hungry", "Assess for causes such as poor dentition, swallowing problems, depression, nausea or needing help to eat, and use a screening tool such as MUST"]'::jsonb, 3, '✔ Assess for causes such as poor dentition, swallowing problems, depression, nausea or needing help to eat, and use a screening tool such as MUST: Provide assistance, preferred foods, supplements and dietitian referral.

Why the other options are wrong:
✘ Remove the food tray quickly when she is slow: Reduces intake further.
✘ Assume she is just not hungry: The cause should be explored.
✘ Stop offering food: Worsens malnutrition.'),
('Midwifery · Antenatal Care', 'At her booking visit, a woman''s urine shows glucose 2+. The midwife should', '["Diagnose diabetes immediately", "Arrange an oral glucose tolerance test and review risk factors for diabetes", "Ignore it completely", "Advise her to stop eating carbohydrates altogether"]'::jsonb, 1, '✔ Arrange an oral glucose tolerance test and review risk factors for diabetes: Glycosuria can occur normally in pregnancy, but a test is needed to exclude diabetes.

Why the other options are wrong:
✘ Diagnose diabetes immediately: A single urine glucose is not diagnostic.
✘ Ignore it completely: Needs follow-up.
✘ Advise her to stop eating carbohydrates altogether: Not appropriate.'),
('Midwifery · Antenatal Care', 'A woman at 36 weeks reports that her face and hands have suddenly become swollen. The midwife should', '["Check BP and urine for protein, ask about headache and visual changes, and refer if abnormal", "Advise her to stop drinking water", "Give a diuretic without assessment", "Reassure her that all swelling is normal"]'::jsonb, 0, '✔ Check BP and urine for protein, ask about headache and visual changes, and refer if abnormal: Sudden facial or hand oedema can be a sign of pre-eclampsia.

Why the other options are wrong:
✘ Reassure her that all swelling is normal: Sudden facial swelling needs assessment.
✘ Advise her to stop drinking water: Fluid restriction is not the treatment.
✘ Give a diuretic without assessment: Not appropriate.'),
('Midwifery · Antenatal Care', 'A rhesus-negative woman at 28 weeks has no antibodies. The midwife should', '["Offer routine antenatal anti-D prophylaxis and explain its purpose", "Give a blood transfusion", "Give anti-D to her husband", "Give nothing until delivery"]'::jsonb, 0, '✔ Offer routine antenatal anti-D prophylaxis and explain its purpose: It prevents sensitisation from small, unnoticed fetomaternal bleeds in late pregnancy.

Why the other options are wrong:
✘ Give nothing until delivery: Routine antenatal prophylaxis is recommended where available.
✘ Give anti-D to her husband: Anti-D is for the mother.
✘ Give a blood transfusion: Not indicated.'),
('Midwifery · Labour & Delivery', 'A woman in labour has been at 7 cm for 4 hours with strong contractions, and the fetal head is still high with marked moulding. The midwife should', '["Start oxytocin to strengthen contractions", "Encourage pushing at 7 cm", "Suspect cephalopelvic disproportion or obstruction and refer for obstetric review, avoiding oxytocin", "Wait another 12 hours"]'::jsonb, 2, '✔ Suspect cephalopelvic disproportion or obstruction and refer for obstetric review, avoiding oxytocin: Oxytocin with obstruction risks uterine rupture.

Why the other options are wrong:
✘ Start oxytocin to strengthen contractions: Dangerous with obstruction.
✘ Wait another 12 hours: Prolonged obstruction causes rupture and fistula.
✘ Encourage pushing at 7 cm: Pushing before full dilatation is harmful.'),
('Midwifery · Labour & Delivery', 'During the second stage, the fetal heart rate drops to 90 beats per minute and does not recover after a contraction. The midwife should', '["Turn the woman onto her left side, stop oxytocin if running, give IV fluids, call for help and expedite delivery", "Ask the woman to lie flat on her back", "Increase the oxytocin", "Ignore it until the baby is born"]'::jsonb, 0, '✔ Turn the woman onto her left side, stop oxytocin if running, give IV fluids, call for help and expedite delivery: Prolonged bradycardia suggests fetal distress; assisted delivery may be needed.

Why the other options are wrong:
✘ Ignore it until the baby is born: Fetal hypoxia may develop.
✘ Increase the oxytocin: Worsens distress.
✘ Ask the woman to lie flat on her back: Worsens aortocaval compression.'),
('Midwifery · Labour & Delivery', 'A woman in labour wants to walk and change positions. The midwife should', '["Encourage mobility and upright positions as she wishes, while monitoring mother and baby", "Tie her to the bed for safety", "Restrict her to one position only", "Insist she stays in bed on her back"]'::jsonb, 0, '✔ Encourage mobility and upright positions as she wishes, while monitoring mother and baby: Upright positions shorten labour and reduce the need for interventions.

Why the other options are wrong:
✘ Insist she stays in bed on her back: Not evidence-based.
✘ Restrict her to one position only: Freedom of movement is encouraged.
✘ Tie her to the bed for safety: Unacceptable.'),
('Midwifery · Family Planning & Reproductive Health', 'A 17-year-old asks the nurse for contraception and says she does not want her parents to know. The nurse should', '["Give her any pill without assessment", "Provide confidential, non-judgemental counselling on suitable methods including condoms for STI protection, while assessing for any abuse or coercion", "Shout at her for being sexually active", "Refuse and inform her parents immediately"]'::jsonb, 1, '✔ Provide confidential, non-judgemental counselling on suitable methods including condoms for STI protection, while assessing for any abuse or coercion: Adolescent-friendly services increase uptake and reduce unplanned pregnancy.

Why the other options are wrong:
✘ Refuse and inform her parents immediately: Discourages young people from seeking care.
✘ Shout at her for being sexually active: Judgemental.
✘ Give her any pill without assessment: Counselling and assessment are needed.'),
('Midwifery · Family Planning & Reproductive Health', 'A woman on the combined pill missed two pills in the first week of the pack and had unprotected sex. The nurse should advise her to', '["Take all missed pills plus double doses for a week", "Do nothing because two missed pills do not matter", "Take the most recent missed pill now, continue the pack, use condoms for 7 days and consider emergency contraception", "Stop the pill completely"]'::jsonb, 2, '✔ Take the most recent missed pill now, continue the pack, use condoms for 7 days and consider emergency contraception: Missed pills in week 1 carry the highest risk because the ovaries are less suppressed after the pill-free interval.

Why the other options are wrong:
✘ Stop the pill completely: Increases pregnancy risk.
✘ Take all missed pills plus double doses for a week: Not recommended.
✘ Do nothing because two missed pills do not matter: Two or more missed pills reduce protection.'),
('Midwifery · Family Planning & Reproductive Health', 'A woman with sickle cell disease asks which contraceptive is suitable. A good option is', '["No contraception at all is safe for her", "Combined pills as the only option", "Only permanent sterilisation", "Progestogen-only methods such as DMPA or an implant"]'::jsonb, 3, '✔ Progestogen-only methods such as DMPA or an implant: DMPA may reduce sickle crises; combined pills carry higher thrombosis risk in some women.

Why the other options are wrong:
✘ No contraception at all is safe for her: She can use many methods.
✘ Only permanent sterilisation: Many reversible options exist.
✘ Combined pills as the only option: Progestogen-only methods are often preferred.');

insert into public.questions (id, topic, source, q, opts, ans_idx, exp, category, category_icon, is_active, is_legacy, programme)
select (select coalesce(max(id), 0) from public.questions) + row_number() over (order by d.n),
       d.category, 'General Nursing Practice Bank 16 (Dec 2026)', d.q, d.opts, d.ans_idx, d.exp, d.category, '', true, false, 'gen'
  from pn_new d
 where not exists (
   select 1 from public.questions y
    where y.programme = 'gen' and y.q = d.q
 );

insert into public.questions (id, topic, source, q, opts, ans_idx, exp, category, category_icon, is_active, is_legacy, programme)
select (select coalesce(max(id), 0) from public.questions) + row_number() over (order by d.n),
       d.category, 'General Nursing Practice Bank 16 (Dec 2026)', d.q, d.opts, d.ans_idx, d.exp, d.category, '', true, false, 'mid'
  from pn_new d
 where d.category like 'Midwifery · %' and not exists (
   select 1 from public.questions y
    where y.programme = 'mid' and y.q = d.q
 );

select programme, count(*) as council_qa_questions
  from public.questions
 where programme in ('gen','mid') and source = 'General Nursing Practice Bank 16 (Dec 2026)'
 group by programme order by programme;

commit;
