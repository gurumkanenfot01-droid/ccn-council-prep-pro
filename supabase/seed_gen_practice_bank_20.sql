-- General Nursing Practice Bank 20: Child Health (GNS 312/321), matched to the new illustrated Child Health lessons
-- (43 questions). Each explanation says why the right answer is right and why each wrong option is wrong.
-- Run in the Supabase SQL editor. Safe to run more than once: a question already in that app's bank
-- (same wording) is skipped. All questions go to the General Nursing & Midwifery app (gen);
-- the 'Midwifery · ...' questions are also added to the Midwifery app (mid).
--   GNS 312/321 · Child Health: 43
set lock_timeout = '10s';
begin;
create temporary table pn_new (n serial, category text, q text, opts jsonb, ans_idx int, exp text) on commit drop;
insert into pn_new (category, q, opts, ans_idx, exp) values
('GNS 312/321 · Child Health', 'A useful formula to estimate the weight of a child aged 1–10 years is', '["(Age in years + 4) × 2 kg", "Age × 10 kg", "Age × 0.5 kg", "Age + 1 kg"]'::jsonb, 0, '✔ (Age in years + 4) × 2 kg: For example a 3-year-old is about (3 + 4) × 2 = 14 kg; always weigh when possible.

Why the other options are wrong:
✘ Age × 10 kg: Far too heavy.
✘ Age + 1 kg: Far too light.
✘ Age × 0.5 kg: Far too light.'),
('GNS 312/321 · Child Health', 'On a child''s growth chart, the most important sign of a problem is', '["A growth line that is flat or falling across centile lines", "A line rising parallel to the centile lines", "A single weight on the 50th centile", "A child who is heavier than a sibling"]'::jsonb, 0, '✔ A growth line that is flat or falling across centile lines: Growth faltering signals poor feeding, illness or other problems before the child looks thin.

Why the other options are wrong:
✘ A line rising parallel to the centile lines: That is normal growth.
✘ A single weight on the 50th centile: That is normal.
✘ A child who is heavier than a sibling: Not a sign of a problem.'),
('GNS 312/321 · Child Health', 'Stunting is measured as', '["Low weight-for-height", "Low height (length)-for-age below –2 Z-scores", "Low MUAC only", "High weight-for-height"]'::jsonb, 1, '✔ Low height (length)-for-age below –2 Z-scores: It reflects chronic undernutrition and infection, especially in the first 1,000 days.

Why the other options are wrong:
✘ Low weight-for-height: That is wasting.
✘ High weight-for-height: That is overweight.
✘ Low MUAC only: MUAC measures acute malnutrition.'),
('GNS 312/321 · Child Health', 'Development normally proceeds in a cephalocaudal direction, meaning', '["From the hands to the trunk", "From head to toe, so head control comes before sitting, and sitting before walking", "Randomly with no order", "From toe to head"]'::jsonb, 1, '✔ From head to toe, so head control comes before sitting, and sitting before walking: Proximodistal development goes from the centre to the limbs.

Why the other options are wrong:
✘ From toe to head: The opposite.
✘ Randomly with no order: Development follows a set order.
✘ From the hands to the trunk: That is the reverse of proximodistal.'),
('GNS 312/321 · Child Health', 'A baby should hold the head steady without support by about', '["2 years", "12 months", "3–4 months", "2 weeks"]'::jsonb, 2, '✔ 3–4 months: Poor head control after 4 months is a developmental concern.

Why the other options are wrong:
✘ 2 weeks: Too early.
✘ 12 months: Too late.
✘ 2 years: Far too late.'),
('GNS 312/321 · Child Health', 'Stranger anxiety usually begins at about', '["5 years", "8–9 months", "Birth", "2 weeks"]'::jsonb, 1, '✔ 8–9 months: It shows the baby has formed a strong attachment to the main carer.

Why the other options are wrong:
✘ 2 weeks: Too early.
✘ 5 years: Too late.
✘ Birth: Not present at birth.'),
('GNS 312/321 · Child Health', 'Most children say their first meaningful words at about', '["3 months", "12 months", "4 years", "6 weeks"]'::jsonb, 1, '✔ 12 months: No words by 18 months is a red flag needing hearing and developmental assessment.

Why the other options are wrong:
✘ 3 months: Too early.
✘ 4 years: Far too late.
✘ 6 weeks: Too early.'),
('GNS 312/321 · Child Health', 'A child who could walk and talk but has now lost these skills should', '["Be referred urgently, because loss of skills (regression) is always a red flag", "Be reassured that it is normal", "Only be given vitamins", "Be ignored until school age"]'::jsonb, 0, '✔ Be referred urgently, because loss of skills (regression) is always a red flag: It can indicate neurological disease, autism or other serious problems.

Why the other options are wrong:
✘ Be reassured that it is normal: Regression is not normal.
✘ Be ignored until school age: Delay is harmful.
✘ Only be given vitamins: Needs assessment.'),
('GNS 312/321 · Child Health', 'In GOBI-FFF, the letter "O" stands for', '["Oral rehydration therapy", "Obesity screening", "Oxygen therapy", "Operation"]'::jsonb, 0, '✔ Oral rehydration therapy: The strategies are Growth monitoring, Oral rehydration, Breastfeeding, Immunisation, Family planning, Female education and Food supplementation.

Why the other options are wrong:
✘ Oxygen therapy: Not part of GOBI.
✘ Obesity screening: Not part of GOBI.
✘ Operation: Not part of GOBI.'),
('GNS 312/321 · Child Health', 'In IMCI, the general danger signs in a child aged 2 months to 5 years are', '["Teething", "Runny nose and mild cough", "Not able to drink or breastfeed, vomits everything, convulsions, and lethargic or unconscious", "Mild fever with good feeding"]'::jsonb, 2, '✔ Not able to drink or breastfeed, vomits everything, convulsions, and lethargic or unconscious: Any one means the child needs urgent referral.

Why the other options are wrong:
✘ Runny nose and mild cough: Not danger signs.
✘ Mild fever with good feeding: Not danger signs.
✘ Teething: Not a danger sign.'),
('GNS 312/321 · Child Health', 'A pink classification in IMCI means', '["The child needs treatment at the clinic only", "The child needs urgent referral after pre-referral treatment", "The child is healthy", "The child can go home with no treatment"]'::jsonb, 1, '✔ The child needs urgent referral after pre-referral treatment: Yellow means specific treatment at the clinic; green means home care.

Why the other options are wrong:
✘ The child can go home with no treatment: That is green.
✘ The child needs treatment at the clinic only: That is yellow.
✘ The child is healthy: Not correct.'),
('GNS 312/321 · Child Health', 'Before giving an antimalarial to a child with fever in a malaria area, the health worker should', '["Wait 3 days for the fever to settle", "Give antimalarials to every child with fever without testing", "Give antibiotics only", "Confirm malaria with a rapid diagnostic test or microscopy"]'::jsonb, 3, '✔ Confirm malaria with a rapid diagnostic test or microscopy: "Test, treat, track" avoids missing other causes of fever such as pneumonia or meningitis.

Why the other options are wrong:
✘ Give antimalarials to every child with fever without testing: Leads to missed diagnoses.
✘ Wait 3 days for the fever to settle: Delay is dangerous.
✘ Give antibiotics only: Not if malaria is positive.'),
('GNS 312/321 · Child Health', 'Teach-back during counselling means', '["The nurse reading the instructions twice", "Giving written instructions only", "Asking the mother to explain or show in her own words how she will give the treatment", "The mother teaching other mothers in the ward"]'::jsonb, 2, '✔ Asking the mother to explain or show in her own words how she will give the treatment: It checks understanding and corrects mistakes before she goes home.

Why the other options are wrong:
✘ The nurse reading the instructions twice: That does not check understanding.
✘ The mother teaching other mothers in the ward: Not the meaning.
✘ Giving written instructions only: Many mothers cannot read them.'),
('GNS 312/321 · Child Health', 'Chest indrawing in a child means', '["Noisy breathing on expiration", "A barking cough", "The lower chest wall goes in when the child breathes in", "The chest moves out when breathing in"]'::jsonb, 2, '✔ The lower chest wall goes in when the child breathes in: It is a sign of pneumonia or severe respiratory distress.

Why the other options are wrong:
✘ The chest moves out when breathing in: That is normal.
✘ A barking cough: That suggests croup.
✘ Noisy breathing on expiration: That is wheeze.'),
('GNS 312/321 · Child Health', 'Fast breathing in a child aged 2 to 12 months is', '["50 breaths per minute or more", "20 breaths per minute or more", "70 breaths per minute or more", "30 breaths per minute or more"]'::jsonb, 0, '✔ 50 breaths per minute or more: Cut-offs are 60 under 2 months, 50 at 2–12 months and 40 at 1–5 years.

Why the other options are wrong:
✘ 30 breaths per minute or more: Normal for this age.
✘ 70 breaths per minute or more: Too high a cut-off.
✘ 20 breaths per minute or more: Normal or slow.'),
('GNS 312/321 · Child Health', 'The first-line antibiotic for pneumonia without danger signs in IMCI is', '["Cough syrup only", "Oral amoxicillin, with follow-up after 3 days", "Metronidazole", "Chloramphenicol injection"]'::jsonb, 1, '✔ Oral amoxicillin, with follow-up after 3 days: It is given as dispersible tablets twice daily.

Why the other options are wrong:
✘ Chloramphenicol injection: Not first-line.
✘ Cough syrup only: Does not treat pneumonia.
✘ Metronidazole: Not effective for pneumonia.'),
('GNS 312/321 · Child Health', 'Croup typically causes', '["A barking cough, hoarse voice and inspiratory stridor in a child aged 6 months to 3 years", "Expiratory wheeze only", "Productive cough for months", "High fever, drooling and a toxic child"]'::jsonb, 0, '✔ A barking cough, hoarse voice and inspiratory stridor in a child aged 6 months to 3 years: It is usually viral and treated with oral dexamethasone.

Why the other options are wrong:
✘ Expiratory wheeze only: That suggests asthma or bronchiolitis.
✘ High fever, drooling and a toxic child: That suggests epiglottitis.
✘ Productive cough for months: That suggests chronic lung disease.'),
('GNS 312/321 · Child Health', 'Bronchiolitis mainly affects', '["Newborns with jaundice only", "Infants under 1 year, usually caused by respiratory syncytial virus (RSV)", "Adults over 60", "Adolescents only"]'::jsonb, 1, '✔ Infants under 1 year, usually caused by respiratory syncytial virus (RSV): Treatment is supportive: oxygen, nasal suction and small frequent feeds.

Why the other options are wrong:
✘ Adolescents only: Not typical.
✘ Adults over 60: Not typical.
✘ Newborns with jaundice only: Not related.'),
('GNS 312/321 · Child Health', 'A child with pneumonia and SpO₂ of 86% should receive', '["No treatment", "Oxygen, the first dose of an appropriate antibiotic and urgent referral or admission", "Oral amoxicillin and home care only", "Cough syrup only"]'::jsonb, 1, '✔ Oxygen, the first dose of an appropriate antibiotic and urgent referral or admission: Hypoxaemia (SpO₂ below 90%) is a sign of severe illness.

Why the other options are wrong:
✘ Oral amoxicillin and home care only: Not enough.
✘ No treatment: Dangerous.
✘ Cough syrup only: Inadequate.'),
('GNS 312/321 · Child Health', 'Diarrhoea is defined as', '["Three or more loose or watery stools in 24 hours", "Hard stools", "Any stool in an infant", "One soft stool a day"]'::jsonb, 0, '✔ Three or more loose or watery stools in 24 hours: Frequent passing of normal stools, or the soft stools of breastfed babies, is not diarrhoea.

Why the other options are wrong:
✘ One soft stool a day: Normal.
✘ Hard stools: That is constipation.
✘ Any stool in an infant: Not correct.'),
('GNS 312/321 · Child Health', 'A child with diarrhoea who is restless, has sunken eyes, drinks eagerly and a slow skin pinch is classified as', '["Dysentery", "Some dehydration, treated with ORS Plan B in the clinic", "Severe dehydration", "No dehydration"]'::jsonb, 1, '✔ Some dehydration, treated with ORS Plan B in the clinic: Two or more of these signs are needed.

Why the other options are wrong:
✘ No dehydration: Signs are present.
✘ Severe dehydration: That needs lethargy, inability to drink or a very slow skin pinch.
✘ Dysentery: Dysentery means blood in the stool.'),
('GNS 312/321 · Child Health', 'For a 10 kg child with some dehydration, the ORS to give over 4 hours is about', '["750 ml", "7.5 litres", "250 ml", "75 ml"]'::jsonb, 0, '✔ 750 ml: Plan B is 75 ml/kg over 4 hours: 75 × 10 = 750 ml.

Why the other options are wrong:
✘ 75 ml: Ten times too little.
✘ 7.5 litres: Ten times too much.
✘ 250 ml: Too little.'),
('GNS 312/321 · Child Health', 'For a 2-year-old with severe dehydration, the first part of Plan C is', '["100 ml/kg as a bolus in 5 minutes", "Oral water only", "Ringer''s lactate 30 ml/kg IV over 30 minutes, then 70 ml/kg over 2½ hours", "5% dextrose only"]'::jsonb, 2, '✔ Ringer''s lactate 30 ml/kg IV over 30 minutes, then 70 ml/kg over 2½ hours: Infants under 12 months get 30 ml/kg over 1 hour then 70 ml/kg over 5 hours.

Why the other options are wrong:
✘ Oral water only: Not enough.
✘ 100 ml/kg as a bolus in 5 minutes: Too fast.
✘ 5% dextrose only: Not the recommended fluid.'),
('GNS 312/321 · Child Health', 'Zinc is given in childhood diarrhoea at a dose of', '["20 mg daily for 10–14 days for children over 6 months (10 mg under 6 months)", "Only on the first day", "Zinc is not used", "200 mg once"]'::jsonb, 0, '✔ 20 mg daily for 10–14 days for children over 6 months (10 mg under 6 months): It shortens the episode and reduces future diarrhoea.

Why the other options are wrong:
✘ 200 mg once: Not the regimen.
✘ Only on the first day: Must continue 10–14 days.
✘ Zinc is not used: It is recommended by WHO.'),
('GNS 312/321 · Child Health', 'During diarrhoea, the mother should be advised to', '["Stop breastfeeding", "Continue breastfeeding and feeding, give extra fluids and ORS, and return if the child becomes worse", "Stop all food for 2 days", "Give soft drinks instead of ORS"]'::jsonb, 1, '✔ Continue breastfeeding and feeding, give extra fluids and ORS, and return if the child becomes worse: Food helps the gut recover and prevents malnutrition.

Why the other options are wrong:
✘ Stop all food for 2 days: Worsens malnutrition.
✘ Give soft drinks instead of ORS: Sugary drinks can worsen diarrhoea.
✘ Stop breastfeeding: Breastfeeding must continue.'),
('GNS 312/321 · Child Health', 'A child with blood in the stool (dysentery) should receive', '["Only ORS", "Antidiarrhoeal drugs such as loperamide", "An antibiotic such as ciprofloxacin, with fluids and feeding", "No treatment"]'::jsonb, 2, '✔ An antibiotic such as ciprofloxacin, with fluids and feeding: Shigella is the usual cause.

Why the other options are wrong:
✘ Antidiarrhoeal drugs such as loperamide: Not recommended in children.
✘ No treatment: Dysentery needs an antibiotic.
✘ Only ORS: ORS treats dehydration but not the infection.'),
('GNS 312/321 · Child Health', 'Persistent diarrhoea is diarrhoea lasting', '["1 day", "1 hour", "3 days", "14 days or more"]'::jsonb, 3, '✔ 14 days or more: Check for malnutrition, HIV and other infections, and give nutritional support.

Why the other options are wrong:
✘ 1 day: That is acute.
✘ 3 days: Still acute.
✘ 1 hour: Not diarrhoea.'),
('GNS 312/321 · Child Health', 'The daily maintenance fluid for a 12 kg child (Holliday–Segar) is', '["2,400 ml", "600 ml", "1,100 ml", "1,200 ml"]'::jsonb, 2, '✔ 1,100 ml: (10 × 100) + (2 × 50) = 1,000 + 100 = 1,100 ml per day.

Why the other options are wrong:
✘ 1,200 ml: That uses 100 ml/kg for all 12 kg.
✘ 600 ml: Too little.
✘ 2,400 ml: Too much.'),
('GNS 312/321 · Child Health', 'Antidiarrhoeal and antiemetic drugs in young children with diarrhoea are', '["The first-line treatment", "Always given with ORS", "Not recommended, as they do not prevent dehydration and can be harmful", "Needed for all watery diarrhoea"]'::jsonb, 2, '✔ Not recommended, as they do not prevent dehydration and can be harmful: ORS and zinc are the treatment.

Why the other options are wrong:
✘ The first-line treatment: Not recommended.
✘ Always given with ORS: Not recommended.
✘ Needed for all watery diarrhoea: Not needed.'),
('GNS 312/321 · Child Health', 'Severe acute malnutrition in a child aged 6–59 months is diagnosed by', '["Being shorter than siblings", "MUAC of 13 cm", "MUAC below 11.5 cm, weight-for-height below –3 Z-scores, or bilateral pitting oedema", "Low appetite alone"]'::jsonb, 2, '✔ MUAC below 11.5 cm, weight-for-height below –3 Z-scores, or bilateral pitting oedema: Any one criterion is enough.

Why the other options are wrong:
✘ MUAC of 13 cm: That is normal.
✘ Being shorter than siblings: That is not the definition.
✘ Low appetite alone: Not diagnostic.'),
('GNS 312/321 · Child Health', 'Bilateral pitting oedema in a malnourished child indicates', '["Moderate malnutrition only", "A normal finding", "Severe acute malnutrition (kwashiorkor type), whatever the weight", "Overweight"]'::jsonb, 2, '✔ Severe acute malnutrition (kwashiorkor type), whatever the weight: These children need therapeutic care.

Why the other options are wrong:
✘ Moderate malnutrition only: Oedema makes it severe.
✘ A normal finding: Never normal.
✘ Overweight: Oedema is fluid, not fat.'),
('GNS 312/321 · Child Health', 'A typical feature of marasmus is', '["A large fatty liver as the main feature", "Generalised oedema", "Severe wasting with an \"old man\" face and no oedema", "Flaky-paint skin rash"]'::jsonb, 2, '✔ Severe wasting with an "old man" face and no oedema: It results from severe energy deficiency.

Why the other options are wrong:
✘ Generalised oedema: Suggests kwashiorkor.
✘ Flaky-paint skin rash: Suggests kwashiorkor.
✘ A large fatty liver as the main feature: Suggests kwashiorkor.'),
('GNS 312/321 · Child Health', 'A child with SAM, good appetite and no medical complications should be managed with', '["Ordinary family food only", "Admission for 3 months", "Ready-to-use therapeutic food (RUTF) at home with weekly outpatient follow-up (CMAM)", "IV fluids at home"]'::jsonb, 2, '✔ Ready-to-use therapeutic food (RUTF) at home with weekly outpatient follow-up (CMAM): Community management treats most children without admission.

Why the other options are wrong:
✘ Admission for 3 months: Not needed when uncomplicated.
✘ Ordinary family food only: Not enough to recover.
✘ IV fluids at home: Not appropriate.'),
('GNS 312/321 · Child Health', 'In the inpatient management of SAM, the first two steps are to treat or prevent', '["Hypoglycaemia and hypothermia", "Constipation and acne", "Obesity and hypertension", "Iron deficiency first"]'::jsonb, 0, '✔ Hypoglycaemia and hypothermia: These are common and often fatal; feed every 2–3 hours and keep the child warm.

Why the other options are wrong:
✘ Obesity and hypertension: Not relevant.
✘ Iron deficiency first: Iron is delayed until rehabilitation.
✘ Constipation and acne: Not the priorities.'),
('GNS 312/321 · Child Health', 'F-75 is used in the stabilisation phase of SAM because it', '["Is high in protein for fast weight gain", "Is low in protein and sodium, protecting the weak heart, liver and kidneys while metabolism recovers", "Contains iron for anaemia", "Is the same as cow''s milk"]'::jsonb, 1, '✔ Is low in protein and sodium, protecting the weak heart, liver and kidneys while metabolism recovers: F-100 or RUTF is used later for catch-up growth.

Why the other options are wrong:
✘ Is high in protein for fast weight gain: That is F-100.
✘ Contains iron for anaemia: Iron is delayed.
✘ Is the same as cow''s milk: It is a special formula.'),
('GNS 312/321 · Child Health', 'Rehydration of a dehydrated child with SAM (without shock) uses', '["Soft drinks", "Rapid IV normal saline boluses", "Plain water only", "ReSoMal given slowly by mouth or nasogastric tube"]'::jsonb, 3, '✔ ReSoMal given slowly by mouth or nasogastric tube: It has less sodium and more potassium than standard ORS; IV fluids are only for shock.

Why the other options are wrong:
✘ Rapid IV normal saline boluses: Risk of heart failure.
✘ Plain water only: Not adequate.
✘ Soft drinks: Not appropriate.'),
('GNS 312/321 · Child Health', 'Severe malaria in a child should be treated with', '["Antibiotics only", "Oral chloroquine", "Paracetamol only", "IV or IM artesunate, followed by a full course of an ACT once the child can take oral medicine"]'::jsonb, 3, '✔ IV or IM artesunate, followed by a full course of an ACT once the child can take oral medicine: Also check and treat low blood glucose.

Why the other options are wrong:
✘ Oral chloroquine: Not effective and not for severe malaria.
✘ Paracetamol only: Treats fever only.
✘ Antibiotics only: Do not treat malaria.'),
('GNS 312/321 · Child Health', 'The rash of measles typically', '["Appears only on the palms", "Appears first on the feet", "Is made of fluid-filled vesicles in crops", "Starts behind the ears and on the face, then spreads down the body after a few days of fever, cough, runny nose and red eyes"]'::jsonb, 3, '✔ Starts behind the ears and on the face, then spreads down the body after a few days of fever, cough, runny nose and red eyes: Koplik spots appear inside the cheeks before the rash.

Why the other options are wrong:
✘ Appears first on the feet: Not typical.
✘ Is made of fluid-filled vesicles in crops: That is chickenpox.
✘ Appears only on the palms: Not typical.'),
('GNS 312/321 · Child Health', 'Vitamin A is given to a child with measles on', '["Two consecutive days (and a third dose 2–4 weeks later if there are eye signs)", "Only once a year", "Never in measles", "After the child recovers fully, only"]'::jsonb, 0, '✔ Two consecutive days (and a third dose 2–4 weeks later if there are eye signs): It reduces deaths, blindness and complications.

Why the other options are wrong:
✘ Only once a year: Not the regimen for measles.
✘ Never in measles: It is strongly recommended.
✘ After the child recovers fully, only: Give at diagnosis.'),
('GNS 312/321 · Child Health', 'Children with sickle cell disease are given penicillin prophylaxis and pneumococcal vaccine because', '["They are allergic to other antibiotics", "It prevents painful crises directly", "Their spleen stops working early, making them very vulnerable to pneumococcal infection", "Penicillin cures sickle cell disease"]'::jsonb, 2, '✔ Their spleen stops working early, making them very vulnerable to pneumococcal infection: Overwhelming infection is a major cause of death in young children with sickle cell disease.

Why the other options are wrong:
✘ They are allergic to other antibiotics: Not the reason.
✘ Penicillin cures sickle cell disease: It does not.
✘ It prevents painful crises directly: It prevents infection.'),
('GNS 312/321 · Child Health', 'Dactylitis (hand–foot syndrome) in an infant is often the first sign of', '["Measles", "Malaria", "Sickle cell disease", "Rickets"]'::jsonb, 2, '✔ Sickle cell disease: Painful swelling of the hands and feet from vaso-occlusion in the small bones.

Why the other options are wrong:
✘ Rickets: Rickets causes bowing and wrist widening.
✘ Malaria: Not typical.
✘ Measles: Not typical.'),
('GNS 312/321 · Child Health', 'A simple febrile convulsion is', '["A seizure lasting over an hour", "Only seen in adults", "A brief (under 15 minutes) generalised seizure with fever in a child aged 6 months to 5 years, not repeated within 24 hours", "A seizure without fever"]'::jsonb, 2, '✔ A brief (under 15 minutes) generalised seizure with fever in a child aged 6 months to 5 years, not repeated within 24 hours: It does not cause brain damage, but meningitis must be excluded.

Why the other options are wrong:
✘ A seizure without fever: That is not febrile.
✘ A seizure lasting over an hour: That is status epilepticus.
✘ Only seen in adults: It occurs in young children.'),
('GNS 312/321 · Child Health', 'A child has been fitting for 6 minutes. The nurse should', '["Wait another 30 minutes", "Give oral paracetamol during the fit", "Give buccal midazolam or rectal diazepam as prescribed, protect the airway, give oxygen and check glucose", "Put a spoon in the mouth"]'::jsonb, 2, '✔ Give buccal midazolam or rectal diazepam as prescribed, protect the airway, give oxygen and check glucose: Seizures over 5 minutes need treatment to prevent status epilepticus.

Why the other options are wrong:
✘ Wait another 30 minutes: Delay increases harm.
✘ Put a spoon in the mouth: Causes injury.
✘ Give oral paracetamol during the fit: The child cannot swallow safely.');

insert into public.questions (id, topic, source, q, opts, ans_idx, exp, category, category_icon, is_active, is_legacy, programme)
select (select coalesce(max(id), 0) from public.questions) + row_number() over (order by d.n),
       d.category, 'General Nursing Practice Bank 20 (Dec 2026)', d.q, d.opts, d.ans_idx, d.exp, d.category, '', true, false, 'gen'
  from pn_new d
 where not exists (
   select 1 from public.questions y
    where y.programme = 'gen' and y.q = d.q
 );

insert into public.questions (id, topic, source, q, opts, ans_idx, exp, category, category_icon, is_active, is_legacy, programme)
select (select coalesce(max(id), 0) from public.questions) + row_number() over (order by d.n),
       d.category, 'General Nursing Practice Bank 20 (Dec 2026)', d.q, d.opts, d.ans_idx, d.exp, d.category, '', true, false, 'mid'
  from pn_new d
 where d.category like 'Midwifery · %' and not exists (
   select 1 from public.questions y
    where y.programme = 'mid' and y.q = d.q
 );

select programme, count(*) as council_qa_questions
  from public.questions
 where programme in ('gen','mid') and source = 'General Nursing Practice Bank 20 (Dec 2026)'
 group by programme order by programme;

commit;
