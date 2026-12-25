-- General Nursing Practice Bank 14: thin-course top-up (midwifery child health, professional practice, emergencies, antenatal, labour, A&P, complications, drugs; nutrition; child health; A&P; emergency; microbiology)
-- (136 questions). Each explanation says why the right answer is right and why each wrong option is wrong.
-- Run in the Supabase SQL editor. Safe to run more than once: a question already in that app's bank
-- (same wording) is skipped. All questions go to the General Nursing & Midwifery app (gen);
-- the 'Midwifery · ...' questions are also added to the Midwifery app (mid).
--   GNS 110–220 · Anatomy & Physiology: 8
--   GNS 112/227 · Nutrition & Dietetics: 11
--   GNS 124 · Microbiology & Infection Control: 9
--   GNS 312/321 · Child Health: 8
--   GNS 315 · Emergency & Disaster Nursing: 9
--   Midwifery · Antenatal Care: 12
--   Midwifery · Child Health & Adolescent: 22
--   Midwifery · Complications of Pregnancy: 4
--   Midwifery · Drugs in Midwifery: 4
--   Midwifery · Labour & Delivery: 9
--   Midwifery · Obstetric Emergencies: 20
--   Midwifery · Professional Practice: 14
--   Midwifery · Reproductive Anatomy & Physiology: 6
set lock_timeout = '10s';
begin;
create temporary table pn_new (n serial, category text, q text, opts jsonb, ans_idx int, exp text) on commit drop;
insert into pn_new (category, q, opts, ans_idx, exp) values
('Midwifery · Child Health & Adolescent', 'The ideal time to start complementary feeding is', '["At 6 months, while continuing breastfeeding up to 2 years or beyond", "At 6 weeks", "Only when teeth appear", "At 12 months"]'::jsonb, 0, '✔ At 6 months, while continuing breastfeeding up to 2 years or beyond: Breast milk alone meets needs for the first 6 months; after that, energy, iron and zinc needs exceed what milk provides, so soft, nutrient-dense foods are added.

Why the other options are wrong:
✘ At 6 weeks: The gut and kidneys are immature, and early foods replace breast milk and increase diarrhoea.
✘ At 12 months: Waiting this long causes growth faltering and iron deficiency.
✘ Only when teeth appear: Teething is not the signal; age and developmental readiness are.'),
('Midwifery · Child Health & Adolescent', 'A 9-month-old breastfed baby should be offered complementary meals about', '["3–4 times a day plus 1–2 snacks, with thick, mashed foods and animal-source food daily", "Once a week", "Only watery pap (ogi)", "Only fruit juice"]'::jsonb, 0, '✔ 3–4 times a day plus 1–2 snacks, with thick, mashed foods and animal-source food daily: Frequency and thickness increase with age: 2–3 meals at 6–8 months, 3–4 at 9–23 months, with variety from several food groups.

Why the other options are wrong:
✘ Once a week: Far too infrequent for a growing infant.
✘ Only watery pap (ogi): Thin pap is low in energy and protein; it should be thickened and enriched.
✘ Only fruit juice: Juice lacks protein and fat and displaces nutritious food.'),
('Midwifery · Child Health & Adolescent', 'Enriching ogi (pap) for an infant can be done by adding', '["Extra water to make it thinner", "Groundnut paste, crayfish, milk, egg or soybean flour", "Salt in large amounts", "Sugar only"]'::jsonb, 1, '✔ Groundnut paste, crayfish, milk, egg or soybean flour: These add protein, fat, iron and zinc to a cereal that is otherwise low in nutrients; dietary diversity reduces stunting.

Why the other options are wrong:
✘ Extra water to make it thinner: Thinning reduces energy density.
✘ Sugar only: Sugar adds energy but no protein or micronutrients.
✘ Salt in large amounts: Infant kidneys cannot handle much salt.'),
('Midwifery · Child Health & Adolescent', 'Stunting in a child reflects', '["Normal genetic shortness in all cases", "Chronic undernutrition and repeated infection, shown by low height-for-age (below -2 Z-scores)", "Obesity", "Recent acute weight loss only"]'::jsonb, 1, '✔ Chronic undernutrition and repeated infection, shown by low height-for-age (below -2 Z-scores): Stunting starts in the first 1,000 days and affects brain development and adult productivity; it is largely irreversible after age 2.

Why the other options are wrong:
✘ Recent acute weight loss only: That is wasting.
✘ Obesity: Stunting is low height, not excess weight.
✘ Normal genetic shortness in all cases: Population-level stunting reflects poor nutrition, not genetics.'),
('Midwifery · Child Health & Adolescent', 'The "first 1,000 days" refers to', '["The days before conception only", "The first 3 months after birth", "The period from conception to a child''s second birthday, when nutrition has the greatest effect on growth and brain development", "The first 1,000 days of school"]'::jsonb, 2, '✔ The period from conception to a child''s second birthday, when nutrition has the greatest effect on growth and brain development: Interventions include maternal nutrition, exclusive breastfeeding, good complementary feeding and micronutrients.

Why the other options are wrong:
✘ The first 1,000 days of school: Not the concept.
✘ The first 3 months after birth: 1,000 days is about 2 years and 9 months including pregnancy.
✘ The days before conception only: It starts at conception.'),
('Midwifery · Child Health & Adolescent', 'Signs of kwashiorkor include', '["Obesity and high energy", "Bilateral pitting oedema, flaky-paint skin, thin pale hair, misery and an enlarged fatty liver", "Bowed legs only", "Severe wasting with no oedema and an alert \"old man\" face"]'::jsonb, 1, '✔ Bilateral pitting oedema, flaky-paint skin, thin pale hair, misery and an enlarged fatty liver: It is classified as severe acute malnutrition whatever the weight, and needs therapeutic care.

Why the other options are wrong:
✘ Severe wasting with no oedema and an alert "old man" face: That describes marasmus.
✘ Obesity and high energy: Not features of kwashiorkor.
✘ Bowed legs only: That suggests rickets.'),
('Midwifery · Child Health & Adolescent', 'Marasmus is characterised by', '["Generalised oedema", "Severe wasting of muscle and fat, an \"old man\" face, prominent ribs and no oedema", "A fat, chubby appearance", "Normal weight for height"]'::jsonb, 1, '✔ Severe wasting of muscle and fat, an "old man" face, prominent ribs and no oedema: It results from prolonged energy deficiency; the child is often hungry and alert, unlike kwashiorkor.

Why the other options are wrong:
✘ Generalised oedema: Oedema suggests kwashiorkor.
✘ A fat, chubby appearance: The child is very thin.
✘ Normal weight for height: Weight-for-height is very low.'),
('Midwifery · Child Health & Adolescent', 'A child with sickle cell anaemia should receive routine', '["Folic acid, malaria prophylaxis, pneumococcal vaccination and penicillin prophylaxis where recommended, plus good hydration", "Iron tablets daily for all", "Fluid restriction", "No vaccines"]'::jsonb, 0, '✔ Folic acid, malaria prophylaxis, pneumococcal vaccination and penicillin prophylaxis where recommended, plus good hydration: These reduce crises, infection and anaemia; parents should be taught early signs of crisis and splenic sequestration.

Why the other options are wrong:
✘ Iron tablets daily for all: Iron is given only if iron-deficient, as transfusions can cause overload.
✘ No vaccines: Vaccination is especially important because of hyposplenism.
✘ Fluid restriction: Dehydration triggers sickling.'),
('Midwifery · Child Health & Adolescent', 'Febrile convulsions in children typically occur', '["Between 6 months and 5 years with a rising fever, and are usually brief and generalised", "Without any fever", "Only in adults", "Lasting more than 1 hour every time"]'::jsonb, 0, '✔ Between 6 months and 5 years with a rising fever, and are usually brief and generalised: Most are harmless; manage the fit, treat the cause of fever and reassure parents, but exclude meningitis.

Why the other options are wrong:
✘ Only in adults: They occur in young children.
✘ Without any fever: By definition, fever is present.
✘ Lasting more than 1 hour every time: Simple febrile seizures last less than 15 minutes.'),
('Midwifery · Child Health & Adolescent', 'During a convulsion, the nurse should', '["Pour cold water on the child", "Put a spoon in the child''s mouth", "Place the child on the side, protect from injury, note the time and give rectal or buccal diazepam/midazolam if it lasts over 5 minutes", "Restrain the child firmly"]'::jsonb, 2, '✔ Place the child on the side, protect from injury, note the time and give rectal or buccal diazepam/midazolam if it lasts over 5 minutes: Never put anything in the mouth; check blood glucose and look for the cause.

Why the other options are wrong:
✘ Put a spoon in the child''s mouth: This causes dental and oral injury.
✘ Restrain the child firmly: Restraint can cause fractures.
✘ Pour cold water on the child: This is dangerous and not effective.'),
('Midwifery · Child Health & Adolescent', 'Signs of meningitis in an infant include', '["Increased appetite and playfulness", "Fever, irritability, poor feeding, bulging fontanelle, convulsions and a high-pitched cry", "Normal temperature and alertness", "A sunken fontanelle and constipation only"]'::jsonb, 1, '✔ Fever, irritability, poor feeding, bulging fontanelle, convulsions and a high-pitched cry: Neck stiffness may be absent in infants, so a bulging fontanelle and lethargy are important clues; give antibiotics urgently.

Why the other options are wrong:
✘ A sunken fontanelle and constipation only: A sunken fontanelle suggests dehydration.
✘ Increased appetite and playfulness: Not signs of meningitis.
✘ Normal temperature and alertness: These make meningitis less likely.'),
('Midwifery · Child Health & Adolescent', 'Physiological jaundice in a term newborn usually', '["Lasts more than 3 months", "Appears at birth", "Needs exchange transfusion in every case", "Appears after 24 hours, peaks on day 3–5 and fades by 2 weeks"]'::jsonb, 3, '✔ Appears after 24 hours, peaks on day 3–5 and fades by 2 weeks: It reflects immature liver conjugation and shorter red cell lifespan; frequent breastfeeding helps clear bilirubin.

Why the other options are wrong:
✘ Appears at birth: Jaundice at birth is pathological.
✘ Lasts more than 3 months: Prolonged jaundice needs investigation for liver disease.
✘ Needs exchange transfusion in every case: Most cases need no treatment.'),
('Midwifery · Child Health & Adolescent', 'An infant with a persistent cough ending in a whoop, vomiting after coughing and cyanotic spells most likely has', '["Measles", "Teething", "Pertussis (whooping cough)", "Asthma only"]'::jsonb, 2, '✔ Pertussis (whooping cough): Caused by Bordetella pertussis; infants may have apnoea rather than whoop. Treat with a macrolide and protect through DPT vaccination.

Why the other options are wrong:
✘ Measles: Measles causes a rash, cough, conjunctivitis and coryza.
✘ Asthma only: Asthma causes wheeze, not a whoop with vomiting.
✘ Teething: Teething does not cause coughing fits.'),
('Midwifery · Child Health & Adolescent', 'Koplik spots, seen on the buccal mucosa before the rash, are characteristic of', '["Mumps", "Rubella", "Measles", "Chickenpox"]'::jsonb, 2, '✔ Measles: The prodrome of fever, cough, coryza and conjunctivitis precedes a maculopapular rash starting behind the ears; give vitamin A to reduce complications.

Why the other options are wrong:
✘ Chickenpox: Chickenpox has crops of vesicles.
✘ Rubella: Rubella has a mild rash and lymph nodes behind the ears.
✘ Mumps: Mumps causes parotid swelling.'),
('Midwifery · Child Health & Adolescent', 'Complications of measles in malnourished children include', '["Pneumonia, diarrhoea, corneal ulceration and blindness, and encephalitis", "No complications ever", "Improved vision", "Increased weight gain"]'::jsonb, 0, '✔ Pneumonia, diarrhoea, corneal ulceration and blindness, and encephalitis: Vitamin A on two consecutive days reduces death and blindness; measles is a major killer in undernourished children.

Why the other options are wrong:
✘ Increased weight gain: Measles causes weight loss.
✘ Improved vision: It can cause blindness.
✘ No complications ever: Complications are common.'),
('Midwifery · Child Health & Adolescent', 'A child with suspected foreign body inhalation who is coughing effectively should be', '["Given water to drink", "Encouraged to keep coughing and watched closely", "Made to lie flat and sleep", "Given back blows at once even while coughing well"]'::jsonb, 1, '✔ Encouraged to keep coughing and watched closely: An effective cough is the best way to expel the object; back blows and chest/abdominal thrusts are for ineffective cough.

Why the other options are wrong:
✘ Given back blows at once even while coughing well: Intervention can push the object further when the cough is effective.
✘ Given water to drink: Drinking may cause aspiration.
✘ Made to lie flat and sleep: The child needs close observation.'),
('Midwifery · Child Health & Adolescent', 'For a conscious choking infant under 1 year with an ineffective cough, give', '["Up to 5 back blows followed by up to 5 chest thrusts, repeating the cycle", "Abdominal thrusts (Heimlich)", "Holding the infant upside down by the legs and shaking", "Blind finger sweeps of the mouth"]'::jsonb, 0, '✔ Up to 5 back blows followed by up to 5 chest thrusts, repeating the cycle: Abdominal thrusts are not used in infants because of the risk of liver injury.

Why the other options are wrong:
✘ Abdominal thrusts (Heimlich): Not recommended in infants.
✘ Blind finger sweeps of the mouth: These can push the object further in.
✘ Holding the infant upside down by the legs and shaking: Unsafe.'),
('Midwifery · Child Health & Adolescent', 'Oral thrush in a breastfed baby is treated with', '["Scraping the plaques off forcefully", "Nystatin oral suspension (or miconazole gel) for the baby and treatment of the mother''s nipples if affected", "Stopping breastfeeding", "Oral antibiotics"]'::jsonb, 1, '✔ Nystatin oral suspension (or miconazole gel) for the baby and treatment of the mother''s nipples if affected: Candida passes between mouth and nipple, so both are treated to prevent reinfection.

Why the other options are wrong:
✘ Oral antibiotics: Antibiotics can worsen candida.
✘ Stopping breastfeeding: Breastfeeding should continue.
✘ Scraping the plaques off forcefully: This causes bleeding and pain.'),
('Midwifery · Child Health & Adolescent', 'Normal birth weight is expected to double by about', '["5 years", "5–6 months and triple by 1 year", "2 weeks", "Never; weight stays the same in infancy"]'::jsonb, 1, '✔ 5–6 months and triple by 1 year: Weight is monitored monthly on the growth chart; a flat or falling curve signals growth faltering.

Why the other options are wrong:
✘ 2 weeks: Babies first regain birth weight by about 10–14 days.
✘ 5 years: Weight doubles much sooner.
✘ Never; weight stays the same in infancy: Infants grow quickly.'),
('Midwifery · Child Health & Adolescent', 'A child who cannot sit without support at 9 months', '["Should be assessed for developmental delay", "Should be given more sleep only", "Is too young to assess", "Is developing normally"]'::jsonb, 0, '✔ Should be assessed for developmental delay: Most children sit unsupported by 6–8 months; delayed milestones may indicate cerebral palsy, malnutrition or other disorders.

Why the other options are wrong:
✘ Is developing normally: Not sitting at 9 months is a red flag.
✘ Should be given more sleep only: Sleep does not explain delay.
✘ Is too young to assess: Development can be assessed at any age.'),
('Midwifery · Child Health & Adolescent', 'Child abuse should be suspected when', '["The child is shy with strangers", "Injuries do not match the story, there are injuries of different ages, delay in seeking care, or unusual patterns such as cigarette burns or bite marks", "A child has a cold", "A child has one bruise on the shin from playing"]'::jsonb, 1, '✔ Injuries do not match the story, there are injuries of different ages, delay in seeking care, or unusual patterns such as cigarette burns or bite marks: Nurses have a duty to document and report concerns according to child protection policy.

Why the other options are wrong:
✘ A child has one bruise on the shin from playing: This is common in active children.
✘ A child has a cold: Not a sign of abuse.
✘ The child is shy with strangers: That is normal behaviour.'),
('Midwifery · Child Health & Adolescent', 'The recommended way to give oral medicine to an infant is', '["Using a syringe or dropper, placing small amounts inside the cheek while the infant is upright", "Mixing it with a full bottle of milk", "Using a household tablespoon", "Pouring it into the back of the throat while the infant lies flat"]'::jsonb, 0, '✔ Using a syringe or dropper, placing small amounts inside the cheek while the infant is upright: This reduces choking and spitting; never mix medicines into a full bottle of feed because the dose may not be completed.

Why the other options are wrong:
✘ Pouring it into the back of the throat while the infant lies flat: This causes choking and aspiration.
✘ Mixing it with a full bottle of milk: The infant may not finish it.
✘ Using a household tablespoon: Household spoons are inaccurate.'),
('Midwifery · Professional Practice', 'The midwife''s scope of practice in Nigeria is defined mainly by', '["The hospital cleaner''s instructions", "Whatever the patient asks for", "The Nursing and Midwifery Council of Nigeria''s standards, national guidelines and the midwife''s own training and competence", "Personal preference only"]'::jsonb, 2, '✔ The Nursing and Midwifery Council of Nigeria''s standards, national guidelines and the midwife''s own training and competence: Working outside scope, such as performing procedures not trained for, exposes the woman to harm and the midwife to disciplinary action.

Why the other options are wrong:
✘ Whatever the patient asks for: Patients'' wishes matter, but practice must stay within professional limits.
✘ The hospital cleaner''s instructions: Non-clinical staff do not define clinical scope.
✘ Personal preference only: Scope is set by regulation and competence.'),
('Midwifery · Professional Practice', 'Task shifting in maternal health means', '["Trained lower-cadre health workers safely taking on specific tasks such as giving misoprostol or magnesium sulphate loading doses under approved protocols", "Untrained people performing caesarean sections", "Moving patients between wards", "Doctors stopping all work"]'::jsonb, 0, '✔ Trained lower-cadre health workers safely taking on specific tasks such as giving misoprostol or magnesium sulphate loading doses under approved protocols: It increases access in areas with few doctors, but requires training, supervision and clear guidelines.

Why the other options are wrong:
✘ Doctors stopping all work: Not the meaning.
✘ Untrained people performing caesarean sections: Task shifting requires training and protocols.
✘ Moving patients between wards: Not the meaning.'),
('Midwifery · Professional Practice', 'Clinical supervision of midwives aims to', '["Reduce the number of midwives", "Support reflective practice, maintain standards and protect women and babies", "Punish midwives for every mistake", "Replace training"]'::jsonb, 1, '✔ Support reflective practice, maintain standards and protect women and babies: It is a supportive, learning process, not punishment.

Why the other options are wrong:
✘ Punish midwives for every mistake: Supervision is supportive.
✘ Replace training: It complements training.
✘ Reduce the number of midwives: Not its purpose.'),
('Midwifery · Professional Practice', 'When a midwife makes a drug error, the correct action is to', '["Blame a colleague", "Hide the error to avoid trouble", "Check the woman''s condition, inform the person in charge and the doctor, document honestly and complete an incident report", "Give another drug without telling anyone"]'::jsonb, 2, '✔ Check the woman''s condition, inform the person in charge and the doctor, document honestly and complete an incident report: Open reporting allows harm to be reduced and systems improved; concealment is unprofessional.

Why the other options are wrong:
✘ Hide the error to avoid trouble: Concealment endangers the patient and breaks professional rules.
✘ Give another drug without telling anyone: This can cause further harm.
✘ Blame a colleague: Honesty is required.'),
('Midwifery · Professional Practice', 'A maternal death review (MPDSR) aims to', '["Punish the midwife on duty", "Count deaths only without action", "Hide deaths from the community", "Identify avoidable causes of maternal and perinatal deaths and fix system problems, in a no-blame setting"]'::jsonb, 3, '✔ Identify avoidable causes of maternal and perinatal deaths and fix system problems, in a no-blame setting: Maternal and Perinatal Death Surveillance and Response links each death to actions that prevent future deaths.

Why the other options are wrong:
✘ Punish the midwife on duty: The approach is no-blame.
✘ Hide deaths from the community: The aim is learning and accountability.
✘ Count deaths only without action: Response (action) is a key part.'),
('Midwifery · Professional Practice', 'The three delays model in maternal mortality refers to delays in', '["Payment, discharge and follow-up only", "Booking, scanning and delivery only", "Deciding to seek care, reaching a health facility, and receiving adequate care at the facility", "Eating, sleeping and walking"]'::jsonb, 2, '✔ Deciding to seek care, reaching a health facility, and receiving adequate care at the facility: Each delay suggests different solutions: community education, transport, and facility readiness (staff, drugs, blood).

Why the other options are wrong:
✘ Eating, sleeping and walking: Not the model.
✘ Booking, scanning and delivery only: Not the model.
✘ Payment, discharge and follow-up only: Not the three delays.'),
('Midwifery · Professional Practice', 'Birth preparedness and complication readiness includes', '["Waiting until labour starts to make any plans", "Buying only baby clothes", "Identifying a skilled birth attendant and facility, saving money, arranging transport, identifying a blood donor and knowing danger signs", "Relying only on traditional remedies"]'::jsonb, 2, '✔ Identifying a skilled birth attendant and facility, saving money, arranging transport, identifying a blood donor and knowing danger signs: Planning reduces the first two delays when complications arise.

Why the other options are wrong:
✘ Waiting until labour starts to make any plans: Planning in advance saves time in emergencies.
✘ Buying only baby clothes: Clothes alone do not prepare for complications.
✘ Relying only on traditional remedies: These can delay effective care.'),
('Midwifery · Professional Practice', 'The minimum number of antenatal contacts recommended by WHO (2016) is', '["Four as the current WHO model", "One", "Eight, with the first contact in the first 12 weeks", "Twenty"]'::jsonb, 2, '✔ Eight, with the first contact in the first 12 weeks: More contacts improve detection of complications and the woman''s experience of care; Nigeria has adopted this model.

Why the other options are wrong:
✘ One: Too few to detect complications.
✘ Four as the current WHO model: Four was the older focused antenatal care model.
✘ Twenty: Not the recommended minimum.'),
('Midwifery · Professional Practice', 'A midwife who advertises herself falsely as a doctor commits', '["No offence if patients are happy", "A minor matter only", "Professional misconduct and impersonation, punishable by the regulatory body and law", "An acceptable practice in rural areas"]'::jsonb, 2, '✔ Professional misconduct and impersonation, punishable by the regulatory body and law: Honesty about one''s qualifications is a basic professional duty.

Why the other options are wrong:
✘ No offence if patients are happy: It is still misconduct.
✘ A minor matter only: It is serious misconduct.
✘ An acceptable practice in rural areas: Never acceptable.'),
('Midwifery · Professional Practice', 'Midwives promote evidence-based practice by', '["Ignoring guidelines", "Doing things the way they have always been done", "Using current research, clinical guidelines, professional expertise and the woman''s preferences together", "Following only advice from relatives"]'::jsonb, 2, '✔ Using current research, clinical guidelines, professional expertise and the woman''s preferences together: Outdated routines such as routine episiotomy or routine enema are not supported by evidence.

Why the other options are wrong:
✘ Doing things the way they have always been done: Tradition is not evidence.
✘ Following only advice from relatives: Relatives'' advice is not evidence.
✘ Ignoring guidelines: Guidelines summarise best evidence.'),
('Midwifery · Professional Practice', 'Routine episiotomy for every woman in labour is', '["Required by law", "Recommended for all primigravidae", "Not recommended; episiotomy should be done only for specific indications such as fetal distress or an imminent severe tear", "Always prevents third-degree tears"]'::jsonb, 2, '✔ Not recommended; episiotomy should be done only for specific indications such as fetal distress or an imminent severe tear: Routine episiotomy causes more pain, bleeding and infection without benefit.

Why the other options are wrong:
✘ Recommended for all primigravidae: Not supported by evidence.
✘ Required by law: There is no such law.
✘ Always prevents third-degree tears: It does not prevent severe tears.'),
('Midwifery · Professional Practice', 'Companionship of choice during labour is recommended because it', '["Improves the woman''s experience, increases spontaneous births and reduces need for analgesia and caesarean section", "Should be limited to doctors only", "Increases the risk of infection greatly", "Is distracting to staff and has no benefit"]'::jsonb, 0, '✔ Improves the woman''s experience, increases spontaneous births and reduces need for analgesia and caesarean section: WHO recommends a companion of the woman''s choice throughout labour.

Why the other options are wrong:
✘ Increases the risk of infection greatly: There is no such evidence.
✘ Is distracting to staff and has no benefit: Evidence shows clear benefit.
✘ Should be limited to doctors only: The companion is a person of the woman''s choice.'),
('Midwifery · Professional Practice', 'The midwife''s duty towards traditional birth attendants (TBAs) in the community is to', '["Insult them publicly", "Collaborate with them, encourage referral of women to skilled care and teach danger signs", "Teach them to perform caesarean sections", "Ignore them completely"]'::jsonb, 1, '✔ Collaborate with them, encourage referral of women to skilled care and teach danger signs: TBAs are trusted in many communities; partnership improves facility delivery and early referral.

Why the other options are wrong:
✘ Insult them publicly: That damages trust.
✘ Teach them to perform caesarean sections: That is beyond their scope.
✘ Ignore them completely: Collaboration is more effective.'),
('Midwifery · Professional Practice', 'A woman''s birth plan is best described as', '["Unnecessary for all women", "A legal contract the midwife must follow even in emergencies", "A document only doctors write", "A written record of her preferences for labour and birth, discussed with her midwife and reviewed if circumstances change"]'::jsonb, 3, '✔ A written record of her preferences for labour and birth, discussed with her midwife and reviewed if circumstances change: It helps communication and respect for choices while allowing flexibility for safety.

Why the other options are wrong:
✘ A legal contract the midwife must follow even in emergencies: Safety may require changes, with explanation and consent.
✘ A document only doctors write: The woman writes it with support.
✘ Unnecessary for all women: It supports informed choice.'),
('Midwifery · Obstetric Emergencies', 'Breech delivery is an emergency when', '["The breech is delivered over several pushes", "The baby''s buttocks are visible during pushing", "The woman is multiparous", "The aftercoming head is delayed, risking hypoxia, or the cord prolapses"]'::jsonb, 3, '✔ The aftercoming head is delayed, risking hypoxia, or the cord prolapses: Hands-off delivery with the Mauriceau–Smellie–Veit manoeuvre for the head is taught; do not pull on the baby''s body.

Why the other options are wrong:
✘ The baby''s buttocks are visible during pushing: That is the expected presenting part in breech.
✘ The woman is multiparous: Multiparity alone is not an emergency.
✘ The breech is delivered over several pushes: Gradual descent is normal.'),
('Midwifery · Obstetric Emergencies', 'In a breech delivery, the midwife should avoid', '["Preparing for neonatal resuscitation", "Supporting the baby''s body once delivered", "Calling for help early", "Pulling on the baby''s body before the umbilicus is born, which can cause extension of the arms and head"]'::jsonb, 3, '✔ Pulling on the baby''s body before the umbilicus is born, which can cause extension of the arms and head: "Hands off the breech" allows the uterus and maternal effort to deliver the baby with flexion maintained.

Why the other options are wrong:
✘ Supporting the baby''s body once delivered: Supporting the baby is correct.
✘ Calling for help early: Help should be called early.
✘ Preparing for neonatal resuscitation: Preparation is good practice.'),
('Midwifery · Obstetric Emergencies', 'Bandl''s ring is a sign of', '["Impending uterine rupture in obstructed labour", "Normal labour", "Placental separation", "Urinary infection"]'::jsonb, 0, '✔ Impending uterine rupture in obstructed labour: It is a visible ridge between the thick upper and thinned lower segment, which may rupture.

Why the other options are wrong:
✘ Normal labour: It is pathological.
✘ Placental separation: Separation signs include lengthening of the cord.
✘ Urinary infection: Not related.'),
('Midwifery · Obstetric Emergencies', 'Signs of placental separation in the third stage include', '["The uterus becoming soft and boggy with heavy bleeding", "Absence of any bleeding for hours", "Lengthening of the cord, a gush of blood and the uterus rising and becoming globular", "The cord shortening"]'::jsonb, 2, '✔ Lengthening of the cord, a gush of blood and the uterus rising and becoming globular: Controlled cord traction is applied only with a contraction and counter-traction above the pubis.

Why the other options are wrong:
✘ The uterus becoming soft and boggy with heavy bleeding: That suggests atony.
✘ The cord shortening: The cord lengthens.
✘ Absence of any bleeding for hours: Not a separation sign.'),
('Midwifery · Obstetric Emergencies', 'Retained placenta is diagnosed when the placenta is not delivered within', '["1 week", "24 hours", "30 minutes after the birth of the baby with active management", "2 minutes"]'::jsonb, 2, '✔ 30 minutes after the birth of the baby with active management: Empty the bladder, give oxytocin and try controlled cord traction; if it fails, manual removal under anaesthesia is needed.

Why the other options are wrong:
✘ 2 minutes: Normal separation takes longer.
✘ 24 hours: Waiting that long risks death from haemorrhage.
✘ 1 week: Not acceptable.'),
('Midwifery · Obstetric Emergencies', 'Septic shock after delivery presents with', '["Bradycardia and high blood pressure", "Increased appetite", "Fever or hypothermia, tachycardia, hypotension, fast breathing, confusion and foul lochia", "Normal vital signs with mild cramps"]'::jsonb, 2, '✔ Fever or hypothermia, tachycardia, hypotension, fast breathing, confusion and foul lochia: Give oxygen, fluids, broad-spectrum antibiotics within 1 hour, find and remove the source, and monitor urine output.

Why the other options are wrong:
✘ Normal vital signs with mild cramps: These do not suggest shock.
✘ Bradycardia and high blood pressure: Not typical of septic shock.
✘ Increased appetite: Not a sign.'),
('Midwifery · Obstetric Emergencies', 'Severe sepsis in the puerperium is treated with', '["Oral paracetamol only", "Herbal remedies", "IV ampicillin, gentamicin and metronidazole (or local equivalent) started promptly", "Waiting for culture results before any antibiotic"]'::jsonb, 2, '✔ IV ampicillin, gentamicin and metronidazole (or local equivalent) started promptly: Broad coverage targets the polymicrobial organisms of genital tract sepsis; evacuate any retained products.

Why the other options are wrong:
✘ Oral paracetamol only: That treats fever, not infection.
✘ Waiting for culture results before any antibiotic: Antibiotics should start within an hour.
✘ Herbal remedies: These delay effective treatment.'),
('Midwifery · Obstetric Emergencies', 'A primary postpartum haemorrhage is defined as blood loss of', '["Any bleeding at all", "50 ml within 24 hours", "500 ml after 6 weeks", "500 ml or more within 24 hours after vaginal birth (1,000 ml after caesarean)"]'::jsonb, 3, '✔ 500 ml or more within 24 hours after vaginal birth (1,000 ml after caesarean): Any loss causing haemodynamic compromise is treated as PPH regardless of measured volume.

Why the other options are wrong:
✘ 50 ml within 24 hours: That is normal loss.
✘ 500 ml after 6 weeks: That timing is outside the definition.
✘ Any bleeding at all: Some bleeding is normal.'),
('Midwifery · Obstetric Emergencies', 'Secondary postpartum haemorrhage occurs', '["Before the baby is born", "Only after caesarean section", "In the first hour after birth", "From 24 hours to 12 weeks after birth, usually due to retained products or infection"]'::jsonb, 3, '✔ From 24 hours to 12 weeks after birth, usually due to retained products or infection: Treat with antibiotics, uterotonics and evacuation if needed.

Why the other options are wrong:
✘ In the first hour after birth: That is primary PPH.
✘ Before the baby is born: That is antepartum haemorrhage.
✘ Only after caesarean section: It can follow any birth.'),
('Midwifery · Obstetric Emergencies', 'A uterine balloon tamponade (e.g. condom catheter) is used in PPH when', '["The placenta is still undelivered", "There is a cervical tear", "Bleeding has already stopped", "Bleeding from atony continues despite uterotonics and massage"]'::jsonb, 3, '✔ Bleeding from atony continues despite uterotonics and massage: The balloon is inflated with 250–500 ml of fluid to compress the uterine wall; it can be made from a condom and catheter in low-resource settings.

Why the other options are wrong:
✘ The placenta is still undelivered: It is used after the placenta is out.
✘ There is a cervical tear: Tears need repair.
✘ Bleeding has already stopped: It is not needed then.'),
('Midwifery · Obstetric Emergencies', 'Cervical or vaginal tears as a cause of PPH are suspected when', '["Bleeding continues despite a well-contracted uterus", "The placenta is retained", "The uterus is soft and boggy", "The woman has a fever"]'::jsonb, 0, '✔ Bleeding continues despite a well-contracted uterus: Inspect the genital tract under good light and repair; a firm uterus rules out atony.

Why the other options are wrong:
✘ The uterus is soft and boggy: That suggests atony.
✘ The placenta is retained: That is tissue, not trauma.
✘ The woman has a fever: Fever suggests infection.'),
('Midwifery · Obstetric Emergencies', 'Eclampsia can occur', '["Before, during or after labour, including up to 6 weeks postpartum (most within 48 hours)", "Only before 20 weeks", "Never after delivery", "Only during labour"]'::jsonb, 0, '✔ Before, during or after labour, including up to 6 weeks postpartum (most within 48 hours): Postpartum women with hypertension need monitoring and magnesium sulphate continued for 24 hours after the last fit or delivery.

Why the other options are wrong:
✘ Only before 20 weeks: Pre-eclampsia and eclampsia occur after 20 weeks.
✘ Only during labour: It can occur at other times.
✘ Never after delivery: It can occur postpartum.'),
('Midwifery · Obstetric Emergencies', 'Shock in obstetric haemorrhage is managed by', '["Calling for help, two large-bore IV cannulae, warmed crystalloids, blood transfusion, oxygen and stopping the source of bleeding", "Waiting for laboratory results before acting", "Elevating the head of the bed high", "Giving oral fluids only"]'::jsonb, 0, '✔ Calling for help, two large-bore IV cannulae, warmed crystalloids, blood transfusion, oxygen and stopping the source of bleeding: Monitor pulse, BP, urine output and level of consciousness; keep the woman warm.

Why the other options are wrong:
✘ Giving oral fluids only: Not adequate for shock.
✘ Elevating the head of the bed high: The legs should be raised.
✘ Waiting for laboratory results before acting: Resuscitation must start immediately.'),
('Midwifery · Obstetric Emergencies', 'A shock index (pulse ÷ systolic BP) of 0.9 or more in a bleeding woman suggests', '["Fever", "Normal circulation", "Significant blood loss and need for urgent resuscitation and possible referral", "Dehydration from fasting only"]'::jsonb, 2, '✔ Significant blood loss and need for urgent resuscitation and possible referral: It is a simple bedside tool that detects shock earlier than BP alone.

Why the other options are wrong:
✘ Normal circulation: Normal is below 0.9.
✘ Dehydration from fasting only: It indicates possible haemorrhagic shock.
✘ Fever: Not related.'),
('Midwifery · Obstetric Emergencies', 'Fetal distress in labour may be indicated by', '["Good fetal movements before labour", "Clear liquor", "Fetal heart rate persistently below 110 or above 160, late decelerations or thick meconium-stained liquor", "A fetal heart rate of 140 with good variability"]'::jsonb, 2, '✔ Fetal heart rate persistently below 110 or above 160, late decelerations or thick meconium-stained liquor: Change position, stop oxytocin, give fluids and expedite delivery if it does not resolve.

Why the other options are wrong:
✘ A fetal heart rate of 140 with good variability: That is normal.
✘ Clear liquor: Clear liquor is reassuring.
✘ Good fetal movements before labour: Reassuring.'),
('Midwifery · Obstetric Emergencies', 'When the baby is born with thick meconium and is not breathing, the midwife should', '["Bath the baby first", "Wait for the paediatrician before acting", "Spend 5 minutes suctioning before any breath", "Start ventilation within 1 minute after quickly clearing the mouth and nose only if the airway is obstructed"]'::jsonb, 3, '✔ Start ventilation within 1 minute after quickly clearing the mouth and nose only if the airway is obstructed: Routine tracheal suction is no longer recommended in non-vigorous babies; ventilation is the priority.

Why the other options are wrong:
✘ Spend 5 minutes suctioning before any breath: Delay causes harm.
✘ Bath the baby first: Bathing delays resuscitation and causes cooling.
✘ Wait for the paediatrician before acting: The midwife must start resuscitation.'),
('Midwifery · Obstetric Emergencies', 'Neonatal resuscitation with bag and mask should give about', '["120 breaths per minute", "10 breaths per minute", "40–60 breaths per minute, watching for chest rise", "Breaths without checking chest rise"]'::jsonb, 2, '✔ 40–60 breaths per minute, watching for chest rise: If the chest does not rise, reposition the head, re-seal the mask and check the airway.

Why the other options are wrong:
✘ 10 breaths per minute: Too slow for a newborn.
✘ 120 breaths per minute: Too fast.
✘ Breaths without checking chest rise: Chest rise confirms effective ventilation.'),
('Midwifery · Obstetric Emergencies', 'Chest compressions in a newborn are started when', '["The heart rate stays below 60 per minute despite 30 seconds of effective ventilation", "The heart rate is 120", "The baby is crying", "Immediately at birth for every baby"]'::jsonb, 0, '✔ The heart rate stays below 60 per minute despite 30 seconds of effective ventilation: The ratio is 3 compressions to 1 breath; effective ventilation is the most important step.

Why the other options are wrong:
✘ The heart rate is 120: That is normal.
✘ Immediately at birth for every baby: Most babies need only drying or ventilation.
✘ The baby is crying: A crying baby is breathing.'),
('Midwifery · Antenatal Care', 'At 20 weeks of pregnancy, the fundus is normally palpable at about', '["The symphysis pubis", "The xiphisternum", "The level of the umbilicus", "Not palpable at all"]'::jsonb, 2, '✔ The level of the umbilicus: The fundus is at the symphysis at 12 weeks, the umbilicus at 20–24 weeks and the xiphisternum at about 36 weeks; after 24 weeks, fundal height in cm roughly equals weeks.

Why the other options are wrong:
✘ The symphysis pubis: That is about 12 weeks.
✘ The xiphisternum: That is about 36 weeks.
✘ Not palpable at all: The uterus is abdominal from 12 weeks.'),
('Midwifery · Antenatal Care', 'Quickening (first fetal movements felt by the mother) is usually felt at', '["Only during labour", "18–20 weeks in a primigravida and 16–18 weeks in a multigravida", "36 weeks", "6 weeks"]'::jsonb, 1, '✔ 18–20 weeks in a primigravida and 16–18 weeks in a multigravida: Multigravidae recognise the sensation earlier.

Why the other options are wrong:
✘ 6 weeks: Too early to feel movements.
✘ 36 weeks: Movements are felt much earlier.
✘ Only during labour: Movements are felt throughout pregnancy.'),
('Midwifery · Antenatal Care', 'Routine laboratory tests at the booking visit include', '["Haemoglobin, blood group and rhesus factor, HIV, syphilis, hepatitis B, urinalysis and genotype where available", "Liver biopsy", "Only a pregnancy test", "Brain scan"]'::jsonb, 0, '✔ Haemoglobin, blood group and rhesus factor, HIV, syphilis, hepatitis B, urinalysis and genotype where available: Early detection allows treatment, prevention of mother-to-child transmission and planning.

Why the other options are wrong:
✘ Only a pregnancy test: Many more tests are needed.
✘ Brain scan: Not routine.
✘ Liver biopsy: Not routine.'),
('Midwifery · Antenatal Care', 'Proteinuria with hypertension after 20 weeks of pregnancy suggests', '["Gestational diabetes", "Anaemia", "Normal pregnancy", "Pre-eclampsia"]'::jsonb, 3, '✔ Pre-eclampsia: Pre-eclampsia is BP of 140/90 or more on two occasions plus proteinuria or other organ involvement after 20 weeks.

Why the other options are wrong:
✘ Normal pregnancy: Proteinuria with hypertension is abnormal.
✘ Gestational diabetes: Glucose, not protein, indicates diabetes.
✘ Anaemia: Anaemia does not cause proteinuria.'),
('Midwifery · Antenatal Care', 'Low-dose aspirin (75–150 mg) from 12 weeks is recommended for women', '["Only after delivery", "At no risk at all as routine", "At high risk of pre-eclampsia, such as previous pre-eclampsia, chronic hypertension, diabetes, kidney disease or autoimmune disease", "To treat a headache"]'::jsonb, 2, '✔ At high risk of pre-eclampsia, such as previous pre-eclampsia, chronic hypertension, diabetes, kidney disease or autoimmune disease: It reduces the risk of pre-eclampsia and preterm birth; continue until 36 weeks.

Why the other options are wrong:
✘ At no risk at all as routine: It is for high-risk women.
✘ Only after delivery: It is used in pregnancy.
✘ To treat a headache: The low dose is for prevention.'),
('Midwifery · Antenatal Care', 'Calcium supplementation in pregnancy is recommended in populations with low dietary calcium to', '["Increase fetal weight dramatically", "Treat malaria", "Prevent HIV transmission", "Reduce the risk of pre-eclampsia"]'::jsonb, 3, '✔ Reduce the risk of pre-eclampsia: WHO recommends 1.5–2 g daily, taken separately from iron.

Why the other options are wrong:
✘ Treat malaria: Calcium does not treat malaria.
✘ Increase fetal weight dramatically: Not its purpose.
✘ Prevent HIV transmission: Not related.'),
('Midwifery · Antenatal Care', 'Danger signs that a pregnant woman should report at once include', '["Vaginal bleeding, severe headache with blurred vision, convulsions, fever, severe abdominal pain, reduced fetal movements and leaking fluid", "Mild ankle swelling at the end of the day", "Mild backache in late pregnancy only", "Breast tenderness"]'::jsonb, 0, '✔ Vaginal bleeding, severe headache with blurred vision, convulsions, fever, severe abdominal pain, reduced fetal movements and leaking fluid: Teaching danger signs at every visit reduces delay in seeking care.

Why the other options are wrong:
✘ Mild backache in late pregnancy only: Common and usually not dangerous.
✘ Breast tenderness: A normal pregnancy change.
✘ Mild ankle swelling at the end of the day: Common, though sudden or facial swelling should be checked.'),
('Midwifery · Antenatal Care', 'The lie of the fetus describes', '["The position of the occiput relative to the pelvis", "The relationship of the long axis of the fetus to the long axis of the uterus (longitudinal, transverse or oblique)", "The part of the fetus in the lower pole", "The degree of flexion of the head"]'::jsonb, 1, '✔ The relationship of the long axis of the fetus to the long axis of the uterus (longitudinal, transverse or oblique): A transverse lie at term cannot deliver vaginally and needs external version or caesarean.

Why the other options are wrong:
✘ The part of the fetus in the lower pole: That is presentation.
✘ The position of the occiput relative to the pelvis: That is position.
✘ The degree of flexion of the head: That is attitude.'),
('Midwifery · Antenatal Care', 'Prevention of mother-to-child transmission of HIV is achieved mainly by', '["Caesarean section for every woman regardless of viral load", "Lifelong antiretroviral therapy for the mother, infant prophylaxis and safe infant feeding", "Stopping ART during pregnancy", "Avoiding all antenatal care"]'::jsonb, 1, '✔ Lifelong antiretroviral therapy for the mother, infant prophylaxis and safe infant feeding: With viral suppression, transmission falls below 2%; infants are tested early with PCR.

Why the other options are wrong:
✘ Avoiding all antenatal care: Care is essential.
✘ Caesarean section for every woman regardless of viral load: Not needed when viral load is suppressed.
✘ Stopping ART during pregnancy: ART must continue.'),
('Midwifery · Antenatal Care', 'A positive VDRL test in pregnancy should be', '["Confirmed and treated with benzathine penicillin, with the partner also treated", "Ignored until delivery", "Treated only in the baby after birth", "Treated with paracetamol"]'::jsonb, 0, '✔ Confirmed and treated with benzathine penicillin, with the partner also treated: Untreated syphilis causes miscarriage, stillbirth and congenital syphilis.

Why the other options are wrong:
✘ Ignored until delivery: Treatment in pregnancy protects the baby.
✘ Treated with paracetamol: Paracetamol does not cure syphilis.
✘ Treated only in the baby after birth: Treat the mother early.'),
('Midwifery · Antenatal Care', 'Common minor disorders of pregnancy include', '["Convulsions and heavy bleeding", "Severe headache with visual changes", "Nausea, heartburn, constipation, backache, leg cramps and varicose veins", "Loss of consciousness"]'::jsonb, 2, '✔ Nausea, heartburn, constipation, backache, leg cramps and varicose veins: These are due to hormonal and mechanical changes and are managed with advice; they should be distinguished from danger signs.

Why the other options are wrong:
✘ Convulsions and heavy bleeding: These are danger signs.
✘ Loss of consciousness: Serious, not minor.
✘ Severe headache with visual changes: A sign of pre-eclampsia.'),
('Midwifery · Antenatal Care', 'Heartburn in pregnancy is caused mainly by', '["Too much folic acid", "Infection of the oesophagus", "High blood sugar", "Progesterone relaxing the lower oesophageal sphincter and the growing uterus pushing on the stomach"]'::jsonb, 3, '✔ Progesterone relaxing the lower oesophageal sphincter and the growing uterus pushing on the stomach: Advise small frequent meals, avoid lying down after meals and raise the head of the bed; antacids can help.

Why the other options are wrong:
✘ Too much folic acid: Not a cause.
✘ Infection of the oesophagus: Not the usual cause.
✘ High blood sugar: Not a cause.'),
('Midwifery · Labour & Delivery', 'The first stage of labour ends when', '["The cervix is fully dilated (10 cm)", "The baby is born", "Contractions begin", "The placenta is delivered"]'::jsonb, 0, '✔ The cervix is fully dilated (10 cm): The second stage follows, ending with birth of the baby; the third stage ends with delivery of the placenta and membranes.

Why the other options are wrong:
✘ The baby is born: That ends the second stage.
✘ The placenta is delivered: That ends the third stage.
✘ Contractions begin: That starts the first stage.'),
('Midwifery · Labour & Delivery', 'The active phase of the first stage of labour (WHO Labour Care Guide) begins at', '["5 cm cervical dilatation", "Rupture of membranes always", "1 cm dilatation", "Full dilatation"]'::jsonb, 0, '✔ 5 cm cervical dilatation: The Labour Care Guide uses 5 cm as the start of active labour and time limits for each centimetre rather than an alert line.

Why the other options are wrong:
✘ 1 cm dilatation: Not active labour.
✘ Full dilatation: That is the second stage.
✘ Rupture of membranes always: Membrane rupture can occur at any point.'),
('Midwifery · Labour & Delivery', 'The cardinal movements of labour in a vertex presentation are, in order', '["Extension, flexion, descent and expulsion", "Descent, flexion, internal rotation, extension, restitution, external rotation and expulsion", "Restitution before internal rotation", "Expulsion first, then descent"]'::jsonb, 1, '✔ Descent, flexion, internal rotation, extension, restitution, external rotation and expulsion: These allow the head to pass the pelvis using the smallest diameters.

Why the other options are wrong:
✘ Extension, flexion, descent and expulsion: Not the order.
✘ Expulsion first, then descent: Expulsion comes last.
✘ Restitution before internal rotation: Restitution follows extension.'),
('Midwifery · Labour & Delivery', 'During the second stage, a woman should push', '["When she feels the urge, in an upright or comfortable position of her choice", "With fundal pressure from staff", "Continuously from the onset of labour", "Only lying flat on her back"]'::jsonb, 0, '✔ When she feels the urge, in an upright or comfortable position of her choice: Directed, prolonged breath-holding is not recommended; spontaneous pushing reduces exhaustion and fetal distress.

Why the other options are wrong:
✘ Continuously from the onset of labour: Pushing before full dilatation causes cervical swelling.
✘ Only lying flat on her back: Upright positions help descent.
✘ With fundal pressure from staff: Fundal pressure is harmful.'),
('Midwifery · Labour & Delivery', 'Delayed cord clamping in a well baby means clamping', '["1–3 minutes after birth (or when pulsation stops)", "Immediately within 5 seconds for every baby", "Never clamping the cord", "After 2 hours"]'::jsonb, 0, '✔ 1–3 minutes after birth (or when pulsation stops): It increases the baby''s iron stores and reduces anaemia; it is not delayed if the baby needs resuscitation that cannot be done with cord intact.

Why the other options are wrong:
✘ Immediately within 5 seconds for every baby: Early clamping reduces iron stores.
✘ After 2 hours: Not recommended.
✘ Never clamping the cord: The cord is clamped and cut.'),
('Midwifery · Labour & Delivery', 'Immediate care of the newborn includes', '["Separating mother and baby", "Drying, skin-to-skin contact, clearing the airway if needed, delayed cord clamping and starting breastfeeding within 1 hour", "Giving water or glucose before breast milk", "Bathing the baby immediately"]'::jsonb, 1, '✔ Drying, skin-to-skin contact, clearing the airway if needed, delayed cord clamping and starting breastfeeding within 1 hour: Bathing is delayed for at least 24 hours to prevent hypothermia.

Why the other options are wrong:
✘ Bathing the baby immediately: This causes hypothermia.
✘ Separating mother and baby: Skin-to-skin is recommended.
✘ Giving water or glucose before breast milk: Prelacteal feeds are not recommended.'),
('Midwifery · Labour & Delivery', 'Normal fetal heart rate in labour is', '["60–80 beats per minute", "180–220 beats per minute", "110–160 beats per minute", "90–100 beats per minute"]'::jsonb, 2, '✔ 110–160 beats per minute: It is checked every 30 minutes in the first stage and every 5 minutes (or after each contraction) in the second stage by intermittent auscultation.

Why the other options are wrong:
✘ 60–80 beats per minute: That is bradycardia.
✘ 180–220 beats per minute: That is tachycardia.
✘ 90–100 beats per minute: Below normal.'),
('Midwifery · Labour & Delivery', 'Caput succedaneum differs from cephalohaematoma because caput', '["Is always caused by infection", "Is a diffuse scalp swelling that crosses suture lines and resolves in a few days", "Is limited by suture lines", "Takes months to resolve"]'::jsonb, 1, '✔ Is a diffuse scalp swelling that crosses suture lines and resolves in a few days: A cephalohaematoma is blood under the periosteum, limited by sutures, appears after birth and takes weeks to resolve.

Why the other options are wrong:
✘ Is limited by suture lines: That describes cephalohaematoma.
✘ Takes months to resolve: Caput resolves quickly.
✘ Is always caused by infection: It is caused by pressure.'),
('Midwifery · Labour & Delivery', 'Third-degree perineal tear involves', '["Only the skin", "The cervix only", "The anal sphincter", "Only perineal muscles without sphincter"]'::jsonb, 2, '✔ The anal sphincter: First-degree involves skin, second-degree perineal muscles, third-degree the anal sphincter and fourth-degree the anal mucosa; third and fourth-degree tears need repair by a skilled provider.

Why the other options are wrong:
✘ Only the skin: That is first-degree.
✘ Only perineal muscles without sphincter: That is second-degree.
✘ The cervix only: Cervical tears are classified separately.'),
('GNS 112/227 · Nutrition & Dietetics', 'Fat provides', '["No energy", "4 kcal per gram", "9 kcal per gram, plus fat-soluble vitamins A, D, E and K and essential fatty acids", "Water-soluble vitamins B and C"]'::jsonb, 2, '✔ 9 kcal per gram, plus fat-soluble vitamins A, D, E and K and essential fatty acids: Too much saturated and trans fat raises cardiovascular risk; unsaturated fats are healthier.

Why the other options are wrong:
✘ 4 kcal per gram: That is carbohydrate and protein.
✘ No energy: Fat is the most energy-dense nutrient.
✘ Water-soluble vitamins B and C: These are not carried in fat.'),
('GNS 112/227 · Nutrition & Dietetics', 'A complete (high biological value) protein is one that', '["Has no amino acids", "Comes only from cereals", "Contains all essential amino acids in adequate amounts, as in eggs, milk, meat and fish", "Is always found in fruits"]'::jsonb, 2, '✔ Contains all essential amino acids in adequate amounts, as in eggs, milk, meat and fish: Plant proteins can be combined (e.g. beans with rice or maize) to provide all essential amino acids.

Why the other options are wrong:
✘ Comes only from cereals: Cereals are usually low in lysine.
✘ Has no amino acids: Proteins are made of amino acids.
✘ Is always found in fruits: Fruits are low in protein.'),
('GNS 112/227 · Nutrition & Dietetics', 'Scurvy results from deficiency of', '["Iron", "Vitamin A", "Vitamin B1", "Vitamin C, causing bleeding gums, poor wound healing and easy bruising"]'::jsonb, 3, '✔ Vitamin C, causing bleeding gums, poor wound healing and easy bruising: Vitamin C is needed for collagen formation; sources include citrus, guava, tomatoes and fresh vegetables.

Why the other options are wrong:
✘ Vitamin A: Vitamin A deficiency causes night blindness.
✘ Vitamin B1: B1 deficiency causes beriberi.
✘ Iron: Iron deficiency causes anaemia.'),
('GNS 112/227 · Nutrition & Dietetics', 'Iodine deficiency in pregnancy can cause', '["Excess weight gain only", "Cretinism (intellectual disability and growth failure) in the baby and goitre in the mother", "Night blindness", "Scurvy"]'::jsonb, 1, '✔ Cretinism (intellectual disability and growth failure) in the baby and goitre in the mother: Universal salt iodisation is the main prevention strategy in Nigeria.

Why the other options are wrong:
✘ Night blindness: That is vitamin A deficiency.
✘ Scurvy: That is vitamin C deficiency.
✘ Excess weight gain only: Not the main effect.'),
('GNS 112/227 · Nutrition & Dietetics', 'Iron from plant foods is better absorbed when eaten with', '["Antacids", "Strong tea", "Vitamin C-rich foods such as oranges, tomatoes or guava", "Large amounts of milk"]'::jsonb, 2, '✔ Vitamin C-rich foods such as oranges, tomatoes or guava: Tea, coffee and calcium taken with meals reduce absorption; haem iron from meat is absorbed best.

Why the other options are wrong:
✘ Strong tea: Tannins reduce iron absorption.
✘ Large amounts of milk: Calcium reduces iron absorption.
✘ Antacids: These reduce absorption.'),
('GNS 112/227 · Nutrition & Dietetics', 'A therapeutic diet for a patient with chronic kidney disease (not on dialysis) is usually', '["Exactly the same as a normal diet", "Moderate in protein and restricted in salt, potassium and phosphate as advised", "Unlimited salt and fluids", "Very high in protein and potassium"]'::jsonb, 1, '✔ Moderate in protein and restricted in salt, potassium and phosphate as advised: This reduces waste build-up and fluid overload; dialysis patients need more protein.

Why the other options are wrong:
✘ Very high in protein and potassium: This worsens uraemia and hyperkalaemia.
✘ Unlimited salt and fluids: Causes fluid overload.
✘ Exactly the same as a normal diet: Adjustment is needed.'),
('GNS 112/227 · Nutrition & Dietetics', 'The diet for a patient with hypertension should be', '["Free of all fruits", "High in salt to raise energy", "High in fried foods", "Low in salt (less than 5 g a day), rich in fruit and vegetables and low in saturated fat"]'::jsonb, 3, '✔ Low in salt (less than 5 g a day), rich in fruit and vegetables and low in saturated fat: The DASH-type diet lowers blood pressure; maggi cubes and processed foods are hidden salt sources.

Why the other options are wrong:
✘ High in salt to raise energy: Salt raises blood pressure.
✘ High in fried foods: Fried foods raise cardiovascular risk.
✘ Free of all fruits: Fruits provide potassium that lowers BP.'),
('GNS 112/227 · Nutrition & Dietetics', 'A patient with type 2 diabetes is advised to', '["Eat only white bread and rice", "Skip meals to reduce sugar", "Eat regular meals with high-fibre, low-glycaemic foods, control portions and limit sugary drinks", "Drink soft drinks freely"]'::jsonb, 2, '✔ Eat regular meals with high-fibre, low-glycaemic foods, control portions and limit sugary drinks: Combine with physical activity and weight control.

Why the other options are wrong:
✘ Skip meals to reduce sugar: Skipping meals risks hypoglycaemia on medication.
✘ Drink soft drinks freely: They raise blood sugar rapidly.
✘ Eat only white bread and rice: These have a high glycaemic index.'),
('GNS 112/227 · Nutrition & Dietetics', 'A BMI below 18.5 in an adult indicates', '["Overweight", "Normal weight", "Underweight", "Obesity"]'::jsonb, 2, '✔ Underweight: Underweight increases infection risk and poor wound healing; assess for causes such as poor intake, TB, HIV or cancer.

Why the other options are wrong:
✘ Normal weight: Normal starts at 18.5.
✘ Overweight: Overweight is 25–29.9.
✘ Obesity: Obesity is 30 or more.'),
('GNS 112/227 · Nutrition & Dietetics', 'Nasogastric tube position should be confirmed before feeding by', '["Testing aspirate pH (5.5 or less) or by x-ray", "Listening for a whoosh of air only", "Placing the tube end in water to watch for bubbles", "Asking the patient if it feels fine"]'::jsonb, 0, '✔ Testing aspirate pH (5.5 or less) or by x-ray: The "whoosh" test is unreliable and no longer recommended; feeding into the lungs can be fatal.

Why the other options are wrong:
✘ Listening for a whoosh of air only: This is unreliable.
✘ Placing the tube end in water to watch for bubbles: Unreliable and unsafe.
✘ Asking the patient if it feels fine: Not a reliable check.'),
('GNS 112/227 · Nutrition & Dietetics', 'Refeeding syndrome in severely malnourished patients is caused by', '["High blood sugar only", "Too little feeding", "Rapid shifts of phosphate, potassium and magnesium into cells when feeding restarts, causing heart and breathing problems", "Infection of the feeding tube"]'::jsonb, 2, '✔ Rapid shifts of phosphate, potassium and magnesium into cells when feeding restarts, causing heart and breathing problems: Start feeds slowly, give thiamine and monitor electrolytes.

Why the other options are wrong:
✘ Too little feeding: It results from feeding too fast.
✘ High blood sugar only: Hypophosphataemia is central.
✘ Infection of the feeding tube: Not the cause.'),
('GNS 312/321 · Child Health', 'The weight of a normal term newborn is', '["0.5 kg", "1.0–1.5 kg", "5.0–6.0 kg", "2.5–4.0 kg"]'::jsonb, 3, '✔ 2.5–4.0 kg: Low birth weight is under 2.5 kg and macrosomia over 4 kg; both need extra monitoring.

Why the other options are wrong:
✘ 1.0–1.5 kg: That is very low birth weight.
✘ 5.0–6.0 kg: Much heavier than normal.
✘ 0.5 kg: Extremely low.'),
('GNS 312/321 · Child Health', 'The normal respiratory rate of a newborn is', '["12–20 breaths per minute", "5–10 breaths per minute", "80–100 breaths per minute", "40–60 breaths per minute"]'::jsonb, 3, '✔ 40–60 breaths per minute: Above 60 is fast breathing and may signal infection or respiratory distress.

Why the other options are wrong:
✘ 12–20 breaths per minute: That is the adult rate.
✘ 80–100 breaths per minute: Too fast.
✘ 5–10 breaths per minute: Dangerously slow.'),
('GNS 312/321 · Child Health', 'The normal heart rate of a newborn is', '["40–50 beats per minute", "60–80 beats per minute", "200–240 beats per minute", "120–160 beats per minute"]'::jsonb, 3, '✔ 120–160 beats per minute: Below 100 in a newborn needs assessment; below 60 with ventilation needs compressions.

Why the other options are wrong:
✘ 60–80 beats per minute: Adult resting range.
✘ 200–240 beats per minute: Too fast.
✘ 40–50 beats per minute: Severe bradycardia.'),
('GNS 312/321 · Child Health', 'Hypoglycaemia in a newborn is usually defined as blood glucose below', '["10 mmol/l", "2.6 mmol/l (about 45 mg/dl)", "6 mmol/l", "0.1 mmol/l only"]'::jsonb, 1, '✔ 2.6 mmol/l (about 45 mg/dl): At-risk babies (LBW, preterm, infants of diabetic mothers) need early feeding and glucose monitoring.

Why the other options are wrong:
✘ 10 mmol/l: That is high.
✘ 6 mmol/l: That is normal or high.
✘ 0.1 mmol/l only: Far too low as a threshold.'),
('GNS 312/321 · Child Health', 'Umbilical cord care at home should include', '["Keeping it clean and dry, folding the nappy below it and applying chlorhexidine where recommended", "Covering it tightly with a bandage", "Pulling it off on day 2", "Applying cow dung or ash"]'::jsonb, 0, '✔ Keeping it clean and dry, folding the nappy below it and applying chlorhexidine where recommended: Avoid applying dung, ash or herbs, which cause infection and tetanus.

Why the other options are wrong:
✘ Applying cow dung or ash: These cause infection and tetanus.
✘ Covering it tightly with a bandage: This keeps it moist.
✘ Pulling it off on day 2: It falls off naturally.'),
('GNS 110–220 · Anatomy & Physiology', 'Gas exchange in the lungs occurs in the', '["Alveoli", "Pleura", "Bronchi", "Trachea"]'::jsonb, 0, '✔ Alveoli: Their thin walls and large surface area allow oxygen and carbon dioxide to diffuse between air and blood.

Why the other options are wrong:
✘ Trachea: The trachea conducts air.
✘ Bronchi: The bronchi conduct air.
✘ Pleura: The pleura covers the lungs.'),
('GNS 110–220 · Anatomy & Physiology', 'Insulin is produced by', '["Alpha cells of the pancreas", "The thyroid gland", "Beta cells of the islets of Langerhans in the pancreas", "The adrenal cortex"]'::jsonb, 2, '✔ Beta cells of the islets of Langerhans in the pancreas: Insulin lowers blood glucose by moving it into cells; alpha cells produce glucagon, which raises it.

Why the other options are wrong:
✘ Alpha cells of the pancreas: Alpha cells produce glucagon.
✘ The adrenal cortex: It produces cortisol and aldosterone.
✘ The thyroid gland: It produces thyroxine.'),
('GNS 110–220 · Anatomy & Physiology', 'Antidiuretic hormone (ADH) acts to', '["Increase water reabsorption in the kidney collecting ducts, concentrating urine", "Stimulate milk production", "Lower blood sugar", "Increase urine volume"]'::jsonb, 0, '✔ Increase water reabsorption in the kidney collecting ducts, concentrating urine: It is released from the posterior pituitary when the body is dehydrated; lack causes diabetes insipidus.

Why the other options are wrong:
✘ Increase urine volume: It reduces urine volume.
✘ Lower blood sugar: That is insulin.
✘ Stimulate milk production: That is prolactin.'),
('GNS 110–220 · Anatomy & Physiology', 'The normal adult red blood cell lifespan is about', '["120 days", "24 hours", "1 year", "7 days"]'::jsonb, 0, '✔ 120 days: Old cells are removed by the spleen and liver; haemoglobin is broken down to bilirubin.

Why the other options are wrong:
✘ 7 days: Too short.
✘ 1 year: Too long.
✘ 24 hours: Too short.'),
('GNS 110–220 · Anatomy & Physiology', 'The largest part of the brain, responsible for thought, sensation and voluntary movement, is the', '["Pons", "Cerebrum", "Medulla oblongata", "Cerebellum"]'::jsonb, 1, '✔ Cerebrum: It is divided into frontal, parietal, temporal and occipital lobes.

Why the other options are wrong:
✘ Cerebellum: It coordinates balance and movement.
✘ Medulla oblongata: It controls breathing and heart rate.
✘ Pons: It relays signals and helps control breathing.'),
('GNS 315 · Emergency & Disaster Nursing', 'The recovery position is used for', '["A conscious patient with chest pain", "A patient with suspected spinal injury moved without precautions", "An unconscious patient who is breathing normally and has no suspected spinal injury", "A patient in cardiac arrest"]'::jsonb, 2, '✔ An unconscious patient who is breathing normally and has no suspected spinal injury: It keeps the airway open and lets vomit drain out of the mouth.

Why the other options are wrong:
✘ A patient in cardiac arrest: They need CPR.
✘ A conscious patient with chest pain: Let them sit comfortably.
✘ A patient with suspected spinal injury moved without precautions: Spine precautions are needed.'),
('GNS 315 · Emergency & Disaster Nursing', 'The signs of a stroke can be recognised using FAST, which stands for', '["Fever, Abdominal pain, Sweating, Tremor", "Food, Activity, Sleep, Talk", "Fainting, Anxiety, Shivering, Thirst", "Face drooping, Arm weakness, Speech difficulty, Time to call for help"]'::jsonb, 3, '✔ Face drooping, Arm weakness, Speech difficulty, Time to call for help: Thrombolysis or thrombectomy works best within hours, so speed matters.

Why the other options are wrong:
✘ Fever, Abdominal pain, Sweating, Tremor: Not stroke signs.
✘ Fainting, Anxiety, Shivering, Thirst: Not FAST.
✘ Food, Activity, Sleep, Talk: Not FAST.'),
('GNS 315 · Emergency & Disaster Nursing', 'A patient with chest pain suspected to be a heart attack should be given', '["High-flow oxygen to everyone regardless of saturation", "Aspirin 300 mg chewed (if not allergic), oxygen only if saturation is low, and urgent ECG and referral", "Paracetamol only", "Food and rest at home"]'::jsonb, 1, '✔ Aspirin 300 mg chewed (if not allergic), oxygen only if saturation is low, and urgent ECG and referral: Aspirin reduces clot growth; nitrates may be given if BP allows.

Why the other options are wrong:
✘ Food and rest at home: Delay is dangerous.
✘ High-flow oxygen to everyone regardless of saturation: Unnecessary oxygen may harm.
✘ Paracetamol only: Aspirin is the antiplatelet needed.'),
('GNS 315 · Emergency & Disaster Nursing', 'An acute asthma attack is treated first with', '["Lying flat on the back", "A cough syrup", "Inhaled salbutamol by spacer or nebuliser, oxygen to maintain saturation and oral or IV steroids", "Sedatives to calm the patient"]'::jsonb, 2, '✔ Inhaled salbutamol by spacer or nebuliser, oxygen to maintain saturation and oral or IV steroids: Severe attacks may need ipratropium and magnesium; silent chest is life-threatening.

Why the other options are wrong:
✘ A cough syrup: Not effective in asthma.
✘ Sedatives to calm the patient: Sedatives can stop breathing.
✘ Lying flat on the back: Sitting up helps breathing.'),
('GNS 315 · Emergency & Disaster Nursing', 'A conscious patient with hypoglycaemia who can swallow should receive', '["15–20 g of fast-acting sugar such as glucose tablets or sweet drink, repeated after 15 minutes if needed, then a longer-acting snack", "Insulin", "A large meal of protein only", "Nothing until the doctor arrives"]'::jsonb, 0, '✔ 15–20 g of fast-acting sugar such as glucose tablets or sweet drink, repeated after 15 minutes if needed, then a longer-acting snack: Unconscious patients need IV dextrose or IM glucagon, not oral food.

Why the other options are wrong:
✘ Insulin: Insulin lowers sugar further.
✘ Nothing until the doctor arrives: Delay can cause brain injury.
✘ A large meal of protein only: Protein raises sugar too slowly.'),
('GNS 315 · Emergency & Disaster Nursing', 'A fracture of a long bone with an open wound needs', '["Bleeding control, a sterile dressing, splinting, antibiotics and tetanus prophylaxis", "No splint", "Pushing the bone back under the skin at the scene", "Massage of the limb"]'::jsonb, 0, '✔ Bleeding control, a sterile dressing, splinting, antibiotics and tetanus prophylaxis: Open fractures are at high risk of infection and need surgical cleaning.

Why the other options are wrong:
✘ Pushing the bone back under the skin at the scene: This introduces contamination.
✘ No splint: Splinting reduces pain and further damage.
✘ Massage of the limb: Massage increases damage.'),
('GNS 315 · Emergency & Disaster Nursing', 'Compartment syndrome after a limb injury is suggested by', '["Pain out of proportion to the injury, pain on passive stretch, tense swelling, numbness and later pallor and pulselessness", "Pain that improves when the limb is moved", "Mild itching under the cast only", "A soft limb with normal sensation"]'::jsonb, 0, '✔ Pain out of proportion to the injury, pain on passive stretch, tense swelling, numbness and later pallor and pulselessness: It is a surgical emergency requiring fasciotomy; loosen tight casts at once.

Why the other options are wrong:
✘ Pain that improves when the limb is moved: Pain on stretch worsens.
✘ A soft limb with normal sensation: Not consistent.
✘ Mild itching under the cast only: Not the typical picture.'),
('GNS 315 · Emergency & Disaster Nursing', 'In a fire, the RACE acronym stands for', '["Run, Avoid, Call, Escape", "Rescue, Alarm, Contain, Extinguish or Evacuate", "Report, Answer, Collect, Empty", "Rest, Assess, Clean, Exit"]'::jsonb, 1, '✔ Rescue, Alarm, Contain, Extinguish or Evacuate: Rescue people in immediate danger first, then raise the alarm, close doors, then extinguish small fires or evacuate.

Why the other options are wrong:
✘ Run, Avoid, Call, Escape: Not the acronym.
✘ Rest, Assess, Clean, Exit: Not the acronym.
✘ Report, Answer, Collect, Empty: Not the acronym.'),
('GNS 315 · Emergency & Disaster Nursing', 'The PASS method for using a fire extinguisher is', '["Pull the pin, Aim at the base of the fire, Squeeze the handle, Sweep side to side", "Pour water on electrical fires", "Point upwards at the smoke", "Push, Aim at flames, Spray, Stop"]'::jsonb, 0, '✔ Pull the pin, Aim at the base of the fire, Squeeze the handle, Sweep side to side: Aiming at the flames rather than the base is ineffective.

Why the other options are wrong:
✘ Push, Aim at flames, Spray, Stop: Not PASS.
✘ Pour water on electrical fires: Water conducts electricity.
✘ Point upwards at the smoke: Aim at the base.'),
('GNS 124 · Microbiology & Infection Control', 'Viruses differ from bacteria because viruses', '["Have a cell wall made of peptidoglycan", "Are larger than bacteria", "Are killed by penicillin", "Can only reproduce inside living host cells and are not affected by antibiotics"]'::jsonb, 3, '✔ Can only reproduce inside living host cells and are not affected by antibiotics: Antiviral drugs target specific viral steps; using antibiotics for viral infections drives resistance.

Why the other options are wrong:
✘ Are larger than bacteria: Viruses are much smaller.
✘ Are killed by penicillin: Antibiotics do not kill viruses.
✘ Have a cell wall made of peptidoglycan: Viruses have no cell wall.'),
('GNS 124 · Microbiology & Infection Control', 'An example of a fungal infection is', '["Malaria", "Measles", "Tuberculosis", "Candidiasis (thrush)"]'::jsonb, 3, '✔ Candidiasis (thrush): Fungi are treated with antifungals such as nystatin, fluconazole or clotrimazole.

Why the other options are wrong:
✘ Malaria: Caused by a protozoan.
✘ Tuberculosis: Caused by a bacterium.
✘ Measles: Caused by a virus.'),
('GNS 124 · Microbiology & Infection Control', 'Malaria is caused by', '["A virus spread by Aedes mosquitoes", "A fungus in soil", "Plasmodium species, protozoan parasites spread by the female Anopheles mosquito", "A bacterium in drinking water"]'::jsonb, 2, '✔ Plasmodium species, protozoan parasites spread by the female Anopheles mosquito: P. falciparum causes most severe malaria in Nigeria.

Why the other options are wrong:
✘ A virus spread by Aedes mosquitoes: That describes yellow fever and dengue.
✘ A bacterium in drinking water: That describes cholera or typhoid.
✘ A fungus in soil: Not the cause.'),
('GNS 124 · Microbiology & Infection Control', 'Incubation period means', '["The duration of fever", "The time a patient spends in hospital", "The time between infection and the appearance of symptoms", "The time taken for a vaccine to work"]'::jsonb, 2, '✔ The time between infection and the appearance of symptoms: Knowing it guides quarantine and contact tracing; for example, Lassa fever is 6–21 days.

Why the other options are wrong:
✘ The time a patient spends in hospital: Not the meaning.
✘ The time taken for a vaccine to work: Not the meaning.
✘ The duration of fever: Not the meaning.'),
('GNS 124 · Microbiology & Infection Control', 'Herd immunity is achieved when', '["Nobody is vaccinated", "Enough of the population is immune to stop sustained spread, protecting those who cannot be vaccinated", "Animals are vaccinated only", "Only one person is vaccinated"]'::jsonb, 1, '✔ Enough of the population is immune to stop sustained spread, protecting those who cannot be vaccinated: For measles, about 95% coverage is needed.

Why the other options are wrong:
✘ Only one person is vaccinated: Not enough.
✘ Animals are vaccinated only: Not the concept.
✘ Nobody is vaccinated: Immunity is needed.'),
('GNS 124 · Microbiology & Infection Control', 'Active immunity differs from passive immunity because active immunity', '["Is never produced by vaccines", "Lasts only a few weeks", "Is produced by the person''s own immune system after infection or vaccination and is long-lasting", "Is given by injecting antibodies"]'::jsonb, 2, '✔ Is produced by the person''s own immune system after infection or vaccination and is long-lasting: Passive immunity comes from ready-made antibodies (maternal antibodies, immunoglobulin) and is short-lived.

Why the other options are wrong:
✘ Is given by injecting antibodies: That is passive immunity.
✘ Lasts only a few weeks: That describes passive immunity.
✘ Is never produced by vaccines: Vaccines produce active immunity.'),
('GNS 124 · Microbiology & Infection Control', 'Disinfection of a blood spill should use', '["Perfume", "Gloves, absorbent material and a chlorine solution (e.g. 0.5% for spills), with proper waste disposal", "Only a dry cloth without gloves", "Leaving it to dry naturally"]'::jsonb, 1, '✔ Gloves, absorbent material and a chlorine solution (e.g. 0.5% for spills), with proper waste disposal: Chlorine inactivates blood-borne viruses; clean the area afterwards.

Why the other options are wrong:
✘ Only a dry cloth without gloves: Unsafe.
✘ Perfume: Not a disinfectant.
✘ Leaving it to dry naturally: Unsafe.'),
('GNS 124 · Microbiology & Infection Control', 'A surgical site infection is best prevented by', '["Opening the dressing often to check it", "Hand hygiene, aseptic technique, correct antibiotic prophylaxis timing, hair clipping rather than shaving, and normal body temperature", "Shaving the site with a razor the night before", "Giving antibiotics for 2 weeks after every operation"]'::jsonb, 1, '✔ Hand hygiene, aseptic technique, correct antibiotic prophylaxis timing, hair clipping rather than shaving, and normal body temperature: Shaving causes micro-cuts that harbour bacteria.

Why the other options are wrong:
✘ Shaving the site with a razor the night before: Increases infection.
✘ Giving antibiotics for 2 weeks after every operation: Prolonged prophylaxis drives resistance without benefit.
✘ Opening the dressing often to check it: This exposes the wound.'),
('GNS 124 · Microbiology & Infection Control', 'A quarantine differs from isolation because quarantine', '["Separates people who were exposed but are not yet sick, while isolation separates people who are sick", "Is only for sick people", "Is the same as discharge", "Is a kind of treatment"]'::jsonb, 0, '✔ Separates people who were exposed but are not yet sick, while isolation separates people who are sick: Both reduce spread during outbreaks such as Ebola or Lassa fever.

Why the other options are wrong:
✘ Is only for sick people: That is isolation.
✘ Is a kind of treatment: It is a public health measure.
✘ Is the same as discharge: Not the same.'),
('Midwifery · Reproductive Anatomy & Physiology', 'The hormone responsible for milk ejection (the let-down reflex) is', '["Oxytocin from the posterior pituitary", "Oestrogen", "Prolactin", "Insulin"]'::jsonb, 0, '✔ Oxytocin from the posterior pituitary: Suckling triggers oxytocin release, which contracts cells around the alveoli; stress and pain can inhibit let-down, while the same hormone helps the uterus involute.

Why the other options are wrong:
✘ Prolactin: Prolactin stimulates milk production, not ejection.
✘ Oestrogen: High oestrogen suppresses lactation.
✘ Insulin: Not involved in let-down.'),
('Midwifery · Reproductive Anatomy & Physiology', 'Prolactin levels and milk supply are best maintained by', '["Feeding on a strict 4-hourly schedule only", "Frequent, effective suckling including at night", "Giving water between feeds", "Bottle teats to rest the breast"]'::jsonb, 1, '✔ Frequent, effective suckling including at night: Prolactin is released with each feed and peaks at night; milk supply follows demand.

Why the other options are wrong:
✘ Giving water between feeds: This reduces suckling and supply.
✘ Feeding on a strict 4-hourly schedule only: Restricting feeds reduces supply.
✘ Bottle teats to rest the breast: Teats cause nipple confusion and reduce supply.'),
('Midwifery · Reproductive Anatomy & Physiology', 'Colostrum is valuable for the newborn because it', '["Contains no nutrients", "Is rich in antibodies (especially IgA), white cells and vitamin A, and acts as the baby''s first immunisation", "Is low in protein and should be discarded", "Causes diarrhoea and should be avoided"]'::jsonb, 1, '✔ Is rich in antibodies (especially IgA), white cells and vitamin A, and acts as the baby''s first immunisation: It also has a laxative effect that helps pass meconium and reduce jaundice.

Why the other options are wrong:
✘ Is low in protein and should be discarded: Colostrum is high in protein and should never be discarded.
✘ Causes diarrhoea and should be avoided: This is a harmful myth.
✘ Contains no nutrients: It is nutrient-rich.'),
('Midwifery · Reproductive Anatomy & Physiology', 'The ischial spines are important in labour because', '["They form the pelvic inlet", "They are where the placenta attaches", "They produce hormones", "They are the landmark for assessing the station (descent) of the presenting part"]'::jsonb, 3, '✔ They are the landmark for assessing the station (descent) of the presenting part: Station 0 means the presenting part is at the level of the spines; positive numbers mean it is below.

Why the other options are wrong:
✘ They form the pelvic inlet: The inlet is the brim.
✘ They are where the placenta attaches: Not related.
✘ They produce hormones: They are bony landmarks.'),
('Midwifery · Reproductive Anatomy & Physiology', 'The posterior fontanelle closes at about', '["6–8 weeks after birth", "18 months", "5 years", "Before birth"]'::jsonb, 0, '✔ 6–8 weeks after birth: It is triangular, at the junction of the sagittal and lambdoid sutures, and helps determine fetal position in labour.

Why the other options are wrong:
✘ 18 months: That is the anterior fontanelle.
✘ Before birth: It is still open at birth.
✘ 5 years: Much earlier.'),
('Midwifery · Reproductive Anatomy & Physiology', 'The corpus luteum after ovulation secretes mainly', '["Insulin", "Progesterone, which prepares the endometrium for implantation", "Testosterone", "Thyroxine"]'::jsonb, 1, '✔ Progesterone, which prepares the endometrium for implantation: If pregnancy does not occur, it degenerates after about 14 days and menstruation follows.

Why the other options are wrong:
✘ Testosterone: Not the main hormone.
✘ Insulin: Not produced by the ovary.
✘ Thyroxine: Produced by the thyroid.'),
('Midwifery · Complications of Pregnancy', 'Cervical insufficiency typically presents with', '["Heavy bleeding in the first trimester only", "Painful contractions at term", "Painless cervical dilatation and second-trimester pregnancy loss", "High blood pressure"]'::jsonb, 2, '✔ Painless cervical dilatation and second-trimester pregnancy loss: A cervical cerclage at 12–14 weeks may be offered in later pregnancies.

Why the other options are wrong:
✘ Painful contractions at term: That is normal labour.
✘ Heavy bleeding in the first trimester only: Not the typical presentation.
✘ High blood pressure: Not related.'),
('Midwifery · Complications of Pregnancy', 'Post-term pregnancy (42 weeks or more) increases the risk of', '["Lower birth weight from early delivery", "No risk at all", "Prematurity complications", "Stillbirth, meconium aspiration, macrosomia and placental insufficiency"]'::jsonb, 3, '✔ Stillbirth, meconium aspiration, macrosomia and placental insufficiency: Induction is usually offered from 41 weeks to reduce these risks.

Why the other options are wrong:
✘ Prematurity complications: The baby is overdue, not premature.
✘ Lower birth weight from early delivery: Not applicable.
✘ No risk at all: Risks increase after 41–42 weeks.'),
('Midwifery · Complications of Pregnancy', 'An intrauterine fetal death is suspected when', '["The baby moves a lot", "The mother has heartburn", "The fundal height is increasing normally", "Fetal movements stop and the fetal heart cannot be heard, confirmed by ultrasound"]'::jsonb, 3, '✔ Fetal movements stop and the fetal heart cannot be heard, confirmed by ultrasound: Watch for clotting problems if the dead fetus is retained for weeks; offer emotional support.

Why the other options are wrong:
✘ The baby moves a lot: That indicates a live fetus.
✘ The fundal height is increasing normally: Suggests ongoing growth.
✘ The mother has heartburn: Not a sign.'),
('Midwifery · Complications of Pregnancy', 'Gestational hypertension is defined as', '["Hypertension with proteinuria", "Low blood pressure in pregnancy", "New high blood pressure (140/90 or more) after 20 weeks without proteinuria or organ involvement", "High blood pressure before pregnancy"]'::jsonb, 2, '✔ New high blood pressure (140/90 or more) after 20 weeks without proteinuria or organ involvement: It may progress to pre-eclampsia, so monitor BP and urine regularly.

Why the other options are wrong:
✘ High blood pressure before pregnancy: That is chronic hypertension.
✘ Hypertension with proteinuria: That is pre-eclampsia.
✘ Low blood pressure in pregnancy: Not hypertension.'),
('Midwifery · Drugs in Midwifery', 'Oxytocin infusion for induction or augmentation of labour requires', '["No fetal monitoring", "Continuing even when contractions are more than 5 in 10 minutes", "Starting at a low rate, increasing gradually, and monitoring contractions and fetal heart closely", "A large bolus to speed things up"]'::jsonb, 2, '✔ Starting at a low rate, increasing gradually, and monitoring contractions and fetal heart closely: Too much oxytocin causes hyperstimulation, fetal distress and uterine rupture, especially in multiparous women.

Why the other options are wrong:
✘ A large bolus to speed things up: Boluses are dangerous.
✘ No fetal monitoring: Monitoring is essential.
✘ Continuing even when contractions are more than 5 in 10 minutes: That is hyperstimulation; reduce or stop the infusion.'),
('Midwifery · Drugs in Midwifery', 'Contraindications to induction of labour with oxytocin include', '["Placenta praevia, transverse lie, previous classical caesarean scar and cephalopelvic disproportion", "Pre-eclampsia near term", "Prelabour rupture of membranes at term", "Post-term pregnancy"]'::jsonb, 0, '✔ Placenta praevia, transverse lie, previous classical caesarean scar and cephalopelvic disproportion: These carry risks of rupture or obstruction; caesarean section is needed.

Why the other options are wrong:
✘ Post-term pregnancy: That is an indication.
✘ Prelabour rupture of membranes at term: That can be an indication.
✘ Pre-eclampsia near term: Delivery may be indicated.'),
('Midwifery · Drugs in Midwifery', 'The antibiotic of choice for prevention of early-onset group B streptococcal infection in labour is', '["Oral metronidazole", "Antifungal cream", "IV benzylpenicillin (or ampicillin) during labour for women carrying GBS", "No antibiotics"]'::jsonb, 2, '✔ IV benzylpenicillin (or ampicillin) during labour for women carrying GBS: Giving it at least 4 hours before birth reduces early neonatal sepsis.

Why the other options are wrong:
✘ Oral metronidazole: Metronidazole does not cover GBS.
✘ No antibiotics: GBS carriers benefit from prophylaxis.
✘ Antifungal cream: GBS is a bacterium.'),
('Midwifery · Drugs in Midwifery', 'Drugs generally considered safe in breastfeeding include', '["No drug at all", "Every drug without exception", "Paracetamol, most penicillins and methyldopa", "Only herbal remedies"]'::jsonb, 2, '✔ Paracetamol, most penicillins and methyldopa: Most drugs pass into milk in small amounts; check each drug, as a few (e.g. some cytotoxics) require stopping breastfeeding.

Why the other options are wrong:
✘ Every drug without exception: A few are unsafe.
✘ No drug at all: Many drugs are compatible.
✘ Only herbal remedies: Herbal remedies are not automatically safe.'),
('Midwifery · Obstetric Emergencies', 'Cord prolapse is more likely in', '["Normal labour with intact membranes", "Oligohydramnios with engaged head", "Malpresentations (breech, transverse lie), polyhydramnios, preterm labour and a high presenting part when membranes rupture", "A well-engaged head at term"]'::jsonb, 2, '✔ Malpresentations (breech, transverse lie), polyhydramnios, preterm labour and a high presenting part when membranes rupture: A vaginal examination after membrane rupture in these women checks for prolapse.

Why the other options are wrong:
✘ A well-engaged head at term: Engagement reduces risk.
✘ Oligohydramnios with engaged head: Less risk.
✘ Normal labour with intact membranes: Risk occurs after rupture.'),
('Midwifery · Obstetric Emergencies', 'Suprapubic pressure in shoulder dystocia is applied', '["On the baby''s head", "On the mother''s back", "On the fundus", "Just above the pubic bone, from the side of the baby''s back, to push the anterior shoulder down and under the symphysis"]'::jsonb, 3, '✔ Just above the pubic bone, from the side of the baby''s back, to push the anterior shoulder down and under the symphysis: Fundal pressure must be avoided.

Why the other options are wrong:
✘ On the fundus: Fundal pressure worsens impaction.
✘ On the baby''s head: Pressure on the head is not suprapubic pressure.
✘ On the mother''s back: Not effective.'),
('GNS 312/321 · Child Health', 'Signs of severe dehydration in a child include', '["Increased urine output", "Lethargy or unconsciousness, sunken eyes, not able to drink or drinking poorly, and skin pinch going back very slowly", "Drinking eagerly and being restless only", "Normal eyes and alert"]'::jsonb, 1, '✔ Lethargy or unconsciousness, sunken eyes, not able to drink or drinking poorly, and skin pinch going back very slowly: Treat with IV fluids (Plan C), for example Ringer''s lactate 100 ml/kg.

Why the other options are wrong:
✘ Drinking eagerly and being restless only: That suggests some dehydration.
✘ Normal eyes and alert: No dehydration.
✘ Increased urine output: Urine output falls.'),
('GNS 312/321 · Child Health', 'The first-line treatment for uncomplicated malaria in children in Nigeria is', '["Chloroquine", "Antibiotics only", "Artemisinin-based combination therapy such as artemether-lumefantrine, given with fatty food or milk", "Herbal remedies only"]'::jsonb, 2, '✔ Artemisinin-based combination therapy such as artemether-lumefantrine, given with fatty food or milk: Complete the 3-day course; test before treating.

Why the other options are wrong:
✘ Chloroquine: No longer recommended because of resistance.
✘ Antibiotics only: Not effective against malaria.
✘ Herbal remedies only: Not reliable treatment.'),
('GNS 312/321 · Child Health', 'A child with severe malaria and convulsions should receive', '["Cold baths only", "Parenteral artesunate, anticonvulsant, glucose check and supportive care", "Oral ACT at home", "Wait and observe"]'::jsonb, 1, '✔ Parenteral artesunate, anticonvulsant, glucose check and supportive care: Hypoglycaemia is common in severe malaria and can cause convulsions.

Why the other options are wrong:
✘ Oral ACT at home: Severe malaria needs parenteral treatment.
✘ Cold baths only: Not treatment.
✘ Wait and observe: Delay risks death.'),
('GNS 110–220 · Anatomy & Physiology', 'The thyroid gland produces', '["Thyroxine (T4) and triiodothyronine (T3), which control metabolic rate, and calcitonin", "Adrenaline", "Insulin", "Cortisol"]'::jsonb, 0, '✔ Thyroxine (T4) and triiodothyronine (T3), which control metabolic rate, and calcitonin: Iodine is needed to make thyroid hormones.

Why the other options are wrong:
✘ Insulin: Produced by the pancreas.
✘ Cortisol: Produced by the adrenal cortex.
✘ Adrenaline: Produced by the adrenal medulla.'),
('GNS 110–220 · Anatomy & Physiology', 'The diaphragm, the main muscle of breathing, is supplied by the', '["Facial nerve", "Phrenic nerve (C3, C4, C5)", "Sciatic nerve", "Vagus nerve"]'::jsonb, 1, '✔ Phrenic nerve (C3, C4, C5): "C3, 4, 5 keeps the diaphragm alive"; high cervical spinal injury can stop breathing.

Why the other options are wrong:
✘ Vagus nerve: The vagus supplies the heart and gut.
✘ Sciatic nerve: Supplies the leg.
✘ Facial nerve: Supplies the face muscles.'),
('GNS 110–220 · Anatomy & Physiology', 'The normal adult urine output is at least', '["5 ml per day", "10 litres per day", "100 ml per week", "0.5 ml/kg per hour (about 30 ml per hour)"]'::jsonb, 3, '✔ 0.5 ml/kg per hour (about 30 ml per hour): Lower output suggests dehydration, shock or kidney injury.

Why the other options are wrong:
✘ 5 ml per day: Far too low.
✘ 10 litres per day: Far too high.
✘ 100 ml per week: Far too low.');

insert into public.questions (id, topic, source, q, opts, ans_idx, exp, category, category_icon, is_active, is_legacy, programme)
select (select coalesce(max(id), 0) from public.questions) + row_number() over (order by d.n),
       d.category, 'General Nursing Practice Bank 14 (Dec 2026)', d.q, d.opts, d.ans_idx, d.exp, d.category, '', true, false, 'gen'
  from pn_new d
 where not exists (
   select 1 from public.questions y
    where y.programme = 'gen' and y.q = d.q
 );

insert into public.questions (id, topic, source, q, opts, ans_idx, exp, category, category_icon, is_active, is_legacy, programme)
select (select coalesce(max(id), 0) from public.questions) + row_number() over (order by d.n),
       d.category, 'General Nursing Practice Bank 14 (Dec 2026)', d.q, d.opts, d.ans_idx, d.exp, d.category, '', true, false, 'mid'
  from pn_new d
 where d.category like 'Midwifery · %' and not exists (
   select 1 from public.questions y
    where y.programme = 'mid' and y.q = d.q
 );

select programme, count(*) as council_qa_questions
  from public.questions
 where programme in ('gen','mid') and source = 'General Nursing Practice Bank 14 (Dec 2026)'
 group by programme order by programme;

commit;
