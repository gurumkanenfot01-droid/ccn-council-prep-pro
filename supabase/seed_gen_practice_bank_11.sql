-- General Nursing practice bank 11: Nigerian health policy and law (National Health Act, PHCUOR, Child Rights Act, VAPP Act, Mental Health Act), safeguarding, records in court, midwifery professional practice, anaesthesia basics, drug administration, anatomy, child health, special diets, device infections and first aid
-- (38 questions). Each explanation says why the right answer is right and why each wrong option is wrong.
-- Run in the Supabase SQL editor. Safe to run more than once: a question already in that app's bank
-- (same wording) is skipped. All questions go to the General Nursing & Midwifery app (gen);
-- the 'Midwifery · ...' questions are also added to the Midwifery app (mid).
--   GNS 110–220 · Anatomy & Physiology: 3
--   GNS 111–221 · Foundation of Nursing: 2
--   GNS 112/227 · Nutrition & Dietetics: 2
--   GNS 122–320 · Medical-Surgical Nursing: 5
--   GNS 123–313 · Primary Health Care & Community Health: 5
--   GNS 124 · Microbiology & Infection Control: 2
--   GNS 125–223 · Pharmacology: 3
--   GNS 312/321 · Child Health: 3
--   GNS 314 · Mental Health Nursing: 2
--   GNS 315 · Emergency & Disaster Nursing: 2
--   GST 310 · Management, Ethics & Professional Practice: 5
--   Midwifery · Professional Practice: 4
set lock_timeout = '10s';
begin;
create temporary table pn_new (n serial, category text, q text, opts jsonb, ans_idx int, exp text) on commit drop;
insert into pn_new (category, q, opts, ans_idx, exp) values
('GNS 123–313 · Primary Health Care & Community Health', 'The National Health Act of Nigeria was signed into law in', '["2014", "1960", "2020", "1999"]'::jsonb, 0, '✔ 2014: It created the Basic Health Care Provision Fund and defined the national health system.

Why the other options are wrong:
✘ 1960: Independence year.
✘ 1999: Constitution year.
✘ 2020: Not correct.'),
('GNS 123–313 · Primary Health Care & Community Health', 'Nigeria''s Primary Health Care Under One Roof (PHCUOR) policy aims to', '["Bring the management of PHC services under one state agency to reduce fragmentation", "Close all PHC centres", "Move PHC to teaching hospitals", "Charge high fees for PHC"]'::jsonb, 0, '✔ Bring the management of PHC services under one state agency to reduce fragmentation: It improves coordination.

Why the other options are wrong:
✘ Close all PHC centres: Opposite.
✘ Move PHC to teaching hospitals: Not the aim.
✘ Charge high fees for PHC: Not the aim.'),
('GNS 123–313 · Primary Health Care & Community Health', 'The ward health system in Nigeria makes the political ward the', '["Unit for tertiary care", "Basic unit for planning and delivering PHC, with at least one functional PHC centre per ward", "Basic unit for drug manufacturing", "Place for teaching hospitals only"]'::jsonb, 1, '✔ Basic unit for planning and delivering PHC, with at least one functional PHC centre per ward: It brings services close to communities.

Why the other options are wrong:
✘ Unit for tertiary care: Not correct.
✘ Place for teaching hospitals only: Not correct.
✘ Basic unit for drug manufacturing: Not correct.'),
('GNS 123–313 · Primary Health Care & Community Health', 'The Saving One Million Lives initiative focused on', '["Only adult cancers", "Maternal, newborn and child health, immunisation, nutrition, malaria and HIV prevention", "Building airports", "Cosmetic surgery"]'::jsonb, 1, '✔ Maternal, newborn and child health, immunisation, nutrition, malaria and HIV prevention: To reduce preventable deaths.

Why the other options are wrong:
✘ Cosmetic surgery: Not its focus.
✘ Building airports: Not its focus.
✘ Only adult cancers: Not its focus.'),
('GNS 123–313 · Primary Health Care & Community Health', 'The Midwives Service Scheme in Nigeria deployed midwives to', '["Overseas posts", "Private clinics in cities only", "Rural primary health centres to increase skilled birth attendance", "Only teaching hospitals"]'::jsonb, 2, '✔ Rural primary health centres to increase skilled birth attendance: It aimed to cut maternal deaths.

Why the other options are wrong:
✘ Only teaching hospitals: Not the aim.
✘ Private clinics in cities only: Not the aim.
✘ Overseas posts: Not the aim.'),
('GST 310 · Management, Ethics & Professional Practice', 'The Child Rights Act (2003) protects children from', '["Immunisation", "Abuse, child marriage, harmful practices and exploitation", "Playing", "Going to school"]'::jsonb, 1, '✔ Abuse, child marriage, harmful practices and exploitation: States must domesticate it.

Why the other options are wrong:
✘ Going to school: It promotes education.
✘ Immunisation: It supports health.
✘ Playing: Not restricted.'),
('GST 310 · Management, Ethics & Professional Practice', 'The Violence Against Persons (Prohibition) Act 2015 prohibits', '["Health education", "Domestic violence, rape, female genital mutilation and other violence", "Breastfeeding in public", "Family planning"]'::jsonb, 1, '✔ Domestic violence, rape, female genital mutilation and other violence: Nurses should know how to support survivors.

Why the other options are wrong:
✘ Health education: Not prohibited.
✘ Breastfeeding in public: Not its subject.
✘ Family planning: Not its subject.'),
('GST 310 · Management, Ethics & Professional Practice', 'A nurse who suspects a woman is a victim of domestic violence should', '["Ask privately and sensitively, document injuries, ensure safety and refer to support services", "Confront the partner in public", "Tell the woman it is her fault", "Ignore the signs"]'::jsonb, 0, '✔ Ask privately and sensitively, document injuries, ensure safety and refer to support services: Respect her choices.

Why the other options are wrong:
✘ Confront the partner in public: Increases danger.
✘ Ignore the signs: Missed opportunity.
✘ Tell the woman it is her fault: Harmful.'),
('GST 310 · Management, Ethics & Professional Practice', 'Care of a rape survivor includes', '["Emergency medical care, emergency contraception, HIV PEP, STI prophylaxis, forensic documentation with consent, and counselling", "Delaying care until police arrive", "Advising her to wash before examination always", "Blaming her"]'::jsonb, 0, '✔ Emergency medical care, emergency contraception, HIV PEP, STI prophylaxis, forensic documentation with consent, and counselling: Within 72 hours for PEP.

Why the other options are wrong:
✘ Advising her to wash before examination always: May destroy evidence; but her choice is respected.
✘ Delaying care until police arrive: Care comes first.
✘ Blaming her: Harmful.'),
('GST 310 · Management, Ethics & Professional Practice', 'Mandatory reporting means health workers must report', '["Patients'' religion", "Every patient''s diagnosis to the press", "Certain issues such as child abuse and notifiable diseases to the right authorities", "Nothing ever"]'::jsonb, 2, '✔ Certain issues such as child abuse and notifiable diseases to the right authorities: Following law and policy.

Why the other options are wrong:
✘ Every patient''s diagnosis to the press: A breach.
✘ Nothing ever: Not true.
✘ Patients'' religion: Not required.'),
('GNS 314 · Mental Health Nursing', 'The National Mental Health Act 2021 in Nigeria emphasises', '["Chaining patients", "The rights of people with mental illness, community-based care and protection from abuse", "Removing voting rights automatically", "Life-long institutional care for all"]'::jsonb, 1, '✔ The rights of people with mental illness, community-based care and protection from abuse: It replaced the old Lunacy Act.

Why the other options are wrong:
✘ Life-long institutional care for all: Not its focus.
✘ Chaining patients: Prohibited.
✘ Removing voting rights automatically: Not its focus.'),
('GNS 314 · Mental Health Nursing', 'Involuntary admission under mental health law should', '["Last forever without review", "Be decided by any relative alone", "Be used as punishment", "Follow legal procedures, be for the shortest time needed, and protect the patient''s rights"]'::jsonb, 3, '✔ Follow legal procedures, be for the shortest time needed, and protect the patient''s rights: Review and appeal processes exist.

Why the other options are wrong:
✘ Be decided by any relative alone: Not lawful.
✘ Last forever without review: Not lawful.
✘ Be used as punishment: Not lawful.'),
('GNS 111–221 · Foundation of Nursing', 'Nursing documentation is important in court because', '["Courts never read nursing notes", "It replaces witnesses always", "It is legal evidence of the care given; \"if it was not written, it was not done\"", "It can be rewritten later"]'::jsonb, 2, '✔ It is legal evidence of the care given; "if it was not written, it was not done": Accurate records protect patients and nurses.

Why the other options are wrong:
✘ Courts never read nursing notes: Not true.
✘ It can be rewritten later: Not acceptable.
✘ It replaces witnesses always: Not true.'),
('GNS 111–221 · Foundation of Nursing', 'Late entries in patient records should be', '["Never written", "Written in the margin unsigned", "Clearly marked as late entries with the current date and time and the time care was given", "Backdated to look on time"]'::jsonb, 2, '✔ Clearly marked as late entries with the current date and time and the time care was given: Never backdated as if contemporaneous.

Why the other options are wrong:
✘ Backdated to look on time: Dishonest.
✘ Written in the margin unsigned: Not acceptable.
✘ Never written: Care must be recorded.'),
('Midwifery · Professional Practice', 'A midwife who is unsure about a deviation from normal should', '["Seek advice or refer to a doctor promptly and document the action", "Manage beyond her competence", "Hide the problem", "Wait until the next shift"]'::jsonb, 0, '✔ Seek advice or refer to a doctor promptly and document the action: Delay can harm mother and baby.

Why the other options are wrong:
✘ Wait until the next shift: Delay is risky.
✘ Hide the problem: Unsafe.
✘ Manage beyond her competence: Unsafe.'),
('Midwifery · Professional Practice', 'Midwives must keep records of births including', '["Nothing if the birth was normal", "Time, mode of delivery, condition of mother and baby, drugs given and blood loss", "Only the fee paid", "Only the baby''s name"]'::jsonb, 1, '✔ Time, mode of delivery, condition of mother and baby, drugs given and blood loss: Records support care and statistics.

Why the other options are wrong:
✘ Only the baby''s name: Too limited.
✘ Nothing if the birth was normal: Records are required.
✘ Only the fee paid: Not enough.'),
('Midwifery · Professional Practice', 'Birth registration of a newborn is important because it', '["Gives the child legal identity and access to rights and services, and supports vital statistics", "Is optional with no benefit", "Replaces immunisation", "Only matters for twins"]'::jsonb, 0, '✔ Gives the child legal identity and access to rights and services, and supports vital statistics: The National Population Commission registers births.

Why the other options are wrong:
✘ Is optional with no benefit: Not true.
✘ Only matters for twins: Not true.
✘ Replaces immunisation: Not true.'),
('Midwifery · Professional Practice', 'A midwife suspects a newborn has been abandoned. She should', '["Ignore it", "Ensure the baby''s immediate care and safety and report to social welfare and the appropriate authorities", "Give the baby to a stranger", "Take the baby home herself"]'::jsonb, 1, '✔ Ensure the baby''s immediate care and safety and report to social welfare and the appropriate authorities: Follow safeguarding policy.

Why the other options are wrong:
✘ Take the baby home herself: Not lawful.
✘ Give the baby to a stranger: Not lawful.
✘ Ignore it: Unsafe.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Regional anaesthesia differs from general anaesthesia in that', '["No drugs are used", "The patient stays awake while a part of the body is numbed", "The patient is always unconscious", "It is only for children"]'::jsonb, 1, '✔ The patient stays awake while a part of the body is numbed: Examples are spinal and nerve blocks.

Why the other options are wrong:
✘ The patient is always unconscious: That is general anaesthesia.
✘ No drugs are used: Local anaesthetics are used.
✘ It is only for children: Not true.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Local anaesthetic toxicity may present with', '["Tingling around the mouth, metallic taste, confusion, seizures and arrhythmias", "Increased appetite", "Hypertension only", "Hair loss"]'::jsonb, 0, '✔ Tingling around the mouth, metallic taste, confusion, seizures and arrhythmias: Stop the injection and call for help; lipid emulsion is used.

Why the other options are wrong:
✘ Hair loss: Not typical.
✘ Increased appetite: Not typical.
✘ Hypertension only: Not typical.'),
('GNS 122–320 · Medical-Surgical Nursing', 'After spinal anaesthesia, the nurse monitors for', '["Increased appetite only", "Hypotension, return of sensation and movement, and urinary retention", "Visual loss only", "Hearing loss only"]'::jsonb, 1, '✔ Hypotension, return of sensation and movement, and urinary retention: Legs may be numb for hours.

Why the other options are wrong:
✘ Hearing loss only: Not typical.
✘ Visual loss only: Not typical.
✘ Increased appetite only: Not the concern.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Post-operative nausea and vomiting is more likely with', '["Volatile anaesthetics, opioids, female sex, non-smokers and history of motion sickness", "No surgery", "Short fasting with clear fluids", "Regional anaesthesia only"]'::jsonb, 0, '✔ Volatile anaesthetics, opioids, female sex, non-smokers and history of motion sickness: Antiemetics prevent it.

Why the other options are wrong:
✘ Regional anaesthesia only: Less likely.
✘ No surgery: Not relevant.
✘ Short fasting with clear fluids: Does not increase it.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A patient with a high spinal block may develop', '["Rash only", "High fever only", "Breathing difficulty, low blood pressure and slow pulse", "Increased leg strength"]'::jsonb, 2, '✔ Breathing difficulty, low blood pressure and slow pulse: It is an emergency needing airway and circulatory support.

Why the other options are wrong:
✘ High fever only: Not typical.
✘ Rash only: Not typical.
✘ Increased leg strength: Not typical.'),
('GNS 125–223 · Pharmacology', 'Proton pump inhibitors are best taken', '["About 30 minutes before breakfast", "Only during pain", "Crushed into hot tea", "At bedtime with food always"]'::jsonb, 0, '✔ About 30 minutes before breakfast: They work best before food stimulates acid.

Why the other options are wrong:
✘ At bedtime with food always: Less effective for most.
✘ Only during pain: They are taken regularly.
✘ Crushed into hot tea: Not advised.'),
('GNS 125–223 · Pharmacology', 'Bisphosphonates such as alendronate must be taken', '["Chewed", "On an empty stomach with a full glass of water, staying upright for 30 minutes", "Lying down after taking", "With milk"]'::jsonb, 1, '✔ On an empty stomach with a full glass of water, staying upright for 30 minutes: Prevents oesophageal irritation.

Why the other options are wrong:
✘ Lying down after taking: Causes oesophagitis.
✘ With milk: Reduces absorption.
✘ Chewed: Not advised.'),
('GNS 125–223 · Pharmacology', 'Spironolactone may cause', '["Hypoglycaemia", "Low potassium always", "High potassium and breast enlargement in men", "Hair loss always"]'::jsonb, 2, '✔ High potassium and breast enlargement in men: Monitor potassium, especially with ACE inhibitors.

Why the other options are wrong:
✘ Low potassium always: It spares potassium.
✘ Hair loss always: Not typical.
✘ Hypoglycaemia: Not typical.'),
('GNS 110–220 · Anatomy & Physiology', 'The diaphragm is supplied by the', '["Vagus nerve", "Facial nerve", "Sciatic nerve", "Phrenic nerve (C3–C5)"]'::jsonb, 3, '✔ Phrenic nerve (C3–C5): "C3, 4, 5 keeps the diaphragm alive."

Why the other options are wrong:
✘ Vagus nerve: Not the motor supply.
✘ Sciatic nerve: Leg.
✘ Facial nerve: Face.'),
('GNS 110–220 · Anatomy & Physiology', 'Surfactant production in the fetus begins around', '["40 weeks only", "After birth only", "24–28 weeks and matures by about 34–36 weeks", "8 weeks"]'::jsonb, 2, '✔ 24–28 weeks and matures by about 34–36 weeks: Steroids speed lung maturity.

Why the other options are wrong:
✘ 8 weeks: Too early.
✘ After birth only: Begins before.
✘ 40 weeks only: Earlier.'),
('GNS 110–220 · Anatomy & Physiology', 'The skin''s dermis contains', '["No blood vessels", "Only dead cells", "Blood vessels, nerves, hair follicles, sweat and sebaceous glands", "Bone"]'::jsonb, 2, '✔ Blood vessels, nerves, hair follicles, sweat and sebaceous glands: The epidermis has no blood vessels.

Why the other options are wrong:
✘ No blood vessels: That is the epidermis.
✘ Only dead cells: Outer epidermis.
✘ Bone: Not part of skin.'),
('GNS 312/321 · Child Health', 'Head lice in school children are best detected by', '["Checking temperature", "Looking at the shoes", "Wet combing with a fine-tooth comb", "Blood test"]'::jsonb, 2, '✔ Wet combing with a fine-tooth comb: Live lice confirm infestation.

Why the other options are wrong:
✘ Looking at the shoes: Not relevant.
✘ Checking temperature: Not relevant.
✘ Blood test: Not used.'),
('GNS 312/321 · Child Health', 'A child with worms and anaemia should receive', '["Only iron", "Only antibiotics", "Deworming (albendazole) plus iron and nutrition advice", "Nothing"]'::jsonb, 2, '✔ Deworming (albendazole) plus iron and nutrition advice: Treats cause and effect.

Why the other options are wrong:
✘ Only iron: Worms cause ongoing loss.
✘ Only antibiotics: Not effective.
✘ Nothing: Needs treatment.'),
('GNS 312/321 · Child Health', 'A school-age child with frequent urination, thirst and weight loss should be tested for', '["Short-sightedness", "Malaria only", "Diabetes mellitus (blood glucose)", "Hearing loss"]'::jsonb, 2, '✔ Diabetes mellitus (blood glucose): Type 1 often presents in childhood.

Why the other options are wrong:
✘ Malaria only: Not consistent.
✘ Hearing loss: Not consistent.
✘ Short-sightedness: Not consistent.'),
('GNS 112/227 · Nutrition & Dietetics', 'A patient with lactose intolerance should', '["Avoid all calcium", "Drink more fresh milk", "Limit milk and use lactose-free products, yoghurt or hard cheese, keeping calcium intake up", "Avoid all vegetables"]'::jsonb, 2, '✔ Limit milk and use lactose-free products, yoghurt or hard cheese, keeping calcium intake up: Symptoms are bloating and diarrhoea after milk.

Why the other options are wrong:
✘ Drink more fresh milk: Worsens symptoms.
✘ Avoid all calcium: Calcium is needed.
✘ Avoid all vegetables: Not needed.'),
('GNS 112/227 · Nutrition & Dietetics', 'Patients with phenylketonuria must follow', '["A low-phenylalanine diet from birth", "No special diet", "A high-protein diet", "A gluten-free diet only"]'::jsonb, 0, '✔ A low-phenylalanine diet from birth: Prevents brain damage.

Why the other options are wrong:
✘ A high-protein diet: Harmful.
✘ A gluten-free diet only: Different condition.
✘ No special diet: Harmful.'),
('GNS 124 · Microbiology & Infection Control', 'Biofilms on catheters and devices matter because', '["They make devices cleaner", "Bacteria in biofilms resist antibiotics and the immune system", "They are harmless always", "They only grow on skin"]'::jsonb, 1, '✔ Bacteria in biofilms resist antibiotics and the immune system: Removing the device is often needed.

Why the other options are wrong:
✘ They make devices cleaner: Not true.
✘ They are harmless always: Not true.
✘ They only grow on skin: Not true.'),
('GNS 124 · Microbiology & Infection Control', 'Candida auris is a concern in hospitals because it', '["Only infects plants", "Is harmless", "Is a virus", "Is a drug-resistant fungus that spreads between patients and persists on surfaces"]'::jsonb, 3, '✔ Is a drug-resistant fungus that spreads between patients and persists on surfaces: Strict infection control is needed.

Why the other options are wrong:
✘ Is harmless: Not true.
✘ Is a virus: It is a fungus.
✘ Only infects plants: Not true.'),
('GNS 315 · Emergency & Disaster Nursing', 'A casualty with a nail through the foot should', '["Ignore tetanus status", "Walk on it to push it out", "Have mud applied", "Have the nail left in place unless it is small and easily removed per protocol, the wound cleaned, and tetanus cover checked"]'::jsonb, 3, '✔ Have the nail left in place unless it is small and easily removed per protocol, the wound cleaned, and tetanus cover checked: Seek medical care.

Why the other options are wrong:
✘ Walk on it to push it out: Harmful.
✘ Have mud applied: Infection risk.
✘ Ignore tetanus status: Risky.'),
('GNS 315 · Emergency & Disaster Nursing', 'Smoke inhalation victims should receive', '["Sedation first", "Water only", "Discharge immediately", "High-flow oxygen and assessment for carbon monoxide and airway burns"]'::jsonb, 3, '✔ High-flow oxygen and assessment for carbon monoxide and airway burns: Symptoms can worsen over hours.

Why the other options are wrong:
✘ Water only: Not enough.
✘ Discharge immediately: Unsafe.
✘ Sedation first: Not the priority.');

insert into public.questions (id, topic, source, q, opts, ans_idx, exp, category, category_icon, is_active, is_legacy, programme)
select (select coalesce(max(id), 0) from public.questions) + row_number() over (order by d.n),
       d.category, 'General Nursing Practice Bank 11 (Dec 2026)', d.q, d.opts, d.ans_idx, d.exp, d.category, '', true, false, 'gen'
  from pn_new d
 where not exists (
   select 1 from public.questions y
    where y.programme = 'gen' and y.q = d.q
 );

insert into public.questions (id, topic, source, q, opts, ans_idx, exp, category, category_icon, is_active, is_legacy, programme)
select (select coalesce(max(id), 0) from public.questions) + row_number() over (order by d.n),
       d.category, 'General Nursing Practice Bank 11 (Dec 2026)', d.q, d.opts, d.ans_idx, d.exp, d.category, '', true, false, 'mid'
  from pn_new d
 where d.category like 'Midwifery · %' and not exists (
   select 1 from public.questions y
    where y.programme = 'mid' and y.q = d.q
 );

select programme, count(*) as council_qa_questions
  from public.questions
 where programme in ('gen','mid') and source = 'General Nursing Practice Bank 11 (Dec 2026)'
 group by programme order by programme;

commit;
