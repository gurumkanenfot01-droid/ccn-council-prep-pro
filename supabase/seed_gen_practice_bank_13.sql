-- General Nursing Practice Bank 13: thin-course top-up (midwifery child health, drugs, emergencies, complications, A&P, professional practice; emergency & disaster; microbiology)
-- (155 questions). Each explanation says why the right answer is right and why each wrong option is wrong.
-- Run in the Supabase SQL editor. Safe to run more than once: a question already in that app's bank
-- (same wording) is skipped. All questions go to the General Nursing & Midwifery app (gen);
-- the 'Midwifery · ...' questions are also added to the Midwifery app (mid).
--   GNS 124 · Microbiology & Infection Control: 23
--   GNS 315 · Emergency & Disaster Nursing: 23
--   Midwifery · Child Health & Adolescent: 26
--   Midwifery · Complications of Pregnancy: 14
--   Midwifery · Drugs in Midwifery: 27
--   Midwifery · Obstetric Emergencies: 19
--   Midwifery · Professional Practice: 8
--   Midwifery · Reproductive Anatomy & Physiology: 15
set lock_timeout = '10s';
begin;
create temporary table pn_new (n serial, category text, q text, opts jsonb, ans_idx int, exp text) on commit drop;
insert into pn_new (category, q, opts, ans_idx, exp) values
('Midwifery · Child Health & Adolescent', 'The first dose of oral polio vaccine (OPV0) in the Nigerian routine immunisation schedule is given', '["At birth, together with BCG and hepatitis B birth dose", "At 6 weeks only", "Only during supplementary campaigns", "At 9 months with measles"]'::jsonb, 0, '✔ At birth, together with BCG and hepatitis B birth dose: OPV0 is a "zero" dose given at birth (ideally within 2 weeks) to start mucosal immunity early; it does not count toward the three primary doses given at 6, 10 and 14 weeks.

Why the other options are wrong:
✘ At 6 weeks only: 6 weeks is OPV1, the first of the primary series, not the birth dose.
✘ At 9 months with measles: 9 months is when measles and yellow fever vaccines are given, not OPV0.
✘ Only during supplementary campaigns: OPV0 is part of the routine schedule, not just campaign rounds.'),
('Midwifery · Child Health & Adolescent', 'Measles vaccine is first given at 9 months in Nigeria mainly because', '["Maternal antibodies that block the vaccine have largely disappeared by then, while the risk of measles is still high", "The infant cannot swallow before 9 months", "It must be given at the same time as BCG", "Infants under 9 months never get measles"]'::jsonb, 0, '✔ Maternal antibodies that block the vaccine have largely disappeared by then, while the risk of measles is still high: Before about 9 months, passive maternal antibodies neutralise the live vaccine virus and reduce seroconversion; waiting longer leaves infants exposed in a high-transmission setting, so 9 months balances the two.

Why the other options are wrong:
✘ The infant cannot swallow before 9 months: Measles vaccine is injected subcutaneously, not swallowed.
✘ It must be given at the same time as BCG: BCG is given at birth.
✘ Infants under 9 months never get measles: Young infants do get measles, often severely, once maternal antibody wanes.'),
('Midwifery · Child Health & Adolescent', 'A 2-year-old''s weight-for-height is below -3 Z-scores with bilateral pitting oedema of both feet. This child has', '["Moderate acute malnutrition only", "Severe acute malnutrition needing therapeutic care", "Stunting only", "Normal growth with fluid retention from teething"]'::jsonb, 1, '✔ Severe acute malnutrition needing therapeutic care: Either a weight-for-height below -3 Z, a MUAC under 11.5 cm, or bilateral pitting oedema alone defines SAM; this child has two criteria and needs assessment for complications and therapeutic feeding (RUTF or inpatient F-75/F-100).

Why the other options are wrong:
✘ Moderate acute malnutrition only: MAM is between -3 and -2 Z without oedema; oedema automatically makes it severe.
✘ Normal growth with fluid retention from teething: Teething does not cause pitting oedema.
✘ Stunting only: Stunting is low height-for-age, a chronic measure; this child has acute wasting and oedema.'),
('Midwifery · Child Health & Adolescent', 'In a child with severe acute malnutrition, the nurse should give F-75 in the stabilisation phase because it', '["Is the same as ordinary cow''s milk", "Is low in protein and sodium, preventing refeeding problems while metabolism recovers", "Contains high iron to correct anaemia at once", "Rapidly builds weight in the first 24 hours"]'::jsonb, 1, '✔ Is low in protein and sodium, preventing refeeding problems while metabolism recovers: F-75 provides 75 kcal/100 ml with low protein and sodium so that the damaged liver, heart and kidneys are not overloaded; F-100 or RUTF follows in the rehabilitation phase once appetite returns and oedema settles.

Why the other options are wrong:
✘ Rapidly builds weight in the first 24 hours: Rapid weight gain is the goal of rehabilitation, not stabilisation, and pushing it early risks heart failure.
✘ Contains high iron to correct anaemia at once: Iron is withheld in stabilisation because it can worsen infection and oxidative stress.
✘ Is the same as ordinary cow''s milk: Plain cow''s milk is not balanced for SAM and has too much sodium and protein for this phase.'),
('Midwifery · Child Health & Adolescent', 'The MUAC cut-off for severe acute malnutrition in children aged 6–59 months is', '["Less than 9.5 cm", "Less than 12.5 cm only", "Less than 11.5 cm", "Less than 13.5 cm"]'::jsonb, 2, '✔ Less than 11.5 cm: A mid-upper arm circumference under 11.5 cm (red band on the tape) indicates SAM and high risk of death; 11.5–12.4 cm is moderate (yellow) and 12.5 cm or more is normal (green).

Why the other options are wrong:
✘ Less than 13.5 cm: 13.5 cm is not a cut-off for under-fives.
✘ Less than 12.5 cm only: Under 12.5 cm includes moderate malnutrition, so it is not the SAM threshold.
✘ Less than 9.5 cm: That cut-off is too low and would miss most children with SAM.'),
('Midwifery · Child Health & Adolescent', 'The IMCI general danger signs in a sick child aged 2 months to 5 years include', '["Fever below 37.5 °C", "Not able to drink or breastfeed, vomiting everything, convulsions, and being lethargic or unconscious", "Eating well with a rash only", "Mild cough and runny nose"]'::jsonb, 1, '✔ Not able to drink or breastfeed, vomiting everything, convulsions, and being lethargic or unconscious: Any one of these signs means the child is seriously ill and needs urgent referral after pre-referral treatment, whatever the main complaint.

Why the other options are wrong:
✘ Mild cough and runny nose: These are common minor symptoms, not danger signs.
✘ Fever below 37.5 °C: That is not fever at all.
✘ Eating well with a rash only: A child who eats well with a simple rash has no general danger sign.'),
('Midwifery · Child Health & Adolescent', 'Using IMCI, a 3-year-old with cough and a respiratory rate of 46 breaths per minute, without chest indrawing or danger signs, is classified as', '["No pneumonia, cough or cold", "Pneumonia, treated with oral amoxicillin at home", "Severe pneumonia needing urgent referral", "Asthma only"]'::jsonb, 1, '✔ Pneumonia, treated with oral amoxicillin at home: For a child aged 12 months to 5 years, fast breathing is 40 or more per minute; fast breathing without chest indrawing or danger signs is pneumonia managed with oral amoxicillin and follow-up in 3 days.

Why the other options are wrong:
✘ No pneumonia, cough or cold: 46/min is above the fast-breathing cut-off of 40 for this age.
✘ Severe pneumonia needing urgent referral: Severe pneumonia requires a danger sign; chest indrawing alone is now treated as pneumonia in IMCI updates.
✘ Asthma only: Wheeze is not described, and fast breathing with cough is classified as pneumonia.'),
('Midwifery · Child Health & Adolescent', 'The IMCI fast-breathing threshold for an infant aged 2 to 12 months is', '["50 breaths per minute or more", "30 breaths per minute or more", "70 breaths per minute or more", "40 breaths per minute or more"]'::jsonb, 0, '✔ 50 breaths per minute or more: Normal respiratory rate falls with age, so the cut-offs are 60/min under 2 months, 50/min for 2–12 months and 40/min for 1–5 years.

Why the other options are wrong:
✘ 30 breaths per minute or more: 30/min is normal for an infant.
✘ 40 breaths per minute or more: 40 is the cut-off for children aged 1 to 5 years.
✘ 70 breaths per minute or more: 70 is far above the threshold and would miss many infants with pneumonia.'),
('Midwifery · Child Health & Adolescent', 'A child with diarrhoea is restless, irritable, has sunken eyes and drinks eagerly. The skin pinch goes back slowly. The IMCI classification and plan are', '["Some dehydration, managed with Plan B (ORS 75 ml/kg over 4 hours in the clinic)", "Severe dehydration, Plan C with IV fluids", "No dehydration, Plan A at home", "Give antibiotics only"]'::jsonb, 0, '✔ Some dehydration, managed with Plan B (ORS 75 ml/kg over 4 hours in the clinic): Two or more signs of some dehydration (restless, sunken eyes, drinks eagerly, slow skin pinch) mean Plan B, given under observation then reassessed; zinc is also given for 10–14 days.

Why the other options are wrong:
✘ No dehydration, Plan A at home: Plan A is for a child with fewer than two signs.
✘ Severe dehydration, Plan C with IV fluids: Severe dehydration needs lethargy/unconsciousness, not drinking or drinking poorly, or a very slow skin pinch.
✘ Give antibiotics only: Watery diarrhoea is managed with ORS and zinc; antibiotics are for dysentery or cholera.'),
('Midwifery · Child Health & Adolescent', 'Zinc is given to a child with diarrhoea because it', '["Stops the child from vomiting", "Kills the bacteria causing the diarrhoea", "Shortens the episode, reduces severity and lowers the risk of diarrhoea in the next 2–3 months", "Replaces lost water and salts"]'::jsonb, 2, '✔ Shortens the episode, reduces severity and lowers the risk of diarrhoea in the next 2–3 months: Zinc supports gut mucosal repair and immunity; WHO recommends 10 mg daily under 6 months and 20 mg daily from 6 months, for 10–14 days.

Why the other options are wrong:
✘ Kills the bacteria causing the diarrhoea: Zinc is not an antibiotic.
✘ Replaces lost water and salts: ORS does that; zinc does not rehydrate.
✘ Stops the child from vomiting: Zinc may cause vomiting if not dissolved; it is not an anti-emetic.'),
('Midwifery · Child Health & Adolescent', 'Kangaroo mother care for a low-birth-weight baby means', '["Formula feeding only to increase weight", "Continuous skin-to-skin contact on the mother''s chest with exclusive breastfeeding and early discharge with follow-up", "Wrapping the baby tightly and placing it under a fan", "Keeping the baby in a cot away from the mother"]'::jsonb, 1, '✔ Continuous skin-to-skin contact on the mother''s chest with exclusive breastfeeding and early discharge with follow-up: KMC keeps the baby warm, stabilises breathing and heart rate, promotes breastfeeding and bonding, and reduces infection and death in babies under 2 kg.

Why the other options are wrong:
✘ Keeping the baby in a cot away from the mother: That removes the benefits of warmth and bonding.
✘ Formula feeding only to increase weight: KMC relies on breastfeeding.
✘ Wrapping the baby tightly and placing it under a fan: A fan causes heat loss, which is dangerous for small babies.'),
('Midwifery · Child Health & Adolescent', 'Normal age for a child to walk alone is about', '["3 years", "6 months", "9 months is the latest normal age", "12–15 months, and a child not walking by 18 months should be assessed"]'::jsonb, 3, '✔ 12–15 months, and a child not walking by 18 months should be assessed: Most children walk alone between 12 and 15 months; failure to walk by 18 months is a red flag for motor delay, neuromuscular disease or global developmental delay.

Why the other options are wrong:
✘ 6 months: At 6 months a baby is just learning to sit with support.
✘ 3 years: Not walking at 3 years is seriously delayed.
✘ 9 months is the latest normal age: Many normal children walk after 9 months, so 9 months is not the upper limit.'),
('Midwifery · Child Health & Adolescent', 'A baby who has a social smile, follows objects past the midline and holds the head up when prone is most likely aged', '["9 months", "18 months", "About 6–8 weeks to 3 months", "1 week"]'::jsonb, 2, '✔ About 6–8 weeks to 3 months: A social smile appears at about 6 weeks, and good head control in prone and visual tracking past the midline develop by 3 months.

Why the other options are wrong:
✘ 9 months: A 9-month-old is sitting, crawling and has pincer grasp beginnings.
✘ 1 week: Newborns do not yet smile socially.
✘ 18 months: An 18-month-old walks and says several words.'),
('Midwifery · Child Health & Adolescent', 'Puberty in girls usually begins with', '["Growth of facial hair", "Voice deepening", "Breast budding (thelarche), around 8–13 years", "Menarche as the very first sign"]'::jsonb, 2, '✔ Breast budding (thelarche), around 8–13 years: Thelarche is usually the first sign, followed by pubic hair and a growth spurt; menarche comes about 2 years after breast budding.

Why the other options are wrong:
✘ Menarche as the very first sign: Menarche is a late event in puberty.
✘ Voice deepening: That is a male pubertal change.
✘ Growth of facial hair: Not a normal female pubertal sign.'),
('Midwifery · Child Health & Adolescent', 'Puberty in boys usually begins with', '["Enlargement of the testes (volume of 4 ml or more), around 9–14 years", "Breast budding", "Beard growth", "Voice breaking"]'::jsonb, 0, '✔ Enlargement of the testes (volume of 4 ml or more), around 9–14 years: Testicular enlargement is the first sign, followed by pubic hair, penile growth, growth spurt and voice change.

Why the other options are wrong:
✘ Voice breaking: Voice change comes later in puberty.
✘ Beard growth: Facial hair is a late change.
✘ Breast budding: Gynaecomastia may occur transiently but is not the first sign.'),
('Midwifery · Child Health & Adolescent', 'When counselling an adolescent about sexual health, the nurse should first', '["Insist a parent is present for the whole consultation", "Assure confidentiality within legal limits and use a non-judgemental approach", "Refuse to discuss contraception", "Lecture the adolescent about morals"]'::jsonb, 1, '✔ Assure confidentiality within legal limits and use a non-judgemental approach: Adolescents disclose more and return for care when they trust that information is private; limits such as risk of serious harm or abuse should be explained.

Why the other options are wrong:
✘ Lecture the adolescent about morals: Judgement drives young people away from services.
✘ Insist a parent is present for the whole consultation: Parents can be involved, but time alone with the young person is good practice.
✘ Refuse to discuss contraception: Withholding information increases unplanned pregnancy and STI risk.'),
('Midwifery · Child Health & Adolescent', 'The HEADSSS assessment used with adolescents covers', '["Home, education/employment, activities, drugs, sexuality, suicide/depression and safety", "Height, eyes, abdomen, digits, skin, sleep and spine", "Only the adolescent''s school grades", "Hepatitis, encephalitis and diarrhoeal diseases only"]'::jsonb, 0, '✔ Home, education/employment, activities, drugs, sexuality, suicide/depression and safety: It is a structured psychosocial interview that screens for the main risks in adolescents, moving from less to more sensitive topics.

Why the other options are wrong:
✘ Height, eyes, abdomen, digits, skin, sleep and spine: That is not the HEADSSS framework.
✘ Hepatitis, encephalitis and diarrhoeal diseases only: These are diseases, not a psychosocial screen.
✘ Only the adolescent''s school grades: Education is only one part of HEADSSS.'),
('Midwifery · Child Health & Adolescent', 'A common cause of iron-deficiency anaemia in adolescent girls is', '["Normal sleep patterns", "Menstrual blood loss combined with low dietary iron and increased growth needs", "Drinking too much water", "Too much vitamin C in the diet"]'::jsonb, 1, '✔ Menstrual blood loss combined with low dietary iron and increased growth needs: Rapid growth, the start of menstruation and diets low in haem iron all raise demand; hookworm and malaria add to the loss in endemic areas.

Why the other options are wrong:
✘ Too much vitamin C in the diet: Vitamin C improves iron absorption.
✘ Drinking too much water: Water intake does not cause iron deficiency.
✘ Normal sleep patterns: Sleep has no direct link to iron deficiency.'),
('Midwifery · Child Health & Adolescent', 'Weekly iron-folic acid supplementation for adolescent girls is recommended to', '["Stop menstruation", "Prevent anaemia and improve iron stores before any future pregnancy", "Treat malaria", "Increase height dramatically"]'::jsonb, 1, '✔ Prevent anaemia and improve iron stores before any future pregnancy: WHO recommends intermittent iron-folic acid in settings where anaemia is common; good stores before pregnancy reduce maternal anaemia and neural tube defects.

Why the other options are wrong:
✘ Treat malaria: Iron does not treat malaria.
✘ Stop menstruation: Iron does not stop periods.
✘ Increase height dramatically: Iron supports health but does not dramatically increase height.'),
('Midwifery · Child Health & Adolescent', 'Deworming school-age children with albendazole is done because worm infestation', '["Causes anaemia, poor growth, poor school attendance and reduced learning", "Has no effect on health", "Is spread only by mosquitoes", "Always causes acute appendicitis"]'::jsonb, 0, '✔ Causes anaemia, poor growth, poor school attendance and reduced learning: Soil-transmitted helminths (hookworm, roundworm, whipworm) cause blood loss and malabsorption; periodic deworming is a cheap public-health measure.

Why the other options are wrong:
✘ Always causes acute appendicitis: Worms rarely cause appendicitis.
✘ Has no effect on health: Heavy worm loads affect nutrition and cognition.
✘ Is spread only by mosquitoes: Helminths spread through soil and faecal contamination.'),
('Midwifery · Child Health & Adolescent', 'The best way to prevent vitamin A deficiency in children 6–59 months in Nigeria is', '["Giving vitamin A only when the child is blind", "High-dose vitamin A every 6 months plus a diet including breast milk, orange/yellow fruits, dark-green leaves and red palm oil", "Avoiding vegetables", "A single dose at birth only"]'::jsonb, 1, '✔ High-dose vitamin A every 6 months plus a diet including breast milk, orange/yellow fruits, dark-green leaves and red palm oil: Supplementation (100,000 IU at 6–11 months, 200,000 IU at 12–59 months) reduces child deaths, blindness and severity of measles and diarrhoea.

Why the other options are wrong:
✘ A single dose at birth only: Protection needs repeated doses every 6 months.
✘ Avoiding vegetables: Vegetables are a source of provitamin A.
✘ Giving vitamin A only when the child is blind: Blindness is late, irreversible damage; prevention is the aim.'),
('Midwifery · Child Health & Adolescent', 'Night blindness and Bitot''s spots in a child indicate deficiency of', '["Vitamin A", "Vitamin D", "Vitamin K", "Vitamin C"]'::jsonb, 0, '✔ Vitamin A: Early xerophthalmia shows as night blindness then Bitot''s spots (foamy patches on the conjunctiva); untreated it progresses to corneal ulceration and blindness, so treat with vitamin A on days 1, 2 and 14.

Why the other options are wrong:
✘ Vitamin C: Vitamin C deficiency causes scurvy with bleeding gums.
✘ Vitamin D: Vitamin D deficiency causes rickets.
✘ Vitamin K: Vitamin K deficiency causes bleeding.'),
('Midwifery · Child Health & Adolescent', 'A child with bowed legs, delayed closure of the anterior fontanelle and widened wrists most likely has', '["Kwashiorkor", "Scurvy", "Rickets from vitamin D or calcium deficiency", "Sickle cell crisis"]'::jsonb, 2, '✔ Rickets from vitamin D or calcium deficiency: Poor mineralisation of growing bone causes bowing, wrist widening, rachitic rosary and delayed fontanelle closure; treat with vitamin D, calcium and sunlight exposure.

Why the other options are wrong:
✘ Scurvy: Scurvy causes bleeding and painful limbs, not bowing from soft bone.
✘ Kwashiorkor: Kwashiorkor causes oedema and skin/hair changes.
✘ Sickle cell crisis: Sickle cell causes pain and anaemia, not bowed soft bones.'),
('Midwifery · Child Health & Adolescent', 'Oral rehydration solution prepared at home should be discarded after', '["24 hours", "1 hour", "It never needs to be discarded", "1 week"]'::jsonb, 0, '✔ 24 hours: Made-up ORS can become contaminated; fresh solution should be prepared each day with clean water and the full sachet in the stated volume.

Why the other options are wrong:
✘ 1 week: Bacteria multiply in ORS kept that long.
✘ 1 hour: Discarding after 1 hour wastes ORS without benefit.
✘ It never needs to be discarded: Old ORS is a contamination risk.'),
('Midwifery · Child Health & Adolescent', 'In the Nigerian schedule, the pentavalent vaccine protects against', '["Only tetanus", "Diphtheria, pertussis, tetanus, hepatitis B and Haemophilus influenzae type b", "Measles, mumps, rubella, polio and BCG", "Malaria, typhoid, cholera, yellow fever and rabies"]'::jsonb, 1, '✔ Diphtheria, pertussis, tetanus, hepatitis B and Haemophilus influenzae type b: It is given at 6, 10 and 14 weeks by intramuscular injection into the anterolateral thigh.

Why the other options are wrong:
✘ Measles, mumps, rubella, polio and BCG: These are not the pentavalent components.
✘ Malaria, typhoid, cholera, yellow fever and rabies: These are not in pentavalent vaccine.
✘ Only tetanus: Tetanus is one of five components.'),
('Midwifery · Child Health & Adolescent', 'The correct site for intramuscular vaccines in an infant is', '["Intradermal in the forearm", "The dorsogluteal buttock", "The anterolateral aspect of the thigh", "The deltoid in a newborn"]'::jsonb, 2, '✔ The anterolateral aspect of the thigh: The vastus lateralis is a large, well-developed muscle in infants and is free from major nerves and vessels, unlike the buttock where the sciatic nerve can be injured.

Why the other options are wrong:
✘ The dorsogluteal buttock: Risk of sciatic nerve injury and poor muscle development make this unsafe in infants.
✘ The deltoid in a newborn: The newborn deltoid is too small for most IM vaccines.
✘ Intradermal in the forearm: Only BCG is intradermal, and it is given in the upper arm.'),
('Midwifery · Drugs in Midwifery', 'For active management of the third stage of labour, the recommended uterotonic and dose is', '["Ergometrine 0.5 mg IV for every woman", "Misoprostol 25 micrograms vaginally", "Oxytocin 40 IU as an IV bolus", "Oxytocin 10 IU intramuscularly within 1 minute of the birth of the baby"]'::jsonb, 3, '✔ Oxytocin 10 IU intramuscularly within 1 minute of the birth of the baby: Oxytocin is first choice because it acts in 2–3 minutes, has few side effects and can be used in all women; it reduces postpartum haemorrhage when combined with controlled cord traction and uterine assessment.

Why the other options are wrong:
✘ Ergometrine 0.5 mg IV for every woman: Ergometrine is a second-line option and is contraindicated in hypertension and pre-eclampsia.
✘ Oxytocin 40 IU as an IV bolus: Large IV boluses cause hypotension and are not recommended.
✘ Misoprostol 25 micrograms vaginally: That is an induction dose, not a PPH prevention dose.'),
('Midwifery · Drugs in Midwifery', 'Ergometrine is contraindicated in a woman with', '["Breastfeeding plans", "Previous normal delivery", "Hypertension or pre-eclampsia", "Anaemia"]'::jsonb, 2, '✔ Hypertension or pre-eclampsia: Ergometrine causes vasoconstriction and can raise blood pressure sharply, causing stroke or eclampsia; it is also avoided in heart disease and before delivery of the baby.

Why the other options are wrong:
✘ Anaemia: Anaemia is not a contraindication; preventing PPH is even more important.
✘ Previous normal delivery: Parity alone is not a contraindication.
✘ Breastfeeding plans: A single dose does not prevent breastfeeding.'),
('Midwifery · Drugs in Midwifery', 'The oral dose of misoprostol for prevention of postpartum haemorrhage where oxytocin is not available is', '["25 micrograms orally", "6 milligrams", "600 micrograms orally after the birth of the baby", "60 micrograms"]'::jsonb, 2, '✔ 600 micrograms orally after the birth of the baby: Misoprostol is heat-stable and does not need injection, so it is useful in community and home births; shivering and fever are common side effects.

Why the other options are wrong:
✘ 25 micrograms orally: That is an induction-of-labour dose.
✘ 6 milligrams: That is ten times the correct dose.
✘ 60 micrograms: Too low to prevent PPH.'),
('Midwifery · Drugs in Midwifery', 'The recommended dose of misoprostol for treatment of postpartum haemorrhage is', '["25 micrograms vaginally", "200 micrograms orally once", "800 micrograms sublingually", "2 grams IV"]'::jsonb, 2, '✔ 800 micrograms sublingually: Sublingual absorption is fast; it is used when oxytocin is unavailable or alongside it, while other steps such as uterine massage and IV fluids continue.

Why the other options are wrong:
✘ 200 micrograms orally once: Too low to treat active haemorrhage.
✘ 25 micrograms vaginally: That is an induction dose.
✘ 2 grams IV: Misoprostol is not given IV.'),
('Midwifery · Drugs in Midwifery', 'Tranexamic acid in postpartum haemorrhage should be given', '["Only after 24 hours", "Instead of oxytocin", "1 g IV over 10 minutes as soon as possible and within 3 hours of birth, repeated once after 30 minutes if bleeding continues", "10 g orally"]'::jsonb, 2, '✔ 1 g IV over 10 minutes as soon as possible and within 3 hours of birth, repeated once after 30 minutes if bleeding continues: The WOMAN trial showed it reduces death from bleeding when given early; after 3 hours there is no benefit.

Why the other options are wrong:
✘ Only after 24 hours: Late use has no benefit.
✘ Instead of oxytocin: Tranexamic acid is added to standard care, not a replacement for uterotonics.
✘ 10 g orally: The dose and route are wrong.'),
('Midwifery · Drugs in Midwifery', 'The loading dose of magnesium sulphate in the Pritchard regimen is', '["4 g orally", "1 g IM only", "4 g IV slowly over 5–15 minutes plus 10 g IM (5 g into each buttock)", "20 g IV bolus"]'::jsonb, 2, '✔ 4 g IV slowly over 5–15 minutes plus 10 g IM (5 g into each buttock): The 4 g IV gives a quick therapeutic level and the 10 g IM provides a depot; then 5 g IM every 4 hours in alternate buttocks for 24 hours after the last fit or delivery.

Why the other options are wrong:
✘ 1 g IM only: Too little to prevent eclamptic fits.
✘ 20 g IV bolus: A large IV bolus causes respiratory arrest.
✘ 4 g orally: Magnesium sulphate for eclampsia is not given orally.'),
('Midwifery · Drugs in Midwifery', 'Before giving each maintenance dose of magnesium sulphate, the midwife must check that', '["Blood sugar is high", "The woman has eaten", "Respiratory rate is at least 16/min, patellar reflexes are present and urine output is at least 30 ml/hour (100 ml in 4 hours)", "Fetal heart rate is above 180"]'::jsonb, 2, '✔ Respiratory rate is at least 16/min, patellar reflexes are present and urine output is at least 30 ml/hour (100 ml in 4 hours): Loss of reflexes is the first sign of toxicity, followed by respiratory depression; magnesium is excreted by the kidneys so poor urine output leads to accumulation.

Why the other options are wrong:
✘ The woman has eaten: Food intake does not affect dosing safety.
✘ Blood sugar is high: Glucose is not the safety check.
✘ Fetal heart rate is above 180: That would be fetal tachycardia, not a magnesium check.'),
('Midwifery · Drugs in Midwifery', 'Hydralazine is used in severe hypertension in pregnancy to', '["Lower blood pressure by dilating arterioles, aiming for systolic below 160 and diastolic below 110", "Increase urine output only", "Stop convulsions", "Induce labour"]'::jsonb, 0, '✔ Lower blood pressure by dilating arterioles, aiming for systolic below 160 and diastolic below 110: 5 mg IV slowly, repeated every 20–30 minutes; avoid dropping pressure too fast because it reduces placental blood flow and causes fetal distress.

Why the other options are wrong:
✘ Stop convulsions: Magnesium sulphate prevents fits; hydralazine treats blood pressure.
✘ Induce labour: It does not cause contractions.
✘ Increase urine output only: It is an antihypertensive, not a diuretic.'),
('Midwifery · Drugs in Midwifery', 'The first-line oral antihypertensive for long-term control in pregnancy, safe in breastfeeding, is', '["Lisinopril", "Methyldopa (or nifedipine or labetalol)", "Losartan", "Furosemide alone"]'::jsonb, 1, '✔ Methyldopa (or nifedipine or labetalol): Methyldopa has the longest safety record in pregnancy; ACE inhibitors such as lisinopril are avoided because they damage the fetal kidneys.

Why the other options are wrong:
✘ Lisinopril: ACE inhibitors cause fetal renal failure and oligohydramnios.
✘ Losartan: Angiotensin receptor blockers have the same fetal risks as ACE inhibitors.
✘ Furosemide alone: Diuretics reduce plasma volume and are not first-line in pregnancy.'),
('Midwifery · Drugs in Midwifery', 'Dexamethasone is given to a woman in preterm labour at 30 weeks to', '["Increase fetal weight", "Stop contractions", "Treat maternal infection", "Speed fetal lung maturity and reduce respiratory distress syndrome, brain bleeding and neonatal death"]'::jsonb, 3, '✔ Speed fetal lung maturity and reduce respiratory distress syndrome, brain bleeding and neonatal death: 6 mg IM every 12 hours for four doses (or betamethasone 12 mg IM, two doses 24 hours apart); most benefit if birth occurs between 24 hours and 7 days after the first dose.

Why the other options are wrong:
✘ Stop contractions: Corticosteroids do not stop labour.
✘ Treat maternal infection: Steroids do not treat infection.
✘ Increase fetal weight: Steroids mature the lungs; they do not increase weight.'),
('Midwifery · Drugs in Midwifery', 'Nifedipine is used in preterm labour as a', '["Analgesic for labour pain", "Uterotonic to speed delivery", "Antibiotic", "Tocolytic, to delay delivery long enough to give corticosteroids or transfer the woman"]'::jsonb, 3, '✔ Tocolytic, to delay delivery long enough to give corticosteroids or transfer the woman: It relaxes the uterus by blocking calcium channels; it is not used beyond 34 weeks and is avoided with hypotension.

Why the other options are wrong:
✘ Uterotonic to speed delivery: It does the opposite.
✘ Antibiotic: It has no antimicrobial effect.
✘ Analgesic for labour pain: It is not used for pain relief.'),
('Midwifery · Drugs in Midwifery', 'Intermittent preventive treatment of malaria in pregnancy uses', '["Quinine daily throughout pregnancy", "Chloroquine weekly from conception", "Artemether-lumefantrine monthly in the first trimester", "Sulfadoxine-pyrimethamine from 13 weeks, given monthly at antenatal visits as directly observed therapy"]'::jsonb, 3, '✔ Sulfadoxine-pyrimethamine from 13 weeks, given monthly at antenatal visits as directly observed therapy: IPTp-SP reduces maternal anaemia, placental malaria and low birth weight; at least three doses are recommended, with doses at least 1 month apart.

Why the other options are wrong:
✘ Chloroquine weekly from conception: Chloroquine is no longer recommended for IPTp because of resistance.
✘ Artemether-lumefantrine monthly in the first trimester: ACTs are for treatment, not IPTp.
✘ Quinine daily throughout pregnancy: Quinine is used to treat malaria, not for prevention.'),
('Midwifery · Drugs in Midwifery', 'Sulfadoxine-pyrimethamine for IPTp must NOT be given to a woman who is', '["HIV-positive and taking cotrimoxazole prophylaxis", "In her second trimester", "Taking iron and folic acid 0.4 mg", "Primigravida"]'::jsonb, 0, '✔ HIV-positive and taking cotrimoxazole prophylaxis: Both are sulfonamide-type antifolates; together they increase the risk of severe skin reactions and add no benefit, so cotrimoxazole alone is used.

Why the other options are wrong:
✘ In her second trimester: The second trimester is when IPTp starts.
✘ Taking iron and folic acid 0.4 mg: Low-dose folic acid (0.4 mg) does not stop SP working.
✘ Primigravida: First pregnancies are at highest risk and benefit most.'),
('Midwifery · Drugs in Midwifery', 'The treatment of uncomplicated malaria in the first trimester of pregnancy is', '["Primaquine", "No treatment until the second trimester", "Artemether-lumefantrine (an ACT), as updated WHO guidance now recommends in all trimesters", "Doxycycline"]'::jsonb, 2, '✔ Artemether-lumefantrine (an ACT), as updated WHO guidance now recommends in all trimesters: WHO in 2022 recommended artemether-lumefantrine in the first trimester because evidence showed no increased risk; quinine with clindamycin remains an alternative.

Why the other options are wrong:
✘ Primaquine: Primaquine is contraindicated in pregnancy because of haemolysis risk in the fetus.
✘ Doxycycline: Tetracyclines stain fetal teeth and affect bone.
✘ No treatment until the second trimester: Malaria must be treated promptly in pregnancy.'),
('Midwifery · Drugs in Midwifery', 'Severe malaria in pregnancy is treated first with', '["Paracetamol only", "SP as a single dose", "IV or IM artesunate", "Oral chloroquine"]'::jsonb, 2, '✔ IV or IM artesunate: Artesunate clears parasites faster and reduces death more than quinine; it is used in all trimesters for severe malaria.

Why the other options are wrong:
✘ Oral chloroquine: Severe malaria needs parenteral treatment.
✘ SP as a single dose: SP is for prevention, not severe disease.
✘ Paracetamol only: Paracetamol treats fever but not the parasite.'),
('Midwifery · Drugs in Midwifery', 'The recommended daily iron and folic acid supplement in pregnancy is', '["Folic acid only after delivery", "Iron only if the woman feels tired", "30–60 mg elemental iron and 400 micrograms (0.4 mg) folic acid", "5 g iron daily"]'::jsonb, 2, '✔ 30–60 mg elemental iron and 400 micrograms (0.4 mg) folic acid: This prevents maternal anaemia, low birth weight and preterm birth; women should be told stools may turn black and taking it with vitamin C helps absorption.

Why the other options are wrong:
✘ 5 g iron daily: A dose that high is toxic.
✘ Folic acid only after delivery: Folic acid is most important around conception and early pregnancy.
✘ Iron only if the woman feels tired: Supplementation is routine in pregnancy.'),
('Midwifery · Drugs in Midwifery', 'High-dose folic acid (5 mg daily) before conception is recommended for women', '["All men planning a family", "Who have never been pregnant only", "With a previous baby with a neural tube defect, epilepsy on anticonvulsants, diabetes, obesity or sickle cell disease", "Only after the first trimester"]'::jsonb, 2, '✔ With a previous baby with a neural tube defect, epilepsy on anticonvulsants, diabetes, obesity or sickle cell disease: These conditions raise neural tube defect risk or folate demand; supplements should start at least 1 month before conception.

Why the other options are wrong:
✘ All men planning a family: Folic acid for preventing neural tube defects is taken by the woman.
✘ Only after the first trimester: The neural tube closes by day 28, so supplements must start before conception.
✘ Who have never been pregnant only: Parity is not the indication.'),
('Midwifery · Drugs in Midwifery', 'Tetanus toxoid (TT/Td) in pregnancy is given to', '["Induce labour", "Treat maternal infection", "Prevent malaria", "Protect the newborn from neonatal tetanus through maternal antibodies crossing the placenta"]'::jsonb, 3, '✔ Protect the newborn from neonatal tetanus through maternal antibodies crossing the placenta: A woman with no prior doses needs at least two doses 4 weeks apart, the second at least 2 weeks before delivery; five doses give lifelong protection.

Why the other options are wrong:
✘ Treat maternal infection: It prevents tetanus; it does not treat infections.
✘ Prevent malaria: TT has no effect on malaria.
✘ Induce labour: Vaccines do not cause labour.'),
('Midwifery · Drugs in Midwifery', 'Anti-D immunoglobulin is given to', '["The newborn baby", "Every woman regardless of blood group", "A rhesus-positive woman with a rhesus-negative baby", "A rhesus-negative woman (not sensitised) carrying, or having delivered, a rhesus-positive baby"]'::jsonb, 3, '✔ A rhesus-negative woman (not sensitised) carrying, or having delivered, a rhesus-positive baby: It destroys fetal red cells in the mother''s blood before she makes her own antibodies, preventing haemolytic disease in future pregnancies; give within 72 hours of birth or a sensitising event and routinely at 28 weeks where available.

Why the other options are wrong:
✘ A rhesus-positive woman with a rhesus-negative baby: There is no sensitisation risk in this situation.
✘ The newborn baby: Anti-D is given to the mother.
✘ Every woman regardless of blood group: Only rhesus-negative women need it.'),
('Midwifery · Drugs in Midwifery', 'The drug of choice for a woman with eclampsia who is having a fit is', '["Diazepam as first choice", "Phenytoin as first choice", "Oxytocin", "Magnesium sulphate"]'::jsonb, 3, '✔ Magnesium sulphate: It is superior to diazepam and phenytoin at stopping and preventing eclamptic fits and lowers maternal death.

Why the other options are wrong:
✘ Diazepam as first choice: Diazepam is used only if magnesium is unavailable; it sedates the baby.
✘ Phenytoin as first choice: Phenytoin is less effective than magnesium in eclampsia.
✘ Oxytocin: Oxytocin causes contractions; it does not stop fits.'),
('Midwifery · Drugs in Midwifery', 'Pethidine for labour analgesia should be avoided within 2–3 hours of expected delivery because', '["It crosses the placenta and can cause respiratory depression in the newborn", "It causes postpartum haemorrhage", "It speeds up labour too much", "It is an antibiotic"]'::jsonb, 0, '✔ It crosses the placenta and can cause respiratory depression in the newborn: If the baby is born depressed after maternal opioid, ventilate first; naloxone may be used after resuscitation per protocol.

Why the other options are wrong:
✘ It speeds up labour too much: Pethidine does not speed labour.
✘ It causes postpartum haemorrhage: It does not cause PPH.
✘ It is an antibiotic: Pethidine is an opioid analgesic.'),
('Midwifery · Drugs in Midwifery', 'Antibiotic prophylaxis is given at caesarean section', '["Before skin incision, usually cefazolin 2 g IV (or ampicillin)", "Only if the woman develops fever later", "Never, because antibiotics harm the baby", "For 2 weeks after every caesarean"]'::jsonb, 0, '✔ Before skin incision, usually cefazolin 2 g IV (or ampicillin): Giving it before incision rather than after cord clamping reduces wound infection and endometritis without harming the baby.

Why the other options are wrong:
✘ Only if the woman develops fever later: Prophylaxis prevents infection before it starts.
✘ For 2 weeks after every caesarean: A single dose is usually enough.
✘ Never, because antibiotics harm the baby: A single prophylactic dose is safe and effective.'),
('Midwifery · Drugs in Midwifery', 'For prelabour rupture of membranes at 32 weeks without infection, the woman should receive', '["Erythromycin for up to 10 days plus corticosteroids, with monitoring for infection", "No monitoring at all", "Immediate induction at 32 weeks for all", "Co-amoxiclav as first choice"]'::jsonb, 0, '✔ Erythromycin for up to 10 days plus corticosteroids, with monitoring for infection: Erythromycin prolongs pregnancy and reduces neonatal infection; co-amoxiclav is avoided because it increases necrotising enterocolitis.

Why the other options are wrong:
✘ Co-amoxiclav as first choice: It is linked with necrotising enterocolitis in the baby.
✘ Immediate induction at 32 weeks for all: Expectant care is usual if there is no infection or fetal compromise.
✘ No monitoring at all: Chorioamnionitis must be watched for.'),
('Midwifery · Drugs in Midwifery', 'A woman on anticonvulsants needs extra folic acid in pregnancy because many antiepileptic drugs', '["Cure epilepsy in pregnancy", "Increase folate absorption", "Interfere with folate metabolism and raise the risk of neural tube defects", "Have no effect on the fetus"]'::jsonb, 2, '✔ Interfere with folate metabolism and raise the risk of neural tube defects: Sodium valproate carries the highest risk and should be avoided where possible in women who could become pregnant.

Why the other options are wrong:
✘ Increase folate absorption: They reduce folate availability.
✘ Have no effect on the fetus: Several antiepileptics are teratogenic.
✘ Cure epilepsy in pregnancy: Pregnancy does not cure epilepsy.'),
('Midwifery · Drugs in Midwifery', 'Vitamin K given to the newborn prevents', '["Hypoglycaemia", "Neonatal tetanus", "Vitamin K deficiency bleeding (haemorrhagic disease of the newborn)", "Neonatal jaundice"]'::jsonb, 2, '✔ Vitamin K deficiency bleeding (haemorrhagic disease of the newborn): Newborns have low stores because little crosses the placenta and the gut has no bacteria yet; 1 mg IM at birth (0.5 mg if preterm) is recommended.

Why the other options are wrong:
✘ Neonatal jaundice: Vitamin K does not treat jaundice.
✘ Neonatal tetanus: That is prevented by clean cord care and maternal TT.
✘ Hypoglycaemia: Feeding prevents hypoglycaemia.'),
('Midwifery · Drugs in Midwifery', 'Tetracycline eye ointment (1%) is applied to the newborn''s eyes to prevent', '["Cataract", "Retinopathy of prematurity", "Neonatal jaundice", "Ophthalmia neonatorum from gonorrhoea or chlamydia acquired during birth"]'::jsonb, 3, '✔ Ophthalmia neonatorum from gonorrhoea or chlamydia acquired during birth: It is applied once within 1 hour of birth; untreated gonococcal conjunctivitis can cause corneal scarring and blindness.

Why the other options are wrong:
✘ Neonatal jaundice: Not related.
✘ Cataract: Ointment does not prevent cataract.
✘ Retinopathy of prematurity: ROP is due to prematurity and oxygen exposure.'),
('Midwifery · Drugs in Midwifery', 'Chlorhexidine 7.1% gel applied to the umbilical cord stump is used in Nigeria to', '["Replace breastfeeding", "Make the cord fall off in 1 day", "Reduce cord infection (omphalitis) and neonatal deaths, especially with home births", "Treat neonatal jaundice"]'::jsonb, 2, '✔ Reduce cord infection (omphalitis) and neonatal deaths, especially with home births: It is applied once daily for 7 days or at birth per protocol; the cord should be kept clean and dry otherwise.

Why the other options are wrong:
✘ Make the cord fall off in 1 day: The cord still separates in 5–15 days.
✘ Replace breastfeeding: Breastfeeding remains essential.
✘ Treat neonatal jaundice: It has no effect on bilirubin.'),
('Midwifery · Obstetric Emergencies', 'The "4 Ts" used to remember the causes of postpartum haemorrhage are', '["Tone, trauma, tissue and thrombin", "Temperature, time, toxins and tension", "Tea, toast, tablets and tests", "Twins, tumours, trauma and tetanus"]'::jsonb, 0, '✔ Tone, trauma, tissue and thrombin: Tone (uterine atony, about 70%), trauma (tears, rupture, inversion), tissue (retained placenta or clots) and thrombin (clotting disorders); working through them finds the cause quickly.

Why the other options are wrong:
✘ Temperature, time, toxins and tension: These are not the PPH causes.
✘ Twins, tumours, trauma and tetanus: Only trauma is a recognised cause.
✘ Tea, toast, tablets and tests: Not a medical mnemonic.'),
('Midwifery · Obstetric Emergencies', 'The first action for a woman bleeding heavily after delivery with a soft, boggy uterus is', '["Wait to see if the bleeding stops by itself", "Give the woman tea to drink", "Call for help, rub up the uterus (fundal massage) and give oxytocin", "Pack the vagina first"]'::jsonb, 2, '✔ Call for help, rub up the uterus (fundal massage) and give oxytocin: Atony is the commonest cause; massage and uterotonics contract the uterus while IV access, bloods, fluids and bladder emptying follow at once.

Why the other options are wrong:
✘ Wait to see if the bleeding stops by itself: Delay increases the risk of death from PPH.
✘ Give the woman tea to drink: Oral fluids do not treat haemorrhage.
✘ Pack the vagina first: Packing does not address atony.'),
('Midwifery · Obstetric Emergencies', 'Bimanual uterine compression for PPH is performed by', '["Massaging the woman''s back", "Placing a fist in the anterior fornix and pressing the uterus against the other hand on the abdomen", "Pulling hard on the cord", "Pressing the woman''s legs together"]'::jsonb, 1, '✔ Placing a fist in the anterior fornix and pressing the uterus against the other hand on the abdomen: Compressing the uterus between two hands squeezes its vessels and helps it contract while waiting for drugs or surgery.

Why the other options are wrong:
✘ Pressing the woman''s legs together: That does not compress the uterus.
✘ Pulling hard on the cord: Excessive traction can cause uterine inversion.
✘ Massaging the woman''s back: That does not affect uterine bleeding.'),
('Midwifery · Obstetric Emergencies', 'The non-pneumatic anti-shock garment (NASG) helps a woman with PPH by', '["Compressing the lower body to return blood to the heart, brain and lungs while she is transferred or treated", "Replacing the need for blood transfusion", "Stopping all bleeding permanently", "Warming the woman only"]'::jsonb, 0, '✔ Compressing the lower body to return blood to the heart, brain and lungs while she is transferred or treated: It buys time for definitive care; segments are applied from the ankles upward and removed from the ankles upward only when she is stable.

Why the other options are wrong:
✘ Stopping all bleeding permanently: It is a first-aid measure, not a cure.
✘ Warming the woman only: Its main effect is compression.
✘ Replacing the need for blood transfusion: Transfusion may still be needed.'),
('Midwifery · Obstetric Emergencies', 'Signs of uterine rupture in labour include', '["Low blood pressure only in the second week after birth", "Normal fetal heart and no pain", "Gradual increase in normal contractions", "Sudden severe abdominal pain, cessation of contractions, fetal heart abnormalities or loss, shock and easily felt fetal parts"]'::jsonb, 3, '✔ Sudden severe abdominal pain, cessation of contractions, fetal heart abnormalities or loss, shock and easily felt fetal parts: Risk factors include previous caesarean scar, obstructed labour and oxytocin misuse in a multigravida; it is an emergency needing laparotomy.

Why the other options are wrong:
✘ Gradual increase in normal contractions: Ongoing normal contractions do not suggest rupture.
✘ Low blood pressure only in the second week after birth: Rupture occurs around labour, with sudden signs.
✘ Normal fetal heart and no pain: Rupture is painful and usually affects the fetal heart.'),
('Midwifery · Obstetric Emergencies', 'Umbilical cord prolapse is managed immediately by', '["Asking the woman to walk around", "Pushing the cord back up firmly into the uterus", "Relieving pressure on the cord (knee-chest position or filling the bladder and elevating the presenting part) and arranging urgent delivery", "Waiting for spontaneous delivery in all cases"]'::jsonb, 2, '✔ Relieving pressure on the cord (knee-chest position or filling the bladder and elevating the presenting part) and arranging urgent delivery: Keep the cord in the vagina, avoid handling it to prevent spasm, and give tocolysis if available; delivery by the quickest route is needed.

Why the other options are wrong:
✘ Pushing the cord back up firmly into the uterus: Handling causes spasm and is not recommended.
✘ Asking the woman to walk around: Walking increases pressure on the cord.
✘ Waiting for spontaneous delivery in all cases: Delay can cause fetal death.'),
('Midwifery · Obstetric Emergencies', 'Shoulder dystocia is diagnosed when', '["The cord comes before the baby", "The baby''s buttocks present first", "The placenta delivers before the baby", "The head delivers but the shoulders do not follow with gentle downward traction, often with the \"turtle sign\""]'::jsonb, 3, '✔ The head delivers but the shoulders do not follow with gentle downward traction, often with the "turtle sign": The anterior shoulder is stuck behind the symphysis pubis; call for help and start McRoberts manoeuvre and suprapubic pressure.

Why the other options are wrong:
✘ The baby''s buttocks present first: That is a breech presentation.
✘ The cord comes before the baby: That is cord prolapse.
✘ The placenta delivers before the baby: That is not shoulder dystocia.'),
('Midwifery · Obstetric Emergencies', 'The McRoberts manoeuvre for shoulder dystocia involves', '["Flexing and abducting the woman''s hips, bringing her thighs up toward her abdomen", "Placing the woman flat on her back with legs straight", "Pulling strongly on the baby''s head", "Applying fundal pressure"]'::jsonb, 0, '✔ Flexing and abducting the woman''s hips, bringing her thighs up toward her abdomen: This flattens the lumbar spine and rotates the symphysis upward, which releases the impacted shoulder in many cases, especially with suprapubic pressure.

Why the other options are wrong:
✘ Pulling strongly on the baby''s head: Strong traction risks brachial plexus injury.
✘ Applying fundal pressure: Fundal pressure worsens impaction and risks uterine rupture.
✘ Placing the woman flat on her back with legs straight: That does not change the pelvic angle.'),
('Midwifery · Obstetric Emergencies', 'Amniotic fluid embolism typically presents with', '["Painless vaginal bleeding at 32 weeks", "Sudden breathlessness, low oxygen, collapse and then bleeding from clotting failure during labour or soon after delivery", "Slowly rising blood pressure over weeks", "Mild headache only"]'::jsonb, 1, '✔ Sudden breathlessness, low oxygen, collapse and then bleeding from clotting failure during labour or soon after delivery: Amniotic fluid entering the maternal circulation triggers cardiovascular collapse and DIC; care is supportive resuscitation and rapid delivery.

Why the other options are wrong:
✘ Slowly rising blood pressure over weeks: That suggests pre-eclampsia.
✘ Painless vaginal bleeding at 32 weeks: That suggests placenta praevia.
✘ Mild headache only: Amniotic fluid embolism is a sudden collapse.'),
('Midwifery · Obstetric Emergencies', 'Acute uterine inversion should be managed by', '["Giving oxytocin before replacing the uterus", "Calling for help, treating shock and immediately replacing the uterus manually before the cervix contracts, without removing an attached placenta", "Waiting several hours to see if it corrects", "Pulling on the cord to deliver the placenta first"]'::jsonb, 1, '✔ Calling for help, treating shock and immediately replacing the uterus manually before the cervix contracts, without removing an attached placenta: Remove the placenta only after replacement; give uterotonics after replacement to keep it contracted.

Why the other options are wrong:
✘ Pulling on the cord to deliver the placenta first: That worsens the inversion and bleeding.
✘ Giving oxytocin before replacing the uterus: Oxytocin makes replacement harder.
✘ Waiting several hours to see if it corrects: Delay worsens shock and makes replacement harder.'),
('Midwifery · Obstetric Emergencies', 'The emergency treatment of an eclamptic fit includes', '["Protecting the airway, positioning the woman on her left side, giving oxygen and magnesium sulphate, and controlling blood pressure", "Restraining the woman tightly and putting something in her mouth", "Leaving her flat on her back without monitoring", "Giving oxytocin to stop the fit"]'::jsonb, 0, '✔ Protecting the airway, positioning the woman on her left side, giving oxygen and magnesium sulphate, and controlling blood pressure: After stabilisation the definitive treatment is delivery of the baby, whatever the gestation.

Why the other options are wrong:
✘ Restraining the woman tightly and putting something in her mouth: This can cause injury.
✘ Giving oxytocin to stop the fit: Oxytocin does not stop fits.
✘ Leaving her flat on her back without monitoring: That risks aspiration and supine hypotension.'),
('Midwifery · Obstetric Emergencies', 'A primigravida at 36 weeks has BP 160/110 mmHg, headache, visual disturbance and epigastric pain. This is', '["Normal late pregnancy", "Simple migraine to be treated with paracetamol only", "Severe pre-eclampsia with features of impending eclampsia", "Gestational hypertension without risk"]'::jsonb, 2, '✔ Severe pre-eclampsia with features of impending eclampsia: These symptoms reflect cerebral and liver involvement; give magnesium sulphate, control BP and plan delivery.

Why the other options are wrong:
✘ Normal late pregnancy: BP of 160/110 with symptoms is not normal.
✘ Gestational hypertension without risk: Headache, visual changes and epigastric pain point to severe disease.
✘ Simple migraine to be treated with paracetamol only: Missing pre-eclampsia can be fatal.'),
('Midwifery · Obstetric Emergencies', 'HELLP syndrome refers to', '["High energy, low lipid and protein", "Hypertension, epilepsy, lupus and leukaemia", "Haemorrhage, endometritis, labour and lactation problems", "Haemolysis, elevated liver enzymes and low platelets"]'::jsonb, 3, '✔ Haemolysis, elevated liver enzymes and low platelets: It is a severe form of pre-eclampsia that can present with right upper quadrant pain; delivery is the definitive treatment.

Why the other options are wrong:
✘ High energy, low lipid and protein: Not a medical syndrome.
✘ Hypertension, epilepsy, lupus and leukaemia: Not HELLP.
✘ Haemorrhage, endometritis, labour and lactation problems: Not HELLP.'),
('Midwifery · Obstetric Emergencies', 'Antepartum haemorrhage is defined as bleeding from the genital tract', '["After 28 weeks (24 in some guidelines) and before the birth of the baby", "Within 24 hours after delivery", "Only during the second stage of labour", "Before 12 weeks of pregnancy"]'::jsonb, 0, '✔ After 28 weeks (24 in some guidelines) and before the birth of the baby: The main causes are placenta praevia and abruption; never perform a digital vaginal examination until placenta praevia is excluded.

Why the other options are wrong:
✘ Within 24 hours after delivery: That is primary PPH.
✘ Before 12 weeks of pregnancy: That is early pregnancy bleeding.
✘ Only during the second stage of labour: APH can occur before labour.'),
('Midwifery · Obstetric Emergencies', 'Painless, bright red bleeding at 34 weeks with a soft, non-tender uterus and a high presenting part suggests', '["Placenta praevia", "Uterine rupture", "Placental abruption", "Normal show"]'::jsonb, 0, '✔ Placenta praevia: The placenta in the lower segment bleeds as the segment stretches; the uterus is soft and the presenting part cannot engage. Ultrasound confirms; avoid vaginal examination.

Why the other options are wrong:
✘ Placental abruption: Abruption is usually painful with a tense, tender uterus.
✘ Normal show: A show is a little blood-stained mucus, not fresh bleeding.
✘ Uterine rupture: Rupture causes pain and shock, typically in labour.'),
('Midwifery · Obstetric Emergencies', 'Painful vaginal bleeding with a hard, woody, tender uterus and fetal distress suggests', '["Placenta praevia", "Placental abruption", "Urinary tract infection", "Braxton Hicks contractions"]'::jsonb, 1, '✔ Placental abruption: Separation of a normally sited placenta causes pain and bleeding, sometimes concealed behind the placenta; risk factors include hypertension, trauma and cocaine use; watch for DIC.

Why the other options are wrong:
✘ Placenta praevia: Placenta praevia is painless with a soft uterus.
✘ Braxton Hicks contractions: These are painless, irregular tightenings with no bleeding.
✘ Urinary tract infection: UTI does not cause a woody uterus or fetal distress.'),
('Midwifery · Obstetric Emergencies', 'Concealed placental abruption is dangerous because', '["Blood loss and shock can be much greater than the visible bleeding suggests", "It only happens in the first trimester", "It never causes fetal distress", "There is always heavy visible bleeding"]'::jsonb, 0, '✔ Blood loss and shock can be much greater than the visible bleeding suggests: The blood collects behind the placenta; assess the woman''s pulse, BP and uterine tone rather than relying on what is seen.

Why the other options are wrong:
✘ It never causes fetal distress: It often causes fetal distress or death.
✘ There is always heavy visible bleeding: In concealed abruption the bleeding is hidden.
✘ It only happens in the first trimester: Abruption occurs in later pregnancy.'),
('Midwifery · Obstetric Emergencies', 'The first step when a newborn is not breathing at birth is', '["Dry and stimulate the baby, keep it warm, clear the airway if needed and start bag-and-mask ventilation within 1 minute (the \"Golden Minute\")", "Hold the baby upside down and slap it", "Give oxygen through a nasal tube only without ventilation", "Wait 5 minutes to see if it breathes"]'::jsonb, 0, '✔ Dry and stimulate the baby, keep it warm, clear the airway if needed and start bag-and-mask ventilation within 1 minute (the "Golden Minute"): Helping Babies Breathe teaches that most non-breathing babies respond to effective ventilation started quickly.

Why the other options are wrong:
✘ Hold the baby upside down and slap it: This is outdated and harmful.
✘ Wait 5 minutes to see if it breathes: Delay causes brain injury and death.
✘ Give oxygen through a nasal tube only without ventilation: A non-breathing baby needs ventilation.'),
('Midwifery · Obstetric Emergencies', 'Ectopic pregnancy should be suspected in a woman with', '["Fever only in the third trimester", "Missed period, lower abdominal pain and vaginal bleeding, sometimes with shoulder tip pain or collapse", "A normal intrauterine pregnancy on scan", "Regular periods and no pain"]'::jsonb, 1, '✔ Missed period, lower abdominal pain and vaginal bleeding, sometimes with shoulder tip pain or collapse: A ruptured ectopic is a surgical emergency; check for shock and do a pregnancy test.

Why the other options are wrong:
✘ Regular periods and no pain: These do not suggest ectopic.
✘ Fever only in the third trimester: Ectopic presents in early pregnancy.
✘ A normal intrauterine pregnancy on scan: A confirmed intrauterine pregnancy makes ectopic unlikely.'),
('Midwifery · Complications of Pregnancy', 'Hyperemesis gravidarum differs from normal morning sickness because it', '["Only occurs in the morning", "Never needs hospital care", "Causes severe vomiting with dehydration, ketonuria and weight loss of more than 5%", "Always means the baby is abnormal"]'::jsonb, 2, '✔ Causes severe vomiting with dehydration, ketonuria and weight loss of more than 5%: It needs IV fluids, anti-emetics and thiamine to prevent Wernicke''s encephalopathy; normal nausea does not cause these.

Why the other options are wrong:
✘ Only occurs in the morning: Despite the name, symptoms can occur at any time.
✘ Never needs hospital care: Severe cases need admission.
✘ Always means the baby is abnormal: It is linked with multiple and molar pregnancy, but most babies are normal.'),
('Midwifery · Complications of Pregnancy', 'Gestational diabetes is usually screened for at', '["Only if the woman is underweight", "24–28 weeks using a 75 g oral glucose tolerance test", "Only after delivery", "At 6 weeks in every woman only"]'::jsonb, 1, '✔ 24–28 weeks using a 75 g oral glucose tolerance test: Earlier testing is done in women with risk factors such as obesity, previous GDM, a previous large baby or family history.

Why the other options are wrong:
✘ Only after delivery: Diagnosis after delivery misses the chance to manage pregnancy risks.
✘ At 6 weeks in every woman only: Routine screening is done at 24–28 weeks.
✘ Only if the woman is underweight: Obesity is a risk factor, not underweight.'),
('Midwifery · Complications of Pregnancy', 'A baby born to a mother with poorly controlled diabetes is at risk of', '["Only being small for dates", "No complications at all", "Macrosomia, shoulder dystocia, hypoglycaemia after birth and respiratory distress", "Hyperglycaemia for a week after birth"]'::jsonb, 2, '✔ Macrosomia, shoulder dystocia, hypoglycaemia after birth and respiratory distress: High maternal glucose crosses the placenta and the fetus makes extra insulin, which drives growth and causes low blood sugar once the supply stops at birth.

Why the other options are wrong:
✘ Only being small for dates: Poor control usually causes large babies.
✘ Hyperglycaemia for a week after birth: The baby tends to become hypoglycaemic.
✘ No complications at all: Diabetes in pregnancy carries many risks.'),
('Midwifery · Complications of Pregnancy', 'Anaemia in pregnancy is defined by WHO as haemoglobin below', '["5 g/dl", "15 g/dl", "11 g/dl", "13 g/dl"]'::jsonb, 2, '✔ 11 g/dl: Below 7 g/dl is severe; anaemia increases the risk of preterm birth, low birth weight and death from PPH.

Why the other options are wrong:
✘ 15 g/dl: 15 is above normal values.
✘ 5 g/dl: 5 g/dl is very severe anaemia, not the cut-off.
✘ 13 g/dl: 13 g/dl is normal.'),
('Midwifery · Complications of Pregnancy', 'Polyhydramnios may be associated with', '["Post-term pregnancy only", "Fetal renal agenesis", "Fetal anomalies affecting swallowing (oesophageal atresia, anencephaly), maternal diabetes and multiple pregnancy", "Leaking membranes"]'::jsonb, 2, '✔ Fetal anomalies affecting swallowing (oesophageal atresia, anencephaly), maternal diabetes and multiple pregnancy: Excess fluid causes abdominal discomfort, breathlessness, malpresentation, cord prolapse and PPH.

Why the other options are wrong:
✘ Fetal renal agenesis: Absent kidneys cause oligohydramnios.
✘ Post-term pregnancy only: Post-term pregnancy is linked with reduced fluid.
✘ Leaking membranes: Leaking membranes reduce fluid.'),
('Midwifery · Complications of Pregnancy', 'Oligohydramnios may be caused by', '["Oesophageal atresia", "Maternal diabetes", "Twin pregnancy only", "Fetal renal abnormalities, ruptured membranes, placental insufficiency and post-term pregnancy"]'::jsonb, 3, '✔ Fetal renal abnormalities, ruptured membranes, placental insufficiency and post-term pregnancy: Fetal urine is the main source of amniotic fluid in later pregnancy; reduced fluid raises the risk of cord compression and lung hypoplasia.

Why the other options are wrong:
✘ Maternal diabetes: Diabetes is linked with polyhydramnios.
✘ Twin pregnancy only: Twins are linked with polyhydramnios.
✘ Oesophageal atresia: That causes polyhydramnios.'),
('Midwifery · Complications of Pregnancy', 'The classic signs of a hydatidiform mole include', '["Normal fetal heartbeat on every scan", "Bleeding in early pregnancy, a uterus larger than dates, severe vomiting and very high hCG with a \"snowstorm\" scan", "A uterus smaller than dates with no bleeding", "Low hCG levels"]'::jsonb, 1, '✔ Bleeding in early pregnancy, a uterus larger than dates, severe vomiting and very high hCG with a "snowstorm" scan: Evacuation is followed by hCG follow-up to detect choriocarcinoma; pregnancy should be avoided during follow-up.

Why the other options are wrong:
✘ A uterus smaller than dates with no bleeding: That is more typical of growth restriction or a missed miscarriage.
✘ Low hCG levels: Moles produce very high hCG.
✘ Normal fetal heartbeat on every scan: Complete moles have no fetus.'),
('Midwifery · Complications of Pregnancy', 'A threatened miscarriage is characterised by', '["Fever and foul discharge after abortion", "An open cervix with products passing", "Vaginal bleeding with a closed cervix and a viable pregnancy", "All products of conception passed"]'::jsonb, 2, '✔ Vaginal bleeding with a closed cervix and a viable pregnancy: Many continue to term; advise rest from heavy activity and review if bleeding or pain increases.

Why the other options are wrong:
✘ An open cervix with products passing: That is an inevitable or incomplete miscarriage.
✘ All products of conception passed: That is a complete miscarriage.
✘ Fever and foul discharge after abortion: That is septic abortion.'),
('Midwifery · Complications of Pregnancy', 'Preterm labour is defined as labour starting', '["Before 20 weeks", "Before 37 completed weeks of pregnancy", "Between 37 and 42 weeks", "After 42 weeks"]'::jsonb, 1, '✔ Before 37 completed weeks of pregnancy: Before 28 weeks is extremely preterm, 28–32 very preterm, and 32–37 moderate to late preterm.

Why the other options are wrong:
✘ After 42 weeks: That is post-term.
✘ Between 37 and 42 weeks: That is term labour.
✘ Before 20 weeks: Pregnancy loss before viability is miscarriage.'),
('Midwifery · Complications of Pregnancy', 'A twin pregnancy carries an increased risk of', '["Smaller placenta with less bleeding", "Lower risk of all complications", "Post-term labour only", "Anaemia, pre-eclampsia, preterm labour, malpresentation and postpartum haemorrhage"]'::jsonb, 3, '✔ Anaemia, pre-eclampsia, preterm labour, malpresentation and postpartum haemorrhage: The overdistended uterus and higher demands cause these; twins need more frequent antenatal care and planned hospital delivery.

Why the other options are wrong:
✘ Lower risk of all complications: Twins have higher risks.
✘ Post-term labour only: Twins tend to deliver early.
✘ Smaller placenta with less bleeding: The larger placental site increases PPH risk.'),
('Midwifery · Complications of Pregnancy', 'Fetal growth restriction is suspected when', '["The fetus moves a lot", "The fundal height matches the gestational age", "Symphysis-fundal height is more than 2–3 cm below the gestational age in weeks, confirmed by ultrasound", "The mother gains a lot of weight"]'::jsonb, 2, '✔ Symphysis-fundal height is more than 2–3 cm below the gestational age in weeks, confirmed by ultrasound: Causes include pre-eclampsia, smoking, malnutrition, infection and placental insufficiency.

Why the other options are wrong:
✘ The fundal height matches the gestational age: That is normal growth.
✘ The mother gains a lot of weight: Weight gain alone does not show fetal growth.
✘ The fetus moves a lot: Movement does not indicate size.'),
('Midwifery · Complications of Pregnancy', 'Reduced fetal movements reported at 34 weeks should be managed by', '["Telling her all babies move less near term", "Telling her to come at her next routine visit in 4 weeks", "Prompt assessment the same day including fetal heart check, CTG where available, and ultrasound if needed", "Giving a sedative to help her sleep"]'::jsonb, 2, '✔ Prompt assessment the same day including fetal heart check, CTG where available, and ultrasound if needed: Reduced movements can precede stillbirth; women should be told to report it immediately, not wait until the next day.

Why the other options are wrong:
✘ Telling her to come at her next routine visit in 4 weeks: Delay risks stillbirth.
✘ Telling her all babies move less near term: Babies do not normally move less near term.
✘ Giving a sedative to help her sleep: That does not assess the fetus.'),
('Midwifery · Complications of Pregnancy', 'Sickle cell disease in pregnancy increases the risk of', '["Painful crises, infection, anaemia, pre-eclampsia, fetal growth restriction and stillbirth", "No change from non-pregnant life", "Only post-term pregnancy", "Reduced need for folic acid"]'::jsonb, 0, '✔ Painful crises, infection, anaemia, pre-eclampsia, fetal growth restriction and stillbirth: Care includes folic acid 5 mg, malaria prevention, hydration, infection control and close fetal monitoring.

Why the other options are wrong:
✘ No change from non-pregnant life: Pregnancy worsens sickle cell complications.
✘ Only post-term pregnancy: Preterm delivery is more common.
✘ Reduced need for folic acid: Folic acid demand is higher.'),
('Midwifery · Complications of Pregnancy', 'Urinary tract infection in pregnancy is more common because', '["Oestrogen kills urinary bacteria", "Pregnant women drink too much water", "Progesterone relaxes the ureters and the enlarging uterus compresses them, causing urinary stasis", "The bladder becomes smaller in pregnancy only"]'::jsonb, 2, '✔ Progesterone relaxes the ureters and the enlarging uterus compresses them, causing urinary stasis: Untreated bacteriuria can progress to pyelonephritis and preterm labour, so screening and treatment are recommended.

Why the other options are wrong:
✘ Pregnant women drink too much water: Good fluid intake protects against UTI.
✘ Oestrogen kills urinary bacteria: Not a cause of increased infection.
✘ The bladder becomes smaller in pregnancy only: Stasis from ureteric dilatation is the key cause.'),
('Midwifery · Reproductive Anatomy & Physiology', 'The diameter of the fetal skull that presents in a well-flexed vertex presentation is', '["Submentobregmatic, as in a vertex presentation", "Mentovertical, about 13.5 cm", "Occipitofrontal, about 11.5 cm", "Suboccipitobregmatic, about 9.5 cm"]'::jsonb, 3, '✔ Suboccipitobregmatic, about 9.5 cm: Good flexion presents the smallest diameter, making delivery easier; deflexion presents larger diameters and can prolong labour.

Why the other options are wrong:
✘ Mentovertical, about 13.5 cm: This presents in brow presentation and is too large for vaginal birth.
✘ Occipitofrontal, about 11.5 cm: This presents with a deflexed head, often in occipitoposterior position.
✘ Submentobregmatic, as in a vertex presentation: The submentobregmatic diameter presents in a face presentation, not a vertex.'),
('Midwifery · Reproductive Anatomy & Physiology', 'The diameter of the pelvic inlet that is widest is', '["The anteroposterior diameter at the inlet", "The interspinous diameter", "The obstetric conjugate, about 13 cm", "The transverse diameter, about 13 cm"]'::jsonb, 3, '✔ The transverse diameter, about 13 cm: The inlet is wider transversely, so the fetal head usually enters in an occipito-transverse position, then rotates to occipito-anterior in the mid-cavity.

Why the other options are wrong:
✘ The anteroposterior diameter at the inlet: At the inlet this is about 11 cm, the narrowest.
✘ The obstetric conjugate, about 13 cm: The obstetric conjugate is about 11 cm and is the shortest AP diameter of the inlet.
✘ The interspinous diameter: About 10.5 cm and the narrowest part of the mid-pelvis.'),
('Midwifery · Reproductive Anatomy & Physiology', 'The gynaecoid pelvis is favourable for birth because it', '["Is flat with a short AP diameter", "Is heart-shaped with prominent spines", "Has a long, narrow oval inlet", "Has a round inlet, straight side walls, blunt ischial spines and a wide subpubic arch"]'::jsonb, 3, '✔ Has a round inlet, straight side walls, blunt ischial spines and a wide subpubic arch: These features allow normal rotation and descent; android pelvises (heart-shaped) are linked with obstructed labour and occipito-posterior positions.

Why the other options are wrong:
✘ Is heart-shaped with prominent spines: That describes an android pelvis.
✘ Has a long, narrow oval inlet: That describes an anthropoid pelvis.
✘ Is flat with a short AP diameter: That describes a platypelloid pelvis.'),
('Midwifery · Reproductive Anatomy & Physiology', 'Ovulation in a regular 28-day menstrual cycle occurs about', '["Day 1", "Day 14, triggered by a surge of luteinising hormone", "Day 28", "Day 5"]'::jsonb, 1, '✔ Day 14, triggered by a surge of luteinising hormone: The LH surge causes the dominant follicle to release the ovum; in longer cycles, ovulation is about 14 days before the next period.

Why the other options are wrong:
✘ Day 1: Day 1 is the first day of menstruation.
✘ Day 28: Day 28 is the end of the cycle.
✘ Day 5: That is still menstruation or the early follicular phase.'),
('Midwifery · Reproductive Anatomy & Physiology', 'Fertilisation normally takes place in', '["The ampulla of the fallopian tube", "The ovary", "The vagina", "The cervix"]'::jsonb, 0, '✔ The ampulla of the fallopian tube: The fertilised ovum takes about 4–5 days to reach the uterus and implants about day 6–7.

Why the other options are wrong:
✘ The cervix: Sperm pass through the cervix but fertilisation does not occur there.
✘ The ovary: The ovum is released from the ovary, not fertilised there.
✘ The vagina: Sperm are deposited there, but fertilisation occurs in the tube.'),
('Midwifery · Reproductive Anatomy & Physiology', 'The function of the decidua is to', '["Provide the endometrial lining in pregnancy, nourishing and protecting the implanted embryo", "Store urine", "Form the fetal heart", "Produce sperm"]'::jsonb, 0, '✔ Provide the endometrial lining in pregnancy, nourishing and protecting the implanted embryo: The decidua basalis forms the maternal part of the placenta.

Why the other options are wrong:
✘ Produce sperm: That is the testes'' job.
✘ Form the fetal heart: The decidua is maternal tissue.
✘ Store urine: Not a function.'),
('Midwifery · Reproductive Anatomy & Physiology', 'The fetal shunt that bypasses the liver is the', '["Ductus arteriosus", "Umbilical artery", "Ductus venosus", "Foramen ovale"]'::jsonb, 2, '✔ Ductus venosus: It carries oxygenated blood from the umbilical vein to the inferior vena cava; it closes after birth to become the ligamentum venosum.

Why the other options are wrong:
✘ Ductus arteriosus: That bypasses the lungs.
✘ Foramen ovale: That allows blood from right to left atrium.
✘ Umbilical artery: It carries blood from fetus to placenta.'),
('Midwifery · Reproductive Anatomy & Physiology', 'The ductus arteriosus connects', '["The pulmonary artery to the aorta, bypassing the fetal lungs", "The left ventricle and right atrium", "The umbilical vein and the inferior vena cava", "The two atria"]'::jsonb, 0, '✔ The pulmonary artery to the aorta, bypassing the fetal lungs: It closes within days of birth as oxygen levels rise; if it stays open (patent ductus), a murmur and heart failure can develop.

Why the other options are wrong:
✘ The two atria: That is the foramen ovale.
✘ The umbilical vein and the inferior vena cava: That is the ductus venosus.
✘ The left ventricle and right atrium: No such fetal shunt.'),
('Midwifery · Reproductive Anatomy & Physiology', 'The placenta is fully formed and functional by about', '["12 weeks of pregnancy", "After birth", "36 weeks", "4 weeks"]'::jsonb, 0, '✔ 12 weeks of pregnancy: After this, it takes over progesterone production from the corpus luteum.

Why the other options are wrong:
✘ 4 weeks: The placenta is only beginning to develop then.
✘ 36 weeks: It is functional long before 36 weeks.
✘ After birth: The placenta works throughout pregnancy and delivers after the baby.'),
('Midwifery · Reproductive Anatomy & Physiology', 'Lightening in late pregnancy refers to', '["The baby''s weight decreasing", "Descent of the fetal head into the pelvis, easing breathing but increasing urinary frequency", "Rupture of membranes", "Contractions becoming stronger"]'::jsonb, 1, '✔ Descent of the fetal head into the pelvis, easing breathing but increasing urinary frequency: It usually happens a few weeks before labour in primigravidae, and often only in labour in multigravidae.

Why the other options are wrong:
✘ Contractions becoming stronger: That is labour progression.
✘ Rupture of membranes: That is a separate event.
✘ The baby''s weight decreasing: Fetal weight does not decrease.'),
('Midwifery · Reproductive Anatomy & Physiology', 'The physiological change in blood volume during pregnancy is', '["No change at all", "Only red cells increase without plasma change", "An increase of about 40–50%, with plasma rising more than red cells, causing physiological haemodilution", "A decrease of 50%"]'::jsonb, 2, '✔ An increase of about 40–50%, with plasma rising more than red cells, causing physiological haemodilution: This is why haemoglobin falls slightly in normal pregnancy and why blood loss is tolerated better at delivery.

Why the other options are wrong:
✘ A decrease of 50%: Blood volume increases.
✘ No change at all: There is a large increase.
✘ Only red cells increase without plasma change: Plasma increases more.'),
('Midwifery · Reproductive Anatomy & Physiology', 'Cardiac output in pregnancy', '["Falls by half", "Only rises after delivery", "Stays exactly the same", "Rises by about 30–50%, mostly by the end of the second trimester"]'::jsonb, 3, '✔ Rises by about 30–50%, mostly by the end of the second trimester: Stroke volume and heart rate increase; women with heart disease may decompensate in the late second trimester, labour and just after delivery.

Why the other options are wrong:
✘ Falls by half: Cardiac output increases.
✘ Stays exactly the same: It increases.
✘ Only rises after delivery: It rises during pregnancy.'),
('Midwifery · Reproductive Anatomy & Physiology', 'Supine hypotensive syndrome in late pregnancy is caused by', '["Dehydration only", "The gravid uterus compressing the inferior vena cava when the woman lies flat on her back", "High altitude", "Low blood sugar"]'::jsonb, 1, '✔ The gravid uterus compressing the inferior vena cava when the woman lies flat on her back: Venous return falls, causing dizziness and reduced placental blood flow; lie her on her left side or tilt her 15°.

Why the other options are wrong:
✘ Low blood sugar: Not the mechanism.
✘ Dehydration only: Positional compression is the cause.
✘ High altitude: Altitude is unrelated.'),
('Midwifery · Reproductive Anatomy & Physiology', 'The lochia normally changes from', '["Lochia stops within 24 hours", "White to red to brown", "Lochia rubra (red, days 1–3), to serosa (pinkish-brown, days 4–10), to alba (yellowish-white, up to 6 weeks)", "It stays bright red for 6 weeks"]'::jsonb, 2, '✔ Lochia rubra (red, days 1–3), to serosa (pinkish-brown, days 4–10), to alba (yellowish-white, up to 6 weeks): A return to red or a foul smell suggests retained tissue or infection.

Why the other options are wrong:
✘ White to red to brown: The order is reversed.
✘ It stays bright red for 6 weeks: Persistent heavy red lochia is abnormal.
✘ Lochia stops within 24 hours: Lochia continues for several weeks.'),
('Midwifery · Reproductive Anatomy & Physiology', 'Involution of the uterus after delivery means', '["The uterus returns to its pre-pregnant size, with the fundus falling about 1 cm per day and no longer palpable abdominally by about day 10–14", "The uterus enlarges after delivery", "The cervix closes completely within 1 hour", "The uterus stays the size of a 36-week pregnancy for 3 months"]'::jsonb, 0, '✔ The uterus returns to its pre-pregnant size, with the fundus falling about 1 cm per day and no longer palpable abdominally by about day 10–14: Breastfeeding speeds involution through oxytocin release; subinvolution can mean retained tissue or infection.

Why the other options are wrong:
✘ The uterus enlarges after delivery: It shrinks.
✘ The uterus stays the size of a 36-week pregnancy for 3 months: Involution is much faster.
✘ The cervix closes completely within 1 hour: The cervix takes days to weeks to close.'),
('Midwifery · Professional Practice', 'The professional body that registers and licenses nurses and midwives in Nigeria is', '["The Nursing and Midwifery Council of Nigeria (NMCN)", "The Pharmacists Council of Nigeria", "The Medical and Dental Council of Nigeria", "The National Union of Nurses only"]'::jsonb, 0, '✔ The Nursing and Midwifery Council of Nigeria (NMCN): NMCN sets standards of training and practice, conducts licensing examinations, renews licences and disciplines practitioners.

Why the other options are wrong:
✘ The Medical and Dental Council of Nigeria: MDCN regulates doctors and dentists.
✘ The Pharmacists Council of Nigeria: PCN regulates pharmacists.
✘ The National Union of Nurses only: A union represents members but does not license them.'),
('Midwifery · Professional Practice', 'A midwife who is unsure how to manage a complication should', '["Work within her competence, seek advice and refer promptly while giving appropriate first-line care", "Try any procedure she has read about", "Ask the relatives to decide on treatment", "Ignore the complication and hope it settles"]'::jsonb, 0, '✔ Work within her competence, seek advice and refer promptly while giving appropriate first-line care: The duty of care includes recognising limits; failing to refer in time is negligence.

Why the other options are wrong:
✘ Try any procedure she has read about: Acting beyond competence endangers the woman.
✘ Ignore the complication and hope it settles: Delay can cause death.
✘ Ask the relatives to decide on treatment: Clinical decisions belong to qualified staff with the woman''s consent.'),
('Midwifery · Professional Practice', 'Good midwifery record keeping requires', '["Writing notes at the end of the week", "Clear, accurate, dated, timed and signed entries written as soon as possible after care", "Leaving out abnormal findings to avoid blame", "Using correction fluid to hide mistakes"]'::jsonb, 1, '✔ Clear, accurate, dated, timed and signed entries written as soon as possible after care: Records support continuity of care and are legal documents; "if it was not documented, it was not done".

Why the other options are wrong:
✘ Writing notes at the end of the week: Delayed notes are inaccurate.
✘ Using correction fluid to hide mistakes: Errors should be crossed out with a single line, dated and signed.
✘ Leaving out abnormal findings to avoid blame: Omission is dishonest and dangerous.'),
('Midwifery · Professional Practice', 'Confidentiality may be broken by a midwife when', '["There is a legal requirement or serious risk of harm to the woman, baby or others, and only to the right people", "A relative wants to know HIV status without consent", "The midwife wants to share an interesting case on social media", "A neighbour asks about a patient"]'::jsonb, 0, '✔ There is a legal requirement or serious risk of harm to the woman, baby or others, and only to the right people: Examples include suspected child abuse or a court order; the reason and disclosure should be documented.

Why the other options are wrong:
✘ A neighbour asks about a patient: That breaches confidentiality.
✘ A relative wants to know HIV status without consent: Not a valid reason.
✘ The midwife wants to share an interesting case on social media: That is a serious breach.'),
('Midwifery · Professional Practice', 'The partograph''s alert line indicates', '["Normal progress only", "The baby has been born", "The mother needs food", "Labour progress slower than 1 cm per hour in the active phase, prompting closer assessment and possible referral"]'::jsonb, 3, '✔ Labour progress slower than 1 cm per hour in the active phase, prompting closer assessment and possible referral: If the action line (4 hours to the right) is reached, action such as augmentation or caesarean is considered; the newer WHO Labour Care Guide replaces fixed lines with time thresholds.

Why the other options are wrong:
✘ The baby has been born: Birth is recorded separately.
✘ The mother needs food: The alert line is about progress.
✘ Normal progress only: Crossing the alert line means slow progress.'),
('Midwifery · Professional Practice', 'Professional negligence by a midwife requires proof that', '["The patient was unhappy with care", "The baby was born at night", "The midwife was new", "A duty of care existed, the standard of care was breached, and harm resulted from that breach"]'::jsonb, 3, '✔ A duty of care existed, the standard of care was breached, and harm resulted from that breach: All three must be shown; good documentation and following protocols protect both patients and staff.

Why the other options are wrong:
✘ The patient was unhappy with care: Dissatisfaction alone is not negligence.
✘ The midwife was new: Inexperience is not itself negligence.
✘ The baby was born at night: Time of birth is not relevant.'),
('Midwifery · Professional Practice', 'Continuous professional development for midwives is important because it', '["Is only needed in the first year after graduation", "Is optional with no effect on practice", "Keeps knowledge and skills up to date with current evidence and is required for licence renewal", "Replaces the need for registration"]'::jsonb, 2, '✔ Keeps knowledge and skills up to date with current evidence and is required for licence renewal: NMCN requires CPD credits (MCPD) for renewal.

Why the other options are wrong:
✘ Is only needed in the first year after graduation: CPD continues throughout practice.
✘ Replaces the need for registration: Registration is still required.
✘ Is optional with no effect on practice: It directly improves care.'),
('Midwifery · Professional Practice', 'Before performing any procedure, the midwife should obtain consent by', '["Getting consent after the procedure", "Assuming consent because the woman is in hospital", "Explaining the procedure, its benefits, risks and alternatives in language the woman understands, then confirming she agrees", "Asking only the husband"]'::jsonb, 2, '✔ Explaining the procedure, its benefits, risks and alternatives in language the woman understands, then confirming she agrees: Verbal consent is enough for minor procedures; written consent is needed for operations.

Why the other options are wrong:
✘ Assuming consent because the woman is in hospital: Being in hospital is not consent.
✘ Asking only the husband: A competent adult woman consents for herself.
✘ Getting consent after the procedure: Consent must come first.'),
('GNS 315 · Emergency & Disaster Nursing', 'In mass-casualty triage using the START system, a patient who is walking is tagged', '["Yellow (delayed)", "Green (minor)", "Black (dead or expectant)", "Red (immediate)"]'::jsonb, 1, '✔ Green (minor): Walking wounded are moved to a holding area so responders can focus on those who cannot walk; they are reassessed later because their condition can change.

Why the other options are wrong:
✘ Red (immediate): Red is for those with life-threatening but treatable problems.
✘ Black (dead or expectant): Black is for those not breathing after airway opening.
✘ Yellow (delayed): Yellow is for non-walking patients who are stable.'),
('GNS 315 · Emergency & Disaster Nursing', 'In START triage, an adult who is not breathing even after the airway is repositioned is tagged', '["Yellow (delayed)", "Green (minor)", "Black (dead or expectant)", "Red (immediate)"]'::jsonb, 2, '✔ Black (dead or expectant): In a mass-casualty event, scarce resources go to those who can be saved; CPR is not started at triage.

Why the other options are wrong:
✘ Red (immediate): A patient who breathes only after airway opening is red; one who does not breathe at all is black.
✘ Green (minor): Not breathing is never minor.
✘ Yellow (delayed): Yellow patients are breathing and stable.'),
('GNS 315 · Emergency & Disaster Nursing', 'In START triage, an adult who is breathing faster than 30 per minute is tagged', '["Black (dead or expectant)", "Red (immediate)", "Green (minor)", "Yellow without further checks"]'::jsonb, 1, '✔ Red (immediate): START uses RPM: respirations over 30, radial pulse absent or capillary refill over 2 seconds, or inability to follow simple commands means red.

Why the other options are wrong:
✘ Green (minor): Fast breathing indicates a serious problem.
✘ Black (dead or expectant): The patient is breathing.
✘ Yellow without further checks: Respiratory rate over 30 directly means red.'),
('GNS 315 · Emergency & Disaster Nursing', 'The primary survey of a trauma patient follows the sequence', '["Disability first, then airway", "Airway with cervical spine control, Breathing, Circulation with haemorrhage control, Disability, Exposure", "Exposure, disability, circulation, breathing, airway", "History, then x-rays, then airway"]'::jsonb, 1, '✔ Airway with cervical spine control, Breathing, Circulation with haemorrhage control, Disability, Exposure: Problems are treated as found in this order because airway obstruction kills fastest; catastrophic external bleeding may be controlled first (<C>ABCDE).

Why the other options are wrong:
✘ Exposure, disability, circulation, breathing, airway: The order is reversed.
✘ History, then x-rays, then airway: Life threats are treated before investigations.
✘ Disability first, then airway: Airway comes first.'),
('GNS 315 · Emergency & Disaster Nursing', 'The jaw-thrust manoeuvre is preferred over head-tilt chin-lift in', '["A patient with suspected cervical spine injury", "Every conscious patient who is talking", "Infants with no injury only", "A patient with a nosebleed only"]'::jsonb, 0, '✔ A patient with suspected cervical spine injury: Jaw thrust opens the airway with minimal neck movement; head tilt can worsen a spinal cord injury.

Why the other options are wrong:
✘ Every conscious patient who is talking: A talking patient has an open airway.
✘ A patient with a nosebleed only: No need for airway manoeuvre.
✘ Infants with no injury only: Head tilt is used in uninjured patients.'),
('GNS 315 · Emergency & Disaster Nursing', 'The first priority for a patient with severe bleeding from a limb wound is', '["Direct firm pressure on the wound, and a tourniquet if pressure fails", "Giving oral fluids first", "Elevating the limb and waiting", "Washing the wound with water for 10 minutes"]'::jsonb, 0, '✔ Direct firm pressure on the wound, and a tourniquet if pressure fails: Pressure compresses vessels; a tourniquet is applied 5–7 cm above the wound and the time noted.

Why the other options are wrong:
✘ Elevating the limb and waiting: Elevation alone does not stop major bleeding.
✘ Giving oral fluids first: Bleeding control comes first.
✘ Washing the wound with water for 10 minutes: That delays bleeding control.'),
('GNS 315 · Emergency & Disaster Nursing', 'Signs of hypovolaemic shock include', '["High blood pressure and slow breathing", "Tachycardia, cold clammy skin, delayed capillary refill, low blood pressure, rapid breathing and reduced urine output", "Bradycardia with warm flushed skin", "Increased urine output"]'::jsonb, 1, '✔ Tachycardia, cold clammy skin, delayed capillary refill, low blood pressure, rapid breathing and reduced urine output: Blood pressure falls late, after about 30% blood loss; tachycardia and poor perfusion are earlier signs.

Why the other options are wrong:
✘ Bradycardia with warm flushed skin: That suggests neurogenic or septic shock in some cases.
✘ High blood pressure and slow breathing: Not typical of hypovolaemia.
✘ Increased urine output: The kidneys conserve water in shock.'),
('GNS 315 · Emergency & Disaster Nursing', 'Neurogenic shock after spinal cord injury typically presents with', '["Hypertension with headache", "Hypotension with bradycardia and warm, dry skin below the injury", "Hypotension with tachycardia and cold skin", "High fever and rigors"]'::jsonb, 1, '✔ Hypotension with bradycardia and warm, dry skin below the injury: Loss of sympathetic tone causes vasodilation and unopposed vagal slowing; treat with fluids, vasopressors and atropine.

Why the other options are wrong:
✘ Hypotension with tachycardia and cold skin: That pattern is hypovolaemic shock.
✘ High fever and rigors: That suggests sepsis.
✘ Hypertension with headache: That could be autonomic dysreflexia in chronic injury, not neurogenic shock.'),
('GNS 315 · Emergency & Disaster Nursing', 'The rule of nines estimates burns in an adult by assigning', '["9% to each leg and 18% to the head", "50% to the trunk and 10% to each limb", "1% to the head and 9% to the perineum", "9% to the head, 9% to each arm, 18% to each leg, 18% to the front trunk, 18% to the back and 1% to the perineum"]'::jsonb, 3, '✔ 9% to the head, 9% to each arm, 18% to each leg, 18% to the front trunk, 18% to the back and 1% to the perineum: This guides fluid resuscitation; in children the head is larger and legs smaller, so a Lund–Browder chart is better.

Why the other options are wrong:
✘ 9% to each leg and 18% to the head: The values are swapped.
✘ 50% to the trunk and 10% to each limb: Not the rule of nines.
✘ 1% to the head and 9% to the perineum: Not correct.'),
('GNS 315 · Emergency & Disaster Nursing', 'The Parkland formula for burns fluid resuscitation in the first 24 hours is', '["4 ml × body weight (kg) × % total body surface area burned, half given in the first 8 hours from the time of burn", "1 ml × weight × %TBSA, all in the first hour", "10 ml × weight only", "4 ml × weight × %TBSA, half in the first 24 hours from admission"]'::jsonb, 0, '✔ 4 ml × body weight (kg) × % total body surface area burned, half given in the first 8 hours from the time of burn: Use Hartmann''s (Ringer''s lactate), and adjust to urine output of 0.5 ml/kg/hour in adults.

Why the other options are wrong:
✘ 1 ml × weight × %TBSA, all in the first hour: Volume and timing are wrong.
✘ 4 ml × weight × %TBSA, half in the first 24 hours from admission: The first half is given in 8 hours from the burn, not admission.
✘ 10 ml × weight only: Not the formula.'),
('GNS 315 · Emergency & Disaster Nursing', 'First aid for a thermal burn is', '["Rub palm oil or toothpaste on the burn", "Cool the burn with cool running water for 20 minutes, remove jewellery and cover with cling film or a clean dressing", "Apply ice directly for an hour", "Burst all blisters immediately"]'::jsonb, 1, '✔ Cool the burn with cool running water for 20 minutes, remove jewellery and cover with cling film or a clean dressing: Cooling within 3 hours reduces burn depth; avoid ice, butter, toothpaste or other home remedies.

Why the other options are wrong:
✘ Apply ice directly for an hour: Ice causes further tissue damage and hypothermia.
✘ Rub palm oil or toothpaste on the burn: These trap heat and introduce infection.
✘ Burst all blisters immediately: Blisters protect the wound and should be left unless large or over joints.'),
('GNS 315 · Emergency & Disaster Nursing', 'Suspected inhalation injury in a burns patient is indicated by', '["A normal voice with no history of smoke", "A burn to the foot only", "Burns in an enclosed space, singed nasal hairs, soot in the mouth, hoarse voice or stridor", "Mild sunburn"]'::jsonb, 2, '✔ Burns in an enclosed space, singed nasal hairs, soot in the mouth, hoarse voice or stridor: Airway swelling progresses quickly, so early senior review and intubation may be needed.

Why the other options are wrong:
✘ A burn to the foot only: Foot burns do not indicate inhalation injury.
✘ A normal voice with no history of smoke: These make inhalation injury less likely.
✘ Mild sunburn: Sunburn does not affect the airway.'),
('GNS 315 · Emergency & Disaster Nursing', 'A patient with a GCS of 8 or less after head injury needs', '["Only a cup of tea and rest", "Oral fluids to keep hydrated", "Discharge home with paracetamol", "Airway protection, usually intubation, because they cannot protect their own airway"]'::jsonb, 3, '✔ Airway protection, usually intubation, because they cannot protect their own airway: "GCS 8, intubate"; also assess for raised intracranial pressure and refer for neurosurgical care.

Why the other options are wrong:
✘ Discharge home with paracetamol: GCS 8 is a severe head injury.
✘ Only a cup of tea and rest: Unsafe.
✘ Oral fluids to keep hydrated: They cannot protect the airway and could aspirate.'),
('GNS 315 · Emergency & Disaster Nursing', 'Cushing''s triad indicating raised intracranial pressure is', '["Low blood pressure, tachycardia and fever", "Headache, rash and joint pain", "Hypoglycaemia, sweating and tremor", "Rising blood pressure (wide pulse pressure), bradycardia and irregular breathing"]'::jsonb, 3, '✔ Rising blood pressure (wide pulse pressure), bradycardia and irregular breathing: It is a late sign of brain herniation and needs urgent intervention.

Why the other options are wrong:
✘ Low blood pressure, tachycardia and fever: That suggests shock or sepsis.
✘ Hypoglycaemia, sweating and tremor: That suggests low blood sugar.
✘ Headache, rash and joint pain: Not Cushing''s triad.'),
('GNS 315 · Emergency & Disaster Nursing', 'Tension pneumothorax is treated immediately by', '["Giving a sedative and lying the patient flat", "Applying an airtight bandage to the chest without a hole", "Needle decompression in the second intercostal space midclavicular line (or 4th/5th space anterior to midaxillary line), then chest drain", "Waiting for a chest x-ray before any treatment"]'::jsonb, 2, '✔ Needle decompression in the second intercostal space midclavicular line (or 4th/5th space anterior to midaxillary line), then chest drain: It is a clinical diagnosis; do not wait for an x-ray.

Why the other options are wrong:
✘ Waiting for a chest x-ray before any treatment: Delay can be fatal.
✘ Giving a sedative and lying the patient flat: This does not relieve pressure.
✘ Applying an airtight bandage to the chest without a hole: That can cause tension pneumothorax with open wounds.'),
('GNS 315 · Emergency & Disaster Nursing', 'An open (sucking) chest wound should be covered with', '["Nothing, leaving it open", "A tight bandage around the chest only", "A vented chest seal, or a three-sided dressing, to let air out but not in", "A fully airtight dressing on all four sides with no monitoring"]'::jsonb, 2, '✔ A vented chest seal, or a three-sided dressing, to let air out but not in: A fully sealed dressing can trap air and cause tension pneumothorax.

Why the other options are wrong:
✘ A fully airtight dressing on all four sides with no monitoring: This may cause tension pneumothorax.
✘ Nothing, leaving it open: Air enters the chest with each breath.
✘ A tight bandage around the chest only: That restricts breathing.'),
('GNS 315 · Emergency & Disaster Nursing', 'The first step in the disaster management cycle that reduces the impact of hazards before they happen is', '["Mitigation and preparedness", "Forgetting about past disasters", "Response only", "Recovery"]'::jsonb, 0, '✔ Mitigation and preparedness: The cycle is mitigation, preparedness, response and recovery; preparedness includes planning, training and stockpiling supplies.

Why the other options are wrong:
✘ Recovery: Recovery is after the event.
✘ Response only: Response is during the event.
✘ Forgetting about past disasters: Learning from past events improves preparedness.'),
('GNS 315 · Emergency & Disaster Nursing', 'In a hospital disaster plan, the incident command system ensures', '["Every staff member acts independently", "Patients are not triaged", "Clear leadership, defined roles, communication lines and coordination of resources", "Only doctors are involved"]'::jsonb, 2, '✔ Clear leadership, defined roles, communication lines and coordination of resources: Everyone knows who is in charge and what their task is, which reduces chaos.

Why the other options are wrong:
✘ Every staff member acts independently: That leads to confusion.
✘ Only doctors are involved: Nurses play major roles.
✘ Patients are not triaged: Triage is central.'),
('GNS 315 · Emergency & Disaster Nursing', 'In a drowning victim pulled from water who is not breathing, rescuers should', '["Hold the victim upside down to drain water", "Press on the abdomen to remove water first", "Open the airway and give 5 rescue breaths before starting chest compressions", "Give only chest compressions without breaths"]'::jsonb, 2, '✔ Open the airway and give 5 rescue breaths before starting chest compressions: Drowning causes hypoxic arrest, so early ventilation is the priority.

Why the other options are wrong:
✘ Press on the abdomen to remove water first: This delays ventilation and risks vomiting.
✘ Hold the victim upside down to drain water: Not recommended.
✘ Give only chest compressions without breaths: Breaths are key in drowning.'),
('GNS 315 · Emergency & Disaster Nursing', 'The ratio of chest compressions to breaths for adult CPR by a single rescuer is', '["50 to 5", "5 to 1", "30 compressions to 2 breaths, at 100–120 compressions per minute and depth of 5–6 cm", "15 to 1"]'::jsonb, 2, '✔ 30 compressions to 2 breaths, at 100–120 compressions per minute and depth of 5–6 cm: Allow full chest recoil and minimise interruptions.

Why the other options are wrong:
✘ 15 to 1: Not the adult ratio.
✘ 5 to 1: Outdated.
✘ 50 to 5: Not a recommended ratio.'),
('GNS 315 · Emergency & Disaster Nursing', 'A patient bitten by a snake should', '["Have a tight tourniquet applied for hours", "Run quickly to get help", "Have the wound cut and sucked to remove venom", "Be kept calm and still, have the limb immobilised and be taken urgently to a facility with antivenom"]'::jsonb, 3, '✔ Be kept calm and still, have the limb immobilised and be taken urgently to a facility with antivenom: Avoid cutting, sucking, tourniquets and herbal remedies; watch for bleeding, paralysis and swelling.

Why the other options are wrong:
✘ Have the wound cut and sucked to remove venom: These cause infection and bleeding and do not remove venom.
✘ Have a tight tourniquet applied for hours: This can cause limb loss.
✘ Run quickly to get help: Movement spreads the venom.'),
('GNS 315 · Emergency & Disaster Nursing', 'Heat stroke is distinguished from heat exhaustion by', '["Normal mental state with temperature 37 °C", "Core temperature over 40 °C with confusion or reduced consciousness", "Mild sweating and thirst", "Low body temperature"]'::jsonb, 1, '✔ Core temperature over 40 °C with confusion or reduced consciousness: Heat stroke is a medical emergency needing rapid cooling; heat exhaustion has normal mental state and responds to rest and fluids.

Why the other options are wrong:
✘ Mild sweating and thirst: That is heat stress or mild exhaustion.
✘ Low body temperature: That is hypothermia.
✘ Normal mental state with temperature 37 °C: That is normal.'),
('GNS 315 · Emergency & Disaster Nursing', 'In organophosphate poisoning, the antidote given in repeated doses until secretions dry is', '["Naloxone", "Flumazenil", "Atropine", "Vitamin K"]'::jsonb, 2, '✔ Atropine: Organophosphates block acetylcholinesterase, causing excess secretions, bradycardia and miosis; atropine blocks muscarinic effects, and pralidoxime may be added.

Why the other options are wrong:
✘ Naloxone: Naloxone reverses opioids.
✘ Flumazenil: Flumazenil reverses benzodiazepines.
✘ Vitamin K: Vitamin K reverses warfarin.'),
('GNS 124 · Microbiology & Infection Control', 'The single most effective measure to prevent healthcare-associated infection is', '["Giving every patient antibiotics", "Hand hygiene at the right moments", "Wearing gloves for every task without changing them", "Opening windows only"]'::jsonb, 1, '✔ Hand hygiene at the right moments: WHO''s five moments are before touching a patient, before a clean or aseptic procedure, after body fluid exposure risk, after touching a patient and after touching patient surroundings.

Why the other options are wrong:
✘ Wearing gloves for every task without changing them: Gloves are not a substitute for hand hygiene and can spread organisms.
✘ Giving every patient antibiotics: Unnecessary antibiotics drive resistance.
✘ Opening windows only: Ventilation helps but is not the most effective measure.'),
('GNS 124 · Microbiology & Infection Control', 'Alcohol-based hand rub should NOT be relied on alone when', '["Hands are visibly soiled or after caring for a patient with Clostridioides difficile diarrhoea", "Hands look clean", "Before touching a patient", "After taking a blood pressure"]'::jsonb, 0, '✔ Hands are visibly soiled or after caring for a patient with Clostridioides difficile diarrhoea: Alcohol does not remove dirt or kill C. difficile spores; wash with soap and water instead.

Why the other options are wrong:
✘ Before touching a patient: Hand rub is ideal here.
✘ After taking a blood pressure: Hand rub is suitable.
✘ Hands look clean: Rub works well on clean-looking hands.'),
('GNS 124 · Microbiology & Infection Control', 'Recommended duration of hand washing with soap and water is', '["Only rinse with water", "40–60 seconds, covering all surfaces of both hands", "10 minutes for routine care", "5 seconds"]'::jsonb, 1, '✔ 40–60 seconds, covering all surfaces of both hands: Alcohol rub takes 20–30 seconds; the friction of rubbing removes transient organisms.

Why the other options are wrong:
✘ 5 seconds: Too short to remove organisms.
✘ 10 minutes for routine care: Too long for routine care.
✘ Only rinse with water: Soap is needed to lift dirt and organisms.'),
('GNS 124 · Microbiology & Infection Control', 'The correct order of putting on personal protective equipment (donning) is', '["Gloves, gown, mask, goggles", "Goggles, gloves, gown, mask", "Mask only, then gloves", "Gown, mask or respirator, goggles or face shield, then gloves"]'::jsonb, 3, '✔ Gown, mask or respirator, goggles or face shield, then gloves: Gloves go on last so they cover the gown cuffs; removal (doffing) starts with gloves, which are most contaminated.

Why the other options are wrong:
✘ Gloves, gown, mask, goggles: Gloves first become contaminated before other items go on.
✘ Goggles, gloves, gown, mask: Not the recommended sequence.
✘ Mask only, then gloves: Gown and eye protection are left out where needed.'),
('GNS 124 · Microbiology & Infection Control', 'Sterilisation differs from disinfection because it', '["Kills only viruses", "Destroys all microorganisms including bacterial spores", "Only removes visible dirt", "Is done with soap and water"]'::jsonb, 1, '✔ Destroys all microorganisms including bacterial spores: Disinfection removes most pathogens but not necessarily spores; critical items entering sterile tissue must be sterilised.

Why the other options are wrong:
✘ Only removes visible dirt: That is cleaning.
✘ Kills only viruses: Sterilisation kills all organisms.
✘ Is done with soap and water: Soap and water clean but do not sterilise.'),
('GNS 124 · Microbiology & Infection Control', 'Autoclaving sterilises instruments using', '["Saturated steam under pressure, typically 121 °C for 15–20 minutes or 134 °C for 3–4 minutes", "Boiling water at 100 °C for 1 minute", "Freezing at -20 °C", "Room temperature air"]'::jsonb, 0, '✔ Saturated steam under pressure, typically 121 °C for 15–20 minutes or 134 °C for 3–4 minutes: Pressure raises the boiling point so steam can kill spores; indicator tape and biological indicators confirm the process.

Why the other options are wrong:
✘ Boiling water at 100 °C for 1 minute: Boiling does not reliably kill spores.
✘ Room temperature air: Air at room temperature does not sterilise.
✘ Freezing at -20 °C: Freezing preserves rather than kills organisms.'),
('GNS 124 · Microbiology & Infection Control', 'Items that enter sterile body tissue or the vascular system (critical items) require', '["Sterilisation", "Only washing with water", "No treatment if new-looking", "Low-level disinfection"]'::jsonb, 0, '✔ Sterilisation: The Spaulding classification: critical items need sterilisation, semi-critical items (touching mucous membranes) need high-level disinfection, and non-critical items (touching intact skin) need cleaning or low-level disinfection.

Why the other options are wrong:
✘ Only washing with water: Not enough for critical items.
✘ Low-level disinfection: That is for non-critical items.
✘ No treatment if new-looking: Every reusable critical item must be sterilised.'),
('GNS 124 · Microbiology & Infection Control', 'Used needles should be', '["Thrown into an ordinary waste bin", "Bent and broken by hand", "Dropped immediately into a puncture-resistant sharps container without recapping", "Recapped with two hands before disposal"]'::jsonb, 2, '✔ Dropped immediately into a puncture-resistant sharps container without recapping: Recapping causes needlestick injuries; containers should be closed and replaced when three-quarters full.

Why the other options are wrong:
✘ Recapped with two hands before disposal: Two-handed recapping causes needlestick injuries.
✘ Thrown into an ordinary waste bin: This endangers cleaners and waste handlers.
✘ Bent and broken by hand: This risks injury and splashes.'),
('GNS 124 · Microbiology & Infection Control', 'In the Nigerian colour-coded waste system, infectious non-sharp waste such as blood-soaked dressings goes into a', '["Red or yellow bag as specified by the facility''s infectious waste policy", "Black bag with general waste", "Sharps container for all waste", "Open bucket in the ward"]'::jsonb, 0, '✔ Red or yellow bag as specified by the facility''s infectious waste policy: Colour codes separate general (black), infectious and sharps waste for safe treatment; follow the local policy consistently.

Why the other options are wrong:
✘ Black bag with general waste: Black is for general, non-infectious waste.
✘ Sharps container for all waste: Sharps containers are for sharps.
✘ Open bucket in the ward: Infectious waste must be contained.'),
('GNS 124 · Microbiology & Infection Control', 'Gram-positive bacteria stain purple because they', '["Take up safranin only", "Have no cell wall", "Have a thick peptidoglycan cell wall that retains crystal violet", "Are always viruses"]'::jsonb, 2, '✔ Have a thick peptidoglycan cell wall that retains crystal violet: Gram-negative bacteria have a thin wall and outer membrane, lose the violet stain with alcohol and take up the red counterstain safranin.

Why the other options are wrong:
✘ Have no cell wall: Organisms without cell walls, such as Mycoplasma, do not Gram stain.
✘ Are always viruses: Viruses are not Gram stained.
✘ Take up safranin only: That gives Gram-negatives their pink-red colour.'),
('GNS 124 · Microbiology & Infection Control', 'An example of a Gram-negative bacterium is', '["Staphylococcus aureus", "Clostridium tetani", "Escherichia coli", "Streptococcus pyogenes"]'::jsonb, 2, '✔ Escherichia coli: E. coli is a Gram-negative rod and a common cause of urinary tract infection and neonatal sepsis.

Why the other options are wrong:
✘ Staphylococcus aureus: A Gram-positive coccus.
✘ Streptococcus pyogenes: A Gram-positive coccus.
✘ Clostridium tetani: A Gram-positive rod.'),
('GNS 124 · Microbiology & Infection Control', 'Tuberculosis is caused by Mycobacterium tuberculosis, which is identified by', '["A blood film for malaria", "Ziehl–Neelsen staining as acid-fast bacilli, or GeneXpert for rapid diagnosis and rifampicin resistance", "Gram staining as Gram-negative cocci", "Widal test"]'::jsonb, 1, '✔ Ziehl–Neelsen staining as acid-fast bacilli, or GeneXpert for rapid diagnosis and rifampicin resistance: The waxy cell wall resists decolourisation by acid-alcohol; GeneXpert is now the first-line test in Nigeria.

Why the other options are wrong:
✘ Gram staining as Gram-negative cocci: TB bacilli do not Gram stain well.
✘ A blood film for malaria: That detects plasmodium.
✘ Widal test: Widal is for typhoid, and unreliable.'),
('GNS 124 · Microbiology & Infection Control', 'Airborne precautions are needed for patients with', '["Hepatitis B only", "Malaria", "Urinary tract infection", "Pulmonary tuberculosis, measles and chickenpox"]'::jsonb, 3, '✔ Pulmonary tuberculosis, measles and chickenpox: These spread via tiny droplet nuclei that stay suspended; use a negative-pressure or well-ventilated single room and an N95 respirator.

Why the other options are wrong:
✘ Urinary tract infection: UTI is not spread through the air.
✘ Malaria: Malaria is spread by mosquitoes.
✘ Hepatitis B only: Hepatitis B is blood-borne.'),
('GNS 124 · Microbiology & Infection Control', 'Droplet precautions are used for', '["Tetanus", "Influenza, meningococcal meningitis, pertussis and diphtheria", "HIV", "Sickle cell disease"]'::jsonb, 1, '✔ Influenza, meningococcal meningitis, pertussis and diphtheria: Large droplets travel about 1–2 metres; a surgical mask within that distance and a single room or cohorting are recommended.

Why the other options are wrong:
✘ Tetanus: Tetanus is not spread person to person.
✘ HIV: HIV is blood-borne.
✘ Sickle cell disease: It is genetic, not infectious.'),
('GNS 124 · Microbiology & Infection Control', 'Contact precautions are recommended for', '["Diabetes", "Tuberculosis only", "MRSA, Clostridioides difficile, scabies and infectious diarrhoea", "Hypertension"]'::jsonb, 2, '✔ MRSA, Clostridioides difficile, scabies and infectious diarrhoea: Gloves and gown are worn for contact with the patient or environment, and equipment is dedicated to the patient.

Why the other options are wrong:
✘ Tuberculosis only: TB needs airborne precautions.
✘ Diabetes: Not infectious.
✘ Hypertension: Not infectious.'),
('GNS 124 · Microbiology & Infection Control', 'Lassa fever, endemic in Nigeria, is spread mainly by', '["Contact with food or household items contaminated with urine or droppings of infected Mastomys rats, and person to person through body fluids", "Coughing only through the air over long distances", "Drinking milk from cows", "Mosquito bites"]'::jsonb, 0, '✔ Contact with food or household items contaminated with urine or droppings of infected Mastomys rats, and person to person through body fluids: Strict barrier nursing and early ribavirin improve outcomes; healthcare workers are at risk without PPE.

Why the other options are wrong:
✘ Mosquito bites: Lassa is not mosquito-borne.
✘ Drinking milk from cows: Not a route.
✘ Coughing only through the air over long distances: Not mainly airborne.'),
('GNS 124 · Microbiology & Infection Control', 'Cholera causes profuse "rice-water" stools because', '["Its toxin activates intestinal cells to secrete large amounts of water and salts", "It causes constipation", "It destroys the intestinal wall causing bleeding", "It blocks bile production"]'::jsonb, 0, '✔ Its toxin activates intestinal cells to secrete large amounts of water and salts: Rapid rehydration with ORS or IV Ringer''s lactate saves lives; antibiotics such as doxycycline shorten illness.

Why the other options are wrong:
✘ It destroys the intestinal wall causing bleeding: Cholera stools are watery, not bloody.
✘ It blocks bile production: Not the mechanism.
✘ It causes constipation: It causes severe diarrhoea.'),
('GNS 124 · Microbiology & Infection Control', 'Tetanus is caused by Clostridium tetani, whose toxin causes', '["Flaccid paralysis only", "Rash on palms and soles", "Watery diarrhoea", "Muscle rigidity and spasms, starting with lockjaw (trismus)"]'::jsonb, 3, '✔ Muscle rigidity and spasms, starting with lockjaw (trismus): Spores in soil enter wounds; prevention includes wound cleaning, immunisation and tetanus immunoglobulin after a dirty wound.

Why the other options are wrong:
✘ Flaccid paralysis only: Botulism causes flaccid paralysis.
✘ Watery diarrhoea: Not a feature.
✘ Rash on palms and soles: Not a feature.'),
('GNS 124 · Microbiology & Infection Control', 'Antibiotic resistance is encouraged by', '["Incomplete courses, unnecessary prescriptions and buying antibiotics without prescription", "Hand hygiene", "Vaccination", "Completing the prescribed course"]'::jsonb, 0, '✔ Incomplete courses, unnecessary prescriptions and buying antibiotics without prescription: Antimicrobial stewardship means using the right drug, dose and duration only when needed.

Why the other options are wrong:
✘ Hand hygiene: Hand hygiene reduces spread of resistant organisms.
✘ Vaccination: Vaccines reduce infections and antibiotic use.
✘ Completing the prescribed course: Completing the course reduces resistance.'),
('GNS 124 · Microbiology & Infection Control', 'The chain of infection includes', '["Fever, cough and rash", "Infectious agent, reservoir, portal of exit, mode of transmission, portal of entry and susceptible host", "Diagnosis, treatment and cure", "Only the infectious agent and the host"]'::jsonb, 1, '✔ Infectious agent, reservoir, portal of exit, mode of transmission, portal of entry and susceptible host: Breaking any link (e.g. hand hygiene, vaccination, sterile technique) stops spread.

Why the other options are wrong:
✘ Only the infectious agent and the host: Other links are needed.
✘ Diagnosis, treatment and cure: These are clinical steps, not the chain.
✘ Fever, cough and rash: These are symptoms.'),
('GNS 124 · Microbiology & Infection Control', 'Standard precautions should be applied to', '["Only patients with fever", "All patients, whatever their known diagnosis", "Only patients known to have HIV", "Only patients in the surgical ward"]'::jsonb, 1, '✔ All patients, whatever their known diagnosis: Every patient''s blood and body fluids are treated as potentially infectious, because many infections are undiagnosed.

Why the other options are wrong:
✘ Only patients known to have HIV: Many infections are not known.
✘ Only patients in the surgical ward: They apply everywhere.
✘ Only patients with fever: Infection can be present without fever.'),
('GNS 124 · Microbiology & Infection Control', 'A urinary catheter-associated infection is best prevented by', '["Inserting only when needed with aseptic technique, keeping a closed drainage system and removing the catheter as soon as possible", "Changing the catheter every day", "Keeping the bag above the bladder level", "Disconnecting the bag often to empty it"]'::jsonb, 0, '✔ Inserting only when needed with aseptic technique, keeping a closed drainage system and removing the catheter as soon as possible: Risk increases with each day the catheter stays in.

Why the other options are wrong:
✘ Changing the catheter every day: Frequent changes increase trauma and infection risk.
✘ Disconnecting the bag often to empty it: Breaking the closed system lets bacteria in.
✘ Keeping the bag above the bladder level: That allows backflow of urine.'),
('GNS 124 · Microbiology & Infection Control', 'Malaria parasites are best confirmed by', '["Urine culture", "Widal test", "Chest x-ray", "Microscopy of thick and thin blood films or a malaria rapid diagnostic test"]'::jsonb, 3, '✔ Microscopy of thick and thin blood films or a malaria rapid diagnostic test: Test before treating ("test, treat, track") to avoid unnecessary antimalarials.

Why the other options are wrong:
✘ Widal test: Widal is for typhoid.
✘ Urine culture: Not used for malaria.
✘ Chest x-ray: Not used for malaria.');

insert into public.questions (id, topic, source, q, opts, ans_idx, exp, category, category_icon, is_active, is_legacy, programme)
select (select coalesce(max(id), 0) from public.questions) + row_number() over (order by d.n),
       d.category, 'General Nursing Practice Bank 13 (Dec 2026)', d.q, d.opts, d.ans_idx, d.exp, d.category, '', true, false, 'gen'
  from pn_new d
 where not exists (
   select 1 from public.questions y
    where y.programme = 'gen' and y.q = d.q
 );

insert into public.questions (id, topic, source, q, opts, ans_idx, exp, category, category_icon, is_active, is_legacy, programme)
select (select coalesce(max(id), 0) from public.questions) + row_number() over (order by d.n),
       d.category, 'General Nursing Practice Bank 13 (Dec 2026)', d.q, d.opts, d.ans_idx, d.exp, d.category, '', true, false, 'mid'
  from pn_new d
 where d.category like 'Midwifery · %' and not exists (
   select 1 from public.questions y
    where y.programme = 'mid' and y.q = d.q
 );

select programme, count(*) as council_qa_questions
  from public.questions
 where programme in ('gen','mid') and source = 'General Nursing Practice Bank 13 (Dec 2026)'
 group by programme order by programme;

commit;
