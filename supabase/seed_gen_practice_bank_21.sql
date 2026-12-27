-- General Nursing Practice Bank 21: Medical-Surgical by body system part 2 (diabetes, GI and liver, neuro, fractures, cancer care)
-- (55 questions). Each explanation says why the right answer is right and why each wrong option is wrong.
-- Run in the Supabase SQL editor. Safe to run more than once: a question already in that app's bank
-- (same wording) is skipped. All questions go to the General Nursing & Midwifery app (gen);
-- the 'Midwifery · ...' questions are also added to the Midwifery app (mid).
--   GNS 122–320 · Medical-Surgical Nursing: 55
set lock_timeout = '10s';
begin;
create temporary table pn_new (n serial, category text, q text, opts jsonb, ans_idx int, exp text) on commit drop;
insert into pn_new (category, q, opts, ans_idx, exp) values
('GNS 122–320 · Medical-Surgical Nursing', 'Type 1 diabetes differs from type 2 because type 1', '["Results from autoimmune destruction of beta cells, so the patient makes little or no insulin and needs insulin for life", "Always starts after age 60", "Never causes ketoacidosis", "Is treated with diet alone"]'::jsonb, 0, '✔ Results from autoimmune destruction of beta cells, so the patient makes little or no insulin and needs insulin for life: Type 2 involves insulin resistance and is linked with obesity and inactivity.

Why the other options are wrong:
✘ Always starts after age 60: Type 1 usually starts in children and young adults.
✘ Is treated with diet alone: Insulin is essential.
✘ Never causes ketoacidosis: DKA is typical of type 1.'),
('GNS 122–320 · Medical-Surgical Nursing', 'HbA1c is useful because it reflects', '["Average blood glucose over the previous 2–3 months", "Blood glucose at that moment only", "Kidney function", "Cholesterol level"]'::jsonb, 0, '✔ Average blood glucose over the previous 2–3 months: A level of 48 mmol/mol (6.5%) or more supports a diagnosis of diabetes.

Why the other options are wrong:
✘ Blood glucose at that moment only: That is a finger-prick glucose.
✘ Kidney function: Not correct.
✘ Cholesterol level: Not correct.'),
('GNS 122–320 · Medical-Surgical Nursing', 'The oral drug usually used first in type 2 diabetes is', '["Glibenclamide as first choice in every patient", "Metformin", "Aspirin", "Insulin glargine tablets"]'::jsonb, 1, '✔ Metformin: It reduces glucose production by the liver and rarely causes hypoglycaemia on its own.

Why the other options are wrong:
✘ Glibenclamide as first choice in every patient: It can cause hypoglycaemia.
✘ Insulin glargine tablets: Insulin is not given orally.
✘ Aspirin: Not a diabetes drug.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Older patients taking sulphonylureas such as glibenclamide are at particular risk of', '["Hair loss", "Hypoglycaemia, especially if they miss meals or have kidney impairment", "Orange urine", "Hyperkalaemia"]'::jsonb, 1, '✔ Hypoglycaemia, especially if they miss meals or have kidney impairment: Teach regular meals and recognition of low sugar.

Why the other options are wrong:
✘ Hyperkalaemia: Not typical.
✘ Orange urine: Not related.
✘ Hair loss: Not typical.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Lipohypertrophy at insulin injection sites is prevented by', '["Massaging the site hard after injection", "Injecting into muscle", "Rotating injection sites", "Injecting into the same spot every time"]'::jsonb, 2, '✔ Rotating injection sites: Repeated injections in one place cause lumpy fatty tissue and unpredictable absorption.

Why the other options are wrong:
✘ Injecting into the same spot every time: Causes lipohypertrophy.
✘ Injecting into muscle: Insulin is given subcutaneously.
✘ Massaging the site hard after injection: Not the prevention.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Unopened insulin vials should be stored', '["In direct sunlight", "In a refrigerator at 2–8 °C, never frozen", "In a hot car", "In the freezer"]'::jsonb, 1, '✔ In a refrigerator at 2–8 °C, never frozen: The vial in use can be kept at room temperature for about 4 weeks, away from heat and sunlight.

Why the other options are wrong:
✘ In the freezer: Freezing destroys insulin.
✘ In direct sunlight: Heat destroys insulin.
✘ In a hot car: Heat destroys insulin.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A conscious patient with blood glucose of 3.0 mmol/l should first receive', '["Their usual insulin dose", "15–20 g of fast-acting carbohydrate such as glucose tablets or sugary drink, then recheck after 15 minutes", "A protein-only snack", "Nothing until the next meal"]'::jsonb, 1, '✔ 15–20 g of fast-acting carbohydrate such as glucose tablets or sugary drink, then recheck after 15 minutes: Follow with a longer-acting carbohydrate snack once glucose is above 4 mmol/l.

Why the other options are wrong:
✘ Their usual insulin dose: Would lower glucose further.
✘ A protein-only snack: Acts too slowly.
✘ Nothing until the next meal: Delay is dangerous.'),
('GNS 122–320 · Medical-Surgical Nursing', 'An unconscious diabetic patient with blood glucose of 1.8 mmol/l should receive', '["IV glucose (e.g. 10% glucose, or 50 ml of 50%) or IM glucagon", "Sugar water poured into the mouth", "Oral metformin", "Insulin"]'::jsonb, 0, '✔ IV glucose (e.g. 10% glucose, or 50 ml of 50%) or IM glucagon: Never put food or drink in the mouth of an unconscious patient.

Why the other options are wrong:
✘ Sugar water poured into the mouth: Risk of aspiration.
✘ Insulin: Would worsen hypoglycaemia.
✘ Oral metformin: Not appropriate.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Kussmaul breathing in diabetic ketoacidosis is', '["Deep, rapid breathing as the body tries to blow off carbon dioxide to correct acidosis", "Wheezing from asthma", "Slow, shallow breathing", "Breath-holding"]'::jsonb, 0, '✔ Deep, rapid breathing as the body tries to blow off carbon dioxide to correct acidosis: Fruity (acetone) breath is often present.

Why the other options are wrong:
✘ Slow, shallow breathing: Not Kussmaul breathing.
✘ Wheezing from asthma: Not related.
✘ Breath-holding: Not correct.'),
('GNS 122–320 · Medical-Surgical Nursing', 'In treating DKA, potassium must be monitored closely because', '["Potassium cures DKA", "Potassium always rises with insulin", "Insulin moves potassium into cells, so blood potassium can fall dangerously during treatment", "Potassium is not affected in DKA"]'::jsonb, 2, '✔ Insulin moves potassium into cells, so blood potassium can fall dangerously during treatment: Potassium is added to IV fluids as guided by results.

Why the other options are wrong:
✘ Potassium always rises with insulin: It falls.
✘ Potassium is not affected in DKA: It is.
✘ Potassium cures DKA: It does not.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Hyperosmolar hyperglycaemic state (HHS) differs from DKA because HHS', '["Occurs only in children", "Occurs mainly in type 2 diabetes with very high glucose and severe dehydration but little ketosis", "Has normal blood glucose", "Has very high ketones"]'::jsonb, 1, '✔ Occurs mainly in type 2 diabetes with very high glucose and severe dehydration but little ketosis: It develops over days and often affects older people.

Why the other options are wrong:
✘ Has very high ketones: That is DKA.
✘ Occurs only in children: It mainly affects older adults.
✘ Has normal blood glucose: Glucose is very high.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Microvascular complications of diabetes include', '["Asthma", "Stroke and heart attack only", "Hearing loss only", "Retinopathy, nephropathy and neuropathy"]'::jsonb, 3, '✔ Retinopathy, nephropathy and neuropathy: Good control of glucose and BP reduces them; screen eyes, urine and feet yearly.

Why the other options are wrong:
✘ Stroke and heart attack only: These are macrovascular.
✘ Asthma: Not a complication.
✘ Hearing loss only: Not the classic microvascular triad.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Correct diabetic foot care advice includes', '["Soaking the feet in hot water daily", "Walking barefoot to toughen the skin", "Inspecting the feet daily, washing and drying carefully, never walking barefoot, and reporting any wound early", "Cutting corns with a razor blade"]'::jsonb, 2, '✔ Inspecting the feet daily, washing and drying carefully, never walking barefoot, and reporting any wound early: Neuropathy means injuries may not be felt.

Why the other options are wrong:
✘ Soaking the feet in hot water daily: Risk of burns.
✘ Cutting corns with a razor blade: Risk of infection.
✘ Walking barefoot to toughen the skin: Risk of injury.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Haematemesis means', '["Black stools", "Coughing blood", "Vomiting blood", "Passing blood in urine"]'::jsonb, 2, '✔ Vomiting blood: Coffee-ground vomit suggests blood that has been partly digested in the stomach.

Why the other options are wrong:
✘ Passing blood in urine: That is haematuria.
✘ Coughing blood: That is haemoptysis.
✘ Black stools: That is melaena.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Melaena is', '["Black, tarry, foul-smelling stool caused by bleeding from the upper GI tract", "Watery diarrhoea", "Pale clay-coloured stool", "Fresh red blood from the rectum"]'::jsonb, 0, '✔ Black, tarry, foul-smelling stool caused by bleeding from the upper GI tract: Fresh red blood per rectum usually comes from the lower GI tract.

Why the other options are wrong:
✘ Fresh red blood from the rectum: Usually lower GI bleeding.
✘ Pale clay-coloured stool: Suggests obstructive jaundice.
✘ Watery diarrhoea: Not melaena.'),
('GNS 122–320 · Medical-Surgical Nursing', 'The main causes of peptic ulcer disease are', '["Drinking water", "Helicobacter pylori infection and NSAID use", "Too much sleep", "Eating pepper only"]'::jsonb, 1, '✔ Helicobacter pylori infection and NSAID use: Treatment includes a proton pump inhibitor and antibiotics to clear H. pylori.

Why the other options are wrong:
✘ Eating pepper only: Not a main cause.
✘ Drinking water: Not a cause.
✘ Too much sleep: Not a cause.'),
('GNS 122–320 · Medical-Surgical Nursing', 'The immediate management of a patient vomiting blood with a fast pulse includes', '["Airway protection, two large-bore IV cannulae, bloods and crossmatch, fluids and blood, nil by mouth and preparation for endoscopy", "Giving a large meal", "Lying flat on the back while vomiting", "Discharging with antacids"]'::jsonb, 0, '✔ Airway protection, two large-bore IV cannulae, bloods and crossmatch, fluids and blood, nil by mouth and preparation for endoscopy: Monitor pulse, BP and urine output closely.

Why the other options are wrong:
✘ Giving a large meal: Must be nil by mouth.
✘ Discharging with antacids: This is an emergency.
✘ Lying flat on the back while vomiting: Risk of aspiration.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Pale stools, dark urine and itching suggest', '["Dehydration only", "Obstructive (post-hepatic) jaundice", "Normal physiology", "Haemolytic jaundice"]'::jsonb, 1, '✔ Obstructive (post-hepatic) jaundice: Bile cannot reach the gut, so stools are pale and conjugated bilirubin enters the urine.

Why the other options are wrong:
✘ Haemolytic jaundice: Urine is not dark and stools are normal.
✘ Normal physiology: Not normal.
✘ Dehydration only: Not consistent.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Hepatitis A is mainly spread by', '["Mosquito bites", "The faecal–oral route through contaminated food and water", "Blood transfusion only", "Sexual contact only"]'::jsonb, 1, '✔ The faecal–oral route through contaminated food and water: It usually resolves; hepatitis B and C spread by blood and body fluids.

Why the other options are wrong:
✘ Blood transfusion only: Not the main route.
✘ Mosquito bites: Not correct.
✘ Sexual contact only: Not the main route.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Health workers are protected against hepatitis B mainly by', '["A full course of hepatitis B vaccine and standard precautions", "Avoiding all patients with jaundice", "Drinking herbal tea", "Taking antibiotics monthly"]'::jsonb, 0, '✔ A full course of hepatitis B vaccine and standard precautions: Check antibody response after vaccination where possible.

Why the other options are wrong:
✘ Taking antibiotics monthly: Not effective.
✘ Avoiding all patients with jaundice: Not practical or sufficient.
✘ Drinking herbal tea: Not effective.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Lactulose is given in hepatic encephalopathy to', '["Cure cirrhosis", "Reduce ammonia absorption from the gut by producing 2–3 soft stools a day", "Stop diarrhoea", "Increase protein absorption"]'::jsonb, 1, '✔ Reduce ammonia absorption from the gut by producing 2–3 soft stools a day: Also treat triggers such as bleeding, infection and constipation.

Why the other options are wrong:
✘ Increase protein absorption: Not its aim.
✘ Stop diarrhoea: It causes loose stools deliberately.
✘ Cure cirrhosis: It does not.'),
('GNS 122–320 · Medical-Surgical Nursing', 'The commonest type of stroke is', '["Ischaemic stroke caused by a blocked artery (about 80%)", "Migraine", "Bell''s palsy", "Haemorrhagic stroke (about 80%)"]'::jsonb, 0, '✔ Ischaemic stroke caused by a blocked artery (about 80%): Haemorrhagic stroke from a burst vessel is less common but more often fatal.

Why the other options are wrong:
✘ Haemorrhagic stroke (about 80%): It is about 20%.
✘ Migraine: Not a stroke.
✘ Bell''s palsy: Not a stroke.'),
('GNS 122–320 · Medical-Surgical Nursing', 'The main risk factor for stroke in Nigeria is', '["Asthma", "Low blood pressure", "Uncontrolled hypertension", "Short stature"]'::jsonb, 2, '✔ Uncontrolled hypertension: Others include diabetes, smoking, atrial fibrillation, sickle cell disease and high cholesterol.

Why the other options are wrong:
✘ Low blood pressure: Not the main risk.
✘ Asthma: Not a risk factor.
✘ Short stature: Not a risk factor.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Before a stroke patient is given oral food, fluids or tablets, the nurse must', '["Perform or arrange a swallow screen, keeping the patient nil by mouth until it is passed", "Lie the patient flat for meals", "Give tablets crushed in water immediately", "Give a glass of water to test swallowing quickly"]'::jsonb, 0, '✔ Perform or arrange a swallow screen, keeping the patient nil by mouth until it is passed: Dysphagia is common and causes aspiration pneumonia.

Why the other options are wrong:
✘ Give a glass of water to test swallowing quickly: Large volumes risk aspiration.
✘ Lie the patient flat for meals: Patients should sit upright.
✘ Give tablets crushed in water immediately: Assess swallowing first.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Positioning a stroke patient with a weak arm should include', '["Tying the arm to the bed", "Supporting the affected shoulder and arm on a pillow to prevent subluxation and pain", "Pulling the patient up by the weak arm", "Leaving the arm hanging off the bed"]'::jsonb, 1, '✔ Supporting the affected shoulder and arm on a pillow to prevent subluxation and pain: Also turn regularly and start early mobilisation with physiotherapy.

Why the other options are wrong:
✘ Pulling the patient up by the weak arm: Causes shoulder injury.
✘ Leaving the arm hanging off the bed: Causes subluxation.
✘ Tying the arm to the bed: Not appropriate.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A head-injured patient with a GCS of 7 has', '["A normal level of consciousness", "A mild head injury", "A severe head injury and cannot reliably protect their airway", "A moderate head injury"]'::jsonb, 2, '✔ A severe head injury and cannot reliably protect their airway: Call for help; airway protection (often intubation) is needed.

Why the other options are wrong:
✘ A mild head injury: Mild is 13–15.
✘ A moderate head injury: Moderate is 9–12.
✘ A normal level of consciousness: Normal is 15.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A fall in GCS of 2 or more points in a head-injured patient should be', '["Ignored if the patient is sleeping", "Treated with a sedative", "Recorded only at the next shift", "Reported immediately, as it suggests worsening brain injury such as a bleed"]'::jsonb, 3, '✔ Reported immediately, as it suggests worsening brain injury such as a bleed: Also check pupils and limb power.

Why the other options are wrong:
✘ Ignored if the patient is sleeping: Sleeping patients must be woken for assessment.
✘ Recorded only at the next shift: Report now.
✘ Treated with a sedative: Sedation masks deterioration.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Nursing care to reduce raised intracranial pressure includes', '["Giving large volumes of hypotonic fluid", "Encouraging coughing and straining", "Raising the head of the bed to 30° with the head in the midline, avoiding tight neck ties, and maintaining normal oxygen, BP and temperature", "Lying the patient flat with the head turned to the side"]'::jsonb, 2, '✔ Raising the head of the bed to 30° with the head in the midline, avoiding tight neck ties, and maintaining normal oxygen, BP and temperature: These help venous drainage from the brain.

Why the other options are wrong:
✘ Lying the patient flat with the head turned to the side: Impairs venous drainage.
✘ Encouraging coughing and straining: Raises ICP.
✘ Giving large volumes of hypotonic fluid: Can worsen brain swelling.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Status epilepticus is defined as', '["A single seizure lasting 30 seconds", "Fainting after standing", "A seizure lasting more than 5 minutes, or repeated seizures without recovery in between", "Any headache"]'::jsonb, 2, '✔ A seizure lasting more than 5 minutes, or repeated seizures without recovery in between: It is an emergency needing a benzodiazepine and airway support.

Why the other options are wrong:
✘ A single seizure lasting 30 seconds: Not status.
✘ Fainting after standing: Not a seizure.
✘ Any headache: Not a seizure.'),
('GNS 122–320 · Medical-Surgical Nursing', 'The first-line drug for stopping a prolonged seizure is', '["Insulin", "Paracetamol", "A benzodiazepine such as IV lorazepam, IV or rectal diazepam, or buccal midazolam", "Antibiotics"]'::jsonb, 2, '✔ A benzodiazepine such as IV lorazepam, IV or rectal diazepam, or buccal midazolam: If seizures continue, phenytoin or another drug is given.

Why the other options are wrong:
✘ Paracetamol: Not an anticonvulsant.
✘ Insulin: Not used unless hyperglycaemic.
✘ Antibiotics: Not for seizures.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Close contacts of a patient with meningococcal meningitis should', '["Be ignored", "Receive steroids only", "Receive antibiotic prophylaxis (e.g. ciprofloxacin or rifampicin) as directed by public health", "Avoid all hospitals"]'::jsonb, 2, '✔ Receive antibiotic prophylaxis (e.g. ciprofloxacin or rifampicin) as directed by public health: Cases must be reported, especially in the meningitis belt.

Why the other options are wrong:
✘ Be ignored: They are at risk.
✘ Receive steroids only: Not prophylaxis.
✘ Avoid all hospitals: Not appropriate.'),
('GNS 122–320 · Medical-Surgical Nursing', 'The "meningitis belt" in Nigeria refers to', '["An area free of meningitis", "Coastal areas during the rainy season only", "Northern states where meningococcal outbreaks occur mainly in the dry season", "A belt worn by patients"]'::jsonb, 2, '✔ Northern states where meningococcal outbreaks occur mainly in the dry season: Vaccination campaigns (MenAfriVac and newer vaccines) reduce outbreaks.

Why the other options are wrong:
✘ Coastal areas during the rainy season only: Not the main area.
✘ A belt worn by patients: Not correct.
✘ An area free of meningitis: Not correct.'),
('GNS 122–320 · Medical-Surgical Nursing', 'An open (compound) fracture is dangerous mainly because of', '["There is no pain", "The bone never heals", "The high risk of infection, so antibiotics, tetanus cover and surgical cleaning are needed", "It cannot bleed"]'::jsonb, 2, '✔ The high risk of infection, so antibiotics, tetanus cover and surgical cleaning are needed: Cover the wound with a sterile dressing and splint the limb.

Why the other options are wrong:
✘ The bone never heals: It can heal with care.
✘ There is no pain: Usually very painful.
✘ It cannot bleed: It may bleed heavily.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A greenstick fracture is', '["An incomplete fracture seen in children, where the bone bends and breaks on one side", "A fracture that breaks the skin", "A fracture with many fragments", "A fracture through diseased bone"]'::jsonb, 0, '✔ An incomplete fracture seen in children, where the bone bends and breaks on one side: Children''s bones are softer and more flexible.

Why the other options are wrong:
✘ A fracture with many fragments: That is comminuted.
✘ A fracture through diseased bone: That is pathological.
✘ A fracture that breaks the skin: That is open.'),
('GNS 122–320 · Medical-Surgical Nursing', 'The first stage of bone healing is', '["Remodelling", "Haematoma formation around the broken bone ends", "Hard callus", "Calcification of muscles"]'::jsonb, 1, '✔ Haematoma formation around the broken bone ends: Followed by granulation/soft callus, hard callus and remodelling.

Why the other options are wrong:
✘ Remodelling: That is the last stage.
✘ Hard callus: A later stage.
✘ Calcification of muscles: Not a stage.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A patient with a new plaster cast should be advised to', '["Ignore tingling in the fingers", "Scratch under the cast with a stick", "Cover it with plastic immediately while still wet", "Keep it dry, elevate the limb, avoid pushing objects inside, and report severe pain, numbness, swelling or a bad smell"]'::jsonb, 3, '✔ Keep it dry, elevate the limb, avoid pushing objects inside, and report severe pain, numbness, swelling or a bad smell: A new plaster takes 24–48 hours to dry fully.

Why the other options are wrong:
✘ Scratch under the cast with a stick: Causes wounds and infection.
✘ Cover it with plastic immediately while still wet: It needs air to dry.
✘ Ignore tingling in the fingers: A sign of compression.'),
('GNS 122–320 · Medical-Surgical Nursing', 'The earliest sign of compartment syndrome is', '["Mild itching", "Absent pulse", "Warm, pink fingers", "Pain out of proportion to the injury, worse on passive stretching of the muscles"]'::jsonb, 3, '✔ Pain out of proportion to the injury, worse on passive stretching of the muscles: Pulselessness is a late sign; act early to save the limb.

Why the other options are wrong:
✘ Absent pulse: A late sign.
✘ Warm, pink fingers: Normal.
✘ Mild itching: Not typical.'),
('GNS 122–320 · Medical-Surgical Nursing', 'When caring for a patient in traction, the nurse should', '["Never check the pin sites", "Rest the weights on the floor at night", "Remove the weights for visitors", "Keep the weights hanging freely off the floor and the ropes on their pulleys, and check skin and pin sites daily"]'::jsonb, 3, '✔ Keep the weights hanging freely off the floor and the ropes on their pulleys, and check skin and pin sites daily: Incorrect traction reduces its effect and causes complications.

Why the other options are wrong:
✘ Rest the weights on the floor at night: Removes the traction force.
✘ Remove the weights for visitors: Not without orders.
✘ Never check the pin sites: Infection risk.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Fat embolism syndrome after a femoral fracture typically presents with', '["Breathlessness, low oxygen, confusion and a petechial rash 24–72 hours after the injury", "Itching only at the fracture site", "Immediate bleeding from the mouth", "Improvement of breathing"]'::jsonb, 0, '✔ Breathlessness, low oxygen, confusion and a petechial rash 24–72 hours after the injury: Give oxygen and call for medical help.

Why the other options are wrong:
✘ Itching only at the fracture site: Not typical.
✘ Immediate bleeding from the mouth: Not typical.
✘ Improvement of breathing: It worsens breathing.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Osteoporosis increases the risk of', '["Bone infection", "Joint dislocation only", "Fractures of the hip, wrist and spine after minor falls, mainly in older women", "Bone overgrowth"]'::jsonb, 2, '✔ Fractures of the hip, wrist and spine after minor falls, mainly in older women: Calcium, vitamin D, exercise and fall prevention reduce risk.

Why the other options are wrong:
✘ Bone infection: That is osteomyelitis.
✘ Bone overgrowth: Not correct.
✘ Joint dislocation only: Not the main risk.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A malignant tumour differs from a benign tumour because it', '["Never spreads", "Never needs treatment", "Grows quickly, invades surrounding tissue and can spread (metastasise) to distant organs", "Is always small"]'::jsonb, 2, '✔ Grows quickly, invades surrounding tissue and can spread (metastasise) to distant organs: Benign tumours are usually encapsulated and do not spread.

Why the other options are wrong:
✘ Is always small: Size does not define malignancy.
✘ Never needs treatment: Malignant tumours need treatment.
✘ Never spreads: Malignant tumours can spread.'),
('GNS 122–320 · Medical-Surgical Nursing', 'In the CAUTION warning signs of cancer, the "N" stands for', '["Nausea", "Numbness", "Nagging cough or hoarseness", "Night sweats only"]'::jsonb, 2, '✔ Nagging cough or hoarseness: CAUTION: Change in bowel/bladder habits, A sore that does not heal, Unusual bleeding, Thickening or lump, Indigestion or difficulty swallowing, Obvious change in a mole, Nagging cough.

Why the other options are wrong:
✘ Night sweats only: Not the CAUTION sign.
✘ Nausea: Not the CAUTION sign.
✘ Numbness: Not the CAUTION sign.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Cervical cancer can largely be prevented by', '["Antibiotics after every delivery", "Taking iron tablets", "HPV vaccination of girls aged 9–14 and regular cervical screening (VIA, Pap or HPV test)", "Avoiding all exercise"]'::jsonb, 2, '✔ HPV vaccination of girls aged 9–14 and regular cervical screening (VIA, Pap or HPV test): Most cervical cancer is caused by high-risk HPV types.

Why the other options are wrong:
✘ Antibiotics after every delivery: Not prevention.
✘ Avoiding all exercise: Not related.
✘ Taking iron tablets: Not prevention.'),
('GNS 122–320 · Medical-Surgical Nursing', 'In the TNM staging system, "M" stands for', '["Mucosa", "Mass of the patient", "Medication", "Metastasis (distant spread)"]'::jsonb, 3, '✔ Metastasis (distant spread): T is the size of the primary tumour and N is lymph node involvement.

Why the other options are wrong:
✘ Mass of the patient: Not correct.
✘ Medication: Not correct.
✘ Mucosa: Not correct.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Skin care during radiotherapy includes', '["Applying hot water bottles", "Removing the treatment marks", "Scrubbing the area hard daily", "Washing gently with lukewarm water, patting dry, not removing treatment marks, avoiding unprescribed creams, and protecting the area from sun"]'::jsonb, 3, '✔ Washing gently with lukewarm water, patting dry, not removing treatment marks, avoiding unprescribed creams, and protecting the area from sun: The skin in the treatment field becomes sore and can break down.

Why the other options are wrong:
✘ Scrubbing the area hard daily: Damages skin.
✘ Applying hot water bottles: Burns.
✘ Removing the treatment marks: The marks guide treatment.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Chemotherapy causes hair loss, mouth ulcers and low blood counts because it', '["Only affects cancer cells", "Increases blood counts", "Has no side effects", "Attacks rapidly dividing cells, including normal cells in hair follicles, gut lining and bone marrow"]'::jsonb, 3, '✔ Attacks rapidly dividing cells, including normal cells in hair follicles, gut lining and bone marrow: These effects are usually temporary.

Why the other options are wrong:
✘ Only affects cancer cells: It also affects normal fast-dividing cells.
✘ Increases blood counts: It lowers them.
✘ Has no side effects: Side effects are common.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A patient on chemotherapy develops a temperature of 38.5 °C. The nurse should', '["Treat it as possible neutropenic sepsis, take blood cultures and give IV antibiotics within 1 hour as prescribed", "Send the patient home", "Give paracetamol and wait 24 hours", "Stop all fluids"]'::jsonb, 0, '✔ Treat it as possible neutropenic sepsis, take blood cultures and give IV antibiotics within 1 hour as prescribed: Infection can kill quickly when neutrophils are low.

Why the other options are wrong:
✘ Give paracetamol and wait 24 hours: Dangerous delay.
✘ Send the patient home: This is an emergency.
✘ Stop all fluids: Not appropriate.'),
('GNS 122–320 · Medical-Surgical Nursing', 'When handling cytotoxic drugs, the nurse should', '["Wear double gloves, a long-sleeved gown and eye protection, and dispose of waste in labelled cytotoxic bins", "Prepare them in the patient''s room without protection", "Pour spills down the sink", "Eat while preparing them"]'::jsonb, 0, '✔ Wear double gloves, a long-sleeved gown and eye protection, and dispose of waste in labelled cytotoxic bins: Cytotoxic drugs can harm staff through skin contact and inhalation.

Why the other options are wrong:
✘ Prepare them in the patient''s room without protection: Unsafe.
✘ Eat while preparing them: Unsafe.
✘ Pour spills down the sink: Unsafe.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Extravasation during chemotherapy means', '["The drug leaks out of the vein into surrounding tissue, which can cause severe tissue damage with vesicant drugs", "The drug is given orally", "The patient vomits", "The drug works faster"]'::jsonb, 0, '✔ The drug leaks out of the vein into surrounding tissue, which can cause severe tissue damage with vesicant drugs: Stop the infusion at once and follow the extravasation protocol.

Why the other options are wrong:
✘ The drug works faster: Not correct.
✘ The patient vomits: Not the meaning.
✘ The drug is given orally: Not correct.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Body fluids of patients who have received chemotherapy should be handled', '["By mixing them with food waste", "Without any precautions", "With gloves and apron for about 48 hours after treatment, as urine, vomit and stool contain the drug", "Only by the patient''s family"]'::jsonb, 2, '✔ With gloves and apron for about 48 hours after treatment, as urine, vomit and stool contain the drug: Double-flush toilets where advised.

Why the other options are wrong:
✘ Without any precautions: Exposure risk.
✘ Only by the patient''s family: Staff are responsible.
✘ By mixing them with food waste: Unsafe.'),
('GNS 122–320 · Medical-Surgical Nursing', 'The WHO analgesic ladder recommends that cancer pain medicine is given', '["Only at night", "Only by injection", "By the mouth, by the clock, by the ladder, and for the individual", "Only when the pain is unbearable"]'::jsonb, 2, '✔ By the mouth, by the clock, by the ladder, and for the individual: Regular dosing prevents pain returning, stepping up as needed.

Why the other options are wrong:
✘ Only when the pain is unbearable: Pain should be prevented.
✘ Only by injection: Oral is preferred.
✘ Only at night: Regular round-the-clock dosing.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Step 3 of the WHO analgesic ladder for severe pain uses', '["Codeine alone", "No medicine", "Paracetamol alone", "A strong opioid such as morphine, with or without a non-opioid and adjuvants"]'::jsonb, 3, '✔ A strong opioid such as morphine, with or without a non-opioid and adjuvants: Fear of addiction should not stop opioid use in cancer pain.

Why the other options are wrong:
✘ Paracetamol alone: That is step 1.
✘ Codeine alone: That is step 2.
✘ No medicine: Pain must be treated.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A patient on regular morphine should also routinely receive', '["Insulin", "An antibiotic", "A laxative to prevent constipation", "A diuretic"]'::jsonb, 2, '✔ A laxative to prevent constipation: Opioids almost always cause constipation; nausea and drowsiness usually settle.

Why the other options are wrong:
✘ An antibiotic: Not routine.
✘ Insulin: Not routine.
✘ A diuretic: Not routine.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A common cancer in Nigerian women that can be detected early by breast self-awareness and clinical examination is', '["Breast cancer", "Prostate cancer", "Retinoblastoma", "Testicular cancer"]'::jsonb, 0, '✔ Breast cancer: Many women present late; early detection improves survival.

Why the other options are wrong:
✘ Prostate cancer: Occurs in men.
✘ Testicular cancer: Occurs in men.
✘ Retinoblastoma: A childhood eye cancer.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Hepatitis B vaccination helps prevent which cancer?', '["Lung cancer", "Skin cancer", "Liver cancer (hepatocellular carcinoma)", "Bone cancer"]'::jsonb, 2, '✔ Liver cancer (hepatocellular carcinoma): Chronic hepatitis B is a major cause of liver cancer in Nigeria.

Why the other options are wrong:
✘ Lung cancer: Linked mainly to smoking.
✘ Skin cancer: Linked to sun exposure.
✘ Bone cancer: Not prevented by hepatitis B vaccine.');

insert into public.questions (id, topic, source, q, opts, ans_idx, exp, category, category_icon, is_active, is_legacy, programme)
select (select coalesce(max(id), 0) from public.questions) + row_number() over (order by d.n),
       d.category, 'General Nursing Practice Bank 21 (Dec 2026)', d.q, d.opts, d.ans_idx, d.exp, d.category, '', true, false, 'gen'
  from pn_new d
 where not exists (
   select 1 from public.questions y
    where y.programme = 'gen' and y.q = d.q
 );

insert into public.questions (id, topic, source, q, opts, ans_idx, exp, category, category_icon, is_active, is_legacy, programme)
select (select coalesce(max(id), 0) from public.questions) + row_number() over (order by d.n),
       d.category, 'General Nursing Practice Bank 21 (Dec 2026)', d.q, d.opts, d.ans_idx, d.exp, d.category, '', true, false, 'mid'
  from pn_new d
 where d.category like 'Midwifery · %' and not exists (
   select 1 from public.questions y
    where y.programme = 'mid' and y.q = d.q
 );

select programme, count(*) as council_qa_questions
  from public.questions
 where programme in ('gen','mid') and source = 'General Nursing Practice Bank 21 (Dec 2026)'
 group by programme order by programme;

commit;
